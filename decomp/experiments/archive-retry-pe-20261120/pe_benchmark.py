"""Compare three PE parse policies on the authenticated compile event sequence."""
import argparse
from collections import OrderedDict
import ctypes
from ctypes import wintypes
import gc
from hashlib import sha256
import json
from pathlib import Path
from statistics import median
import subprocess
import sys
from time import perf_counter

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT/'decomp/toolchain/c3'))
from address_link import load_pe, image_bytes, relocation_types
from fixed_image_cached import backend


def peak_mib():
    class Counters(ctypes.Structure):
        _fields_ = [('cb', wintypes.DWORD), ('faults', wintypes.DWORD)] + [
            (name, ctypes.c_size_t) for name in ('peak', 'current', 'peak_paged', 'paged',
                                                'peak_nonpaged', 'nonpaged', 'pagefile', 'peak_pagefile')]

    get_process = ctypes.windll.kernel32.GetCurrentProcess
    get_process.restype = wintypes.HANDLE
    memory = ctypes.windll.psapi.GetProcessMemoryInfo
    memory.argtypes = (wintypes.HANDLE, ctypes.POINTER(Counters), wintypes.DWORD)
    info = Counters()
    info.cb = ctypes.sizeof(info)
    if not memory(get_process(), ctypes.byref(info), info.cb):
        raise ctypes.WinError()
    return info.peak / 2**20


def raw_semantics(pe):
    imports = [(lib.dll, [(i.address, i.name, i.ordinal) for i in lib.imports])
               for lib in getattr(pe, 'DIRECTORY_ENTRY_IMPORT', [])]
    exports = [(e.address, e.name, e.ordinal, e.forwarder)
               for e in getattr(getattr(pe, 'DIRECTORY_ENTRY_EXPORT', None), 'symbols', [])]
    relocs = [(r.rva,r.type) for b in getattr(pe, 'DIRECTORY_ENTRY_BASERELOC', []) for r in b.entries]
    sections = [(s.Name,s.Characteristics,s.VirtualAddress,s.Misc_VirtualSize,s.SizeOfRawData)
                for s in pe.sections]
    return repr((pe.OPTIONAL_HEADER.ImageBase, sections, imports, exports, relocs)).encode()


def exercise(pe):
    reads = []
    base = pe.OPTIONAL_HEADER.ImageBase
    for section in pe.sections:
        width = min(section.SizeOfRawData, 16)
        if width:
            rva = section.VirtualAddress
            reads.append(image_bytes(pe, base+rva, width))
    actual = relocation_types(pe)
    return sha256(repr((reads, sorted(actual.items()))).encode()).digest()


def capture(trace, cache, folder):
    trace_raw = trace.read_bytes()
    record = json.loads(trace_raw)
    store = backend.Store(cache)
    by_key = {}
    sequence = []
    for event in record['events']:
        if event['task'] != 'compile':
            continue
        key = event['key']
        if not event['hit'] or not event['passed']:
            raise ValueError('Trace contains an unverified compile')
        if key not in by_key:
            entry = cache/'entries'/'compile'/key
            inputs = json.loads((entry/'receipt.json').read_bytes())['payload']['inputs']
            if store.key('compile', inputs) != key:
                raise ValueError('Mismatched compile key')
            result, files = store.read(entry, 'compile', key, inputs)
            if result['exit_code']:
                raise ValueError('Unsuccessful compile')
            raw = files['image.bin']
            digest = sha256(raw).hexdigest()
            path = folder/(digest+'.pe')
            if not path.exists():
                path.write_bytes(raw)
            by_key[key] = digest
        sequence.append(by_key[key])
    if (len(sequence),len(by_key),len(set(sequence))) != (492,295,294):
        raise ValueError('Unexpected archive cohort')
    (folder/'sequence.json').write_text(json.dumps(sequence),encoding='utf8')
    return sha256(trace_raw).hexdigest()


def sample(folder, capacity):
    sequence = json.loads((folder/'sequence.json').read_bytes())
    checks = sha256()
    timings = 0.
    hits = 0
    entries = OrderedDict()
    changed_pe, changed_sections = set(), set()
    start = perf_counter()
    for expected in sequence:
        raw = (folder/(expected+'.pe')).read_bytes()
        tick = perf_counter()
        actual = sha256(raw).hexdigest()
        if actual != expected:
            raise ValueError('Changed archived image')
        if actual in entries:
            hits += 1
            entries.move_to_end(actual)
            pe, semantic = entries[actual]
            fresh = False
        else:
            pe = load_pe(raw)
            fresh = True
        timings += perf_counter()-tick
        if fresh:
            semantic = sha256(raw_semantics(pe)).digest()
            if capacity:
                entries[actual] = pe, semantic
                if len(entries) > capacity:
                    entries.popitem(last=False)
        before = vars(pe).copy()
        section_before = [(s.section_min_addr,s.section_max_addr) for s in pe.sections]
        checks.update(semantic)
        checks.update(exercise(pe))
        changed_pe.update(k for k,v in vars(pe).items() if k not in before or before[k] is not v)
        for section, previous in zip(pe.sections,section_before,strict=True):
            for name, old in zip(('section_min_addr','section_max_addr'),previous,strict=True):
                if getattr(section,name) != old:
                    changed_sections.add(name)
        if fresh and sha256(raw_semantics(pe)).digest() != semantic:
            raise ValueError('Section, import, export or relocation payload changed during reads')
    return dict(capacity=capacity,hits=hits,loads=len(sequence)-hits,parse_and_lookup_seconds=timings,
                wall_seconds=perf_counter()-start,peak_mib=peak_mib(),observations=checks.hexdigest(),
                mutated_pe_fields=sorted(changed_pe),mutated_section_fields=sorted(changed_sections))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('trace',type=Path)
    parser.add_argument('cache',type=Path)
    parser.add_argument('out',type=Path)
    parser.add_argument('--worker',type=int,choices=(0,1,8))
    args = parser.parse_args()
    corpus = args.out/'images'
    if args.worker is not None:
        print(json.dumps(sample(corpus,args.worker)))
        return
    corpus.mkdir(parents=True,exist_ok=False)
    trace_hash = capture(args.trace,args.cache,corpus)
    gc.collect()
    samples = []
    for order in ((0,1,8),(1,8,0),(8,0,1)):
        for limit in order:
            cmd = [sys.executable,__file__,str(args.trace),str(args.cache),str(args.out),'--worker',str(limit)]
            result = json.loads(subprocess.check_output(cmd))
            if result['hits'] != {0:0,1:120,8:171}[limit]:
                raise ValueError('Unexpected hit count')
            samples.append(result)
            print('PE',limit,round(result['parse_and_lookup_seconds'],2),round(result['peak_mib'],1),flush=True)
    if len({r['observations'] for r in samples}) != 1:
        raise ValueError('PE consumers observed different outputs')
    metrics = ('parse_and_lookup_seconds','wall_seconds','peak_mib')
    medians = {str(n):{k:median(r[k] for r in samples if r['capacity']==n) for k in metrics} for n in (0,1,8)}
    (args.out/'pe.json').write_text(json.dumps(dict(trace_sha256=trace_hash,samples=samples,
                                                   medians=medians),indent=2)+'\n',encoding='utf8')


if __name__ == '__main__':
    main()

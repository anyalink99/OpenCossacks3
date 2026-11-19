"""Time PE relocation processing per image and check the complete read-only archive queue."""
import hashlib
import importlib.util
import json
from pathlib import Path
import shutil
from statistics import median
import struct
import subprocess
import sys
from tempfile import TemporaryDirectory
from time import perf_counter
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('prep', HERE.parent/'carrier-preparation-20261119/measure.py')
prep = importlib.util.module_from_spec(spec)
spec.loader.exec_module(prep)
from recovery_prebind import ROOT, v
import recovery_pe_index as indexed
from address_link import load_pe, relocation_types
import pefile

shared = prep.shared
BASE = '75538d13'
IMAGES = {'exe':v.D/'game/cossacks.exe', 'dll':shared.CARRIER/shared.PRODUCT.with_suffix('.dll')}


def blocks(pe):
    return [(b.struct.VirtualAddress,b.struct.SizeOfBlock,[(e.rva,e.type) for e in b.entries])
            for b in pe.DIRECTORY_ENTRY_BASERELOC]


def image_sample(data, mode):
    seconds = []
    owner, name = ((pefile.PE,'parse_relocations_directory') if mode=='before' else (indexed,'highlow_index'))
    original = getattr(owner,name)
    def timed(*args):
        start = perf_counter()
        result = original(*args)
        seconds.append(perf_counter()-start)
        return result
    with patch.object(owner,name,timed):
        start = perf_counter()
        pe = (load_pe if mode=='before' else indexed.load_indexed_pe)(data)
        loaded = perf_counter()
        relocation_types(pe)
        end = perf_counter()
    assert len(seconds)==1
    return dict(decode=seconds[0],lookup_after_load=end-loaded,load_and_lookup=end-start)


def image_check(data):
    old, new = load_pe(data), indexed.load_indexed_pe(data)
    expected = relocation_types(old)
    assert 'DIRECTORY_ENTRY_BASERELOC' not in vars(new)
    assert relocation_types(new)==expected and new._c3_relocation_addresses==sorted(expected)
    canonical = blocks(old)
    assert blocks(new)==canonical
    packed = b''.join(struct.pack('<IB',address,expected[address]) for address in sorted(expected))
    return dict(blocks=len(canonical),raw_entries=sum(len(entries) for _,_,entries in canonical),
                addresses=len(expected),types=sorted(set(expected.values())),
                address_type_sha256=hashlib.sha256(packed).hexdigest())


def mutations(tmp):
    # The scratch receipt differs only in the copy's location. All artifact hashes stay original.
    carrier = tmp/'carrier'
    shutil.copytree(shared.CARRIER,carrier)
    receipt_path = carrier/'producer.json'
    assert shared.sha(receipt_path)==shared.RECEIPT
    receipt = shared.read(receipt_path)
    receipt['context']['working_directory']=str(carrier/'pascal-vcl-142')
    receipt_path.write_text(json.dumps(receipt))
    args = shared.command(shared.RANKS,carrier=carrier,receipt=shared.sha(receipt_path))
    ok, report = shared.plain(args)
    assert ok==0 and len(report['queue']['attempts'])==2
    pilot = v.load('_relocation_control_inputs',Path(v.s.base.p.__file__))
    pilot.ROOT=tmp
    pilot.load_pe=indexed.load_indexed_pe
    (tmp/'game').mkdir()
    out=[]
    for label,path in IMAGES.items():
        raw = path.read_bytes()
        pe = load_pe(raw)
        slot = pe.OPTIONAL_HEADER.DATA_DIRECTORY[5]
        block = pe.get_offset_from_rva(slot.VirtualAddress)
        first = struct.unpack_from('<H',raw,block+8)[0]
        assert first>>12==3
        reference = relocation_types(pe)
        address = pe.OPTIONAL_HEADER.ImageBase+pe.DIRECTORY_ENTRY_BASERELOC[0].entries[0].rva
        for field in ('block','address','type'):
            changed = bytearray(raw)
            if field=='block':
                struct.pack_into('<I',changed,block+4,7)
                try:
                    indexed.load_indexed_pe(bytes(changed))
                except ValueError as err:
                    assert str(err)=='Invalid PE relocation block size'
                else:
                    raise AssertionError('Accepted damaged block')
                structural='invalid size'
            else:
                new_word = first ^ 1 if field=='address' else (2<<12)|(first&0xfff)
                struct.pack_into('<H',changed,block+8,new_word)
                new = indexed.load_indexed_pe(bytes(changed))
                types = relocation_types(new)
                assert types==relocation_types(load_pe(bytes(changed))) and types!=reference
                if field=='address':
                    assert address not in types and types[address+(new_word-first)]==3
                else:
                    assert type(new) is pefile.PE and types[address]==2
                structural='changed address' if field=='address' else 'changed type (reference fallback)'
            if label=='exe':
                (tmp/'game/cossacks.exe').write_bytes(changed)
                try:
                    pilot.inputs()
                except ValueError as err:
                    message=str(err)
                else:
                    raise AssertionError('Accepted changed native image')
                assert message=='Reference binary changed'
            else:
                (carrier/shared.PRODUCT.with_suffix('.dll')).write_bytes(changed)
                status,rejected=shared.plain(args)
                message=rejected['message']
                assert status==2 and message=='Changed DLL/MAP/DCU'
            out.append(dict(image=label,field=field,comparison=structural,refusal=message))
    return out


def manifest_timing():
    from recovery_prebind import Carrier
    # Observe the frozen reader's inclusive text read/decode + json.loads for the next target.
    old_load=v.load
    times={}
    def observe(name,path):
        module=old_load(name,path)
        if name=='_prebind_native_inputs':
            read=module.read
            def timed(file):
                start=perf_counter()
                value=read(file)
                times[file.name]=dict(seconds=perf_counter()-start,bytes=file.stat().st_size)
                return value
            module.read=timed
        return module
    with patch.object(v,'load',observe):
        Carrier(shared.CARRIER,shared.RECEIPT)
    return times


def run():
    profiles={}
    equivalence={}
    for label,path in IMAGES.items():
        data=path.read_bytes()
        equivalence[label]=image_check(data)
        profiles[label]={'before':[], 'after':[]}
        for i in range(5):
            for mode in (('before','after') if i%2==0 else ('after','before')):
                profiles[label][mode].append(image_sample(data,mode))
    expected=prep.inputs()
    series=[]
    with TemporaryDirectory(dir=ROOT/'.local') as directory:
        tmp=Path(directory)
        reference=tmp/'before.py'
        reference.write_bytes(subprocess.check_output(['git','show',BASE+':tools/recovery_prebind.py'],cwd=ROOT))
        paths=dict(before=reference,after=ROOT/'tools/recovery_prebind.py')
        for rep in range(7):
            for ranks in ((26,),shared.RANKS) if rep%2==0 else (shared.RANKS,(26,)):
                for mode in (('before','after') if rep%2==0 else ('after','before')):
                    series.append(prep.sample(paths[mode],tmp,ranks,expected,mode,rep))
            print('round',rep+1,flush=True)
        checks=mutations(tmp)
        queue=prep.full_queue()
    summary=[]
    for n in (1,2):
        for mode in paths:
            rows=[r for r in series if r['families']==n and r['mode']==mode]
            summary.append(dict(mode=mode,families=n,**{k:median(r[k] for r in rows) for k in
                ('wall','carrier','first','last','attempts','size','bytes_hour')}))
    return dict(reference=BASE,receipt=shared.RECEIPT,profiles=profiles,equivalence=equivalence,
                checks=checks,queue=queue,samples=series,summary=summary,next_inputs=manifest_timing())


if __name__=='__main__':
    (HERE/'results.json').write_text(json.dumps(run(),indent=2)+'\n',encoding='utf-8')

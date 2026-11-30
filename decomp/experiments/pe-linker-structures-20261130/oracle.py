"""Fresh Delphi 7 link: the description's linker rules reproduce the structures of a newly linked program.

    python decomp/experiments/pe-linker-structures-20261130/oracle.py

A probe program is written from the description (program name, stack options, LARGE_ADDRESS_AWARE as
{$SetPEFlags}, a threadvar, the exports clause in the described order) and linked by the repository's Delphi 7
DCC32. The probe's own layout facts are taken from its detailed MAP (segment lengths, publics, program entry)
and, for .tls/.reloc/.rsrc whose sizes the MAP does not list, from its section table; its import list from its
import directory. The description with those layout facts is rendered by the generator and every rendered
structure (whole header area, import/export/TLS directories, TLS relocation block, all paddings) must equal
the probe's bytes.
"""
import copy
import json
import re
import subprocess
import tempfile
from pathlib import Path

import pefile

import producer as p

DELPHI = 'decomp/recovered/tools/Delphi7'


def probe_source(desc):
    opt, coff = desc['optional_header'], desc['coff']
    exports = [e if isinstance(e, str) else e['name'] for e in desc['exports']['clause']]
    lines = ['program %s;' % desc['program'],
             '{$MINSTACKSIZE $%X}' % opt['stack_commit'], '{$MAXSTACKSIZE $%X}' % opt['stack_reserve']]
    if 'LARGE_ADDRESS_AWARE' in coff['characteristics']:
        lines.append('{$SetPEFlags $20}')
    lines += ['uses Windows;', 'threadvar', '  Probe: Integer;']
    lines += ['procedure %s; begin end;' % name for name in exports]
    lines += ['exports %s;' % ', '.join(exports), 'begin', '  Probe := 1;', 'end.', '']
    return '\n'.join(lines), exports


def parse_map(text, base, salign):
    segments = {}
    for seg, start, length, name in re.findall(r'^ (000[12]):([0-9A-F]{8}) ([0-9A-F]{8})H (\S+)', text, re.M):
        segments[name] = (int(seg), int(start, 16), int(length, 16))
    code = segments['.text'][2]
    data_va = base + salign + p_align(code, salign)
    bases = {1: base + salign, 2: data_va}
    publics = {}
    for seg, off, name in re.findall(r'^ (000[12]):([0-9A-F]{8})       (\S+)$', text, re.M):
        publics.setdefault(name, bases[int(seg)] + int(off, 16))
    entry = re.search(r'Program entry point at 0001:([0-9A-F]{8})', text)
    sizes = dict(CODE=code, DATA=segments['.data'][2], BSS=segments['.bss'][2])
    return sizes, publics, bases[1] + int(entry.group(1), 16)


def p_align(value, alignment):
    return (value + alignment - 1) // alignment * alignment


def run(reader=p.read):
    gen, desc = p.description(reader)
    source, exports = probe_source(desc)
    compiler = p.ROOT / DELPHI
    with tempfile.TemporaryDirectory(prefix='pelinker-') as temp:
        work = Path(temp)
        name = desc['program']
        (work / (name + '.dpr')).write_text(source, encoding='ascii')
        result = subprocess.run([str(compiler / 'bin/DCC32.EXE'), '-B', '-Q', '-GD', '-U' + str(compiler / 'lib'),
                                 name + '.dpr'], cwd=work, capture_output=True)
        p.require(result.returncode == 0, result.stdout.decode('latin1'))
        exe = (work / (name + '.exe')).read_bytes()
        text = (work / (name + '.map')).read_text(encoding='latin1')
    opt = desc['optional_header']
    sizes, publics, entry = parse_map(text, opt['image_base'], opt['section_alignment'])
    pe = pefile.PE(data=exe)
    table = {s.Name.rstrip(b'\0').decode('ascii'): s for s in pe.sections}
    probe = copy.deepcopy(desc)
    for section in ('.tls', '.reloc', '.rsrc'):
        sizes[section] = table[section].Misc_VirtualSize
    probe['layout']['section_sizes'] = sizes
    index = desc['tls']['index']
    symbols = {desc['program']: entry, index: publics[index.split('.')[-1]]}
    symbols.update({name: publics[name] for name in exports})
    probe['layout']['symbols'] = symbols
    probe['imports']['library'] = [dict(dll=d.dll.decode('ascii'), functions=[i.name.decode('ascii') for i in d.imports])
                                   for d in pe.DIRECTORY_ENTRY_IMPORT]
    image = gen.Image(probe, 'drm-free')
    compared = {}
    for region in image.regions():
        p.require(exe[region.file_offset:region.end] == region.data, 'Fresh link differs: ' + region.name)
        compared[region.name] = len(region.data)
    p.require(len(compared) >= 9 and compared['PE headers'] == opt['size_of_headers'], 'Incomplete oracle')
    return dict(fresh_link_regions=len(compared), fresh_link_bytes=sum(compared.values()),
                exports_function_order=[e['name'] for e in image.export_entries()])


if __name__ == '__main__':
    print(json.dumps(run()))

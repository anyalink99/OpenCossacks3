"""Independently compile the formats and verify both games' typed use sites."""
from collections import Counter
import os
from pathlib import Path
import re
import shutil
import subprocess
import tempfile

import capstone
import pefile

import diagnostics as p


def image_relocations(pe):
    pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_BASERELOC']])
    return {pe.OPTIONAL_HEADER.ImageBase + entry.rva for block in pe.DIRECTORY_ENTRY_BASERELOC
            for entry in block.entries if entry.type == 3}


def data(pe, va, size):
    return pe.get_data(va - pe.OPTIONAL_HEADER.ImageBase, size)


def compiled_formats(values):
    tools = p.ROOT / p.REC / 'tools/Delphi7'
    with tempfile.TemporaryDirectory(prefix='ds-formats-', dir=p.ROOT/'.local') as name:
        stage = Path(name)
        for src in (p.UNIT, p.DPR):
            shutil.copyfile(p.ROOT / src, stage / Path(src).name)
        rc = subprocess.run([str(tools/'bin/DCC32.EXE'), '-B', '-Q', '-GD', '-U'+str(tools/'lib'),
                             Path(p.DPR).name], cwd=stage, capture_output=True)
        p.require(rc.returncode == 0, rc.stdout.decode('latin1')[-1500:])
        dll = pefile.PE(data=(stage/'DsDiagnosticProbe.dll').read_bytes(), fast_load=True)
        public = (stage/'DsDiagnosticProbe.map').read_text(encoding='latin1')
        entry = int(re.search(r'0001:(\w+)\s+Describe\s*$', public, re.M)[1], 16)
        start = dll.OPTIONAL_HEADER.ImageBase + dll.sections[0].VirtualAddress
        bound = re.search(r'0001:(\w+) (\w+) C=CODE[^\r\n]+M=DsDiagnostics\b', public, re.I)
        lo, size = int(bound[1],16), int(bound[2],16)
        p.require(lo <= entry < lo + size, 'Diagnostic procedure outside its unit')
        lookup = {p.record(v): key for key,v in values.items()}
        found = {}
        for site in image_relocations(dll):
            if not start + entry <= site < start + lo + size or data(dll, site-1, 1) != b'\xba':
                continue
            payload = int.from_bytes(data(dll, site, 4), 'little')
            head = data(dll, payload-8, 8)
            if len(head) != 8 or head[:4] != b'\xff'*4:
                continue
            length = int.from_bytes(head[4:], 'little')
            if length > 255:
                continue
            obj = data(dll,payload-8,length+9)
            if obj in lookup:
                found[lookup[obj]] = p.digest(obj)
        p.require(found.keys() == values.keys(), 'A compiled AnsiString constant or reference is missing')
        return found


def linked_format(pe, reloc, row, game, values):
    decoder = capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    start = row['game' if game else 'editor']
    payload = row['game_payload' if game else 'editor_payload']
    code = bytearray(data(pe,start,row['size']))
    ins = list(decoder.disasm_lite(code,start))
    p.require(ins and ins[-1][0]+ins[-1][1] == start+len(code), 'Incomplete diagnostic owner decode')
    at = start + row['site']
    i = next(i for i, op in enumerate(ins) if op[0] == at)
    p.require(ins[i][2:] == ('mov', f'edx, {payload:#x}') and row['field'] == 1
              and at+1 in reloc, 'Missing register argument relocation')
    after = [(op, arg) for _,_,op,arg in ins[i+1:i+7]]
    p.require(after[0][0] == 'mov' and after[0][1].startswith('eax, '), 'Missing diagnostic receiver')
    if after[1][0] == 'call':
        helper = int(after[1][1],16)
        p.require(not game or helper == 0x534ed0, 'Unexpected direct diagnostic helper')
        body = list(decoder.disasm_lite(data(pe,helper,83),helper))
        formats = [(addr,operand) for addr,_,op,operand in body if op=='call']
        p.require(len(formats)>=2 and (not game or formats[0][1]=='0x40ddf8') and
                  formats[1][1]=='dword ptr [ecx + 0x38]', 'Different Format forwarding helper')
    else:
        reg = re.fullmatch(r'(\w+), dword ptr \[eax\]', after[1][1])
        p.require(after[1][0]=='mov' and reg and after[2] == ('call',f'dword ptr [{reg[1]}]'),
                  'Expected virtual diagnostic slot zero')
    expected = p.record(values[row['symbol']])
    p.require(data(pe, payload-8, len(expected)) == expected, 'Different linked AnsiString storage')
    if game:
        p.require(pe.get_offset_from_rva(payload-8-pe.OPTIONAL_HEADER.ImageBase)==row['file_offset'],
                  'Wrong producer file offset')
    rels = {off for off in range(len(code)-3) if start+off in reloc}
    jumps = {addr-start+1 for addr,size,_,_ in ins if size==5 and code[addr-start] in (0xe8,0xe9)}
    for off in rels | jumps:
        code[off:off+4] = bytes(4)
    return p.digest(code), sorted(rels), sorted(jumps)


def validate(rows):
    values = p.declarations(p.read)
    fresh = compiled_formats(values)
    editor_path = Path(os.environ.get('COSSACKS_EDITOR_REFERENCE',
                      'C:/Program Files (x86)/Steam/steamapps/common/Cossacks 3/editor.exe'))
    game, editor = p.read('decomp/game/cossacks.exe'), editor_path.read_bytes()
    p.require(p.digest(game) == p.BASELINE and p.digest(editor) == p.EDITOR_HASH, 'Wrong executable witness')
    g, e = (pefile.PE(data=b,fast_load=True) for b in (game,editor))
    gr, er = image_relocations(g), image_relocations(e)
    for row in rows:
        gw = linked_format(g,gr,row,True,values)
        ew = linked_format(e,er,row,False,values)
        p.require(gw == ew, 'Paired compiler routines disagree outside their linker fields')
    return dict(compiler='Delphi 7', editor_sha256=p.EDITOR_HASH, game_sha256=p.BASELINE,
                distinct_formats=len(values), native_owners=len({r['game'] for r in rows}),
                compiled_records=fresh)

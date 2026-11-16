"""Build a dedicated x86 DLL and an offline-patched EXE. Never execute either."""
import hashlib
import argparse
import json
import os
from pathlib import Path
import struct
import subprocess

import capstone
import pefile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
OUT = ROOT / '.local/diagnostics-native'
BASELINE = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'


def sha(data): return hashlib.sha256(data).hexdigest()
def align(n, a): return (n+a-1)//a*a


def sites(pe):
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    decoder.detail = True
    rows = []
    def add(va, kind, size=5, call=False, aux=0, after=0):
        raw = pe.get_data(va-0x400000, size)
        instructions = list(decoder.disasm(raw, va))
        assert sum(i.size for i in instructions) == size
        if call:
            assert len(instructions) == 1 and raw[0] == 0xe8
            target = instructions[0].operands[0].imm
        else:
            target = 0
            assert all(not (i.group(capstone.CS_GRP_JUMP) or i.group(capstone.CS_GRP_CALL) or i.group(capstone.CS_GRP_RET)) for i in instructions)
            relocations = {e.rva+0x400000 for b in pe.DIRECTORY_ENTRY_BASERELOC for e in b.entries if e.type}
            assert not any(va <= a < va+size for a in relocations), 'Stolen absolute relocation needs explicit rebasing'
        rows.append(dict(va=va, kind=kind, size=size, call=int(call), aux=aux, after=after, target=target, bytes=raw.hex(), instructions=[dict(va=i.address, op=i.mnemonic, args=i.op_str, bytes=i.bytes.hex()) for i in instructions]))
    add(0x534f30, 1, 6)
    add(0x535221, 13, call=True)
    bridge = json.loads((HERE.parent/'code/bridge-evidence.json').read_bytes())
    for site in bridge['source_dispatch']:
        add(site['call_va'], 2, call=True, aux=int(site['token_register']=='esi'))
    add(0x529268, 3, 7)
    for va in (0x52eb1f,0x52eb5e,0x52ebb0,0x52ec55,0x52ec99,0x52ecdc,0x52ecf2):
        add(va, 4, call=True, aux=int(va==0x52ecf2))
    add(0x52e322, 5, call=True)
    encoder = len(rows)-1
    add(0x52e331, 0, call=True)
    relocate = len(rows)-1
    add(0x51f8a8, 8)
    add(0x51f8fd, 9)
    add(0x708aab, 10, call=True)
    add(0x535547, 11, 6)
    add(0x529100, 12)
    for owner, kind in ((encoder,6),(relocate,7)):
        rows[owner]['after'] = len(rows)
        rows.append(dict(rows[owner],kind=kind,size=0,bytes='',after=0,instructions=[]))
    spans = sorted((r['va'],r['va']+r['size']) for r in rows if r['size'])
    assert all(a[1] <= b[0] for a,b in zip(spans,spans[1:]))
    return rows


def patch_image(original, *, no_steam=False):
    """Append an import/entry section; original game code bytes stay unchanged on disk."""
    pe = pefile.PE(data=original)
    game_entry = 0x4f1a08 if no_steam else pe.OPTIONAL_HEADER.AddressOfEntryPoint
    if no_steam:
        # The supplied cossacks_mod.exe independently identifies the Delphi entry.
        # Keep the original game code, including its single-instance guard.
        assert sha(original)==BASELINE
        assert pe.get_data(game_entry,16)==bytes.fromhex('558becb9060000006a006a004975f953')
    assert pe.OPTIONAL_HEADER.ImageBase == 0x400000
    assert pe.OPTIONAL_HEADER.DATA_DIRECTORY[4].Size == 0, 'Signed input unsupported'
    section_header = pe.sections[-1].get_file_offset()+40
    assert section_header+40 <= pe.sections[0].PointerToRawData
    rva = align(pe.sections[-1].VirtualAddress+max(pe.sections[-1].Misc_VirtualSize,pe.sections[-1].SizeOfRawData), pe.OPTIONAL_HEADER.SectionAlignment)
    offset = align(len(original),pe.OPTIONAL_HEADER.FileAlignment)
    data = bytearray(512)
    def address(pos): return 0x400000+rva+pos
    # Duplicate import descriptors, preserving original thunks and import names.
    descriptors = b''.join(original[e.struct.get_file_offset():e.struct.get_file_offset()+20] for e in pe.DIRECTORY_ENTRY_IMPORT)
    imports = align(len(data),16)
    data.extend(descriptors)
    our_descriptor = len(data); data.extend(bytes(40))
    dll_name = len(data); data.extend(b'c3diagnostics.dll\0')
    hint = align(len(data),2); data.extend(bytes(hint-len(data))); data.extend(b'\0\0_DiagnosticsInitialize@0\0')
    int_pos = align(len(data),4); data.extend(bytes(int_pos-len(data))); data.extend(struct.pack('<II',rva+hint,0))
    iat_pos = len(data); data.extend(struct.pack('<II',rva+hint,0))
    struct.pack_into('<IIIII',data,our_descriptor,rva+int_pos,0,0,rva+dll_name,rva+iat_pos)
    # The existing kernel32 ExitProcess IAT is resolved by the OS, including forwarders.
    exits = [i.address for d in pe.DIRECTORY_ENTRY_IMPORT for i in d.imports if i.name==b'ExitProcess']
    assert len(exits)==1
    stub = bytearray.fromhex('9c608bdc81ec1002000083e4f00fae0424fcff15') + struct.pack('<I',address(iat_pos))
    stub += b'\x85\xc0\x74\x09\x50\xff\x15'+struct.pack('<I',exits[0])+b'\x0f\x0b'
    stub += bytes.fromhex('0fae0c248be3619de9')
    stub += struct.pack('<I',(0x400000+game_entry-(address(0)+len(stub)+4))&0xffffffff)
    data[:len(stub)] = stub
    # This diagnostic build explicitly requires the native preferred base.
    # Strip relocations in headers so the loader fails rather than silently rebasing hard-coded native hooks.
    result = bytearray(original)+bytes(offset-len(original))+data
    raw_size=align(len(data),pe.OPTIONAL_HEADER.FileAlignment); result.extend(bytes(raw_size-len(data)))
    result[section_header:section_header+40]=struct.pack('<8sIIIIIIHHI',b'.c3diag\0',len(data),rva,raw_size,offset,0,0,0,0,0xe0000060)
    struct.pack_into('<H',result,pe.FILE_HEADER.get_field_absolute_offset('NumberOfSections'),len(pe.sections)+1)
    struct.pack_into('<H',result,pe.FILE_HEADER.get_field_absolute_offset('Characteristics'),pe.FILE_HEADER.Characteristics|1)
    struct.pack_into('<I',result,pe.OPTIONAL_HEADER.get_field_absolute_offset('AddressOfEntryPoint'),rva)
    struct.pack_into('<I',result,pe.OPTIONAL_HEADER.get_field_absolute_offset('SizeOfImage'),align(rva+len(data),pe.OPTIONAL_HEADER.SectionAlignment))
    struct.pack_into('<H',result,pe.OPTIONAL_HEADER.get_field_absolute_offset('DllCharacteristics'),pe.OPTIONAL_HEADER.DllCharacteristics&~0x40)
    struct.pack_into('<II',result,pe.OPTIONAL_HEADER.DATA_DIRECTORY[1].get_file_offset(),rva+imports,len(descriptors)+40)
    struct.pack_into('<II',result,pe.OPTIONAL_HEADER.DATA_DIRECTORY[5].get_file_offset(),0,0)
    # Bound-import metadata is no longer valid after adding an import.
    struct.pack_into('<II',result,pe.OPTIONAL_HEADER.DATA_DIRECTORY[11].get_file_offset(),0,0)
    struct.pack_into('<I',result,pe.OPTIONAL_HEADER.get_field_absolute_offset('CheckSum'),0)
    check=pefile.PE(data=bytes(result))
    assert check.DIRECTORY_ENTRY_IMPORT[-1].dll==b'c3diagnostics.dll'
    assert check.DIRECTORY_ENTRY_IMPORT[-1].imports[0].name==b'_DiagnosticsInitialize@0'
    for section in pe.sections:
        start=section.PointerToRawData; end=start+section.SizeOfRawData
        assert result[start:end]==original[start:end], section.Name
    return bytes(result), dict(section_rva=rva,entry_stub=stub.hex(),original_entry=pe.OPTIONAL_HEADER.AddressOfEntryPoint,resume_entry=game_entry,steam_startup_disabled=no_steam,patch_section_offset=offset)


def main():
    global OUT
    parser=argparse.ArgumentParser(description=__doc__)
    mode=parser.add_mutually_exclusive_group()
    mode.add_argument('--no-steam',dest='no_steam',action='store_true',help='Default: start the original Delphi entry directly; exclude Steam DLLs from deployment')
    mode.add_argument('--with-steam-startup',dest='no_steam',action='store_false',help='Explicit historical comparison only: retain the original .bind startup')
    parser.set_defaults(no_steam=True)
    args=parser.parse_args()
    if args.no_steam:
        OUT=OUT/'no-steam'
    OUT.mkdir(parents=True,exist_ok=True)
    raw=(ROOT/'decomp/game/cossacks.exe').read_bytes(); assert sha(raw)==BASELINE
    rows=sites(pefile.PE(data=raw))
    header=['#pragma once', 'struct Site { unsigned va,kind,size,call,aux,after,target; unsigned char bytes[16]; };','static const Site sites[] = {']
    for r in rows:
        vals=','.join(str(r[k]) for k in ('va','kind','size','call','aux','after','target'))
        code=','.join('0x'+r['bytes'][n:n+2] for n in range(0,len(r['bytes']),2)) or '0'
        header.append('{'+vals+',{'+code+'}},')
    header.append('};')
    (OUT/'sites.generated.h').write_text('\n'.join(header)+'\n')
    vcvars=Path(os.environ.get('C3_DIAGNOSTICS_VCVARS32',r'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars32.bat'))
    assert vcvars.is_file(), 'Set C3_DIAGNOSTICS_VCVARS32 to installed x86 BuildTools'
    command=f'@echo off\ncall "{vcvars}" >nul\nif errorlevel 1 exit /b 1\nwhere cl > compiler-path.txt\ncl /nologo /LD /MT /EHsc /O2 /W4 /WX /GS /std:c++17 /I"{OUT}" "{HERE / "runtime.cpp"}" /link /OUT:c3diagnostics.dll /MAP:c3diagnostics.map /INCREMENTAL:NO /Brepro /DYNAMICBASE /NXCOMPAT kernel32.lib user32.lib advapi32.lib\n'
    (OUT/'build.cmd').write_text(command)
    subprocess.run(['cmd.exe','/d','/c',str(OUT/'build.cmd')],cwd=OUT,check=True)
    dll=pefile.PE(str(OUT/'c3diagnostics.dll'))
    assert dll.FILE_HEADER.Machine==0x14c
    assert any(e.name==b'_DiagnosticsInitialize@0' for e in dll.DIRECTORY_ENTRY_EXPORT.symbols)
    executable, patch=patch_image(raw,no_steam=args.no_steam)
    (OUT/'cossacks-diagnostics.exe').write_bytes(executable)
    report=dict(schema=1,baseline_sha256=BASELINE,diagnostic_sha256=sha(executable),dll_sha256=sha((OUT/'c3diagnostics.dll').read_bytes()),sites=rows,patch=patch,source_hashes={p.name:sha(p.read_bytes()) for p in (HERE/'runtime.cpp',HERE/'journal.h',HERE/'build.py')},native_execution=False,validated='compiler and static PE/instruction checks only')
    compiler=Path((OUT/'compiler-path.txt').read_text().splitlines()[0])
    report['compiler']=dict(path=str(compiler),sha256=sha(compiler.read_bytes()))
    if (OUT/'pascal-lines.json').exists(): report['pascal_map_sha256']=sha((OUT/'pascal-lines.json').read_bytes())
    (OUT/'static-build.json').write_bytes((json.dumps(report,indent=2)+'\n').encode('utf-8'))
    print(json.dumps(dict(hooks=sum(bool(r['size']) for r in rows),exe=str(OUT/'cossacks-diagnostics.exe'),native_execution=False)))


if __name__=='__main__': main()

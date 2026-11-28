"""Compile every selected Pascal declaration with Delphi 7 and verify its MAP and object data."""
from pathlib import Path
import re
import struct
import subprocess
import tempfile

import pefile

from physical import HERE, ROOT, producer, source_groups, storage_field

D7 = ROOT/'decomp/recovered/tools/Delphi7'
SYMBOL = 'DeclarationTables'


def dpr(groups):
    aliases = ',\n    '.join('@'+name for name in groups)
    return f'''library AnsiStringWitness;

uses RecoveredAnsiStrings;

const
  Tables: array[0..{len(groups)-1}] of Pointer = (
    {aliases});

function {SYMBOL}: Pointer;
begin
  Result := @Tables;
end;

exports {SYMBOL};

begin
end.
'''


def get_data(pe, va, size):
    result = pe.get_data(va-pe.OPTIONAL_HEADER.ImageBase,size)
    producer.require(len(result)==size, f'Short compiled object at {va:#x}')
    return result


def pointers(pe, va, count):
    return struct.unpack('<'+'I'*count,get_data(pe,va,4*count))


def verify_compiled(pe, map_text, declarations):
    base = pe.OPTIONAL_HEADER.ImageBase
    fixes = {base+entry.rva for block in pe.DIRECTORY_ENTRY_BASERELOC
             for entry in block.entries if entry.type == 3}
    code, = [section for section in pe.sections if section.Name.rstrip(b'\0') == b'CODE']
    routine, = [item for item in pe.DIRECTORY_ENTRY_EXPORT.symbols if item.name == SYMBOL.encode()]
    map_offsets = {int(match,16) for match in re.findall(r'^\s*0001:([0-9A-F]{8})\s+'+SYMBOL+'\s*$',
                                                          map_text,re.M|re.I)}
    producer.require(map_offsets == {routine.address-code.VirtualAddress}, 'D7 MAP/PE symbol mismatch')
    start = base + routine.address
    thunk = get_data(pe,start,6)
    producer.require(thunk[0] == 0xb8 and thunk[5] == 0xc3 and start+1 in fixes,
                     'Unexpected Delphi witness address expression')
    table, = struct.unpack_from('<I',thunk,1)
    arrays = pointers(pe,table,len(declarations))
    for n,(name,strings) in enumerate(declarations.items()):
        at = arrays[n]
        producer.require(table+4*n in fixes,f'No relocation for compiled {name}')
        words = pointers(pe,at,len(strings))
        for i,(text,va) in enumerate(zip(strings,words)):
            is_reference = at+4*i in fixes
            if not text:
                producer.require(va == 0 and not is_reference,f'Invalid empty AnsiString in {name}')
                continue
            producer.require(is_reference,f'Missing pointer relocation for {name}[{i}]')
            header,_ = storage_field('references',text)
            length,_ = storage_field('length',text)
            expected = header + length + text + b'\0'
            producer.require(get_data(pe,va-8,len(expected)) == expected,
                             f'Compiled AnsiString differs at {name}[{i}]')


def main():
    source = (HERE/'RecoveredAnsiStrings.pas').read_bytes()
    declarations = source_groups(source)
    with tempfile.TemporaryDirectory(prefix='ansistrings28-') as folder:
        build = Path(folder)
        (build/'RecoveredAnsiStrings.pas').write_bytes(source)
        (build/'AnsiStringWitness.dpr').write_text(dpr(declarations),encoding='ascii',newline='\n')
        command = [str(D7/'bin/DCC32.EXE'), '-B', '-Q', '-GD', '-U'+str(D7/'lib'), 'AnsiStringWitness.dpr']
        proc = subprocess.run(command,cwd=build,capture_output=True)
        producer.require(proc.returncode==0,proc.stdout.decode('latin1'))
        image = pefile.PE(data=(build/'AnsiStringWitness.dll').read_bytes())
        verify_compiled(image,(build/'AnsiStringWitness.map').read_text(encoding='latin1'),declarations)
    print('Fresh Delphi MAP and AnsiString content checked for',
          len(declarations),'tables and',sum(map(len,declarations.values())),'declarations')


if __name__ == '__main__':
    main()

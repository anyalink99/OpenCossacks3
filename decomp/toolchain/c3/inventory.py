"""Build hash-checked Cossacks native inventory and compiler evidence."""
import argparse
import copy
import hashlib
import json
from pathlib import Path
import struct
import subprocess

import capstone
import pefile

from idr import KnowledgeBase, signature_hits

ROOT = Path(__file__).resolve().parents[2]
TARGET = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'
BINARY = ROOT / 'game' / 'cossacks.exe'


def save(name, data):
    path = ROOT / name
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data,ensure_ascii=True,separators=(',',':'))+'\n',encoding='utf-8')


def image():
    data = BINARY.read_bytes()
    if hashlib.sha256(data).hexdigest() != TARGET:
        raise RuntimeError('Reference EXE SHA-256 differs from the pinned target')
    return pefile.PE(data=data), data


def native_index(raw=None):
    raw = raw or ROOT / '.local' / 'ghidra_snapshot.json'
    index = json.loads(Path(raw).read_text(encoding='utf-8'))
    if (index['snapshot']['sha256'] or '').lower() != TARGET:
        raise RuntimeError('Ghidra snapshot differs from the reference EXE')
    # Accept the first exporter revision but always emit the upstream schema.
    for key, value in list(index['ranges'].items()):
        if isinstance(value,list):
            index['ranges'][key]={'chunks':[{'start':a,'end':b} for a,b in value]}
    full = copy.deepcopy(index)
    save('.local/native_ranges.json',full)
    for f in index['snapshot']['functions']:
        f.pop('instructions',None)
    metadata = ROOT / 'reference' / 'delphi_metadata.json'
    if metadata.exists():
        m=json.loads(metadata.read_text(encoding='utf-8'))
        if m['input_sha256'] != TARGET:
            raise RuntimeError('Metadata hash differs from the native snapshot')
        index['snapshot']['classes']=m['classes']
        full['snapshot']['classes']=m['classes']
        save('.local/native_ranges.json',full)
    save('reference/native_ranges.json',index)
    print('Indexed {} functions; full instruction inventory in .local'.format(len(index['ranges'])))


def fingerprint(directory):
    pe, _ = image()
    code = next(s for s in pe.sections if s.Name.rstrip(b'\0') == b'CODE')
    reports = []
    for version in [6,7,2006,2007,2009]:
        path = Path(directory)/('syskb'+str(version)+'.bin')
        if not path.is_file():
            continue
        kb = KnowledgeBase(path)
        rows = []
        eligible = 0
        for r in kb.procedures():
            if r['kind'] != 'C' or len(r['dump']) < 6:
                continue
            eligible += 1
            hits = signature_hits(code.get_data(),r['dump'],r['mask'])
            if hits:
                rows.append({'symbol':r['qualified'],'size':len(r['dump']),
                    'unmasked_bytes':sum(m!=255 for m in r['mask']),
                    'addresses':[pe.OPTIONAL_HEADER.ImageBase+code.VirtualAddress+h for h in hits]})
        report={'version':version,'database_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),
                'eligible':eligible,'matched':len(rows),'matches':rows}
        reports.append(report)
        print('Delphi {}: {} / {} signatures'.format(version,len(rows),eligible),flush=True)
    result={'input_sha256':TARGET,'method':'IDR masked signatures; candidates, not recompiled matches',
            'versions':reports}
    save('reference/compiler_fingerprints.json',result)


def inventory():
    pe,data=image()
    result={'input_sha256':TARGET,'size':len(data),'image_base':pe.OPTIONAL_HEADER.ImageBase,
        'entry':pe.OPTIONAL_HEADER.ImageBase+pe.OPTIONAL_HEADER.AddressOfEntryPoint,
        'sections':[{'name':s.Name.rstrip(b'\0').decode('ascii'),'address':pe.OPTIONAL_HEADER.ImageBase+s.VirtualAddress,
            'virtual_size':s.Misc_VirtualSize,'raw_size':s.SizeOfRawData,'flags':s.Characteristics,
            'sha256':hashlib.sha256(s.get_data()).hexdigest()} for s in pe.sections],
        'imports':[{'dll':i.dll.decode('ascii'),'symbols':[{'name':s.name.decode('ascii') if s.name else None,
            'ordinal':s.ordinal,'address':s.address} for s in i.imports]} for i in pe.DIRECTORY_ENTRY_IMPORT]}
    save('reference/pe_inventory.json',result)
    print('Reference: {} bytes; entry 0x{:08X}'.format(len(data),result['entry']))


def disasm(query):
    pe,_=image()
    index=json.loads((ROOT/'reference/native_ranges.json').read_text())
    try:
        address=int(query,16)
    except ValueError:
        address=None
    matches=[f for f in index['snapshot']['functions'] if f['name'].lower()==query.lower() or f['ea']==address]
    if len(matches)!=1:
        raise RuntimeError('Selector must identify exactly one native function')
    f=matches[0]
    print('{} at 0x{:08X}: {} bytes'.format(f['name'],f['ea'],f['size']))
    decoder=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
    for a,b in f['chunks']:
        for i in decoder.disasm(pe.get_data(a-pe.OPTIONAL_HEADER.ImageBase,b-a),a):
            print('{:08X}  {:26} {} {}'.format(i.address,i.bytes.hex(),i.mnemonic,i.op_str))


def main(arguments=None):
    parser=argparse.ArgumentParser(description=__doc__)
    sub=parser.add_subparsers(dest='command',required=True)
    sub.add_parser('inventory')
    d=sub.add_parser('disasm'); d.add_argument('selector')
    p=sub.add_parser('fingerprint'); p.add_argument('--idr-dir',type=Path,default=Path(r'C:\re\idr\IDR-27_01_2019'))
    p=sub.add_parser('index'); p.add_argument('--snapshot',type=Path)
    p.add_argument('--ghidra',type=Path,default=Path(r'C:\re\ghidra'))
    p.add_argument('--project',type=Path,default=Path(r'C:\re\projects_ro'))
    args=parser.parse_args(arguments)
    image()
    if args.command=='inventory': inventory()
    elif args.command=='disasm': disasm(args.selector)
    elif args.command=='fingerprint': fingerprint(args.idr_dir)
    elif args.command=='index':
        if args.snapshot:
            native_index(args.snapshot)
        else:
            raw=ROOT/'.local/ghidra_snapshot.json'
            launcher=args.ghidra/'support'/('analyzeHeadless.bat' if __import__('os').name=='nt' else 'analyzeHeadless')
            subprocess.run([str(launcher),str(args.project),'cossacks','-process','cossacks.exe',
                '-readOnly','-noanalysis','-scriptPath',str(ROOT/'toolchain/adapters/ghidra'),
                '-postScript','ExportNativeSnapshot.py',str(raw),TARGET],check=True)
            if not raw.exists(): raise RuntimeError('Ghidra produced no snapshot')
            native_index(raw)

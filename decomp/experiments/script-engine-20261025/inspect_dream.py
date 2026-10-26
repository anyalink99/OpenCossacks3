"""Inspect an archived Dream Scripter demo without launching its executable."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess
import zipfile

import pefile
from collect import OUT, ROOT, TARGET

DEMO_URL = 'https://web.archive.org/web/20000919052058id_/http://www.dream-com.com/Download/demos/scrdemo.zip'
DEMO_ZIP_SHA = '320892131e3d19065a384dc0857f3580a5763d68ee2f4e084299baf85c479e4e'
PACKED_SHA = '40569e6e891fd7ff7f6b20ba0e4678757c691f2fd7ee3596edb12d1469ef7239'
UNPACKED_SHA = 'ce46cb7e92b1cb50cfa3fd280113d59649bc2fd6c962692a84ba0080e48e7a5d'
UPX_URL = 'https://github.com/upx/upx/releases/download/v4.2.4/upx-4.2.4-win64.zip'
UPX_ZIP_SHA = '22e9ef20e4c72aad85e32c71cbc9c086436c179456382aa75c0c24868456a671'
UPX_EXE_SHA = 'b84ec2578a0a202aa84d3c41b4549dddb6dded096baa8d732b1c0cb0518c66f8'


def checked(path, expected):
    data = path.read_bytes()
    if hashlib.sha256(data).hexdigest() != expected:
        raise ValueError('Hash mismatch: ' + str(path))
    return data


def inventory(raw):
    """Recognize VMT self/name/size/parent fields, not arbitrary ASCII names."""
    pe = pefile.PE(data=raw)
    if pe.FILE_HEADER.Machine != 0x14C:
        raise ValueError('Only the reviewed IA-32 layout is supported')
    base = pe.OPTIONAL_HEADER.ImageBase
    classes = {}
    for section in pe.sections:
        data = section.get_data()
        for offset in range(0, len(data) - 88, 4):
            address = base + section.VirtualAddress + offset
            for header_size in (76, 88):
                vmt = address + header_size
                if struct.unpack_from('<I', data, offset)[0] != vmt:
                    continue
                try:
                    pointer, size, parent_indirect = struct.unpack('<III', pe.get_data(vmt - base - 44, 12))
                    length = pe.get_data(pointer - base, 1)[0]
                    name = pe.get_data(pointer - base + 1, length).decode('ascii')
                    if not (1 <= length <= 120 and 4 <= size < 1_000_000 and re.fullmatch(r'[A-Za-z_]\w*', name)):
                        continue
                    parent = struct.unpack('<I', pe.get_data(parent_indirect - base, 4))[0] if parent_indirect else 0
                except (ValueError, IndexError, UnicodeError, struct.error, pefile.PEFormatError):
                    continue
                classes[vmt] = {'name': name, 'vmt': f'{vmt:08X}', 'size': size,
                                'parent_vmt': f'{parent:08X}', 'header_size': header_size}
    for row in classes.values():
        parent = classes.get(int(row['parent_vmt'], 16))
        row['parent_name'] = parent['name'] if parent else None
    return sorted(classes.values(), key=lambda r: r['vmt'])


def analyze(unpacked):
    data = checked(unpacked, UNPACKED_SHA)
    demo = inventory(data)
    native_binary = checked(ROOT / 'decomp/game/cossacks.exe', TARGET)
    native_inventory = {r['name']: r for r in inventory(native_binary)}
    native = json.loads((OUT / 'fingerprint.json').read_bytes())
    # Cross-check the independent VMT scanner against the existing metadata parser.
    for row in native['classes']:
        observed = native_inventory[row['name']]
        if (observed['vmt'], observed['size'], observed['parent_name']) != (f"{row['vmt']:08X}", row['size'], row['parent_name']):
            raise ValueError('Independent native VMT inventory disagrees: ' + row['name'])
    native_classes = {r['name']: r for r in native['classes']}
    common = [dict(demo=r, game={k: native_classes[r['name']][k] for k in ('name', 'size', 'parent_name')})
              for r in demo if r['name'] in native_classes]
    related = [r for r in demo if r['name'].startswith(('TDS', 'TScript', 'TDelphi', 'THal'))]
    return {
        'scope': 'One archived Dream Scripter demo from 2000, not all historical versions or proof about modified descendants',
        'demo_url': DEMO_URL, 'demo_zip_sha256': DEMO_ZIP_SHA,
        'packed_exe_sha256': PACKED_SHA, 'unpacked_exe_sha256': UNPACKED_SHA,
        'tool': {'url': UPX_URL, 'archive_sha256': UPX_ZIP_SHA, 'exe_sha256': UPX_EXE_SHA,
                 'version': '4.2.4', 'provenance': 'Official HTTPS release; hashes recorded at acquisition, not a separately verified signature'},
        'demo_executed': False, 'recognized_demo_vmt_count': len(demo),
        'independent_game_class_crosschecks': len(native['classes']),
        'common_native_names': common, 'related_demo_classes': related,
        'rare_native_names_in_unpacked_image': [n for n in ['TDSPasTokenizer', 'TDSCompilerFuncCall', 'TX64_Linker', 'x64 Compiler'] if n.encode() in data],
        'conclusion': 'The sole common ds/TDS name is TDSUnit with different parent/size; this demo is not a direct class/layout match. Vendor ancestry remains unproved.'
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--directory', type=Path, required=True)
    parser.add_argument('--fetch', action='store_true')
    parser.add_argument('--verify', action='store_true')
    args = parser.parse_args()
    directory = args.directory.resolve()
    directory.mkdir(parents=True, exist_ok=True)
    if args.fetch:
        for name, url, expected in [('dream-scrdemo.zip', DEMO_URL, DEMO_ZIP_SHA), ('upx-4.2.4-win64.zip', UPX_URL, UPX_ZIP_SHA)]:
            path = directory / name
            if not path.exists():
                subprocess.run(['curl.exe', '--fail', '--silent', '--show-error', '--location', '--max-time', '40',
                                '--output', str(path), url], check=True, timeout=45)
            checked(path, expected)
    with zipfile.ZipFile(directory / 'dream-scrdemo.zip') as archive:
        packed = archive.read('ScrDemo.exe')
        if hashlib.sha256(packed).hexdigest() != PACKED_SHA:
            raise ValueError('Packed demo hash mismatch')
    checked(directory / 'dream-scrdemo.zip', DEMO_ZIP_SHA)
    checked(directory / 'upx-4.2.4-win64.zip', UPX_ZIP_SHA)
    with zipfile.ZipFile(directory / 'upx-4.2.4-win64.zip') as archive:
        tool = archive.read('upx-4.2.4-win64/upx.exe')
    if hashlib.sha256(tool).hexdigest() != UPX_EXE_SHA:
        raise ValueError('UPX executable hash mismatch')
    tool_path = directory / 'upx.exe'
    if tool_path.exists():
        checked(tool_path, UPX_EXE_SHA)
    else:
        tool_path.write_bytes(tool)
    packed_path = directory / 'ScrDemo.packed.exe'
    if packed_path.exists():
        checked(packed_path, PACKED_SHA)
    else:
        packed_path.write_bytes(packed)
    unpacked = directory / 'ScrDemo.unpacked.exe'
    if not unpacked.exists():
        run = subprocess.run([str(tool_path), '-d', '-o', str(unpacked), str(packed_path)], capture_output=True, text=True, timeout=30)
        (directory / 'upx-unpack.log').write_text(run.stdout + run.stderr)
        if run.returncode:
            raise ValueError('UPX failed; see local log. The demo must never be launched.')
    result = analyze(unpacked)
    report = OUT / 'dream-demo.json'
    if args.verify:
        if result != json.loads(report.read_bytes()):
            raise ValueError('Fresh demo analysis differs')
    else:
        report.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps({k: result[k] for k in ['recognized_demo_vmt_count', 'independent_game_class_crosschecks', 'common_native_names', 'rare_native_names_in_unpacked_image', 'demo_executed']}, indent=2))


if __name__ == '__main__':
    main()

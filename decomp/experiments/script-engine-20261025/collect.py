"""Reproducible, read-only fingerprint of the ds/TDS and x64 families."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent
TARGET = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def write(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def fingerprint():
    import pefile
    import capstone
    binary_path = ROOT / 'decomp/game/cossacks.exe'
    data = binary_path.read_bytes()
    if sha(data) != TARGET:
        raise ValueError('Reference executable hash mismatch')
    pe = pefile.PE(data=data)
    metadata_path = ROOT / 'decomp/reference/delphi_metadata.json'
    metadata = json.loads(metadata_path.read_bytes())
    if metadata['input_sha256'] != TARGET:
        raise ValueError('Metadata belongs to a different executable')
    index_path = ROOT / 'decomp/reference/native_ranges.json'
    index = json.loads(index_path.read_bytes())
    if index['snapshot']['sha256'] != TARGET:
        raise ValueError('Native index belongs to a different executable')
    selected_classes = [c for c in metadata['classes'] if c['name'].startswith(('TDS', 'TX64_', 'TDSPas'))]
    related_units = [u for u in metadata['package']['contains'] if u['name'].startswith(('ds', 'x64_'))]
    literals, provenance = [], []
    pattern = re.compile(r'(?i)copyright|https?://|www\.|dream|scripter|delphi.?script|\.pas\b|\.dpr\b')
    for match in re.finditer(rb'[\x20-\x7e]{2,}', data):
        offset = match.start()
        if offset < 8:
            continue
        value = match[0]
        # Only permanent Delphi AnsiString literals with independently encoded length.
        if struct.unpack_from('<iI', data, offset - 8) != (-1, len(value)):
            continue
        if offset + len(value) >= len(data) or data[offset + len(value)] != 0:
            continue
        address = pe.OPTIONAL_HEADER.ImageBase + pe.get_rva_from_offset(offset)
        row = {'va': f'{address:08X}', 'text': value.decode('ascii'), 'length': len(value), 'sha256': sha(value)}
        if 0x517000 <= address < 0x536300:
            literals.append(row)
        if pattern.search(row['text']):
            provenance.append(row)
    functions = [f for f in index['snapshot']['functions'] if 0x517000 <= f['ea'] < 0x536300]
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    decoder.detail = True
    selected_entries = [0x534F30, 0x5301BC, 0x52E7BC, 0x52EA54, 0x52E2F0,
                        0x52DA48, 0x52DE34, 0x52F4D4, 0x51F140, 0x51F148, 0x51F8A8]
    native_functions = {f['ea']: f for f in index['snapshot']['functions']}
    code_evidence = []
    for address in selected_entries:
        function = native_functions.get(address)
        if function:
            ranges = function['chunks']
            basis = 'Pinned native index; no source reconstruction claim'
        elif address == 0x51F140:
            ranges, basis = [[address, 0x51F146]], 'Observed six-byte constant-return helper, outside fixed index'
        elif address == 0x51F148:
            ranges, basis = [[address, 0x51F19E]], 'Bounded native inspection through RET, outside fixed index'
        elif address == 0x51F8A8:
            ranges, basis = [[address, 0x51F903]], 'TDSProgram VMT +0x54 entry; bounded inspection through RET, outside fixed index'
        else:
            raise ValueError(f'Unreviewed inspection address {address:08X}')
        chunks = []
        for low, high in ranges:
            raw = pe.get_data(low - pe.OPTIONAL_HEADER.ImageBase, high - low)
            instructions = []
            for instruction in decoder.disasm(raw, low):
                item = {'va': f'{instruction.address:08X}', 'bytes': instruction.bytes.hex(),
                        'mnemonic': instruction.mnemonic, 'operands': instruction.op_str}
                if instruction.group(capstone.CS_GRP_CALL) and instruction.operands[0].type == capstone.x86_const.X86_OP_IMM:
                    item['direct_call_target'] = f'{instruction.operands[0].imm:08X}'
                instructions.append(item)
            if sum(len(bytes.fromhex(i['bytes'])) for i in instructions) != len(raw):
                raise ValueError('Instruction decode did not consume inspection range')
            chunks.append({'low': f'{low:08X}', 'high_exclusive': f'{high:08X}',
                           'sha256': sha(raw), 'instructions': instructions})
        code_evidence.append({'entry': f'{address:08X}', 'basis': basis, 'chunks': chunks})
    imports = {imp.address: {'dll': module.dll.decode(), 'name': imp.name.decode() if imp.name else str(imp.ordinal)}
               for module in pe.DIRECTORY_ENTRY_IMPORT for imp in module.imports}
    api_thunks = []
    for address in [0x408234, 0x4081CC, 0x408454]:
        raw = pe.get_data(address - pe.OPTIONAL_HEADER.ImageBase, 6)
        if raw[:2] != b'\xff%':
            raise ValueError('Expected imported Win32 API thunk')
        iat = struct.unpack_from('<I', raw, 2)[0]
        api_thunks.append({'va': f'{address:08X}', 'bytes': raw.hex(), 'iat': f'{iat:08X}', **imports[iat]})
    return {
        'scope': 'Identity research; inspection window is not proved ownership or recovered source coverage',
        'binary_sha256': TARGET, 'metadata_sha256': sha(metadata_path.read_bytes()),
        'index_sha256': sha(index_path.read_bytes()), 'machine': pe.FILE_HEADER.Machine,
        'image_base': pe.OPTIONAL_HEADER.ImageBase,
        'inspection_window': ['00517000', '00536300'],
        'units': related_units, 'classes': selected_classes,
        'permanent_ansi_literals_in_window': literals,
        'provenance_literals_in_entire_image': provenance,
        'indexed_functions_in_window': [{k: f[k] for k in ('ea', 'size', 'name', 'chunks')} for f in functions],
        'code_evidence': code_evidence, 'win32_api_thunks': api_thunks,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('action', choices=['fingerprint', 'verify', 'rpc'])
    parser.add_argument('--config', type=Path)
    parser.add_argument('--label')
    args, command = parser.parse_known_args()
    if args.action in ('fingerprint', 'verify'):
        if command:
            parser.error('Unexpected arguments: ' + ' '.join(command))
        result = fingerprint()
        path = OUT / 'fingerprint.json'
        if args.action == 'verify':
            if result != json.loads(path.read_bytes()):
                raise ValueError('Fresh native fingerprint differs from committed evidence')
        else:
            write(path, result)
        print(json.dumps({'action': args.action, 'classes': len(result['classes']), 'units': len(result['units']),
                          'literal_count': len(result['permanent_ansi_literals_in_window']),
                          'indexed_functions_in_window': len(result['indexed_functions_in_window'])}))
        return
    if not args.config or not args.label or not re.fullmatch(r'[a-z0-9-]+', args.label):
        raise ValueError('RPC requires a local config and safe evidence label')
    config = json.loads(args.config.read_bytes())
    if not all(config.get(key) for key in ('uv', 'ghidra_rpc_dir', 'ghidra_project')):
        raise ValueError('Use a setup --install-rpc configuration with uv, ghidra_rpc_dir and ghidra_project')
    if command[:1] == ['--']:
        command = command[1:]
    if not command:
        raise ValueError('Missing read-only ghidra-rpc command')
    if command[0] not in ('status', 'metadata', 'decompile', 'disassemble', 'xrefs-to', 'xrefs-from', 'symbols', 'strings', 'basic-blocks', 'read-bytes'):
        raise ValueError('Command is outside this read-only investigation')
    cmd = [config['uv'], 'run', '--frozen', 'ghidra-rpc', *command, '--project', config['ghidra_project']]
    result = subprocess.run(cmd, cwd=config['ghidra_rpc_dir'], capture_output=True, text=True,
                            encoding='utf-8', errors='replace', timeout=65)
    raw = json.loads(result.stdout)
    write(OUT / 'rpc' / (args.label + '.json'), raw)
    if result.returncode or not raw.get('ok'):
        raise RuntimeError(result.stdout + result.stderr)
    print(json.dumps(raw, ensure_ascii=False))


if __name__ == '__main__':
    main()

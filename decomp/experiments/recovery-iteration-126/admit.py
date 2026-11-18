"""Enroll unchanged leaf recipes backed by three successful historical full builds."""
import argparse
import json
from pathlib import Path
import re
import struct
import sys

from baseline import HERE, ROOT, SHA, task_identity
sys.path.insert(0, str(ROOT / 'decomp/experiments/validation-cache-54'))
from store import Store, ENC

NONCES = ('b6ebac1358aa490eafd34e0f3b228d30', '5e81e4ea5fa3469aadd1caaa23d36f71',
          'f2469c39d1a54cd0ac6648a9aad0dee8')
IMAGE = '1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040'


def product(kind, files):
    if kind == 'assembly':
        return SHA(files['chunk.bin'])
    raw = files['image.bin']
    pe = struct.unpack_from('<I', raw, 60)[0]
    if raw[pe:pe+4] != b'PE\0\0':
        raise ValueError('Invalid carrier PE')
    count = struct.unpack_from('<H', raw, pe+6)[0]
    first = pe + 24 + struct.unpack_from('<H', raw, pe+20)[0]
    executable = []
    for i in range(count):
        pos = first + i*40
        if struct.unpack_from('<I', raw, pos+36)[0] & 0x20000000:
            rva, size, offset = struct.unpack_from('<III', raw, pos+12)
            if offset+size > len(raw):
                raise ValueError('Truncated executable section')
            executable.append((raw[pos:pos+8].hex(), rva, SHA(raw[offset:offset+size])))
    if not executable:
        raise ValueError('No executable sections')
    symbols = normalized_map(files['symbols.map'])
    return SHA(ENC([executable, SHA(symbols)]))


def normalized_map(data):
    data = re.sub(rb'(?i)([\\/]\.local[\\/]dp-)[0-9a-f]{8}([\\/])', rb'\1<alias>\2', data)
    # DCC prints its temporary filename on a standalone line. No MAP table
    # entry (address/public/line number) matches this anchored substitution.
    return re.sub(rb'(?im)^([A-Z]:[^\r\n]*[\\/]dtf)[0-9a-f]+(\.tmp)(?=\r?$)', rb'\1<temp>\2', data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cache', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    cache = Store(args.cache)
    receipts = {}
    for path in (ROOT / '.local/p123').glob('validation-*/.local/baseline95/current.json'):
        data = json.loads(path.read_bytes())
        if data['request_nonce'] in NONCES:
            if data['sha256'] != IMAGE or not data['whole_file_byte_exact']:
                raise ValueError('Wrong reference checkpoint')
            receipts[data['request_nonce']] = (path, data)
    result = dict(schema=1, checkpoints=list(NONCES))
    for kind, task in [('compile','compiler'), ('assembly','assembly')]:
        snapshots = []
        for nonce in NONCES:
            path, summary = receipts[nonce]
            end = path.stat().st_mtime
            values = {}
            for directory in (cache.root / 'entries' / kind).iterdir():
                receipt = directory / 'receipt.json'
                if not receipt.is_file() or not end-summary['seconds']-1 <= receipt.stat().st_mtime <= end:
                    continue
                inputs = json.loads(receipt.read_bytes())['payload']['inputs']
                key = cache.key(kind, inputs)
                if key != directory.name:
                    raise ValueError('Invalid cache key')
                verified = cache.read(directory, kind, key, inputs)
                if verified is None:
                    raise ValueError('Invalid authenticated leaf')
                implementation = SHA(ENC(inputs['context']['implementation']))
                if result.setdefault('producer_inventory', implementation) != implementation:
                    raise ValueError('Different producer implementation in enrollment')
                label = task_identity(inputs[task], cache.root / 'workspaces/edit/recovered', ENC)
                if label in values:
                    raise ValueError('Overlapping historical receipts')
                values[label] = product(kind, verified[1])
            if len(values) != summary['cache_events'][kind+':miss']['count']:
                raise ValueError('Incomplete historical artifact set')
            snapshots.append(values)
        result[kind] = sorted(k for k,v in snapshots[0].items() if all(s.get(k)==v for s in snapshots[1:]))
        print(kind, len(result[kind]), flush=True)
    with args.output.open('x', encoding='utf-8', newline='\n') as out:
        out.write(json.dumps(result, indent=2)+'\n')


if __name__ == '__main__':
    main()


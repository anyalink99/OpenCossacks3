"""Small survey inputs; fresh source/MAP/CFG proofs remain authoritative.

The survey image only supplied old symbol names and operand positions. Keeping
these inputs avoids committing executable probes and copies of their sources.
"""
import argparse
import base64
import collections
import hashlib
import json
import re
from pathlib import Path


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def original_source(path, record):
    """Reconstruct the pinned upstream input using explicit inverse edits."""
    raw = Path(path).read_bytes()
    if sha(raw) != record['adapted_sha256']:
        raise ValueError('Adapted source changed: ' + str(path))
    for edit in reversed(record['inverse_edits']):
        raw = raw[:edit['start']] + base64.b64decode(edit['original']) + raw[edit['end']:]
    if sha(raw) != record['original_sha256']:
        raise ValueError('Upstream source reconstruction differs: ' + str(path))
    return raw


def reference_keys(record):
    return {tuple(row['key']): row['address'] for row in record['symbols']}


def snapshot(dll, mapped, roots, source_directory):
    """Extract only survey symbols/operands consumed by the recovery proof."""
    import ghidra_rpc_pilot as p
    from address_link import address_fields, decode
    from library_batch import map_entries
    raw = Path(dll).read_bytes()
    map_raw = Path(mapped).read_bytes()
    pe = p.load_pe(raw)
    groups = collections.defaultdict(list)
    for row in map_entries(map_raw.decode(), pe):
        groups[(row['segment'], row['symbol'])].append(row['address'])
    wanted = {root['finding']['probe_address'] for root in roots}
    wanted.update(ref['target'] for root in roots for ref in root['finding']['probe_references'])
    constants = set()
    for source in Path(source_directory).glob('*.pas'):
        for match in re.finditer(r'(?im)^\s*(\w+)\s*:\s*(\w+)\s*=', source.read_text(encoding='latin-1')):
            constants.add(source.stem + '.' + match[1])
    symbols = []
    for (segment, name), addresses in groups.items():
        for ordinal, address in enumerate(sorted(addresses)):
            if address in wanted or (segment == 2 and name in constants):
                symbols.append({'key': [segment, name, ordinal], 'address': address})
    fields = {}
    for root in roots:
        finding = root['finding']; at = finding['probe_address']
        fields[str(at)] = [field.target for field in address_fields(
            decode(p.image_bytes(pe, at, finding['size']), at), at, pe)]
    return {'probe_sha256': sha(raw), 'map_sha256': sha(map_raw),
            'symbols': symbols, 'field_targets': fields,
            'scope': 'Survey attribution only. Complete fresh compiler/native byte, CFG, metadata and relocation proofs are still required.'}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('dll'); parser.add_argument('map')
    parser.add_argument('selection'); parser.add_argument('label')
    parser.add_argument('sources'); parser.add_argument('output')
    args = parser.parse_args()
    selection = json.loads(Path(args.selection).read_bytes())
    group = next(g for g in selection['groups'] if g['label'] == args.label)
    Path(args.output).write_text(json.dumps(snapshot(args.dll, args.map, group['roots'], args.sources), indent=2) + '\n', encoding='utf-8')

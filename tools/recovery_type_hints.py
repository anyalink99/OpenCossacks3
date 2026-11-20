"""Preview portable, evidence-pinned register or stack annotations for one x86 instruction."""

import argparse
import json
from pathlib import Path

from proof_diagnostics import ROOT, explain, sha


def site_key(image, site, location):
    return json.dumps([image, site, location], sort_keys=True, separators=(',', ':'))


def validate(root, entry):
    source = entry['evidence']
    path = source['path']
    result = explain(root, path, entry['body'])
    if result['inputs'][0]['sha256'] != source['sha256']:
        raise ValueError('Type hint evidence changed: '+path)
    native = (result['sides'] or {}).get('native')
    if not native or native['module']['sha256'] != entry['image_sha256']:
        raise ValueError('Type hint belongs to a different image')
    at = entry['site']
    matches = [i for i in native['instructions'] if i['va'] == at]
    if len(matches) != 1 or sha(bytes.fromhex(matches[0]['hex'])) != entry['instruction_sha256']:
        raise ValueError('Type hint instruction changed or is absent')
    ins = matches[0]
    location = entry['location']
    if location.keys() == {'kind', 'name'} and location['kind'] == 'register_read':
        present = location['name'] in ins['registers_read']
    elif location.keys() == {'kind', 'name'} and location['kind'] == 'register_written':
        present = location['name'] in ins['registers_written']
    elif location.keys() == {'kind', 'base', 'displacement', 'width'} and location['kind'] == 'stack_operand':
        present = any(all(op.get(k) == location[k] for k in ('base', 'displacement', 'width'))
                      for op in ins['stack_accesses'])
    else:
        raise ValueError('Unknown type hint location')
    if not present:
        raise ValueError('Type hint location is absent from the instruction')
    return site_key(entry['image_sha256'], at, location)


def preview(root, hints, annotations):
    if hints['schema'] != 'instruction-type-hints-v1':
        raise ValueError('Unsupported type hint schema')
    decisions = []
    pending = dict(annotations)
    known = set()
    for entry in hints['entries']:
        key = validate(root, entry)
        if key in known:
            raise ValueError('Duplicate type hint location')
        known.add(key)
        current = annotations.get(key)
        wanted = dict(type=entry['type'], evidence=entry['evidence'])
        if current is None:
            status = 'apply'
            pending[key] = wanted
        else:
            status = 'unchanged' if current == wanted else 'conflict'
        decisions.append(dict(key=key, site=entry['site'], status=status, current=current, proposed=wanted))
    return dict(decisions=decisions, annotations=pending, source_credit=0)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('hints', type=Path)
    parser.add_argument('--annotations', type=Path, help='Current annotation sidecar JSON')
    parser.add_argument('--out', type=Path, help='Write a new sidecar, preserving conflicts')
    args = parser.parse_args()
    hints = json.loads(args.hints.read_bytes())
    annotations = json.loads(args.annotations.read_bytes()) if args.annotations else {}
    result = preview(ROOT, hints, annotations)
    if args.out:
        with args.out.open('x', encoding='utf8', newline='\n') as stream:
            json.dump(result['annotations'], stream, indent=2)
            stream.write('\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()

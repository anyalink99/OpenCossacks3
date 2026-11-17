"""Small failure summaries and append-only evidence-based deferred-work notes."""
import argparse
import hashlib
import json
from pathlib import Path
import sys


def evidence(root, names):
    result = {}
    for name in names:
        path = (root / name).resolve()
        path.relative_to(root)
        result[path.relative_to(root).as_posix()] = hashlib.sha256(path.read_bytes()).hexdigest()
    if not result:
        raise ValueError('At least one concrete evidence file required')
    return result


def compact(report):
    return dict(source_credit=0, matches=len(report.get('functions', [])),
                full_matched_bytes=sum(q.get('size', 0) for q in report.get('functions', [])),
                failures=[{key: row[key] for key in ['va', 'symbol', 'error', 'compiled_size', 'native_size'] if key in row}
                          for row in report.get('deferred', [])])


def gate(rows, va, current):
    previous = next((row for row in reversed(rows) if row['va'] == va), None)
    return previous is None or previous['evidence'] != current


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='action', required=True)
    summary = sub.add_parser('summary')
    summary.add_argument('report', type=Path)
    for action in ['defer', 'gate']:
        command = sub.add_parser(action)
        command.add_argument('--journal', required=True, type=Path)
        command.add_argument('--va', required=True)
        command.add_argument('--evidence', required=True, action='append')
        if action == 'defer':
            command.add_argument('--reason', required=True)
            command.add_argument('--needed', required=True, help='Concrete missing fact needed to reopen')
    compare = sub.add_parser('compare-environment')
    compare.add_argument('before', type=Path)
    compare.add_argument('after', type=Path)
    args = parser.parse_args()
    if args.action == 'summary':
        print(json.dumps(compact(json.loads(args.report.read_bytes())), indent=2))
        return
    if args.action == 'compare-environment':
        before, after = [json.loads(path.read_bytes()) for path in (args.before, args.after)]
        print(json.dumps(dict(changed_names=sorted(name for name in before.keys() | after.keys()
                                                  if before.get(name) != after.get(name)),
                              values_disclosed=False, cache_exclusions_changed=False), indent=2))
        return
    root = Path.cwd().resolve()
    journal = args.journal.resolve()
    journal.relative_to(root / '.local')
    rows = [json.loads(line) for line in journal.read_text().splitlines()] if journal.exists() else []
    current = evidence(root, args.evidence)
    va = f'{int(args.va, 16):08X}'
    if args.action == 'gate':
        allowed = gate(rows, va, current)
        print(json.dumps(dict(allowed=allowed, va=va, source_credit=0,
                              note='Changed bytes are a reopening prerequisite, not proof of ABI or ownership.')))
        if not allowed:
            raise SystemExit(2)
    else:
        journal.parent.mkdir(parents=True, exist_ok=True)
        with journal.open('a', encoding='utf-8') as stream:
            stream.write(json.dumps(dict(va=va, evidence=current, reason=args.reason,
                                         needed=args.needed, source_credit=0)) + '\n')


if __name__ == '__main__':
    main()

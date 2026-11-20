"""Run five local recovery experiments in dependency order."""

import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def save(directory, name, obj):
    with (directory/(name+'.json')).open('x', encoding='utf8', newline='\n') as stream:
        stream.write(json.dumps(obj, indent=2)+'\n')


def run(directory):
    from accepted_witness_index import run as witnesses
    evidence = witnesses()
    save(directory, 'witnesses', evidence)
    print('Witnesses', len(evidence['witnesses']), evidence['strict_bytes'], flush=True)

    from signature_lookup import run as signatures
    matches = signatures()
    save(directory, 'signatures', matches)
    print('Signatures', matches['moved']['unique_correct'], matches['totals']['shape_neighbors']['top5'], flush=True)

    from stack_and_hints import run_stack, run_hints
    stack = run_stack()
    save(directory, 'stack', stack)
    print('Stack reports', len(stack['cases']), flush=True)

    hints, decisions = run_hints()
    save(directory, 'type-hints', hints)
    save(directory, 'type-hint-checks', decisions)
    print('Type hint refusals', len(decisions['rejected']), flush=True)

    from delphi_variants import run as variants
    compiler = variants(directory)
    save(directory, 'delphi-variants', compiler)
    print('Delphi compilations', compiler['total_compilations'], flush=True)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('output', type=Path)
    target = parser.parse_args().output.resolve()
    if not target.is_relative_to(ROOT/'.local') or target == ROOT/'.local':
        parser.error('Select a new directory under .local')
    target.mkdir(parents=True)
    run(target)

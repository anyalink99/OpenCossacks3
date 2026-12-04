"""Cheap, conservative checks before a fresh recovery proof or full EXE."""
import argparse
import json
import subprocess
from pathlib import Path

from recovery_coordination import Repository, Refusal
from recovery_dcu_retirement_v2 import normalize_previous  # v2: System helpers @Name == _Name (v1 is pinned)
from recovery_unicode_transition import normalize_unicode_previous
import recovery_source_revision_v3 as source_revision  # v3 (owner decision Q-ANONI3, 2026-12-04): v2 (SHA-pinned: v1 + chained revisions) + fully retired layers
import recovery_source_extension as source_extension  # v1 (RULES4): accepted rows grown by freshly proved bytes
import recovery_source_absorption as source_absorption  # v1 (wave 13, Q-EXECC-1): accepted fragment rows inside a fresh whole routine

# Versioned narrative paths from validation-policy-80 and fast119.  A new
# documentation path needs an explicit review before it can rebind a receipt.
NARRATIVE = frozenset({
    'README.md', 'decomp/README.md', 'AGENTS.md', 'CONTRIBUTING.md',
    'DEVELOPMENT_DIRECTION.md', '.agents/skills/cossacks-recovery/SKILL.md',
    'PROGRESS.md', 'RECOVERY_WORKFLOW.md', 'docs/RECOVERY_HISTORY.md',
    'docs/RESEARCH_GUIDE.md', 'docs/VALIDATION.md',
    'decomp/recovered/FAST_RECOVERY_20261115.md',
    'decomp/recovered/VCL110.md', 'decomp/recovered/VCL114.md',
    'decomp/recovered/VCL116.md',
})


def tree(repo, ref):
    result = {}
    for record in repo.git('ls-tree', '-rz', ref).stdout.encode().split(b'\0'):
        if not record:
            continue
        meta, name = record.split(b'\t', 1)
        mode, kind, oid = meta.split()
        result[name.decode()] = (mode.decode(), kind.decode(), oid.decode())
    return result


def documentation_only(repo, old, new):
    before, after = tree(repo, old), tree(repo, new)
    return all(before.get(path) == after.get(path)
               for path in before.keys() | after.keys() if path not in NARRATIVE)


def interval(function):
    lo, size = function['va'], function['size']
    if not isinstance(lo, int) or not isinstance(size, int) or size <= 0:
        raise Refusal('invalid_interval', 'Installed function needs a positive native VA/size')
    return lo, lo + size


def overlaps(left, right):
    return left[0] < right[1] and right[0] < left[1]


def inspect_project(repo, base, project):
    old = repo.json_at(base, 'decomp/recovered/project.json')
    try:
        old = normalize_unicode_previous(old, project)
        old = normalize_previous(old, project)
        old = source_extension.normalize_previous(old, project)  # first: v1 then sees only its own retirements
        old = source_absorption.normalize_previous(old, project)  # absorbed rows leave their earlier layers too
        old = source_revision.normalize_previous(old, project)
    except (KeyError, TypeError, ValueError) as error:
        raise Refusal('manifest_prefix_changed', str(error)) from error
    prior = old['pascal_layers']
    layers = project['pascal_layers']
    if project['pascal'] != old['pascal'] or layers[:len(prior)] != prior:
        raise Refusal('manifest_prefix_changed', 'Previously installed Pascal layers changed or were reordered')
    additions = layers[len(prior):]
    installed = [(interval(f), layer.get('origin'), layer.get('module', '?'))
                 for layer in [old['pascal'], *prior] for f in layer.get('functions', [])]
    fresh = []
    symbols = {}
    for layer in additions:
        # C source layers (Borland C++ 5.6 objects linked by OMF fixup replay) are fresh source
        # compiles too; stock DCU, ASM and byte containers stay refused.
        if layer.get('origin') != 'recovered_pascal' and not (
                layer.get('origin') == 'recovered_c' and layer.get('compiler_profile') in ('bcc56-omf-replay-v1', 'bcc50-zlib104-omf-replay-v1')):
            raise Refusal('source_credit', 'New layer must declare recovered_pascal or a recovered_c source profile, not stock DCU or ASM')
        for f in layer.get('functions', []):
            bounds = interval(f)
            for previous, origin, module in [*installed, *fresh]:
                if overlaps(bounds, previous):
                    raise Refusal('installed_overlap',
                                  f'{bounds[0]:08X} overlaps {origin or "existing"} layer {module}')
            proof = f.get('link_proof', {})
            if not isinstance(proof.get('compiled_va'), int):
                raise Refusal('map_binding_missing',
                              f'{bounds[0]:08X} needs an explicit compiled VA binding')
            symbol = f.get('map_symbol', f.get('unit', '') + '.' + f.get('name', '')).casefold()
            if symbol in symbols and symbols[symbol] == proof['compiled_va']:
                raise Refusal('ambiguous_map_binding',
                              f'Duplicate MAP symbol {symbol} has the same compiled VA')
            symbols[symbol] = proof['compiled_va']
            fresh.append((bounds, layer['origin'], layer.get('module', '?')))
    return additions, fresh


def installed_labels(project, additions):
    """Ledger proof-source labels of the layers this candidate appends (set0 is project['pascal'])."""
    first = len(project['pascal_layers']) - len(additions) + 1
    return frozenset(f'recovered/project.json:set{first + i}' for i in range(len(additions)))


def reused_entry(before, after, labels):
    """An accepted entry may only gain proof sources naming newly appended installed layers.

    This installs an already accepted body without new credit: its VA, ranges and
    indexed ranges stay identical and no earlier proof source is dropped.
    """
    if not labels or after is None or {k: v for k, v in after.items() if k != 'proof_sources'} != \
            {k: v for k, v in before.items() if k != 'proof_sources'}:
        return False
    old, new = before['proof_sources'], after['proof_sources']
    added = set(new) - set(old)
    return set(old) <= set(new) and bool(added) and added <= labels and new == sorted(new)


def inspect_ledger(repo, base, ledger, fresh, labels=frozenset(), revised=None, extended=None, absorbed=None):
    old = repo.json_at(base, 'recovery/accepted.json')
    if any(ledger[key] != old[key] for key in ('binary_sha256', 'index_sha256', 'denominator')):
        raise Refusal('native_inputs_changed', 'Native image, index or denominator differs from accepted base')
    if not set(old.get('experiments', [])) <= set(ledger.get('experiments', [])):
        raise Refusal('proof_assignment_changed', 'Accepted experiment removed')
    for report, script in old.get('experiment_verifiers', {}).items():
        if ledger.get('experiment_verifiers', {}).get(report) != script:
            raise Refusal('proof_assignment_changed', f'Accepted verifier changed: {report}')
    # A newly registered experiment with its own fresh verifier may also label reused entries.
    verifiers = ledger.get('experiment_verifiers', {})
    labels = frozenset(labels) | {report for report in set(ledger.get('experiments', [])) - set(old.get('experiments', []))
                                  if report in verifiers} if labels else frozenset()
    current = {f['va']: f for f in ledger['functions']}
    if len(current) != len(ledger['functions']):
        raise Refusal('ledger_overlap', 'Duplicate accepted VA')
    for f in old['functions']:
        if (current.get(f['va']) != f and not reused_entry(f, current.get(f['va']), labels)
                and not source_revision.revised_entry(f, current.get(f['va']), revised or {}, labels)
                and not source_extension.extended_entry(f, current.get(f['va']), extended or {}, labels)
                and not source_absorption.absorbed_entry(f, current, absorbed or {}, labels)):
            raise Refusal('ledger_prefix_changed', f'Accepted ledger entry {f["va"]:08X} changed')
    intervals = sorted((lo, hi, f['va']) for f in ledger['functions'] for lo, hi in f['ranges'])
    for index, (lo, hi, va) in enumerate(intervals):
        if not 0 <= lo < hi <= 0x100000000 or (index and intervals[index - 1][1] > lo):
            raise Refusal('ledger_overlap', f'Invalid or overlapping accepted interval at {va:08X}')
    for bounds, _, _ in fresh:
        if not any(lo <= bounds[0] and bounds[1] <= hi
                   for f in ledger['functions'] for lo, hi in f['ranges']):
            raise Refusal('ledger_missing', f'Installed interval {bounds[0]:08X} absent from ledger')
    return len(old['functions'])


def preflight(repo, base):
    from project_manifest import ensure, check, INDEX
    ensure(repo.root / 'decomp/recovered')
    if (repo.root / 'decomp/recovered' / INDEX).exists():
        check(repo.root / 'decomp/recovered')
    project = json.loads((repo.root / 'decomp/recovered/project.json').read_bytes())
    ledger = json.loads((repo.root / 'recovery/accepted.json').read_bytes())
    additions, fresh = inspect_project(repo, base, project)
    try:
        before = repo.json_at(base, 'decomp/recovered/project.json')
        extended = source_extension.retirements(before, project)
        extended_base = source_extension.normalize_previous(before, project)  # absorption sees what extension left
        absorbed = source_absorption.retirements(extended_base, project)
        revised = source_revision.retirements(source_absorption.normalize_previous(extended_base, project), project)
    except (KeyError, TypeError, ValueError) as error:
        raise Refusal('manifest_prefix_changed', str(error)) from error
    prior = inspect_ledger(repo, base, ledger, fresh, installed_labels(project, additions), revised, extended, absorbed)
    return {'base': base, 'new_layers': len(additions), 'new_installed_bodies': len(fresh),
            'old_ledger_bodies_preserved': prior, 'source_revisions': len(revised), 'source_extensions': len(extended),
            'source_absorptions': len(absorbed),
            'passed': True}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repo', type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument('--base', default='origin/main')
    args = parser.parse_args()
    print(json.dumps(preflight(Repository(args.repo), args.base), indent=2))


if __name__ == '__main__':
    try:
        main()
    except Refusal as error:
        print(json.dumps({'passed': False, 'code': error.code, 'message': str(error)}))
        raise SystemExit(2)

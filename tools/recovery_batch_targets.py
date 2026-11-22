"""Native intervals consumed by a recovery producer, expressed as half-open VAs."""
import json
import hashlib
from bisect import bisect_left
from pathlib import Path

from recovery_coordination import Refusal


def merge_ranges(ranges):
    merged = []
    for start, end in sorted(ranges):
        if merged and start <= merged[-1][1]:
            merged[-1][1] = max(merged[-1][1], end)
        else:
            merged.append([start, end])
    return merged


def overlap_lookup(targets):
    spans = merge_ranges(span for target in targets for span in target['ranges'])
    starts = [lo for lo, hi in spans]
    entries = {target['va'] for target in targets}
    def intersects(target):
        if target['va'] in entries:
            return True
        for lo, hi in target['ranges']:
            i = bisect_left(starts, hi)
            if i and lo < spans[i-1][1]:
                return True
        return False
    return intersects


def address(value):
    if type(value) is not int or not 0 <= value <= 2**32:
        raise Refusal('invalid_range', 'Expected an unsigned native address')
    return value


def normalize(rows):
    by_va = {}
    for row in rows:
        va = address(row['va'])
        intervals = []
        for pair in row['ranges']:
            lo, hi = map(address, pair)
            if hi <= lo:
                raise Refusal('invalid_range', 'Empty or reversed native range')
            intervals.append([lo, hi])
        if not any(lo <= va < hi for lo, hi in intervals):
            raise Refusal('invalid_range', f'No interval contains the entry {va:08X}')
        by_va.setdefault(va, []).extend(intervals)
    if not by_va:
        raise Refusal('empty_batch', 'Declare at least one native target')
    return [dict(va=va, ranges=merge_ranges(spans)) for va, spans in sorted(by_va.items())]


def read_batch(repo, path, *, input_hashes=None):
    """Accept actual carrier candidates, flat cases, or explicit multi-chunk targets."""
    path = Path(path)
    raw = path.read_bytes()
    if input_hashes is not None and hashlib.sha256(raw).hexdigest() != input_hashes.get(path.relative_to(repo.root).as_posix()):
        raise Refusal('batch_changed', 'Batch inputs changed before reservation')
    doc = json.loads(raw)
    if isinstance(doc, list):
        rows = doc
    elif 'carriers' in doc:
        rows = [r for carrier in doc['carriers'].values() for r in carrier['candidates']]
    else:
        rows = doc['targets']
    targets, indexed = [], []
    for row in rows:
        va = address(row['va'])
        if 'ranges' in row:
            targets.append(dict(va=va, ranges=row['ranges']))
        elif 'size' in row:
            targets.append(dict(va=va, ranges=[[va, va + address(row['size'])]]))
        else:
            indexed.append(format(va, 'x'))
    if indexed:
        targets.extend(repo.targets(indexed))
    return normalize(targets)


def producer_targets(repo, command, manifest=None, *, input_hashes=None):
    # Existing install verifiers read cases.json adjacent to their script.
    # A caller-supplied manifest cannot replace or narrow these actual inputs.
    paths = set()
    if manifest:
        paths.add((repo.root / manifest).resolve())
    for arg in command:
        if not isinstance(arg, (str, Path)) or not str(arg).endswith('.py'):
            continue
        script = (repo.root / arg).resolve()
        if not script.is_file():
            continue
        for filename in ('cases.json', 'recovery-targets.json'):
            path = script.with_name(filename)
            if path.is_file():
                paths.add(path)
        if script.name == 'verify.py' and '--install' in command and not paths:
            raise Refusal('batch_required', 'Install requires the complete native target manifest')
    try:
        return normalize(row for path in sorted(paths) for row in read_batch(repo,path,input_hashes=input_hashes)) if paths else None
    except (KeyError, TypeError, ValueError) as error:
        raise Refusal('invalid_batch', f'Invalid native target manifest: {error}') from error


def admit_unpublished(repo, claim, bodies):
    """Allow exact historical replays; reserve every fresh strict trial."""
    base, _ = repo.fetch()
    historical = {t['va']:t['ranges'] for t in repo.accepted(base)['functions']}
    missing = [dict(va=r['va'],ranges=[[r['va'],r['va']+r['size']]]) for r in bodies
               if historical.get(r['va']) != [[r['va'],r['va']+r['size']]]]
    if missing:
        if not claim:
            raise Refusal('claim_required','Strict trials on unpublished functions require --claim')
        repo.admit([claim],missing)

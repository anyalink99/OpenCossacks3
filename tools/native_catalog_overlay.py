"""Read a derived catalog delta while preserving the historical pinned catalog."""
from hashlib import sha256
import json
from pathlib import Path


CATALOG = Path('decomp/reference/native_index_v2.json')
OVERLAY = Path('decomp/reference/native_index_sysutils_overlay_v1.json')
GROWTH = Path('decomp/reference/native_index_recovery_overlay_v2.json')


def require(condition, message):
    if not condition:
        raise ValueError(message)


def load(root):
    raw = (root / CATALOG).read_bytes()
    base = json.loads(raw)
    growth = root / GROWTH
    if growth.is_file():
        delta = json.loads(growth.read_bytes())
        require(delta['schema'] == 2 and delta['base_sha256'] == sha256(raw).hexdigest(),
                'Catalog growth targets a different historical input')
        rows = {row['va']: row for row in base['rows']}
        changes = {row['va']: row for row in delta['rows']}
        require(len(changes) == len(delta['rows']) and
                all(row['ownership_status'] == 'accepted_owner' for row in changes.values()),
                'Invalid accepted catalog growth')
        rows.update(changes)
        return dict(base, input_sha256=delta['input_sha256'],
                    rows=[rows[va] for va in sorted(rows)], accepted_overlay=delta['accepted_overlay'])
    path = root / OVERLAY
    if not path.is_file():
        return base
    overlay = json.loads(path.read_bytes())
    require(overlay['schema'] == 1 and overlay['base_sha256'] == sha256(raw).hexdigest(),
            'Catalog overlay targets a different historical input')
    changed = {row['va']: row for row in overlay['rows']}
    require(len(changed) == len(overlay['rows']) and changed.keys() == {0x40ECEC, 0x411198},
            'Catalog overlay must cover exactly the two SysUtils slots')
    require(changed.keys() <= {row['va'] for row in base['rows']}, 'Catalog overlay introduces a new entry')
    ledger = 'recovery/accepted.json'
    return dict(base, input_sha256={**base['input_sha256'], ledger: overlay['ledger_sha256']},
                rows=[changed.get(row['va'], row) for row in base['rows']],
                accepted_overlay=overlay['accepted_overlay'])


def load_verified(root):
    data = load(root)
    require(data.get('schema') == 2, 'Unsupported native index schema')
    for path, expected in data['input_sha256'].items():
        require(sha256((root / path).read_bytes()).hexdigest() == expected,
                'Stale native index input: ' + path)
    return data


def catalog_main(options, root, remote, main):
    import native_index

    forwarding = dict(remote=remote, main=main) if '--evidence' in options else {}
    if not (root / OVERLAY).is_file():
        return native_index.main(options, root=root, **forwarding)
    import candidate_evidence

    index_loader, evidence_loader = native_index.load_index, candidate_evidence.load_index
    native_index.load_index = candidate_evidence.load_index = load_verified
    try:
        return native_index.main(options, root=root, **forwarding)
    finally:
        native_index.load_index, candidate_evidence.load_index = index_loader, evidence_loader

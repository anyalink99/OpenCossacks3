"""Verify the Pascal projection of the exact project.json snapshot read by the carrier."""
import json
from pathlib import Path

import project_manifest as manifest


def for_carrier(project, full_hash, cache_root):
    full = None

    def current():
        nonlocal full
        if full is None:
            raw = manifest.safe_path(project, manifest.LEGACY).read_bytes()
            manifest.require(manifest.sha(raw) == full_hash, 'project.json changed during carrier preparation')
            full = json.loads(raw)
        return full

    if not (project / manifest.INDEX).is_file():
        return {'pascal': current()['pascal']}, 'full_legacy'

    projected, expanded_hash = manifest.pascal_parts(project)
    from retry_inputs import Store

    # Certify what the actual monolith contains, independently of claims in the bundle or generated-file stamp.
    def attest():
        value = current()
        return dict(expanded=manifest.sha(manifest.canonical(value)),
                    pascal=manifest.sha(manifest.canonical(value['pascal']))), {}

    key = dict(raw_sha256=full_hash, reader=manifest.sha(Path(__file__).read_bytes()),
               format_reader=manifest.sha(Path(manifest.__file__).read_bytes()))
    try:
        store = Store(cache_root)
    except (OSError, ValueError):
        store = None
    if store is None:
        witness, _ = attest()
        mode = 'verified_uncached'
    else:
        try:
            witness, _, hit = store.get('pascal-view', key, attest)
            mode = 'verified_hit' if hit else 'verified_cold'
        except OSError:
            witness, _ = attest()
            mode = 'verified_uncached'
    if witness['expanded'] != expanded_hash:
        # A local edit or stale index: keep the ordinary reader's current input and receipt checks.
        return {'pascal': current()['pascal']}, 'full_manifest_differs'
    manifest.require(manifest.sha(manifest.canonical(projected)) == witness['pascal'],
                     'Pascal projection differs from project.json')
    return {'pascal': projected}, mode

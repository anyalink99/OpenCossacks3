"""Checkpoint catalog verification with the versioned accepted-owner generator.

Mirrors the SysUtils transition wrapper but regenerates the effective catalog
with ``generate.py`` version 2. The historical catalog and the historical
20261116 generator must both stay unchanged.
"""
import hashlib
import importlib.util

GENERATOR = 'decomp/experiments/native-index-integration-20261122/generate.py'
HISTORICAL = 'decomp/experiments/native-index-integration-20261116/generate.py'


def extend_verify(original, policy):
    from native_catalog_overlay import CATALOG, GROWTH, load, require

    def verify(root, base, head):
        from pathlib import Path

        root = Path(root)
        previous, current = policy.tree(base, root), policy.tree(head, root)
        if GENERATOR not in current:
            return original(root, base, head)
        path = CATALOG.as_posix()
        require(path in previous and previous[path] == current.get(path), 'Historical catalog changed')
        require(previous.get(HISTORICAL) == current.get(HISTORICAL), 'Historical discovery generator changed')
        require(GROWTH.as_posix() in current, 'Accepted catalog growth missing')
        spec = importlib.util.spec_from_file_location('_catalog_generator_v2', root / GENERATOR)
        generator = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(generator)
        expanded = generator.ENC(load(root))
        require(expanded == generator.ENC(generator.generate()), 'Effective discovery catalog differs from exact generation')
        return dict(path=path, sha256=hashlib.sha256(expanded).hexdigest(), overlay=GROWTH.as_posix(),
                    generator=GENERATOR, generator_blob=current[GENERATOR], historical_generator=HISTORICAL,
                    source_credit=0)

    return verify

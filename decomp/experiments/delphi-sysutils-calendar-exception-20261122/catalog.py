"""Regenerate and compare the effective catalog without changing historical pins."""
import hashlib
import importlib.util


def extend_verify(original, policy):
    from native_catalog_overlay import CATALOG, GROWTH, OVERLAY, load, require

    def verify(root, base, head):
        from pathlib import Path

        root = Path(root)
        previous, current = policy.tree(base, root), policy.tree(head, root)
        if OVERLAY.as_posix() not in current:
            return original(root, base, head)
        path = CATALOG.as_posix()
        require(path in previous and previous[path] == current.get(path), 'Historical catalog changed')
        producer = 'decomp/experiments/native-index-integration-20261116/generate.py'
        require(previous.get(producer) == current.get(producer), 'Discovery generator changed')
        spec = importlib.util.spec_from_file_location('_sysutils_catalog_generator', root / producer)
        generator = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(generator)
        expanded = generator.ENC(load(root))
        require(expanded == generator.ENC(generator.generate()), 'Effective discovery catalog differs from exact generation')
        active_overlay = GROWTH if GROWTH.as_posix() in current else OVERLAY
        return dict(path=path, sha256=hashlib.sha256(expanded).hexdigest(), overlay=active_overlay.as_posix(),
                    generator=producer, generator_blob=current[producer], source_credit=0)

    return verify

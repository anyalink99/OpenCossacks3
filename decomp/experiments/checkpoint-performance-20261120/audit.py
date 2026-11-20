"""Reuse committed Git inputs within a checkpoint and reread the working tree."""

from contextlib import contextmanager
from functools import cache
from pathlib import Path


@contextmanager
def committed_inputs(tooling, root, base, head):
    snapshot_root = root
    catalog = tooling.legacy
    manifest = catalog.manifest
    policy = catalog.p
    tree, load_json = policy.tree, policy.load_json
    audit = tooling.original_audit
    captured = {base, head}

    @cache
    def exact_tree(revision):
        return tree(revision, snapshot_root)

    @cache
    def exact_json(revision, name):
        if name != catalog.LEGACY:
            return load_json(revision, name, snapshot_root)
        entries = exact_tree(revision)
        bundle = tuple(sorted((path, oid) for path, oid in entries.items()
                              if catalog.storage_path(path)))
        if bundle not in manifests:
            manifests[bundle] = load_json(revision, catalog.LEGACY, snapshot_root)
        return manifests[bundle]

    manifests = {}

    def select_tree(revision, root=snapshot_root):
        return exact_tree(revision) if root == snapshot_root and revision in captured else tree(revision, root)

    def select_json(revision, name, root=snapshot_root):
        return (exact_json(revision, name) if root == snapshot_root and revision in captured
                else load_json(revision, name, root))

    @cache
    def committed_manifest_digest(revision):
        return manifest.sha(manifest.canonical(exact_json(revision, catalog.LEGACY)))

    def check(directory, previous, current):
        if (directory, previous, current) != (root, base, head):
            return audit(directory, previous, current)
        # check independently validates the working parts and generated monolith.
        # Compare its expanded digest to the exact committed expansion.
        storage = manifest.check(Path(root) / 'decomp/recovered')
        catalog.require(storage['expanded_sha256'] == committed_manifest_digest(current),
                        'Working bundle differs from committed HEAD')
        discovery = catalog.verify_catalog(root, previous, current)
        result = catalog.original_audit(root, previous, current)
        return dict(result, derived_catalog=discovery, manifest_storage=storage)

    policy.tree, policy.load_json = select_tree, select_json
    tooling.original_audit = check
    try:
        yield
    finally:
        policy.tree, policy.load_json = tree, load_json
        tooling.original_audit = audit

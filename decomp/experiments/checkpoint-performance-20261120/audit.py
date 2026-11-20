"""Reuse committed Git inputs within a checkpoint and reread the working tree."""

from contextlib import contextmanager
from functools import cache
from pathlib import Path


def unique_role_inputs(project):
    """Give the unchanged role checker each declared file path once."""
    seen = set()

    def compact(layer):
        result = dict(layer)
        for field in ('libraries', 'compiler_support', 'sources'):
            declared = layer[field] if field == 'sources' else layer.get(field, [])
            result[field] = []
            for entry in declared:
                normalized = str(entry['path']).replace('\\', '/')
                if normalized not in seen:
                    seen.add(normalized)
                    result[field].append(entry)
        return result

    base = compact(project['pascal']) if project.get('pascal') else project.get('pascal')
    return dict(project, pascal=base, pascal_layers=[compact(layer) for layer in project['pascal_layers']])


@contextmanager
def committed_inputs(tooling, root, base, head):
    snapshot_root = root
    catalog = tooling.legacy
    manifest = catalog.manifest
    policy = catalog.p
    tree, load_json = policy.tree, policy.load_json
    roles = catalog.old.roles
    generated_roles = roles.generated_roles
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

    @cache
    def committed_roles():
        return generated_roles(snapshot_root, unique_role_inputs(exact_json(head, catalog.LEGACY)))

    def select_roles(root, manifest=None):
        if root == snapshot_root and manifest is not None and manifest is exact_json(head, catalog.LEGACY):
            return committed_roles()
        return generated_roles(root, manifest)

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
    roles.generated_roles = select_roles
    tooling.original_audit = check
    try:
        yield
    finally:
        policy.tree, policy.load_json = tree, load_json
        roles.generated_roles = generated_roles
        tooling.original_audit = audit

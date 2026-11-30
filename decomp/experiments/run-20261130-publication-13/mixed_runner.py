"""decomp/decomp.py `mixed build` of a private project, without refreshing the shared checkout's project.json.

The initialized-globals verifiers (initialized-globals-20261130, initialized-globals-2-20261130) prove their edit
challenge with two private mixed builds: `decomp.py mixed build --project WORK` on a project of their own chunks. Their
`mixed()` runs the command named by C3_MIXED_RUNNER instead of decomp.py when it is set ("a wrapper that does not
refresh the shared checkout"). decomp.py's main() first calls tools/project_manifest.py ensure() on the shared
decomp/recovered, which refuses a project.json that differs from the packed shards. Route 13's check_data.py runs each
data layer check with its own manifest view in that very file (restored afterwards), so ensure() refuses the view as a
local edit (or, with a matching stale receipt, would overwrite it with the full manifest in the middle of the check).

This runner is decomp.py's main(), unchanged, with ensure() skipped for the shared decomp/recovered only; ensure() of
any other project (the private WORK project included) runs as before. Only `mixed build` is admitted.
"""
import importlib.util
from pathlib import Path
import sys

DECOMP = Path(__file__).resolve().parents[2]
SHARED = (DECOMP / 'recovered').resolve()


def skip_shared_refresh(manifest_module):
    """Replace manifest_module.ensure by one that leaves the shared decomp/recovered alone."""
    ensure = manifest_module.ensure

    def private_only(project):
        if Path(project).resolve() == SHARED:
            return None  # the route's check_data.py holds a manifest view there
        return ensure(project)

    manifest_module.ensure = private_only
    return private_only


def main():
    if sys.argv[1:3] != ['mixed', 'build']:
        sys.exit('mixed_runner.py runs `mixed build` only')
    sys.path.insert(0, str(DECOMP.parent / 'tools'))
    import project_manifest
    skip_shared_refresh(project_manifest)
    spec = importlib.util.spec_from_file_location('_decomp_entry', DECOMP / 'decomp.py')
    entry = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(entry)
    sys.argv = [str(DECOMP / 'decomp.py'), *sys.argv[1:]]
    try:
        sys.exit(entry.main() or 0)
    except (OSError, ValueError, RuntimeError) as error:  # as decomp.py's __main__
        sys.exit(str(error))


if __name__ == '__main__':
    main()

#!/usr/bin/env python3
"""Windows-friendly entry point for the Cossacks reconstruction project."""
import os
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / 'toolchain' / 'c3'))


def main():
    sys.path.insert(0, str(ROOT.parent / 'tools'))
    from project_manifest import ensure
    ensure(ROOT / 'recovered')
    os.chdir(ROOT)
    if len(sys.argv) < 2:
        sys.exit('Usage: python decomp.py setup|inventory|index|fingerprint|disasm|metadata|facts|supplement|seh|rtl|progress|check|build|match|verify|mixed|batch|primitives|library-batch|behavior|pipeline|out-of-line|graph-link|census|runtime|camera')
    command, args = sys.argv[1], sys.argv[2:]
    if command == 'camera':
        from camera_workflow import main as camera
        return camera(args)
    if command == 'census':
        from recovery_census import main as census
        return census(args)
    if command == 'graph-link':
        from graph_link import main as graph_link
        graph_link(args)
        return 0
    if command == 'pipeline':
        from pipeline import main as pipeline
        return pipeline(args)
    if command == 'out-of-line':
        from out_of_line import main as out_of_line
        return out_of_line(args)
    if command == 'behavior':
        from behavior_batch import main as behavior
        return behavior(args)
    if command == 'library-batch':
        from library_batch import main as library_batch
        return library_batch(args)
    if command == 'primitives':
        from primitive_recovery import main as primitives
        return primitives(args)
    if command == 'runtime':
        from runtime_verify import main as runtime
        return runtime(args)
    if command == 'batch':
        from batch_recovery import main as batch
        return batch(args)
    if command == 'mixed':
        if args[:1] == ['build']:
            sys.path.insert(0,str(ROOT/'experiments/fixed-map-bindings-127'))
            from zlib104_source_install import mixed_main as build_mixed
            # Delphi linker alignment fill on top of the zlib chain (delegates everything else).
            from alignment_fill_install import mixed_main as build_mixed
            return build_mixed(args, legacy_without_owner=True)
        from fixed_image_3ds_material import main as mixed
        return mixed(args)
    if command == 'reviewed':
        from reviewed import main as reviewed
        return reviewed()
    if command == 'seh':
        from seh_supplement import main as seh
        return seh()
    if command == 'progress':
        from progress import main as progress
        return progress(args)
    if command == 'supplement':
        from supplement import main as supplement
        return supplement(args)
    if command == 'rtl':
        from rtl_catalog import main as rtl
        return rtl()
    if command == 'facts':
        from metadata_links import main as facts
        return facts()
    if command == 'setup':
        from setup_compiler import main as setup
        return setup(args)
    if command in ('inventory', 'index', 'fingerprint', 'disasm'):
        from inventory import main as inventory
        return inventory([command, *args])
    native = ROOT / 'target' / 'release' / ('decomp.exe' if os.name == 'nt' else 'decomp')
    if not native.is_file():
        sys.exit('Matching tool missing. Run cargo build --locked --release --bin decomp first.')
    return subprocess.call([str(native), *sys.argv[1:]], cwd=ROOT)


if __name__ == '__main__':
    try:
        sys.exit(main() or 0)
    except (OSError, ValueError, RuntimeError) as error:
        sys.exit(str(error))

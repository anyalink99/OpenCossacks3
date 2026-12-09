"""Inventory check of initialized-globals-revision-1-20261207 for publication route 19 (Q-PUB-5).

    python decomp/experiments/run-20261209-publication-19/igrev1_verify_checkpoint.py --inventory DIR

The experiment's verify.py (IG26's code, renamed) runs UNCHANGED, in this process, from its own directory: its own
physical.pins() still checks every file its inputs-sha256.json pins (verify.py and plan.py included), and every
comparison of witness(), ownership() and the install check stays as it is, 'Bindings differ with the full inventory
owners' included.

Exactly one module binding is corrected before main() runs: plan.OWN_PROOF. Every initialized-globals family excludes
its OWN installed owner rows from the inventory owners it replays against (plan.Owners drops rows whose evidence is
OWN_PROOF; e.g. initialized-globals-35's OWN_PROOF is its own proof.json). The revision copied IG26's plan.py and kept
IG26's value ('decomp/experiments/initialized-globals-26-20261205/proof.json'), so once installed, its own six cells
(0x8FC8B0, 0x8FC200, 0x8FC2A8, 0x8FBC60, 0x8FCB54, 0x8FCCEC; evidence = this experiment's proof.json) appear as foreign
owners and the full-inventory replay cannot pair them (validation 575d3f04, 2026-12-09). The precheck ran before the
install, when the inventory held no row of its own, and passed. Here OWN_PROOF names this experiment's own proof, as the
family's rule intends; the wrapper refuses unless the file still holds exactly IG26's value.
"""
import argparse
import importlib.util
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
EXPERIMENT = ROOT / 'decomp/experiments/initialized-globals-revision-1-20261207'
OWN = 'decomp/experiments/initialized-globals-revision-1-20261207/proof.json'
COPIED = 'decomp/experiments/initialized-globals-26-20261205/proof.json'


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    parser.add_argument('--workers', type=int, default=2)
    parser.add_argument('--inventory', required=True)
    args = parser.parse_args()
    sys.path.insert(0, str(EXPERIMENT))
    spec = importlib.util.spec_from_file_location('_igrev1_verify', EXPERIMENT / 'verify.py')
    verify = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(verify)
    plan = sys.modules['plan']
    if plan is not verify.plan or plan.OWN_PROOF != COPIED or Path(plan.__file__).resolve() != EXPERIMENT / 'plan.py':
        raise ValueError('initialized-globals-revision-1 plan.py is not the frozen IG26 copy')
    plan.OWN_PROOF = OWN
    verify.main(False, args.workers, args.inventory)


if __name__ == '__main__':
    main()

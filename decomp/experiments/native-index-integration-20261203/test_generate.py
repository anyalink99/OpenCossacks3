"""Tests of the catalog generator v3 (native-index-integration-20261203): the revision label swap and its negatives.

    python decomp/experiments/native-index-integration-20261203/test_generate.py
Synthetic ledgers only (no game bytes): v3.normalize must revert exactly an audited entry whose only change is a
recorded source revision's label swap, and leave every other change to v2/v1's historical check (which refuses it).
"""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('_catalog_v3', HERE / 'generate.py')
v3 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(v3)

OLD = dict(va=0x1000, ranges=[[0x1000, 0x1010]], indexed_ranges=[[0x1000, 0x1010]],
           proof_sources=['decomp/experiments/old/proof.json', 'recovered/project.json:set101'])
NEW_REPORT = 'decomp/experiments/rev/proof.json'


def ledgers(entry, verifier=True):
    base = dict(functions=[OLD], experiments=['decomp/experiments/old/proof.json'], experiment_verifiers={})
    current = dict(functions=[entry], experiments=base['experiments'] + [NEW_REPORT],
                   experiment_verifiers={NEW_REPORT: 'decomp/experiments/rev/verify.py'} if verifier else {})
    return base, current


def reverted(entry, revised=(0x1000,), verifier=True):
    v3.revised_vas = lambda: set(revised)
    base, current = ledgers(entry, verifier)
    normalized, _ = v3.normalize(base, current)
    return normalized['functions'][0] == OLD


SWAP = dict(OLD, proof_sources=['decomp/experiments/old/proof.json', NEW_REPORT, 'recovered/project.json:set1481'])
CASES = {
    'swap_accepted': (SWAP, {}, True),
    'not_recorded': (SWAP, dict(revised=()), False),
    'ranges_changed': (dict(SWAP, ranges=[[0x1000, 0x1011]]), {}, False),
    'indexed_changed': (dict(SWAP, indexed_ranges=[[0x1000, 0x100F]]), {}, False),
    'report_dropped': (dict(OLD, proof_sources=[NEW_REPORT, 'recovered/project.json:set101', 'recovered/project.json:set1481']), {}, False),
    'no_layer_added': (dict(OLD, proof_sources=['decomp/experiments/old/proof.json', NEW_REPORT]), {}, False),
    'unverified_report': (SWAP, dict(verifier=False), False),
    'nothing_dropped_v2': (dict(OLD, proof_sources=OLD['proof_sources'] + ['recovered/project.json:set1481']), {}, True),
}


def main():
    for name, (entry, kw, expected) in CASES.items():
        got = reverted(entry, **kw)
        assert got == expected, (name, got)
    print({'cases': len(CASES), 'passed': True})


if __name__ == '__main__':
    main()

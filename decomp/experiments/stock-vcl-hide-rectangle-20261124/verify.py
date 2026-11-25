"""Replay the exact stock Delphi TControl.Hide proof."""
import argparse
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
from types import SimpleNamespace


HERE = Path(__file__).resolve().parent
DECOMP = HERE.parents[1]
STOCK = DECOMP / 'reference/delphi7/Source/Vcl/Controls.pas'
SOURCE = DECOMP / 'recovered/pascal-vcl-142/Controls.pas'
PROBE = DECOMP / 'recovered/pascal-stock-vcl-hide-rectangle-20261124/StockVclEditProbe.dpr'
CHECKER = HERE.parent / 'library-vcl-frame-profile-20261121/verify.py'


def main():
    import sys

    if sys.flags.optimize:
        raise RuntimeError('Proofs require Python assertions')
    if STOCK.read_bytes() != SOURCE.read_bytes():
        raise ValueError('The pinned Controls source differs from the stock Delphi 7 unit')

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--events')
    args = parser.parse_args()

    spec = spec_from_file_location('_stock_vcl_hide_checker', CHECKER)
    checker = module_from_spec(spec)
    spec.loader.exec_module(checker)
    shared_inputs = checker.inputs

    def inputs(plan):
        inventory = shared_inputs(plan)
        for path in (Path(__file__).resolve(), STOCK, SOURCE, PROBE):
            inventory[path.relative_to(DECOMP).as_posix()] = checker.sha(path.read_bytes())
        return inventory

    checker.inputs = inputs
    checker.run(HERE.name, SimpleNamespace(
        plan=None, claims=None, events=args.events, resume_archive=None,
    ))


if __name__ == '__main__':
    main()

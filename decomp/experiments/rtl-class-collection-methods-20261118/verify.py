"""Rebuild the selected Classes methods with the pinned Delphi RTL carrier."""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
shared = HERE.parent / 'tnt-wide-controls-and-classes-20261118' / 'verify.py'
spec = importlib.util.spec_from_file_location('_pinned_delphi_method_groups',shared)
proof = importlib.util.module_from_spec(spec)
spec.loader.exec_module(proof)

if __name__ == '__main__':
    proof.main(HERE)

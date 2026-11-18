"""Rebuild the editable Delphi methods defined by this VMT contract."""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
path = HERE.parent / 'vcl-control-message-dispatch-20261118' / 'verify.py'
spec = importlib.util.spec_from_file_location('_full_vcl_method_proofs', path)
proof = importlib.util.module_from_spec(spec)
spec.loader.exec_module(proof)

if __name__ == '__main__':
    proof.main(HERE)

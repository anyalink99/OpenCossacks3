"""Check the ComboBoxEx editable Pascal methods using the pinned VMT verifier."""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
path = HERE.parent / 'vcl-listview-methods-20261118' / 'verify.py'
spec = importlib.util.spec_from_file_location('_vcl_class_methods', path)
verify = importlib.util.module_from_spec(spec)
spec.loader.exec_module(verify)

if __name__ == '__main__':
    verify.main(HERE)

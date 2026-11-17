"""Exact test-only transition over tooling124; proof and image checks unchanged."""
import importlib.util
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
spec=importlib.util.spec_from_file_location('_catalog_growth_tooling',
    ROOT/'decomp/experiments/validation-tooling-124/runner.py')
tooling=importlib.util.module_from_spec(spec)
spec.loader.exec_module(tooling)
tooling.INVENTORY=HERE/'reviewed-inputs.json'
tooling.legacy.TESTS=(*tooling.legacy.TESTS,
    'decomp/experiments/validation-catalog-growth-125/test_catalog_growth.py',
    'decomp/experiments/action-family-acceptance-20261118/test_serialization.py')
tooling.process.SCRIPT=tooling.legacy.old.SCRIPT=HERE.relative_to(ROOT).as_posix()+'/runner.py'

if __name__=='__main__':tooling.process.main()

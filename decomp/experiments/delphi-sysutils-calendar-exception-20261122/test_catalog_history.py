"""Replay the historical catalog-test migration against its exact Git input."""
import importlib.util
import json
from pathlib import Path
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch


ROOT = Path(__file__).resolve().parents[3]
OLD = ROOT / 'decomp/experiments/validation-catalog-growth-125'
PREVIOUS = Path('decomp/experiments/validation-tooling-124/reviewed-inputs.json')
TEST = Path('tools/test_native_catalog_cli.py')


if __name__ == '__main__':
    sys.path.insert(0, str(OLD))
    spec = importlib.util.spec_from_file_location('_historic_catalog_growth', OLD / 'test_catalog_growth.py')
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    identity = json.loads((OLD / 'reviewed-inputs.json').read_bytes())['files'][TEST.as_posix()]['after']
    source = subprocess.check_output(['git', 'cat-file', 'blob', identity], cwd=ROOT)
    with TemporaryDirectory() as directory:
        fixture = Path(directory)
        (fixture / PREVIOUS).parent.mkdir(parents=True)
        shutil.copyfile(ROOT / PREVIOUS, fixture / PREVIOUS)
        (fixture / TEST).parent.mkdir(parents=True)
        (fixture / TEST).write_bytes(source)
        with patch.object(module.r, 'ROOT', fixture):
            tests = unittest.defaultTestLoader.loadTestsFromModule(module)
            result = unittest.TextTestRunner().run(tests)
    raise SystemExit(not result.wasSuccessful())

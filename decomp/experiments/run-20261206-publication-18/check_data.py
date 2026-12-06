"""Run the published route 17 data checks on route 18's batch and inventory."""
import importlib.util
from pathlib import Path

HERE = Path(__file__).resolve().parent
prior = HERE.parent / 'run-20261205-publication-17/check_data.py'
spec = importlib.util.spec_from_file_location('_route17_data_checks', prior)
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)

if __name__ == '__main__':
    module.main(HERE / 'batch.json', HERE.parents[2] / '.local/coverage30p18/physical')

"""Run the frozen semantic proof with its canonical checkpoint pins."""
from pathlib import Path
import runpy


if __name__ == '__main__':
    runpy.run_path(str(Path(__file__).resolve().parents[1] / 'verify.py'), run_name='__main__')

"""Run the frozen verifier for this batch from the checkpoint."""
from pathlib import Path
from runpy import run_path


if __name__ == "__main__":
    verifier = Path(__file__).resolve().parents[2] / "vcl-screen-constructor-20261120" / "verify.py"
    run_path(str(verifier), run_name="__main__")

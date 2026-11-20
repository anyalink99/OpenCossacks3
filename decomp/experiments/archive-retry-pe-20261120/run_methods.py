"""Run the synthetic compiler control and both frozen-archive checks."""
from pathlib import Path
import sys

import delphi_pair
import retry_archive


if __name__ == '__main__':
    out = Path(sys.argv[1]).resolve()
    base = sys.argv[2]
    out.mkdir(parents=True,exist_ok=True)
    delphi_pair.run(out,base)
    retry_archive.main(out)

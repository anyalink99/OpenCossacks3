"""Run the regular mixed CLI on all newly source-owned data and form layouts."""
import json
import sys
from pathlib import Path
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'editor-resource-sources-20261121'))
from check_data_build import check
if __name__=='__main__':
    report=check([HERE.name]);path=HERE/'mixed-check.json'
    if '--freeze' in sys.argv:
        if path.exists():raise FileExistsError(path)
        path.write_bytes((json.dumps(report,indent=2)+'\n').encode())
    else:assert report==json.loads(path.read_bytes())
    print(report)

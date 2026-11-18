"""Content-addressed local archives of batch decisions and proof rows."""
from hashlib import sha256
import json
from pathlib import Path
from tempfile import NamedTemporaryFile


def store(folder, value):
    raw = (json.dumps(value,sort_keys=True,indent=2)+'\n').encode()
    digest = sha256(raw).hexdigest()
    folder.mkdir(exist_ok=True,parents=True)
    with NamedTemporaryFile(dir=folder,delete=False) as pending:
        pending.write(raw)
        path = Path(pending.name)
    path.replace(folder/(digest+'.json'))
    return digest

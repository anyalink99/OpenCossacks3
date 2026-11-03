"""Immutable input epoch for frozen classifications; no cached execution proof.

Native bodies, CFGs, runtime identities and fixtures are always freshly checked.
Only historical manifest/ledger/name inventories come from their exact Git blobs,
so a later accepted source increment does not rewrite this frozen audit.
"""
import functools,json,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
HISTORICAL='c5fcac9e9527137a302dcfd1b2a224147b8c7e4c'

@functools.lru_cache(None)
def historical_many(paths):
 paths=tuple(paths);payload=''.join(HISTORICAL+':'+p+'\n'for p in paths).encode()
 raw=subprocess.run(['git','cat-file','--batch'],input=payload,capture_output=True,cwd=ROOT,check=True).stdout
 at=0;result={}
 for path in paths:
  end=raw.index(b'\n',at);parts=raw[at:end].split();assert len(parts)==3 and parts[1]==b'blob'
  size=int(parts[2]);at=end+1;data=raw[at:at+size];at+=size;assert raw[at:at+1]==b'\n';at+=1
  result[path]=json.loads(data)
 assert at==len(raw)
 return result

def historical(path):return historical_many((path,))[path]

@functools.lru_cache(None)
def historical_proofs():
 names=subprocess.check_output(['git','ls-tree','-r','--name-only',HISTORICAL,'--','decomp/experiments'],cwd=ROOT).decode().splitlines()
 paths=tuple(sorted(p for p in names if len(Path(p).parts)==4 and Path(p).name=='proof.json'))
 return historical_many(paths)

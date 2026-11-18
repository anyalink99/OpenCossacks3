"""Read local Git objects at one decision boundary; no fetches or worktrees."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE.parent/'graphics-dpi-20261118'))
import select_batches as selector

LEDGER = selector.LEDGER
IMAGE = 'decomp/game/cossacks.exe'
ARCHIVE = 'decomp/experiments/official-vcl-142/excluded.json'


def git(*args):
    return subprocess.check_output(['git',*args], cwd=ROOT)


def revision(ref):
    return git('rev-parse','--verify',ref+'^{commit}').decode().strip()


def sha(raw):
    return hashlib.sha256(raw).hexdigest()


def checked(condition, message):
    if not condition:
        raise ValueError(message)


def blob(ref, name):
    return git('show',ref+':'+name)


def obj(ref, name):
    return json.loads(blob(ref,name))


def datasets():
    return json.loads((HERE/'snapshots.json').read_bytes())


def decision(label):
    if label == 'current':
        head = revision('HEAD')
        checked(sha(blob(head,LEDGER)) == sha((ROOT/LEDGER).read_bytes()), 'Local ledger has uncommitted changes')
        return dict(head=head,remote_main=revision('origin/main'),
                    coordination=revision('origin/recovery-coordination'),archive=ARCHIVE)
    return next(d['selection'] for d in datasets() if d['label']==label)


class Snapshot:
    def __init__(self, selection):
        self.selection = selection
        self.head = selection['head']
        self.path = selection['archive']
        raw = blob(self.head,self.path)
        self.archive_digest = sha(raw)
        self.rows = json.loads(raw)
        self.local = obj(self.head,LEDGER)
        self.remote = obj(selection['remote_main'],LEDGER)
        self.claims = obj(selection['coordination'],'claims.json')['claims']
        checked(self.local['binary_sha256']==self.remote['binary_sha256']==selector.x.old.IMAGE,
                'Incompatible binary identity')
        # The binary is a local input authenticated by each historical ledger.
        self.image = selector.x.old.pinned(ROOT/IMAGE, self.local['binary_sha256'])
        self.bank = dict(binary_sha256=selector.x.old.IMAGE,
                         refusals=[dict(path=self.path,sha256=self.archive_digest)])
        if git('ls-tree',self.head,selector.BANK).strip():
            bank = obj(self.head,selector.BANK)
            checked(bank['refusals']==self.bank['refusals'], 'Historical bank has a different archive set')
            self.bank = bank

    def ranking(self):
        return selector.rank_families(self.bank,[self.local,self.remote],self.claims)

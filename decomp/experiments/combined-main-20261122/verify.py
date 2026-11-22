"""Verify the exact non-overlapping projection of two independently published/proved trees."""
import hashlib
import json
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from contextlib import contextmanager
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / 'tools'))
from project_manifest import load, load_git

UPSTREAM = 'ee66d3d54e927a5486c01121a4756c451877d74e'
LOCAL = '1e941dfeb7dd81e13cc61c14525aece1a8d0b974'

def require(flag, message):
    if not flag:
        raise ValueError(message)

def git(root, *args):
    return subprocess.check_output(['git', *args], cwd=root)

def ledger(ref):
    return json.loads(git(ROOT, 'show', ref + ':recovery/accepted.json'))

def derive():
    remote = load_git(ROOT, UPSTREAM)
    local = load_git(ROOT, LOCAL)
    current = load(ROOT / 'decomp/recovered')
    remote_layers = remote['pascal_layers']
    require(current['pascal']==remote['pascal']==local['pascal'] and
            current['pascal_layers'][:len(remote_layers)]==remote_layers, 'Changed upstream layers')
    owners = {r['va']:r for layer in [remote['pascal'], *remote_layers] for r in layer['functions']}
    shared = 0
    for left,right in zip(remote_layers,local['pascal_layers']):
        if left!=right:break
        shared+=1
    local_ledger = ledger(LOCAL)
    upstream_ledger = ledger(UPSTREAM)
    reports = sorted(set(local_ledger['experiments'])-set(upstream_ledger['experiments']))
    evidence = {}
    for name in reports:
        stored = git(ROOT, 'show', LOCAL+':'+name)
        require((ROOT/name).read_bytes()==stored, 'Integrated proof differs: '+name)
        for f in json.loads(stored)['functions']:
            if f.get('status','').endswith('_exact'):
                evidence.setdefault(f['va'], []).append(name)
    added, reused, layers = [], [], []
    for layer in local['pascal_layers'][shared:]:
        selected = []
        for row in layer['functions']:
            va=row['va']
            require(va in evidence, 'Missing original fresh proof '+hex(va))
            if va in owners:
                require(all(row[k]==owners[va][k] for k in ('size','file_offset','baseline_sha256')),
                        'Different physical owner extent or native bytes '+hex(va))
                reused.append(va)
            else:
                selected.append(row)
                added.append(dict(va=va,size=row['size'],status='installed_pascal_exact',
                                  native_sha256=row['baseline_sha256'],reports=evidence[va]))
        if selected:
            layers.append(dict(layer,functions=selected))
    require(current['pascal_layers'][len(remote_layers):len(remote_layers)+len(layers)]==layers,
            'Local layer lost or installation differs from independently proved inputs')
    require(len(added)==len({f['va'] for f in added})==518 and len(reused)==len(set(reused))==230,
            'Projection count or identity differs')
    selected_sources={row['va']:row for row in added}
    image=(ROOT/'decomp/game/cossacks.exe').read_bytes()
    require(hashlib.sha256(image).hexdigest()==upstream_ledger['binary_sha256'], 'Unexpected native image')
    for layer in layers:
        for entry in layer['functions']:
            a=entry['file_offset'];b=a+entry['size']
            require(hashlib.sha256(image[a:b]).hexdigest()==selected_sources[entry['va']]['native_sha256'],
                    'Installed interval differs from native')
    return dict(local_parent=LOCAL,upstream_parent=UPSTREAM,duplicate_vas=sorted(reused),
                functions=sorted(added,key=lambda f:f['va']),
                verifiers={r:local_ledger['experiment_verifiers'][r] for r in reports})

def run_frozen(work, verifier, name):
    args = [sys.executable, '-B', str(HERE/'frozen_trial.py'), verifier, name]
    # Retry a measured change in the freshly emitted SynEdit image. The
    # original verifier must pass outright in an independent fresh process.
    for trial in range(5):
        result = subprocess.run(args, cwd=work)
        if not result.returncode:
            return
        if trial == 4 or result.returncode != 79:
            result.check_returncode()


@contextmanager
def historical_text(work, pins):
    """Restore only text representations authenticated by the original trial."""
    saved = {}
    manifest = work / pins
    try:
        if manifest.is_file():
            for name, expected in json.loads(manifest.read_bytes()).items():
                relative = Path(name)
                if (relative.suffix != '.py' and relative.name != 'cases.json') or relative.parts[:1] != ('decomp',):
                    continue
                file = (work / relative).resolve()
                current = (ROOT / relative).resolve()
                require(work in file.parents and ROOT in current.parents, 'Invalid frozen input path')
                if not file.is_file() or not current.is_file():
                    continue
                # Only these trial directories have explicitly preserved the
                # original LF or mixed line endings in the integrated checkout.
                if not (current.parent / '.gitattributes').is_file():
                    continue
                raw = file.read_bytes()
                if hashlib.sha256(raw).hexdigest() == expected:
                    continue
                exact = current.read_bytes()
                if (hashlib.sha256(exact).hexdigest() == expected and
                    raw.replace(b'\r\n', b'\n') == exact.replace(b'\r\n', b'\n')):
                    saved[file] = raw
                    file.write_bytes(exact)
        yield
    finally:
        for file, raw in saved.items():
            file.write_bytes(raw)


def replay_lane(items):
    # The frozen trials also test exclusion of previously installed addresses. Replay each on
    # its original committed installation, then verify the projected layer above on the merged tree.
    with tempfile.TemporaryDirectory(prefix='c3-proof-') as tmp:
        work=Path(tmp)/'w'
        # These Windows trials pin the raw CRLF bytes of IDR .map exports.
        # The outer checkpoint checks Git blobs using LF. Give the historical
        # checkout its original conversion policy, including the clean check.
        checkout_git = ['git','-c','core.autocrlf=true']
        subprocess.run([*checkout_git,'clone','--config','core.autocrlf=true','--local',
                        '--no-checkout','--quiet',str(ROOT),str(work)],check=True)
        previous=None
        failures = []
        for name,verifier in items:
            # Some trials tightened a source pin after publishing the unchanged
            # report. Replay the revision containing all three final inputs.
            pins = (Path(verifier).parent/'inputs-sha256.json').as_posix()
            history = [name, verifier, pins]
            if name == 'decomp/experiments/delphi-themed-menu-draw-20261121/proof.json':
                # The original receipt pinned these three resource hashes.
                # They entered Git in the follow-up that made the probe portable.
                history.extend('decomp/recovered/pascal-menu-themed-draw/'+resource
                               for resource in ('BUTTONS.RES', 'CONTROLS.RES', 'EXTDLGS.RES'))
            revision=git(ROOT,'log','-1','--format=%H',LOCAL,'--',*history).decode().strip()
            require(revision,'Missing proof history '+name)
            if revision!=previous:
                subprocess.run([*checkout_git,'checkout','-q','--detach',revision],cwd=work,check=True)
                if previous is None:
                    subprocess.run([sys.executable,'-B','tools/recovery.py','setup','--skip-venv'],cwd=work,check=True)
                subprocess.run([sys.executable,'-B','tools/project_manifest.py','materialize'],cwd=work,check=True)
                previous=revision
            require((work/name).read_bytes()==(ROOT/name).read_bytes(),'Wrong frozen evidence '+name)
            print(verifier,revision,flush=True)
            try:
                with historical_text(work, pins):
                    require((work/verifier).read_bytes()==(ROOT/verifier).read_bytes(),'Wrong verifier '+verifier)
                    run_frozen(work, verifier, name)
            except subprocess.CalledProcessError:
                failures.append(verifier)
            subprocess.run([*checkout_git,'diff','--quiet','HEAD'],cwd=work,check=True)
        return failures


def replay_sources(report):
    items = list(report['verifiers'].items())
    # Separate clones preserve each historical source tree and compiler output.
    with ThreadPoolExecutor(max_workers=2) as workers:
        failures = [script for batch in workers.map(replay_lane, (items[::2], items[1::2]))
                    for script in batch]
    require(not failures, 'Failed frozen proofs: '+', '.join(failures))

if __name__=='__main__':
    verified=derive()
    require(verified==json.loads((HERE/'proof.json').read_bytes()),'Combined proof differs')
    replay_sources(verified)

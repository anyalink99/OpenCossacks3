"""Freeze-time owner view of a guarded inventory for publication route 19 (Q-PUB-6, refined: a').

    freeze_view.build(experiment, inventory_dir, work_dir) -> view directory

Some data families check their recorded owners (the owners the batch consulted when it was frozen) against the guarded
inventory given to `verify.py --inventory`; a later batch that owns a consulted address (None at freeze, X now) breaks
that check although the frozen proof is unchanged (route 19: compiled-pool-pointers-3/-4 at 0x8FB27C, owned by
initialized-globals-33 since f17db1b27; initialized-globals-27's pchar 0x577D98, owned by compiled-literal-pools-11 since
f63629d0d). Route 16's ledger_at_freeze gives such families the ledger as of their freeze; this is its counterpart for
the owners: the live inventory's owners.json without the owner rows of layers installed after the freeze, every other
inventory file copied unchanged. The experiment's own verify.py then runs UNCHANGED on the view and still requires its
recorded owners and bindings to equal the view's.

F = the commit that last wrote decomp/experiments/<experiment>/proof.json (its content must equal the current file).
A row is removed only when its evidence experiment's proof.json was first added by a commit that is not an ancestor
of F (installed after the freeze), or is the experiment itself (its precheck ran before its own install). Refusals:
  * a removed row whose evidence experiment is not a tracked, registered (proof.json at HEAD) experiment;
  * a removed layer that retired or revised rows itself (a source revision of the record or an absorbing layer): the
    pre-F owner is then no longer in the live inventory and the view cannot reconstruct the freeze state (coordinator
    condition). A removed data revision (superseded.json) is undone exactly instead (coordinator decision R): the
    owners it records as retired are restored, each refused unless its evidence experiment was installed in an
    ancestor of F and it overlaps no other owner of the view;
  * the explicit guard: every recorded owner the caller passes (family reader) must be absent from the removed rows,
    so only None -> X transitions with X installed after F are taken out; any X -> Y change stays in the view and the
    unchanged verify.py refuses it.
"""
import json
import os
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[3]
PROOF = 'decomp/experiments/{}/proof.json'
RECORDS = ('decomp/recovered/source-revisions.json', 'decomp/recovered/source-revisions-2.json')
NOWIN = 0x08000000 if os.name == 'nt' else 0


def require(condition, message):
    if not condition:
        raise ValueError(message)


def git(*args):
    return subprocess.run(['git', '-c', 'core.autocrlf=false', *args], cwd=ROOT, capture_output=True, check=True,
                          creationflags=NOWIN).stdout


def freeze_commit(experiment):
    path = PROOF.format(experiment)
    commit = git('log', '-1', '--format=%H', 'HEAD', '--', path).decode().strip()
    require(len(commit) == 40, 'No commit froze ' + path)
    require(git('show', f'{commit}:{path}') == (ROOT / path).read_bytes(), 'Frozen proof changed: ' + path)
    return commit


def added_commits():
    """{experiment: commit that first added its proof.json} for every tracked experiment proof."""
    out = git('log', '--diff-filter=A', '--name-only', '--format=@%H', 'HEAD', '--', 'decomp/experiments/*/proof.json')
    added, commit = {}, None
    for line in out.decode().splitlines():
        if line.startswith('@'):
            commit = line[1:]
        elif line.strip():
            parts = line.strip().split('/')
            if len(parts) == 4:
                added[parts[2]] = commit  # git log is newest first: the last assignment is the first addition
    return added


def experiment_of(evidence):
    parts = (evidence or '').split('/')
    return parts[2] if len(parts) >= 4 and parts[0] == 'decomp' and parts[1] == 'experiments' else None


def rewriting_layers():
    """Layers that retired or replaced earlier rows and that the view cannot undo: recorded source revisions and
    absorbing layers (data revisions with superseded.json are undone exactly, see superseded_owners)."""
    names = set()
    for path in RECORDS:
        for item in json.loads((ROOT / path).read_bytes())['revisions']:
            names.add(item['layer'])
    # absorbing layers: inventory v10's chronology.json (check_chronology.py, run first by check_data.py, requires an
    # entry for every absorbing layer of the manifest)
    chronology = json.loads((ROOT / 'decomp/experiments/source-inventory-v10-20261208/chronology.json').read_bytes())
    names |= {item['layer'] for item in chronology['absorptions']}
    return names


def superseded_owners(layer):
    """The owner rows a data revision retired (its superseded.json `owners`), or None for another layer."""
    path = ROOT / 'decomp/experiments' / layer / 'superseded.json'
    if not path.is_file():
        return None
    data = json.loads(path.read_bytes())
    offsets = {r['va']: r['file_offset'] for r in data.get('rows', [])}
    rows = []
    for o in data['owners']:
        require(experiment_of(o['evidence']) == o['experiment'], 'Superseded owner evidence differs: ' + layer)
        rows.append(dict(kind='source_owned_data', va=o['va'], size=o['size'], symbol=o['symbol'],
                         evidence=o['evidence'], file_offset=offsets.get(o['va']), restored_by_freeze_view=layer))
    return rows


def build(experiment, inventory, work, recorded=()):
    """The view directory for `experiment` under `work`; `recorded` = owner rows (va, size, symbol, evidence) the
    batch recorded (explicit guard)."""
    inventory, work = Path(inventory), Path(work)
    f = freeze_commit(experiment)
    ancestors = set(git('rev-list', f).decode().split())
    added = added_commits()
    rewriting = rewriting_layers()
    owners = json.loads((inventory / 'owners.json').read_bytes())
    kept, removed, layers = [], [], set()
    for row in owners:
        name = experiment_of(row.get('evidence'))
        if name is not None and (name == experiment or added.get(name) not in ancestors):
            require(name in added and (ROOT / PROOF.format(name)).is_file(),
                    f'Removed owner of an untracked experiment: {row.get("evidence")}')
            removed.append(row)
            layers.add(name)
        else:
            kept.append(row)
    layers.discard(experiment)
    rewritten = sorted(layers & rewriting)
    require(not rewritten, f'{experiment}: a layer installed after its freeze rewrote earlier rows '
                           f'(source revision/absorption): ' + ', '.join(rewritten))
    # coordinator R (2026-12-09): a removed data revision is undone exactly: the owners its superseded.json retired
    # come back, each only if its evidence experiment was installed in an ancestor of F and it overlaps no kept row
    restored = []
    for layer in sorted(layers):
        rows = superseded_owners(layer)
        for row in rows or []:
            name = experiment_of(row['evidence'])
            require(added.get(name) in ancestors, f'{experiment}: superseded owner {row["symbol"]} of {layer} was not '
                                                  f'installed before the freeze')
            require(not any(r.get('va') is not None and r.get('size') and r['va'] < row['va'] + row['size']
                            and row['va'] < r['va'] + r['size'] for r in kept + restored),
                    f'{experiment}: restored owner {row["symbol"]} overlaps a kept owner')
            restored.append(row)
    kept = kept + restored
    gone = {(r.get('va'), r.get('size'), r.get('symbol'), r.get('evidence')) for r in removed}
    clash = sorted(tuple(r) for r in recorded if tuple(r) in gone)
    require(not clash, f'{experiment}: recorded owners would leave the view (not None -> X): {clash[:3]}')
    view = work / ('freeze-' + experiment)
    view.mkdir(parents=True, exist_ok=False)
    for item in inventory.iterdir():
        if item.is_file() and item.name != 'owners.json':
            shutil.copyfile(item, view / item.name)
    (view / 'owners.json').write_text(json.dumps(kept), encoding='utf-8')
    report = dict(experiment=experiment, freeze_commit=f, removed_rows=len(removed),
                  removed_layers=sorted(layers), restored=[[r['symbol'], r['restored_by_freeze_view']] for r in restored],
                  kept_rows=len(kept))
    (view / 'freeze-view.json').write_text(json.dumps(report, indent=1) + '\n', encoding='utf-8')
    return view, report

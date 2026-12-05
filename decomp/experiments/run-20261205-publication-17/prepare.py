"""Regenerate batch.json, reviewed-inputs.json and inputs-sha256.json of publication route 17 from HEAD.

    python decomp/experiments/run-20261205-publication-17/prepare.py (--run-inventory | --source-bytes N)
    python decomp/experiments/run-20261205-publication-17/prepare.py --check

Route 16's prepare.py (its rules unchanged, its notes follow below) with this route's constants: BASE e74791b47 (origin
main: the published route 16, 01cf06bab, plus a README refresh) and the inventory in .local/coverage30p17/physical.
Changes, each for a tool that waves 12 and 13 added after route 16 (no rule of route 16 is dropped):
- source_bytes is the numerator of the guarded inventory v7 (source-inventory-v7-20261205: inventory v6 = inventory v5
  with record v3 + inventory v5-absorption, each on the pinned inventory v4, with record v7's check_record); the ledger
  view of fresh_numerator() is inventory v4's (index-merge-v1 + index-split-v1), which v7 runs underneath;
- a new layer declaring `source_absorption` (tools/recovery_source_absorption.py, owner decision Q-EXECC-1) is listed
  in batch.json `source_absorptions` instead of refused; the runner checks every absorbed entry as the preflight does.
  `source_extension` layers are still refused;
- pins: the versioned code that the route's steps execute and that later work never edits (inventory v5/v5-absorption/
  v6/v7 directories, record tools v3-v7, source revision v3, source absorption v1), besides route 16's set;
  absorption-views.json is continued by every later absorption and stays UNPINNED like views.json.
Route 16's notes follow ("route 16"/"BASE" read as route 17/e74791b47 here, inventory v4 as inventory v7).

Route 15's prepare.py (route 14's rules) with this route's constants: BASE 60005bf87 (the published route 15) and the
inventory in .local/coverage30p16/physical. Two changes to the fixed pins, both about the build entry:
- route 14's build.py and cache_inputs.py are no longer pinned (route 15 ran them and froze them; this route's build.py
  runs route 13's build.py with its own cache_inputs.py, whose route-directory files are the route's own);
- the replay modules that cache_inputs.py adds to the cache context are derived from HEAD, not listed here: the c3
  modules that the installer head (d7_case_record_copy_install.py) imports and iteration-149 baseline.py does not list
  (RULES4's two as in route 14, and d7_rtl_except_handler.py of the wave 10 TOOLS commit; a later rules wave's replay
  the same way). They are printed as `cache_replays` for review and pinned; cache_inputs.py adds exactly the head's
  unlisted c3 imports in the build and refuses any that differs from its pin here.
The rules are route 14's, unchanged; test_route.py checks that they regenerate route 14's batch.json and
reviewed-inputs.json from its own transition (bd75a9cf9 -> 2f6a2c770) and route 15's (2f6a2c770 -> 60005bf87).
Route 14's notes follow (their "route 13"/"BASE" read as route 15/60005bf87 here). Nothing here certifies anything; the
route's audit, proofs, data checks, build and ledger steps do.

- rounds / fresh_verifiers: the experiments (and their verifiers) that recovery/accepted.json gained since BASE, in
  ledger order; source_revisions / dcu_retirements: new Pascal layers declaring them. A new layer declaring
  `source_extension` is refused: this route does not apply source extension v1 (its round is not installed).
- data_overlays: the storage adapters that native-index-audit-20261116/physical/inventory.py gained since BASE, in
  install order (the file lists them newest first); a new experiment directory with physical.py that is neither a
  registered adapter nor a ledger experiment is refused. layer_checks: rule `layer_checks()` (it reproduces route 13's
  24 families, see test_route.py) unless OVERRIDES names the family; ledger_at_freeze: new families whose frozen
  proof.json counts ledger readers (`readers_in_ledger`), as initialized-globals-20261130 in route 13.
- source_bytes: the numerator of the guarded inventory v4 (source-revision-views-20261201: inventory v3 of
  index-split-views-20261201, i.e. inventory v2 with the index-split-v1 ledger view, on the joined source revision
  record and views v1 + v2) in .local/coverage30p16/physical, which must be fresh for
  the current tree (--run-inventory builds it first; --source-bytes takes the number as given and route_precheck /
  check_data.py compare it later).
- reviewed-inputs.json: every file present at BASE and changed at HEAD, and every file added in an existing
  historical directory or outside decomp/experiments|recovered (validation-policy-80 allowed_addition), except the
  generated outputs the audit chain itself handles (ledger, manifest shards, catalog overlay, coverage map, docs) and
  this route's own directory; rows are exact Git identities (before = BASE blob or null, after = HEAD blob). The same
  rule regenerates route 13's reviewed-inputs.json exactly (test_route.py). A removed file is refused. The result is
  then put through the audit's own tree comparison and frozen-pin check (`audit_trees`, seconds, no manifests).
- inputs-sha256.json: SHA-256 of the HEAD blobs of every file of the new data families, the source-revision views
  code (v2 and v4), the index-split views (inventory v3, its ledger view and data check) with the index-split-v1 rule
  module, the Delphi71 manifest, the v1 transport, route 13's reused modules, the whole-EXE build chain and the
  replay modules that cache_inputs.py adds to the build's cache context (derived from HEAD, see above). Files that
  later work changes by design are not pinned (UNPINNED: the source revision records and views files, which every
  later revision continues; the installer head, tools/d7_lifter/probe.py, rules_wave.py, pack.py and
  installed_profiles.py, which every rules wave edits): a pin here becomes a frozen proof input once the route is
  published. They stay checked: reviewed-inputs.json rows for their transitions, the
  SHA-256 pins of records/views v1 inside the v2 readers, and the inventory report's input_sha256 (fresh_numerator).

--check regenerates everything (source_bytes from the existing batch.json unless given) and fails if any of the
three files differs.
"""
import argparse
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import subprocess
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
OWN = HERE.relative_to(ROOT).as_posix() + '/'
BASE = 'e74791b47cda63e9525368b58d03da4f0f3a72fd'
ROUTE13 = 'decomp/experiments/run-20261130-publication-13'
INVENTORY_MODULE = 'decomp/experiments/native-index-audit-20261116/physical/inventory.py'
PHYSICAL = ROOT / '.local/coverage30p17/physical'
LEDGER = 'recovery/accepted.json'
MANIFEST = 'decomp/recovered/project-manifest.json'
# The audit chain handles these itself (derived data, docs, manifest shards); checkpoint_prepare.py GENERATED.
GENERATED = frozenset({
    'recovery/accepted.json', 'decomp/recovered/project-manifest.json',
    'decomp/reference/native_index_recovery_overlay_v2.json', 'README.md', 'PROGRESS.md',
    'docs/RECOVERY_HISTORY.md', 'docs/recovery-progress-history/daily.csv',
    'docs/recovery-progress-history/progress.svg', 'decomp/experiments/semantic-coverage-map/index.html',
    'decomp/experiments/semantic-coverage-map/preview.svg',
})
GENERATED_PREFIXES = ('decomp/recovered/project-manifest/',)
# The whole-EXE build chain that build.py runs (route 13's build.py CHAIN), pinned here as of HEAD.
CHAIN = (
    'decomp/experiments/checkpoint-speed-3-20261127/build_speed.py',
    'decomp/experiments/recovery-iteration-149-20261127/profile_baseline.py',
    'decomp/experiments/recovery-iteration-149-20261127/baseline.py',
    'decomp/experiments/validation-catalog-122/compiler_paths.py',
    'decomp/experiments/validation-manifest-121/baseline.py',
    'decomp/experiments/validation-baseline-95/baseline.py',
)
# Fixed inputs of the route besides the data families (route 13's set, plus route 13's modules this route reuses).
# Route 14's build.py and cache_inputs.py are not run by this route (route 15's pins froze them). The replay modules
# that this route's cache_inputs.py adds to iteration-149's cache context (RULES4's two, d7_rtl_except_handler.py) are
# pinned from HEAD by generate() (cache_replays): the ones the installer head imports there.
FIXED_PINS = CHAIN + (
    'decomp/recovered/tools/Delphi71/manifest.json',
    ROUTE13 + '/build.py',
    ROUTE13 + '/compiler_paths_v2.py',
    ROUTE13 + '/history_inventory.py',
    ROUTE13 + '/mixed_runner.py',
    # index-split-v1 rule that the inventory v3 ledger view executes (index-split-views-20261201/index_split.py)
    'decomp/toolchain/c3/d7_index_split.py',
    # NEST (46cdfc5ba): d7-catch-class-v1 binder and its probe fixture (probe.py/rules_wave.py edits: UNPINNED)
    'decomp/toolchain/c3/d7_catch_class.py',
    'decomp/toolchain/c3/fixtures/d7_catch_class/delphi70/GameProbe.dll',
    'decomp/toolchain/c3/fixtures/d7_catch_class/delphi70/GameProbe.map',
    # route 17: record tools v3-v7 (record v7 executes v6 -> v5 -> v4 -> v3 from SHA-pinned bytes), source revision v3
    # (fully retired layers, Q-ANONI3) and source absorption v1 (Q-EXECC-1), which the runner and the data checks run
    'tools/recovery_source_revision_history_v3.py', 'tools/recovery_source_revision_history_v4.py',
    'tools/recovery_source_revision_history_v5.py', 'tools/recovery_source_revision_history_v6.py',
    'tools/recovery_source_revision_history_v7.py', 'tools/recovery_source_revision_v3.py',
    'tools/recovery_source_absorption.py',
    # route 17: catalog generator v3 (Q-DATA8-1), the runner's catalog step; it SHA-pins and runs generator v2
    'decomp/experiments/native-index-integration-20261203/generate.py',
    # route 17: the pinned Delphi 7.1 xpvm toolchain manifest, the third identity of transport v3 (compiler_paths_v3.py)
    'decomp/recovered/tools/Delphi71-xpvm/manifest.json',
)
PIN_DIRECTORIES = ('decomp/experiments/source-revision-views-20261130/', 'decomp/experiments/index-split-views-20261201/',
                   'decomp/experiments/source-revision-views-20261201/',  # inventory/data checks v4 (record v2)
                   'decomp/experiments/compiled-typeinfo-tails-v2-20261201/',  # FLAKE (f43c25dc4)
                   # route 17: guarded inventory v5 (record v3), v5-absorption, v6, v7 (check_data.py, prepare.py)
                   'decomp/experiments/source-revision-record-v3-20261204/',
                   'decomp/experiments/source-absorption-views-20261204/',
                   'decomp/experiments/source-inventory-v6-20261204/',
                   'decomp/experiments/source-inventory-v7-20261205/')
# Not pinned: source-revision-views-20261202/history_inventory.py (history inventory v5), which only map.py loads
# (a separate step after the checkpoint); a pin would freeze it for every later audit, as route 14's pin froze v4.
# Never pinned here (a published pin is frozen for every later audit): the revision records and views files, which
# each later source revision continues, and the round tooling each rules wave edits. Records/views v1 stay frozen by
# route 13's pins and are SHA-256-pinned by their v2 readers; their transitions are reviewed-inputs rows.
UNPINNED = frozenset({
    'decomp/recovered/source-revisions.json', 'decomp/recovered/source-revisions-2.json',
    'decomp/experiments/source-revision-views-20261130/views.json',
    'decomp/experiments/source-revision-views-20261201/views.json',
    # route 17: the absorption views, continued (`views.py add`) by every later absorbing round
    'decomp/experiments/source-absorption-views-20261204/absorption-views.json',
    'tools/d7_lifter/probe.py', 'tools/d7_lifter/rules_wave.py',
    # wave 10: the installer head (its _RULES_WAVE grows with every rules wave; iteration 149 hashes it into the cache
    # context itself), the round packer and the installed-profile list, also edited by every rules wave
    'decomp/toolchain/c3/d7_case_record_copy_install.py', 'tools/d7_lifter/pack.py',
    'tools/d7_lifter/installed_profiles.py',
})
# Guarded physical inventory v4 (inventory v3 = inventory v2 + the index-split-v1 ledger view, on the joined source
# revision record and views v1 + v2); check_data.py and map.py run it too.
VIEWS_INVENTORY = 'decomp/experiments/source-inventory-v7-20261205/inventory.py'  # route 17: guarded inventory v7
# inventory v4, whose ledger view (index-merge-v1 + index-split-v1) inventory v7 runs underneath (fresh_numerator)
LEDGER_VIEW_INVENTORY = 'decomp/experiments/source-revision-views-20261201/inventory.py'
# Explicit layer checks for a family the rule must not decide (none so far); a family listed here is not derived.
OVERRIDES = {}
DATA_CHECK = OWN + 'check_data.py'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def git(*args, check=True):
    return subprocess.run(['git', '-c', 'core.autocrlf=false', *args], cwd=ROOT, capture_output=True,
                          check=check).stdout


def tree(ref):
    """{path: blob id} of every tracked file at `ref` (validation-policy-80 tree())."""
    result = {}
    for row in git('ls-tree', '-rz', ref).split(b'\0'):
        if row:
            meta, name = row.split(b'\t', 1)
            mode, kind, identity = meta.split()
            require(mode in (b'100644', b'100755') and kind == b'blob', 'Linked/non-file Git input: ' + name.decode())
            result[name.decode()] = identity.decode()
    return result


def blobs(identities):
    """{blob id: bytes} through one `git cat-file --batch`."""
    identities = sorted(set(identities))
    if not identities:
        return {}
    out = subprocess.run(['git', 'cat-file', '--batch'], cwd=ROOT, input=''.join(i + '\n' for i in identities).encode(),
                         capture_output=True, check=True).stdout
    result, position = {}, 0
    for identity in identities:
        end = out.index(b'\n', position)
        oid, kind, size = out[position:end].split()
        require(oid.decode() == identity and kind == b'blob', 'Unexpected Git object ' + identity)
        start = end + 1
        result[identity] = out[start:start + int(size)]
        position = start + int(size) + 1
    return result


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def show(ref, path):
    return git('show', f'{ref}:{path}')


# ---- rounds ------------------------------------------------------------------------------------------------------

def rounds(base_ledger, head_ledger):
    """(experiment names gained by the ledger in its order, number of distinct new verifier paths)."""
    old = set(base_ledger['experiments'])
    verifiers, prior = head_ledger['experiment_verifiers'], base_ledger['experiment_verifiers']
    require(all(verifiers.get(name) == path for name, path in prior.items()), 'Historical verifier assignment changed')
    names = []
    for proof in head_ledger['experiments']:
        if proof in old:
            continue
        require(proof.startswith('decomp/experiments/') and proof.endswith('/proof.json'), 'Unexpected experiment ' + proof)
        names.append(proof.split('/')[2])
    fresh = {verifiers[name] for name in set(verifiers) - set(prior)}
    return names, len(fresh)


def layer_paths(ref):
    return [row['path'] for row in json.loads(show(ref, MANIFEST))['pascal_layers']]


def new_layers(base, head):
    """New Pascal layer shards at `head` (BASE's list must be its prefix), as parsed JSON."""
    old, new = layer_paths(base), layer_paths(head)
    require(new[:len(old)] == old, 'Pascal layer list of BASE is not a prefix of HEAD')
    return [json.loads(show(head, 'decomp/recovered/' + path)) for path in new[len(old):]]


def layer_declarations(layers):
    revisions, retirements, absorptions = [], [], []
    for layer in layers:
        require('source_extension' not in layer,
                f"{layer.get('module')} declares source_extension: route 17 does not apply source extension v1")
        if 'source_revision' in layer:
            revisions.append(layer['module'])
        if 'dcu_retirement' in layer:
            retirements.append(layer['module'])
        if 'source_absorption' in layer:  # route 17: source absorption v1 (the runner checks each absorbed entry)
            absorptions.append(layer['module'])
    return revisions, retirements, absorptions


# ---- data families -----------------------------------------------------------------------------------------------

EXPERIMENT_LITERAL = r"'([a-z0-9][a-z0-9-]*-2026\d{4})'"


def registered(text):
    """Experiments loaded by storage_adapters() through `NAME = 'experiment'` and `load_storage_adapter(NAME, read)`
    (the form of every registration since 2026-11-25), in file order (newest first). Older loop-based loads are not
    listed; data_overlays() refuses any new experiment literal outside this form. Route 16: the assignment may be
    spaced either way (`NAME ='experiment'`, as the wave-9 generator reruns wrote it); the form is otherwise route 14's."""
    names = dict(re.findall(r"^\s+(\w+)\s*=\s*" + EXPERIMENT_LITERAL + r"\s*$", text, re.M))
    result = []
    for argument in re.findall(r"load_storage_adapter\(\s*(\w+)\s*,", text):
        if argument in names and names[argument] not in result:
            result.append(names[argument])
    return result


def data_overlays(base, head):
    """Storage adapters registered since `base`, in install order (oldest first)."""
    old_text, new_text = (show(ref, INVENTORY_MODULE).decode() for ref in (base, head))
    old = set(registered(old_text)) | set(re.findall(EXPERIMENT_LITERAL, old_text))
    new = [name for name in registered(new_text) if name not in old]
    other = sorted(set(re.findall(EXPERIMENT_LITERAL, new_text)) - old - set(new))
    require(not other, 'New experiment names in inventory.py outside the registration form: ' + ', '.join(other))
    return list(reversed(new))


def layer_checks(files):
    """Checks of one data family from its files {name: text}: route 13's convention.

    replay.py / compile_literals.py (check mode) first when present; a verify.py that takes the inventory as its
    positional argument runs with it; otherwise verify.py runs plain, and also with `--inventory` when it declares a
    bare optional `--inventory` (its separate inventory check)."""
    checks = [[name] for name in ('replay.py', 'compile_literals.py') if name in files]
    verify = files['verify.py']
    if re.search(r"main\(sys\.argv\[1\]\)", verify):
        checks.append(['verify.py', '{inventory}'])
    else:
        checks.append(['verify.py'])
        if re.search(r"add_argument\(\s*['\"]--inventory['\"]\s*\)", verify):
            checks.append(['verify.py', '--inventory', '{inventory}'])
    return checks


def family_files(head_tree, name):
    prefix = f'decomp/experiments/{name}/'
    return {path[len(prefix):]: identity for path, identity in head_tree.items() if path.startswith(prefix)}


# ---- reviewed inputs ---------------------------------------------------------------------------------------------

def review_rows(before, after, own=OWN):
    """{path: {before, after}} of the transitions the audit needs reviewed; refuses removed files."""
    policy = load('_route17_policy80', ROOT / 'decomp/experiments/validation-policy-80/policy.py')
    removed = sorted(name for name in before if name not in after and not name.startswith(own))
    require(not removed, 'Removed historical files: ' + ', '.join(removed[:10]))
    rows = {}
    for name in sorted(after):
        if name.startswith(own) or name.startswith(GENERATED_PREFIXES) or name in GENERATED:
            continue
        if name in before:
            if before[name] != after[name] and name not in policy.DOCS:
                rows[name] = dict(after=after[name], before=before[name])
        elif not policy.allowed_addition(name, before):
            rows[name] = dict(after=after[name], before=None)
    return rows


def audit_trees(runner_path, reviewed_path, pins_path, before, after):
    """The audit's tree part (combined-53-20261124/checkpoint.py audit without the manifest transition): the reviewed
    rows, the historical tree comparison, frozen pins (this route's release included) and the route pins vs HEAD."""
    route = load('_route17_stage_runner', runner_path)
    tooling = route.base.route.prior.checkpoint.growth.tooling
    require(Path(tooling.INVENTORY).resolve() == Path(reviewed_path).resolve(), 'Runner reads another reviewed-inputs')
    reviewed = json.loads(Path(reviewed_path).read_bytes())['files']
    for name, row in reviewed.items():
        require(after.get(name) == row['after'] and before.get(name) in (row['before'], row['after']),
                'Unreviewed input transition: ' + name)
    route.base.legacy.old.compare(before, after)
    changed = {name for name in reviewed if name in before and before[name] != after.get(name)}
    pin_files = [k for k in before if k.endswith(('/inputs-sha256.json', '/validation-inputs.json'))]
    immutable = tooling.historical_pin_paths(ROOT, tuple(sorted({before[k] for k in pin_files})))
    for name in pin_files:
        require(not changed.intersection(immutable[before[name]]), 'Modified frozen proof input: ' + name)
    pins = json.loads(Path(pins_path).read_bytes())
    data = blobs(after[name] for name in pins if name in after)
    for name, digest in pins.items():
        require(name in after and hashlib.sha256(data[after[name]]).hexdigest() == digest, 'Data proof pin: ' + name)
    return dict(reviewed=len(reviewed), changed=len(changed), pin_files=len(pin_files), route_pins=len(pins))


# ---- source bytes ------------------------------------------------------------------------------------------------

def working_tree_is_head(materialize=False):
    """Tracked files equal HEAD and decomp/recovered/project.json is the materialization of HEAD's shards."""
    require(subprocess.run(['git', '-c', 'core.autocrlf=false', 'diff', '--quiet', 'HEAD', '--'], cwd=ROOT).returncode == 0,
            'Tracked files differ from HEAD: the inventory would not count HEAD')
    action = 'materialize' if materialize else 'check'
    subprocess.run([sys.executable, 'tools/project_manifest.py', action], cwd=ROOT, check=True, stdout=subprocess.DEVNULL)


def run_inventory(output=PHYSICAL):
    working_tree_is_head(materialize=True)
    subprocess.run([sys.executable, str(ROOT / VIEWS_INVENTORY), '--output', str(output)], cwd=ROOT, check=True)


def fresh_numerator(physical=PHYSICAL):
    """The numerator of the inventory v7 at `physical`, refused unless every input it hashed is the current file
    (the ledger as inventory v3's index-merge-v1 + index-split-v1 view of the current ledger) and the tree is HEAD."""
    working_tree_is_head()
    summary = json.loads((physical / 'summary.json').read_bytes())
    require(VIEWS_INVENTORY in summary['input_sha256'], f'{physical} is not an inventory v7 report')
    wrapper = load('_route17_ledger_view_inventory', ROOT / LEDGER_VIEW_INVENTORY)
    view, _ = wrapper.ledger_view(False)
    for path, digest in summary['input_sha256'].items():
        data = view if path == LEDGER else (ROOT / path).read_bytes()
        require(hashlib.sha256(data).hexdigest() == digest, f'Stale physical inventory {physical}: {path}')
    return summary['primary_metric']['numerator']


# ---- main --------------------------------------------------------------------------------------------------------

def cache_replays(head, after):
    """Replay modules cache_inputs.py adds at `head`: c3 imports of the installer head that iteration-149 baseline.py
    does not list."""
    cache_inputs = load('_route17_cache_inputs', HERE / 'cache_inputs.py')
    listed = cache_inputs.listed_modules(show(head, CHAIN[2]).decode('utf-8'))
    return cache_inputs.required_replays(show(head, cache_inputs.HEAD).decode('utf-8'), listed, after.__contains__)


def generate(head, source_bytes):
    before, after = tree(BASE), tree(head)
    git('merge-base', '--is-ancestor', BASE, head)
    # route 13's inputs-sha256.json pins its build chain; the audit keeps that pin frozen, and build.py adds the
    # rules-wave replay inputs through cache_inputs.py instead of an edit of iteration-149 baseline.py
    for name in CHAIN:
        require(after.get(name) == before.get(name), name + ' differs from BASE (route 13 pinned it): revert the edit')
    replays = cache_replays(head, after)
    base_ledger, head_ledger = (json.loads(show(ref, LEDGER)) for ref in (BASE, head))
    names, fresh = rounds(base_ledger, head_ledger)
    revisions, retirements, absorptions = layer_declarations(new_layers(BASE, head))
    overlays = data_overlays(BASE, head)
    require(not set(overlays) & set(names), 'A data overlay is also a ledger experiment')
    for name in overlays:
        require(f'decomp/experiments/{name}/physical.py' in after, name + ' has no physical.py')
        require(f'decomp/experiments/{name}/physical.py' not in before, name + ' existed at BASE')
    unregistered = sorted({path.split('/')[2] for path in after if path.endswith('/physical.py')
                           and path.startswith('decomp/experiments/') and path.count('/') == 3 and path not in before}
                          - set(overlays) - set(names))
    require(not unregistered, 'Data families not registered in storage_adapters(): ' + ', '.join(unregistered))
    checks, frozen_ledger = {}, []
    for name in overlays:
        files = family_files(after, name)
        texts = blobs(files[f] for f in ('verify.py', 'replay.py', 'compile_literals.py', 'proof.json') if f in files)
        text = {f: texts[files[f]].decode('utf-8') for f in files if files[f] in texts}
        require('verify.py' in text, name + ' has no verify.py')
        checks[name] = OVERRIDES.get(name) or layer_checks(text)
        if 'readers_in_ledger' in text.get('proof.json', ''):
            frozen_ledger.append(name)
    batch = dict(data_checks=[DATA_CHECK], data_overlays=overlays, dcc_checks=[], layer_checks=checks,
                 ledger_at_freeze=frozen_ledger, rounds=names, source_revisions=revisions, dcu_retirements=retirements,
                 source_absorptions=absorptions, fresh_verifiers=fresh, source_bytes=source_bytes)
    reviewed = dict(files=review_rows(before, after))
    pinned = set(FIXED_PINS) | set(replays) | {path for path in after if path.startswith(PIN_DIRECTORIES)}
    pinned |= {path for name in overlays for path in after if path.startswith(f'decomp/experiments/{name}/')}
    pinned -= UNPINNED
    missing = sorted(path for path in pinned if path not in after)
    require(not missing, 'Pinned inputs missing at HEAD: ' + ', '.join(missing))
    data = blobs(after[path] for path in pinned)
    pins = {path: hashlib.sha256(data[after[path]]).hexdigest() for path in sorted(pinned)}
    require(not set(replays) & UNPINNED, 'A cache replay module is listed as unpinned')
    return batch, reviewed, pins, (before, after)


def encode(value):
    return (json.dumps(value, indent=2, sort_keys=True) + '\n').encode()


def main():
    parser = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    group = parser.add_mutually_exclusive_group()
    group.add_argument('--source-bytes', type=int, help='numerator to record as given (checked later by check_data)')
    group.add_argument('--run-inventory', action='store_true', help='build the inventory v7 into ' + str(PHYSICAL))
    parser.add_argument('--check', action='store_true', help='fail if the committed route files differ')
    parser.add_argument('--head', default='HEAD')
    args = parser.parse_args()
    head = git('rev-parse', args.head).decode().strip()
    if args.run_inventory:
        run_inventory()
    if args.source_bytes is not None:
        source_bytes = args.source_bytes
    elif args.check and not args.run_inventory and (HERE / 'batch.json').exists():
        source_bytes = json.loads((HERE / 'batch.json').read_bytes())['source_bytes']
    else:
        source_bytes = fresh_numerator()
    batch, reviewed, pins, (before, after) = generate(head, source_bytes)
    outputs = {'batch.json': encode(batch), 'reviewed-inputs.json': encode(reviewed), 'inputs-sha256.json': encode(pins)}
    differing = [name for name, data in outputs.items()
                 if not (HERE / name).exists() or (HERE / name).read_bytes() != data]
    if args.check:
        require(not differing, 'Route files differ from HEAD ' + head[:12] + ': ' + ', '.join(differing)
                + ' (rerun prepare.py and commit)')
    else:
        for name, data in outputs.items():
            (HERE / name).write_bytes(data)
    audit = audit_trees(HERE / 'runner.py', HERE / 'reviewed-inputs.json', HERE / 'inputs-sha256.json', before, after)
    report = dict(head=head, base=BASE, written=[] if args.check else sorted(outputs), differing=differing,
                  rounds=batch['rounds'], fresh_verifiers=batch['fresh_verifiers'],
                  source_revisions=batch['source_revisions'], dcu_retirements=batch['dcu_retirements'],
                  source_absorptions=batch['source_absorptions'],
                  data_overlays=batch['data_overlays'], layer_checks=batch['layer_checks'],
                  ledger_at_freeze=batch['ledger_at_freeze'], source_bytes=batch['source_bytes'],
                  reviewed=sorted(reviewed['files']), pins=len(pins),
                  cache_replays=cache_replays(head, after), audit_trees=audit)
    print(json.dumps(report, indent=1), flush=True)


if __name__ == '__main__':
    main()

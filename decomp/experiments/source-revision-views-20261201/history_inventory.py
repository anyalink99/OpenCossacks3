"""The inventory module docs/recovery-progress-history/collect.py loads for a snapshot, under map.py of route 14.

Route 13's history_inventory.py (run-20261130-publication-13, SHA-pinned here and executed unchanged) gives each
snapshot the frozen inventory with the views of views v1 and record v1. A snapshot that carries record v2
(decomp/recovered/source-revisions-2.json) has source revision layers that record v1 alone does not list, so its
adapters get inventory v4's Views instead: the joined views v1 + v2 and the joined record v1 + v2, loaded and tied
through the snapshot's reader. A snapshot without record v2 gets route 13's SnapshotViews unchanged (the plain
manifest before every revision, otherwise views v1 and record v1). Route 13's views are the views v1 file of the
working tree, which ac21f8655 restored to its pinned bytes; the snapshots before it that continued record v1 and views
v1 in place (e.g. 7c678b3d6, the snapshot of 2026-12-01) give route 13's SnapshotViews their own views v1 instead, read
through the snapshot's reader like the record, once it is checked to be the pinned views v1 followed by a prefix of
views v2 and the snapshot's record the pinned record v1 followed by a prefix of record v2 (the joined files of the
working tree). Every adapter and adapter check is the frozen code.
Nothing but storage_adapters is exported.
"""
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
import types

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
_ROUTE13 = 'decomp/experiments/run-20261130-publication-13/history_inventory.py'
_ROUTE13_SHA256 = '1049813e8dadf6c733597b54b7cfa46a1aacb43e294c5a56475bcb6e088b9b86'


def _pinned(path, digest, name):
    data = (_ROOT / path).read_bytes()
    if hashlib.sha256(data).hexdigest() != digest:
        raise ValueError('Pinned module changed: ' + path)
    module = types.ModuleType(name)
    module.__file__ = str(_ROOT / path)
    sys.modules[name] = module
    exec(compile(data, str(_ROOT / path), 'exec'), module.__dict__)
    return module


_route13 = _pinned(_ROUTE13, _ROUTE13_SHA256, '_route14_history_route13')
_spec = importlib.util.spec_from_file_location('_route14_history_inventory_v4', _HERE / 'inventory.py')
_v4 = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_v4)


def _appended(reader, joined):
    """The views v1 file of a snapshot that continued record v1 and views v1 in place (before record v2), checked to be
    the pinned views v1 followed by a prefix of views v2 and to sit on a record that is a prefix of the joined record;
    None for a snapshot whose views v1 is absent or the pinned file itself (route 13's views then)."""
    path = _route13._wrapper.VIEWS
    if not _route13._present(reader, path):
        return None
    data = reader(path)
    if hashlib.sha256(data).hexdigest() == _v4.V1_VIEWS_SHA256:
        return None
    pinned = (_ROOT / path).read_bytes()
    _v4.require(hashlib.sha256(pinned).hexdigest() == _v4.V1_VIEWS_SHA256, 'Frozen views v1 changed: ' + path)
    first, views = json.loads(pinned), json.loads(data)
    _v4.require(isinstance(views, dict) and set(views) == set(first) and views['schema'] == first['schema']
                and views['meaning'] == first['meaning'] and isinstance(views['recorded_revisions'], int)
                and isinstance(views['groups'], list), 'Snapshot views v1 is not views v1 continued in place')
    count = len(first['groups'])
    _v4.require(views['groups'][:count] == first['groups']
                and first['recorded_revisions'] <= views['recorded_revisions'] <= joined['recorded_revisions']
                and views['groups'] == joined['groups'][:len(views['groups'])],
                'Snapshot views v1 is not the pinned views v1 followed by views v2')
    record = json.loads(reader(_v4.history.V1_RECORD))['revisions']
    current = _v4.history.load_record(lambda name: (_ROOT / name).read_bytes())['revisions']
    _v4.require(len(record) >= _v4.history.V1_REVISIONS and record == current[:len(record)],
                'Snapshot record v1 is not the pinned record v1 followed by record v2')
    return views


class SnapshotViews(_v4.Views):
    """Joined views of one snapshot carrying record v2; route 13's snapshot views otherwise (with the snapshot's own
    views v1 where the snapshot continued record v1 and views v1 in place, before record v2)."""

    legacy = None

    def load(self, reader, manifest):
        if self.record is not None or self.legacy is not None:
            return
        if not _route13._present(reader, _v4.history.RECORD):
            self.legacy = _route13.SnapshotViews(_appended(reader, self.views))
            self.legacy.load(reader, manifest)
            return
        super().load(reader, manifest)

    def view(self, name, reader, manifest):
        self.load(reader, manifest)
        if self.legacy is not None:
            return self.legacy.view(name, reader, manifest)
        return super().view(name, reader, manifest)


_frozen = _v4.frozen_inventory(SnapshotViews())
storage_adapters = _frozen.storage_adapters

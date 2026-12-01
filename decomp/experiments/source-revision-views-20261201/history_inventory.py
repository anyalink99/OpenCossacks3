"""The inventory module docs/recovery-progress-history/collect.py loads for a snapshot, under map.py of route 14.

Route 13's history_inventory.py (run-20261130-publication-13, SHA-pinned here and executed unchanged) gives each
snapshot the frozen inventory with the views of views v1 and record v1. A snapshot that carries record v2
(decomp/recovered/source-revisions-2.json) has source revision layers that record v1 alone does not list, so its
adapters get inventory v4's Views instead: the joined views v1 + v2 and the joined record v1 + v2, loaded and tied
through the snapshot's reader. A snapshot without record v2 gets route 13's SnapshotViews unchanged (the plain
manifest before every revision, otherwise views v1 and record v1). Every adapter and adapter check is the frozen code.
Nothing but storage_adapters is exported.
"""
import hashlib
import importlib.util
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


class SnapshotViews(_v4.Views):
    """Joined views of one snapshot carrying record v2; route 13's snapshot views otherwise."""

    legacy = None

    def load(self, reader, manifest):
        if self.record is not None or self.legacy is not None:
            return
        if not _route13._present(reader, _v4.history.RECORD):
            self.legacy = _route13.SnapshotViews()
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

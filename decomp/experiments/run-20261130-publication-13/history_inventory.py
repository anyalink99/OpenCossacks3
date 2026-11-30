"""The inventory module docs/recovery-progress-history/collect.py loads for a snapshot, under map.py of route 13.

collect.py (History.storage_intervals) loads the frozen native-index-audit-20261116/physical/inventory.py afresh for
every snapshot and runs its storage_adapters on that Git snapshot. map.py hands it this module instead: the same frozen
module object, built by source-revision-views-20261130/inventory.py `frozen_inventory(...)`, so each adapter listed in
views.json gets the pre-revision manifest (and reader) of the snapshot it runs on, after that snapshot's record is
checked; every other adapter and every adapter check is the frozen code, unchanged. A snapshot from before the source
revisions (no record, no views.json, no `source_revision` layer, e.g. the last commit of 2026-11-29) runs the frozen
adapters on its own manifest, as collect.py always did. Nothing but storage_adapters is exported.
"""
import importlib.util
from pathlib import Path

_views = Path(__file__).resolve().parent.parent / 'source-revision-views-20261130/inventory.py'
_spec = importlib.util.spec_from_file_location('_route13_history_views_inventory', _views)
_wrapper = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_wrapper)
_history = _wrapper.history


def _present(reader, path):
    try:
        reader(path)
    except Exception:  # collect's reader is `git show COMMIT:PATH`; a missing path raises CalledProcessError
        return False
    return True


class SnapshotViews(_wrapper.Views):
    """Views of one snapshot; the plain manifest for a snapshot from before every source revision."""

    plain = False

    def load(self, reader, manifest):
        if self.record is not None or self.plain:
            return
        if not _present(reader, _wrapper.VIEWS) and not _present(reader, _history.RECORD):
            _wrapper.require(not any('source_revision' in layer for layer in manifest.get('pascal_layers', [])),
                             'Source revision layers without a revision record')
            self.plain = True
            return
        super().load(reader, manifest)

    def view(self, name, reader, manifest):
        self.load(reader, manifest)
        if self.plain:
            return manifest, reader
        return super().view(name, reader, manifest)


_frozen = _wrapper.frozen_inventory(SnapshotViews())
storage_adapters = _frozen.storage_adapters

"""Tests of inventory v9: v8 pinned, the one record binding (record v8's check_record in inventory v7), pins, refusals.

    python decomp/experiments/source-inventory-v9-20261207/test_inventory.py
"""
import hashlib
import importlib.util
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
spec = importlib.util.spec_from_file_location('_inventory_v9_test', HERE / 'inventory.py')
inv = importlib.util.module_from_spec(spec)
spec.loader.exec_module(inv)
import recovery_source_revision_history_v7 as record_v7  # noqa: E402  (as inventory v7 imports it)
results = []


def check(name, ok, why=''):
    results.append((name, bool(ok), why))


def refuses(name, fn, text):
    try:
        fn()
    except ValueError as error:
        results.append((name, text in str(error), str(error)[:100]))
        return
    results.append((name, False, 'accepted'))


check('v8 pinned', hashlib.sha256((ROOT / inv.V8).read_bytes()).hexdigest() == inv.V8_SHA256)
check('v8 loaded from the pinned bytes and v7 from v8', inv.v7 is inv.v8.v7)
record = inv.v7.record
check('inventory v7 reads the record view', isinstance(record, inv.Record))
check('check_record is record v8\'s', record.check_record is inv.record_v8.check_record
      and record.check_record is not record_v7.check_record)
check('other attributes are record v7\'s', record.RECORDS == record_v7.RECORDS and record.split is record_v7.split
      and record.V6_SHA256 == record_v7.V6_SHA256 and record.compose is record_v7.compose)
check('TOOLS: record v7\'s, then record v8 and inventory v9 (TOOLS[0]/[1] as inventory v7 checks them)',
      record.TOOLS == (*record_v7.TOOLS, inv.RECORD_V8, inv.SELF)
      and record.TOOLS[1] == 'tools/recovery_source_revision_history_v6.py')
check('record v8 pins the same record v7 inventory v7 imported',
      inv.record_v8.V7_SHA256 == hashlib.sha256(Path(record_v7.__file__).read_bytes()).hexdigest())
check('v8 still binds its encoder', inv.v8.storage.encode is inv.v8.fast.encode)
refuses('a changed v8 is refused', lambda: inv.load_pinned(inv.V8, '0' * 64, '_bad_v8'), 'Pinned module changed')

failed = [r for r in results if not r[1]]
for name, ok, why in results:
    print(('PASS ' if ok else 'FAIL ') + name + (f' ({why})' if why and not ok else ''))
print(f'{len(results) - len(failed)}/{len(results)} passed')
sys.exit(1 if failed else 0)

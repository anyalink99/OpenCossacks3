# Persistent object list: recovered storage algorithms

`StorageList.pas` supplies 24 complete original bodies / 1,027 indexed bytes.
The mixed build installs only `layer.json`'s functions, not the carrier DLL,
anchors, generated VMT or compiler-only methods. `TStorageList` is a borrowed
32-bit class view of the existing engine object, identified as
`OSWPersistentClasses.TPersistentObjectList` by the independent IDR map.

The fields are native: items at +8, count +12, capacity +16, growth increment
at +20 and the release-buffer-on-clear flag at +24. Reserved +4 is unnamed.
Use the native constructor/lifetime; this partial class view is not a new
allocation API or a replacement native VMT.

The API covers Add/AddList, Insert, Delete/DeleteRange, Exchange/MoveItem,
Get/Put/Last, Remove, Pack, SetCapacity/SetCount, Push/Pop, Sort/QuickSort and
explicit object freeing. AddList is a shallow append. Count growth zeroes new
pointer slots; shrinking and deleting do not free pointed-to values. Pack
preserves the order of non-nil entries. Sort uses an unstable in-place
quicksort with the original register-calling comparator and stack fourth argument.

Get/Put/Delete/Insert/ranges require valid indices; Last requires a nonempty
list. Growth requires a valid positive native growth increment. No new bounds,
overflow or pointer-validity checks have been invented. Removed trailing slots
can retain old raw pointer values outside the logical Count.

DeleteAndFree and RemoveAndFree delete before calling TObject.Free. FreeItems
walks backwards, checks the current Count after each possible destructor side
effect, and does not itself reset Count. Clean frees items then dispatches Clear;
CleanAndDestroy dispatches Clean and the native destructor. These operations
require exclusively owned TObject-compatible entries, with no duplicate owned
pointers. Use plain deletion for borrowed/non-object entries.

Native boundaries remain explicit: IndexOf uses the original REPNE SCASD body;
allocation, move/fill and object lifecycle use pinned Delphi RTL. Constructor,
serialization and AddNulls are not recovered by this increment. The empty
IndexOf carrier body only supplies the compiler ABI and is never installed.

From the repository root, after setup/doctor and a suitable shared claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/coverage-data-20261025/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
```

Fresh verification compiles all real bodies again, independently bounds MAP/CFG,
reproves every native byte/reference and runs deterministic compiled fixtures.
The fixtures use real memory allocation, move/fill, sort callbacks and destruction;
only IndexOf is explicitly substituted with a linear fixture implementation.
This is not a native game run or arbitrary algorithm-edit placement support.

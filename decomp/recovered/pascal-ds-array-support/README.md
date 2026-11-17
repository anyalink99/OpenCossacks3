# Array virtual construction, text and completion

Three installed complete Pascal bodies / **295 outside-index instruction bytes**:
virtual default constructor67, TypeText202 and Prepare26. Original TDSTypeArray
VMT+10/+1C/+20 independently owns these entries. No runtime identity, metadata
or retained string storage is credited.

Prepare checks flag2, calls the accepted base CompleteMembers and then the
element's virtual Prepare. Base completion marks this type before element
completion. The separately recovered CreateArray call to virtual slot20 now
reaches this source. Element preparation remains virtual and can still reach
unrecovered implementations for other descriptor kinds.

TypeText produces `array [low..high] of element-text`, or `... of void` for a
nil element. Bounds always use signed Integer conversion. This human-readable
virtual description differs from the canonical array lookup key produced by
ArraySymbolName. The five compiler-managed string temporaries are finalized
together on both branches and exceptions.

The virtual default constructor invokes the accepted typed base constructor;
it preserves the native allocation/AfterConstruction exception frame. Array-
specific fields keep their allocator-initialized values. CreateArray is the
separate constructor that supplies bounds, element and kind6. Natural loader
use of the default constructor has not been exercised here.

All three bodies now come from source in the main mixed build. Direct base
construction/completion dependencies are already accepted source. Original
class64 VMT/metadata, stock string/allocation/exception runtimes, element virtual
implementations and59 bytes of immutable display-string storage remain retained
dependencies. The carrier VMT is never installed: use original class bindings,
not carrier allocations, owning-record copies or borrowed-view destruction.

[Ownership, strict overload ABI and complete proof](../../experiments/ds-array-support-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/ds-array-support-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter. Source edits to display or completion order need
an experimental full EXE and owned fixtures for signed bounds, nil/nested
elements, repeated completion and exception cleanup. The baseline path rejects
changed bytes. Source-edit, CPU execution and game runtime remain **pending**.

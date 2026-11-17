# Array type construction

One complete Pascal constructor / **204 instruction bytes**:163 indexed and
41 outside-index finally/constructor-tail bytes. The main manifest binds it
to005184F0 with the original64-byte TDSTypeArray class cell/VMT. No source VMT,
data, runtime identity or factory alias is installed or credited.

CreateArray generates the canonical array name when AName is empty, otherwise
copies the supplied name into a managed local. It invokes the accepted typed
base constructor with kind6, zero width/declared size and nil data, then records
Low at+34, High at+38 and Element at+3C. If Element's flag2 is set, it calls the
array object's virtual Prepare slot+20. Name cleanup and the constructor's
allocation exception frame retain their original order. A valid element
descriptor is required; this source adds no new nil-element policy.

The field-read correction ElementType.Flags follows the native value immediately
after its assignment. The first204-byte source probe read AElement.Flags and
failed the exact parameter-home grammar; the one targeted correction passed
the complete byte proof. No register/declaration permutations were attempted.

The declaration builder's existing binding to this VA now reaches source in the
main build. Canonical name generation and the typed base constructor also
resolve to already accepted source. Original code dependencies removed here
are the entire array constructor, including its previously omitted cleanup
tail. Original64-byte class metadata/VMT, virtual Prepare behavior and stock
allocation/string/exception runtimes remain dependencies. Element and owner
descriptors are borrowed; native allocation/lifetime and managed fields govern
the new array object. The carrier class must never be allocated in a native
fixture or used as an owning replacement record.

[Independent bounds, proof and checks](../../experiments/ds-array-construction-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/ds-array-construction-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter. An edit to naming, bounds or preparation policy
needs an experimental full EXE and owned fixtures for named/anonymous arrays,
element completion and exception cleanup. The baseline path rejects changed
bytes. Source-edit, CPU execution and game runtime remain **pending**.

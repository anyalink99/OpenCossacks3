# Class and program construction

Two installed complete Pascal constructors / **183 indexed instruction bytes**:
class77 and program106. The original108/128-byte class cells/VMTs govern native
allocation and lifetime; carrier VMTs are never installed. Runtime spans and
metadata receive zero source credit.

CreateClass invokes the accepted compile-type function constructor with nil
return type and function kind0, then stores the supplied Byte class kind at+60.
Its final4-byte AContext parameter is unused by the constructor body. The
older declaration factory's AParent name does not establish an inheritance
link. That factory's existing binding now reaches this source constructor.

CreateProgram removes flag7 when flag6 is present, sets the borrowed ParentProgram
pointer at+6C and invokes the accepted base constructor with the supplied return
type and function kind. It does not retain/copy the parent object. Root/current
blocks are at+64/+68, frame/argument sizes at+78/+7C. Original parent lifetime
and virtual default initialization remain responsibilities of the native object
model. Unknown tail slots are opaque; do not clone or clear them as records.

The entire two constructor bodies now come from source. Their direct shared
base constructor is already accepted source. Original VMT/managed metadata,
virtual default constructors and stock allocation/exception runtimes remain
dependencies. In particular, the program default constructor still creates its
root block, nesting state and hidden result variable in native code; this
increment does not claim that initialization complete.

[Independent proof and actual layout checks](../../experiments/ds-class-program-construction-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/ds-class-program-construction-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter. Edits to kind, flags or parent initialization
need an experimental full EXE and owned nested-program/class construction and
exception-cleanup fixtures. The baseline path rejects changed bytes. Source-edit,
CPU execution and game runtime remain **pending**.

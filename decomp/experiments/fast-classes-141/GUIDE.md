# Classes reader field and component lookup

The layer installs TReader.GetFieldClass, TReader.FindComponentClass and
AncestorIsValid from the pinned original Classes source. It uses the Delphi
native class and reader ABI. Treat objects and class pointers as borrowed
unless the original contract explicitly transfers ownership. Native registry
and initialization state remain original-owned.

```powershell
python decomp/experiments/fast-classes-141/verify.py
python decomp/decomp.py mixed build --project recovered
```

Preserve the original class and stream contracts when editing. Verify the
affected component lookup in an owned test image after proving the edit.
Source-edit and runtime demonstrations remain pending.

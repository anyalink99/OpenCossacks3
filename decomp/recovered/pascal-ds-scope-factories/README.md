# Scope class declaration factory

One installed complete Pascal body / **85 indexed instruction bytes** at
0051CE0C. A nonempty name is rejected when the existing FindAny lookup returns
a match. An empty name bypasses that lookup. Otherwise the method constructs
the original108-byte TDSTypeClass object and adds a nonnil result to the type
table through accepted source. It preserves the original absence of a new
scope-flag2 gate; other declaration methods have different policies.

Flags, Byte kind and the final32-bit constructor-context slot retain their
native ABI. The legacy source view calls that last slot AParent, but the native
77-byte constructor does not read it: **no inheritance link is established by
that name**. The actual owner passed here is the scope itself. The separately recovered
[class constructor](../pascal-ds-class-program-construction/README.md) now supplies
this main VA from source; the carrier exception boundary
is never installed or credited. Source factory metadata/VMT is not installed.

The104-byte scope is borrowed. Native class allocation and all unknown108-byte
class-tail ownership stay with the original class/VMT. Do not allocate carrier
views, copy/zero their opaque tails or free objects as owning records. The new
main binding supplies this caller from source; FindAny and AddType are already
accepted source. Original virtual default initialization, metadata/RTL and
other declaration policies remain boundaries.

[Proof, typed layouts and rejected adjacent candidates](../../experiments/ds-scope-factories-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/ds-scope-factories-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter. Changes to name gating or factory policy need an
experimental full EXE and owned named/anonymous/duplicate declaration fixtures.
The baseline path rejects changed bytes. Source-edit, CPU execution and game
runtime remain **pending**.

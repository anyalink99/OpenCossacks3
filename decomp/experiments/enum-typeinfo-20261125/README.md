# Type information of game enumerations

110 enumerations of 38 game units are declared in [units/](units/) as Pascal types, for example
`TXProjectMode = (pmNone, pmEdit, pmRun)` in `XTypes`. The mixed build writes their Delphi 7
type information from these declarations: the PPTypeInfo cell and the `tkEnumeration` record
(name, byte ordinal type, range, BaseType = own cell, value names, unit name). **10,867 bytes**
in 24 chunks. Library enumerations (VCL, SynEdit; 956 bytes) and 401 bytes outside a chunk
with the checked emission route stay native.

[verify.py](verify.py) compiles every unit with the pinned Delphi 7 compiler
(`decomp/recovered/tools/Delphi7`) and requires the compiled type information of each type to
equal the installer's encoding at the compiled address: all 110 match.
[physical.py](physical.py) requires each declaration in its unit file and compares the encoding
with the native image.

```powershell
python decomp/experiments/enum-typeinfo-20261125/verify.py
```

Edits: renaming a value or adding one changes the record size, which the fixed-address build
refuses; a supported edit is one that keeps the layout. Not done: relocation words of the two
pointers per type, publication route, runtime checks. The full unit declarations of these types
remain to be recovered with their code.

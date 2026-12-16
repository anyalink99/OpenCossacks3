# TypInfo.GetEnumValue

The full 98-byte body at VA `0x00420E8C` is installed. Delphi 7 source
[TypInfo.pas](../../recovered/pascal-fast-rtl-123/TypInfo.pas#L794)
is compiled via the existing `RTLProbe123` carrier.

The `tkInteger` branch calls `StrToInt`. For `tkEnumeration` with a negative
minimum, two `AnsiString` entries from `BooleanIdents` are used. Otherwise,
`GetEnumNameValue` resolves the name. As an independent witness for the table,
full replay of the already accepted `GetEnumName` is verified. MAP, relocations
of both pointers, and the static `False` and `True` entries are verified on both
sides. The table, RTTI, `GetEnumNameValue`, and direct-call implementations
retain their existing owners. The layer installs only the `GetEnumValue` body.

For fresh Delphi compilation and verification of the [full proof](proof.json), run
from a configured checkout:

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/typinfo-enum-value-20261120/verify.py
```

`--work NEW_DIRECTORY` saves the DLL and MAP. To change logic,
follow the [full EXE build procedure](../../recovered/README.md) and test
resolving regular enums, integer RTTI, and BOOL types. Trial Pascal edit,
global checkpoint, and in-game execution have not yet been verified.

# SysUtils Relative Path Token Parsing

This build includes the nested function `Next(var Lead: PChar): PChar` from
[`SysUtils.pas`](../../recovered/pascal-rtl-relative-token/SysUtils.pas).
It returns the start of the path component, overwrites the found separator with NUL, and
advances the by-reference pointer. When no separator is found, the next cursor
is `nil`. For an empty input pointer, the function returns `nil`.

Stock Delphi 7 source keeps the component start in a register. In the recovered
version, `Start` and `Token` denote a single local pointer available after
calling `AnsiStrScan`. This reproduces the stack access in the original without
changing the algorithm. The exact source revision used for the game's release
build is unknown.

Fresh build, MAP, and [proof](proof.json) confirm all instructions and
the `SysUtils.AnsiStrScan` call relocation in interval `0040D2E0..0040D310`
(right-exclusive). Two calls to the previously accepted
[ExtractFilePathNoDrive](../rtl-relative-path-20261121/README.md) and five
calls to `Next` in the parent procedure confirm the owner. The outer
`ExtractRelativePath` procedure and the `AnsiStrScan` dependency remain at
their existing addresses. Only the 48 bytes of `Next` are credited.

Re-run verification from the repository root:

```powershell
python tools/recovery.py run --claim CLAIM --batch decomp/experiments/sysutils-relative-path-token-20261124/cases.json -- python decomp/experiments/validation-catalog-122/compiler_paths.py decomp/experiments/sysutils-relative-path-token-20261124/verify.py
```

To verify edits to this source, use the
[full EXE build](../../recovered/README.md) and test a nested path,
a single component without a separator, and an empty path. Post-edit verification and
in-game execution remain pending.

# Delphi Variant String Conversions

Seven bodies totaling 1,323 bytes. [Bounds](forecast.json) · [Proofs](proof.json)

The batch converts string Variants to Integer, Int64, Boolean, Double,
TDateTime, and Currency, and selects string conversion during casting.
OleAut32 calls are bound via the full names of five APIs, their cells, and
`GetProcAddress`. Both `TryStrToFloat` overloads, signed Boolean
representation, HRESULT handling, and WideString cleanup paths are verified.

The full unit compiles as `VariantsRecovered`. Using a distinct name lets
Delphi resolve intrinsic procedures through the stock Variants DCU.
Verification checks the remaining source text against the reference snapshot.
Stock VarUtils, system conversions, and uninstalled functions currently
use existing bindings.

After editing, build the [full EXE](../../recovered/README.md). In an isolated
scenario, test valid and invalid strings, overflow, locale handling,
booleans, and temporary WideString cleanup.
Source-edit and runtime verification remain pending.

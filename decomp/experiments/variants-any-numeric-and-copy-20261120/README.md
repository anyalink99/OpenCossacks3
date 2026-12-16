# Delphi Variant Numeric Conversions and Deep Copy

This batch installs nine bodies from [VariantsRecovered.pas](../../recovered/pascal-variants-source-20261120/VariantsRecovered.pas). They handle Any numeric values, forced casting, Boolean-to-BSTR conversion, and deep Variant copying.

Fresh Delphi 7 compilation and MAP confirm the body owners. Verification covers the full CFG of every installed body, including finally blocks, and replays native bytes after relocation. Identification of the remaining numeric dispatchers relies on TVarType inputs and transitions to separately named string and system conversions. OleAut32 bindings verify export names and ABI, and RefAnyProc verifies handler registration in Variants initialization.

The source is wired into the full image via the manifest. The edit verification path is described in [CONTRIBUTING.md](../../../CONTRIBUTING.md). The dispatchers with embedded jump tables and VarUtils implementations remain base-image dependencies. Modified-EXE and in-game verification remain pending.

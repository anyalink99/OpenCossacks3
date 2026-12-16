# Delphi Variant Conversions and Custom Type Promotion

This batch installs bodies from [VariantsRecovered.pas](../../recovered/pascal-variants-source-20261120/VariantsRecovered.pas). The family includes OleAut32 conversions, Any handling, conversions to OLE strings and interfaces, custom Variant dispatch, and TCustomVariantType methods.

For every body, fresh Delphi 7 compilation produces the code and MAP. Verification checks declarations, full CFGs with finally handlers, relocations, interval ownership, and exact replay of native bytes. VarUtils initialization confirms the specific OleAut32 procedure VariantChangeTypeEx. The VariantInit import is verified by DLL and name. Variants initialization binds ChangeAnyProc to the parameterless VarCastError handler. Overloads taking TVarType are bound via the register ABI.

The source is wired into the full image via the manifest. To test an edit, rebuild the carrier, update affected proofs, and pass full verification per [CONTRIBUTING.md](../../../CONTRIBUTING.md). Modified-EXE behavior and source-edit paths remain pending for this batch. Adjacent runtime routines and dynamic custom Variant calls remain base-image dependencies.

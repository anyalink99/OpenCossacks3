# Delphi TTypeInfo and Published Property References

This module recovers 6,116 fields totaling 28,249 bytes. Verification compiles nine sets of Delphi sources. Matching the source declaration, type kind, and type name binds each freshly compiled record to the single corresponding native RTTI entry. For published properties, the declaring class, instance size, unit, `TPropData` entry order, and type are also verified.

The model captures named type kinds, type and enum names, ordinal types and bounds, method signatures and parameter flags, set element types, parent types, and class references. Address fields store a qualified implementation name or a `(type kind, type name)` pair. `bindings.json` anchors the placement of named objects; Pascal method references are resolved from the accepted ledger and manifest. The persisted model in `selection.json` uniquely defines the source value of every field. `source_entries(root)` emits the file offset, field role, and generated content. Strings are rebuilt in Delphi `ShortString` format; pointers and integers follow the field type and width.

Initial selection subtracts existing source-backed fields. Verification then recompiles, checks every field binding and position, and reconstructs all claimed bytes over an inverted copy of the EXE.

    python tools/recovery.py run --claim CLAIM --batch decomp/experiments/delphi-type-descriptors-20261124/recovery-targets.json -- python decomp/experiments/delphi-type-descriptors-20261124/verify.py

The full mixed build and its physical accounting belong to publication with the shared second-batch installer. Modifying a Delphi declaration requires updating dependent types and bindings, then rebuilding and verifying the full image. Behavioral edits and in-game verification remain pending.

# Delphi Classes Property RTTI and Component Reading

Eleven bodies from [Classes.pas](../../recovered/pascal-fast-rtl-123/Classes.pas) handle interface and Variant properties, component references, read recovery, error paths, and memory stream growth.

Verification uses a fresh Delphi 7 compilation, MAP, full CFG, and byte-exact replay after relocations. Overloads of `Supports` and `TypInfo` routines are confirmed by argument types and full bodies. For component references, GUIDs, RTTI descriptors, and classes are verified. Error fields, property separator, and allocation flags are bound to typed owners.

The bodies are included in the full build per [CONTRIBUTING.md](../../../CONTRIBUTING.md). RTTI data, error resources, and remaining system handlers retain native owners. Edit and behavior tests remain pending.

# Alignment fill before type-information records (linker-alignment-fill-typed-5-20261203)

Rule, generator, witness, replay, verify and storage adapter of [linker-alignment-fill-typed-3-20261202](../linker-alignment-fill-typed-3-20261202/README.md),
unchanged except for the module name, the manifest tag (`alignment_fill_typed5_proof`) and one change in
[typed.py](typed.py): `TYPED_EVIDENCE` additionally lists the 28 compiled TypeInfo producers accepted after the list was
written (compiled-typeinfo-tails-*, anonymous-dynarray-typeinfo-*, system-builtin-typeinfo, compiled-interface-declarations,
compiled-typeinfo-library-elements, class-typeinfo-counts; explicit pinned paths). Their records open with the same
PPTypeInfo self cell (`<kind>.<name>@<va>.self`) and are laid out by the same Delphi 7 compiler, so the batch-1 witness
(fresh DCC32: code fill 90 / 8B C0 / 8D 40 00 before every type-information record) applies unchanged. Before this the
gaps between such records were classed `string -> string`, which demands zero, and were refused (native mismatch).

Base: wave 13 local main 3e61e6402 (guarded inventory 5,601,244), generated after linker-alignment-fill-27-20261203.

**62 fills, 133 B** in 18 chunks (code fill before a typed record start). On 3e61e6402 after fill-27: `{"chunks": 18, "fills": 62, "bytes": 133, "native_mismatch": 0, "unrouted": 25}`.

Proved in the scratch clone C:/Temp/w13-EXECB (no claim): install, installed view and project manifest check passed;
guarded inventory after both batches 5,601,400 (+156 with fill-27); verify against it: 0 failing.

Full-EXE checkpoint, source-edit and runtime stages are pending (a fill carries no behaviour).

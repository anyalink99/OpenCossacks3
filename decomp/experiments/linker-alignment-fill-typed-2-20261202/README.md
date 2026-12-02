# Alignment fill before type-information records, batch 2

Rule, generator, typed classification, witnesses, replay, verify and storage adapter of
[linker-alignment-fill-typed-20261130](../linker-alignment-fill-typed-20261130/README.md) (owner decision 2026-11-30),
unchanged except for the module name and the manifest tag `alignment_fill_typed2_proof`. Batch 1 selected only gaps
whose preceding range was already source-owned; since then the preceding items of more gaps were installed (compiled
TypeInfo tails, class-metadata witnesses 5-7, library-element and method TypeInfo, interface declarations, subtable
placement).

**43 fills, 86 B** in 14 chunks (generate.py on the guarded inventory after compiled-literal-pools-3): every gap lies
between a source-owned `string`-kind item and the PPTypeInfo self cell (or enumeration TypeInfo) that opens a record of
a typed-description producer (editor-type-declarations 81 B, detached-class-type-headers 4 B, enum-typeinfo 1 B); the
fill is the Delphi code fill `90` / `8B C0` / `8D 40 00`. No native mismatch; 6 candidate gaps lie in chunks without a
`source_strings` route and stay native. excluded-reservations.json is batch 1's list (claims of 2026-11-30), kept
unchanged; gaps inside those old ranges wait for a later batch.

# Width/address support — 17 November 2026

Four first-probe matches: ScalarWidth94, WidthBytes82, ClampScale12 and
ClearAddress32, **220 full bytes**. Of these192 are indexed machine instructions
and28 are compiler-generated inline table data omitted from the historical
index. The data is part of one full function extent and receives no duplicate
standalone credit. [Source API and remaining dependencies](../../recovered/pascal-tx64-widths/README.md).

`native_ownership.py` ran before source probing. Fixed owners, complete native
CFGs, the adjacent CMP6/unsigned JA/JMP dispatch, seven relocated cells and
owned targets establish the inline table independently. The unchanged existing
`d7_case_link` profile proves complete code/data coverage, native/compiled table
layout, all address identities and replay. Other bodies use unchanged ordinary
full CFG/prove_body/replay. Manifest integration already supports this profile;
no shared checker or historical evidence was edited.

`proof.json` records fresh real Pascal, MAP/full graphs, exact ABI/relocations,
the two accepted clear-operation bindings, seven layout queries and eight
targeted corruptions refused. `inputs-sha256.json` protects all source and
transitive checker inputs. Compiler source/DLL/MAP/logs/graphs are archived
locally. Original signed comparison behavior in unsigned mode is explicit in
source and preserved. No behavior correction or execution is claimed.

The aggregate full-EXE checkpoint is separate; source-edit and runtime pending.
Measurement includes native ownership, compile/proof and integration through
the final checkpoint. CPU, RAM, token and monetary usage were not measured.

# Original VCL source proof 107

The original Delphi 7 Controls and Graphics sources produced 537 unique new
structural candidates. Independent terminal identities and complete strict body
proofs reduced this to an installed subset of 236 functions / 12,367 indexed
bytes. Complete proved bodies contain 12,442 bytes; 75 outside-index SEH tail
bytes are reported separately. Structural similarity alone never gives credit.

Exact claim: `274be959-2fa2-4885-95f9-7bab7860b61f`, actor Niotid. The earlier
resource-only calibration claim is `b7f42bd9-131c-4109-bd82-4308a688d901`.
`api.json` is the selected inventory; `excluded.json` records rejected aliases,
empty/scaffold methods and ambiguous overloads. Each selected method must have
one identified source declaration without ASM and one MAP entry.

Run `python decomp/experiments/official-vcl-107/verify.py` through guarded recovery
run. Initial creation uses `--freeze --install`; default verification compiles
fresh original source and repeats complete native/MAP/CFG/prove_body/replay,
ownership and input pin checks. Original immutable helpers are imported; none is
weakened. Constructor cleanup and managed SEH use their existing strict profiles.
The Windows terminal checker supports duplicate IAT entries only when each exact
FF25 thunk independently names the same DLL/export and has HIGHLOW relocation.

`calibration.json` contains proposals, not accepted bindings. Native class/VMT,
original RTL catalog, historical explicit ABI declarations and matching complete
resource identities supply independently checked boundaries. Transitive bodies
receive bindings only after full exact proof. Unresolved candidates are ignored
by the installed inventory. No source credit is assigned to stock DCUs, imports,
ASM, carrier startup, native metadata or these zero-credit dependencies.

Fresh source, DLL, DCU, MAP, proof and diagnostics remain under `.local/vcl107`.
No repeated historical or new negative-test matrix was run. The integrating
parent handles aggregate full EXE validation; engine, UI and edited-image
behavior remain pending and are not reported as passed stages.

# Script values61: Full Sources, ABI, and Verifiable Edit

Accepted **816 new bodies / 50,261 indexed + 86 outside-index = 50,347 full bytes**:
755 script APIs and 61 related native value services. Sources are installed in
main `recovered/project.json`. [API, types, and ownership](../../recovered/pascal-script-values/README.md).
Existing stock RTL/DCU `Classes.TCollection.GetCount` is excluded: its 7 bytes
add no coverage and create no second main output range.

Unique coverage: **528,909 → 579,170 / 2,997,258**, i.e.
**17.646428836% → 19.323328189% (+1.676899353 pp)**. Total: 5,821 full Pascal
bodies / 591,605 full bytes, of which 12,435 are outside the fixed index.
Main holds 5,741 bodies / 574,344 indexed / 586,779 full bytes = 19.162314355%.
Denominator, legacy checkers, and historical frozen artifacts are preserved.

## Proofs

- `build.py` freshly compiles actual Pascal files. Native index, full MAP/CFG
  bounds, `scalar-SEH1`, relocation bindings, and `prove_body` run under unchanged
  profiles. No carrier, VMT, marker/data table, stub, ASM, or duplicate DCU entry
  receives source credit.
- `verify.py` verifies independent source declarations of 755 script APIs,
  original registration-pointer sites, borrowed VMT slots, all field layouts,
  and non-overlap with the accepted ledger and every existing main layer.
- **4,952 negative checks**: truncation, opcode/native opcode, MAP cut, removed
  `RET` with mandatory full byte proof, corrupted targets, SEH frame count/tail,
  foreign segment, and duplicate stock-RTL identity.
- **1,777 owned Win32 CPU checks**, including 1,270 layout checks. Three script
  APIs are tested on the normal path, missing owner, and callback exception, with
  real caller scope for string returns. Two native enum-name APIs test owned
  strings, low ordinal bits, and refcount restoration.
- The saved Ghidra database yielded four matching 32-byte samples. The selected
  decompile entry was unavailable and no re-analysis was run; this limitation is
  recorded in `provenance.json` rather than claimed as a successful decompile.

`proof.json` contains the full positive/negative report; `inputs-sha256.json`
records actual new and unchanged transitive inputs. Regular and mapped edit demos
use separate owned workspaces and locks (`values61-edit` and `values61-mapped-edit`)
so parallel mandatory fresh checks do not contend on one mutable project; `cache54`
timeout and checks of both frozen results stay unchanged. Existing main-target
classification is an acceptance snapshot so later disjoint recoveries do not
rewrite the historical report; live main-overlap verification remains mandatory.

## Pascal → Full EXE → Behavior

`edit_demo.py` changes only the guard `Input0<0` → `Input0<=0` in
`GetLightPatternID`: index 0 yields an empty string. Baseline has the original
5,768,048 bytes and SHA256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
The edited EXE differs by a single `JL` → `JLE`; SHA256
`014183b5a908f7946653b2bba0a6414847e9b2b5427e350fe77745f6a054045c`.
The behavioral fixture recompiles the modified Pascal and checks updated
expectations, layouts, and unchanged `String` cleanup.

`mapped_edit.py` additionally runs the **actual 101 getter bytes from each full
EXE** in two owned processes: **540 baseline / 492 edited CPU checks**,
48 → 32 item lookups. Strictly verified absence of absolute relocations/data
operands, closed branch bounds, and exactly five permitted call targets.
The five callback boundaries are substituted only in owned memory, while the
selected body stays unchanged before/after execution. EXE files are SHA-verified
and never patched. The rest of the mapped image is not claimed rebased/executable;
PE entry, imports initialization, game VM, and native owning objects are not run.

`edit-demo.json` and `mapped-edit-demo.json` add no duplicate coverage and are
reproduced by fresh commands during verification. Installed game, Steam, mods,
profile, and assets are untouched; live frames/rendering are not proved.

All candidate/survey claims for this batch were released, leaving the exact
full-range claim for local handoff. Source commits are not pushed to `origin`
and `main` is unchanged. Next connected frontier: managed state/collection
iteration and complex state-logic routines. Scripting, GUI, groups, and native
VM remain incomplete.

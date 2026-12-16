# Pascal Modification: Two Entries, Shared Helper, Loop

This is a verification of the modification toolchain, **not newly recovered functions**.
The baseline `decomp/recovered` is untouched. The generated interfaces of two
previously accepted procedures are preserved; in the implementation, a private
`C3KeepValue` performing four XORs in a loop is added, and both procedures call it
before writing their field. This is an intentionally non-trivial call/CFG example,
not a proposed gameplay change.

Result:

- original addresses `$00553934` and `$0058DE50` are preserved via `JMP`;
- each body grew from 7 to 22 bytes; the shared helper is 19 bytes;
- `.c3text` holds 126 bytes, including alignment and two entry adapters;
- both procedures call the single relocated helper;
- Windows `SEC_IMAGE` loaded the EXE without executing game initializers;
- `2 × 64` calls through the real original entry points matched the relocated compiler graph
  on `EAX`/`EDX`/`ECX`, condition flags, and owned memory, with zero access faults;
- an additional `2 × 64` calls matched the original native setter bodies
  under the same checks: 256 passing cases in total.

Comparisons against the modified code and original setters are reported **separately**;
this is not a proof of equivalence on all inputs.
A generated interface does not prove the original prototype. Original
`MOV [EAX+field], EDX; RET` preserves `EAX`/`EDX`/`ECX` and flags, whereas the new Delphi code
calling a helper does not. `--preserve-setter-registers` inserts a native-instruction-verified
`PUSH`/`POP` adapter to uphold that contract; other entry shapes are unsupported and rejected.
Unknown indirect entries into the interior of old bodies are not claimed absent.
This version forbids image-data references, imports, indirect jumps/calls,
SEH, and x87—they must not silently slip into the new EXE.

## Reproduction

From the repository root:

```powershell
python decomp/decomp.py batch init --source recovered --project .local/graph-copy
Copy-Item decomp/experiments/graph-mod/C3NativePrimitives.pas decomp/.local/graph-copy/pascal-primitives-fields/C3NativePrimitives.pas
cmd /c decomp\toolchain\c3\build_pe_leaf_worker.bat
python decomp/decomp.py graph-link --project .local/graph-copy --function sub_00553934 --function sub_0058DE50 --output .local/graph-copy/build/cossacks.graph.exe --allow-source-edits --preserve-setter-registers --cpu-fixtures experiments/graph-mod/cpu-fixtures.json --worker experiments/graph-mod/pe_leaf_worker.exe
```

`--cpu-fixtures` explicitly opts into executing trusted modified code
with the specified owned inputs. It is not a sandbox for arbitrary Pascal:
CFG validation does not prove memory safety or loop termination.
The helper worker is timeout-bounded, not a security sandbox.
Without this argument, `graph-link` only builds the image.

## Game Launch

A separate earlier `7 → 15`-byte leaf EXE from `../grown-leaf` was launched
normally in an isolated directory with installed game assets.
The menus and a map with 18 peasants were confirmed natively; simulation paused
when the window lacked focus. This is a **partial runtime smoke**, not a full passing
run and not confirmation that the game executed the modified function itself.
No screenshots, keyboard input, or focus changes were used.
The report is preserved here as `runtime-grown-leaf.json`; its failure status is not hidden.

An earlier graph EXE **without adapters** also reached the menu natively, failed to
load a map without focus, and then exited. The owner confirmed closing the test windows
manually. `runtime-graph-before-adapters.json` preserves the raw failure without calling
it a crash or hiding the failed smoke.
A separate full game smoke for the current graph EXE with adapters is still needed:

```powershell
python decomp/decomp.py runtime prepare --executable experiments/graph-mod/cossacks.graph.exe --evidence experiments/graph-mod/placement-report.json --package .local/runtime-graph
python decomp/decomp.py runtime run --package .local/runtime-graph --startup 45 --duration 15
```

Preparation re-derives every permitted difference from the baseline and
compares the entire file. Any undeclared edit to another section is rejected even
if its SHA is listed in the report. The installed game is never overwritten, and
test junction directories must not be recursively deleted through links.

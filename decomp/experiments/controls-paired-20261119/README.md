# Controls: Mouse Capture, Drag/Drop, and Window Atoms

Verified 14 previously unclaimed Delphi functions from original `Controls.pas`. All 2,226 forecast bytes passed fresh compilation, MAP, boundary and full CFG checks, ABI, relocation, and exact replay. All 14 intervals are installed as a separate layer of the main project. [Forecast](forecast.json) · [Full proofs](proof.json)

## Selection Comparison

Both rankings received the same 46 unclaimed groups on `f030ca00`. Two forecast-size brackets were selected for comparison: 200-399 and 700-899 bytes. In each bracket, we took the top independent candidate from each ranking in Controls on the same carrier type, keeping expected effort by size similar while function counts differed. Order and membership of all four families were frozen before claiming and first compilation. Work alternated on shared evidence.

| Bracket and method | Rank in own list | Family | Functions | Forecast / accepted, bytes | Individual body checks | Time from forecast freeze to last family pass |
| --- | ---: | --- | ---: | ---: | ---: | ---: |
| Large, standard | 2 | DragObject | 6 | 811 / 811 | 13 | 424.4 s |
| Large, by dependencies | 2 | ActiveDrag | 2 | 803 / 803 | 5 | 425.2 s |
| Medium, by dependencies | 1 | CaptureControl | 3 | 276 / 276 | 8 | 425.9 s |
| Medium, standard | 3 | ControlAtom | 3 | 336 / 336 | 8 | 460.2 s |

From selection start to the last strict confirmation took 8 min 20 s—roughly 16.0k bytes/h across all four families combined. Clocks in the last column run concurrently. A major portion of the work—establishing global data identity—helped multiple families, limiting a clean speed comparison between the two methods. Total time of completed prep and verification commands per row was 3.44 / 3.33 / 2.81 / 3.95 s, excluding evidence authoring, process startup, coordination, and one aborted evidence build. Global verification, project packaging, and full EXE build follow this window. The standard ranking is retained. [Timings, refusals, and per-body results](results.json)

## Compilations and Re-checks

Each family had its own fresh Delphi DLL/MAP and DCU set. The first check detected an unproven binding in all 14 bodies. The first replay round accepted nine bodies; the next checked only the remaining five and accepted four; the final replay checked only `DoneControls`. Total working probes: four compilations, 34 body checks, zero recompilations to fix bindings. After installation, the independent verifier rebuilds one combined carrier and reconciles all 14 bodies.

Verification of `InitControls` in the first evidence-building attempt halted before producing results for three bodies. The native window-atom format uses prefix `Unicor`; Delphi uses `Delphi`. The evidence verifies both exact literals, the separate `ControlOfs` format, two `GlobalAddAtomA` calls, width of the stored `AX`, and corresponding MAP names. `InitControls` serves as a witness and is not among the installed functions.

Before compilation, publication 711 diagnostic rules emitted zero warnings on the original VCL142 carrier. Compilations succeeded. Body address checks detected refusals separately. The rules had no instance of a prior link refusal or overload conflict here on which to measure time savings.

Instruction hints eliminated seven mentions across three functions. For 13 of 14 functions, the tool preserved the address of the operand pair under review. The independently established name appeared in the final list in only four of 13 cases; in the other nine it was absent even from the initial name list. `DragTo` produced no address probe. The seven filtered mentions were not seven saved compiler runs. A future comparison needs lookup of `implementation`-section global variables and their write sites. [Raw hints](preflight.json)

## Usage and Boundaries

The source unit lives in `decomp/recovered/pascal-vcl-142/Controls.pas`. `SetCaptureControl` and `IsControlMouseMsg` handle mouse capture and mouse message dispatch. `DragInit`, `DragTo`, and related methods drive dragging and docking. `CreateHandle`, `WMDestroy`, and `DoneControls` handle window properties and unit resources. Proven variables use original storage. References to `TControl` and `TDragObject`, window handles, loaded DLLs, and VCL objects preserve Delphi and Win32 ownership rules; the program gains no authority to free them via the new layer. Data, initialization code, Win32, and part of the callees remain external to this scope.

To verify the unmodified layer, run `verify.py` via guarded run. For development, edit the implementation in a working copy of the Pascal project, build a full image with `python decomp/decomp.py mixed build --project PROJECT --allow-changes`, and test mouse capture, drag start/cancel, and window destruction in an owned process. Intentional edit and GUI behavior testing remain open for this scope.

# Delphi VCL keyboard state and grid axis calculations

Three bodies from the Delphi 7 `Forms` and `Grids` sources now contribute
380 bytes to the mixed build. The existing Delphi carriers compile the
original source. [The proof](proof.json) records the two MAPs, full CFGs,
encoded operands, and exact replay for the selected declarations.

| Source | Evidence |
| --- | --- |
| [Forms.pas](../../recovered/pascal-fast-vcl-109/Forms.pas) | The explicit `TKeyboardState` overload maps keyboard state to the `TShiftState` set. |
| [Grids.pas](../../recovered/pascal-fast-vcl-120/Grids.pas) | The local `CalcAxis` in `CalcDrawInfo` computes draw extent. The local `CalcAxis` in `BoxRect` clips grid bounds and computes screen coordinates. |

The grid functions borrow draw-info records. Their callers, callbacks and
screen-rectangle state retain their existing owners. The verifier checks
the overload ordinals against the DCC32 MAP and reruns complete CFG and
byte replay. It reuses the operand bindings from the pinned historical
archives for the same compiled and native hashes.

```powershell
python tools/recovery.py run --claim CLAIM -- PATH_TO_CORE_PYTHON decomp/experiments/vcl-stock-overloads-20261120/verify.py
```

`--work NEW_DIRECTORY` retains both new carriers and MAPs. After a source
edit, build the [mixed EXE](../../recovered/README.md) and exercise combined
modifier states, empty and partially visible grid selections, and fixed
rows/columns in an owned environment. Source-edit, in-game behavior and the
whole-image checkpoint remain pending.

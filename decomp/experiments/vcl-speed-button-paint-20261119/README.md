# VCL TSpeedButton Painting

The full `TSpeedButton.Paint` totaling 1,080 unique bytes is installed from `Buttons.pas`, including 14 cleanup bytes beyond the historical index boundary. Fresh Delphi MAP and the virtual `Paint` slot confirm ownership. Full CFG and relocation replay reproduce all installed bytes. [Bounds](forecast.json) · [Proof](proof.json)

Classic painting and the themed branch, the `DownStyles` and `FillStyles` tables, `GetElementDetails` overloads for buttons and toolbars, and passing four coordinates via `Rect` are verified. The inherited call from the recovered `TTntSpeedButton.Paint` now routes to the installed Pascal body.

After editing `Buttons.pas`, build the [full EXE](../../recovered/README.md). Test normal, pressed, and disabled button states with themes enabled and disabled. Edit and in-game behavior verification are pending.

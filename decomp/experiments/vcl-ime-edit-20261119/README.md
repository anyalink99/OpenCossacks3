# VCL IME and Edit Control Creation

`InitIMM32`, `TCustomEdit.Clear`, `TCustomEdit.CreateParams`, and `TCustomMemo.CreateWindowHandle` are installed from Pascal. Fresh Delphi compilation, MAP, full CFG, and relocation replay confirm 773 unique bytes, including seven bytes of a `finally` handler outside the historical index. [Bounds](forecast.json) · [Proof](proof.json)

`InitIMM32` links export names to paired Delphi and base-image cells for USER32 and IMM32. The CFG includes restoring the error mode in `finally`. Edit controls use verified Win32 flag tables, `SysLocale`, `Win32Platform`, `NewStyleControls`, and `HInstance`. The system libraries and data themselves remain external dependencies of the recovered bodies.

After editing, build the [full EXE](../../recovered/README.md). Test clearing, creating controls with different styles, restoring the error mode, and behavior with IME available and unavailable. In-game input and edit checks are pending.

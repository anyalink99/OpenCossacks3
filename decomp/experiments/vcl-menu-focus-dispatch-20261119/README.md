# VCL Menu Actions and Focus Messages

Seven Delphi 7 bodies totaling 269 unique bytes are included in the local build. Five `TMenuItem` and `TMenu` methods handle actions, sibling item selection, and command dispatch. `TWinControl.WMSetFocus` and `WMKillFocus` process focus change messages with `SetIme` and `ResetIme` calls.

`ListActionProbe` compiles `Menus.pas` from `pascal-fast-vcl-129` and `Controls.pas` from `pascal-vcl-142`. Installed bodies are identified via source lines in MAP, IDR names, and full index intervals. For both handlers, `TWinControl` instance size and relocatable message table cells 7 and 8 are confirmed in both images. Call boundaries are established by unique MAP/IDR names. [Selection](forecast.json) · [Bodies, CFG, bindings, and replay](proof.json)

To verify an edit, build the [full image](../../recovered/README.md) from the working copy and check an observable change in a menu action or focus handling in an isolated copy of the game. The contract keeps item ownership with the menu and window state with `TWinControl`. Edit and GUI checks remain pending.

# Delphi menu drawing with Windows themes

The editable Menus carrier compiles two nested procedures which share their
caller and color-selection behavior. The Windows theme service chooses
`clMenuHighlight` or `clHighlight` in both drawing directions.

`NormalDraw` at `0x481C34` covers 2,328 bytes and `BiDiDraw` at `0x48255C`
covers 2,360 bytes. The package installs 4,688 unique bytes, including 40
outside the historical index. The accepted `AdvancedDrawItem` body binds the
lexical frame and both exact call sites. The proof also checks the short
ImageList forwarding overload and all operands of the private draw tables.

Run `verify.py` with the pinned recovery Python for fresh Pascal, MAP, CFG,
relocation and replay evidence. `check_installation.py` exercises both fixed
slots through the production callback in memory. Its stock Delphi resource
files supply the probe dependencies. The source-edit and runtime stages
remain pending.

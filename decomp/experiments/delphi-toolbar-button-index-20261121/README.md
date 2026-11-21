# Delphi toolbar button positioning

TToolBar.ButtonIndex installs 325 bytes at 0x45C560. The source selects a
row by distance from the requested vertical position, then finds the
horizontal insertion index. The second read of the control position is
expressed explicitly so Delphi 7 emits the original calculations.

The method uses the original list, control, button and set helpers. The
proof checks the class layouts, the list field, the relevant published
offsets and the TToolButton class-reference relocation. The scoped
production installer restores the original slot byte for byte.

To validate an edit, use the mixed project build entry and exercise
toolbar button reordering with single and multiple rows. Source-edit
and in-game validation are pending.

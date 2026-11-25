# Sky color table vector sampling

Eight getters sample four-component vectors from game-owned color tables. Each getter selects a channel from the current table, interpolates neighboring hourly entries when a calendar is available, or sets its own fallback color. The optional override blends a stored table or another time-of-day sample with the result. Channel names give the byte offset in the table entry. The game owns the clock, tables, properties, override, and blend state. The packed view keeps the last selected pointer at offset $41.

The Pascal module contains the eight editable getters. Table lookup, clock access, property conversion, vector construction, and blending are independently bound native calls. Carrier declarations describe their ABI. Only the getter intervals are installed. Each returns a 16-byte value through Delphi's hidden destination parameter.

From the repository root, run `python decomp/experiments/game-template-bodies-SkyColor-20261125/verify.py` to compile the eight methods with the pinned Delphi toolchain, check MAP ownership, close both control-flow graphs and replay each linked body. For a source change, edit the channel getter in `SkyColorTables.pas`, then follow the source-edit build procedure in CONTRIBUTING.md and exercise a sky scene across an hour boundary with the override enabled. Source-edit and runtime checks remain pending.

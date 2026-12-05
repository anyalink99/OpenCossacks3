# AnsiString literal objects of owned typed constants, batch 1 (SysUtils.HexDisplayPrefix)

Rule (COORDINATOR extension Q-DATA14-4, `.local/wave13/DATA14/QUESTIONS.md`): a typed constant
`Ident: string = 'text';` whose DATA cell an accepted proof already owns (its value is the native address of the
literal's first character) owns its literal object at cell value - 8: refcount -1, length, text, #0, generated from
the declaration text, never from the image. Extends editor-typed-ansistrings-20261128 (literal objects of owned
`array of String` typed-constant cells) to a scalar typed constant.

Selection: `HexDisplayPrefix: string = '$';` (stock SysUtils.pas) - cell 0x8F2858 owned by
delphi-sysutils-pe-initial-state-20261124 (value 0x40BAAC) -> literal object 0x40BAA4..0x40BAAE (10 B).
verify.py re-runs that proof's `predict()` (fresh compile of its carrier layers: compiled cell -> compiled literal ==
native literal; native value == the frozen proof's), emits the object through the overlay composer and
chunk_split_fields v1 (one piece) and replays the chunk with NASM over inverted bytes.
Not covered: the code fill 0x40BAA2 (`8BC0`, 2 B, after the .84 dynamic-array TypeInfo) and the zero tail
0x40BAAE (2 B, before the TThreadLocalCounter VMT) - fill-family follow-ups after an inventory with this batch.
Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).

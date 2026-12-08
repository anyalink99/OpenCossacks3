# Linker alignment fill, batch 47: the code fill before resourcestring records

Code of [linker-alignment-fill-46-20261208](../linker-alignment-fill-46-20261208/) (batch 45 rule) unchanged except
names and one versioned classification in generate.py and verify.py `kind()`. An owner row `Resource <id> module` from
`resource_string_records_*` (the linked-resource-descriptors family) is a resourcestring record `{module, identifier}`:
a structure (`struct`), not a string literal object. The shared installer `alignment_fill_install` is unchanged; it
emits the code fill before a `struct` item. Wave 14 POOL17, an extension decided and logged in
`.local/wave13/POOL17/status.md`.

Compiler oracle (Delphi 7.1 dcc32 + linker): a unit A1 whose code ends at +0x2D35 is followed by unit R, whose code
starts with its resourcestring record; the 3 bytes between them are `8D 40 00` (the code fill), not zeros. The
records start their unit's code, so the gap before one is the linker's module padding.

Selection (inventory C:/Temp/integ15/inv-pack-7; excluded-reservations.json holds the exact file spans of the unowned
rows inside other agents' active claims, plus batch 46's three fills, which are queued before this batch): 2 fills, 2 B.
- 0x43B36B: `90`, after the class name THelpManager, before resourcestring record 65290.
- 0x577B3B: `90`, after the class name TOSWWin32Context, before resourcestring record 65210.

Install after batch 46. Pending: full-EXE checkpoint (integrator).

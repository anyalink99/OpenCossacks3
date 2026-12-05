# Code-pointer cells of a compiled typed constant, bound by unit layout (batch 1: jpeg_std_error)

COORDINATOR extension Q-DATA14-5 (`.local/wave13/DATA14/QUESTIONS.md`). Delphi's jpeg.pas declares the typed constant
`jpeg_std_error: jpeg_error_mgr = (error_exit: JpegError; emit_message: EmitMessage; output_message: OutputMessage;
format_message: FormatMessage; reset_error_mgr: ResetErrorMgr)`. compiled-data-values-20261130 owns it from +16 (the
ResetErrorMgr cell, bound through an installed entry); the four method pointers +0..+12 stayed native because their
pointees are accepted bodies of other layers (template rounds 81, 352, 181, 179; two under other names).

Rule: a relocated compiled pointer of the typed constant (fresh compile of the reader layer fast-script-98aa) that is
the start of a public CODE symbol S of the declaring unit is bound to N = A_n + (S_c - A_c), where A is the anchor
cell's pointee (jpeg.ResetErrorMgr: installed entry, A_n = 0x4D30B0, equal to compiled-data-values' placement).
Layout witness: every public CODE symbol of the unit between S and A has an accepted body at the same distance from
A_n, its compiled code (capstone) ends exactly at the accepted body end and equals the native bytes except relocated
dwords (same layout in both images) and call/jmp rel32 operands, and the compiled tail is DCC32 code fill.
Result: JpegError 0x4D3030 (113 B, 36 B masked = 4 relocated dwords + 5 rel32), EmitMessage 0x4D30A4, OutputMessage
0x4D30A8, FormatMessage 0x4D30AC (1 B each), ResetErrorMgr 0x4D30B0 (13 B).

Selection: cells 0x8F4E2C..0x8F4E3C (16 B), one fixed-address DATA row `code_pointer_cells_01/008f4e2c.asm`
(`dd <N> ; jpeg.jpeg_std_error+k = S`). `verify.py [--install] [--inventory INV]`. Follow-up: their four HIGHLOW
words (owned-field-relocations after an inventory). Pending: source-edit/runtime stages; full-EXE checkpoint.

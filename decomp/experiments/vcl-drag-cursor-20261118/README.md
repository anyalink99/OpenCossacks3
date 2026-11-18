# VCL drag cursor composition

This layer installs `TDragImageList.CombineDragCursor` from editable
`Controls.pas`. It adds 197 indexed bytes and the seven-byte finally thunk
omitted by the historical index.

The proof tracks the separate `MultiMon.GetSystemMetrics` and `Forms.Screen`
pointer cells to their typed, writable storage. The startup and rebinding
instructions identify the stdcall metric resolver. The screen constructor,
release, and reset instructions identify the `TScreen` reference.
The retained `GetCursors` call has a checked register ABI and cursor-node
layout in both complete CFGs. Its 59-byte native body and 38-byte compiled
form carry zero source credit here. Common Controls imports and image-list
cleanup participate in the exact replay of the installed body.

Run `python decomp/experiments/vcl-drag-cursor-20261118/verify.py` to recompile
the carrier and check the proof. The
[editable build instructions](../../recovered/README.md) cover the full EXE
path. Intentional edits and runtime tests for cursor composition and cleanup
remain pending.

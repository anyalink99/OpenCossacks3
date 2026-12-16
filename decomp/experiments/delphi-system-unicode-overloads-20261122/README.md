# UTF-8 and WideChar Conversion in Delphi System

Two four-argument conversion overloads added 529 unique Pascal bytes inside the historical index. Each call passes a destination buffer and its capacity, a source pointer, and an explicit length. Buffers are owned by the caller. When the output pointer is nil, the function computes the required capacity. Compilation preserves Delphi 7 behavior for supported inputs.

[Proof](proof.json) links full CFGs to two declarations in [editable System](../../recovered/pascal-system-file-allocator/System.pas) and exact MAP addresses. Both bodies matched prior to replay and carry no external address dependencies. The [transition check](../../../tools/recovery_unicode_transition.py) allows replacing only two pinned DCU slots with identical sizes, offsets, MAP names, and byte hashes.

To reproduce, run `verify.py` under an active guarded run with the [two intervals](cases.json). For edit verification, use a separate clone, update the proof, [build a mixed EXE](../../recovered/README.md), and test explicit lengths, capacity queries, and truncated sequences in an owned process. Source editing and in-game execution remain pending.

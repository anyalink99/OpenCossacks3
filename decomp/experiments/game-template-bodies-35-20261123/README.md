# Try/finally handler tails past the index entry, round 35

12 game routines with an implicit `try`/`finally` (string locals), 1,153 bytes, whose fixed-index
entry ends at the `ret` of the finally block and leaves out the handler tail
(`jmp @HandleFinally; jmp <finally>; <pops>; ret`, 13–16 bytes each). The lifter (`gen_try.py`,
`TRYTAIL=1`) extends such an entry over its tail decoded from the image; these bodies proved in
the same discovery pass as [round 34](../game-template-bodies-34-20261123/README.md) and were held
back until the tail bytes were owned.

`build.py` is round 34's plus `handler_tail`: a row may run past its index entry only when the
bytes from the entry's end to the row's end decode to exactly that tail (the first jump goes to
`@HandleFinally`, the second back inside the routine, then only `pop`/`mov` and a `ret`), and no
other index entry starts inside them. Each row reports the indexed part and the tail separately
(`indexed_bytes`, `outside_index_bytes`); the shared claim covers the index entry by VA and the
tail as an explicit range. Every body is compiled fresh and proved by the strict `prove_body` and
exact replay.

    python decomp/experiments/game-template-bodies-35-20261123/verify.py

Source edits and runtime behavior are pending.

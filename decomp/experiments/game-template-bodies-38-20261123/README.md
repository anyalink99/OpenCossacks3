# Try/except routines in a dedicated layer, round 38

15 game routines with `try ... except ... end` (1,511 bytes), found in the same discovery passes as
[round 36](../game-template-bodies-36-20261123/README.md): multi-chunk index entries whose gaps are
the exception handlers the index left out. They are proved and replayed by the accepted
`d7_except_link` profile (`d7-except-complete-multiframe-v1`); each receipt is the row's link proof.
The production builder replays exception receipts through `d7_except_install`, which accepts them
only from a dedicated layer of exception rows, so they form their own layer here. `build.py` is
round 36's unchanged apart from names. The shared claim of round 36 covers these routines.

    python decomp/experiments/game-template-bodies-38-20261123/verify.py

Source edits and runtime behavior are pending.

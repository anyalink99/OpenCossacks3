# Template round 94: newly discovered out-of-index game routines (wave 21)

306 game routines (37,227 bytes) that no index lists, written by hand on 2026-11-26 by agents of wave 21. Their entries were found by a
discovery pass over the unowned executable bytes of the physical inventory (`.local/outidx/discover.py`): relocated
addresses (VMT slots, method pointers, procedure variables), call targets, routine starts after alignment padding, and
the first instruction after each routine found, each closed by the recursive decode of `tools/d7_lifter/pool_ext.extent`
(branches and try handlers to `ret`, every byte decoded contiguously, inside unowned bytes and clear of other entries).
Handler stubs, epilogue continuations and data starts were dropped. The extent of each row is fixed by the exact
compiled body; the shared claim covers it as explicit ranges with an ownership note. `build.py` is round 93's, unchanged
apart from names. Every body is compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime
behavior are pending.

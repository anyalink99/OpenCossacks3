# Template round 39: typing by object path and named out-of-index entries

172 bodies (14,219 bytes): 85 entries of the fixed index and 87 routines outside it. Lifted by
`tools/d7_lifter` on 2026-11-24 (see its README, "Out-of-index entries without an extent, and typing
by object path") and compiled fresh and proved by this round's `build.py`, round 37's unchanged
apart from names.

- **Typing.** Objectness now belongs to an object path (`PATHOBJ`); a Byte/Integer signature column is
  Byte (`USIGBYTE`); a constructed local takes its path's view (`CTORVIEW`); truth tests and
  comparisons of non-Boolean values compare with 0, nil or '' (`BOOLFIX`).
- **Out-of-index routines.** The working index's deferred rows whose entry is named by a validated
  VMT slot or by IDR, and whose decoder CFG did not close (mostly the exception frame of
  `@ClassCreate` in constructors), from `tools/d7_lifter/pool_ext.py`, and deferred IDR-named
  candidates as in round 37. The name gives the entry; the exactly reproduced compiled body, bounded
  by the strict profile to its terminal `ret`, fixes the extent. The shared claim covers each such
  routine as an explicit range with an ownership note.

    python decomp/experiments/game-template-bodies-39-20261123/verify.py

Source edits and runtime behavior are pending.

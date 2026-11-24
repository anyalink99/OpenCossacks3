# Template round 46: named out-of-index routines with handler tails, branch locals

36 bodies, lifted by `tools/d7_lifter` on 2026-11-24 and compiled fresh and proved by
this round's `build.py`, round 45's unchanged apart from names.

- **Out-of-index routines with try/finally** (`pool_ext.py`): deferred rows of the working index whose
  entry is named by a validated VMT slot or by IDR. Their extent decode now continues after a jump to
  a handler runtime (`jmp @HandleFinally ; jmp @finally`: the runtime returns into the second jump),
  which closes 291 more rows. The exactly reproduced compiled body, bounded by the strict profile to
  its terminal `ret`, fixes the extent; the shared claim covers each as an explicit range with an
  ownership note.
- **Branch locals for field and call values**: a callee-saved register live before an `if` that gets
  a field or call result inside it is a local (`L := old; if c then L := F`).

    python decomp/experiments/game-template-bodies-46-20261123/verify.py

Source edits and runtime behavior are pending.

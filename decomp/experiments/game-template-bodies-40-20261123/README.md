# Template round 40: destructors

361 destructors (20,184 bytes): 17 entries of the fixed index and 344 routines outside it. Lifted by
`tools/d7_lifter/gen_dtor.py` on 2026-11-24 and compiled fresh and proved by this round's `build.py`,
round 37's unchanged apart from names.

Delphi 7 compiles an overriding destructor as `@BeforeDestruction`, the body, the call of the
parent's `Destroy` with the outermost flag masked (`and dl, 0FCh`), and `@ClassDestroy` when the flag
is set. The lifter matches that frame, lifts the body with the branch lifter and writes
`destructor Destroy; override; begin <body>; inherited; end;` (no `inherited` when the native has no
parent call). The parent is a stub class `TP<va>` whose `Destroy` is bound to the native parent
destructor through `targets.json`, or `TObject` itself, bound by the System names.

Out-of-index routines are the working index's deferred and VMT-slot candidates (a validated VMT
entry or an IDR name gives the entry); the exactly reproduced compiled body, bounded by the strict
profile to its terminal `ret`, fixes the extent. The shared claim covers each as an explicit range
with an ownership note.

    python decomp/experiments/game-template-bodies-40-20261123/verify.py

Source edits and runtime behavior are pending.

# Constructors and destructors, round 13

22 routines (1,931 bytes, all indexed): 13 constructors found by their frame rather than their
name (anonymous `sub_` routines included, up to 1 KB) and 9 destructors.

The constructor lifter is the one from [round 12](../game-template-bodies-12-20261123/README.md),
extended with a three-register frame and `FN := PPointer(G)^`. The destructor lifter reads the
Delphi 7 destructor frame (`BeforeDestruction`, statements, `inherited Destroy`, `ClassDestroy`)
and turns the statements into Pascal: `FN.Free;`, `FreeAndNil(FN);`, `FN := nil;`, `M;` and
`FN.M;`. Parent destructors are bound to their native addresses as declared boundaries.
Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-13-20261123/verify.py

Source edits and runtime behavior are pending.

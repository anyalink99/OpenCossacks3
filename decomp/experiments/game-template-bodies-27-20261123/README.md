# Casts on assignment and Single stack parameters, round 27

24 game and OSW routines (940 bytes, all indexed), from the pools and lifters of
[round 26](../game-template-bodies-26-20261123/README.md). Emitter changes:

- A stack parameter forwarded as a `Single` argument is declared `Single`. Declared as
  `Integer`, Delphi converts it with `fild`; the native code pushes it unchanged.
- A call result stored into a class-typed field, local or global gets a class cast
  (`FB4 := TW(F54.Get(FB0))`); the cast generates no code.
- An object pushed as an argument is never a `Single`.
- Loop counters stay `Integer`; a class view's stub methods are collected again in the
  second render pass, so no unused stub reaches the unit.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-27-20261123/verify.py

Source edits and runtime behavior are pending.

# Byte-accurate class layouts and plain procedures, round 24

18 game and OSW routines (1,178 bytes, all indexed), from the pools and lifters of
[round 23](../game-template-bodies-23-20261123/README.md). Changes:

- Class views counted a `Boolean` field as four bytes when padding to the next field, so every
  later field landed three bytes early. Booleans are one byte now.
- Routines that use neither `Self` nor register parameters (`call` with nothing loaded in
  `eax`) are emitted as plain procedures (variant 10).
- A callee-saved register loaded several times from different fields holds one variable in
  Delphi 7 (variant `REUSE`); the class views of its values are merged.
- Parameters tested as booleans are `Boolean`; a global used as an object is declared once.

Every body is compiled fresh and proved by the strict `prove_body` and exact replay.

    python decomp/experiments/game-template-bodies-24-20261123/verify.py

Source edits and runtime behavior are pending.

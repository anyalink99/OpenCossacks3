# Template round 251: wave 4 stock RTL routines (Delphi 7.0 units)

10 routines of the Windows, TypInfo, Classes and jpeg units (wave 4 workers V1/G1, 2026-11-30), copied verbatim from
the Delphi 7 sources with callees and globals as dep_<VA>; nested helpers (ReturnAddr) are compiled inside their
parent routines; asm stays asm where the stock routine is assembler.

`build.py` is round 246's. Every body is compiled fresh and proved by the strict checkers and exact replay.
Source edits and runtime behavior are pending.

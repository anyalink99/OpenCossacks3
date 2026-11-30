# Template round 252: wave 4 stock RTL routines (Delphi 7.1 Update units)

5 System/SysUtils routines (wave 4 workers V1/G1, 2026-11-30): @Halt0, @WStrLAsg, ToLongPath (inside
LoadResourceModule), IntToStr(Int64) and InterlockedExchange, copied verbatim from the Delphi 7.1 update sources
([decomp/reference/delphi7-update1](../../reference/delphi7-update1/README.md)) and compiled by the 7.1 compiler
([tools/Delphi71](../../recovered/tools/Delphi71/README.md)); callees and globals are dep_<VA>.

`build.py` is round 246's with the 7.1 compiler set. Every body is compiled fresh and proved by the strict checkers
and exact replay. Source edits and runtime behavior are pending.

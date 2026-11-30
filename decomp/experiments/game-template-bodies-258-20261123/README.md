# Template round 258: stock Delphi 7.1 sources for 55 accepted RTL/VCL bodies

Routines proved by wave 4 workers (2026-11-30): stock Delphi text copied verbatim (Delphi 7.1 update sources for units
the update changed, with the 7.1 compiler set of tools/d7_lifter/toolchain71.py; Delphi 7 sources otherwise) or natural
hand-written Pascal for game code; callees and globals are dep_<VA>; nested routines compiled inside their parent.

`build.py` is round 246's with the 7.1 compiler set. Every body is compiled fresh and
proved by the strict checkers and exact replay. Source edits and runtime behavior are pending.

These routines were already accepted with sources that relied on codegen levers; this round installs them again at
their identical intervals by source revision v1 (tools/recovery_source_revision.py, owner decision 2026-11-30): the
earlier sources and proofs stay as frozen history and no credit is added.

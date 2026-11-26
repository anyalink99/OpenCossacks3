# Template round 110: 1.9-2.1 KB game routines (wave 25)

4 game routines (7,934 bytes) written by hand on 2026-11-26: 0055F5B0 (OSWImposter, x87 and GL state), 00740AB8
(_Unit268), 007D0CE0 (_Unit272, esp frame, x87) and 00829FC0 (XViewFrustum). Companion units (GC<key>) declare
imported data cells and shared record types.

`build.py` is round 95's plus the TypeInfo-object rule of round 96 and the large-body bounds fallback of round 100.
Every body is compiled fresh and proved by the strict checkers and exact replay. Source edits and runtime behavior are
pending.

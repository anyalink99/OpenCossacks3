# Template round 99: game routines with stacked exception frames (d7-except-multiframe-stack-v2)

19 game routines (3,000 bytes) written by hand on 2026-11-26 (waves 21-23) whose try/except frames need the accepted
[d7_except_link_v2](../../toolchain/c3/d7_except_link_v2.py) profile (independently bounded, stacked frames), as used by
the SteamDispatch and OpenALDispatch rounds. Each is proved over its whole extent with the profile's own replay.

`build.py` is round 95's with the exception profile switched to v2, plus the TypeInfo-object rule of round 96. Every
body is compiled fresh. Source edits and runtime behavior are pending.

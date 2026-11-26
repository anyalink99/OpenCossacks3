# Template round 84: game bodies with guarded dense case tables

17 game routines (3,840 bytes) whose `case` statements compile to a jump table (`cmp r, N; ja default;
jmp dword ptr [r*4 + table]` with the table right after the code), written by hand on 2026-11-26 by agents of waves 14
and 15. The ordinary template checker rejects the indirect jump, so every row of this round is proved by the accepted
strict profile `d7-guarded-dense-case-v1` ([d7_case_link](../../toolchain/c3/d7_case_link.py)): a table is admitted only
after an adjacent compare / unsigned guard and a jump through the same register to the table that immediately follows; every
cell has a HIGHLOW relocation and targets an instruction of the owned body, and the profile compares instructions, table
shapes, cells and address operands of the compiled and native bodies. The production builder replays the receipt
(`cfg_profile`) through the case dispatch of `fixed_image_cases`.

`build.py` is round 83's plus one rule: rows with `profile: d7-guarded-dense-case-v1` take their extents from the profile's
own CFG walk, prove with `d7_case_link.prove` and replay with `d7_case_link.replay`; the binding helpers read views of the
bodies in which table cells and gaps are `nop`, while the proof runs on the real bytes. Gaps between index chunks must belong
to no other index entry. Source edits and runtime behavior are pending.

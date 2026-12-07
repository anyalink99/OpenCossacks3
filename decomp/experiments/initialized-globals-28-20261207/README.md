# Initialized DATA globals, batch 28: System.JITEnable

Code: initialized-globals-27-20261207 (IG20 code + `pchar` binding) unchanged except names (prefix
`initialized_globals_28_01/`, scratch path `C:/Temp/w14-LIT15-lab/ig28c`). Applied to the source revision of
2026-12-07 (wave 14 LIT15) whose compile now emits a real named initialized object instead of a dep_ stand-in:

| Object | Native | Bytes (expected) | Layer |
| --- | --- | ---: | --- |
| System.JITEnable (`Byte platform = 0`) | 0x8F2030 | 1 (the 3 fill bytes 0x8F2031..0x8F2034 `8d4000` only if the compiled fill equals) | pascal-game-template-bodies-SystemJITEnable-20261207 |

The discover runs in main (integrator) after the revision is frozen and recorded; recovery-targets.json,
selection.json and the proof come from that run. Claim cf50a822 covers 0x8F2030..0x8F2034 (and 0x8F6214..0x8F6224, kept for later).

Deferred (INTEG15 2026-12-07 17:01, "round 357 local-only: chained-revision refusal"): OSWFileOSM.FrameName
0x8F6214 (16 B) and its source revision of round 357 (0x553F4C) wait until round 357 is published; blocked by
publication, not by evidence.
Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).

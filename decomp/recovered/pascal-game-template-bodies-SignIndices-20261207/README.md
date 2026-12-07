# Terrain routine 0x8312D0 (source revision, no byte credit)

`GB008312D0.pas` is round 136's unit with the data stand-in `dep_008FA722` replaced by the typed constant
SignIndices: array[-2..2] of Byte = (0, 1, 2, 3, 4) (identifier not evidenced, owner decision Q-DATA9-1). The routine
indexes it by a sign (-1..1), so Delphi addresses it as `[reg + @SignIndices + 2]` = `[reg + 0x8FA722]`; the object
starts at 0x8FA720 (5 B, after the `8D4000` fill of SignedSteps 0x8FA718). Eliminated dependency: `dep_008FA722`
(in this unit). Behavior and source-edit tests: pending.

# XPattern unit finalization (source revision, no byte credit)

`XPattern.pas` holds only the finalization of the native unit XPattern (round 10's GB0075DC50) and its two AnsiString
globals as initialized variables PatternDirectory/PatternFileExt (identifiers not evidenced, owner decision Q-DATA9-1);
the class declarations of XPattern live in pascal-game-template-bodies-XPattern-20261203. Eliminated dependency: both
`dep_<VA>` data stand-ins. Behavior and source-edit tests: pending.

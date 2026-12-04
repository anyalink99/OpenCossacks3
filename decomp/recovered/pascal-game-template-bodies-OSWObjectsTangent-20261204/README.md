# OSWObjects unit finalization (source revision, no byte credit)

`OSWObjects.pas` is the round-10 unit GB008793DC with the unit name OSWObjects and the two AnsiString globals as
initialized variables TangentAttribName/BinormalAttribName (identifiers not evidenced, owner decision Q-DATA9-1);
the finalization releases them in reverse order as natively. Eliminated dependency: both `dep_<VA>` data stand-ins.
Behavior and source-edit tests: pending.

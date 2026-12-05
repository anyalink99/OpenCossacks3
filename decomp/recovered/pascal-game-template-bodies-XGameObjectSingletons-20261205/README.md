# XGameObject unit initialization 0x7D06A4 (source revision, no byte credit)

`GB007D06A4.pas` is round 142's unit (companion `GC007D06A4.pas` unchanged) where two of the instance globals the
initialization creates on demand are declared as nil-initialized variables, as their DATA placement shows:
CollisionInterface (a TXCollisionInterface view, 0x8FA5DC) and TrackPointRoot (a TXTrackPoint view, 0x8FA5D8)
(identifiers not evidenced, owner decision Q-DATA9-1). The other instance globals keep their `dep_<VA>` stand-ins
(0x8FA5D4/0x8FA5E0/0x8FA5E4 are owned by initialized-globals). Eliminated dependencies: the `dep_008FA5D8`/`dep_008FA5DC`
data stand-ins. Behavior and source-edit tests: pending.

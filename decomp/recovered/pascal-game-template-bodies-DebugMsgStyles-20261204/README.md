# debug unit finalization (source revision, no byte credit)

`debug.pas` is the round-160 unit GB008D0030 with the unit name debug and the nine TMsgStyle typed constants named
and initialized with their native values (identifiers and field names not evidenced, owner decision Q-DATA9-1; the
record type name TMsgStyle is its TypeInfo's). Remaining: the string table 0x8FB800, the BSS strings 0x905A18..
0x905C10, the object 0x905C34 and the two cleanup routines as round 160's `dep_<VA>` boundaries. Behavior and
source-edit tests: pending.

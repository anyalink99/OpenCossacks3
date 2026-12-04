# XVideoPlayer open routine (source revision, no byte credit)

`XVideoPlayer.pas` is the round-131 unit GB008D1F24 with the unit name XVideoPlayer and the six GUID reads renamed;
`GCDirectShow9.pas` replaces the companion GC008D1F24 and declares the GUIDs as TGUID typed constants with their
values (SDK identifiers of the values; order = native placement). Remaining: the COM/ActiveX imports 0x421B78..
0x421B88 and the player helpers as `dep_<VA>` boundaries. Behavior and source-edit tests: pending.

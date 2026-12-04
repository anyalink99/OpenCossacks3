# Source revision: TXCameraTrack.PrepareMove in its real unit XCameraTrack

No byte credit. The accepted row 0x598138 (round 117, 1,355 B, `GB00598138.TX.sub_00598138`) moves into one revision
layer whose unit is the real XCameraTrack with TXCameraTrackPoint, TXCameraTrack and TXCameraTrackList (see
[the unit README](../../recovered/pascal-game-template-bodies-XCameraTrack-20261204/README.md)). The builder is round
315's (as in the XCliff revision) with the names changed; verify.py is the XCliff revision's verifier with COUNT/BYTES
1/1355.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.3` (0x597764), `.4` (0x59778C),
`.5` (0x5977B4) and `.6` (0x5977DC), the four `array of Single` fields of TXCameraTrack, with the native names and
unit; PrepareMove's SetLength calls reference all four. A compiled-typeinfo-tails batch then owns them.

Bindings (targets.json): the track's current point 0x597F14, GetCount 0x597FBC, GetFirstIndex 0x598698 and
GetLastIndex 0x5986A8 (static methods of TXCameraTrack), the spline's SplineAffineVector 0x4AFA90 (OSWSpline), the
coordinates' GetAsAffineVector 0x890D28 (OSWMisc), VectorDistance 0x4A3910 and SetVector 0x4A22F4 (OSWGeometry), all
as dep_<VA> placeholders.

Owner decisions used: V1 (companion units of the XCliff revision; dep_<VA> placeholders bound to native bodies), B2
(classes of undeclared units typed with their nearest declarable ancestor: TXDateTimeManager, TOSWCadencer), B3
(GLScene names in the OSW fork), invented names of fields without RTTI. Behavior and source-edit tests: pending.

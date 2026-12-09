# Real unit XCameraTrack for one template body (source revision v2, no byte credit)

v2 (FREE20, wave 14): TXCameraTrackList's published section (TypeInfo 0x597928) with the accessors as boundaries of
the installed bodies 0x599888..0x599904, and the type stubs XDateTimeManager.TXDateTimeManager and
OSWCadencer.TOSWCadencer (owner decision Q-META6-1 A) for FDateTimeManager / FCadencer. Everything else as v1.

`XCameraTrack.pas` declares the unit's three classes in their native order, TXCameraTrackPoint (VMT 0x59774C, size
0x28), TXCameraTrack (VMT 0x59784C, size 0xC0) and TXCameraTrackList (VMT 0x5978D8, size 0x48, parent
TOSWUpdateAbleComponent), with their complete field layouts, and implements one accepted body: the track's move
preparation 0x598138 (round 117) as TXCameraTrack.PrepareMove. The layout evidence (constructors, destructor, stream
routines, setters, updates, the list's published properties) is listed in the unit header. Names: the smooth move
step fields and FAccelerationFactor follow the camera module's script API (pascal-camera-track-smoothing-20261116);
the other fields without RTTI and the method name PrepareMove are invented (they do not reach the image).

Anonymous TypeInfo: one number per class declaration, in declaration order (the forward declarations take none):
TXCameraTrackPoint `.1`, TXCameraTrack `.2`, then the track's `array of Single` fields `.3` = native 0x597764, `.4` =
0x59778C, `.5` = 0x5977B4, `.6` = 0x5977DC (unit XCameraTrack, element Single), measured in the compiled image. The
body's SetLength calls reference all four; a compiled-typeinfo-tails batch then owns them.

Companion units: the XCliff revision's declarations (OSWCollection, OSWPersistentClasses and OSWVectorTypes
unchanged) with these additions: OSWMisc's TOSWCoordinates declares the GetAsAffineVector placeholder 0x890D28;
OSWScene's TOSWBaseSceneObject declares GLScene's public Position property (read FPosition, writer placeholder
SetPosition 0x4CC340) and OSWScene declares TOSWCameraStyle, TOnCustomPerspective (as their TypeInfo 0x4C828C/
0x4C82FC give them) and TOSWCamera (InstanceSize 0xE8, fields from its published properties and the installed camera
routines, TargetObject reader with writer placeholder 0x4CE668); the new OSWGeometry declares GLScene's TRectangle and
the VectorDistance/SetVector placeholders 0x4A3910/0x4A22F4; the new OSWSpline declares TCubicSpline (size 0x18,
GLScene 2003-12-31 fields) with the SplineAffineVector placeholder 0x4AFA90. Unit names from the PACKAGEINFO unit list
(IDR names the two forks' code segments _Unit87 and _Unit96).

Boundaries: the four track methods and the four companion routines as dep_<VA> placeholders (targets.json).
Eliminated dependencies: round 117's gap views of the track (Integer stand-ins for the Single fields 58..6C), of the
point, list, camera (TA8/TB/TCC/TPosObj/TCurve) and its record stand-in TVec3. Remaining: the unit's other routines
(their rounds), the published interfaces of TXCameraTrackList and TOSWCamera. Behavior and source-edit tests: pending.

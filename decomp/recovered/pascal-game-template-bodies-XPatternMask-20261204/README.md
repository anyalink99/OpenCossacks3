# Real unit XPatternMask for one template body (source revision, no byte credit)

`XPatternMask.pas` declares the unit's class TXPatternMask (VMT 0x764BC4, size 0xE0, parent TOSWBaseSceneObject) with
its complete field layout and implements one accepted body: TXPatternMask.SetSize (0x7650B0, round 140). The layout
evidence (this body, the cell reader, the corner routine, the constructor, the renderer and the world builder that
assigns the terrain) is listed in the unit header; field names are invented (the class has no own published
properties). FLift is a layout-only field (owner decision V5); the terrain and the view frustum are typed with their
nearest declarable ancestors (owner decision B2).

Companion units: the XCliff revision's declarations (OSWCollection, OSWPersistentClasses, OSWVectorTypes, OSWMisc,
OSWScene) copied unchanged (owner decision V1).

Anonymous TypeInfo: TXPatternMask `.1`, the mask's inner level `.2` (native 0x764B28, `array of Boolean`) and outer
level `.3` (native 0x764B50, `array of .2`), unit XPatternMask, measured in the compiled image. The body's two-level
SetLength references `.3`; `.2` is its element. A compiled-typeinfo-tails batch then owns them.

Boundaries: the clear routine 0x764D9C as the round's dep_<VA> method (targets.json). Eliminated dependency: round
140's gap-array view `GB007650B0.TX`. Remaining: the class's constructor, destructor, BuildList and other routines in
their rounds. Behavior and source-edit tests: pending.

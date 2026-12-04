# Real unit XCastleGenerator for one template body (source revision, no byte credit)

`XCastleGenerator.pas` declares the unit's sixteen classes in their native VMT order: the five collections and the
two persistent lists without own fields (as class-metadata-witness-10 declares them), the other eight classes before
the generator as type stubs, and the generator TXCastleGenerator (VMT 0x72921C, size 0xBC, complete field layout from
its constructor 0x72AB24, round 125). It implements one accepted body: the generator's cell grid reset 0x72D1A8
(round 136) as TXCastleGenerator.ResetCells (invented name). Field names: the owned objects after their classes, the
grid width/height/cells after this routine, the others arbitrary (they do not reach the image).

Anonymous TypeInfo: one number per class declaration, in declaration order: `.1`..`.15` for the earlier classes,
TXCastleGenerator `.16`, then the generator's `array of array of Boolean`: `.17` = native 0x72917C (element Boolean)
and `.18` = native 0x7291A8 (element `.17`), measured in the compiled image. The routine's SetLength references
`.18`; a compiled-typeinfo-tails batch then owns both (`.17` through the element witness).

Companion units: OSWPersistentClasses and OSWVectorTypes (the XCliff revision's, unchanged).

Boundaries: none besides the System helpers. Eliminated dependencies: round 136's gap view TX. Remaining: the unit's
other routines (their rounds), the members of the stub classes, the real types of the five foreign owned objects
(XCastleScheme, XSchemeObject, XTrackNode). Behavior and source-edit tests: pending.

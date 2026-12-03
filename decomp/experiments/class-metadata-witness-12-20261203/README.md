# Class metadata from compiled class witnesses, twelfth route (declarations of other units)

Versioned follow-up of [class-metadata-witness-10-20261203](../class-metadata-witness-10-20261203/README.md): the same
witness compile, provenance kinds, natural() gate, ancestor rule, property gate, V2/V4 gates, memberless type-stub rule
(owner decision Q-META6-1 A), bindings, emitter and replay; chunk prefix `class_metadata_witness_31i/`, measurement
variables `CW12_*`. Every gate and test of the tenth route is kept unchanged (no checker change). The skeleton was made
by `.local/wave13/META8/tools/mkw12.py`. The twelfth route is parallel to the eleventh
([class-metadata-witness-11-20261203](../class-metadata-witness-11-20261203/README.md), scene objects and accepted units
of the XHeightField/XPath layers): it covers classes of other (non-scene) units.

## New declarations and accepted units

| Unit | Classes: own fields (evidence) |
| --- | --- |
| XGlobalMap (amended declared unit) | TXRiverColor (VMT 0x7184C8, IDR method prefix XGlobalMap): FMinWidth, FMaxWidth, FColor: Integer (code: the installed constructor 0x719E4C stores -1, -1 and 0; names as in the accepted XGlobalMap revision `pascal-game-template-bodies-XGlobalMap-20261203`) |
| XSeasonType, XPattern (accepted units of `pascal-game-template-bodies-XPattern-20261203`) | compile in the declarations group; the XPattern classes have no unit evidence acceptable to the group (IDR segment `_Unit267`), so nothing of them is selected |

Selected (r1, base 3e61e6402): **4 B** - the VMT InstanceSize of TXRiverColor (0x7184A0). Its class name and TypeInfo
pointer cells are already owned by earlier layers.

## V2 / V4 / dead nil uses

None.

## Not declared (blockers found by the twelfth-route scan)

The remaining InstanceSize cells of TObject-derived classes with unit evidence whose own field block is completely
touched by installed constructors (TXPatternFreq, TXRayCastBehaviourAxis, TXLightSourceDataList, TXCastleScheme,
TXSchemeDonjon, TXDonjonColor, TXTerrainLocalParams, TXPatternLocalZone, TXLightPatternItem, TXLensFlareData,
TXCoverMeshLibrary, TXDynamicUniforms, TXCondBehavList, TXResults, TXQueries, TFontFamily, TXWaterFields, ...) have
fields that the installed code only clears (`xor eax, eax; mov [esi+X], eax`) or fills from the owner argument (ecx);
their types and names have no natural evidence yet (no value-name reader, no RTTI, no accepted source with descriptive
names). Declaring them would need guessed types or names, so they are left for a route with per-class analysis of the
code that uses those fields.

Owned cells only. Full EXE checkpoint, source-edit and runtime stages are pending.

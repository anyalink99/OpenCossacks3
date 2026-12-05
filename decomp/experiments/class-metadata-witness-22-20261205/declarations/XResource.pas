unit XResource;

{ Classes of the native unit XResource declared by the twenty-second class witness route (class-metadata-witness-22, META16).
  The resource manager of the detached-TypeInfo unit XResource: the fields that the published field accessors of its
  TypeInfo record name, the object fields named after those properties and evidenced by the installed constructor and
  setters (nearest declarable ancestor for undeclared classes), and the field of the XML attribute
  HDRCollectionFileName (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWPersistentClasses, OSWScene, XTypes, XSeason, XCursor, XLocaleTable, XWideTable, XTileSeason, XTrackPointPreset;

type
  TXResource = class(TObject)
  private
    FName: String;                               { 04 }
    FFileName: String;                           { 08 }
    FDirPath: String;                            { 0C }
    FProfileName: String;                        { 10 }
    FProject: TObject;                           { 14 }
    FRaces: TCollection;                         { 18 TXRaces }
    FRacesFileName: String;                      { 1C }
    FTileBlockLibrary: TPersistentObjectList;    { 20 TXTileBlockLibrary }
    FTileBlocksLibMatFileName: String;           { 24 }
    FTileBlockLibraryFileName: String;           { 28 }
    FCliffBlockSetLibrary: TList;                { 2C TXCliffBlockSetLibrary }
    FCliffBlockSetLibraryFileName: String;       { 30 }
    FCliffBlockSetLibraryMaterialsFileName: String; { 34 }
    FWaterLibraryFileName: String;               { 38 }
    FCoverManagerFileName: String;               { 3C }
    FBloomCollectionFileName: String;            { 40 }
    FHDRCollectionFileName: String;              { 44 }
    FTerrainSetlibrary: TPersistentObjectList;   { 48 TXTerrainSetLibrary }
    FTerrainSetlibraryFileName: String;          { 4C }
    FSeasonSetLibrary: TXSeasonSetLibrary;       { 50 }
    FSeasonSetLibraryFileName: String;           { 54 }
    FEnvironmentFileName: String;                { 58 }
    FDecalCollection: TCollection;               { 5C TXDecalCollection }
    FDecalCollectionFileName: String;            { 60 }
    FDecalCollectionMaterialFileName: String;    { 64 }
    FButtonCollection: TCollection;              { 68 TXButtonCollection }
    FButtonCollectionFileName: String;           { 6C }
    FButtonCollectionMaterialFileName: String;   { 70 }
    FSoundManagerFileName: String;               { 74 }
    FSoundLibraryCollection: TCollection;        { 78 TXSoundLibraryCollection }
    FSoundLibraryCollectionFileName: String;     { 7C }
    FSoundLibraryAmbientName: String;            { 80 }
    FSoundLibraryVolumesName: String;            { 84 }
    FPFXCollection: TCollection;                 { 88 TXPFXCollection }
    FPFXCollectionFileName: String;              { 8C }
    FPFXSourceLibrary: TCollection;              { 90 TXPFXSourceLibrary }
    FPFXSourceLibraryFileName: String;           { 94 }
    FMaterialLibraryInterfaceCollection: TCollection; { 98 TXMaterialLibraryInterfaceCollection }
    FMaterialLibraryInterfaceCollectionFileName: String; { 9C }
    FLODActorLibrary: TCollection;               { A0 TXLODActorLibrary }
    FLODActorLibraryFileName: String;            { A4 }
    FLODActorAnimationGroupsRuleFileName: String; { A8 }
    FMiniMap: TOSWCustomSceneObject;             { AC TXMiniMap }
    FMiniMapFileName: String;                    { B0 }
    FBaseControl: TOSWBaseSceneObject;           { B4 TXBaseControl }
    FBaseControlFileName: String;                { B8 }
    FGenMapZonesFileName: String;                { BC }
    FGenClimaticZonesFileName: String;           { C0 }
    FGenMapObjectsSettingsFileName: String;      { C4 }
    FGenConfigFileName: String;                  { C8 }
    FTileGroupsFileName: String;                 { CC }
    FTileSubgroupsFileName: String;              { D0 }
    FObjectGroupsFileName: String;               { D4 }
    FZoneTilesFileName: String;                  { D8 }
    FGenTerrainGlobalParamsFileName: String;     { DC }
    FGenTerrainLocalParamsFileName: String;      { E0 }
    FMapCoverCollectionFileName: String;         { E4 }
    FCastleTypesFileName: String;                { E8 }
    FCastleVariationsFileName: String;           { EC }
    FCursorsCollection: TXCursorsCollection;     { F0 }
    FCursorsFileName: String;                    { F4 }
    FFontCollection: TCollection;                { F8 TXFontCollection }
    FFontCollectionFileName: String;             { FC }
    FWideFontCollection: TCollection;            { 100 TXWideFontCollection }
    FWideFontCollectionFileName: String;         { 104 }
    FProgressBarCollection: TCollection;         { 108 TXProgressBarCollection }
    FProgressBarCollectionFileName: String;      { 10C }
    FTileCollisionTagCollection: TCollection;    { 110 TXTileCollisionTagCollection }
    FTileCollisionTagCollectionFileName: String; { 114 }
    FAngleCollisionTagCollection: TCollection;   { 118 TXAngleCollisionTagCollection }
    FAngleCollisionTagCollectionFileName: String; { 11C }
    FSelectionBrushFileName: String;             { 120 }
    FStretchBrushFileName: String;               { 124 }
    FArrowBrushFileName: String;                 { 128 }
    FCameraElasticFileName: String;              { 12C }
    FProgressBarLoadName: String;                { 130 }
    FProgressBarSaveName: String;                { 134 }
    FLocaleTable: TXLocaleTable;                 { 138 }
    FLocaleTableList: TObject;                   { 13C TXLocaleTableList }
    FWideTable: TXWideTable;                     { 140 }
    FWideTableList: TXWideTableList;             { 144 }
    FDMScriptGlobalFileName: String;             { 148 }
    FLightShaderFileName: String;                { 14C }
    FBrushMaterialLibrary: TComponent;           { 150 TXMaterialLibraryInterface }
    FAnimationsLibrary: TObject;                 { 154 TXAnimationsLibrary }
    FTrackPointLibrary: TXTrackPointLibrary;     { 158 }
    FGUITextureLibrary: TOwnedCollection;        { 15C TOSWTextureLibrary }
    FPFXMaterialLibrary: TComponent;             { 160 TXMaterialLibraryInterface }
    FPreviewVideoLibraryFileName: String;        { 164 }
    FPatternCollection: TObject;                 { 168 TXPatternCollection }
    FPatternCollectionFileName: String;          { 16C }
    FPatternRootDir: String;                     { 170 }
    FPatternRootExt: String;                     { 174 }
    FTileSeasonLibrary: TXTileSeasonLibrary;     { 178 }
    FTileSeasonLibraryFileName: String;          { 17C }
    FDecalSetListFileName: String;               { 180 }
    FRiverDecalManagerFileName: String;          { 184 }
    FLightPatternsLibrary: TCollection;          { 188 TXLightPatterns }
    FLightPatternsLibraryFileName: String;       { 18C }
    FGlobalMapSettingsFileName: String;          { 190 }
    FOnLoadScriptFileName: String;               { 194 }
    FHelloScreenLocale: String;                  { 198 }
    FDisplayMode: TXDisplayMode;                 { 19C }
  end;

implementation

end.

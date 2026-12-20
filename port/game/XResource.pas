unit XResource;
{$I oc3.inc}

{ The resource manager of the game (native unit XResource, code 0x74D364..0x7541E3): owns every resource library
  (tiles, cliffs, terrain and season sets, decals, buttons, fonts, cursors, sounds, particle effects, LOD actors,
  races, patterns, locale and wide tables, track points, animations, light patterns) and their file names, reads
  the resource definition document (0x750C70), writes it back (0x74F95C), and keeps the resource block of a saved
  game (0x74EE1C write / 0x74F350 read; block format 8). Field layout from port/decl/XResource.pas (instance size
  0x1A0 on the 32-bit target), refined to the real classes created by the constructor 0x74E67C. Ported literally
  from the disassembly of decomp/game-g/cossacks.exe; quirks kept (SetBaseControlFileName tests and loads the old
  file name, SetDecalSetListFileName calls itself, SetCliffBlockSetLibrary assigns the library to itself, the
  stream of LoadFromFile 0x750C1C is never freed when the document does not take it). }

interface

uses Classes, OSWPersistentClasses, OSWScene, XTypes, XSeason, XCursor, XLocaleTable, XWideTable, XTileSeason,
  XTrackPointPreset, XTile, OSWGui, XCliff, XTerrainData, OSWTexture, XMaterialLibraryInterface, XParticleFX,
  XPattern, XRace, XDecal, XButton, XLODActorLibrary, XMiniMap, XLightPatterns, XFont, XSoundLibrary,
  XDecalSet, XMap, XRenderer, XTerrain, XEnvironment;

type
  TXResource = class(TObject)
  public
    FName: String;                               { 04 }
    FFileName: String;                           { 08 }
    FDirPath: String;                            { 0C }
    FProfileName: String;                        { 10 }
    FProject: TObject;                           { 14 TXProject }
    FRaces: TXRaces;                             { 18 }
    FRacesFileName: String;                      { 1C }
    FTileBlockLibrary: TXTileBlockLibrary;       { 20 }
    FTileBlocksLibMatFileName: String;           { 24 }
    FTileBlockLibraryFileName: String;           { 28 }
    FCliffBlockSetLibrary: TXCliffBlockSetLibrary; { 2C }
    FCliffBlockSetLibraryFileName: String;       { 30 }
    FCliffBlockSetLibraryMaterialsFileName: String; { 34 }
    FWaterLibraryFileName: String;               { 38 }
    FCoverManagerFileName: String;               { 3C }
    FBloomCollectionFileName: String;            { 40 }
    FHDRCollectionFileName: String;              { 44 }
    FTerrainSetlibrary: TXTerrainSetLibrary;     { 48 }
    FTerrainSetlibraryFileName: String;          { 4C }
    FSeasonSetLibrary: TXSeasonSetLibrary;       { 50 }
    FSeasonSetLibraryFileName: String;           { 54 }
    FEnvironmentFileName: String;                { 58 }
    FDecalCollection: TXDecalCollection;         { 5C }
    FDecalCollectionFileName: String;            { 60 }
    FDecalCollectionMaterialFileName: String;    { 64 }
    FButtonCollection: TXButtonCollection;       { 68 }
    FButtonCollectionFileName: String;           { 6C }
    FButtonCollectionMaterialFileName: String;   { 70 }
    FSoundManagerFileName: String;               { 74 }
    FSoundLibraryCollection: TXSoundLibraryCollection; { 78 }
    FSoundLibraryCollectionFileName: String;     { 7C }
    FSoundLibraryAmbientName: String;            { 80 }
    FSoundLibraryVolumesName: String;            { 84 }
    FPFXCollection: TXPFXCollection;             { 88 }
    FPFXCollectionFileName: String;              { 8C }
    FPFXSourceLibrary: TCollection;              { 90 TXPFXSourceLibrary }
    FPFXSourceLibraryFileName: String;           { 94 }
    FMaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection; { 98 }
    FMaterialLibraryInterfaceCollectionFileName: String; { 9C }
    FLODActorLibrary: TXLODActorLibrary;         { A0 }
    FLODActorLibraryFileName: String;            { A4 }
    FLODActorAnimationGroupsRuleFileName: String; { A8 }
    FMiniMap: TXMiniMap;                         { AC }
    FMiniMapFileName: String;                    { B0 }
    FBaseControl: TOSWImageGuiControl;           { B4 TXBaseControl }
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
    FFontCollection: TXFontCollection;           { F8 }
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
    FBrushMaterialLibrary: TXMaterialLibraryInterface; { 150 }
    FAnimationsLibrary: TObject;                 { 154 TXAnimationsLibrary }
    FTrackPointLibrary: TXTrackPointLibrary;     { 158 }
    FGUITextureLibrary: TOSWTextureLibrary;      { 15C }
    FPFXMaterialLibrary: TXMaterialLibraryInterface; { 160 }
    FPreviewVideoLibraryFileName: String;        { 164 }
    FPatternCollection: TXPatternCollection;     { 168 }
    FPatternCollectionFileName: String;          { 16C }
    FPatternRootDir: String;                     { 170 }
    FPatternRootExt: String;                     { 174 }
    FTileSeasonLibrary: TXTileSeasonLibrary;     { 178 }
    FTileSeasonLibraryFileName: String;          { 17C }
    FDecalSetListFileName: String;               { 180 }
    FRiverDecalManagerFileName: String;          { 184 }
    FLightPatternsLibrary: TXLightPatterns;      { 188 }
    FLightPatternsLibraryFileName: String;       { 18C }
    FGlobalMapSettingsFileName: String;          { 190 }
    FOnLoadScriptFileName: String;               { 194 }
    FHelloScreenLocale: String;                  { 198 }
    FDisplayMode: TXDisplayMode;                 { 19C }

    constructor Create(AOwner: TObject);                                          { 0x74E67C }
    destructor Destroy; override;                                                 { 0x74ECA8 }

    function GetSoundLibraryAmbient: TXSoundLibrary;                              { 0x74D364 }
    function GetSoundLibraryVolumes: TXSoundLibrary;                              { 0x74D380 }
    procedure SetSoundLibraryAmbientName(const Value: String);                    { 0x74D39C }
    procedure SetSoundLibraryVolumesName(const Value: String);                    { 0x74D3D8 }
    procedure SetSoundLibraryCollection(Value: TXSoundLibraryCollection);         { 0x74D40C }
    procedure SetSoundLibraryCollectionFileName(const Value: String);             { 0x74D418 }
    procedure SetPFXCollection(Value: TXPFXCollection);                           { 0x74D498 }
    procedure SetPFXCollectionFileName(const Value: String);                      { 0x74D4A4 }
    procedure SetPFXSourceLibrary(Value: TCollection);                            { 0x74D528 }
    procedure SetPFXSourceLibraryFileName(const Value: String);                   { 0x74D534 }
    procedure SetMaterialLibraryInterfaceCollection(Value: TXMaterialLibraryInterfaceCollection); { 0x74D5B8 }
    procedure SetMaterialLibraryInterfaceCollectionFileName(const Value: String); { 0x74D5C4 }
    procedure SetLODActorLibrary(Value: TXLODActorLibrary);                       { 0x74D628 }
    procedure SetLODActorLibraryFileName(const Value: String);                    { 0x74D634 }
    procedure SetMiniMapFileName(const Value: String);                            { 0x74D698 }
    procedure SetBaseControlFileName(const Value: String);                        { 0x74D71C }
    procedure SetDecalCollectionFileName(const Value: String);                    { 0x74D7A8 }
    procedure SetDecalCollectionMaterialFileName(const Value: String);            { 0x74D828 }
    procedure SetButtonCollectionFileName(const Value: String);                   { 0x74D888 }
    procedure SetButtonCollectionMaterialFileName(const Value: String);           { 0x74D908 }
    procedure SetEnvironmentFileName(const Value: String);                        { 0x74D98C }
    procedure SetTileBlockLibrary(Value: TXTileBlockLibrary);                     { 0x74DA1C }
    procedure SetTileBlocksLibMatFileName(const Value: String);                   { 0x74DA28 }
    procedure SetTileBlockLibraryFileName(const Value: String);                   { 0x74DA88 }
    procedure SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary);             { 0x74DB08 }
    procedure SetCliffBlockSetLibraryFileName(const Value: String);               { 0x74DB18 }
    procedure SetCliffBlockSetLibraryMaterialsFileName(const Value: String);      { 0x74DB98 }
    procedure SetDecalCollection(Value: TXDecalCollection);                       { 0x74DC18 }
    procedure SetButtonCollection(Value: TXButtonCollection);                     { 0x74DC24 }
    procedure SetWaterLibraryFileName(const Value: String);                       { 0x74DC30 }
    procedure SetCoverManagerFileName(const Value: String);                       { 0x74DCC4 }
    procedure SetBloomCollectionFileName(const Value: String);                    { 0x74DD24 }
    procedure SetTerrainSetlibrary(Value: TXTerrainSetLibrary);                   { 0x74DDB8 }
    procedure SetTerrainSetlibraryFileName(const Value: String);                  { 0x74DDFC }
    procedure SetSeasonSetLibrary(Value: TXSeasonSetLibrary);                     { 0x74DE7C }
    procedure SetSeasonSetLibraryFileName(const Value: String);                   { 0x74DEB0 }
    procedure SetRaces(Value: TXRaces);                                           { 0x74DF50 }
    procedure SetRacesFileName(const Value: String);                              { 0x74DF5C }
    procedure SetTileCollisionTagCollectionFileName(const Value: String);         { 0x74DFDC }
    procedure SetAngleCollisionTagCollectionFileName(const Value: String);        { 0x74E060 }
    procedure SetPatternCollectionFileName(const Value: String);                  { 0x74E0E4 }
    procedure SetTileSeasonLibraryFileName(const Value: String);                  { 0x74E168 }
    procedure SetDecalSetListFileName(const Value: String);                       { 0x74E1EC }
    procedure SetRiverDecalManagerFileName(const Value: String);                  { 0x74E274 }
    procedure SetLightPatternsLibraryFileName(const Value: String);               { 0x74E300 }
    procedure SetMapStateMachineFileName(const Value: String);                    { 0x74E384 }
    function GetMapStateMachineFileName: String;                                  { 0x74E40C }
    procedure SetMapInitState(Value: String);                                     { 0x74E428 }
    function GetMapInitState: String;                                             { 0x74E47C }
    procedure SetMapSaveState(Value: String);                                     { 0x74E498 }
    function GetMapSaveState: String;                                             { 0x74E4EC }
    procedure SetMapLoadState(Value: String);                                     { 0x74E508 }
    function GetMapLoadState: String;                                             { 0x74E55C }
    procedure SetMapLoadFullState(Value: String);                                 { 0x74E578 }
    function GetMapLoadFullState: String;                                         { 0x74E5CC }
    procedure SetMapStateMachineStore(Value: Boolean);                            { 0x74E5E8 }
    function GetMapStateMachineStore: Boolean;                                    { 0x74E5F4 }
    procedure SetMapStackStore(Value: Boolean);                                   { 0x74E600 }
    function GetMapStackStore: Boolean;                                           { 0x74E60C }
    procedure SetMapStateMachineReset(Value: Boolean);                            { 0x74E618 }
    function GetMapStateMachineReset: Boolean;                                    { 0x74E624 }
    procedure SetMapInfoStructStore(Value: Boolean);                              { 0x74E630 }
    function GetMapInfoStructStore: Boolean;                                      { 0x74E640 }
    procedure SetMapInfoStructReset(Value: Boolean);                              { 0x74E650 }
    function GetMapInfoStructReset: Boolean;                                      { 0x74E660 }
    function GetDecalSetManager: TXDecalSetManager;                               { 0x74E670 }

    procedure Sub_0074EE1C(Stream: TStream);                                      { write the save-game block }
    procedure Sub_0074F350(Stream: TStream);                                      { read the save-game block }
    procedure Sub_0074F8FC(const FileName: String);                               { SaveToFile }
    procedure Sub_0074F95C(Stream: TStream);                                      { write the definition document }
    procedure Sub_00750C1C(const FileName: String);                               { LoadFromFile }
    procedure Sub_00750C70(Stream: TStream; FreeStream: Boolean);                 { read the definition document }
    procedure Sub_00753160(TilesOnly: Boolean);                                   { reload tiles/cliffs/terrain/seasons }
    procedure Sub_007532AC;                                                       { clear every library }
    procedure SetDirPath(const Value: String);                                    { 0x7537F8 }
    function GetMap: TXMap;                                                       { 0x75380C }
    function GetRender: TXRender;                                                 { 0x753814 }
    function GetRenderTree: TXRenderTree;                                         { 0x753820 }
    function GetTerrain: TXTerrain;                                               { 0x75382C }
    function GetDecalManager: TXDecalManager;                                     { 0x753838 }
    function GetSceneCliffCollection: TObject;                                    { 0x753844 }
    function GetSceneObjectCollection: TObject;                                   { 0x753858 }
    function GetEnvironment: TXEnvironment;                                       { 0x75386C }
    function GetScene: TOSWScene;                                                 { 0x753880 }
    procedure SetCursorsFileName(const Value: String);                            { 0x753890 }
    procedure SetFontCollectionFileName(const Value: String);                     { 0x753914 }
    procedure SetWideFontCollectionFileName(const Value: String);                 { 0x753998 }
    function GetCursorLayer: TObject;                                             { 0x753A1C TXCursorLayer }
    procedure SetProgressBarCollectionFileName(const Value: String);              { 0x753A30 }
    procedure SetSelectionBrushFileName(const Value: String);                     { 0x753AB4 }
    procedure SetArrowBrushFileName(const Value: String);                         { 0x753AE0 }
    procedure SetStretchBrushFileName(const Value: String);                       { 0x753B0C }
    procedure SetCameraElasticFileName(const Value: String);                      { 0x753B38 }
    function GetBrushMaterialLibraryFileName: String;                             { 0x753B6C }
    procedure SetBrushMaterialLibraryFileName(const Value: String);               { 0x753B84 }
    procedure SetUserStateMachineFileName(const Value: String);                   { 0x753B90 }
    function GetUserStateMachineFileName: String;                                 { 0x753BF8 }
    procedure SetLocaleTableListFileName(const Value: String);                    { 0x753C18 }
    function GetLocaleTableListFileName: String;                                  { 0x753CA0 }
    procedure SetLocaleTableFileName(const Value: String);                        { 0x753CBC }
    function GetLocaleTableFileName: String;                                      { 0x753D44 }
    procedure SetWideTableListFileName(const Value: String);                      { 0x753D60 }
    function GetWideTableListFileName: String;                                    { 0x753DE8 }
    procedure SetWideTableFileName(const Value: String);                          { 0x753E04 }
    function GetWideTableFileName: String;                                        { 0x753E8C }
    procedure SetLightShaderFileName(const Value: String);                        { 0x753EA8 }
    function GetPFXMaterialLibraryFileName: String;                               { 0x753EE4 }
    procedure SetPFXMaterialLibraryFileName(const Value: String);                 { 0x753EFC }
    function GetPHDRMaterialLibraryFileName: String;                              { 0x753F08 }
    procedure SetPHDRMaterialLibraryFileName(const Value: String);                { 0x753F2C }
    function GetPHDRShaderLibFileName: String;                                    { 0x753FC8 }
    procedure SetPHDRShaderLibFileName(const Value: String);                      { 0x753FEC }
    procedure Sub_00754088(UseContext: Boolean);                                  { destroy the GL handles }

    { published properties of the native class }
    property Name: String read FName write FName;
    property FileName: String read FFileName write FFileName;
    property DirPath: String read FDirPath write SetDirPath;
    property ProfileName: String read FProfileName write FProfileName;
    property Races: TXRaces read FRaces write SetRaces;
    property RacesFileName: String read FRacesFileName write SetRacesFileName;
    property TileBlockLibrary: TXTileBlockLibrary read FTileBlockLibrary write SetTileBlockLibrary;
    property TileBlocksLibMatFileName: String read FTileBlocksLibMatFileName write SetTileBlocksLibMatFileName;
    property TileBlockLibraryFileName: String read FTileBlockLibraryFileName write SetTileBlockLibraryFileName;
    property CliffBlockSetLibrary: TXCliffBlockSetLibrary read FCliffBlockSetLibrary write SetCliffBlockSetLibrary;
    property CliffBlockSetLibraryFileName: String read FCliffBlockSetLibraryFileName write SetCliffBlockSetLibraryFileName;
    property CliffBlockSetLibraryMaterialsFileName: String read FCliffBlockSetLibraryMaterialsFileName write SetCliffBlockSetLibraryMaterialsFileName;
    property WaterLibraryFileName: String read FWaterLibraryFileName write SetWaterLibraryFileName;
    property CoverManagerFileName: String read FCoverManagerFileName write SetCoverManagerFileName;
    property BloomCollectionFileName: String read FBloomCollectionFileName write SetBloomCollectionFileName;
    property HDRCollectionFileName: String read FHDRCollectionFileName write FHDRCollectionFileName;
    property TerrainSetlibrary: TXTerrainSetLibrary read FTerrainSetlibrary write SetTerrainSetlibrary;
    property TerrainSetlibraryFileName: String read FTerrainSetlibraryFileName write SetTerrainSetlibraryFileName;
    property SeasonSetLibrary: TXSeasonSetLibrary read FSeasonSetLibrary write SetSeasonSetLibrary;
    property SeasonSetLibraryFileName: String read FSeasonSetLibraryFileName write SetSeasonSetLibraryFileName;
    property EnvironmentFileName: String read FEnvironmentFileName write SetEnvironmentFileName;
    property DecalCollection: TXDecalCollection read FDecalCollection write SetDecalCollection;
    property DecalCollectionFileName: String read FDecalCollectionFileName write SetDecalCollectionFileName;
    property DecalCollectionMaterialFileName: String read FDecalCollectionMaterialFileName write SetDecalCollectionMaterialFileName;
    property ButtonCollection: TXButtonCollection read FButtonCollection write SetButtonCollection;
    property ButtonCollectionFileName: String read FButtonCollectionFileName write SetButtonCollectionFileName;
    property ButtonCollectionMaterialFileName: String read FButtonCollectionMaterialFileName write SetButtonCollectionMaterialFileName;
    property SoundManagerFileName: String read FSoundManagerFileName write FSoundManagerFileName;
    property SoundLibraryCollection: TXSoundLibraryCollection read FSoundLibraryCollection write SetSoundLibraryCollection;
    property SoundLibraryCollectionFileName: String read FSoundLibraryCollectionFileName write SetSoundLibraryCollectionFileName;
    property SoundLibraryAmbientName: String read FSoundLibraryAmbientName write SetSoundLibraryAmbientName;
    property SoundLibraryVolumesName: String read FSoundLibraryVolumesName write SetSoundLibraryVolumesName;
    property PFXCollection: TXPFXCollection read FPFXCollection write FPFXCollection;
    property PFXCollectionFileName: String read FPFXCollectionFileName write SetPFXCollectionFileName;
    property PFXSourceLibrary: TCollection read FPFXSourceLibrary write SetPFXSourceLibrary;
    property PFXSourceLibraryFileName: String read FPFXSourceLibraryFileName write SetPFXSourceLibraryFileName;
    property MaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection read FMaterialLibraryInterfaceCollection write SetMaterialLibraryInterfaceCollection;
    property MaterialLibraryInterfaceCollectionFileName: String read FMaterialLibraryInterfaceCollectionFileName write SetMaterialLibraryInterfaceCollectionFileName;
    property LODActorLibrary: TXLODActorLibrary read FLODActorLibrary write SetLODActorLibrary;
    property LODActorLibraryFileName: String read FLODActorLibraryFileName write SetLODActorLibraryFileName;
    property LODActorAnimationGroupsRuleFileName: String read FLODActorAnimationGroupsRuleFileName write FLODActorAnimationGroupsRuleFileName;
    property MiniMap: TXMiniMap read FMiniMap write FMiniMap;
    property MiniMapFileName: String read FMiniMapFileName write SetMiniMapFileName;
    property BaseControl: TOSWImageGuiControl read FBaseControl write FBaseControl;
    property BaseControlFileName: String read FBaseControlFileName write SetBaseControlFileName;
    property CursorsCollection: TXCursorsCollection read FCursorsCollection;
    property CursorsFileName: String read FCursorsFileName write SetCursorsFileName;
    property FontCollection: TXFontCollection read FFontCollection;
    property FontCollectionFileName: String read FFontCollectionFileName write SetFontCollectionFileName;
    property WideFontCollection: TCollection read FWideFontCollection;
    property WideFontCollectionFileName: String read FWideFontCollectionFileName write SetWideFontCollectionFileName;
    property ProgressBarCollection: TCollection read FProgressBarCollection;
    property ProgressBarCollectionFileName: String read FProgressBarCollectionFileName write SetProgressBarCollectionFileName;
    property TileCollisionTagCollectionFileName: String read FTileCollisionTagCollectionFileName write SetTileCollisionTagCollectionFileName;
    property AngleCollisionTagCollectionFileName: String read FAngleCollisionTagCollectionFileName write SetAngleCollisionTagCollectionFileName;
    property SelectionBrushFileName: String read FSelectionBrushFileName write SetSelectionBrushFileName;
    property StretchBrushFileName: String read FStretchBrushFileName write SetStretchBrushFileName;
    property ArrowBrushFileName: String read FArrowBrushFileName write SetArrowBrushFileName;
    property CameraElasticFileName: String read FCameraElasticFileName write SetCameraElasticFileName;
    property LocaleTable: TXLocaleTable read FLocaleTable;
    property LocaleTableFileName: String read GetLocaleTableFileName write SetLocaleTableFileName;
    property LocaleTableListFileName: String read GetLocaleTableListFileName write SetLocaleTableListFileName;
    property WideTable: TXWideTable read FWideTable;
    property WideTableFileName: String read GetWideTableFileName write SetWideTableFileName;
    property WideTableListFileName: String read GetWideTableListFileName write SetWideTableListFileName;
    property DMScriptGlobalFileName: String read FDMScriptGlobalFileName write FDMScriptGlobalFileName;
    property LightShaderFileName: String read FLightShaderFileName write SetLightShaderFileName;
    property BrushMaterialLibraryFileName: String read GetBrushMaterialLibraryFileName write SetBrushMaterialLibraryFileName;
    property PFXMaterialLibraryFileName: String read GetPFXMaterialLibraryFileName write SetPFXMaterialLibraryFileName;
    property PHDRMaterialLibraryFileName: String read GetPHDRMaterialLibraryFileName write SetPHDRMaterialLibraryFileName;
    property PHDRShaderLibFileName: String read GetPHDRShaderLibFileName write SetPHDRShaderLibFileName;
    property UserStateMachineFileName: String read GetUserStateMachineFileName write SetUserStateMachineFileName;
    property TrackPointLibrary: TXTrackPointLibrary read FTrackPointLibrary write FTrackPointLibrary;
    property PreviewVideoLibraryFileName: String read FPreviewVideoLibraryFileName write FPreviewVideoLibraryFileName;
    property PatternCollection: TXPatternCollection read FPatternCollection;
    property PatternCollectionFileName: String read FPatternCollectionFileName write SetPatternCollectionFileName;
    property TileSeasonLibraryFileName: String read FTileSeasonLibraryFileName write SetTileSeasonLibraryFileName;
    property DecalSetListFileName: String read FDecalSetListFileName write SetDecalSetListFileName;
    property RiverDecalManagerFileName: String read FRiverDecalManagerFileName write SetRiverDecalManagerFileName;
    property LightPatternsLibraryFileName: String read FLightPatternsLibraryFileName write SetLightPatternsLibraryFileName;
    property MapStateMachineFileName: String read GetMapStateMachineFileName write SetMapStateMachineFileName;
    property MapInitState: String read GetMapInitState write SetMapInitState;
    property MapSaveState: String read GetMapSaveState write SetMapSaveState;
    property MapLoadState: String read GetMapLoadState write SetMapLoadState;
    property MapLoadFullState: String read GetMapLoadFullState write SetMapLoadFullState;
    property MapStateMachineStore: Boolean read GetMapStateMachineStore write SetMapStateMachineStore;
    property MapStackStore: Boolean read GetMapStackStore write SetMapStackStore;
    property MapStateMachineReset: Boolean read GetMapStateMachineReset write SetMapStateMachineReset;
    property MapInfoStructStore: Boolean read GetMapInfoStructStore write SetMapInfoStructStore;
    property MapInfoStructReset: Boolean read GetMapInfoStructReset write SetMapInfoStructReset;
    property OnLoadScriptFileName: String read FOnLoadScriptFileName write FOnLoadScriptFileName;
    property HelloScreenLocale: String read FHelloScreenLocale write FHelloScreenLocale;
    property DisplayMode: TXDisplayMode read FDisplayMode write FDisplayMode;

    { offset-named aliases used by units ported before this one }
    property FField08: String read FFileName write FFileName;
    property FField10: String read FProfileName write FProfileName;
    property FField20: TXTileBlockLibrary read FTileBlockLibrary;
    property FField50: TXSeasonSetLibrary read FSeasonSetLibrary;
    property FField5C: TXDecalCollection read FDecalCollection;
    property FField68: TXButtonCollection read FButtonCollection;
    property FField78: TXSoundLibraryCollection read FSoundLibraryCollection;
    property FField88: TXPFXCollection read FPFXCollection;
    property F90: TCollection read FPFXSourceLibrary;
    property FField98: TXMaterialLibraryInterfaceCollection read FMaterialLibraryInterfaceCollection;
    property FFieldA0: TXLODActorLibrary read FLODActorLibrary;
    property FFieldAC: TXMiniMap read FMiniMap write FMiniMap;
    property FFieldB4: TOSWImageGuiControl read FBaseControl write FBaseControl;
    property FFieldF8: TXFontCollection read FFontCollection;
    property FField100: TCollection read FWideFontCollection;
    property FField108: TCollection read FProgressBarCollection;
    property FField148: String read FDMScriptGlobalFileName;
    property FField150: TXMaterialLibraryInterface read FBrushMaterialLibrary;
    property F154: TObject read FAnimationsLibrary;
    property FField160: TXMaterialLibraryInterface read FPFXMaterialLibrary;
    property FField168: TXPatternCollection read FPatternCollection;
    property FField188: TXLightPatterns read FLightPatternsLibrary;
    property FField19C: TXDisplayMode read FDisplayMode;
  end;

implementation

uses SysUtils, ValueReader, OSWSerializer, OSWApplicationFileIO, OSWContext, OSWLensFlare, GameUnit352,
  XProject, XDMScript, XDScriptMisc, XStateMachine, XSound, XWater, XCover, XPHDR, XSkyDome, XShadowMap,
  XLightShader, XSelectionBrush, XArrowBrush, XStretchBrush, XCamera, XGui, XWideFont, XProgressBarCollection,
  XCollisionTags, XAnimation, XWallConstructor, XCastleCollection, XMapGenerator, XMapCover, XGlobalMap,
  XUserProfile;

function Proj(R: TXResource): TXProject; inline;
begin
  Result := TXProject(R.FProject);
end;

{ 0x74E67C }
constructor TXResource.Create(AOwner: TObject);
begin
  inherited Create;
  FProject := AOwner;
  FName := '';
  FFileName := '';
  FDirPath := '';
  FRacesFileName := '';
  FTileBlockLibraryFileName := '';
  FTileBlocksLibMatFileName := '';
  FCliffBlockSetLibraryFileName := '';
  FCliffBlockSetLibraryMaterialsFileName := '';
  FWaterLibraryFileName := '';
  FCoverManagerFileName := '';
  FBloomCollectionFileName := '';
  FHDRCollectionFileName := '';
  FTerrainSetlibraryFileName := '';
  FSeasonSetLibraryFileName := '';
  FDecalCollectionFileName := '';
  FDecalCollectionMaterialFileName := '';
  FButtonCollectionFileName := '';
  FButtonCollectionMaterialFileName := '';
  FEnvironmentFileName := '';
  FSoundManagerFileName := '';
  FSoundLibraryCollectionFileName := '';
  FSoundLibraryAmbientName := '';
  FSoundLibraryVolumesName := '';
  FPFXCollectionFileName := '';
  FPFXSourceLibraryFileName := '';
  FMaterialLibraryInterfaceCollectionFileName := '';
  FLODActorLibraryFileName := '';
  FLODActorAnimationGroupsRuleFileName := '';
  FMiniMapFileName := '';
  FBaseControlFileName := '';
  FGenMapZonesFileName := '';
  FGenClimaticZonesFileName := '';
  FGenMapObjectsSettingsFileName := '';
  FGenConfigFileName := '';
  FTileGroupsFileName := '';
  FTileSubgroupsFileName := '';
  FObjectGroupsFileName := '';
  FZoneTilesFileName := '';
  FGenTerrainGlobalParamsFileName := '';
  FGenTerrainLocalParamsFileName := '';
  FMapCoverCollectionFileName := '';
  FCastleTypesFileName := '';
  FCastleVariationsFileName := '';
  FCursorsFileName := '';
  FCursorsCollection := TXCursorsCollection.Create;
  TXCursorLayer(GetCursorLayer).Sub_005A6B74(FCursorsCollection);
  FFontCollectionFileName := '';
  FFontCollection := TXFontCollection.Create;
  FWideFontCollectionFileName := '';
  FWideFontCollection := TXWideFontCollection.Create;
  FProgressBarCollectionFileName := '';
  FProgressBarCollection := TXProgressBarCollection.Create;
  FTileBlockLibrary := TXTileBlockLibrary.Create;
  FTileBlockLibrary.FTileBlocksLibMatFileName := '';
  FCliffBlockSetLibrary := TXCliffBlockSetLibrary.Create(GetSceneCliffCollection);
  FTerrainSetlibrary := TXTerrainSetLibrary.Create;
  FTerrainSetlibrary.SetCliffBlockSetLibrary(FCliffBlockSetLibrary);
  FTerrainSetlibrary.SetTileBlockLibrary(FTileBlockLibrary);
  FSeasonSetLibrary := TXSeasonSetLibrary.Create;
  FSeasonSetLibrary.SetTerrainSetLibrary(FTerrainSetlibrary);
  FCliffBlockSetLibrary.FSeasonSetLibrary := FSeasonSetLibrary;
  FDecalCollection := TXDecalCollection.Create;
  if GetTerrain <> nil then
    FDecalCollection.FHeightField := GetTerrain.FCC;
  if GetDecalManager <> nil then
    GetDecalManager.SetDecalCollection(FDecalCollection);
  FButtonCollection := TXButtonCollection.Create;
  FGUITextureLibrary := TOSWTextureLibrary.Create(nil);
  FPFXMaterialLibrary := TXMaterialLibraryInterface.Create(nil);
  FButtonCollection.FMaterialLibrary.FMaterialLibrary.dep_004F0E9C(FGUITextureLibrary);
  FSoundLibraryCollection := TXSoundLibraryCollection.Create;
  FPFXCollection := TXPFXCollection.Create;
  FPFXCollection.MaterialInterface := FPFXMaterialLibrary;
  FPFXSourceLibrary := TXPFXSourceLibrary.Create;
  TXPFXSourceLibrary(FPFXSourceLibrary).FPFXCollection := FPFXCollection;
  FMaterialLibraryInterfaceCollection := TXMaterialLibraryInterfaceCollection.Create;
  FLODActorLibrary := TXLODActorLibrary.Create;
  FLODActorLibrary.MaterialLibraryInterfaceCollection := FMaterialLibraryInterfaceCollection;  { setter 0x567EFC }
  FRaces := TXRaces.Create(FLODActorLibrary, Proj(Self).FMachineLibrary);
  FTileCollisionTagCollection := TXTileCollisionTagCollection.Create;
  FTileCollisionTagCollectionFileName := '';
  FAngleCollisionTagCollection := TXAngleCollisionTagCollection.Create;
  FAngleCollisionTagCollectionFileName := '';
  FBrushMaterialLibrary := TXMaterialLibraryInterface.Create(nil);
  FTrackPointLibrary := TXTrackPointLibrary.Create;
  FAnimationsLibrary := TXAnimationsLibrary.Create;
  TXAnimationsLibrary(FAnimationsLibrary).FTrackPointLibrary := FTrackPointLibrary;
  FPatternCollection := TXPatternCollection.Create;
  FPatternCollectionFileName := '';
  FPatternRootDir := PatternDirectory;
  FPatternRootExt := PatternFileExt;
  FTileSeasonLibrary := TXTileSeasonLibrary.Create;
  FTileSeasonLibraryFileName := '';
  FDecalSetListFileName := '';
  FRiverDecalManagerFileName := '';
  FLightPatternsLibrary := TXLightPatterns.Create;
  FLightPatternsLibrary.Project := FProject;
  FLightPatternsLibraryFileName := '';
  FGlobalMapSettingsFileName := '';
  FPatternCollection.FTileSeasonLibrary := FTileSeasonLibrary;
  FMiniMap := nil;
  FBaseControl := nil;
  FSelectionBrushFileName := '';
  FStretchBrushFileName := '';
  FArrowBrushFileName := '';
  FCameraElasticFileName := '';
  FProgressBarLoadName := '';
  FProgressBarSaveName := '';
  FLocaleTable := TXLocaleTable.Create;
  FLocaleTable.FFileName := '';
  FWideTable := TXWideTable.Create;
  FWideTable.FFileName := '';
  FLocaleTableList := TXLocaleTableList.Create;
  TXLocaleTableList(FLocaleTableList).FFileName := '';
  TXLocaleTableList(FLocaleTableList).FLocaleTable := FLocaleTable;
  FWideTableList := TXWideTableList.Create;
  FWideTableList.FFileName := '';
  FDMScriptGlobalFileName := '';
  FOnLoadScriptFileName := '';
  FHelloScreenLocale := '';
  FDisplayMode := TXDisplayMode(0);
end;

{ 0x74ECA8: the libraries are destroyed in this order; Destroy is called directly (no nil test) where the
  original calls the virtual destructor, Free where it calls TObject.Free. }
destructor TXResource.Destroy;
begin
  FTileBlockLibrary.Destroy;
  FCliffBlockSetLibrary.Destroy;
  FTerrainSetlibrary.Destroy;
  FSeasonSetLibrary.Destroy;
  FRaces.Destroy;
  FDecalCollection.Destroy;
  FButtonCollection.Destroy;
  FSoundLibraryCollection.Destroy;
  FPFXCollection.Destroy;
  FPFXSourceLibrary.Destroy;
  FMaterialLibraryInterfaceCollection.Destroy;
  FLODActorLibrary.Destroy;
  FCursorsCollection.Free;
  FFontCollection.Free;
  FWideFontCollection.Free;
  FProgressBarCollection.Free;
  FTileCollisionTagCollection.Destroy;
  FAngleCollisionTagCollection.Destroy;
  FBrushMaterialLibrary.Free;
  FPatternCollection.Free;
  FTileSeasonLibrary.Free;
  FLocaleTable.Free;
  FWideTable.Free;
  FLocaleTableList.Free;
  FWideTableList.Free;
  FAnimationsLibrary.Free;
  FGUITextureLibrary.Free;
  FPFXMaterialLibrary.Free;
  FTrackPointLibrary.Free;
  FLightPatternsLibrary.Free;
  inherited Destroy;
end;

{ 0x74D364 }
function TXResource.GetSoundLibraryAmbient: TXSoundLibrary;
var Item: TXSoundLibraryItem;
begin
  Item := FSoundLibraryCollection.Sub_00862030(FSoundLibraryAmbientName);
  if Item <> nil then
    Result := Item.FSoundLibrary
  else
    Result := nil;
end;

{ 0x74D380 }
function TXResource.GetSoundLibraryVolumes: TXSoundLibrary;
var Item: TXSoundLibraryItem;
begin
  Item := FSoundLibraryCollection.Sub_00862030(FSoundLibraryVolumesName);
  if Item <> nil then
    Result := Item.FSoundLibrary
  else
    Result := nil;
end;

{ 0x74D39C }
procedure TXResource.SetSoundLibraryAmbientName(const Value: String);
begin
  FSoundLibraryAmbientName := Value;
  if GetMap <> nil then
    GetMap.FField0105.Sub_00836364(GetSoundLibraryAmbient);
end;

{ 0x74D3D8 }
procedure TXResource.SetSoundLibraryVolumesName(const Value: String);
var P: TXProject;
begin
  FSoundLibraryVolumesName := Value;
  P := Proj(Self);
  if P <> nil then
    P.GetSoundVolumes.SetSoundLibrary(GetSoundLibraryVolumes);
end;

{ 0x74D40C }
procedure TXResource.SetSoundLibraryCollection(Value: TXSoundLibraryCollection);
begin
  FSoundLibraryCollection.Assign(Value);
end;

{ 0x74D418 }
procedure TXResource.SetSoundLibraryCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FSoundLibraryCollection.Sub_008620C0(FDirPath + Value);
  FSoundLibraryCollectionFileName := Value;
end;

{ 0x74D498 }
procedure TXResource.SetPFXCollection(Value: TXPFXCollection);
begin
  FPFXCollection.Assign(Value);
end;

{ 0x74D4A4 }
procedure TXResource.SetPFXCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FPFXCollection.Sub_00760CE4(FDirPath + Value);
  FPFXCollectionFileName := Value;
end;

{ 0x74D528 }
procedure TXResource.SetPFXSourceLibrary(Value: TCollection);
begin
  FPFXSourceLibrary.Assign(Value);
end;

{ 0x74D534 }
procedure TXResource.SetPFXSourceLibraryFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  TXPFXSourceLibrary(FPFXSourceLibrary).Sub_00761C34(FDirPath + Value);
  FPFXSourceLibraryFileName := Value;
end;

{ 0x74D5B8 }
procedure TXResource.SetMaterialLibraryInterfaceCollection(Value: TXMaterialLibraryInterfaceCollection);
begin
  FMaterialLibraryInterfaceCollection.Assign(Value);
end;

{ 0x74D5C4: only the name is stored (the collection is loaded by 0x750C70) }
procedure TXResource.SetMaterialLibraryInterfaceCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FMaterialLibraryInterfaceCollectionFileName := Value;
end;

{ 0x74D628 }
procedure TXResource.SetLODActorLibrary(Value: TXLODActorLibrary);
begin
  FLODActorLibrary.Assign(Value);
end;

{ 0x74D634 }
procedure TXResource.SetLODActorLibraryFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FLODActorLibraryFileName := Value;
end;

{ 0x74D698 }
procedure TXResource.SetMiniMapFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FMiniMap.Sub_00775974(FDirPath + Value);
  FMiniMapFileName := Value;
end;

{ 0x74D71C: tests and loads the current (old) file name, then stores the new one (as in the game) }
procedure TXResource.SetBaseControlFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + FBaseControlFileName) then Exit;
  TXBaseControl(FBaseControl).Sub_0076EBE8(FDirPath + FBaseControlFileName);
  FBaseControlFileName := Value;
end;

{ 0x74D7A8 }
procedure TXResource.SetDecalCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FDecalCollection.Sub_0080C09C(FDirPath + Value);
  FDecalCollectionFileName := Value;
end;

{ 0x74D828 }
procedure TXResource.SetDecalCollectionMaterialFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FDecalCollectionMaterialFileName := Value;
end;

{ 0x74D888 }
procedure TXResource.SetButtonCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FButtonCollection.Sub_0057E910(FDirPath + Value);
  FButtonCollectionFileName := Value;
end;

{ 0x74D908 }
procedure TXResource.SetButtonCollectionMaterialFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FButtonCollection.FMaterialLibrary.Sub_00870B7C(FDirPath + Value);
  FButtonCollectionMaterialFileName := Value;
end;

{ 0x74D98C }
procedure TXResource.SetEnvironmentFileName(const Value: String);
begin
  if GetEnvironment = nil then Exit;
  if not Sub_004C3618(FDirPath + Value) then Exit;
  GetEnvironment.Sub_0059E068(FDirPath + Value);
  FEnvironmentFileName := Value;
end;

{ 0x74DA1C }
procedure TXResource.SetTileBlockLibrary(Value: TXTileBlockLibrary);
begin
  FTileBlockLibrary.Sub_005443A4(Value);
end;

{ 0x74DA28 }
procedure TXResource.SetTileBlocksLibMatFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FTileBlocksLibMatFileName := Value;
end;

{ 0x74DA88 }
procedure TXResource.SetTileBlockLibraryFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FTileBlockLibrary.Sub_00544950(FDirPath + Value, False);
  FTileBlockLibraryFileName := Value;
end;

{ 0x74DB08: the argument is ignored, the library is assigned to itself (as in the game) }
procedure TXResource.SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary);
begin
  FCliffBlockSetLibrary.Sub_0085086C(FCliffBlockSetLibrary);
end;

{ 0x74DB18 }
procedure TXResource.SetCliffBlockSetLibraryFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FCliffBlockSetLibrary.Sub_00851184(FDirPath + Value);
  FCliffBlockSetLibraryFileName := Value;
end;

{ 0x74DB98 }
procedure TXResource.SetCliffBlockSetLibraryMaterialsFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FCliffBlockSetLibrary.Sub_0085121C(FDirPath + Value);
  FCliffBlockSetLibraryMaterialsFileName := Value;
end;

{ 0x74DC18 }
procedure TXResource.SetDecalCollection(Value: TXDecalCollection);
begin
  FDecalCollection.Sub_0080BE5C(Value);
end;

{ 0x74DC24 }
procedure TXResource.SetButtonCollection(Value: TXButtonCollection);
begin
  FButtonCollection.Assign(Value);
end;

{ 0x74DC30 }
procedure TXResource.SetWaterLibraryFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  if GetMap <> nil then
    GetMap.FWaterManager.Sub_00851FEC(FDirPath + Value);
  FWaterLibraryFileName := Value;
end;

{ 0x74DCC4 }
procedure TXResource.SetCoverManagerFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FCoverManagerFileName := Value;
end;

{ 0x74DD24 }
procedure TXResource.SetBloomCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  if GetMap <> nil then
    GetMap.FPHDRCollection.Sub_005D6200(FDirPath + Value);
  FBloomCollectionFileName := Value;
end;

{ 0x74DDB8 }
procedure TXResource.SetTerrainSetlibrary(Value: TXTerrainSetLibrary);
begin
  if Value = nil then Exit;
  FTileBlockLibrary.Sub_005443A4(Value.FTileBlockLibrary);
  FCliffBlockSetLibrary.Sub_0085086C(Value.FCliffBlockSetLibrary);
  FTerrainSetlibrary.Assign(Value);
  FTerrainSetlibrary.SetTileBlockLibrary(FTileBlockLibrary);
  FTerrainSetlibrary.SetCliffBlockSetLibrary(FCliffBlockSetLibrary);
end;

{ 0x74DDFC }
procedure TXResource.SetTerrainSetlibraryFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FTerrainSetlibrary.Sub_0082E948(FDirPath + Value);
  FTerrainSetlibraryFileName := Value;
end;

{ 0x74DE7C: TList.Assign(Value, laCopy, nil) }
procedure TXResource.SetSeasonSetLibrary(Value: TXSeasonSetLibrary);
begin
  FSeasonSetLibrary.Assign(Value, laCopy, nil);
  if GetMap <> nil then
    GetMap.SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
end;

{ 0x74DEB0 }
procedure TXResource.SetSeasonSetLibraryFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FSeasonSetLibrary.Sub_0057734C(FDirPath + Value);
  FSeasonSetLibraryFileName := Value;
  if GetMap <> nil then
    GetMap.SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
end;

{ 0x74DF50 }
procedure TXResource.SetRaces(Value: TXRaces);
begin
  FRaces.Assign(Value);
end;

{ 0x74DF5C }
procedure TXResource.SetRacesFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FRaces.Sub_00572F30(FDirPath + Value);
  FRacesFileName := Value;
end;

{ 0x74DFDC }
procedure TXResource.SetTileCollisionTagCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  TXTileCollisionTagCollection(FTileCollisionTagCollection).Sub_005DD380(FDirPath + Value);
  FTileCollisionTagCollectionFileName := Value;
end;

{ 0x74E060 }
procedure TXResource.SetAngleCollisionTagCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  TXAngleCollisionTagCollection(FAngleCollisionTagCollection).Sub_005DD5FC(FDirPath + Value);
  FAngleCollisionTagCollectionFileName := Value;
end;

{ 0x74E0E4 }
procedure TXResource.SetPatternCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FPatternCollection.Sub_0075D1D0(FDirPath + Value);
  FPatternCollectionFileName := Value;
end;

{ 0x74E168 }
procedure TXResource.SetTileSeasonLibraryFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FTileSeasonLibrary.Sub_005DF6D0(FDirPath + Value);
  FTileSeasonLibraryFileName := Value;
end;

{ 0x74E1EC: calls itself instead of storing the name (as in the game: unbounded recursion if the file exists) }
procedure TXResource.SetDecalSetListFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  GetDecalSetManager.FDecalSetList.Sub_00806DC0(FDirPath + Value);
  SetDecalSetListFileName(Value);
end;

{ 0x74E274 }
procedure TXResource.SetRiverDecalManagerFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  GetDecalSetManager.FRiverDecalSetList.Sub_00807980(FDirPath + Value);
  FRiverDecalManagerFileName := Value;
end;

{ 0x74E300 }
procedure TXResource.SetLightPatternsLibraryFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FLightPatternsLibrary.Sub_007E9E5C(FDirPath + Value);
  FLightPatternsLibraryFileName := Value;
end;

{ 0x74E384 }
procedure TXResource.SetMapStateMachineFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  Proj(Self).FMap.FStateMachine.Sub_00862854(FDirPath + Value);
  Proj(Self).FMap.FStateMachine.FField0842 := Proj(Self).FMap;
end;

{ 0x74E40C }
function TXResource.GetMapStateMachineFileName: String;
begin
  Result := Proj(Self).FMap.FStateMachine.FFileScript;
end;

{ 0x74E428 }
procedure TXResource.SetMapInitState(Value: String);
begin
  Proj(Self).FMap.FInitState := Value;
end;

{ 0x74E47C }
function TXResource.GetMapInitState: String;
begin
  Result := Proj(Self).FMap.FInitState;
end;

{ 0x74E498 }
procedure TXResource.SetMapSaveState(Value: String);
begin
  Proj(Self).FMap.FSaveState := Value;
end;

{ 0x74E4EC }
function TXResource.GetMapSaveState: String;
begin
  Result := Proj(Self).FMap.FSaveState;
end;

{ 0x74E508 }
procedure TXResource.SetMapLoadState(Value: String);
begin
  Proj(Self).FMap.FLoadState := Value;
end;

{ 0x74E55C }
function TXResource.GetMapLoadState: String;
begin
  Result := Proj(Self).FMap.FLoadState;
end;

{ 0x74E578 }
procedure TXResource.SetMapLoadFullState(Value: String);
begin
  Proj(Self).FMap.FLoadFullState := Value;
end;

{ 0x74E5CC }
function TXResource.GetMapLoadFullState: String;
begin
  Result := Proj(Self).FMap.FLoadFullState;
end;

{ 0x74E5E8 }
procedure TXResource.SetMapStateMachineStore(Value: Boolean);
begin
  Proj(Self).FMap.FStateMachineStore := Value;
end;

{ 0x74E5F4 }
function TXResource.GetMapStateMachineStore: Boolean;
begin
  Result := Proj(Self).FMap.FStateMachineStore;
end;

{ 0x74E600 }
procedure TXResource.SetMapStackStore(Value: Boolean);
begin
  Proj(Self).FMap.FStackStore := Value;
end;

{ 0x74E60C }
function TXResource.GetMapStackStore: Boolean;
begin
  Result := Proj(Self).FMap.FStackStore;
end;

{ 0x74E618 }
procedure TXResource.SetMapStateMachineReset(Value: Boolean);
begin
  Proj(Self).FMap.FStateMachineReset := Value;
end;

{ 0x74E624 }
function TXResource.GetMapStateMachineReset: Boolean;
begin
  Result := Proj(Self).FMap.FStateMachineReset;
end;

{ 0x74E630 }
procedure TXResource.SetMapInfoStructStore(Value: Boolean);
begin
  Proj(Self).FMap.FInfoStructStore := Value;
end;

{ 0x74E640 }
function TXResource.GetMapInfoStructStore: Boolean;
begin
  Result := Proj(Self).FMap.FInfoStructStore;
end;

{ 0x74E650 }
procedure TXResource.SetMapInfoStructReset(Value: Boolean);
begin
  Proj(Self).FMap.FInfoStructReset := Value;
end;

{ 0x74E660 }
function TXResource.GetMapInfoStructReset: Boolean;
begin
  Result := Proj(Self).FMap.FInfoStructReset;
end;

{ 0x74E670 }
function TXResource.GetDecalSetManager: TXDecalSetManager;
begin
  Result := Proj(Self).FDecalSetManager;
end;

{ 0x74EE1C: the resource block of a saved game (59 strings, the block version 8, 13 strings, 5 map flags). }
procedure TXResource.Sub_0074EE1C(Stream: TStream);
var M: TXMap;
begin
  if Stream = nil then Exit;
  Sub_00846A88(Stream, 'ResourceBegin');
  Sub_00846A88(Stream, FName);
  Sub_00846A88(Stream, FDirPath);
  Sub_00846A88(Stream, FFileName);
  Sub_00846A88(Stream, FRacesFileName);
  Sub_00846A88(Stream, FTileBlockLibraryFileName);
  Sub_00846A88(Stream, FCliffBlockSetLibraryFileName);
  Sub_00846A88(Stream, FCliffBlockSetLibraryMaterialsFileName);
  Sub_00846A88(Stream, FWaterLibraryFileName);
  Sub_00846A88(Stream, FTerrainSetlibraryFileName);
  Sub_00846A88(Stream, FSeasonSetLibraryFileName);
  Sub_00846A88(Stream, FEnvironmentFileName);
  Sub_00846A88(Stream, FDecalCollectionFileName);
  Sub_00846A88(Stream, FDecalCollectionMaterialFileName);
  Sub_00846A88(Stream, FButtonCollectionFileName);
  Sub_00846A88(Stream, FButtonCollectionMaterialFileName);
  Sub_00846A88(Stream, FSoundLibraryCollectionFileName);
  Sub_00846A88(Stream, FSoundLibraryAmbientName);
  Sub_00846A88(Stream, FSoundLibraryVolumesName);
  Sub_00846A88(Stream, FPFXCollectionFileName);
  Sub_00846A88(Stream, FMaterialLibraryInterfaceCollectionFileName);
  Sub_00846A88(Stream, FLODActorLibraryFileName);
  Sub_00846A88(Stream, FMiniMapFileName);
  Sub_00846A88(Stream, FBaseControlFileName);
  Sub_00846A88(Stream, FGenMapZonesFileName);
  Sub_00846A88(Stream, FGenClimaticZonesFileName);
  Sub_00846A88(Stream, FGenMapObjectsSettingsFileName);
  Sub_00846A88(Stream, FGenConfigFileName);
  Sub_00846A88(Stream, FTileGroupsFileName);
  Sub_00846A88(Stream, FTileSubgroupsFileName);
  Sub_00846A88(Stream, FObjectGroupsFileName);
  Sub_00846A88(Stream, FZoneTilesFileName);
  Sub_00846A88(Stream, FCastleTypesFileName);
  Sub_00846A88(Stream, FCastleVariationsFileName);
  Sub_00846A88(Stream, FCursorsFileName);
  Sub_00846A88(Stream, FFontCollectionFileName);
  Sub_00846A88(Stream, FProgressBarCollectionFileName);
  Sub_00846A88(Stream, FTileCollisionTagCollectionFileName);
  Sub_00846A88(Stream, FAngleCollisionTagCollectionFileName);
  Sub_00846A88(Stream, FSelectionBrushFileName);
  Sub_00846A88(Stream, FArrowBrushFileName);
  Sub_00846A88(Stream, FStretchBrushFileName);
  Sub_00846A88(Stream, FCameraElasticFileName);
  Sub_00846A88(Stream, FProgressBarLoadName);
  Sub_00846A88(Stream, FProgressBarSaveName);
  Sub_00846A88(Stream, GetBrushMaterialLibraryFileName);
  Sub_00846A88(Stream, GetUserStateMachineFileName);
  Sub_00846A88(Stream, FLocaleTable.FFileName);
  Sub_00846A88(Stream, TXAnimationsLibrary(FAnimationsLibrary).FFileName);
  Sub_00846A88(Stream, FPFXSourceLibraryFileName);
  Sub_00846A88(Stream, FTileBlocksLibMatFileName);
  Sub_00846A88(Stream, FCoverManagerFileName);
  Sub_00846A88(Stream, FBloomCollectionFileName);
  Sub_00846A88(Stream, FGUITextureLibrary.FPath);
  Sub_00846A88(Stream, GetPFXMaterialLibraryFileName);
  Sub_00846A88(Stream, FLightShaderFileName);
  Sub_00846A88(Stream, FHDRCollectionFileName);
  Sub_00846A88(Stream, FWideFontCollectionFileName);
  Sub_00846A88(Stream, FWideTable.FFileName);
  Sub_00846A88(Stream, FTrackPointLibrary.FFileName);
  Sub_00846C28(Stream, 8);
  Sub_00846A88(Stream, FLODActorAnimationGroupsRuleFileName);
  Sub_00846A88(Stream, FSoundManagerFileName);
  Sub_00846A88(Stream, FGenTerrainGlobalParamsFileName);
  Sub_00846A88(Stream, FGenTerrainLocalParamsFileName);
  Sub_00846A88(Stream, FMapCoverCollectionFileName);
  Sub_00846A88(Stream, FPatternCollectionFileName);
  Sub_00846A88(Stream, FTileSeasonLibraryFileName);
  Sub_00846A88(Stream, FLightPatternsLibraryFileName);
  Sub_00846A88(Stream, FGlobalMapSettingsFileName);
  Sub_00846A88(Stream, FDecalSetListFileName);
  Sub_00846A88(Stream, FRiverDecalManagerFileName);
  Sub_00846A88(Stream, TXLocaleTableList(FLocaleTableList).FFileName);
  Sub_00846A88(Stream, FWideTableList.FFileName);
  Sub_00846A88(Stream, GetPHDRMaterialLibraryFileName);
  Sub_00846A88(Stream, GetPHDRShaderLibFileName);
  Sub_00846A88(Stream, GetMapStateMachineFileName);
  Sub_00846A88(Stream, GetMapInitState);
  Sub_00846A88(Stream, GetMapSaveState);
  Sub_00846A88(Stream, GetMapLoadState);
  Sub_00846A88(Stream, GetMapLoadFullState);
  M := Proj(Self).FMap;
  Stream.Write(M.FStateMachineStore, 1);
  M := Proj(Self).FMap;
  Stream.Write(M.FStackStore, 1);
  M := Proj(Self).FMap;
  Stream.Write(M.FStateMachineReset, 1);
  M := Proj(Self).FMap;
  Stream.Write(M.FInfoStructStore, 1);
  M := Proj(Self).FMap;
  Stream.Write(M.FInfoStructReset, 1);
  Sub_00846A88(Stream, 'ResourceEnd');
end;

{ 0x74F350: reads the block of 0x74EE1C; only the name, the folder and the file name are used, and only when one of
  them differs (case-insensitive) from the current values. The other strings and the flags are read and dropped. }
procedure TXResource.Sub_0074F350(Stream: TStream);
var
  SName, SDir, SFile, S: String;
  I, Version: Integer;
  B: Byte;
begin
  if Stream = nil then Exit;
  if not Sub_00846C40(Stream, 'ResourceBegin') then Exit;
  SName := Sub_00846A44(Stream);
  SDir := Sub_00846A44(Stream);
  SFile := Sub_00846A44(Stream);
  for I := 4 to 59 do
    S := Sub_00846A44(Stream);
  Version := Sub_00846C08(Stream);
  if Version >= 1 then S := Sub_00846A44(Stream);
  if Version >= 2 then S := Sub_00846A44(Stream);
  if Version >= 3 then
    for I := 1 to 7 do
      S := Sub_00846A44(Stream);
  if Version >= 4 then
    for I := 1 to 2 do
      S := Sub_00846A44(Stream);
  if Version >= 5 then
    for I := 1 to 2 do
      S := Sub_00846A44(Stream);
  if Version >= 6 then S := Sub_00846A44(Stream);
  if Version >= 7 then S := Sub_00846A44(Stream);
  if Version >= 8 then
  begin
    for I := 1 to 5 do
      S := Sub_00846A44(Stream);
    for I := 1 to 5 do
      Stream.Read(B, 1);
  end;
  if (LowerCase(SDir) <> LowerCase(FDirPath)) or (LowerCase(SFile) <> LowerCase(FFileName)) or
     (LowerCase(SName) <> LowerCase(FName)) then
  begin
    FName := SName;
    SetDirPath(SDir);
    FFileName := SFile;
  end;
  Sub_00846C40(Stream, 'ResourceEnd');
end;

{ 0x74F8FC }
procedure TXResource.Sub_0074F8FC(const FileName: String);
var Stream: TStream;
begin
  if Sub_008469A4 = 0 then Exit;
  Stream := Sub_004C32FC(FileName, $FFFF, False);
  try
    Sub_0074F95C(Stream);
  finally
    Stream.Free;
  end;
end;

{ 0x74F95C: the definition document (one root node, every key as a text attribute) }
procedure TXResource.Sub_0074F95C(Stream: TStream);
var
  Doc: TOSWParserEx;
  N: TOSWParserStruct;
begin
  if Stream = nil then Exit;
  Doc := TOSWParserEx.Create;
  N := Doc.Sub_00899DBC(nil, '', '', '');
  N.Sub_008971C4('Name', FName);
  N.Sub_008971C4('ProfileName', FProfileName);
  N.Sub_008971C4('DirPath', FDirPath);
  N.Sub_008971C4('RacesFileName', FRacesFileName);
  N.Sub_008971C4('TileBlocksLibMatFileName', FTileBlocksLibMatFileName);
  N.Sub_008971C4('TileBlockLibraryFileName', FTileBlockLibraryFileName);
  N.Sub_008971C4('CliffBlockSetLibraryFileName', FCliffBlockSetLibraryFileName);
  N.Sub_008971C4('CliffBlockSetLibraryMaterialsFileName', FCliffBlockSetLibraryMaterialsFileName);
  N.Sub_008971C4('WaterLibraryFileName', FWaterLibraryFileName);
  N.Sub_008971C4('CoverManagerFileName', FCoverManagerFileName);
  N.Sub_008971C4('BloomCollectionFileName', FBloomCollectionFileName);
  N.Sub_008971C4('HDRCollectionFileName', FHDRCollectionFileName);
  N.Sub_008971C4('TerrainSetLibraryFileName', FTerrainSetlibraryFileName);
  N.Sub_008971C4('SeasonSetLibraryFileName', FSeasonSetLibraryFileName);
  N.Sub_008971C4('DecalCollectionFileName', FDecalCollectionFileName);
  N.Sub_008971C4('DecalCollectionMaterialFileName', FDecalCollectionMaterialFileName);
  N.Sub_008971C4('EnvironmentFileName', FEnvironmentFileName);
  N.Sub_008971C4('ButtonCollectionFileName', FButtonCollectionFileName);
  N.Sub_008971C4('ButtonCollectionMaterialFileName', FButtonCollectionMaterialFileName);
  N.Sub_008971C4('CursorsCollectionFileName', FCursorsFileName);
  N.Sub_008971C4('FontsCollectionFileName', FFontCollectionFileName);
  N.Sub_008971C4('WideFontCollectionFileName', FWideFontCollectionFileName);
  N.Sub_008971C4('ProgressBarCollectionFileName', FProgressBarCollectionFileName);
  N.Sub_008971C4('SoundManagerFileName', FSoundManagerFileName);
  N.Sub_008971C4('SoundLibraryCollectionFileName', FSoundLibraryCollectionFileName);
  N.Sub_008971C4('SoundLibraryAmbientName', FSoundLibraryAmbientName);
  N.Sub_008971C4('SoundLibraryVolumesName', FSoundLibraryVolumesName);
  N.Sub_008971C4('PFXCollectionFileName', FPFXCollectionFileName);
  N.Sub_008971C4('PFXSourceLibraryFileName', FPFXSourceLibraryFileName);
  N.Sub_008971C4('MaterialLibraryInterfaceCollectionFileName', FMaterialLibraryInterfaceCollectionFileName);
  N.Sub_008971C4('LODActorLibraryFileName', FLODActorLibraryFileName);
  N.Sub_008971C4('LODActorAnimationGroupsRuleFileName', FLODActorAnimationGroupsRuleFileName);
  N.Sub_008971C4('MiniMapFileName', FMiniMapFileName);
  N.Sub_008971C4('BaseControlFileName', FBaseControlFileName);
  N.Sub_008971C4('GenMapZonesFileName', FGenMapZonesFileName);
  N.Sub_008971C4('GenClimaticZonesFileName', FGenClimaticZonesFileName);
  N.Sub_008971C4('GenMapObjectsSettingsFileName', FGenMapObjectsSettingsFileName);
  N.Sub_008971C4('GenConfigFileName', FGenConfigFileName);
  N.Sub_008971C4('TileGroupsFileName', FTileGroupsFileName);
  N.Sub_008971C4('TileSubgroupsFileName', FTileSubgroupsFileName);
  N.Sub_008971C4('ObjectGroupsFileName', FObjectGroupsFileName);
  N.Sub_008971C4('ZoneTilesFileName', FZoneTilesFileName);
  N.Sub_008971C4('CastleTypesFileName', FCastleTypesFileName);
  N.Sub_008971C4('CastleVariationsFileName', FCastleVariationsFileName);
  N.Sub_008971C4('TileCollisionTagCollectionFileName', FTileCollisionTagCollectionFileName);
  N.Sub_008971C4('AngleCollisionTagCollectionFileName', FAngleCollisionTagCollectionFileName);
  N.Sub_008971C4('PatternCollectionFileName', FPatternCollectionFileName);
  N.Sub_008971C4('PatternRootDir', FPatternRootDir);
  N.Sub_008971C4('PatternRootExt', FPatternRootExt);
  N.Sub_008971C4('TileSeasonLibraryFileName', FTileSeasonLibraryFileName);
  N.Sub_008971C4('DecalSetListFileName', FDecalSetListFileName);
  N.Sub_008971C4('RiverDecalManagerFileName', FRiverDecalManagerFileName);
  N.Sub_008971C4('SelectionBrushFileName', FSelectionBrushFileName);
  N.Sub_008971C4('StretchBrushFileName', FStretchBrushFileName);
  N.Sub_008971C4('ArrowBrushFileName', FArrowBrushFileName);
  N.Sub_008971C4('CameraElasticFileName', FCameraElasticFileName);
  N.Sub_008971C4('ProgressBarLoadName', FProgressBarLoadName);
  N.Sub_008971C4('ProgressBarSaveName', FProgressBarSaveName);
  N.Sub_008971C4('BrushMaterialLibraryFileName', GetBrushMaterialLibraryFileName);
  N.Sub_008971C4('UserStateMachineFileName', GetUserStateMachineFileName);
  N.Sub_008971C4('LocaleTableFileName', FLocaleTable.FFileName);
  N.Sub_008971C4('WideTableFileName', FWideTable.FFileName);
  N.Sub_008971C4('DMScriptGlobalFileName', FDMScriptGlobalFileName);
  N.Sub_008971C4('AnimationsLibraryFileName', TXAnimationsLibrary(FAnimationsLibrary).FFileName);
  N.Sub_008971C4('TrackPointLibraryFileName', FTrackPointLibrary.FFileName);
  N.Sub_008971C4('GenTerrainGlobalParamsFileName', FGenTerrainGlobalParamsFileName);
  N.Sub_008971C4('GenTerrainLocalParamsFileName', FGenTerrainLocalParamsFileName);
  N.Sub_008971C4('MapCoverCollectionFileName', FMapCoverCollectionFileName);
  N.Sub_008971C4('GUITextureLibraryFileName', FGUITextureLibrary.FPath);
  N.Sub_008971C4('PFXMaterialLibraryFileName', GetPFXMaterialLibraryFileName);
  N.Sub_008971C4('LightShaderFileName', FLightShaderFileName);
  N.Sub_008971C4('PreviewVideoLibraryFileName', FPreviewVideoLibraryFileName);
  N.Sub_008971C4('LightPatternsLibraryFileName', FLightPatternsLibraryFileName);
  N.Sub_008971C4('GlobalMapSettingsFileName', FGlobalMapSettingsFileName);
  N.Sub_008971C4('LocaleTableListFileName', TXLocaleTableList(FLocaleTableList).FFileName);
  N.Sub_008971C4('WideTableListFileName', FWideTableList.FFileName);
  N.Sub_008971C4('PHDRMaterialLibraryFileName', GetPHDRMaterialLibraryFileName);
  N.Sub_008971C4('PHDRShaderLibFileName', GetPHDRShaderLibFileName);
  N.Sub_008971C4('MapStateMachineFileName', GetMapStateMachineFileName);
  N.Sub_008971C4('MapInitState', GetMapInitState);
  N.Sub_008971C4('MapSaveState', GetMapSaveState);
  N.Sub_008971C4('MapLoadState', GetMapLoadState);
  N.Sub_008971C4('MapLoadFullState', GetMapLoadFullState);
  N.Sub_00896E90('MapStateMachineStore', GetMapStateMachineStore);
  N.Sub_00896E90('MapStackStore', GetMapStackStore);
  N.Sub_00896E90('MapStateMachineReset', GetMapStateMachineReset);
  N.Sub_00896E90('MapInfoStructStore', GetMapInfoStructStore);
  N.Sub_00896E90('MapInfoStructReset', GetMapInfoStructReset);
  N.Sub_008971C4('OnLoadScriptFileName', FOnLoadScriptFileName);
  N.Sub_008971C4('HelloScreenLocale', FHelloScreenLocale);
  N.Sub_008971C4('DisplayMode', G008F5E90[Ord(FDisplayMode)]);
  Doc.Sub_00899ADC(Stream);
  Doc.Free;
end;

{ 0x750C1C: the stream is handed to 0x750C70 with FreeStream = True; it is not freed here (as in the game) }
procedure TXResource.Sub_00750C1C(const FileName: String);
var Stream: TStream;
begin
  if not Sub_004C3618(FileName) then Exit;
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_00750C70(Stream, True);
  finally
  end;
end;

{ 0x750C70: reads the definition document; the start script runs first with the root node published in
  XDScriptMisc.G00904464, then every key is read (defaults = current values) and every library is loaded. }
procedure TXResource.Sub_00750C70(Stream: TStream; FreeStream: Boolean);
var
  Doc: TOSWParserEx;
  N: TOSWParserStruct;
  M: TXMap;
  MG: TXMapGenerator;
  I: Integer;
begin
  if Stream = nil then Exit;
  Doc := TOSWParserEx.Create;
  if Doc.Sub_0089917C(Stream) then
  begin
    if FreeStream then
      Stream.Free;
    N := Doc.Sub_008990A4(0);
    if N <> nil then
    begin
      FOnLoadScriptFileName := N.Sub_00896BAC('OnLoadScriptFileName', FOnLoadScriptFileName);
      XDScriptMisc.G00904464 := N;
      XDMScript.Sub_00705944.Sub_0070ACA0(FOnLoadScriptFileName);
      XDScriptMisc.G00904464 := nil;
      FName := N.Sub_00896BAC('Name', FName);
      FProfileName := N.Sub_00896BAC('ProfileName', FProfileName);
      FDirPath := N.Sub_00896BAC('DirPath', FDirPath);
      FRacesFileName := N.Sub_00896BAC('RacesFileName', FRacesFileName);
      FTileBlocksLibMatFileName := N.Sub_00896BAC('TileBlocksLibMatFileName', FTileBlocksLibMatFileName);
      FTileBlockLibraryFileName := N.Sub_00896BAC('TileBlockLibraryFileName', FTileBlockLibraryFileName);
      FCliffBlockSetLibraryFileName := N.Sub_00896BAC('CliffBlockSetLibraryFileName', FCliffBlockSetLibraryFileName);
      FCliffBlockSetLibraryMaterialsFileName := N.Sub_00896BAC('CliffBlockSetLibraryMaterialsFileName', FCliffBlockSetLibraryMaterialsFileName);
      FWaterLibraryFileName := N.Sub_00896BAC('WaterLibraryFileName', FWaterLibraryFileName);
      FCoverManagerFileName := N.Sub_00896BAC('CoverManagerFileName', FCoverManagerFileName);
      FBloomCollectionFileName := N.Sub_00896BAC('BloomCollectionFileName', FBloomCollectionFileName);
      FHDRCollectionFileName := N.Sub_00896BAC('HDRCollectionFileName', FHDRCollectionFileName);
      FTerrainSetlibraryFileName := N.Sub_00896BAC('TerrainSetLibraryFileName', FTerrainSetlibraryFileName);
      FSeasonSetLibraryFileName := N.Sub_00896BAC('SeasonSetLibraryFileName', FSeasonSetLibraryFileName);
      FDecalCollectionFileName := N.Sub_00896BAC('DecalCollectionFileName', FDecalCollectionFileName);
      FDecalCollectionMaterialFileName := N.Sub_00896BAC('DecalCollectionMaterialFileName', FDecalCollectionMaterialFileName);
      FEnvironmentFileName := N.Sub_00896BAC('EnvironmentFileName', FEnvironmentFileName);
      FButtonCollectionFileName := N.Sub_00896BAC('ButtonCollectionFileName', FButtonCollectionFileName);
      FButtonCollectionMaterialFileName := N.Sub_00896BAC('ButtonCollectionMaterialFileName', FButtonCollectionMaterialFileName);
      FCursorsFileName := N.Sub_00896BAC('CursorsCollectionFileName', FCursorsFileName);
      FFontCollectionFileName := N.Sub_00896BAC('FontsCollectionFileName', FFontCollectionFileName);
      FWideFontCollectionFileName := N.Sub_00896BAC('WideFontCollectionFileName', FWideFontCollectionFileName);
      FProgressBarCollectionFileName := N.Sub_00896BAC('ProgressBarCollectionFileName', FProgressBarCollectionFileName);
      FSoundManagerFileName := N.Sub_00896BAC('SoundManagerFileName', FSoundManagerFileName);
      FSoundLibraryCollectionFileName := N.Sub_00896BAC('SoundLibraryCollectionFileName', FSoundLibraryCollectionFileName);
      FSoundLibraryAmbientName := N.Sub_00896BAC('SoundLibraryAmbientName', FSoundLibraryAmbientName);
      FSoundLibraryVolumesName := N.Sub_00896BAC('SoundLibraryVolumesName', FSoundLibraryVolumesName);
      FPFXCollectionFileName := N.Sub_00896BAC('PFXCollectionFileName', FPFXCollectionFileName);
      FPFXSourceLibraryFileName := N.Sub_00896BAC('PFXSourceLibraryFileName', FPFXSourceLibraryFileName);
      FMaterialLibraryInterfaceCollectionFileName := N.Sub_00896BAC('MaterialLibraryInterfaceCollectionFileName', FMaterialLibraryInterfaceCollectionFileName);
      FLODActorLibraryFileName := N.Sub_00896BAC('LODActorLibraryFileName', FLODActorLibraryFileName);
      FLODActorAnimationGroupsRuleFileName := N.Sub_00896BAC('LODActorAnimationGroupsRuleFileName', FLODActorAnimationGroupsRuleFileName);
      FMiniMapFileName := N.Sub_00896BAC('MiniMapFileName', FMiniMapFileName);
      FBaseControlFileName := N.Sub_00896BAC('BaseControlFileName', FBaseControlFileName);
      { the six generator keys are read twice (as in the game) }
      for I := 1 to 2 do
      begin
        FGenMapZonesFileName := N.Sub_00896BAC('GenMapZonesFileName', FGenMapZonesFileName);
        FGenClimaticZonesFileName := N.Sub_00896BAC('GenClimaticZonesFileName', FGenClimaticZonesFileName);
        FGenMapObjectsSettingsFileName := N.Sub_00896BAC('GenMapObjectsSettingsFileName', FGenMapObjectsSettingsFileName);
        FGenConfigFileName := N.Sub_00896BAC('GenConfigFileName', FGenConfigFileName);
        FTileGroupsFileName := N.Sub_00896BAC('TileGroupsFileName', FTileGroupsFileName);
        FTileSubgroupsFileName := N.Sub_00896BAC('TileSubgroupsFileName', FTileSubgroupsFileName);
      end;
      FObjectGroupsFileName := N.Sub_00896BAC('ObjectGroupsFileName', FObjectGroupsFileName);
      FZoneTilesFileName := N.Sub_00896BAC('ZoneTilesFileName', FZoneTilesFileName);
      FGenTerrainGlobalParamsFileName := N.Sub_00896BAC('GenTerrainGlobalParamsFileName', FGenTerrainGlobalParamsFileName);
      FGenTerrainLocalParamsFileName := N.Sub_00896BAC('GenTerrainLocalParamsFileName', FGenTerrainLocalParamsFileName);
      FMapCoverCollectionFileName := N.Sub_00896BAC('MapCoverCollectionFileName', FMapCoverCollectionFileName);
      if Trim(FGenTerrainGlobalParamsFileName) = '' then
        FGenTerrainGlobalParamsFileName := '.\data\generator\globalparams.cfg';
      if Trim(FGenTerrainLocalParamsFileName) = '' then
        FGenTerrainLocalParamsFileName := '.\data\generator\localparams.cfg';
      if Trim(FMapCoverCollectionFileName) = '' then
        FMapCoverCollectionFileName := '.\data\generator\mapcover.cfg';
      FCastleTypesFileName := N.Sub_00896BAC('CastleTypesFileName', FCastleTypesFileName);
      FCastleVariationsFileName := N.Sub_00896BAC('CastleVariationsFileName', FCastleVariationsFileName);
      FTileCollisionTagCollectionFileName := N.Sub_00896BAC('TileCollisionTagCollectionFileName', FTileCollisionTagCollectionFileName);
      FAngleCollisionTagCollectionFileName := N.Sub_00896BAC('AngleCollisionTagCollectionFileName', FAngleCollisionTagCollectionFileName);
      FPatternCollectionFileName := N.Sub_00896BAC('PatternCollectionFileName', FPatternCollectionFileName);
      FPatternRootDir := N.Sub_00896BAC('PatternRootDir', PatternDirectory);
      FPatternRootExt := N.Sub_00896BAC('PatternRootExt', PatternFileExt);
      FTileSeasonLibraryFileName := N.Sub_00896BAC('TileSeasonLibraryFileName', FTileSeasonLibraryFileName);
      FDecalSetListFileName := N.Sub_00896BAC('DecalSetListFileName', FDecalSetListFileName);
      FRiverDecalManagerFileName := N.Sub_00896BAC('RiverDecalManagerFileName', FRiverDecalManagerFileName);
      if Trim(FPatternCollectionFileName) = '' then
        FPatternCollectionFileName := '.\data\pattern\pattern.cfg';
      if Trim(FPatternRootDir) = '' then
        FPatternRootDir := '.\data\pattern\';
      if Trim(FPatternRootExt) = '' then
        FPatternRootExt := '.pattern';
      if Trim(FTileSeasonLibraryFileName) = '' then
        FTileSeasonLibraryFileName := '.\data\tileseason\tileseason.cfg';
      FPreviewVideoLibraryFileName := N.Sub_00896BAC('PreviewVideoLibraryFileName', FPreviewVideoLibraryFileName);
      SetBrushMaterialLibraryFileName(N.Sub_00896BAC('BrushMaterialLibraryFileName', GetBrushMaterialLibraryFileName));
      SetPFXMaterialLibraryFileName(N.Sub_00896BAC('PFXMaterialLibraryFileName', GetPFXMaterialLibraryFileName));
      SetSelectionBrushFileName(N.Sub_00896BAC('SelectionBrushFileName', FSelectionBrushFileName));
      SetStretchBrushFileName(N.Sub_00896BAC('StretchBrushFileName', FStretchBrushFileName));
      SetArrowBrushFileName(N.Sub_00896BAC('ArrowBrushFileName', FArrowBrushFileName));
      SetCameraElasticFileName(N.Sub_00896BAC('CameraElasticFileName', FCameraElasticFileName));
      FProgressBarLoadName := N.Sub_00896BAC('ProgressBarLoadName', FProgressBarLoadName);
      FProgressBarSaveName := N.Sub_00896BAC('ProgressBarSaveName', FProgressBarSaveName);
      SetUserStateMachineFileName(N.Sub_00896BAC('UserStateMachineFileName', GetUserStateMachineFileName));
      SetLocaleTableFileName(N.Sub_00896BAC('LocaleTableFileName', FLocaleTable.FFileName));
      SetWideTableFileName(N.Sub_00896BAC('WideTableFileName', FWideTable.FFileName));
      FDMScriptGlobalFileName := N.Sub_00896BAC('DMScriptGlobalFileName', FDMScriptGlobalFileName);
      FTrackPointLibrary.Sub_0087278C(N.Sub_00896BAC('TrackPointLibraryFileName', ''));
      TXAnimationsLibrary(FAnimationsLibrary).Sub_008700B8(N.Sub_00896BAC('AnimationsLibraryFileName', ''));
      SetLightShaderFileName(N.Sub_00896BAC('LightShaderFileName', ''));
      FLightPatternsLibraryFileName := N.Sub_00896BAC('LightPatternsLibraryFileName', FLightPatternsLibraryFileName);
      FGlobalMapSettingsFileName := N.Sub_00896BAC('GlobalMapSettingsFileName', FGlobalMapSettingsFileName);
      SetLocaleTableListFileName(N.Sub_00896BAC('LocaleTableListFileName', TXLocaleTableList(FLocaleTableList).FFileName));
      SetWideTableListFileName(N.Sub_00896BAC('WideTableListFileName', FWideTableList.FFileName));
      SetPHDRMaterialLibraryFileName(N.Sub_00896BAC('PHDRMaterialLibraryFileName', GetPHDRMaterialLibraryFileName));
      SetPHDRShaderLibFileName(N.Sub_00896BAC('PHDRShaderLibFileName', GetPHDRShaderLibFileName));
      FObjectGroupsFileName := N.Sub_00896BAC('ObjectGroupsFileName', FObjectGroupsFileName);
      SetMapStateMachineFileName(N.Sub_00896BAC('MapStateMachineFileName', GetMapStateMachineFileName));
      SetMapInitState(N.Sub_00896BAC('MapInitState', GetMapInitState));
      SetMapSaveState(N.Sub_00896BAC('MapSaveState', GetMapSaveState));
      SetMapLoadState(N.Sub_00896BAC('MapLoadState', GetMapLoadState));
      SetMapLoadFullState(N.Sub_00896BAC('MapLoadFullState', GetMapLoadFullState));
      SetMapStateMachineStore(N.Sub_008967B4('MapStateMachineStore', GetMapStateMachineStore));
      SetMapStackStore(N.Sub_008967B4('MapStackStore', GetMapStackStore));
      SetMapStateMachineReset(N.Sub_008967B4('MapStateMachineReset', GetMapStateMachineReset));
      SetMapInfoStructStore(N.Sub_008967B4('MapInfoStructStore', GetMapInfoStructStore));
      SetMapInfoStructReset(N.Sub_008967B4('MapInfoStructReset', GetMapInfoStructReset));
      FHelloScreenLocale := N.Sub_00896BAC('HelloScreenLocale', FHelloScreenLocale);
      FDisplayMode := TXDisplayMode(Sub_00895358(G008F5E90, N.Sub_00896BAC('DisplayMode', ''), 0));

      { load the libraries }
      FTileBlockLibrary.FTileBlocksLibMatFileName := FDirPath + FTileBlocksLibMatFileName;
      FTileBlockLibrary.Sub_00544950(FDirPath + FTileBlockLibraryFileName, False);
      FCliffBlockSetLibrary.Sub_0085121C(FDirPath + FCliffBlockSetLibraryMaterialsFileName);
      FCliffBlockSetLibrary.Sub_00851184(FDirPath + FCliffBlockSetLibraryFileName);
      if GetMap <> nil then
        GetMap.FWaterManager.Sub_00851FEC(FDirPath + FWaterLibraryFileName);
      if GetMap <> nil then
        GetMap.FCoverManager.Sub_005766A0(FDirPath + FCoverManagerFileName);
      if GetMap <> nil then
        GetMap.FPHDRCollection.Sub_005D6200(FDirPath + FBloomCollectionFileName);
      FTerrainSetlibrary.SetCliffBlockSetLibrary(FCliffBlockSetLibrary);
      FTerrainSetlibrary.SetTileBlockLibrary(FTileBlockLibrary);
      FTerrainSetlibrary.Sub_0082E948(FDirPath + FTerrainSetlibraryFileName);
      FSeasonSetLibrary.SetTerrainSetLibrary(FTerrainSetlibrary);
      FSeasonSetLibrary.Sub_0057734C(FDirPath + FSeasonSetLibraryFileName);
      if GetMap <> nil then
        GetMap.SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
      FRaces.Sub_00572F30(FDirPath + FRacesFileName);
      FDecalCollection.FMaterialLibraryInterface.Sub_00870B7C(FDirPath + FDecalCollectionMaterialFileName);
      FDecalCollection.Sub_0080C09C(FDirPath + FDecalCollectionFileName);
      if GetTerrain <> nil then
        FDecalCollection.FHeightField := GetTerrain.FCC;
      if GetDecalManager <> nil then
        GetDecalManager.SetDecalCollection(FDecalCollection);
      GetEnvironment.Sub_0059E068(FDirPath + FEnvironmentFileName);
      FGUITextureLibrary.Sub_004F26DC(N.Sub_00896BAC('GUITextureLibraryFileName', ''));
      FButtonCollection.Sub_0057E910(FDirPath + FButtonCollectionFileName);
      FButtonCollection.FMaterialLibrary.Sub_00870B7C(FDirPath + FButtonCollectionMaterialFileName);
      FCursorsCollection.Sub_005A6994(FDirPath + FCursorsFileName);
      FFontCollection.Sub_005A4874(FDirPath + FFontCollectionFileName);
      TXWideFontCollection(FWideFontCollection).Sub_005A56C0(FDirPath + FWideFontCollectionFileName);
      TXProgressBarCollection(FProgressBarCollection).Sub_005DCB14(FDirPath + FProgressBarCollectionFileName);
      if GetMap <> nil then
      begin
        I := TXProgressBarCollection(FProgressBarCollection).Sub_005DCC24(FProgressBarLoadName);
        GetMap.FField0430 := I;
        I := TXProgressBarCollection(FProgressBarCollection).Sub_005DCC24(FProgressBarSaveName);
        GetMap.FField0742 := I;
      end;
      Proj(Self).FSoundManager.Sub_00835544(FSoundManagerFileName);
      FSoundLibraryCollection.Sub_008620C0(FDirPath + FSoundLibraryCollectionFileName);
      SetSoundLibraryAmbientName(FSoundLibraryAmbientName);
      SetSoundLibraryVolumesName(FSoundLibraryVolumesName);
      FPFXCollection.Sub_00760CE4(FDirPath + FPFXCollectionFileName);
      TXPFXSourceLibrary(FPFXSourceLibrary).Sub_00761C34(FDirPath + FPFXSourceLibraryFileName);
      FMaterialLibraryInterfaceCollection.Sub_00871690(FDirPath + FMaterialLibraryInterfaceCollectionFileName);
      FLODActorLibrary.Sub_005683A8(FDirPath + FLODActorAnimationGroupsRuleFileName);
      FLODActorLibrary.Sub_005680B0(FDirPath + FLODActorLibraryFileName);
      FLODActorLibrary.Sub_005684E4;
      FMiniMap.Sub_00775974(FDirPath + FMiniMapFileName);
      TXBaseControl(FBaseControl).Sub_0076EBE8(FDirPath + FBaseControlFileName);
      TXTileCollisionTagCollection(FTileCollisionTagCollection).Sub_005DD380(FDirPath + FTileCollisionTagCollectionFileName);
      TXAngleCollisionTagCollection(FAngleCollisionTagCollection).Sub_005DD5FC(FDirPath + FAngleCollisionTagCollectionFileName);
      FPatternCollection.FRootDir := FPatternRootDir;
      FPatternCollection.FRootExt := FPatternRootExt;
      FPatternCollection.Sub_0075D1D0(FDirPath + FPatternCollectionFileName);
      FTileSeasonLibrary.Sub_005DF6D0(FDirPath + FTileSeasonLibraryFileName);
      GetDecalSetManager.FDecalSetList.Sub_00806DC0(FDirPath + FDecalSetListFileName);
      GetDecalSetManager.FRiverDecalSetList.Sub_00807980(FDirPath + FRiverDecalManagerFileName);
      Proj(Self).FWallConstructor.FCastleTypes.Sub_0074A5C0(FDirPath + FCastleTypesFileName);
      Proj(Self).FWallConstructor.FCastleTypes.Sub_0074ABB4(FDirPath + FCastleVariationsFileName);
      MG := Proj(Self).FMapGen;
      MG.FGlobalParams.Sub_0071CDFC(FDirPath + FGenTerrainGlobalParamsFileName);
      MG := Proj(Self).FMapGen;
      MG.FLocalParams.Sub_0072F958(FDirPath + FGenTerrainLocalParamsFileName);
      MG := Proj(Self).FMapGen;
      MG.FMapCoverCollection.Sub_00731854(FDirPath + FMapCoverCollectionFileName);
      FLightPatternsLibrary.Sub_007E9E5C(FDirPath + FLightPatternsLibraryFileName);
      Proj(Self).FGlobalMapGen.Sub_0071A6CC(FDirPath + FGlobalMapSettingsFileName);
      TOSWBaseGuiTextControl(GetRenderTree.FPerfView).Sub_0086BF38(FFontCollection.Sub_005A4860(0).FFont);
      TOSWBaseGuiTextControl(GetRenderTree.FPerfViewRender).Sub_0086BF38(FFontCollection.Sub_005A4860(0).FFont);
      TOSWBaseGuiTextControl(GetRenderTree.FPerfViewProgress).Sub_0086BF38(FFontCollection.Sub_005A4860(0).FFont);
      TXWideFontCollection(FWideFontCollection).FMinCharCode := FWideTable.FMinCharCode;
      TXWideFontCollection(FWideFontCollection).FMaxCharCode := FWideTable.FMaxCharCode;
    end;
  end;
  Doc.Free;
end;

{ 0x753160: with TilesOnly only the tile library is reloaded (0x544924), else the tile, cliff, terrain and season
  libraries are reloaded from their files; exceptions are swallowed. }
procedure TXResource.Sub_00753160(TilesOnly: Boolean);
begin
  try
    if TilesOnly then
      FTileBlockLibrary.Sub_00544924
    else
    begin
      FTileBlockLibrary.FTileBlocksLibMatFileName := FDirPath + FTileBlocksLibMatFileName;
      FTileBlockLibrary.Sub_00544950(FDirPath + FTileBlockLibraryFileName, False);
      FCliffBlockSetLibrary.Sub_0085121C(FDirPath + FCliffBlockSetLibraryMaterialsFileName);
      FCliffBlockSetLibrary.Sub_00851184(FDirPath + FCliffBlockSetLibraryFileName);
      FTerrainSetlibrary.SetCliffBlockSetLibrary(FCliffBlockSetLibrary);
      FTerrainSetlibrary.SetTileBlockLibrary(FTileBlockLibrary);
      FTerrainSetlibrary.Sub_0082E948(FDirPath + FTerrainSetlibraryFileName);
      FSeasonSetLibrary.SetTerrainSetLibrary(FTerrainSetlibrary);
      FSeasonSetLibrary.Sub_0057734C(FDirPath + FSeasonSetLibraryFileName);
      if GetMap <> nil then
        GetMap.SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
    end;
  except
  end;
end;

{ 0x7532AC }
procedure TXResource.Sub_007532AC;
begin
  FCliffBlockSetLibrary.Sub_008509C4;
  FCliffBlockSetLibrary.Sub_008511E0;
  FCliffBlockSetLibrary.Sub_008511D4;
  FTileBlockLibrary.Sub_0054446C;
  FTileBlockLibrary.Sub_005443FC;
  if GetMap <> nil then
  begin
    GetMap.FWaterManager.Collection.Sub_008534CC;
    GetMap.FWaterManager.Collection.FField08.FMaterials.Clear;
    GetMap.FWaterManager.Sub_0085208C;
  end;
  if GetMap <> nil then
  begin
    GetMap.FCoverManager.Meshes.Sub_00575C2C;
    GetMap.FCoverManager.Materials.FMaterials.Clear;
    GetMap.FCoverManager.Covers.Sub_00576258;
  end;
  FTerrainSetlibrary.SetCliffBlockSetLibrary(FCliffBlockSetLibrary);
  FTerrainSetlibrary.SetTileBlockLibrary(FTileBlockLibrary);
  FTerrainSetlibrary.Sub_0082E540;
  FSeasonSetLibrary.Clear;
  FSeasonSetLibrary.SetTerrainSetLibrary(FTerrainSetlibrary);
  if GetMap <> nil then
    GetMap.SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
  FRaces.Sub_00572ED8;
  FDecalCollection.Clear;
  FDecalCollection.FMaterialLibraryInterface.Sub_00870AF4;
  if GetTerrain <> nil then
    FDecalCollection.FHeightField := GetTerrain.FCC;
  if GetEnvironment <> nil then
    GetEnvironment.Sub_0059DF54;
  FButtonCollection.Clear;
  FButtonCollection.FMaterialLibrary.Sub_00870AF4;
  FCursorsCollection.Clear;
  FFontCollection.Clear;
  FWideFontCollection.Clear;
  FProgressBarCollection.Clear;
  FSoundLibraryCollection.Clear;
  FPFXCollection.Clear;
  FPFXSourceLibrary.Clear;
  FLODActorLibrary.Sub_005682C0;
  FLODActorLibrary.Clear;
  FMaterialLibraryInterfaceCollection.Sub_0087181C;
  FMaterialLibraryInterfaceCollection.Clear;
  FPatternCollection.Sub_0075D1A0;
  FTileSeasonLibrary.Sub_005DF6A0;
  FTileCollisionTagCollection.Clear;
  FAngleCollisionTagCollection.Clear;
  FBrushMaterialLibrary.Sub_00870AF4;
  FLightPatternsLibrary.Clear;
  FName := '';
  FFileName := '';
  FDirPath := '';
  FRacesFileName := '';
  SetTileBlocksLibMatFileName('');
  FTileBlockLibraryFileName := '';
  FCliffBlockSetLibraryFileName := '';
  FCliffBlockSetLibraryMaterialsFileName := '';
  FWaterLibraryFileName := '';
  FCoverManagerFileName := '';
  FBloomCollectionFileName := '';
  FHDRCollectionFileName := '';
  FTerrainSetlibraryFileName := '';
  FSeasonSetLibraryFileName := '';
  FDecalCollectionFileName := '';
  FEnvironmentFileName := '';
  FButtonCollectionFileName := '';
  FCursorsFileName := '';
  FFontCollectionFileName := '';
  FWideFontCollectionFileName := '';
  FProgressBarCollectionFileName := '';
  FButtonCollectionMaterialFileName := '';
  FSoundManagerFileName := '';
  FSoundLibraryCollectionFileName := '';
  SetSoundLibraryAmbientName('');
  SetSoundLibraryVolumesName('');
  FPFXCollectionFileName := '';
  FPFXSourceLibraryFileName := '';
  FMaterialLibraryInterfaceCollectionFileName := '';
  FLODActorLibraryFileName := '';
  FLODActorAnimationGroupsRuleFileName := '';
  FMiniMapFileName := '';
  FBaseControlFileName := '';
  FGenMapZonesFileName := '';
  FGenClimaticZonesFileName := '';
  FGenMapObjectsSettingsFileName := '';
  FGenConfigFileName := '';
  FTileGroupsFileName := '';
  FTileSubgroupsFileName := '';
  FObjectGroupsFileName := '';
  FTileCollisionTagCollectionFileName := '';
  FAngleCollisionTagCollectionFileName := '';
  FSelectionBrushFileName := '';
  FStretchBrushFileName := '';
  FArrowBrushFileName := '';
  FCameraElasticFileName := '';
  FProgressBarLoadName := '';
  FProgressBarSaveName := '';
  FLocaleTable.FFileName := '';
  FWideTable.FFileName := '';
  TXLocaleTableList(FLocaleTableList).FFileName := '';
  FWideTableList.FFileName := '';
  FLightShaderFileName := '';
  TXAnimationsLibrary(FAnimationsLibrary).Sub_00870054;
  TXAnimationsLibrary(FAnimationsLibrary).FFileName := '';
  FTrackPointLibrary.Sub_008726C0;
  FTrackPointLibrary.FFileName := '';
  FGUITextureLibrary.Clear;
  FPFXMaterialLibrary.Sub_00870AF4;
  FDMScriptGlobalFileName := '';
  FGenTerrainGlobalParamsFileName := '';
  FGenTerrainLocalParamsFileName := '';
  FMapCoverCollectionFileName := '';
  FPatternCollectionFileName := '';
  FPatternRootDir := '';
  FPatternRootExt := '';
  FTileSeasonLibraryFileName := '';
  FDecalSetListFileName := '';
  FRiverDecalManagerFileName := '';
  FLightPatternsLibraryFileName := '';
  FGlobalMapSettingsFileName := '';
  FOnLoadScriptFileName := '';
  FHelloScreenLocale := '';
  FDisplayMode := TXDisplayMode(0);
  FLocaleTable.Sub_005DDA50;
  FWideTable.Sub_005DED10;
  TXLocaleTableList(FLocaleTableList).Sub_005DE0C4;
  FWideTableList.Sub_005DEF4C;
end;

{ 0x7537F8 }
procedure TXResource.SetDirPath(const Value: String);
begin
  FDirPath := Value;
end;

{ 0x75380C }
function TXResource.GetMap: TXMap;
begin
  Result := Proj(Self).FMap;
end;

{ 0x753814 }
function TXResource.GetRender: TXRender;
begin
  Result := Proj(Self).GetRender;
end;

{ 0x753820 }
function TXResource.GetRenderTree: TXRenderTree;
begin
  Result := Proj(Self).GetRenderTree;
end;

{ 0x75382C }
function TXResource.GetTerrain: TXTerrain;
begin
  Result := Proj(Self).GetTerrain;
end;

{ 0x753838 }
function TXResource.GetDecalManager: TXDecalManager;
begin
  Result := Proj(Self).GetDecalManager;
end;

{ 0x753844 }
function TXResource.GetSceneCliffCollection: TObject;
begin
  Result := GetRenderTree.FSceneCliffCollection;
end;

{ 0x753858 }
function TXResource.GetSceneObjectCollection: TObject;
begin
  Result := GetRenderTree.FSceneObjectCollection;
end;

{ 0x75386C }
function TXResource.GetEnvironment: TXEnvironment;
begin
  Result := TXEnvironment(GetRenderTree.FEnvironment);
end;

{ 0x753880 }
function TXResource.GetScene: TOSWScene;
begin
  Result := GetRender.FScene;
end;

{ 0x753890 }
procedure TXResource.SetCursorsFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FCursorsCollection.Sub_005A6994(FDirPath + Value);
  FCursorsFileName := Value;
end;

{ 0x753914 }
procedure TXResource.SetFontCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FFontCollection.Sub_005A4874(FDirPath + Value);
  FFontCollectionFileName := Value;
end;

{ 0x753998 }
procedure TXResource.SetWideFontCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  TXWideFontCollection(FWideFontCollection).Sub_005A56C0(FDirPath + Value);
  FWideFontCollectionFileName := Value;
end;

{ 0x753A1C }
function TXResource.GetCursorLayer: TObject;
begin
  if FProject <> nil then
    Result := Proj(Self).GetCursorLayer
  else
    Result := nil;
end;

{ 0x753A30 }
procedure TXResource.SetProgressBarCollectionFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  TXProgressBarCollection(FProgressBarCollection).Sub_005DCB14(FDirPath + Value);
  FProgressBarCollectionFileName := Value;
end;

{ 0x753AB4 }
procedure TXResource.SetSelectionBrushFileName(const Value: String);
begin
  TXSelectionBrush(GetRenderTree.FSelectionBrush).Sub_0051186C(Value);
  FSelectionBrushFileName := Value;
end;

{ 0x753AE0 }
procedure TXResource.SetArrowBrushFileName(const Value: String);
begin
  FArrowBrushFileName := Value;
  TXArrowBrush(GetRenderTree.FArrowBrush).Sub_0059B23C(Value);
end;

{ 0x753B0C: the second argument of 0x7994DC is not set by the caller (ECX left over), 0 here }
procedure TXResource.SetStretchBrushFileName(const Value: String);
begin
  FStretchBrushFileName := Value;
  GetRenderTree.FStretchBrush.Sub_007994DC(Value, 0);
end;

{ 0x753B38 }
procedure TXResource.SetCameraElasticFileName(const Value: String);
begin
  FCameraElasticFileName := Value;
  if Proj(Self).GetCamera <> nil then
    Proj(Self).GetCamera.Sub_007AEA0C(Value);
end;

{ 0x753B6C }
function TXResource.GetBrushMaterialLibraryFileName: String;
begin
  Result := FBrushMaterialLibrary.GetFileNameMaterialLibrary;
end;

{ 0x753B84 }
procedure TXResource.SetBrushMaterialLibraryFileName(const Value: String);
begin
  FBrushMaterialLibrary.SetFileNameMaterialLibrary(Value);
end;

{ 0x753B90 }
procedure TXResource.SetUserStateMachineFileName(const Value: String);
begin
  if SameText(Value, GetUserStateMachineFileName) then Exit;
  Proj(Self).FUserProfile.FStateMachine.Sub_00862854(Value);
end;

{ 0x753BF8 }
function TXResource.GetUserStateMachineFileName: String;
begin
  Result := Proj(Self).FUserProfile.FStateMachine.FFileScript;
end;

{ 0x753C18 }
procedure TXResource.SetLocaleTableListFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  TXLocaleTableList(FLocaleTableList).FFileName := Value;
  TXLocaleTableList(FLocaleTableList).Sub_005DE590(FDirPath + Value);
end;

{ 0x753CA0 }
function TXResource.GetLocaleTableListFileName: String;
begin
  Result := TXLocaleTableList(FLocaleTableList).FFileName;
end;

{ 0x753CBC }
procedure TXResource.SetLocaleTableFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FLocaleTable.FFileName := Value;
  FLocaleTable.Sub_005DDA5C(FDirPath + Value);
end;

{ 0x753D44 }
function TXResource.GetLocaleTableFileName: String;
begin
  Result := FLocaleTable.FFileName;
end;

{ 0x753D60 }
procedure TXResource.SetWideTableListFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FWideTableList.FFileName := Value;
  FWideTableList.Sub_005DF068(FDirPath + Value);
end;

{ 0x753DE8 }
function TXResource.GetWideTableListFileName: String;
begin
  Result := FWideTableList.FFileName;
end;

{ 0x753E04 }
procedure TXResource.SetWideTableFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  FWideTable.FFileName := Value;
  FWideTable.Sub_005DED1C(FDirPath + Value);
end;

{ 0x753E8C }
function TXResource.GetWideTableFileName: String;
begin
  Result := FWideTable.FFileName;
end;

{ 0x753EA8 }
procedure TXResource.SetLightShaderFileName(const Value: String);
begin
  if FProject = nil then Exit;
  FLightShaderFileName := Value;
  Proj(Self).GetRenderTree.FShadowMap.FLightShader.Sub_0085B2F0(FLightShaderFileName);
end;

{ 0x753EE4 }
function TXResource.GetPFXMaterialLibraryFileName: String;
begin
  Result := FPFXMaterialLibrary.GetFileNameMaterialLibrary;
end;

{ 0x753EFC }
procedure TXResource.SetPFXMaterialLibraryFileName(const Value: String);
begin
  FPFXMaterialLibrary.SetFileNameMaterialLibrary(Value);
end;

{ 0x753F08 }
function TXResource.GetPHDRMaterialLibraryFileName: String;
begin
  Result := Proj(Self).GetRenderTree.FPHDR.FField0997;
end;

{ 0x753F2C }
procedure TXResource.SetPHDRMaterialLibraryFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  Proj(Self).GetRenderTree.FPHDR.FMaterialLibrary.Sub_004F1A78(FDirPath + Value);
  Proj(Self).GetRenderTree.FPHDR.FField0997 := Value;
end;

{ 0x753FC8 }
function TXResource.GetPHDRShaderLibFileName: String;
begin
  Result := Proj(Self).GetRenderTree.FPHDR.FField0319;
end;

{ 0x753FEC }
procedure TXResource.SetPHDRShaderLibFileName(const Value: String);
begin
  if not Sub_004C3618(FDirPath + Value) then Exit;
  Proj(Self).GetRenderTree.FPHDR.Sub_005D3260(FDirPath + Value);
  Proj(Self).GetRenderTree.FPHDR.FField0319 := Value;
end;

{ 0x754088: destroys the GL handles of the resource materials; with UseContext the current scene context is
  activated around it when no context is current. Exceptions are swallowed. }
procedure TXResource.Sub_00754088(UseContext: Boolean);
var Ctx: TOSWContext;
begin
  try
    Ctx := nil;
    if UseContext and (GetScene <> nil) and (GetScene.FCurrentBuffer <> nil) then
    begin
      if Sub_004BFA1C = nil then
        Ctx := GetScene.FCurrentBuffer.FRenderingContext;
      if Ctx <> nil then
        Ctx.Sub_004C0464;
    end;
    FButtonCollection.FMaterialLibrary.Sub_008710C8;
    FTileBlockLibrary.Sub_00544A54;
    FDecalCollection.FMaterialLibraryInterface.Sub_008710C8;
    FMaterialLibraryInterfaceCollection.Sub_00871848;
    if GetEnvironment.GetLensFlareTextured then
      GetEnvironment.FTexturedLensFlare.Sub_00584398;
    GetEnvironment.FMoon.Sub_00584398;
    Proj(Self).FMap.FCoverManager.Materials.Sub_004F0E78;
    GetEnvironment.FSkyDome.Material.FMaterialLibrary.Sub_004F0E78;
    FLODActorLibrary.Sub_005682EC;
    FBrushMaterialLibrary.FMaterialLibrary.Sub_004F0E78;
    if UseContext and (Ctx <> nil) then
      Ctx.Sub_004C04C8;
  except
  end;
end;

end.

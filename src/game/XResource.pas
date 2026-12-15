unit XResource;

interface

uses XTypes, OSWScene, XRenderer, XCursor, XTerrain, XEnvironment, XMiniMap, XGui, XFont, XProgressBarCollection, XCollisionTags, XLocaleTable, XWideTable, XAnimation, OSWTexture, XPattern, XTileSeason, XLightPatterns, XDecalSet, XRace, XButton, XSeason, XMaterialLibraryInterface, XLODActorLibrary, XTerrainData, XTile, XCliff, XDecal, XTrackPointPreset, XParticleFX, Classes, XSoundLibrary, XWideFont;

type
  TXResource = class(TObject) // @size $1A0
  public
    procedure SetPFXCollectionFileName(const Value: AnsiString); // @addr $74D4A4
    procedure SetTileBlockLibrary(Value: TXTileBlockLibrary); // @addr $74DA1C
    procedure SetRaces(Value: TXRaces); // @addr $74DF50
    procedure SetButtonCollection(Value: TXButtonCollection); // @addr $74DC24
    procedure SetDecalCollection(Value: TXDecalCollection); // @addr $74DC18
    procedure SetLODActorLibrary(Value: TXLODActorLibrary); // @addr $74D628
    procedure SetPFXCollection(Value: TXPFXCollection); // @addr $74D498
    procedure SetSoundLibraryCollection(Value: TXSoundLibraryCollection); // @addr $74D40C
  public
    FName: AnsiString; // @offset $04
    FFileName: AnsiString; // @offset $08
    FDirPath: AnsiString; // @offset $0C
    FProfileName: AnsiString; // @offset $10
    FProject: TObject; // @offset $14
    FRaces: TXRaces; // @offset $18
    FRacesFileName: AnsiString; // @offset $1C
    FTileBlockLibrary: TXTileBlockLibrary; // @offset $20
    FTileBlocksLibMatFileName: AnsiString; // @offset $24
    FTileBlockLibraryFileName: AnsiString; // @offset $28
    FCliffBlockSetLibrary: TXCliffBlockSetLibrary; // @offset $2C
    FCliffBlockSetLibraryFileName: AnsiString; // @offset $30
    FCliffBlockSetLibraryMaterialsFileName: AnsiString; // @offset $34
    FWaterLibraryFileName: AnsiString; // @offset $38
    FCoverManagerFileName: AnsiString; // @offset $3C
    FBloomCollectionFileName: AnsiString; // @offset $40
    FHDRCollectionFileName: AnsiString; // @offset $44
    FTerrainSetlibrary: TXTerrainSetLibrary; // @offset $48
    FTerrainSetlibraryFileName: AnsiString; // @offset $4C
    FSeasonSetLibrary: TXSeasonSetLibrary; // @offset $50
    FSeasonSetLibraryFileName: AnsiString; // @offset $54
    FEnvironmentFileName: AnsiString; // @offset $58
    Decals: TXDecalCollection; // @offset $5C
    FDecalCollectionFileName: AnsiString; // @offset $60
    FDecalCollectionMaterialFileName: AnsiString; // @offset $64
    FButtonCollection: TXButtonCollection; // @offset $68
    FButtonCollectionFileName: AnsiString; // @offset $6C
    FButtonCollectionMaterialFileName: AnsiString; // @offset $70
    FSoundManagerFileName: AnsiString; // @offset $74
    FSoundLibraryCollection: TXSoundLibraryCollection; // @offset $78
    FSoundLibraryCollectionFileName: AnsiString; // @offset $7C
    FSoundLibraryAmbientName: AnsiString; // @offset $80
    FSoundLibraryVolumesName: AnsiString; // @offset $84
    FParticleFX: TXPFXCollection; // @offset $88
    FPFXCollectionFileName: AnsiString; // @offset $8C
    FPFXSourceLibrary: TXPFXSourceLibrary; // @offset $90
    FPFXSourceLibraryFileName: AnsiString; // @offset $94
    FMaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection; // @offset $98
    FMaterialLibraryInterfaceCollectionFileName: AnsiString; // @offset $9C
    FLODActorLibrary: TXLODActorLibrary; // @offset $A0
    FLODActorLibraryFileName: AnsiString; // @offset $A4
    FLODActorAnimationGroupsRuleFileName: AnsiString; // @offset $A8
    FMiniMap: TXMiniMap; // @offset $AC
    FMiniMapFileName: AnsiString; // @offset $B0
    FBaseControl: TXBaseControl; // @offset $B4
    FBaseControlFileName: AnsiString; // @offset $B8
    FGenMapZonesFileName: AnsiString; // @offset $BC
    FGenClimaticZonesFileName: AnsiString; // @offset $C0
    FGenMapObjectsSettingsFileName: AnsiString; // @offset $C4
    FGenConfigFileName: AnsiString; // @offset $C8
    FTileGroupsFileName: AnsiString; // @offset $CC
    FTileSubgroupsFileName: AnsiString; // @offset $D0
    FObjectGroupsFileName: AnsiString; // @offset $D4
    FZoneTilesFileName: AnsiString; // @offset $D8
    FGenTerrainGlobalParamsFileName: AnsiString; // @offset $DC
    FGenTerrainLocalParamsFileName: AnsiString; // @offset $E0
    FMapCoverCollectionFileName: AnsiString; // @offset $E4
    FCastleTypesFileName: AnsiString; // @offset $E8
    FCastleVariationsFileName: AnsiString; // @offset $EC
    FCursorsCollection: TXCursorsCollection; // @offset $F0
    FCursorsFileName: AnsiString; // @offset $F4
    FFontCollection: TXFontCollection; // @offset $F8
    FFontCollectionFileName: AnsiString; // @offset $FC
    FWideFontCollection: TXWideFontCollection; // @offset $100
    FWideFontCollectionFileName: AnsiString; // @offset $104
    FProgressBarCollection: TXProgressBarCollection; // @offset $108
    FProgressBarCollectionFileName: AnsiString; // @offset $10C
    FTileCollisionTagCollection: TXTileCollisionTagCollection; // @offset $110
    FTileCollisionTagCollectionFileName: AnsiString; // @offset $114
    FAngleCollisionTagCollection: TXAngleCollisionTagCollection; // @offset $118
    FAngleCollisionTagCollectionFileName: AnsiString; // @offset $11C
    FSelectionBrushFileName: AnsiString; // @offset $120
    FStretchBrushFileName: AnsiString; // @offset $124
    FArrowBrushFileName: AnsiString; // @offset $128
    FPropertieFileName: AnsiString; // @offset $12C
    FProgressBarLoadName: AnsiString; // @offset $130
    FProgressBarSaveName: AnsiString; // @offset $134
    FLocaleTable: TXLocaleTable; // @offset $138
    FLocaleTableList: TXLocaleTableList; // @offset $13C
    FWideTable: TXWideTable; // @offset $140
    FWideTableList: TXWideTableList; // @offset $144
    FDMScriptGlobalFileName: AnsiString; // @offset $148
    FLightShaderFileName: AnsiString; // @offset $14C
    FBrushMaterialLibrary: TXMaterialLibraryInterface; // @offset $150
    FAnimationsLibrary: TXAnimationsLibrary; // @offset $154
    TrackPointPresets: TXTrackPointLibrary; // @offset $158
    FGUITextureLibrary: TOSWTextureLibrary; // @offset $15C
    FPFXMaterialLibrary: TXMaterialLibraryInterface; // @offset $160
    FPreviewVideoLibraryFileName: AnsiString; // @offset $164
    FPatternCollection: TXPatternCollection; // @offset $168
    FPatternCollectionFileName: AnsiString; // @offset $16C
    FPatternRootDir: AnsiString; // @offset $170
    FPatternRootExt: AnsiString; // @offset $174
    FTileSeasonLibrary: TXTileSeasonLibrary; // @offset $178
    FTileSeasonLibraryFileName: AnsiString; // @offset $17C
    FDecalSetListFileName: AnsiString; // @offset $180
    FRiverDecalManagerFileName: AnsiString; // @offset $184
    FLightPatternsLibrary: TXLightPatterns; // @offset $188
    FLightPatternsLibraryFileName: AnsiString; // @offset $18C
    FGlobalMapSettingsFileName: AnsiString; // @offset $190
    FOnLoadScriptFileName: AnsiString; // @offset $194
    FHelloScreenLocale: AnsiString; // @offset $198
    FDisplayMode: TXDisplayMode; // @offset $19C
    procedure SetFontCollection(Value: TXFontCollection); // @unbound
    procedure SetFontCollectionFileName(const Val: AnsiString); // @addr $753914
    procedure SetCameraElasticFileName(const Sfilename: AnsiString); // @addr $753B38
    procedure SetLocaleTableListFileName(const Val: AnsiString); // @addr $753C18
    function GetLocaleTableListFileName: AnsiString; // @addr $753CA0
    procedure SetLocaleTableFileName(const Val: AnsiString); // @addr $753CBC
    function GetLocaleTableFileName: AnsiString; // @addr $753D44
    function GetBrushMaterialLibraryFileName: AnsiString; // @addr $753B6C
    function GetUserStateMachineFileName: AnsiString; // @addr $753BF8
    function GetPFXMaterialLibraryFileName: AnsiString; // @addr $753EE4
    function GetPHDRMaterialLibraryFileName: AnsiString; // @addr $753F08
    function GetPHDRShaderLibFileName: AnsiString; // @addr $753FC8
    function GetMapStateMachineFileName: AnsiString; // @addr $74E40C
    function GetMapInitState: AnsiString; // @addr $74E47C
    function GetMapSaveState: AnsiString; // @addr $74E4EC
    function GetMapLoadState: AnsiString; // @addr $74E55C
    function GetMapLoadFullState: AnsiString; // @addr $74E5CC
    function GetMapStateMachineStore: Boolean; // @addr $74E5F4
    function GetMapStackStore: Boolean; // @addr $74E60C
    function GetMapStateMachineReset: Boolean; // @addr $74E624
    function GetMapInfoStructStore: Boolean; // @addr $74E640
    function GetMapInfoStructReset: Boolean; // @addr $74E660
    procedure SetMapInitState(Value: AnsiString); // @addr $74E428
    procedure SetMapSaveState(Value: AnsiString); // @addr $74E498
    procedure SetMapLoadState(Value: AnsiString); // @addr $74E508
    procedure SetMapLoadFullState(Value: AnsiString); // @addr $74E578
    procedure SetMapStateMachineStore(Value: Boolean); // @addr $74E5E8
    procedure SetMapStackStore(Value: Boolean); // @addr $74E600
    procedure SetMapStateMachineReset(Value: Boolean); // @addr $74E618
    procedure SetMapInfoStructStore(Value: Boolean); // @addr $74E630
    procedure SetMapInfoStructReset(Value: Boolean); // @addr $74E650
    procedure SetRacesFileName(const Value: AnsiString); // @addr $74DF5C
    procedure SetDecalCollectionFileName(const Value: AnsiString); // @addr $74D7A8
    procedure SetDecalCollectionMaterialFileName(const Value: AnsiString); // @addr $74D828
    procedure SetButtonCollectionFileName(const Value: AnsiString); // @addr $74D888
    procedure SetTileBlocksLibMatFileName(const Value: AnsiString); // @addr $74DA28
    procedure SetTileBlockLibraryFileName(const Value: AnsiString); // @addr $74DA88
    procedure SetCliffBlockSetLibraryFileName(const Value: AnsiString); // @addr $74DB18
    procedure SetCliffBlockSetLibraryMaterialsFileName(const Value: AnsiString); // @addr $74DB98
    procedure SetCoverManagerFileName(const Value: AnsiString); // @addr $74DCC4
    procedure SetTerrainSetlibraryFileName(const Value: AnsiString); // @addr $74DDFC
    procedure SetSoundLibraryCollectionFileName(const Value: AnsiString); // @addr $74D418
    procedure SetPFXSourceLibraryFileName(const Value: AnsiString); // @addr $74D534
    procedure SetMaterialLibraryInterfaceCollectionFileName(const Value: AnsiString); // @addr $74D5C4
    procedure SetLODActorLibraryFileName(const Value: AnsiString); // @addr $74D634
    procedure SetMiniMapFileName(const Value: AnsiString); // @addr $74D698
    procedure SetBaseControlFileName(const Value: AnsiString); // @addr $74D71C
    procedure SetCursorsCollection(Value: TXCursorsCollection); // @unbound
    procedure SetCursorsCollectionFileName(const Value: AnsiString); // @addr $753890
    procedure SetWideFontCollection(Value: TXWideFontCollection); // @unbound
    procedure SetWideFontCollectionFileName(const Value: AnsiString); // @addr $753998
    procedure SetProgressBarCollectionFileName(const Value: AnsiString); // @addr $753A30
    procedure SetTileCollisionTagCollectionFileName(const Value: AnsiString); // @addr $74DFDC
    procedure SetAngleCollisionTagCollectionFileName(const Value: AnsiString); // @addr $74E060
    function GetWideTableFileName: AnsiString; // @addr $753E8C
    procedure SetWideTableFileName(const Value: AnsiString); // @addr $753E04
    function GetWideTableListFileName: AnsiString; // @addr $753DE8
    procedure SetWideTableListFileName(const Value: AnsiString); // @addr $753D60
    procedure SetPatternCollectionFileName(const Value: AnsiString); // @addr $74E0E4
    procedure SetTileSeasonLibraryFileName(const Value: AnsiString); // @addr $74E168
    procedure SetLightPatternsLibraryFileName(const Value: AnsiString); // @addr $74E300
    procedure SaveToFile(const FileName: AnsiString); // @addr $74F8FC
    procedure SaveToStream(Stream: TStream); // @addr $74F95C
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinStream(Stream: TStream); // @addr $74EE1C
    procedure SetDirPath(const Value: AnsiString); // @addr $7537F8
    procedure LoadFromBinStream(Stream: TStream); // @addr $74F350
    function GetMap: TObject; // @addr $75380C
    function GetTerrain: TXTerrain; // @addr $75382C
    function GetDecalManager: TXDecalManager; // @addr $753838
    function GetRenderTree: TXRenderTree; // @addr $753820
    function GetEnvironment: TXEnvironment; // @addr $75386C
    function GetDecalSetManager: TXDecalSetManager; // @addr $74E670
    function GetSceneCliffCollection: TXDummyCollection; // @addr $753844
    function GetSceneObjectCollection: TXDummyCollection; // @addr $753858
    procedure SetMapStateMachineFileName(const Value: AnsiString); // @addr $74E384
    procedure SetSoundLibraryAmbientName(const Value: AnsiString); // @addr $74D39C
    procedure SetSoundLibraryVolumesName(const Value: AnsiString); // @addr $74D3D8
    procedure SetSelectionBrushFileName(const Value: AnsiString); // @addr $753AB4
    procedure SetArrowBrushFileName(const Value: AnsiString); // @addr $753AE0
    procedure SetStretchBrushFileName(const Value: AnsiString); // @addr $753B0C
    procedure SetLightShaderFileName(const Value: AnsiString); // @addr $753EA8
    procedure SetPHDRMaterialLibraryFileName(const Value: AnsiString); // @addr $753F2C
    procedure SetPHDRShaderLibFileName(const Value: AnsiString); // @addr $753FEC
    procedure SetBrushMaterialLibraryFileName(const Value: AnsiString); // @addr $753B84
    procedure SetPFXMaterialLibraryFileName(const Value: AnsiString); // @addr $753EFC
    procedure SetUserStateMachineFileName(const Value: AnsiString); // @addr $753B90
    procedure ReloadTiles(MaterialsOnly: Boolean); // @addr $753160
    function GetSoundLibraryAmbient: TXSoundLibrary; // @addr $74D364
    function GetSoundLibraryVolumes: TXSoundLibrary; // @addr $74D380
    procedure LoadFromStream(Stream: TStream; FreeStream: Boolean); // @addr $750C70
    function GetCursorLayer: TXCursorLayer; // @addr $753A1C
    constructor Create(Project: TObject); // @addr $74E67C
    destructor Destroy; override; // @addr $74ECA8
    procedure UnloadTextures(Full: Boolean); // @addr $754088
    procedure LoadFromFile(const FileName: AnsiString); // @addr $750C1C
    procedure SetPFXSourceLibrary(Value: TXPFXSourceLibrary); // @addr $74D528
    procedure SetMaterialLibraryInterfaceCollection(Value: TXMaterialLibraryInterfaceCollection); // @addr $74D5B8
    procedure SetButtonCollectionMaterialFileName(const Value: AnsiString); // @addr $74D908
    procedure SetEnvironmentFileName(const Value: AnsiString); // @addr $74D98C
    procedure SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary); // @addr $74DB08
    procedure SetWaterLibraryFileName(const Value: AnsiString); // @addr $74DC30
    procedure SetBloomCollectionFileName(const Value: AnsiString); // @addr $74DD24
    procedure SetSeasonSetLibraryFileName(const Value: AnsiString); // @addr $74DEB0
    function GetRender: TXRender; // @addr $753814
    function GetScene: TOSWScene; // @addr $753880
    procedure SetTerrainSetLibrary(Value: TXTerrainSetLibrary); // @addr $74DDB8
    procedure SetSeasonSetLibrary(Value: TXSeasonSetLibrary); // @addr $74DE7C
    procedure SetDecalSetListFileName(const Value: AnsiString); // @addr $74E1EC
    procedure SetRiverDecalManagerFileName(const Value: AnsiString); // @addr $74E274
    procedure ResetResource; // @addr $7532AC
  published
    property Name: AnsiString read FName write FName;
    property FileName: AnsiString read FFileName write FFileName;
    property DirPath: AnsiString read FDirPath write SetDirPath;
    property Project: TObject read FProject;
    property ProfileName: AnsiString read FProfileName write FProfileName;
    property Map: TObject read GetMap;
    property Scene: TOSWScene read GetScene;
    property Render: TXRender read GetRender;
    property RenderTree: TXRenderTree read GetRenderTree;
    property CursorLayer: TXCursorLayer read GetCursorLayer;
    property Terrain: TXTerrain read GetTerrain;
    property DecalManager: TXDecalManager read GetDecalManager;
    property Races: TXRaces read FRaces write SetRaces;
    property RacesFileName: AnsiString read FRacesFileName write SetRacesFileName;
    property SceneCliffCollection: TXDummyCollection read GetSceneCliffCollection;
    property SceneObjectCollection: TXDummyCollection read GetSceneObjectCollection;
    property Environment: TXEnvironment read GetEnvironment;
    property EnvironmentFileName: AnsiString read FEnvironmentFileName write SetEnvironmentFileName;
    property DecalCollection: TXDecalCollection read Decals write SetDecalCollection;
    property DecalCollectionFileName: AnsiString read FDecalCollectionFileName write SetDecalCollectionFileName;
    property DecalCollectionMaterialFileName: AnsiString read FDecalCollectionMaterialFileName write SetDecalCollectionMaterialFileName;
    property ButtonCollection: TXButtonCollection read FButtonCollection write SetButtonCollection;
    property ButtonCollectionFileName: AnsiString read FButtonCollectionFileName write SetButtonCollectionFileName;
    property ButtonCollectionMaterialFileName: AnsiString read FButtonCollectionMaterialFileName write SetButtonCollectionMaterialFileName;
    property TileBlockLibrary: TXTileBlockLibrary read FTileBlockLibrary write SetTileBlockLibrary;
    property TileBlocksLibMatFileName: AnsiString read FTileBlocksLibMatFileName write SetTileBlocksLibMatFileName;
    property TileBlockLibraryFileName: AnsiString read FTileBlockLibraryFileName write SetTileBlockLibraryFileName;
    property CliffBlockSetLibrary: TXCliffBlockSetLibrary read FCliffBlockSetLibrary write SetCliffBlockSetLibrary;
    property CliffBlockSetLibraryFileName: AnsiString read FCliffBlockSetLibraryFileName write SetCliffBlockSetLibraryFileName;
    property CliffBlockSetLibraryMaterialsFileName: AnsiString read FCliffBlockSetLibraryMaterialsFileName write SetCliffBlockSetLibraryMaterialsFileName;
    property WaterLibraryFileName: AnsiString read FWaterLibraryFileName write SetWaterLibraryFileName;
    property CoverManagerFileName: AnsiString read FCoverManagerFileName write SetCoverManagerFileName;
    property BloomCollectionFileName: AnsiString read FBloomCollectionFileName write SetBloomCollectionFileName;
    property TerrainSetlibrary: TXTerrainSetLibrary read FTerrainSetlibrary write SetTerrainSetLibrary;
    property TerrainSetlibraryFileName: AnsiString read FTerrainSetlibraryFileName write SetTerrainSetlibraryFileName;
    property SeasonSetLibrary: TXSeasonSetLibrary read FSeasonSetLibrary write SetSeasonSetLibrary;
    property SeasonSetLibraryFileName: AnsiString read FSeasonSetLibraryFileName write SetSeasonSetLibraryFileName;
    property SoundManagerFileName: AnsiString read FSoundManagerFileName write FSoundManagerFileName;
    property SoundLibraryCollection: TXSoundLibraryCollection read FSoundLibraryCollection write SetSoundLibraryCollection;
    property SoundLibraryCollectionFileName: AnsiString read FSoundLibraryCollectionFileName write SetSoundLibraryCollectionFileName;
    property SoundLibraryAmbientName: AnsiString read FSoundLibraryAmbientName write SetSoundLibraryAmbientName;
    property SoundLibraryVolumesName: AnsiString read FSoundLibraryVolumesName write SetSoundLibraryVolumesName;
    property SoundLibraryAmbient: TXSoundLibrary read GetSoundLibraryAmbient;
    property SoundLibraryVolumes: TXSoundLibrary read GetSoundLibraryVolumes;
    property PFXCollection: TXPFXCollection read FParticleFX write SetPFXCollection;
    property PFXCollectionFileName: AnsiString read FPFXCollectionFileName write SetPFXCollectionFileName;
    property PFXSourceLibrary: TXPFXSourceLibrary read FPFXSourceLibrary write SetPFXSourceLibrary;
    property PFXSourceLibraryFileName: AnsiString read FPFXSourceLibraryFileName write SetPFXSourceLibraryFileName;
    property MaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection read FMaterialLibraryInterfaceCollection write SetMaterialLibraryInterfaceCollection;
    property MaterialLibraryInterfaceCollectionFileName: AnsiString read FMaterialLibraryInterfaceCollectionFileName write SetMaterialLibraryInterfaceCollectionFileName;
    property LODActorLibrary: TXLODActorLibrary read FLODActorLibrary write SetLODActorLibrary;
    property LODActorLibraryFileName: AnsiString read FLODActorLibraryFileName write SetLODActorLibraryFileName;
    property LODActorAnimationGroupsRuleFileName: AnsiString read FLODActorAnimationGroupsRuleFileName write FLODActorAnimationGroupsRuleFileName;
    property MiniMap: TXMiniMap read FMiniMap write FMiniMap;
    property MiniMapFileName: AnsiString read FMiniMapFileName write SetMiniMapFileName;
    property BaseControl: TXBaseControl read FBaseControl write FBaseControl;
    property BaseControlFileName: AnsiString read FBaseControlFileName write SetBaseControlFileName;
    property GenMapZonesFileName: AnsiString read FGenMapZonesFileName write FGenMapZonesFileName;
    property GenClimaticZonesFileName: AnsiString read FGenClimaticZonesFileName write FGenClimaticZonesFileName;
    property GenMapObjectsSettingsFileName: AnsiString read FGenMapObjectsSettingsFileName write FGenMapObjectsSettingsFileName;
    property GenConfigFileName: AnsiString read FGenConfigFileName write FGenConfigFileName;
    property TileGroupsFileName: AnsiString read FTileGroupsFileName write FTileGroupsFileName;
    property TileSubgroupsFileName: AnsiString read FTileSubgroupsFileName write FTileSubgroupsFileName;
    property ObjectGroupsFileName: AnsiString read FObjectGroupsFileName write FObjectGroupsFileName;
    property ZoneTilesFileName: AnsiString read FZoneTilesFileName write FZoneTilesFileName;
    property GenTerrainGlobalParamsFileName: AnsiString read FGenTerrainGlobalParamsFileName write FGenTerrainGlobalParamsFileName;
    property GenTerrainLocalParamsFileName: AnsiString read FGenTerrainLocalParamsFileName write FGenTerrainLocalParamsFileName;
    property MapCoverCollectionFileName: AnsiString read FMapCoverCollectionFileName write FMapCoverCollectionFileName;
    property CursorsFileName: AnsiString read FCursorsFileName write SetCursorsCollectionFileName;
    property CursorsCollection: TXCursorsCollection read FCursorsCollection;
    property FontCollectionFileName: AnsiString read FFontCollectionFileName write SetFontCollectionFileName;
    property FontCollection: TXFontCollection read FFontCollection;
    property WideFontCollectionFileName: AnsiString read FWideFontCollectionFileName write SetWideFontCollectionFileName;
    property WideFontCollection: TXWideFontCollection read FWideFontCollection;
    property ProgressBarCollectionFileName: AnsiString read FProgressBarCollectionFileName write SetProgressBarCollectionFileName;
    property ProgressBarCollection: TXProgressBarCollection read FProgressBarCollection;
    property CastleTypesFileName: AnsiString read FCastleTypesFileName write FCastleTypesFileName;
    property CastleVariationsFileName: AnsiString read FCastleVariationsFileName write FCastleVariationsFileName;
    property TileCollisionTagCollection: TXTileCollisionTagCollection read FTileCollisionTagCollection write FTileCollisionTagCollection;
    property TileCollisionTagCollectionFileName: AnsiString read FTileCollisionTagCollectionFileName write SetTileCollisionTagCollectionFileName;
    property AngleCollisionTagCollection: TXAngleCollisionTagCollection read FAngleCollisionTagCollection write FAngleCollisionTagCollection;
    property AngleCollisionTagCollectionFileName: AnsiString read FAngleCollisionTagCollectionFileName write SetAngleCollisionTagCollectionFileName;
    property SelectionBrushFileName: AnsiString read FSelectionBrushFileName write SetSelectionBrushFileName;
    property StretchBrushFileName: AnsiString read FStretchBrushFileName write SetStretchBrushFileName;
    property ArrowBrushFileName: AnsiString read FArrowBrushFileName write SetArrowBrushFileName;
    property CameraElasticFileName: AnsiString read FPropertieFileName write SetCameraElasticFileName;
    property ProgressBarLoadName: AnsiString read FProgressBarLoadName write FProgressBarLoadName;
    property ProgressBarSaveName: AnsiString read FProgressBarSaveName write FProgressBarSaveName;
    property BrushMaterialLibrary: TXMaterialLibraryInterface read FBrushMaterialLibrary;
    property BrushMaterialLibraryFileName: AnsiString read GetBrushMaterialLibraryFileName write SetBrushMaterialLibraryFileName;
    property UserStateMachineFileName: AnsiString read GetUserStateMachineFileName write SetUserStateMachineFileName;
    property LocaleTable: TXLocaleTable read FLocaleTable;
    property LocaleTableFileName: AnsiString read GetLocaleTableFileName write SetLocaleTableFileName;
    property WideTable: TXWideTable read FWideTable;
    property WideTableFileName: AnsiString read GetWideTableFileName write SetWideTableFileName;
    property LocaleTableList: TXLocaleTableList read FLocaleTableList;
    property LocaleTableListFileName: AnsiString read GetLocaleTableListFileName write SetLocaleTableListFileName;
    property WideTableList: TXWideTableList read FWideTableList;
    property WideTableListFileName: AnsiString read GetWideTableListFileName write SetWideTableListFileName;
    property LightShaderFileName: AnsiString read FLightShaderFileName write SetLightShaderFileName;
    property DMScriptGlobalFileName: AnsiString read FDMScriptGlobalFileName write FDMScriptGlobalFileName;
    property AnimationsLibrary: TXAnimationsLibrary read FAnimationsLibrary;
    property TrackPointLibrary: TXTrackPointLibrary read TrackPointPresets;
    property GUITextureLibrary: TOSWTextureLibrary read FGUITextureLibrary;
    property PFXMaterialLibrary: TXMaterialLibraryInterface read FPFXMaterialLibrary;
    property PFXMaterialLibraryFileName: AnsiString read GetPFXMaterialLibraryFileName write SetPFXMaterialLibraryFileName;
    property PHDRMaterialLibraryFileName: AnsiString read GetPHDRMaterialLibraryFileName write SetPHDRMaterialLibraryFileName;
    property PHDRShaderLibFileName: AnsiString read GetPHDRShaderLibFileName write SetPHDRShaderLibFileName;
    property PreviewVideoLibraryFileName: AnsiString read FPreviewVideoLibraryFileName;
    property PatternCollection: TXPatternCollection read FPatternCollection;
    property PatternCollectionFileName: AnsiString read FPatternCollectionFileName write SetPatternCollectionFileName;
    property PatternRootDir: AnsiString read FPatternRootDir write FPatternRootDir;
    property PatternRootExt: AnsiString read FPatternRootExt write FPatternRootExt;
    property TileSeasonLibrary: TXTileSeasonLibrary read FTileSeasonLibrary;
    property TileSeasonLibraryFileName: AnsiString read FTileSeasonLibraryFileName write SetTileSeasonLibraryFileName;
    property DecalSetListFileName: AnsiString read FDecalSetListFileName write SetDecalSetListFileName;
    property RiverDecalManagerFileName: AnsiString read FRiverDecalManagerFileName write SetRiverDecalManagerFileName;
    property LightPatternsLibrary: TXLightPatterns read FLightPatternsLibrary write FLightPatternsLibrary;
    property LightPatternsLibraryFileName: AnsiString read FLightPatternsLibraryFileName write SetLightPatternsLibraryFileName;
    property MapStateMachineFileName: AnsiString read GetMapStateMachineFileName write SetMapStateMachineFileName;
    property MapInitState: AnsiString read GetMapInitState write SetMapInitState;
    property MapSaveState: AnsiString read GetMapSaveState write SetMapSaveState;
    property MapLoadState: AnsiString read GetMapLoadState write SetMapLoadState;
    property MapLoadFullState: AnsiString read GetMapLoadFullState write SetMapLoadFullState;
    property MapStateMachineStore: Boolean read GetMapStateMachineStore write SetMapStateMachineStore;
    property MapStackStore: Boolean read GetMapStackStore write SetMapStackStore;
    property MapStateMachineReset: Boolean read GetMapStateMachineReset write SetMapStateMachineReset;
    property MapInfoStructStore: Boolean read GetMapInfoStructStore write SetMapInfoStructStore;
    property MapInfoStructReset: Boolean read GetMapInfoStructReset write SetMapInfoStructReset;
    property OnLoadScriptFileName: AnsiString read FOnLoadScriptFileName write FOnLoadScriptFileName;
    property HelloScreenLocale: AnsiString read FHelloScreenLocale write FHelloScreenLocale;
    property DisplayMode: TXDisplayMode read FDisplayMode write FDisplayMode;
    property GlobalMapSettingsFileName: AnsiString read FGlobalMapSettingsFileName write FGlobalMapSettingsFileName;
    property DecalSetManager: TXDecalSetManager read GetDecalSetManager;
  end;

implementation

uses XProject, XMap, XStateMachine, XMisc, OSWSerializer, SysUtils, XDMScript, XDScriptMisc, XWater, XCover, XPHDR, XSound, XWallConstructor, XCastleCollection, XMapGenerator, XMapCover, XGlobalMap, OSWGui, XStateMachineLibrary, OSWSound, XLightShader, XShadowMap, OSWContext, OSWApplicationFileIO{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

{$IFDEF CPUX86_64}
{$IFDEF FPC}
procedure UnregisterResourceParserTree(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then Exit;
  for I := Node.GetCount - 1 downto 0 do
    UnregisterResourceParserTree(Node.GetChildByIndex(I));
  ScriptUnregisterObj(Node);
end;
{$ENDIF}
{$ENDIF}

{ @routine $74D364 TXResource_GetSoundLibraryAmbient }
function TXResource.GetSoundLibraryAmbient: TXSoundLibrary;
var
  Item: TXSoundLibraryItem;
begin
  Item := FSoundLibraryCollection.FindName(FSoundLibraryAmbientName);
  if Item <> nil then Result := Item.FSoundLibrary
  else Result := nil;
end;
{ @end $74D364 }

{ @routine $74D380 TXResource_GetSoundLibraryVolumes }
function TXResource.GetSoundLibraryVolumes: TXSoundLibrary;
var
  Item: TXSoundLibraryItem;
begin
  Item := FSoundLibraryCollection.FindName(FSoundLibraryVolumesName);
  if Item <> nil then Result := Item.FSoundLibrary
  else Result := nil;
end;
{ @end $74D380 }

{ @routine $74D39C TXResource_SetSoundLibraryAmbientName }
procedure TXResource.SetSoundLibraryAmbientName(const Value: AnsiString);
begin
  FSoundLibraryAmbientName := Value;
  if GetMap <> nil then
    TXMap(GetMap).FAmbientThreads.SetSoundLibrary(GetSoundLibraryAmbient);
end;
{ @end $74D39C }

{ @routine $74D3D8 TXResource_SetSoundLibraryVolumesName }
procedure TXResource.SetSoundLibraryVolumesName(const Value: AnsiString);
begin
  FSoundLibraryVolumesName := Value;
  if FProject <> nil then
    TXProject(FProject).GetSoundVolumes.SetSoundLibrary(GetSoundLibraryVolumes);
end;
{ @end $74D3D8 }

{ @routine $74D40C TXResource_SetSoundLibraryCollection }
procedure TXResource.SetSoundLibraryCollection(Value: TXSoundLibraryCollection);
begin
  FSoundLibraryCollection.Assign(Value);
end;
{ @end $74D40C }

{ @routine $74D418 TXResource_SetSoundLibraryCollectionFileName }
procedure TXResource.SetSoundLibraryCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FSoundLibraryCollection.LoadFromFile(FDirPath + Value);
    FSoundLibraryCollectionFileName := Value;
  end;
end;
{ @end $74D418 }

{ @routine $74D498 TXResource_SetPFXCollection }
procedure TXResource.SetPFXCollection(Value: TXPFXCollection);
begin
  FParticleFX.Assign(Value);
end;
{ @end $74D498 }

{ @routine $74D4A4 TXResource_SetPFXCollectionFileName }
procedure TXResource.SetPFXCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FParticleFX.LoadFromFile(FDirPath + Value);
    FPFXCollectionFileName := Value;
  end;
end;
{ @end $74D4A4 }

{ @routine $74D528 TXResource_SetPFXSourceLibrary }
procedure TXResource.SetPFXSourceLibrary(Value: TXPFXSourceLibrary);
begin
  TPersistent(FPFXSourceLibrary).Assign(Value);
end;
{ @end $74D528 }

{ @routine $74D534 TXResource_SetPFXSourceLibraryFileName }
procedure TXResource.SetPFXSourceLibraryFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FPFXSourceLibrary.LoadFromFile(FDirPath + Value);
    FPFXSourceLibraryFileName := Value;
  end;
end;
{ @end $74D534 }

{ @routine $74D5B8 TXResource_SetMaterialLibraryInterfaceCollection }
procedure TXResource.SetMaterialLibraryInterfaceCollection(Value: TXMaterialLibraryInterfaceCollection);
begin
  TPersistent(FMaterialLibraryInterfaceCollection).Assign(Value);
end;
{ @end $74D5B8 }

{ @routine $74D5C4 TXResource_SetMaterialLibraryInterfaceCollectionFileName }
procedure TXResource.SetMaterialLibraryInterfaceCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FMaterialLibraryInterfaceCollectionFileName := Value;
  end;
end;
{ @end $74D5C4 }

{ @routine $74D628 TXResource_SetLODActorLibrary }
procedure TXResource.SetLODActorLibrary(Value: TXLODActorLibrary);
begin
  TPersistent(FLODActorLibrary).Assign(Value);
end;
{ @end $74D628 }

{ @routine $74D634 TXResource_SetLODActorLibraryFileName }
procedure TXResource.SetLODActorLibraryFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FLODActorLibraryFileName := Value;
  end;
end;
{ @end $74D634 }

{ @routine $74D698 TXResource_SetMiniMapFileName }
procedure TXResource.SetMiniMapFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FMiniMap.LoadFromFile(FDirPath + Value);
    FMiniMapFileName := Value;
  end;
end;
{ @end $74D698 }

{ @routine $74D71C TXResource_SetBaseControlFileName }
procedure TXResource.SetBaseControlFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + FBaseControlFileName) then
  begin
    FBaseControl.LoadFromFile(FDirPath + FBaseControlFileName);
    FBaseControlFileName := Value;
  end;
end;
{ @end $74D71C }

{ @routine $74D7A8 TXResource_SetDecalCollectionFileName }
procedure TXResource.SetDecalCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    Decals.LoadFromFile(FDirPath + Value);
    FDecalCollectionFileName := Value;
  end;
end;
{ @end $74D7A8 }

{ @routine $74D828 TXResource_SetDecalCollectionMaterialFileName }
procedure TXResource.SetDecalCollectionMaterialFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FDecalCollectionMaterialFileName := Value;
  end;
end;
{ @end $74D828 }

{ @routine $74D888 TXResource_SetButtonCollectionFileName }
procedure TXResource.SetButtonCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FButtonCollection.LoadFromFile(FDirPath + Value);
    FButtonCollectionFileName := Value;
  end;
end;
{ @end $74D888 }

{ @routine $74D908 TXResource_SetButtonCollectionMaterialFileName }
procedure TXResource.SetButtonCollectionMaterialFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FButtonCollection.MaterialLibraryInterface.LoadFromFile(FDirPath + Value);
    FButtonCollectionMaterialFileName := Value;
  end;
end;
{ @end $74D908 }

{ @routine $74D98C TXResource_SetEnvironmentFileName }
procedure TXResource.SetEnvironmentFileName(const Value: AnsiString);
begin
  if GetEnvironment <> nil then
    if FileStreamExists(FDirPath + Value) then
    begin
      GetEnvironment.LoadFromFile(FDirPath + Value);
      FEnvironmentFileName := Value;
    end;
end;
{ @end $74D98C }

{ @routine $74DA1C TXResource_SetTileBlockLibrary }
procedure TXResource.SetTileBlockLibrary(Value: TXTileBlockLibrary);
begin
  FTileBlockLibrary.Assign(Value);
end;
{ @end $74DA1C }

{ @routine $74DA28 TXResource_SetTileBlocksLibMatFileName }
procedure TXResource.SetTileBlocksLibMatFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FTileBlocksLibMatFileName := Value;
  end;
end;
{ @end $74DA28 }

{ @routine $74DA88 TXResource_SetTileBlockLibraryFileName }
procedure TXResource.SetTileBlockLibraryFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FTileBlockLibrary.LoadFromFile(FDirPath + Value, False);
    FTileBlockLibraryFileName := Value;
  end;
end;
{ @end $74DA88 }

{ @routine $74DB08 TXResource_SetCliffBlockSetLibrary }
procedure TXResource.SetCliffBlockSetLibrary(Value: TXCliffBlockSetLibrary);
begin
  FCliffBlockSetLibrary.Assign(FCliffBlockSetLibrary);
end;
{ @end $74DB08 }

{ @routine $74DB18 TXResource_SetCliffBlockSetLibraryFileName }
procedure TXResource.SetCliffBlockSetLibraryFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FCliffBlockSetLibrary.LoadCliffBlockSetsFromFile(FDirPath + Value);
    FCliffBlockSetLibraryFileName := Value;
  end;
end;
{ @end $74DB18 }

{ @routine $74DB98 TXResource_SetCliffBlockSetLibraryMaterialsFileName }
procedure TXResource.SetCliffBlockSetLibraryMaterialsFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FCliffBlockSetLibrary.LoadLibMatsFromFile(FDirPath + Value);
    FCliffBlockSetLibraryMaterialsFileName := Value;
  end;
end;
{ @end $74DB98 }

{ @routine $74DC18 TXResource_SetDecalCollection }
procedure TXResource.SetDecalCollection(Value: TXDecalCollection);
begin
  Decals.Assign(Value);
end;
{ @end $74DC18 }

{ @routine $74DC24 TXResource_SetButtonCollection }
procedure TXResource.SetButtonCollection(Value: TXButtonCollection);
begin
  TPersistent(FButtonCollection).Assign(Value);
end;
{ @end $74DC24 }

{ @routine $74DC30 TXResource_SetWaterLibraryFileName }
procedure TXResource.SetWaterLibraryFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    if GetMap <> nil then TXMap(GetMap).WaterManager.LoadFromFile(FDirPath + Value);
    FWaterLibraryFileName := Value;
  end;
end;
{ @end $74DC30 }

{ @routine $74DCC4 TXResource_SetCoverManagerFileName }
procedure TXResource.SetCoverManagerFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FCoverManagerFileName := Value;
  end;
end;
{ @end $74DCC4 }

{ @routine $74DD24 TXResource_SetBloomCollectionFileName }
procedure TXResource.SetBloomCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    if GetMap <> nil then TXPHDRCollection(TXMap(GetMap).PHDRCollection).LoadFromFile(FDirPath + Value);
    FBloomCollectionFileName := Value;
  end;
end;
{ @end $74DD24 }

{ @routine $74DDB8 TXResource_SetTerrainSetLibrary }
procedure TXResource.SetTerrainSetLibrary(Value: TXTerrainSetLibrary);
begin
  if Value <> nil then
  begin
    FTileBlockLibrary.Assign(Value.TileLibrary);
    FCliffBlockSetLibrary.Assign(Value.CliffLibrary);
    FTerrainSetlibrary.Assign(Value);
    FTerrainSetlibrary.SetTileBlockLibrary(FTileBlockLibrary);
    FTerrainSetlibrary.SetCliffBlockSetLibrary(FCliffBlockSetLibrary);
  end;
end;
{ @end $74DDB8 }

{ @routine $74DDFC TXResource_SetTerrainSetlibraryFileName }
procedure TXResource.SetTerrainSetlibraryFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FTerrainSetlibrary.LoadFromFile(FDirPath + Value);
    FTerrainSetlibraryFileName := Value;
  end;
end;
{ @end $74DDFC }

{ @routine $74DE7C TXResource_SetSeasonSetLibrary }
procedure TXResource.SetSeasonSetLibrary(Value: TXSeasonSetLibrary);
begin
  FSeasonSetLibrary.Assign(Value);
  if GetMap <> nil then
    TXMap(GetMap).SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
end;
{ @end $74DE7C }

{ @routine $74DEB0 TXResource_SetSeasonSetLibraryFileName }
procedure TXResource.SetSeasonSetLibraryFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FSeasonSetLibrary.LoadFromFile(FDirPath + Value);
    FSeasonSetLibraryFileName := Value;
    if GetMap <> nil then TXMap(GetMap).SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
  end;
end;
{ @end $74DEB0 }

{ @routine $74DF50 TXResource_SetRaces }
procedure TXResource.SetRaces(Value: TXRaces);
begin
  TPersistent(FRaces).Assign(Value);
end;
{ @end $74DF50 }

{ @routine $74DF5C TXResource_SetRacesFileName }
procedure TXResource.SetRacesFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FRaces.LoadFromFile(FDirPath + Value);
    FRacesFileName := Value;
  end;
end;
{ @end $74DF5C }

{ @routine $74DFDC TXResource_SetTileCollisionTagCollectionFileName }
procedure TXResource.SetTileCollisionTagCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FTileCollisionTagCollection.LoadFromFile(FDirPath + Value);
    FTileCollisionTagCollectionFileName := Value;
  end;
end;
{ @end $74DFDC }

{ @routine $74E060 TXResource_SetAngleCollisionTagCollectionFileName }
procedure TXResource.SetAngleCollisionTagCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FAngleCollisionTagCollection.LoadFromFile(FDirPath + Value);
    FAngleCollisionTagCollectionFileName := Value;
  end;
end;
{ @end $74E060 }

{ @routine $74E0E4 TXResource_SetPatternCollectionFileName }
procedure TXResource.SetPatternCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FPatternCollection.LoadFromFile(FDirPath + Value);
    FPatternCollectionFileName := Value;
  end;
end;
{ @end $74E0E4 }

{ @routine $74E168 TXResource_SetTileSeasonLibraryFileName }
procedure TXResource.SetTileSeasonLibraryFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FTileSeasonLibrary.LoadFromFile(FDirPath + Value);
    FTileSeasonLibraryFileName := Value;
  end;
end;
{ @end $74E168 }

{ @routine $74E1EC TXResource_SetDecalSetListFileName }
procedure TXResource.SetDecalSetListFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    TXDecalSetList(GetDecalSetManager.DecalSetList).LoadFromFile(FDirPath + Value);
    FDecalSetListFileName := Value;
  end;
end;
{ @end $74E1EC }

{ @routine $74E274 TXResource_SetRiverDecalManagerFileName }
procedure TXResource.SetRiverDecalManagerFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    TXRiverDecalSetList(GetDecalSetManager.RiverDecalSetList).LoadFromFile(FDirPath + Value);
    FRiverDecalManagerFileName := Value;
  end;
end;
{ @end $74E274 }

{ @routine $74E300 TXResource_SetLightPatternsLibraryFileName }
procedure TXResource.SetLightPatternsLibraryFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FLightPatternsLibrary.LoadFromFile(FDirPath + Value);
    FLightPatternsLibraryFileName := Value;
  end;
end;
{ @end $74E300 }

{ @routine $74E384 TXResource_SetMapStateMachineFileName }
procedure TXResource.SetMapStateMachineFileName(const Value: AnsiString);
var
  Map: TXMap;
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    TXProject(FProject).FMap.StateMachine.LoadFromTextFile(FDirPath + Value);
    Map := TXProject(FProject).FMap;
    Map.StateMachine.FTagObjectByStateMachine := PtrInt(Map);
  end;
end;
{ @end $74E384 }

{ @routine $74E40C TXResource_GetMapStateMachineFileName }
function TXResource.GetMapStateMachineFileName: AnsiString;
begin
  Result := TXProject(FProject).FMap.StateMachine.FFileScript;
end;
{ @end $74E40C }

{ @routine $74E428 TXResource_SetMapInitState }
procedure TXResource.SetMapInitState(Value: AnsiString);
begin
  TXProject(FProject).FMap.FInitState := Value;
end;
{ @end $74E428 }

{ @routine $74E47C TXResource_GetMapInitState }
function TXResource.GetMapInitState: AnsiString;
begin
  Result := TXProject(FProject).FMap.FInitState;
end;
{ @end $74E47C }

{ @routine $74E498 TXResource_SetMapSaveState }
procedure TXResource.SetMapSaveState(Value: AnsiString);
begin
  TXProject(FProject).FMap.FSaveState := Value;
end;
{ @end $74E498 }

{ @routine $74E4EC TXResource_GetMapSaveState }
function TXResource.GetMapSaveState: AnsiString;
begin
  Result := TXProject(FProject).FMap.FSaveState;
end;
{ @end $74E4EC }

{ @routine $74E508 TXResource_SetMapLoadState }
procedure TXResource.SetMapLoadState(Value: AnsiString);
begin
  TXProject(FProject).FMap.FLoadState := Value;
end;
{ @end $74E508 }

{ @routine $74E55C TXResource_GetMapLoadState }
function TXResource.GetMapLoadState: AnsiString;
begin
  Result := TXProject(FProject).FMap.FLoadState;
end;
{ @end $74E55C }

{ @routine $74E578 TXResource_SetMapLoadFullState }
procedure TXResource.SetMapLoadFullState(Value: AnsiString);
begin
  TXProject(FProject).FMap.FLoadFullState := Value;
end;
{ @end $74E578 }

{ @routine $74E5CC TXResource_GetMapLoadFullState }
function TXResource.GetMapLoadFullState: AnsiString;
begin
  Result := TXProject(FProject).FMap.FLoadFullState;
end;
{ @end $74E5CC }

{ @routine $74E5E8 TXResource_SetMapStateMachineStore }
procedure TXResource.SetMapStateMachineStore(Value: Boolean);
begin
  TXProject(FProject).FMap.FStateMachineStore := Value;
end;
{ @end $74E5E8 }

{ @routine $74E5F4 TXResource_GetMapStateMachineStore }
function TXResource.GetMapStateMachineStore: Boolean;
begin
  Result := TXProject(FProject).FMap.FStateMachineStore;
end;
{ @end $74E5F4 }

{ @routine $74E600 TXResource_SetMapStackStore }
procedure TXResource.SetMapStackStore(Value: Boolean);
begin
  TXProject(FProject).FMap.FStackStore := Value;
end;
{ @end $74E600 }

{ @routine $74E60C TXResource_GetMapStackStore }
function TXResource.GetMapStackStore: Boolean;
begin
  Result := TXProject(FProject).FMap.FStackStore;
end;
{ @end $74E60C }

{ @routine $74E618 TXResource_SetMapStateMachineReset }
procedure TXResource.SetMapStateMachineReset(Value: Boolean);
begin
  TXProject(FProject).FMap.FStateMachineReset := Value;
end;
{ @end $74E618 }

{ @routine $74E624 TXResource_GetMapStateMachineReset }
function TXResource.GetMapStateMachineReset: Boolean;
begin
  Result := TXProject(FProject).FMap.FStateMachineReset;
end;
{ @end $74E624 }

{ @routine $74E630 TXResource_SetMapInfoStructStore }
procedure TXResource.SetMapInfoStructStore(Value: Boolean);
begin
  TXProject(FProject).FMap.FInfoStructStore := Value;
end;
{ @end $74E630 }

{ @routine $74E640 TXResource_GetMapInfoStructStore }
function TXResource.GetMapInfoStructStore: Boolean;
begin
  Result := TXProject(FProject).FMap.FInfoStructStore;
end;
{ @end $74E640 }

{ @routine $74E650 TXResource_SetMapInfoStructReset }
procedure TXResource.SetMapInfoStructReset(Value: Boolean);
begin
  TXProject(FProject).FMap.FInfoStructReset := Value;
end;
{ @end $74E650 }

{ @routine $74E660 TXResource_GetMapInfoStructReset }
function TXResource.GetMapInfoStructReset: Boolean;
begin
  Result := TXProject(FProject).FMap.FInfoStructReset;
end;
{ @end $74E660 }

{ @routine $74E670 TXResource_GetDecalSetManager }
function TXResource.GetDecalSetManager: TXDecalSetManager;
begin
  Result := TXProject(FProject).DecalSetManager;
end;
{ @end $74E670 }

{ @routine $74E67C TXResource_Create }
constructor TXResource.Create(Project: TObject);
begin
  FProject := Project;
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
  GetCursorLayer.SetCursorCollection(FCursorsCollection);
  FFontCollectionFileName := '';
  FFontCollection := TXFontCollection.Create;
  FWideFontCollectionFileName := '';
  FWideFontCollection := TXWideFontCollection.Create;
  FProgressBarCollectionFileName := '';
  FProgressBarCollection := TXProgressBarCollection.Create;
  FTileBlockLibrary := TXTileBlockLibrary.Create;
  FTileBlockLibrary.TileBlocksLibMatFileName := '';
  FCliffBlockSetLibrary := TXCliffBlockSetLibrary.Create(TOSWBaseSceneObject(GetSceneCliffCollection));
  FTerrainSetlibrary := TXTerrainSetLibrary.Create;
  FTerrainSetlibrary.SetCliffBlockSetLibrary(FCliffBlockSetLibrary);
  FTerrainSetlibrary.SetTileBlockLibrary(FTileBlockLibrary);
  FSeasonSetLibrary := TXSeasonSetLibrary.Create;
  FSeasonSetLibrary.SetTerrainSetLibrary(FTerrainSetlibrary);
  FCliffBlockSetLibrary.Seasons := FSeasonSetLibrary;
  Decals := TXDecalCollection.Create;
  if GetTerrain <> nil then Decals.HeightField := GetTerrain.FHeightField;
  if GetDecalManager <> nil then GetDecalManager.SetDecalCollection(Decals);
  FButtonCollection := TXButtonCollection.Create;
  FGUITextureLibrary := TOSWTextureLibrary.Create(nil);
  FPFXMaterialLibrary := TXMaterialLibraryInterface.Create(nil);
  TOSWMaterialLibrary(TXMaterialLibraryInterface(FButtonCollection.MaterialLibraryInterface).MaterialLibrary).SetTextureLibrary(FGUITextureLibrary);
  FSoundLibraryCollection := TXSoundLibraryCollection.Create;
  FParticleFX := TXPFXCollection.Create;
  FParticleFX.SetMatLibraryInterface(FPFXMaterialLibrary);
  FPFXSourceLibrary := TXPFXSourceLibrary.Create;
  FPFXSourceLibrary.PFXCollection := FParticleFX;
  FMaterialLibraryInterfaceCollection := TXMaterialLibraryInterfaceCollection.Create;
  FLODActorLibrary := TXLODActorLibrary.Create;
  FLODActorLibrary.SetMaterialLibraryInterfaceCollection(FMaterialLibraryInterfaceCollection);
  FRaces := TXRaces.Create(FLODActorLibrary, TXStateMachineLibrary(TXProject(FProject).MachineLibrary));
  FTileCollisionTagCollection := TXTileCollisionTagCollection.Create;
  FTileCollisionTagCollectionFileName := '';
  FAngleCollisionTagCollection := TXAngleCollisionTagCollection.Create;
  FAngleCollisionTagCollectionFileName := '';
  FBrushMaterialLibrary := TXMaterialLibraryInterface.Create(nil);
  TrackPointPresets := TXTrackPointLibrary.Create;
  FAnimationsLibrary := TXAnimationsLibrary.Create;
  FAnimationsLibrary.FTrackPointPresets := TrackPointPresets;
  FPatternCollection := TXPatternCollection.Create;
  FPatternCollectionFileName := '';
  FPatternRootDir := cSPatternRootDir;
  FPatternRootExt := cSPatternRootExt;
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
  FPropertieFileName := '';
  FProgressBarLoadName := '';
  FProgressBarSaveName := '';
  FLocaleTable := TXLocaleTable.Create;
  FLocaleTable.FileName := '';
  FWideTable := TXWideTable.Create;
  FWideTable.FileName := '';
  FLocaleTableList := TXLocaleTableList.Create;
  FLocaleTableList.FileName := '';
  FLocaleTableList.FDefaultTable := FLocaleTable;
  FWideTableList := TXWideTableList.Create;
  FWideTableList.FileName := '';
  FDMScriptGlobalFileName := '';
  FOnLoadScriptFileName := '';
  FHelloScreenLocale := '';
  FDisplayMode := dmUndef;
end;
{ @end $74E67C }

{ @routine $74ECA8 TXResource_Destroy }
destructor TXResource.Destroy;
begin
  FTileBlockLibrary.Destroy;
  FCliffBlockSetLibrary.Destroy;
  FTerrainSetlibrary.Destroy;
  FSeasonSetLibrary.Destroy;
  FRaces.Destroy;
  Decals.Destroy;
  FButtonCollection.Destroy;
  FSoundLibraryCollection.Destroy;
  FParticleFX.Destroy;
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
  TrackPointPresets.Free;
  FLightPatternsLibrary.Free;
  inherited Destroy;
end;
{ @end $74ECA8 }

procedure TXResource.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    try
      SaveToBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $74EE1C TXResource_SaveToBinStream }
procedure TXResource.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, 'ResourceBegin');
    SaveStrStream(Stream, FName);
    SaveStrStream(Stream, FDirPath);
    SaveStrStream(Stream, FFileName);
    SaveStrStream(Stream, FRacesFileName);
    SaveStrStream(Stream, FTileBlockLibraryFileName);
    SaveStrStream(Stream, FCliffBlockSetLibraryFileName);
    SaveStrStream(Stream, FCliffBlockSetLibraryMaterialsFileName);
    SaveStrStream(Stream, FWaterLibraryFileName);
    SaveStrStream(Stream, FTerrainSetlibraryFileName);
    SaveStrStream(Stream, FSeasonSetLibraryFileName);
    SaveStrStream(Stream, FEnvironmentFileName);
    SaveStrStream(Stream, FDecalCollectionFileName);
    SaveStrStream(Stream, FDecalCollectionMaterialFileName);
    SaveStrStream(Stream, FButtonCollectionFileName);
    SaveStrStream(Stream, FButtonCollectionMaterialFileName);
    SaveStrStream(Stream, FSoundLibraryCollectionFileName);
    SaveStrStream(Stream, FSoundLibraryAmbientName);
    SaveStrStream(Stream, FSoundLibraryVolumesName);
    SaveStrStream(Stream, FPFXCollectionFileName);
    SaveStrStream(Stream, FMaterialLibraryInterfaceCollectionFileName);
    SaveStrStream(Stream, FLODActorLibraryFileName);
    SaveStrStream(Stream, FMiniMapFileName);
    SaveStrStream(Stream, FBaseControlFileName);
    SaveStrStream(Stream, FGenMapZonesFileName);
    SaveStrStream(Stream, FGenClimaticZonesFileName);
    SaveStrStream(Stream, FGenMapObjectsSettingsFileName);
    SaveStrStream(Stream, FGenConfigFileName);
    SaveStrStream(Stream, FTileGroupsFileName);
    SaveStrStream(Stream, FTileSubgroupsFileName);
    SaveStrStream(Stream, FObjectGroupsFileName);
    SaveStrStream(Stream, FZoneTilesFileName);
    SaveStrStream(Stream, FCastleTypesFileName);
    SaveStrStream(Stream, FCastleVariationsFileName);
    SaveStrStream(Stream, FCursorsFileName);
    SaveStrStream(Stream, FFontCollectionFileName);
    SaveStrStream(Stream, FProgressBarCollectionFileName);
    SaveStrStream(Stream, FTileCollisionTagCollectionFileName);
    SaveStrStream(Stream, FAngleCollisionTagCollectionFileName);
    SaveStrStream(Stream, FSelectionBrushFileName);
    SaveStrStream(Stream, FArrowBrushFileName);
    SaveStrStream(Stream, FStretchBrushFileName);
    SaveStrStream(Stream, FPropertieFileName);
    SaveStrStream(Stream, FProgressBarLoadName);
    SaveStrStream(Stream, FProgressBarSaveName);
    SaveStrStream(Stream, GetBrushMaterialLibraryFileName);
    SaveStrStream(Stream, GetUserStateMachineFileName);
    SaveStrStream(Stream, FLocaleTable.FileName);
    SaveStrStream(Stream, FAnimationsLibrary.FileName);
    SaveStrStream(Stream, FPFXSourceLibraryFileName);
    SaveStrStream(Stream, FTileBlocksLibMatFileName);
    SaveStrStream(Stream, FCoverManagerFileName);
    SaveStrStream(Stream, FBloomCollectionFileName);
    SaveStrStream(Stream, FGUITextureLibrary.FileName);
    SaveStrStream(Stream, GetPFXMaterialLibraryFileName);
    SaveStrStream(Stream, FLightShaderFileName);
    SaveStrStream(Stream, FHDRCollectionFileName);
    SaveStrStream(Stream, FWideFontCollectionFileName);
    SaveStrStream(Stream, FWideTable.FileName);
    SaveStrStream(Stream, TrackPointPresets.FileName);
    SaveInt32Stream(Stream, 8);
    SaveStrStream(Stream, FLODActorAnimationGroupsRuleFileName);
    SaveStrStream(Stream, FSoundManagerFileName);
    SaveStrStream(Stream, FGenTerrainGlobalParamsFileName);
    SaveStrStream(Stream, FGenTerrainLocalParamsFileName);
    SaveStrStream(Stream, FMapCoverCollectionFileName);
    SaveStrStream(Stream, FPatternCollectionFileName);
    SaveStrStream(Stream, FTileSeasonLibraryFileName);
    SaveStrStream(Stream, FLightPatternsLibraryFileName);
    SaveStrStream(Stream, FGlobalMapSettingsFileName);
    SaveStrStream(Stream, FDecalSetListFileName);
    SaveStrStream(Stream, FRiverDecalManagerFileName);
    SaveStrStream(Stream, FLocaleTableList.FileName);
    SaveStrStream(Stream, FWideTableList.FileName);
    SaveStrStream(Stream, GetPHDRMaterialLibraryFileName);
    SaveStrStream(Stream, GetPHDRShaderLibFileName);
    SaveStrStream(Stream, GetMapStateMachineFileName);
    SaveStrStream(Stream, GetMapInitState);
    SaveStrStream(Stream, GetMapSaveState);
    SaveStrStream(Stream, GetMapLoadState);
    SaveStrStream(Stream, GetMapLoadFullState);
    Stream.Write(TXProject(FProject).FMap.FStateMachineStore, SizeOf(Boolean));
    Stream.Write(TXProject(FProject).FMap.FStackStore, SizeOf(Boolean));
    Stream.Write(TXProject(FProject).FMap.FStateMachineReset, SizeOf(Boolean));
    Stream.Write(TXProject(FProject).FMap.FInfoStructStore, SizeOf(Boolean));
    Stream.Write(TXProject(FProject).FMap.FInfoStructReset, SizeOf(Boolean));
    SaveStrStream(Stream, 'ResourceEnd');
  end;
end;
{ @end $74EE1C }

procedure TXResource.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $74F350 TXResource_LoadFromBinStream }
procedure TXResource.LoadFromBinStream(Stream: TStream);
var
  StoredName: AnsiString;
  StoredDirPath: AnsiString;
  StoredFileName: AnsiString;
  StoredRacesFileName: AnsiString;
  StoredTileBlocksLibMatFileName: AnsiString;
  StoredTileBlockLibraryFileName: AnsiString;
  StoredCliffBlockSetLibraryFileName: AnsiString;
  StoredCliffBlockSetLibraryMaterialsFileName: AnsiString;
  StoredWaterLibraryFileName: AnsiString;
  StoredTerrainSetlibraryFileName: AnsiString;
  StoredSeasonSetLibraryFileName: AnsiString;
  StoredEnvironmentFileName: AnsiString;
  StoredDecalCollectionFileName: AnsiString;
  StoredDecalCollectionMaterialFileName: AnsiString;
  StoredButtonCollectionFileName: AnsiString;
  StoredButtonCollectionMaterialFileName: AnsiString;
  StoredSoundManagerFileName: AnsiString;
  StoredSoundLibraryCollectionFileName: AnsiString;
  StoredSoundLibraryAmbientName: AnsiString;
  StoredPFXCollectionFileName: AnsiString;
  StoredPFXSourceLibraryFileName: AnsiString;
  StoredSoundLibraryVolumesName: AnsiString;
  StoredMaterialLibraryInterfaceCollectionFileName: AnsiString;
  StoredLODActorLibraryFileName: AnsiString;
  StoredMiniMapFileName: AnsiString;
  StoredBaseControlFileName: AnsiString;
  StoredGenMapZonesFileName: AnsiString;
  StoredGenClimaticZonesFileName: AnsiString;
  StoredGenMapObjectsSettingsFileName: AnsiString;
  StoredGenConfigFileName: AnsiString;
  StoredTileGroupsFileName: AnsiString;
  StoredTileSubgroupsFileName: AnsiString;
  StoredObjectGroupsFileName: AnsiString;
  StoredZoneTilesFileName: AnsiString;
  StoredCastleTypesFileName: AnsiString;
  StoredCastleVariationsFileName: AnsiString;
  StoredCursorsFileName: AnsiString;
  StoredFontCollectionFileName: AnsiString;
  StoredProgressBarCollectionFileName: AnsiString;
  StoredTileCollisionTagCollectionFileName: AnsiString;
  StoredAngleCollisionTagCollectionFileName: AnsiString;
  StoredSelectionBrushFileName: AnsiString;
  StoredArrowBrushFileName: AnsiString;
  StoredStretchBrushFileName: AnsiString;
  StoredPropertieFileName: AnsiString;
  StoredProgressBarLoadName: AnsiString;
  StoredProgressBarSaveName: AnsiString;
  StoredBrushMaterialLibraryFileName: AnsiString;
  StoredUserStateMachineFileName: AnsiString;
  StoredLocaleTableFileName: AnsiString;
  StoredAnimationsLibraryFileName: AnsiString;
  StoredCoverManagerFileName: AnsiString;
  StoredBloomCollectionFileName: AnsiString;
  StoredGUITextureLibraryFileName: AnsiString;
  StoredPFXMaterialLibraryFileName: AnsiString;
  StoredLightShaderFileName: AnsiString;
  StoredHDRCollectionFileName: AnsiString;
  StoredWideFontCollectionFileName: AnsiString;
  StoredWideTableFileName: AnsiString;
  StoredTrackPointLibraryFileName: AnsiString;
  StoredLODActorAnimationGroupsRuleFileName: AnsiString;
  StoredGenTerrainGlobalParamsFileName: AnsiString;
  StoredGenTerrainLocalParamsFileName: AnsiString;
  StoredMapCoverCollectionFileName: AnsiString;
  StoredPatternCollectionFileName: AnsiString;
  StoredTileSeasonLibraryFileName: AnsiString;
  StoredLightPatternsLibraryFileName: AnsiString;
  StoredGlobalMapSettingsFileName: AnsiString;
  StoredDecalSetListFileName: AnsiString;
  StoredRiverDecalManagerFileName: AnsiString;
  StoredLocaleTableListFileName: AnsiString;
  StoredWideTableListFileName: AnsiString;
  StoredPHDRMaterialLibraryFileName: AnsiString;
  StoredPHDRShaderLibFileName: AnsiString;
  StoredMapStateMachineFileName: AnsiString;
  StoredMapInitState: AnsiString;
  StoredMapSaveState: AnsiString;
  StoredMapLoadState: AnsiString;
  StoredMapLoadFullState: AnsiString;
  StoredStateMachineStore: Boolean;
  StoredStackStore: Boolean;
  StoredStateMachineReset: Boolean;
  StoredInfoStructStore: Boolean;
  StoredInfoStructReset: Boolean;
  Version: Integer;
begin
  if Assigned(Stream) and SeekToEndOfStrStream(Stream, 'ResourceBegin') then
  begin
    StoredName := LoadStrStream(Stream);
    StoredDirPath := LoadStrStream(Stream);
    StoredFileName := LoadStrStream(Stream);
    StoredRacesFileName := LoadStrStream(Stream);
    StoredTileBlockLibraryFileName := LoadStrStream(Stream);
    StoredCliffBlockSetLibraryFileName := LoadStrStream(Stream);
    StoredCliffBlockSetLibraryMaterialsFileName := LoadStrStream(Stream);
    StoredWaterLibraryFileName := LoadStrStream(Stream);
    StoredTerrainSetlibraryFileName := LoadStrStream(Stream);
    StoredSeasonSetLibraryFileName := LoadStrStream(Stream);
    StoredEnvironmentFileName := LoadStrStream(Stream);
    StoredDecalCollectionFileName := LoadStrStream(Stream);
    StoredDecalCollectionMaterialFileName := LoadStrStream(Stream);
    StoredButtonCollectionFileName := LoadStrStream(Stream);
    StoredButtonCollectionMaterialFileName := LoadStrStream(Stream);
    StoredSoundLibraryCollectionFileName := LoadStrStream(Stream);
    StoredSoundLibraryAmbientName := LoadStrStream(Stream);
    StoredSoundLibraryVolumesName := LoadStrStream(Stream);
    StoredPFXCollectionFileName := LoadStrStream(Stream);
    StoredMaterialLibraryInterfaceCollectionFileName := LoadStrStream(Stream);
    StoredLODActorLibraryFileName := LoadStrStream(Stream);
    StoredMiniMapFileName := LoadStrStream(Stream);
    StoredBaseControlFileName := LoadStrStream(Stream);
    StoredGenMapZonesFileName := LoadStrStream(Stream);
    StoredGenClimaticZonesFileName := LoadStrStream(Stream);
    StoredGenMapObjectsSettingsFileName := LoadStrStream(Stream);
    StoredGenConfigFileName := LoadStrStream(Stream);
    StoredTileGroupsFileName := LoadStrStream(Stream);
    StoredTileSubgroupsFileName := LoadStrStream(Stream);
    StoredObjectGroupsFileName := LoadStrStream(Stream);
    StoredZoneTilesFileName := LoadStrStream(Stream);
    StoredCastleTypesFileName := LoadStrStream(Stream);
    StoredCastleVariationsFileName := LoadStrStream(Stream);
    StoredCursorsFileName := LoadStrStream(Stream);
    StoredFontCollectionFileName := LoadStrStream(Stream);
    StoredProgressBarCollectionFileName := LoadStrStream(Stream);
    StoredTileCollisionTagCollectionFileName := LoadStrStream(Stream);
    StoredAngleCollisionTagCollectionFileName := LoadStrStream(Stream);
    StoredSelectionBrushFileName := LoadStrStream(Stream);
    StoredArrowBrushFileName := LoadStrStream(Stream);
    StoredStretchBrushFileName := LoadStrStream(Stream);
    StoredPropertieFileName := LoadStrStream(Stream);
    StoredProgressBarLoadName := LoadStrStream(Stream);
    StoredProgressBarSaveName := LoadStrStream(Stream);
    StoredBrushMaterialLibraryFileName := LoadStrStream(Stream);
    StoredUserStateMachineFileName := LoadStrStream(Stream);
    StoredLocaleTableFileName := LoadStrStream(Stream);
    StoredAnimationsLibraryFileName := LoadStrStream(Stream);
    StoredPFXSourceLibraryFileName := LoadStrStream(Stream);
    StoredTileBlocksLibMatFileName := LoadStrStream(Stream);
    StoredCoverManagerFileName := LoadStrStream(Stream);
    StoredBloomCollectionFileName := LoadStrStream(Stream);
    StoredGUITextureLibraryFileName := LoadStrStream(Stream);
    StoredPFXMaterialLibraryFileName := LoadStrStream(Stream);
    StoredLightShaderFileName := LoadStrStream(Stream);
    StoredHDRCollectionFileName := LoadStrStream(Stream);
    StoredWideFontCollectionFileName := LoadStrStream(Stream);
    StoredWideTableFileName := LoadStrStream(Stream);
    StoredTrackPointLibraryFileName := LoadStrStream(Stream);
    Version := LoadInt32Stream(Stream);
    if Version >= 1 then
    begin
      StoredLODActorAnimationGroupsRuleFileName := LoadStrStream(Stream);
    end;
    if Version >= 2 then
    begin
      StoredSoundManagerFileName := LoadStrStream(Stream);
    end;
    if Version >= 3 then
    begin
      StoredGenTerrainGlobalParamsFileName := LoadStrStream(Stream);
      StoredGenTerrainLocalParamsFileName := LoadStrStream(Stream);
      StoredMapCoverCollectionFileName := LoadStrStream(Stream);
      StoredPatternCollectionFileName := LoadStrStream(Stream);
      StoredTileSeasonLibraryFileName := LoadStrStream(Stream);
      StoredLightPatternsLibraryFileName := LoadStrStream(Stream);
      StoredGlobalMapSettingsFileName := LoadStrStream(Stream);
    end;
    if Version >= 4 then
    begin
      StoredDecalSetListFileName := LoadStrStream(Stream);
      StoredRiverDecalManagerFileName := LoadStrStream(Stream);
    end;
    if Version >= 5 then
    begin
      StoredLocaleTableListFileName := LoadStrStream(Stream);
      StoredWideTableListFileName := LoadStrStream(Stream);
    end;
    if Version >= 6 then
    begin
      StoredPHDRMaterialLibraryFileName := LoadStrStream(Stream);
    end;
    if Version >= 7 then
    begin
      StoredPHDRShaderLibFileName := LoadStrStream(Stream);
    end;
    if Version >= 8 then
    begin
      StoredMapStateMachineFileName := LoadStrStream(Stream);
      StoredMapInitState := LoadStrStream(Stream);
      StoredMapSaveState := LoadStrStream(Stream);
      StoredMapLoadState := LoadStrStream(Stream);
      StoredMapLoadFullState := LoadStrStream(Stream);
      Stream.Read(StoredStateMachineStore, SizeOf(Boolean));
      Stream.Read(StoredStackStore, SizeOf(Boolean));
      Stream.Read(StoredStateMachineReset, SizeOf(Boolean));
      Stream.Read(StoredInfoStructStore, SizeOf(Boolean));
      Stream.Read(StoredInfoStructReset, SizeOf(Boolean));
    end;
    if (LowerCase(StoredDirPath) <> LowerCase(FDirPath)) or
       (LowerCase(StoredFileName) <> LowerCase(FFileName)) or
       (LowerCase(StoredName) <> LowerCase(FName)) then
    begin
      FName := StoredName;
      SetDirPath(StoredDirPath);
      FFileName := StoredFileName;
    end;
    SeekToEndOfStrStream(Stream, 'ResourceEnd');
  end;
end;
{ @end $74F350 }

{ @routine $74F8FC TXResource_SaveToFile }
procedure TXResource.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $74F8FC }

{ @routine $74F95C TXResource_SaveToStream }
procedure TXResource.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    Node := Parser.AddSection(nil, '', '', '');
    Node.WriteAsString('Name', FName);
    Node.WriteAsString('ProfileName', FProfileName);
    Node.WriteAsString('DirPath', FDirPath);
    Node.WriteAsString('RacesFileName', FRacesFileName);
    Node.WriteAsString('TileBlocksLibMatFileName', FTileBlocksLibMatFileName);
    Node.WriteAsString('TileBlockLibraryFileName', FTileBlockLibraryFileName);
    Node.WriteAsString('CliffBlockSetLibraryFileName', FCliffBlockSetLibraryFileName);
    Node.WriteAsString('CliffBlockSetLibraryMaterialsFileName', FCliffBlockSetLibraryMaterialsFileName);
    Node.WriteAsString('WaterLibraryFileName', FWaterLibraryFileName);
    Node.WriteAsString('CoverManagerFileName', FCoverManagerFileName);
    Node.WriteAsString('BloomCollectionFileName', FBloomCollectionFileName);
    Node.WriteAsString('HDRCollectionFileName', FHDRCollectionFileName);
    Node.WriteAsString('TerrainSetLibraryFileName', FTerrainSetlibraryFileName);
    Node.WriteAsString('SeasonSetLibraryFileName', FSeasonSetLibraryFileName);
    Node.WriteAsString('DecalCollectionFileName', FDecalCollectionFileName);
    Node.WriteAsString('DecalCollectionMaterialFileName', FDecalCollectionMaterialFileName);
    Node.WriteAsString('EnvironmentFileName', FEnvironmentFileName);
    Node.WriteAsString('ButtonCollectionFileName', FButtonCollectionFileName);
    Node.WriteAsString('ButtonCollectionMaterialFileName', FButtonCollectionMaterialFileName);
    Node.WriteAsString('CursorsCollectionFileName', FCursorsFileName);
    Node.WriteAsString('FontsCollectionFileName', FFontCollectionFileName);
    Node.WriteAsString('WideFontCollectionFileName', FWideFontCollectionFileName);
    Node.WriteAsString('ProgressBarCollectionFileName', FProgressBarCollectionFileName);
    Node.WriteAsString('SoundManagerFileName', FSoundManagerFileName);
    Node.WriteAsString('SoundLibraryCollectionFileName', FSoundLibraryCollectionFileName);
    Node.WriteAsString('SoundLibraryAmbientName', FSoundLibraryAmbientName);
    Node.WriteAsString('SoundLibraryVolumesName', FSoundLibraryVolumesName);
    Node.WriteAsString('PFXCollectionFileName', FPFXCollectionFileName);
    Node.WriteAsString('PFXSourceLibraryFileName', FPFXSourceLibraryFileName);
    Node.WriteAsString('MaterialLibraryInterfaceCollectionFileName', FMaterialLibraryInterfaceCollectionFileName);
    Node.WriteAsString('LODActorLibraryFileName', FLODActorLibraryFileName);
    Node.WriteAsString('LODActorAnimationGroupsRuleFileName', FLODActorAnimationGroupsRuleFileName);
    Node.WriteAsString('MiniMapFileName', FMiniMapFileName);
    Node.WriteAsString('BaseControlFileName', FBaseControlFileName);
    Node.WriteAsString('GenMapZonesFileName', FGenMapZonesFileName);
    Node.WriteAsString('GenClimaticZonesFileName', FGenClimaticZonesFileName);
    Node.WriteAsString('GenMapObjectsSettingsFileName', FGenMapObjectsSettingsFileName);
    Node.WriteAsString('GenConfigFileName', FGenConfigFileName);
    Node.WriteAsString('TileGroupsFileName', FTileGroupsFileName);
    Node.WriteAsString('TileSubgroupsFileName', FTileSubgroupsFileName);
    Node.WriteAsString('ObjectGroupsFileName', FObjectGroupsFileName);
    Node.WriteAsString('ZoneTilesFileName', FZoneTilesFileName);
    Node.WriteAsString('CastleTypesFileName', FCastleTypesFileName);
    Node.WriteAsString('CastleVariationsFileName', FCastleVariationsFileName);
    Node.WriteAsString('TileCollisionTagCollectionFileName', FTileCollisionTagCollectionFileName);
    Node.WriteAsString('AngleCollisionTagCollectionFileName', FAngleCollisionTagCollectionFileName);
    Node.WriteAsString('PatternCollectionFileName', FPatternCollectionFileName);
    Node.WriteAsString('PatternRootDir', FPatternRootDir);
    Node.WriteAsString('PatternRootExt', FPatternRootExt);
    Node.WriteAsString('TileSeasonLibraryFileName', FTileSeasonLibraryFileName);
    Node.WriteAsString('DecalSetListFileName', FDecalSetListFileName);
    Node.WriteAsString('RiverDecalManagerFileName', FRiverDecalManagerFileName);
    Node.WriteAsString('SelectionBrushFileName', FSelectionBrushFileName);
    Node.WriteAsString('StretchBrushFileName', FStretchBrushFileName);
    Node.WriteAsString('ArrowBrushFileName', FArrowBrushFileName);
    Node.WriteAsString('CameraElasticFileName', FPropertieFileName);
    Node.WriteAsString('ProgressBarLoadName', FProgressBarLoadName);
    Node.WriteAsString('ProgressBarSaveName', FProgressBarSaveName);
    Node.WriteAsString('BrushMaterialLibraryFileName', GetBrushMaterialLibraryFileName);
    Node.WriteAsString('UserStateMachineFileName', GetUserStateMachineFileName);
    Node.WriteAsString('LocaleTableFileName', FLocaleTable.FileName);
    Node.WriteAsString('WideTableFileName', FWideTable.FileName);
    Node.WriteAsString('DMScriptGlobalFileName', FDMScriptGlobalFileName);
    Node.WriteAsString('AnimationsLibraryFileName', FAnimationsLibrary.FileName);
    Node.WriteAsString('TrackPointLibraryFileName', TrackPointPresets.FileName);
    Node.WriteAsString('GenTerrainGlobalParamsFileName', FGenTerrainGlobalParamsFileName);
    Node.WriteAsString('GenTerrainLocalParamsFileName', FGenTerrainLocalParamsFileName);
    Node.WriteAsString('MapCoverCollectionFileName', FMapCoverCollectionFileName);
    Node.WriteAsString('GUITextureLibraryFileName', FGUITextureLibrary.FileName);
    Node.WriteAsString('PFXMaterialLibraryFileName', GetPFXMaterialLibraryFileName);
    Node.WriteAsString('LightShaderFileName', FLightShaderFileName);
    Node.WriteAsString('PreviewVideoLibraryFileName', FPreviewVideoLibraryFileName);
    Node.WriteAsString('LightPatternsLibraryFileName', FLightPatternsLibraryFileName);
    Node.WriteAsString('GlobalMapSettingsFileName', FGlobalMapSettingsFileName);
    Node.WriteAsString('LocaleTableListFileName', FLocaleTableList.FileName);
    Node.WriteAsString('WideTableListFileName', FWideTableList.FileName);
    Node.WriteAsString('PHDRMaterialLibraryFileName', GetPHDRMaterialLibraryFileName);
    Node.WriteAsString('PHDRShaderLibFileName', GetPHDRShaderLibFileName);
    Node.WriteAsString('MapStateMachineFileName', GetMapStateMachineFileName);
    Node.WriteAsString('MapInitState', GetMapInitState);
    Node.WriteAsString('MapSaveState', GetMapSaveState);
    Node.WriteAsString('MapLoadState', GetMapLoadState);
    Node.WriteAsString('MapLoadFullState', GetMapLoadFullState);
    Node.WriteAsBoolean('MapStateMachineStore', GetMapStateMachineStore);
    Node.WriteAsBoolean('MapStackStore', GetMapStackStore);
    Node.WriteAsBoolean('MapStateMachineReset', GetMapStateMachineReset);
    Node.WriteAsBoolean('MapInfoStructStore', GetMapInfoStructStore);
    Node.WriteAsBoolean('MapInfoStructReset', GetMapInfoStructReset);
    Node.WriteAsString('OnLoadScriptFileName', FOnLoadScriptFileName);
    Node.WriteAsString('HelloScreenLocale', FHelloScreenLocale);
    Node.WriteAsString('DisplayMode', cTXDisplayMode[FDisplayMode]);
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;
{ @end $74F95C }

{ @routine $750C1C TXResource_LoadFromFile }
procedure TXResource.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, $20, False);
    try
      LoadFromStream(Stream, True);
    finally
    end;
  end;
end;
{ @end $750C1C }

{ @routine $750C70 TXResource_LoadFromStream }
procedure TXResource.LoadFromStream(Stream: TStream; FreeStream: Boolean);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    if Parser.LoadFromStream(Stream) then
    begin
      if FreeStream then Stream.Free;
      Node := Parser.GetSection(0);
      if Assigned(Node) then
      begin
        FOnLoadScriptFileName := Node.ReadAsString('OnLoadScriptFileName', FOnLoadScriptFileName);
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        gIntRegister0 := ScriptObjToHandle(Node);
        {$ELSE}
        gIntRegister0 := PtrInt(Node);
        {$ENDIF}{$ELSE}
        gIntRegister0 := PtrInt(Node);
        {$ENDIF}
        DMScript.EvaluateFile(FOnLoadScriptFileName);
        gIntRegister0 := 0;
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        UnregisterResourceParserTree(Node);
        {$ENDIF}{$ENDIF}
        FName := Node.ReadAsString('Name', FName);
        FProfileName := Node.ReadAsString('ProfileName', FProfileName);
        FDirPath := Node.ReadAsString('DirPath', FDirPath);
        FRacesFileName := Node.ReadAsString('RacesFileName', FRacesFileName);
        FTileBlocksLibMatFileName := Node.ReadAsString('TileBlocksLibMatFileName', FTileBlocksLibMatFileName);
        FTileBlockLibraryFileName := Node.ReadAsString('TileBlockLibraryFileName', FTileBlockLibraryFileName);
        FCliffBlockSetLibraryFileName := Node.ReadAsString('CliffBlockSetLibraryFileName', FCliffBlockSetLibraryFileName);
        FCliffBlockSetLibraryMaterialsFileName := Node.ReadAsString('CliffBlockSetLibraryMaterialsFileName', FCliffBlockSetLibraryMaterialsFileName);
        FWaterLibraryFileName := Node.ReadAsString('WaterLibraryFileName', FWaterLibraryFileName);
        FCoverManagerFileName := Node.ReadAsString('CoverManagerFileName', FCoverManagerFileName);
        FBloomCollectionFileName := Node.ReadAsString('BloomCollectionFileName', FBloomCollectionFileName);
        FHDRCollectionFileName := Node.ReadAsString('HDRCollectionFileName', FHDRCollectionFileName);
        FTerrainSetlibraryFileName := Node.ReadAsString('TerrainSetLibraryFileName', FTerrainSetlibraryFileName);
        FSeasonSetLibraryFileName := Node.ReadAsString('SeasonSetLibraryFileName', FSeasonSetLibraryFileName);
        FDecalCollectionFileName := Node.ReadAsString('DecalCollectionFileName', FDecalCollectionFileName);
        FDecalCollectionMaterialFileName := Node.ReadAsString('DecalCollectionMaterialFileName', FDecalCollectionMaterialFileName);
        FEnvironmentFileName := Node.ReadAsString('EnvironmentFileName', FEnvironmentFileName);
        FButtonCollectionFileName := Node.ReadAsString('ButtonCollectionFileName', FButtonCollectionFileName);
        FButtonCollectionMaterialFileName := Node.ReadAsString('ButtonCollectionMaterialFileName', FButtonCollectionMaterialFileName);
        FCursorsFileName := Node.ReadAsString('CursorsCollectionFileName', FCursorsFileName);
        FFontCollectionFileName := Node.ReadAsString('FontsCollectionFileName', FFontCollectionFileName);
        FWideFontCollectionFileName := Node.ReadAsString('WideFontCollectionFileName', FWideFontCollectionFileName);
        FProgressBarCollectionFileName := Node.ReadAsString('ProgressBarCollectionFileName', FProgressBarCollectionFileName);
        FSoundManagerFileName := Node.ReadAsString('SoundManagerFileName', FSoundManagerFileName);
        FSoundLibraryCollectionFileName := Node.ReadAsString('SoundLibraryCollectionFileName', FSoundLibraryCollectionFileName);
        FSoundLibraryAmbientName := Node.ReadAsString('SoundLibraryAmbientName', FSoundLibraryAmbientName);
        FSoundLibraryVolumesName := Node.ReadAsString('SoundLibraryVolumesName', FSoundLibraryVolumesName);
        FPFXCollectionFileName := Node.ReadAsString('PFXCollectionFileName', FPFXCollectionFileName);
        FPFXSourceLibraryFileName := Node.ReadAsString('PFXSourceLibraryFileName', FPFXSourceLibraryFileName);
        FMaterialLibraryInterfaceCollectionFileName := Node.ReadAsString('MaterialLibraryInterfaceCollectionFileName', FMaterialLibraryInterfaceCollectionFileName);
        FLODActorLibraryFileName := Node.ReadAsString('LODActorLibraryFileName', FLODActorLibraryFileName);
        FLODActorAnimationGroupsRuleFileName := Node.ReadAsString('LODActorAnimationGroupsRuleFileName', FLODActorAnimationGroupsRuleFileName);
        FMiniMapFileName := Node.ReadAsString('MiniMapFileName', FMiniMapFileName);
        FBaseControlFileName := Node.ReadAsString('BaseControlFileName', FBaseControlFileName);
        FGenMapZonesFileName := Node.ReadAsString('GenMapZonesFileName', FGenMapZonesFileName);
        FGenClimaticZonesFileName := Node.ReadAsString('GenClimaticZonesFileName', FGenClimaticZonesFileName);
        FGenMapObjectsSettingsFileName := Node.ReadAsString('GenMapObjectsSettingsFileName', FGenMapObjectsSettingsFileName);
        FGenConfigFileName := Node.ReadAsString('GenConfigFileName', FGenConfigFileName);
        FTileGroupsFileName := Node.ReadAsString('TileGroupsFileName', FTileGroupsFileName);
        FTileSubgroupsFileName := Node.ReadAsString('TileSubgroupsFileName', FTileSubgroupsFileName);
        FGenMapZonesFileName := Node.ReadAsString('GenMapZonesFileName', FGenMapZonesFileName);
        FGenClimaticZonesFileName := Node.ReadAsString('GenClimaticZonesFileName', FGenClimaticZonesFileName);
        FGenMapObjectsSettingsFileName := Node.ReadAsString('GenMapObjectsSettingsFileName', FGenMapObjectsSettingsFileName);
        FGenConfigFileName := Node.ReadAsString('GenConfigFileName', FGenConfigFileName);
        FTileGroupsFileName := Node.ReadAsString('TileGroupsFileName', FTileGroupsFileName);
        FTileSubgroupsFileName := Node.ReadAsString('TileSubgroupsFileName', FTileSubgroupsFileName);
        FObjectGroupsFileName := Node.ReadAsString('ObjectGroupsFileName', FObjectGroupsFileName);
        FZoneTilesFileName := Node.ReadAsString('ZoneTilesFileName', FZoneTilesFileName);
        FGenTerrainGlobalParamsFileName := Node.ReadAsString('GenTerrainGlobalParamsFileName', FGenTerrainGlobalParamsFileName);
        FGenTerrainLocalParamsFileName := Node.ReadAsString('GenTerrainLocalParamsFileName', FGenTerrainLocalParamsFileName);
        FMapCoverCollectionFileName := Node.ReadAsString('MapCoverCollectionFileName', FMapCoverCollectionFileName);
        if Trim(FGenTerrainGlobalParamsFileName) = '' then FGenTerrainGlobalParamsFileName := '.\data\generator\globalparams.cfg';
        if Trim(FGenTerrainLocalParamsFileName) = '' then FGenTerrainLocalParamsFileName := '.\data\generator\localparams.cfg';
        if Trim(FMapCoverCollectionFileName) = '' then FMapCoverCollectionFileName := '.\data\generator\mapcover.cfg';
        FCastleTypesFileName := Node.ReadAsString('CastleTypesFileName', FCastleTypesFileName);
        FCastleVariationsFileName := Node.ReadAsString('CastleVariationsFileName', FCastleVariationsFileName);
        FTileCollisionTagCollectionFileName := Node.ReadAsString('TileCollisionTagCollectionFileName', FTileCollisionTagCollectionFileName);
        FAngleCollisionTagCollectionFileName := Node.ReadAsString('AngleCollisionTagCollectionFileName', FAngleCollisionTagCollectionFileName);
        FPatternCollectionFileName := Node.ReadAsString('PatternCollectionFileName', FPatternCollectionFileName);
        FPatternRootDir := Node.ReadAsString('PatternRootDir', cSPatternRootDir);
        FPatternRootExt := Node.ReadAsString('PatternRootExt', cSPatternRootExt);
        FTileSeasonLibraryFileName := Node.ReadAsString('TileSeasonLibraryFileName', FTileSeasonLibraryFileName);
        FDecalSetListFileName := Node.ReadAsString('DecalSetListFileName', FDecalSetListFileName);
        FRiverDecalManagerFileName := Node.ReadAsString('RiverDecalManagerFileName', FRiverDecalManagerFileName);
        if Trim(FPatternCollectionFileName) = '' then FPatternCollectionFileName := '.\data\pattern\pattern.cfg';
        if Trim(FPatternRootDir) = '' then FPatternRootDir := '.\data\pattern\';
        if Trim(FPatternRootExt) = '' then FPatternRootExt := '.pattern';
        if Trim(FTileSeasonLibraryFileName) = '' then FTileSeasonLibraryFileName := '.\data\tileseason\tileseason.cfg';
        FPreviewVideoLibraryFileName := Node.ReadAsString('PreviewVideoLibraryFileName', FPreviewVideoLibraryFileName);
        SetBrushMaterialLibraryFileName(Node.ReadAsString('BrushMaterialLibraryFileName', GetBrushMaterialLibraryFileName));
        SetPFXMaterialLibraryFileName(Node.ReadAsString('PFXMaterialLibraryFileName', GetPFXMaterialLibraryFileName));
        SetSelectionBrushFileName(Node.ReadAsString('SelectionBrushFileName', FSelectionBrushFileName));
        SetStretchBrushFileName(Node.ReadAsString('StretchBrushFileName', FStretchBrushFileName));
        SetArrowBrushFileName(Node.ReadAsString('ArrowBrushFileName', FArrowBrushFileName));
        SetCameraElasticFileName(Node.ReadAsString('CameraElasticFileName', FPropertieFileName));
        FProgressBarLoadName := Node.ReadAsString('ProgressBarLoadName', FProgressBarLoadName);
        FProgressBarSaveName := Node.ReadAsString('ProgressBarSaveName', FProgressBarSaveName);
        SetUserStateMachineFileName(Node.ReadAsString('UserStateMachineFileName', GetUserStateMachineFileName));
        SetLocaleTableFileName(Node.ReadAsString('LocaleTableFileName', FLocaleTable.FileName));
        SetWideTableFileName(Node.ReadAsString('WideTableFileName', FWideTable.FileName));
        FDMScriptGlobalFileName := Node.ReadAsString('DMScriptGlobalFileName', FDMScriptGlobalFileName);
        TrackPointPresets.LoadFromFile(Node.ReadAsString('TrackPointLibraryFileName', ''));
        FAnimationsLibrary.LoadFromFile(Node.ReadAsString('AnimationsLibraryFileName', ''));
        SetLightShaderFileName(Node.ReadAsString('LightShaderFileName', ''));
        FLightPatternsLibraryFileName := Node.ReadAsString('LightPatternsLibraryFileName', FLightPatternsLibraryFileName);
        FGlobalMapSettingsFileName := Node.ReadAsString('GlobalMapSettingsFileName', FGlobalMapSettingsFileName);
        SetLocaleTableListFileName(Node.ReadAsString('LocaleTableListFileName', FLocaleTableList.FileName));
        SetWideTableListFileName(Node.ReadAsString('WideTableListFileName', FWideTableList.FileName));
        SetPHDRMaterialLibraryFileName(Node.ReadAsString('PHDRMaterialLibraryFileName', GetPHDRMaterialLibraryFileName));
        SetPHDRShaderLibFileName(Node.ReadAsString('PHDRShaderLibFileName', GetPHDRShaderLibFileName));
        FObjectGroupsFileName := Node.ReadAsString('ObjectGroupsFileName', FObjectGroupsFileName);
        SetMapStateMachineFileName(Node.ReadAsString('MapStateMachineFileName', GetMapStateMachineFileName));
        SetMapInitState(Node.ReadAsString('MapInitState', GetMapInitState));
        SetMapSaveState(Node.ReadAsString('MapSaveState', GetMapSaveState));
        SetMapLoadState(Node.ReadAsString('MapLoadState', GetMapLoadState));
        SetMapLoadFullState(Node.ReadAsString('MapLoadFullState', GetMapLoadFullState));
        SetMapStateMachineStore(Node.ReadAsBoolean('MapStateMachineStore', GetMapStateMachineStore));
        SetMapStackStore(Node.ReadAsBoolean('MapStackStore', GetMapStackStore));
        SetMapStateMachineReset(Node.ReadAsBoolean('MapStateMachineReset', GetMapStateMachineReset));
        SetMapInfoStructStore(Node.ReadAsBoolean('MapInfoStructStore', GetMapInfoStructStore));
        SetMapInfoStructReset(Node.ReadAsBoolean('MapInfoStructReset', GetMapInfoStructReset));
        FHelloScreenLocale := Node.ReadAsString('HelloScreenLocale', FHelloScreenLocale);
        FDisplayMode := TXDisplayMode(GetEnumByName(cTXDisplayMode, Node.ReadAsString('DisplayMode', ''), Ord(dmUndef)));
        FTileBlockLibrary.TileBlocksLibMatFileName := FDirPath + FTileBlocksLibMatFileName;
        FTileBlockLibrary.LoadFromFile(FDirPath + FTileBlockLibraryFileName, False);
        FCliffBlockSetLibrary.LoadLibMatsFromFile(FDirPath + FCliffBlockSetLibraryMaterialsFileName);
        FCliffBlockSetLibrary.LoadCliffBlockSetsFromFile(FDirPath + FCliffBlockSetLibraryFileName);
        if (GetMap <> nil) then
          TXWaterManager(TXMap(GetMap).WaterManager).LoadFromFile(FDirPath + FWaterLibraryFileName);
        if (GetMap <> nil) then
          TXCoverManager(TXMap(GetMap).CoverManager).LoadFromTextFile(FDirPath + FCoverManagerFileName);
        if (GetMap <> nil) then
          TXPHDRCollection(TXMap(GetMap).PHDRCollection).LoadFromFile(FDirPath + FBloomCollectionFileName);
        FTerrainSetlibrary.SetCliffBlockSetLibrary(FCliffBlockSetLibrary);
        FTerrainSetlibrary.SetTileBlockLibrary(FTileBlockLibrary);
        FTerrainSetlibrary.LoadFromFile(FDirPath + FTerrainSetlibraryFileName);
        FSeasonSetLibrary.SetTerrainSetLibrary(FTerrainSetlibrary);
        FSeasonSetLibrary.LoadFromFile(FDirPath + FSeasonSetLibraryFileName);
        if (GetMap <> nil) then
          TXMap(GetMap).SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
        FRaces.LoadFromFile(FDirPath + FRacesFileName);
        TXMaterialLibraryInterface(Decals.MaterialLibraryInterface).LoadFromFile(FDirPath + FDecalCollectionMaterialFileName);
        Decals.LoadFromFile(FDirPath + FDecalCollectionFileName);
        if (GetTerrain <> nil) then
          Decals.HeightField := GetTerrain.FHeightField;
        if (GetDecalManager <> nil) then
          GetDecalManager.SetDecalCollection(Decals);
        GetEnvironment.LoadFromFile(FDirPath + FEnvironmentFileName);
        FGUITextureLibrary.LoadFromFile(Node.ReadAsString('GUITextureLibraryFileName', ''));
        FButtonCollection.LoadFromFile(FDirPath + FButtonCollectionFileName);
        TXMaterialLibraryInterface(FButtonCollection.MaterialLibraryInterface).LoadFromFile(FDirPath + FButtonCollectionMaterialFileName);
        FCursorsCollection.LoadFromFile(FDirPath + FCursorsFileName);
        FFontCollection.LoadFromFile(FDirPath + FFontCollectionFileName);
        FWideFontCollection.LoadFromFile(FDirPath + FWideFontCollectionFileName);
        FProgressBarCollection.LoadFromFile(FDirPath + FProgressBarCollectionFileName);
        if (GetMap <> nil) then
        begin
          TXMap(GetMap).FLoadProgressBarActiveIndex := FProgressBarCollection.IndexByName(FProgressBarLoadName);
          TXMap(GetMap).FSaveProgressBarActiveIndex := FProgressBarCollection.IndexByName(FProgressBarSaveName);
        end;
        TXSoundManager(TXProject(FProject).FSoundManager).LoadFromFile(FSoundManagerFileName);
        FSoundLibraryCollection.LoadFromFile(FDirPath + FSoundLibraryCollectionFileName);
        SetSoundLibraryAmbientName(FSoundLibraryAmbientName);
        SetSoundLibraryVolumesName(FSoundLibraryVolumesName);
        FParticleFX.LoadFromFile(FDirPath + FPFXCollectionFileName);
        FPFXSourceLibrary.LoadFromFile(FDirPath + FPFXSourceLibraryFileName);
        FMaterialLibraryInterfaceCollection.LoadFromFile(FDirPath + FMaterialLibraryInterfaceCollectionFileName);
        FLODActorLibrary.LoadAAGroupsFromFile(FDirPath + FLODActorAnimationGroupsRuleFileName);
        FLODActorLibrary.LoadFromFile(FDirPath + FLODActorLibraryFileName);
        FLODActorLibrary.ReindexingAAGroups;
        FMiniMap.LoadFromFile(FDirPath + FMiniMapFileName);
        FBaseControl.LoadFromFile(FDirPath + FBaseControlFileName);
        FTileCollisionTagCollection.LoadFromFile(FDirPath + FTileCollisionTagCollectionFileName);
        FAngleCollisionTagCollection.LoadFromFile(FDirPath + FAngleCollisionTagCollectionFileName);
        FPatternCollection.FRootDir := FPatternRootDir;
        FPatternCollection.FRootExt := FPatternRootExt;
        FPatternCollection.LoadFromFile(FDirPath + FPatternCollectionFileName);
        FTileSeasonLibrary.LoadFromFile(FDirPath + FTileSeasonLibraryFileName);
        TXDecalSetList(GetDecalSetManager.DecalSetList).LoadFromFile(FDirPath + FDecalSetListFileName);
        TXRiverDecalSetList(GetDecalSetManager.RiverDecalSetList).LoadFromFile(FDirPath + FRiverDecalManagerFileName);
        TXCastleCollection(TXWallConstructor(TXProject(FProject).WallConstructor).CastleTypes).LoadFromFile(FDirPath + FCastleTypesFileName);
        TXCastleCollection(TXWallConstructor(TXProject(FProject).WallConstructor).CastleTypes).LoadVariationsFromFile(FDirPath + FCastleVariationsFileName);
        TXGlobalParams(TXMapGenerator(TXProject(FProject).MapGen).GlobalParams).LoadFromFile(FDirPath + FGenTerrainGlobalParamsFileName);
        TXTerrainLocalParamsCollection(TXMapGenerator(TXProject(FProject).MapGen).TerrainParamsCollection).LoadFromFile(FDirPath + FGenTerrainLocalParamsFileName);
        TXClimaticZonesCollection(TXMapGenerator(TXProject(FProject).MapGen).ClimaticZonesCollection).LoadFromFile(FDirPath + FMapCoverCollectionFileName);
        FLightPatternsLibrary.LoadFromFile(FDirPath + FLightPatternsLibraryFileName);
        TXGlobalMapGenerator(TXProject(FProject).GlobalMapGen).LoadFromFile(FDirPath + FGlobalMapSettingsFileName);
        TOSWBaseGuiTextControl(GetRenderTree.PerfView).SetBitmapFont(FFontCollection.GetFontItem(0).Font);
        TOSWBaseGuiTextControl(GetRenderTree.PerfViewRender).SetBitmapFont(FFontCollection.GetFontItem(0).Font);
        TOSWBaseGuiTextControl(GetRenderTree.PerfViewProgress).SetBitmapFont(FFontCollection.GetFontItem(0).Font);
        FWideFontCollection.MinCharCode := FWideTable.MinCharCode;
        FWideFontCollection.MaxCharCode := FWideTable.MaxCharCode;
      end;
    end;
    Parser.Free;
  end;
end;
{ @end $750C70 }

{ @routine $753160 TXResource_ReloadTiles }
procedure TXResource.ReloadTiles(MaterialsOnly: Boolean);
begin
  try
    if MaterialsOnly then
      FTileBlockLibrary.InitGLMaterials
    else
    begin
      FTileBlockLibrary.TileBlocksLibMatFileName := FDirPath + FTileBlocksLibMatFileName;
      FTileBlockLibrary.LoadFromFile(FDirPath + FTileBlockLibraryFileName, False);
      FCliffBlockSetLibrary.LoadLibMatsFromFile(FDirPath + FCliffBlockSetLibraryMaterialsFileName);
      FCliffBlockSetLibrary.LoadCliffBlockSetsFromFile(FDirPath + FCliffBlockSetLibraryFileName);
      FTerrainSetLibrary.SetCliffBlockSetLibrary(FCliffBlockSetLibrary);
      FTerrainSetLibrary.SetTileBlockLibrary(FTileBlockLibrary);
      FTerrainSetLibrary.LoadFromFile(FDirPath + FTerrainSetLibraryFileName);
      FSeasonSetLibrary.SetTerrainSetLibrary(FTerrainSetLibrary);
      FSeasonSetLibrary.LoadFromFile(FDirPath + FSeasonSetLibraryFileName);
      if GetMap <> nil then TXMap(GetMap).SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
    end;
  except
  end;
end;
{ @end $753160 }

{ @routine $7532AC TXResource_ResetResource }
procedure TXResource.ResetResource;
begin
  FCliffBlockSetLibrary.Unload;
  FCliffBlockSetLibrary.ClearCliffBlockSets;
  FCliffBlockSetLibrary.ClearMaterials;
  FTileBlockLibrary.Unload;
  FTileBlockLibrary.Clear;
  if GetMap <> nil then
  begin
    TXMap(GetMap).WaterManager.Collection.Clear;
    TXMap(GetMap).WaterManager.Collection.Materials.Materials.Clear;
    TXMap(GetMap).WaterManager.Reset;
  end;
  if GetMap <> nil then
  begin
    TXCoverManager(TXMap(GetMap).CoverManager).Meshes.Clear;
    TXCoverManager(TXMap(GetMap).CoverManager).Materials.Materials.Clear;
    TXCoverManager(TXMap(GetMap).CoverManager).Covers.Clear;
  end;
  FTerrainSetlibrary.SetCliffBlockSetLibrary(FCliffBlockSetLibrary);
  FTerrainSetlibrary.SetTileBlockLibrary(FTileBlockLibrary);
  FTerrainSetlibrary.Clear;
  FSeasonSetLibrary.Clear;
  FSeasonSetLibrary.SetTerrainSetLibrary(FTerrainSetlibrary);
  if GetMap <> nil then TXMap(GetMap).SetSeasonSet(FSeasonSetLibrary.GetDefaultSet);
  FRaces.ClearRaces;
  Decals.Clear;
  Decals.MaterialLibraryInterface.Clear;
  if GetTerrain <> nil then Decals.HeightField := GetTerrain.FHeightField;
  if GetEnvironment <> nil then GetEnvironment.PrepareData;
  FButtonCollection.Clear;
  TXMaterialLibraryInterface(FButtonCollection.MaterialLibraryInterface).Clear;
  FCursorsCollection.Clear;
  FFontCollection.Clear;
  FWideFontCollection.Clear;
  FProgressBarCollection.Clear;
  FSoundLibraryCollection.Clear;
  FParticleFX.Clear;
  FPFXSourceLibrary.Clear;
  FLODActorLibrary.Unload;
  FLODActorLibrary.Clear;
  FMaterialLibraryInterfaceCollection.UnloadColMatLib;
  FMaterialLibraryInterfaceCollection.Clear;
  FPatternCollection.Clear;
  FTileSeasonLibrary.Clear;
  FTileCollisionTagCollection.Clear;
  FAngleCollisionTagCollection.Clear;
  FBrushMaterialLibrary.Clear;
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
  FPropertieFileName := '';
  FProgressBarLoadName := '';
  FProgressBarSaveName := '';
  FLocaleTable.FileName := '';
  FWideTable.FileName := '';
  FLocaleTableList.FileName := '';
  FWideTableList.FileName := '';
  FLightShaderFileName := '';
  FAnimationsLibrary.Clear;
  FAnimationsLibrary.FileName := '';
  TrackPointPresets.Clear;
  TrackPointPresets.FileName := '';
  FGUITextureLibrary.Clear;
  FPFXMaterialLibrary.Clear;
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
  FDisplayMode := dmUndef;
  FLocaleTable.Clear;
  FWideTable.Clear;
  FLocaleTableList.Clear;
  FWideTableList.Clear;
end;
{ @end $7532AC }

{ @routine $7537F8 TXResource_SetDirPath }
procedure TXResource.SetDirPath(const Value: AnsiString);
begin
  FDirPath := Value;
end;
{ @end $7537F8 }

{ @routine $75380C TXResource_GetMap }
function TXResource.GetMap: TObject;
begin
  Result := TXProject(FProject).FMap;
end;
{ @end $75380C }

{ @routine $753814 TXResource_GetRender }
function TXResource.GetRender: TXRender;
begin
  Result := TXProject(FProject).GetRender;
end;
{ @end $753814 }

{ @routine $753820 TXResource_GetRenderTree }
function TXResource.GetRenderTree: TXRenderTree;
begin
  Result := TXProject(FProject).RenderTree;
end;
{ @end $753820 }

{ @routine $75382C TXResource_GetTerrain }
function TXResource.GetTerrain: TXTerrain;
begin
  Result := TXProject(FProject).GetTerrain;
end;
{ @end $75382C }

{ @routine $753838 TXResource_GetDecalManager }
function TXResource.GetDecalManager: TXDecalManager;
begin
  Result := TXProject(FProject).GetDecalManager;
end;
{ @end $753838 }

{ @routine $753844 TXResource_GetSceneCliffCollection }
function TXResource.GetSceneCliffCollection: TXDummyCollection;
begin
  Result := GetRenderTree.SceneCliffCollection;
end;
{ @end $753844 }

{ @routine $753858 TXResource_GetSceneObjectCollection }
function TXResource.GetSceneObjectCollection: TXDummyCollection;
begin
  Result := TXDummyCollection(GetRenderTree.SceneObjectCollection);
end;
{ @end $753858 }

{ @routine $75386C TXResource_GetEnvironment }
function TXResource.GetEnvironment: TXEnvironment;
begin
  Result := GetRenderTree.Environment;
end;
{ @end $75386C }

{ @routine $753880 TXResource_GetScene }
function TXResource.GetScene: TOSWScene;
begin
  Result := GetRender.Scene;
end;
{ @end $753880 }

procedure TXResource.SetCursorsCollection(Value: TXCursorsCollection);
begin
  FCursorsCollection.Assign(Value);
end;

{ @routine $753890 TXResource_SetCursorsCollectionFileName }
procedure TXResource.SetCursorsCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FCursorsCollection.LoadFromFile(FDirPath + Value);
    FCursorsFileName := Value;
  end;
end;
{ @end $753890 }

procedure TXResource.SetFontCollection(Value: TXFontCollection);
begin
  FFontCollection.Assign(Value);
end;

{ @routine $753914 TXResource_SetFontCollectionFileName }
procedure TXResource.SetFontCollectionFileName(const Val: AnsiString);
begin
  if FileStreamExists(FDirPath + Val) then
  begin
    FFontCollection.LoadFromFile(FDirPath + Val);
    FFontCollectionFileName := Val;
  end;
end;
{ @end $753914 }

procedure TXResource.SetWideFontCollection(Value: TXWideFontCollection);
begin
  FWideFontCollection.Assign(Value);
end;

{ @routine $753998 TXResource_SetWideFontCollectionFileName }
procedure TXResource.SetWideFontCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FWideFontCollection.LoadFromFile(FDirPath + Value);
    FWideFontCollectionFileName := Value;
  end;
end;
{ @end $753998 }

{ @routine $753A1C TXResource_GetCursorLayer }
function TXResource.GetCursorLayer: TXCursorLayer;
begin
  if Assigned(FProject) then Result := TXProject(FProject).GetCursorLayer else Result := nil;
end;
{ @end $753A1C }

{ @routine $753A30 TXResource_SetProgressBarCollectionFileName }
procedure TXResource.SetProgressBarCollectionFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FProgressBarCollection.LoadFromFile(FDirPath + Value);
    FProgressBarCollectionFileName := Value;
  end;
end;
{ @end $753A30 }

{ @routine $753AB4 TXResource_SetSelectionBrushFileName }
procedure TXResource.SetSelectionBrushFileName(const Value: AnsiString);
begin
  GetRenderTree.FSelectionBrush.LoadFromFile(Value);
  FSelectionBrushFileName := Value;
end;
{ @end $753AB4 }

{ @routine $753AE0 TXResource_SetArrowBrushFileName }
procedure TXResource.SetArrowBrushFileName(const Value: AnsiString);
begin
  FArrowBrushFileName := Value;
  GetRenderTree.FArrowBrush.LoadFromFile(Value);
end;
{ @end $753AE0 }

{ @routine $753B0C TXResource_SetStretchBrushFileName }
procedure TXResource.SetStretchBrushFileName(const Value: AnsiString);
begin
  FStretchBrushFileName := Value;
  GetRenderTree.FStretchBrush.LoadFromFile(Value);
end;
{ @end $753B0C }

{ @routine $753B38 TXResource_SetCameraElasticFileName }
procedure TXResource.SetCameraElasticFileName(const Sfilename: AnsiString);
begin
  FPropertieFileName := Sfilename;
  if TXProject(FProject).Camera <> nil then
    TXProject(FProject).Camera.LoadFromFile(Sfilename);
end;
{ @end $753B38 }

{ @routine $753B6C TXResource_GetBrushMaterialLibraryFileName }
function TXResource.GetBrushMaterialLibraryFileName: AnsiString;
begin
  Result := FBrushMaterialLibrary.GetFileNameMaterialLibrary;
end;
{ @end $753B6C }

{ @routine $753B84 TXResource_SetBrushMaterialLibraryFileName }
procedure TXResource.SetBrushMaterialLibraryFileName(const Value: AnsiString);
begin
  FBrushMaterialLibrary.SetFileNameMaterialLibrary(Value);
end;
{ @end $753B84 }

{ @routine $753B90 TXResource_SetUserStateMachineFileName }
procedure TXResource.SetUserStateMachineFileName(const Value: AnsiString);
begin
  if not SameText(Value, GetUserStateMachineFileName) then
    TXProject(FProject).FUserProfile.FStateMachine.LoadFromTextFile(Value);
end;
{ @end $753B90 }

{ @routine $753BF8 TXResource_GetUserStateMachineFileName }
function TXResource.GetUserStateMachineFileName: AnsiString;
begin
  Result := TXProject(FProject).FUserProfile.FStateMachine.FFileScript;
end;
{ @end $753BF8 }

{ @routine $753C18 TXResource_SetLocaleTableListFileName }
procedure TXResource.SetLocaleTableListFileName(const Val: AnsiString);
begin
  if FileStreamExists(FDirPath + Val) then
  begin
    FLocaleTableList.FileName := Val;
    FLocaleTableList.LoadFromTextFile(FDirPath + Val);
  end;
end;
{ @end $753C18 }

{ @routine $753CA0 TXResource_GetLocaleTableListFileName }
function TXResource.GetLocaleTableListFileName: AnsiString;
begin
  Result := FLocaleTableList.FileName;
end;
{ @end $753CA0 }

{ @routine $753CBC TXResource_SetLocaleTableFileName }
procedure TXResource.SetLocaleTableFileName(const Val: AnsiString);
begin
  if FileStreamExists(FDirPath + Val) then
  begin
    FLocaleTable.FileName := Val;
    FLocaleTable.LoadFromFile(FDirPath + Val);
  end;
end;
{ @end $753CBC }

{ @routine $753D44 TXResource_GetLocaleTableFileName }
function TXResource.GetLocaleTableFileName: AnsiString;
begin
  Result := FLocaleTable.FileName;
end;
{ @end $753D44 }

{ @routine $753D60 TXResource_SetWideTableListFileName }
procedure TXResource.SetWideTableListFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FWideTableList.FileName := Value;
    FWideTableList.LoadFromTextFile(FDirPath + Value);
  end;
end;
{ @end $753D60 }

{ @routine $753DE8 TXResource_GetWideTableListFileName }
function TXResource.GetWideTableListFileName: AnsiString;
begin
  Result := FWideTableList.FileName;
end;
{ @end $753DE8 }

{ @routine $753E04 TXResource_SetWideTableFileName }
procedure TXResource.SetWideTableFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    FWideTable.FileName := Value;
    FWideTable.LoadFromFile(FDirPath + Value);
  end;
end;
{ @end $753E04 }

{ @routine $753E8C TXResource_GetWideTableFileName }
function TXResource.GetWideTableFileName: AnsiString;
begin
  Result := FWideTable.FileName;
end;
{ @end $753E8C }

{ @routine $753EA8 TXResource_SetLightShaderFileName }
procedure TXResource.SetLightShaderFileName(const Value: AnsiString);
begin
  if FProject <> nil then
  begin
    FLightShaderFileName := Value;
    TXProject(FProject).RenderTree.FShadowMap.LightShader.LoadFromFile(FLightShaderFileName);
  end;
end;
{ @end $753EA8 }

{ @routine $753EE4 TXResource_GetPFXMaterialLibraryFileName }
function TXResource.GetPFXMaterialLibraryFileName: AnsiString;
begin
  Result := FPFXMaterialLibrary.GetFileNameMaterialLibrary;
end;
{ @end $753EE4 }

{ @routine $753EFC TXResource_SetPFXMaterialLibraryFileName }
procedure TXResource.SetPFXMaterialLibraryFileName(const Value: AnsiString);
begin
  FPFXMaterialLibrary.SetFileNameMaterialLibrary(Value);
end;
{ @end $753EFC }

{ @routine $753F08 TXResource_GetPHDRMaterialLibraryFileName }
function TXResource.GetPHDRMaterialLibraryFileName: AnsiString;
begin
  Result := TXProject(FProject).RenderTree.PHDR.FVertexFileName;
end;
{ @end $753F08 }

{ @routine $753F2C TXResource_SetPHDRMaterialLibraryFileName }
procedure TXResource.SetPHDRMaterialLibraryFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    TXProject(FProject).RenderTree.PHDR.MaterialLibrary.LoadFromTextFile(FDirPath + Value);
    TXProject(FProject).RenderTree.PHDR.FVertexFileName := Value;
  end;
end;
{ @end $753F2C }

{ @routine $753FC8 TXResource_GetPHDRShaderLibFileName }
function TXResource.GetPHDRShaderLibFileName: AnsiString;
begin
  Result := TXProject(FProject).RenderTree.PHDR.FFragmentFileName;
end;
{ @end $753FC8 }

{ @routine $753FEC TXResource_SetPHDRShaderLibFileName }
procedure TXResource.SetPHDRShaderLibFileName(const Value: AnsiString);
begin
  if FileStreamExists(FDirPath + Value) then
  begin
    TXProject(FProject).RenderTree.PHDR.LoadShaderLibFromFile(FDirPath + Value);
    TXProject(FProject).RenderTree.PHDR.FFragmentFileName := Value;
  end;
end;
{ @end $753FEC }

{ @routine $754088 TXResource_UnloadTextures }
procedure TXResource.UnloadTextures(Full: Boolean);
var
  Context: TOSWContext;
begin
  try
    Context := nil;
    if Full and (GetScene <> nil) and (GetScene.CurrentBuffer <> nil) then
    begin
      if CurrentOSWContext = nil then Context := GetScene.CurrentBuffer.RenderingContext;
      if Context <> nil then Context.Activate;
    end;
    FButtonCollection.MaterialLibraryInterface.UnloadTex;
    FTileBlockLibrary.UnloadLibMats;
    Decals.MaterialLibraryInterface.UnloadTex;
    FMaterialLibraryInterfaceCollection.UnloadColTex;
    if GetEnvironment.GetLensFlareTextured then
      GetEnvironment.TexturedFlare.PrepareTextures;
    GetEnvironment.MoonFlare.PrepareTextures;
    TXCoverManager(TXProject(FProject).FMap.CoverManager).Materials.DestroyHandles;
    GetEnvironment.Sky.Material.MaterialLibrary.DestroyHandles;
    FLODActorLibrary.DestroyImposterHandles;
    FBrushMaterialLibrary.MaterialLibrary.DestroyHandles;
    if Full and (Context <> nil) then Context.Deactivate;
  except
  end;
end;
{ @end $754088 }

// @unit-initialization $7541DC
// @unit-finalization $7541AC
initialization
finalization
end.

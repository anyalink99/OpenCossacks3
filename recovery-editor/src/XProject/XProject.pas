unit XProject;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWPersistentClasses, OSWSerializer, OSWScene, OSWCadencer, XTypes,
  XSpacePartition, XTerrain, XDecal, XStateMachineLibrary, XRace, XCamera, XDateTimeManager, XGui, XCameraTrack,
  XPlayer, XAIRegion, XViewer, XCursor, XEnvironment, XSound, XRenderer, XManager, XDecalSet, XGlobalMap, XResource,
  XTrigger, XMap, XMapGenerator, XRecordManager, XUserProfile, XWallConstructor;

type
  TXProject = class;

  { InstanceSize 468 }
  TXProject = class(TComponent)
  public
    CursorPos: TPoint; // +30
    FProjectName: string; // +38
    FStartMapFile: string; // +3C
    FMapName: string; // +40
    FMapDescription: string; // +44
    FPatternPlayerName: string; // +48
    FMachineLibrary: TXStateMachineLibrary; // +4C
    FResource: TXResource; // +50
    FViewer: TXViewer; // +54
    FRender: TXRender; // +58
    FMap: TXMap; // +5C
    FPlayers: TXPlayers; // +60
    FEditManager: TXEditManager; // +64
    FGameManager: TXGameManager; // +68
    FRecordManager: TXRecordManager; // +6C
    FCadencer: TOSWCadencer; // +70
    FMode: TXProjectMode; // +74
    FFileNameProject: string; // +78
    FFileNameGameMap: string; // +7C
    FVersion: string; // +80
    FMapCoreVersion: Integer; // +84
    FSoundManager: TXSoundManager; // +88
    FMouseDeltaX: Integer; // +8C
    FMouseDeltaY: Integer; // +90
    FMouseX: Integer; // +94
    FMouseY: Integer; // +98
    FPrevMouseX: Integer; // +9C
    FPrevMouseY: Integer; // +A0
    CursorPrevTarget: TVector; // +A4
    CursorTarget: TVector; // +B4
    FMouseRayX: Single; // +C4
    FMouseRayZ: Single; // +C8
    FMouseRayY: Single; // +CC
    FShift: TShiftState; // +D0
    FDeltaTime: Double; // +D8
    FNewTime: Double; // +E0
    FWasMouseDown: Boolean; // +E8
    FWasMouseUp: Boolean; // +E9
    FNeededMap: Boolean; // +EA
    FNeededMapFileName: string; // +EC
    FNeededClose: Boolean; // +F0
    FNeededGenMap: Boolean; // +F1
    FNeededGenMapFile: string; // +F4
    FNeededGenZone: string; // +F8
    FNeededGenPreset: string; // +FC
    FNeededGenWidth: Integer; // +100
    FNeededGenHeight: Integer; // +104
    FNeededGenNumCells: Integer; // +108
    FNeededGenRandKey: Int64; // +110
    FNeededGenSeasonSetLibInd: Integer; // +118
    FNeededGenSeasonInd: Integer; // +11C
    FNeededGenWaterInd: Integer; // +120
    FNeededGenMapInfoFile: string; // +124
    FNeededGenTrigFile: string; // +128
    FNeededGenSndVolFile: string; // +12C
    FNeededGenAmbSndFile: string; // +130
    FNeededGenInitMachineFile: string; // +134
    FNeededGenInitMachineState: string; // +138
    FNeededGenGuiFile: string; // +13C
    FNeededGenGuiState: string; // +140
    FNeededGenLightName: string; // +144
    FNeededGenCastleTypeName: string; // +148
    FNeededGenBorder: Boolean; // +14C
    FNeededGenPostGenerationState: string; // +150
    FNeededNewMap: Boolean; // +154
    FNeededNewMapWidth: Integer; // +158
    FNeededNewMapHeight: Integer; // +15C
    FNeededNewMapTilebrush: Integer; // +160
    FNeededReload: Boolean; // +164
    FWallConstructor: TXWallConstructor; // +168
    FPad16C: array[0..16] of Byte; // +16C
    FInvokeMouseMove: Boolean; // +17D
    CameraPosition: TVector; // +180
    FUserProfile: TXUserProfile; // +190
    FSnapShotBitmap: TBitmap; // +194
    FGameMapType: TXGameMapType; // +198
    FProjectBuildVersion: string; // +19C
    SoundGroupMute: array[0..4] of Byte; // +1A0
    FSaveToGameRoot: Boolean; // +1A5
    FMapGen: TXMapGenerator; // +1A8
    FDecalSetManager: TXDecalSetManager; // +1AC
    FGlobalMapGen: TXGlobalMapGenerator; // +1B0
    FPickList: TPersistentObjectList; // +1B4
    FUseZLib: Boolean; // +1B8
    FFormatMap: Integer; // +1BC
    ClipRect: TRect; // +1C0
    FClipCursor: Boolean; // +1D0
    FUseMultithreadedMode: Boolean; // +1D1
    FUseProgressPlayersThread: Boolean; // +1D2
    FUseProgressControlThread: Boolean; // +1D3
    constructor Create(AOwner: TComponent); override; // @0086A410
    destructor Destroy; override; // @0086ADF4
    function GetRaces: TXRaces; // @0086A0F8
    function GetScene: TOSWScene; // @0086A100
    procedure SetProjectMode(AProjectMode: TXProjectMode; Value: Boolean); // @0086A110
    procedure SetMode(Value: TXProjectMode); // @0086A274
    function GetRender: TXRender; // @0086A27C
    function GetRenderTree: TXRenderTree; // @0086A280
    function GetTerrain: TXTerrain; // @0086A288
    function GetMapWidth: Integer; // @0086A298
    function GetMapHeight: Integer; // @0086A2A0
    function GetDateTimeManager: TXDateTimeManager; // @0086A2A8
    function GetDecalManager: TXDecalManager; // @0086A2B0
    function GetEnvironment: TXEnvironment; // @0086A2B8
    function GetSpacePartition: TXSpacePartition; // @0086A2C8
    function GetGuiBaseControl: TXBaseControl; // @0086A2D8
    function GetTriggerManager: TXTriggerManager; // @0086A2E8
    function GetAIRegionManager: TXAIRegionManager; // @0086A2F0
    function GetCameraTrackList: TXCameraTrackList; // @0086A2F8
    function GetCameraList: TXCameraList; // @0086A300
    function GetCamera: TXCamera; // @0086A310
    function GetSoundVolumes: TXSoundVolumes; // @0086A324
    function GetAmbientSound: TXAmbientThreadCollection; // @0086A334
    procedure ReloadProject; // @0086A33C
    procedure DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); // @0086AF18
    procedure DoProgressBegin(Sender: TObject; const DeltaTime, NewTime: Double); // @0086B11C
    procedure DoProgressEnd(Sender: TObject; const DeltaTime, NewTime: Double); // @0086B150
    procedure SaveResource; // @0086B160
    procedure SaveToFileProject(const S: string); // @0086B208
    procedure SaveToStreamProject(Stream: TStream); // @0086B268
    procedure LoadFromFileProject(const FileName: string); // @0086B3F8
    procedure LoadFromStreamProject(Stream: TStream); // @0086B464
    procedure LoadFromEngineIniStruct(AParserStruct: TOSWParserStruct); // @0086B798
    procedure SaveToEngineIniStruct(AParserStruct: TOSWParserStruct); // @0086BDE8
    procedure SaveToFileGameMap(const FileName: string); // @0086C394
    procedure SaveToStreamGameMap(Stream: TStream); // @0086C550
    procedure SaveToStreamGenMap(Stream: TStream; RecordKind: TXGameMapType); // @0086C9AC
    procedure CreateCurrentFrameSnapshot(HideGui: Boolean); // @0086CF90
    procedure GenerateGameMap(FromLoad: Boolean); // @0086D0BC
    function LoadFromFileGameMap(const FileName, Profile: string; Option: Boolean): Boolean; // @0086E378 ?
    function LoadSnapshotFromStreamGameMap(Stream: TStream; Bitmap: TBitmap): Boolean; // @0086E5C8
    procedure LoadGameMapFinish; // @0086E6D0
    procedure ReplaySaveToFile(const FileName, OriginalMap: string); // @0086E6DC
    procedure ReplaySaveToStream(Stream: TStream; const S: string); // @0086E768
    function LoadFromStreamGameMap(Stream: TStream; S: string; Value: Boolean): Boolean; // @0086EA48
    procedure ResetProject; // @0087001C
    procedure NewGameMap(Index, Index2: Integer; AValue: Byte; Index3: Integer); // @008701C0
    function PixelRayToWorld(Index, Index2: Integer): TAffineVector; // @00870528
    function RayTrace(AValue: Integer; const AValue2, AValue3: TAffineVector; var HitObj: TObject; var Res: TAffineVector): Boolean; // @0087073C
    procedure UpdateMouseRay(Index, Index2: Integer); // @00870960
    procedure MouseMove(Sender: TObject; Shift: TShiftState; Index, Index2: Integer); // @00870B34
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); // @00870C88
    procedure MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); // @00870DE8
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @00870F34
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @00871070
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @008711AC
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @008712EC
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @008713B8
    procedure KeyPress(Sender: TObject; var Key: Char); // @00871480
    procedure Resize(Sender: TObject); // @0087148C
    procedure UnlockUpdating; // @008715A4
    function GetCursorLayer: TXCursorLayer; // @008715BC
    procedure DoFileStreamPositionChange(AObject: TObject); // @008715CC
    procedure DoMapGenProgressBarPositionChange(Sender: TObject); // @0087163C
    function GetIsMouseNavigationMode: Boolean; // @0087169C
    function GetIsEditMode: Boolean; // @008716C0
    function GetProgressPauseMode: Boolean; // @008716C8
    procedure SetProgressPauseMode(Value: Boolean); // @008716D8
    procedure TerrainRaycast(var Height: Single; Value, Value2: Single); // @008716F8
    procedure RaycastMouseRay(var V: TVector); // @00871728
    procedure DoOnActivate; // @00871884
    procedure DoOnDeactivate; // @00871948
    procedure SetAntiAliasing(Value: TOSWAntiAliasing); // @00871A70
    function GetAntiAliasing: TOSWAntiAliasing; // @00871AA0
    procedure DoClipCursor(Clip: Boolean); // @00871AAC
    procedure SetClipCursor(Value: Boolean); // @00871B6C
    procedure SetProgressPlayersThread(Value: Boolean); // @00871B7C
    procedure SetProgressControlThread(Value: Boolean); // @00871B8C
    procedure SetUseMultithreadedMode(Value: Boolean); // @00871BB8
    procedure SetUseProgressPlayersThread(Value: Boolean); // @00871BC4
    procedure SetUseProgressControlThread(Value: Boolean); // @00871BF0
    procedure DisableProgressThreads; // @00871C1C
    procedure UpdateProgressThreads; // @00871C34
    procedure WaitForPathDataThread; // @00871C84
    procedure SwitchToDisplayMode(ADisplayMode: TXDisplayMode); // @00871CA4
    procedure ShowPerformance(Value, Value2, Value3, Value4, Value5: Boolean); // @00871CD8
    procedure CalcPerformanceLan; // @00871EE0
    function EvaluateScript(const FileName: string): Boolean; // @00871F68
    function EvaluateThread(const FileName: string): Boolean; // @00871F7C
    procedure ProcessMessages; // @00871F90
    function SMLInstrmd5Checksum: string; // @00871FB4
    function SMLCodemd5Checksum: string; // @00872084
    function SMLInstrSize: Integer; // @0087213C
    function SMLCodeSize: Integer; // @00872180
    function SmgInstrSize: Integer; // @008721C8
    function SmgCodeSize: Integer; // @008721D8
    function SMLCodeChanged: Boolean; // @008721EC
    procedure SMLCodeChecked; // @008721F8
    property MachineLibrary: TXStateMachineLibrary read FMachineLibrary;
    property Resource: TXResource read FResource;
    property Viewer: TXViewer read FViewer;
    property Render: TXRender read GetRender;
    property RenderTree: TXRenderTree read GetRenderTree;
    property Terrain: TXTerrain read GetTerrain;
    property CursorLayer: TXCursorLayer read GetCursorLayer;
    property Map: TXMap read FMap;
    property MapWidth: Integer read GetMapWidth;
    property MapHeight: Integer read GetMapHeight;
    property Races: TXRaces read GetRaces;
    property Scene: TOSWScene read GetScene;
    property Environment: TXEnvironment read GetEnvironment;
    property SpacePartition: TXSpacePartition read GetSpacePartition;
    property Players: TXPlayers read FPlayers;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property DecalManager: TXDecalManager read GetDecalManager;
    property Cadencer: TOSWCadencer read FCadencer;
    property Mode: TXProjectMode read FMode write SetMode;
    property FileNameProject: string read FFileNameProject write FFileNameProject;
    property FileNameGameMap: string read FFileNameGameMap write FFileNameGameMap;
    property FileGameMapVersion: string read FVersion write FVersion;
    property MapCoreVersion: Integer read FMapCoreVersion;
    property EditManager: TXEditManager read FEditManager;
    property GameManager: TXGameManager read FGameManager;
    property RecordManager: TXRecordManager read FRecordManager;
    property ProjectName: string read FProjectName write FProjectName;
    property StartMapFile: string read FStartMapFile write FStartMapFile;
    property MapName: string read FMapName write FMapName;
    property MapDescription: string read FMapDescription write FMapDescription;
    property PatternPlayerName: string read FPatternPlayerName write FPatternPlayerName;
    property GuiBaseControl: TXBaseControl read GetGuiBaseControl;
    property DeltaTime: Double read FDeltaTime write FDeltaTime;
    property NewTime: Double read FNewTime write FNewTime;
    property TriggerManager: TXTriggerManager read GetTriggerManager;
    property AIRegionManager: TXAIRegionManager read GetAIRegionManager;
    property MouseRayX: Single read FMouseRayX write FMouseRayX;
    property MouseRayY: Single read FMouseRayY write FMouseRayY;
    property MouseRayZ: Single read FMouseRayZ write FMouseRayZ;
    property CameraTrackList: TXCameraTrackList read GetCameraTrackList;
    property CameraList: TXCameraList read GetCameraList;
    property Camera: TXCamera read GetCamera;
    property SoundVolumes: TXSoundVolumes read GetSoundVolumes;
    property AmbientSound: TXAmbientThreadCollection read GetAmbientSound;
    property SoundManager: TXSoundManager read FSoundManager;
    property WasMouseDown: Boolean read FWasMouseDown write FWasMouseDown;
    property WasMouseUp: Boolean read FWasMouseUp write FWasMouseUp;
    property NeededMap: Boolean read FNeededMap write FNeededMap;
    property NeededMapFileName: string read FNeededMapFileName write FNeededMapFileName;
    property NeededGenMap: Boolean read FNeededGenMap write FNeededGenMap;
    property NeededGenMapFile: string read FNeededGenMapFile write FNeededGenMapFile;
    property NeededGenZone: string read FNeededGenZone write FNeededGenZone;
    property NeededGenPreset: string read FNeededGenPreset write FNeededGenPreset;
    property NeededGenWidth: Integer read FNeededGenWidth write FNeededGenWidth;
    property NeededGenHeight: Integer read FNeededGenHeight write FNeededGenHeight;
    property NeededGenNumCells: Integer read FNeededGenNumCells write FNeededGenNumCells;
    property NeededGenRandKey: Int64 read FNeededGenRandKey write FNeededGenRandKey;
    property NeededGenSeasonSetLibInd: Integer read FNeededGenSeasonSetLibInd write FNeededGenSeasonSetLibInd;
    property NeededGenSeasonInd: Integer read FNeededGenSeasonInd write FNeededGenSeasonInd;
    property NeededGenWaterInd: Integer read FNeededGenWaterInd write FNeededGenWaterInd;
    property NeededGenMapInfoFile: string read FNeededGenMapInfoFile write FNeededGenMapInfoFile;
    property NeededGenTrigFile: string read FNeededGenTrigFile write FNeededGenTrigFile;
    property NeededGenSndVolFile: string read FNeededGenSndVolFile write FNeededGenSndVolFile;
    property NeededGenAmbSndFile: string read FNeededGenAmbSndFile write FNeededGenAmbSndFile;
    property NeededGenInitMachineFile: string read FNeededGenInitMachineFile write FNeededGenInitMachineFile;
    property NeededGenInitMachineState: string read FNeededGenInitMachineState write FNeededGenInitMachineState;
    property NeededGenGuiFile: string read FNeededGenGuiFile write FNeededGenGuiFile;
    property NeededGenGuiState: string read FNeededGenGuiState write FNeededGenGuiState;
    property NeededGenLightName: string read FNeededGenLightName write FNeededGenLightName;
    property NeededGenCastleTypeName: string read FNeededGenCastleTypeName write FNeededGenCastleTypeName;
    property NeededGenBorder: Boolean read FNeededGenBorder write FNeededGenBorder;
    property NeededGenPostGenerationState: string read FNeededGenPostGenerationState write FNeededGenPostGenerationState;
    property NeededNewMap: Boolean read FNeededNewMap write FNeededNewMap;
    property NeededNewMapWidth: Integer read FNeededNewMapWidth write FNeededNewMapWidth;
    property NeededNewMapHeight: Integer read FNeededNewMapHeight write FNeededNewMapHeight;
    property NeededNewMapTilebrush: Integer read FNeededNewMapTilebrush write FNeededNewMapTilebrush;
    property NeededClose: Boolean read FNeededClose write FNeededClose;
    property NeededReload: Boolean read FNeededReload write FNeededReload;
    property WallConstructor: TXWallConstructor read FWallConstructor write FWallConstructor;
    property ProgressPauseMode: Boolean read GetProgressPauseMode write SetProgressPauseMode;
    property IsEditMode: Boolean read GetIsEditMode;
    property IsMouseNavigationMode: Boolean read GetIsMouseNavigationMode;
    property InvokeMouseMove: Boolean read FInvokeMouseMove write FInvokeMouseMove;
    property UserProfile: TXUserProfile read FUserProfile;
    property SnapShotBitmap: TBitmap read FSnapShotBitmap;
    property GameMapType: TXGameMapType read FGameMapType write FGameMapType;
    property ProjectBuildVersion: string read FProjectBuildVersion;
    property SaveToGameRoot: Boolean read FSaveToGameRoot write FSaveToGameRoot;
    property MapGen: TXMapGenerator read FMapGen write FMapGen;
    property DecalSetManager: TXDecalSetManager read FDecalSetManager write FDecalSetManager;
    property GlobalMapGen: TXGlobalMapGenerator read FGlobalMapGen write FGlobalMapGen;
    property AntiAliasing: TOSWAntiAliasing read GetAntiAliasing write SetAntiAliasing;
    property UseZLib: Boolean read FUseZLib write FUseZLib;
    property FormatMap: Integer read FFormatMap write FFormatMap;
    property ClipCursor: Boolean read FClipCursor write SetClipCursor;
    property UseMultithreadedMode: Boolean read FUseMultithreadedMode write SetUseMultithreadedMode;
    property UseProgressPlayersThread: Boolean read FUseProgressPlayersThread write SetUseProgressPlayersThread;
    property UseProgressControlThread: Boolean read FUseProgressControlThread write SetUseProgressControlThread;
    property MouseDeltaX: Integer read FMouseDeltaX write FMouseDeltaX; // ?
    property MouseDeltaY: Integer read FMouseDeltaY write FMouseDeltaY; // ?
    property MouseX: Integer read FMouseX write FMouseX; // ?
    property MouseY: Integer read FMouseY write FMouseY; // ?
    property PickList: TPersistentObjectList read FPickList write FPickList; // ?
    property PrevMouseX: Integer read FPrevMouseX write FPrevMouseX; // ?
    property PrevMouseY: Integer read FPrevMouseY write FPrevMouseY; // ?
    property Shift: TShiftState read FShift write FShift; // ?
    property Version: string read FVersion write FVersion; // ?
    property ProgressPlayersThread: Boolean write SetProgressPlayersThread; // ?
    property ProgressControlThread: Boolean write SetProgressControlThread; // ?
  end;

var
  cBuildVersion: string; // @00A2EB60


implementation

uses
  OSWApplicationFileIO, OSWTexture, OSWSound, dds, XMisc, XShadowMap, XLightShader, XHorizonRender, XHeightField, XWater, XParticleFX;


function TXProject.GetRaces: TXRaces; {@0086A0F8}
begin
end;

function TXProject.GetScene: TOSWScene; {@0086A100}
begin
end;

procedure TXProject.SetProjectMode(AProjectMode: TXProjectMode; Value: Boolean); {@0086A110}
begin
end;

procedure TXProject.SetMode(Value: TXProjectMode); {@0086A274}
begin
end;

function TXProject.GetRender: TXRender; {@0086A27C}
begin
end;

function TXProject.GetRenderTree: TXRenderTree; {@0086A280}
begin
end;

function TXProject.GetTerrain: TXTerrain; {@0086A288}
begin
end;

function TXProject.GetMapWidth: Integer; {@0086A298}
begin
end;

function TXProject.GetMapHeight: Integer; {@0086A2A0}
begin
end;

function TXProject.GetDateTimeManager: TXDateTimeManager; {@0086A2A8}
begin
end;

function TXProject.GetDecalManager: TXDecalManager; {@0086A2B0}
begin
end;

function TXProject.GetEnvironment: TXEnvironment; {@0086A2B8}
begin
end;

function TXProject.GetSpacePartition: TXSpacePartition; {@0086A2C8}
begin
end;

function TXProject.GetGuiBaseControl: TXBaseControl; {@0086A2D8}
begin
end;

function TXProject.GetTriggerManager: TXTriggerManager; {@0086A2E8}
begin
end;

function TXProject.GetAIRegionManager: TXAIRegionManager; {@0086A2F0}
begin
end;

function TXProject.GetCameraTrackList: TXCameraTrackList; {@0086A2F8}
begin
end;

function TXProject.GetCameraList: TXCameraList; {@0086A300}
begin
end;

function TXProject.GetCamera: TXCamera; {@0086A310}
begin
end;

function TXProject.GetSoundVolumes: TXSoundVolumes; {@0086A324}
begin
end;

function TXProject.GetAmbientSound: TXAmbientThreadCollection; {@0086A334}
begin
end;

procedure TXProject.ReloadProject; {@0086A33C}
begin
end;

constructor TXProject.Create(AOwner: TComponent); {@0086A410}
begin
end;

destructor TXProject.Destroy; {@0086ADF4}
begin
end;

procedure TXProject.DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); {@0086AF18}
begin
end;

procedure TXProject.DoProgressBegin(Sender: TObject; const DeltaTime, NewTime: Double); {@0086B11C}
begin
end;

procedure TXProject.DoProgressEnd(Sender: TObject; const DeltaTime, NewTime: Double); {@0086B150}
begin
end;

procedure TXProject.SaveResource; {@0086B160}
begin
end;

procedure TXProject.SaveToFileProject(const S: string);
var
  Stream: TStream;
begin
  if FileCreateValid(S) then
  begin
    Stream := CreateFileStream(S, fmCreate);
    try
      SaveToStreamProject(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXProject.SaveToStreamProject(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
  S: string;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    Section.WriteAsString('BuildVersion', FProjectBuildVersion);
    S := FProjectName;
    Section.DoAsString(S, 'ProjectName');
    S := FResource.FFileName;
    Section.DoAsString(S, 'Resource.LoadFromFile');
    Section.WriteAsString('StartMapFile', FStartMapFile);
    Section.WriteAsInteger('FrameSleepTime', FCadencer.SleepLength);
    Section.WriteAsBoolean('SaveToGameRoot', FSaveToGameRoot);
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXProject.LoadFromFileProject(const FileName: string); {@0086B3F8}
begin
end;

procedure TXProject.LoadFromStreamProject(Stream: TStream); {@0086B464}
begin
end;

procedure TXProject.LoadFromEngineIniStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FGameManager.LoadFromIniStruct(AParserStruct.GetChild('GameManager'));
    FRender.FRenderTree.HDRType := StringToHDRType(AParserStruct.ReadAsString('HDRType', ''));
    FRender.FRenderTree.FDOFEnable := AParserStruct.ReadAsBoolean('DOFEnable', True);
    FRender.FRenderTree.FSSAOEnable := AParserStruct.ReadAsBoolean('SSAOEnable', False);
    FRender.FRenderTree.FFXAAEnable := AParserStruct.ReadAsBoolean('FXAAEnable', False);
    AntiAliasing := TOSWAntiAliasing(GetEnumByName(ctOSWAntiAliasing, AParserStruct.ReadAsString('AntiAliasing', ''), Ord(aaDefault)));
    FViewer.VSyncMode := TVSyncMode(GetEnumByName(ctVSyncMode, AParserStruct.ReadAsString('VSyncMode', ''), Ord(vsmNoSync)));
    FViewer.TextureFilteringQuality := TOSWTextureFilteringQuality(GetEnumByName(ctOSWTextureFilteringQuality, AParserStruct.ReadAsString('TextureFilteringQuality', ''), Ord(tfNone)));
    SetDDSDetailLevel(TDDSDetailLevels(AParserStruct.ReadAsInteger('DDSDetailLevel', Ord(GetDDSDetailLevel))));
    FMap.FWaterManager.ReflectionMode := TXWaterReflectionMode(GetEnumByName(ctXWaterReflectionMode, AParserStruct.ReadAsString('WaterReflection', ''), Ord(FMap.FWaterManager.ReflectionMode)));
    FRender.FRenderTree.FShadowMap.SMapResolution := AParserStruct.ReadAsInteger('ShadowMap', 1024);
    FRender.FRenderTree.ShadowEnable := AParserStruct.ReadAsBoolean('ShadowMapEnabled', True);
    FRender.FRenderTree.FHorizonRender.FEnabled := AParserStruct.ReadAsBoolean('HorizonRenderEnabled', False);
    FRender.FRenderTree.FShadowMap.FLightShader.ShaderLevel := StringToShaderType(AParserStruct.ReadAsString('ShaderType', ''));
    TXHeightField(RenderTree.FTerrain.FHeightField).FFlag180 := AParserStruct.ReadAsBoolean('CoverEnabled', False);
    TXHeightField(RenderTree.FTerrain.FHeightField).FFlag181 := AParserStruct.ReadAsBoolean('CoverPPLEnabled', False);
    TXHeightField(RenderTree.FTerrain.FHeightField).FFlag184 := AParserStruct.ReadAsBoolean('SelfShadowingTerrain', False);
    FResource.FPFXCollection.FEnabled := AParserStruct.ReadAsBoolean('PFX', True);
    if FSoundManager.ActiveManager <> nil then
    begin
      FSoundManager.ActiveManager.MusicVolume := AParserStruct.ReadAsSingle('Sound.svgMusic', 1);
      FSoundManager.ActiveManager.AmbientVolume := AParserStruct.ReadAsSingle('Sound.svgAmbient', 1);
      FSoundManager.ActiveManager.SFXVolume := AParserStruct.ReadAsSingle('Sound.svgSFX', 1);
      FSoundManager.ActiveManager.VoiceVolume := AParserStruct.ReadAsSingle('Sound.svgVoice', 1);
      FSoundManager.ActiveManager.InterfaceVolume := AParserStruct.ReadAsSingle('Sound.svgInterface', 1);
      FSoundManager.ActiveManager.MasterVolume := AParserStruct.ReadAsSingle('Sound.Master', 1);
    end;
    FUseMultithreadedMode := AParserStruct.ReadAsBoolean('UseMultithreadedMode', True);
  end;
end;

procedure TXProject.SaveToEngineIniStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FGameManager.SaveToIniStruct(AParserStruct.AddChild('GameManager'));
    AParserStruct.WriteAsString('HDRType', HDRTypeToString(FRender.FRenderTree.HDRType));
    AParserStruct.WriteAsBoolean('DOFEnable', FRender.FRenderTree.FDOFEnable);
    AParserStruct.WriteAsBoolean('SSAOEnable', FRender.FRenderTree.FSSAOEnable);
    AParserStruct.WriteAsBoolean('FXAAEnable', FRender.FRenderTree.FFXAAEnable);
    AParserStruct.WriteAsString('AntiAliasing', ctOSWAntiAliasing[AntiAliasing]);
    AParserStruct.WriteAsString('VSyncMode', ctVSyncMode[FViewer.VSyncMode]);
    AParserStruct.WriteAsString('TextureFilteringQuality', ctOSWTextureFilteringQuality[FViewer.TextureFilteringQuality]);
    AParserStruct.WriteAsInteger('DDSDetailLevel', Ord(GetDDSDetailLevel));
    AParserStruct.WriteAsString('WaterReflection', ctXWaterReflectionMode[FMap.FWaterManager.ReflectionMode]);
    AParserStruct.WriteAsInteger('ShadowMap', FRender.FRenderTree.FShadowMap.SMapResolution);
    AParserStruct.WriteAsBoolean('ShadowMapEnabled', FRender.FRenderTree.ShadowEnable);
    AParserStruct.WriteAsBoolean('HorizonRenderEnabled', FRender.FRenderTree.FHorizonRender.FEnabled);
    AParserStruct.WriteAsString('ShaderType', ShaderTypeToString(FRender.FRenderTree.FShadowMap.FLightShader.ShaderLevel));
    AParserStruct.WriteAsBoolean('CoverEnabled', TXHeightField(RenderTree.FTerrain.FHeightField).FFlag180);
    AParserStruct.WriteAsBoolean('CoverPPLEnabled', TXHeightField(RenderTree.FTerrain.FHeightField).FFlag181);
    AParserStruct.WriteAsBoolean('SelfShadowingTerrain', TXHeightField(RenderTree.FTerrain.FHeightField).FFlag184);
    AParserStruct.WriteAsBoolean('PFX', FResource.FPFXCollection.FEnabled);
    if FSoundManager.ActiveManager <> nil then
    begin
      AParserStruct.WriteAsSingle('Sound.svgMusic', FSoundManager.ActiveManager.MusicVolume);
      AParserStruct.WriteAsSingle('Sound.svgAmbient', FSoundManager.ActiveManager.AmbientVolume);
      AParserStruct.WriteAsSingle('Sound.svgSFX', FSoundManager.ActiveManager.SFXVolume);
      AParserStruct.WriteAsSingle('Sound.svgVoice', FSoundManager.ActiveManager.VoiceVolume);
      AParserStruct.WriteAsSingle('Sound.svgInterface', FSoundManager.ActiveManager.InterfaceVolume);
      AParserStruct.WriteAsSingle('Sound.Master', FSoundManager.ActiveManager.MasterVolume);
    end;
    AParserStruct.WriteAsBoolean('UseMultithreadedMode', FUseMultithreadedMode);
  end;
end;

procedure TXProject.SaveToFileGameMap(const FileName: string); {@0086C394}
begin
end;

procedure TXProject.SaveToStreamGameMap(Stream: TStream); {@0086C550}
begin
end;

procedure TXProject.SaveToStreamGenMap(Stream: TStream; RecordKind: TXGameMapType); {@0086C9AC}
begin
end;

procedure TXProject.CreateCurrentFrameSnapshot(HideGui: Boolean); {@0086CF90}
begin
end;

procedure TXProject.GenerateGameMap(FromLoad: Boolean); {@0086D0BC}
begin
end;

function TXProject.LoadFromFileGameMap(const FileName, Profile: string; Option: Boolean): Boolean; {@0086E378}
begin
end;

function TXProject.LoadSnapshotFromStreamGameMap(Stream: TStream; Bitmap: TBitmap): Boolean; {@0086E5C8}
begin
end;

procedure TXProject.LoadGameMapFinish; {@0086E6D0}
begin
end;

procedure TXProject.ReplaySaveToFile(const FileName, OriginalMap: string); {@0086E6DC}
begin
end;

procedure TXProject.ReplaySaveToStream(Stream: TStream; const S: string); {@0086E768}
begin
end;

function TXProject.LoadFromStreamGameMap(Stream: TStream; S: string; Value: Boolean): Boolean; {@0086EA48}
begin
end;

procedure TXProject.ResetProject; {@0087001C}
begin
end;

procedure TXProject.NewGameMap(Index, Index2: Integer; AValue: Byte; Index3: Integer); {@008701C0}
begin
end;

function TXProject.PixelRayToWorld(Index, Index2: Integer): TAffineVector; {@00870528}
begin
end;

function TXProject.RayTrace(AValue: Integer; const AValue2, AValue3: TAffineVector; var HitObj: TObject; var Res: TAffineVector): Boolean; {@0087073C}
begin
end;

procedure TXProject.UpdateMouseRay(Index, Index2: Integer); {@00870960}
begin
end;

procedure TXProject.MouseMove(Sender: TObject; Shift: TShiftState; Index, Index2: Integer); {@00870B34}
begin
end;

procedure TXProject.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); {@00870C88}
begin
end;

procedure TXProject.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); {@00870DE8}
begin
end;

procedure TXProject.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); {@00870F34}
begin
end;

procedure TXProject.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); {@00871070}
begin
end;

procedure TXProject.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); {@008711AC}
begin
end;

procedure TXProject.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); {@008712EC}
begin
end;

procedure TXProject.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); {@008713B8}
begin
end;

procedure TXProject.KeyPress(Sender: TObject; var Key: Char); {@00871480}
begin
end;

procedure TXProject.Resize(Sender: TObject); {@0087148C}
begin
end;

procedure TXProject.UnlockUpdating; {@008715A4}
begin
end;

function TXProject.GetCursorLayer: TXCursorLayer; {@008715BC}
begin
end;

procedure TXProject.DoFileStreamPositionChange(AObject: TObject); {@008715CC}
begin
end;

procedure TXProject.DoMapGenProgressBarPositionChange(Sender: TObject); {@0087163C}
begin
end;

function TXProject.GetIsMouseNavigationMode: Boolean; {@0087169C}
begin
end;

function TXProject.GetIsEditMode: Boolean; {@008716C0}
begin
end;

function TXProject.GetProgressPauseMode: Boolean; {@008716C8}
begin
end;

procedure TXProject.SetProgressPauseMode(Value: Boolean); {@008716D8}
begin
end;

procedure TXProject.TerrainRaycast(var Height: Single; Value, Value2: Single); {@008716F8}
begin
end;

procedure TXProject.RaycastMouseRay(var V: TVector); {@00871728}
begin
end;

procedure TXProject.DoOnActivate; {@00871884}
begin
end;

procedure TXProject.DoOnDeactivate; {@00871948}
begin
end;

procedure TXProject.SetAntiAliasing(Value: TOSWAntiAliasing); {@00871A70}
begin
end;

function TXProject.GetAntiAliasing: TOSWAntiAliasing; {@00871AA0}
begin
end;

procedure TXProject.DoClipCursor(Clip: Boolean); {@00871AAC}
begin
end;

procedure TXProject.SetClipCursor(Value: Boolean); {@00871B6C}
begin
end;

procedure TXProject.SetProgressPlayersThread(Value: Boolean); {@00871B7C}
begin
end;

procedure TXProject.SetProgressControlThread(Value: Boolean); {@00871B8C}
begin
end;

procedure TXProject.SetUseMultithreadedMode(Value: Boolean); {@00871BB8}
begin
end;

procedure TXProject.SetUseProgressPlayersThread(Value: Boolean); {@00871BC4}
begin
end;

procedure TXProject.SetUseProgressControlThread(Value: Boolean); {@00871BF0}
begin
end;

procedure TXProject.DisableProgressThreads; {@00871C1C}
begin
end;

procedure TXProject.UpdateProgressThreads; {@00871C34}
begin
end;

procedure TXProject.WaitForPathDataThread; {@00871C84}
begin
end;

procedure TXProject.SwitchToDisplayMode(ADisplayMode: TXDisplayMode);
begin
  if (FViewer <> nil) and (FViewer.Form <> nil) then
  begin
    if (ADisplayMode <> dmUndef) and (ADisplayMode <> FResource.FDisplayMode) then
    begin
    end;
    FResource.FDisplayMode := ADisplayMode;
  end;
end;

procedure TXProject.ShowPerformance(Value, Value2, Value3, Value4, Value5: Boolean); {@00871CD8}
begin
end;

procedure TXProject.CalcPerformanceLan; {@00871EE0}
begin
end;

function TXProject.EvaluateScript(const FileName: string): Boolean; {@00871F68}
begin
end;

function TXProject.EvaluateThread(const FileName: string): Boolean; {@00871F7C}
begin
end;

procedure TXProject.ProcessMessages; {@00871F90}
begin
end;

function TXProject.SMLInstrmd5Checksum: string; {@00871FB4}
begin
end;

function TXProject.SMLCodemd5Checksum: string; {@00872084}
begin
end;

function TXProject.SMLInstrSize: Integer; {@0087213C}
begin
end;

function TXProject.SMLCodeSize: Integer; {@00872180}
begin
end;

function TXProject.SmgInstrSize: Integer; {@008721C8}
begin
end;

function TXProject.SmgCodeSize: Integer; {@008721D8}
begin
end;

function TXProject.SMLCodeChanged: Boolean; {@008721EC}
begin
end;

procedure TXProject.SMLCodeChecked; {@008721F8}
begin
end;

end.

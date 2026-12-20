unit XProject;
interface
uses OSWVectorTypes, XCursor, XDecal, XWallConstructor, XMapGenerator, XDecalSet, XGlobalMap, {$IFDEF LINUX}LCLType{$ELSE}Windows{$ENDIF}, Graphics, XAIRegion, XEnvironment, Classes, Controls, Forms, Types, OSWPersistentClasses, XTerrain, XTrackPointPreset, XSpacePartition, XPlayer, XResource, XCamera, XGui, XManager, XMap, XRenderer, XRace, XRecordManager, XSound, XUserProfile, XDateTimeManager, OSWCadencer, OSWContext, XTypes, XViewer, OSWScene, XTrigger, XCameraTrack, OSWGeometry, OSWSerializer, OSWMisc, XSeason, XStateMachineLibrary;

const
  cSpacePartitionStep: Single = 2; // @addr $8FA500 @indirect $8FC254

var
  cBuildVersion: AnsiString = '0.0'; // @addr $8FA504

type
  TXProject = class(TComponent) // @size $1D4
  public
    FScreenCursor: TPoint; // @offset $30
    FProjectName: AnsiString; // @offset $38
    FStartMapFile: AnsiString; // @offset $3C
    FMapScriptName: AnsiString; // @offset $40
    FMapScriptState: AnsiString; // @offset $44
    FPatternPlayerName: AnsiString; // @offset $48
    procedure TerrainRayCast(const X, Z: Single; var Height: Single); // @addr $7175F0
  public
    FMachineLibrary: TXStateMachineLibrary; // @offset $4C
    Resources: TXResource; // @offset $50
    function GetSpacePartition: TXSpacePartition; // @addr $710238
    function GetTerrain: TXTerrain; // @addr $7101F8
  public
    FViewer: TXViewer; // @offset $54
    FRenderer: TXRender; // @offset $58
    FMap: TXMap; // @offset $5C
    FPlayers: TXPlayers; // @offset $60
    FEditManager: TXEditManager; // @offset $64
    FGameManager: TXGameManager; // @offset $68
    FRecordManager: TXRecordManager; // @offset $6C
    FCadencer: TOSWCadencer; // @offset $70
    FProjectMode: TXProjectMode; // @offset $74
    FProjectFileName: AnsiString; // @offset $78
    FResourceFileName: AnsiString; // @offset $7C
    FVersion: AnsiString; // @offset $80
    FCoreVersion: Integer; // @offset $84
    FSoundManager: TXSoundManager; // @offset $88
    FMouseScreenDeltaX: Integer; // @offset $8C
    FMouseScreenDeltaY: Integer; // @offset $90
    FMouseX: Integer; // @offset $94
    FMouseY: Integer; // @offset $98
    FPreviousMouseX: Integer; // @offset $9C
    FPreviousMouseY: Integer; // @offset $A0
    FPreviousMousePlane: TVector; // @offset $A4
    FMousePlane: TVector; // @offset $B4
    FMouseTerrainPosition: TAffineVector; // @offset $C4
    FMouseShift: TShiftState; // @offset $D0
    FDeltaTime: Double; // @offset $D8
    Time: Double; // @offset $E0
    function GetDateTimeManager: TXDateTimeManager; // @addr $710218
    function GetEnvironment: TXEnvironment; // @addr $710228
  public
    FMouseDownPending: Boolean; // @offset $E8
    FMouseUpPending: Boolean; // @offset $E9
    FLoadMapNeeded: Boolean; // @offset $EA
    FPendingMapFile: AnsiString; // @offset $EC
    FCloseQuery: Boolean; // @offset $F0
    FRegenerateMapNeeded: Boolean; // @offset $F1
    FMapRequestFileName: AnsiString; // @offset $F4
    FMapRequestZoneName: AnsiString; // @offset $F8
    FMapRequestPresetName: AnsiString; // @offset $FC
    FMapRequestWidth: Integer; // @offset $100
    FMapRequestHeight: Integer; // @offset $104
    FMapRequestCount: Integer; // @offset $108
    FMapRequestSeed: Int64; // @offset $110
    FMapRequestSeasonSetIndex: Integer; // @offset $118
    FMapRequestSeasonIndex: Integer; // @offset $11C
    FMapRequestWaterIndex: Integer; // @offset $120
    FMapRequestInfoFile: AnsiString; // @offset $124
    FMapRequestTriggerFile: AnsiString; // @offset $128
    FMapRequestSoundVolumesFile: AnsiString; // @offset $12C
    FMapRequestAmbientSoundsFile: AnsiString; // @offset $130
    FMapRequestMachineFile: AnsiString; // @offset $134
    FMapRequestMachineState: AnsiString; // @offset $138
    FMapRequestGuiFile: AnsiString; // @offset $13C
    FMapRequestGuiState: AnsiString; // @offset $140
    FMapRequestLightName: AnsiString; // @offset $144
    FMapRequestCastleType: AnsiString; // @offset $148
    FMapRequestBorder: Boolean; // @offset $14C
    FMapRequestPostState: AnsiString; // @offset $150
    FResetMapNeeded: Boolean; // @offset $154
    FResetMapWidth: Integer; // @offset $158
    FResetMapHeight: Integer; // @offset $15C
    FResetMapSurface: Integer; // @offset $160
    FReloadProjectNeeded: Boolean; // @offset $164
    FWallConstructor: TXWallConstructor; // @offset $168
    FMouseMoved: Boolean; // @offset $16C
    FMouseDownPosition: TPoint; // @offset $16D
    FMouseUpPosition: TPoint; // @offset $175
    FInvokeMouseMove: Boolean; // @offset $17D
    FPreviousCameraPosition: TVector; // @offset $180
    FUserProfile: TXUserProfile; // @offset $190
    FMapSnapshot: TBitmap; // @offset $194
    FCurrentGameMapType: TXGameMapType; // @offset $198
    FBuildVersion: AnsiString; // @offset $19C
    FMusicPaused: Boolean; // @offset $1A0
    FAmbientPaused: Boolean; // @offset $1A1
    FSFXPaused: Boolean; // @offset $1A2
    FVoicePaused: Boolean; // @offset $1A3
    FInterfacePaused: Boolean; // @offset $1A4
    FUseLocalDataDirectory: Boolean; // @offset $1A5
    FMapGen: TXMapGenerator; // @offset $1A8
    FDecalSetManager: TXDecalSetManager; // @offset $1AC
    FGlobalMapGen: TXGlobalMapGenerator; // @offset $1B0
    FRayCastObjects: TPersistentObjectList; // @offset $1B4
    FUseZLib: Boolean; // @offset $1B8
    FFormatMap: Integer; // @offset $1BC
    FClipRect: TRect; // @offset $1C0
    FClipCursor: Boolean; // @offset $1D0
    FUseMultithreadedMode: Boolean; // @offset $1D1
    FUseProgressPlayersThread: Boolean; // @offset $1D2
    FUseProgressControlThread: Boolean; // @offset $1D3
    function GetRenderTree: TXRenderTree; // @addr $7101F0
    function GetGuiBaseControl: TXBaseControl; // @addr $710248
    function GetCameraList: TXCameraList; // @addr $710270
    function GetCamera: TXCamera; // @addr $710280
    procedure SwitchToDisplayMode(Mode: TXDisplayMode); // @addr $717B9C
    function GetIsEditMode: Boolean; // @addr $7175B8
    function GetRaces: TXRaces; // @addr $710068
    {$IFDEF LINUX}
    procedure RenderToFile(const FileName: AnsiString);
    {$ENDIF}
    procedure SaveToFileProject(const FileName: AnsiString); // @unbound
    procedure SaveToStreamProject(Stream: TStream); // @unbound
    procedure SaveToFileGenMap(const FileName: AnsiString; MapType: TXGameMapType); // @unbound
    procedure SaveResource; // @addr $7110D0
    procedure UnlockUpdating; // @addr $71749C
    function GetProgressPauseMode: Boolean; // @addr $7175C0
    procedure SetProgressPauseMode(value: Boolean); // @addr $7175D0
    procedure SetClipCursor(const val: Boolean); // @addr $717A64
    procedure SetUseMultithreadedMode(const val: Boolean); // @addr $717AB0
    procedure SetUseProgressPlayersThread(const val: Boolean); // @addr $717ABC
    procedure SetUseProgressControlThread(const val: Boolean); // @addr $717AE8
    procedure ShowPerformance(atotal, arender, aprogress, alansend, alanrecv: Boolean); // @addr $717D8C
    procedure ProcessMessages; // @addr $718044
    procedure Resize(Sender: TObject); // @addr $717384
    function EvaluateScript(const FileName: AnsiString): Boolean; // @addr $71801C
    function EvaluateThread(const FileName: AnsiString): Boolean; // @addr $718030
    function GetDecalManager: TXDecalManager; // @addr $710220
    function RayTrace(List: TPersistentObjectList; const Start, Finish: TAffineVector;
      var HitObject: TObject; var Hit: TAffineVector): Boolean; // @addr $716634 @ida "bool __userpurge $name@<al>(void *Self@<eax>, void *List@<edx>, const float *Start@<ecx>, const float *Finish@<^8>, void **HitObject@<^4>, float *Hit@<^0>);"
    function GetCursorLayer: TXCursorLayer; // @addr $7174B4
    function SMLInstrMD5Checksum: AnsiString; // @addr $718068
    function SMLCodeMD5Checksum: AnsiString; // @addr $718138
    function SMLCodeChanged: Boolean; // @addr $7182A0
    procedure SMLCodeChecked; // @addr $7182AC
    function SMLInstrSize: Integer; // @addr $7181F0
    function SMLCodeSize: Integer; // @addr $718234
    function SMGInstrSize: Integer; // @addr $71827C
    function SMGCodeSize: Integer; // @addr $71828C
    function GetAmbientSound: TXAmbientThreadCollection; // @addr $7102A4
    procedure SetAntiAliasing(Value: TOSWAntiAliasing); // @addr $717968
    function GetAntiAliasing: TOSWAntiAliasing; // @addr $717998
    function GetScene: TOSWScene; // @addr $710070
    function GetRender: TXRender; // @addr $7101EC
    function GetMapWidth: Integer; // @addr $710208
    function GetMapHeight: Integer; // @addr $710210
    function GetTriggerManager: TXTriggerManager; // @addr $710258
    function GetAIRegionManager: TXAIRegionManager; // @addr $710260
    function GetCameraTrackList: TXCameraTrackList; // @addr $710268
    function GetSoundVolumes: TXSoundVolumes; // @addr $710294
    procedure SetProgressPlayersThread(const Value: Boolean); // @addr $717A74
    procedure SetProgressControlThread(const Value: Boolean); // @addr $717A84
    procedure DisableProgressThreads; // @addr $717B14
    procedure UpdateProgressThreads; // @addr $717B2C
    procedure WaitForPathDataThread; // @addr $717B7C
    procedure CalcPerformanceLAN; // @addr $717F94
    procedure DoClipCursor(Value: Boolean); // @addr $7179A4
    procedure ResetProject; // @addr $715F14
    procedure CreateCurrentFrameSnapshot(HideGui: Boolean); // @addr $712E88
    constructor Create(AOwner: TComponent); override; // @addr $710380 @slot $2C
    destructor Destroy; override; // @addr $710D64
    constructor CreateInitialized(AOwner: TComponent; FileName: AnsiString;
      Mode: TXViewerMode; ParentWindow: HWND; Host: TForm); // @addr $710C3C
    procedure LoadFromFileProject(const FileName: AnsiString); // @addr $711178
    procedure LoadFromStreamProject(Stream: TStream); // @addr $7111E4
    procedure SaveToStreamGameMap(Stream: TStream); // @addr $712448
    procedure SaveToStreamGenMap(Stream: TStream; MapType: TXGameMapType); // @addr $7128A4
    procedure DoOnActivate; // @addr $71777C
    procedure DoOnDeactivate; // @addr $717840
    function PixelRayToWorld(X, Y: Integer): TAffineVector; // @addr $716420 @ida "void __userpurge $name(void *Self@<eax>, int X@<edx>, int Y@<ecx>, float *Result);"
    procedure SetProjectMode(Value: TXProjectMode; RestartProgress: Boolean); // @addr $710080
    procedure SetMode(Value: TXProjectMode); // @addr $7101E4
    procedure ReloadProject; // @addr $7102AC
    procedure NewGameMap(Width, Height: Integer; Surface: Byte; Season: Integer); // @addr $7160B8
    procedure LoadFromEngineIniStruct(Node: TOSWParserStruct); // @addr $711518
    procedure SaveToEngineIniStruct(Node: TOSWParserStruct); // @addr $711C38
    function LoadSnapshotFromStreamGameMap(Stream: TStream; Bitmap: TBitmap): Boolean; // @addr $7144C0
    procedure ReplaySaveToFile(const FileName, SourceMap: AnsiString); // @addr $7145D4
    procedure ReplaySaveToStream(Stream: TStream; const SourceMap: AnsiString); // @addr $714660
    procedure SaveToFileGameMap(const FileName: AnsiString); // @addr $71228C
    function LoadFromFileGameMap(const Name: AnsiString; PlayerName: AnsiString; PreserveTerrain: Boolean): Boolean; // @addr $714270
    function LoadFromStreamGameMap(Stream: TStream; PlayerName: AnsiString; PreserveTerrain: Boolean): Boolean; // @addr $714940
    procedure LoadGameMapFinish; // @addr $7145C8
    procedure DoFileStreamPositionChange(Sender: TObject); // @addr $7174C4
    procedure DoMapGenProgressBarPositionChange(Sender: TObject); // @addr $717534
    procedure DoProgressBegin(Sender: TObject; const DeltaTime, NewTime: Double); // @addr $71108C
    procedure DoProgressEnd(Sender: TObject; const DeltaTime, NewTime: Double); // @addr $7110C0
    {$IFDEF FPC}{$IFNDEF LINUX}
    procedure DoRenderOnly(Sender: TObject; const DeltaTime, NewTime: Double);
    {$ENDIF}{$ENDIF}
    procedure DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); // @addr $710E88
    function GetIsMouseNavigationMode: Boolean; // @addr $717594
    procedure GenerateGameMap(KeepRecord: Boolean); overload; // @addr $712FB4
    procedure GenerateGameMap(const MapFile, ZoneName, PresetName: AnsiString; Width, Height, ObjectCount: Integer; Seed: Int64; Season: TXSeasonSet; WaterIndex: Integer; const InfoFile, TriggerFile, SoundVolumesFile, AmbientSoundsFile, MachineFile, MachineState, GuiFile, GuiState: AnsiString; LightName, CastleType: AnsiString; MapBorder: Boolean; PostState: AnsiString; KeepRecord: Boolean); overload; // @addr $7130A0 @identity GenerateGameMapWithSettings
    procedure UpdateMouseRay(X, Y: Integer); // @addr $716858
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $716B80
    procedure MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $716CE0
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @addr $7170A4
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @addr $716E2C
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @addr $716F68
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $7171E4
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $7172B0
    procedure KeyPress(Sender: TObject; var Key: Char); // @addr $717378
    procedure MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $716A2C
    procedure RayCastMouseRay(var Point: TVector); // @addr $717620 @ida "void __usercall $name(void *Self@<eax>, TVector *Point@<edx>);"
  published
    property MachineLibrary: TXStateMachineLibrary read FMachineLibrary;
    property Resource: TXResource read Resources;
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
    property Mode: TXProjectMode read FProjectMode write SetMode;
    property FileNameProject: AnsiString read FProjectFileName write FProjectFileName;
    property FileNameGameMap: AnsiString read FResourceFileName write FResourceFileName;
    property FileGameMapVersion: AnsiString read FVersion write FVersion;
    property MapCoreVersion: Integer read FCoreVersion;
    property EditManager: TXEditManager read FEditManager;
    property GameManager: TXGameManager read FGameManager;
    property RecordManager: TXRecordManager read FRecordManager;
    property ProjectName: AnsiString read FProjectName write FProjectName;
    property StartMapFile: AnsiString read FStartMapFile write FStartMapFile;
    property MapName: AnsiString read FMapScriptName write FMapScriptName;
    property MapDescription: AnsiString read FMapScriptState write FMapScriptState;
    property PatternPlayerName: AnsiString read FPatternPlayerName write FPatternPlayerName;
    property GuiBaseControl: TXBaseControl read GetGuiBaseControl;
    property DeltaTime: Double read FDeltaTime write FDeltaTime;
    property NewTime: Double read Time write Time;
    property TriggerManager: TXTriggerManager read GetTriggerManager;
    property AIRegionManager: TXAIRegionManager read GetAIRegionManager;
    property MouseRayX: Single read FMouseTerrainPosition[0] write FMouseTerrainPosition[0];
    property MouseRayY: Single read FMouseTerrainPosition[2] write FMouseTerrainPosition[2];
    property MouseRayZ: Single read FMouseTerrainPosition[1] write FMouseTerrainPosition[1];
    property CameraTrackList: TXCameraTrackList read GetCameraTrackList;
    property CameraList: TXCameraList read GetCameraList;
    property Camera: TXCamera read GetCamera;
    property SoundVolumes: TXSoundVolumes read GetSoundVolumes;
    property AmbientSound: TXAmbientThreadCollection read GetAmbientSound;
    property SoundManager: TXSoundManager read FSoundManager;
    property WasMouseDown: Boolean read FMouseDownPending write FMouseDownPending;
    property WasMouseUp: Boolean read FMouseUpPending write FMouseUpPending;
    property NeededMap: Boolean read FLoadMapNeeded write FLoadMapNeeded;
    property NeededMapFileName: AnsiString read FPendingMapFile write FPendingMapFile;
    property NeededGenMap: Boolean read FRegenerateMapNeeded write FRegenerateMapNeeded;
    property NeededGenMapFile: AnsiString read FMapRequestFileName write FMapRequestFileName;
    property NeededGenZone: AnsiString read FMapRequestZoneName write FMapRequestZoneName;
    property NeededGenPreset: AnsiString read FMapRequestPresetName write FMapRequestPresetName;
    property NeededGenWidth: Integer read FMapRequestWidth write FMapRequestWidth;
    property NeededGenHeight: Integer read FMapRequestHeight write FMapRequestHeight;
    property NeededGenNumCells: Integer read FMapRequestCount write FMapRequestCount;
    property NeededGenRandKey: Int64 read FMapRequestSeed write FMapRequestSeed;
    property NeededGenSeasonSetLibInd: Integer read FMapRequestSeasonSetIndex write FMapRequestSeasonSetIndex;
    property NeededGenSeasonInd: Integer read FMapRequestSeasonIndex write FMapRequestSeasonIndex;
    property NeededGenWaterInd: Integer read FMapRequestWaterIndex write FMapRequestWaterIndex;
    property NeededGenMapInfoFile: AnsiString read FMapRequestInfoFile write FMapRequestInfoFile;
    property NeededGenTrigFile: AnsiString read FMapRequestTriggerFile write FMapRequestTriggerFile;
    property NeededGenSndVolFile: AnsiString read FMapRequestSoundVolumesFile write FMapRequestSoundVolumesFile;
    property NeededGenAmbSndFile: AnsiString read FMapRequestAmbientSoundsFile write FMapRequestAmbientSoundsFile;
    property NeededGenInitMachineFile: AnsiString read FMapRequestMachineFile write FMapRequestMachineFile;
    property NeededGenInitMachineState: AnsiString read FMapRequestMachineState write FMapRequestMachineState;
    property NeededGenGuiFile: AnsiString read FMapRequestGuiFile write FMapRequestGuiFile;
    property NeededGenGuiState: AnsiString read FMapRequestGuiState write FMapRequestGuiState;
    property NeededGenLightName: AnsiString read FMapRequestLightName write FMapRequestLightName;
    property NeededGenCastleTypeName: AnsiString read FMapRequestCastleType write FMapRequestCastleType;
    property NeededGenBorder: Boolean read FMapRequestBorder write FMapRequestBorder;
    property NeededGenPostGenerationState: AnsiString read FMapRequestPostState write FMapRequestPostState;
    property NeededNewMap: Boolean read FResetMapNeeded write FResetMapNeeded;
    property NeededNewMapWidth: Integer read FResetMapWidth write FResetMapWidth;
    property NeededNewMapHeight: Integer read FResetMapHeight write FResetMapHeight;
    property NeededNewMapTilebrush: Integer read FResetMapSurface write FResetMapSurface;
    property NeededClose: Boolean read FCloseQuery write FCloseQuery;
    property NeededReload: Boolean read FReloadProjectNeeded write FReloadProjectNeeded;
    property WallConstructor: TXWallConstructor read FWallConstructor write FWallConstructor;
    property ProgressPauseMode: Boolean read GetProgressPauseMode write SetProgressPauseMode;
    property IsEditMode: Boolean read GetIsEditMode;
    property IsMouseNavigationMode: Boolean read GetIsMouseNavigationMode;
    property InvokeMouseMove: Boolean read FInvokeMouseMove write FInvokeMouseMove;
    property UserProfile: TXUserProfile read FUserProfile;
    property SnapShotBitmap: TBitmap read FMapSnapshot;
    property GameMapType: TXGameMapType read FCurrentGameMapType write FCurrentGameMapType;
    property ProjectBuildVersion: AnsiString read FBuildVersion;
    property SaveToGameRoot: Boolean read FUseLocalDataDirectory write FUseLocalDataDirectory;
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
  end;

var
  gProject: TXProject = nil; // @addr $8FA508 @indirect $8FC414
  gAppMutex: {$IFDEF CPUX86_64}THandle{$ELSE}Cardinal{$ENDIF}; // @addr $90513C @indirect $8FBCF0
  gAppExeName: AnsiString; // @addr $905140
  gNeedRestart: Boolean = False; // @addr $8FA50C
  gNeedRestartParam: AnsiString = ''; // @addr $8FA510

{$IFDEF LINUX}
procedure DoProjectRestart(ExeName: AnsiString);
{$ENDIF}

implementation

{$IFDEF FPC}
  {$IFNDEF LINUX}
    {$DEFINE XPROJECT_FPC_WIN}
  {$ENDIF}
{$ENDIF}

uses {$IFDEF OC3_REPLAY_AUDIT}XReplayAudit, {$ENDIF}XLanManager, XLan, XSeasonType, OSWKeyboard, OSWUtils, XHardwareUtils, XPattern, dsBase, XGameObject, Math, StrUtils, OSWOpenGL, OSWState, XMath, XTerrainBorders, XWorld, XButton, XTile, XMiniMap, XPHDR, XHighlight, XLODActor, XLODActorLibrary, XMaterialLibraryInterface, XStateMachine, DDS, OSWFileOSM, OSWTexture, OSWFullScreenViewer, OSWScreen, XWater, XLightShader, XShadowMap, XHorizonRender, XTopology, XParticleFX, OSWApplicationFileIO, SysUtils, OSWFileStream, XHash, XDMScript, XGroupDataViewer, OSWSound, XFont, XProgressBarCollection, XMapCover, debug, XLightPatterns, XArrowBrush, XStretchBrush, OSWCrossPlatform, XMisc{$IFDEF FPC}{$IFNDEF LINUX}, OSWGui, OSWVectorFileObjects, XAssetCache, XPortSettings, XReplayLiveOverlay, XNativeSettingsInjector, XScriptJIT64, XReplayScrubber, XBuiltinMods, XLiveModSwitcher, XScriptPerfTelemetry, XGPUInstancer, XDiagnostics, XAutoUpdater, XScriptModHooks, XDisplayModern{$IFDEF CPUX86_64}, XSteamStub64{$ENDIF}{$ENDIF}{$ENDIF};

var
  gLastLoadingProgressPumpMs: {$IFDEF FPC}QWord{$ELSE}DWORD{$ENDIF} = 0;
  {$IFDEF XPROJECT_FPC_WIN}
  gProgressStreamEventCounter: LongWord = 0;
  {$ENDIF}

procedure ResetLoadingProgressPump;
begin
  gLastLoadingProgressPumpMs := 0;
  {$IFDEF XPROJECT_FPC_WIN}
  gProgressStreamEventCounter := 0;
  {$ENDIF}
end;

procedure MarkLoadingProgressPumped;
begin
  {$IFDEF XPROJECT_FPC_WIN}
  if gPortSettings.FastParserAndIO then
    gLastLoadingProgressPumpMs := SysUtils.GetTickCount64;
  {$ENDIF}
end;

procedure PumpLoadingProgressUI(Proj: TXProject; PartIndex, Percent: Integer; Force: Boolean = False);
var
  NowMs: {$IFDEF FPC}QWord{$ELSE}DWORD{$ENDIF};
  IntervalMs: {$IFDEF FPC}QWord{$ELSE}DWORD{$ENDIF};
begin
  if (Proj = nil) or (Proj.RenderTree = nil) then Exit;
  if (not Proj.RenderTree.FProgressBar.UpdateProgress(PartIndex, Percent)) and (not Force) then Exit;
  if not Assigned(Proj.RenderTree.Scene.CurrentBuffer) then Exit;
  NowMs := {$IFDEF FPC}SysUtils.GetTickCount64{$ELSE}Windows.GetTickCount{$ENDIF};
  {$IFDEF XPROJECT_FPC_WIN}
  if gPortSettings.FastParserAndIO then
    IntervalMs := 33
  else
    IntervalMs := 35;
  {$ELSE}
  IntervalMs := 35;
  {$ENDIF}
  if Force or (gLastLoadingProgressPumpMs = 0) or
     ({$IFDEF FPC}(NowMs >= gLastLoadingProgressPumpMs) and (NowMs - gLastLoadingProgressPumpMs >= IntervalMs){$ELSE}DWORD(NowMs - gLastLoadingProgressPumpMs) >= IntervalMs{$ENDIF}) then
  begin
    gLastLoadingProgressPumpMs := NowMs;
    Proj.FViewer.Invalidate;
    Proj.ProcessMessages;
  end;
end;

{$IFDEF FPC}{$IFNDEF LINUX}
var
  gLiveOverlayInit: Boolean = False;
  gLiveOverlayQpcFreq: Int64 = 0;
  gLiveOverlayLastQpc: Int64 = 0;
  gLiveOverlayLimitQpc: Int64 = 0;
  gLiveOverlayFps: Double = 60.0;
  gLiveOverlayFrameMs: Double = 16.6;
  gLiveOverlayLastSnapCount: Integer = -1;
  gLiveOverlayLastVSync: Integer = -1;
  gLiveOverlayReplaySpeedActive: Boolean = False;
  gLiveOverlayBaseCamPtr: Pointer = nil;
  gLiveOverlayBaseSphereLen: Single = 0.0;
  gLiveOverlayBaseDepthOfView: Single = 0.0;
  gLiveOverlayBaseDynFogStart: Single = 1.0;
  gLiveOverlayBaseDynFogEnd: Single = 1.0;
  gLiveOverlayBaseDynFogDensity: Single = 1.0;
  gLiveOverlayBaseFogStart: Single = 0.0;
  gLiveOverlayBaseFogEnd: Single = 0.0;
  gLiveOverlayBaseFogAlpha: Single = 0.0;
  gLiveOverlayZoomApplied: Boolean = False;
  gLiveOverlayAppliedSphereLen: Single = 0.0;
  gLiveOverlayAppliedDepthOfView: Single = 0.0;
  gLiveOverlayAppliedDynFogStart: Single = 1.0;
  gLiveOverlayAppliedDynFogEnd: Single = 1.0;
  gLiveOverlayAppliedDynFogDensity: Single = 1.0;
  gLiveOverlayFogApplied: Boolean = False;
  gLiveOverlayAppliedFogStart: Single = 0.0;
  gLiveOverlayAppliedFogEnd: Single = 0.0;
  gLiveOverlayAppliedFogAlpha: Single = 0.0;
  gLastNewGameMapTopoMs: Double = 0.0;

function QpcElapsedMs(StartQpc, EndQpc, Freq: Int64): Double;
begin
  if (Freq > 0) and (EndQpc >= StartQpc) then
    Result := (EndQpc - StartQpc) * 1000.0 / Freq
  else
    Result := 0.0;
end;

{$IFDEF CPUX86_64}
function ShouldKeepAssetsResidentWin64: Boolean;
var
  S: PPortSettings;
begin
  Result := False;
  if LiveModIsReloadRequested or IsLiveModReloadInProgress then Exit;
  S := GetPortSettings;
  if S = nil then Exit;
  Result := S^.KeepAssetsResidentWin64 and BuiltinModIsEnabled(bmResidentAssets);
end;
{$ENDIF}

type
  TPrefetchPathArray = array of AnsiString;

procedure PrefetchPushPath(var Paths: TPrefetchPathArray; var Count: Integer; const Path: AnsiString);
var
  NewCap: Integer;
begin
  if Path = '' then Exit;
  if Count >= Length(Paths) then
  begin
    NewCap := Length(Paths) * 2;
    if NewCap < 64 then NewCap := 64;
    SetLength(Paths, NewCap);
  end;
  Paths[Count] := Path;
  Inc(Count);
end;

function PrefetchKeyEqualsAsciiCI(P: PAnsiChar; Len: Integer; const Expected: AnsiString): Boolean;
var
  I: Integer;
  CA, CB: Byte;
begin
  if Len <> Length(Expected) then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to Len - 1 do
  begin
    CA := Ord(P[I]);
    CB := Ord(Expected[I + 1]);
    if CA <> CB then
    begin
      if (CA >= Ord('A')) and (CA <= Ord('Z')) then Inc(CA, 32);
      if (CB >= Ord('A')) and (CB <= Ord('Z')) then Inc(CB, 32);
      if CA <> CB then
      begin
        Result := False;
        Exit;
      end;
    end;
  end;
  Result := True;
end;

procedure CollectCachedAALSubAssetPaths(const AALPath: AnsiString; var Paths: TPrefetchPathArray; var Count: Integer);
var
  Cache: TAssetMemoryCache;
  View: TCustomMemoryStream;
  Buf, Cur, EndPtr, LineStart, EqPos, KeyStart, KeyEnd, ValStart, ValEnd: PAnsiChar;
  KeyLen, ValLen: Integer;
  ValStr: AnsiString;
begin
  if AALPath = '' then Exit;
  Cache := GlobalAssetCache;
  if Cache = nil then Exit;
  View := Cache.OpenReadView(AALPath);
  if View = nil then Exit;
  try
    if (View.Memory = nil) or (View.Size <= 0) then Exit;
    Buf := PAnsiChar(View.Memory);
    EndPtr := Buf + PtrInt(View.Size);
    Cur := Buf;
    while Cur < EndPtr do
    begin
      LineStart := Cur;
      EqPos := nil;
      while (Cur < EndPtr) and (Cur^ <> #10) and (Cur^ <> #13) do
      begin
        if (EqPos = nil) and (Cur^ = '=') then
          EqPos := Cur;
        Inc(Cur);
      end;
      if EqPos <> nil then
      begin
        KeyStart := LineStart;
        while (KeyStart < EqPos) and (KeyStart^ <= ' ') do Inc(KeyStart);
        KeyEnd := EqPos;
        while (KeyEnd > KeyStart) and ((KeyEnd - 1)^ <= ' ') do Dec(KeyEnd);
        KeyLen := PtrInt(KeyEnd - KeyStart);
        if (KeyLen >= 20) and (
             PrefetchKeyEqualsAsciiCI(KeyStart, KeyLen, 'MeshObjects.LoadFromFile') or
             PrefetchKeyEqualsAsciiCI(KeyStart, KeyLen, 'Animations.LoadFromFile') or
             PrefetchKeyEqualsAsciiCI(KeyStart, KeyLen, 'TransformationFrameList.LoadFromFile') or
             PrefetchKeyEqualsAsciiCI(KeyStart, KeyLen, 'TangentSpaceFileName')
           ) then
        begin
          ValStart := EqPos + 1;
          while (ValStart < Cur) and (ValStart^ <= ' ') do Inc(ValStart);
          ValEnd := Cur;
          while (ValEnd > ValStart) and (((ValEnd - 1)^ <= ' ') or ((ValEnd - 1)^ = ';')) do Dec(ValEnd);
          if (ValEnd > ValStart) and (ValStart^ = '"') and ((ValEnd - 1)^ = '"') then
          begin
            Inc(ValStart);
            Dec(ValEnd);
          end;
          ValLen := PtrInt(ValEnd - ValStart);
          if ValLen > 0 then
          begin
            SetString(ValStr, ValStart, ValLen);
            if (not SameText(ValStr, '[nil]')) and (not SameText(ValStr, 'null')) then
              PrefetchPushPath(Paths, Count, ValStr);
          end;
        end;
      end;
      while (Cur < EndPtr) and ((Cur^ = #10) or (Cur^ = #13)) do
        Inc(Cur);
    end;
  finally
    View.Free;
  end;
end;

procedure CollectLibMaterialTexturePaths(LibMat: TOSWLibMaterial; var Paths: TPrefetchPathArray; var Count: Integer);
var
  Tex: TOSWTexture;
  Img: TOSWTextureImage;
  Side: TOSWCubeMapTarget;
begin
  if LibMat = nil then Exit;
  Tex := LibMat.Material.GetTexture;
  if (Tex = nil) or Tex.IsHandleAllocated then Exit;
  Img := Tex.FImage;
  if Img = nil then Exit;
  if Img is TOSWDDSImage then
    PrefetchPushPath(Paths, Count, TOSWDDSImage(Img).FFileName)
  else if Img is TOSWPicFileImage then
    PrefetchPushPath(Paths, Count, TOSWPicFileImage(Img).PictureFileName)
  else if Img is TOSWCubeMapImage then
  begin
    for Side := cmtPX to cmtNZ do
      PrefetchPushPath(Paths, Count, TOSWCubeMapImage(Img).FFileNames[Side]);
  end;
end;

procedure CollectMatLibRequestedTexturePaths(MatLibIfc: TXMaterialLibraryInterface;
  var Paths: TPrefetchPathArray; var Count: Integer);
var
  I, J: Integer;
  LibMat, ShaderMat: TOSWLibMaterial;
  Tex: TOSWTexture;
  ShaderItem: TOSWShaderTexExItem;
begin
  if (MatLibIfc = nil) or (MatLibIfc.MaterialLibrary = nil) or (MatLibIfc.MaterialLibrary.Materials = nil) then
    Exit;
  for I := 0 to MatLibIfc.MaterialLibrary.Materials.Count - 1 do
  begin
    LibMat := MatLibIfc.MaterialLibrary.Materials.GetItems(I);
    if (LibMat <> nil) and LibMat.FRequested then
    begin
      CollectLibMaterialTexturePaths(LibMat, Paths, Count);
      Tex := LibMat.Material.GetTexture;
      if ((Tex = nil) or (not Tex.IsHandleAllocated)) and
         (MatLibIfc.FImageNames <> nil) and (I < MatLibIfc.FImageNames.Count) and
         (MatLibIfc.FImageNames[I] <> '') then
        PrefetchPushPath(Paths, Count, MatLibIfc.FImageNames[I]);
      if LibMat.FShaderTextures <> nil then
      begin
        for J := 0 to LibMat.FShaderTextures.Count - 1 do
        begin
          ShaderItem := LibMat.FShaderTextures.Get(J);
          if ShaderItem <> nil then
          begin
            ShaderMat := ShaderItem.GetLibMat;
            if (ShaderMat <> nil) and (ShaderMat <> LibMat) then
              CollectLibMaterialTexturePaths(ShaderMat, Paths, Count);
          end;
        end;
      end;
    end;
  end;
end;

procedure PrefetchMapGenMetaFilesParallel(Proj: TXProject;
  const InfoFile, TriggerFile, SoundVolumesFile, AmbientSoundsFile, MachineFile, GuiFile: AnsiString);
var
  Paths: TPrefetchPathArray;
  Count: Integer;
begin
  if (Proj = nil) or (not gPortSettings.FastParserAndIO) then Exit;
  Count := 0;
  PrefetchPushPath(Paths, Count, InfoFile);
  PrefetchPushPath(Paths, Count, TriggerFile);
  PrefetchPushPath(Paths, Count, SoundVolumesFile);
  PrefetchPushPath(Paths, Count, AmbientSoundsFile);
  PrefetchPushPath(Paths, Count, MachineFile);
  PrefetchPushPath(Paths, Count, GuiFile);
  if (Proj.Resources <> nil) and (Proj.Resources.FPatternCollection <> nil) then
    PrefetchPushPath(Paths, Count, Proj.Resources.FPatternCollection.FFileName);
  if Count > 0 then
  begin
    SetLength(Paths, Count);
    OSWPrefetchAssetsParallel(Paths);
  end;
end;

procedure PrefetchPreloadActorsParallel(Proj: TXProject);
var
  Stage1Paths, AALPaths, Stage2Paths: TPrefetchPathArray;
  Count1, AALCount, Count2, I: Integer;
  Item: TXLODActorLibItem;
begin
  if (Proj = nil) or (Proj.Resources = nil) or (Proj.Resources.FLODActorLibrary = nil) or
     (not gPortSettings.FastParserAndIO) then
    Exit;

  Count1 := 0;
  AALCount := 0;
  for I := 0 to Proj.Resources.FLODActorLibrary.Count - 1 do
  begin
    Item := Proj.Resources.FLODActorLibrary.GetLibItems(I);
    if (Item <> nil) and Item.FPreload and (not Item.GetLODActorLoaded) then
    begin
      if Item.FFileName <> '' then
      begin
        PrefetchPushPath(Stage1Paths, Count1, Item.FFileName);
        PrefetchPushPath(AALPaths, AALCount, Item.FFileName);
      end;
      if (Item.FMaterialLibraryItem <> nil) and
         (not Item.FMaterialLibraryItem.GetMaterialLibraryInterfaceLoaded) and
         (Item.FMaterialLibraryItem.FFileName <> '') then
        PrefetchPushPath(Stage1Paths, Count1, Item.FMaterialLibraryItem.FFileName);
    end;
  end;

  if Count1 > 0 then
  begin
    SetLength(Stage1Paths, Count1);
    OSWPrefetchAssetsParallel(Stage1Paths);
  end;

  { Now scan cached .aal headers in RAM to prefetch all referenced .osm/.aaf/.tfl files in parallel }
  if AALCount > 0 then
  begin
    Count2 := 0;
    for I := 0 to AALCount - 1 do
      CollectCachedAALSubAssetPaths(AALPaths[I], Stage2Paths, Count2);
    if Count2 > 0 then
    begin
      SetLength(Stage2Paths, Count2);
      OSWPrefetchAssetsParallel(Stage2Paths);
    end;
  end;
end;

procedure PrefetchRequestedAssetsParallel(Proj: TXProject);
var
  Paths: TPrefetchPathArray;
  Count, I, J: Integer;
  Samples: TOSWSoundSamples;
  Sample: TOSWSoundSample;
begin
  if (Proj = nil) or (Proj.Resources = nil) or (not gPortSettings.FastParserAndIO) then
    Exit;

  Count := 0;
  if Proj.Resources.Decals <> nil then
    CollectMatLibRequestedTexturePaths(Proj.Resources.Decals.MaterialLibraryInterface, Paths, Count);
  CollectMatLibRequestedTexturePaths(Proj.Resources.FPFXMaterialLibrary, Paths, Count);
  if Proj.Resources.FMaterialLibraryInterfaceCollection <> nil then
  begin
    for I := 0 to Proj.Resources.FMaterialLibraryInterfaceCollection.Count - 1 do
      CollectMatLibRequestedTexturePaths(
        Proj.Resources.FMaterialLibraryInterfaceCollection.GetItems(I).FMaterialLibrary, Paths, Count);
  end;

  if Proj.Resources.FSoundLibraryCollection <> nil then
  begin
    for I := Proj.Resources.FSoundLibraryCollection.Count - 1 downto 0 do
    begin
      Samples := Proj.Resources.FSoundLibraryCollection.GetItems(I).FSoundLibrary.FSamples;
      if Samples = nil then Continue;
      for J := Samples.Count - 1 downto 0 do
      begin
        Sample := Samples.GetItems(J);
        if (Sample <> nil) and Sample.FRequested and (not Sample.GetLoaded) and (Sample.FPath <> '') then
          PrefetchPushPath(Paths, Count, Sample.FPath);
      end;
    end;
  end;

  if Count > 0 then
  begin
    SetLength(Paths, Count);
    OSWPrefetchAssetsParallel(Paths);
  end;
end;

function SyncPortSettingsToOverlayView(const S: TPortSettings): TPortSettingsView;
begin
  Result := DefaultPortSettingsView;
  Result.NativeJit64 := S.ScriptJIT64;
  Result.ShowFpsHud := S.ShowFpsOverlay;
  Result.FpsLimit := S.FpsLimit;
  Result.VSyncMode := S.VSyncMode;
  Result.FastBoot := S.FastBoot;
  Result.ExtendedCameraZoom := S.ExtendedCameraZoom;
  Result.CleanStereoAudio := S.AudioDisableHRTF;
  Result.ReplayScrubberEnabled := S.ReplayScrubberEnabled;
  Result.ReplaySnapshotIntervalSec := S.ReplaySnapshotIntervalSec;
  Result.ShowReplayControlBar := S.ShowReplayHud;
end;

procedure ApplyOverlayViewToPortSettings(const V: TPortSettingsView; var S: TPortSettings);
begin
  S.ScriptJIT64 := V.NativeJit64;
  S.ShowFpsOverlay := V.ShowFpsHud;
  S.FpsLimit := V.FpsLimit;
  S.VSyncMode := V.VSyncMode;
  S.FastBoot := V.FastBoot;
  S.ExtendedCameraZoom := V.ExtendedCameraZoom;
  S.AudioDisableHRTF := V.CleanStereoAudio;
  S.ReplayScrubberEnabled := V.ReplayScrubberEnabled;
  S.ReplaySnapshotIntervalSec := V.ReplaySnapshotIntervalSec;
  S.ShowReplayHud := V.ShowReplayControlBar;
  NormalizePortSettings(S);
end;

procedure ApplyLivePortSettingsForProject(Proj: TXProject);
  function MaxS(A, B: Single): Single;
  begin
    if A > B then Result := A else Result := B;
  end;
  function MinS(A, B: Single): Single;
  begin
    if A < B then Result := A else Result := B;
  end;
var
  S: PPortSettings;
  Cam: TXCamera;
  FogEnv: TOSWFogEnvironment;
  TargetSphereLen, TargetDepthOfView, ZoomScale, FogScale: Single;
  TargetDynFogStart, TargetDynFogEnd, TargetDynFogDensity: Single;
  TargetFogStart, TargetFogEnd, TargetFogAlpha: Single;
  HDepth: Single;
begin
  if Proj = nil then Exit;
  S := GetPortSettings;
  if S = nil then Exit;
  BuiltinModsSyncFromSettings;

  if GlobalScriptJIT64 <> nil then
    GlobalScriptJIT64.Enabled := S^.ScriptJIT64;

  if (Proj.FViewer <> nil) and (gLiveOverlayLastVSync <> S^.VSyncMode) then
  begin
    gLiveOverlayLastVSync := S^.VSyncMode;
    if S^.VSyncMode = cVSyncOff then
      Proj.FViewer.SetVSyncMode(vsmNoSync)
    else
      Proj.FViewer.SetVSyncMode(vsmSync);
  end;

  Cam := Proj.Camera;
  if Cam <> nil then
  begin
    if (gLiveOverlayBaseCamPtr <> Pointer(Cam)) or (gLiveOverlayBaseSphereLen <= 0.0) then
    begin
      gLiveOverlayBaseCamPtr := Pointer(Cam);
      gLiveOverlayBaseSphereLen := Cam.FRestrictInfo.SphereLength;
      if gLiveOverlayBaseSphereLen <= 0.0 then
        gLiveOverlayBaseSphereLen := 10.0;
      gLiveOverlayBaseDepthOfView := Cam.DepthOfView;
      if gLiveOverlayBaseDepthOfView <= 0.0 then
        gLiveOverlayBaseDepthOfView := 50.0;
      gLiveOverlayBaseDynFogStart := Cam.FDynFogStart;
      gLiveOverlayBaseDynFogEnd := Cam.FDynFogEnd;
      gLiveOverlayBaseDynFogDensity := Cam.FDynFogDensity;
      gLiveOverlayZoomApplied := False;
      gLiveOverlayFogApplied := False;
    end
    else if gLiveOverlayZoomApplied then
    begin
      // Refresh baselines if map load / camera preset / script updated the camera externally.
      if (Cam.FRestrictInfo.SphereLength > 0.0) and
         (Abs(Cam.FRestrictInfo.SphereLength - gLiveOverlayAppliedSphereLen) > 0.01) then
        gLiveOverlayBaseSphereLen := Cam.FRestrictInfo.SphereLength;
      if (Cam.DepthOfView > 0.0) and
         (Abs(Cam.DepthOfView - gLiveOverlayAppliedDepthOfView) > 0.01) then
        gLiveOverlayBaseDepthOfView := Cam.DepthOfView;
      if Abs(Cam.FDynFogStart - gLiveOverlayAppliedDynFogStart) > 0.001 then
        gLiveOverlayBaseDynFogStart := Cam.FDynFogStart;
      if Abs(Cam.FDynFogEnd - gLiveOverlayAppliedDynFogEnd) > 0.001 then
        gLiveOverlayBaseDynFogEnd := Cam.FDynFogEnd;
      if Abs(Cam.FDynFogDensity - gLiveOverlayAppliedDynFogDensity) > 0.001 then
        gLiveOverlayBaseDynFogDensity := Cam.FDynFogDensity;
    end
    else
    begin
      if Cam.FRestrictInfo.SphereLength > 0.0 then
        gLiveOverlayBaseSphereLen := Cam.FRestrictInfo.SphereLength;
      if Cam.DepthOfView > 0.0 then
        gLiveOverlayBaseDepthOfView := Cam.DepthOfView
      else if gLiveOverlayBaseDepthOfView <= 0.0 then
        gLiveOverlayBaseDepthOfView := 50.0;
      gLiveOverlayBaseDynFogStart := Cam.FDynFogStart;
      gLiveOverlayBaseDynFogEnd := Cam.FDynFogEnd;
      gLiveOverlayBaseDynFogDensity := Cam.FDynFogDensity;
    end;

    FogEnv := nil;
    if (Proj.Scene <> nil) and (Proj.Scene.CurrentBuffer <> nil) then
      FogEnv := Proj.Scene.CurrentBuffer.FogEnvironment;

    if S^.ExtendedCameraZoom and BuiltinModIsEnabled(bmExtendedZoom) then
    begin
      TargetSphereLen := MaxS(gLiveOverlayBaseSphereLen * 2.2, 36.0);
      ZoomScale := TargetSphereLen / MaxS(gLiveOverlayBaseSphereLen, 1.0);
      TargetDepthOfView := MaxS(gLiveOverlayBaseDepthOfView * 3.0, 260.0);
      if TargetDepthOfView < TargetSphereLen * 7.5 then
        TargetDepthOfView := TargetSphereLen * 7.5;
      if (Proj.RenderTree <> nil) and (Proj.RenderTree.FHorizon <> nil) then
      begin
        HDepth := Proj.RenderTree.FHorizon.GetHDepthOfView;
        if (HDepth > 0.0) and (not Proj.RenderTree.FHorizon.FEnabled) and
           (TargetDepthOfView < HDepth) then
          TargetDepthOfView := MinS(HDepth, MaxS(TargetDepthOfView, 400.0));
      end;

      if Abs(Cam.FRestrictInfo.SphereLength - TargetSphereLen) > 0.01 then
        Cam.FRestrictInfo.SphereLength := TargetSphereLen;
      if Abs(Cam.DepthOfView - TargetDepthOfView) > 0.01 then
        Cam.SetDepthOfView(TargetDepthOfView);

      FogScale := MaxS(ZoomScale, 2.5);
      TargetDynFogStart := gLiveOverlayBaseDynFogStart * MaxS(ZoomScale, 2.2);
      TargetDynFogEnd := gLiveOverlayBaseDynFogEnd * MaxS(ZoomScale, 3.0);
      if gLiveOverlayBaseDynFogDensity > 0.0 then
        TargetDynFogDensity := gLiveOverlayBaseDynFogDensity / MaxS(ZoomScale, 2.2)
      else
        TargetDynFogDensity := gLiveOverlayBaseDynFogDensity;

      Cam.FDynFogStart := TargetDynFogStart;
      Cam.FDynFogEnd := TargetDynFogEnd;
      Cam.FDynFogDensity := TargetDynFogDensity;

      gLiveOverlayAppliedSphereLen := Cam.FRestrictInfo.SphereLength;
      gLiveOverlayAppliedDepthOfView := Cam.DepthOfView;
      gLiveOverlayAppliedDynFogStart := Cam.FDynFogStart;
      gLiveOverlayAppliedDynFogEnd := Cam.FDynFogEnd;
      gLiveOverlayAppliedDynFogDensity := Cam.FDynFogDensity;
      gLiveOverlayZoomApplied := True;

      if FogEnv <> nil then
      begin
        if (not gLiveOverlayFogApplied) or
           (Abs(FogEnv.FogStart - gLiveOverlayAppliedFogStart) > 0.01) or
           (Abs(FogEnv.FogEnd - gLiveOverlayAppliedFogEnd) > 0.01) or
           (Abs(FogEnv.Color.Channels[3] - gLiveOverlayAppliedFogAlpha) > 0.0001) then
        begin
          gLiveOverlayBaseFogStart := FogEnv.FogStart;
          gLiveOverlayBaseFogEnd := FogEnv.FogEnd;
          gLiveOverlayBaseFogAlpha := FogEnv.Color.Channels[3];
        end;

        TargetFogEnd := MaxS(gLiveOverlayBaseFogEnd * FogScale, TargetDepthOfView * 0.90);
        if gLiveOverlayBaseFogEnd > 0.01 then
          TargetFogStart := MaxS(gLiveOverlayBaseFogStart * (TargetFogEnd / gLiveOverlayBaseFogEnd), TargetFogEnd * 0.25)
        else
          TargetFogStart := MaxS(gLiveOverlayBaseFogStart * FogScale, TargetFogEnd * 0.25);
        if TargetFogStart > TargetFogEnd * 0.85 then
          TargetFogStart := TargetFogEnd * 0.85;
        if FogEnv.FogMode in [fmExp, fmExp2] then
          TargetFogAlpha := gLiveOverlayBaseFogAlpha / FogScale
        else
          TargetFogAlpha := gLiveOverlayBaseFogAlpha;

        FogEnv.SetFogStart(TargetFogStart);
        FogEnv.SetFogEnd(TargetFogEnd);
        if FogEnv.FogMode in [fmExp, fmExp2] then
          FogEnv.Color.SetColorComponent(3, TargetFogAlpha);

        gLiveOverlayAppliedFogStart := FogEnv.FogStart;
        gLiveOverlayAppliedFogEnd := FogEnv.FogEnd;
        gLiveOverlayAppliedFogAlpha := FogEnv.Color.Channels[3];
        gLiveOverlayFogApplied := True;
      end;
    end
    else
    begin
      if gLiveOverlayZoomApplied then
      begin
        if gLiveOverlayBaseSphereLen > 0.0 then
          Cam.FRestrictInfo.SphereLength := gLiveOverlayBaseSphereLen;
        if gLiveOverlayBaseDepthOfView > 0.0 then
          Cam.SetDepthOfView(gLiveOverlayBaseDepthOfView);
        Cam.FDynFogStart := gLiveOverlayBaseDynFogStart;
        Cam.FDynFogEnd := gLiveOverlayBaseDynFogEnd;
        Cam.FDynFogDensity := gLiveOverlayBaseDynFogDensity;
        gLiveOverlayZoomApplied := False;
      end;
      if gLiveOverlayFogApplied then
      begin
        if FogEnv <> nil then
        begin
          if Abs(FogEnv.FogStart - gLiveOverlayAppliedFogStart) <= 0.01 then
            FogEnv.SetFogStart(gLiveOverlayBaseFogStart);
          if Abs(FogEnv.FogEnd - gLiveOverlayAppliedFogEnd) <= 0.01 then
            FogEnv.SetFogEnd(gLiveOverlayBaseFogEnd);
          if (FogEnv.FogMode in [fmExp, fmExp2]) and
             (Abs(FogEnv.Color.Channels[3] - gLiveOverlayAppliedFogAlpha) <= 0.0001) then
            FogEnv.Color.SetColorComponent(3, gLiveOverlayBaseFogAlpha);
        end;
        gLiveOverlayFogApplied := False;
      end;
    end;
  end;
end;

procedure OverlayOnSeek(TargetNorm: Double; TargetTick: Integer);
var
  TotalSec: Double;
begin
  if (gProject = nil) or (gProject.FRecordManager = nil) then Exit;
  TotalSec := gProject.FRecordManager.GetReplayTotalTime;
  if TotalSec > 0.0 then
    gProject.FRecordManager.RequestReplaySeek(TargetNorm * TotalSec);
end;

procedure OverlayOnStepSeconds(DeltaSeconds: Double);
begin
  if (gProject = nil) or (gProject.FRecordManager = nil) then Exit;
  gProject.FRecordManager.RequestReplaySeek(
    gProject.FRecordManager.GetReplayCurrentTime + DeltaSeconds);
end;

procedure OverlayOnTogglePause;
begin
  if (gProject = nil) or (gProject.FRecordManager = nil) then Exit;
  gProject.FRecordManager.ToggleReplayPause;
end;

procedure OverlayOnJumpStart;
begin
  if (gProject = nil) or (gProject.FRecordManager = nil) then Exit;
  gProject.FRecordManager.RequestReplaySeek(0.0);
end;

procedure OverlayOnSetSpeed(SpeedMultiplier: Double);
begin
  if (gProject = nil) or (gProject.FRecordManager = nil) then Exit;
  gProject.FRecordManager.SetReplaySpeed(SpeedMultiplier);
end;

procedure OverlayOnSettingsChanged(const V: TPortSettingsView);
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S = nil then Exit;
  ApplyOverlayViewToPortSettings(V, S^);
  ApplyLivePortSettingsForProject(gProject);
end;

procedure OverlayOnSaveSettings(const V: TPortSettingsView);
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S = nil then Exit;
  ApplyOverlayViewToPortSettings(V, S^);
  SavePortSettings;
  ApplyLivePortSettingsForProject(gProject);
end;

procedure OverlayOnToggleReplayBar(NewValue: Boolean);
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S <> nil then
    S^.ShowReplayHud := NewValue;
end;

procedure OverlayOnToggleFpsHud(NewValue: Boolean);
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S <> nil then
    SetShowFpsOverlay(S^, NewValue);
end;

procedure OverlayOnRequestSnapshot;
begin
  if BuiltinModIsEnabled(bmReplayScrubber) and
     (gProject <> nil) and (gProject.FRecordManager <> nil) then
    gProject.FRecordManager.RequestManualReplaySnapshot;
end;

procedure OverlayOnToggleCollapsed(NewValue: Boolean);
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S <> nil then
    S^.ReplayOverlayCollapsed := NewValue;
end;

procedure SyncDiagnosticsPerfSummary;
var
  S: PPortSettings;
begin
  S := GetPortSettings;
  if S = nil then Exit;
  DiagSetPerfSettingsSummary(Format(
    'Preset=%d VSync=%d FpsLim=%d JIT64=%d Inst=%d AutoLOD=%d AnimDetail=%d UnitLod=%d FastGfx=%d MtPrep=%d MtSim=%d Decouple=%d FastIO=%d FastMap=%d FastPath=%d Replay=%d',
    [PortSettingsDetectPreset, S^.VSyncMode, S^.FpsLimit, Ord(S^.ScriptJIT64),
     Ord(S^.GpuSkinnedInstancing), Ord(S^.AutoSkinnedLod), S^.AnimDetailMode,
     S^.UnitLodMode, S^.FastGraphicsMode, Ord(S^.MtInstancePrep), Ord(S^.MtSimPool),
     Ord(S^.RenderSimDecoupling), Ord(S^.FastParserAndIO), Ord(S^.FastMinimap),
     Ord(S^.FastPathAndSpatial), Ord(S^.ModReplayScrubber)]));
end;

function HasProjectCliSwitch(const SwitchName: AnsiString): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 1 to ParamCount do
    if SameText(ParamStr(I), SwitchName) then
    begin
      Result := True;
      Exit;
    end;
end;

procedure OnNativeSettingsChanged;
begin
  ApplyLivePortSettingsForProject(gProject);
  SyncDiagnosticsPerfSummary;
end;

procedure OnNativeSettingsSaved;
begin
  ApplyLivePortSettingsForProject(gProject);
  SyncDiagnosticsPerfSummary;
  DiagFlushLog;
end;

procedure SyncPortUILangFromProject(Proj: TXProject);
var
  LocalePath: AnsiString;
begin
  if (Proj = nil) or (Proj.Resources = nil) then Exit;
  LocalePath := Proj.Resources.GetLocaleTableFileName;
  if LocalePath = '' then
    LocalePath := Proj.Resources.GetLocaleTableListFileName;
  if LocalePath <> '' then
    SyncPortUILangFromLocalePath(LocalePath);
end;

procedure ProvideActiveModsForPerfReport(out Mods: TScriptPerfModInfoArray);
var
  I, Total, OutCount: Integer;
  E: TLiveModEntry;
begin
  Mods := nil;
  Total := LiveModCount;
  if Total <= 0 then Exit;
  SetLength(Mods, Total);
  OutCount := 0;
  for I := 0 to Total - 1 do
  begin
    E := LiveModGetEntry(I);
    if E.ActiveEnabled then
    begin
      Mods[OutCount].Title := E.Title;
      Mods[OutCount].DirPath := E.DirPath;
      Mods[OutCount].WorkshopID := Int64(E.WorkshopID);
      Mods[OutCount].IsWorkshop := E.IsWorkshop;
      Mods[OutCount].FileCount := E.FileCount;
      Inc(OutCount);
    end;
  end;
  SetLength(Mods, OutCount);
end;

procedure EnsureLiveOverlayInitialized(Proj: TXProject);
var
  Overlay: TReplayLiveOverlay;
  Cbs: TReplayOverlayCallbacks;
  S: PPortSettings;
  GlVen, GlRen, GlVer: PAnsiChar;
  VStr, RStr, VerStr: AnsiString;
begin
  if gLiveOverlayInit then Exit;
  gLiveOverlayInit := True;
  LoadPortSettings;
  BuiltinModsSyncFromSettings;
  S := GetPortSettings;
  Overlay := GetReplayLiveOverlay;
  Overlay.SetUseExternalSettingsPanel(True);
  Cbs := EmptyReplayOverlayCallbacks;
  Cbs.OnSeek := OverlayOnSeek;
  Cbs.OnStepSeconds := OverlayOnStepSeconds;
  Cbs.OnTogglePause := OverlayOnTogglePause;
  Cbs.OnJumpStart := OverlayOnJumpStart;
  Cbs.OnSetSpeed := OverlayOnSetSpeed;
  Cbs.OnSettingsChanged := OverlayOnSettingsChanged;
  Cbs.OnSaveSettings := OverlayOnSaveSettings;
  Cbs.OnToggleReplayBar := OverlayOnToggleReplayBar;
  Cbs.OnToggleFpsHud := OverlayOnToggleFpsHud;
  Cbs.OnRequestSnapshot := OverlayOnRequestSnapshot;
  Cbs.OnToggleCollapsed := OverlayOnToggleCollapsed;
  Overlay.SetCallbacks(Cbs);
  SetNativeSettingsCallbacks(@OnNativeSettingsChanged, @OnNativeSettingsSaved);
  ScriptPerfSetActiveModsProvider(@ProvideActiveModsForPerfReport);
  if S <> nil then
  begin
    Overlay.SetSettings(SyncPortSettingsToOverlayView(S^));
    Overlay.SetShowFpsOverlay(S^.ShowFpsOverlay);
    Overlay.SetFpsOverlayMode(S^.FpsOverlayMode);
    Overlay.SetFpsOverlayCorner(S^.FpsOverlayCorner);
    Overlay.SetShowReplayBar(S^.ShowReplayHud and S^.ModReplayScrubber);
    Overlay.SetReplayCollapsed(S^.ReplayOverlayCollapsed);
  end;
  ApplyLivePortSettingsForProject(Proj);
  SyncPortUILangFromProject(Proj);
  DiagSetSaveDir(OSWGetAppSaveDirectoryPath);
  if wglGetCurrentContext <> 0 then
  begin
    GlVen := PAnsiChar(glGetString($1F00)); // GL_VENDOR
    GlRen := PAnsiChar(glGetString($1F01)); // GL_RENDERER
    GlVer := PAnsiChar(glGetString($1F02)); // GL_VERSION
    if GlVen <> nil then VStr := AnsiString(GlVen) else VStr := '';
    if GlRen <> nil then RStr := AnsiString(GlRen) else RStr := '';
    if GlVer <> nil then VerStr := AnsiString(GlVer) else VerStr := '';
    DiagSetGpuInfo(VStr, RStr, VerStr);
  end;
  DiagSetModsStatus(ScriptModHooksCount, ScriptModHooksModCount, LiveModCount, '');
  {$IFDEF CPUX86_64}
  begin
    if Steam64GetStatus.SteamInitialized then
      DiagSetSteamStatus(True, 'mode=steam_api64, dll=' + Steam64GetStatus.LoadedDllPath)
    else if Steam64GetStatus.IsOfflineFallback then
      DiagSetSteamStatus(False, 'offline fallback (' + Steam64GetStatus.LastErrorMessage + ')')
    else
      DiagSetSteamStatus(False, 'not initialized');
  end;
  {$ENDIF}
  SyncDiagnosticsPerfSummary;
  DiagFlushLog;
  if (S <> nil) and S^.AutoCheckUpdates and (not HasProjectCliSwitch('-noupdate')) then
    UpdaterStartCheck(S^.AutoApplyUpdates);
end;

function FindGuiControlRecursive(Root: TOSWBaseSceneObject; const CtrlName: AnsiString): TOSWBaseGuiControl;
var
  I: Integer;
  Child: TOSWBaseSceneObject;
begin
  Result := nil;
  if Root = nil then Exit;
  if (Root is TOSWBaseGuiControl) and SameText(TOSWBaseGuiControl(Root).FName, CtrlName) then
  begin
    Result := TOSWBaseGuiControl(Root);
    Exit;
  end;
  for I := 0 to Root.GetCount - 1 do
  begin
    Child := Root.Get(I);
    if Child <> nil then
    begin
      Result := FindGuiControlRecursive(Child, CtrlName);
      if Result <> nil then Exit;
    end;
  end;
end;

function IsGuiControlTreeVisible(Ctrl: TOSWBaseSceneObject): Boolean;
var
  Cur: TOSWBaseSceneObject;
begin
  Result := False;
  if Ctrl = nil then Exit;
  Cur := Ctrl;
  while Cur <> nil do
  begin
    if not Cur.FVisible then Exit;
    if Cur is TXBaseControl then Break;
    Cur := Cur.FParent;
  end;
  Result := True;
end;

procedure UpdateLiveOverlayFromProject(Proj: TXProject; RenderOnly: Boolean = False);
var
  Overlay: TReplayLiveOverlay;
  St: TReplayOverlayState;
  NowQpc: Int64;
  DtMs, InstFps, TotalSec: Double;
  MemMB, SnapCount, I: Integer;
  SnapPositions: array of Double;
  Meta: TKeyframeMetadata;
  GuiRoot: TXBaseControl;
  SettingsCtrl: TOSWBaseGuiControl;
  NativeOpen: Boolean;
  AnchorRightX, AnchorTopY, AnchorH: Integer;
  ScaleX, ScaleY: Single;
  HeapSt: TFPCHeapStatus;
  InstBatches, InstObjects, SkinBatches, SkinUnits, UniqPoses, SkinFallbacks: Integer;
begin
  if Proj = nil then Exit;
  if UpdaterShouldExitProcess then
  begin
    DiagFlushLog;
    Windows.ExitProcess(0);
  end;
  Overlay := GetReplayLiveOverlay;

  DtMs := 0.0;
  if gLiveOverlayQpcFreq = 0 then
    Windows.QueryPerformanceFrequency(gLiveOverlayQpcFreq);
  if (gLiveOverlayQpcFreq > 0) and Windows.QueryPerformanceCounter(NowQpc) then
  begin
    if gLiveOverlayLastQpc > 0 then
    begin
      DtMs := (NowQpc - gLiveOverlayLastQpc) * 1000.0 / gLiveOverlayQpcFreq;
      if (DtMs > 0.05) and (DtMs < 2000.0) then
      begin
        InstFps := 1000.0 / DtMs;
        gLiveOverlayFrameMs := gLiveOverlayFrameMs * 0.9 + DtMs * 0.1;
        gLiveOverlayFps := gLiveOverlayFps * 0.9 + InstFps * 0.1;
        DiagRecordFrameSample(
          DtMs,
          gFrameStageTimings.CullMs,
          gFrameStageTimings.ShadowMs,
          gFrameStageTimings.MainMs,
          gFrameStageTimings.TerrainMs,
          gFrameStageTimings.PostMs,
          gFrameStageTimings.GuiMs,
          gFrameStageTimings.FowMs,
          gFrameStageTimings.UiMs,
          gFrameStageTimings.SimMs,
          gFrameStageTimings.SceneSimMs,
          gFrameStageTimings.SwapMs,
          gFrameStageTimings.DrawCalls,
          gFrameStageTimings.Triangles);
      end;
    end;
    gLiveOverlayLastQpc := NowQpc;
  end;

  if ScriptPerfIsCapturing then
  begin
    if DtMs <= 0.05 then
      DtMs := gLiveOverlayFrameMs;
    GpuInstancerGetFrameStats(
      InstBatches, InstObjects, SkinBatches, SkinUnits, UniqPoses, SkinFallbacks);
    ScriptPerfRecordGpuInstancerFrame(
      InstBatches, InstObjects, SkinBatches, SkinUnits, UniqPoses, SkinFallbacks);
    ScriptPerfOnFrameEnd(
      DtMs,
      vSkinnedMeshesCount,
      vGPUSkinnedMeshesCount,
      vMeshPoolRenderCount,
      vMatPoolRenderCount,
      vImposterRenderCount,
      vWaterQuadsRenderCount
    );
  end;

  HeapSt := GetFPCHeapStatus;
  MemMB := Integer(HeapSt.CurrHeapUsed div (1024 * 1024));
  Overlay.SetPerfMetrics(
    gLiveOverlayFps, gLiveOverlayFrameMs, MemMB,
    (GlobalScriptJIT64 <> nil) and GlobalScriptJIT64.Enabled);

  if (Proj.GetScene <> nil) and (Proj.GetScene.CurrentBuffer <> nil) then
    Overlay.SetViewportSize(
      Proj.GetScene.CurrentBuffer.Width,
      Proj.GetScene.CurrentBuffer.Height);

  if RenderOnly then Exit;
  { Update native Cossacks 3 'Settings' panel injector & sync live display preferences }
  SyncPortUILangFromProject(Proj);
  GuiRoot := Proj.GetGuiBaseControl;
  UpdateNativeSettingsInjector(GuiRoot);
  if GetPortSettings <> nil then
  begin
    if BuiltinModIsEnabled(bmFpsHud) then
      Overlay.SetFpsOverlayMode(GetPortSettings^.FpsOverlayMode)
    else
      Overlay.SetFpsOverlayMode(cFpsOverlayOff);
    Overlay.SetFpsOverlayCorner(GetPortSettings^.FpsOverlayCorner);
    Overlay.SetShowReplayBar(GetPortSettings^.ShowReplayHud and BuiltinModIsEnabled(bmReplayScrubber));
  end;
  Overlay.SetNativeSettingsOpen(False, 0, 0, 0);

  St := Overlay.GetState;
  if Proj.FRecordManager <> nil then
  begin
    gSimDecoupleBlocked := (Proj.FRecordManager.FGameMode in [rgmLan, rgmReplay]) or
      (Proj.FRecordManager.FMode <> lmNone);
    St.ReplayActive := Proj.FRecordManager.IsReplayActive;
    St.IsPaused := Proj.FRecordManager.FReplayPaused;
    St.IsSeeking := Proj.FRecordManager.FReplaySeeking;
    St.CurrentTimeSec := Proj.FRecordManager.GetReplayCurrentTime;
    TotalSec := Proj.FRecordManager.GetReplayTotalTime;
    St.TotalTimeSec := TotalSec;
    St.SpeedMultiplier := Proj.FRecordManager.FReplaySpeed;
    SnapCount := Proj.FRecordManager.GetReplaySnapshotCount;
    St.SnapshotCount := SnapCount;
    if St.IsSeeking then
      St.ExtraBadgeText := C3UILocalizeSeekingToText(Proj.FRecordManager.FReplaySeekTarget)
    else
      St.ExtraBadgeText := '';
    Overlay.SetState(St);

    if SnapCount <> gLiveOverlayLastSnapCount then
    begin
      gLiveOverlayLastSnapCount := SnapCount;
      if (SnapCount > 0) and (TotalSec > 0.0) and (Proj.FRecordManager.FReplayScrubber <> nil) then
      begin
        SetLength(SnapPositions, SnapCount);
        for I := 0 to SnapCount - 1 do
        begin
          if Proj.FRecordManager.FReplayScrubber.Keyframes.GetMetadata(I, Meta) then
            SnapPositions[I] := Meta.TimeSec / TotalSec
          else
            SnapPositions[I] := 0.0;
        end;
        Overlay.SetSnapshotPositions(SnapPositions);
      end
      else
        Overlay.SetSnapshotPositions([]);
    end;
  end
  else
  begin
    St.ReplayActive := False;
    Overlay.SetState(St);
  end;
end;

procedure HandleReplayProgressForProject(Proj: TXProject; Sender: TObject);
const
  cSeekStepSec = 0.033333333;
  cSeekBudgetMs = 50;
  cMaxSeekStepsPerFrame = 60;
var
  RM: TXRecordManager;
  StartTick: DWORD;
  StepTimes: TProgressTimes;
  TotalSec, OldDeltaTime: Double;
  Steps: Integer;
  S: PPortSettings;
  NowQpc, TargetTicks, RemainMs: Int64;
begin
  if (Proj = nil) or (Proj.FRecordManager = nil) then Exit;
  RM := Proj.FRecordManager;

  if RM.IsReplayActive then
  begin
    if RM.FReplaySeeking then
    begin
      Proj.SetProgressPauseMode(False);
      OldDeltaTime := Proj.FDeltaTime;
      StartTick := Windows.GetTickCount;
      TotalSec := RM.GetReplayTotalTime;
      Steps := 0;
      try
        while RM.FReplaySeeking and (RM.FRecordedTime < RM.FReplaySeekTarget) do
        begin
          if (Steps >= cMaxSeekStepsPerFrame) or
             (DWORD(Windows.GetTickCount - StartTick) >= cSeekBudgetMs) then
            Break;
          if (RM.FRecordPackagesCursor >= RM.FRecordPackages.Count) and
             (RM.FRecordedTime >= TotalSec) then
          begin
            RM.FReplaySeeking := False;
            Break;
          end;
          try
            Proj.FDeltaTime := cSeekStepSec;
            Proj.Time := Proj.Time + cSeekStepSec;
            RM.BeginFrame;
            StepTimes.DeltaTime := cSeekStepSec;
            StepTimes.NewTime := Proj.Time;
            if (Proj.FMap <> nil) and (Proj.FMap.FTriggerManager <> nil) then
              Proj.FMap.FTriggerManager.DoProgress(StepTimes);
            if (Proj.FMap <> nil) and (Proj.FMap.FScenario <> nil) then
              Proj.FMap.FScenario.DoProgress(StepTimes);
            if Proj.FPlayers <> nil then
              Proj.FPlayers.DoProgress(StepTimes);
            if (Proj.FProjectMode = pmRun) and (Proj.FGameManager <> nil) then
              Proj.FGameManager.DoProgress(Sender, cSeekStepSec, Proj.Time);
            if (Proj.FMap <> nil) and (Proj.FMap.FWorld <> nil) then
              Proj.FMap.FWorld.FlushCompletedPaths;
            RM.EndFrame;
            Inc(Steps);
          except
            on E: Exception do
            begin
              eLog('OnException: HandleReplayProgressForProject seek: %s: %s', [E.ClassName, E.Message]);
              Proj.UnlockUpdating;
              RM.FReplaySeeking := False;
              Break;
            end;
          end;
        end;
      finally
        Proj.FDeltaTime := OldDeltaTime;
      end;
      if (not RM.FReplaySeeking) or (RM.FRecordedTime >= RM.FReplaySeekTarget) then
      begin
        RM.FReplaySeeking := False;
        if (Proj.FMap <> nil) and (Proj.FMap.FWorld <> nil) then
          Proj.FMap.FWorld.FlushCompletedPaths;
        if BuiltinModIsEnabled(bmReplayScrubber) and
           GetPortSettings^.ReplayAutoSnapshots and
           (RM.FReplaySnapshotIntervalSec >= 10.0) and
           (Abs(RM.FRecordedTime - RM.FReplayLastSnapTime) >= RM.FReplaySnapshotIntervalSec) then
          RM.CaptureReplaySnapshotNow(False);
        Proj.SetProgressPauseMode(RM.FReplayPaused);
        GetReplayLiveOverlay.ShowToast(
          C3UILocalizeSeekToast(RM.FRecordedTime), 1.5);
      end;
    end
    else if RM.FReplayPaused then
    begin
      Proj.SetProgressPauseMode(True);
    end
    else
    begin
      if Proj.GetProgressPauseMode then
        Proj.SetProgressPauseMode(False);
      if (Proj.FCadencer <> nil) and
         (Abs(Proj.FCadencer.FTimeMultiplier - RM.FReplaySpeed) > 0.001) then
      begin
        Proj.FCadencer.SetTimeMultiplier(RM.FReplaySpeed);
        gLiveOverlayReplaySpeedActive := True;
      end;
    end;
  end
  else if gLiveOverlayReplaySpeedActive then
  begin
    gLiveOverlayReplaySpeedActive := False;
    if (Proj.FCadencer <> nil) and (Abs(Proj.FCadencer.FTimeMultiplier - 1.0) > 0.001) then
      Proj.FCadencer.SetTimeMultiplier(1.0);
  end;

  { Apply live FPS limit pacing if enabled }
  S := GetPortSettings;
  if (S <> nil) and (S^.FpsLimit > 0) and (gLiveOverlayQpcFreq > 0) then
  begin
    if Windows.QueryPerformanceCounter(NowQpc) then
    begin
      TargetTicks := gLiveOverlayQpcFreq div S^.FpsLimit;
      if (gLiveOverlayLimitQpc > 0) and (NowQpc - gLiveOverlayLimitQpc < TargetTicks) then
      begin
        RemainMs := ((TargetTicks - (NowQpc - gLiveOverlayLimitQpc)) * 1000) div gLiveOverlayQpcFreq;
        if (RemainMs > 0) and (RemainMs <= 50) then
          Windows.Sleep(DWORD(RemainMs));
      end;
      Windows.QueryPerformanceCounter(gLiveOverlayLimitQpc);
    end;
  end;
end;
{$ENDIF}{$ENDIF}

{$IFDEF LINUX}
procedure DoProjectRestart(ExeName: AnsiString);
var
  ProgramName: AnsiString;
begin
  if ExeName <> '' then ProgramName := ExeName
  else if gAppExeName <> '' then ProgramName := gAppExeName
  else ProgramName := Application.ExeName;
  if gNeedRestartParam = '' then ProcExecute(ProgramName, '-restart', 0)
  else ProcExecute(ProgramName, '-restart ' + gNeedRestartParam, 0);
end;
{$ENDIF}

{ @routine $710068 TXProject_GetRaces }
function TXProject.GetRaces: TXRaces;
begin
  Result := Resources.FRaces;
end;
{ @end $710068 }

{ @routine $710070 TXProject_GetScene }
function TXProject.GetScene: TOSWScene;
begin
  Result := GetRender.Scene;
end;
{ @end $710070 }

{ @routine $710080 TXProject_SetProjectMode }
procedure TXProject.SetProjectMode(Value: TXProjectMode; RestartProgress: Boolean);
begin
  SetProgressPauseMode(False);
  RenderTree.FGroupDataViewer.Clear;
  FEditManager.Reset;
  FGameManager.Reset;
  if FProjectMode = pmRun then FGameManager.GetGuiBaseControl.DoDestroyGUI;
  FProjectMode := Value;
  if FProjectMode = pmRun then
  begin
    if FRecordManager.FMode <> lmNone then
      FRecordManager.SetGameMode(rgmLan)
    else if FCurrentGameMapType = gmtReplay then
      FRecordManager.SetGameMode(rgmReplay)
    else
      FRecordManager.SetGameMode(rgmSingle);
  end
  else
    FRecordManager.SetGameMode(rgmEdit);
  if FProjectMode = pmRun then
  begin
    GetSoundVolumes.SetVisible(False);
    FEditManager.OnShutdownManager;
    FGameManager.OnStartManager;
  end
  else
  begin
    GetSoundVolumes.SetVisible(True);
    FGameManager.OnShutdownManager;
    FEditManager.OnStartManager;
  end;
  if FProjectMode <> pmNone then
  begin
    FCadencer.Subscribe(FPlayers);
    GetTriggerManager.SetEnabled(True);
    GetCameraTrackList.SetEnable(True);
    GetAIRegionManager.FEnabled := True;
  end
  else
  begin
    FCadencer.Unsubscribe(FPlayers);
    GetTriggerManager.SetEnabled(False);
    GetCameraTrackList.SetEnable(False);
    GetAIRegionManager.FEnabled := False;
  end;
  if FProjectMode = pmRun then
  begin
    try
      FMap.DoInitState;
    except
      on E: Exception do
      begin
        eLog('OnException: DoInitState: %s: %s', [E.ClassName, E.Message]);
        UnlockUpdating;
      end;
    end;
    try
      FGameManager.GetGuiBaseControl.DoCreateGUI;
    except
      on E: Exception do
      begin
        eLog('OnException: DoCreateGUI: %s: %s', [E.ClassName, E.Message]);
        UnlockUpdating;
      end;
    end;
  end;
  if RestartProgress then UpdateProgressThreads;
end;
{ @end $710080 }

{ @routine $7101E4 TXProject_SetMode }
procedure TXProject.SetMode(Value: TXProjectMode);
begin
  SetProjectMode(Value, True);
end;
{ @end $7101E4 }

{ @routine $7101EC TXProject_GetRender }
function TXProject.GetRender: TXRender;
begin
  Result := FRenderer;
end;
{ @end $7101EC }

{ @routine $7101F0 TXProject_GetRenderTree }
function TXProject.GetRenderTree: TXRenderTree;
begin
  Result := FRenderer.Tree;
end;
{ @end $7101F0 }

{ @routine $7101F8 TXProject_GetTerrain }
function TXProject.GetTerrain: TXTerrain;
begin
  Result := FRenderer.Tree.FTerrain;
end;
{ @end $7101F8 }

{ @routine $710208 TXProject_GetMapWidth }
function TXProject.GetMapWidth: Integer;
begin
  Result := FMap.FWidth;
end;
{ @end $710208 }

{ @routine $710210 TXProject_GetMapHeight }
function TXProject.GetMapHeight: Integer;
begin
  Result := FMap.FHeight;
end;
{ @end $710210 }

{ @routine $710218 TXProject_GetDateTimeManager }
function TXProject.GetDateTimeManager: TXDateTimeManager;
begin
  Result := ActiveManager;
end;
{ @end $710218 }

{ @routine $710220 TXProject_GetDecalManager }
function TXProject.GetDecalManager: TXDecalManager;
begin
  Result := FMap.FDecalManager;
end;
{ @end $710220 }

{ @routine $710228 TXProject_GetEnvironment }
function TXProject.GetEnvironment: TXEnvironment;
begin
  Result := TXEnvironment(FRenderer.Tree.Environment);
end;
{ @end $710228 }

{ @routine $710238 TXProject_GetSpacePartition }
function TXProject.GetSpacePartition: TXSpacePartition;
begin
  Result := FRenderer.Tree.FSpacePartition;
end;
{ @end $710238 }

{ @routine $710248 TXProject_GetGuiBaseControl }
function TXProject.GetGuiBaseControl: TXBaseControl;
begin
  Result := FRenderer.Tree.FGui;
end;
{ @end $710248 }

{ @routine $710258 TXProject_GetTriggerManager }
function TXProject.GetTriggerManager: TXTriggerManager;
begin
  Result := FMap.FTriggerManager;
end;
{ @end $710258 }

{ @routine $710260 TXProject_GetAIRegionManager }
function TXProject.GetAIRegionManager: TXAIRegionManager;
begin
  Result := FMap.FScenario;
end;
{ @end $710260 }

{ @routine $710268 TXProject_GetCameraTrackList }
function TXProject.GetCameraTrackList: TXCameraTrackList;
begin
  Result := FMap.FCameraTracks;
end;
{ @end $710268 }

{ @routine $710270 TXProject_GetCameraList }
function TXProject.GetCameraList: TXCameraList;
begin
  Result := FRenderer.Tree.FCameras;
end;
{ @end $710270 }

{ @routine $710280 TXProject_GetCamera }
function TXProject.GetCamera: TXCamera;
begin
  Result := GetCameraList.FCamera;
end;
{ @end $710280 }

{ @routine $710294 TXProject_GetSoundVolumes }
function TXProject.GetSoundVolumes: TXSoundVolumes;
begin
  Result := FRenderer.Tree.FSoundVolumes;
end;
{ @end $710294 }

{ @routine $7102A4 TXProject_GetAmbientSound }
function TXProject.GetAmbientSound: TXAmbientThreadCollection;
begin
  Result := FMap.FAmbientThreads;
end;
{ @end $7102A4 }

{ @routine $7102AC TXProject_ReloadProject }
procedure TXProject.ReloadProject;
var
  SavedFileName: AnsiString;
  Width, Height: Integer;
  SavedMode: TXProjectMode;
begin
  DisableProgressThreads;
  SavedFileName := FProjectFileName;
  FReloadProjectNeeded := False;
  SavedMode := FProjectMode;
  Width := FMap.FWidth;
  Height := FMap.FHeight;
  SetMode(pmNone);
  if vApplicationFileIO <> nil then vApplicationFileIO.Reload;
  FileExistsCacheInvalidateAll;
  LoadFromFileProject(FProjectFileName);
  DMScript.ReloadGlobal(Resources.FDMScriptGlobalFileName);
  NewGameMap(Width, Height, 0, 0);
  SetMode(SavedMode);
  FProjectFileName := SavedFileName;
  UpdateProgressThreads;
end;
{ @end $7102AC }

{ @routine $710380 TXProject_Create }
constructor TXProject.Create(AOwner: TComponent);
begin
  if gProject = nil then gProject := Self;
  inherited Create(AOwner);
  FCurrentGameMapType := gmtOriginal;
  FBuildVersion := '0.0';
  FMapSnapshot := TBitmap.Create;
  FMachineLibrary := TXStateMachineLibrary.Create;
  FUserProfile := TXUserProfile.Create(Self);
  FViewer := TXViewer.Create(Self);
  FRenderer := TXRender.Create(Self);
  FRenderer.Scene.FProject := Self;
  FViewer.SetCamera(FRenderer.Tree.FCameras.FCamera);
  FRenderer.Tree.FCameras.FProject := Self;
  FRenderer.Tree.FSpacePartition.FProject := Self;
  TXCursorLayer(GetCursorLayer).SetViewer(FViewer);
  FMap := TXMap.Create(Self);
  FRenderer.Tree.PHDR.Presets := FMap.PHDRCollection;
  Resources := TXResource.Create(Self);
  Resources.FPatternCollection.FPlacementMask := FMap.GetRenderTree.FPatternMask;
  Resources.FPatternCollection.FWorld := FMap.FWorld;
  Resources.FPatternCollection.FSpacePartition := FMap.GetSpacePartition;
  Resources.FPatternCollection.FTerrain := FMap.GetTerrain;
  Resources.FPatternCollection.FMap := FMap;
  TXEnvironment(FRenderer.Tree.Environment).SetLightPatterns(Resources.FLightPatternsLibrary);
  FRenderer.Tree.PHDR.Presets.LightPatterns := Resources.FLightPatternsLibrary;
  FRenderer.Tree.FTerrain.FHeightField.Map := FMap;
  FPlayers := TXPlayers.Create(Self);
  FPlayers.SetProject(Self);
  FRenderer.Tree.FHorizon.FPlayers := FPlayers;
  FEditManager := TXEditManager.Create(Self);
  FGameManager := TXGameManager.Create(Self);
  FRecordManager := TXRecordManager.Create(Self);
  FRecordManager.FScriptChecksum := GetAppParamDef('lancode', FRecordManager.FScriptChecksum);
  FCadencer := TOSWCadencer.Create(Self);
  FWallConstructor := TXWallConstructor.Create;
  FCadencer.FMaxDeltaTime := 1;
  FCadencer.SetScene(FRenderer.Scene);
  FCadencer.FOnProgress := DoProgress;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FCadencer.FOnRenderOnly := DoRenderOnly;
  {$ENDIF}{$ENDIF}
  FCadencer.FBeforeProgress := DoProgressBegin;
  FCadencer.FAfterProgress := DoProgressEnd;
  FMap.FTriggerManager.SetCadencer(FCadencer);
  FMap.FScenario.SetCadencer(FCadencer);
  FMap.FScenario.FPlayers := FPlayers;
  FMap.FCameraTracks.SetCadencer(FCadencer);
  DMScript.SetProject(Self);
  FProjectMode := pmNone;
  FProjectFileName := '';
  FResourceFileName := '';
  FVersion := Format('OSWMap13.Map.Ver[%s]Build.Ver[%s]Core.Ver[%d]', [AnsiString('0.0'), cBuildVersion, 1]);
  FCoreVersion := 1;
  FProjectName := '';
  FStartMapFile := '';
  FMapScriptName := '';
  FMapScriptState := '';
  FPatternPlayerName := 'pattern';
  GetGuiBaseControl.SetProject(Self);
  GetGuiBaseControl.FStateMachine := MachineLibrary.AddNew;
  GetGuiBaseControl.SetButtonCollection(Resources.FButtonCollection);
  GetGuiBaseControl.FFonts := Resources.FFontCollection;
  GetGuiBaseControl.FWideFonts := Resources.FWideFontCollection;
  RenderTree.FProgressBar.SetButtonCollection(Resources.FButtonCollection);
  RenderTree.FProgressBar.FFonts := Resources.FFontCollection;
  RenderTree.FProgressBar.FWideFonts := Resources.FWideFontCollection;
  RenderTree.FProgressBar.FProject := Self;
  RenderTree.FArrowBrush.SetMatLibrary(Resources.FBrushMaterialLibrary);
  RenderTree.FStretchBrush.SetMatLibrary(Resources.FBrushMaterialLibrary);
  RenderTree.FGroupDataViewer.FMaterialLibrary := Resources.FBrushMaterialLibrary;
  RenderTree.FGroupDataViewer.RayCast := TerrainRayCast;
  RenderTree.FHighlightRender.SetMaterialLib(Resources.FBrushMaterialLibrary.MaterialLibrary);
  FSoundManager := TXSoundManager.Create;
  FSoundManager.SetListener(Camera);
  Resources.FParticleFX.SetCadencer(FCadencer);
  Resources.FParticleFX.SetRayCastFunction(TerrainRayCast);
  Resources.FParticleFX.SetPerlinFXRenderer(FRenderer.Tree.FParticleRenderer);
  Resources.FParticleFX.SetFireFXRenderer(FRenderer.Tree.FFireRenderer);
  Resources.FParticleFX.SetTracerFXRenderer(FRenderer.Tree.FTracerRenderer);
  Resources.FParticleFX.SetThorFXRenderer(FRenderer.Tree.FThorRenderer);
  Resources.FParticleFX.SetFountainFXRenderer(FRenderer.Tree.FFountainRenderer);
  Resources.FParticleFX.SetTrailFXRenderer(FRenderer.Tree.FTrailRenderer);
  Resources.FParticleFX.SetAtmosphereFXRenderer(FRenderer.Tree.FAtmosphereRenderer);
  Resources.FParticleFX.SetSpriteFXRenderer(FRenderer.Tree.FSpriteRenderer);
  Resources.FParticleFX.SetAnimatedSpriteFXRenderer(FRenderer.Tree.FAnimatedSpriteRenderer);
  Resources.FMiniMap := FRenderer.Tree.FMiniMap;
  Resources.FBaseControl := FRenderer.Tree.FGui;
  FLoadMapNeeded := False;
  FPendingMapFile := '';
  FRegenerateMapNeeded := False;
  FMapRequestFileName := '';
  FMapRequestZoneName := '';
  FMapRequestPresetName := '';
  FMapRequestWidth := 256;
  FMapRequestHeight := 256;
  FMapRequestCount := 5;
  FMapRequestSeed := Random(MaxInt);
  FMapRequestSeasonSetIndex := 0;
  FMapRequestSeasonIndex := 0;
  FMapRequestWaterIndex := 0;
  FMapRequestInfoFile := '';
  FMapRequestTriggerFile := '';
  FMapRequestSoundVolumesFile := '';
  FMapRequestAmbientSoundsFile := '';
  FMapRequestMachineFile := '';
  FMapRequestMachineState := '';
  FMapRequestGuiFile := '';
  FMapRequestGuiState := '';
  FMapRequestLightName := '';
  FMapRequestCastleType := '';
  FMapRequestBorder := True;
  FMapRequestPostState := '';
  FResetMapNeeded := False;
  FResetMapWidth := 256;
  FResetMapHeight := 256;
  FResetMapSurface := 0;
  FCloseQuery := False;
  FReloadProjectNeeded := False;
  TXWallConstructor(WallConstructor).FProject := Self;
  TXWallConstructor(WallConstructor).Players := FPlayers;
  MapGen := TXMapGenerator.Create;
  MapGen.SetProject(Self);
  DecalSetManager := TXDecalSetManager.Create;
  DecalSetManager.SetProject(Self);
  GlobalMapGen := TXGlobalMapGenerator.Create;
  GlobalMapGen.SetProject(Self);
  FRayCastObjects := TPersistentObjectList.Create;
  FRayCastObjects.ReleaseStorageOnClear := False;
  FUseZLib := True;
  FFormatMap := 1;
  FClipCursor := False;
  FUseMultithreadedMode := True;
end;
{ @end $710380 }

{ @routine $710C3C TXProject_CreateInitialized }
constructor TXProject.CreateInitialized(AOwner: TComponent; FileName: AnsiString;
  Mode: TXViewerMode; ParentWindow: HWND; Host: TForm);
begin
  Create(AOwner);
  FCadencer.SetEnabled(False);
  FViewer.BeginUpdate(Mode);
  FViewer.SetHandle(ParentWindow);
  FViewer.SetForm(Host);
  FViewer.SetViewerMode(Mode);
  LoadFromFileProject(FileName);
  FProjectFileName := FileName;
  {$IFDEF FPC}{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then
  begin
    FileExistsCacheInvalidateAll;
    LiveModReconcileAfterProjectLoad;
  end;
  {$ENDIF}{$ENDIF}
  {$IFDEF LINUX}ProcessMessages;{$ENDIF}
  DMScript.LoadGlobal(Resources.FDMScriptGlobalFileName, True);
  FCadencer.SetEnabled(True);
  FViewer.EndUpdate;
  {$IFDEF LINUX}
  if GetHardwareCPUNumLogProc < 2 then
  begin
    SetUseProgressPlayersThread(False);
    SetUseProgressControlThread(False);
  end
  else if GetHardwareCPUNumLogProc < 4 then
  {$ELSE}
  if (GetHardwareCPUNumLogProc < 4) or (Win32MajorVersion < 6) then
  {$ENDIF}
  begin
    SetUseProgressPlayersThread(False);
    SetUseProgressControlThread(False);
  end
  else
  begin
    SetUseProgressPlayersThread(True);
    SetUseProgressControlThread(True);
  end;
end;
{ @end $710C3C }

{ @routine $710D64 TXProject_Destroy }
destructor TXProject.Destroy;
begin
  {$IFDEF LINUX}
  FSoundManager.SoundInterface := smiNone;
  {$ENDIF}
  DoClipCursor(False);
  DisableProgressThreads;
  FProjectMode := pmNone;
  FViewer.SetViewerMode(vmNone);
  FRecordManager.TerminateGame(0);
  OSWCrossPlatform.FreeAndNil(FEditManager);
  OSWCrossPlatform.FreeAndNil(FGameManager);
  OSWCrossPlatform.FreeAndNil(FPlayers);
  OSWCrossPlatform.FreeAndNil(FMap);
  OSWCrossPlatform.FreeAndNil(Resources);
  OSWCrossPlatform.FreeAndNil(FRenderer);
  OSWCrossPlatform.FreeAndNil(FViewer);
  OSWCrossPlatform.FreeAndNil(FCadencer);
  OSWCrossPlatform.FreeAndNil(FWallConstructor);
  OSWCrossPlatform.FreeAndNil(FSoundManager);
  OSWCrossPlatform.FreeAndNil(FRecordManager);
  OSWCrossPlatform.FreeAndNil(FUserProfile);
  OSWCrossPlatform.FreeAndNil(FMapGen);
  OSWCrossPlatform.FreeAndNil(FDecalSetManager);
  OSWCrossPlatform.FreeAndNil(FGlobalMapGen);
  OSWCrossPlatform.FreeAndNil(FRayCastObjects);
  OSWCrossPlatform.FreeAndNil(FMachineLibrary);
  OSWCrossPlatform.FreeAndNil(FMapSnapshot);
  if gProject = Self then gProject := nil;
  if IsDMScriptInitialized and (DMScript.FProject = Self) then DMScript.SetProject(nil);
  FileExistsCacheInvalidateAll;
  {$IFDEF FPC}{$IFNDEF LINUX}
  gLiveOverlayLastVSync := -1;
  gLiveOverlayBaseCamPtr := nil;
  gLiveOverlayZoomApplied := False;
  gLiveOverlayFogApplied := False;
  gLiveOverlayLastSnapCount := -1;
  {$ENDIF}{$ENDIF}
  inherited Destroy;
end;
{ @end $710D64 }

{$IFDEF FPC}{$IFNDEF LINUX}
procedure TXProject.DoRenderOnly(Sender: TObject; const DeltaTime, NewTime: Double);
begin
  if IsLiveModReloadInProgress or gSimDecoupleBlocked then Exit;
  { Camera progress is performed by the cadencer. Keep the pending input
    flags intact until DoProgressBegin/DoProgress/DoProgressEnd run together. }
  UpdateLiveOverlayFromProject(Self, True);
  if GetIsMouseNavigationMode then OSWSetCursorPos(FScreenCursor.X, FScreenCursor.Y);
end;
{$ENDIF}{$ENDIF}

{ @routine $710E88 TXProject_DoProgress }
procedure TXProject.DoProgress(Sender: TObject; const DeltaTime, NewTime: Double);
var
  SoundTimes: TProgressTimes;
  CameraRotation: Boolean;
  {$IFDEF FPC}{$IFNDEF LINUX}
  SimT0, SimT1: Int64;
  SimMs: Single;
  {$ENDIF}{$ENDIF}
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then
    Exit;
  SimT0 := 0;
  if gLiveOverlayQpcFreq > 0 then
    Windows.QueryPerformanceCounter(SimT0);
  EnsureLiveOverlayInitialized(Self);
  ApplyLivePortSettingsForProject(Self);
  HandleReplayProgressForProject(Self, Sender);
  UpdateLiveOverlayFromProject(Self);
  {$ENDIF}{$ENDIF}
  SoundTimes.DeltaTime := FDeltaTime;
  SoundTimes.NewTime := Time;
  FPreviousMouseX := FMouseX;
  FPreviousMouseY := FMouseY;
  if (FInvokeMouseMove) or not VectorEquals(Camera.GetAbsolutePosition, FPreviousCameraPosition) then
  begin
    FInvokeMouseMove := True;
    MouseMove(Sender, FMouseShift, FMouseX, FMouseY);
  end;
  FPreviousCameraPosition := Camera.GetAbsolutePosition;
  CameraRotation := GetIsMouseNavigationMode;
  if CameraRotation then TXCursorLayer(GetCursorLayer).SetShowCursor(False);
  if FProjectMode = pmEdit then
    FEditManager.DoProgress(Sender, DeltaTime, NewTime)
  else if FProjectMode = pmRun then
    FGameManager.DoProgress(Sender, DeltaTime, NewTime);
  if (FMap <> nil) and (FMap.FWorld <> nil) then
    FMap.FWorld.FlushCompletedPaths;
  GetAmbientSound.DoProgress(Sender, DeltaTime, NewTime);
  FMap.WaterManager.DoProgress(Sender, DeltaTime, NewTime);
  FSoundManager.DoProgress(SoundTimes);
  if CameraRotation then
    OSWSetCursorPos(FScreenCursor.X, FScreenCursor.Y)
  else
    TXCursorLayer(GetCursorLayer).SetShowCursor(True);
  {$IFDEF OC3_REPLAY_AUDIT}
  ReplayAuditProgress(Self);
  {$ENDIF}
  if FCloseQuery then
  begin
    FCloseQuery := False;
    if (FViewer <> nil) and (FViewer.GetForm <> nil) then
      FViewer.GetForm.Close;
  end
  else if FLoadMapNeeded then
    LoadFromFileGameMap(FPendingMapFile, '', False)
  else if FRegenerateMapNeeded then
    GenerateGameMap(False)
  else if FResetMapNeeded then
    NewGameMap(FResetMapWidth, FResetMapHeight, Byte(FResetMapSurface), 0)
  else if FReloadProjectNeeded then
    ReloadProject;
  FMouseMoved := False;
  {$IFDEF FPC}{$IFNDEF LINUX}
  if (SimT0 > 0) and (gLiveOverlayQpcFreq > 0) then
  begin
    Windows.QueryPerformanceCounter(SimT1);
    SimMs := (SimT1 - SimT0) * (1000.0 / gLiveOverlayQpcFreq);
    if gFrameStageTimings.SimMs <= 0.0 then
      gFrameStageTimings.SimMs := SimMs
    else
      gFrameStageTimings.SimMs := gFrameStageTimings.SimMs * 0.85 + SimMs * 0.15;
  end;
  {$ENDIF}{$ENDIF}
end;
{ @end $710E88 }

{ @routine $71108C TXProject_DoProgressBegin }
procedure TXProject.DoProgressBegin(Sender: TObject; const DeltaTime, NewTime: Double);
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then Exit;
  {$ENDIF}{$ENDIF}
  FDeltaTime := DeltaTime;
  Time := NewTime;
  FRecordManager.BeginFrame;
end;
{ @end $71108C }

{ @routine $7110C0 TXProject_DoProgressEnd }
procedure TXProject.DoProgressEnd(Sender: TObject; const DeltaTime, NewTime: Double);
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then Exit;
  {$ENDIF}{$ENDIF}
  FRecordManager.EndFrame;
end;
{ @end $7110C0 }

{ @routine $7110D0 TXProject_SaveResource }
procedure TXProject.SaveResource;
begin
  Resources.FProfileName := FUserProfile.FProfileName;
  if FUseLocalDataDirectory then
    Resources.SaveToFile(Resources.FFileName)
  else
    Resources.SaveToFile(OSWGetAppSaveDirectoryPath + SysUtils.ExtractFileName(Resources.FFileName));
  FUserProfile.SaveProfile(True, True);
end;
{ @end $7110D0 }

procedure TXProject.SaveToFileProject(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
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
  Node: TOSWParserStruct;
  Value: AnsiString;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Node := Parser.AddSection(nil, '', '', '');
    Node.WriteAsString('BuildVersion', FBuildVersion);
    Value := FProjectName;
    Node.DoAsString(Value, 'ProjectName');
    Value := Resources.FFileName;
    Node.DoAsString(Value, 'Resource.LoadFromFile');
    Node.WriteAsString('StartMapFile', FStartMapFile);
    Node.WriteAsInteger('FrameSleepTime', FCadencer.FSleepLength);
    Node.WriteAsBoolean('SaveToGameRoot', FUseLocalDataDirectory);
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

{ @routine $711178 TXProject_LoadFromFileProject }
procedure TXProject.LoadFromFileProject(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, $20, False);
    try
      LoadFromStreamProject(Stream);
      FProjectFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $711178 }

{ @routine $7111E4 TXProject_LoadFromStreamProject }
procedure TXProject.LoadFromStreamProject(Stream: TStream);
var
  Value: AnsiString;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  TLog('LoadFromStreamProject start');
  if Stream <> nil then
  begin
    ResetProject;
    TLog('ResetProject');
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    Node := Parser.GetSection(0);
    if Node <> nil then
    begin
      FBuildVersion := Node.ReadAsString('BuildVersion', FBuildVersion);
      if cBuildVersion = '0.0' then
        cBuildVersion := FBuildVersion;
      FRecordManager.FClientBuildVersion := FBuildVersion;
      FCadencer.FSleepLength := Node.ReadAsInteger('FrameSleepTime', -1);
      FUseLocalDataDirectory := Node.ReadAsBoolean('SaveToGameRoot', False);
      if Node.DoAsString(Value, 'ProjectName') then
        FProjectName := Value;
      if Node.DoAsString(Value, 'Resource.LoadFromFile') then
      begin
        Resources.FFileName := Value;
        if not FUseLocalDataDirectory and FileStreamExists(OSWGetAppSaveDirectoryPath + SysUtils.ExtractFileName(Value)) then
          Resources.LoadFromFile(OSWGetAppSaveDirectoryPath + SysUtils.ExtractFileName(Value))
        else
          Resources.LoadFromFile(Resources.FFileName);
      end;
      FStartMapFile := Node.ReadAsString('StartMapFile', FStartMapFile);
      if not FUserProfile.SelectProfile(Resources.FProfileName) then
        FUserProfile.CreateProfile('player0');
    end;
    Parser.Free;
  end;
  TLog('LoadFromStreamProject end');
end;
{ @end $7111E4 }

{ @routine $711518 TXProject_LoadFromEngineIniStruct }
procedure TXProject.LoadFromEngineIniStruct(Node: TOSWParserStruct);
{$IFNDEF EDITOR}
var
  ScreenMode: Integer;
{$ENDIF}
begin
  if Node = nil then Exit;
  {$IFNDEF EDITOR}
  if (Node.ReadAsInteger('ScreenResolution.Width', 0) <= 0) or (Node.ReadAsInteger('ScreenResolution.Height', 0) <= 0) then
    ScreenMode := 0
  else
    ScreenMode := GetIndexFromResolution(Node.ReadAsInteger('ScreenResolution.Width', 0),
      Node.ReadAsInteger('ScreenResolution.Height', 0), 32, Node.ReadAsInteger('ScreenResolution.Frequency', 0));
  {$IFNDEF LINUX}
  FViewer.FFullScreenViewer.SetScreenMode(ScreenMode);
  {$ENDIF}
  {$ENDIF}
  FGameManager.LoadFromIniStruct(Node.GetChild('GameManager'));
  FRenderer.Tree.SetHDRType(StringToHDRType(Node.ReadAsString('HDRType', '')));
  FRenderer.Tree.FDOFEnable := Node.ReadAsBoolean('DOFEnable', True);
  FRenderer.Tree.FSSAOEnable := Node.ReadAsBoolean('SSAOEnable', False);
  FRenderer.Tree.FFXAAEnable := Node.ReadAsBoolean('FXAAEnable', False);
  SetAntiAliasing(TOSWAntiAliasing(GetEnumByName(cTOSWAntiAliasing, Node.ReadAsString('AntiAliasing', ''), 0)));
  FViewer.SetVSyncMode(TVSyncMode(GetEnumByName(cTVSyncMode, Node.ReadAsString('VSyncMode', ''), 1)));
  FViewer.SetTextureFilteringQuality(TOSWTextureFilteringQuality(GetEnumByName(cTOSWTextureFilteringQuality, Node.ReadAsString('TextureFilteringQuality', ''), 0)));
  SetDDSDetailLevel(TDDSDetailLevels(Node.ReadAsInteger('DDSDetailLevel', Ord(GetDDSDetailLevel))));
  FMap.WaterManager.SetReflectionMode(TXWaterReflectionMode(GetEnumByName(cTXWaterReflectionMode, Node.ReadAsString('WaterReflection', ''), Ord(FMap.WaterManager.Quality))));
  FRenderer.Tree.FShadowMap.SetSMapResolution(Node.ReadAsInteger('ShadowMap', 1024));
  FRenderer.Tree.SetShadowEnable(Node.ReadAsBoolean('ShadowMapEnabled', True));
  FRenderer.Tree.FHorizon.FEnabled := Node.ReadAsBoolean('HorizonRenderEnabled', False);
  FRenderer.Tree.FShadowMap.LightShader.SetShaderLevel(StringToShaderType(Node.ReadAsString('ShaderType', '')));
  RenderTree.FTerrain.FHeightField.FCoverEnabled := Node.ReadAsBoolean('CoverEnabled', False);
  RenderTree.FTerrain.FHeightField.FCoverPPLEnabled := Node.ReadAsBoolean('CoverPPLEnabled', False);
  RenderTree.FTerrain.FHeightField.FSelfShadowing := Node.ReadAsBoolean('SelfShadowingTerrain', False);
  Resources.FParticleFX.Enabled := Node.ReadAsBoolean('PFX', True);
  if FSoundManager.GetActiveManager <> nil then
  begin
    FSoundManager.GetActiveManager.SetMusicVolume(Node.ReadAsSingle('Sound.svgMusic', 1));
    FSoundManager.GetActiveManager.SetAmbientVolume(Node.ReadAsSingle('Sound.svgAmbient', 1));
    FSoundManager.GetActiveManager.SetSFXVolume(Node.ReadAsSingle('Sound.svgSFX', 1));
    FSoundManager.GetActiveManager.SetVoiceVolume(Node.ReadAsSingle('Sound.svgVoice', 1));
    FSoundManager.GetActiveManager.SetInterfaceVolume(Node.ReadAsSingle('Sound.svgInterface', 1));
    FSoundManager.GetActiveManager.SetMasterVolume(Node.ReadAsSingle('Sound.Master', 1));
  end;
  FUseMultithreadedMode := Node.ReadAsBoolean('UseMultithreadedMode', True);
end;
{ @end $711518 }

{ @routine $711C38 TXProject_SaveToEngineIniStruct }
procedure TXProject.SaveToEngineIniStruct(Node: TOSWParserStruct);
begin
  if Node = nil then Exit;
  {$IFNDEF EDITOR}
  Node.WriteAsInteger('ScreenResolution.Width', FViewer.FFullScreenViewer.FWidth);
  Node.WriteAsInteger('ScreenResolution.Height', FViewer.FFullScreenViewer.FHeight);
  Node.WriteAsInteger('ScreenResolution.Frequency', FViewer.FFullScreenViewer.FFrequency);
  {$ENDIF}
  FGameManager.SaveToIniStruct(Node.AddChild('GameManager'));
  Node.WriteAsString('HDRType', HDRTypeToString(FRenderer.Tree.FHDRType));
  Node.WriteAsBoolean('DOFEnable', FRenderer.Tree.FDOFEnable);
  Node.WriteAsBoolean('SSAOEnable', FRenderer.Tree.FSSAOEnable);
  Node.WriteAsBoolean('FXAAEnable', FRenderer.Tree.FFXAAEnable);
  Node.WriteAsString('AntiAliasing', cTOSWAntiAliasing[GetAntiAliasing]);
  Node.WriteAsString('VSyncMode', cTVSyncMode[FViewer.GetVSyncMode]);
  Node.WriteAsString('TextureFilteringQuality', cTOSWTextureFilteringQuality[Ord(FViewer.GetTextureFilteringQuality)]);
  Node.WriteAsInteger('DDSDetailLevel', Ord(GetDDSDetailLevel));
  Node.WriteAsString('WaterReflection', cTXWaterReflectionMode[FMap.WaterManager.Quality]);
  Node.WriteAsInteger('ShadowMap', FRenderer.Tree.FShadowMap.GetSMapResolution);
  Node.WriteAsBoolean('ShadowMapEnabled', FRenderer.Tree.FShadowEnabled);
  Node.WriteAsBoolean('HorizonRenderEnabled', FRenderer.Tree.FHorizon.FEnabled);
  Node.WriteAsString('ShaderType', ShaderTypeToString(FRenderer.Tree.FShadowMap.LightShader.FShaderType));
  Node.WriteAsBoolean('CoverEnabled', RenderTree.FTerrain.FHeightField.FCoverEnabled);
  Node.WriteAsBoolean('CoverPPLEnabled', RenderTree.FTerrain.FHeightField.FCoverPPLEnabled);
  Node.WriteAsBoolean('SelfShadowingTerrain', RenderTree.FTerrain.FHeightField.FSelfShadowing);
  Node.WriteAsBoolean('PFX', Resources.FParticleFX.Enabled);
  if FSoundManager.GetActiveManager <> nil then
  begin
    Node.WriteAsSingle('Sound.svgMusic', FSoundManager.GetActiveManager.GetMusicVolume);
    Node.WriteAsSingle('Sound.svgAmbient', FSoundManager.GetActiveManager.GetAmbientVolume);
    Node.WriteAsSingle('Sound.svgSFX', FSoundManager.GetActiveManager.GetSFXVolume);
    Node.WriteAsSingle('Sound.svgVoice', FSoundManager.GetActiveManager.GetVoiceVolume);
    Node.WriteAsSingle('Sound.svgInterface', FSoundManager.GetActiveManager.GetInterfaceVolume);
    Node.WriteAsSingle('Sound.Master', FSoundManager.GetActiveManager.FMasterVolume);
  end;
  Node.WriteAsBoolean('UseMultithreadedMode', FUseMultithreadedMode);
end;
{ @end $711C38 }

{ @routine $71228C TXProject_SaveToFileGameMap }
procedure TXProject.SaveToFileGameMap(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    DisableProgressThreads;
    FMap.FWorld.PathDataThreadSuspend;
    ResetLoadingProgressPump;
    RenderTree.FProgressBar.ClearParts;
    RenderTree.FProgressBar.AddPart(100);
    RenderTree.FProgressBar.LoadFromFile(
      Resources.FProgressBarCollection.GetFileByIndex(FMap.FSaveProgressBarActiveIndex));
    RenderTree.FProgressBar.BeginProgress;
    if Assigned(RenderTree.Scene.CurrentBuffer) then
    begin
      FViewer.Invalidate;
      ProcessMessages;
      MarkLoadingProgressPumped;
    end;

    if FUseZLib then
      Stream := CreateFileZipStream(FileName, fmCreate, True)
    else
      Stream := CreateFileStream(FileName, fmCreate, True);
    if Assigned(Stream) then
      Stream := TOSWProgressStream.Create(Stream, DoFileStreamPositionChange);
    try
      SaveToStreamGameMap(Stream);
      FResourceFileName := FileName;
    finally
      RenderTree.FProgressBar.FinishProgress;
      Stream.Free;
      FileExistsCacheInvalidateAll;
      FMap.FWorld.PathDataThreadResume;
      UpdateProgressThreads;
    end;
  end;
end;
{ @end $71228C }

{ @routine $712448 TXProject_SaveToStreamGameMap }
procedure TXProject.SaveToStreamGameMap(Stream: TStream);
var
  Count, Index: Integer;
  Names: TStringList;
  Player: TXPlayer;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FastDyn: Boolean;
  {$ENDIF}{$ENDIF}
begin
  if Assigned(Stream) then
  begin
    {$IFDEF FPC}{$IFNDEF LINUX}
    FastDyn := (FRecordManager <> nil) and FRecordManager.FReplayFastDynamicSnapshot;
    if not FastDyn then
    {$ENDIF}{$ENDIF}
      TLog('Map saving...');
    FCoreVersion := 1;
    FVersion := Format('OSWMap13.Map.Ver[%s]Build.Ver[%s]Core.Ver[%d]', ['0.0', cBuildVersion, FCoreVersion]);
    SaveStrStream(Stream, FVersion);
    Index := (SizeOf(FMap.FMapId) - 1);
    Stream.Write(Index, SizeOf(Index));
    Stream.Write(FMap.FMapId, (SizeOf(FMap.FMapId) - 1));
    FPlayers.ExecuteBeforeSave;
    SaveStrStream(Stream, 'GameMapSnapShotBegin');
    if FMapSnapshot.Empty {$IFDEF FPC}{$IFNDEF LINUX}or FastDyn or ((FRecordManager <> nil) and FRecordManager.FReplaySkipPackagesSave){$ENDIF}{$ENDIF} then
    begin
      Index := 0;
      Stream.Write(Index, SizeOf(Index));
    end
    else
    begin
      Index := 1;
      Stream.Write(Index, SizeOf(Index));
      FMapSnapshot.SaveToStream(Stream);
    end;
    SaveStrStream(Stream, 'GameMapSnapShotEnd');
    SaveStrStream(Stream, 'GameMapRecordBegin');
    Stream.Write(FCurrentGameMapType, SizeOf(FCurrentGameMapType));
    FRecordManager.SaveToStream(Stream);
    SaveStrStream(Stream, 'GameMapRecordEnd');
    SaveStrStream(Stream, 'GameMapBegin');
    Stream.Write(Time, SizeOf(Time));
    {$IFDEF FPC}{$IFNDEF LINUX}
    if not FastDyn then
    {$ENDIF}{$ENDIF}
    begin
      Names := TStringList.Create;
      FPlayers.SetPlayersToStrings(Names, cmPlayer);
      Count := Names.Count;
      Stream.Write(Count, SizeOf(Count));
      for Index := 0 to Count - 1 do
        SaveStrStream(Stream, Names[Index]);
      Names.Destroy;
      SaveStrStream(Stream, FProjectName);
      SaveStrStream(Stream, FProjectFileName);
      SaveStrStream(Stream, FMapScriptName);
      SaveStrStream(Stream, FMapScriptState);
      FillStreamZeroBytes(Stream, 80);
      DMScript.SaveToBinStream(Stream);
      Resources.SaveToBinStream(Stream);
    end
    {$IFDEF FPC}{$IFNDEF LINUX}
    else
    begin
      { Fast dynamic replay snapshot: skip multi-MB static Resources/Terrain/Decals,
        but ALWAYS serialize DMScript so all global script state (AI, timers,
        diplomacy, dynamic arrays, object tables) restores bit-exact on seek. }
      SaveStrStream(Stream, 'FastDynScriptBegin');
      DMScript.SaveToBinStream(Stream);
      SaveStrStream(Stream, 'FastDynScriptEnd');
    end
    {$ENDIF}{$ENDIF};
    FMap.SaveToBinStream(Stream);
    {$IFDEF FPC}{$IFNDEF LINUX}
    if not FastDyn then
    {$ENDIF}{$ENDIF}
    begin
      SaveStrStream(Stream, 'EnvironmentBegin');
      GetEnvironment.SaveToBinStream(Stream);
      SaveStrStream(Stream, 'EnvironmentEnd');
    end;
    FPlayers.SaveToBinStream(Stream);
    if Assigned(FGameManager.Player) then
      SaveStrStream(Stream, FGameManager.Player.FCurrentPlayerName)
    else
    begin
      Player := FPlayers.GetGameManagerPlayer('');
      if Assigned(Player) then
        SaveStrStream(Stream, Player.FCurrentPlayerName)
      else
        SaveStrStream(Stream, '');
    end;
    TXWallConstructor(WallConstructor).SaveToBinStream(Stream);
    DMScript.CallProcFinalSerial(Stream);
    {$IFDEF FPC}{$IFNDEF LINUX}
    if (FRecordManager <> nil) and (FRecordManager.FReplaySkipPackagesSave or FastDyn) then
    begin
      { Save exact SpacePartition unique-ID table state (FUniqueObjects.Count,
        FUniqNullIndex, FUseUniqNullIndex, FUniqIdCounter) and DateTimeManager
        state so CreateObject UIDs and replay time steps are 100% bit-exact. }
      SaveStrStream(Stream, 'ReplaySnapMetaBegin');
      Index := GetSpacePartition.FUniqueObjects.Count;
      Stream.Write(Index, SizeOf(Index));
      Index := GetSpacePartition.FUniqNullIndex;
      Stream.Write(Index, SizeOf(Index));
      Stream.Write(GetSpacePartition.FUseUniqNullIndex, SizeOf(GetSpacePartition.FUseUniqNullIndex));
      Index := GetSpacePartition.FUniqIdCounter;
      Stream.Write(Index, SizeOf(Index));
      if GetDateTimeManager <> nil then
      begin
        Count := 1;
        Stream.Write(Count, SizeOf(Count));
        Stream.Write(GetDateTimeManager.FDateTime, SizeOf(GetDateTimeManager.FDateTime));
        Stream.Write(GetDateTimeManager.FElapsed, SizeOf(GetDateTimeManager.FElapsed));
        Stream.Write(GetDateTimeManager.FSpeedFactor, SizeOf(GetDateTimeManager.FSpeedFactor));
        Stream.Write(GetDateTimeManager.FNormalSpeedFactor, SizeOf(GetDateTimeManager.FNormalSpeedFactor));
        Stream.Write(GetDateTimeManager.FEnabled, SizeOf(GetDateTimeManager.FEnabled));
      end
      else
      begin
        Count := 0;
        Stream.Write(Count, SizeOf(Count));
      end;
      SaveStrStream(Stream, 'ReplaySnapMetaEnd');
    end;
    {$ENDIF}{$ENDIF}
    SaveStrStream(Stream, 'GameMapEnd');
    {$IFDEF FPC}{$IFNDEF LINUX}
    if not FastDyn then
    {$ENDIF}{$ENDIF}
      TLog('Map saved');
  end;
end;
{ @end $712448 }

procedure TXProject.SaveToFileGenMap(const FileName: AnsiString; MapType: TXGameMapType);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    DisableProgressThreads;
    Stream := CreateFileStream(FileName, fmCreate, True);
    try
      SaveToStreamGenMap(Stream, MapType);
    finally
      Stream.Free;
      UpdateProgressThreads;
    end;
  end;
end;

{ @routine $7128A4 TXProject_SaveToStreamGenMap }
procedure TXProject.SaveToStreamGenMap(Stream: TStream; MapType: TXGameMapType);
var
  Index, Count: Integer;
  Names: TStringList;
  Player: TXPlayer;
begin
  if Assigned(Stream) then
  begin
    FCoreVersion := 1;
    FVersion := Format('OSWMap13.Map.Ver[%s]Build.Ver[%s]Core.Ver[%d]', ['0.0', cBuildVersion, FCoreVersion]);
    SaveStrStream(Stream, FVersion);
    Index := (SizeOf(FMap.FMapId) - 1);
    Stream.Write(Index, SizeOf(Index));
    Stream.Write(FMap.FMapId, (SizeOf(FMap.FMapId) - 1));
    FPlayers.ExecuteBeforeSave;
    SaveStrStream(Stream, 'GameMapSnapShotBegin');
    if FMapSnapshot.Empty then
      CreateCurrentFrameSnapshot(True);
    if FMapSnapshot.Empty then
    begin
      Index := 0;
      Stream.Write(Index, SizeOf(Index));
    end
    else
    begin
      Index := 1;
      Stream.Write(Index, SizeOf(Index));
      FMapSnapshot.SaveToStream(Stream);
    end;
    SaveStrStream(Stream, 'GameMapSnapShotEnd');
    SaveStrStream(Stream, 'GameMapRecordBegin');
    Stream.Write(MapType, SizeOf(MapType));
    FRecordManager.SaveToStream(Stream);
    SaveStrStream(Stream, 'GameMapRecordEnd');
    SaveStrStream(Stream, 'GameMapBegin');
    Stream.Write(Time, SizeOf(Time));
    Names := TStringList.Create;
    if MapType <> gmtReplay then
      FPlayers.SetPlayersToStrings(Names, cmPlayer);
    Count := Names.Count;
    Stream.Write(Count, SizeOf(Count));
    for Index := 0 to Count - 1 do
      SaveStrStream(Stream, Names[Index]);
    Names.Destroy;
    SaveStrStream(Stream, FProjectName);
    SaveStrStream(Stream, FProjectFileName);
    SaveStrStream(Stream, FMapScriptName);
    SaveStrStream(Stream, FMapScriptState);
    Stream.Write(FFormatMap, SizeOf(FFormatMap));
    FillStreamZeroBytes(Stream, 76);
    if FFormatMap > 0 then
    begin
      SaveStrStream(Stream, FMapRequestFileName);
      SaveStrStream(Stream, FMapRequestZoneName);
      SaveStrStream(Stream, FMapRequestPresetName);
      Stream.Write(FMapRequestWidth, SizeOf(FMapRequestWidth));
      Stream.Write(FMapRequestHeight, SizeOf(FMapRequestHeight));
      Stream.Write(FMapRequestCount, SizeOf(FMapRequestCount));
      Stream.Write(FMapRequestSeed, SizeOf(FMapRequestSeed));
      Stream.Write(FMapRequestSeasonSetIndex, SizeOf(FMapRequestSeasonSetIndex));
      Stream.Write(FMapRequestSeasonIndex, SizeOf(FMapRequestSeasonIndex));
      Stream.Write(FMapRequestWaterIndex, SizeOf(FMapRequestWaterIndex));
      SaveStrStream(Stream, FMapRequestInfoFile);
      SaveStrStream(Stream, FMapRequestTriggerFile);
      SaveStrStream(Stream, FMapRequestSoundVolumesFile);
      SaveStrStream(Stream, FMapRequestAmbientSoundsFile);
      SaveStrStream(Stream, FMapRequestMachineFile);
      SaveStrStream(Stream, FMapRequestMachineState);
      SaveStrStream(Stream, FMapRequestGuiFile);
      SaveStrStream(Stream, FMapRequestGuiState);
      SaveStrStream(Stream, FMapRequestLightName);
      SaveStrStream(Stream, FMapRequestCastleType);
      Stream.Write(FMapRequestBorder, SizeOf(FMapRequestBorder));
      SaveStrStream(Stream, FMapRequestPostState);
      if Assigned(FGameManager.Player) then
        SaveStrStream(Stream, FGameManager.Player.FCurrentPlayerName)
      else
      begin
        Player := FPlayers.GetGameManagerPlayer('');
        if Assigned(Player) then
          SaveStrStream(Stream, Player.FCurrentPlayerName)
        else
          SaveStrStream(Stream, '');
      end;
    end
    else
    begin
      DMScript.SaveToBinStream(Stream);
      Resources.SaveToBinStream(Stream);
      FMap.SaveToBinStream(Stream);
      SaveStrStream(Stream, 'EnvironmentBegin');
      GetEnvironment.SaveToBinStream(Stream);
      SaveStrStream(Stream, 'EnvironmentEnd');
      if MapType = gmtReplay then
        FPlayers.SaveToBinStream(Stream, cmNone)
      else
        FPlayers.SaveToBinStream(Stream);
      if Assigned(FGameManager.Player) then
        SaveStrStream(Stream, FGameManager.Player.FCurrentPlayerName)
      else
      begin
        Player := FPlayers.GetGameManagerPlayer('');
        if Assigned(Player) then
          SaveStrStream(Stream, Player.FCurrentPlayerName)
        else
          SaveStrStream(Stream, '');
      end;
      TXWallConstructor(WallConstructor).SaveToBinStream(Stream);
      DMScript.CallProcFinalSerial(Stream);
    end;
    SaveStrStream(Stream, 'GameMapEnd');
  end;
end;
{ @end $7128A4 }

{ @routine $712E88 TXProject_CreateCurrentFrameSnapshot }
procedure TXProject.CreateCurrentFrameSnapshot(HideGui: Boolean);
var
  GuiVisible: Boolean;
  Source: TBitmap;
begin
  try
    try
      Source := nil;
      GuiVisible := GetGuiBaseControl.FVisible;
      if HideGui then GetGuiBaseControl.SetVisible(False);
      FViewer.GetBuffer.Render(nil);
      Source := FViewer.GetBuffer.CreateSnapshotBitmap;
      with FMapSnapshot do
      begin
        Width := 256;
        Height := 192;
        PixelFormat := pf24bit;
        Canvas.StretchDraw(Classes.Rect(0, 0, Width, Height), Source);
      end;
    finally
      if HideGui then GetGuiBaseControl.SetVisible(GuiVisible);
      Source.Free;
    end;
  except
    on E: Exception do
    begin
      eLog('OnException: CreateCurrentFrameSnapshot: %s: %s', [E.ClassName, E.Message]);
      UnlockUpdating;
    end;
  end;
end;
{ @end $712E88 }

{ @routine $712FB4 TXProject_GenerateGameMap }
procedure TXProject.GenerateGameMap(KeepRecord: Boolean);
begin
  if FRegenerateMapNeeded then
  begin
    Resources.FSeasonSetLibrary.SetDefaultIndex(FMapRequestSeasonSetIndex);
    FMap.SetSeasonSet(Resources.FSeasonSetLibrary.GetDefaultSet);
    FMap.FSeasonSet.SetDefaultIndex(TXSeasonType(FMapRequestSeasonIndex));
    GenerateGameMap(FMapRequestFileName, FMapRequestZoneName, FMapRequestPresetName,
      FMapRequestWidth, FMapRequestHeight, FMapRequestCount, FMapRequestSeed,
      FMap.FSeasonSet, FMapRequestWaterIndex, FMapRequestInfoFile, FMapRequestTriggerFile,
      FMapRequestSoundVolumesFile, FMapRequestAmbientSoundsFile, FMapRequestMachineFile,
      FMapRequestMachineState, FMapRequestGuiFile, FMapRequestGuiState,
      FMapRequestLightName, FMapRequestCastleType, FMapRequestBorder,
      FMapRequestPostState, KeepRecord);
  end;
end;
{ @end $712FB4 }

{ @routine $7130A0 TXProject_GenerateGameMapWithSettings }
procedure TXProject.GenerateGameMap(const MapFile, ZoneName, PresetName: AnsiString; Width, Height, ObjectCount: Integer; Seed: Int64; Season: TXSeasonSet; WaterIndex: Integer; const InfoFile, TriggerFile, SoundVolumesFile, AmbientSoundsFile, MachineFile, MachineState, GuiFile, GuiState: AnsiString; LightName, CastleType: AnsiString; MapBorder: Boolean; PostState: AnsiString; KeepRecord: Boolean); // @identity GenerateGameMapWithSettings
var
  ProgressPaused: Boolean;
  Count, Index, Loaded, Row: Integer;
  PreviousMode: TXProjectMode;
  Parser: TOSWParserEx;
  RCI: TRenderContextInfo;
  Samples: TOSWSoundSamples;
  Times: TProgressTimes;
  NewContext: TOSWContext;
  {$IFDEF FPC}{$IFNDEF LINUX}
  ProfFreq, TStart, TPhase0, TPhase1: Int64;
  MsNewMapTopo, MsMapGen, MsStateMachines, MsTerrainSectors, MsModelsTex, MsSounds, MsTotal: Double;
  KeepResident: Boolean;
  ProfLine: AnsiString;
  {$ENDIF}{$ENDIF}
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  ProfFreq := 0;
  TStart := 0;
  TPhase0 := 0;
  TPhase1 := 0;
  Windows.QueryPerformanceFrequency(ProfFreq);
  Windows.QueryPerformanceCounter(TStart);
  MsNewMapTopo := gLastNewGameMapTopoMs;
  gLastNewGameMapTopoMs := 0.0;
  MsMapGen := 0.0;
  MsStateMachines := 0.0;
  MsTerrainSectors := 0.0;
  MsModelsTex := 0.0;
  MsSounds := 0.0;
  KeepResident := {$IFDEF CPUX86_64}ShouldKeepAssetsResidentWin64{$ELSE}False{$ENDIF};
  {$ENDIF}{$ENDIF}
  FRegenerateMapNeeded := False;
  FileExistsCacheInvalidateAll;
  WaitForPathDataThread;
  DisableProgressThreads;
  PreviousMode := FProjectMode;
  if FProjectMode = pmRun then FGameManager.GetGuiBaseControl.DoDestroyGUI;
  FProjectMode := pmNone;
  Resources.FParticleFX.Clean;
  if not KeepRecord then FCurrentGameMapType := gmtOriginal;
  RenderTree.FGroupDataViewer.Clear;
  RenderTree.FHighlightRender.ClearMaterialInd;
  GetAIRegionManager.FRegions.Clear;
  FGameManager.Player := nil;
  FGameManager.Reset;
  FEditManager.Reset;
  FMap.FWorld.PathDataThreadSuspend;
  FPlayers.Clear;
  FMap.FWorld.PathDataThreadResume;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if not KeepResident then
  {$ENDIF}{$ENDIF}
    Races.RacesUnloadObjectCollection;
  FMap.SetSeasonSet(Season);
  RenderTree.FTerrainBorders.SetEnabled(MapBorder);
  RenderTree.FTerrainBorders.SetVisible(MapBorder);
  {$IFDEF FPC}{$IFNDEF LINUX}
  Windows.QueryPerformanceCounter(TPhase0);
  {$ENDIF}{$ENDIF}
  FMap.NewMap(Width, Height, 0);
  {$IFDEF FPC}{$IFNDEF LINUX}
  Windows.QueryPerformanceCounter(TPhase1);
  MsNewMapTopo := MsNewMapTopo + QpcElapsedMs(TPhase0, TPhase1, ProfFreq);
  {$ENDIF}{$ENDIF}
  TXEnvironment(FRenderer.Tree.Environment).Sky.PrepareSkyDomeBand;
  ResetLoadingProgressPump;
  RenderTree.FProgressBar.ClearParts;
  RenderTree.FProgressBar.AddPart(65);
  RenderTree.FProgressBar.AddPart(25);
  RenderTree.FProgressBar.AddPart(5);
  RenderTree.FProgressBar.AddPart(5);
  RenderTree.FProgressBar.LoadFromFile(Resources.FProgressBarCollection.GetFileByIndex(FMap.FLoadProgressBarActiveIndex));
  RenderTree.FProgressBar.BeginProgress;
  if RenderTree.Scene.CurrentBuffer <> nil then
  begin
    FViewer.Invalidate;
    ProcessMessages;
    MarkLoadingProgressPumped;
  end;
  FMapScriptName := '';
  FMapScriptState := '';
  FLoadMapNeeded := False;
  FPendingMapFile := '';
  FResetMapNeeded := False;
  TXWallConstructor(WallConstructor).Castles.Clear;
  FResourceFileName := '';
  FVersion := Format('OSWMap13.Map.Ver[%s]Build.Ver[%s]Core.Ver[%d]', [AnsiString('0.0'), cBuildVersion, 1]);
  if not KeepRecord then FRecordManager.Initialize;
  MapGen.Initialize;
  if not KeepRecord then FRecordManager.BeginInitialize;
  FResourceFileName := MapFile;
  NewContext := nil;
  if Assigned(GetScene.CurrentBuffer) then
  begin
    if CurrentOSWContext = nil then NewContext := GetScene.CurrentBuffer.RenderingContext;
    if Assigned(NewContext) then NewContext.Activate;
  end;
  GetSpacePartition.ClearUniqList;
  GetSpacePartition.ResetUniqCounter;
  GetSpacePartition.DeleteChildren;
  GetTerrain.FHeightField.DoReleaseSectors;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if not KeepResident then
  begin
  {$ENDIF}{$ENDIF}
    Resources.FButtonCollection.MaterialLibraryInterface.UnloadTex;
    Resources.FSoundLibraryCollection.Unload;
    Resources.FTileBlockLibrary.UnloadLibMats;
    Resources.FPFXMaterialLibrary.UnloadTex;
    Resources.Decals.MaterialLibraryInterface.UnloadTex;
    Resources.FMaterialLibraryInterfaceCollection.UnloadColTex;
    Resources.FLODActorLibrary.Unload;
    Resources.FLODActorLibrary.DestroyImposterHandles;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  end;
  {$ENDIF}{$ENDIF}
  if Assigned(NewContext) then NewContext.Deactivate;
  {$IFDEF FPC}{$IFNDEF LINUX}
  Windows.QueryPerformanceCounter(TPhase0);
  {$ENDIF}{$ENDIF}
  MapGen.OnProgressMapGenPositionChange := DoMapGenProgressBarPositionChange;
  with MapGen.ClimaticZonesCollection do
  begin
    SetCurrentIndex(ClimaticZoneIndexByName(ZoneName));
    CurrentClimaticZone.LocalPresets.SetCurrentName(PresetName);
  end;
  if MapGen.GlobalParams.CellsResolution <> ObjectCount then
  begin
    MapGen.GlobalParams.CellsResolution := ObjectCount;
    MapGen.InitializeArrays;
    MapGen.InitializeAllCellsInfo;
  end;
  MapGen.Castles.CastleTypeName := CastleType;
  if CastleType = '' then MapGen.GlobalParams.AddCastles := False
  else MapGen.GlobalParams.AddCastles := True;
  MapGen.Seed := Seed;
  {$IFDEF XPROJECT_FPC_WIN}
  PrefetchMapGenMetaFilesParallel(Self, InfoFile, TriggerFile, SoundVolumesFile, AmbientSoundsFile, MachineFile, GuiFile);
  {$ENDIF}
  MapGen.GenerateCellsInfo;
  MapGen.GenerateMapWithBorders(LightName, False);
  with MapGen.GlobalParams do
    if FPlayers.GetPlayerByName(PatternPlayerName) <> nil then
    begin
      TXPlayer(FPlayers.GetPlayerByName(PatternPlayerName)).SetControlMode(cmNone);
      TXPlayer(FPlayers.GetPlayerByName(PatternPlayerName)).SetPlayerRace(Races.GetRaceByName(PatternPlayerRace));
    end;
  FMap.WaterManager.SetCurrentWaterIndex(WaterIndex);
  {$IFDEF FPC}{$IFNDEF LINUX}
  Windows.QueryPerformanceCounter(TPhase1);
  MsMapGen := QpcElapsedMs(TPhase0, TPhase1, ProfFreq);
  Windows.QueryPerformanceCounter(TPhase0);
  {$ENDIF}{$ENDIF}
  if (InfoFile <> '') and FileStreamExists(InfoFile) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(InfoFile);
    if Parser.GetSection(0) <> nil then FMap.FParserSelectMap.Assign(Parser.GetSection(0), False);
    Parser.Destroy;
  end;
  if (TriggerFile <> '') and FileStreamExists(TriggerFile) then
    FMap.FTriggerManager.LoadFromBinFile(TriggerFile);
  if (SoundVolumesFile <> '') and FileStreamExists(SoundVolumesFile) then
    FMap.GetSoundVolumes.LoadFromBinFile(SoundVolumesFile);
  if (AmbientSoundsFile <> '') and FileStreamExists(AmbientSoundsFile) then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(AmbientSoundsFile);
    if Parser.GetSection(0) <> nil then FMap.FAmbientThreads.LoadFromStruct(Parser.GetSection(0));
    Parser.Destroy;
  end;
  if (MachineFile <> '') and FileStreamExists(MachineFile) then
    FMap.StateMachine.LoadFromTextFile(MachineFile);
  FMap.FInitState := MachineState;
  if (GuiFile <> '') and FileStreamExists(GuiFile) then FMap.GetBaseControl.LoadFromFile(GuiFile);
  GetGuiBaseControl.FStateMachine.Compile;
  FMap.StateMachine.Compile;
  FPlayers.FScenarios.FStateMachine.Compile;
  for Index := FPlayers.Count - 1 downto 0 do
  begin
    FPlayers.GetPlayer(Index).FStateMachine.Compile;
    FPlayers.GetPlayer(Index).FGroupsStateMachine.Compile;
  end;
  if PostState <> '' then FMap.StateMachine.ExecuteState(PostState);
  if GuiState <> '' then FMap.GetBaseControl.FStateMachine.ExecuteState(GuiState);
  {$IFDEF FPC}{$IFNDEF LINUX}
  Windows.QueryPerformanceCounter(TPhase1);
  MsStateMachines := QpcElapsedMs(TPhase0, TPhase1, ProfFreq);
  {$ENDIF}{$ENDIF}
  NewContext := nil;
  if Assigned(GetScene.CurrentBuffer) then
  begin
    if CurrentOSWContext = nil then NewContext := GetScene.CurrentBuffer.RenderingContext;
    if Assigned(NewContext) then NewContext.Activate;
    FillChar(RCI, SizeOf(RCI), 0);
    RCI.Scene := GetScene;
    RCI.ObjectsSorting := GetScene.FObjectsSorting;
    RCI.VisibilityCulling := GetScene.FVisibilityCulling;
    RCI.FaceCulling := GetScene.CurrentBuffer.FaceCulling;
    RCI.DrawState := dsRendering;
    RCI.AmbientColor := GetScene.CurrentBuffer.AmbientColor.Channels;
    RCI.CameraPosition := Camera.GetAbsolutePosition;
    RCI.CameraDirection := Camera.GetAbsoluteDirection;
    with RCI.Frustum do
    begin
      ViewPosition := RCI.CameraPosition;
      ViewDirection := RCI.CameraDirection;
      ClipDistance := 1;
      FarClip := Camera.FocalLength + Camera.DepthOfView;
    end;
    RCI.ViewportSize.cx := GetScene.CurrentBuffer.Viewport.Right;
    RCI.ViewportSize.cy := GetScene.CurrentBuffer.Viewport.Bottom;
    RCI.PixelsPerInch := 96;
    RCI.ViewMatrix := @GetScene.CurrentBuffer.ModelViewMatrix;
    RCI.States := GetScene.CurrentBuffer.States;
    RCI.ProxySubObject := False;
    RCI.IgnoreMaterials := True;
    {$IFDEF FPC}{$IFNDEF LINUX}
    Windows.QueryPerformanceCounter(TPhase0);
    {$ENDIF}{$ENDIF}
    GetTerrain.FHeightField.DoInitializeSectors;
    {$IFDEF XPROJECT_FPC_WIN}
    GetTerrain.FHeightField.BuildAllSectorsParallel;
    PumpLoadingProgressUI(Self, 2, 100);
    {$ELSE}
    Count := GetTerrain.FHeightField.SectorColumns * GetTerrain.FHeightField.SectorRows;
    Loaded := 0;
    for Index := GetTerrain.FHeightField.SectorColumns - 1 downto 0 do
      for Row := GetTerrain.FHeightField.SectorRows - 1 downto 0 do
      begin
        GetTerrain.FHeightField.BuildSector(Index, Row);
        Loaded := Loaded + 1;
        if Count > 0 then
          PumpLoadingProgressUI(Self, 2, Round(Loaded / Count * 100));
      end;
    {$ENDIF}
    if TXTerrainBorders(GetTerrain.Borders).Enabled and TXTerrainBorders(GetTerrain.Borders).FVisible then
      TXTerrainBorders(GetTerrain.Borders).DoRenderPrepare(RCI);
    {$IFDEF FPC}{$IFNDEF LINUX}
    Windows.QueryPerformanceCounter(TPhase1);
    MsTerrainSectors := QpcElapsedMs(TPhase0, TPhase1, ProfFreq);
    {$ENDIF}{$ENDIF}
  end;
  try
    RenderTree.Scene.BeginLock;
    RenderTree.Scene.BeginUpdate;
    SetProjectMode(PreviousMode, False);
  finally
    RenderTree.Scene.EndUpdate;
    RenderTree.Scene.EndLock;
  end;
  if Assigned(GetScene.CurrentBuffer) then
  begin
    {$IFDEF FPC}{$IFNDEF LINUX}
    Windows.QueryPerformanceCounter(TPhase0);
    {$ENDIF}{$ENDIF}
    try
      {$IFDEF XPROJECT_FPC_WIN}
      PrefetchPreloadActorsParallel(Self);
      {$ENDIF}
      Count := Resources.FMaterialLibraryInterfaceCollection.Count;
      for Index := 0 to Resources.FLODActorLibrary.Count - 1 do
      begin
        if Resources.FLODActorLibrary.GetLibItems(Index).FPreload then
          Resources.FLODActorLibrary.GetLibItems(Index).SetLODActorLoaded(True);
        if Resources.FLODActorLibrary.GetLibItems(Index).GetLODActorLoaded then Count := Count + 1;
      end;
      Loaded := 0;
      for Index := 0 to Resources.FLODActorLibrary.Count - 1 do
        if Resources.FLODActorLibrary.GetLibItems(Index).GetLODActorLoaded then
        begin
          TXLODActor(Resources.FLODActorLibrary.GetLibItems(Index).FActor).DoFullRenderPrepare(RCI);
          Loaded := Loaded + 1;
          if Count > 0 then
            PumpLoadingProgressUI(Self, 1, Round(Loaded / Count * 100));
        end;
      {$IFDEF XPROJECT_FPC_WIN}
      PrefetchRequestedAssetsParallel(Self);
      {$ENDIF}
      Resources.Decals.MaterialLibraryInterface.LoadRequestedTex;
      Resources.FPFXMaterialLibrary.LoadRequestedTex;
      for Index := 0 to Resources.FMaterialLibraryInterfaceCollection.Count - 1 do
      begin
        Loaded := Loaded + 1;
        Resources.FMaterialLibraryInterfaceCollection.GetItems(Index).FMaterialLibrary.LoadRequestedTex;
        if Count > 0 then
          PumpLoadingProgressUI(Self, 1, Round(Loaded / Count * 100));
      end;
      if GetEnvironment.GetLensFlareTextured then GetEnvironment.TexturedFlare.PrepareTextures;
      GetEnvironment.MoonFlare.PrepareTextures;
      PumpLoadingProgressUI(Self, 1, 100);
    finally
    end;
    PumpLoadingProgressUI(Self, 2, 100);
    {$IFDEF FPC}{$IFNDEF LINUX}
    Windows.QueryPerformanceCounter(TPhase1);
    MsModelsTex := QpcElapsedMs(TPhase0, TPhase1, ProfFreq);
    Windows.QueryPerformanceCounter(TPhase0);
    {$ENDIF}{$ENDIF}
    Count := 0;
    for Index := Resources.FSoundLibraryCollection.Count - 1 downto 0 do
    begin
      Samples := Resources.FSoundLibraryCollection.GetItems(Index).FSoundLibrary.FSamples;
      for Row := Samples.Count - 1 downto 0 do
        if Samples.GetItems(Row).FRequested then Count := Count + 1;
    end;
    Loaded := 0;
    for Index := Resources.FSoundLibraryCollection.Count - 1 downto 0 do
    begin
      Samples := Resources.FSoundLibraryCollection.GetItems(Index).FSoundLibrary.FSamples;
      for Row := Samples.Count - 1 downto 0 do
      begin
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        if KeepResident then
        begin
          if Samples.GetItems(Row).FRequested then
            Samples.GetItems(Row).SetLoaded(True);
        end
        else
        {$ENDIF}{$ENDIF}
          Samples.GetItems(Row).SetLoaded(Samples.GetItems(Row).FRequested);
        if Samples.GetItems(Row).FRequested then
        begin
          Loaded := Loaded + 1;
          if Count > 0 then
            PumpLoadingProgressUI(Self, 3, Round(Loaded / Count * 100));
        end;
      end;
    end;
    PumpLoadingProgressUI(Self, 3, 100);
    {$IFDEF FPC}{$IFNDEF LINUX}
    Windows.QueryPerformanceCounter(TPhase1);
    MsSounds := QpcElapsedMs(TPhase0, TPhase1, ProfFreq);
    {$ENDIF}{$ENDIF}
  end;
  if Assigned(NewContext) then NewContext.Deactivate;
  if not Assigned(GetScene.CurrentBuffer) then RenderTree.FMiniMap.RenderToMiniMap
  else
  begin
    {$IFDEF XPROJECT_FPC_WIN}
    if not gPortSettings.FastParserAndIO then
    begin
    {$ENDIF}
      FViewer.Invalidate;
      ProcessMessages;
    {$IFDEF XPROJECT_FPC_WIN}
    end;
    {$ENDIF}
    Times.DeltaTime := XMath.Epsilon;
    Times.NewTime := Time;
    TXEnvironment(RenderTree.Environment).DoProgress(Times);
    RenderTree.FMiniMap.Changed := False;
    RenderTree.FMiniMap.DoProgress(Times);
    FViewer.Invalidate;
    ProcessMessages;
    ProgressPaused := FRenderer.Tree.FProgressPaused;
    RenderTree.FProgressPaused := False;
    RenderTree.DoProgress(Times);
    RenderTree.FProgressPaused := ProgressPaused;
    RenderTree.PHDR.ReallocationNeeded;
  end;
  if not KeepRecord then FRecordManager.EndInitialize;
  if FProjectMode = pmRun then GetGuiBaseControl.DoUpdateGUI;
  GetSpacePartition.PrepareSpaceChildren;
  RenderTree.FProgressBar.EndProgress;
  LoadGameMapFinish;
  UpdateProgressThreads;
  {$IFDEF FPC}{$IFNDEF LINUX}
  Windows.QueryPerformanceCounter(TPhase1);
  MsTotal := QpcElapsedMs(TStart, TPhase1, ProfFreq);
  ProfLine := Format(
    '[MatchLoad] Total=%.1fms | NewMap+Topo=%.1fms | MapGen=%.1fms | StateMachines=%.1fms | TerrainSectors=%.1fms | Models+Tex=%.1fms | Sounds=%.1fms | Resident=%d',
    [MsTotal, MsNewMapTopo, MsMapGen, MsStateMachines, MsTerrainSectors, MsModelsTex, MsSounds, Ord(KeepResident)]);
  Windows.OutputDebugStringA(PAnsiChar(ProfLine));
  {$ENDIF}{$ENDIF}
end;
{ @end $7130A0 }

{ @routine $714270 TXProject_LoadFromFileGameMap }
function TXProject.LoadFromFileGameMap(const Name: AnsiString; PlayerName: AnsiString;
  PreserveTerrain: Boolean): Boolean;
var
  Stream: TStream;
  FileName: AnsiString;
begin
  Result := False;
  FileExistsCacheInvalidateAll;
  FileName := Copy(Name, 1, Length(Name));
  if FileStreamExists(FileName) then
  begin
    DisableProgressThreads;
    FMap.FWorld.PathDataThreadSuspend;
    ResetLoadingProgressPump;
    RenderTree.FProgressBar.ClearParts;
    RenderTree.FProgressBar.AddPart(65);
    RenderTree.FProgressBar.AddPart(25);
    RenderTree.FProgressBar.AddPart(5);
    RenderTree.FProgressBar.AddPart(5);
    RenderTree.FProgressBar.LoadFromFile(
      Resources.FProgressBarCollection.GetFileByIndex(FMap.FLoadProgressBarActiveIndex));
    RenderTree.FProgressBar.BeginProgress;
    if Assigned(RenderTree.Scene.CurrentBuffer) then
    begin
      FViewer.Invalidate;
      ProcessMessages;
      MarkLoadingProgressPumped;
    end;

    Stream := CreateFileZipStream(FileName, fmOpenRead or fmShareDenyWrite, True);
    if Assigned(Stream) then
      Stream := TOSWProgressStream.Create(Stream, DoFileStreamPositionChange);
    try
      FResourceFileName := FileName;
      Result := LoadFromStreamGameMap(Stream, PlayerName, PreserveTerrain);
    finally
      Stream.Free;
      RenderTree.FProgressBar.EndProgress;
      LoadGameMapFinish;
      FMap.FWorld.PathDataThreadResume;
      UpdateProgressThreads;
    end;
  end;
  FLoadMapNeeded := False;
  FPendingMapFile := '';
end;
{ @end $714270 }

{ @routine $7144C0 TXProject_LoadSnapshotFromStreamGameMap }
function TXProject.LoadSnapshotFromStreamGameMap(Stream: TStream; Bitmap: TBitmap): Boolean;
var
  MarkerSize: Integer;
  MapID: string[32];
begin
  Result := False;
  if Assigned(Stream) and (Pos('OSWMap13', LoadStrStream(Stream)) > 0) then
  begin
    Stream.Read(MarkerSize, SizeOf(MarkerSize));
    Stream.Read(MapID, SizeOf(MapID) - 1);
    if IsStrStream(Stream, 'GameMapSnapShotBegin', True) then
    begin
      Stream.Read(MarkerSize, SizeOf(MarkerSize));
      if MarkerSize = 0 then
      begin
        Bitmap.Width := 0;
        Bitmap.Height := 0;
      end
      else
      begin
        Bitmap.LoadFromStream(Stream);
        Result := True;
      end;
    end;
  end;
end;
{ @end $7144C0 }

{ @routine $7145C8 TXProject_LoadGameMapFinish }
procedure TXProject.LoadGameMapFinish;
begin
  FreeEXTDDSBuff;
  FreeExtOSMFile;
end;
{ @end $7145C8 }

{ @routine $7145D4 TXProject_ReplaySaveToFile }
procedure TXProject.ReplaySaveToFile(const FileName, SourceMap: AnsiString);
var
  Stream: TStream;
begin
  DisableProgressThreads;
  FMap.FWorld.PathDataThreadSuspend;
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    ReplaySaveToStream(Stream, SourceMap);
  finally
    Stream.Free;
    FMap.FWorld.PathDataThreadResume;
    UpdateProgressThreads;
  end;
end;
{ @end $7145D4 }

{ @routine $714660 TXProject_ReplaySaveToStream }
procedure TXProject.ReplaySaveToStream(Stream: TStream; const SourceMap: AnsiString);
const
  RecordBegin = 'GameMapRecordBegin';
var
  Header: Integer;
  Bitmap: TBitmap;
  MapID: string[32];
  Version: AnsiString;
  Source: TStream;
  MapType: Byte;
begin
  if not FileStreamExists(SourceMap) then
    SaveToStreamGenMap(Stream, gmtReplay)
  else
    try
      Source := CreateFileStream(SourceMap, fmOpenRead, True);
      if Source = nil then Exit;
      Version := LoadStrStream(Source);
      if Pos('OSWMap13', Version) = 0 then Exit;
      SaveStrStream(Stream, Version);
      Source.Read(Header, SizeOf(Header));
      Source.Read(MapID, SizeOf(MapID) - 1);
      Stream.Write(Header, SizeOf(Header));
      Stream.Write(MapID, SizeOf(MapID) - 1);
      if IsStrStream(Source, 'GameMapSnapShotBegin', True) then
      begin
        SaveStrStream(Stream, 'GameMapSnapShotBegin');
        Source.Read(Header, SizeOf(Header));
        Stream.Write(Header, SizeOf(Header));
        if Header <> 0 then
        begin
          Bitmap := nil;
          try
            Bitmap := TBitmap.Create;
            Bitmap.LoadFromStream(Source);
            Bitmap.SaveToStream(Stream);
          finally
            Bitmap.Free;
          end;
        end;
        SaveStrStream(Stream, 'GameMapSnapShotEnd');
        SeekToEndOfStrStream(Source, 'GameMapSnapShotEnd');
      end;
      SaveStrStream(Stream, RecordBegin);
      MapType := 2;
      Stream.Write(MapType, SizeOf(MapType));
      FRecordManager.SaveToStream(Stream);
      SaveStrStream(Stream, 'GameMapRecordEnd');
      if IsStrStream(Source, RecordBegin, True) then
        SeekToEndOfStrStream(Source, 'GameMapRecordEnd');
      Stream.CopyFrom(Source, Source.Size - Source.Position);
    finally
      Source.Free;
    end;
end;
{ @end $714660 }

{ @routine $714940 TXProject_LoadFromStreamGameMap }
function TXProject.LoadFromStreamGameMap(Stream: TStream; PlayerName: AnsiString; PreserveTerrain: Boolean): Boolean;
var
  Player: TXPlayer;
  ScenarioEnabled: Boolean;
  SavedTime: Double;
  Name, SavedProjectPath, ActiveProjectPath: AnsiString;
  MapId: string[32];
  ProgressPaused: Boolean;
  Index, Last, Count, Loaded, SourceFormat: Integer;
  PreviousMode: TXProjectMode;
  RCI: TRenderContextInfo;
  Samples: TOSWSoundSamples;
  Times: TProgressTimes;
  NewContext: TOSWContext;
  {$IFDEF FPC}{$IFNDEF LINUX}
  RestoringReplaySnap: Boolean;
  HasSnapMeta: Boolean;
  SnapUniqCount, SnapUniqNullIdx, SnapUniqCounter, HasDtm: Integer;
  SnapUseUniqNull: Boolean;
  KeepResident: Boolean;
  {$ENDIF}{$ENDIF}
begin
  Result := False;
  FLoadMapNeeded := False;
  FPendingMapFile := '';
  {$IFDEF FPC}{$IFNDEF LINUX}
  RestoringReplaySnap := (FRecordManager <> nil) and FRecordManager.FReplayRestoringSnapshot;
  HasSnapMeta := False;
  SnapUniqCount := 0;
  SnapUniqNullIdx := 0;
  SnapUniqCounter := 0;
  SnapUseUniqNull := False;
  KeepResident := {$IFDEF CPUX86_64}ShouldKeepAssetsResidentWin64{$ELSE}False{$ENDIF};
  {$ENDIF}{$ENDIF}
  if Stream <> nil then
  begin
    WaitForPathDataThread;
    PreviousMode := FProjectMode;
    if FProjectMode = pmRun then FGameManager.GetGuiBaseControl.DoDestroyGUI;
    FProjectMode := pmNone;
    Resources.FParticleFX.Clean;
    FRecordManager.BeginInitialize;
    RenderTree.FGroupDataViewer.Clear;
    RenderTree.FHighlightRender.ClearMaterialInd;
    FVersion := LoadStrStream(Stream);
    FCoreVersion := 0;
    Index := Pos('Core.Ver', FVersion);
    if Index > 0 then
    begin
      Index := Index + 1 + Length('Core.Ver');
      Last := PosEx(']', FVersion, Index);
      if Last > 0 then FCoreVersion := StrToIntDef(Copy(FVersion, Index, Last - Index), 0);
    end;
    if Pos('OSWMap13', FVersion) > 0 then
    begin
      FCurrentGameMapType := gmtOriginal;
      Index := Stream.Position;
      Stream.Read(Count, SizeOf(Count));
      if Count = SizeOf(MapId) - 1 then
      begin
        Stream.Read(MapId, SizeOf(MapId) - 1);
        PreserveTerrain := PreserveTerrain and (FMap.FMapId = MapId);
        FMap.FMapId := MapId;
      end
      else
      begin
        PreserveTerrain := False;
        FMap.GenerateUniqueId;
        Stream.Seek(Index, Word(soFromBeginning));
      end;
      FMap.FWorld.FTrackPriorityChanges := False;
      GetAIRegionManager.FRegions.Clear;
      FPlayers.Clear;
      GetSpacePartition.ClearUniqList;
      GetSpacePartition.ResetUniqCounter;
      if not PreserveTerrain then
      begin
        NewContext := nil;
        if Assigned(GetScene.CurrentBuffer) then
        begin
          if CurrentOSWContext = nil then NewContext := GetScene.CurrentBuffer.RenderingContext;
          if Assigned(NewContext) then NewContext.Activate;
        end;
        TXDecalManager(GetDecalManager).Clear;
        FMap.FWaterFields.Reset;
        GetSpacePartition.DeleteChildren;
        GetTerrain.FHeightField.DoReleaseSectors;
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        if not KeepResident then
        begin
        {$ENDIF}{$ENDIF}
          Resources.FButtonCollection.MaterialLibraryInterface.UnloadTex;
          Resources.FSoundLibraryCollection.Unload;
          Resources.FTileBlockLibrary.UnloadLibMats;
          Resources.FPFXMaterialLibrary.UnloadTex;
          Resources.Decals.MaterialLibraryInterface.UnloadTex;
          Resources.FMaterialLibraryInterfaceCollection.UnloadColTex;
          Resources.FLODActorLibrary.Unload;
          Resources.FLODActorLibrary.DestroyImposterHandles;
        {$IFDEF CPUX86_64}{$IFDEF FPC}
        end;
        {$ENDIF}{$ENDIF}
        if Assigned(NewContext) then NewContext.Deactivate;
      end;
      if IsStrStream(Stream, 'GameMapSnapShotBegin', True) then
      begin
        Stream.Read(Index, SizeOf(Index));
        if Index = 0 then
        begin
          FMapSnapshot.Width := 0;
          FMapSnapshot.Height := 0;
        end
        else FMapSnapshot.LoadFromStream(Stream);
        SeekToEndOfStrStream(Stream, 'GameMapSnapShotEnd');
      end;
      if IsStrStream(Stream, 'GameMapRecordBegin', True) then
      begin
        Stream.Read(FCurrentGameMapType, SizeOf(FCurrentGameMapType));
        FRecordManager.LoadFromStream(Stream);
        SeekToEndOfStrStream(Stream, 'GameMapRecordEnd');
      end;
      if not SeekToEndOfStrStream(Stream, 'GameMapBegin') then Exit;
      Stream.Read(SavedTime, SizeOf(SavedTime));
      {$IFDEF FPC}{$IFNDEF LINUX}
      if RestoringReplaySnap then
        Time := SavedTime;
      {$ENDIF}{$ENDIF}
      FGameManager.Player := nil;
      FGameManager.Reset;
      FEditManager.Reset;
      SourceFormat := 0;
      if not PreserveTerrain then
      begin
        Stream.Read(Count, SizeOf(Count));
        for Index := 0 to Count - 1 do Name := LoadStrStream(Stream);
        FProjectName := LoadStrStream(Stream);
        Name := LoadStrStream(Stream);
        SavedProjectPath := OSWExpandFileName(Name);
        ActiveProjectPath := OSWExpandFileName(FProjectFileName);
        if not SameText(SavedProjectPath, ActiveProjectPath) then
          LoadFromFileProject(FProjectFileName);
        FMapScriptName := LoadStrStream(Stream);
        FMapScriptState := LoadStrStream(Stream);
        Stream.Read(SourceFormat, SizeOf(SourceFormat));
        Stream.Seek(Int64(76), soCurrent);
        if SourceFormat > 0 then
        begin
          FMapRequestFileName := LoadStrStream(Stream);
          FMapRequestZoneName := LoadStrStream(Stream);
          FMapRequestPresetName := LoadStrStream(Stream);
          Stream.Read(FMapRequestWidth, SizeOf(FMapRequestWidth));
          Stream.Read(FMapRequestHeight, SizeOf(FMapRequestHeight));
          Stream.Read(FMapRequestCount, SizeOf(FMapRequestCount));
          Stream.Read(FMapRequestSeed, SizeOf(FMapRequestSeed));
          Stream.Read(FMapRequestSeasonSetIndex, SizeOf(FMapRequestSeasonSetIndex));
          Stream.Read(FMapRequestSeasonIndex, SizeOf(FMapRequestSeasonIndex));
          Stream.Read(FMapRequestWaterIndex, SizeOf(FMapRequestWaterIndex));
          FMapRequestInfoFile := LoadStrStream(Stream);
          FMapRequestTriggerFile := LoadStrStream(Stream);
          FMapRequestSoundVolumesFile := LoadStrStream(Stream);
          FMapRequestAmbientSoundsFile := LoadStrStream(Stream);
          FMapRequestMachineFile := LoadStrStream(Stream);
          FMapRequestMachineState := LoadStrStream(Stream);
          FMapRequestGuiFile := LoadStrStream(Stream);
          FMapRequestGuiState := LoadStrStream(Stream);
          FMapRequestLightName := LoadStrStream(Stream);
          FMapRequestCastleType := LoadStrStream(Stream);
          Stream.Read(FMapRequestBorder, SizeOf(FMapRequestBorder));
          FMapRequestPostState := LoadStrStream(Stream);
          Name := LoadStrStream(Stream);
        end
        else
        begin
          DMScript.LoadFromBinStream(Stream);
          Resources.LoadFromBinStream(Stream);
        end;
      end
      {$IFDEF FPC}{$IFNDEF LINUX}
      else if RestoringReplaySnap then
      begin
        { Replay snapshot restore with PreserveTerrain=True:
          ALWAYS restore DMScript for both FastDyn=True ('FastDynScriptBegin')
          and FastDyn=False (initial t=0 full snapshot), while skipping static Resources. }
        if IsStrStream(Stream, 'FastDynScriptBegin', True) then
        begin
          DMScript.LoadFromBinStream(Stream);
          SeekToEndOfStrStream(Stream, 'FastDynScriptEnd');
        end
        else if not IsStrStream(Stream, 'TerrainMapBegin', False) then
        begin
          Stream.Read(Count, SizeOf(Count));
          for Index := 0 to Count - 1 do Name := LoadStrStream(Stream);
          Name := LoadStrStream(Stream); { FProjectName }
          Name := LoadStrStream(Stream); { FProjectFileName }
          FMapScriptName := LoadStrStream(Stream);
          FMapScriptState := LoadStrStream(Stream);
          Stream.Read(SourceFormat, SizeOf(SourceFormat));
          Stream.Seek(Int64(76), soCurrent);
          if SourceFormat = 0 then
            DMScript.LoadFromBinStream(Stream);
          SourceFormat := 0;
        end;
      end
      {$ENDIF}{$ENDIF};
      if SourceFormat > 0 then
      begin
        FRegenerateMapNeeded := True;
        GenerateGameMap(True);
      end
      else
      begin
        FMap.LoadFromBinStream(Stream, PreserveTerrain);
        {$IFDEF FPC}{$IFNDEF LINUX}
        if IsStrStream(Stream, 'EnvironmentBegin', True) then
        begin
          GetEnvironment.LoadFromBinStream(Stream);
          SeekToEndOfStrStream(Stream, 'EnvironmentEnd');
        end
        else if not (PreserveTerrain and ((FRecordManager <> nil) and (FRecordManager.FReplayFastDynamicSnapshot or RestoringReplaySnap))) then
        begin
          if SeekToEndOfStrStream(Stream, 'EnvironmentBegin') then GetEnvironment.LoadFromBinStream(Stream);
          SeekToEndOfStrStream(Stream, 'EnvironmentEnd');
        end;
        {$ELSE}
        if SeekToEndOfStrStream(Stream, 'EnvironmentBegin') then GetEnvironment.LoadFromBinStream(Stream);
        SeekToEndOfStrStream(Stream, 'EnvironmentEnd');
        {$ENDIF}
        {$ELSE}
        if SeekToEndOfStrStream(Stream, 'EnvironmentBegin') then GetEnvironment.LoadFromBinStream(Stream);
        SeekToEndOfStrStream(Stream, 'EnvironmentEnd');
        {$ENDIF}
        ScenarioEnabled := FMap.FScenario.FEnabled;
        FMap.FScenario.FEnabled := False;
        FPlayers.LoadFromBinStream(Stream, PreserveTerrain);
        Name := LoadStrStream(Stream);
        if FRecordManager.FGameState <> lgsNone then
          Player := TXPlayer(FPlayers.GetPlayerByName(FRecordManager.GetLanMyClientInfo.Name))
        else
        begin
          Player := TXPlayer(FPlayers.GetPlayerByName(PlayerName));
          if not Assigned(Player) then Player := FPlayers.GetGameManagerPlayer(Name);
        end;
        if Assigned(Player) then Player.SetControlMode(cmPlayer);
        FGameManager.Player := Player;
        TXWallConstructor(WallConstructor).LoadFromBinStream(Stream);
        FMap.FScenario.FEnabled := ScenarioEnabled;
        FMap.FScenario.DoScanObjects;
        DMScript.CallProcFinalUnserial(Stream);
        {$IFDEF FPC}{$IFNDEF LINUX}
        if IsStrStream(Stream, 'ReplaySnapMetaBegin', True) then
        begin
          Stream.Read(SnapUniqCount, SizeOf(SnapUniqCount));
          Stream.Read(SnapUniqNullIdx, SizeOf(SnapUniqNullIdx));
          Stream.Read(SnapUseUniqNull, SizeOf(SnapUseUniqNull));
          Stream.Read(SnapUniqCounter, SizeOf(SnapUniqCounter));
          Stream.Read(HasDtm, SizeOf(HasDtm));
          if (HasDtm <> 0) and (GetDateTimeManager <> nil) then
          begin
            Stream.Read(GetDateTimeManager.FDateTime, SizeOf(GetDateTimeManager.FDateTime));
            Stream.Read(GetDateTimeManager.FElapsed, SizeOf(GetDateTimeManager.FElapsed));
            Stream.Read(GetDateTimeManager.FSpeedFactor, SizeOf(GetDateTimeManager.FSpeedFactor));
            Stream.Read(GetDateTimeManager.FNormalSpeedFactor, SizeOf(GetDateTimeManager.FNormalSpeedFactor));
            Stream.Read(GetDateTimeManager.FEnabled, SizeOf(GetDateTimeManager.FEnabled));
          end;
          SeekToEndOfStrStream(Stream, 'ReplaySnapMetaEnd');
          HasSnapMeta := True;
          while GetSpacePartition.FUniqueObjects.Count < SnapUniqCount do
            GetSpacePartition.FUniqueObjects.Push(nil);
          GetSpacePartition.FUseUniqNullIndex := SnapUseUniqNull;
          GetSpacePartition.FUniqNullIndex := SnapUniqNullIdx;
          GetSpacePartition.FUniqIdCounter := SnapUniqCounter;
        end
        else if RestoringReplaySnap then
        begin
          GetSpacePartition.FUniqNullIndex := 0;
          if GetSpacePartition.FUseUniqNullIndex then
            for Index := GetSpacePartition.FUniqueObjects.Count - 1 downto 1 do
              if GetSpacePartition.FUniqueObjects.List^[Index] = nil then
                GetSpacePartition.FUniqNullIndex := Index;
        end;
        {$ENDIF}{$ENDIF}
      end;
      FMap.FWorld.FTrackPriorityChanges := True;
      FMap.FWorld.RecalcAllQuadTrees;
      SeekToEndOfStrStream(Stream, 'GameMapEnd');
      if SourceFormat > 0 then
      begin
        try
          RenderTree.Scene.BeginLock;
          RenderTree.Scene.BeginUpdate;
          SetProjectMode(PreviousMode, False);
        finally
          RenderTree.Scene.EndUpdate;
          RenderTree.Scene.EndLock;
        end;
        FRecordManager.EndInitialize;
        if FProjectMode = pmRun then GetGuiBaseControl.DoUpdateGUI;
        Result := True;
        Exit;
      end;
      if Assigned(FMap.FWorld.FTopology) then FMap.FWorld.FTopology.BuildTopology;
      GetGuiBaseControl.FStateMachine.Compile;
      FMap.StateMachine.Compile;
      FPlayers.FScenarios.FStateMachine.Compile;
      for Index := FPlayers.Count - 1 downto 0 do
      begin
        FPlayers.GetPlayer(Index).FStateMachine.Compile;
        FPlayers.GetPlayer(Index).FGroupsStateMachine.Compile;
      end;
      NewContext := nil;
      if not PreserveTerrain and Assigned(GetScene.CurrentBuffer) then
      begin
        if CurrentOSWContext = nil then NewContext := GetScene.CurrentBuffer.RenderingContext;
        if Assigned(NewContext) then NewContext.Activate;
        FillChar(RCI, SizeOf(RCI), 0);
        RCI.Scene := GetScene;
        RCI.ObjectsSorting := GetScene.FObjectsSorting;
        RCI.VisibilityCulling := GetScene.FVisibilityCulling;
        RCI.FaceCulling := GetScene.CurrentBuffer.FaceCulling;
        RCI.DrawState := dsRendering;
        RCI.AmbientColor := GetScene.CurrentBuffer.AmbientColor.Channels;
        RCI.CameraPosition := Camera.GetAbsolutePosition;
        RCI.CameraDirection := Camera.GetAbsoluteDirection;
        with RCI.Frustum do
        begin
          ViewPosition := RCI.CameraPosition;
          ViewDirection := RCI.CameraDirection;
          ClipDistance := 1;
          FarClip := Camera.FocalLength + Camera.DepthOfView;
        end;
        RCI.ViewportSize.cx := GetScene.CurrentBuffer.Viewport.Right;
        RCI.ViewportSize.cy := GetScene.CurrentBuffer.Viewport.Bottom;
        RCI.PixelsPerInch := 96;
        RCI.ViewMatrix := @GetScene.CurrentBuffer.ModelViewMatrix;
        RCI.States := GetScene.CurrentBuffer.States;
        RCI.ProxySubObject := False;
        RCI.IgnoreMaterials := True;
      end;
      if not PreserveTerrain and Assigned(GetScene.CurrentBuffer) and GL_ARB_multitexture then
      begin
        GetTerrain.FHeightField.DoInitializeSectors;
        {$IFDEF XPROJECT_FPC_WIN}
        GetTerrain.FHeightField.BuildAllSectorsParallel;
        PumpLoadingProgressUI(Self, 2, 100);
        {$ELSE}
        Count := GetTerrain.FHeightField.SectorColumns * GetTerrain.FHeightField.SectorRows;
        Loaded := 0;
        for Index := GetTerrain.FHeightField.SectorColumns - 1 downto 0 do
          for Last := GetTerrain.FHeightField.SectorRows - 1 downto 0 do
          begin
            GetTerrain.FHeightField.BuildSector(Index, Last);
            Loaded := Loaded + 1;
            if Count > 0 then
              PumpLoadingProgressUI(Self, 2, Round(Loaded / Count * 100));
          end;
        {$ENDIF}
        if TXTerrainBorders(GetTerrain.Borders).Enabled and TXTerrainBorders(GetTerrain.Borders).FVisible then
          TXTerrainBorders(GetTerrain.Borders).DoRenderPrepare(RCI);
      end;
      FPlayers.ExecuteAfterLoad;
      FMap.DoLoadFullState;
      FMap.GetBaseControl.DoOnAfterFullLoadMap;
      try
        RenderTree.Scene.BeginLock;
        RenderTree.Scene.BeginUpdate;
        SetProjectMode(PreviousMode, False);
      finally
        RenderTree.Scene.EndUpdate;
        RenderTree.Scene.EndLock;
      end;
      {$IFDEF FPC}{$IFNDEF LINUX}
      if RestoringReplaySnap and HasSnapMeta then
      begin
        GetSpacePartition.FUseUniqNullIndex := SnapUseUniqNull;
        if (SnapUniqNullIdx > 0) and (SnapUniqNullIdx < GetSpacePartition.FUniqueObjects.Count) and
           (GetSpacePartition.FUniqueObjects.Get(SnapUniqNullIdx) = nil) then
          GetSpacePartition.FUniqNullIndex := SnapUniqNullIdx
        else if SnapUniqNullIdx = 0 then
          GetSpacePartition.FUniqNullIndex := 0;
        if GetSpacePartition.FUniqIdCounter <> SnapUniqCounter then
          GetSpacePartition.FUniqIdCounter := SnapUniqCounter;
      end;
      {$ENDIF}{$ENDIF}
      if not PreserveTerrain and Assigned(GetScene.CurrentBuffer) and GL_ARB_multitexture then
      begin
        try
          {$IFDEF XPROJECT_FPC_WIN}
          PrefetchPreloadActorsParallel(Self);
          {$ENDIF}
          Count := Resources.FMaterialLibraryInterfaceCollection.Count;
          for Index := 0 to Resources.FLODActorLibrary.Count - 1 do
          begin
            if Resources.FLODActorLibrary.GetLibItems(Index).FPreload then
              Resources.FLODActorLibrary.GetLibItems(Index).SetLODActorLoaded(True);
            if Resources.FLODActorLibrary.GetLibItems(Index).GetLODActorLoaded then Count := Count + 1;
          end;
          Loaded := 0;
          for Index := 0 to Resources.FLODActorLibrary.Count - 1 do
            if Resources.FLODActorLibrary.GetLibItems(Index).GetLODActorLoaded then
            begin
              TXLODActor(Resources.FLODActorLibrary.GetLibItems(Index).FActor).DoFullRenderPrepare(RCI);
              Loaded := Loaded + 1;
              if Count > 0 then
                PumpLoadingProgressUI(Self, 1, Round(Loaded / Count * 100));
            end;
          {$IFDEF XPROJECT_FPC_WIN}
          PrefetchRequestedAssetsParallel(Self);
          {$ENDIF}
          Resources.Decals.MaterialLibraryInterface.LoadRequestedTex;
          Resources.FPFXMaterialLibrary.LoadRequestedTex;
          for Index := 0 to Resources.FMaterialLibraryInterfaceCollection.Count - 1 do
          begin
            Loaded := Loaded + 1;
            Resources.FMaterialLibraryInterfaceCollection.GetItems(Index).FMaterialLibrary.LoadRequestedTex;
            if Count > 0 then
              PumpLoadingProgressUI(Self, 1, Round(Loaded / Count * 100));
          end;
          if GetEnvironment.GetLensFlareTextured then GetEnvironment.TexturedFlare.PrepareTextures;
          GetEnvironment.MoonFlare.PrepareTextures;
          PumpLoadingProgressUI(Self, 1, 100);
        finally
        end;
        PumpLoadingProgressUI(Self, 2, 100);
        Count := 0;
        for Index := Resources.FSoundLibraryCollection.Count - 1 downto 0 do
        begin
          Samples := Resources.FSoundLibraryCollection.GetItems(Index).FSoundLibrary.FSamples;
          for Last := Samples.Count - 1 downto 0 do
            if Samples.GetItems(Last).FRequested then Count := Count + 1;
        end;
        Loaded := 0;
        for Index := Resources.FSoundLibraryCollection.Count - 1 downto 0 do
        begin
          Samples := Resources.FSoundLibraryCollection.GetItems(Index).FSoundLibrary.FSamples;
          for Last := Samples.Count - 1 downto 0 do
          begin
            {$IFDEF CPUX86_64}{$IFDEF FPC}
            if KeepResident then
            begin
              if Samples.GetItems(Last).FRequested then
                Samples.GetItems(Last).SetLoaded(True);
            end
            else
            {$ENDIF}{$ENDIF}
              Samples.GetItems(Last).SetLoaded(Samples.GetItems(Last).FRequested);
            if Samples.GetItems(Last).FRequested then
            begin
              Loaded := Loaded + 1;
              if Count > 0 then
                PumpLoadingProgressUI(Self, 3, Round(Loaded / Count * 100));
            end;
          end;
        end;
        PumpLoadingProgressUI(Self, 3, 100);
      end;
      if Assigned(NewContext) then NewContext.Deactivate;
    end;
    if not Assigned(GetScene.CurrentBuffer) then RenderTree.FMiniMap.RenderToMiniMap
    else
    begin
      {$IFDEF FPC}{$IFNDEF LINUX}
      if (not RestoringReplaySnap) and (not gPortSettings.FastParserAndIO) then
      begin
      {$ENDIF}{$ENDIF}
        FViewer.Invalidate;
        ProcessMessages;
      {$IFDEF FPC}{$IFNDEF LINUX}
      end;
      {$ENDIF}{$ENDIF}
      Times.DeltaTime := XMath.Epsilon;
      Times.NewTime := Time;
      TXEnvironment(RenderTree.Environment).DoProgress(Times);
      RenderTree.FMiniMap.Changed := False;
      RenderTree.FMiniMap.DoProgress(Times);
      {$IFDEF FPC}{$IFNDEF LINUX}
      if not RestoringReplaySnap then
      begin
      {$ENDIF}{$ENDIF}
        FViewer.Invalidate;
        ProcessMessages;
      {$IFDEF FPC}{$IFNDEF LINUX}
      end;
      {$ENDIF}{$ENDIF}
      ProgressPaused := FRenderer.Tree.FProgressPaused;
      RenderTree.FProgressPaused := False;
      TOSWBaseSceneObject(RenderTree).DoProgress(Times);
      RenderTree.FProgressPaused := ProgressPaused;
      RenderTree.PHDR.ReallocationNeeded;
      NewContext := nil;
      if CurrentOSWContext = nil then NewContext := GetScene.CurrentBuffer.RenderingContext;
      if Assigned(NewContext) then NewContext.Activate;
      Resources.FLODActorLibrary.DestroyImposterHandles;
      if Assigned(NewContext) then NewContext.Deactivate;
    end;
    FRecordManager.EndInitialize;
    if FProjectMode = pmRun then GetGuiBaseControl.DoUpdateGUI;
    Result := True;
  end;
end;
{ @end $714940 }

{ @routine $715F14 TXProject_ResetProject }
procedure TXProject.ResetProject;
begin
  FileExistsCacheInvalidateAll;
  RenderTree.FGroupDataViewer.Clear;
  FGameManager.Reset;
  FEditManager.Reset;
  FPlayers.Clear;
  FMap.Reset;
  Resources.ResetResource;
  FCadencer.Unsubscribe(FPlayers);
  FProjectFileName := '';
  FResourceFileName := '';
  FProjectName := '';
  FMapScriptName := '';
  FMapScriptState := '';
  FLoadMapNeeded := False;
  FPendingMapFile := '';
  FRegenerateMapNeeded := False;
  FMapRequestFileName := '';
  FMapRequestZoneName := '';
  FMapRequestPresetName := '';
  FMapRequestWidth := 256;
  FMapRequestHeight := 256;
  FMapRequestCount := 5;
  FMapRequestSeed := Random(High(Integer));
  FMapRequestSeasonSetIndex := 0;
  FMapRequestSeasonIndex := 0;
  FMapRequestWaterIndex := 0;
  FMapRequestInfoFile := '';
  FMapRequestTriggerFile := '';
  FMapRequestSoundVolumesFile := '';
  FMapRequestAmbientSoundsFile := '';
  FMapRequestMachineFile := '';
  FMapRequestMachineState := '';
  FMapRequestGuiFile := '';
  FMapRequestGuiState := '';
  FMapRequestLightName := '';
  FMapRequestCastleType := '';
  FMapRequestBorder := True;
  FMapRequestPostState := '';
  FResetMapNeeded := False;
  FResetMapWidth := 256;
  FResetMapHeight := 256;
  FResetMapSurface := 0;
  FReloadProjectNeeded := False;
end;
{ @end $715F14 }

{ @routine $7160B8 TXProject_NewGameMap }
procedure TXProject.NewGameMap(Width, Height: Integer; Surface: Byte; Season: Integer);
var
  SavedMode: TXProjectMode;
  {$IFDEF FPC}{$IFNDEF LINUX}
  TopoFreq, TopoT0, TopoT1: Int64;
  {$ENDIF}{$ENDIF}
begin
  DisableProgressThreads;
  FileExistsCacheInvalidateAll;
  SavedMode := FProjectMode;
  if FProjectMode = pmRun then FGameManager.GetGuiBaseControl.DoDestroyGUI;
  FProjectMode := pmNone;
  Resources.FParticleFX.Clean;
  FRecordManager.BeginInitialize;
  FCurrentGameMapType := gmtOriginal;
  RenderTree.FGroupDataViewer.Clear;
  RenderTree.FHighlightRender.ClearMaterialInd;
  GetAIRegionManager.FRegions.Clear;
  FGameManager.Player := nil;
  FGameManager.Reset;
  FEditManager.Reset;
  FPlayers.Clear;
  GetSpacePartition.ClearUniqList;
  GetSpacePartition.ResetUniqCounter;
  GetSpacePartition.DeleteChildren;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if not ShouldKeepAssetsResidentWin64 then
  {$ENDIF}{$ENDIF}
    Races.RacesUnloadObjectCollection;
  if TXSeasonType(Season) <> FMap.FSeasonSet.DefaultIndex then
  begin
    FMap.FSeasonSet.SetDefaultIndex(TXSeasonType(Season));
    FMap.SetSeasonSet(FMap.FSeasonSet);
  end;
  {$IFDEF FPC}{$IFNDEF LINUX}
  TopoFreq := 0;
  TopoT0 := 0;
  TopoT1 := 0;
  Windows.QueryPerformanceFrequency(TopoFreq);
  Windows.QueryPerformanceCounter(TopoT0);
  {$ENDIF}{$ENDIF}
  FMap.NewMap(Width, Height, Surface);
  if FMap.FWorld.FTopology <> nil then FMap.FWorld.FTopology.BuildTopology;
  {$IFDEF FPC}{$IFNDEF LINUX}
  Windows.QueryPerformanceCounter(TopoT1);
  gLastNewGameMapTopoMs := QpcElapsedMs(TopoT0, TopoT1, TopoFreq);
  {$ENDIF}{$ENDIF}
  FMapScriptName := '';
  FMapScriptState := '';
  FLoadMapNeeded := False;
  FPendingMapFile := '';
  FRegenerateMapNeeded := False;
  FMapRequestFileName := '';
  FMapRequestZoneName := '';
  FMapRequestPresetName := '';
  FMapRequestWidth := 256;
  FMapRequestHeight := 256;
  FMapRequestCount := 5;
  FMapRequestSeed := Random(High(Integer));
  FMapRequestSeasonSetIndex := 0;
  FMapRequestSeasonIndex := 0;
  FMapRequestWaterIndex := 0;
  FMapRequestInfoFile := '';
  FMapRequestTriggerFile := '';
  FMapRequestSoundVolumesFile := '';
  FMapRequestAmbientSoundsFile := '';
  FMapRequestMachineFile := '';
  FMapRequestMachineState := '';
  FMapRequestGuiFile := '';
  FMapRequestGuiState := '';
  FMapRequestLightName := '';
  FMapRequestCastleType := '';
  FMapRequestBorder := True;
  FMapRequestPostState := '';
  FResetMapNeeded := False;
  FResetMapWidth := 256;
  FResetMapHeight := 256;
  FResetMapSurface := 0;
  TXWallConstructor(WallConstructor).Castles.Clear;
  FResourceFileName := '';
  FVersion := Format('OSWMap13.Map.Ver[%s]Build.Ver[%s]Core.Ver[%d]', [AnsiString('0.0'), cBuildVersion, 1]);
  MapGen.Initialize;
  SetProjectMode(SavedMode, False);
  FRecordManager.EndInitialize;
  if FProjectMode = pmRun then FGameManager.GetGuiBaseControl.DoUpdateGUI;
  UpdateProgressThreads;
end;
{ @end $7160B8 }

{ @routine $716420 TXProject_PixelRayToWorld }
function TXProject.PixelRayToWorld(X, Y: Integer): TAffineVector;
var
  World, Intersection: TVector;
begin
  if (FViewer = nil) or (FViewer.GetBuffer = nil) then
  begin
    SetVector(Result, 0, 0, 0);
    Exit;
  end;
  World := FViewer.GetBuffer.ScreenToWorld(VectorMake(X, FViewer.GetBuffer.Height - Y, 0, 0));
  World[2] := -World[2];
  Intersection := FViewer.GetBuffer.CameraPosition;
  Intersection[2] := -Intersection[2];
  GetTerrain.RayCastIntersect(World, VectorNormalize(VectorSubtract(World, Intersection)), @Intersection, nil);
  Result[0] := Intersection[0];
  Result[1] := Intersection[1];
  Result[2] := Intersection[2];
end;
{ @end $716420 }

{ @routine $716634 TXProject_RayTrace }
function TXProject.RayTrace(List: TPersistentObjectList; const Start, Finish: TAffineVector;
  var HitObject: TObject; var Hit: TAffineVector): Boolean;
var
  RayDirection, RayOrigin, RayPoint, TerrainPoint: TVector;
  Found: Boolean;
  I: Integer;

  // @nested $7164F4 DoChildsRayCast
  procedure DoChildsRayCast(Root, Parent: TXGameObject); // @addr $7164F4
  var
    Index: Integer;
  begin
    if Parent <> nil then
      for Index := 1 to Parent.GetCount - 1 do
        if TXGameObject(Parent.Get(Index)).GetRayCastIntersectEnabled then
        begin
          if TXGameObject(Parent.Get(Index)).OctreeRayCastIntersect(RayOrigin, RayDirection, @RayPoint, nil) then
          begin
            if not Found then
            begin
              Found := True;
              Hit := AffineVectorMake(RayPoint);
              HitObject := Root;
            end
            else if VectorDistance(AffineVectorMake(RayOrigin), Hit) > VectorDistance(RayOrigin, RayPoint) then
            begin
              Hit := AffineVectorMake(RayPoint);
              HitObject := Root;
            end;
          end;
          DoChildsRayCast(Root, TXGameObject(Parent.Get(Index)));
        end;
  end;

begin
  RayOrigin := VectorMake(Start, 1);
  RayDirection := VectorMake(VectorNormalize(VectorSubtract(Finish, Start)), 0);
  if List = nil then List := FRayCastObjects;
  List.SetCount(0);
  GetSpacePartition.GetPickedObjectsInRayChilds(List, Start, Finish);
  HitObject := nil;
  Found := False;
  for I := 0 to List.Count - 1 do
    if TObject(List.Get(I)) is TXGameObject then
      if TXGameObject(List.Get(I)).GetRayCastIntersectEnabled then
      begin
        if TXGameObject(List.Get(I)).OctreeRayCastIntersect(RayOrigin, RayDirection, @RayPoint, nil) then
        begin
          if not Found then
          begin
            Found := True;
            Hit := AffineVectorMake(RayPoint);
            HitObject := TObject(List.Get(I));
          end
          else if VectorDistance(AffineVectorMake(RayOrigin), Hit) > VectorDistance(RayOrigin, RayPoint) then
          begin
            Hit := AffineVectorMake(RayPoint);
            HitObject := TObject(List.Get(I));
          end;
        end;
        DoChildsRayCast(TXGameObject(List.Get(I)), TXGameObject(List.Get(I)));
      end;

  if HitObject <> nil then
    if Found then
      if GetTerrain.RayCastIntersect(RayOrigin, RayDirection, @TerrainPoint, nil) then
      begin
        RayPoint := VectorMake(Hit, 0);
        if VectorDistance(RayOrigin, TerrainPoint) < VectorDistance(RayOrigin, RayPoint) then
        begin
          Hit := AffineVectorMake(TerrainPoint);
          HitObject := nil;
          Found := False;
        end;
      end;
  Result := Found;
end;
{ @end $716634 }

{ @routine $716858 TXProject_UpdateMouseRay }
procedure TXProject.UpdateMouseRay(X, Y: Integer);
var
  HalfWidth, HalfHeight: Integer;
  Cursor: TPoint;
begin
  if FProjectMode <> pmNone then
  begin
    FMouseTerrainPosition := PixelRayToWorld(X, Y);
    SwapF(FMouseTerrainPosition[1], FMouseTerrainPosition[2]);
    if FInvokeMouseMove then
      FMouseMoved := True
    else
      FMouseMoved := (X <> FMouseX) or (Y <> FMouseY);
    FMouseX := X;
    FMouseY := Y;
    HalfWidth := (GetTerrain.Width + OSWGeometry.Round(TXTerrainBorders(GetTerrain.Borders).BorderSize * 2)) div 2;
    HalfHeight := (GetTerrain.Height + OSWGeometry.Round(TXTerrainBorders(GetTerrain.Borders).BorderSize * 2)) div 2;
    SetVector(FMousePlane, FViewer.WorldPos(X, Y));
    FMousePlane[0] := Math.Max(Math.Min(FMousePlane[0], HalfWidth), -HalfWidth);
    FMousePlane[2] := Math.Max(Math.Min(FMousePlane[2], HalfHeight), -HalfHeight);
    OSWGetCursorPos(Cursor);
    FMouseScreenDeltaX := FScreenCursor.X - Cursor.X;
    FMouseScreenDeltaY := Cursor.Y - FScreenCursor.Y;
  end;
end;
{ @end $716858 }

{ @routine $716A2C TXProject_MouseMove }
procedure TXProject.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  try
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then Exit;
    if HandleNativeSettingsMouseMove(X, Y) or GetReplayLiveOverlay.HandleMouseMove(X, Y) then
    begin
      FMouseX := X;
      FMouseY := Y;
      if not GetIsMouseNavigationMode then
        TXCursorLayer(GetCursorLayer).MouseMove(X, Y);
      Exit;
    end;
    {$ENDIF}{$ENDIF}
    FMouseShift := Shift;
    FPreviousMouseX := FMouseX;
    FPreviousMouseY := FMouseY;
    UpdateMouseRay(X, Y);
    FInvokeMouseMove := False;
    if FProjectMode = pmEdit then
      FEditManager.MouseMove(Sender, Shift, X, Y)
    else if FProjectMode = pmRun then
      FGameManager.MouseMove(Sender, Shift, X, Y);
    SetVector(FPreviousMousePlane, FMousePlane);
    if not GetIsMouseNavigationMode then
      TXCursorLayer(GetCursorLayer).MouseMove(X, Y);
  except
    on E: Exception do
    begin
      eLog('OnException: MouseMove: %s: %s', [E.ClassName, E.Message]);
      UnlockUpdating;
    end;
  end;
end;
{ @end $716A2C }

{ @routine $716B80 TXProject_MouseDown }
procedure TXProject.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
{$IFDEF FPC}{$IFNDEF LINUX}
var
  OverlayBtn: Integer;
{$ENDIF}{$ENDIF}
begin
  try
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then Exit;
    case Button of
      mbRight: OverlayBtn := OVERLAY_MOUSE_RIGHT;
      mbMiddle: OverlayBtn := OVERLAY_MOUSE_MIDDLE;
    else
      OverlayBtn := OVERLAY_MOUSE_LEFT;
    end;
    if HandleNativeSettingsMouseDown(X, Y, OverlayBtn) or
       GetReplayLiveOverlay.HandleMouseDown(X, Y, OverlayBtn) then
      Exit;
    {$ENDIF}{$ENDIF}
    OSWGetCursorPos(FScreenCursor);
    FMouseShift := Shift;
    FMouseDownPosition := Classes.Point(X, Y);
    UpdateMouseRay(X, Y);
    if FProjectMode = pmEdit then
      FEditManager.MouseDown(Sender, Button, Shift, X, Y)
    else if FProjectMode = pmRun then
      FGameManager.MouseDown(Sender, Button, Shift, X, Y);
    FMouseDownPending := True;
    FMouseUpPending := False;
    SetVector(FPreviousMousePlane, FMousePlane);
    TXCursorLayer(GetCursorLayer).MouseMove(X, Y);
  except
    on E: Exception do
    begin
      eLog('OnException: MouseDown: %s: %s', [E.ClassName, E.Message]);
      UnlockUpdating;
    end;
  end;
end;
{ @end $716B80 }

{ @routine $716CE0 TXProject_MouseUp }
procedure TXProject.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
{$IFDEF FPC}{$IFNDEF LINUX}
var
  OverlayBtn: Integer;
{$ENDIF}{$ENDIF}
begin
  try
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then Exit;
    case Button of
      mbRight: OverlayBtn := OVERLAY_MOUSE_RIGHT;
      mbMiddle: OverlayBtn := OVERLAY_MOUSE_MIDDLE;
    else
      OverlayBtn := OVERLAY_MOUSE_LEFT;
    end;
    if HandleNativeSettingsMouseUp(X, Y, OverlayBtn) or
       GetReplayLiveOverlay.HandleMouseUp(X, Y, OverlayBtn) then
      Exit;
    {$ENDIF}{$ENDIF}
    FMouseShift := Shift;
    FMouseUpPosition := Classes.Point(X, Y);
    UpdateMouseRay(X, Y);
    if FProjectMode = pmEdit then
      FEditManager.MouseUp(Sender, Button, Shift, X, Y)
    else if FProjectMode = pmRun then
      FGameManager.MouseUp(Sender, Button, Shift, X, Y);
    FMouseUpPending := True;
    SetVector(FPreviousMousePlane, FMousePlane);
    TXCursorLayer(GetCursorLayer).MouseMove(X, Y);
  except
    on E: Exception do
    begin
      eLog('OnException: MouseUp: %s: %s', [E.ClassName, E.Message]);
      UnlockUpdating;
    end;
  end;
end;
{ @end $716CE0 }

{ @routine $716E2C TXProject_MouseWheelUp }
procedure TXProject.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  try
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
    begin
      Handled := True;
      Exit;
    end;
    if IsNativeSettingsVisible and HandleNativeSettingsMouseWheel(120) then
    begin
      Handled := True;
      Exit;
    end;
    {$ENDIF}{$ENDIF}
    UpdateMouseRay(FMouseX, FMouseY);
    if FProjectMode = pmEdit then
      FEditManager.MouseWheelUp(Sender, Shift, MousePos, Handled)
    else if FProjectMode = pmRun then
      FGameManager.MouseWheelUp(Sender, Shift, MousePos, Handled);
    SetVector(FPreviousMousePlane, FMousePlane);
    TXCursorLayer(GetCursorLayer).MouseMove(FMouseX, FMouseY);
  except
    on E: Exception do
    begin
      eLog('OnException: MouseWheelUp: %s: %s', [E.ClassName, E.Message]);
      UnlockUpdating;
    end;
  end;
end;
{ @end $716E2C }

{ @routine $716F68 TXProject_MouseWheelDown }
procedure TXProject.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  try
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
    begin
      Handled := True;
      Exit;
    end;
    if IsNativeSettingsVisible and HandleNativeSettingsMouseWheel(-120) then
    begin
      Handled := True;
      Exit;
    end;
    {$ENDIF}{$ENDIF}
    UpdateMouseRay(FMouseX, FMouseY);
    if FProjectMode = pmEdit then
      FEditManager.MouseWheelDown(Sender, Shift, MousePos, Handled)
    else if FProjectMode = pmRun then
      FGameManager.MouseWheelDown(Sender, Shift, MousePos, Handled);
    SetVector(FPreviousMousePlane, FMousePlane);
    TXCursorLayer(GetCursorLayer).MouseMove(FMouseX, FMouseY);
  except
    on E: Exception do
    begin
      eLog('OnException: MouseWheelDown: %s: %s', [E.ClassName, E.Message]);
      UnlockUpdating;
    end;
  end;
end;
{ @end $716F68 }

{ @routine $7170A4 TXProject_MouseWheel }
procedure TXProject.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  try
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
    begin
      Handled := True;
      Exit;
    end;
    if IsNativeSettingsVisible and HandleNativeSettingsMouseWheel(WheelDelta) then
    begin
      Handled := True;
      Exit;
    end;
    {$ENDIF}{$ENDIF}
    UpdateMouseRay(FMouseX, FMouseY);
    if FProjectMode = pmEdit then
      FEditManager.MouseWheel(Sender, Shift, WheelDelta, MousePos, Handled)
    else if FProjectMode = pmRun then
      FGameManager.MouseWheel(Sender, Shift, WheelDelta, MousePos, Handled);
    SetVector(FPreviousMousePlane, FMousePlane);
    TXCursorLayer(GetCursorLayer).MouseMove(FMouseX, FMouseY);
  except
    on E: Exception do
    begin
      eLog('OnException: MouseWheel: %s: %s', [E.ClassName, E.Message]);
      UnlockUpdating;
    end;
  end;
end;
{ @end $7170A4 }

{ @routine $7171E4 TXProject_KeyDown }
procedure TXProject.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
{$IFDEF FPC}{$IFNDEF LINUX}
var
  Overlay: TReplayLiveOverlay;
  HasCtrl, HasShift: Boolean;
  GuiCtrl: TXBaseControl;
  IsBindingHotkey, IsEditFocused: Boolean;
{$ENDIF}{$ENDIF}
begin
  try
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
    begin
      Key := 0;
      Exit;
    end;
    Overlay := GetReplayLiveOverlay;
    HasCtrl := ssCtrl in Shift;
    HasShift := ssShift in Shift;
    GuiCtrl := nil;
    if (FProjectMode = pmRun) and (FGameManager <> nil) then
      GuiCtrl := FGameManager.GetGuiBaseControl;
    IsBindingHotkey := (GuiCtrl <> nil) and SameText(GuiCtrl.FStateOnKeyDown, 'HotkeySettings');
    IsEditFocused := (GetFocusedControl <> nil) and
      (ceKeyboard in GetFocusedControl.FInputOptions);
    if HandleNativeSettingsKeyDown(Key) then
    begin
      Key := 0;
      Exit;
    end;
    if (Key = OVERLAY_VK_ESCAPE) and Overlay.HandleKeyDown(Key, HasCtrl, HasShift) then
    begin
      Key := 0;
      Exit;
    end;
    if (not IsBindingHotkey) and (Key = OVERLAY_VK_F11) then
    begin
      if HasCtrl then
        DiagFlushLog;
      if Overlay.HandleKeyDown(Key, HasCtrl, HasShift) then
      begin
        if not HasCtrl then
          SavePortSettings;
        Key := 0;
        Exit;
      end
      else if (not HasCtrl) and BuiltinModIsEnabled(bmFpsHud) and (GetPortSettings <> nil) then
      begin
        GetPortSettings^.ShowFrameTimeBreakdown := not GetPortSettings^.ShowFrameTimeBreakdown;
        SavePortSettings;
        Key := 0;
        Exit;
      end;
    end
    else if (not IsBindingHotkey) and (Key = OVERLAY_VK_F9) then
    begin
      if Overlay.HandleKeyDown(Key, HasCtrl, HasShift) then
      begin
        Key := 0;
        Exit;
      end;
    end
    else if (not IsBindingHotkey) and (not IsEditFocused) and
            BuiltinModIsEnabled(bmReplayScrubber) and (FRecordManager <> nil) and FRecordManager.IsReplayActive then
    begin
      if Key = $DB then { '[' speed down }
      begin
        FRecordManager.StepReplaySpeedDown;
        Overlay.ShowToast(Format('SPEED %.2fx', [FRecordManager.FReplaySpeed]), 1.5);
        Key := 0;
        Exit;
      end
      else if Key = $DD then { ']' speed up }
      begin
        FRecordManager.StepReplaySpeedUp;
        Overlay.ShowToast(Format('SPEED %.2fx', [FRecordManager.FReplaySpeed]), 1.5);
        Key := 0;
        Exit;
      end
      else if HasCtrl and (Key = OVERLAY_VK_LEFT) then
      begin
        if HasShift then
          FRecordManager.RequestReplaySeek(FRecordManager.GetReplayCurrentTime - 60.0)
        else
          FRecordManager.RequestReplaySeek(FRecordManager.GetReplayCurrentTime - 10.0);
        Key := 0;
        Exit;
      end
      else if HasCtrl and (Key = OVERLAY_VK_RIGHT) then
      begin
        if HasShift then
          FRecordManager.RequestReplaySeek(FRecordManager.GetReplayCurrentTime + 60.0)
        else
          FRecordManager.RequestReplaySeek(FRecordManager.GetReplayCurrentTime + 10.0);
        Key := 0;
        Exit;
      end
      else if HasCtrl and (Key = OVERLAY_VK_HOME) then
      begin
        FRecordManager.RequestReplaySeek(0.0);
        Key := 0;
        Exit;
      end
      else if Key = OVERLAY_VK_SPACE then
      begin
        FRecordManager.ToggleReplayPause;
        if FRecordManager.FReplayPaused then
          Overlay.ShowToast('REPLAY PAUSED', 1.5)
        else
          Overlay.ShowToast('REPLAY RESUMED', 1.5);
        Key := 0;
        Exit;
      end
      else if (Key = OVERLAY_VK_ADD) or (Key = OVERLAY_VK_OEM_PLUS) or
              (Key = OVERLAY_VK_SUBTRACT) or (Key = OVERLAY_VK_OEM_MINUS) then
      begin
        if Overlay.HandleKeyDown(Key, HasCtrl, HasShift) then
        begin
          Key := 0;
          Exit;
        end;
      end;
    end;
    {$ENDIF}{$ENDIF}
    if FProjectMode = pmEdit then
      FEditManager.KeyDown(Sender, Key, Shift)
    else if FProjectMode = pmRun then
      FGameManager.KeyDown(Sender, Key, Shift);
  except
    on E: Exception do
    begin
      eLog('OnException: KeyDown: %s: %s', [E.ClassName, E.Message]);
      UnlockUpdating;
    end;
  end;
end;
{ @end $7171E4 }

{ @routine $7172B0 TXProject_KeyUp }
procedure TXProject.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  try
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then
    begin
      Key := 0;
      Exit;
    end;
    {$ENDIF}{$ENDIF}
    if FProjectMode = pmEdit then
      FEditManager.KeyUp(Sender, Key, Shift)
    else if FProjectMode = pmRun then
      FGameManager.KeyUp(Sender, Key, Shift);
  except
    on E: Exception do
    begin
      eLog('OnException: KeyUp: %s: %s', [E.ClassName, E.Message]);
      UnlockUpdating;
    end;
  end;
end;
{ @end $7172B0 }

{ @routine $717378 TXProject_KeyPress }
procedure TXProject.KeyPress(Sender: TObject; var Key: Char);
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then
  begin
    Key := #0;
    Exit;
  end;
  {$ENDIF}{$ENDIF}
  vLastKeyPress := Key;
end;
{ @end $717378 }

{ @routine $717384 TXProject_Resize }
procedure TXProject.Resize(Sender: TObject);
begin
  try
    {$IFDEF FPC}{$IFNDEF LINUX}
    if IsLiveModReloadInProgress then Exit;
    {$ENDIF}{$ENDIF}
    if (FProjectMode = pmRun) and Assigned(FGameManager) and (FGameManager.GetGuiBaseControl <> nil) then
    begin
      FGameManager.GetGuiBaseControl.DoResizeGUI;
      if Assigned(FGameManager.GetGuiBaseControl.FMiniMap) then
        FGameManager.GetGuiBaseControl.FMiniMap.Changed := False;
    end;
    if Assigned(FRenderer) then FRenderer.Tree.DoResize;
    DoClipCursor(FClipCursor);
  except
    on E: Exception do
    begin
      eLog('OnException: Resize: %s: %s', [E.ClassName, E.Message]);
      UnlockUpdating;
    end;
  end;
end;
{ @end $717384 }

{ @routine $71749C TXProject_UnlockUpdating }
procedure TXProject.UnlockUpdating;
begin
  if Assigned(FRenderer) and Assigned(FRenderer.Scene) then
    FRenderer.Scene.UnlockUpdating;
end;
{ @end $71749C }

{$IFDEF LINUX}
procedure TXProject.RenderToFile(const FileName: AnsiString);
begin
  if Assigned(FViewer) and Assigned(FViewer.GetBuffer) then
    FViewer.GetBuffer.RenderToFile(FileName, 0);
end;
{$ENDIF}

{ @routine $7174B4 TXProject_GetCursorLayer }
function TXProject.GetCursorLayer: TXCursorLayer;
begin
  Result := FRenderer.Tree.FCursorLayer;
end;
{ @end $7174B4 }

{ @routine $7174C4 TXProject_DoFileStreamPositionChange }
procedure TXProject.DoFileStreamPositionChange(Sender: TObject);
var
  Pct: Integer;
begin
  {$IFDEF XPROJECT_FPC_WIN}
  if gPortSettings.FastParserAndIO then
  begin
    if (gProgressStreamEventCounter and 63) <> 0 then
    begin
      Inc(gProgressStreamEventCounter);
      Exit;
    end;
    Inc(gProgressStreamEventCounter);
  end;
  {$ENDIF}
  Pct := TOSWProgressStream(Sender).GetPositionPercent;
  if Pct > RenderTree.FProgressBar.FPercent then
    PumpLoadingProgressUI(Self, 0, Pct);
end;
{ @end $7174C4 }

{ @routine $717534 TXProject_DoMapGenProgressBarPositionChange }
procedure TXProject.DoMapGenProgressBarPositionChange(Sender: TObject);
var
  Pct: Integer;
begin
  Pct := TXMapGenerator(Sender).ProgressPercent;
  if Pct > RenderTree.FProgressBar.FPercent then
    PumpLoadingProgressUI(Self, 0, Pct);
end;
{ @end $717534 }

{ @routine $717594 TXProject_GetIsMouseNavigationMode }
function TXProject.GetIsMouseNavigationMode: Boolean;
begin
  if FProjectMode = pmRun then
    Result := FGameManager.GetIsMouseNavigationMode
  else if FProjectMode = pmEdit then
    Result := FEditManager.GetIsMouseNavigationMode
  else
    Result := False;
end;
{ @end $717594 }

{ @routine $7175B8 TXProject_GetIsEditMode }
function TXProject.GetIsEditMode: Boolean;
begin
  Result := FProjectMode = pmEdit;
end;
{ @end $7175B8 }

{ @routine $7175C0 TXProject_GetProgressPauseMode }
function TXProject.GetProgressPauseMode: Boolean;
begin
  Result := FRenderer.Tree.FProgressPaused;
end;
{ @end $7175C0 }

{ @routine $7175D0 TXProject_SetProgressPauseMode }
procedure TXProject.SetProgressPauseMode(value: Boolean);
begin
  RenderTree.FProgressPaused := value;
  FCadencer.FProgressPaused := value;
end;
{ @end $7175D0 }

{ @routine $7175F0 TXProject_TerrainRayCast }
procedure TXProject.TerrainRayCast(const X, Z: Single; var Height: Single);
begin
  Height := GetTerrain.RayCastIntersect(X, -Z);
end;
{ @end $7175F0 }

{ @routine $717620 TXProject_RayCastMouseRay }
procedure TXProject.RayCastMouseRay(var Point: TVector);
var
  Distance: Single;
  PlanePoint: TAffineVector;
  RayStart, RayDirection, GroundDirection: TVector;
begin
  with Camera do
  begin
    PlanePoint := PixelRayToWorld(FMouseX, FMouseY);
    RayStart := GetAbsolutePosition;
    RayStart[2] := -RayStart[2];
    RayDirection := VectorSubtract(VectorMake(PlanePoint, 0), RayStart);
    NormalizeVector(RayDirection);
    if not DMScript.FProject.GetTerrain.RayCastIntersect(RayStart, RayDirection, @Point, nil) then
    begin
      Point[2] := -Point[2];
      GroundDirection := VectorSubtract(Point, GetAbsolutePosition);
      GroundDirection[1] := 0;
      NormalizeVector(GroundDirection);
      Distance := VectorDistance2D(AffineVectorMake(GetAbsolutePosition), AffineVectorMake(Point));
      Distance := Distance / VectorDotProduct(RayDirection, GroundDirection);
      Point := VectorAdd(GetAbsolutePosition, VectorScale(RayDirection, Distance));
    end
    else Point[2] := -Point[2];
  end;
end;
{ @end $717620 }

{ @routine $71777C TXProject_DoOnActivate }
procedure TXProject.DoOnActivate;
begin
  if not FCadencer.Enabled then
  begin
    if FSoundManager.GetActiveManager <> nil then
    begin
      FSoundManager.GetActiveManager.SetPlayingMode(svgMusic, spmPause, FMusicPaused);
      FSoundManager.GetActiveManager.SetPlayingMode(svgAmbient, spmPause, FAmbientPaused);
      FSoundManager.GetActiveManager.SetPlayingMode(svgSFX, spmPause, FSFXPaused);
      FSoundManager.GetActiveManager.SetPlayingMode(svgVoice, spmPause, FVoicePaused);
      FSoundManager.GetActiveManager.SetPlayingMode(svgInterface, spmPause, FInterfacePaused);
    end;
    FCadencer.SetEnabled(True);
    DoClipCursor(FClipCursor);
  end;
end;
{ @end $71777C }

{ @routine $717840 TXProject_DoOnDeactivate }
procedure TXProject.DoOnDeactivate;
begin
  if FCadencer.Enabled then
  begin
    if FSoundManager.GetActiveManager <> nil then
    begin
      FMusicPaused := FSoundManager.GetActiveManager.GetPlayingMode(svgMusic, spmPause);
      FAmbientPaused := FSoundManager.GetActiveManager.GetPlayingMode(svgAmbient, spmPause);
      FSFXPaused := FSoundManager.GetActiveManager.GetPlayingMode(svgSFX, spmPause);
      FVoicePaused := FSoundManager.GetActiveManager.GetPlayingMode(svgVoice, spmPause);
      FInterfacePaused := FSoundManager.GetActiveManager.GetPlayingMode(svgInterface, spmPause);
      FSoundManager.GetActiveManager.SetPlayingMode(svgMusic, spmPause, True);
      FSoundManager.GetActiveManager.SetPlayingMode(svgAmbient, spmPause, True);
      FSoundManager.GetActiveManager.SetPlayingMode(svgSFX, spmPause, True);
      FSoundManager.GetActiveManager.SetPlayingMode(svgVoice, spmPause, True);
      FSoundManager.GetActiveManager.SetPlayingMode(svgInterface, spmPause, True);
    end;
    FCadencer.SetEnabled(False);
    DoClipCursor(False);
  end;
end;
{ @end $717840 }

{ @routine $717968 TXProject_SetAntiAliasing }
procedure TXProject.SetAntiAliasing(Value: TOSWAntiAliasing);
begin
  if RenderTree.FHDRType = htNone then
    FViewer.SetAntiAliasing(Value)
  else
    FViewer.SetDirectAntiAliasing(Value);
end;
{ @end $717968 }

{ @routine $717998 TXProject_GetAntiAliasing }
function TXProject.GetAntiAliasing: TOSWAntiAliasing;
begin
  Result := FViewer.GetAntiAliasing;
end;
{ @end $717998 }

{ @routine $7179A4 TXProject_DoClipCursor }
procedure TXProject.DoClipCursor(Value: Boolean);
begin
  if Value and (FViewer <> nil) and (FViewer.GetForm <> nil) then
  begin
    FClipRect := FViewer.GetForm.ClientRect;
    FClipRect.TopLeft := FViewer.GetForm.ClientToScreen(FClipRect.TopLeft);
    FClipRect.BottomRight := FViewer.GetForm.ClientToScreen(FClipRect.BottomRight);
    {$IFNDEF LINUX}Windows.ClipCursor(@FClipRect);{$ENDIF}
  end
  {$IFNDEF LINUX}
  else
    Windows.ClipCursor(nil)
  {$ENDIF};
end;
{ @end $7179A4 }

{ @routine $717A64 TXProject_SetClipCursor }
procedure TXProject.SetClipCursor(const val: Boolean);
begin
  FClipCursor := val;
  DoClipCursor(FClipCursor);
end;
{ @end $717A64 }

{ @routine $717A74 TXProject_SetProgressPlayersThread }
procedure TXProject.SetProgressPlayersThread(const Value: Boolean);
begin
  if Assigned(FPlayers) then
    FPlayers.SetProgressPlayersThread(Value);
end;
{ @end $717A74 }

{ @routine $717A84 TXProject_SetProgressControlThread }
procedure TXProject.SetProgressControlThread(const Value: Boolean);
begin
  if Assigned(FRenderer) and Assigned(FRenderer.Tree) and Assigned(FRenderer.Tree.FGui) then
    FRenderer.Tree.FGui.SetProgressControlThread(Value);
end;
{ @end $717A84 }

{ @routine $717AB0 TXProject_SetUseMultithreadedMode }
procedure TXProject.SetUseMultithreadedMode(const val: Boolean);
begin
  FUseMultithreadedMode := val;
  UpdateProgressThreads;
end;
{ @end $717AB0 }

{ @routine $717ABC TXProject_SetUseProgressPlayersThread }
procedure TXProject.SetUseProgressPlayersThread(const val: Boolean);
begin
  FUseProgressPlayersThread := val;
  SetProgressPlayersThread(FUseMultithreadedMode and FUseProgressPlayersThread and (FProjectMode <> pmNone));
end;
{ @end $717ABC }

{ @routine $717AE8 TXProject_SetUseProgressControlThread }
procedure TXProject.SetUseProgressControlThread(const val: Boolean);
begin
  FUseProgressControlThread := val;
  SetProgressControlThread(FUseMultithreadedMode and FUseProgressControlThread and (FProjectMode = pmRun));
end;
{ @end $717AE8 }

{ @routine $717B14 TXProject_DisableProgressThreads }
procedure TXProject.DisableProgressThreads;
begin
  SetProgressPlayersThread(False);
  SetProgressControlThread(False);
end;
{ @end $717B14 }

{ @routine $717B2C TXProject_UpdateProgressThreads }
procedure TXProject.UpdateProgressThreads;
begin
  SetProgressPlayersThread(FUseMultithreadedMode and FUseProgressPlayersThread and (FProjectMode <> pmNone));
  SetProgressControlThread(FUseMultithreadedMode and FUseProgressControlThread and (FProjectMode = pmRun));
end;
{ @end $717B2C }

{ @routine $717B7C TXProject_WaitForPathDataThread }
procedure TXProject.WaitForPathDataThread;
begin
  if FMap.FWorld.PathDataThreadCount > 0 then
    FMap.FWorld.PathDataThreadClean;
end;
{ @end $717B7C }

{$IFDEF FPC}{$IFNDEF LINUX}
{ Leaving (borderless) fullscreen keeps the form at full screen size, so the
  newly added caption and frame stuck out past the screen edges. Give it a sane
  restored size centered in the monitor work area and maximize it, matching the
  windowed-mode startup state. }
procedure FitWindowedFormToWorkArea(Form: TForm);
var
  Info: TDisplayMonitorInfo;
  Work: TRect;
  W, H: Integer;
begin
  if (Form = nil) or not Form.HandleAllocated then Exit;
  if GetMonitorInfoForWindow(Form.Handle, Info) and
     (Info.WorkArea.Right > Info.WorkArea.Left) and (Info.WorkArea.Bottom > Info.WorkArea.Top) then
    Work := Info.WorkArea
  else if not SystemParametersInfo(SPI_GETWORKAREA, 0, @Work, 0) then
    Work := Rect(0, 0, GetSystemMetrics(SM_CXSCREEN), GetSystemMetrics(SM_CYSCREEN));
  W := Work.Right - Work.Left;
  H := Work.Bottom - Work.Top;
  if W > 1280 then W := 1280;
  if H > 768 then H := 768;
  ShowWindow(Form.Handle, SW_RESTORE);
  Form.SetBounds(Work.Left + ((Work.Right - Work.Left) - W) div 2,
    Work.Top + ((Work.Bottom - Work.Top) - H) div 2, W, H);
  ShowWindow(Form.Handle, SW_MAXIMIZE);
end;
{$ENDIF}{$ENDIF}

{ @routine $717B9C TXProject_SwitchToDisplayMode }
procedure TXProject.SwitchToDisplayMode(Mode: TXDisplayMode);
{$IFNDEF EDITOR}
var
  RestoreBounds: Boolean;
  Resize: TNotifyEvent;
{$ENDIF}
begin
  if (FViewer <> nil) and (FViewer.GetForm <> nil) then
  begin
    if (Mode <> dmUndef) and (Mode <> Resources.FDisplayMode) then
    begin
      {$IFNDEF EDITOR}
      Resize := TForm(FViewer.GetForm).OnResize;
      TForm(FViewer.GetForm).OnResize := nil;
      FViewer.SetHandle(0);
      if (Resources.FDisplayMode = dmFullScreen) and FViewer.FFullScreenViewer.FDisplayModeChanged then
        RestoreBounds := True
      else
        RestoreBounds := False;
      if Mode = dmWindow then
      begin
        TForm(FViewer.GetForm).BorderStyle := bsSizeable;
        TForm(FViewer.GetForm).BorderIcons := [biSystemMenu, biMinimize, biMaximize];
        {$IFDEF LINUX}TForm(FViewer.GetForm).WindowState := wsMaximized;{$ENDIF}
        FViewer.SetViewerMode(vmWindow);
        {$IFDEF FPC}{$IFNDEF LINUX}
        FitWindowedFormToWorkArea(TForm(FViewer.GetForm));
        {$ENDIF}{$ENDIF}
      end
      else {$IFNDEF LINUX}if Mode = dmWindowFullScreen then{$ENDIF}
      begin
        TForm(FViewer.GetForm).BorderStyle := bsNone;
        TForm(FViewer.GetForm).BorderIcons := [];
        {$IFDEF LINUX}TForm(FViewer.GetForm).WindowState := wsFullScreen;{$ENDIF}
        FViewer.SetViewerMode(vmWindow);
        if RestoreBounds then FViewer.GetForm.SetBounds(0, 0, Screen.Width, Screen.Height);
      end
      {$IFNDEF LINUX}
      else if Mode = dmFullScreen then
      begin
        TForm(FViewer.GetForm).BorderStyle := bsNone;
        TForm(FViewer.GetForm).BorderIcons := [];
        FViewer.FFullScreenViewer.SetForm(TForm(FViewer.GetForm));
        FViewer.SetViewerMode(vmFullScreen);
      end
      {$ENDIF};
      FViewer.SetHandle(FViewer.GetForm.Handle);
      TForm(FViewer.GetForm).OnResize := Resize;
      if Assigned(Resize) then
        Resize(FViewer.GetForm);
      if FRenderer <> nil then FRenderer.Tree.PHDR.ReallocationNeeded;
      {$ENDIF}
    end;
    Resources.FDisplayMode := Mode;
  end;
end;
{ @end $717B9C }

{ @routine $717D8C TXProject_ShowPerformance }
procedure TXProject.ShowPerformance(atotal, arender, aprogress, alansend, alanrecv: Boolean);
begin
  if (FRenderer <> nil) and (FRenderer.Tree <> nil) then
  begin
    with FRenderer.Tree do
    begin
      if atotal <> PerfView.FVisible then
      begin
        if atotal and (Resources.FFontCollection.Count > 0) then
          PerfView.SetBitmapFont(Resources.FFontCollection.GetFontItem(0).Font);
        PerfView.SetVisible(atotal);
      end;
      if arender <> PerfViewRender.FVisible then
      begin
        if arender and (Resources.FFontCollection.Count > 0) then
          PerfViewRender.SetBitmapFont(Resources.FFontCollection.GetFontItem(0).Font);
        PerfViewRender.SetVisible(arender);
      end;
      if aprogress <> PerfViewProgress.FVisible then
      begin
        if aprogress and (Resources.FFontCollection.Count > 0) then
          PerfViewProgress.SetBitmapFont(Resources.FFontCollection.GetFontItem(0).Font);
        PerfViewProgress.SetVisible(aprogress);
      end;
      if (alansend or alanrecv) and (FRecordManager.FMode <> lmNone) then
        CreatePerfViewLan;
      if PerfViewLanSend <> nil then
      begin
        if alansend and (Resources.FFontCollection.Count > 0) then
          PerfViewLanSend.SetBitmapFont(Resources.FFontCollection.GetFontItem(0).Font);
        PerfViewLanSend.SetVisible(alansend and (FRecordManager.FMode <> lmNone));
      end;
      if PerfViewLanRecv <> nil then
      begin
        if alanrecv and (Resources.FFontCollection.Count > 0) then
          PerfViewLanRecv.SetBitmapFont(Resources.FFontCollection.GetFontItem(0).Font);
        PerfViewLanRecv.SetVisible(alanrecv and (FRecordManager.FMode <> lmNone));
      end;
    end;
  end;
end;
{ @end $717D8C }

{ @routine $717F94 TXProject_CalcPerformanceLAN }
procedure TXProject.CalcPerformanceLAN;
begin
  if Assigned(FRenderer) and Assigned(FRenderer.Tree) then
  with FRenderer.Tree do
  begin
    if Assigned(PerfViewLanSend) then
      PerfViewLanSend.SetUserPerformance(FRecordManager.BytesSent / 1024);
    if Assigned(PerfViewLanRecv) then
      PerfViewLanRecv.SetUserPerformance(FRecordManager.BytesReceived / 1024);
  end;
  FRecordManager.BytesSent := 0;
  FRecordManager.BytesReceived := 0;
end;
{ @end $717F94 }

{ @routine $71801C TXProject_EvaluateScript }
function TXProject.EvaluateScript(const FileName: AnsiString): Boolean;
begin
  Result := DMScript.EvaluateFile(FileName);
end;
{ @end $71801C }

{ @routine $718030 TXProject_EvaluateThread }
function TXProject.EvaluateThread(const FileName: AnsiString): Boolean;
begin
  Result := DMScript.EvaluateFileThread(FileName);
end;
{ @end $718030 }

{ @routine $718044 TXProject_ProcessMessages }
procedure TXProject.ProcessMessages;
var
  UnusedMessage: TMsg;
begin
  if Application <> nil then
  begin
    Application.ProcessMessages;
    {$IFDEF XPROJECT_FPC_WIN}
    if not gPortSettings.FastParserAndIO then
      OSWCrossPlatform.Sleep(0);
    {$ELSE}
    {$IFDEF FPC}
    OSWCrossPlatform.Sleep(0);
    {$ELSE}
    OSWCrossPlatform.Sleep(1);
    {$ENDIF}
    {$ENDIF}
  end;
end;
{ @end $718044 }

{ @routine $718068 TXProject_SMLInstrMD5Checksum }
function TXProject.SMLInstrMD5Checksum: AnsiString;
var
  I: Integer;
  Buffer: Pointer;
  Size: Integer;
begin
  Result := '';
  for I := 0 to MachineLibrary.Count - 1 do
    Result := Result + MachineLibrary.Get(I).GetInstrMD5Checksum;
  Buffer := TDSTypeCompileBase(DMScript.FFramework).CodeBuffer;
  Size := TDSTypeCompileBase(DMScript.FFramework).CodeSize;
  Result := Result + GetMD5Checksum(Buffer, Size);
  Result := GetMD5ChecksumFromString(Result);
end;
{ @end $718068 }

{ @routine $718138 TXProject_SMLCodeMD5Checksum }
function TXProject.SMLCodeMD5Checksum: AnsiString;
var
  I: Integer;
begin
  Result := '';
  for I := 0 to MachineLibrary.Count - 1 do
    Result := Result + MachineLibrary.Get(I).GetCodeMD5Checksum;
  Result := Result + GetMD5ChecksumFromString(DMScript.FGlobalSource);
  Result := GetMD5ChecksumFromString(Result);
end;
{ @end $718138 }

{ @routine $7181F0 TXProject_SMLInstrSize }
function TXProject.SMLInstrSize: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to MachineLibrary.Count - 1 do
    Result := Result + MachineLibrary.Get(I).GetInstrSize;
  Result := Result + TDSTypeCompileBase(DMScript.FFramework).CodeSize;
end;
{ @end $7181F0 }

{ @routine $718234 TXProject_SMLCodeSize }
function TXProject.SMLCodeSize: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to MachineLibrary.Count - 1 do
    Result := Result + MachineLibrary.Get(I).GetCodeSize;
  Result := Result + Length(DMScript.FGlobalSource);
end;
{ @end $718234 }

{ @routine $71827C TXProject_SMGInstrSize }
function TXProject.SMGInstrSize: Integer;
begin
  Result := TDSTypeCompileBase(DMScript.FFramework).CodeSize;
end;
{ @end $71827C }

{ @routine $71828C TXProject_SMGCodeSize }
function TXProject.SMGCodeSize: Integer;
begin
  Result := Length(DMScript.FGlobalSource);
end;
{ @end $71828C }

{ @routine $7182A0 TXProject_SMLCodeChanged }
function TXProject.SMLCodeChanged: Boolean;
begin
  Result := DMScript.FGlobalDefinitionsChanged;
end;
{ @end $7182A0 }

{ @routine $7182AC TXProject_SMLCodeChecked }
procedure TXProject.SMLCodeChecked;
begin
  DMScript.FGlobalDefinitionsChanged := False;
end;
{ @end $7182AC }

// @unit-initialization $71830C
// @unit-finalization $7182BC
initialization
  gNeedRestart := False;
  if (Application = nil) or not OSWGetFileVersion(Application.ExeName, cBuildVersion) then
    OSWGetFileVersion('editor.exe', cBuildVersion);
end.

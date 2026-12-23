unit XProject;
{$I oc3.inc}

{ TXProject: the root object of the game (viewer, renderer, resources, map, players, managers, cadencer, sound,
  map generators) and the map/replay load-save entry points. Ported from this repository's decomp/ recovery of the
  native unit XProject (code $00710068..$0071837D of the game image); field layout from the native RTTI (published
  properties) and the field accesses of the unit's code. Calls into other units use the routine names of their
  bundles (Sub_<VA8>) and, for fields of other classes reached only by offset, F<hex> member names
  (see XProject.needs.json). }

interface

uses Windows, Classes, SysUtils, Graphics, Controls, Forms, OSWPersistentClasses, OSWVectorTypes, OSWSerializer, OSWScene,
  OSWCadencer, OSWContext, XStateMachineLibrary, XResource, XViewer, XRenderer, XTerrain, XCursor, XMap, XRace,
  XEnvironment, XSpacePartition, XPlayer, XDateTimeManager, XDecal, XManager, XRecordManager, XGui, XTrigger,
  XAIRegion, XCameraTrack, XCamera, XSound, XWallConstructor, XUserProfile, XMapGenerator, XDecalSet, XGlobalMap;

type
  TXProjectMode = (pmNone, pmEdit, pmRun);
  TXGameMapType = (gmtOriginal, gmtSave, gmtReplay);

  { the 17 bytes at +$16C: native packed layout (TPoint fields at odd offsets) }
  TXProjectMouseState = packed record
    Moved: Boolean;                              { 16C }
    DownPos: TPoint;                             { 16D }
    UpPos: TPoint;                               { 175 }
  end;

  TXProject = class(TComponent)
  public
    FCursorPos: TPoint;                          { 30 }
    FProjectName: AnsiString;                    { 38 }
    FStartMapFile: AnsiString;                   { 3C }
    FMapName: AnsiString;                        { 40 }
    FMapDescription: AnsiString;                 { 44 }
    FPatternPlayerName: AnsiString;              { 48 }
    FMachineLibrary: TXStateMachineLibrary;      { 4C }
    FResource: TXResource;                       { 50 }
    FViewer: TXViewer;                           { 54 }
    FRender: TXRender;                           { 58 }
    FMap: TXMap;                                 { 5C }
    FPlayers: TXPlayers;                         { 60 }
    FEditManager: TXEditManager;                 { 64 }
    FGameManager: TXGameManager;                 { 68 }
    FRecordManager: TXRecordManager;             { 6C }
    FCadencer: TOSWCadencer;                     { 70 }
    FMode: TXProjectMode;                        { 74 }
    FFileNameProject: AnsiString;                { 78 }
    FFileNameGameMap: AnsiString;                { 7C }
    FFileGameMapVersion: AnsiString;             { 80 }
    FMapCoreVersion: Integer;                    { 84 }
    FSoundManager: TXSoundManager;               { 88 }
    FMouseDeltaX: Integer;                       { 8C }
    FMouseDeltaY: Integer;                       { 90 }
    FMouseX: Integer;                            { 94 }
    FMouseY: Integer;                            { 98 }
    FPrevMouseX: Integer;                        { 9C }
    FPrevMouseY: Integer;                        { A0 }
    FCursorPrevTarget: TVector;                  { A4 }
    FCursorTarget: TVector;                      { B4 }
    FMouseRay: TAffineVector;                    { C4 X, C8 Z (MouseRayZ), CC Y (MouseRayY) }
    FShift: TShiftState;                         { D0 }
    FDeltaTime: Double;                          { D8 }
    FNewTime: Double;                            { E0 }
    FWasMouseDown: Boolean;                      { E8 }
    FWasMouseUp: Boolean;                        { E9 }
    FNeededMap: Boolean;                         { EA }
    FNeededMapFileName: AnsiString;              { EC }
    FNeededClose: Boolean;                       { F0 }
    FNeededGenMap: Boolean;                      { F1 }
    FNeededGenMapFile: AnsiString;               { F4 }
    FNeededGenZone: AnsiString;                  { F8 }
    FNeededGenPreset: AnsiString;                { FC }
    FNeededGenWidth: Integer;                    { 100 }
    FNeededGenHeight: Integer;                   { 104 }
    FNeededGenNumCells: Integer;                 { 108 }
    FNeededGenRandKey: Int64;                    { 110 }
    FNeededGenSeasonSetLibInd: Integer;          { 118 }
    FNeededGenSeasonInd: Integer;                { 11C }
    FNeededGenWaterInd: Integer;                 { 120 }
    FNeededGenMapInfoFile: AnsiString;           { 124 }
    FNeededGenTrigFile: AnsiString;              { 128 }
    FNeededGenSndVolFile: AnsiString;            { 12C }
    FNeededGenAmbSndFile: AnsiString;            { 130 }
    FNeededGenInitMachineFile: AnsiString;       { 134 }
    FNeededGenInitMachineState: AnsiString;      { 138 }
    FNeededGenGuiFile: AnsiString;               { 13C }
    FNeededGenGuiState: AnsiString;              { 140 }
    FNeededGenLightName: AnsiString;             { 144 }
    FNeededGenCastleTypeName: AnsiString;        { 148 }
    FNeededGenBorder: Boolean;                   { 14C }
    FNeededGenPostGenerationState: AnsiString;   { 150 }
    FNeededNewMap: Boolean;                      { 154 }
    FNeededNewMapWidth: Integer;                 { 158 }
    FNeededNewMapHeight: Integer;                { 15C }
    FNeededNewMapTilebrush: Integer;             { 160 }
    FNeededReload: Boolean;                      { 164 }
    FWallConstructor: TXWallConstructor;         { 168 }
    FMouse: TXProjectMouseState;                 { 16C }
    FInvokeMouseMove: Boolean;                   { 17D }
    FCameraPosition: TVector;                    { 180 }
    FUserProfile: TXUserProfile;                 { 190 }
    FSnapShotBitmap: TBitmap;                    { 194 }
    FGameMapType: TXGameMapType;                 { 198 }
    FProjectBuildVersion: AnsiString;            { 19C }
    FSoundGroupMute: array[0..4] of Byte;        { 1A0 }
    FSaveToGameRoot: Boolean;                    { 1A5 }
    FMapGen: TXMapGenerator;                     { 1A8 }
    FDecalSetManager: TXDecalSetManager;         { 1AC }
    FGlobalMapGen: TXGlobalMapGenerator;         { 1B0 }
    FPickList: TPersistentObjectList;            { 1B4 }
    FUseZLib: Boolean;                           { 1B8 }
    FFormatMap: Integer;                         { 1BC }
    FClipRect: TRect;                            { 1C0 }
    FClipCursor: Boolean;                        { 1D0 }
    FUseMultithreadedMode: Boolean;              { 1D1 }
    FUseProgressPlayersThread: Boolean;          { 1D2 }
    FUseProgressControlThread: Boolean;          { 1D3 }
    constructor Create(AOwner: TComponent); overload; override;                { 0x710380 }
    constructor Create(AOwner: TComponent; const FileName: AnsiString; Windowed: Boolean; Handle: HWND;
      Form: TForm); overload;                                                  { 0x710C3C }
    destructor Destroy; override;                                              { 0x710D64 }
    { getters }
    function GetRaces: TXRaces;                                                { 0x710068 }
    function GetScene: TOSWScene;                                              { 0x710070 }
    function GetRender: TXRender;                                              { 0x7101EC }
    function GetRenderTree: TXRenderTree;                                      { 0x7101F0 }
    function GetTerrain: TXTerrain;                                            { 0x7101F8 }
    function GetMapWidth: Integer;                                             { 0x710208 }
    function GetMapHeight: Integer;                                            { 0x710210 }
    function GetDateTimeManager: TXDateTimeManager;                            { 0x710218 }
    function GetDecalManager: TXDecalManager;                                  { 0x710220 }
    function GetEnvironment: TXEnvironment;                                    { 0x710228 }
    function GetSpacePartition: TXSpacePartition;                              { 0x710238 }
    function GetGuiBaseControl: TXBaseControl;                                 { 0x710248 }
    function GetTriggerManager: TXTriggerManager;                              { 0x710258 }
    function GetAIRegionManager: TXAIRegionManager;                            { 0x710260 }
    function GetCameraTrackList: TXCameraTrackList;                            { 0x710268 }
    function GetCameraList: TXCameraList;                                      { 0x710270 }
    function GetCamera: TXCamera;                                              { 0x710280 }
    function GetSoundVolumes: TXSoundVolumes;                                  { 0x710294 }
    function GetAmbientSound: TXAmbientThreadCollection;                       { 0x7102A4 }
    function GetCursorLayer: TXCursorLayer;                                    { 0x7174B4 }
    function GetIsMouseNavigationMode: Boolean;                                { 0x717594 }
    function GetIsEditMode: Boolean;                                           { 0x7175B8 }
    function GetProgressPauseMode: Boolean;                                    { 0x7175C0 }
    procedure SetProgressPauseMode(Value: Boolean);                            { 0x7175D0 }
    function GetAntiAliasing: TOSWAntiAliasing;                                { 0x717998 }
    procedure SetAntiAliasing(Value: TOSWAntiAliasing);                        { 0x717968 }
    procedure SetMode(Value: TXProjectMode);                                   { 0x7101E4 }
    procedure SetClipCursor(Value: Boolean);                                   { 0x717A64 }
    procedure SetUseMultithreadedMode(Value: Boolean);                         { 0x717AB0 }
    procedure SetUseProgressPlayersThread(Value: Boolean);                     { 0x717ABC }
    procedure SetUseProgressControlThread(Value: Boolean);                     { 0x717AE8 }
    { routines }
    procedure Sub_00710080(Value: TXProjectMode; Refresh: Boolean);           { set mode }
    procedure Sub_007102AC;                                                    { reload the project }
    procedure Sub_00710E88(Sender: TObject; const DeltaTime, NewTime: Double); { cadencer progress }
    procedure Sub_0071108C(Sender: TObject; const DeltaTime, NewTime: Double); { cadencer pre progress }
    procedure Sub_007110C0(Sender: TObject; const DeltaTime, NewTime: Double); { cadencer post progress }
    procedure Sub_007110D0;                                                    { apply the user profile }
    procedure Sub_00711178(const FileName: AnsiString);                        { load a project file }
    procedure Sub_007111E4(Stream: TStream);                                   { load a project stream }
    procedure Sub_00711518(Node: TOSWParserStruct);                            { read the options }
    procedure Sub_00711C38(Node: TOSWParserStruct);                            { write the options }
    procedure Sub_0071228C(const FileName: AnsiString);                        { save a map file }
    procedure Sub_00712448(Stream: TStream);                                   { save a map stream }
    procedure Sub_007128A4(Stream: TStream; RecordKind: Byte);                 { save a map state }
    procedure Sub_00712E88(HideGui: Boolean);                                  { snapshot }
    procedure Sub_00712FB4(FromLoad: Boolean);                                 { generate the needed map }
    procedure Sub_007130A0(const MapFile, Zone, Preset: AnsiString; Width, Height,
      NumCells: Integer; RandKey: Int64; SeasonSet: TObject; WaterInd: Integer; const MapInfoFile, TrigFile,
      SndVolFile, AmbSndFile, InitMachineFile, InitMachineState, GuiFile, GuiState, LightName,
      CastleTypeName: AnsiString; Border: Boolean; const PostGenerationState: AnsiString; FromLoad: Boolean);
    function Sub_00714270(const FileName, Profile: AnsiString; Option: Boolean): Boolean; { load a map file }
    function Sub_007144C0(Stream: TStream; Bitmap: TBitmap): Boolean;          { read the map snapshot }
    procedure Sub_007145C8;
    procedure Sub_007145D4(const FileName, OriginalMap: AnsiString);           { save a replay file }
    procedure Sub_00714660(Stream: TStream; const OriginalMap: AnsiString);    { write a replay container }
    function Sub_00714940(Stream: TStream; const Profile: AnsiString; Option: Boolean): Boolean; { load a map stream }
    procedure Sub_00715F14;                                                    { reset the project }
    procedure Sub_007160B8(Width, Height: Integer; TileBrush: Byte; SeasonInd: Integer); { new map }
    function Sub_00716420(X, Y: Integer): TAffineVector;                       { screen -> terrain }
    function Sub_00716634(L: TPersistentObjectList; const A, B: TAffineVector; var HitObj: TObject;
      var Res: TAffineVector): Boolean;                                        { pick ray }
    procedure Sub_00716858(X, Y: Integer);                                     { update the mouse state }
    procedure Sub_00716A2C(Sender: TObject; Shift: TShiftState; X, Y: Integer);              { mouse move }
    procedure Sub_00716B80(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); { down }
    procedure Sub_00716CE0(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); { up }
    procedure Sub_00716E2C(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure Sub_00716F68(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure Sub_007170A4(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
      var Handled: Boolean);
    procedure Sub_007171E4(Sender: TObject; var Key: Word; Shift: TShiftState); { key down }
    procedure Sub_007172B0(Sender: TObject; var Key: Word; Shift: TShiftState); { key up }
    procedure Sub_00717378(Sender: TObject; var Key: Char);                    { f4: key press (0x717378) }
    procedure Sub_00717384(Sender: TObject);                                   { resize }
    procedure Sub_007174C4(Sender: TObject);                                   { stream progress }
    procedure Sub_0071749C;                                                    { exception: unlock the scene }
    procedure Sub_00717534(Sender: TObject);                                   { generator progress (Sender = TXMapGenerator) }
    procedure Sub_007175F0(var Height: Single; X, Z: Single);                  { terrain height }
    procedure Sub_007175F0_PFX(const X, Z: Single; var Y: Single);             { 0x7175F0 as TXRayCastFunction }
    procedure Sub_007175F0_GDV(X, Z: Single; var Height: Single);              { 0x7175F0 as TRayCastFunction }
    procedure Sub_00717620(var V: TVector);                                    { cursor ray hit }
    procedure Sub_0071777C;                                                    { resume }
    procedure Sub_00717840;                                                    { pause }
    procedure Sub_007179A4(Clip: Boolean);                                     { clip the cursor }
    procedure Sub_00717A74(Value: Boolean);
    procedure Sub_00717A84(Value: Boolean);
    procedure Sub_00717B14;                                                    { stop the threads }
    procedure Sub_00717B2C;                                                    { start the threads }
    procedure Sub_00717B7C;
    procedure Sub_00717B9C(Value: Byte);                                       { screen mode }
    procedure Sub_00717D8C(A, B, C, D, E: Boolean);                            { info panels }
    procedure Sub_00717F94;
    procedure Sub_0071801C(const FileName: AnsiString);                        { f4: run a script file (0x70ACA0) }
    procedure Sub_00718030(const FileName: AnsiString);                        { f4: run a script file in a thread }
    procedure Sub_00718044;                                                    { process messages }
    function Sub_00718068: AnsiString;                                         { program hash }
    function Sub_00718138: AnsiString;                                         { code hash }
    function Sub_007181F0: Integer;
    function Sub_00718234: Integer;
    function Sub_0071827C: Integer;
    function Sub_0071828C: Integer;
    function Sub_007182A0: Boolean;
    procedure Sub_007182AC;
    { Sub_<VA8> aliases of the named accessors }
    function Sub_00710068: TXRaces; inline;
    function Sub_00710070: TOSWScene; inline;
    function Sub_007101F0: TXRenderTree; inline;
    function Sub_007101F8: TXTerrain; inline;
    function Sub_00710220: TXDecalManager; inline;
    function Sub_00710228: TXEnvironment; inline;
    function Sub_00710238: TXSpacePartition; inline;
    function Sub_00710248: TXBaseControl; inline;
    function Sub_00710260: TXAIRegionManager; inline;
    function Sub_00710280: TXCamera; inline;
    function Sub_007174B4: TXCursorLayer; inline;
    function Sub_00717594: Boolean; inline;
    procedure Sub_007101E4(Value: TXProjectMode); inline;
  published
    property Mode: TXProjectMode read FMode write SetMode;
    property FileNameProject: AnsiString read FFileNameProject write FFileNameProject;
    property FileNameGameMap: AnsiString read FFileNameGameMap write FFileNameGameMap;
    property FileGameMapVersion: AnsiString read FFileGameMapVersion write FFileGameMapVersion;
    property MapCoreVersion: Integer read FMapCoreVersion;
    property ProjectName: AnsiString read FProjectName write FProjectName;
    property StartMapFile: AnsiString read FStartMapFile write FStartMapFile;
    property MapName: AnsiString read FMapName write FMapName;
    property MapDescription: AnsiString read FMapDescription write FMapDescription;
    property PatternPlayerName: AnsiString read FPatternPlayerName write FPatternPlayerName;
    property DeltaTime: Double read FDeltaTime write FDeltaTime;
    property NewTime: Double read FNewTime write FNewTime;
    property WasMouseDown: Boolean read FWasMouseDown write FWasMouseDown;
    property WasMouseUp: Boolean read FWasMouseUp write FWasMouseUp;
    property NeededMap: Boolean read FNeededMap write FNeededMap;
    property NeededMapFileName: AnsiString read FNeededMapFileName write FNeededMapFileName;
    property NeededGenMap: Boolean read FNeededGenMap write FNeededGenMap;
    property NeededGenMapFile: AnsiString read FNeededGenMapFile write FNeededGenMapFile;
    property NeededGenZone: AnsiString read FNeededGenZone write FNeededGenZone;
    property NeededGenPreset: AnsiString read FNeededGenPreset write FNeededGenPreset;
    property NeededGenWidth: Integer read FNeededGenWidth write FNeededGenWidth;
    property NeededGenHeight: Integer read FNeededGenHeight write FNeededGenHeight;
    property NeededGenNumCells: Integer read FNeededGenNumCells write FNeededGenNumCells;
    property NeededGenRandKey: Int64 read FNeededGenRandKey write FNeededGenRandKey;
    property NeededGenSeasonSetLibInd: Integer read FNeededGenSeasonSetLibInd write FNeededGenSeasonSetLibInd;
    property NeededGenSeasonInd: Integer read FNeededGenSeasonInd write FNeededGenSeasonInd;
    property NeededGenWaterInd: Integer read FNeededGenWaterInd write FNeededGenWaterInd;
    property NeededGenMapInfoFile: AnsiString read FNeededGenMapInfoFile write FNeededGenMapInfoFile;
    property NeededGenTrigFile: AnsiString read FNeededGenTrigFile write FNeededGenTrigFile;
    property NeededGenSndVolFile: AnsiString read FNeededGenSndVolFile write FNeededGenSndVolFile;
    property NeededGenAmbSndFile: AnsiString read FNeededGenAmbSndFile write FNeededGenAmbSndFile;
    property NeededGenInitMachineFile: AnsiString read FNeededGenInitMachineFile write FNeededGenInitMachineFile;
    property NeededGenInitMachineState: AnsiString read FNeededGenInitMachineState
      write FNeededGenInitMachineState;
    property NeededGenGuiFile: AnsiString read FNeededGenGuiFile write FNeededGenGuiFile;
    property NeededGenGuiState: AnsiString read FNeededGenGuiState write FNeededGenGuiState;
    property NeededGenLightName: AnsiString read FNeededGenLightName write FNeededGenLightName;
    property NeededGenCastleTypeName: AnsiString read FNeededGenCastleTypeName write FNeededGenCastleTypeName;
    property NeededGenBorder: Boolean read FNeededGenBorder write FNeededGenBorder;
    property NeededGenPostGenerationState: AnsiString read FNeededGenPostGenerationState
      write FNeededGenPostGenerationState;
    property NeededNewMap: Boolean read FNeededNewMap write FNeededNewMap;
    property NeededNewMapWidth: Integer read FNeededNewMapWidth write FNeededNewMapWidth;
    property NeededNewMapHeight: Integer read FNeededNewMapHeight write FNeededNewMapHeight;
    property NeededNewMapTilebrush: Integer read FNeededNewMapTilebrush write FNeededNewMapTilebrush;
    property NeededClose: Boolean read FNeededClose write FNeededClose;
    property NeededReload: Boolean read FNeededReload write FNeededReload;
    property WallConstructor: TXWallConstructor read FWallConstructor write FWallConstructor;
    property InvokeMouseMove: Boolean read FInvokeMouseMove write FInvokeMouseMove;
    property GameMapType: TXGameMapType read FGameMapType write FGameMapType;
    property SaveToGameRoot: Boolean read FSaveToGameRoot write FSaveToGameRoot;
    property MapGen: TXMapGenerator read FMapGen write FMapGen;
    property DecalSetManager: TXDecalSetManager read FDecalSetManager write FDecalSetManager;
    property GlobalMapGen: TXGlobalMapGenerator read FGlobalMapGen write FGlobalMapGen;
    property UseZLib: Boolean read FUseZLib write FUseZLib;
    property FormatMap: Integer read FFormatMap write FFormatMap;
    property ClipCursor: Boolean read FClipCursor write SetClipCursor;
    property UseMultithreadedMode: Boolean read FUseMultithreadedMode write SetUseMultithreadedMode;
    property UseProgressPlayersThread: Boolean read FUseProgressPlayersThread write SetUseProgressPlayersThread;
    property UseProgressControlThread: Boolean read FUseProgressControlThread write SetUseProgressControlThread;
  published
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
    property EditManager: TXEditManager read FEditManager;
    property GameManager: TXGameManager read FGameManager;
    property RecordManager: TXRecordManager read FRecordManager;
    property GuiBaseControl: TXBaseControl read GetGuiBaseControl;
    property TriggerManager: TXTriggerManager read GetTriggerManager;
    property AIRegionManager: TXAIRegionManager read GetAIRegionManager;
    property MouseRayX: Single read FMouseRay[0] write FMouseRay[0];
    property MouseRayY: Single read FMouseRay[2] write FMouseRay[2];
    property MouseRayZ: Single read FMouseRay[1] write FMouseRay[1];
    property CameraTrackList: TXCameraTrackList read GetCameraTrackList;
    property CameraList: TXCameraList read GetCameraList;
    property Camera: TXCamera read GetCamera;
    property SoundVolumes: TXSoundVolumes read GetSoundVolumes;
    property AmbientSound: TXAmbientThreadCollection read GetAmbientSound;
    property SoundManager: TXSoundManager read FSoundManager;
    property ProgressPauseMode: Boolean read GetProgressPauseMode write SetProgressPauseMode;
    property IsEditMode: Boolean read GetIsEditMode;
    property IsMouseNavigationMode: Boolean read GetIsMouseNavigationMode;
    property UserProfile: TXUserProfile read FUserProfile;
    property SnapShotBitmap: TBitmap read FSnapShotBitmap;
    property ProjectBuildVersion: AnsiString read FProjectBuildVersion;
    property AntiAliasing: TOSWAntiAliasing read GetAntiAliasing write SetAntiAliasing;
  end;

const
  cOriginalBuild = '2.0.0.1199';                { version resource of cossacks_gog.exe }
  cMapHeaderFormat = 'OSWMap13.Map.Ver[%s]Build.Ver[%s]Core.Ver[%d]';

var
  G_008FA504: AnsiString = '0.0';                { build version of the executable }
  { PORT: development switch Diagnostics.PauseAfterLoad of the exe's ini, off by default (the original never pauses
    by itself): a loaded save or replay stands still until the scripts end the pause, and the load starts with
    RandSeed 1, which Randomize leaves alone (the scripts of the game draw 6 timers of every unit anew in a load) }
  PauseAfterLoad: Boolean = False;
  G_008FA508: TXProject = nil;                   { the project }
  G_008FA50C: Byte = 0;
  G_008FA510: AnsiString = '';
  G_00905140: AnsiString = '';
  { f5: names used by the program and XDScriptProject (0x6AC365 sets 0x8FA50C to 1, 0x6AC38B stores the argument) }
  RestartRequested: Boolean absolute G_008FA50C;
  RestartArguments: AnsiString absolute G_008FA510;
  RestartExeName: AnsiString absolute G_00905140;
  GProject: TXProject absolute G_008FA508;
  G009038C4: Char = #0;                          { f4: last key press character (0x9038C4) }
  GlobalProject: TXProject absolute G_008FA508;
  Project: TXProject absolute G_008FA508;

implementation

uses
  D7StrFloat, D7Bitmap, Math, OC3Random, OSWFileStream, OSWGeometry, OSWUtils, OSWApplicationFileIO, OSWCrossPlatform, OSWScreen,
  ValueReader, debug, XHash, XDMScript, XStateMachine, CPUInfo, DSProgram, DDS, XTile, XHeightField, XLightShader,
  OSWSound, XWorld, StrUtils, XGameObject, XMapCover, XProgressBar, XPattern, XParticleFX, XWideFont, XFont,
  XArrowBrush, XGroupDataViewer, XHighlight, OSWParticleFX, OSWFireFX, XTracerFX, OSWThorFX, OSWFountainFX, OSWTrail,
  OSWAtmosphere, OSWSpriteFX, OSWAnimatedSprite, XMiniMap, OSWGui, XPHDR, XHorizonRender, XLightPatterns, XStretchBrush,
  XProgressBarCollection, OSWMisc, OSWTexture, XSeason, XScenario, XMath, XLODActorLibrary, XLODActor,
  XSkyDome, OSWLensFlare, OSWFileOSM, OSWOpenGL, XWaterField, XTopology, XPerformanceView, XTypes, OC3Diag, OC3FrameMarker,
  OC3SyncGuard,
  OSWWin32Viewer;

{ native name tables (owned by OSWContext / OSWTexture / XWater; copied as typed constants) }
const
  cAntiAliasingNames: array[0..5] of AnsiString = ('aaDefault', 'aaNone', 'aa2x', 'aa2xHQ', 'aa4x', 'aa4xHQ'); { $008F4D04 }
  cVSyncModeNames: array[0..1] of AnsiString = ('vsmSync', 'vsmNoSync');                                    { $008F4D1C }
  cTextureFilteringNames: array[0..5] of AnsiString = ('tfNone', 'tfIsotropic', 'tfAnisotropic',
    'tfAnisotropic4x', 'tfAnisotropic8x', 'tfAnisotropic16x');                                                { $008F59B0 }
  cWaterReflectionNames: array[0..3] of AnsiString = ('wrmLow', 'wrmMedium', 'wrmHigh', 'wrmUltra');        { $008FAB7C }

{ ---------------------------------------------------------------------------------------------------------------- }
{ accessors }

function TXProject.GetRaces: TXRaces;
begin
  Result := FResource.FRaces;
end;

function TXProject.GetScene: TOSWScene;
begin
  Result := FRender.FScene;
end;

function TXProject.GetRender: TXRender;
begin
  Result := FRender;
end;

function TXProject.GetRenderTree: TXRenderTree;
begin
  Result := FRender.FRenderTree;
end;

function TXProject.GetTerrain: TXTerrain;
begin
  Result := FRender.FRenderTree.FTerrain;
end;

function TXProject.GetMapWidth: Integer;
begin
  Result := FMap.FWidth;
end;

function TXProject.GetMapHeight: Integer;
begin
  Result := FMap.FHeight;
end;

function TXProject.GetDateTimeManager: TXDateTimeManager;
begin
  Result := XDateTimeManager.Sub_00872CE4;
end;

function TXProject.GetDecalManager: TXDecalManager;
begin
  Result := FMap.FDecalManager;
end;

function TXProject.GetEnvironment: TXEnvironment;
begin
  Result := TXEnvironment(FRender.FRenderTree.FEnvironment);
end;

function TXProject.GetSpacePartition: TXSpacePartition;
begin
  Result := FRender.FRenderTree.FSpacePartition;
end;

function TXProject.GetGuiBaseControl: TXBaseControl;
begin
  Result := TXBaseControl(FRender.FRenderTree.FGuiBaseControl);
end;

function TXProject.GetTriggerManager: TXTriggerManager;
begin
  Result := FMap.FTriggerManager;
end;

function TXProject.GetAIRegionManager: TXAIRegionManager;
begin
  Result := TXAIRegionManager(FMap.FScenario);
end;

function TXProject.GetCameraTrackList: TXCameraTrackList;
begin
  Result := FMap.FCameraTracks;
end;

function TXProject.GetCameraList: TXCameraList;
begin
  Result := FRender.FRenderTree.FCameraList;
end;

function TXProject.GetCamera: TXCamera;
begin
  Result := GetCameraList.FMainCamera; { native: RenderTree.CameraList (+$BC) +$11C }
end;

function TXProject.GetSoundVolumes: TXSoundVolumes;
begin
  Result := FRender.FRenderTree.FSoundVolumes;
end;

function TXProject.GetAmbientSound: TXAmbientThreadCollection;
begin
  Result := FMap.FField0105;
end;

function TXProject.GetCursorLayer: TXCursorLayer;
begin
  Result := TXCursorLayer(FRender.FRenderTree.FCursorLayer);
end;

function TXProject.GetIsMouseNavigationMode: Boolean;
begin
  if FMode = pmRun then
  begin
    Result := FGameManager.Sub_007424B8;
    Exit;
  end
  else if FMode = pmEdit then
    Result := FEditManager.Sub_0073C328
  else
    Result := False;
end;

function TXProject.GetIsEditMode: Boolean;
begin
  Result := Ord(FMode) = 1;
end;

function TXProject.GetProgressPauseMode: Boolean;
begin
  Result := FRender.FRenderTree.FProgressPauseMode;
end;

procedure TXProject.SetProgressPauseMode(Value: Boolean);
begin
  FRender.FRenderTree.FProgressPauseMode := Value;
  FCadencer.Paused := Value;
end;

function TXProject.GetAntiAliasing: TOSWAntiAliasing;
begin
  Result := TOSWAntiAliasing(FViewer.Sub_0057D3A8);
end;

procedure TXProject.SetAntiAliasing(Value: TOSWAntiAliasing);
begin
  if Ord(GetRenderTree.FHDRType) = 0 then
  begin
    FViewer.Sub_0057D330(Value);
    Exit;
  end;
  FViewer.Sub_0057D368(Value);
end;

procedure TXProject.SetMode(Value: TXProjectMode);
begin
  Sub_00710080(Value, True);
end;

procedure TXProject.SetClipCursor(Value: Boolean);
begin
  FClipCursor := Value;
  Sub_007179A4(FClipCursor);
end;

procedure TXProject.SetUseMultithreadedMode(Value: Boolean);
begin
  FUseMultithreadedMode := Value;
  Sub_00717B2C;
end;

procedure TXProject.SetUseProgressPlayersThread(Value: Boolean);
begin
  FUseProgressPlayersThread := Value;
  Sub_00717A74(FUseMultithreadedMode and FUseProgressPlayersThread and (FMode <> pmNone)
    and not SyncGuardOn[sgPlanAtOnce]);              { PORT: PlanAtOnce, a round of the players in every frame }
end;

procedure TXProject.SetUseProgressControlThread(Value: Boolean);
begin
  FUseProgressControlThread := Value;
  Sub_00717A84(FUseMultithreadedMode and FUseProgressControlThread and (FMode = pmRun));
end;

function TXProject.Sub_00710068: TXRaces; begin Result := GetRaces; end;
function TXProject.Sub_00710070: TOSWScene; begin Result := GetScene; end;
function TXProject.Sub_007101F0: TXRenderTree; begin Result := GetRenderTree; end;
function TXProject.Sub_007101F8: TXTerrain; begin Result := GetTerrain; end;
function TXProject.Sub_00710220: TXDecalManager; begin Result := GetDecalManager; end;
function TXProject.Sub_00710228: TXEnvironment; begin Result := GetEnvironment; end;
function TXProject.Sub_00710238: TXSpacePartition; begin Result := GetSpacePartition; end;
function TXProject.Sub_00710248: TXBaseControl; begin Result := GetGuiBaseControl; end;
function TXProject.Sub_00710260: TXAIRegionManager; begin Result := GetAIRegionManager; end;
function TXProject.Sub_00710280: TXCamera; begin Result := GetCamera; end;
function TXProject.Sub_007174B4: TXCursorLayer; begin Result := GetCursorLayer; end;
function TXProject.Sub_00717594: Boolean; begin Result := GetIsMouseNavigationMode; end;
procedure TXProject.Sub_007101E4(Value: TXProjectMode); begin SetMode(Value); end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ construction }

constructor TXProject.Create(AOwner: TComponent);
var
  I: TXStateMachine;
  RT: TXRenderTree;
  PB: TXProgressBar;
  PC: TXPatternCollection;
  PFX: TXPFXCollection;
begin
  if G_008FA508 = nil then
    G_008FA508 := Self;
  inherited Create(AOwner);
  FGameMapType := gmtOriginal;
  FProjectBuildVersion := '0.0';
  FSnapShotBitmap := TBitmap.Create;
  FMachineLibrary := TXStateMachineLibrary.Create;
  FUserProfile := TXUserProfile.Create(Self);
  FViewer := TXViewer.Create(Self);
  FRender := TXRender.Create(Self);
  FRender.FScene.FTag := Integer(PtrInt(Self));                         { scene +64 = the project }
  FViewer.SetCamera(FRender.FRenderTree.FCameraList.FMainCamera);
  FRender.FRenderTree.FCameraList.FProject := Self;
  FRender.FRenderTree.FSpacePartition.FProjector := Self;
  GetCursorLayer.Sub_005A6B94(FViewer);
  FMap := TXMap.Create(Self);
  FRender.FRenderTree.FPHDR.Presets := FMap.FPHDRCollection;
  FResource := TXResource.Create(Self);
  PC := FResource.FPatternCollection;
  PC.FField0603 := TXRenderTree(FMap.Sub_00739BD8).FPatternMask;
  PC.FWorld := FMap.FWorld;
  FResource.FPatternCollection.FSpacePartition := FMap.Sub_00739BE4;
  PC := FResource.FPatternCollection;
  PC.FTerrain := TOSWCameraInvariantObject(FMap.Sub_00739BF8);
  PC.FMap := FMap;
  TXEnvironment(FRender.FRenderTree.FEnvironment).SetLightPatterns(FResource.FLightPatternsLibrary);
  FRender.FRenderTree.FPHDR.Presets.FLightPatterns := FResource.FLightPatternsLibrary;
  FRender.FRenderTree.FTerrain.FCC.FLinkA8 := FMap;
  FPlayers := TXPlayers.Create(Self);
  FPlayers.Sub_0078F880(Self);
  FRender.FRenderTree.FHorizonRender.FPlayers := FPlayers;
  FEditManager := TXEditManager.Create(Self);
  FGameManager := TXGameManager.Create(Self);
  FRecordManager := TXRecordManager.Create(Self);
  FRecordManager.FField0753 := OSWUtils.Sub_0089B5FC('lancode', FRecordManager.FField0753);
  FCadencer := TOSWCadencer.Create(Self);
  FWallConstructor := TXWallConstructor.Create;
  FCadencer.MaxDeltaTime := 1.0;
  FCadencer.Scene := FRender.FScene;
  FCadencer.OnProgress := Sub_00710E88;
  FCadencer.OnProgressBegin := Sub_0071108C;
  FCadencer.OnProgressEnd := Sub_007110C0;
  FMap.FTriggerManager.Cadencer := FCadencer;
  TXAIRegionManager(FMap.FScenario).SetCadencer(FCadencer);
  TXAIRegionManager(FMap.FScenario).FPlayers := FPlayers;
  FMap.FCameraTracks.SetCadencer(FCadencer);
  XDMScript.Sub_00705944.Sub_00705D34(Self);
  FMode := pmNone;
  FFileNameProject := '';
  FFileNameGameMap := '';
  FFileGameMapVersion := Format(cMapHeaderFormat, ['0.0', G_008FA504, 1]);
  FMapCoreVersion := 1;
  FProjectName := '';
  FStartMapFile := '';
  FMapName := '';
  FMapDescription := '';
  FPatternPlayerName := 'pattern';
  GetGuiBaseControl.Sub_007707C8(Self);
  I := FMachineLibrary.Sub_0056A8F8;
  GetGuiBaseControl.FStateMachine := I;
  GetGuiBaseControl.Sub_005A9D14(FResource.FButtonCollection);
  GetGuiBaseControl.FFonts := FResource.FFontCollection;
  GetGuiBaseControl.FWideFonts := TXWideFontCollection(FResource.FWideFontCollection);
  PB := TXProgressBar(GetRenderTree.FProgressBar);
  PB.Sub_005A9D14(FResource.FButtonCollection);
  TXProgressBar(GetRenderTree.FProgressBar).FFonts := FResource.FFontCollection;
  TXProgressBar(GetRenderTree.FProgressBar).FWideFonts := TXWideFontCollection(FResource.FWideFontCollection);
  TXProgressBar(GetRenderTree.FProgressBar).FProject := Self;
  TXArrowBrush(GetRenderTree.FArrowBrush).SetMaterialLibrary(FResource.FBrushMaterialLibrary);
  GetRenderTree.FStretchBrush.Sub_00795E84(FResource.FBrushMaterialLibrary);
  TXGroupDataViewer(GetRenderTree.FGroupDataViewer).FMaterialLibrary := FResource.FBrushMaterialLibrary;
  TXGroupDataViewer(GetRenderTree.FGroupDataViewer).FRayCast := Sub_007175F0_GDV;
  TXHighlightRender(GetRenderTree.FHighlightRender).SetMaterialLib(FResource.FBrushMaterialLibrary.FMaterialLibrary);
  FSoundManager := TXSoundManager.Create;
  FSoundManager.SetListener(GetCamera);
  PFX := FResource.FPFXCollection;
  PFX.Cadencer := FCadencer;
  FResource.FPFXCollection.RayCastFunction := Sub_007175F0_PFX;
  RT := FRender.FRenderTree;
  FResource.FPFXCollection.PerlinFXRenderer := TOSWParticleFXRenderer(RT.FPerlinFXRenderer);
  FResource.FPFXCollection.FireFXRenderer := TOSWFireFXRenderer(FRender.FRenderTree.FFireFXRenderer);
  FResource.FPFXCollection.TracerFXRenderer := TXTracerFXRenderer(FRender.FRenderTree.FTracerFXRenderer);
  FResource.FPFXCollection.ThorFXRenderer := TOSWThorFXRenderer(FRender.FRenderTree.FThorFXRenderer);
  FResource.FPFXCollection.FountainFXRenderer := TOSWFountainFXRenderer(FRender.FRenderTree.FFountainFXRenderer);
  FResource.FPFXCollection.TrailFXRenderer := TOSWTrailFXRenderer(FRender.FRenderTree.FTrailFXRenderer);
  FResource.FPFXCollection.AtmosphereFXRenderer :=
    TOSWAtmosphereFXRenderer(FRender.FRenderTree.FAtmosphereFXRenderer);
  FResource.FPFXCollection.SpriteFXRenderer := TOSWSpriteFXRenderer(FRender.FRenderTree.FSpriteFXRenderer);
  FResource.FPFXCollection.AnimatedSpriteFXRenderer :=
    TOSWAnimatedSpriteFXRenderer(FRender.FRenderTree.FAnimatedSpriteFXRenderer);
  FResource.FMiniMap := TXMiniMap(FRender.FRenderTree.FMiniMap);
  FResource.FBaseControl := TOSWImageGuiControl(FRender.FRenderTree.FGuiBaseControl);
  FNeededMap := False;
  FNeededMapFileName := '';
  FNeededGenMap := False;
  FNeededGenMapFile := '';
  FNeededGenZone := '';
  FNeededGenPreset := '';
  FNeededGenWidth := 256;
  FNeededGenHeight := 256;
  FNeededGenNumCells := 5;
  FNeededGenRandKey := OC3Random.Random(MaxInt);   { @RandInt, sign-extended (cdq) }
  FNeededGenSeasonSetLibInd := 0;
  FNeededGenSeasonInd := 0;
  FNeededGenWaterInd := 0;
  FNeededGenMapInfoFile := '';
  FNeededGenTrigFile := '';
  FNeededGenSndVolFile := '';
  FNeededGenAmbSndFile := '';
  FNeededGenInitMachineFile := '';
  FNeededGenInitMachineState := '';
  FNeededGenGuiFile := '';
  FNeededGenGuiState := '';
  FNeededGenLightName := '';
  FNeededGenCastleTypeName := '';
  FNeededGenBorder := True;
  FNeededGenPostGenerationState := '';
  FNeededNewMap := False;
  FNeededNewMapWidth := 256;
  FNeededNewMapHeight := 256;
  FNeededNewMapTilebrush := 0;
  FNeededClose := False;
  FNeededReload := False;
  FWallConstructor.FProject := Self;
  FWallConstructor.FPlayers := FPlayers;
  FMapGen := TXMapGenerator.Create;
  FMapGen.SetProject(Self);
  FDecalSetManager := TXDecalSetManager.Create;
  FDecalSetManager.SetProject(Self);
  FGlobalMapGen := TXGlobalMapGenerator.Create;
  FGlobalMapGen.SetProject(Self);
  FPickList := TPersistentObjectList.Create;
  FPickList.FOwnsItems := False;
  FUseZLib := True;
  FFormatMap := 1;
  FClipCursor := False;
  FUseMultithreadedMode := True;
end;

{ the ray-cast callback 0x7175F0 is stored into two method types that differ only in parameter order/const;
  the native register ABI is the same for all of them (Height in EDX, the Singles on the stack) }
procedure TXProject.Sub_007175F0_PFX(const X, Z: Single; var Y: Single);
begin
  Sub_007175F0(Y, X, Z);
end;

procedure TXProject.Sub_007175F0_GDV(X, Z: Single; var Height: Single);
begin
  Sub_007175F0(Height, X, Z);
end;

constructor TXProject.Create(AOwner: TComponent; const FileName: AnsiString; Windowed: Boolean; Handle: HWND;
  Form: TForm);
begin
  Create(AOwner);
  FCadencer.Enabled := False;
  FViewer.Sub_0057D290(Byte(Ord(Windowed)));
  FViewer.SetHandle(Handle);
  FViewer.SetForm(Form);
  FViewer.SetViewerMode(Ord(Windowed));
  Sub_00711178(FileName);
  FFileNameProject := FileName;
  XDMScript.Sub_00705944.Sub_00707DDC(FResource.FField148, True);
  FCadencer.Enabled := True;
  FViewer.Sub_0057D2F4;
  if (CPUInfo.Sub_006079C0 < 4) or (Win32MajorVersion < 6) then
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

destructor TXProject.Destroy;
begin
  Sub_007179A4(False);
  Sub_00717B14;
  FMode := pmNone;
  FViewer.SetViewerMode(0);
  FRecordManager.Sub_005B58A4(nil);
  OSWCrossPlatform.Sub_0089151C(FEditManager);
  OSWCrossPlatform.Sub_0089151C(FGameManager);
  OSWCrossPlatform.Sub_0089151C(FPlayers);
  OSWCrossPlatform.Sub_0089151C(FMap);
  OSWCrossPlatform.Sub_0089151C(FResource);
  OSWCrossPlatform.Sub_0089151C(FRender);
  OSWCrossPlatform.Sub_0089151C(FViewer);
  OSWCrossPlatform.Sub_0089151C(FCadencer);
  OSWCrossPlatform.Sub_0089151C(FWallConstructor);
  OSWCrossPlatform.Sub_0089151C(FSoundManager);
  OSWCrossPlatform.Sub_0089151C(FRecordManager);
  OSWCrossPlatform.Sub_0089151C(FUserProfile);
  OSWCrossPlatform.Sub_0089151C(FMapGen);
  OSWCrossPlatform.Sub_0089151C(FDecalSetManager);
  OSWCrossPlatform.Sub_0089151C(FGlobalMapGen);
  OSWCrossPlatform.Sub_0089151C(FPickList);
  OSWCrossPlatform.Sub_0089151C(FMachineLibrary);
  OSWCrossPlatform.Sub_0089151C(FSnapShotBitmap);
  if Self = G_008FA508 then
    G_008FA508 := nil;
  if XDMScript.Sub_0070599C and (TObject(XDMScript.Sub_00705944.F4C) = Self) then
    XDMScript.Sub_00705944.Sub_00705D34(nil);
  inherited Destroy;
end;

{ ---------------------------------------------------------------------------------------------------------------- }

procedure TXProject.Sub_00710080(Value: TXProjectMode; Refresh: Boolean);
begin
  SetProgressPauseMode(False);
  TXGroupDataViewer(GetRenderTree.FGroupDataViewer).Sub_005D8460;
  FEditManager.Sub_0073D864;
  FGameManager.Sub_00741258;
  if FMode = pmRun then
    FGameManager.GetGuiBaseControl.Sub_0076CAC4;
  FMode := Value;
  if Value = pmRun then
  begin
    if FRecordManager.FMode <> 0 then
      FRecordManager.Sub_00735B64(3)
    else if Ord(FGameMapType) = 2 then
      FRecordManager.Sub_00735B64(1)
    else
      FRecordManager.Sub_00735B64(2);
  end
  else
    FRecordManager.Sub_00735B64(0);
  if FMode = pmRun then
  begin
    GetSoundVolumes.SetVisible(False);   { VMT +38 }
    FEditManager.Sub_0073DA98;
    FGameManager.Sub_007422D0;
  end
  else
  begin
    GetSoundVolumes.SetVisible(True);    { VMT +38 }
    FGameManager.Sub_007422CC;
    FEditManager.Sub_0073DAB8;
  end;
  if FMode <> pmNone then
  begin
    FCadencer.Sub_0050ABAC(FPlayers);
    GetTriggerManager.Enabled := True;
    GetCameraTrackList.SetEnable(True);
    GetAIRegionManager.FEnabled := True;
  end
  else
  begin
    FCadencer.Sub_0050ABEC(FPlayers);
    GetTriggerManager.Enabled := False;
    GetCameraTrackList.SetEnable(False);
    GetAIRegionManager.FEnabled := False;
  end;
  if FMode = pmRun then
  begin
    FMap.Sub_0073A744;
    FGameManager.GetGuiBaseControl.Sub_0076C9C0;
  end;
  if Refresh then
    Sub_00717B2C;
end;

procedure TXProject.Sub_007102AC;
var
  S: AnsiString;
  X, Y: Integer;
  B: TXProjectMode;
begin
  Sub_00717B14;
  S := FFileNameProject;
  FNeededReload := False;
  B := FMode;
  X := FMap.FWidth;
  Y := FMap.FHeight;
  SetMode(pmNone);
  if OSWApplicationFileIO.vAFIO <> nil then
    OSWApplicationFileIO.vAFIO.Sub_004C3960;
  Sub_00711178(FFileNameProject);
  XDMScript.Sub_00705944.Sub_00706A80(FResource.FField148);
  Sub_007160B8(X, Y, 0, 0);
  SetMode(B);
  FFileNameProject := S;
  Sub_00717B2C;
end;

procedure TXProject.Sub_00710E88(Sender: TObject; const DeltaTime, NewTime: Double);
var
  B: Boolean;
  D, N: Double;
begin
  D := FDeltaTime;
  N := FNewTime;
  FPrevMouseX := FMouseX;
  FPrevMouseY := FMouseY; { native: one 8-byte copy +$94 -> +$9C }
  if FInvokeMouseMove or not OSWGeometry.Sub_004A3830(GetCamera.Sub_004CA428, FCameraPosition) then
  begin
    FInvokeMouseMove := True;
    Sub_00716A2C(Sender, FShift, FMouseX, FMouseY);
  end;
  FCameraPosition := GetCamera.Sub_004CA428;
  B := GetIsMouseNavigationMode;
  if B then
    GetCursorLayer.Sub_005A6B80(False);
  if FMode = pmEdit then
    FEditManager.Sub_0073C330(Sender, DeltaTime, NewTime)
  else if FMode = pmRun then
    FGameManager.Sub_00740AB8(Sender, DeltaTime, NewTime);
  GetAmbientSound.Sub_0083632C(Sender, DeltaTime, NewTime);
  FMap.FWaterManager.Sub_00851FD0(Sender, DeltaTime, NewTime);
  FSoundManager.Sub_00835528(D, N);
  if B then
    OSWScreen.Sub_0057A978(FCursorPos.X, FCursorPos.Y)
  else
    GetCursorLayer.Sub_005A6B80(True);
  if FNeededClose then
  begin
    FNeededClose := False;
    FViewer.GetForm.Close;
  end
  else if FNeededMap then
    Sub_00714270(FNeededMapFileName, '', False)
  else if FNeededGenMap then
    Sub_00712FB4(False)
  else if FNeededNewMap then
    Sub_007160B8(FNeededNewMapWidth, FNeededNewMapHeight, FNeededNewMapTilebrush, 0)
  else if FNeededReload then
    Sub_007102AC;
  FMouse.Moved := False;
end;

procedure TXProject.Sub_0071108C(Sender: TObject; const DeltaTime, NewTime: Double);
begin
  FDeltaTime := DeltaTime;
  FNewTime := NewTime;
  FRecordManager.Sub_00732040;
end;

procedure TXProject.Sub_007110C0(Sender: TObject; const DeltaTime, NewTime: Double);
begin
  FRecordManager.Sub_00732078;
end;

procedure TXProject.Sub_007110D0;
begin
  FResource.FField10 := FUserProfile.FField04;
  if FSaveToGameRoot then
    FResource.Sub_0074F8FC(FResource.FField08)
  else
    FResource.Sub_0074F8FC(OSWCrossPlatform.Sub_00891EE0 + ExtractFileName(FResource.FField08));
  FUserProfile.Sub_007375EC(True, True);
end;

procedure TXProject.Sub_00711178(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if OSWApplicationFileIO.Sub_004C3618(FileName) then
  begin
    Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
    try
      Sub_007111E4(Stream);
      FFileNameProject := FileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXProject.Sub_007111E4(Stream: TStream);
var
  S: AnsiString;
  X: TOSWParserEx;
  N: TOSWParserStruct;
begin
  debug.Sub_008CE498('LoadFromStreamProject start');
  if Stream <> nil then
  begin
    Sub_00715F14;
    debug.Sub_008CE498('ResetProject');
    X := TOSWParserEx.Create;
    X.Sub_0089917C(Stream);
    N := X.Sub_008990A4(0);
    if N <> nil then
    begin
      FProjectBuildVersion := N.Sub_00896BAC('BuildVersion', FProjectBuildVersion);
      if G_008FA504 = '0.0' then
        G_008FA504 := FProjectBuildVersion;
      FRecordManager.FField0159 := FProjectBuildVersion;
      FCadencer.SleepLength := N.Sub_00896A8C('FrameSleepTime', -1);
      FSaveToGameRoot := N.Sub_008967B4('SaveToGameRoot', False);
      if N.Sub_00895F6C(S, 'ProjectName') then
        FProjectName := S;
      if N.Sub_00895F6C(S, 'Resource.LoadFromFile') then
      begin
        FResource.FField08 := S;
        if not FSaveToGameRoot and OSWApplicationFileIO.Sub_004C3618(OSWCrossPlatform.Sub_00891EE0 + ExtractFileName(S)) then
          FResource.Sub_00750C1C(OSWCrossPlatform.Sub_00891EE0 + ExtractFileName(S))
        else
          FResource.Sub_00750C1C(FResource.FField08);
      end;
      FStartMapFile := N.Sub_00896BAC('StartMapFile', FStartMapFile);
      if not FUserProfile.Sub_0073791C(FResource.FField10) then
        FUserProfile.Sub_00737548('player0');
    end;
    X.Free;
  end;
  debug.Sub_008CE498('LoadFromStreamProject end');
end;

procedure TXProject.Sub_00711518(Node: TOSWParserStruct);
var
  W: Integer;
  RT: TXRenderTree;
begin
  if Node <> nil then
  begin
    if (Node.Sub_00896A8C('ScreenResolution.Width', 0) <= 0) or (Node.Sub_00896A8C('ScreenResolution.Height', 0) <= 0) then
      W := 0
    else
      W := OSWScreen.Sub_0057A4BC(Node.Sub_00896A8C('ScreenResolution.Width', 0),
        Node.Sub_00896A8C('ScreenResolution.Height', 0), $20, Node.Sub_00896A8C('ScreenResolution.Frequency', 0));
    FViewer.FField30.Sub_0057B1C4(W);
    FGameManager.Sub_00742054(Node.Sub_008959F8('GameManager'));
    RT := FRender.FRenderTree;
    RT.SetHDRType(TXHDRType(XRenderer.Sub_005DA9FC(Node.Sub_00896BAC('HDRType', ''))));
    RT.FDOFEnable := Node.Sub_008967B4('DOFEnable', True);
    RT.FSSAOEnable := Node.Sub_008967B4('SSAOEnable', False);
    RT.FFXAAEnable := Node.Sub_008967B4('FXAAEnable', False);
    SetAntiAliasing(TOSWAntiAliasing(OSWSerializer.Sub_00895358(cAntiAliasingNames, Node.Sub_00896BAC('AntiAliasing', ''), 0)));
    FViewer.SetVSyncMode(TVSyncMode(OSWSerializer.Sub_00895358(cVSyncModeNames, Node.Sub_00896BAC('VSyncMode', ''), 1)));
    FViewer.SetTextureFilteringQuality(TOSWTextureFilteringQuality(OSWSerializer.Sub_00895358(cTextureFilteringNames,
      Node.Sub_00896BAC('TextureFilteringQuality', ''), 0)));
    DDS.Sub_0088D8E8(Node.Sub_00896A8C('DDSDetailLevel', DDS.Sub_0088D8F0));
    FMap.FWaterManager.Sub_00851D04(OSWSerializer.Sub_00895358(cWaterReflectionNames, Node.Sub_00896BAC('WaterReflection', ''),
      FMap.FWaterManager.FField04));
    RT.FShadowMap.SetShadowMapResolution(Node.Sub_00896A8C('ShadowMap', $400));
    RT.SetShadowEnable(Node.Sub_008967B4('ShadowMapEnabled', True));
    RT.FHorizonRender.FEnabled := Node.Sub_008967B4('HorizonRenderEnabled', False);
    RT.FShadowMap.FLightShader.SetShaderLevel(XLightShader.Sub_00858A40(Node.Sub_00896BAC('ShaderType', '')));
    GetRenderTree.FTerrain.FCC.FFlag180 := Node.Sub_008967B4('CoverEnabled', False);
    GetRenderTree.FTerrain.FCC.FFlag181 := Node.Sub_008967B4('CoverPPLEnabled', False);
    GetRenderTree.FTerrain.FCC.FFlag184 := Node.Sub_008967B4('SelfShadowingTerrain', False);
    FResource.FPFXCollection.Enabled := Node.Sub_008967B4('PFX', True);
    if FSoundManager.GetActiveManager <> nil then
    begin
      FSoundManager.GetActiveManager.Sub_005157E4(Node.Sub_00896B1C('Sound.svgMusic', 1));
      FSoundManager.GetActiveManager.Sub_005157A0(Node.Sub_00896B1C('Sound.svgAmbient', 1));
      FSoundManager.GetActiveManager.Sub_00515828(Node.Sub_00896B1C('Sound.svgSFX', 1));
      FSoundManager.GetActiveManager.Sub_0051586C(Node.Sub_00896B1C('Sound.svgVoice', 1));
      FSoundManager.GetActiveManager.Sub_0051572C(Node.Sub_00896B1C('Sound.svgInterface', 1));
      FSoundManager.GetActiveManager.Sub_00515CB4(Node.Sub_00896B1C('Sound.Master', 1));
    end;
    FUseMultithreadedMode := Node.Sub_008967B4('UseMultithreadedMode', True);
  end;
end;

procedure TXProject.Sub_00711C38(Node: TOSWParserStruct);
var
  RT: TXRenderTree;
begin
  if Node <> nil then
  begin
    Node.Sub_008970B0('ScreenResolution.Width', FViewer.FField30.FField34);
    Node.Sub_008970B0('ScreenResolution.Height', FViewer.FField30.FField38);
    Node.Sub_008970B0('ScreenResolution.Frequency', FViewer.FField30.FField0E4);
    FGameManager.Sub_0074206C(Node.Sub_00895430('GameManager'));
    RT := FRender.FRenderTree;
    Node.Sub_008971C4('HDRType', XRenderer.Sub_005DA9DC(Ord(RT.FHDRType)));
    Node.Sub_00896E90('DOFEnable', RT.FDOFEnable);
    Node.Sub_00896E90('SSAOEnable', RT.FSSAOEnable);
    Node.Sub_00896E90('FXAAEnable', RT.FFXAAEnable);
    Node.Sub_008971C4('AntiAliasing', cAntiAliasingNames[Ord(GetAntiAliasing)]);
    Node.Sub_008971C4('VSyncMode', cVSyncModeNames[Ord(FViewer.GetVSyncMode)]);
    Node.Sub_008971C4('TextureFilteringQuality', cTextureFilteringNames[Ord(FViewer.GetTextureFilteringQuality)]);
    Node.Sub_008970B0('DDSDetailLevel', DDS.Sub_0088D8F0);
    Node.Sub_008971C4('WaterReflection', cWaterReflectionNames[FMap.FWaterManager.FField04]);
    Node.Sub_008970B0('ShadowMap', RT.FShadowMap.GetShadowMapResolution);
    Node.Sub_00896E90('ShadowMapEnabled', RT.FShadowEnable);
    Node.Sub_00896E90('HorizonRenderEnabled', RT.FHorizonRender.FEnabled);
    Node.Sub_008971C4('ShaderType', XLightShader.Sub_00858A24(RT.FShadowMap.FLightShader.FShaderLevel));
    Node.Sub_00896E90('CoverEnabled', GetRenderTree.FTerrain.FCC.FFlag180);
    Node.Sub_00896E90('CoverPPLEnabled', GetRenderTree.FTerrain.FCC.FFlag181);
    Node.Sub_00896E90('SelfShadowingTerrain', GetRenderTree.FTerrain.FCC.FFlag184);
    Node.Sub_00896E90('PFX', FResource.FPFXCollection.Enabled);
    if FSoundManager.GetActiveManager <> nil then
    begin
      Node.Sub_0089713C('Sound.svgMusic', FSoundManager.GetActiveManager.Sub_0051577C);
      Node.Sub_0089713C('Sound.svgAmbient', FSoundManager.GetActiveManager.Sub_00515770);
      Node.Sub_0089713C('Sound.svgSFX', FSoundManager.GetActiveManager.Sub_00515788);
      Node.Sub_0089713C('Sound.svgVoice', FSoundManager.GetActiveManager.Sub_00515794);
      Node.Sub_0089713C('Sound.svgInterface', FSoundManager.GetActiveManager.Sub_00515720);
      Node.Sub_0089713C('Sound.Master', FSoundManager.GetActiveManager.FMasterVolume);
    end;
    Node.Sub_00896E90('UseMultithreadedMode', FUseMultithreadedMode);
  end;
end;

{ map / replay files: the stream layouts must be translated from the disassembly (the recovered carriers of these
  routines are abstract); left pending. }

procedure TXProject.Sub_0071228C(const FileName: AnsiString);
var
  Stream: TStream;
  S: AnsiString;
begin
  if ValueReader.Sub_008469A4(FileName) then
  begin
    Sub_00717B14;
    FMap.FWorld.Sub_007D74F4;
    TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF78;
    TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF20(100);
    TXProgressBarCollection(FResource.FProgressBarCollection).Sub_005DCBEC(FMap.FField0742, S);
    TXProgressBar(GetRenderTree.FProgressBar).Sub_005A90AC(S)   { VMT +170 };
    TXProgressBar(GetRenderTree.FProgressBar).Sub_00769E24;
    if GetRenderTree.FScene.FCurrentBuffer <> nil then
    begin
      FViewer.Sub_0057D060;
      Sub_00718044;
    end;
    if FUseZLib then
      Stream := OSWApplicationFileIO.Sub_004C3460(FileName, $FFFF, True)  { PORT: $FFFF = Delphi 7 fmCreate }
    else
      Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $FFFF, True);
    if Stream <> nil then
      Stream := TOSWProgressStream.Create(Stream, Sub_007174C4);
    try
      Sub_00712448(Stream);
      FFileNameGameMap := FileName;
    finally
      TXProgressBar(GetRenderTree.FProgressBar).Sub_00769E90;
      Stream.Free;
      FMap.FWorld.Sub_007D750C;
      Sub_00717B2C;
    end;
  end;
end;

{ map stream: header string, 32 (4) + map identity (32 bytes at Map+$64), snapshot section, record section
  (map type byte + record manager), 'GameMapBegin', NewTime (Double, 8), script file list, names, 80 zero bytes,
  script globals, resource, map, environment section, players, current player name, walls, script data. }
procedure TXProject.Sub_00712448(Stream: TStream);
var
  I, Count: Integer;
  L: TStringList;
  P: TObject;
begin
  if Stream <> nil then
  begin
    debug.Sub_008CE498('Map saving...');
    FMapCoreVersion := 1;
    FFileGameMapVersion := Format(cMapHeaderFormat, ['0.0', G_008FA504, 1]);
    ValueReader.Sub_00846A88(Stream, FFileGameMapVersion);
    I := $20;
    Stream.Write(I, 4);
    Stream.Write(FMap.FUniqueID, $20);
    FPlayers.Sub_00790AF0;
    ValueReader.Sub_00846A88(Stream, 'GameMapSnapShotBegin');
    if FSnapShotBitmap.Empty then
    begin
      I := 0;
      Stream.Write(I, 4);
    end
    else
    begin
      I := 1;
      Stream.Write(I, 4);
      D7Bitmap.SaveBitmapD7(FSnapShotBitmap, Stream);
    end;
    ValueReader.Sub_00846A88(Stream, 'GameMapSnapShotEnd');
    ValueReader.Sub_00846A88(Stream, 'GameMapRecordBegin');
    Stream.Write(FGameMapType, 1);
    FRecordManager.Sub_00735D44(Stream);
    ValueReader.Sub_00846A88(Stream, 'GameMapRecordEnd');
    ValueReader.Sub_00846A88(Stream, 'GameMapBegin');
    Stream.Write(FNewTime, 8);
    L := TStringList.Create;
    FPlayers.Sub_00790888(L, 2);
    Count := L.Count;
    Stream.Write(Count, 4);
    for I := 0 to Count - 1 do
      ValueReader.Sub_00846A88(Stream, L[I]);
    L.Free;
    ValueReader.Sub_00846A88(Stream, FProjectName);
    ValueReader.Sub_00846A88(Stream, FFileNameProject);
    ValueReader.Sub_00846A88(Stream, FMapName);
    ValueReader.Sub_00846A88(Stream, FMapDescription);
    OSWApplicationFileIO.Sub_004C31D4(Stream, $50);
    XDMScript.Sub_00705944.Sub_0070D2A4(Stream);
    FResource.Sub_0074EE1C(Stream);
    FMap.Sub_00739D3C(Stream);
    ValueReader.Sub_00846A88(Stream, 'EnvironmentBegin');
    GetEnvironment.Sub_0059E890(Stream);
    ValueReader.Sub_00846A88(Stream, 'EnvironmentEnd');
    FPlayers.Sub_00790320(Stream);
    if FGameManager.FField108 <> nil then
      ValueReader.Sub_00846A88(Stream, TXPlayer(FGameManager.FPlayer).FName)
    else
    begin
      P := FPlayers.Sub_007907EC('');
      if P <> nil then
        ValueReader.Sub_00846A88(Stream, TXPlayer(P).FName)
      else
        ValueReader.Sub_00846A88(Stream, '');
    end;
    FWallConstructor.Sub_00746D94(Stream);
    XDMScript.Sub_00705944.Sub_0070CF50(Stream);
    ValueReader.Sub_00846A88(Stream, 'GameMapEnd');
    debug.Sub_008CE498('Map saved');
  end;
end;

{ map state (saves, replays): as Sub_00712448, with the record kind byte, the player script list only when the
  kind is not 2, FFormatMap (4) + 76 zero bytes; FFormatMap > 0 writes the map generation parameters instead of
  the map data; kind 2 writes the players partially. }
procedure TXProject.Sub_007128A4(Stream: TStream; RecordKind: Byte);
var
  I, Count: Integer;
  L: TStringList;
  P: TObject;
begin
  if Stream <> nil then
  begin
    FMapCoreVersion := 1;
    FFileGameMapVersion := Format(cMapHeaderFormat, ['0.0', G_008FA504, 1]);
    ValueReader.Sub_00846A88(Stream, FFileGameMapVersion);
    I := $20;
    Stream.Write(I, 4);
    Stream.Write(FMap.FUniqueID, $20);
    FPlayers.Sub_00790AF0;
    ValueReader.Sub_00846A88(Stream, 'GameMapSnapShotBegin');
    if FSnapShotBitmap.Empty then
      Sub_00712E88(True);
    if FSnapShotBitmap.Empty then
    begin
      I := 0;
      Stream.Write(I, 4);
    end
    else
    begin
      I := 1;
      Stream.Write(I, 4);
      D7Bitmap.SaveBitmapD7(FSnapShotBitmap, Stream);
    end;
    ValueReader.Sub_00846A88(Stream, 'GameMapSnapShotEnd');
    ValueReader.Sub_00846A88(Stream, 'GameMapRecordBegin');
    Stream.Write(RecordKind, 1);
    FRecordManager.Sub_00735D44(Stream);
    ValueReader.Sub_00846A88(Stream, 'GameMapRecordEnd');
    ValueReader.Sub_00846A88(Stream, 'GameMapBegin');
    Stream.Write(FNewTime, 8);
    L := TStringList.Create;
    if RecordKind <> 2 then
      FPlayers.Sub_00790888(L, 2);
    Count := L.Count;
    Stream.Write(Count, 4);
    for I := 0 to Count - 1 do
      ValueReader.Sub_00846A88(Stream, L[I]);
    L.Free;
    ValueReader.Sub_00846A88(Stream, FProjectName);
    ValueReader.Sub_00846A88(Stream, FFileNameProject);
    ValueReader.Sub_00846A88(Stream, FMapName);
    ValueReader.Sub_00846A88(Stream, FMapDescription);
    Stream.Write(FFormatMap, 4);
    OSWApplicationFileIO.Sub_004C31D4(Stream, $4C);
    if FFormatMap > 0 then
    begin
      ValueReader.Sub_00846A88(Stream, FNeededGenMapFile);
      ValueReader.Sub_00846A88(Stream, FNeededGenZone);
      ValueReader.Sub_00846A88(Stream, FNeededGenPreset);
      Stream.Write(FNeededGenWidth, 4);
      Stream.Write(FNeededGenHeight, 4);
      Stream.Write(FNeededGenNumCells, 4);
      Stream.Write(FNeededGenRandKey, 8);
      Stream.Write(FNeededGenSeasonSetLibInd, 4);
      Stream.Write(FNeededGenSeasonInd, 4);
      Stream.Write(FNeededGenWaterInd, 4);
      ValueReader.Sub_00846A88(Stream, FNeededGenMapInfoFile);
      ValueReader.Sub_00846A88(Stream, FNeededGenTrigFile);
      ValueReader.Sub_00846A88(Stream, FNeededGenSndVolFile);
      ValueReader.Sub_00846A88(Stream, FNeededGenAmbSndFile);
      ValueReader.Sub_00846A88(Stream, FNeededGenInitMachineFile);
      ValueReader.Sub_00846A88(Stream, FNeededGenInitMachineState);
      ValueReader.Sub_00846A88(Stream, FNeededGenGuiFile);
      ValueReader.Sub_00846A88(Stream, FNeededGenGuiState);
      ValueReader.Sub_00846A88(Stream, FNeededGenLightName);
      ValueReader.Sub_00846A88(Stream, FNeededGenCastleTypeName);
      Stream.Write(FNeededGenBorder, 1);
      ValueReader.Sub_00846A88(Stream, FNeededGenPostGenerationState);
      if FGameManager.FField108 <> nil then
        ValueReader.Sub_00846A88(Stream, TXPlayer(FGameManager.FPlayer).FName)
      else
      begin
        P := FPlayers.Sub_007907EC('');
        if P <> nil then
          ValueReader.Sub_00846A88(Stream, TXPlayer(P).FName)
        else
          ValueReader.Sub_00846A88(Stream, '');
      end;
    end
    else
    begin
      XDMScript.Sub_00705944.Sub_0070D2A4(Stream);
      FResource.Sub_0074EE1C(Stream);
      FMap.Sub_00739D3C(Stream);
      ValueReader.Sub_00846A88(Stream, 'EnvironmentBegin');
      GetEnvironment.Sub_0059E890(Stream);
      ValueReader.Sub_00846A88(Stream, 'EnvironmentEnd');
      if RecordKind = 2 then
        FPlayers.Sub_007905F0(Stream, 0)
      else
        FPlayers.Sub_00790320(Stream);
      if FGameManager.FField108 <> nil then
        ValueReader.Sub_00846A88(Stream, TXPlayer(FGameManager.FPlayer).FName)
      else
      begin
        P := FPlayers.Sub_007907EC('');
        if P <> nil then
          ValueReader.Sub_00846A88(Stream, TXPlayer(P).FName)
        else
          ValueReader.Sub_00846A88(Stream, '');
      end;
      FWallConstructor.Sub_00746D94(Stream);
      XDMScript.Sub_00705944.Sub_0070CF50(Stream);
    end;
    ValueReader.Sub_00846A88(Stream, 'GameMapEnd');
  end;
end;

procedure TXProject.Sub_00712E88(HideGui: Boolean);
var
  Shot: TBitmap;
  WasVisible: Boolean;
begin
  try
    Shot := nil;
    WasVisible := GetGuiBaseControl.FVisible;
    try
      if HideGui then
        GetGuiBaseControl.SetVisible(False);
      OC3FrameMarker.OverlayHeld := True;   { PORT: the port's own counter is not part of the picture of a save }
      try
        FViewer.GetBuffer.Sub_004D24D8(nil);
      finally
        OC3FrameMarker.OverlayHeld := False;
      end;
      Shot := FViewer.GetBuffer.Sub_004D15B8;
      FSnapShotBitmap.Width := 256;
      FSnapShotBitmap.Height := 192;
      FSnapShotBitmap.PixelFormat := pf24bit;
      FSnapShotBitmap.Canvas.StretchDraw(Bounds(0, 0, FSnapShotBitmap.Width, FSnapShotBitmap.Height), Shot);
    finally
      if HideGui then
        GetGuiBaseControl.SetVisible(WasVisible);
      Shot.Free;
    end;
  except
    Sub_0071749C;
  end;
end;

procedure TXProject.Sub_00712FB4(FromLoad: Boolean);
begin
  if FNeededGenMap then
  begin
    FResource.FField50.SetDefaultIndex(FNeededGenSeasonSetLibInd);
    FMap.SetSeasonSet(FResource.FField50.GetDefaultSet);
    FMap.FSeasonSet.SetDefaultIndex(FNeededGenSeasonInd);
    Sub_007130A0(FNeededGenMapFile, FNeededGenZone, FNeededGenPreset, FNeededGenWidth,
      FNeededGenHeight, FNeededGenNumCells, FNeededGenRandKey, FMap.FSeasonSet, FNeededGenWaterInd,
      FNeededGenMapInfoFile, FNeededGenTrigFile, FNeededGenSndVolFile, FNeededGenAmbSndFile,
      FNeededGenInitMachineFile, FNeededGenInitMachineState, FNeededGenGuiFile, FNeededGenGuiState,
      FNeededGenLightName, FNeededGenCastleTypeName, FNeededGenBorder, FNeededGenPostGenerationState, FromLoad);
  end;
end;

{ map generation. FromLoad: called while loading a saved/replayed map that stores the generation parameters (the
  record manager state and the map type are kept). }
procedure TXProject.Sub_007130A0(const MapFile, Zone, Preset: AnsiString; Width, Height,
  NumCells: Integer; RandKey: Int64; SeasonSet: TObject; WaterInd: Integer; const MapInfoFile, TrigFile,
  SndVolFile, AmbSndFile, InitMachineFile, InitMachineState, GuiFile, GuiState, LightName,
  CastleTypeName: AnsiString; Border: Boolean; const PostGenerationState: AnsiString; FromLoad: Boolean);
var
  OldMode: TXProjectMode;
  Reset: Boolean;
  S: AnsiString;
  Lock: TOSWContext;
  Zones: TXClimaticZonesCollection;
  Params: TXGlobalParams;
  X: TOSWParserEx;
  I, J, Total, Count: Integer;
  Times: TProgressTimes;
  B: Boolean;
  rci: TRenderContextInfo;
  HF: TXHeightField;
  Samples: TOSWSoundSamples;
begin
  FNeededGenMap := False;
  Sub_00717B7C;
  Sub_00717B14;
  OldMode := FMode;
  if OldMode = pmRun then
    FGameManager.GetGuiBaseControl.Sub_0076CAC4;
  FMode := pmNone;
  FResource.FPFXCollection.Sub_00760CB8;
  Reset := not FromLoad;
  if Reset then
    FGameMapType := gmtOriginal;
  TXGroupDataViewer(GetRenderTree.FGroupDataViewer).Sub_005D8460;
  TXHighlightRender(GetRenderTree.FHighlightRender).Sub_005D9E14;
  GetAIRegionManager.FAIRegions.Clear;
  FGameManager.SetPlayer(nil);
  FGameManager.Sub_00741258;
  FEditManager.Sub_0073D864;
  FMap.FWorld.Sub_007D74F4;
  FPlayers.Sub_0078FFB0;
  FMap.FWorld.Sub_007D750C;
  GetRaces.Sub_005733F0;
  FMap.SetSeasonSet(TXSeasonSet(SeasonSet));
  GetRenderTree.FTerrainBorders.Sub_007790E4(Border);
  GetRenderTree.FTerrainBorders.SetVisible(Border);   { VMT +38 }
  FMap.Sub_00739B6C(Width, Height, 0);
  TXEnvironment(FRender.FRenderTree.FEnvironment).FSkyDome.Sub_0058DD30;
  TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF78;
  TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF20(65);
  TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF20(25);
  TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF20(5);
  TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF20(5);
  TXProgressBarCollection(FResource.FProgressBarCollection).Sub_005DCBEC(FMap.FField0430, S);
  TXProgressBar(GetRenderTree.FProgressBar).Sub_005A90AC(S);   { VMT +170 }
  TXProgressBar(GetRenderTree.FProgressBar).Sub_00769E24;
  if GetRenderTree.FScene.FCurrentBuffer <> nil then
  begin
    FViewer.Sub_0057D060;
    Sub_00718044;
  end;
  FMapName := '';
  FMapDescription := '';
  FNeededMap := False;
  FNeededMapFileName := '';
  FNeededNewMap := False;
  FWallConstructor.FCastles.Clear;
  FFileNameGameMap := '';
  FFileGameMapVersion := Format(cMapHeaderFormat, ['0.0', G_008FA504, 1]);
  if Reset then
    FRecordManager.Sub_00735BF0;
  FMapGen.Sub_0071DE84;
  if Reset then
    FRecordManager.Sub_00735B6C;
  FFileNameGameMap := MapFile;
  Lock := nil;
  if GetScene.FCurrentBuffer <> nil then
  begin
    if OSWContext.Sub_004BFA1C = nil then
      Lock := GetScene.FCurrentBuffer.FRenderingContext;
    if Lock <> nil then
      Lock.Sub_004C0464;
  end;
  GetSpacePartition.ClearGameObjects;
  GetSpacePartition.ResetAdded;
  GetSpacePartition.Sub_004C9A64;   { VMT +78 }
  FResource.FButtonCollection.FMaterialLibrary.Sub_008710C8;
  FResource.FSoundLibraryCollection.Sub_0086224C;
  GetTerrain.FCC.Sub_008185E8;
  FResource.FTileBlockLibrary.Sub_00544A54;
  FResource.FPFXMaterialLibrary.Sub_008710C8;
  FResource.FDecalCollection.MaterialLibraryInterface.Sub_008710C8;
  FResource.FMaterialLibraryInterfaceCollection.Sub_00871848;
  FResource.FLODActorLibrary.Sub_005682C0;
  FResource.FLODActorLibrary.Sub_005682EC;
  if Lock <> nil then
    Lock.Sub_004C04C8;
  { generator parameters }
  FMapGen.FOnProgress := Sub_00717534;
  Zones := FMapGen.FMapCoverCollection;
  Zones.SetCurrentIndex(Zones.Sub_00731414(Zone));
  Zones.Sub_007313E8.FTerrainLocalPresetList.SetCurrentName(Preset);
  if FMapGen.FGlobalParams.FCellsResolution <> NumCells then
  begin
    FMapGen.FGlobalParams.FCellsResolution := NumCells;
    FMapGen.Sub_0071DA24;
    FMapGen.Sub_0071DCC4;
  end;
  FMapGen.FCastleGenerator.FCastleTypeName := CastleTypeName;
  if CastleTypeName = '' then
    FMapGen.FGlobalParams.FIsAddCastles := False
  else
    FMapGen.FGlobalParams.FIsAddCastles := True;
  FMapGen.FSeed := RandKey;
  FMapGen.Sub_007215EC;
  FMapGen.Sub_00721850(LightName, False);
  Params := FMapGen.FGlobalParams;
  if FPlayers.Sub_0078F90C(Params.FPatternPlayerName) <> nil then
  begin
    FPlayers.Sub_0078F90C(Params.FPatternPlayerName).Sub_0078E444(0);
    FPlayers.Sub_0078F90C(Params.FPatternPlayerName).Sub_0078E320(GetRaces.Sub_00572DF0(Params.FPatternPlayerRace));
  end;
  FMap.FWaterManager.Sub_00851C5C(WaterInd);
  if (MapInfoFile <> '') and OSWApplicationFileIO.Sub_004C3618(MapInfoFile) then
  begin
    X := TOSWParserEx.Create;
    X.Sub_008990CC(MapInfoFile);
    if X.Sub_008990A4(0) <> nil then
      TOSWParserStruct(FMap.FParserSelectMap).Sub_00898270(X.Sub_008990A4(0), False);
    X.Free;
  end;
  if (TrigFile <> '') and OSWApplicationFileIO.Sub_004C3618(TrigFile) then
    FMap.FTriggerManager.Sub_00861330(TrigFile);
  if (SndVolFile <> '') and OSWApplicationFileIO.Sub_004C3618(SndVolFile) then
    TXSoundVolumes(FMap.Sub_00739C28).Sub_00834A90(SndVolFile);
  if (AmbSndFile <> '') and OSWApplicationFileIO.Sub_004C3618(AmbSndFile) then
  begin
    X := TOSWParserEx.Create;
    X.Sub_008990CC(AmbSndFile);
    if X.Sub_008990A4(0) <> nil then
      FMap.FField0105.Sub_008363F4(X.Sub_008990A4(0));
    X.Free;
  end;
  if (InitMachineFile <> '') and OSWApplicationFileIO.Sub_004C3618(InitMachineFile) then
    FMap.FStateMachine.Sub_00862854(InitMachineFile);
  FMap.FInitState := InitMachineState;
  if (GuiFile <> '') and OSWApplicationFileIO.Sub_004C3618(GuiFile) then
    TXBaseControl(FMap.Sub_00739C44).Sub_0076EBE8(GuiFile);
  GetGuiBaseControl.FStateMachine.Sub_00863A64;
  FMap.FStateMachine.Sub_00863A64;
  TXScenarioList(FPlayers.FScenarios).FStateMachine.Sub_00863A64;
  for I := FPlayers.Sub_0078FFF4 - 1 downto 0 do
  begin
    FPlayers.Sub_0078F8E4(I).FStateMachine.Sub_00863A64;
    FPlayers.Sub_0078F8E4(I).FGroupStateMachine.Sub_00863A64;
  end;
  if PostGenerationState <> '' then
    FMap.FStateMachine.Sub_008638E0(PostGenerationState);
  if GuiState <> '' then
    TXBaseControl(FMap.Sub_00739C44).FStateMachine.Sub_008638E0(GuiState);
  { 0x713876: terrain lighting precompute (and terrain borders) with a render context built like the scene's }
  Lock := nil;
  if GetScene.FCurrentBuffer <> nil then
  begin
    if OSWContext.Sub_004BFA1C = nil then
      Lock := GetScene.FCurrentBuffer.FRenderingContext;
    if Lock <> nil then
      Lock.Sub_004C0464;
    FillChar(rci, SizeOf(rci), 0);
    rci.scene := GetScene;
    rci.objectsSorting := GetScene.FObjectsSorting;
    rci.visibilityCulling := GetScene.FVisibilityCulling;
    rci.bufferFaceCull := GetScene.FCurrentBuffer.FFaceCulling;
    rci.drawState := dsRendering;
    rci.sceneAmbientColor := GetScene.FCurrentBuffer.FAmbientColor.FColor;
    rci.cameraPosition := GetCamera.Sub_004CA428;
    rci.cameraDirection := GetCamera.Sub_004CA360;
    rci.rcci.origin := rci.cameraPosition;
    rci.rcci.clippingDirection := rci.cameraDirection;
    rci.rcci.viewPortRadius := 1.0;
    rci.rcci.farClippingDistance := GetCamera.FDepthOfView + GetCamera.FFocalLength;
    rci.viewPortSize.cx := GetScene.FCurrentBuffer.FViewPort.Width;
    rci.viewPortSize.cy := GetScene.FCurrentBuffer.FViewPort.Height;
    rci.renderDPI := 96;
    rci.modelViewMatrix := @GetScene.FCurrentBuffer.FModelViewMatrix;
    rci.GLStates := GetScene.FCurrentBuffer.FGLStates;
    rci.proxySubObject := False;
    rci.ignoreMaterials := True;
    GetTerrain.FCC.Sub_0081805C;
    Total := GetTerrain.FCC.FColumns * GetTerrain.FCC.FRows;
    Count := 0;
    for I := GetTerrain.FCC.FColumns - 1 downto 0 do
      for J := GetTerrain.FCC.FRows - 1 downto 0 do
      begin
        HF := GetTerrain.FCC;
        HF.Sub_008177F0(I, J);
        Inc(Count);
        if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(2, OSWGeometry.Sub_004A6A5C(Count / Total * 100.0)) and
          (GetRenderTree.FScene.FCurrentBuffer <> nil) then
        begin
          FViewer.Sub_0057D060;
          Sub_00718044;
        end;
      end;
    { the context stays activated here (released after the preload below) }
    if GetTerrain.FE8.FEnabled and GetTerrain.FE8.FVisible then
      GetTerrain.FE8.Sub_007829A4(rci);
  end;
  try
    GetRenderTree.FScene.Sub_004CFEDC;
    GetRenderTree.FScene.Sub_004CFEF4;
    Sub_00710080(OldMode, False);
  finally
    GetRenderTree.FScene.Sub_004CFEF8;
    GetRenderTree.FScene.Sub_004CFEE0;
  end;
  { 0x713BE1: LOD actors, materials, lens flares and sound samples preloaded with progress }
  if GetScene.FCurrentBuffer <> nil then
  begin
    try
      Total := FResource.FMaterialLibraryInterfaceCollection.Count;
      for I := 0 to FResource.FLODActorLibrary.Count - 1 do
      begin
        if FResource.FLODActorLibrary.Sub_00567E34(I).FHoldRequested then
          FResource.FLODActorLibrary.Sub_00567E34(I).LODActorLoaded := True;
        if FResource.FLODActorLibrary.Sub_00567E34(I).LODActorLoaded then
          Inc(Total);
      end;
      Count := 0;
      for I := 0 to FResource.FLODActorLibrary.Count - 1 do
        if FResource.FLODActorLibrary.Sub_00567E34(I).LODActorLoaded then
        begin
          FResource.FLODActorLibrary.Sub_00567E34(I).FLODActor.Sub_00565BB0(rci);
          Inc(Count);
          if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(1, OSWGeometry.Sub_004A6A5C(Count / Total * 100.0))
            and (GetRenderTree.FScene.FCurrentBuffer <> nil) then
          begin
            FViewer.Sub_0057D060;
            Sub_00718044;
          end;
        end;
      FResource.FDecalCollection.MaterialLibraryInterface.Sub_00871118;
      FResource.FPFXMaterialLibrary.Sub_00871118;
      for I := 0 to FResource.FMaterialLibraryInterfaceCollection.Count - 1 do
      begin
        Inc(Count);
        FResource.FMaterialLibraryInterfaceCollection.Sub_008714CC(I).FMaterialLibraryInterface.Sub_00871118;
        if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(1, OSWGeometry.Sub_004A6A5C(Count / Total * 100.0))
          and (GetRenderTree.FScene.FCurrentBuffer <> nil) then
        begin
          FViewer.Sub_0057D060;
          Sub_00718044;
        end;
      end;
      if GetEnvironment.GetLensFlareTextured then
        GetEnvironment.FTexturedLensFlare.Sub_00584398;
      GetEnvironment.FMoon.Sub_00584398;
      if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(1, 100) and
        (GetRenderTree.FScene.FCurrentBuffer <> nil) then
      begin
        FViewer.Sub_0057D060;
        Sub_00718044;
      end;
    finally
    end;
    if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(2, 100) and
      (GetRenderTree.FScene.FCurrentBuffer <> nil) then
    begin
      FViewer.Sub_0057D060;
      Sub_00718044;
    end;
    Total := 0;
    for I := FResource.FSoundLibraryCollection.Count - 1 downto 0 do
    begin
      Samples := FResource.FSoundLibraryCollection.Sub_00861F00(I).FSoundLibrary.Samples;
      for J := Samples.Count - 1 downto 0 do
        if Samples.Sub_00514CE0(J).FRequested then
          Inc(Total);
    end;
    Count := 0;
    for I := FResource.FSoundLibraryCollection.Count - 1 downto 0 do
    begin
      Samples := FResource.FSoundLibraryCollection.Sub_00861F00(I).FSoundLibrary.Samples;
      for J := Samples.Count - 1 downto 0 do
      begin
        Samples.Sub_00514CE0(J).Loaded := Samples.Sub_00514CE0(J).FRequested;
        if Samples.Sub_00514CE0(J).FRequested then
        begin
          Inc(Count);
          if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(3, OSWGeometry.Sub_004A6A5C(Count / Total * 100.0))
            and (GetRenderTree.FScene.FCurrentBuffer <> nil) then
          begin
            FViewer.Sub_0057D060;
            Sub_00718044;
          end;
        end;
      end;
    end;
    if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(3, 100) and
      (GetRenderTree.FScene.FCurrentBuffer <> nil) then
    begin
      FViewer.Sub_0057D060;
      Sub_00718044;
    end;
  end;
  if Lock <> nil then
    Lock.Sub_004C04C8;
  if GetScene.FCurrentBuffer = nil then
    TXMiniMap(GetRenderTree.FMiniMap).Sub_00773848
  else
  begin
    FViewer.Sub_0057D060;
    Sub_00718044;
    Times.deltaTime := cXMathEpsilon;
    Times.newTime := FNewTime;
    GetRenderTree.FEnvironment.Sub_00890850(Times);   { VMT +30 DoProgress }
    TXMiniMap(GetRenderTree.FMiniMap).FChanged := False;
    GetRenderTree.FMiniMap.Sub_00890850(Times);
    FViewer.Sub_0057D060;
    Sub_00718044;
    B := FRender.FRenderTree.FProgressPauseMode;
    GetRenderTree.FProgressPauseMode := False;
    GetRenderTree.Sub_00890850(Times);
    GetRenderTree.FProgressPauseMode := B;
    GetRenderTree.FPHDR.Sub_005D1EE8;
  end;
  if not FromLoad then
    FRecordManager.Sub_00735BE0;
  if FMode = pmRun then
    GetGuiBaseControl.Sub_0076CAF4;
  GetSpacePartition.UpdateMaxHeightProc;
  TXProgressBar(GetRenderTree.FProgressBar).Sub_00769E60;
  Sub_007145C8;
  Sub_00717B2C;
end;

function TXProject.Sub_00714270(const FileName, Profile: AnsiString; Option: Boolean): Boolean;
var
  Stream: TStream;
  Name, S: AnsiString;
begin
  Result := False;
  Name := Copy(FileName, 1, Length(FileName));
  if OSWApplicationFileIO.Sub_004C3618(Name) then
  begin
    Sub_00717B14;
    FMap.FWorld.Sub_007D74F4;
    TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF78;
    TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF20(65);
    TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF20(25);
    TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF20(5);
    TXProgressBar(GetRenderTree.FProgressBar).Sub_0076AF20(5);
    TXProgressBarCollection(FResource.FProgressBarCollection).Sub_005DCBEC(FMap.FField0430, S);
    TXProgressBar(GetRenderTree.FProgressBar).Sub_005A90AC(S)   { VMT +170 };
    TXProgressBar(GetRenderTree.FProgressBar).Sub_00769E24;
    if GetRenderTree.FScene.FCurrentBuffer <> nil then
    begin
      FViewer.Sub_0057D060;
      Sub_00718044;
    end;
    Stream := OSWApplicationFileIO.Sub_004C3460(Name, $20, True);
    if Stream <> nil then
      Stream := TOSWProgressStream.Create(Stream, Sub_007174C4);
    try
      FFileNameGameMap := Name;
      if PauseAfterLoad then
      begin
        OC3Random.RandSeed := 1;
        OC3Random.SeedHeld := True;
      end;
      Result := Sub_00714940(Stream, Profile, Option);
      if PauseAfterLoad then             { PORT: test stand (saves.py): stopped before the first step of the loaded game }
      begin
        OC3Random.SeedHeld := False;
        SetProgressPauseMode(True);
      end;
    finally
      Stream.Free;
      TXProgressBar(GetRenderTree.FProgressBar).Sub_00769E60;
      Sub_007145C8;
      FMap.FWorld.Sub_007D750C;
      Sub_00717B2C;
    end;
  end;
  FNeededMap := False;
  FNeededMapFileName := '';
end;

function TXProject.Sub_007144C0(Stream: TStream; Bitmap: TBitmap): Boolean;
var
  N: Integer;
  Buf: array[0..31] of Byte;
begin
  Result := False;
  if Stream <> nil then
    if Pos('OSWMap13', ValueReader.Sub_00846A44(Stream)) > 0 then
    begin
      Stream.Read(N, 4);
      Stream.Read(Buf, $20);
      if ValueReader.Sub_00846B40(Stream, 'GameMapSnapShotBegin', True) then
      begin
        Stream.Read(N, 4);
        if N = 0 then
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

procedure TXProject.Sub_007145C8;
begin
  DDS.Sub_0088D908;
  OSWFileOSM.Sub_00553A70;
end;

procedure TXProject.Sub_007145D4(const FileName, OriginalMap: AnsiString);
var
  Stream: TStream;
begin
  Sub_00717B14;
  FMap.FWorld.Sub_007D74F4;
  Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $FFFF, False); { PORT: $FFFF = Delphi 7 fmCreate }
  try
    Sub_00714660(Stream, OriginalMap);
  finally
    Stream.Free;
    FMap.FWorld.Sub_007D750C;
    Sub_00717B2C;
  end;
end;

{ replay container: the original map's header, identity and snapshot, then a record section of kind 2 with the
  record manager data, then the rest of the original map file copied as is (its own record section skipped);
  without the original map a full map state of kind 2. }
procedure TXProject.Sub_00714660(Stream: TStream; const OriginalMap: AnsiString);
var
  Count: Integer;
  Picture: TBitmap;
  Header: AnsiString;
  Source: TStream;
  Kind: Byte;
  Bounds: array[0..31] of Byte;
begin
  if not OSWApplicationFileIO.Sub_004C3618(OriginalMap) then
  begin
    Sub_007128A4(Stream, 2);
    Exit;
  end;
  Source := OSWApplicationFileIO.Sub_004C32FC(OriginalMap, 0, True);
  try
    if Source = nil then
      Exit;
    Header := ValueReader.Sub_00846A44(Source);
    if Pos('OSWMap13', Header) = 0 then
      Exit;
    ValueReader.Sub_00846A88(Stream, Header);
    Source.Read(Count, 4);
    Source.Read(Bounds, $20);
    Stream.Write(Count, 4);
    Stream.Write(Bounds, $20);
    if ValueReader.Sub_00846B40(Source, 'GameMapSnapShotBegin', True) then
    begin
      ValueReader.Sub_00846A88(Stream, 'GameMapSnapShotBegin');
      Source.Read(Count, 4);
      Stream.Write(Count, 4);
      if Count <> 0 then
      begin
        Picture := nil;
        try
          Picture := TBitmap.Create;
          Picture.LoadFromStream(Source);
          D7Bitmap.SaveBitmapD7(Picture, Stream);
        finally
          Picture.Free;
        end;
      end;
      ValueReader.Sub_00846A88(Stream, 'GameMapSnapShotEnd');
      ValueReader.Sub_00846C40(Source, 'GameMapSnapShotEnd');
    end;
    ValueReader.Sub_00846A88(Stream, 'GameMapRecordBegin');
    Kind := 2;
    Stream.Write(Kind, 1);
    FRecordManager.Sub_00735D44(Stream);
    ValueReader.Sub_00846A88(Stream, 'GameMapRecordEnd');
    if ValueReader.Sub_00846B40(Source, 'GameMapRecordBegin', True) then
      ValueReader.Sub_00846C40(Source, 'GameMapRecordEnd');
    Stream.CopyFrom(Source, Source.Size - Source.Position);
  finally
    Source.Free;
  end;
end;

{ load a map stream; Profile names the player to take, Option = keep the loaded world (quick reload). Returns True
  also when the header is not a map header (native quirk: the tail runs and the result is set). }
function TXProject.Sub_00714940(Stream: TStream; const Profile: AnsiString; Option: Boolean): Boolean;
var
  OldMode: TXProjectMode;
  P, E, I, Count, FormatMap: Integer;
  Pos0: Int64;
  Buf: array[0..255] of Byte;   { 32 bytes read; zero tail for the ShortString copy }
  S, PlayerName: AnsiString;
  Lock: TOSWContext;
  Player: TXPlayer;
  Saved: Boolean;
  Times: TProgressTimes;
  rci: TRenderContextInfo;
  Samples: TOSWSoundSamples;
  J, Total: Integer;
  SavedTime: Double;
  B: Boolean;
begin
  Result := False;
  FNeededMap := False;
  FNeededMapFileName := '';
  if Stream = nil then
    Exit;
  Sub_00717B7C;
  OldMode := FMode;
  if OldMode = pmRun then
    FGameManager.GetGuiBaseControl.Sub_0076CAC4;
  FMode := pmNone;
  FResource.FPFXCollection.Sub_00760CB8;
  FRecordManager.Sub_00735B6C;
  TXGroupDataViewer(GetRenderTree.FGroupDataViewer).Sub_005D8460;
  TXHighlightRender(GetRenderTree.FHighlightRender).Sub_005D9E14;
  FFileGameMapVersion := ValueReader.Sub_00846A44(Stream);
  FMapCoreVersion := 0;
  P := System.Pos('Core.Ver', FFileGameMapVersion);
  if P > 0 then
  begin
    P := P + 1 + 8;
    E := StrUtils.PosEx(']', FFileGameMapVersion, P);
    if E > 0 then
      FMapCoreVersion := D7StrToIntDef(Copy(FFileGameMapVersion, P, E - P), 0);
  end;
  if System.Pos('OSWMap13', FFileGameMapVersion) > 0 then
  begin
    FGameMapType := gmtOriginal;
    Pos0 := Stream.Position;
    Stream.Read(Count, 4);
    if Count = $20 then
    begin
      Stream.Read(Buf, $20);
      { the map identity is a ShortString at Map+$64 (32 bytes on disk) }
      Option := Option and CompareMem(@FMap.FUniqueID, @Buf, Ord(FMap.FUniqueID[0]) + 1);
      FMap.FUniqueID := PShortString(@Buf)^;   { @PStrNCpy(Map+$64, Buf, 32) }
    end
    else
    begin
      Option := False;
      FMap.Sub_0073A814;
      Stream.Seek(Integer(Pos0), soFromBeginning);
    end;
    FMap.FWorld.FField0954 := False;
    GetAIRegionManager.FAIRegions.Clear;
    FPlayers.Sub_0078FFB0;
    GetSpacePartition.ClearGameObjects;
    GetSpacePartition.ResetAdded;
    if not Option then
    begin
      Lock := nil;
      if GetScene.FCurrentBuffer <> nil then
      begin
        if OSWContext.Sub_004BFA1C = nil then
          Lock := GetScene.FCurrentBuffer.FRenderingContext;
        if Lock <> nil then
          Lock.Sub_004C0464;
      end;
      GetDecalManager.Sub_0080C5C4;
      TXWaterFields(FMap.FWaterFields).Sub_0073B8AC;
      GetSpacePartition.Sub_004C9A64;   { VMT +78 }
      FResource.FButtonCollection.FMaterialLibrary.Sub_008710C8;
      FResource.FField78.Sub_0086224C;
      GetTerrain.FFieldCC.Sub_008185E8;
      FResource.FTileBlockLibrary.Sub_00544A54;
      FResource.FField160.Sub_008710C8;
      FResource.FDecalCollection.MaterialLibraryInterface.Sub_008710C8;
      FResource.FField98.Sub_00871848;
      FResource.FFieldA0.Sub_005682C0;
      FResource.FFieldA0.Sub_005682EC;
      if Lock <> nil then
        Lock.Sub_004C04C8;
    end;
    if ValueReader.Sub_00846B40(Stream, 'GameMapSnapShotBegin', True) then
    begin
      Stream.Read(I, 4);
      if I = 0 then
      begin
        FSnapShotBitmap.Width := 0;
        FSnapShotBitmap.Height := 0;
      end
      else
        FSnapShotBitmap.LoadFromStream(Stream);
      ValueReader.Sub_00846C40(Stream, 'GameMapSnapShotEnd');
    end;
    if ValueReader.Sub_00846B40(Stream, 'GameMapRecordBegin', True) then
    begin
      Stream.Read(FGameMapType, 1);
      FRecordManager.Sub_00735C04(Stream);
      ValueReader.Sub_00846C40(Stream, 'GameMapRecordEnd');
    end;
    if not ValueReader.Sub_00846C40(Stream, 'GameMapBegin') then
      Exit;
    Stream.Read(SavedTime, 8);   { native reads the saved time into a local ([ebp-$10]); NewTime is kept }
    FGameManager.SetPlayer(nil);
    FGameManager.Sub_00741258;
    FEditManager.Sub_0073D864;
    FormatMap := 0;
    if not Option then
    begin
      Stream.Read(Count, 4);
      for I := 0 to Count - 1 do
        S := ValueReader.Sub_00846A44(Stream);
      FProjectName := ValueReader.Sub_00846A44(Stream);
      S := ValueReader.Sub_00846A44(Stream);
      if not SameText(OSWFileStream.Sub_004A17FC(S), OSWFileStream.Sub_004A17FC(FFileNameProject)) then
        Sub_00711178(FFileNameProject);
      FMapName := ValueReader.Sub_00846A44(Stream);
      FMapDescription := ValueReader.Sub_00846A44(Stream);
      Stream.Read(FormatMap, 4);
      Stream.Seek($4C, soFromCurrent);
      if FormatMap > 0 then
      begin
        FNeededGenMapFile := ValueReader.Sub_00846A44(Stream);
        FNeededGenZone := ValueReader.Sub_00846A44(Stream);
        FNeededGenPreset := ValueReader.Sub_00846A44(Stream);
        Stream.Read(FNeededGenWidth, 4);
        Stream.Read(FNeededGenHeight, 4);
        Stream.Read(FNeededGenNumCells, 4);
        Stream.Read(FNeededGenRandKey, 8);
        Stream.Read(FNeededGenSeasonSetLibInd, 4);
        Stream.Read(FNeededGenSeasonInd, 4);
        Stream.Read(FNeededGenWaterInd, 4);
        FNeededGenMapInfoFile := ValueReader.Sub_00846A44(Stream);
        FNeededGenTrigFile := ValueReader.Sub_00846A44(Stream);
        FNeededGenSndVolFile := ValueReader.Sub_00846A44(Stream);
        FNeededGenAmbSndFile := ValueReader.Sub_00846A44(Stream);
        FNeededGenInitMachineFile := ValueReader.Sub_00846A44(Stream);
        FNeededGenInitMachineState := ValueReader.Sub_00846A44(Stream);
        FNeededGenGuiFile := ValueReader.Sub_00846A44(Stream);
        FNeededGenGuiState := ValueReader.Sub_00846A44(Stream);
        FNeededGenLightName := ValueReader.Sub_00846A44(Stream);
        FNeededGenCastleTypeName := ValueReader.Sub_00846A44(Stream);
        Stream.Read(FNeededGenBorder, 1);
        FNeededGenPostGenerationState := ValueReader.Sub_00846A44(Stream);
        PlayerName := ValueReader.Sub_00846A44(Stream);
      end
      else
      begin
        XDMScript.Sub_00705944.Sub_0070D1F8(Stream);
        FResource.Sub_0074F350(Stream);
      end;
    end;
    if FormatMap > 0 then
    begin
      FNeededGenMap := True;
      Sub_00712FB4(True);
    end
    else
    begin
      FMap.Sub_0073A0B8(Stream, Option);
      if ValueReader.Sub_00846C40(Stream, 'EnvironmentBegin') then
        GetEnvironment.Sub_0059E674(Stream);
      ValueReader.Sub_00846C40(Stream, 'EnvironmentEnd');
      Saved := TXAIRegionManager(FMap.FScenario).FEnabled;
      TXAIRegionManager(FMap.FScenario).FEnabled := False;
      FPlayers.Sub_0078FFFC(Stream);   { native also passes Option in CL; the callee does not read it }
      PlayerName := ValueReader.Sub_00846A44(Stream);
      if FRecordManager.FField0329 <> 0 then
        Player := FPlayers.Sub_0078F90C(FRecordManager.Sub_00736B08.FName)
      else
      begin
        Player := FPlayers.Sub_0078F90C(Profile);
        if Player = nil then
          Player := FPlayers.Sub_007907EC(PlayerName);
      end;
      if Player <> nil then
        Player.Sub_0078E444(2);
      FGameManager.SetPlayer(Player);
      FWallConstructor.Sub_00747194(Stream);
      TXAIRegionManager(FMap.FScenario).FEnabled := Saved;
      TXAIRegionManager(FMap.FScenario).Sub_007693E8;
      XDMScript.Sub_00705944.Sub_0070D160(Stream);
    end;
    FMap.FWorld.FField0954 := True;
    FMap.FWorld.Sub_007D9BF4;
    ValueReader.Sub_00846C40(Stream, 'GameMapEnd');
    if FormatMap > 0 then
    begin
      GetRenderTree.FScene.Sub_004CFEDC;
      try
        GetRenderTree.FScene.Sub_004CFEF4;
        Sub_00710080(OldMode, False);
      finally
        GetRenderTree.FScene.Sub_004CFEF8;
        GetRenderTree.FScene.Sub_004CFEE0;
      end;
      FRecordManager.Sub_00735BE0;
      if FMode = pmRun then
        GetGuiBaseControl.Sub_0076CAF4;
      Result := True;
      Exit;
    end;
    if FMap.FWorld.FTopology <> nil then
      FMap.FWorld.FTopology.Sub_007DCBC0;
    GetGuiBaseControl.FStateMachine.Sub_00863A64;
    FMap.FStateMachine.Sub_00863A64;
    TXScenarioList(FPlayers.FScenarios).FStateMachine.Sub_00863A64;
    for I := FPlayers.Sub_0078FFF4 - 1 downto 0 do
    begin
      FPlayers.Sub_0078F8E4(I).FStateMachine.Sub_00863A64;
      FPlayers.Sub_0078F8E4(I).FGroupStateMachine.Sub_00863A64;
    end;
    Lock := nil;
    { 0x715383: terrain lighting precompute with progress and terrain borders (not Option, scene present) }
    if not Option and (GetScene.FCurrentBuffer <> nil) then
    begin
      if OSWContext.Sub_004BFA1C = nil then
        Lock := GetScene.FCurrentBuffer.FRenderingContext;
      if Lock <> nil then
        Lock.Sub_004C0464;
      FillChar(rci, SizeOf(rci), 0);
      rci.scene := GetScene;
      rci.objectsSorting := GetScene.FObjectsSorting;
      rci.visibilityCulling := GetScene.FVisibilityCulling;
      rci.bufferFaceCull := GetScene.FCurrentBuffer.FFaceCulling;
      rci.drawState := dsRendering;
      rci.sceneAmbientColor := GetScene.FCurrentBuffer.FAmbientColor.FColor;
      rci.cameraPosition := GetCamera.Sub_004CA428;
      rci.cameraDirection := GetCamera.Sub_004CA360;
      rci.rcci.origin := rci.cameraPosition;
      rci.rcci.clippingDirection := rci.cameraDirection;
      rci.rcci.viewPortRadius := 1.0;
      rci.rcci.farClippingDistance := GetCamera.FDepthOfView + GetCamera.FFocalLength;
      rci.viewPortSize.cx := GetScene.FCurrentBuffer.FViewPort.Width;
      rci.viewPortSize.cy := GetScene.FCurrentBuffer.FViewPort.Height;
      rci.renderDPI := 96;
      rci.modelViewMatrix := @GetScene.FCurrentBuffer.FModelViewMatrix;
      rci.GLStates := GetScene.FCurrentBuffer.FGLStates;
      rci.proxySubObject := False;
      rci.ignoreMaterials := True;
    end;
    if not Option and (GetScene.FCurrentBuffer <> nil) and OSWOpenGL.GL_ARB_multitexture then
    begin
      GetTerrain.FCC.Sub_0081805C;
      Total := GetTerrain.FCC.FColumns * GetTerrain.FCC.FRows;
      Count := 0;
      for I := GetTerrain.FCC.FColumns - 1 downto 0 do
        for J := GetTerrain.FCC.FRows - 1 downto 0 do
        begin
          GetTerrain.FCC.Sub_008177F0(I, J);
          Inc(Count);
          if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(2, OSWGeometry.Sub_004A6A5C(Count / Total * 100.0))
            and (GetRenderTree.FScene.FCurrentBuffer <> nil) then
          begin
            FViewer.Sub_0057D060;
            Sub_00718044;
          end;
        end;
      if GetTerrain.FE8.FEnabled and GetTerrain.FE8.FVisible then
        GetTerrain.FE8.Sub_007829A4(rci);
    end;
    FPlayers.Sub_007908E0;
    FMap.Sub_0073A7E0;
    TXBaseControl(FMap.Sub_00739C44).Sub_0076CBE4;
    try
      GetRenderTree.FScene.Sub_004CFEDC;
      GetRenderTree.FScene.Sub_004CFEF4;
      Sub_00710080(OldMode, False);
    finally
      GetRenderTree.FScene.Sub_004CFEF8;
      GetRenderTree.FScene.Sub_004CFEE0;
    end;
    { 0x715756: LOD actors, materials, lens flares and sound samples preloaded with progress }
    if not Option and (GetScene.FCurrentBuffer <> nil) and OSWOpenGL.GL_ARB_multitexture then
    begin
      try
        Total := FResource.FMaterialLibraryInterfaceCollection.Count;
        for I := 0 to FResource.FLODActorLibrary.Count - 1 do
        begin
          if FResource.FLODActorLibrary.Sub_00567E34(I).FHoldRequested then
            FResource.FLODActorLibrary.Sub_00567E34(I).LODActorLoaded := True;
          if FResource.FLODActorLibrary.Sub_00567E34(I).LODActorLoaded then
            Inc(Total);
        end;
        Count := 0;
        for I := 0 to FResource.FLODActorLibrary.Count - 1 do
          if FResource.FLODActorLibrary.Sub_00567E34(I).LODActorLoaded then
          begin
            FResource.FLODActorLibrary.Sub_00567E34(I).FLODActor.Sub_00565BB0(rci);
            Inc(Count);
            if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(1, OSWGeometry.Sub_004A6A5C(Count / Total * 100.0))
              and (GetRenderTree.FScene.FCurrentBuffer <> nil) then
            begin
              FViewer.Sub_0057D060;
              Sub_00718044;
            end;
          end;
        FResource.FDecalCollection.MaterialLibraryInterface.Sub_00871118;
        FResource.FPFXMaterialLibrary.Sub_00871118;
        for I := 0 to FResource.FMaterialLibraryInterfaceCollection.Count - 1 do
        begin
          Inc(Count);
          FResource.FMaterialLibraryInterfaceCollection.Sub_008714CC(I).FMaterialLibraryInterface.Sub_00871118;
          if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(1, OSWGeometry.Sub_004A6A5C(Count / Total * 100.0))
            and (GetRenderTree.FScene.FCurrentBuffer <> nil) then
          begin
            FViewer.Sub_0057D060;
            Sub_00718044;
          end;
        end;
        if GetEnvironment.GetLensFlareTextured then
          GetEnvironment.FTexturedLensFlare.Sub_00584398;
        GetEnvironment.FMoon.Sub_00584398;
        if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(1, 100) and
          (GetRenderTree.FScene.FCurrentBuffer <> nil) then
        begin
          FViewer.Sub_0057D060;
          Sub_00718044;
        end;
      finally
      end;
      if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(2, 100) and
        (GetRenderTree.FScene.FCurrentBuffer <> nil) then
      begin
        FViewer.Sub_0057D060;
        Sub_00718044;
      end;
      Total := 0;
      for I := FResource.FSoundLibraryCollection.Count - 1 downto 0 do
      begin
        Samples := FResource.FSoundLibraryCollection.Sub_00861F00(I).FSoundLibrary.Samples;
        for J := Samples.Count - 1 downto 0 do
          if Samples.Sub_00514CE0(J).FRequested then
            Inc(Total);
      end;
      Count := 0;
      for I := FResource.FSoundLibraryCollection.Count - 1 downto 0 do
      begin
        Samples := FResource.FSoundLibraryCollection.Sub_00861F00(I).FSoundLibrary.Samples;
        for J := Samples.Count - 1 downto 0 do
        begin
          Samples.Sub_00514CE0(J).Loaded := Samples.Sub_00514CE0(J).FRequested;
          if Samples.Sub_00514CE0(J).FRequested then
          begin
            Inc(Count);
            if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(3, OSWGeometry.Sub_004A6A5C(Count / Total * 100.0))
              and (GetRenderTree.FScene.FCurrentBuffer <> nil) then
            begin
              FViewer.Sub_0057D060;
              Sub_00718044;
            end;
          end;
        end;
      end;
      if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(3, 100) and
        (GetRenderTree.FScene.FCurrentBuffer <> nil) then
      begin
        FViewer.Sub_0057D060;
        Sub_00718044;
      end;
    end;
    if Lock <> nil then
      Lock.Sub_004C04C8;
  end;
  { 0x715C43: tail }
  if GetScene.FCurrentBuffer = nil then
    TXMiniMap(GetRenderTree.FMiniMap).Sub_00773848
  else
  begin
    FViewer.Sub_0057D060;
    Sub_00718044;
    Times.deltaTime := cXMathEpsilon;
    Times.newTime := FNewTime;
    GetRenderTree.FEnvironment.Sub_00890850(Times);   { VMT +30 DoProgress }
    TXMiniMap(GetRenderTree.FMiniMap).FChanged := False;
    GetRenderTree.FMiniMap.Sub_00890850(Times);
    FViewer.Sub_0057D060;
    Sub_00718044;
    B := FRender.FRenderTree.FProgressPauseMode;
    GetRenderTree.FProgressPauseMode := False;
    GetRenderTree.Sub_00890850(Times);
    GetRenderTree.FProgressPauseMode := B;
    GetRenderTree.FPHDR.Sub_005D1EE8;
    Lock := nil;
    if OSWContext.Sub_004BFA1C = nil then
      Lock := GetScene.FCurrentBuffer.FRenderingContext;
    if Lock <> nil then
      Lock.Sub_004C0464;
    FResource.FLODActorLibrary.Sub_005682EC;
    if Lock <> nil then
      Lock.Sub_004C04C8;
  end;
  FRecordManager.Sub_00735BE0;
  if FMode = pmRun then
    GetGuiBaseControl.Sub_0076CAF4;
  Result := True;
end;

procedure TXProject.Sub_00715F14;
begin
  TXGroupDataViewer(GetRenderTree.FGroupDataViewer).Sub_005D8460;
  FGameManager.Sub_00741258;
  FEditManager.Sub_0073D864;
  FPlayers.Sub_0078FFB0;
  FMap.Sub_00739C74;
  FResource.Sub_007532AC;
  FCadencer.Sub_0050ABEC(FPlayers);
  FFileNameProject := '';
  FFileNameGameMap := '';
  FProjectName := '';
  FMapName := '';
  FMapDescription := '';
  FNeededMap := False;
  FNeededMapFileName := '';
  FNeededGenMap := False;
  FNeededGenMapFile := '';
  FNeededGenZone := '';
  FNeededGenPreset := '';
  FNeededGenWidth := 256;
  FNeededGenHeight := 256;
  FNeededGenNumCells := 5;
  FNeededGenRandKey := OC3Random.Random(MaxInt);
  FNeededGenSeasonSetLibInd := 0;
  FNeededGenSeasonInd := 0;
  FNeededGenWaterInd := 0;
  FNeededGenMapInfoFile := '';
  FNeededGenTrigFile := '';
  FNeededGenSndVolFile := '';
  FNeededGenAmbSndFile := '';
  FNeededGenInitMachineFile := '';
  FNeededGenInitMachineState := '';
  FNeededGenGuiFile := '';
  FNeededGenGuiState := '';
  FNeededGenLightName := '';
  FNeededGenCastleTypeName := '';
  FNeededGenBorder := True;
  FNeededGenPostGenerationState := '';
  FNeededNewMap := False;
  FNeededNewMapWidth := 256;
  FNeededNewMapHeight := 256;
  FNeededNewMapTilebrush := 0;
  FNeededReload := False;
end;

procedure TXProject.Sub_007160B8(Width, Height: Integer; TileBrush: Byte; SeasonInd: Integer);
var
  B: TXProjectMode;
begin
  Sub_00717B14;
  B := FMode;
  if FMode = pmRun then
    FGameManager.GetGuiBaseControl.Sub_0076CAC4;
  FMode := pmNone;
  FResource.FPFXCollection.Sub_00760CB8;
  FRecordManager.Sub_00735B6C;
  FGameMapType := gmtOriginal;
  TXGroupDataViewer(GetRenderTree.FGroupDataViewer).Sub_005D8460;
  TXHighlightRender(GetRenderTree.FHighlightRender).Sub_005D9E14;
  GetAIRegionManager.FAIRegions.Clear;
  FGameManager.SetPlayer(nil);
  FGameManager.Sub_00741258;
  FEditManager.Sub_0073D864;
  FPlayers.Sub_0078FFB0;
  GetSpacePartition.ClearGameObjects;
  GetSpacePartition.ResetAdded;
  GetSpacePartition.Sub_004C9A64;   { VMT +78 }
  GetRaces.Sub_005733F0;
  if Byte(SeasonInd) <> FMap.FSeasonSet.FSeasonIndex then
  begin
    FMap.FSeasonSet.SetDefaultIndex(SeasonInd);
    FMap.SetSeasonSet(FMap.FSeasonSet);
  end;
  FMap.Sub_00739B6C(Width, Height, TileBrush);
  if FMap.FWorld.FTopology <> nil then
    FMap.FWorld.FTopology.Sub_007DCBC0;
  FMapName := '';
  FMapDescription := '';
  FNeededMap := False;
  FNeededMapFileName := '';
  FNeededGenMap := False;
  FNeededGenMapFile := '';
  FNeededGenZone := '';
  FNeededGenPreset := '';
  FNeededGenWidth := 256;
  FNeededGenHeight := 256;
  FNeededGenNumCells := 5;
  FNeededGenRandKey := OC3Random.Random(MaxInt);
  FNeededGenSeasonSetLibInd := 0;
  FNeededGenSeasonInd := 0;
  FNeededGenWaterInd := 0;
  FNeededGenMapInfoFile := '';
  FNeededGenTrigFile := '';
  FNeededGenSndVolFile := '';
  FNeededGenAmbSndFile := '';
  FNeededGenInitMachineFile := '';
  FNeededGenInitMachineState := '';
  FNeededGenGuiFile := '';
  FNeededGenGuiState := '';
  FNeededGenLightName := '';
  FNeededGenCastleTypeName := '';
  FNeededGenBorder := True;
  FNeededGenPostGenerationState := '';
  FNeededNewMap := False;
  FNeededNewMapWidth := 256;
  FNeededNewMapHeight := 256;
  FNeededNewMapTilebrush := 0;
  FWallConstructor.FCastles.Clear;
  FFileNameGameMap := '';
  FFileGameMapVersion := Format(cMapHeaderFormat, ['0.0', G_008FA504, 1]);
  FMapGen.Sub_0071DE84;
  Sub_00710080(B, False);
  FRecordManager.Sub_00735BE0;
  if FMode = pmRun then
    FGameManager.GetGuiBaseControl.Sub_0076CAF4;
  Sub_00717B2C;
end;

function TXProject.Sub_00716420(X, Y: Integer): TAffineVector;
var
  R, Q, N: TVector;
begin
  R := FViewer.GetBuffer.Sub_004D1B60(OSWGeometry.Sub_004A21E8(X, FViewer.GetBuffer.Sub_004D1868 - Y, 0, 0));
  R[2] := -R[2];
  Q := FViewer.GetBuffer.FCameraAbsolutePosition;
  Q[2] := -Q[2];
  N := OSWGeometry.Sub_004A34A0(OSWGeometry.Sub_004A257C(R, Q));
  GetTerrain.Sub_004CA8F4(R, N, @Q, nil);   { VMT +64 RayCastIntersect }
  Result[0] := Q[0];
  Result[1] := Q[1];
  Result[2] := Q[2];
end;

function TXProject.Sub_00716634(L: TPersistentObjectList; const A, B: TAffineVector; var HitObj: TObject;
  var Res: TAffineVector): Boolean;
var
  RayStart, RayDir, Hit, TerrainHit: TVector;
  Found: Boolean;
  I: Integer;
  Obj: TObject;
  D: Single;

  { $007164F4: children of a game object's scene node, from index 1 (native) }
  procedure Sub_007164F4(Root: TObject; Node: TOSWBaseSceneObject);
  var
    J: Integer;
    Child: TOSWBaseSceneObject;
    E: Single;
  begin
    if Node = nil then
      Exit;
    for J := 1 to Node.Sub_004C9D90 - 1 do
    begin
      Child := Node.Sub_004C9D70(J);
      if TXGameObject(Child).Sub_007CCFF8 then
      begin
        if TXGameObject(Node.Sub_004C9D70(J)).Sub_007CD1E0(RayStart, RayDir, @Hit, nil) then
        begin
          if not Found then
          begin
            Found := True;
            Res := OSWGeometry.Sub_004A215C(Hit);
            HitObj := Root;
          end
          else
          begin
            E := OSWGeometry.Sub_004A3910(OSWGeometry.Sub_004A215C(RayStart), Res);
            if OSWGeometry.Sub_004A3930(RayStart, Hit) < E then
            begin
              Res := OSWGeometry.Sub_004A215C(Hit);
              HitObj := Root;
            end;
          end;
        end;
        Sub_007164F4(Root, Node.Sub_004C9D70(J));
      end;
    end;
  end;

begin
  RayStart := OSWGeometry.Sub_004A21C8(A, 1.0);
  RayDir := OSWGeometry.Sub_004A21C8(OSWGeometry.Sub_004A3308(OSWGeometry.Sub_004A2504(B, A)), 0);
  if L = nil then
    L := FPickList;
  L.Sub_0089E0F0(0);
  GetSpacePartition.RayCastSpheres(L, A, B);
  HitObj := nil;
  Found := False;
  for I := 0 to L.Count - 1 do
  begin
    if (L.Sub_0089DF30(I) is TXGameObject) and TXGameObject(L.Sub_0089DF30(I)).Sub_007CCFF8 then
    begin
      if TXGameObject(L.Sub_0089DF30(I)).Sub_007CD1E0(RayStart, RayDir, @Hit, nil) then
      begin
        if not Found then
        begin
          Found := True;
          Res := OSWGeometry.Sub_004A215C(Hit);
          HitObj := L.Sub_0089DF30(I);
        end
        else
        begin
          D := OSWGeometry.Sub_004A3910(OSWGeometry.Sub_004A215C(RayStart), Res);
          if OSWGeometry.Sub_004A3930(RayStart, Hit) < D then
          begin
            Res := OSWGeometry.Sub_004A215C(Hit);
            HitObj := L.Sub_0089DF30(I);
          end;
        end;
      end;
      Sub_007164F4(L.Sub_0089DF30(I), TOSWBaseSceneObject(L.Sub_0089DF30(I)));
    end;
  end;
  if (HitObj <> nil) and Found then
    if GetTerrain.Sub_004CA8F4(RayStart, RayDir, @TerrainHit, nil) then   { VMT +64 }
    begin
      D := OSWGeometry.Sub_004A3930(RayStart, TerrainHit);
      Hit := OSWGeometry.Sub_004A21C8(Res, 0);
      if OSWGeometry.Sub_004A3930(RayStart, Hit) > D then
      begin
        Res := OSWGeometry.Sub_004A215C(TerrainHit);
        HitObj := nil;
        Found := False;
      end;
    end;
  Result := Found;
end;

procedure TXProject.Sub_00716858(X, Y: Integer);
var
  A, B: Integer;
  P: TPoint;
  W: TVector;
  FA: Single;
begin
  if FMode <> pmNone then
  begin
    FMouseRay := Sub_00716420(X, Y);
    XMath.Sub_0050DBDC(FMouseRay[1], FMouseRay[2]);
    if FInvokeMouseMove then
      FMouse.Moved := True
    else
      FMouse.Moved := (X <> FMouseX) or (Y <> FMouseY);
    FMouseX := X;
    FMouseY := Y;
    A := (OSWGeometry.Sub_004A6A5C(GetTerrain.FE8.FBorderSize * 2.0) + GetTerrain.FD4) div 2;
    B := (OSWGeometry.Sub_004A6A5C(GetTerrain.FE8.FBorderSize * 2.0) + GetTerrain.FD8) div 2;
    W := FViewer.Sub_0057D220(X, Y);
    OSWGeometry.Sub_004A229C(FCursorTarget, W);
    FA := A;
    FCursorTarget[0] := Max(Min(FCursorTarget[0], FA), -FA);
    FA := B;
    FCursorTarget[2] := Max(Min(FCursorTarget[2], FA), -FA);
    OSWScreen.Sub_0057A980(P);
    FMouseDeltaX := FCursorPos.X - P.X;
    FMouseDeltaY := P.Y - FCursorPos.Y;
  end;
end;

procedure TXProject.Sub_00716A2C(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  try
    FShift := Shift;
    FPrevMouseX := FMouseX;
    FPrevMouseY := FMouseY;
    Sub_00716858(X, Y);
    FInvokeMouseMove := False;
    if FMode = pmEdit then
      FEditManager.Sub_0073DC30(Sender, Shift, X, Y)
    else if FMode = pmRun then
      FGameManager.Sub_007415B4(Sender, Shift, X, Y);
    OSWGeometry.Sub_004A229C(FCursorPrevTarget, FCursorTarget);
    if not GetIsMouseNavigationMode then
      GetCursorLayer.Sub_005A6B44(X, Y);
  except
    debug.Sub_008CECB0('OnException: MouseMove');
    OC3Diag.DiagHandled('OnException: MouseMove');   { PORT: details to the session log }
    Sub_0071749C;
  end;
end;

procedure TXProject.Sub_00716B80(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  try
    OSWScreen.Sub_0057A980(FCursorPos);
    FShift := Shift;
    FMouse.DownPos := Point(X, Y);
    Sub_00716858(X, Y);
    if FMode = pmEdit then
      FEditManager.Sub_0073E7BC(Sender, Button, Shift, X, Y)
    else if FMode = pmRun then
      FGameManager.Sub_007417E4(Sender, Button, Shift, X, Y);
    FWasMouseDown := True;
    FWasMouseUp := False;
    OSWGeometry.Sub_004A229C(FCursorPrevTarget, FCursorTarget);
    GetCursorLayer.Sub_005A6B44(X, Y);
  except
    debug.Sub_008CECB0('OnException: MouseDown');
    OC3Diag.DiagHandled('OnException: MouseDown');   { PORT: details to the session log }
    Sub_0071749C;
  end;
end;

procedure TXProject.Sub_00716CE0(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  try
    FShift := Shift;
    FMouse.UpPos := Point(X, Y);
    Sub_00716858(X, Y);
    if FMode = pmEdit then
      FEditManager.Sub_0073E7D4(Sender, Button, Shift, X, Y)
    else if FMode = pmRun then
      FGameManager.Sub_0074191C(Sender, Button, Shift, X, Y);
    FWasMouseUp := True;
    OSWGeometry.Sub_004A229C(FCursorPrevTarget, FCursorTarget);
    GetCursorLayer.Sub_005A6B44(X, Y);
  except
    debug.Sub_008CECB0('OnException: MouseUp');
    OC3Diag.DiagHandled('OnException: MouseUp');   { PORT: details to the session log }
    Sub_0071749C;
  end;
end;

procedure TXProject.Sub_00716E2C(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  try
    Sub_00716858(FMouseX, FMouseY);
    if FMode = pmEdit then
      FEditManager.Sub_0073E7EC(Sender, Shift, MousePos, Handled)
    else if FMode = pmRun then
      FGameManager.Sub_00741BE8(Sender, Shift, MousePos, Handled);
    OSWGeometry.Sub_004A229C(FCursorPrevTarget, FCursorTarget);
    GetCursorLayer.Sub_005A6B44(FMouseX, FMouseY);
  except
    debug.Sub_008CECB0('OnException: MouseWheelUp');
    OC3Diag.DiagHandled('OnException: MouseWheelUp');   { PORT: details to the session log }
    Sub_0071749C;
  end;
end;

procedure TXProject.Sub_00716F68(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  try
    Sub_00716858(FMouseX, FMouseY);
    if FMode = pmEdit then
      FEditManager.Sub_0073E814(Sender, Shift, MousePos, Handled)
    else if FMode = pmRun then
      FGameManager.Sub_00741C00(Sender, Shift, MousePos, Handled);
    OSWGeometry.Sub_004A229C(FCursorPrevTarget, FCursorTarget);
    GetCursorLayer.Sub_005A6B44(FMouseX, FMouseY);
  except
    debug.Sub_008CECB0('OnException: MouseWheelDown');
    OC3Diag.DiagHandled('OnException: MouseWheelDown');   { PORT: details to the session log }
    Sub_0071749C;
  end;
end;

procedure TXProject.Sub_007170A4(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  try
    Sub_00716858(FMouseX, FMouseY);
    if FMode = pmEdit then
      FEditManager.Sub_0073E82C(Sender, Shift, WheelDelta, MousePos, Handled)
    else if FMode = pmRun then
      FGameManager.Sub_00741B50(Sender, Shift, WheelDelta, MousePos, Handled);
    OSWGeometry.Sub_004A229C(FCursorPrevTarget, FCursorTarget);
    GetCursorLayer.Sub_005A6B44(FMouseX, FMouseY);
  except
    debug.Sub_008CECB0('OnException: MouseWheel');
    OC3Diag.DiagHandled('OnException: MouseWheel');   { PORT: details to the session log }
    Sub_0071749C;
  end;
end;

procedure TXProject.Sub_007171E4(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  try
    if FMode = pmEdit then
      FEditManager.Sub_0073E804(Sender, Key, Shift)
    else if FMode = pmRun then
      FGameManager.Sub_00741C18(Sender, Key, Shift);
  except
    debug.Sub_008CECB0('OnException: KeyDown');
    OC3Diag.DiagHandled('OnException: KeyDown');   { PORT: details to the session log }
    Sub_0071749C;
  end;
end;

procedure TXProject.Sub_007172B0(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  try
    if FMode = pmEdit then
      FEditManager.Sub_0073E80C(Sender, Key, Shift)
    else if FMode = pmRun then
      FGameManager.Sub_00741C54(Sender, Key, Shift);
  except
    debug.Sub_008CECB0('OnException: KeyUp');
    OC3Diag.DiagHandled('OnException: KeyUp');   { PORT: details to the session log }
    Sub_0071749C;
  end;
end;

{ $00717378: remember the last pressed character (0x9038C4; written only) }
procedure TXProject.Sub_00717378(Sender: TObject; var Key: Char);
begin
  G009038C4 := Key;
end;

procedure TXProject.Sub_00717384(Sender: TObject);
begin
  try
    if (FMode = pmRun) and (FGameManager <> nil) and (FGameManager.GetGuiBaseControl <> nil) then
    begin
      FGameManager.GetGuiBaseControl.Sub_0076CF48;
      if FGameManager.GetGuiBaseControl.FMiniMap <> nil then
        FGameManager.GetGuiBaseControl.FMiniMap.FChanged := False;
    end;
    if FRender <> nil then
      FRender.FRenderTree.Sub_005DC74C;
    Sub_007179A4(FClipCursor);
  except
    debug.Sub_008CECB0('OnException: Resize');
    OC3Diag.DiagHandled('OnException: Resize');   { PORT: details to the session log }
    Sub_0071749C;
  end;
end;

procedure TXProject.Sub_007174C4(Sender: TObject);
var
  V: Integer;
begin
  V := TOSWProgressStream(Sender).Sub_004A1810;
  if V > TXProgressBar(GetRenderTree.FProgressBar).FPosition then
    if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(0, TOSWProgressStream(Sender).Sub_004A1810) then
      if GetRenderTree.FScene.FCurrentBuffer <> nil then
      begin
        FViewer.Sub_0057D060;
        Sub_00718044;
      end;
end;

procedure TXProject.Sub_0071749C;
begin
  if (FRender <> nil) and (FRender.FScene <> nil) then
    FRender.FScene.Sub_004CFF0C;
end;

procedure TXProject.Sub_00717534(Sender: TObject);
begin
  if TXProgressBar(GetRenderTree.FProgressBar).FPosition < TXMapGenerator(Sender).FProgress then
    if TXProgressBar(GetRenderTree.FProgressBar).Sub_00769D0C(0, TXMapGenerator(Sender).FProgress) and
      (GetRenderTree.FScene.FCurrentBuffer <> nil) then
    begin
      FViewer.Sub_0057D060;
      Sub_00718044;
    end;
end;

procedure TXProject.Sub_007175F0(var Height: Single; X, Z: Single);
begin
  Height := GetTerrain.Sub_0080FFE0(X, -Z);
end;

procedure TXProject.Sub_00717620(var V: TVector);
var
  Cam: TXCamera;
  P: TAffineVector;
  Start, Dir, Flat, Tmp, Scaled: TVector;
  F: Single;
begin
  Cam := GetCamera;
  P := Sub_00716420(FMouseX, FMouseY);
  Start := Cam.Sub_004CA428;
  Start[2] := -Start[2];
  Tmp := OSWGeometry.Sub_004A21C8(P, 0);
  OSWGeometry.Sub_004A257C(Tmp, Start, Dir);
  OSWGeometry.Sub_004A3418(Dir);
  if XDMScript.Sub_00705944.F4C.GetTerrain.Sub_004CA8F4(Start, Dir, @V, nil) then   { VMT +64 RayCastIntersect }
    V[2] := -V[2]
  else
  begin
    V[2] := -V[2];
    OSWGeometry.Sub_004A257C(V, Cam.Sub_004CA428, Flat);
    Flat[1] := 0;
    OSWGeometry.Sub_004A3418(Flat);
    F := XMath.Sub_005103E0(OSWGeometry.Sub_004A215C(Cam.Sub_004CA428), OSWGeometry.Sub_004A215C(V));
    F := F / OSWGeometry.Sub_004A29E8(Dir, Flat);
    Scaled := OSWGeometry.Sub_004A36CC(Dir, F);
    OSWGeometry.Sub_004A238C(Cam.Sub_004CA428, Scaled, Tmp);
    V := Tmp;
  end;
end;

procedure TXProject.Sub_0071777C;
var
  M: TObject;
begin
  if FCadencer.Enabled then
    Exit;
  M := FSoundManager.GetActiveManager;
  if M <> nil then
  begin
    OSWSound.Sub_005167D8(FSoundManager.GetActiveManager, 2, 1, FSoundGroupMute[0]);
    OSWSound.Sub_005167D8(FSoundManager.GetActiveManager, 1, 1, FSoundGroupMute[1]);
    OSWSound.Sub_005167D8(FSoundManager.GetActiveManager, 0, 1, FSoundGroupMute[2]);
    OSWSound.Sub_005167D8(FSoundManager.GetActiveManager, 4, 1, FSoundGroupMute[3]);
    OSWSound.Sub_005167D8(FSoundManager.GetActiveManager, 3, 1, FSoundGroupMute[4]);
  end;
  FCadencer.Enabled := True;
  Sub_007179A4(FClipCursor);
end;

procedure TXProject.Sub_00717840;
begin
  if not FCadencer.Enabled then
    Exit;
  if FSoundManager.GetActiveManager <> nil then
  begin
    FSoundGroupMute[0] := Ord(OSWSound.Sub_005167B8(FSoundManager.GetActiveManager, 2, 1));
    FSoundGroupMute[1] := Ord(OSWSound.Sub_005167B8(FSoundManager.GetActiveManager, 1, 1));
    FSoundGroupMute[2] := Ord(OSWSound.Sub_005167B8(FSoundManager.GetActiveManager, 0, 1));
    FSoundGroupMute[3] := Ord(OSWSound.Sub_005167B8(FSoundManager.GetActiveManager, 4, 1));
    FSoundGroupMute[4] := Ord(OSWSound.Sub_005167B8(FSoundManager.GetActiveManager, 3, 1));
    OSWSound.Sub_005167D8(FSoundManager.GetActiveManager, 2, 1, 1);
    OSWSound.Sub_005167D8(FSoundManager.GetActiveManager, 1, 1, 1);
    OSWSound.Sub_005167D8(FSoundManager.GetActiveManager, 0, 1, 1);
    OSWSound.Sub_005167D8(FSoundManager.GetActiveManager, 4, 1, 1);
    OSWSound.Sub_005167D8(FSoundManager.GetActiveManager, 3, 1, 1);
  end;
  FCadencer.Enabled := False;
  Sub_007179A4(False);
end;

procedure TXProject.Sub_007179A4(Clip: Boolean);
begin
  if Clip and (FViewer <> nil) and (FViewer.GetForm <> nil) then
  begin
    FClipRect := FViewer.GetForm.ClientRect;
    FClipRect.TopLeft := FViewer.GetForm.ClientToScreen(FClipRect.TopLeft);
    FClipRect.BottomRight := FViewer.GetForm.ClientToScreen(FClipRect.BottomRight);
    Windows.ClipCursor(@FClipRect);
  end
  else
    Windows.ClipCursor(nil);
end;

procedure TXProject.Sub_00717A74(Value: Boolean);
begin
  if FPlayers <> nil then
    FPlayers.Sub_0078FAB8(Value);
end;

procedure TXProject.Sub_00717A84(Value: Boolean);
begin
  if (FRender <> nil) and (FRender.FRenderTree <> nil) and (FRender.FRenderTree.FGuiBaseControl <> nil) then
    TXBaseControl(FRender.FRenderTree.FGuiBaseControl).Sub_0076B884(Value);
end;

procedure TXProject.Sub_00717B14;
begin
  Sub_00717A74(False);
  Sub_00717A84(False);
end;

procedure TXProject.Sub_00717B2C;
begin
  Sub_00717A74(FUseMultithreadedMode and FUseProgressPlayersThread and (FMode <> pmNone)
    and not SyncGuardOn[sgPlanAtOnce]);              { PORT: PlanAtOnce, a round of the players in every frame }
  Sub_00717A84(FUseMultithreadedMode and FUseProgressControlThread and (FMode = pmRun));
end;

procedure TXProject.Sub_00717B7C;
begin
  if FMap.FWorld.Sub_007D761C <= 0 then
    Exit;
  FMap.FWorld.Sub_007D75B8;
end;

{ screen mode: 1 bordered window, 2 borderless window (screen size when coming from fullscreen with a changed
  resolution), 3 fullscreen. The form event at +$F8 (Delphi 7 TControl, taken as OnResize) is held off and called
  once after the switch. }
procedure TXProject.Sub_00717B9C(Value: Byte);
var
  Ev: TNotifyEvent;
  FromFull: Boolean;
begin
  if (FViewer = nil) or (FViewer.GetForm = nil) then
    Exit;
  if (Value <> 0) and (Value <> Ord(FResource.FDisplayMode)) then
  begin
    Ev := FViewer.GetForm.OnResize; { native reads the form's OnResize field (+$F8/+$FC) directly }
    FViewer.GetForm.OnResize := nil;
    FViewer.SetHandle(0);
    FromFull := (Ord(FResource.FDisplayMode) = 3) and FViewer.FFullScreen.FField66;
    if Value = 1 then
    begin
      FViewer.GetForm.BorderStyle := bsSizeable;
      FViewer.GetForm.BorderIcons := [biSystemMenu, biMinimize, biMaximize];
      FViewer.SetViewerMode(1);
    end
    else if Value = 2 then
    begin
      FViewer.GetForm.BorderStyle := bsNone;
      FViewer.GetForm.BorderIcons := [];
      FViewer.SetViewerMode(1);
      if FromFull then
        FViewer.GetForm.SetBounds(0, 0, Screen.Width, Screen.Height);
    end
    else if Value = 3 then
    begin
      FViewer.GetForm.BorderStyle := bsNone;
      FViewer.GetForm.BorderIcons := [];
      FViewer.FFullScreen.SetForm(FViewer.GetForm);
      FViewer.SetViewerMode(2);
    end;
    FViewer.SetHandle(FViewer.GetForm.Handle);
    FViewer.GetForm.OnResize := Ev;
    Ev(FViewer.GetForm); { native calls the saved method unchecked }
    if FRender <> nil then
      FRender.FRenderTree.FPHDR.Sub_005D1EE8;
  end;
  FResource.FDisplayMode := TXDisplayMode(Value);
end;

{ info panels of the render tree (+$124, +$128, +$12C; +$130 and +$134 only while the record manager runs
  +$1C); a panel being shown gets the first font of the resource. }
procedure TXProject.Sub_00717D8C(A, B, C, D, E: Boolean);
var
  T: TXRenderTree;

  procedure ShowPanel(Panel: TOSWBaseSceneObject; Show: Boolean);
  begin
    if Panel.FVisible <> Show then
    begin
      if Show and (FResource.FFontCollection.Count > 0) then
        TOSWBaseGuiTextControl(Panel).Sub_0086BF38(FResource.FFontCollection.Sub_005A4860(0).FFont);   { VMT +138 }
      Panel.SetVisible(Show);
    end;
  end;

begin
  if (FRender = nil) or (FRender.FRenderTree = nil) then
    Exit;
  T := FRender.FRenderTree;
  ShowPanel(T.FPerfView, A);
  ShowPanel(T.FPerfViewRender, B);
  ShowPanel(T.FPerfViewProgress, C);
  if (D or E) and (FRecordManager.FMode <> 0) then
    T.Sub_005DC5A4;
  if T.FPerfViewLanSend <> nil then
  begin
    if D and (FResource.FFontCollection.Count > 0) then
      TOSWBaseGuiTextControl(T.FPerfViewLanSend).Sub_0086BF38(FResource.FFontCollection.Sub_005A4860(0).FFont);
    T.FPerfViewLanSend.SetVisible(D and (FRecordManager.FMode <> 0));
  end;
  if T.FPerfViewLanRecv <> nil then
  begin
    if E and (FResource.FFontCollection.Count > 0) then
      TOSWBaseGuiTextControl(T.FPerfViewLanRecv).Sub_0086BF38(FResource.FFontCollection.Sub_005A4860(0).FFont);
    T.FPerfViewLanRecv.SetVisible(E and (FRecordManager.FMode <> 0));
  end;
end;

procedure TXProject.Sub_00717F94;
const
  cKB: Single = 1024.0;   { 0x718018 }
var
  T: TXRenderTree;
begin
  if (FRender <> nil) and (FRender.FRenderTree <> nil) then
  begin
    T := FRender.FRenderTree;
    if T.FPerfViewLanSend <> nil then
      TXPerfView(T.FPerfViewLanSend).Sub_005BB744(PInt64(@FRecordManager.BytesSent)^ / cKB);
    if T.FPerfViewLanRecv <> nil then
      TXPerfView(T.FPerfViewLanRecv).Sub_005BB744(PInt64(@FRecordManager.BytesReceived)^ / cKB);
  end;
  PInt64(@FRecordManager.BytesSent)^ := 0;
  PInt64(@FRecordManager.BytesReceived)^ := 0;
end;

procedure TXProject.Sub_0071801C(const FileName: AnsiString);
begin
  XDMScript.Sub_00705944.Sub_0070ACA0(FileName);
end;

procedure TXProject.Sub_00718030(const FileName: AnsiString);
begin
  XDMScript.Sub_00705944.Sub_0070AD40(FileName);
end;

procedure TXProject.Sub_00718044;
begin
  if Application = nil then
    Exit;
  OSWCadencer.ProcessQueuedMessages;        { PORT: VCL semantics, see there }
  OSWCrossPlatform.Sub_00891628(1);
end;

function TXProject.Sub_00718068: AnsiString;
var
  I, B: Integer;
  A: Pointer;
begin
  Result := '';
  for I := 0 to FMachineLibrary.Sub_0056A934 - 1 do
    Result := Result + FMachineLibrary.Sub_0056A8A0(I).Sub_0086461C;
  A := XDMScript.Sub_00705944.F94.F4C;
  B := XDMScript.Sub_00705944.F94.F5C;
  Result := Result + XHash.Sub_006BE410(A, B);
  Result := XHash.Sub_006BE484(Result);
end;

function TXProject.Sub_00718138: AnsiString;
var
  I: Integer;
begin
  Result := '';
  for I := 0 to FMachineLibrary.Sub_0056A934 - 1 do
    Result := Result + FMachineLibrary.Sub_0056A8A0(I).Sub_008646D8;
  Result := Result + XHash.Sub_006BE484(XDMScript.Sub_00705944.F90);
  Result := XHash.Sub_006BE484(Result);
end;

function TXProject.Sub_007181F0: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FMachineLibrary.Sub_0056A934 - 1 do
    Result := Result + FMachineLibrary.Sub_0056A8A0(I).Sub_008645B4;
  Result := Result + XDMScript.Sub_00705944.F94.F5C;
end;

function TXProject.Sub_00718234: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FMachineLibrary.Sub_0056A934 - 1 do
    Result := Result + FMachineLibrary.Sub_0056A8A0(I).Sub_008645E8;
  Result := Result + Length(XDMScript.Sub_00705944.F90);
end;

function TXProject.Sub_0071827C: Integer;
begin
  Result := XDMScript.Sub_00705944.F94.F5C;
end;

function TXProject.Sub_0071828C: Integer;
begin
  Result := Length(XDMScript.Sub_00705944.F90);
end;

function TXProject.Sub_007182A0: Boolean;
begin
  Result := XDMScript.Sub_00705944.FFA;
end;

procedure TXProject.Sub_007182AC;
begin
  XDMScript.Sub_00705944.FFA := False;
end;

initialization
  { $0071830C }
  G_008FA50C := 0;
  { PORT: the game reads the version resource of its own exe, else of 'editor.exe'. The port's exe has none; saves,
    replays and LAN sessions carry the version of the game the port is compatible with }
  if not OSWCrossPlatform.Sub_00891E10(Application.ExeName, G_008FA504) then
    G_008FA504 := cOriginalBuild;

finalization
  { $007182BC: clears G_008FA510, G_00905140, G_008FA504 }
  G_008FA510 := '';
  G_00905140 := '';
  G_008FA504 := '';

end.

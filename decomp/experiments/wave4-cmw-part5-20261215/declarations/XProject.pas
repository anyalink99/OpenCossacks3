unit XProject;

interface

uses
  Windows, Types, Classes, Graphics, Wave4Base, XViewer, XRenderer, XPlayer;

type
  TXProject = class(TComponent)
  public
    FScreenCursor: TPoint;
    FProjectName: AnsiString;
    FStartMapFile: AnsiString;
    FMapScriptName: AnsiString;
    FMapScriptState: AnsiString;
    FPatternPlayerName: AnsiString;
    FMachineLibrary: TXStateMachineLibrary;
    Resources: TXResource;
    FViewer: TXViewer;
    FRenderer: TXRender;
    FMap: TXMap;
    FPlayers: TXPlayers;
    FEditManager: TXEditManager;
    FGameManager: TXGameManager;
    FRecordManager: TXRecordManager;
    FCadencer: TOSWCadencer;
    FProjectMode: TXProjectMode;
    FProjectFileName: AnsiString;
    FResourceFileName: AnsiString;
    FVersion: AnsiString;
    FCoreVersion: Integer;
    FSoundManager: TXSoundManager;
    FMouseScreenDeltaX: Integer;
    FMouseScreenDeltaY: Integer;
    FMouseX: Integer;
    FMouseY: Integer;
    FPreviousMouseX: Integer;
    FPreviousMouseY: Integer;
    FPreviousMousePlane: TVector;
    FMousePlane: TVector;
    FMouseTerrainPosition: TAffineVector;
    FMouseShift: TShiftState;
    FDeltaTime: Double;
    Time: Double;
    FMouseDownPending: Boolean;
    FMouseUpPending: Boolean;
    FLoadMapNeeded: Boolean;
    FPendingMapFile: AnsiString;
    FCloseQuery: Boolean;
    FRegenerateMapNeeded: Boolean;
    FMapRequestFileName: AnsiString;
    FMapRequestZoneName: AnsiString;
    FMapRequestPresetName: AnsiString;
    FMapRequestWidth: Integer;
    FMapRequestHeight: Integer;
    FMapRequestCount: Integer;
    FMapRequestSeed: Int64;
    FMapRequestSeasonSetIndex: Integer;
    FMapRequestSeasonIndex: Integer;
    FMapRequestWaterIndex: Integer;
    FMapRequestInfoFile: AnsiString;
    FMapRequestTriggerFile: AnsiString;
    FMapRequestSoundVolumesFile: AnsiString;
    FMapRequestAmbientSoundsFile: AnsiString;
    FMapRequestMachineFile: AnsiString;
    FMapRequestMachineState: AnsiString;
    FMapRequestGuiFile: AnsiString;
    FMapRequestGuiState: AnsiString;
    FMapRequestLightName: AnsiString;
    FMapRequestCastleType: AnsiString;
    FMapRequestBorder: Boolean;
    FMapRequestPostState: AnsiString;
    FResetMapNeeded: Boolean;
    FResetMapWidth: Integer;
    FResetMapHeight: Integer;
    FResetMapSurface: Integer;
    FReloadProjectNeeded: Boolean;
    FWallConstructor: TXWallConstructor;
    FMouseMoved: Boolean;
    FMouseDownPosition: TPoint;
    FMouseUpPosition: TPoint;
    FInvokeMouseMove: Boolean;
    FPreviousCameraPosition: TVector;
    FUserProfile: TXUserProfile;
    FMapSnapshot: TBitmap;
    FCurrentGameMapType: TXGameMapType;
    FBuildVersion: AnsiString;
    FMusicPaused: Boolean;
    FAmbientPaused: Boolean;
    FSFXPaused: Boolean;
    FVoicePaused: Boolean;
    FInterfacePaused: Boolean;
    FUseLocalDataDirectory: Boolean;
    FMapGen: TXMapGenerator;
    FDecalSetManager: TXDecalSetManager;
    FGlobalMapGen: TXGlobalMapGenerator;
    FRayCastObjects: TPersistentObjectList;
    FUseZLib: Boolean;
    FFormatMap: Integer;
    FClipRect: TRect;
    FClipCursor: Boolean;
    FUseMultithreadedMode: Boolean;
    FUseProgressPlayersThread: Boolean;
    FUseProgressControlThread: Boolean;
  end;

implementation

end.

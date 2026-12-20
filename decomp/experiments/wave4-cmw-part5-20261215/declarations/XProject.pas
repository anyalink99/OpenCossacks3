unit XProject;

interface

uses
  Windows, Types, Classes, Graphics, Wave4Base, XViewer, XRenderer, XPlayer;

type
  TXProject = class(TComponent)
  public
    FField0750: TPoint;
    FProjectName: AnsiString;
    FStartMapFile: AnsiString;
    FField0461: AnsiString;
    FField0462: AnsiString;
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
    FField0656: TXProjectMode;
    FField0655: AnsiString;
    FResourceFileName: AnsiString;
    FVersion: AnsiString;
    FField0181: Integer;
    FSoundManager: TXSoundManager;
    FField0485: Integer;
    FField0486: Integer;
    FMouseX: Integer;
    FMouseY: Integer;
    FField0629: Integer;
    FField0630: Integer;
    FField0628: TVector;
    FField0484: TVector;
    FField0488: TAffineVector;
    FField0487: TShiftState;
    FDeltaTime: Double;
    Time: Double;
    FField0480: Boolean;
    FField0490: Boolean;
    FLoadMapNeeded: Boolean;
    FField0592: AnsiString;
    FCloseQuery: Boolean;
    FRegenerateMapNeeded: Boolean;
    FField0443: AnsiString;
    FField0460: AnsiString;
    FField0452: AnsiString;
    FField0459: Integer;
    FField0446: Integer;
    FField0442: Integer;
    FField0455: Int64;
    FField0454: Integer;
    FField0453: Integer;
    FField0458: Integer;
    FField0447: AnsiString;
    FField0457: AnsiString;
    FField0456: AnsiString;
    FField0439: AnsiString;
    FField0449: AnsiString;
    FField0450: AnsiString;
    FField0444: AnsiString;
    FField0445: AnsiString;
    FField0448: AnsiString;
    FField0441: AnsiString;
    FField0440: Boolean;
    FField0451: AnsiString;
    FField0700: Boolean;
    FField0702: Integer;
    FField0699: Integer;
    FField0701: Integer;
    FReloadProjectNeeded: Boolean;
    FWallConstructor: TXWallConstructor;
    FField0483: Boolean;
    FField0481: TPoint;
    FField0491: TPoint;
    FInvokeMouseMove: Boolean;
    FField0621: TVector;
    FUserProfile: TXUserProfile;
    FField0463: TBitmap;
    FField0187: TXGameMapType;
    FBuildVersion: AnsiString;
    FField0515: Boolean;
    FField0104: Boolean;
    FField0768: Boolean;
    FField1012: Boolean;
    FField0395: Boolean;
    FField0983: Boolean;
    FMapGen: TXMapGenerator;
    FDecalSetManager: TXDecalSetManager;
    FGlobalMapGen: TXGlobalMapGenerator;
    FField0675: TPersistentObjectList;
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

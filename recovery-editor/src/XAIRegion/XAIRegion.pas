unit XAIRegion;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWMisc, OSWPersistentClasses, OSWVectorLists, OSWSerializer, OSWCadencer, XSpacePartition, dsBase,
  XStateMachine, XGameObject, XDateTimeManager, XGroup, XPlayer, OSWVectorTypes;

type
  TXAIRegion = class;
  TXAIRegions = class;
  TXAIRegionManager = class;
  TXAIRegionScanMode = (airsmGameObjects, airsmGroups);

  { InstanceSize 116 }
  TXAIRegion = class(TCollectionItem)
  public
    FName: string; // +C
    FEnabled: Boolean; // +10
    FMinX: Single; // +14
    FMinY: Single; // +18
    FMaxX: Single; // +1C
    FMaxY: Single; // +20
    FMinXIndex: Integer; // +24
    FMinYIndex: Integer; // +28
    FMaxXIndex: Integer; // +2C
    FMaxYIndex: Integer; // +30
    FObjects: TPersistentObjectList; // +34
    FGroups: TPersistentObjectList; // +38
    FGroupCounts: TIntegerList; // +3C
    FStateMachine: TXStateMachine; // +40
    FScanObjects: Boolean; // +44
    FInterval: Integer; // +48
    FDeltaTime: Single; // +4C
    FScanPlayer: TXPlayer; // +50
    FScanPlayerName: string; // +54
    FOnInclude: string; // +58
    FOnDeclude: string; // +5C
    FOnNotify: string; // +60
    FIncludeFunc: TDSBaseObject; // +64
    FDecludeFunc: TDSBaseObject; // +68
    FExecuteAsFunc: Boolean; // +6C
    FScanMode: TXAIRegionScanMode; // +6D
    FUseCollision: Boolean; // +6E
    FUseScanPlayer: Boolean; // +6F
    FUseInitialized: Boolean; // +70
    FUsePlayableObj: Boolean; // +71
    FUseVisible: Boolean; // +72
    function GetObject(Index: Integer): TXGameObject; // @008D7D74
    function GetGroup(A0: Integer): TXGroup; // @008D7D90
    procedure SetStateMachine(Value: TXStateMachine); // @008D7DAC
    function GetSpacePartition: TXSpacePartition; // @008D7DB8
    function GetPlayers: TXPlayers; // @008D7DCC
    function GetDateTimeManager: TXDateTimeManager; // @008D7DE0
    function GetOnProgress: string; // @008D7E00
    procedure SetOnProgress(const Value: string); // @008D7E14
    function GetScanPlayer: TXPlayer; // @008D7E20
    procedure SetScanPlayer(Value: TXPlayer); // @008D7E5C
    procedure SetScanPlayerName(const Value: string); // @008D7E88
    constructor Create(Collection: TCollection); override; // @008D7EA0
    destructor Destroy; override; // @008D8034
    procedure Assign(Source: TPersistent); override; // @008D8098
    procedure SaveToStream(Stream: TStream; Version: Integer); // @008D81F8
    procedure LoadFromStream(Stream: TStream; Index: Integer); // @008D8384
    procedure FromParserStruct(Node: TOSWParserStruct); // @008D85CC
    procedure ToParserStruct(Node: TOSWParserStruct); // @008D8AE8
    procedure SetOnInclude(const Value: string); // @008D8E50
    procedure SetOnDeclude(const Value: string); // @008D8E84
    procedure SetMaxX(Value: Single); // @008D8EB8
    procedure SetMaxY(Value: Single); // @008D8ED8
    procedure SetMinX(Value: Single); // @008D8EF8
    procedure SetMinY(Value: Single); // @008D8F18
    procedure SetRectangle(X0, Y0, X1, Y1: Single); // @008D8F38
    procedure ClearObjects; // @008D9070
    function CountObjects: Integer; // @008D9084
    function AddObject(Obj: TXGameObject; CheckExisting: Boolean): Boolean; // @008D908C
    function DeleteObject(Index: Integer): Boolean; // @008D90F0
    procedure ClearGroups; // @008D9148
    function CountGroups: Integer; // @008D9160
    function AddGroup(Group: TXGroup): Boolean; // @008D9168
    function DeleteGroup(Index: Integer): Boolean; overload; // @008D91C8
    function DeleteGroup(Group: TXGroup): Boolean; overload; // @008D9228
    procedure PrepareState(Obj: TXGameObject); // @008D9250
    procedure DoOnInclude(Obj: TXGameObject); // @008D9358
    procedure DoOnDeclude(Obj: TXGameObject); // @008D9438
    procedure DoOnNotify(Obj: TXGameObject); // @008D94F4
    procedure ExecInclude(Obj: TXGameObject); // @008D9524
    procedure ExecDeclude(Obj: TXGameObject); // @008D9558
    function IsCompatible(Child: TXSpaceChild): Boolean; // @008D958C
    procedure DoUpdateObject(Obj: TXGameObject; Notify: Boolean); // @008D9610
    procedure DoOnChange(Child: TXSpaceChild; OldLeft, OldTop, OldRight, OldBottom: Integer); // @008D9710
    procedure DoScanObjects(B1, B2: Boolean); // @008D98B8
    procedure DoProgress(const progressTime: TProgressTimes); // @008D9AD0
    function GetObjectExists(const A0: string): Boolean; overload; // @008D9B48
    function GetObjectExists(const PlayerName, Name: string): Boolean; overload; // @008D9B60
    function GetObjectIndex(const Name: string): Integer; overload; // @008D9B7C
    function GetObjectIndex(const PlayerName, ObjectName: string): Integer; overload; // @008D9BAC
    function GetObjectIndex(Player: TXPlayer): Integer; overload; // @008D9C68
    function GetGroupExists(const Name: string): Boolean; overload; // @008D9C9C
    function GetGroupExists(const PlayerName, Name: string): Boolean; overload; // @008D9CB4
    function GetGroupIndex(const Name: string): Integer; overload; // @008D9CD0
    function GetGroupIndex(const PlayerName, GroupName: string): Integer; overload; // @008D9D00
    function GetGroupIndex(Player: TXPlayer): Integer; overload; // @008D9D80
    procedure CorrectMinmax;
    property Name: string read FName write FName;
    property Enabled: Boolean read FEnabled write FEnabled;
    property MinX: Single read FMinX write SetMinX;
    property MinY: Single read FMinY write SetMinY;
    property MaxX: Single read FMaxX write SetMaxX;
    property MaxY: Single read FMaxY write SetMaxY;
    property MinXIndex: Integer read FMinXIndex;
    property MinYIndex: Integer read FMinYIndex;
    property MaxXIndex: Integer read FMaxXIndex;
    property MaxYIndex: Integer read FMaxYIndex;
    property ScanObjects: Boolean read FScanObjects write FScanObjects;
    property OnProgress: string read GetOnProgress write SetOnProgress;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property Interval: Integer read FInterval write FInterval;
    property DeltaTime: Single read FDeltaTime write FDeltaTime;
    property SpacePartition: TXSpacePartition read GetSpacePartition;
    property Players: TXPlayers read GetPlayers;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property ScanPlayer: TXPlayer read FScanPlayer write SetScanPlayer;
    property ScanPlayerName: string read FScanPlayerName write SetScanPlayerName;
    property ScanMode: TXAIRegionScanMode read FScanMode write FScanMode;
    property OnInclude: string read FOnInclude write SetOnInclude;
    property OnDeclude: string read FOnDeclude write SetOnDeclude;
    property OnNotify: string read FOnNotify write FOnNotify;
    property ExecuteAsFunc: Boolean read FExecuteAsFunc write FExecuteAsFunc;
    property UseCollision: Boolean read FUseCollision write FUseCollision;
    property UseScanPlayer: Boolean read FUseScanPlayer write FUseScanPlayer;
    property UseInitialized: Boolean read FUseInitialized write FUseInitialized;
    property UsePlayableObj: Boolean read FUsePlayableObj write FUsePlayableObj;
    property UseVisible: Boolean read FUseVisible write FUseVisible;
    property Group[A0: Integer]: TXGroup read GetGroup; // ?
    property DecludeFunc: TDSBaseObject read FDecludeFunc write FDecludeFunc; // ?
    property GroupCounts: TIntegerList read FGroupCounts write FGroupCounts; // ?
    property Groups: TPersistentObjectList read FGroups write FGroups;
    property IncludeFunc: TDSBaseObject read FIncludeFunc write FIncludeFunc; // ?
    property Objects: TPersistentObjectList read FObjects write FObjects;
  end;

  { InstanceSize 28 }
  TXAIRegions = class(TCollection)
  public
    FAIRegionManager: TXAIRegionManager; // +18
    procedure SetItems(Index: Integer; AAIRegion: TXAIRegion);
    function GetItems(Index: Integer): TXAIRegion; // @008D9E50
    constructor Create; // @008D9E78
    destructor Destroy; override; // @008D9EB8
    function Add: TXAIRegion; // @008D9F0C
    function FindName(const Name: string): TXAIRegion; // @008D9F24
    procedure ResetFunctionAddress; // @008D9F78
    procedure SaveToStream(Stream: TStream; Version: Integer); // @008D9FB4
    procedure LoadFromStream(Stream: TStream; Version: Integer); // @008DA014
    procedure FromParserStruct(Node: TOSWParserStruct); // @008DA068
    procedure ToParserStruct(Node: TOSWParserStruct); // @008DA0D8
    property AIRegionManager: TXAIRegionManager read FAIRegionManager write FAIRegionManager;
    property Items[Index: Integer]: TXAIRegion read GetItems; default;
  end;

  { InstanceSize 76 }
  TXAIRegionManager = class(TOSWUpdateAbleComponent)
  public
    FEnabled: Boolean; // +30
    FAIRegions: TXAIRegions; // +34
    FCadencer: TOSWCadencer; // +38
    FPlayers: TXPlayers; // +3C
    FSpacePartition: TXSpacePartition; // +40
    FCurrentAIRegion: TXAIRegion; // +44
    FCurrentIncludeEv: Boolean; // +48
    procedure SetCadencer(Value: TOSWCadencer); // @008DA14C
    constructor Create(AOwner: TComponent); override; // @008DA178
    destructor Destroy; override; // @008DA1E0
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @008DA210
    procedure SaveToStream(Stream: TStream; Version: Integer); // @008DA248
    procedure LoadFromStream(Stream: TStream; Version: Integer); // @008DA278
    procedure SaveToTextFile(const FileName: string); // @008DA2A8
    procedure LoadFromTextFile(const FileName: string); // @008DA2F0
    procedure FromParserStruct(Node: TOSWParserStruct); // @008DA348
    procedure ToParserStruct(Node: TOSWParserStruct); // @008DA3A4
    procedure SetSpacePartition(Value: TXSpacePartition); // @008DA3FC
    procedure DoOnChange(Child: TXSpaceChild; OldLeft, OldTop, OldRight, OldBottom: Integer); // @008DA418
    procedure DoGameObjectDelete(Obj: TXGameObject); // @008DA47C
    procedure DoUpdateObject(Obj: TXGameObject; Notify: Boolean); // @008DA4CC
    procedure DoScanObjects; // @008DA508
    property Players: TXPlayers read FPlayers write FPlayers;
    property SpacePartition: TXSpacePartition read FSpacePartition write SetSpacePartition;
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
    property Enabled: Boolean read FEnabled write FEnabled;
    property AIRegions: TXAIRegions read FAIRegions;
    property CurrentAIRegion: TXAIRegion read FCurrentAIRegion;
    property CurrentIncludeEv: Boolean read FCurrentIncludeEv;
  end;

var
  ctXAIRegionScanMode: array[TXAIRegionScanMode] of string; // @00A2EBB0

function AIRegionScanModeToString(AAIRegionScanMode: TXAIRegionScanMode): string; // @008D7D20
function StringToAIRegionScanMode(const S: string): TXAIRegionScanMode; // @008D7D3C
function IsPointInRect(Index, Index2, MinX, MinY, MaxX, MaxY: Integer): Boolean; // @008D7D54

implementation

function TXAIRegion.GetObject(Index: Integer): TXGameObject; {@008D7D74}
begin
end;

function TXAIRegion.GetGroup(A0: Integer): TXGroup; {@008D7D90}
begin
end;

procedure TXAIRegion.SetStateMachine(Value: TXStateMachine); {@008D7DAC}
begin
end;

function TXAIRegion.GetSpacePartition: TXSpacePartition; {@008D7DB8}
begin
end;

function TXAIRegion.GetPlayers: TXPlayers; {@008D7DCC}
begin
end;

function TXAIRegion.GetDateTimeManager: TXDateTimeManager; {@008D7DE0}
begin
end;

function TXAIRegion.GetOnProgress: string; {@008D7E00}
begin
end;

procedure TXAIRegion.SetOnProgress(const Value: string); {@008D7E14}
begin
end;

function TXAIRegion.GetScanPlayer: TXPlayer; {@008D7E20}
begin
end;

procedure TXAIRegion.SetScanPlayer(Value: TXPlayer); {@008D7E5C}
begin
end;

procedure TXAIRegion.SetScanPlayerName(const Value: string); {@008D7E88}
begin
end;

constructor TXAIRegion.Create(Collection: TCollection); {@008D7EA0}
begin
end;

destructor TXAIRegion.Destroy; {@008D8034}
begin
end;

procedure TXAIRegion.Assign(Source: TPersistent); {@008D8098}
begin
end;

procedure TXAIRegion.SaveToStream(Stream: TStream; Version: Integer); {@008D81F8}
begin
end;

procedure TXAIRegion.LoadFromStream(Stream: TStream; Index: Integer); {@008D8384}
begin
end;

procedure TXAIRegion.FromParserStruct(Node: TOSWParserStruct); {@008D85CC}
begin
end;

procedure TXAIRegion.ToParserStruct(Node: TOSWParserStruct); {@008D8AE8}
begin
end;

procedure TXAIRegion.SetOnInclude(const Value: string); {@008D8E50}
begin
end;

procedure TXAIRegion.SetOnDeclude(const Value: string); {@008D8E84}
begin
end;

procedure TXAIRegion.SetMaxX(Value: Single); {@008D8EB8}
begin
end;

procedure TXAIRegion.SetMaxY(Value: Single); {@008D8ED8}
begin
end;

procedure TXAIRegion.SetMinX(Value: Single); {@008D8EF8}
begin
end;

procedure TXAIRegion.SetMinY(Value: Single); {@008D8F18}
begin
end;

procedure TXAIRegion.SetRectangle(X0, Y0, X1, Y1: Single); {@008D8F38}
begin
end;

procedure TXAIRegion.ClearObjects; {@008D9070}
begin
end;

function TXAIRegion.CountObjects: Integer; {@008D9084}
begin
end;

function TXAIRegion.AddObject(Obj: TXGameObject; CheckExisting: Boolean): Boolean; {@008D908C}
begin
end;

function TXAIRegion.DeleteObject(Index: Integer): Boolean; {@008D90F0}
begin
end;

procedure TXAIRegion.ClearGroups; {@008D9148}
begin
end;

function TXAIRegion.CountGroups: Integer; {@008D9160}
begin
end;

function TXAIRegion.AddGroup(Group: TXGroup): Boolean; {@008D9168}
begin
end;

function TXAIRegion.DeleteGroup(Index: Integer): Boolean; {@008D91C8}
begin
end;

function TXAIRegion.DeleteGroup(Group: TXGroup): Boolean; {@008D9228}
begin
end;

procedure TXAIRegion.PrepareState(Obj: TXGameObject); {@008D9250}
begin
end;

procedure TXAIRegion.DoOnInclude(Obj: TXGameObject); {@008D9358}
begin
end;

procedure TXAIRegion.DoOnDeclude(Obj: TXGameObject); {@008D9438}
begin
end;

procedure TXAIRegion.DoOnNotify(Obj: TXGameObject); {@008D94F4}
begin
end;

procedure TXAIRegion.ExecInclude(Obj: TXGameObject); {@008D9524}
begin
end;

procedure TXAIRegion.ExecDeclude(Obj: TXGameObject); {@008D9558}
begin
end;

function TXAIRegion.IsCompatible(Child: TXSpaceChild): Boolean; {@008D958C}
begin
end;

procedure TXAIRegion.DoUpdateObject(Obj: TXGameObject; Notify: Boolean); {@008D9610}
begin
end;

procedure TXAIRegion.DoOnChange(Child: TXSpaceChild; OldLeft, OldTop, OldRight, OldBottom: Integer); {@008D9710}
begin
end;

procedure TXAIRegion.DoScanObjects(B1, B2: Boolean); {@008D98B8}
begin
end;

procedure TXAIRegion.DoProgress(const progressTime: TProgressTimes); {@008D9AD0}
begin
end;

function TXAIRegion.GetObjectExists(const A0: string): Boolean; {@008D9B48}
begin
end;

function TXAIRegion.GetObjectExists(const PlayerName, Name: string): Boolean; {@008D9B60}
begin
end;

function TXAIRegion.GetObjectIndex(const Name: string): Integer; {@008D9B7C}
begin
end;

function TXAIRegion.GetObjectIndex(const PlayerName, ObjectName: string): Integer; {@008D9BAC}
begin
end;

function TXAIRegion.GetObjectIndex(Player: TXPlayer): Integer; {@008D9C68}
begin
end;

function TXAIRegion.GetGroupExists(const Name: string): Boolean; {@008D9C9C}
begin
end;

function TXAIRegion.GetGroupExists(const PlayerName, Name: string): Boolean; {@008D9CB4}
begin
end;

function TXAIRegion.GetGroupIndex(const Name: string): Integer; {@008D9CD0}
begin
end;

function TXAIRegion.GetGroupIndex(const PlayerName, GroupName: string): Integer; {@008D9D00}
begin
end;

function TXAIRegion.GetGroupIndex(Player: TXPlayer): Integer; {@008D9D80}
begin
end;

procedure TXAIRegion.CorrectMinmax;
var
  Temp, X1, Y1, X2, Y2: Single;
  Swapped: Boolean;
begin
  X1 := FMinX;
  Y1 := FMinY;
  X2 := FMaxX;
  Y2 := FMaxY;
  Swapped := False;
  if X1 > X2 then
  begin
    Temp := X1;
    X1 := X2;
    X2 := Temp;
    Swapped := True;
  end;
  if Y1 > Y2 then
  begin
    Temp := Y1;
    Y1 := Y2;
    Y2 := Temp;
    Swapped := True;
  end;
  if Swapped then
    SetRectangle(X1, Y1, X2, Y2);
end;

procedure TXAIRegions.SetItems(Index: Integer; AAIRegion: TXAIRegion);
begin
end;

function TXAIRegions.GetItems(Index: Integer): TXAIRegion; {@008D9E50}
begin
end;

constructor TXAIRegions.Create; {@008D9E78}
begin
end;

destructor TXAIRegions.Destroy; {@008D9EB8}
begin
end;

function TXAIRegions.Add: TXAIRegion; {@008D9F0C}
begin
end;

function TXAIRegions.FindName(const Name: string): TXAIRegion; {@008D9F24}
begin
end;

procedure TXAIRegions.ResetFunctionAddress; {@008D9F78}
begin
end;

procedure TXAIRegions.SaveToStream(Stream: TStream; Version: Integer); {@008D9FB4}
begin
end;

procedure TXAIRegions.LoadFromStream(Stream: TStream; Version: Integer); {@008DA014}
begin
end;

procedure TXAIRegions.FromParserStruct(Node: TOSWParserStruct); {@008DA068}
begin
end;

procedure TXAIRegions.ToParserStruct(Node: TOSWParserStruct); {@008DA0D8}
begin
end;

procedure TXAIRegionManager.SetCadencer(Value: TOSWCadencer); {@008DA14C}
begin
end;

constructor TXAIRegionManager.Create(AOwner: TComponent); {@008DA178}
begin
end;

destructor TXAIRegionManager.Destroy; {@008DA1E0}
begin
end;

procedure TXAIRegionManager.DoProgress(const ProgressTime: TProgressTimes); {@008DA210}
begin
end;

procedure TXAIRegionManager.SaveToStream(Stream: TStream; Version: Integer); {@008DA248}
begin
end;

procedure TXAIRegionManager.LoadFromStream(Stream: TStream; Version: Integer); {@008DA278}
begin
end;

procedure TXAIRegionManager.SaveToTextFile(const FileName: string); {@008DA2A8}
begin
end;

procedure TXAIRegionManager.LoadFromTextFile(const FileName: string); {@008DA2F0}
begin
end;

procedure TXAIRegionManager.FromParserStruct(Node: TOSWParserStruct); {@008DA348}
begin
end;

procedure TXAIRegionManager.ToParserStruct(Node: TOSWParserStruct); {@008DA3A4}
begin
end;

procedure TXAIRegionManager.SetSpacePartition(Value: TXSpacePartition); {@008DA3FC}
begin
end;

procedure TXAIRegionManager.DoOnChange(Child: TXSpaceChild; OldLeft, OldTop, OldRight, OldBottom: Integer); {@008DA418}
begin
end;

procedure TXAIRegionManager.DoGameObjectDelete(Obj: TXGameObject); {@008DA47C}
begin
end;

procedure TXAIRegionManager.DoUpdateObject(Obj: TXGameObject; Notify: Boolean); {@008DA4CC}
begin
end;

procedure TXAIRegionManager.DoScanObjects; {@008DA508}
begin
end;

function AIRegionScanModeToString(AAIRegionScanMode: TXAIRegionScanMode): string; {@008D7D20}
begin
end;

function StringToAIRegionScanMode(const S: string): TXAIRegionScanMode; {@008D7D3C}
begin
end;

function IsPointInRect(Index, Index2, MinX, MinY, MaxX, MaxY: Integer): Boolean; {@008D7D54}
begin
end;

end.

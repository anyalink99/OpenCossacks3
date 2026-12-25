unit XAnimation;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWPersistentClasses, OSWSerializer, XTrackPointPreset, XTypes, OSWVectorTypes;

type
  TXAnimationCycleItem = class;
  TXAnimationCycles = class;
  TXAnimationCyclesList = class;
  TXAnimationsLibrary = class;
  TXAnimationController = class;
  TXAnimationCycleItemAction = (actAnimation, actTrackPoint, actTrackPointPreset, actExecuteState);
  TXAnimationCycleOption = (acoSkipActions, acoRandomCycle, acoRandomFrame, acoSmoothAnimation);
  TXAnimationCycleOptions = set of TXAnimationCycleOption;
  TAnimationEndFrameReached = procedure(sender: TObject; var bhandled: Boolean) of object;
  TXAnimationControllerSwitchAnimation = (acsaDefault, acsaFirst, acsaRandom);

  { InstanceSize 56 }
  TXAnimationCycleItem = class(TObject)
  public
    FOwner: TXAnimationCycles; // +4
    FAnimationName: string; // +8
    FNumberCycle: Integer; // +C
    FAnimationIndex: Integer; // +10
    FAction: TXAnimationCycleItemAction; // +14
    FTrackPointMoveStep: Single; // +18
    FTrackPointTurnStep: Single; // +1C
    FTrackPointIdleName: string; // +20
    FTrackPointPresetName: string; // +24
    FTrackPointPreset: TObject; // +28
    FExecuteStateName: string; // +2C
    FExecuteStateIndex: Integer; // +30
    FTrackPointMode: TXMovementMode; // +34
    procedure Assign(AAnimationCycleItem: TXAnimationCycleItem); virtual; // @009EC578
    destructor Destroy; override; // @009EC490
    constructor Create(AAnimationCycles: TXAnimationCycles); // @009EC3B4
    procedure SetNumberCycle(Value: Integer); // @009EC4B8
    procedure SetAnimationName(const Value: string); // @009EC4CC
    procedure SetAction(P0: TXAnimationCycleItemAction); // @009EC4E8
    procedure SetTrackPointPresetName(const Value: string); // @009EC50C
    function GetTrackPointPreset: TXTrackPointPreset; // @009EC524
    procedure LoadItemFromStruct(AParserStruct: TOSWParserStruct); // @009EC5DC
    procedure SaveItemToStruct(AParserStruct: TOSWParserStruct); // @009EC810
    property TrackPointPreset: TXTrackPointPreset read GetTrackPointPreset; // ?
    property Action: TXAnimationCycleItemAction read FAction write SetAction;
    property AnimationIndex: Integer read FAnimationIndex write FAnimationIndex; // ?
    property AnimationName: string read FAnimationName write SetAnimationName;
    property ExecuteStateIndex: Integer read FExecuteStateIndex write FExecuteStateIndex; // ?
    property ExecuteStateName: string read FExecuteStateName write FExecuteStateName; // ?
    property NumberCycle: Integer read FNumberCycle write SetNumberCycle;
    property Owner: TXAnimationCycles read FOwner write FOwner; // ?
    property TrackPointIdleName: string read FTrackPointIdleName write FTrackPointIdleName; // ?
    property TrackPointMode: TXMovementMode read FTrackPointMode write FTrackPointMode; // ?
    property TrackPointMoveStep: Single read FTrackPointMoveStep write FTrackPointMoveStep; // ?
    property TrackPointPresetName: string read FTrackPointPresetName write SetTrackPointPresetName;
    property TrackPointTurnStep: Single read FTrackPointTurnStep write FTrackPointTurnStep; // ?
  end;

  { InstanceSize 84 }
  TXAnimationCycles = class(TXAnimationCycleItem)
  public
    FName: string; // +38
    FFromName: string; // +3C
    FCachedWeight: Integer; // +40
    FIndex: Integer; // +44
    FCyclesList: TXAnimationCyclesList; // +48
    FItems: TPersistentObjectList; // +4C
    FOptions: TXAnimationCycleOptions; // +50
    FIsCyclesList: Boolean; // +51
    constructor Create(AOwner: TXAnimationCyclesList); virtual; // @009EC9AC
    destructor Destroy; override; // @009ECA10
    procedure SetName(const Value: string); // @009ECA44
    procedure SetIsCyclesList(Value: Boolean); // @009ECA54
    function GetItems(Index: Integer): TXAnimationCycleItem; // @009ECA94
    procedure SetNames(const AFrom, AName: string); // @009ECABC
    function GetCount: Integer; // @009ECB18
    function GetTotalCycles: Integer; // @009ECB20
    function Add(Index: Integer): TXAnimationCycleItem; // @009ECB68
    function FindAnimationIndexByCycleIndex(var ARepeat: Integer): Integer; // @009ECBB4
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @009ECC18
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009ECD10
    procedure Swap(Index, Index2: Integer); // @009ECE00
    function IndexOf(AAnimationCycleItem: TXAnimationCycleItem): Integer; // @009ECE38
    procedure Remove(AAnimationCycleItem: TXAnimationCycleItem); // @009ECE44
    procedure Clear; // @009ECE60
    procedure Delete(Index: Integer); // @009ECE84
    property Items[Index: Integer]: TXAnimationCycleItem read GetItems; default;
    property Count: Integer read GetCount; // ?
    property TotalCycles: Integer read GetTotalCycles; // ?
    property CachedWeight: Integer read FCachedWeight write FCachedWeight; // ?
    property CyclesList: TXAnimationCyclesList read FCyclesList write FCyclesList; // ?
    property FromName: string read FFromName write FFromName; // ?
    property Index: Integer read FIndex write FIndex; // ?
    property Name: string read FName write SetName;
    property IsCyclesList: Boolean read FIsCyclesList write SetIsCyclesList;
  end;

  { InstanceSize 28 }
  TXAnimationCyclesList = class(TObject)
  public
    FCycles: array of array of TXAnimationCycles; // +4
    FNames: TStringList; // +8
    FModified: Boolean; // +C
    FFileName: string; // +10
    FName: string; // +14
    FLibrary: TXAnimationsLibrary; // +18
    destructor Destroy; override; // @009ECF74
    function GetAnimationCycles(Index: Integer): TXAnimationCycles; // @009ECEA8
    function GetAnimationSwitches(Source, Dest: Integer): TXAnimationCycles; // @009ECED0
    constructor Create; // @009ECF08
    function Add: TXAnimationCycles; // @009ECFB8
    function GetOrCreateSwitcher(const AFrom, AName: string): TXAnimationCycles; // @009ED08C
    procedure Delete(Index: Integer); overload; // @009ED178
    procedure Delete(AAnimationCycles: TXAnimationCycles); overload; // @009ED280
    function Count: Integer; // @009ED2DC
    procedure Clear; // @009ED2E8
    function FindAnimationCycles(const AName: string): TXAnimationCycles; // @009ED344
    function FindIndex(const AName: string): Integer; // @009ED364
    procedure LoadFromFile(const AFileName: string); // @009ED3A4
    procedure SaveToFile(const S: string); // @009ED414
    procedure DoRefreshBinTree; // @009ED4C8
    procedure SwapIndices(Index, Index2: Integer); // @009ED518
    procedure ChangeName(Index: Integer; const AName: string); // @009ED60C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @009ED688
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009ED76C
    property AnimationCycles[Index: Integer]: TXAnimationCycles read GetAnimationCycles; // ?
    property FileName: string read FFileName write FFileName; // ?
    property Modified: Boolean read FModified write FModified; // ?
    property Name: string read FName write FName; // ?
    property Names: TStringList read FNames write FNames; // ?
  end;

  { InstanceSize 20 }
  TXAnimationsLibrary = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    FFileName: string; // +8
    FCyclesList: TXAnimationCyclesList; // +C
    FTrackPointLibrary: TXTrackPointLibrary; // +10
    constructor Create; virtual; // @009EEA24
    destructor Destroy; override; // @009EEA80
    function Add(const AName: string): TXAnimationCyclesList; // @009EEABC
    procedure Clear; // @009EEAF0
    procedure Delete(Index: Integer); // @009EEB08
    procedure Remove(AAnimationCyclesList: TXAnimationCyclesList); // @009EEB2C
    function GetAnimationCyclesListByIndex(Index: Integer): TXAnimationCyclesList; // @009EEB48
    function GetAnimationCyclesListName(const S: string): TXAnimationCyclesList; // @009EEB70
    function GetCount: Integer; // @009EEB8C
    procedure LoadFromFile(const S: string); // @009EEB94
    procedure SaveToFile(const S: string); // @009EECCC
    function IndexOf(AAnimationCyclesList: TXAnimationCyclesList): Integer; overload; // @009EEDCC
    function IndexOf(const AName: string): Integer; overload; // @009EEDD8
    property Count: Integer read GetCount;
    property AnimationCyclesListByIndex[Index: Integer]: TXAnimationCyclesList read GetAnimationCyclesListByIndex; // ?
    property AnimationCyclesListName[const S: string]: TXAnimationCyclesList read GetAnimationCyclesListName; // ?
    property CyclesList: TXAnimationCyclesList read FCyclesList write FCyclesList; // ?
    property FileName: string read FFileName write FFileName; // ?
    property Items: TPersistentObjectList read FItems write FItems; // ?
    property TrackPointLibrary: TXTrackPointLibrary read FTrackPointLibrary write FTrackPointLibrary; // ?
  end;

  { InstanceSize 80 }
  TXAnimationController = class(TObject)
  public
    Flags: Byte; // +4
    Owner: TObject; // +8
    Member0064: TObject; // +C
    Current: TObject; // +10
    CurrentIndex: Integer; // +14
    Member0062: Integer; // +18
    CycleMode: Byte; // +1C
    FOnStateEndCyclesReached: string; // +20
    FOnStateStartCyclesReached: string; // +24
    Blend: TObject; // +28
    Member0027: Integer; // +2C
    Member0028: Integer; // +30
    FOnStateFBEndCyclesReached: string; // +34
    OnEvent1088: TNotifyEvent; // +38
    Member1229: Integer; // +40
    Member0087: Integer; // +44
    Member1197: Integer; // +48
    Member0025: Integer; // +4C
    destructor Destroy; override; // @009EE060
    procedure SetGameObject(AOwner: TObject); // @009ED854
    procedure SetOnEndFrameReached(Value: TAnimationEndFrameReached); // @009ED87C
    function GetEnabled: Boolean; // @009ED8C0
    procedure SetEnabled(Value: Boolean); // @009ED8C8
    function GetAnimationCycleName: string; // @009ED8DC
    function GetFrameAnimationIndex: Integer; // @009ED904
    function GetFBFrameAnimationIndex: Integer; // @009ED960
    procedure EndFrameReached(Sender: TObject); // @009ED9BC
    procedure DoEndFrameReached(Sender: TObject); // @009ED9E4
    procedure SetAnimationCyclesMode(Value: TXAnimationCyclesMode); // @009EDC04
    procedure DoOnStateEndCyclesReached; // @009EDC2C
    procedure DoOnStateStartCyclesReached; // @009EDC64
    procedure DoOnStateFBEndCyclesReached; // @009EDC9C
    procedure DoAnimationAction(Item: TXAnimationCycleItem); // @009EDCD4
    function SelectCycle(Cycles: TXAnimationCycles): TXAnimationCycles; // @009EDE14
    procedure SetOnStateEndCyclesReached(const Value: string); // @009EDE94
    procedure SetOnStateStartCyclesReached(const Value: string); // @009EDEBC
    procedure SetOnStateFBEndCyclesReached(const Value: string); // @009EDEE4
    procedure SetFeedbackIndexCycle(Index: Integer); // @009EDF0C
    procedure SetIndexCycle(Index: Integer); // @009EDF6C
    constructor Create; // @009EDFCC
    procedure Assign(Source: TXAnimationController); // @009EE090
    function GetFeedbackAnimationCycleName: string; // @009EE108
    procedure ReleaseAnimationCycles; // @009EE130
    procedure ReleaseFeedbackAnimationCycles; // @009EE184
    function GetCurrentAnimationCycles: TXAnimationCycles; // @009EE1DC
    function GetCurrentIndexCycle: Integer; // @009EE1EC
    function GetCurrentNumberCycle: Integer; // @009EE1FC
    procedure SwitchToFeedbackAnimationCycles(A0: Pointer; const A1: string; A2, A3: Integer); overload; // @009EE20C ?
    procedure SwitchToFeedbackAnimationCycles(Cycles: TXAnimationCycles; ARepeat, ANotify: Byte); overload; // @009EE238
    procedure SwitchToTreeAnimationCycles(const AName: Integer; P1, P2, P3, P4: Integer); overload; // @009EE330
    procedure SwitchToTreeAnimationCycles(Cycles: TXAnimationCycles; ARepeat, ALoop, ATransition, ANotify: Byte); overload; // @009EE364
    procedure SwitchToAnimationCycles(const AName: string; ARepeat, ALoop: Byte); overload; // @009EE5A4
    procedure SwitchToAnimationCycles(Cycles: TXAnimationCycles; ARepeat, ALoop: Byte); overload; // @009EE5D0
    procedure SwitchToFrameAnimation(const AName: string; ARandom, ABlend: Boolean); overload; // @009EE6D8
    procedure SwitchToFrameAnimation(Index: Integer; ARandom, ABlend: Boolean); overload; // @009EE718
    procedure SetFrameAnimation(const AName: string; ARandom, ABlend: Boolean); overload; // @009EE74C
    procedure SetFrameAnimation(Index: Integer; ARandom, ABlend: Boolean); overload; // @009EE78C
    procedure SetFBFrameAnimation(const AName: string); overload; // @009EE7A4
    procedure SetFBFrameAnimation(Value: Integer); overload; // @009EE7CC
    procedure LoadFromBinStream(Stream: TStream); // @009EE7D0
    procedure SaveToBinStream(Stream: TStream); // @009EE90C
    property Enabled: Boolean read GetEnabled write SetEnabled;
    property AnimationCycleName: string read GetAnimationCycleName; // ?
    property FrameAnimationIndex: Integer read GetFrameAnimationIndex; // ?
    property FBFrameAnimationIndex: Integer read GetFBFrameAnimationIndex; // ?
    property FeedbackAnimationCycleName: string read GetFeedbackAnimationCycleName; // ?
    property CurrentAnimationCycles: TXAnimationCycles read GetCurrentAnimationCycles; // ?
    property CurrentIndexCycle: Integer read GetCurrentIndexCycle; // ?
    property CurrentNumberCycle: Integer read GetCurrentNumberCycle; // ?
    property BlendValue: TObject read Blend write Blend;
    property CycleModeValue: Byte read CycleMode write CycleMode;
    property OnStateEndCyclesReached: string read FOnStateEndCyclesReached write SetOnStateEndCyclesReached;
    property OnStateFBEndCyclesReached: string read FOnStateFBEndCyclesReached write SetOnStateFBEndCyclesReached;
    property OnStateStartCyclesReached: string read FOnStateStartCyclesReached write SetOnStateStartCyclesReached;
    property GameObject: TObject write SetGameObject; // ?
    property OnEndFrameReached: TAnimationEndFrameReached write SetOnEndFrameReached; // ?
    property AnimationCyclesMode: TXAnimationCyclesMode write SetAnimationCyclesMode; // ?
    property FeedbackIndexCycle: Integer write SetFeedbackIndexCycle; // ?
    property IndexCycle: Integer write SetIndexCycle; // ?
  end;

const
  ctXAnimationCycleItemAction: array[TXAnimationCycleItemAction] of string = (
    'actAnimation', 'actTrackPoint', 'actTrackPointPreset', 'actExecuteState');
  ctXAnimationCycleOptions: array[TXAnimationCycleOption] of string = (
    'acoSkipActions', 'acoRandomCycle', 'acoRandomFrame', 'acoSmoothAnimation');
  ctXAnimationControllerSwitchAnimation: array[TXAnimationControllerSwitchAnimation] of string = (
    'acsaDefault', 'acsaFirst', 'acsaRandom');

function AnimationRandom: Single; overload; // @009EC2E4
function AnimationRandomHalf: Single; // @009EC32C
function AnimationRandom(Limit: Integer): Integer; overload; // @009EC37C
procedure AnimationSetRandomKey(Value: Integer); // @009EC398
function AnimationRandomKey: Integer; // @009EC3AC

implementation

uses
  XMisc, XGroup;


function AnimationRandom: Single; {@009EC2E4}
begin
end;

function AnimationRandomHalf: Single; {@009EC32C}
begin
end;

function AnimationRandom(Limit: Integer): Integer; {@009EC37C}
begin
end;

procedure AnimationSetRandomKey(Value: Integer); {@009EC398}
begin
end;

function AnimationRandomKey: Integer; {@009EC3AC}
begin
end;

constructor TXAnimationCycleItem.Create(AAnimationCycles: TXAnimationCycles); {@009EC3B4}
begin
end;

destructor TXAnimationCycleItem.Destroy; {@009EC490}
begin
end;

procedure TXAnimationCycleItem.SetNumberCycle(Value: Integer); {@009EC4B8}
begin
end;

procedure TXAnimationCycleItem.SetAnimationName(const Value: string); {@009EC4CC}
begin
end;

procedure TXAnimationCycleItem.SetAction(P0: TXAnimationCycleItemAction); {@009EC4E8}
begin
end;

procedure TXAnimationCycleItem.SetTrackPointPresetName(const Value: string); {@009EC50C}
begin
end;

function TXAnimationCycleItem.GetTrackPointPreset: TXTrackPointPreset; {@009EC524}
begin
end;

procedure TXAnimationCycleItem.Assign(AAnimationCycleItem: TXAnimationCycleItem); {@009EC578}
begin
end;

procedure TXAnimationCycleItem.LoadItemFromStruct(AParserStruct: TOSWParserStruct); {@009EC5DC}
begin
end;

procedure TXAnimationCycleItem.SaveItemToStruct(AParserStruct: TOSWParserStruct);
begin
  AParserStruct.WriteAsString('Action', ctXAnimationCycleItemAction[FAction]);
  case FAction of
    actAnimation:
      begin
        AParserStruct.WriteAsString('AnimationName', FAnimationName);
        AParserStruct.WriteAsInteger('NumberCycle', FNumberCycle);
      end;
    actTrackPoint, actTrackPointPreset:
      begin
        AParserStruct.WriteAsSingle('TrackPointMoveStep', FTrackPointMoveStep);
        AParserStruct.WriteAsSingle('TrackPointTurnStep', FTrackPointTurnStep);
        AParserStruct.WriteAsString('TrackPointIdleName', FTrackPointIdleName);
        AParserStruct.WriteAsString('TrackPointMode', cMovementMode[FTrackPointMode]);
        AParserStruct.WriteAsString('TrackPointPreset', FTrackPointPresetName);
      end;
    actExecuteState:
      AParserStruct.WriteAsString('ExecuteStateName', FExecuteStateName);
  end;
end;

constructor TXAnimationCycles.Create(AOwner: TXAnimationCyclesList); {@009EC9AC}
begin
end;

destructor TXAnimationCycles.Destroy; {@009ECA10}
begin
end;

procedure TXAnimationCycles.SetName(const Value: string); {@009ECA44}
begin
end;

procedure TXAnimationCycles.SetIsCyclesList(Value: Boolean);
var
  I: Integer;
begin
  FIsCyclesList := Value;
  if Value then
  begin
    Action := actAnimation;
    for I := 0 to Count - 1 do
      Items[I].Action := actAnimation;
  end;
end;

function TXAnimationCycles.GetItems(Index: Integer): TXAnimationCycleItem; {@009ECA94}
begin
end;

procedure TXAnimationCycles.SetNames(const AFrom, AName: string); {@009ECABC}
begin
end;

function TXAnimationCycles.GetCount: Integer; {@009ECB18}
begin
end;

function TXAnimationCycles.GetTotalCycles: Integer; {@009ECB20}
begin
end;

function TXAnimationCycles.Add(Index: Integer): TXAnimationCycleItem; {@009ECB68}
begin
end;

function TXAnimationCycles.FindAnimationIndexByCycleIndex(var ARepeat: Integer): Integer; {@009ECBB4}
begin
end;

procedure TXAnimationCycles.LoadFromStruct(AParserStruct: TOSWParserStruct); {@009ECC18}
begin
end;

procedure TXAnimationCycles.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsBoolean('CyclesList', FIsCyclesList);
    if not FIsCyclesList then
    begin
      AParserStruct.WriteAsEnumerate('Options', ctXAnimationCycleOptions, FOptions, SizeOf(FOptions));
      if FAction <> actAnimation then
        SaveItemToStruct(AParserStruct.AddChild('global'));
    end;
    AParserStruct := AParserStruct.AddChild('items');
    for I := 0 to Count - 1 do
      Items[I].SaveItemToStruct(AParserStruct.AddChild('*'));
  end;
end;

procedure TXAnimationCycles.Swap(Index, Index2: Integer);
begin
  if (Index >= 0) and (Index < Count) and (Index2 >= 0) and (Index2 < Count) then
    FItems.Exchange(Index, Index2);
end;

function TXAnimationCycles.IndexOf(AAnimationCycleItem: TXAnimationCycleItem): Integer;
begin
  Result := FItems.IndexOf(AAnimationCycleItem);
end;

procedure TXAnimationCycles.Remove(AAnimationCycleItem: TXAnimationCycleItem);
begin
  Delete(IndexOf(AAnimationCycleItem));
end;

procedure TXAnimationCycles.Clear; {@009ECE60}
begin
end;

procedure TXAnimationCycles.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then
    FItems.DeleteAndFree(Index);
end;

function TXAnimationCyclesList.GetAnimationCycles(Index: Integer): TXAnimationCycles; {@009ECEA8}
begin
end;

function TXAnimationCyclesList.GetAnimationSwitches(Source, Dest: Integer): TXAnimationCycles; {@009ECED0}
begin
end;

constructor TXAnimationCyclesList.Create; {@009ECF08}
begin
end;

destructor TXAnimationCyclesList.Destroy; {@009ECF74}
begin
end;

function TXAnimationCyclesList.Add: TXAnimationCycles; {@009ECFB8}
begin
end;

function TXAnimationCyclesList.GetOrCreateSwitcher(const AFrom, AName: string): TXAnimationCycles; {@009ED08C}
begin
end;

procedure TXAnimationCyclesList.Delete(Index: Integer);
var
  I, J: Integer;
begin
  if (Index >= 0) and (Count > Index) then
  begin
    FModified := True;
    for I := 0 to Count - 1 do
    begin
      FCycles[Index, I].Free;
      for J := Index to Count - 2 do
        FCycles[J, I] := FCycles[J + 1, I];
    end;
    for J := 0 to Count - 2 do
    begin
      FCycles[J, Index].Free;
      for I := Index to Count - 2 do
      begin
        FCycles[J, I] := FCycles[J, I + 1];
        if FCycles[J, I] <> nil then
          FCycles[J, I].FIndex := I;
      end;
    end;
    SetLength(FCycles, Count - 1, Count - 1);
  end;
end;

procedure TXAnimationCyclesList.Delete(AAnimationCycles: TXAnimationCycles);
var
  I: Integer;
begin
  if AAnimationCycles <> nil then
    for I := Count - 1 downto 0 do
      if FCycles[I, AAnimationCycles.FIndex] = AAnimationCycles then
      begin
        FCycles[I, AAnimationCycles.FIndex] := nil;
        if AnimationCycles[AAnimationCycles.FIndex] = nil then
          Delete(AAnimationCycles.FIndex);
        AAnimationCycles.Free;
        Exit;
      end;
end;

function TXAnimationCyclesList.Count: Integer; {@009ED2DC}
begin
end;

procedure TXAnimationCyclesList.Clear; {@009ED2E8}
begin
end;

function TXAnimationCyclesList.FindAnimationCycles(const AName: string): TXAnimationCycles; {@009ED344}
begin
end;

function TXAnimationCyclesList.FindIndex(const AName: string): Integer; {@009ED364}
begin
end;

procedure TXAnimationCyclesList.LoadFromFile(const AFileName: string); {@009ED3A4}
begin
end;

procedure TXAnimationCyclesList.SaveToFile(const S: string);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  try
    FFileName := ApplicationRelFilePath(S);
    SaveToStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(S);
  finally
    Parser.Free;
  end;
end;

procedure TXAnimationCyclesList.DoRefreshBinTree; {@009ED4C8}
begin
end;

procedure TXAnimationCyclesList.SwapIndices(Index, Index2: Integer);
var
  I: Integer;
  Cycles: TXAnimationCycles;
begin
  if (Index >= 0) and (Index < Count) and (Index2 >= 0) and (Index2 < Count) then
  begin
    FModified := True;
    for I := 0 to Count - 1 do
    begin
      Cycles := FCycles[Index, I];
      FCycles[Index, I] := FCycles[Index2, I];
      FCycles[Index2, I] := Cycles;
    end;
    for I := 0 to Count - 1 do
    begin
      Cycles := FCycles[I, Index];
      FCycles[I, Index] := FCycles[I, Index2];
      FCycles[I, Index2] := Cycles;
      if FCycles[I, Index] <> nil then
        FCycles[I, Index].FIndex := Index;
      if FCycles[I, Index2] <> nil then
        FCycles[I, Index2].FIndex := Index2;
    end;
  end;
end;

procedure TXAnimationCyclesList.ChangeName(Index: Integer; const AName: string); {@009ED60C}
begin
end;

procedure TXAnimationCyclesList.LoadFromStruct(Node: TOSWParserStruct); {@009ED688}
begin
end;

procedure TXAnimationCyclesList.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I, J: Integer;
  Cycles: TXAnimationCycles;
  Node: TOSWParserStruct;
begin
  if AParserStruct <> nil then
    for I := 0 to Count - 1 do
      for J := 0 to Count - 1 do
      begin
        Cycles := FCycles[I, J];
        if (Cycles <> nil) and ((Cycles.Count > 0) or (Cycles.FAction <> actAnimation)) then
        begin
          Node := AParserStruct.AddChild('*');
          Node.WriteAsString('Name', Cycles.FName);
          Node.WriteAsString('From', Cycles.FFromName);
          Cycles.SaveToStruct(Node);
        end;
      end;
end;

procedure TXAnimationController.SetGameObject(AOwner: TObject); {@009ED854}
begin
end;

procedure TXAnimationController.SetOnEndFrameReached(Value: TAnimationEndFrameReached); {@009ED87C}
begin
end;

function TXAnimationController.GetEnabled: Boolean; {@009ED8C0}
begin
end;

procedure TXAnimationController.SetEnabled(Value: Boolean); {@009ED8C8}
begin
end;

function TXAnimationController.GetAnimationCycleName: string; {@009ED8DC}
begin
end;

function TXAnimationController.GetFrameAnimationIndex: Integer; {@009ED904}
begin
end;

function TXAnimationController.GetFBFrameAnimationIndex: Integer; {@009ED960}
begin
end;

procedure TXAnimationController.EndFrameReached(Sender: TObject); {@009ED9BC}
begin
end;

procedure TXAnimationController.DoEndFrameReached(Sender: TObject); {@009ED9E4}
begin
end;

procedure TXAnimationController.SetAnimationCyclesMode(Value: TXAnimationCyclesMode); {@009EDC04}
begin
end;

procedure TXAnimationController.DoOnStateEndCyclesReached; {@009EDC2C}
begin
end;

procedure TXAnimationController.DoOnStateStartCyclesReached; {@009EDC64}
begin
end;

procedure TXAnimationController.DoOnStateFBEndCyclesReached; {@009EDC9C}
begin
end;

procedure TXAnimationController.DoAnimationAction(Item: TXAnimationCycleItem); {@009EDCD4}
begin
end;

function TXAnimationController.SelectCycle(Cycles: TXAnimationCycles): TXAnimationCycles; {@009EDE14}
begin
end;

procedure TXAnimationController.SetOnStateEndCyclesReached(const Value: string); {@009EDE94}
begin
end;

procedure TXAnimationController.SetOnStateStartCyclesReached(const Value: string); {@009EDEBC}
begin
end;

procedure TXAnimationController.SetOnStateFBEndCyclesReached(const Value: string); {@009EDEE4}
begin
end;

procedure TXAnimationController.SetFeedbackIndexCycle(Index: Integer); {@009EDF0C}
begin
end;

procedure TXAnimationController.SetIndexCycle(Index: Integer); {@009EDF6C}
begin
end;

constructor TXAnimationController.Create; {@009EDFCC}
begin
end;

destructor TXAnimationController.Destroy; {@009EE060}
begin
end;

procedure TXAnimationController.Assign(Source: TXAnimationController); {@009EE090}
begin
end;

function TXAnimationController.GetFeedbackAnimationCycleName: string; {@009EE108}
begin
end;

procedure TXAnimationController.ReleaseAnimationCycles; {@009EE130}
begin
end;

procedure TXAnimationController.ReleaseFeedbackAnimationCycles; {@009EE184}
begin
end;

function TXAnimationController.GetCurrentAnimationCycles: TXAnimationCycles; {@009EE1DC}
begin
end;

function TXAnimationController.GetCurrentIndexCycle: Integer; {@009EE1EC}
begin
end;

function TXAnimationController.GetCurrentNumberCycle: Integer; {@009EE1FC}
begin
end;

procedure TXAnimationController.SwitchToFeedbackAnimationCycles(A0: Pointer; const A1: string; A2, A3: Integer); {@009EE20C}
begin
end;

procedure TXAnimationController.SwitchToFeedbackAnimationCycles(Cycles: TXAnimationCycles; ARepeat, ANotify: Byte); {@009EE238}
begin
end;

procedure TXAnimationController.SwitchToTreeAnimationCycles(const AName: Integer; P1, P2, P3, P4: Integer); {@009EE330}
begin
end;

procedure TXAnimationController.SwitchToTreeAnimationCycles(Cycles: TXAnimationCycles; ARepeat, ALoop, ATransition, ANotify: Byte); {@009EE364}
begin
end;

procedure TXAnimationController.SwitchToAnimationCycles(const AName: string; ARepeat, ALoop: Byte); {@009EE5A4}
begin
end;

procedure TXAnimationController.SwitchToAnimationCycles(Cycles: TXAnimationCycles; ARepeat, ALoop: Byte); {@009EE5D0}
begin
end;

procedure TXAnimationController.SwitchToFrameAnimation(const AName: string; ARandom, ABlend: Boolean); {@009EE6D8}
begin
end;

procedure TXAnimationController.SwitchToFrameAnimation(Index: Integer; ARandom, ABlend: Boolean); {@009EE718}
begin
end;

procedure TXAnimationController.SetFrameAnimation(const AName: string; ARandom, ABlend: Boolean); {@009EE74C}
begin
end;

procedure TXAnimationController.SetFrameAnimation(Index: Integer; ARandom, ABlend: Boolean); {@009EE78C}
begin
end;

procedure TXAnimationController.SetFBFrameAnimation(const AName: string); {@009EE7A4}
begin
end;

procedure TXAnimationController.SetFBFrameAnimation(Value: Integer); {@009EE7CC}
begin
end;

procedure TXAnimationController.LoadFromBinStream(Stream: TStream); {@009EE7D0}
begin
end;

procedure TXAnimationController.SaveToBinStream(Stream: TStream); {@009EE90C}
begin
end;

constructor TXAnimationsLibrary.Create; {@009EEA24}
begin
end;

destructor TXAnimationsLibrary.Destroy; {@009EEA80}
begin
end;

function TXAnimationsLibrary.Add(const AName: string): TXAnimationCyclesList; {@009EEABC}
begin
end;

procedure TXAnimationsLibrary.Clear; {@009EEAF0}
begin
end;

procedure TXAnimationsLibrary.Delete(Index: Integer);
begin
  if (Index >= 0) and (Index < Count) then
    FItems.DeleteAndFree(Index);
end;

procedure TXAnimationsLibrary.Remove(AAnimationCyclesList: TXAnimationCyclesList);
begin
  Delete(IndexOf(AAnimationCyclesList));
end;

function TXAnimationsLibrary.GetAnimationCyclesListByIndex(Index: Integer): TXAnimationCyclesList; {@009EEB48}
begin
end;

function TXAnimationsLibrary.GetAnimationCyclesListName(const S: string): TXAnimationCyclesList; {@009EEB70}
begin
end;

function TXAnimationsLibrary.GetCount: Integer; {@009EEB8C}
begin
end;

procedure TXAnimationsLibrary.LoadFromFile(const S: string); {@009EEB94}
begin
end;

procedure TXAnimationsLibrary.SaveToFile(const S: string);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  try
    FFileName := S;
    for I := 0 to Count - 1 do
    begin
      Node := Parser.AddSection(nil, '', '', '');
      Node.WriteAsString('Name', AnimationCyclesListByIndex[I].FName);
      Node.WriteAsString('FileName', AnimationCyclesListByIndex[I].FFileName);
      AnimationCyclesListByIndex[I].SaveToFile(AnimationCyclesListByIndex[I].FFileName);
    end;
    Parser.SaveToFile(S);
  finally
    Parser.Free;
  end;
end;

function TXAnimationsLibrary.IndexOf(AAnimationCyclesList: TXAnimationCyclesList): Integer;
begin
  Result := FItems.IndexOf(AAnimationCyclesList);
end;

function TXAnimationsLibrary.IndexOf(const AName: string): Integer; {@009EEDD8}
begin
end;

end.

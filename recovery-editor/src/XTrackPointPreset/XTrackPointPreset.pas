unit XTrackPointPreset;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWPersistentClasses, OSWSerializer, OSWScene, OSWVectorTypes;

type
  TXTrackPointMoveInfo = class;
  TXTrackPointPreset = class;
  TXTrackPointLibrary = class;

  { InstanceSize 100 }
  TXTrackPointMoveInfo = class(TObject)
  public
    FOwner: TXTrackPointPreset; // +4
    FIndex: Integer; // +8
    FMoveStep: Single; // +C
    FTurnRadius: Single; // +10
    FIntervalMin: Single; // +14
    FIntervalMax: Single; // +18
    FAccelStart: Single; // +1C
    FAccelStop: Single; // +20
    FMaxTurnAngle: Single; // +24
    FNextMoveStep: Single; // +28
    FAnimCycle: string; // +2C
    FAnimCycleIndex: Integer; // +30
    FAnimStart: string; // +34
    FAnimStartIndex: Integer; // +38
    FAnimStop: string; // +3C
    FAnimStopIndex: Integer; // +40
    FAnimInc: string; // +44
    FAnimIncIndex: Integer; // +48
    FAnimDec: string; // +4C
    FAnimDecIndex: Integer; // +50
    FAnimTLeft: string; // +54
    FAnimTLeftIndex: Integer; // +58
    FAnimTRight: string; // +5C
    FAnimTRightIndex: Integer; // +60
    constructor Create(AOwner: TXTrackPointPreset); virtual; // @009F0B84
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @009F0C08
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009F0EBC
    procedure SetAnimCycle(const Value: string); // @009F10B4
    procedure SetAnimDec(const Value: string); // @009F10D0
    procedure SetAnimInc(const Value: string); // @009F10EC
    procedure SetAnimStart(const Value: string); // @009F1108
    procedure SetAnimStop(const Value: string); // @009F1124
    procedure SetAnimtLeft(const Value: string); // @009F1140
    procedure SetAnimtRight(const Value: string); // @009F115C
    function GetAnimIndexCycle(Actor: TOSWBaseSceneObject): Integer; // @009F1178
    function GetAnimIndexDec(Actor: TOSWBaseSceneObject): Integer; // @009F11A8
    function GetAnimIndexInc(Actor: TOSWBaseSceneObject): Integer; // @009F11D8
    function GetAnimIndexStart(Actor: TOSWBaseSceneObject): Integer; // @009F1208
    function GetAnimIndexStop(Actor: TOSWBaseSceneObject): Integer; // @009F1238
    function GetAnimIndEXTLeft(Actor: TOSWBaseSceneObject): Integer; // @009F1268
    function GetAnimIndEXTRight(Actor: TOSWBaseSceneObject): Integer; // @009F1298
    function GetNext: TXTrackPointMoveInfo; // @009F1500
    function GetPrev: TXTrackPointMoveInfo; // @009F152C
    property AnimIndexCycle[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexCycle; // ?
    property AnimIndexDec[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexDec; // ?
    property AnimIndexInc[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexInc; // ?
    property AnimIndexStart[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexStart; // ?
    property AnimIndexStop[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexStop; // ?
    property AnimIndEXTLeft[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndEXTLeft; // ?
    property AnimIndEXTRight[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndEXTRight; // ?
    property Next: TXTrackPointMoveInfo read GetNext; // ?
    property Prev: TXTrackPointMoveInfo read GetPrev; // ?
    property AccelStart: Single read FAccelStart write FAccelStart; // ?
    property AccelStop: Single read FAccelStop write FAccelStop; // ?
    property AnimCycle: string read FAnimCycle write SetAnimCycle;
    property AnimCycleIndex: Integer read FAnimCycleIndex write FAnimCycleIndex; // ?
    property AnimDec: string read FAnimDec write SetAnimDec;
    property AnimDecIndex: Integer read FAnimDecIndex write FAnimDecIndex; // ?
    property AnimInc: string read FAnimInc write SetAnimInc;
    property AnimIncIndex: Integer read FAnimIncIndex write FAnimIncIndex; // ?
    property AnimStart: string read FAnimStart write SetAnimStart;
    property AnimStartIndex: Integer read FAnimStartIndex write FAnimStartIndex; // ?
    property AnimStop: string read FAnimStop write SetAnimStop;
    property AnimStopIndex: Integer read FAnimStopIndex write FAnimStopIndex; // ?
    property AnimTLeft: string read FAnimTLeft write SetAnimtLeft;
    property AnimTLeftIndex: Integer read FAnimTLeftIndex write FAnimTLeftIndex; // ?
    property AnimTRight: string read FAnimTRight write SetAnimtRight;
    property AnimTRightIndex: Integer read FAnimTRightIndex write FAnimTRightIndex; // ?
    property Index: Integer read FIndex write FIndex; // ?
    property IntervalMax: Single read FIntervalMax write FIntervalMax; // ?
    property IntervalMin: Single read FIntervalMin write FIntervalMin; // ?
    property MaxTurnAngle: Single read FMaxTurnAngle write FMaxTurnAngle; // ?
    property MoveStep: Single read FMoveStep write FMoveStep; // ?
    property NextMoveStep: Single read FNextMoveStep write FNextMoveStep; // ?
    property Owner: TXTrackPointPreset read FOwner write FOwner; // ?
    property TurnRadius: Single read FTurnRadius write FTurnRadius; // ?
  end;

  { InstanceSize 104 }
  TXTrackPointPreset = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    FName: string; // +8
    FMaxTurnAngle: Single; // +C
    FMaxStrafeDist: Single; // +10
    FStrafeMoveStep: Single; // +14
    FMinMoveStep: Single; // +18
    FMaxMoveStep: Single; // +1C
    FZeroStart: Boolean; // +20
    FSlowSpeedDist: Single; // +24
    FAnimIdleTurnLeft: string; // +28
    FAnimIdleTurnLeftIndex: Integer; // +2C
    FAnimIdleTurnRight: string; // +30
    FAnimIdleTurnRightIndex: Integer; // +34
    FAnimIdle: string; // +38
    FAnimIdleIndex: Integer; // +3C
    FAnimIdleStop: string; // +40
    FAnimIdleStopIndex: Integer; // +44
    FAnimForward: string; // +48
    FAnimForwardIndex: Integer; // +4C
    FAnimBackward: string; // +50
    FAnimBackwardIndex: Integer; // +54
    FAnimLeft: string; // +58
    FAnimLeftIndex: Integer; // +5C
    FAnimRight: string; // +60
    FAnimRightIndex: Integer; // +64
    destructor Destroy; override; // @009F1368
    constructor Create; // @009F12C8
    procedure Delete(Index: Cardinal); // @009F1390
    function Add: TXTrackPointMoveInfo; // @009F13C4
    procedure Clear; // @009F13E8
    function GetItemByIndex(Index: Integer): TXTrackPointMoveInfo; // @009F13F4
    function IndexOf(Item: TXTrackPointMoveInfo): Integer; // @009F1428
    procedure ResOrt; // @009F1434
    function GetCount: Integer; // @009F14EC
    function GetIsValid: Boolean; // @009F14F4
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @009F1548
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009F18F0
    procedure SetAnimIdle(const Value: string); // @009F1E38
    procedure SetAnimIdleStop(const Value: string); // @009F1E54
    procedure SetAnimIdleTurnLeft(const Value: string); // @009F1E70
    procedure SetAnimIdleTurnRight(const Value: string); // @009F1E8C
    procedure SetAnimForward(const Value: string); // @009F1EA8
    procedure SetAnimBackward(const Value: string); // @009F1EC4
    procedure SetAnimLeft(const Value: string); // @009F1EE0
    procedure SetAnimRight(const Value: string); // @009F1EFC
    function GetAnimIndexIdle(Actor: TOSWBaseSceneObject): Integer; // @009F1F18
    function GetAnimIndexIdleStop(Actor: TOSWBaseSceneObject): Integer; // @009F1F48
    function GetAnimIndexIdleTurnLeft(Actor: TOSWBaseSceneObject): Integer; // @009F1F78
    function GetAnimIndexIdleTurnRight(Actor: TOSWBaseSceneObject): Integer; // @009F1FA8
    function GetAnimIndexForward(Actor: TOSWBaseSceneObject): Integer; // @009F1FD8
    function GetAnimIndexBackward(Actor: TOSWBaseSceneObject): Integer; // @009F2008
    function GetAnimIndexLeft(Actor: TOSWBaseSceneObject): Integer; // @009F2038
    function GetAnimIndexRight(Actor: TOSWBaseSceneObject): Integer; // @009F2068
    property ItemByIndex[Index: Integer]: TXTrackPointMoveInfo read GetItemByIndex; // ?
    property Count: Integer read GetCount; // ?
    property IsValid: Boolean read GetIsValid; // ?
    property AnimIndexIdle[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexIdle; // ?
    property AnimIndexIdleStop[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexIdleStop; // ?
    property AnimIndexIdleTurnLeft[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexIdleTurnLeft; // ?
    property AnimIndexIdleTurnRight[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexIdleTurnRight; // ?
    property AnimIndexForward[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexForward; // ?
    property AnimIndexBackward[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexBackward; // ?
    property AnimIndexLeft[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexLeft; // ?
    property AnimIndexRight[Actor: TOSWBaseSceneObject]: Integer read GetAnimIndexRight; // ?
    property AnimBackward: string read FAnimBackward write SetAnimBackward;
    property AnimBackwardIndex: Integer read FAnimBackwardIndex write FAnimBackwardIndex; // ?
    property AnimForward: string read FAnimForward write SetAnimForward;
    property AnimForwardIndex: Integer read FAnimForwardIndex write FAnimForwardIndex; // ?
    property AnimIdle: string read FAnimIdle write SetAnimIdle;
    property AnimIdleIndex: Integer read FAnimIdleIndex write FAnimIdleIndex; // ?
    property AnimIdleStop: string read FAnimIdleStop write SetAnimIdleStop;
    property AnimIdleStopIndex: Integer read FAnimIdleStopIndex write FAnimIdleStopIndex; // ?
    property AnimIdleTurnLeft: string read FAnimIdleTurnLeft write SetAnimIdleTurnLeft;
    property AnimIdleTurnLeftIndex: Integer read FAnimIdleTurnLeftIndex write FAnimIdleTurnLeftIndex; // ?
    property AnimIdleTurnRight: string read FAnimIdleTurnRight write SetAnimIdleTurnRight;
    property AnimIdleTurnRightIndex: Integer read FAnimIdleTurnRightIndex write FAnimIdleTurnRightIndex; // ?
    property AnimLeft: string read FAnimLeft write SetAnimLeft;
    property AnimLeftIndex: Integer read FAnimLeftIndex write FAnimLeftIndex; // ?
    property AnimRight: string read FAnimRight write SetAnimRight;
    property AnimRightIndex: Integer read FAnimRightIndex write FAnimRightIndex; // ?
    property Items: TPersistentObjectList read FItems write FItems; // ?
    property MaxMoveStep: Single read FMaxMoveStep write FMaxMoveStep; // ?
    property MaxStrafeDist: Single read FMaxStrafeDist write FMaxStrafeDist; // ?
    property MaxTurnAngle: Single read FMaxTurnAngle write FMaxTurnAngle; // ?
    property MinMoveStep: Single read FMinMoveStep write FMinMoveStep; // ?
    property Name: string read FName write FName; // ?
    property SlowSpeedDist: Single read FSlowSpeedDist write FSlowSpeedDist; // ?
    property StrafeMoveStep: Single read FStrafeMoveStep write FStrafeMoveStep; // ?
    property ZeroStart: Boolean read FZeroStart write FZeroStart; // ?
  end;

  { InstanceSize 12 }
  TXTrackPointLibrary = class(TObject)
  public
    FItems: TPersistentObjectList; // +4
    FFileName: string; // +8
    destructor Destroy; overload; override; // @009F1BF0
    function Add: TXTrackPointPreset; // @009F1C24
    procedure Clear; // @009F1C48
    procedure Delete(Index: Cardinal); // @009F1C54
    function GetCount: Integer; // @009F1C88
    function GetItemByIndex(Index: Integer): TXTrackPointPreset; // @009F1C90
    function GetItemByName(const Name: string): TXTrackPointPreset; // @009F1CC4
    function IndexOf(ATrackPointPreset: TXTrackPointPreset): Integer; // @009F1D04
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @009F1D10
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @009F1D54
    procedure LoadFromFile(const Name: string); // @009F1DA4
    procedure SaveToFile(const S: string); // @009F1DEC
    property Count: Integer read GetCount; // ?
    property ItemByIndex[Index: Integer]: TXTrackPointPreset read GetItemByIndex; // ?
    property ItemByName[const Name: string]: TXTrackPointPreset read GetItemByName; // ?
    property FileName: string read FFileName write FFileName; // ?
    property Items: TPersistentObjectList read FItems write FItems; // ?
  end;


implementation


constructor TXTrackPointMoveInfo.Create(AOwner: TXTrackPointPreset); {@009F0B84}
begin
end;

procedure TXTrackPointMoveInfo.LoadFromStruct(AParserStruct: TOSWParserStruct); {@009F0C08}
begin
end;

procedure TXTrackPointMoveInfo.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsSingle('MoveStep', FMoveStep);
    AParserStruct.WriteAsSingle('TurnRadius', FTurnRadius);
    AParserStruct.WriteAsSingle('IntervalMin', FIntervalMin);
    AParserStruct.WriteAsSingle('IntervalMax', FIntervalMax);
    AParserStruct.WriteAsSingle('AccelStart', FAccelStart);
    AParserStruct.WriteAsSingle('AccelStop', FAccelStop);
    AParserStruct.WriteAsSingle('MaxTurnAngle', FMaxTurnAngle);
    AParserStruct.WriteAsString('AnimCycle', FAnimCycle);
    AParserStruct.WriteAsString('AnimStart', FAnimStart);
    AParserStruct.WriteAsString('AnimStop', FAnimStop);
    AParserStruct.WriteAsString('AnimInc', FAnimInc);
    AParserStruct.WriteAsString('AnimDec', FAnimDec);
    AParserStruct.WriteAsString('AnimTLeft', FAnimTLeft);
    AParserStruct.WriteAsString('AnimTRight', FAnimTRight);
  end;
end;

procedure TXTrackPointMoveInfo.SetAnimCycle(const Value: string); {@009F10B4}
begin
end;

procedure TXTrackPointMoveInfo.SetAnimDec(const Value: string); {@009F10D0}
begin
end;

procedure TXTrackPointMoveInfo.SetAnimInc(const Value: string); {@009F10EC}
begin
end;

procedure TXTrackPointMoveInfo.SetAnimStart(const Value: string); {@009F1108}
begin
end;

procedure TXTrackPointMoveInfo.SetAnimStop(const Value: string); {@009F1124}
begin
end;

procedure TXTrackPointMoveInfo.SetAnimtLeft(const Value: string); {@009F1140}
begin
end;

procedure TXTrackPointMoveInfo.SetAnimtRight(const Value: string); {@009F115C}
begin
end;

function TXTrackPointMoveInfo.GetAnimIndexCycle(Actor: TOSWBaseSceneObject): Integer; {@009F1178}
begin
end;

function TXTrackPointMoveInfo.GetAnimIndexDec(Actor: TOSWBaseSceneObject): Integer; {@009F11A8}
begin
end;

function TXTrackPointMoveInfo.GetAnimIndexInc(Actor: TOSWBaseSceneObject): Integer; {@009F11D8}
begin
end;

function TXTrackPointMoveInfo.GetAnimIndexStart(Actor: TOSWBaseSceneObject): Integer; {@009F1208}
begin
end;

function TXTrackPointMoveInfo.GetAnimIndexStop(Actor: TOSWBaseSceneObject): Integer; {@009F1238}
begin
end;

function TXTrackPointMoveInfo.GetAnimIndEXTLeft(Actor: TOSWBaseSceneObject): Integer; {@009F1268}
begin
end;

function TXTrackPointMoveInfo.GetAnimIndEXTRight(Actor: TOSWBaseSceneObject): Integer; {@009F1298}
begin
end;

constructor TXTrackPointPreset.Create; {@009F12C8}
begin
end;

destructor TXTrackPointPreset.Destroy; {@009F1368}
begin
end;

procedure TXTrackPointPreset.Delete(Index: Cardinal);
begin
  if Index < FItems.Count then
    FItems.DeleteAndFree(Index);
end;

function TXTrackPointPreset.Add: TXTrackPointMoveInfo; {@009F13C4}
begin
end;

procedure TXTrackPointPreset.Clear; {@009F13E8}
begin
end;

function TXTrackPointPreset.GetItemByIndex(Index: Integer): TXTrackPointMoveInfo; {@009F13F4}
begin
end;

function TXTrackPointPreset.IndexOf(Item: TXTrackPointMoveInfo): Integer; {@009F1428}
begin
end;

procedure TXTrackPointPreset.ResOrt; {@009F1434}
begin
end;

function TXTrackPointPreset.GetCount: Integer; {@009F14EC}
begin
end;

function TXTrackPointPreset.GetIsValid: Boolean; {@009F14F4}
begin
end;

function TXTrackPointMoveInfo.GetNext: TXTrackPointMoveInfo; {@009F1500}
begin
end;

function TXTrackPointMoveInfo.GetPrev: TXTrackPointMoveInfo; {@009F152C}
begin
end;

procedure TXTrackPointPreset.LoadFromStruct(AParserStruct: TOSWParserStruct); {@009F1548}
begin
end;

procedure TXTrackPointPreset.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('Name', FName);
    AParserStruct.WriteAsSingle('MaxTurnAngle', FMaxTurnAngle);
    AParserStruct.WriteAsSingle('MaxStrafeDist', FMaxStrafeDist);
    AParserStruct.WriteAsSingle('StrafeMoveStep', FStrafeMoveStep);
    AParserStruct.WriteAsSingle('MinMoveStep', FMinMoveStep);
    AParserStruct.WriteAsSingle('MaxMoveStep', FMaxMoveStep);
    AParserStruct.WriteAsBoolean('ZeroStart', FZeroStart);
    AParserStruct.WriteAsSingle('SlowSpeedDist', FSlowSpeedDist);
    AParserStruct.WriteAsString('AnimIdleTurnLeft', FAnimIdleTurnLeft);
    AParserStruct.WriteAsString('AnimIdleTurnRight', FAnimIdleTurnRight);
    AParserStruct.WriteAsString('AnimIdle', FAnimIdle);
    AParserStruct.WriteAsString('AnimIdleStop', FAnimIdleStop);
    AParserStruct.WriteAsString('AnimForward', FAnimForward);
    AParserStruct.WriteAsString('AnimBackward', FAnimBackward);
    AParserStruct.WriteAsString('AnimLeft', FAnimLeft);
    AParserStruct.WriteAsString('AnimRight', FAnimRight);
    AParserStruct := AParserStruct.AddChild('Items');
    for I := 0 to Count - 1 do
      ItemByIndex[I].SaveToStruct(AParserStruct.AddChild('*'));
    {?? * addchild}
  end;
end;

destructor TXTrackPointLibrary.Destroy; {@009F1BF0}
begin
end;

function TXTrackPointLibrary.Add: TXTrackPointPreset; {@009F1C24}
begin
end;

procedure TXTrackPointLibrary.Clear;
begin
  FItems.Clean;
end;

procedure TXTrackPointLibrary.Delete(Index: Cardinal);
begin
  if Index < FItems.Count then
    FItems.DeleteAndFree(Index);
end;

function TXTrackPointLibrary.GetCount: Integer; {@009F1C88}
begin
end;

function TXTrackPointLibrary.GetItemByIndex(Index: Integer): TXTrackPointPreset; {@009F1C90}
begin
end;

function TXTrackPointLibrary.GetItemByName(const Name: string): TXTrackPointPreset; {@009F1CC4}
begin
end;

function TXTrackPointLibrary.IndexOf(ATrackPointPreset: TXTrackPointPreset): Integer;
begin
  Result := FItems.IndexOf(ATrackPointPreset);
end;

procedure TXTrackPointLibrary.LoadFromStruct(AParserStruct: TOSWParserStruct); {@009F1D10}
begin
end;

procedure TXTrackPointLibrary.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
begin
  if AParserStruct <> nil then
    for I := 0 to Count - 1 do
      ItemByIndex[I].SaveToStruct(AParserStruct.AddChild('*'));
end;

procedure TXTrackPointLibrary.LoadFromFile(const Name: string); {@009F1DA4}
begin
end;

procedure TXTrackPointLibrary.SaveToFile(const S: string);
var
  Parser: TOSWParserEx;
begin
  FFileName := S;
  Parser := TOSWParserEx.Create;
  SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToFile(S);
  Parser.Free;
end;

procedure TXTrackPointPreset.SetAnimIdle(const Value: string); {@009F1E38}
begin
end;

procedure TXTrackPointPreset.SetAnimIdleStop(const Value: string); {@009F1E54}
begin
end;

procedure TXTrackPointPreset.SetAnimIdleTurnLeft(const Value: string); {@009F1E70}
begin
end;

procedure TXTrackPointPreset.SetAnimIdleTurnRight(const Value: string); {@009F1E8C}
begin
end;

procedure TXTrackPointPreset.SetAnimForward(const Value: string); {@009F1EA8}
begin
end;

procedure TXTrackPointPreset.SetAnimBackward(const Value: string); {@009F1EC4}
begin
end;

procedure TXTrackPointPreset.SetAnimLeft(const Value: string); {@009F1EE0}
begin
end;

procedure TXTrackPointPreset.SetAnimRight(const Value: string); {@009F1EFC}
begin
end;

function TXTrackPointPreset.GetAnimIndexIdle(Actor: TOSWBaseSceneObject): Integer; {@009F1F18}
begin
end;

function TXTrackPointPreset.GetAnimIndexIdleStop(Actor: TOSWBaseSceneObject): Integer; {@009F1F48}
begin
end;

function TXTrackPointPreset.GetAnimIndexIdleTurnLeft(Actor: TOSWBaseSceneObject): Integer; {@009F1F78}
begin
end;

function TXTrackPointPreset.GetAnimIndexIdleTurnRight(Actor: TOSWBaseSceneObject): Integer; {@009F1FA8}
begin
end;

function TXTrackPointPreset.GetAnimIndexForward(Actor: TOSWBaseSceneObject): Integer; {@009F1FD8}
begin
end;

function TXTrackPointPreset.GetAnimIndexBackward(Actor: TOSWBaseSceneObject): Integer; {@009F2008}
begin
end;

function TXTrackPointPreset.GetAnimIndexLeft(Actor: TOSWBaseSceneObject): Integer; {@009F2038}
begin
end;

function TXTrackPointPreset.GetAnimIndexRight(Actor: TOSWBaseSceneObject): Integer; {@009F2068}
begin
end;

end.

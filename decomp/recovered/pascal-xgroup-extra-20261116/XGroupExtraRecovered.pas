unit XGroupExtraRecovered;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses Math;
type
  TVector3 = array[0..2] of Single;
  TActionCollection = class
    Gap004: array[0..7] of Byte;
    CountValue: Integer;
    procedure Slot00; virtual; abstract;
    procedure Slot01; virtual; abstract;
    procedure Slot02; virtual; abstract;
    procedure Slot03; virtual; abstract;
    procedure Slot04; virtual; abstract;
    procedure Slot05; virtual; abstract;
    procedure Slot06; virtual; abstract;
    procedure Slot07; virtual; abstract;
    procedure Slot08; virtual; abstract;
    procedure Slot09; virtual; abstract;
    procedure Slot10; virtual; abstract;
    procedure Slot11; virtual; abstract;
    procedure Slot12; virtual; abstract;
    procedure Slot13; virtual; abstract;
    procedure Slot14; virtual; abstract;
    procedure Slot15; virtual; abstract;
    procedure Slot16; virtual; abstract;
    procedure Slot17; virtual; abstract;
    procedure Slot18; virtual; abstract;
    procedure Clear; virtual;
    function GetItem(Index: Integer): Pointer;
    function RemoveItem(Index: Integer): Pointer;
  end;
  TAreaCollection = class
    Gap004: array[0..7] of Byte;
    CountValue: Integer;
    procedure Slot00; virtual; abstract;
    procedure Slot01; virtual; abstract;
    procedure Slot02; virtual; abstract;
    procedure Slot03; virtual; abstract;
    procedure Slot04; virtual; abstract;
    procedure Slot05; virtual; abstract;
    procedure Slot06; virtual; abstract;
    procedure Slot07; virtual; abstract;
    procedure Slot08; virtual; abstract;
    procedure Slot09; virtual; abstract;
    procedure Slot10; virtual; abstract;
    procedure Slot11; virtual; abstract;
    procedure Slot12; virtual; abstract;
    procedure Slot13; virtual; abstract;
    procedure Slot14; virtual; abstract;
    procedure Slot15; virtual; abstract;
    procedure Slot16; virtual; abstract;
    procedure Slot17; virtual; abstract;
    procedure Clear; virtual;
  end;
  TPlayer = class
    procedure CancelDelay(Group: Pointer);
  end;
  TWorld = class
    Gap004: array[0..15] of Byte;
    Height: Integer;
  end;
  TTrackList = class
    procedure ClearNative;
  end;
  TWorldManager = class
    function AllowsGroup(Group: Pointer): Boolean;
  end;
  TWorldRoot = class
    Gap004: array[0..103] of Byte;
    Manager: TWorldManager;
  end;
  PWorldRoot = ^TWorldRoot;
  TGroup = class
    Gap004: array[0..79] of Byte;
    Direction: TVector3;
    Gap060: array[0..15] of Byte;
    DirectDirection: TVector3;
    Gap07C: array[0..47] of Byte;
    CollectingIndex: Integer;
    Gap0B0: array[0..31] of Byte;
    Area: TAreaCollection;
    Gap0D4: array[0..55] of Byte;
    World: TWorld;
    Gap110: array[0..107] of Byte;
    Tracks: TTrackList;
    Actions: TActionCollection;
    Gap184: array[0..31] of Byte;
    Delay: Single;
    Gap1A8: array[0..7] of Byte;
    function PlayerNative: TPlayer;
    procedure CancelDelay;
    procedure ActionsClear;
    procedure AreaClear;
    procedure CollectingIndexSet(Value: Integer);
    function ActionsCount: Integer;
    function AreaCount: Integer;
    function HistoryCount: Integer;
    procedure HistoryDirection(Index: Integer; out Angle: Single);
    procedure GetDirectDirection(UseHistory: Boolean; out Output: TVector3);
    procedure GetDirection(UseHistory: Boolean; out Output: TVector3);
  end;
var WorldRootRef: PWorldRoot;
procedure RotateDirectionNative(var Vector: TVector3; Angle: Single);
implementation
procedure RotateDirectionNative(var Vector: TVector3; Angle: Single);
begin
end;
procedure TActionCollection.Clear;
begin
end;
procedure TAreaCollection.Clear;
begin
end;
function TActionCollection.GetItem(Index: Integer): Pointer;
begin
  Result := nil;
end;
function TActionCollection.RemoveItem(Index: Integer): Pointer;
begin
  Result := nil;
end;
procedure TPlayer.CancelDelay(Group: Pointer);
begin
end;
procedure TTrackList.ClearNative;
begin
end;
function TWorldManager.AllowsGroup(Group: Pointer): Boolean;
begin
  Result := False;
end;
function TGroup.PlayerNative: TPlayer;
begin
  Result := nil;
end;
procedure TGroup.CancelDelay;
begin
  if Delay > 0 then PlayerNative.CancelDelay(Self);
end;
procedure TGroup.ActionsClear;
begin
  Actions.Clear;
end;
procedure TGroup.AreaClear;
begin
  Area.Clear;
end;
procedure TGroup.CollectingIndexSet(Value: Integer);
begin
  CollectingIndex := Max(1, Value);
end;
function TGroup.ActionsCount: Integer;
begin
  Result := Actions.CountValue;
end;
function TGroup.AreaCount: Integer;
begin
  Result := Area.CountValue;
end;
function TGroup.HistoryCount: Integer;
begin
  Result := 0;
end;
procedure TGroup.HistoryDirection(Index: Integer; out Angle: Single);
begin
end;
procedure TGroup.GetDirectDirection(UseHistory: Boolean; out Output: TVector3);
const HalfTurnDegrees: Single = 180.0;
var Count: Integer; Angle: Single;
begin
  if UseHistory then begin
    Count := HistoryCount;
    if Count > 0 then begin
      HistoryDirection(Count - 1, Angle);
      RotateDirectionNative(Output, Angle + HalfTurnDegrees);
    end else Output := DirectDirection;
  end else Output := DirectDirection;
end;
procedure TGroup.GetDirection(UseHistory: Boolean; out Output: TVector3);
const HalfTurnDegrees: Single = 180.0;
var Count: Integer; Angle: Single;
begin
  if UseHistory then begin
    Count := HistoryCount;
    if Count > 0 then begin
      HistoryDirection(Count - 1, Angle);
      RotateDirectionNative(Output, Angle + HalfTurnDegrees);
    end else Output := Direction;
  end else Output := Direction;
end;
end.

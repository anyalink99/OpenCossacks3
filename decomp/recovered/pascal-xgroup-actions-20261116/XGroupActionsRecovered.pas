unit XGroupActionsRecovered;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
  TActionItem = class
    constructor Create;
  end;
  TActionItemClass = class of TActionItem;
  TActionList = class
    Gap004: array[0..7] of Byte;
    CountValue: Integer;
    procedure AddNative(Item: TActionItem);
    procedure RemoveNative(Index: Integer);
  end;
  TGroup = class
    Gap004: array[0..379] of Byte;
    Actions: TActionList;
    Gap184: array[0..43] of Byte;
    function AddAction: TActionItem;
    procedure ActionRemove(Index: Cardinal);
  end;
var ActionItemClass: TActionItemClass;
implementation
constructor TActionItem.Create;
begin inherited Create; end;
procedure TActionList.AddNative(Item: TActionItem);
begin end;
procedure TActionList.RemoveNative(Index: Integer);
begin end;
function TGroup.AddAction: TActionItem;
begin
  Result := ActionItemClass.Create;
  Actions.AddNative(Result);
end;
procedure TGroup.ActionRemove(Index: Cardinal);
begin
  if Int64(Index) < Actions.CountValue then Actions.RemoveNative(Index);
end;
end.

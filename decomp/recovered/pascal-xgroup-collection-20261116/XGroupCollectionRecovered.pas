unit XGroupCollectionRecovered;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses Classes;
type
  TGroupItem = class(TCollectionItem)
  private
    Gap00C: array[0..419] of Byte;
  public
    procedure ExecuteTick(Value: Pointer);
  end;
  TGroups = class(TCollection)
  private
    FContext: Pointer;
  public
    function GroupAt(Index: Integer): TGroupItem;
    function AddGroup: TGroupItem;
    procedure ExecuteTick(Value: Pointer);
  end;
implementation
procedure TGroupItem.ExecuteTick(Value: Pointer);
begin
end;
function TGroups.GroupAt(Index: Integer): TGroupItem;
begin
  Result := TGroupItem(Pointer(Items[Index]));
end;
function TGroups.AddGroup: TGroupItem;
begin
  Result := inherited Add as TGroupItem;
end;
procedure TGroups.ExecuteTick(Value: Pointer);
var I: Integer;
begin
  for I := 0 to Count - 1 do GroupAt(I).ExecuteTick(Value);
end;
end.

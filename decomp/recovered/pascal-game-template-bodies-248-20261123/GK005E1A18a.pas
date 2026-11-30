unit GK005E1A18a;
interface
type
TItem = class(TObject) end;
TL005E1A18 = class(TObject)
  Pad: array[0..7] of Byte;
  FCount: Integer;
  function dep_0089DF30(Index: Integer): TObject;
end;
TV005E1A18 = class(TObject)
  FList: TL005E1A18;
  function sub_005E1A18(Index: Integer): TItem;
end;
implementation
function TL005E1A18.dep_0089DF30(Index: Integer): TObject; begin Result := nil; end;
function TV005E1A18.sub_005E1A18(Index: Integer): TItem;
begin
  if (Index >= 0) and (Index < FList.FCount) then
    Result := TItem(FList.dep_0089DF30(Index))
  else
    Result := nil;
end;
end.

unit GB00859E50;
interface
type
TL00859E50 = class(TObject)
  Pad: array[0..7] of Byte;
  FCount: Integer;
  function dep_0089DF30(Index: Integer): Pointer;
end;
TV00859E50 = class(TObject)
  Pad: array[0..15] of Byte;
  FList: TL00859E50;
  function sub_00859E50(Index: Integer): Pointer;
end;
implementation
function TL00859E50.dep_0089DF30(Index: Integer): Pointer; begin Result := nil; end;
function TV00859E50.sub_00859E50(Index: Integer): Pointer;
begin
  repeat
  Self := Self;
  if (Index >= 0) and (Index < FList.FCount) then
    Result := FList.dep_0089DF30(Index)
  else
    Result := nil;
  until True;
end;
end.

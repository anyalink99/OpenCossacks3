unit GB005E1A18;
interface
type
TL005E1A18 = class(TObject)
  Pad: array[0..7] of Byte;
  FCount: Integer;
  function dep_0089DF30(Index: Integer): Pointer;
end;
TV005E1A18 = class(TObject)
  FList: TL005E1A18;
  function sub_005E1A18(Index: Integer): Pointer;
end;
implementation
function TL005E1A18.dep_0089DF30(Index: Integer): Pointer; begin Result := nil; end;
function TV005E1A18.sub_005E1A18(Index: Integer): Pointer;
begin
  repeat
  if (Index >= 0) and (Index < FList.FCount) then
    Result := FList.dep_0089DF30(Index)
  else
    Result := nil;
  Self := Self;
  until True;
end;
end.

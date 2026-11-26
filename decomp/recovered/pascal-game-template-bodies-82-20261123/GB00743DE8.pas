unit GB00743DE8;
interface
type
TI = class(TObject)
  F4: Integer;
end;
TL = class(TObject)
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TL;
  function dep_00743E60: Integer;
  function sub_00743DE8(P: Integer): Integer;
end;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function TX.dep_00743E60: Integer; begin Result := 0; end;
function TX.sub_00743DE8(P: Integer): Integer;
begin
  for Result := 0 to dep_00743E60 - 1 do
    if FA0.dep_0089DF30(Result).F4 = P then Exit;
  Result := -1;
end;
end.

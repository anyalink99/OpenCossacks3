unit GB0089316C;
interface
type
TY = class(TObject)
  function dep_00893908(P: TObject): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TY;
  function M: Integer;
end;
implementation
function TY.dep_00893908(P: TObject): Integer; begin Result := 0; end;
function TX.M: Integer;
begin
  if F1C <> nil then Result := F1C.dep_00893908(Self) else Result := -1;
end;
end.

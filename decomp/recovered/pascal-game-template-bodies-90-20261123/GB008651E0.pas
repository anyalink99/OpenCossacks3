unit GB008651E0;
interface
type
TY = class(TObject)
  function dep_004AA714(P: Integer): Integer;
end;
TX = class(TObject)
  Pad0: array[0..$2C-5] of Byte;
  F2C: TY;
  function M(P: Integer): Integer;
end;
implementation
function TY.dep_004AA714(P: Integer): Integer; begin Result := 0; end;
function TX.M(P: Integer): Integer;
begin
  if F2C <> nil then Result := F2C.dep_004AA714(P) else Result := -1;
end;
end.

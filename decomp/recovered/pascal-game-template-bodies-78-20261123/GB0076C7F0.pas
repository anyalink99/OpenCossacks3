unit GB0076C7F0;
interface
type
TG = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Boolean;
  Pad1: array[0..66] of Byte;
  FA8: Single;
  FAC: Single;
  function dep_00775F00: Single;
  function dep_00775FA0: Single;
end;
TX = class(TObject)
  Pad0: array[0..695] of Byte;
  F2BC: TG;
  function sub_0076C7F0(X, Y: Integer): Boolean;
end;
implementation
function TG.dep_00775F00: Single; begin Result := 0; end;
function TG.dep_00775FA0: Single; begin Result := 0; end;
function TX.sub_0076C7F0(X, Y: Integer): Boolean;
var L: TG;
begin
  L := F2BC;
  if (L <> nil) and L.F64 and
    (X >= L.dep_00775F00 - Round(F2BC.FA8 / 2)) and
    (X <= F2BC.dep_00775F00 - Round(F2BC.FA8 / 2) + F2BC.FA8) and
    (Y >= F2BC.dep_00775FA0 - Round(F2BC.FAC / 2)) and
    (Y <= F2BC.dep_00775FA0 - Round(F2BC.FAC / 2) + F2BC.FAC) then
    Result := True
  else
    Result := False;
end;
end.

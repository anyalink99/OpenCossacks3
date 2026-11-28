unit GB0076D624;
interface
type
TQ = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
end;
TG = class(TObject)
  procedure dep_00863A38(A: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$2C0-5] of Byte;
  F2C0: TG;
  Pad1: array[0..$32C-$2C4-1] of Byte;
  F32C: TObject;
  procedure dep_0076C95C;
  procedure sub_0076D624(A: Integer; P: TQ);
end;
var
  dep_008FCCAC: ^Integer;
  dep_008FC518: ^Byte;
implementation
procedure TG.dep_00863A38(A: TObject); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.sub_0076D624(A: Integer; P: TQ);
begin
repeat
  if (F32C <> nil) and (F2C0 <> nil) then begin
    if P = nil then dep_008FCCAC^ := 0 else dep_008FCCAC^ := P.F10;
    dep_008FC518^ := 41;
    F2C0.dep_00863A38(F32C);
    dep_0076C95C;
  end;
until True;
end;
end.

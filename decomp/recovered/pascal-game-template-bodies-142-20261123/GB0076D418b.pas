unit GB0076D418b;
interface
type
TZ = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
end;
TQ = class(TObject)
  procedure dep_00863FD0(const A, B: string);
  procedure dep_008640F4(const A: string; B: Integer);
  procedure dep_00863A38(P: TObject);
end;
TX = class(TObject)
  Pad: array[0..$2C0-5] of Byte;
  F2C0: TQ;
  Pad2: array[0..$32C-$2C4-1] of Byte;
  F32C: TObject;
  procedure dep_0076C95C;
  procedure M(A: Integer; B: TZ);
end;
var dep_008FC518: PByte;
implementation
procedure TQ.dep_00863FD0(const A, B: string); begin end;
procedure TQ.dep_008640F4(const A: string; B: Integer); begin end;
procedure TQ.dep_00863A38(P: TObject); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.M(A: Integer; B: TZ);
begin
  repeat
  if (F32C <> nil) and (F2C0 <> nil) then begin
    if B = nil then F2C0.dep_00863FD0('tag', '0')
    else F2C0.dep_008640F4('tag', B.F10);
    dep_008FC518^ := 3;
    F2C0.dep_00863A38(F32C);
    dep_0076C95C;
  end;
  until True;
end;
end.

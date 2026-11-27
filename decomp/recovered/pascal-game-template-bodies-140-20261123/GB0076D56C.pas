unit GB0076D56C;
// sym: TX.sub_0076D56C
interface
type
TQ = class(TObject) procedure dep_00863A38(P: Pointer); end;
TX = class(TObject)
  Pad: array[4..$2BF] of Byte;
  F2C0: TQ;
  Pad2: array[$2C4..$32B] of Byte;
  F32C: Pointer;
  procedure dep_0076C95C;
  procedure sub_0076D56C(A: Integer; B: Boolean);
end;
var dep_008FC518: ^Boolean;
implementation
procedure TQ.dep_00863A38(P: Pointer); begin end;
procedure TX.dep_0076C95C; begin end;
procedure TX.sub_0076D56C(A: Integer; B: Boolean);
begin
  repeat
  if (F32C <> nil) and (F2C0 <> nil) then begin
    dep_008FC518^ := B;
    F2C0.dep_00863A38(F32C);
    dep_0076C95C;
  end;
  until True;
end;
end.

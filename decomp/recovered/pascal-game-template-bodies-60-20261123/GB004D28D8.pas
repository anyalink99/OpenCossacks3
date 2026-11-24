unit GB004D28D8;
interface
type
TW004D28D8_0 = class;
TW004D28D8_0 = class(TObject)
  Pad0: array[0..305] of Byte;
  F136: Byte;
  procedure dep_004D2938;
end;
procedure sub_004D28D8(A: TW004D28D8_0; B: Byte);
implementation
procedure TW004D28D8_0.dep_004D2938;
begin end;
procedure sub_004D28D8(A: TW004D28D8_0; B: Byte);
begin
  if B = A.F136 then Exit;
  A.F136 := B;
  A.dep_004D2938;
end;
end.

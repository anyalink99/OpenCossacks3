unit GB0057BBC8;
interface
type
TW0057BBC8_0 = class;
TW0057BBC8_0 = class(TObject)
  Pad0: array[0..98] of Byte;
  F67: Byte;
end;
procedure sub_0057BBC8(A: TW0057BBC8_0; B: Byte);
implementation
procedure sub_0057BBC8(A: TW0057BBC8_0; B: Byte);
begin
  if B = A.F67 then Exit;
  A.F67 := B;
end;
end.

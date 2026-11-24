unit GB004D28B0;
interface
type
TW004D28B0_0 = class;
TW004D28B0_0 = class(TObject)
  Pad0: array[0..303] of Byte;
  F134: Byte;
  procedure dep_004D2938;
end;
procedure sub_004D28B0(A: TW004D28B0_0; B: Byte);
implementation
procedure TW004D28B0_0.dep_004D2938;
begin end;
procedure sub_004D28B0(A: TW004D28B0_0; B: Byte);
begin
  if B = A.F134 then Exit;
  A.F134 := B;
  A.dep_004D2938;
end;
end.

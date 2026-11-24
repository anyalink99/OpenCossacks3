unit GB004D28C4;
interface
type
TW004D28C4_0 = class;
TW004D28C4_0 = class(TObject)
  Pad0: array[0..304] of Byte;
  F135: Byte;
  procedure dep_004D2938;
end;
procedure sub_004D28C4(A: TW004D28C4_0; B: Byte);
implementation
procedure TW004D28C4_0.dep_004D2938;
begin end;
procedure sub_004D28C4(A: TW004D28C4_0; B: Byte);
begin
  if B = A.F135 then Exit;
  A.F135 := B;
  A.dep_004D2938;
end;
end.

unit GB004D27E0;
interface
type
TW004D27E0_0 = class;
TW004D27E0_0 = class(TObject)
  Pad0: array[0..270] of Byte;
  F113: Byte;
end;
procedure sub_004D27E0(A: TW004D27E0_0; B: Byte);
implementation
procedure sub_004D27E0(A: TW004D27E0_0; B: Byte);
begin
  if B = A.F113 then Exit;
  A.F113 := B;
end;
end.

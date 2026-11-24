unit GB0084A4F8;
interface
type
TV0084A4F8 = class;
TW0084A4F8_1 = class;
TV0084A4F8 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0084A4F8_1;
  Pad1: array[0..7] of Byte;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  F26: Byte;
  F27: Byte;
  F28: Byte;
  F29: Byte;
  procedure sub_0084A4F8;
end;
TW0084A4F8_1 = class(TObject)
  procedure dep_0084A0E0;
end;
const dep_0084A544: Byte = 0;
implementation
procedure TW0084A4F8_1.dep_0084A0E0;
begin end;
procedure TV0084A4F8.sub_0084A4F8;
begin
  if F8 <> nil then begin
F8.dep_0084A0E0;
end;
  F1C := 0;
  F20 := 1065353216;
  F14 := 0;
  F18 := 0;
  F24 := dep_0084A544;
  F25 := dep_0084A544;
  F26 := dep_0084A544;
  F27 := 0;
  F28 := 3;
  F29 := 0;
end;
end.

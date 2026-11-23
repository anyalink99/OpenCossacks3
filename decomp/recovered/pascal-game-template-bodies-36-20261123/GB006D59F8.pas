unit GB006D59F8;
interface
type
TW006D59F8_0 = class;
TV006D59F8 = class;
TW006D59F8_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
end;
TV006D59F8 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  procedure dep_004CCA10(P0: TObject);
  procedure sub_006D59F8(A: TW006D59F8_0);
end;
TC006C8D1C = class(TW006D59F8_0) end;
implementation
procedure TV006D59F8.dep_004CCA10(P0: TObject);
begin end;
procedure TV006D59F8.sub_006D59F8(A: TW006D59F8_0);
begin
  if (A is TC006C8D1C) then begin
F10 := A.F10;
end;
  dep_004CCA10(A);
end;
end.

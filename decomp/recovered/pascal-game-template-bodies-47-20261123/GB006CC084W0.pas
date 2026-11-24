unit GB006CC084W0;
interface
type
TW006CC084_0 = class;
TV006CC084 = class;
TW006CC084_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  Pad1: array[0..0] of Byte;
  F12: Byte;
  Pad2: array[0..0] of Byte;
  F14: Byte;
  F15: Byte;
end;
TV006CC084 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Byte;
  Pad1: array[0..0] of Byte;
  F12: Byte;
  Pad2: array[0..0] of Byte;
  F14: Byte;
  F15: Byte;
  procedure dep_004CCA10(P0: TObject);
  procedure sub_006CC084(A: TW006CC084_0);
end;
TC006C8780 = class(TW006CC084_0) end;
implementation
procedure TV006CC084.dep_004CCA10(P0: TObject);
begin end;
procedure TV006CC084.sub_006CC084(A: TW006CC084_0);
begin
  if (A is TC006C8780) then begin
with TW006CC084_0(A) do begin
Self.F10 := F10;
Self.F12 := F12;
Self.F14 := F14;
Self.F15 := F15;
end;
end;
  dep_004CCA10(A);
end;
end.

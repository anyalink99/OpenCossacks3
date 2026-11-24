unit GB006D813CW0;
interface
type
TW006D813C_0 = class;
TV006D813C = class;
TW006D813C_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Byte;
end;
TV006D813C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  procedure dep_004CCA10(P0: TObject);
  procedure sub_006D813C(A: TW006D813C_0);
end;
TC006C8FAC = class(TW006D813C_0) end;
implementation
procedure TV006D813C.dep_004CCA10(P0: TObject);
begin end;
procedure TV006D813C.sub_006D813C(A: TW006D813C_0);
begin
  if (A is TC006C8FAC) then begin
with TW006D813C_0(A) do begin
Self.F18 := F18;
Self.F14 := F14;
Self.F10 := F10;
end;
end;
  dep_004CCA10(A);
end;
end.

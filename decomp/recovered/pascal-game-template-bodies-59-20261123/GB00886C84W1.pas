unit GB00886C84W1;
interface
type
TW00886C84_0 = class;
TV00886C84 = class;
TW00886C84_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Boolean;
  F15: Boolean;
  F16: Boolean;
end;
TV00886C84 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Boolean;
  F15: Boolean;
  F16: Boolean;
  procedure dep_00886CC8(P0: Integer);
  procedure dep_004CCA10(P0: TObject);
  procedure sub_00886C84(A: TW00886C84_0);
end;
TC00885104 = class(TW00886C84_0) end;
implementation
procedure TV00886C84.dep_00886CC8(P0: Integer);
begin end;
procedure TV00886C84.dep_004CCA10(P0: TObject);
begin end;
procedure TV00886C84.sub_00886C84(A: TW00886C84_0);
begin
  if (A is TC00885104) then begin
with TW00886C84_0(A) do begin
dep_00886CC8(F10);
Self.F14 := F14;
Self.F15 := F15;
Self.F16 := F16;
end;
end;
  dep_004CCA10(A);
end;
end.

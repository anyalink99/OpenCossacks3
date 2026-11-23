unit GB00886CC8;
interface
type
TV00886CC8 = class;
TW00886CC8_2 = class;
TV00886CC8 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00886CC8_2;
  procedure sub_00886CC8(A: TW00886CC8_2);
end;
TW00886CC8_2 = class(TObject)
  procedure dep_008857BC(P0: TObject);
end;
procedure dep_008857E4(P0: TObject; P1: TObject);
implementation
procedure TW00886CC8_2.dep_008857BC(P0: TObject);
begin end;
procedure dep_008857E4(P0: TObject; P1: TObject);
begin end;
procedure TV00886CC8.sub_00886CC8(A: TW00886CC8_2);
var T0: TW00886CC8_2;
begin
  T0 := F10;
  if T0 = A then Exit;
  if T0 <> nil then begin
dep_008857E4(T0, Self);
end;
  if A = nil then Exit;
  A.dep_008857BC(Self);
end;
end.

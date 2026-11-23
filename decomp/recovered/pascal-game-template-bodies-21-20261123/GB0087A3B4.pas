unit GB0087A3B4;
interface
type
TV0087A3B4 = class;
TW0087A3B4_2 = class;
TV0087A3B4 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0087A3B4_2;
  procedure sub_0087A3B4(A: TW0087A3B4_2);
end;
TW0087A3B4_2 = class(TObject)
  procedure dep_00879C54(P0: TObject);
end;
procedure dep_00879C7C(P0: TObject; P1: TObject);
implementation
procedure TW0087A3B4_2.dep_00879C54(P0: TObject);
begin end;
procedure dep_00879C7C(P0: TObject; P1: TObject);
begin end;
procedure TV0087A3B4.sub_0087A3B4(A: TW0087A3B4_2);
var T0: TW0087A3B4_2;
begin
  T0 := F10;
  if T0 = A then Exit;
  if T0 <> nil then begin
dep_00879C7C(T0, Self);
end;
  if A = nil then Exit;
  A.dep_00879C54(Self);
end;
end.

unit GB008038A8;
interface
type
TV008038A8 = class;
TW008038A8_2 = class;
TV008038A8 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW008038A8_2;
  procedure sub_008038A8(A: TW008038A8_2);
end;
TW008038A8_2 = class(TObject)
  procedure dep_0080317C(P0: TObject);
end;
procedure dep_008031C8(P0: TObject; P1: TObject);
implementation
procedure TW008038A8_2.dep_0080317C(P0: TObject);
begin end;
procedure dep_008031C8(P0: TObject; P1: TObject);
begin end;
procedure TV008038A8.sub_008038A8(A: TW008038A8_2);
var T0: TW008038A8_2;
begin
  T0 := F10;
  if T0 = A then Exit;
  if T0 <> nil then begin
dep_008031C8(T0, Self);
end;
  if A = nil then Exit;
  A.dep_0080317C(Self);
end;
end.

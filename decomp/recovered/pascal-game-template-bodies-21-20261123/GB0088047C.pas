unit GB0088047C;
interface
type
TV0088047C = class;
TW0088047C_2 = class;
TV0088047C = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0088047C_2;
  procedure sub_0088047C(A: TW0088047C_2);
end;
TW0088047C_2 = class(TObject)
  procedure dep_0087E608(P0: TObject);
end;
procedure dep_0087E630(P0: TObject; P1: TObject);
implementation
procedure TW0088047C_2.dep_0087E608(P0: TObject);
begin end;
procedure dep_0087E630(P0: TObject; P1: TObject);
begin end;
procedure TV0088047C.sub_0088047C(A: TW0088047C_2);
var T0: TW0088047C_2;
begin
  T0 := F10;
  if T0 = A then Exit;
  if T0 <> nil then begin
dep_0087E630(T0, Self);
end;
  if A = nil then Exit;
  A.dep_0087E608(Self);
end;
end.

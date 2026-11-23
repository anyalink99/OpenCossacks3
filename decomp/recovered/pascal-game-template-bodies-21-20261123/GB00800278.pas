unit GB00800278;
interface
type
TV00800278 = class;
TW00800278_2 = class;
TV00800278 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00800278_2;
  procedure sub_00800278(A: TW00800278_2);
end;
TW00800278_2 = class(TObject)
  procedure dep_007FFCF0(P0: TObject);
end;
procedure dep_007FFD18(P0: TObject; P1: TObject);
implementation
procedure TW00800278_2.dep_007FFCF0(P0: TObject);
begin end;
procedure dep_007FFD18(P0: TObject; P1: TObject);
begin end;
procedure TV00800278.sub_00800278(A: TW00800278_2);
var T0: TW00800278_2;
begin
  T0 := F10;
  if T0 = A then Exit;
  if T0 <> nil then begin
dep_007FFD18(T0, Self);
end;
  if A = nil then Exit;
  A.dep_007FFCF0(Self);
end;
end.

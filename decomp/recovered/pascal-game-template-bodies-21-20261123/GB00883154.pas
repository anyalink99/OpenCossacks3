unit GB00883154;
interface
type
TV00883154 = class;
TW00883154_2 = class;
TV00883154 = class(TObject)
  Pad0: array[0..79] of Byte;
  F54: TW00883154_2;
  procedure sub_00883154(A: TW00883154_2);
end;
TW00883154_2 = class(TObject)

end;
procedure dep_00884430(P0: TObject; P1: TObject);
procedure dep_008843F8(P0: TObject; P1: TObject);
implementation
procedure dep_00884430(P0: TObject; P1: TObject);
begin end;
procedure dep_008843F8(P0: TObject; P1: TObject);
begin end;
procedure TV00883154.sub_00883154(A: TW00883154_2);
var T0: TW00883154_2; T1: TW00883154_2;
begin
  T0 := F54;
  if T0 = A then Exit;
  if T0 <> nil then begin
dep_00884430(T0, Self);
end;
  F54 := A;
  T1 := F54;
  if T1 = nil then Exit;
  dep_008843F8(T1, Self);
end;
end.

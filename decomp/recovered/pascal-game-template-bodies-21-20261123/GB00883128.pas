unit GB00883128;
interface
type
TV00883128 = class;
TW00883128_2 = class;
TV00883128 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TW00883128_2;
  procedure sub_00883128(A: TW00883128_2);
end;
TW00883128_2 = class(TObject)

end;
procedure dep_0050ABEC(P0: TObject; P1: TObject);
procedure dep_0050ABAC(P0: TObject; P1: TObject);
implementation
procedure dep_0050ABEC(P0: TObject; P1: TObject);
begin end;
procedure dep_0050ABAC(P0: TObject; P1: TObject);
begin end;
procedure TV00883128.sub_00883128(A: TW00883128_2);
var T0: TW00883128_2; T1: TW00883128_2;
begin
  T0 := F40;
  if T0 = A then Exit;
  if T0 <> nil then begin
dep_0050ABEC(T0, Self);
end;
  F40 := A;
  T1 := F40;
  if T1 = nil then Exit;
  dep_0050ABAC(T1, Self);
end;
end.

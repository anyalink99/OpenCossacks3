unit GB00703CFC;
interface
type
TV00703CFC = class;
TW00703CFC_2 = class;
TV00703CFC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW00703CFC_2;
  procedure sub_00703CFC(A: TW00703CFC_2);
end;
TW00703CFC_2 = class(TObject)

end;
procedure dep_0050ABEC(P0: TObject; P1: TObject);
procedure dep_0050ABAC(P0: TObject; P1: TObject);
implementation
procedure dep_0050ABEC(P0: TObject; P1: TObject);
begin end;
procedure dep_0050ABAC(P0: TObject; P1: TObject);
begin end;
procedure TV00703CFC.sub_00703CFC(A: TW00703CFC_2);
var T0: TW00703CFC_2; T1: TW00703CFC_2;
begin
  T0 := F34;
  if T0 = A then Exit;
  if T0 <> nil then begin
dep_0050ABEC(T0, Self);
end;
  F34 := A;
  T1 := F34;
  if T1 = nil then Exit;
  dep_0050ABAC(T1, Self);
end;
end.

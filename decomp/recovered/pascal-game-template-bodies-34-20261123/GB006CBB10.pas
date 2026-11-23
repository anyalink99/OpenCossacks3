unit GB006CBB10;
interface
type
TV006CBB10 = class;
TW006CBB10_1 = class;
TW006CBB10_2 = class;
TV006CBB10 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: Single;
  FA4: Single;
  Pad1: array[0..2] of Byte;
  FAB: Boolean;
  procedure sub_006CBB10(A: TW006CBB10_1);
end;
TW006CBB10_1 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: TW006CBB10_2;
end;
TW006CBB10_2 = class(TObject)
  procedure dep_0088F6E0(P0: Integer; P1: Single);
end;
implementation
procedure TW006CBB10_2.dep_0088F6E0(P0: Integer; P1: Single);
begin end;
procedure TV006CBB10.sub_006CBB10(A: TW006CBB10_1);
var SelfP: TV006CBB10;
begin
  SelfP := Self;
  if not SelfP.FAB then Exit;
  A.F64.dep_0088F6E0(1028, SelfP.FA0);
  A.F64.dep_0088F6E0(1029, SelfP.FA4);
  SelfP.FAB := False;
end;
end.

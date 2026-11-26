//5D1EFC 167 @Outer
unit GB005D1EFC;
interface
type
TL = class;
TM = class;
TX = class
  procedure dep_0088F1B8(A: TObject; L: TL; M: TM);
  procedure dep_0088F2D0(C: Integer);
  procedure dep_0088F318(C: Integer);
  procedure dep_0088F244(A: TObject; L: TL);
end;
TL = class
  Pad: array[0..$5F] of Byte;
  F64: TX;
end;
TM = class
  Pad: array[0..$47] of Byte;
  F4C: Integer;
  F50: Integer;
  Pad2: array[0..$F] of Byte;
  F64: Integer;
  procedure dep_005D27DC(L: TL; X: Integer; P4: Integer; P5: Byte; P6, P7, P8: Integer);
end;
TB = class
  F4: Integer;
  F8: Integer;
end;
procedure Outer;
implementation
procedure TX.dep_0088F1B8(A: TObject; L: TL; M: TM); begin end;
procedure TX.dep_0088F2D0(C: Integer); begin end;
procedure TX.dep_0088F318(C: Integer); begin end;
procedure TX.dep_0088F244(A: TObject; L: TL); begin end;
procedure TM.dep_005D27DC(L: TL; X: Integer; P4: Integer; P5: Byte; P6, P7, P8: Integer); begin end;
procedure Outer;
var L: TL; M: TM; F: Byte;
  procedure sub_005D1EFC(A: TObject; B: TB; C: Integer);
  begin
    if A <> nil then L.F64.dep_0088F1B8(A, L, M);
    L.F64.dep_0088F2D0(C);
    M.dep_005D27DC(L, B.F8, M.F64, F, M.F4C, M.F50, 0);
    L.F64.dep_0088F318(C);
    if A <> nil then L.F64.dep_0088F244(A, L);
  end;
begin
  L := nil; M := nil; F := 0;
  sub_005D1EFC(nil, nil, 0);
end;
end.

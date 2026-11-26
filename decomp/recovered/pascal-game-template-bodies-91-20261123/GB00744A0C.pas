unit GB00744A0C;
//SYM TX.sub_00744A0C
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TVec4 = record X, Y, Z, W: Single; end;
TB = class(TObject)
  procedure dep_004CA538(G: Pointer; var V: TVec3);
  function dep_004CA360: TVec4;
  function dep_004CA3B8: TVec4;
end;
TI = class(TObject)
  F4: TB; F8: TVec3; F14: TVec3; F20: TVec3; F2C: TVec3;
end;
PP = ^TP;
TP = record Pad: array[0..$87] of Byte; F88: TVec3; end;
TX = class(TObject)
  function dep_00743E60: Integer;
  function dep_00743E24(I: Integer): TI;
  procedure sub_00744A0C(P: Pointer);
end;
var dep_008FC308: Pointer;
function dep_004A215C(const M: TVec4): TVec3;
procedure dep_004A2504(const A: TVec3; B: PVec3; var V: TVec3);
implementation
procedure TB.dep_004CA538(G: Pointer; var V: TVec3); begin end;
function TB.dep_004CA360: TVec4; begin end;
function TB.dep_004CA3B8: TVec4; begin end;
function TX.dep_00743E60: Integer; begin Result := 0; end;
function TX.dep_00743E24(I: Integer): TI; begin Result := nil; end;
function dep_004A215C(const M: TVec4): TVec3; begin end;
procedure dep_004A2504(const A: TVec3; B: PVec3; var V: TVec3); begin end;
procedure TX.sub_00744A0C(P: Pointer);
var I: Integer; It: TI; V: TVec3;
begin
  for I := 0 to dep_00743E60 - 1 do
  begin
    It := dep_00743E24(I);
    It.F4.dep_004CA538(dep_008FC308, V);
    It.F14 := V;
    V := dep_004A215C(It.F4.dep_004CA360);
    It.F20 := V;
    V := dep_004A215C(It.F4.dep_004CA3B8);
    It.F2C := V;
    dep_004A2504(It.F14, PVec3(Integer(P) + $88), V);
    It.F8 := V;
  end;
end;
end.

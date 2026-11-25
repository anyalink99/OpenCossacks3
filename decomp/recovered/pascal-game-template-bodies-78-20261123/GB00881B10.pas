unit GB00881B10;
interface
type
TVec3 = record X, Y, Z: Single; end;
PVec3 = ^TVec3;
TU = record
  case Integer of
    0: (V: TVec3);
    1: (A, B: Single; C: Integer);
end;
TN = class(TObject)
  F4: TU;
  F10: Single;
  F14: Integer;
  F18: Single;
  F1C: TVec3;
  F28: Single;
  function dep_0089DFCC: TN;
end;
T4 = class(TObject)
  function dep_008831F8: TN;
end;
T14 = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  procedure dep_0089DD90(N: TN);
end;
T44 = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: Single;
  F2C: Single;
end;
TX = class(TObject)
  F4: T4;
  Pad0: array[0..$14-$8-1] of Byte;
  F14: T14;
  Pad1: array[0..$44-$18-1] of Byte;
  F44: T44;
  procedure sub_00881B10(const P: TVec3; S: Single);
end;
var dep_008FC834: PVec3;
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A31FC(const A: TVec3): Single;
function dep_004A368C(const A: TVec3; S: Single): TVec3;
implementation
function T4.dep_008831F8: TN; begin end;
function TN.dep_0089DFCC: TN; begin end;
procedure T14.dep_0089DD90(N: TN); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A31FC(const A: TVec3): Single; begin end;
function dep_004A368C(const A: TVec3; S: Single): TVec3; begin end;
procedure TX.sub_00881B10(const P: TVec3; S: Single);
var
  N, L: TN;
begin
  Self := Self;
  N := F4.dep_008831F8;
  N := N;
  N.F4.V := P;
  N.F10 := S;
  N.F14 := 0;
  N.F18 := Random * F44.F2C + (Random - 0.5) * F44.F28;
  N.F1C := dep_008FC834^;
  N.F28 := 0;
  L := TN(F14);
  if L.F4.C > 0 then
  begin
    L := L.dep_0089DFCC;
    L.F1C := dep_004A2504(P, L.F4.V);
    L.F28 := dep_004A31FC(L.F1C);
    if L.F28 = 0 then
      L.F1C := dep_008FC834^
    else
    begin
      L.F1C := dep_004A368C(L.F1C, 1 / L.F28);
    end;
  end;
  F14.dep_0089DD90(N);
end;
end.

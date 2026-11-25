unit GB007272C4;
interface
type
TBoolArr = array[0..100000] of Boolean;
PBoolArr = ^TBoolArr;
TRowArr = array[0..100000] of PBoolArr;
PRowArr = ^TRowArr;
TE8 = class(TObject)
  Pad0: array[0..$118-$4-1] of Byte;
  F118: Single;
end;
TOb = class(TObject)
  Pad0: array[0..$D4-$4-1] of Byte;
  FD4: Integer;
  FD8: Integer;
  Pad1: array[0..$E8-$DC-1] of Byte;
  FE8: TE8;
end;
TX = class(TObject)
  Pad0: array[0..$B0-$4-1] of Byte;
  FB0: PRowArr;
  function dep_0071D89C: TOb;
  procedure sub_007272C4(V: Boolean; X, Z, R: Single);
end;
function dep_00439FEC(E: Extended): Integer;
function dep_00439FBC(E: Extended): Integer;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
implementation
function TX.dep_0071D89C: TOb; begin end;
function dep_00439FEC(E: Extended): Integer; begin end;
function dep_00439FBC(E: Extended): Integer; begin end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin end;
procedure TX.sub_007272C4(V: Boolean; X, Z, R: Single);
var
  W, H, Y0, Y1: Integer;
  F1C, F20, F24, F28: Single;
  B, J, I: Integer;
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  B := dep_00439FEC(dep_0071D89C.FE8.F118);
  F1C := X - R + B + W div 2;
  F20 := X + R + B + W div 2;
  F24 := -Z - R + B + H div 2;
  F28 := -Z + R + B + H div 2;
  J := dep_00439FEC(F1C);
  Y0 := dep_00439FEC(F24);
  I := dep_00439FBC(F20);
  Y1 := dep_00439FBC(F28);
  I := I; I := I; I := I; I := I; I := I; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; B := B; 
  for I := J to I do
    for J := Y0 to Y1 do
      if dep_004A6B30(I, 0, B * 2 + W) and dep_004A6B30(J, 0, B * 2 + H) then
        if Sqr(I - X - B - W div 2) + Sqr(J + Z - B - H div 2) <= Sqr(R) then
          FB0^[I]^[J] := V;
end;
end.

unit GB00726D2C;
interface
type
TC8 = class(TObject)
  procedure dep_0082EE04(A, B: Integer; T: Single);
end;
TOb = class(TObject)
  Pad0: array[0..$C8-$4-1] of Byte;
  FC8: TC8;
  Pad1: array[0..$D4-$CC-1] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TX = class(TObject)
  function dep_0071D89C: TOb;
  procedure sub_00726D2C(X, Z, R, Tag: Single);
end;
function dep_00439FEC(E: Extended): Integer;
function dep_00439FBC(E: Extended): Integer;
function dep_004A6B30(V, Lo, Hi: Single): Boolean;
implementation
procedure TC8.dep_0082EE04(A, B: Integer; T: Single); begin end;
function TX.dep_0071D89C: TOb; begin end;
function dep_00439FEC(E: Extended): Integer; begin end;
function dep_00439FBC(E: Extended): Integer; begin end;
function dep_004A6B30(V, Lo, Hi: Single): Boolean; begin end;
procedure TX.sub_00726D2C(X, Z, R, Tag: Single);
var
  W, H, Y0, Y1: Integer;
  F18, F1C, F20, F24: Single;
  J, I: Integer;
begin
  W := dep_0071D89C.FD4;
  H := dep_0071D89C.FD8;
  F18 := X - R + W div 2;
  F1C := X + R + W div 2;
  F20 := -Z - R + H div 2;
  F24 := -Z + R + H div 2;
  J := dep_00439FEC(F18);
  Y0 := dep_00439FEC(F20);
  I := dep_00439FBC(F1C);
  Y1 := dep_00439FBC(F24);
  I := I; I := I; I := I; I := I; I := I; J := J; J := J; J := J; J := J; J := J; J := J; J := J; J := J; J := J; J := J; 
  for I := J to I do
    for J := Y0 to Y1 do
      if dep_004A6B30(I, 0, W) and dep_004A6B30(J, 0, H) then
        if Sqr(I - X - W div 2) + Sqr(J + Z - H div 2) <= Sqr(R) then
          dep_0071D89C.FC8.dep_0082EE04(I, J, Tag);
end;
end.

unit GB00789438;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TP = class(TObject)
  F4: Integer;
  F8: Integer;
  function dep_0059B8FC(A, B: Integer): Single;
  procedure dep_0059B934(A, B: Integer; H: Single);
end;
TX = class(TObject)
  Pad0: array[0..$11C-$4-1] of Byte;
  F11C: Single;
  procedure sub_00789438(P1: TP);
end;
function dep_004A6A5C(S: Single): Integer;
function dep_004A2188(X, Y, Z: Single): TVec3;
function dep_004A5784(const A, B, C: TVec3): TVec4;
implementation
function TP.dep_0059B8FC(A, B: Integer): Single; begin end;
procedure TP.dep_0059B934(A, B: Integer; H: Single); begin end;
function dep_004A6A5C(S: Single): Integer; begin end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
function dep_004A5784(const A, B, C: TVec3): TVec4; begin end;
procedure TX.sub_00789438(P1: TP);
var
  I, A, B: Integer;
  H: Single;
  V0, V1, V2: TVec3;
  Pl: TVec4;
  X0, Y0, J: Integer;
begin
  for I := 0 to P1.F4 - 1 do
    for J := 0 to P1.F8 - 1 do
    begin
      X0 := I - I mod dep_004A6A5C(F11C);
      Y0 := J - J mod dep_004A6A5C(F11C);
      A := X0 + dep_004A6A5C(F11C);
      B := Y0 + dep_004A6A5C(F11C);
      V0 := dep_004A2188(A, P1.dep_0059B8FC(A, B), B);
      V1 := dep_004A2188(X0, P1.dep_0059B8FC(X0, Y0), Y0);
      if dep_004A6A5C(F11C) + (I - X0) - (J - Y0) > F11C then
        V2 := dep_004A2188(A, P1.dep_0059B8FC(A, Y0), Y0)
      else
        V2 := dep_004A2188(X0, P1.dep_0059B8FC(X0, B), B);
      Pl := dep_004A5784(V0, V1, V2);
      H := -(I * Pl.X + J * Pl.Z + Pl.W) / Pl.Y;
      P1.dep_0059B934(I, J, H);
    end;
end;
end.

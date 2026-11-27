unit GB00605194;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TC = class(TObject)
  procedure dep_004AFA44(var X, Y: Single; T: Single; var Z: Single);
end;
TP = class(TObject)
  Pad: array[4..$3B] of Byte;
  F3C, F40, F44: TC;
end;
TOb = class(TObject)
  Pad: array[4..$B] of Byte;
  FC: TVec4;
  F1C: TVec4;
  F2C: TVec4;
end;
procedure Outer;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
implementation
procedure TC.dep_004AFA44(var X, Y: Single; T: Single; var Z: Single); begin end;
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
procedure Outer;
var L4: TP;
  procedure sub_00605194(O: TOb; P2: Integer; A, B: Double);
  var T: Double; X1, Y1, Z1, X2, Y2, Z2, X3, Y3, Z3: Single;
  begin
    T := B / A + P2;
    if L4.F3C <> nil then L4.F3C.dep_004AFA44(X1, Y1, T, Z1);
    if L4.F40 <> nil then L4.F40.dep_004AFA44(X2, Y2, T, Z2);
    if L4.F44 <> nil then L4.F44.dep_004AFA44(X3, Y3, T, Z3);
    if O <> nil then begin
      O.FC := dep_004A21E8(X1, Y1, Z1, 1);
      O.F2C := dep_004A21E8(X2, Y2, Z2, 1);
      O.F1C := dep_004A21E8(X3, Y3, Z3, 1);
    end;
  end;
begin
  L4 := nil;
  sub_00605194(nil, 0, 0, 0);
end;
end.

unit GB004D1DDC;
interface
type
TVec3 = record X, Y, Z: Single; end;
TMatS = array[0..15] of Single;
TMatD = array[0..15] of Double;
TVP = array[0..3] of Integer;
TV = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TMatS;
  F68: TMatS;
  Pad1: array[0..$100-$A8-1] of Byte;
  F100: TVP;
  Pad2: array[0..$13C-$110-1] of Byte;
  F13C: Integer;
  procedure sub_004D1DDC(const V: TVec3; var R: TVec3);
end;
procedure dep_004A3D40(var D: TMatD; const S: TMatS);
function dep_004AFEEC(X, Y, Z: Double; var M, P: TMatD; var VP: TVP; var WX, WY, WZ: Double): Integer; stdcall;
procedure dep_004A2188(X, Y, Z: Single; var R: TVec3);
implementation
procedure dep_004A3D40(var D: TMatD; const S: TMatS); begin end;
function dep_004AFEEC(X, Y, Z: Double; var M, P: TMatD; var VP: TVP; var WX, WY, WZ: Double): Integer; stdcall; begin Result := 0; end;
procedure dep_004A2188(X, Y, Z: Single; var R: TVec3); begin end;
procedure TV.sub_004D1DDC(const V: TVec3; var R: TVec3);
var D1, D2, D3: Double; M1, M2: TMatD;
begin
  if F13C <> 0 then begin
    dep_004A3D40(M1, F28);
    dep_004A3D40(M2, F68);
    dep_004AFEEC(V.X, V.Y, V.Z, M2, M1, F100, D1, D2, D3);
    dep_004A2188(D1, D2, D3, R);
  end else R := V;
end;
end.

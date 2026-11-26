unit GB0067DA7C;
//sym sub_0067DA7C
//size 134
interface
type
TVec4 = record X, Y, Z, W: Single; end;
procedure sub_0067DA7C(S: AnsiString; var A, B, C, D: Single); stdcall;
function dep_004A21E8(X, Y, Z, W: Single): TVec4;
function dep_0089ACB0(const S: AnsiString; const V: TVec4): TVec4;
implementation
function dep_004A21E8(X, Y, Z, W: Single): TVec4; begin end;
function dep_0089ACB0(const S: AnsiString; const V: TVec4): TVec4; begin end;
procedure sub_0067DA7C(S: AnsiString; var A, B, C, D: Single); stdcall;
var V, R: TVec4;
begin
  V := dep_004A21E8(A, B, C, D);
  R := dep_0089ACB0(S, V);
  A := R.X;
  B := R.Y;
  C := R.Z;
  D := R.W;
end;
end.

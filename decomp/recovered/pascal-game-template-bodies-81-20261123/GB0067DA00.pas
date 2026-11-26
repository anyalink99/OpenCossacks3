unit GB0067DA00;
//sym sub_0067DA00
//size 121
interface
type
TVec3 = record X, Y, Z: Single; end;
procedure sub_0067DA00(S: AnsiString; var A, B, C: Single); stdcall;
function dep_004A2144(X, Y, Z: Single): TVec3;
function dep_0089AB14(const S: AnsiString; const V: TVec3): TVec3;
implementation
function dep_004A2144(X, Y, Z: Single): TVec3; begin end;
function dep_0089AB14(const S: AnsiString; const V: TVec3): TVec3; begin end;
procedure sub_0067DA00(S: AnsiString; var A, B, C: Single); stdcall;
var V, R: TVec3;
begin
  V := dep_004A2144(A, B, C);
  R := dep_0089AB14(S, V);
  A := R.X;
  B := R.Y;
  C := R.Z;
end;
end.

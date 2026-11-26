unit GB004A7890;
interface
type
TVec3 = array[0..2] of Single;
PVec3 = ^TVec3;
TVec4 = array[0..3] of Single;
TMat3 = array[0..2] of TVec3;
var dep_008F4A98: TVec3;
procedure dep_004A21B4(var V: TVec3; const S: TVec3);
function dep_004A4AF4(const M: TMat3): Single;
function sub_004A7890(P1, P2, P3: TVec4; var R: TVec3): Boolean;
implementation
procedure dep_004A21B4(var V: TVec3; const S: TVec3); begin end;
function dep_004A4AF4(const M: TMat3): Single; begin Result := 0; end;
function sub_004A7890(P1, P2, P3: TVec4; var R: TVec3): Boolean;
var Det, D1, D2, D3, A, B, C: Single; M, M2: TMat3;
begin
  dep_004A21B4(R, dep_008F4A98);
  A := -P1[3];
  B := -P2[3];
  C := -P3[3];
  M[0][0] := P1[0]; M[0][1] := P1[1]; M[0][2] := P1[2];
  M[1][0] := P2[0]; M[1][1] := P2[1]; M[1][2] := P2[2];
  M[2][0] := P3[0]; M[2][1] := P3[1]; M[2][2] := P3[2];
  Det := dep_004A4AF4(M);
  if Det = 0 then
    Result := False
  else
  begin
    M2 := M;
    M2[0][0] := A; M2[1][0] := B; M2[2][0] := C;
    D1 := dep_004A4AF4(M2);
    M2 := M;
    M2[0][1] := A; M2[1][1] := B; M2[2][1] := C;
    D2 := dep_004A4AF4(M2);
    M2 := M;
    M2[0][2] := A; M2[1][2] := B; M2[2][2] := C;
    D3 := dep_004A4AF4(M2);
    Result := True;
    R[0] := D1 / Det;
    R[1] := D2 / Det;
    R[2] := D3 / Det;
  end;
end;
end.

unit GB0050EC38;
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
procedure dep_004A21B4(var D: TVec3; const S: TVec3);
function dep_004A368C(const V: TVec3; F: Single): TVec3;
function dep_0050DFF8(var R1, R2: Single; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean;
procedure sub_0050EC38(var A, B, C, D: TVec3);
implementation
procedure dep_004A21B4(var D: TVec3; const S: TVec3); begin end;
function dep_004A368C(const V: TVec3; F: Single): TVec3; begin end;
function dep_0050DFF8(var R1, R2: Single; A1, A2, A3, A4, A5, A6, A7, A8: Single): Boolean; begin Result := False; end;
procedure sub_0050EC38(var A, B, C, D: TVec3);
var R1, R2: Single; S1, S2, S3, S4, T1, T2, T3, T4, U4, U3, U2, U1: TVec3;
begin
  dep_004A21B4(U1, A);
  dep_004A21B4(U2, B);
  dep_004A21B4(U3, C);
  dep_004A21B4(U4, D);
  dep_004A21B4(S1, A);
  dep_004A21B4(S2, B);
  dep_004A21B4(S3, C);
  dep_004A21B4(S4, D);
  dep_004A21B4(T1, dep_004A368C(U1, 10000));
  dep_004A21B4(T2, dep_004A368C(U2, 10000));
  dep_004A21B4(T3, dep_004A368C(U3, 10000));
  dep_004A21B4(T4, dep_004A368C(U4, 10000));
  if dep_0050DFF8(R1, R2, T1.X, T1.Z, T3.X, T3.Z, T2.X, T2.Z, T4.X, T4.Z) then begin
    dep_004A21B4(S1, A);
    dep_004A21B4(S2, B);
    dep_004A21B4(S3, C);
    dep_004A21B4(S4, D);
  end else if dep_0050DFF8(R1, R2, T1.X, T1.Z, T2.X, T2.Z, T3.X, T3.Z, T4.X, T4.Z) then begin
    dep_004A21B4(S1, A);
    dep_004A21B4(S2, C);
    dep_004A21B4(S3, B);
    dep_004A21B4(S4, D);
  end else if dep_0050DFF8(R1, R2, T1.X, T1.Z, T4.X, T4.Z, T2.X, T2.Z, T3.X, T3.Z) then begin
    dep_004A21B4(S1, A);
    dep_004A21B4(S2, B);
    dep_004A21B4(S3, D);
    dep_004A21B4(S4, C);
  end;
  dep_004A21B4(A, S1);
  dep_004A21B4(B, S2);
  dep_004A21B4(C, S3);
  dep_004A21B4(D, S4);
  A.Y := 0;
  B.Y := 0;
  C.Y := 0;
  D.Y := 0;
end;
end.

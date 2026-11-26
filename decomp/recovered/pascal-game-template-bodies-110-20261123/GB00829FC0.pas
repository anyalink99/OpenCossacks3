unit GB00829FC0;
{$G+}
interface
uses GC00829FC0;
type
TQ4 = array[0..3] of TV3;
PV3 = ^TV3;
TC00422354 = class(TObject)
  Pad0: Integer;
  F8: Integer;
  function dep_00424D50(I: Integer): PV3;
end;
function dep_0050E87C(const A, B: TQ4): Boolean;
function dep_0050E8C8(const A, B, C: TQ4): Boolean;
function dep_00828EF4(const A: TQ4): Boolean;
procedure dep_00828E3C(const A: TQ4; var Mn, Mx: TV3);
procedure dep_004C4DD8(var A, B: TV3);
procedure dep_004A2188(var R: TV3; X, Y, Z: Single);
procedure dep_00829F58(const A, B: TQ4; var P1, P2, P3, P4, P5, P6, P7, P8: TC00422354);
function dep_0050E24C(var X, Z: Single; A1, A2, A3, A4, B1, B2, B3, B4: Single): Boolean;
procedure dep_0050E6F8(var Q: TQ4; S: Single);
function dep_004A31FC(const V: TV3): Single;
procedure dep_004A21B4(var D: TV3; const S: TV3);
function dep_0050FD4C(const A, B: TV3): Boolean;
procedure sub_00829FC0(const A, B: TQ4; var R: TQ4);
implementation
function TC00422354.dep_00424D50(I: Integer): PV3; begin Result := nil; end;
function dep_0050E87C(const A, B: TQ4): Boolean; begin Result := False; end;
function dep_0050E8C8(const A, B, C: TQ4): Boolean; begin Result := False; end;
function dep_00828EF4(const A: TQ4): Boolean; begin Result := False; end;
procedure dep_00828E3C(const A: TQ4; var Mn, Mx: TV3); begin end;
procedure dep_004C4DD8(var A, B: TV3); begin end;
procedure dep_004A2188(var R: TV3; X, Y, Z: Single); begin end;
procedure dep_00829F58(const A, B: TQ4; var P1, P2, P3, P4, P5, P6, P7, P8: TC00422354); begin end;
function dep_0050E24C(var X, Z: Single; A1, A2, A3, A4, B1, B2, B3, B4: Single): Boolean; begin Result := False; end;
procedure dep_0050E6F8(var Q: TQ4; S: Single); begin end;
function dep_004A31FC(const V: TV3): Single; begin Result := 0; end;
procedure dep_004A21B4(var D: TV3; const S: TV3); begin end;
function dep_0050FD4C(const A, B: TV3): Boolean; begin Result := False; end;
procedure sub_00829FC0(const A, B: TQ4; var R: TQ4);
var
  L64, L68, L6C, L70, L74, L78, L7C, L80: TC00422354;
  X, Z: Single;
  Ok: Boolean;
  I, J, K, M: Integer;
  Q: TQ4;
  V1, V2, V3, V4: TV3;
begin
  if dep_0050FD4C(A[0], dep_008F4A98) and dep_0050FD4C(A[0], dep_008F4A98) and dep_0050FD4C(A[0], dep_008F4A98) and dep_0050FD4C(A[0], dep_008F4A98) then
  begin
    R := B;
    Exit;
  end;
  if dep_0050FD4C(B[0], dep_008F4A98) and dep_0050FD4C(B[0], dep_008F4A98) and dep_0050FD4C(B[0], dep_008F4A98) and dep_0050FD4C(B[0], dep_008F4A98) then
  begin
    R := A;
    Exit;
  end;
  if dep_0050E87C(A, B) then
  begin
    R := A;
    Exit;
  end;
  if dep_0050E8C8(A, A, B) then
  begin
    R := B;
    Exit;
  end;
  if dep_0050E8C8(B, B, A) then
  begin
    R := A;
    Exit;
  end;
  if dep_00828EF4(A) and dep_00828EF4(B) then
  begin
    dep_00828E3C(A, V1, V2);
    dep_00828E3C(B, V3, V4);
    dep_004C4DD8(V1, V3);
    dep_004A2188(R[0], V1.X, 0, V1.Z);
    dep_004A2188(R[1], V1.X, 0, V2.Z);
    dep_004A2188(R[2], V2.X, 0, V2.Z);
    dep_004A2188(R[3], V2.X, 0, V1.Z);
    Exit;
  end;
  L7C := TC00422354.Create;
  L80 := TC00422354.Create;
  L74 := TC00422354.Create;
  L78 := TC00422354.Create;
  L64 := TC00422354.Create;
  L68 := TC00422354.Create;
  L6C := TC00422354.Create;
  L70 := TC00422354.Create;
  dep_00829F58(A, B, L7C, L80, L74, L78, L6C, L70, L64, L68);
  for I := 0 to L7C.F8 - 1 do
    for J := 0 to L74.F8 - 1 do
      for K := 0 to L6C.F8 - 1 do
        for M := 0 to L64.F8 - 1 do
        begin
            if dep_0050E24C(X, Z, L7C.dep_00424D50(I)^.X, L7C.dep_00424D50(I)^.Z, L80.dep_00424D50(I)^.X, L80.dep_00424D50(I)^.Z, L64.dep_00424D50(M)^.X, L64.dep_00424D50(M)^.Z, L68.dep_00424D50(M)^.X, L68.dep_00424D50(M)^.Z) then
              dep_004A2188(Q[0], X, 0, Z);
            if dep_0050E24C(X, Z, L7C.dep_00424D50(I)^.X, L7C.dep_00424D50(I)^.Z, L80.dep_00424D50(I)^.X, L80.dep_00424D50(I)^.Z, L6C.dep_00424D50(K)^.X, L6C.dep_00424D50(K)^.Z, L70.dep_00424D50(K)^.X, L70.dep_00424D50(K)^.Z) then
              dep_004A2188(Q[1], X, 0, Z);
            if dep_0050E24C(X, Z, L74.dep_00424D50(J)^.X, L74.dep_00424D50(J)^.Z, L78.dep_00424D50(J)^.X, L78.dep_00424D50(J)^.Z, L6C.dep_00424D50(K)^.X, L6C.dep_00424D50(K)^.Z, L70.dep_00424D50(K)^.X, L70.dep_00424D50(K)^.Z) then
              dep_004A2188(Q[2], X, 0, Z);
            if dep_0050E24C(X, Z, L74.dep_00424D50(J)^.X, L74.dep_00424D50(J)^.Z, L78.dep_00424D50(J)^.X, L78.dep_00424D50(J)^.Z, L64.dep_00424D50(M)^.X, L64.dep_00424D50(M)^.Z, L68.dep_00424D50(M)^.X, L68.dep_00424D50(M)^.Z) then
              dep_004A2188(Q[3], X, 0, Z);
          dep_0050E6F8(Q, 2.0);
          Ok := dep_0050E8C8(A, B, Q);
          if (dep_004A31FC(Q[0]) > 10000.0) or (dep_004A31FC(Q[1]) > 10000.0) or (dep_004A31FC(Q[2]) > 10000.0) or (dep_004A31FC(Q[3]) > 10000.0) then
            Ok := False;
          if Ok then
          begin
            R := Q;
      L7C.Destroy;
      L80.Destroy;
      L74.Destroy;
      L78.Destroy;
      L64.Destroy;
      L68.Destroy;
      L6C.Destroy;
      L70.Destroy;
            Exit;
          end;
        end;
  if not Ok then
  begin
    dep_004A21B4(Q[0], L74.dep_00424D50(0)^);
    dep_004A21B4(Q[1], L78.dep_00424D50(0)^);
    dep_004A21B4(Q[2], L7C.dep_00424D50(0)^);
    dep_004A21B4(Q[3], L80.dep_00424D50(0)^);
  end;
  dep_0050E6F8(Q, 2.0);
  Ok := dep_0050E8C8(A, B, Q);
  if not Ok then
  begin
    dep_004A21B4(Q[0], A[0]);
    dep_004A21B4(Q[1], B[1]);
  end;
  R := Q;
      L7C.Destroy;
      L80.Destroy;
      L74.Destroy;
      L78.Destroy;
      L64.Destroy;
      L68.Destroy;
      L6C.Destroy;
      L70.Destroy;
end;
end.

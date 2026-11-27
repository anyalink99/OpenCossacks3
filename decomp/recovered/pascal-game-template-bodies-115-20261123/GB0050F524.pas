unit GB0050F524;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TVec3;
PQuad = ^TQuad;
procedure dep_0050E6D4(const Q: TQuad; var R: TQuad);
function dep_004A2504(const A, B: TVec3): TVec3;
function dep_004A2338(const A, B: TVec3): TVec3;
function dep_004A2A60(const A, B: TVec3): TVec3;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A2188(X, Y, Z: Single): TVec3;
procedure dep_004A35D4(var V: TVec3; S: Single);
function dep_004A59E8(const A, B, C: TVec3): Single;
procedure sub_0050F524(var Q, P: TQuad);
implementation
procedure dep_0050E6D4(const Q: TQuad; var R: TQuad); begin end;
function dep_004A2504(const A, B: TVec3): TVec3; begin end;
function dep_004A2338(const A, B: TVec3): TVec3; begin end;
function dep_004A2A60(const A, B: TVec3): TVec3; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin Result := 0; end;
function dep_004A2188(X, Y, Z: Single): TVec3; begin end;
procedure dep_004A35D4(var V: TVec3; S: Single); begin end;
function dep_004A59E8(const A, B, C: TVec3): Single; begin Result := 0; end;
procedure sub_0050F524(var Q, P: TQuad);
var S, D1, D2, D3, D4, S2, S3: Single; T, N0, N1, N2, N3: TVec3; A, B: TQuad; K, I: Integer;
begin
  dep_0050E6D4(Q, A);
  dep_0050E6D4(P, B);
  for K := 0 to 3 do
  begin
    S := dep_004A3528(dep_004A2504(B[0], B[1]), dep_004A2504(B[2], B[3]));
    if Abs(S) > 0.9999999999 then
    begin
      S := dep_004A3528(dep_004A2504(A[0], A[1]), dep_004A2504(A[2], A[3]));
      if S < -0.9999999999 then
      begin
        N0 := dep_004A2504(B[0], B[1]);
        T := dep_004A2188(N0.Z, N0.Y, N0.X);
        N0 := dep_004A2338(N0, T);
        N1 := dep_004A2504(B[0], B[1]);
        T := dep_004A2188(N1.Z, N1.Y, N1.X);
        N1 := dep_004A2338(N1, T);
        S := dep_004A3528(dep_004A2504(A[0], A[1]), dep_004A2504(B[0], B[1]));
        if Abs(S) > 0.99 then
        begin
          N0 := dep_004A2A60(dep_004A2504(A[0], B[0]), dep_004A2504(B[1], B[0]));
          N1 := dep_004A2A60(dep_004A2504(A[2], B[0]), dep_004A2504(B[1], B[0]));
          N2 := dep_004A2A60(dep_004A2504(A[0], B[2]), dep_004A2504(B[3], B[2]));
          N3 := dep_004A2A60(dep_004A2504(A[2], B[2]), dep_004A2504(B[3], B[2]));
          dep_004A35D4(N0, 1000);
          dep_004A35D4(N1, 1000);
          dep_004A35D4(N2, 1000);
          dep_004A35D4(N3, 1000);
          D1 := dep_004A59E8(A[0], B[0], dep_004A2504(B[0], B[1]));
          D2 := dep_004A59E8(A[2], B[0], dep_004A2504(B[0], B[1]));
          D3 := dep_004A59E8(A[0], B[2], dep_004A2504(B[2], B[3]));
          D4 := dep_004A59E8(A[2], B[2], dep_004A2504(B[2], B[3]));
          S := dep_004A3528(N0, N1);
          S2 := dep_004A3528(N2, N3);
          if (S > 0) and (S2 > 0) then
          begin
            S3 := dep_004A3528(N0, N2);
            if S3 < 0 then
            begin
              if (D3 < D1) and (D3 < D4) then Exit;
              if (D1 < D3) and (D1 > D2) then Exit;
            end
            else if (D1 < D2) and (D4 < D3) then Exit;
          end
          else if (S < 0) and (S2 > 0) then
          begin
            if D4 < D3 then Exit;
          end
          else if (S > 0) and (S2 < 0) then
          begin
            if D1 < D2 then Exit;
          end
          else if D1 < D3 then Exit;
        end;
      end;
    end;
    T := A[0];
    for I := 0 to 3 do A[I] := A[(I + 1) mod 4];
    A[3] := T;
    T := Q[0];
    for I := 0 to 3 do Q[I] := Q[(I + 1) mod 4];
    Q[3] := T;
  end;
end;
end.

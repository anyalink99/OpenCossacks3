unit GB00510088;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuad = array[0..3] of TVec3;
function dep_0050EF78(const P0, P1, P2, P3: TVec3; X, Z: Single): Integer;
function dep_004A5D98(const A0, A1, B0, B1: TVec3): Single;
function sub_00510088(const A, B: TQuad): Single;
implementation
function dep_0050EF78(const P0, P1, P2, P3: TVec3; X, Z: Single): Integer; begin Result := 0; end;
function dep_004A5D98(const A0, A1, B0, B1: TVec3): Single; begin Result := 0; end;
function sub_00510088(const A, B: TQuad): Single;
var I, J: Integer; T: Single;
begin
  Result := 3.4E38;
  if dep_0050EF78(A[0], A[1], A[2], A[3], B[0].X, B[0].Z) = 1 then begin
    Result := 0;
    Exit;
  end;
  if dep_0050EF78(B[0], B[1], B[2], B[3], A[0].X, A[0].Z) = 1 then begin
    Result := 0;
    Exit;
  end;
  for I := 0 to 3 do
    for J := 0 to 3 do begin
      T := dep_004A5D98(A[I], A[(I + 1) mod 4], B[J], B[(J + 1) mod 4]);
      if T < Result then Result := T;
    end;
end;
end.

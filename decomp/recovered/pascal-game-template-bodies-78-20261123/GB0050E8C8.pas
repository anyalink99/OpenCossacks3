unit GB0050E8C8;
interface
type
TVec3 = record X, Y, Z: Single; end;
TArr = array[0..3] of TVec3;
PArr = ^TArr;
function dep_0050EF78(const P0, P1, P2, P3: TVec3; X, Z: Single): Integer;
function sub_0050E8C8(var A, B, C: TArr): Boolean;
implementation
function dep_0050EF78(const P0, P1, P2, P3: TVec3; X, Z: Single): Integer; begin end;
function sub_0050E8C8(var A, B, C: TArr): Boolean;
var
  Found: Boolean;
  I, J: Integer;
begin
  Result := True;
  for I := 0 to 3 do
  begin
    if dep_0050EF78(C[0], C[1], C[2], C[3], A[I].X, A[I].Z) = 0 then
    begin
      Found := False;
      for J := 0 to 3 do
        if (1E-5 > Abs(C[J].X - A[I].X)) and (1E-5 > Abs(C[J].Z - A[I].Z)) then
          Found := True;
      if not Found then
        Result := False;
    end;
    if dep_0050EF78(C[0], C[1], C[2], C[3], B[I].X, B[I].Z) = 0 then
    begin
      Found := False;
      for J := 0 to 3 do
        if (1E-5 > Abs(C[J].X - B[I].X)) and (1E-5 > Abs(C[J].Z - B[I].Z)) then
          Found := True;
      if not Found then
        Result := False;
    end;
  end;
end;
end.

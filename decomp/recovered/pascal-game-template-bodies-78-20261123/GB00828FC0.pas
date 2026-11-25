unit GB00828FC0;
interface
type
TVec3 = array[0..2] of Single;
function dep_0050DFE0(A, B, C, D: Single): Single;
function dep_00828F88(V: Single): Boolean;
function sub_00828FC0(const A, B, C, D: TVec3; X, Z: Single): Boolean;
implementation
function dep_0050DFE0(A, B, C, D: Single): Single; begin Result := 0; end;
function dep_00828F88(V: Single): Boolean; begin Result := False; end;
function sub_00828FC0(const A, B, C, D: TVec3; X, Z: Single): Boolean;
var
  S: array[0..3] of Boolean;
  F: Boolean;
  I: Byte;
begin
  S[0] := dep_00828F88(dep_0050DFE0(A[0] - X, B[0] - X, A[2] - Z, B[2] - Z));
  S[1] := dep_00828F88(dep_0050DFE0(B[0] - X, C[0] - X, B[2] - Z, C[2] - Z));
  S[2] := dep_00828F88(dep_0050DFE0(C[0] - X, D[0] - X, C[2] - Z, D[2] - Z));
  S[3] := dep_00828F88(dep_0050DFE0(D[0] - X, A[0] - X, D[2] - Z, A[2] - Z));
  F := False;
  for I := 0 to 3 do
  begin
    if not F then
      F := S[I];
    if (F <> S[I]) and S[I] then
    begin
      Result := False;
      Exit;
    end;
  end;
  Result := Byte(F) <> 0;
end;
end.

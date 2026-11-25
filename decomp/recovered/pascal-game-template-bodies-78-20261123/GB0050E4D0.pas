unit GB0050E4D0;
interface
function dep_0050DFE0(A, B, C, D: Single): Single;
function sub_0050E4D0(Strict: Boolean; var X, Y: Single; A, B, C, D, E, F, G, H: Single): Boolean;
implementation
function dep_0050DFE0(A, B, C, D: Single): Single; begin end;
function sub_0050E4D0(Strict: Boolean; var X, Y: Single; A, B, C, D, E, F, G, H: Single): Boolean;
var
  Den, T1, T2: Single;
begin
  Result := False;
  Den := -dep_0050DFE0(C - A, D - B, E - G, F - H);
  if Abs(Den) > 1E-10 then
  begin
    T1 := -dep_0050DFE0(E - A, F - B, E - G, F - H) / Den;
    T2 := -dep_0050DFE0(C - A, D - B, E - A, F - B) / Den;
    if (not Strict and (T1 >= 0) and (T1 <= 1) and (T2 >= 0) and (T2 <= 1)) or
       (Strict and (T1 > 0) and (T1 < 1) and (T2 > 0) and (T2 < 1)) then
    begin
      X := (1 - T1) * A + T1 * C;
      Y := (1 - T1) * B + T1 * D;
      Result := True;
    end;
  end;
end;
end.

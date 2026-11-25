unit GB0050DFF8;
interface
function dep_0050DFE0(A, B, C, D: Single): Single;
function sub_0050DFF8(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;
implementation
function dep_0050DFE0(A, B, C, D: Single): Single; begin Result := 0; end;
function sub_0050DFF8(var X, Y: Single; X1, Y1, X2, Y2, X3, Y3, X4, Y4: Single): Boolean;
var D, T, U: Single;
begin
  Result := False;
  D := dep_0050DFE0(X2 - X1, Y2 - Y1, X3 - X4, Y3 - Y4);
  if Abs(D) > 1E-10 then begin
    T := dep_0050DFE0(X3 - X1, Y3 - Y1, X3 - X4, Y3 - Y4) / D;
    U := dep_0050DFE0(X2 - X1, Y2 - Y1, X3 - X1, Y3 - Y1) / D;
    if (T >= 0) and (T <= 1) and (U >= 0) and (U <= 1) then begin
      X := (1 - T) * X1 + T * X2;
      Y := (1 - T) * Y1 + T * Y2;
      Result := True;
    end;
  end;
end;
end.

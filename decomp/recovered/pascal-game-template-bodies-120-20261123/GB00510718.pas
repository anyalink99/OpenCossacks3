unit GB00510718;
interface
var dep_008F5CC4: Single;
function sub_00510718(var Y1, X1, Y2: Single; P20, P1C, P18, P14, P10, P0C: Single; var X2: Single): Boolean;
implementation
function sub_00510718(var Y1, X1, Y2: Single; P20, P1C, P18, P14, P10, P0C: Single; var X2: Single): Boolean;
var A8, AC, A10, A14, A18, A1C: Single;
begin
  A14 := Sqrt(Sqr(P20 - P14) + Sqr(P1C - P10));
  if (P18 + P0C > A14) and (Abs(P18 - P0C) < A14) then
  begin
    if Abs(P20 - P14) > dep_008F5CC4 then
    begin
      A18 := (P1C - P10) * -2.0;
      A1C := Sqr(P20) - Sqr(P14) + Sqr(P1C) - Sqr(P10) + Sqr(P0C) - Sqr(P18);
      A18 := A18 / ((P20 - P14) * 2.0);
      A1C := A1C / ((P20 - P14) * 2.0);
      A8 := Sqr(A18) + 1.0;
      AC := 2.0 * A18 * (A1C - P20) - 2.0 * P1C;
      A10 := Sqr(A1C - P20) + Sqr(P1C) - Sqr(P18);
      X1 := (Sqrt(Sqr(AC) - 4.0 * A8 * A10) + -AC) / (2.0 * A8);
      Y1 := A18 * X1 + A1C;
      X2 := (-AC - Sqrt(Sqr(AC) - 4.0 * A8 * A10)) / (2.0 * A8);
      Y2 := A18 * X2 + A1C;
    end
    else if Abs(P1C - P10) > dep_008F5CC4 then
    begin
      X1 := Sqr(P18) - Sqr(P0C) - Sqr(P1C) + Sqr(P10);
      X1 := X1 / ((P1C - P10) * -2.0);
      X2 := X1;
      Y1 := Sqrt(Sqr(P18) - Sqr(X1 - P1C)) + P20;
      Y2 := P20 - Sqrt(Sqr(P18) - Sqr(X1 - P1C));
    end;
  end;
end;
end.

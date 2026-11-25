unit GB007A7864;
interface
function sub_007A7864(A, B: Single): Single;
implementation
function sub_007A7864(A, B: Single): Single;
begin
  if Abs(A) < 1E-6 then begin
    if 1E-6 < B then Result := Pi / 2
    else Result := 3 * Pi / 2;
  end else if Abs(B) < 1E-6 then begin
    if 1E-6 < A then Result := 0
    else Result := Pi;
  end else if (A > 0) and (B > 0) then
    Result := ArcTan(B / A)
  else if (A < 0) and (B > 0) then
    Result := Pi - ArcTan(Abs(B / A))
  else if (A > 0) and (B < 0) then
    Result := 2 * Pi - ArcTan(Abs(B / A))
  else
    Result := ArcTan(B / A) + Pi;
end;
end.

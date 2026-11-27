unit GB00828EF4;
interface
type
TVec3 = record X, Y, Z: Single; end;
TQuad = object
  P: array[0..3] of TVec3;
  function sub_00828EF4: Boolean;
end;
implementation
function TQuad.sub_00828EF4: Boolean;
var I, J: Integer;
begin
  Result := True;
  for I := 0 to 3 do begin
    J := (I + 1) mod 4;
    if (Abs(Abs(P[I].X) - Abs(P[J].X)) > 1E-4) and (Abs(Abs(P[I].Z) - Abs(P[J].Z)) > 1E-4) then
      Result := False;
  end;
end;
end.

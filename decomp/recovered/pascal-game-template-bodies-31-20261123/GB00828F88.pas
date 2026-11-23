unit GB00828F88;
interface
function dep_0043A2AC(P0: Double): Integer; stdcall;
function sub_00828F88(S0: Single): Integer;
implementation
function dep_0043A2AC(P0: Double): Integer; stdcall;
begin Result := 0; end;
function sub_00828F88(S0: Single): Integer;
begin
  if 0.0009999999999999999999584953856 > Abs(S0) then begin
Result := 0;
end else begin
Result := dep_0043A2AC(S0);
end;
end;
end.

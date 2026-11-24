unit GB00593ED8I0;
interface
function sub_00593ED8(S0: Single; S1: Single; S2: Single): Single; stdcall;
implementation
function sub_00593ED8(S0: Single; S1: Single; S2: Single): Single; stdcall;
begin
  Result := ((((S0 - S1) * S2) + S1));
end;
end.

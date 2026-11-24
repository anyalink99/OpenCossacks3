unit GB00593E1CI0;
interface
function sub_00593E1C(S0: Single): Single; stdcall;
implementation
function sub_00593E1C(S0: Single): Single; stdcall;
begin
  Result := (((S0 * S0) * (3.0 - (2.0 * S0))));
end;
end.

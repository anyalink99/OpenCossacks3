unit GB0050FEF4;
interface
type
TRF = record L, T, R, B: Single; end;
function sub_0050FEF4(const Rc: TRF; X: Single; Y: Single): Boolean;
implementation
function sub_0050FEF4(const Rc: TRF; X: Single; Y: Single): Boolean;
begin
  Result := (X <= Rc.R) and (X >= Rc.L) and (Y <= Rc.B) and (Y >= Rc.T);
end;
end.

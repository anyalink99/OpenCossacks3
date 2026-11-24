unit GB004A2B88I0;
interface
type
TV004A2B88 = class(TObject) function sub_004A2B88(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single): Single; end;
var dep_008F4BE8: Single;
implementation
function TV004A2B88.sub_004A2B88(A: Integer; B: Integer; S0: Single; S1: Single; S2: Single): Single;
var L8: Single;
begin
  L8 := (S1 - S0);
  if 3.141592653589793238512808959 < L8 then begin
L8 := ((-L8) - dep_008F4BE8);
end else begin
if (-3.141592653589793238512808959) > L8 then begin
L8 := (L8 + dep_008F4BE8);
end;
end;
  Result := (((L8 * S2) + S0));
end;
end.

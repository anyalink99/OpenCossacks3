unit GB004A6410;
interface
var
  dep_008F4C10: Single;
  dep_008F4C14: Single;
function sub_004A6410(Base, Exponent: Single): Single;
function dep_004A69CC(X: Single): Single;
function dep_004A6A5C(X: Single): Integer;
function dep_004A648C(I: Integer; E: Single): Single;
implementation
function dep_004A69CC(X: Single): Single; begin Result := 0; end;
function dep_004A6A5C(X: Single): Integer; begin Result := 0; end;
function dep_004A648C(I: Integer; E: Single): Single; begin Result := 0; end;
function sub_004A6410(Base, Exponent: Single): Single;
begin
  if PInteger(@Exponent)^ = 0 then
    Result := dep_008F4C14
  else if (PInteger(@Base)^ = 0) and (Exponent > dep_008F4C10) then
    Result := dep_008F4C10
  else if dep_004A69CC(Exponent) = Exponent then
    Result := dep_004A648C(dep_004A6A5C(Exponent), Base)
  else
    Result := Exp(Exponent * Ln(Base));
end;
end.

unit GB007D0210;
interface
type
TMat = array[0..15] of Single;
PMat = ^TMat;
TS = class(TObject) public
  FPad: array[0..$53] of Byte; F58: TS;
  function dep_007D00F0(var A: TMat): Boolean;
  function dep_004CC268: TMat;
  function dep_004CA154: PMat;
  function sub_007D0210: TMat;
end;
function dep_004A405C(const A, B: TMat): TMat;
implementation
function TS.dep_007D00F0(var A: TMat): Boolean; begin Result := False; end;
function TS.dep_004CC268: TMat; begin end;
function TS.dep_004CA154: PMat; begin Result := nil; end;
function dep_004A405C(const A, B: TMat): TMat; begin end;
function TS.sub_007D0210: TMat;
var A, B, C: TMat;
begin
  if dep_007D00F0(A) then begin
    Result := dep_004A405C(dep_004A405C(dep_004CC268, A), F58.dep_004CA154^);
  end else
    Result := dep_004CA154^;
end;
end.

unit GB0081C014;
interface
type
TV0081C014 = class;
TV0081C014 = class(TObject) Pad0: array[0..155] of Byte; FB: Boolean; function dep_0081C030: Boolean; function sub_0081C014: Boolean; end;
implementation
function TV0081C014.dep_0081C030: Boolean;
begin Result := False; end;
function TV0081C014.sub_0081C014: Boolean;
begin if dep_0081C030 then Result := FB else Result := False; end;
end.

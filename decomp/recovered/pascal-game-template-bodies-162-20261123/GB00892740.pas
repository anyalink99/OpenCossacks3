unit GB00892740;
interface
type
TP = class(TObject)
  function dep_00892714: Boolean;
  function M: Boolean;
end;
implementation
function TP.dep_00892714: Boolean; begin Result := False; end;
function TP.M: Boolean;
var
  O: TP;
begin
  O := Self;
  Result := not O.dep_00892714;
end;
end.

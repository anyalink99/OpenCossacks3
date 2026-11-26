unit GB00675484;
interface
type
TY = class(TObject)
  function dep_005A2340(A: Integer): Word;
end;
var dep_005A2184: TY;
function sub_00675484(A: Integer): Integer; stdcall;
implementation
function TY.dep_005A2340(A: Integer): Word; begin Result := 0; end;
function sub_00675484(A: Integer): Integer; stdcall;
begin
  Result := dep_005A2184.dep_005A2340(A);
end;
end.

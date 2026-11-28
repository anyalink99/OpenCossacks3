unit GB0060626C;
//SYM sub_0060626C
interface
type
TP = function(A, B: Integer): Integer; stdcall;
var dep_00904414: TP;
function dep_00605FD0: Boolean;
function sub_0060626C(A, B: Integer): Integer;
implementation
function dep_00605FD0: Boolean; begin Result := False; end;
function sub_0060626C(A, B: Integer): Integer;
begin
  if dep_00605FD0 then Result := dep_00904414(A, B) else Result := 0;
end;
end.

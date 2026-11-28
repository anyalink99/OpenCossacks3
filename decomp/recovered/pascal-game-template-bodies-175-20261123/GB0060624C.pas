unit GB0060624C;
interface
type TF = function(A, B: Integer): Integer; stdcall;
var dep_009043FC: TF;
function sub_0060624C(A, B: Integer): Integer;
implementation
function dep_00605FD0: Boolean; begin Result := False; end;
function sub_0060624C(A, B: Integer): Integer;
begin
  if dep_00605FD0 then Result := dep_009043FC(A, B)
  else Result := 0;
end;
end.

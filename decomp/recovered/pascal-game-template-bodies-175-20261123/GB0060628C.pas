unit GB0060628C;
interface
var
  dep_00904418: function(A, B: Integer): Integer; stdcall;
function dep_00605FD0: Boolean;
function sub_0060628C(A, B: Integer): Integer;
implementation
function dep_00605FD0: Boolean; begin Result := False; end;
function sub_0060628C(A, B: Integer): Integer;
begin
  if dep_00605FD0 then Result := dep_00904418(A, B) else Result := 0;
end;
end.

//@sub_00607E5C
unit GB00607E5C;
interface
var dep_008FA2F0: Integer;
var dep_008FA2F4: Integer;
function dep_00607D08(B: Boolean): Integer;
function sub_00607E5C(B: Boolean): Boolean;
implementation
function dep_00607D08(B: Boolean): Integer; begin Result := 0; end;
function sub_00607E5C(B: Boolean): Boolean;
begin
  if B then begin
    dep_008FA2F0 := 2;
    dep_008FA2F4 := -1;
  end;
  Result := dep_00607D08(B) = 1;
end;
end.

unit GB00607E30;
interface
function dep_00607D08(B: Boolean): Integer;
function sub_00607E30(B: Boolean): Boolean;
var dep_008FA2F0, dep_008FA2F4: Integer;
implementation
function dep_00607D08(B: Boolean): Integer; begin Result := 0; end;
function sub_00607E30(B: Boolean): Boolean;
begin
  if B then begin
    dep_008FA2F0 := 2;
    dep_008FA2F4 := -1;
  end;
  Result := dep_00607D08(B) = 2;
end;
end.

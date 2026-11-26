unit GB006116C0;
interface
function dep_008921B4: Integer;
function sub_006116C0: Integer;
implementation
function dep_008921B4: Integer; begin Result := 0; end;
function sub_006116C0: Integer;
begin
  Result := dep_008921B4 div 1024;
end;
end.

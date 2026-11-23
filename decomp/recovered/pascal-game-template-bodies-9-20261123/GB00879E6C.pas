unit GB00879E6C;
interface
function sub_00879E6C(A, B: Pointer): Boolean;
implementation
function sub_00879E6C(A, B: Pointer): Boolean;
begin Result := False; if B <> nil then Result := True; end;
end.

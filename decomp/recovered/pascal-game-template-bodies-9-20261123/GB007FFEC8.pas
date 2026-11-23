unit GB007FFEC8;
interface
function sub_007FFEC8(A, B: Pointer): Boolean;
implementation
function sub_007FFEC8(A, B: Pointer): Boolean;
begin Result := False; if B <> nil then Result := True; end;
end.

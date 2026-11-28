unit GB004D2FA4;
interface
function _fflush(f: Pointer): Integer; cdecl;
implementation
function _fflush(f: Pointer): Integer; cdecl;
begin
  Result := 0;
end;
end.

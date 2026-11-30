unit GB00892A9C_R2;
interface
type
TX = class(TObject)
  function dep_00892AB4(P: Pointer): Integer;
  function M(P: Pointer): Boolean;
end;
implementation
function TX.dep_00892AB4(P: Pointer): Integer; begin Result := 0; end;
function TX.M(P: Pointer): Boolean;
begin
  Result := dep_00892AB4(P) > -1;
end;
end.

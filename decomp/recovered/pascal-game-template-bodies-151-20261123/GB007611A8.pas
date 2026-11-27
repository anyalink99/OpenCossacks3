unit GB007611A8;
interface
function sub_007611A8(A: Integer): Integer;
implementation
function dep_00761174(A: Integer): Pointer; begin Result := nil; end;
function dep_00425A7C(P: Pointer): Integer; begin Result := 0; end;
function sub_007611A8(A: Integer): Integer;
var
  P: Pointer;
begin
  P := dep_00761174(A);
  if P <> nil then Result := dep_00425A7C(P) else Result := -1;
end;
end.

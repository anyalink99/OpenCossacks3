unit GB004095CC;
interface
function sub_004095CC(var P: Pointer): Pointer;
implementation
function sub_004095CC(var P: Pointer): Pointer;
var
  L1, L2, L3, X, L5, L6, L7: Integer;
  function dep_0040954C(Q: Pointer; Depth: Integer): Boolean;
  begin
    L1 := 0; L2 := 0; L3 := 0; X := 0; L5 := 0; L6 := 0; L7 := 0;
    Result := Q <> nil;
  end;
begin
  Result := P;
  X := 0;
  if not dep_0040954C(Result, 0) then Result := nil;
end;
end.

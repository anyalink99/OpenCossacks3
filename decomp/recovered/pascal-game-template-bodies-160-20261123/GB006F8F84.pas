unit GB006F8F84;
interface
function sub_006F8F84(A: Pointer): Pointer; stdcall;
implementation
uses GC00904A20;
function dep_006F8E78(H: Pointer; A: Pointer): Pointer; begin Result := nil; end;
function sub_006F8F84(A: Pointer): Pointer; stdcall;
begin
  if Assigned(dep_00904A20) then
    Result := dep_006F8E78(dep_00904A20(), A)
  else
    Result := dep_006F8E78(nil, A);
end;
end.

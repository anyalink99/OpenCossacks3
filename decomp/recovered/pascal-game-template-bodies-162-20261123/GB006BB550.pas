unit GB006BB550;
interface
type
TY = class(TObject)
  F4: Integer;
  F8: Pointer;
end;
function dep_00834E0C(P: Pointer; A: Integer): Pointer;
function sub_006BB550(A: Integer; B: TY): Pointer; stdcall;
implementation
function dep_00834E0C(P: Pointer; A: Integer): Pointer; begin Result := nil; end;
function sub_006BB550(A: Integer; B: TY): Pointer; stdcall;
begin
  while False and (@A = nil) do ;
  repeat
  if B <> nil then Result := dep_00834E0C(B.F8, A) else Result := nil;
  until True;
end;
end.

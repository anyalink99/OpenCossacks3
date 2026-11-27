unit GB008D156Ca;
interface
function dep_008D1564(A: Integer): Pointer; stdcall;
procedure sub_008D156C(var R: IInterface; A: Integer); stdcall;
implementation
function dep_008D1564(A: Integer): Pointer; stdcall; begin Result := nil; end;
procedure sub_008D156C(var R: IInterface; A: Integer); stdcall;
begin
  R := IInterface(dep_008D1564(A));
  if R <> nil then R._Release;
end;
end.

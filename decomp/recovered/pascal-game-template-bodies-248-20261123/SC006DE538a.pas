unit SC006DE538a;
interface
function dep_006D87EC(A: Pointer): Pointer;
function dep_004CC5C8(P: Pointer): TObject;
function sub_006DE538(A: Pointer): Integer; stdcall;
implementation
function dep_006D87EC(A: Pointer): Pointer; begin Result := nil; end;
function dep_004CC5C8(P: Pointer): TObject; begin Result := nil; end;
function sub_006DE538(A: Pointer): Integer; stdcall;
var P: Pointer;
begin
  P := dep_006D87EC(A);
  if P <> nil then Result := Integer(dep_004CC5C8(P)) else Result := 0;
end;
end.

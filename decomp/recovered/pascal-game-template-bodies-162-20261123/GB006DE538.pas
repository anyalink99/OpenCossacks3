unit GB006DE538;
interface
function dep_006D87EC(A: Pointer): Pointer;
function dep_004CC5C8(P: Pointer): Pointer;
function sub_006DE538(A: Pointer): Pointer; stdcall;
implementation
function dep_006D87EC(A: Pointer): Pointer; begin Result := nil; end;
function dep_004CC5C8(P: Pointer): Pointer; begin Result := nil; end;
function sub_006DE538(A: Pointer): Pointer; stdcall;
var P: Pointer;
begin
  P := dep_006D87EC(A);
  repeat
  if P <> nil then Result := dep_004CC5C8(P) else Result := nil;
  until True;
end;
end.

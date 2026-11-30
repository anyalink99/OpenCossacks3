unit GB006E61BC_R2a;
interface
type
TE = class(TObject)
  function dep_00705F28(A: Pointer): Pointer;
end;
function dep_00705944: TE;
function dep_005E25BC(P: Pointer): TObject;
function sub_006E61BC(A: Pointer): Integer; stdcall;
implementation
function TE.dep_00705F28(A: Pointer): Pointer; begin Result := nil; end;
function dep_00705944: TE; begin Result := nil; end;
function dep_005E25BC(P: Pointer): TObject; begin Result := nil; end;
function sub_006E61BC(A: Pointer): Integer; stdcall;
var P: Pointer;
begin
  P := dep_00705944.dep_00705F28(A);
  if P <> nil then Result := Integer(dep_005E25BC(P)) else Result := 0;
end;
end.

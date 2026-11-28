unit GB0064E3A8;
interface
type
TE = class(TObject)
  function dep_00705D48: Boolean;
  function dep_00705D38: Pointer;
end;
function dep_00705944: TE;
procedure dep_007C75C8(P: Pointer; L: Integer);
procedure sub_0064E3A8(A: Integer); stdcall;
implementation
function TE.dep_00705D48: Boolean; begin Result := False; end;
function TE.dep_00705D38: Pointer; begin Result := nil; end;
function dep_00705944: TE; begin Result := nil; end;
procedure dep_007C75C8(P: Pointer; L: Integer); begin end;
procedure sub_0064E3A8(A: Integer); stdcall;
var L: Integer;
begin
  if dep_00705944.dep_00705D48 then
    dep_007C75C8(dep_00705944.dep_00705D38, L);
end;
end.

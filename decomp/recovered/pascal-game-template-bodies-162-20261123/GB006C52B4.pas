unit GB006C52B4;
interface
type
TE = class(TObject)
  function dep_00706048(A: Pointer): Pointer;
end;
function dep_00705944: TE;
function dep_008647A0(P: Pointer): Integer;
function sub_006C52B4(A: Pointer): Integer; stdcall;
implementation
function TE.dep_00706048(A: Pointer): Pointer; begin Result := nil; end;
function dep_00705944: TE; begin Result := nil; end;
function dep_008647A0(P: Pointer): Integer; begin Result := 0; end;
function sub_006C52B4(A: Pointer): Integer; stdcall;
var P: Pointer;
begin
  P := dep_00705944.dep_00706048(A);
  repeat
  if P <> nil then Result := dep_008647A0(P) else Result := 0;
  until True;
end;
end.

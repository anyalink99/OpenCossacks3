unit SC006C52B4a;
interface
type
TE = class(TObject)
  function dep_00706048(A: Pointer): Pointer;
end;
function dep_00705944: TE;
function dep_008647A0(P: Pointer): TObject;
function sub_006C52B4(A: Pointer): Integer; stdcall;
implementation
function TE.dep_00706048(A: Pointer): Pointer; begin Result := nil; end;
function dep_00705944: TE; begin Result := nil; end;
function dep_008647A0(P: Pointer): TObject; begin Result := nil; end;
function sub_006C52B4(A: Pointer): Integer; stdcall;
var P: Pointer;
begin
  P := dep_00705944.dep_00706048(A);
  if P <> nil then Result := Integer(dep_008647A0(P)) else Result := 0;
end;
end.

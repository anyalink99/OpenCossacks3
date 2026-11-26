unit GB004F2CF4;
//SYM TX.sub_004F2CF4
interface
type
TP = procedure; stdcall;
TX = class(TObject)
  function dep_004F2C2C: Boolean;
  procedure sub_004F2CF4;
end;
var dep_008FC22C: PInteger;
procedure dep_004AFCC4(A: Integer); stdcall;
implementation
function TX.dep_004F2C2C: Boolean; begin Result := False; end;
procedure dep_004AFCC4(A: Integer); stdcall; begin end;
procedure TX.sub_004F2CF4;
begin
  if dep_004F2C2C then begin
    dep_004AFCC4($851D);
    TP(dep_008FC22C^ + 0);
  end;
end;
end.

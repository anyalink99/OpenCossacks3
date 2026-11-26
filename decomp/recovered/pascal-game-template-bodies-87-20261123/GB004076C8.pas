unit GB004076C8;
interface
type
TG = record D1: LongWord; D2, D3: Word; D4: array[0..7] of Byte; end;
TX = class(TObject)
  function dep_00404628(const IID: TG; out Obj): Boolean;
  function QI(const IID: TG; out Obj): HResult; stdcall;
end;
implementation
function TX.dep_00404628(const IID: TG; out Obj): Boolean; begin Result := False; end;
function TX.QI(const IID: TG; out Obj): HResult;
begin
  if dep_00404628(IID, Obj) then Result := 0 else Result := HResult($80004002);
end;
end.

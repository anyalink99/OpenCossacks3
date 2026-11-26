unit GB007C342C;
interface
type
TQ = class(TObject)
  function dep_00863B2C: AnsiString;
end;
TX = class(TObject)
  function dep_007C330C: Boolean;
  function dep_007C32EC: TQ;
  function sub_007C342C: AnsiString;
end;
implementation
function TQ.dep_00863B2C: AnsiString; begin end;
function TX.dep_007C330C: Boolean; begin Result := False; end;
function TX.dep_007C32EC: TQ; begin Result := nil; end;
function TX.sub_007C342C: AnsiString;
begin
  if dep_007C330C then Result := dep_007C32EC.dep_00863B2C
  else Result := '';
end;
end.

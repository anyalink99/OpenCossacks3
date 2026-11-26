unit GB00617FCC;
interface
type
TQ = class(TObject)
  function dep_00863E74(I: Integer): AnsiString;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  function dep_0061804C: TQ;
  function sub_00617FCC: AnsiString;
end;
implementation
function TQ.dep_00863E74(I: Integer): AnsiString; begin end;
function TX.dep_0061804C: TQ; begin Result := nil; end;
function TX.sub_00617FCC: AnsiString;
begin
  if dep_0061804C <> nil then Result := dep_0061804C.dep_00863E74(F10)
  else Result := '';
end;
end.

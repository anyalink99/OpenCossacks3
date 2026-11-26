unit GB00865374;
interface
type
TE = record S: AnsiString; A, B: Integer; end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TX = class(TObject)
  F4: PEArr;
  function dep_00865328: Integer;
  function sub_00865374(I: Integer): AnsiString;
end;
implementation
function TX.dep_00865328: Integer; begin Result := 0; end;
function TX.sub_00865374(I: Integer): AnsiString;
begin
  if (I >= 0) and (I < dep_00865328) then Result := F4^[I].S
  else Result := '';
end;
end.

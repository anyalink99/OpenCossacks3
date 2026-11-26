unit GB008653E4;
interface
type
TE = record A: Integer; S: AnsiString; B: Integer; end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TX = class(TObject)
  F4: PEArr;
  function dep_00865338(P: Integer): Integer;
  function sub_008653E4(P: Integer): AnsiString;
end;
implementation
function TX.dep_00865338(P: Integer): Integer; begin Result := 0; end;
function TX.sub_008653E4(P: Integer): AnsiString;
var I: Integer;
begin
  I := dep_00865338(P);
  if I >= 0 then Result := F4^[I].S
  else Result := '';
end;
end.

unit GB008653AC;
interface
type
TR = record A: Integer; S: AnsiString; C: Integer; end;
TRA = array[0..1000] of TR;
PRA = ^TRA;
TX = class(TObject)
  F4: PRA;
  function dep_00865328: Integer;
  function sub_008653AC(I: Integer): AnsiString;
end;
implementation
function TX.dep_00865328: Integer; begin Result := 0; end;
function TX.sub_008653AC(I: Integer): AnsiString;
begin
  if (I >= 0) and (I < dep_00865328) then Result := F4^[I].S
  else Result := '';
end;
end.

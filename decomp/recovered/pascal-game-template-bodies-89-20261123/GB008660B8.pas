unit GB008660B8;
interface
type
TE = record S: AnsiString; A: Integer; B: Byte; end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TX = class(TObject)
  F4: PEArr;
  function dep_00865328: Integer;
  function sub_008660B8(I: Integer): Byte;
end;
implementation
function TX.dep_00865328: Integer; begin Result := 0; end;
function TX.sub_008660B8(I: Integer): Byte;
const Def: Byte = 0;
begin
  if (I >= 0) and (I < dep_00865328) then Result := F4^[I].B
  else Result := Def;
end;
end.

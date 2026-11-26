unit GB00865508;
interface
type
TE = record S: AnsiString; A, B: Integer; end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TX = class(TObject)
  F4: PEArr;
  function dep_00865328: Integer;
  procedure sub_00865508(I: Integer; const S: AnsiString);
end;
implementation
function TX.dep_00865328: Integer; begin Result := 0; end;
procedure TX.sub_00865508(I: Integer; const S: AnsiString);
begin
  if (I >= 0) and (I < dep_00865328) then F4^[I].S := S;
end;
end.

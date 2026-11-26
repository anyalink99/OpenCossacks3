unit GB005DE9DC;
{$G+}
interface
uses GC005DE9DC;
type
TE = record K: Integer; S: WideString; end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TX = class(TObject)
  F4: PEArr;
  function dep_005DE994: Integer;
  procedure sub_005DE9DC(I: Integer; var S: WideString);
end;
implementation
function TX.dep_005DE994: Integer; begin Result := 0; end;
procedure TX.sub_005DE9DC(I: Integer; var S: WideString);
begin
  if (I >= 0) and (I < dep_005DE994) then
    S := F4^[I].S
  else
    S := dep_008F27EC;
end;
end.

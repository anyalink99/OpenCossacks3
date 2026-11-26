unit GB005DEA18;
{$G+}
interface
uses GC005DEA18;
type
TE = record F0: Integer; W: WideString; end;
TEArr = array[0..0] of TE;
PEArr = ^TEArr;
TX = class(TObject)
  F4: PEArr;
  function dep_005DE9A4(P: Integer): Integer;
  function sub_005DEA18(P: Integer): WideString;
end;
implementation
function TX.dep_005DE9A4(P: Integer): Integer; begin Result := 0; end;
function TX.sub_005DEA18(P: Integer): WideString;
var I: Integer;
begin
  I := dep_005DE9A4(P);
  if I >= 0 then Result := F4^[I].W
  else Result := dep_008F27EC;
end;
end.

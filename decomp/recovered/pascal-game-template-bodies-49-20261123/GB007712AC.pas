unit GB007712AC;
interface
type
TW007712AC_0 = class;
TV007712AC = class;
TW007712AC_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
end;
TV007712AC = class(TObject)
  function dep_0077120C: TW007712AC_0;
  procedure sub_007712AC(var A: AnsiString);
end;
implementation
function TV007712AC.dep_0077120C: TW007712AC_0;
begin Result := nil; end;
procedure TV007712AC.sub_007712AC(var A: AnsiString);
var L0: TW007712AC_0;
begin
  L0 := dep_0077120C;
  if L0 = nil then begin
A := '';
Exit;
end;
  A := L0.F8;
end;
end.

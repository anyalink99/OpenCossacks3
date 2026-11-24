unit GB007C74C8;
interface
type
TW007C74C8_0 = class;
TV007C74C8 = class;
TW007C74C8_0 = class(TObject)
  Pad0: array[0..367] of Byte;
  F174: AnsiString;
end;
TV007C74C8 = class(TObject)
  function dep_007C76A8: TW007C74C8_0;
  procedure sub_007C74C8(var A: AnsiString);
end;
implementation
function TV007C74C8.dep_007C76A8: TW007C74C8_0;
begin Result := nil; end;
procedure TV007C74C8.sub_007C74C8(var A: AnsiString);
begin
  A := dep_007C76A8.F174;
end;
end.

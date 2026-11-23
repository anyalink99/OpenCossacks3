unit GB00854A08;
interface
type
TV00854A08 = class;
TW00854A08_1 = class;
TV00854A08 = class(TObject)
  Pad0: array[0..371] of Byte;
  F178: AnsiString;
  procedure dep_00855D10;
  procedure sub_00854A08(A: TW00854A08_1; B: Integer);
end;
TW00854A08_1 = class(TObject)
  function dep_0089A764: AnsiString;
end;
implementation
procedure TV00854A08.dep_00855D10;
begin end;
function TW00854A08_1.dep_0089A764: AnsiString;
begin Result := ''; end;
procedure TV00854A08.sub_00854A08(A: TW00854A08_1; B: Integer);
begin
  dep_00855D10;
  F178 := A.dep_0089A764;
end;
end.

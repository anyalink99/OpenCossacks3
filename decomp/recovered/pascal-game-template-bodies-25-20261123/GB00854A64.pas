unit GB00854A64;
interface
type
TV00854A64 = class;
TW00854A64_1 = class;
TV00854A64 = class(TObject)
  Pad0: array[0..375] of Byte;
  F17C: AnsiString;
  procedure dep_00855D10;
  procedure sub_00854A64(A: TW00854A64_1; B: Integer);
end;
TW00854A64_1 = class(TObject)
  function dep_0089A764: AnsiString;
end;
implementation
procedure TV00854A64.dep_00855D10;
begin end;
function TW00854A64_1.dep_0089A764: AnsiString;
begin Result := ''; end;
procedure TV00854A64.sub_00854A64(A: TW00854A64_1; B: Integer);
begin
  dep_00855D10;
  F17C := A.dep_0089A764;
end;
end.

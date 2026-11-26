unit GB005A560C;
interface
type
TI = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: AnsiString;
end;
TX = class(TObject)
  function dep_00425C6C: TI;
  function dep_00425DDC: Integer;
  function sub_005A560C: TI;
end;
function dep_0040C758(V: Integer): AnsiString;
implementation
function dep_0040C758(V: Integer): AnsiString; begin end;
function TX.dep_00425C6C: TI; begin Result := nil; end;
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.sub_005A560C: TI;
begin
  Result := dep_00425C6C;
  Result.F4C := dep_0040C758(dep_00425DDC - 1);
end;
end.

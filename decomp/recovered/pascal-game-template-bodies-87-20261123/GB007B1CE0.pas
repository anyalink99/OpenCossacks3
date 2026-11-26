unit GB007B1CE0;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  function dep_00425A7C: Integer;
  function M: AnsiString;
end;
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString;
implementation
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
function TX.dep_00425A7C: Integer; begin Result := 0; end;
function TX.M: AnsiString;
begin
  Result := dep_0040DDF8('%d - %s - %s', [dep_00425A7C, FC]);
end;
end.

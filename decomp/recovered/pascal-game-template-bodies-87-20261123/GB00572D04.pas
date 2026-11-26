unit GB00572D04;
interface
type
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  function dep_00425A7C: Integer;
  function sub_00572D04: AnsiString;
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
function TX.dep_00425A7C: Integer; begin Result := 0; end;
function TX.sub_00572D04: AnsiString;
begin
  Result := dep_0040DDF8('%d - %s', [dep_00425A7C, F10]);
end;
end.

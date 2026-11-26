unit GB0055129C;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  function dep_00425A7C: Integer;
  function sub_0055129C: AnsiString;
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
function TX.dep_00425A7C: Integer; begin Result := 0; end;
function TX.sub_0055129C: AnsiString;
begin
  Result := dep_0040DDF8('%d - %s (%d) [%d - %d]', [dep_00425A7C, FC, F18, F10, F14]);
end;
end.

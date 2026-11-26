unit GB00514F04;
interface
type
TX = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: AnsiString;
  function sub_00514F04: AnsiString;
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
function TX.sub_00514F04: AnsiString;
begin
  Result := dep_0040DDF8('%s', [F3C]);
end;
end.

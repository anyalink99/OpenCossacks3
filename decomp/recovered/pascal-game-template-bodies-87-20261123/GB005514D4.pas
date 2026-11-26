unit GB005514D4;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  function sub_005514D4: AnsiString;
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
function TX.sub_005514D4: AnsiString;
begin
  Result := dep_0040DDF8('"%s",%d,%d,%d', [FC, F10, F14, F18]);
end;
end.

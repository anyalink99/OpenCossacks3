unit GB00514C40;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  function GetDisplayName: AnsiString;
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
function TX.GetDisplayName: AnsiString;
begin
  Result := dep_0040DDF8('%s (empty)', [FC]);
end;
end.

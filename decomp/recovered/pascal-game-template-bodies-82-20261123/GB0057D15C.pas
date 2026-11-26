unit GB0057D15C;
interface
type
TX = class(TObject)
  function dep_0057D10C: Extended;
  function sub_0057D15C(I: Integer): AnsiString;
end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
implementation
function TX.dep_0057D10C: Extended; begin Result := 0; end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
function TX.sub_0057D15C(I: Integer): AnsiString;
begin
  Result := dep_0040DDF8('%.*f', [I, dep_0057D10C]);
end;
end.

unit GB004E9C10;
interface
type
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
  F1C: Single;
  F20: Single;
  F24: Single;
  function sub_004E9C10: AnsiString;
end;
implementation
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin end;
function TX.sub_004E9C10: AnsiString;
begin
  Result := dep_0040DDF8('(%g; %g; %g; %g)', [F18, F1C, F20, F24]);
end;
end.
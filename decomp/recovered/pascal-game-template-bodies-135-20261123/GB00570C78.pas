unit GB00570C78;
{$G+}
interface
uses GC00570C78;
type
TD00410DD4 = class(TObject)
  constructor dep_00410DD4(const Msg: AnsiString);
end;
TD00410DD4C = class of TD00410DD4;
procedure sub_00570C78;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString;
var dep_0040AF14: TD00410DD4C;
implementation
constructor TD00410DD4.dep_00410DD4(const Msg: AnsiString); begin end;
function dep_0040DDF8(const Fmt: AnsiString; const Args: array of const): AnsiString; begin Result := ''; end;
procedure sub_00570C78;
var E: Integer;
begin
  E := dep_009034A4;
  if E <> 0 then
    case E of
      $A001: dep_0040AF14.dep_00410DD4(dep_0040DDF8('OpenAL error was raised #%d AL_INVALID_NAME', [E]));
      $A002: dep_0040AF14.dep_00410DD4(dep_0040DDF8('OpenAL error was raised #%d AL_INVALID_ENUM', [E]));
      $A003: dep_0040AF14.dep_00410DD4(dep_0040DDF8('OpenAL error was raised #%d AL_INVALID_VALUE', [E]));
      $A004: dep_0040AF14.dep_00410DD4(dep_0040DDF8('OpenAL error was raised #%d AL_INVALID_OPERATION', [E]));
      $A005: dep_0040AF14.dep_00410DD4(dep_0040DDF8('OpenAL error was raised #%d AL_OUT_OF_MEMORY', [E]));
    else dep_0040AF14.dep_00410DD4(dep_0040DDF8('OpenAL error was raised #%d', [E]));
    end;
end;
end.

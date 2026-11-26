unit GB005738C8;
interface
type
TX = class(TObject)
  function dep_00425A7C: Integer;
  function dep_00573ADC: Integer;
  function dep_00573AF0: AnsiString;
  function GetDisplayName: AnsiString;
end;
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString;
implementation
function TX.dep_00425A7C: Integer; begin Result := 0; end;
function TX.dep_00573ADC: Integer; begin Result := 0; end;
function TX.dep_00573AF0: AnsiString; begin end;
function dep_0040DDF8(const F: AnsiString; const Args: array of const): AnsiString; begin end;
function TX.GetDisplayName: AnsiString;
begin
  Result := dep_0040DDF8('%d - %d - %s', [dep_00425A7C, dep_00573ADC, dep_00573AF0]);
end;
end.

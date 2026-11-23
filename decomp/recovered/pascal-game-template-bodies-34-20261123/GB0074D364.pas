unit GB0074D364;
interface
type
TV0074D364 = class;
TW0074D364_1 = class;
TW0074D364_2 = class;
TV0074D364 = class(TObject)
  Pad0: array[0..115] of Byte;
  F78: TW0074D364_2;
  Pad1: array[0..3] of Byte;
  F80: AnsiString;
  function sub_0074D364: Integer;
end;
TW0074D364_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TW0074D364_2 = class(TObject)
  function dep_00862030(const P0: AnsiString): TW0074D364_1;
end;
implementation
function TW0074D364_2.dep_00862030(const P0: AnsiString): TW0074D364_1;
begin Result := nil; end;
function TV0074D364.sub_0074D364: Integer;
var T0: TW0074D364_1;
begin
  T0 := F78.dep_00862030(F80);
  if T0 <> nil then begin
Result := T0.FC;
Exit;
end;
  Result := 0;
end;
end.

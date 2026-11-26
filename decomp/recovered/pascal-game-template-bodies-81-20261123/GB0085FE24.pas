unit GB0085FE24;
interface
type
TD00862740 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  constructor dep_00862740;
  procedure dep_00863A5C;
end;
TD00862740C = class of TD00862740;
TD008602EC = class(TObject)
  constructor dep_008602EC(AOwner: TObject);
end;
TD008602ECC = class of TD008602EC;
TX = class(TObject)
  F4: TObject;
  F8: AnsiString;
  FC: AnsiString;
  F10: Boolean;
  F11: Boolean;
  Pad0: array[0..1] of Byte;
  F14: TD00862740;
  F18: TD008602EC;
  constructor Create(AOwner: TObject);
end;
var dep_0086245C: TD00862740C; dep_0085F984: TD008602ECC;
implementation
constructor TD00862740.dep_00862740; begin end;
procedure TD00862740.dep_00863A5C; begin end;
constructor TD008602EC.dep_008602EC(AOwner: TObject); begin end;
constructor TX.Create(AOwner: TObject);
begin
  F4 := AOwner;
  F10 := True;
  F11 := False;
  F14 := dep_0086245C.dep_00862740;
  F14.dep_00863A5C;
  F14.F10 := Self;
  F18 := dep_0085F984.dep_008602EC(Self);
  F8 := '';
  FC := '';
end;
end.

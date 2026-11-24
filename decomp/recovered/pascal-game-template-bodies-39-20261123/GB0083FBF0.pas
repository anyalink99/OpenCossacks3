unit GB0083FBF0;
interface
type TD00862740 = class(TObject) constructor dep_00862740; end; TD00862740C = class of TD00862740;
type
TV0083FBF0 = class;
TP0083FBF0 = class(TObject) constructor Create; end;
TV0083FBF0 = class(TP0083FBF0)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: TD00862740;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Byte;
  F21: Byte;
  Pad2: array[0..1] of Byte;
  F24: Integer;
  F28: AnsiString;
  F2C: Integer;
  F30: AnsiString;
  F34: Integer;
  F38: AnsiString;
  F3C: Integer;
  F40: AnsiString;
  F44: Integer;
  constructor Create;
end;
var dep_0086245C: TD00862740C;
implementation
constructor TD00862740.dep_00862740;
begin end;
constructor TP0083FBF0.Create;
begin end;
constructor TV0083FBF0.Create;
begin
  inherited Create;
  F10 := dep_0086245C.dep_00862740;
  FC := 0;
  F14 := '';
  F18 := '';
  F1C := '';
  F20 := 3;
  F21 := 3;
  F24 := 0;
  F28 := '';
  F2C := -1;
  F30 := '';
  F34 := -1;
  F38 := '';
  F3C := -1;
  F40 := '';
  F44 := -2;
end;
end.

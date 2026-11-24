unit GB00840F58;
interface
type TD008958C4 = class(TObject) constructor dep_008958C4(P0: Integer); end; TD008958C4C = class of TD008958C4;
type
TV00840F58 = class;
TP00840F58 = class(TObject) constructor Create; end;
TV00840F58 = class(TP00840F58)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: TD008958C4;
  F20: AnsiString;
  F24: TD008958C4;
  F28: Byte;
  F29: Byte;
  Pad1: array[0..1] of Byte;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: AnsiString;
  constructor Create;
end;
var dep_00894DBC: TD008958C4C;
implementation
constructor TD008958C4.dep_008958C4(P0: Integer);
begin end;
constructor TP00840F58.Create;
begin end;
constructor TV00840F58.Create;
begin
  inherited Create;
  FC := 0;
  F10 := '';
  F14 := '';
  F18 := '';
  F1C := dep_00894DBC.dep_008958C4(0);
  F20 := '';
  F24 := dep_00894DBC.dep_008958C4(0);
  F28 := 0;
  F29 := 0;
  F2C := 0;
  F30 := 0;
  F34 := 0;
  F38 := '';
end;
end.

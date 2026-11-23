unit GB005E1BE0;
interface
type TD005E1790 = class(TObject) constructor dep_005E1790(P0: TObject); end; TD005E1790C = class of TD005E1790;
type TD008958C4 = class(TObject) constructor dep_008958C4(P0: Integer); end; TD008958C4C = class of TD008958C4;
type
TV005E1BE0 = class;
TV005E1BE0 = class(TObject)
  F4: Integer;
  F8: TD005E1790;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Byte;
  F19: Byte;
  Pad0: array[0..1] of Byte;
  F1C: AnsiString;
  F20: AnsiString;
  F24: AnsiString;
  F28: AnsiString;
  F2C: Integer;
  F30: AnsiString;
  F34: AnsiString;
  F38: AnsiString;
  F3C: AnsiString;
  F40: Byte;
  F41: Byte;
  F42: Byte;
  F43: Byte;
  F44: TD008958C4;
  constructor Create(A: Integer);
end;
var dep_005E06F0: TD005E1790C;
var dep_00894DBC: TD008958C4C;
implementation
constructor TD008958C4.dep_008958C4(P0: Integer);
begin end;
constructor TD005E1790.dep_005E1790(P0: TObject);
begin end;
constructor TV005E1BE0.Create(A: Integer);
begin
  F4 := A;
  F8 := dep_005E06F0.dep_005E1790(Self);
  FC := '';
  F10 := '';
  F14 := '';
  F18 := 1;
  F19 := 1;
  F1C := '';
  F20 := '';
  F24 := '';
  F28 := '';
  F2C := 0;
  F30 := '';
  F34 := '';
  F38 := '';
  F3C := '';
  F40 := 1;
  F41 := 1;
  F42 := 0;
  F43 := 0;
  F44 := dep_00894DBC.dep_008958C4(0);
end;
end.

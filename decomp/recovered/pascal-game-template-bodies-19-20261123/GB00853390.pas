unit GB00853390;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type TD004F0DF4 = class(TObject) constructor dep_004F0DF4(P0: Integer); end; TD004F0DF4C = class of TD004F0DF4;
type
TV00853390 = class;
TV00853390 = class(TObject)
  F4: TD0089DD0C;
  F8: TD004F0DF4;
  FC: AnsiString;
  F10: Integer;
  Pad0: array[0..3] of Byte;
  F18: AnsiString;
  F1C: AnsiString;
  F20: AnsiString;
  F24: AnsiString;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
var dep_004E9064: TD004F0DF4C;
implementation
constructor TD004F0DF4.dep_004F0DF4(P0: Integer);
begin end;
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TV00853390.Create;
begin
  F4 := dep_0089D1DC.dep_0089DD0C;
  F8 := dep_004E9064.dep_004F0DF4(0);
  FC := '';
  F10 := 0;
  F18 := '';
  F1C := '';
  F20 := '';
  F24 := '';
end;
end.

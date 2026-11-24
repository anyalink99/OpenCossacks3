unit GB004EED98;
interface
type TD004E9CA4 = class(TObject) constructor dep_004E9CA4(P0: TObject); end; TD004E9CA4C = class of TD004E9CA4;
type
TV004EED98 = class;
TP004EED98 = class(TObject) constructor Create; end;
TV004EED98 = class(TP004EED98)
  Pad0: array[0..19] of Byte;
  F18: TD004E9CA4;
  Pad1: array[0..3] of Byte;
  F20: Byte;
  Pad2: array[0..2] of Byte;
  F24: Integer;
  F28: AnsiString;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: AnsiString;
  F40: Byte;
  F41: Byte;
  Pad3: array[0..1] of Byte;
  F44: Integer;
  F48: Boolean;
  F49: Boolean;
  constructor Create;
end;
var dep_004E8650: TD004E9CA4C;
const dep_004EEE24: Byte = 0;
implementation
constructor TD004E9CA4.dep_004E9CA4(P0: TObject);
begin end;
constructor TP004EED98.Create;
begin end;
constructor TV004EED98.Create;
begin
  inherited Create;
  F18 := dep_004E8650.dep_004E9CA4(Self);
  F30 := 0;
  F34 := 0;
  F2C := 0;
  F24 := 0;
  F28 := '';
  F41 := 0;
  F44 := 0;
  F20 := 0;
  F38 := 0;
  F3C := '';
  F40 := dep_004EEE24;
  F48 := False;
  F49 := False;
end;
end.

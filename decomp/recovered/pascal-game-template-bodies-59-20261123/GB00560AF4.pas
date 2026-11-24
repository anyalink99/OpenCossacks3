unit GB00560AF4;
interface
type
TV00560AF4 = class;
TV00560AF4 = class(TObject)
  F4: Integer;
  F8: Integer;
  Pad0: array[0..19] of Byte;
  F20: Byte;
  Pad1: array[0..26] of Byte;
  F3C: Byte;
  Pad2: array[0..14] of Byte;
  F4C: Byte;
  Pad3: array[0..2] of Byte;
  F50: Single;
  F54: Single;
  F58: Single;
  F5C: Single;
  F60: Integer;
  F64: Byte;
  Pad4: array[0..2] of Byte;
  F68: Integer;
  F6C: Byte;
  F6D: Byte;
  Pad5: array[0..1] of Byte;
  F70: Integer;
  F74: Integer;
  F78: Integer;
  F7C: Integer;
  F80: AnsiString;
  F84: Byte;
  F85: Byte;
  constructor Create(A: Integer);
end;
function dep_0055B60C: Integer;
implementation
function dep_0055B60C: Integer;
begin Result := 0; end;
constructor TV00560AF4.Create(A: Integer);
begin
  F4 := A;
  F50 := 0.0;
  F54 := (F50 * F50);
  F58 := 1000.0;
  F5C := (F58 * F58);
  F85 := 0;
  F8 := 0;
  F20 := 0;
  F3C := 0;
  F4C := 0;
  F60 := dep_0055B60C;
  F64 := 0;
  F68 := 1;
  F6C := 0;
  F6D := 0;
  F70 := 1;
  F74 := 2;
  F78 := 4;
  F7C := 5;
  F80 := '';
  F84 := 0;
end;
end.

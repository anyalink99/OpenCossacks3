unit GB00889D14;
interface
type TD00890888 = class(TObject) constructor dep_00890888(P0: TObject; P1: Integer; P2: Integer); end; TD00890888C = class of TD00890888;
type
TV00889D14 = class;
TP00889D14 = class(TObject) constructor Create; end;
TV00889D14 = class(TP00889D14)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  F18: TD00890888;
  F1C: TD00890888;
  F20: TD00890888;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Byte;
  F31: Byte;
  F32: Byte;
  F33: Byte;
  F34: Byte;
  Pad1: array[0..14] of Byte;
  F44: Integer;
  F48: Byte;
  Pad2: array[0..2] of Byte;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  constructor Create;
end;
var dep_008FBD00: Integer;
var dep_00890314: TD00890888C;
var dep_008FC880: Integer;
implementation
constructor TD00890888.dep_00890888(P0: TObject; P1: Integer; P2: Integer);
begin end;
constructor TP00889D14.Create;
begin end;
constructor TV00889D14.Create;
begin
  inherited Create;
  F18 := dep_00890314.dep_00890888(Self, dep_008FBD00, 1);
  F1C := dep_00890314.dep_00890888(Self, dep_008FBD00, 0);
  F20 := dep_00890314.dep_00890888(Self, dep_008FC880, 0);
  F24 := 0;
  F28 := 0;
  F2C := 1036831949;
  F30 := 0;
  F31 := 1;
  F32 := 0;
  F33 := 1;
  F34 := 0;
  F44 := -1082130432;
  F14 := 1065353216;
  F48 := 0;
  F4C := 0;
  F50 := 0;
  F54 := 1;
  F58 := 0;
end;
end.

unit GB007F9B74;
interface
type
TD0087579C = class(TObject)
  Pad0: array[0..$98-4-1] of Byte;
  F98: TObject;
  constructor dep_0087579C(AOwner: TObject);
end;
TD0087579CC = class of TD0087579C;
TP007F9B74 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TV007F9B74 = class(TP007F9B74)
  Pad0: array[0..$10-4-1] of Byte;
  F10: Integer;
  F14: TD0087579C;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  F1B: Byte;
  F1C: AnsiString;
  F20: Byte;
  F21: Byte;
  F22: Byte;
  F23: Byte;
  F24: Byte;
  F25: Byte;
  Pad1: array[0..1] of Byte;
  F28: AnsiString;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Single;
  constructor Create(AOwner: TObject);
end;
var dep_00873B88: TD0087579CC;
implementation
constructor TD0087579C.dep_0087579C(AOwner: TObject); begin end;
constructor TP007F9B74.Create(AOwner: TObject); begin end;
constructor TV007F9B74.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F10 := 0;
  F14 := dep_00873B88.dep_0087579C(nil);
  F14.F98 := Self;
  F18 := 0;
  F19 := 0;
  F1A := 0;
  F1B := 0;
  F1C := '';
  F20 := 0;
  F21 := 0;
  F22 := 0;
  F23 := 0;
  F24 := 0;
  F25 := 1;
  F28 := '';
  F2C := -1;
  F30 := -1;
  F34 := -1;
  F38 := 0.5;
end;
end.

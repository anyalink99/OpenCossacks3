unit GB0055DDC0;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type TD004E99CC = class(TObject) constructor dep_004E99CC(P0: TObject; P1: Integer; P2: Integer; P3: Integer); end; TD004E99CCC = class of TD004E99CC;
type TD00890888 = class(TObject) constructor dep_00890888(P0: TObject; P1: Integer; P2: Integer); end; TD00890888C = class of TD00890888;
type
TV0055DDC0 = class;
TP0055DDC0 = class(TObject) constructor Create; end;
TV0055DDC0 = class(TP0055DDC0)
  Pad0: array[0..43] of Byte;
  F30: TD004E99CC;
  F34: TD00890888;
  F38: TD0089DD0C;
  Pad1: array[0..3] of Byte;
  F40: Byte;
  Pad2: array[0..2] of Byte;
  F44: Single;
  Pad3: array[0..27] of Byte;
  F64: Boolean;
  Pad4: array[0..2] of Byte;
  F68: Single;
  F6C: Single;
  F70: Byte;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
var dep_004E6CA4: TD004E99CCC;
var dep_008FCC94: Integer;
var dep_00890314: TD00890888C;
var dep_008FC98C: Integer;
const dep_0055DE5C: Byte = 2;
implementation
constructor TD00890888.dep_00890888(P0: TObject; P1: Integer; P2: Integer);
begin end;
constructor TD004E99CC.dep_004E99CC(P0: TObject; P1: Integer; P2: Integer; P3: Integer);
begin end;
constructor TD0089DD0C.dep_0089DD0C;
begin end;
constructor TP0055DDC0.Create;
begin end;
constructor TV0055DDC0.Create;
begin
  inherited Create;
  F38 := dep_0089D1DC.dep_0089DD0C;
  F30 := dep_004E6CA4.dep_004E99CC(Self, dep_008FCC94, 0, 0);
  F34 := dep_00890314.dep_00890888(Self, dep_008FC98C, 2);
  F40 := dep_0055DE5C;
  F44 := 0.5;
  F68 := 0.0;
  F6C := 0.0;
  F64 := True;
  F70 := 1;
end;
end.

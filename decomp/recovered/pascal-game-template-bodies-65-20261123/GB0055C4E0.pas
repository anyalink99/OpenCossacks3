unit GB0055C4E0;
{$G+}
interface
uses GC0055C4E0;
type TD004C05A4 = class(TObject) constructor dep_004C05A4; end; TD004C05A4C = class of TD004C05A4;
type TD004C151C = class(TObject) constructor dep_004C151C; end; TD004C151CC = class of TD004C151C;
type
TV0055C4E0 = class;
TW0055C4E0_1 = class;
TW0055C4E0_2 = class;
TW0055C4E0_3 = class;
TP0055C4E0 = class(TObject) constructor Create; end;
TV0055C4E0 = class(TP0055C4E0)
  Pad0: array[0..3] of Byte;
  F8: TW0055C4E0_3;
  FC: TD004C05A4;
  Pad1: array[0..7] of Byte;
  F18: Integer;
  Pad2: array[0..3] of Byte;
  F20: Double;
  F28: Double;
  Pad3: array[0..75] of Byte;
  F7C: Integer;
  F80: Integer;
  F84: Integer;
  F88: TD004C151C;
  F8C: Byte;
  constructor Create(A: TW0055C4E0_1);
end;
TW0055C4E0_1 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: TW0055C4E0_2;
end;
TW0055C4E0_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
TW0055C4E0_3 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Boolean;
end;
var dep_004BF3A8: TD004C05A4C;
var dep_004BF7C0: TD004C151CC;
implementation
constructor TD004C151C.dep_004C151C;
begin end;
constructor TD004C05A4.dep_004C05A4;
begin end;
procedure TW0055C4E0_2.dep_0089DD90(P0: TObject);
begin end;
constructor TP0055C4E0.Create;
begin end;
constructor TV0055C4E0.Create(A: TW0055C4E0_1);
begin
  inherited Create;
  F8 := TW0055C4E0_3(A);
  FC := dep_004BF3A8.dep_004C05A4;
  A.F38.dep_0089DD90(Self);
  F18 := 1065353216;
  F20 := 0;
  F28 := 0;
  F7C := 0;
  F80 := 0;
  F84 := 0;
  if (F8.F64) and (dep_00901B8D <> 0) then begin
F88 := dep_004BF7C0.dep_004C151C;
end else begin
F88 := nil;
end;
  F8C := 0;
end;
end.

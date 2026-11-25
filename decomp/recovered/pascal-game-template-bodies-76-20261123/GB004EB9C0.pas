unit GB004EB9C0;
{$G+}
interface
uses GC004EB9C0;
type
TS = set of 0..7;
TR = record A, B, C, D: Integer; end;
TP004EB9C0 = class(TObject)
  constructor Create(AOwner: TObject);
end;
TD004EA938 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Pointer;
  F24: TObject;
  constructor dep_004EA938(AOwner: TObject);
end;
TD004EA938C = class of TD004EA938;
TD004C05A4 = class(TObject) constructor dep_004C05A4; end; TD004C05A4C = class of TD004C05A4;
TD004E99CC = class(TObject) constructor dep_004E99CC(AOwner: TObject; const V: TR; A, B: Integer); end; TD004E99CCC = class of TD004E99CC;
{$A1}
TV004EB9C0 = class(TP004EB9C0)
  Pad0: array[0..19] of Byte;
  F18: TD004C05A4;
  Pad1: array[0..1] of Byte;
  F1E: Byte;
  Pad2: Byte;
  F20: Byte;
  F21: Byte;
  F22: TS;
  F23: Boolean;
  F24: TD004EA938;
  F28: Boolean;
  Pad3: array[0..2] of Byte;
  F2C: Single;
  F30: Single;
  F34: Boolean;
  Pad4: array[0..30] of Byte;
  F54: Integer;
  F58: Boolean;
  Pad5: array[0..14] of Byte;
  F68: Double;
  F70: Double;
  F78: Double;
  F80: Double;
  F88: Double;
  F90: Boolean;
  Pad6: array[0..2] of Byte;
  F94: TM;
  FD4: TD004E99CC;
  FD8: Single;
  FDC: Single;
  constructor Create(AOwner: TObject);
end;
{$A8}
var dep_004E72F8: TD004EA938C; dep_004BF3A8: TD004C05A4C; dep_004E6CA4: TD004E99CCC;
  dep_008F58BC: TR;
procedure dep_004ED95C;
implementation
constructor TP004EB9C0.Create(AOwner: TObject);
begin end;
constructor TD004EA938.dep_004EA938(AOwner: TObject);
begin end;
constructor TD004C05A4.dep_004C05A4;
begin end;
constructor TD004E99CC.dep_004E99CC(AOwner: TObject; const V: TR; A, B: Integer);
begin end;
procedure dep_004ED95C;
begin end;
constructor TV004EB9C0.Create(AOwner: TObject);
begin
  inherited Create(AOwner);
  F23 := True;
  F22 := [0, 1];
  F24 := dep_004E72F8.dep_004EA938(Self);
  F24.F24 := Self;
  F24.F20 := @dep_004ED95C;
  F28 := False;
  F2C := 1.0;
  F30 := 1.0;
  F21 := 1;
  F20 := 5;
  F58 := True;
  F54 := -1;
  F18 := dep_004BF3A8.dep_004C05A4;
  F34 := False;
  F1E := 0;
  F68 := 0;
  F70 := 0;
  F78 := 0;
  F80 := 0;
  F88 := 0;
  F90 := False;
  F94 := dep_008F4B44;
  FD4 := dep_004E6CA4.dep_004E99CC(Self, dep_008F58BC, 0, 0);
  FD8 := 0.125;
  FDC := 0;
end;
end.

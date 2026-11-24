unit GB00604B88;
interface
type TD00604AF0 = class(TObject) constructor dep_00604AF0(P0: TObject); end; TD00604AF0C = class of TD00604AF0;
type
TV00604B88 = class;
TP00604B88 = class(TObject) constructor Create; end;
TV00604B88 = class(TP00604B88)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Boolean;
  F11: Byte;
  Pad1: array[0..1] of Byte;
  F14: TD00604AF0;
  F18: Double;
  F20: Double;
  F28: Double;
  F30: Integer;
  F34: Byte;
  F35: Boolean;
  Pad2: array[0..5] of Byte;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Double;
  F50: Double;
  F58: Integer;
  constructor Create;
end;
var dep_006042D4: TD00604AF0C;
implementation
constructor TD00604AF0.dep_00604AF0(P0: TObject);
begin end;
constructor TP00604B88.Create;
begin end;
constructor TV00604B88.Create;
begin
  inherited Create;
  F14 := dep_006042D4.dep_00604AF0(Self);
  F18 := 0;
  F20 := 0;
  F28 := 0;
  F34 := 0;
  F48 := 0;
  F50 := 0;
  F35 := False;
  F58 := -1;
  F30 := 0;
  F3C := 0;
  F40 := 0;
  F44 := 0;
  F10 := False;
  FC := 0;
  F11 := 1;
end;
end.

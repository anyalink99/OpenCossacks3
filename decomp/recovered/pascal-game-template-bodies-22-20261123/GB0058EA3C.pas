unit GB0058EA3C;
interface
type
TV0058EA3C = class;
TV0058EA3C = class(TObject)
  F4: Byte;
  Pad0: array[0..6] of Byte;
  FC: Word;
  FE: Word;
  F10: Word;
  F12: Word;
  Pad1: array[0..1] of Byte;
  F16: Byte;
  Pad2: array[0..0] of Byte;
  F18: Integer;
  Pad3: array[0..11] of Byte;
  F28: Integer;
  Pad4: array[0..11] of Byte;
  F38: Word;
  F3A: Byte;
  Pad5: array[0..0] of Byte;
  F3C: AnsiString;
  F40: Word;
  Pad6: array[0..1] of Byte;
  F44: Integer;
  F48: Integer;
  Pad7: array[0..11] of Byte;
  F58: Integer;
  procedure sub_0058EA3C;
end;
procedure dep_004A225C(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
implementation
procedure dep_004A225C(var P0; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
procedure TV0058EA3C.sub_0058EA3C;
begin
  F4 := 1;
  F3C := '';
  FC := 40;
  FE := 40;
  F10 := 3600;
  F16 := 0;
  F12 := 0;
  F12 := 100;
  dep_004A225C(F18, 1.0, 0.0, 0.0, 1.0);
  dep_004A225C(F28, 1.0, 0.0, 0.0, 1.0);
  F38 := 3600;
  F3A := 0;
  F40 := 0;
  F44 := 0;
  dep_004A225C(F48, 1.0, 0.0, 0.0, 1.0);
  F58 := 0;
end;
end.

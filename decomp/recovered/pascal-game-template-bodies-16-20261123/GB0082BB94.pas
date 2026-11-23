unit GB0082BB94;
interface
type
TV0082BB94 = class;
TW0082BB94_1 = class;
TV0082BB94 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Byte;
  Pad1: array[0..2] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  Pad2: array[0..3] of Byte;
  F38: Integer;
  F3C: Byte;
  Pad3: array[0..2] of Byte;
  F40: Integer;
  procedure sub_0082BB94(A: TW0082BB94_1);
end;
TW0082BB94_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Byte;
  Pad1: array[0..2] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Integer;
  F30: Integer;
  Pad2: array[0..3] of Byte;
  F38: Integer;
  F3C: Byte;
  Pad3: array[0..2] of Byte;
  F40: Integer;
end;
implementation
procedure TV0082BB94.sub_0082BB94(A: TW0082BB94_1);
begin
  if Pointer(A) = nil then Exit;
  F8 := A.F8;
  FC := A.FC;
  F10 := A.F10;
  F14 := A.F14;
  F18 := A.F18;
  F1C := A.F1C;
  F20 := A.F20;
  F24 := A.F24;
  F28 := A.F28;
  F2C := A.F2C;
  F30 := A.F30;
  F38 := A.F38;
  F3C := A.F3C;
  F40 := A.F40;
end;
end.

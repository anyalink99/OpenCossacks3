unit GB008D25C4;
interface
type
TV008D25C4 = class;
TV008D25C4 = class(TObject)
  F4: Integer;
  F8: Byte;
  F9: Byte;
  FA: Byte;
  FB: Byte;
  FC: Byte;
  FD: Byte;
  FE: Byte;
  FF: Byte;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  Pad0: array[0..3] of Byte;
  F28: Integer;
  Pad1: array[0..3] of Byte;
  F30: Integer;
  Pad2: array[0..3] of Byte;
  F38: Integer;
  Pad3: array[0..3] of Byte;
  F40: Integer;
  procedure sub_008D25C4;
end;
procedure dep_00607A04(var P0; var P1; var P2; var P3; var P4; var P5; var P6; var P7; var P8; var P9; var P10; var P11; var P12; var P13);
procedure dep_00607B60(var P0; var P1; var P2; var P3);
implementation
procedure dep_00607A04(var P0; var P1; var P2; var P3; var P4; var P5; var P6; var P7; var P8; var P9; var P10; var P11; var P12; var P13);
begin end;
procedure dep_00607B60(var P0; var P1; var P2; var P3);
begin end;
procedure TV008D25C4.sub_008D25C4;
begin
  dep_00607A04(F4, F8, F9, FA, FB, FC, FD, FE, FF, F10, F14, F18, F1C, F20);
  dep_00607B60(F28, F30, F38, F40);
end;
end.

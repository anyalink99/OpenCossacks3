unit GB00792294;
interface
type

TV00792294 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  F24: Integer;
  F28: Integer;
  F2C: Byte;
  F2D: Byte;
  Pad2E: Word;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  F3C: Integer;
  F40: Integer;
  F44: Integer;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  F54: Integer;
  F58: Integer;
  F5C: Integer;
  F60: Integer;
  F64: Byte;
  Pad65: array[0..2] of Byte;
  F68: Integer;
  F6C: array of array of Boolean;
  procedure sub_00792294(S: TV00792294);
end;
implementation
procedure TV00792294.sub_00792294(S: TV00792294);
var W, H, I, J: Integer;
begin
  F4 := S.F4;
  F8 := S.F8;
  FC := S.FC;
  F10 := S.F10;
  F14 := S.F14;
  F18 := S.F18;
  F1C := S.F1C;
  F20 := S.F20;
  F24 := S.F24;
  F28 := S.F28;
  F2C := S.F2C;
  F2D := S.F2D;
  F30 := S.F30;
  F34 := S.F34;
  F38 := S.F38;
  F3C := S.F3C;
  F40 := S.F40;
  F44 := S.F44;
  F48 := S.F48;
  F4C := S.F4C;
  F50 := S.F50;
  F54 := S.F54;
  F58 := S.F58;
  F5C := S.F5C;
  F60 := S.F60;
  F64 := S.F64;
  F68 := S.F68;
  W := High(S.F6C) + 1;
  if W > 0 then
    H := High(S.F6C[0]) + 1
  else
    H := 0;
  SetLength(F6C, W, H);
  for I := 0 to W - 1 do
    for J := 0 to H - 1 do
      F6C[I][J] := False;
  F6C := S.F6C;
end;
end.

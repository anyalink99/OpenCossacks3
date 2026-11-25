unit GB0087E8BC;
interface
type
TRow = array[0..4] of Single;
PRows = ^TRows;
TRows = array[0..65535] of TRow;
{$A1}
TY = class(TObject)
  Pad0: array[0..$28-$4-1] of Byte;
  F28: Single;
  F2C: Single;
end;
TX = class(TObject)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: PRows;
  F38: Integer;
  F3C: Integer;
  procedure sub_0087E8BC(P1: TY; Lo: Integer; Hi: Integer; Y1, Y2: Single; Idx: Integer);
end;
{$A8}
function dep_00403A28: Extended;
implementation
function dep_00403A28: Extended; begin end;
procedure TX.sub_0087E8BC(P1: TY; Lo: Integer; Hi: Integer; Y1, Y2: Single; Idx: Integer);
var
  Y: Single;
  Mid: Integer;
  M: Integer;
  S: Single;
begin
  Mid := (Lo + Hi) div 2;
  M := (Lo + Hi) mod 2;
  S := (Hi - Lo) / F3C;
  Y := dep_00403A28 * (S * P1.F2C) + (Y1 + Y2) / 2 - S * P1.F2C / 2;
  F34^[Mid][Idx] := dep_00403A28 * P1.F28 - P1.F28 / 2 + Y;
  if M = 1 then
    F34^[Hi - 1][Idx] := F34^[Hi][Idx];
  if Mid - Lo > 1 then
    sub_0087E8BC(P1, Lo, Mid, Y1, Y, Idx);
  if Hi - Mid > 1 then
    sub_0087E8BC(P1, Mid, Hi, Y, Y2, Idx);
end;
end.

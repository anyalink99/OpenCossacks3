unit GB004C2818;
interface
type
TRGB = packed record R, G, B: Byte; end;
TPix = packed record R, G, B, A: Byte; end;
TPixArr = array[0..0] of TPix;
PPixArr = ^TPixArr;
TX = class(TObject)
  F4: PPixArr;
  Pad0: array[0..7] of Byte;
  F10: Integer;
  procedure sub_004C2818(C: TRGB);
end;
implementation
procedure TX.sub_004C2818(C: TRGB);
var K, I: Integer;
begin
  K := PInteger(@C)^ and $FFFFFF;
  for I := 0 to F10 div 4 - 1 do
    if (PInteger(@F4^[I])^ and $FFFFFF) = K then
      F4^[I].A := 0
    else
      F4^[I].A := 255;
end;
end.

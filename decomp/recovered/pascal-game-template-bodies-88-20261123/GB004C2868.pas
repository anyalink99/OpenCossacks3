unit GB004C2868;
interface
type
TPix = record R, G, B, A: Byte; end;
TPixArr = array[0..0] of TPix;
PPixArr = ^TPixArr;
TX = class(TObject)
  F4: PPixArr;
  Pad0: array[0..7] of Byte;
  F10: Integer;
  procedure sub_004C2868(V: Byte);
end;
implementation
procedure TX.sub_004C2868(V: Byte);
var I: Integer;
begin
  for I := 0 to F10 div 4 - 1 do
    F4^[I].A := V;
end;
end.

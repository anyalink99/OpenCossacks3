unit GB004C2890;
interface
type
TPix = record R, G, B, A: Byte; end;
TPA = array[0..0] of TPix;
PPA = ^TPA;
TX = class(TObject)
  F4: PPA;
  Pad0: array[0..$10-8-1] of Byte;
  F10: Integer;
  procedure M;
end;
implementation
procedure TX.M;
var I: Integer;
begin
  for I := 0 to F10 div 4 - 1 do
    F4^[I].A := 255 - F4^[I].A;
end;
end.

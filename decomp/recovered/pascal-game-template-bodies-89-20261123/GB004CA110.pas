unit GB004CA110;
interface
type
TM = array[0..15] of Single;
PM = ^TM;
TS = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: PM;
  Pad1: array[0..$54-$3C-1] of Byte;
  F54: TS;
  procedure sub_004CA110(const M: TM);
end;
implementation
procedure TX.sub_004CA110(const M: TM);
begin
  F38^ := M;
  Exclude(F54, 0);
  Include(F54, 1);
  Include(F54, 2);
end;
end.

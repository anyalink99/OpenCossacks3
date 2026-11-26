unit GB005A24D8;
//sym sub_005A24D8
interface
type
TBA = array[0..255] of Byte;
PBA = ^TBA;
TS = set of 0..7;
var dep_009038CC: TBA; dep_00903DCC: TS;
procedure sub_005A24D8;
implementation
procedure sub_005A24D8;
var P: PBA;
begin
  P := @dep_009038CC;
  P^[0] := $80;
  dep_00903DCC := [];
  P^[$14] := P^[$14] and $81;
  if P^[$10] and $80 <> 0 then Include(dep_00903DCC, 0);
  if P^[$11] and $80 <> 0 then Include(dep_00903DCC, 2);
  if P^[$12] and $80 <> 0 then Include(dep_00903DCC, 1);
  if P^[1] and $80 <> 0 then Include(dep_00903DCC, 3);
  if P^[2] and $80 <> 0 then Include(dep_00903DCC, 4);
  if P^[4] and $80 <> 0 then Include(dep_00903DCC, 5);
end;
end.

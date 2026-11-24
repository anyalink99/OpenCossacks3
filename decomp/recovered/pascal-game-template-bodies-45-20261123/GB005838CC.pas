unit GB005838CC;
interface
type TR8 = record D0: Integer; D1: Integer; end;
type
TV005838CC = class;
TW005838CC_1 = ^TW005838CC_1R;
TV005838CC = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: TR8;
  procedure dep_004CBB04;
  procedure sub_005838CC(A: TW005838CC_1);
end;
TW005838CC_1R = record
  F0: TR8;
end;
implementation
procedure TV005838CC.dep_004CBB04;
begin end;
procedure TV005838CC.sub_005838CC(A: TW005838CC_1);
begin
  FB8 := A.F0;
  dep_004CBB04;
end;
end.

unit GB005A24B4;
interface
var
  dep_009038CC: array[0..19] of Byte;
  dep_009038E0: Byte;
procedure sub_005A24B4(A: Integer; K: Word);
procedure dep_005A24D8(A: Integer);
implementation
procedure dep_005A24D8(A: Integer); begin end;
procedure sub_005A24B4(A: Integer; K: Word);
begin
  if K = 20 then
    dep_009038E0 := dep_009038E0 and 1
  else begin
    K := K and $FF;
    dep_009038CC[K] := 0;
  end;
  dep_005A24D8(A);
end;
end.

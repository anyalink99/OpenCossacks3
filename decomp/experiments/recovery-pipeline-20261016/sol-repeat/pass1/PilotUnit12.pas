unit PilotUnit12;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

procedure sub_0082F490(P:PInts);
implementation

procedure sub_0082F490(P:PInts);
var I,J:Integer;
begin
for I:=0 to P^[1]-1 do for J:=0 to P^[2]-1 do begin PInts(PInts(P^[12])^[I])^[J]:=0; PInts(PInts(P^[13])^[I])^[J]:=0 end;
end;
end.

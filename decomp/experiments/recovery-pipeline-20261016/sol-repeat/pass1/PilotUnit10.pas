unit PilotUnit10;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

procedure sub_0050FED0(P:PChar);
implementation

procedure sub_0050FED0(P:PChar);
var N,Temp:Integer; Q:PInts;
begin
N:=4; Q:=PInts(P+4); repeat Temp:=Q^[0]; Q^[0]:=Q^[1]; Q^[1]:=Temp; Inc(PChar(Q),12); Dec(N) until N=0;
end;
end.

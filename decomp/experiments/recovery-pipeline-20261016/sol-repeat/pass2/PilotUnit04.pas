unit PilotUnit04;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

procedure sub_0050FED0(P:PChar);
implementation

procedure sub_0050FED0(P:PChar);
var N,Temp:Integer; Q:PInts;
begin
Q:=PInts(P+4); for N:=3 downto 0 do begin Temp:=Q^[0]; Q^[0]:=Q^[1]; Q^[1]:=Temp; Inc(PChar(Q),12) end;
end;
end.

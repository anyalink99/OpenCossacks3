unit PilotUnit05;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

procedure sub_004E3598(P:PPtrs; Count,First,Last:Integer);
implementation

procedure sub_004E3598(P:PPtrs; Count,First,Last:Integer);
var Length,I,N:Integer; Q:PChar; V:Char;
begin
Length:=Last-First; if Length>0 then begin I:=0; while I<Count do begin Q:=P^[0]+First; V:=Q[-1]; N:=Length; while N>0 do begin Q^:=V; Inc(Q); Dec(N) end; Inc(I); Inc(PChar(P),4) end end;
end;
end.

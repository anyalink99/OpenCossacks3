unit PilotUnit09;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

function sub_008A2E98(P:PChar; var Count:Integer):Boolean;
implementation

function sub_008A2E98(P:PChar; var Count:Integer):Boolean;

begin
Count := 0; if P=nil then begin Result:=False; Exit end; while (P^<>#0) and (P^<>#9) do begin Inc(Count); Inc(P) end; Result:=P^=#9;
end;
end.

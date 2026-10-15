unit PilotUnit08;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

function sub_008A8BA8(P:PInts):Integer;
implementation

function sub_008A8BA8(P:PInts):Integer;

begin
Result := PInts(P^[1])^[2] div 2;
end;
end.

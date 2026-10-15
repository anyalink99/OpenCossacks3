unit PilotUnit05;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

function sub_007B257C(P:PInts; Index:Integer):Integer;
implementation

function sub_007B257C(P:PInts; Index:Integer):Integer;

begin
if (Index >= 0) and ((Index shl 2) <= PInts(P^[71])^[3]-4) then Result := PInts(PInts(P^[71])^[2])^[Index shl 2] else Result := 0;
end;
end.

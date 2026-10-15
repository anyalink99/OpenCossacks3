unit PilotUnit01;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

function sub_004ED24C(P:PChar):Boolean;
implementation

function sub_004ED24C(P:PChar):Boolean;

begin
Result := Ord(P[$1F]) in [13..14];
end;
end.

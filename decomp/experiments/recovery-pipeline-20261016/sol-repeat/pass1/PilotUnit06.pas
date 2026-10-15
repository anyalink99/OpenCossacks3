unit PilotUnit06;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

function sub_004A3858(A,B:PInts):Boolean;
implementation

function sub_004A3858(A,B:PInts):Boolean;

begin
Result := (B^[0]=A^[0]) and (B^[1]=A^[1]) and (B^[2]=A^[2]);
end;
end.

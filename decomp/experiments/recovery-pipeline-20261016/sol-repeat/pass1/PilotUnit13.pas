unit PilotUnit13;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;
function GetRoot:PInts;
function GetPool(P:Integer):Integer;
procedure RemoveNode(P,Index:Integer);
procedure sub_0068AE98(Index:Integer); stdcall;
implementation
function GetRoot:PInts;
begin Result:=nil; end;
function GetPool(P:Integer):Integer;
begin Result:=0; end;
procedure RemoveNode(P,Index:Integer);
begin  end;
procedure sub_0068AE98(Index:Integer); stdcall;

begin
RemoveNode(GetPool(PInts(PInts(PInts(GetRoot^[19])^[23])^[1])^[23]),Index);
end;
end.

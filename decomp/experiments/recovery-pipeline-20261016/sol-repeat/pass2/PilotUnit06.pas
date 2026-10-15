unit PilotUnit06;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;
function GetItem(P:Integer; Index:Integer):Integer;
function sub_008A6BF4(P:PInts):Integer;
implementation
function GetItem(P:Integer; Index:Integer):Integer;
begin Result:=0; end;
function sub_008A6BF4(P:PInts):Integer;
var Obj:PInts; List,Index:Integer;
begin
Obj:=P; Result:=0; List:=Obj^[4]; Index:=PInts(List)^[2]-1; if Index>=0 then Result:=GetItem(List,Index);
end;
end.

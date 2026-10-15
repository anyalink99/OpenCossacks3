unit PilotUnit15;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;
function GetRoot:PInts;
function GetPool(P:Integer):Integer;
function GetNode(P:PInts; Handle:Integer):PInts;
function Find(P:Integer; Node:PInts):Integer;
function sub_0068AA98(A,B:Integer):Boolean; stdcall;
implementation
function GetRoot:PInts;
begin Result:=nil; end;
function GetPool(P:Integer):Integer;
begin Result:=0; end;
function GetNode(P:PInts; Handle:Integer):PInts;
begin Result:=nil; end;
function Find(P:Integer; Node:PInts):Integer;
begin Result:=-1; end;
function sub_0068AA98(A,B:Integer):Boolean; stdcall;
var X,Y:PInts;
begin
GetPool(PInts(PInts(PInts(GetRoot^[19])^[23])^[1])^[23]); X:=GetNode(GetRoot,A); Y:=GetNode(GetRoot,B); if (X<>nil) and (Y<>nil) then begin if (Find(X^[10],Y)+1>0) or (Find(Y^[10],X)+1>0) then Result:=True else Result:=False end else Result:=False;
end;
end.

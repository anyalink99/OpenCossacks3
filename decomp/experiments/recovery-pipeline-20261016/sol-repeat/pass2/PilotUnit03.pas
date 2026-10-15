unit PilotUnit03;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

function sub_008A2E98(P:PChar; var Count:Integer):Boolean;
implementation

function sub_008A2E98(P:PChar; var Count:Integer):Boolean;

begin
Count:=0; if P<>nil then begin while P^<>#0 do begin if P^=#9 then Break; Inc(Count); Inc(P) end; Result:=P^=#9 end else Result:=False;
end;
end.

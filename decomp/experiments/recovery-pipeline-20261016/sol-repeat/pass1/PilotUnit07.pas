unit PilotUnit07;
interface
{$R-}{$Q-}{$B-}
type TInts=array[0..65535] of Integer; PInts=^TInts; TPtrs=array[0..65535] of PChar; PPtrs=^TPtrs;

function sub_006BB9F4(P:PChar):Boolean; stdcall;
implementation

function sub_006BB9F4(P:PChar):Boolean; stdcall;

begin
if P<>nil then Result := Boolean(P[$31]) else Result := False;
end;
end.

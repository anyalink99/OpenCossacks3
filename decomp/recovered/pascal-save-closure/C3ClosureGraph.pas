unit C3ClosureGraph;
interface
uses Classes,SysUtils,C3PlayerGraph;
type TEncodedHandle=packed record Player,Group:SmallInt;end;
function DecodeGroupTail(Handle:TEncodedHandle;Players:TPlayers):TObject;
implementation
function DecodeGroupTail(Handle:TEncodedHandle;Players:TPlayers):TObject;
var Player:TPlayerPayload;
begin try
 if((Handle.Player and $8000)=$8000)and((Handle.Group and $8000)=$8000)then begin
 Handle.Player:=Handle.Player and $7FFF;Handle.Group:=Handle.Group and $7FFF;
 Player:=Players.Item(Handle.Player);
 if(Player<>nil)and(Handle.Group>=0)and(CommandCount(Player.Commands)>Handle.Group)then Result:=GroupAt(Player.Commands,Handle.Group)else Result:=nil;
 end else Result:=nil;
 except Result:=nil;end;
end;
end.

library EngineProbe104;
uses GroupQueries104;
var G,H:TGroup;I:Integer;F:Single;
procedure Keep;
begin
 I:=G.NearestInFront(F);I:=G.NearestFacing(F);H:=G.FriendBetween(H);H:=G.EnemyBetween(H);H:=G.FriendCrossing(H);H:=G.EnemyCrossing(H);
end;
exports Keep;
begin end.

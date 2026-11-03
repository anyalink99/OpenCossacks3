unit C3ClosurePlayers;
{$W-}
interface
uses Classes,SysUtils,C3PlayerGraphGlobals,C3PlayerPayload,C3PlayerState,C3PlayerGraph,C3StateWire,C3MapState,C3ClosureGraph;
type TPlayerSave=class(C3PlayerPayload.TPlayerPayload) procedure SaveTail(Stream:TStream);end;
 TPlayersGraph=class(C3PlayerGraph.TPlayers) procedure ResolveTail;end;
implementation
procedure TPlayerSave.SaveTail(Stream:TStream);
var N,Count:Integer;X,Y,Z:Single;
begin
 if Stream<>nil then begin
 WriteString(Stream,'PlayerBegin');WriteString(Stream,Base.Name);WriteString(Stream,Name);
 Stream.Write(PlayerSide,1);Stream.Write(Flag7F,1);Stream.Write(Flag7E,1);Stream.Write(Flag7D,1);
 N:=FriendCount;Stream.Write(N,4);N:=EnemyCount;Stream.Write(N,4);Stream.Write(Side,1);Stream.Write(Value20,4);
 StartMachine.Save(Stream);EndMachine.Save(Stream);Stream.Write(Flag2C,1);Stream.Write(Flag2D,1);
 Stream.Write(Value34,4);Stream.Write(Value38,4);Stream.Write(Value3C,4);Stream.Write(Value40,4);
 Count:=ObjectCount;Stream.Write(Count,4);
 for N:=0 to Count-1 do begin
 WriteString(Stream,'GameObjectBegin');WriteString(Stream,ObjectAt(N).ClassName);WriteString(Stream,ObjectAt(N).BaseName);
 X:=ObjectAt(N).Position.X;Y:=ObjectAt(N).Position.Y;Z:=ObjectAt(N).Position.Z;
 Stream.Write(X,4);Stream.Write(Y,4);Stream.Write(Z,4);ObjectAt(N).Save(Stream);WriteString(Stream,'GameObjectEnd');
 end;
 Commands.Save(Stream,PlayerSide);Stream.Write(Flag44,1);Stream.Write(Value4C,4);C3MapState.WriteZeros(Stream,4);
 Stream.Write(Value50,4);Stream.Write(Value54,4);WriteString(Stream,Text58);WriteString(Stream,Text5C);WriteString(Stream,Text60);WriteString(Stream,Text64);
 C3MapState.WriteZeros(Stream,16);Extras.Save(Stream);WriteString(Stream,'PlayerEnd');
 end;
end;
{$W-}
procedure TPlayersGraph.ResolveTail;
var I,J:Integer;E:TReferenceEntry;Obj:TObject;
begin for I:=0 to References.Count-1 do begin
 E:=References.Data^[I];E.Owner.Reference:=nil;
 case E.Kind of
 0:E.Owner.Reference:=FindObject(E.Name,E.Member);
 1:for J:=0 to Items.Count-1 do begin Obj:=FindGroup(Items.Item(J).Commands,E.Name);if Obj<>nil then begin E.Owner.Reference:=Obj;Break;end;end;
 2:E.Owner.Reference:=FindPlayer(E.Name);
 3:if(E.Index>=0)and(E.Index<Items.Count)then E.Owner.Reference:=Items.Item(E.Index).ObjectAt(E.SubIndex);
 4:E.Owner.Reference:=GlobalObject(E.Index);
 5:E.Owner.Reference:=DecodeGroupTail(TEncodedHandle(E.Index),Self);
 6:if(E.Index>=0)and(E.Index<Items.Count)then E.Owner.Reference:=Items.Item(E.Index);
 end;
 end;References.Clear;
end;
end.

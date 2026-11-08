unit GroupProducer74;
interface
type
 TDistanceLane=record case Byte of 0:(Value:Single);1:(Bits:Pointer);end;
 TGroupView=class;TPlayerView=class;
 TBufferView=class
 Reserved004:Integer;Data:Pointer;LaneCount:Integer;
 private
 procedure Pad0;virtual;
 procedure Pad1;virtual;
 procedure Pad2;virtual;
 procedure Pad3;virtual;
 procedure Pad4;virtual;
 procedure Pad5;virtual;
 procedure Pad6;virtual;
 procedure Pad7;virtual;
 procedure Pad8;virtual;
 procedure Pad9;virtual;
 procedure Pad10;virtual;
 procedure Pad11;virtual;
 procedure Pad12;virtual;
 procedure Pad13;virtual;
 procedure Pad14;virtual;
 procedure Pad15;virtual;
 procedure Pad16;virtual;
 procedure Pad17;virtual;
 public
 procedure Clear;virtual;
 procedure Add(Value:Pointer);
 end;
 TGroupListView=class
 function Count:Integer;
 function GetGroup(Index:Integer):TGroupView;
 end;
 TPlayerView=class
 Reserved004:array[0..43]of Byte;Groups:TGroupListView;
 function FriendPlayerCount:Integer;
 function FriendPlayer(Index:Integer):TPlayerView;
 function EnemyPlayerCount:Integer;
 function EnemyPlayer(Index:Integer):TPlayerView;
 end;
 TGroupView=class
 Reserved004:array[0..43]of Byte;Active:Boolean;Reserved049:array[0..230]of Byte;
 Enemies,Friends:TBufferView;MinEnemyIndex,MinFriendIndex:Integer;
 EnemyStamp,FriendStamp:Double;Reserved312:array[0..7]of Byte;QuarterParameter:Single;
 function Player:TPlayerView;
 function UnitCount:Integer;
 function FriendCount:Integer;
 function EnemyCount:Integer;
 function DistanceTo(Other:TGroupView):Single;
 function QuarterTo(Other:TGroupView;Scale:Single):Byte;
 procedure RebuildEnemies(MaxDistance:Single);
 procedure RebuildFriends(MaxDistance:Single);
 end;
 TClockView=packed record Reserved000:array[0..223]of Byte;Time:Double;end;
 PClockView=^TClockView;PPClockView=^PClockView;

 TBoundaryServices=record
 Clear:procedure(Buffer:TBufferView);
 Add:procedure(Buffer:TBufferView;Value:Pointer);
 ListCount:function(List:TGroupListView):Integer;
 ListItem:function(List:TGroupListView;Index:Integer):TGroupView;
 FriendPlayerCount:function(Player:TPlayerView):Integer;
 FriendPlayer:function(Player:TPlayerView;Index:Integer):TPlayerView;
 EnemyPlayerCount:function(Player:TPlayerView):Integer;
 EnemyPlayer:function(Player:TPlayerView;Index:Integer):TPlayerView;
 Player:function(Group:TGroupView):TPlayerView;
 UnitCount:function(Group:TGroupView):Integer;
 Distance:function(Group,Other:TGroupView):Single;
 Quarter:function(Group,Other:TGroupView;Scale:Single):Byte;
 end;
var ClockCell:PPClockView;BoundaryServices:TBoundaryServices;
implementation
procedure TBufferView.Pad0;begin end;
procedure TBufferView.Pad1;begin end;
procedure TBufferView.Pad2;begin end;
procedure TBufferView.Pad3;begin end;
procedure TBufferView.Pad4;begin end;
procedure TBufferView.Pad5;begin end;
procedure TBufferView.Pad6;begin end;
procedure TBufferView.Pad7;begin end;
procedure TBufferView.Pad8;begin end;
procedure TBufferView.Pad9;begin end;
procedure TBufferView.Pad10;begin end;
procedure TBufferView.Pad11;begin end;
procedure TBufferView.Pad12;begin end;
procedure TBufferView.Pad13;begin end;
procedure TBufferView.Pad14;begin end;
procedure TBufferView.Pad15;begin end;
procedure TBufferView.Pad16;begin end;
procedure TBufferView.Pad17;begin end;

procedure TBufferView.Clear;begin BoundaryServices.Clear(Self);end;
procedure TBufferView.Add(Value:Pointer);begin BoundaryServices.Add(Self,Value);end;
function TGroupListView.Count:Integer;begin Result:=BoundaryServices.ListCount(Self);end;
function TGroupListView.GetGroup(Index:Integer):TGroupView;begin Result:=BoundaryServices.ListItem(Self,Index);end;
function TPlayerView.EnemyPlayerCount:Integer;begin Result:=BoundaryServices.EnemyPlayerCount(Self);end;
function TPlayerView.EnemyPlayer(Index:Integer):TPlayerView;begin Result:=BoundaryServices.EnemyPlayer(Self,Index);end;
function TGroupView.Player:TPlayerView;begin Result:=BoundaryServices.Player(Self);end;
function TGroupView.UnitCount:Integer;begin Result:=BoundaryServices.UnitCount(Self);end;
function TGroupView.EnemyCount:Integer;begin Result:=Enemies.LaneCount div 4;end;
function TGroupView.DistanceTo(Other:TGroupView):Single;begin Result:=BoundaryServices.Distance(Self,Other);end;
function TGroupView.QuarterTo(Other:TGroupView;Scale:Single):Byte;begin Result:=BoundaryServices.Quarter(Self,Other,Scale);end;
function TPlayerView.FriendPlayerCount:Integer;begin Result:=BoundaryServices.FriendPlayerCount(Self);end;
function TPlayerView.FriendPlayer(Index:Integer):TPlayerView;begin Result:=BoundaryServices.FriendPlayer(Self,Index);end;
function TGroupView.FriendCount:Integer;begin Result:=Friends.LaneCount div 4;end;
procedure TGroupView.RebuildEnemies(MaxDistance:Single);
var I:Integer;P:TPlayerView;J:Integer;MyQ,OtherQ:Byte;Other:TGroupView;Distance:TDistanceLane;Best:Single;
begin
 if EnemyStamp<>ClockCell^^.Time then begin
 Best:=3.4e38;Enemies.Clear;
 for I:=0 to Player.EnemyPlayerCount-1 do begin
 P:=Player.EnemyPlayer(I);
 for J:=0 to P.Groups.Count-1 do begin
 Other:=P.Groups.GetGroup(J);
 if (Other.UnitCount>0) and Other.Active then begin
 Distance.Value:=DistanceTo(Other);
 if Distance.Value<=MaxDistance then begin
 MyQ:=QuarterTo(Other,QuarterParameter);OtherQ:=Other.QuarterTo(Self,QuarterParameter);
 Enemies.Add(Other);Enemies.Add(Distance.Bits);Enemies.Add(Pointer(MyQ));Enemies.Add(Pointer(OtherQ));
 if Distance.Value<Best then begin Best:=Distance.Value;MinEnemyIndex:=EnemyCount-1;end;
 end;end;end;end;
 EnemyStamp:=ClockCell^^.Time;
 end;
end;

procedure TGroupView.RebuildFriends(MaxDistance:Single);
var P:TPlayerView;Other:TGroupView;Distance:TDistanceLane;MyQ,OtherQ:Byte;Best:Single;I:Integer;
 procedure AddPlayer;
 var J:Integer;
 begin
 for J:=0 to P.Groups.Count-1 do begin
 Other:=P.Groups.GetGroup(J);
 if (Other.UnitCount>0) and Other.Active and (Other<>Self) then begin
 Distance.Value:=DistanceTo(Other);
 if Distance.Value<=MaxDistance then begin
 MyQ:=QuarterTo(Other,QuarterParameter);OtherQ:=Other.QuarterTo(Self,QuarterParameter);
 Friends.Add(Other);Friends.Add(Distance.Bits);Friends.Add(Pointer(MyQ));Friends.Add(Pointer(OtherQ));
 if Distance.Value<Best then begin Best:=Distance.Value;MinFriendIndex:=FriendCount-1;end;
 end;end;end;
 end;
begin
 if FriendStamp<>ClockCell^^.Time then begin
 Best:=3.4e38;Friends.Clear;
 P:=Player;AddPlayer;
 for I:=0 to Player.FriendPlayerCount-1 do begin P:=Player.FriendPlayer(I);AddPlayer;end;
 FriendStamp:=ClockCell^^.Time;
 end;
end;
end.

unit C3PlayerState;
interface
uses Classes, SysUtils, C3MapState;
type
 TPlayers = class;
 TPlayer=class;
 TPlayerList=class
  Gap004:Integer;
  Data:Pointer;
  Count:Integer;
  function Item(Index:Integer):TPlayer;
  procedure Add(Value:TPlayer);
 end;
 TPlayerMachine=class
  procedure Save(Stream:TStream);
  procedure Load(Stream:TStream;Merge:Boolean);
 end;
 TPlayer=class
  Owner:TPlayers;
  Gap008:array[0..7]of Byte;
  Friends,Enemies:TPlayerList;
  Gap018:Integer;
  Side:Byte;
  Gap01D:array[0..$5E]of Byte;
  Transient:Boolean;
  constructor Create(AOwner:TPlayers);
  function Index:Integer;
  function FriendCount:Integer;
  function EnemyCount:Integer;
  function HasFriend(Value:TPlayer):Boolean;
  function HasEnemy(Value:TPlayer):Boolean;
  function FriendAt(Value:Integer):TPlayer;
  function EnemyAt(Value:Integer):TPlayer;
  procedure AddFriend(Value:TPlayer);
  procedure AddEnemy(Value:TPlayer);
  procedure Load(Stream:TStream);
  procedure Save(Stream:TStream);
  procedure Enable(Value:Boolean);
 end;
 TPlayerRenderState=class
  procedure Clear;
 end;
 TPlayerOwner=class
  Gap004:array[0..23]of Byte;
  ForceDisabled:Boolean;
  procedure Clear;
 end;
 TPlayerServices=class
  Gap004:array[0..$18F]of Byte;
  Current:Integer;
  procedure Prepare;
  procedure Clear;
 end;
 TProjectView=class
  Gap004:array[0..$67]of Byte;
  Players:TPlayerOwner;
  function Viewer:TUpdateView;
 end;
 TPlayers=class
  Gap004:array[0..43]of Byte;
  Items:TPlayerList;
  Project:TProjectView;
  Flag38,Flag39:Boolean;
  Pad03A:Word;
  Value3C:Integer;
  Flag40:Boolean;
  Pad041:array[0..2]of Byte;
  Machine:TPlayerMachine;
  function ActiveList:TCollection;
  function Count:Integer;
  function Item(Index:Integer):TPlayer;
  function IndexOf(Value:TPlayer):Integer;
  function Services:TPlayerServices;
  function Add:TPlayer;
  procedure Delete(Index:Integer);
  procedure Clear;
  procedure FinishLoad;
  procedure Save(Stream:TStream);
  procedure SavePartial(Stream:TStream;Side:Byte);
  procedure Load(Stream:TStream);
 end;
 TPlayerClass=class of TPlayer;
var PlayerClass:TPlayerClass;
implementation
procedure Boundary;begin raise Exception.Create('Retained native player boundary');end;
function TPlayerList.Item(Index:Integer):TPlayer;begin Boundary;Result:=nil;end;
procedure TPlayerList.Add(Value:TPlayer);begin Boundary;end;
procedure TPlayerMachine.Save(Stream:TStream);begin Boundary;end;
procedure TPlayerMachine.Load(Stream:TStream;Merge:Boolean);begin Boundary;end;
constructor TPlayer.Create(AOwner:TPlayers);begin Boundary;end;
function TPlayer.FriendCount:Integer;begin Boundary;Result:=0;end;
function TPlayer.EnemyCount:Integer;begin Boundary;Result:=0;end;
function TPlayer.HasFriend(Value:TPlayer):Boolean;begin Boundary;Result:=False;end;
function TPlayer.HasEnemy(Value:TPlayer):Boolean;begin Boundary;Result:=False;end;
procedure TPlayer.Load(Stream:TStream);begin Boundary;end;
procedure TPlayer.Save(Stream:TStream);begin Boundary;end;
procedure TPlayer.Enable(Value:Boolean);begin Boundary;end;
procedure TPlayerRenderState.Clear;begin Boundary;end;
procedure TPlayerOwner.Clear;begin Boundary;end;
procedure TPlayerServices.Prepare;begin Boundary;end;
procedure TPlayerServices.Clear;begin Boundary;end;
function TProjectView.Viewer:TUpdateView;begin Boundary;Result:=nil;end;
function TPlayers.ActiveList:TCollection;begin Boundary;Result:=nil;end;
function TPlayers.Count:Integer;begin Boundary;Result:=0;end;
function TPlayers.IndexOf(Value:TPlayer):Integer;begin Boundary;Result:=0;end;
procedure TPlayers.Delete(Index:Integer);begin Boundary;end;
procedure TPlayers.FinishLoad;begin Boundary;end;
function TPlayers.Services:TPlayerServices;begin Boundary;Result:=nil;end;
function TPlayer.Index:Integer;begin Result:=Owner.IndexOf(Self);end;
function TPlayer.FriendAt(Value:Integer):TPlayer;
begin if (Value>=0)and(Value<FriendCount)then Result:=Friends.Item(Value)else Result:=nil;end;
function TPlayer.EnemyAt(Value:Integer):TPlayer;
begin if (Value>=0)and(Value<EnemyCount)then Result:=Enemies.Item(Value)else Result:=nil;end;
procedure TPlayer.AddFriend(Value:TPlayer);begin if not HasFriend(Value)then Friends.Add(Value);end;
procedure TPlayer.AddEnemy(Value:TPlayer);begin if not HasEnemy(Value)then Enemies.Add(Value);end;
function TPlayers.Item(Index:Integer):TPlayer;
begin if (Index>=0)and(Index<Count)then Result:=Items.Item(Index)else Result:=nil;end;
function TPlayers.Add:TPlayer;
var Value:TPlayer;
begin Value:=PlayerClass.Create(Self);Items.Add(Value);Result:=Value;end;
procedure TPlayers.Clear;
var I:Integer;
begin
 for I:=Count-1 downto 0 do Delete(I);
 if Project<>nil then begin Services.Clear;Project.Players.Clear;end;
end;
procedure TPlayers.Save(Stream:TStream);
var I,N,M,Index,J:Integer;
begin
 if Stream<>nil then begin
  WriteString(Stream,'PlayersBegin');N:=ActiveList.Count;Stream.Write(N,4);
  Stream.Write(Flag38,1);Stream.Write(Flag39,1);Stream.Write(Value3C,4);Stream.Write(Flag40,1);
  I:=Services.Current;Stream.Write(I,4);WriteZeros(Stream,4);
  N:=0;
  for I:=0 to Count-1 do if not Item(I).Transient then Inc(N);
  Stream.Write(N,4);
  for I:=0 to Count-1 do if not Item(I).Transient then Item(I).Save(Stream);
  N:=Count;Stream.Write(N,4);
  for I:=0 to N-1 do begin
   M:=Item(I).FriendCount;Stream.Write(M,4);
   for J:=0 to M-1 do begin Index:=Item(I).FriendAt(J).Index;Stream.Write(Index,4);end;
  end;
  N:=Count;Stream.Write(N,4);
  for I:=0 to N-1 do begin
   M:=Item(I).EnemyCount;Stream.Write(M,4);
   for J:=0 to M-1 do begin Index:=Item(I).EnemyAt(J).Index;Stream.Write(Index,4);end;
  end;
  Machine.Save(Stream);WriteString(Stream,'PlayersEnd');
 end;
end;
procedure TPlayers.SavePartial(Stream:TStream;Side:Byte);
var I,N,Zero:Integer;
begin
 if Stream<>nil then begin
  WriteString(Stream,'PlayersBegin');N:=ActiveList.Count;Stream.Write(N,4);
  Stream.Write(Flag38,1);Stream.Write(Flag39,1);Stream.Write(Value3C,4);Stream.Write(Flag40,1);
  I:=Services.Current;Stream.Write(I,4);WriteZeros(Stream,4);
  N:=0;for I:=0 to Count-1 do if Item(I).Side=Side then Inc(N);
  Stream.Write(N,4);
  for I:=0 to Count-1 do if Item(I).Side=Side then Item(I).Save(Stream);
  Stream.Write(N,4);Zero:=0;
  for I:=0 to N-1 do Stream.Write(Zero,4);
  Stream.Write(N,4);
  for I:=0 to N-1 do Stream.Write(Zero,4);
  Machine.Save(Stream);WriteString(Stream,'PlayersEnd');
 end;
end;
procedure TPlayers.Load(Stream:TStream);begin Boundary;end;
end.

function GraphCall(const Name:AnsiString;Instance:TObject;A:Integer):Integer;
begin
 if not Assigned(GraphFixtureHook)then raise Exception.Create('Native boundary requires a fixture hook: '+Name);
 Result:=GraphFixtureHook(Name,Instance,A);
end;
function TPlayerView.FindObject(const Value:AnsiString):TObject;
begin Result:=TObject(GraphCall('player.object',Self,Integer(Pointer(Value)))); end;
function TPlayersView.Find(const Value:AnsiString):TPlayerView;
begin Result:=TPlayerView(GraphCall('players.find',Self,Integer(Pointer(Value)))); end;
function TWallListView.Item(Index:Integer):TXCastleWall;
begin Result:=TXCastleWall(GraphCall('walls.item',Self,Index)); end;
function TWallListView.Add(Item:TXCastleWall):Integer;
begin Result:=GraphCall('walls.add',Self,Integer(Item)); end;
procedure TXWallConstructor.PrepareVariations;
begin GraphCall('variations.prepare',Self); end;
function TXWallConstructor.Player(Index:Integer):TPlayerView;
begin Result:=TPlayerView(GraphCall('context.player',Self,Index)); end;
function ReadGraphCount(Stream:TStream):Integer;
begin Stream.Read(Result,4); end;
procedure WriteGraphCount(Stream:TStream;Value:Integer);
begin Stream.Write(Value,4); end;
procedure ReadGraphInt(Stream:TStream;var Value:Integer);
begin Stream.Read(Value,4); end;
function TXWallConstructor.PresetCastle:TXCastleItem;
begin Result:=nil; if CurrentCastle<>nil then Result:=Presets.Find(CurrentCastle.Name); end;
procedure TXWallConstructor.BeforeSave;
var PlayerName:AnsiString; I,J:Integer; PlayerItem:TPlayerView;
begin
 I:=0;
 while I<Castles.Count do begin
  PlayerName:=Castles.Item(I).PlayerName;
  PlayerItem:=Project.Players.Find(PlayerName);
  if (PlayerItem=nil)or(PlayerItem.Race.Name<>Castles.Item(I).RaceName)then begin Castles.Delete(I);Dec(I);end;
  Inc(I);
 end;
 for I:=0 to Castles.Count-1 do
  for J:=Castles.Item(I).MainWallBlocks.Count-1 downto 0 do
   if Player(I).FindObject(Castles.Item(I).MainWallBlocks.MainItem(J).GameObjectCustomName)=nil then Castles.Item(I).MainWallBlocks.MainItem(J).Destroy;
end;
procedure TXWallConstructor.RestoreReferences;
var PlayerName:AnsiString; I,J:Integer; Blocks:TXMainWallBlockCollection;
begin
 BeforeSave;
 PrepareVariations;
 for I:=0 to Castles.Count-1 do begin
  Blocks:=Castles.Item(I).MainWallBlocks;
  CurrentCastle:=Castles.Item(I);
  PlayerName:=Castles.Item(I).PlayerName;
  for J:=0 to Blocks.Count-1 do begin
   if PresetCastle.FindBlock(Blocks.MainItem(J).Name)<>nil then
    Blocks.MainItem(J).CurrentVariation:=PresetCastle.FindBlock(Blocks.MainItem(J).Name).BlockVariations.Find(Blocks.MainItem(J).VariationName);
   Blocks.MainItem(J).PreviousBlock:=Blocks.FindGameObject(Blocks.MainItem(J).PreviousCustomName);
   Blocks.MainItem(J).NextBlock:=Blocks.FindGameObject(Blocks.MainItem(J).NextCustomName);
  end;
 end;
end;
procedure TXWallConstructor.BeforeLoad;
begin CurrentCastle:=nil; Castles.Clear; Walls.Clean; end;
function TXWallConstructor.FindBlock(Value:AnsiString):TXMainWallBlockItem;
var I,J:Integer; CastleItem:TXCastleItem;
begin
 for I:=0 to Castles.Count-1 do begin
  CastleItem:=Castles.Item(I);
  for J:=0 to CastleItem.MainWallBlocks.Count-1 do
   begin Result:=CastleItem.MainWallBlocks.MainItem(J);if SameText(Result.GameObjectCustomName,Value)then Exit;end;
 end;
 Result:=nil;
end;
procedure TXWallConstructor.WriteToStream(Stream:TStream);
var Version,I:Integer; Wall:TXCastleWall; Point:TWallVector;
begin
 BeforeSave;
 CurrentCastle:=Castles.Item(Castles.Count-1);
 if Stream<>nil then begin
  if Project<>nil then Players:=Project.Players;
  Castles.WriteToStream(Stream);
  if CurrentCastle<>nil then WriteNativeString(Stream,CurrentCastle.Name)else WriteNativeString(Stream,'');
  if CurrentBlock<>nil then WriteNativeString(Stream,CurrentBlock.Name)else WriteNativeString(Stream,'');
  if Previous<>nil then WriteNativeString(Stream,Previous.Name)else WriteNativeString(Stream,'');
  if Extra4C<>nil then WriteNativeString(Stream,Extra4C.Name)else WriteNativeString(Stream,'');
  if Next<>nil then WriteNativeString(Stream,Next.Name)else WriteNativeString(Stream,'');
  Stream.Write(Flag54,1);Stream.Write(Value58,4);
  if Extra44<>nil then WriteNativeString(Stream,Extra44.Name)else WriteNativeString(Stream,'');
  if Extra48<>nil then WriteNativeString(Stream,Extra48.Name)else WriteNativeString(Stream,'');
  if Extra4C<>nil then WriteNativeString(Stream,Extra4C.Name)else WriteNativeString(Stream,'');
  if Extra50<>nil then WriteNativeString(Stream,Extra50.Name)else WriteNativeString(Stream,'');
  Stream.Write(Vector5C,12);Stream.Write(Flag69,1);Stream.Write(Flag6A,1);Stream.Write(Value6C,4);
  Stream.Write(Flag70,1);Stream.Write(Value74,4);Stream.Write(Flag78,1);
  WriteNativeString(Stream,'EXT.0');Version:=1;Stream.Write(Version,4);
  WriteGraphCount(Stream,Walls.Count);
  for I:=0 to Walls.Count-1 do begin
   Wall:=Walls.Item(I);WriteNativeString(Stream,Wall.BaseBlock.GameObjectCustomName);
   Point:=Wall.StartPoint;Stream.Write(Point,12);Point:=Wall.EndPoint;Stream.Write(Point,12);
  end;
 end;
end;
procedure TXWallConstructor.ReadFromStream(Stream:TStream);
var Value:AnsiString; Version,I:Integer; Wall:TXCastleWall; Point:TWallVector;
begin
 BeforeLoad;
 if Stream<>nil then begin
  if Project<>nil then Players:=Project.Players;
  if Presets=nil then Presets:=TXCastleCollection.Create else Presets.Clear;
  Presets.LoadPresetsFile(Project.Scene.PresetFile);
  Presets.LoadVariationsFile(Project.Scene.VariationFile);
  Castles.ReadFromStream(Stream);
  Value:=ReadNativeString(Stream);CurrentCastle:=Castles.Find(Value);
  Value:=ReadNativeString(Stream);if CurrentCastle<>nil then CurrentBlock:=CurrentCastle.FindBlock(Value)else CurrentBlock:=nil;
  Value:=ReadNativeString(Stream);if PresetCastle<>nil then Previous:=PresetCastle.FindBlock(Value)else Previous:=nil;
  Value:=ReadNativeString(Stream);if PresetCastle<>nil then Extra4C:=PresetCastle.FindBlock(Value)else Extra4C:=nil;
  Value:=ReadNativeString(Stream);if PresetCastle<>nil then Next:=PresetCastle.FindBlock(Value)else Next:=nil;
  Stream.Read(Flag54,1);Stream.Read(Value58,4);
  Value:=ReadNativeString(Stream);Extra44:=TXMainWallBlockItem(Presets.Find(Value));
  Value:=ReadNativeString(Stream);if PresetCastle<>nil then Extra48:=PresetCastle.FindBlock(Value)else Extra48:=nil;
  Value:=ReadNativeString(Stream);if PresetCastle<>nil then Extra4C:=PresetCastle.FindBlock(Value)else Extra4C:=nil;
  Value:=ReadNativeString(Stream);if PresetCastle<>nil then Extra50:=PresetCastle.FindBlock(Value)else Extra50:=nil;
  Stream.Read(Vector5C,12);Stream.Read(Flag69,1);Stream.Read(Flag6A,1);Stream.Read(Value6C,4);
  Stream.Read(Flag70,1);Stream.Read(Value74,4);Stream.Read(Flag78,1);
  if FindNativeSection(Stream,'EXT.0',True)then begin
   Stream.Read(Version,4);
   if Version>=1 then for I:=0 to ReadGraphCount(Stream)-1 do begin
    Wall:=TXCastleWall.Create;
    Wall.BaseBlock:=FindBlock(ReadNativeString(Stream));
    Stream.Read(Point,12);Wall.StartPoint:=Point;Stream.Read(Point,12);Wall.EndPoint:=Point;
    if Wall.BaseBlock=nil then Wall.Free else begin Walls.Add(Wall);Wall.Rebuild(Self);end;
   end;
  end;
 end;
 RestoreReferences;
end;

program GraphChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,C3CastleGraph;
type
 TFixtureWalls=class(TWallListView)
 public
  destructor Destroy; override;
  procedure V00; override;
  procedure V04; override;
  procedure V08; override;
  procedure V0C; override;
  procedure V10; override;
  procedure V14; override;
  procedure V18; override;
  procedure V1C; override;
  procedure V20; override;
  procedure V24; override;
  procedure V28; override;
  procedure V2C; override;
  procedure V30; override;
  procedure V34; override;
  procedure V38; override;
  procedure V3C; override;
  procedure V40; override;
  procedure V44; override;
  procedure V48; override;
  procedure Clean; override;
 end;
var Checks,Rebuilds:Integer; Root:TXWallConstructor; Player:TPlayerView;
procedure TFixtureWalls.V00; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V04; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V08; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V0C; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V10; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V14; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V18; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V1C; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V20; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V24; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V28; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V2C; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V30; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V34; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V38; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V3C; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V40; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V44; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.V48; begin raise Exception.Create('unused virtual boundary');end;
procedure TFixtureWalls.Clean;var I:Integer;begin for I:=0 to Count-1 do TObject(TList(Data)[I]).Free;TList(Data).Clear;Count:=0;end;
destructor TFixtureWalls.Destroy;begin Clean;TList(Data).Free;inherited Destroy;end;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('check '+IntToStr(Checks));end;
function Hook(const Name:AnsiString;Instance:TObject;A:Integer):Integer;
var C:TXCastleItem; B:TXMainWallBlockItem;
begin
 Result:=0;
 if Name='players.find'then begin if AnsiString(Pointer(A))='player'then Result:=Integer(Player);end
 else if Name='context.player'then Result:=Integer(Player)
 else if Name='player.object'then begin if AnsiString(Pointer(A))<>'missing'then Result:=1;end
 else if Name='walls.item'then Result:=Integer(TList(TWallListView(Instance).Data)[A])
 else if Name='walls.add'then begin Result:=TList(TWallListView(Instance).Data).Add(Pointer(A));TWallListView(Instance).Count:=TList(TWallListView(Instance).Data).Count;end
 else if Name='wall.rebuild'then Inc(Rebuilds)
 else if Name='variations.prepare'then begin
  if Root.Presets.Count=0 then begin C:=Root.Presets.AddCastle;C.Name:='castle';B:=C.MainWallBlocks.AddMain;B.Name:='block';TXBlockVariationItem(B.BlockVariations.Add).Name:='style';end;
 end else raise Exception.Create('unexpected native boundary '+Name);
end;
procedure Run;
var C,D:TXCastleCollection; B,E:TXMainWallBlockItem; X:TXWallBlockItem;
 V:TXBlockVariationCollection; S,T:TMemoryStream; I:Integer; W:TXCastleWall;
begin
 Check(ParseBlockType('BTWALL')=btWall);Check(ParseBlockType('btTower')=btTower);Check(ParseBlockType('btGates')=btGates);
 V:=TXBlockVariationCollection.Create;
 try
  Check(V.Item(-1)=nil);Check(V.Item(0)=nil);
  TXBlockVariationItem(V.Add).Name:='same';TXBlockVariationItem(V.Add).Name:='same';
  Check(V.Find('same')=V.Item(1));Check(V.Find('Same')=nil);
 finally V.Free;end;
 C:=TXCastleCollection.Create;D:=TXCastleCollection.Create;S:=TMemoryStream.Create;T:=TMemoryStream.Create;
 try
  Check(C.Item(-1)=nil);Check(C.Item(0)=nil);Check(C.Find('absent')=nil);
  C.AddCastle;Check(C.Item(0).Name='Castle0');
  C.Item(0).Name:='castle';C.Item(0).RaceName:='race';C.Item(0).PlayerName:='player';C.Item(0).CastleIndex:=17;
  B:=C.Item(0).MainWallBlocks.AddMain;B.Name:='block';B.GameObjectCustomName:='One';B.VariationName:='style';B.Size:=3.5;B.BlockType:=btTower;
  E:=C.Item(0).MainWallBlocks.AddMain;E.Name:='second';E.GameObjectCustomName:='Two';E.Size:=2.5;
  Check(C.InstanceSize=24);Check(C.Item(0).InstanceSize=32);Check(B.InstanceSize=108);
  Check(Integer(@B.Children)-Integer(B)=$14);Check(Integer(@B.Castle)-Integer(B)=$3c);
  Check(Integer(@B.PreviousBlock)-Integer(B)=$40);Check(Integer(@B.BlockVariations)-Integer(B)=$48);
  B.NextBlock:=E;B.PreviousBlock:=E;E.NextBlock:=B;E.PreviousBlock:=B;
  X:=TXWallBlockItem(B.Children.Add);X.Name:='nested';TXWallBlockItem(X.Children.Add).Name:='leaf';
  Check(B.Child(-1)=nil);Check(B.Child(1)=nil);Check(B.FindChild('nested')=X);
  Check(B.Children.FindRecursive('leaf')=X.Child(0));Check(B.Children.FindRecursive('absent')=nil);
  Check(C.Item(0).Block(-1)=nil);Check(C.Item(0).Block(2)=nil);Check(C.Item(0).LastBlock=E);
  Check(C.FindBlock('block')=B);Check(C.FindGameObject('Two')=E);Check(C.FindBlock('Block')=nil);
  C.WriteToStream(S);Check(S.Size>100);S.Position:=0;D.ReadFromStream(S);Check(S.Position=S.Size);
  Check(D.Count=1);Check(D.Item(0).CastleIndex=17);Check(D.Item(0).PlayerName='player');
  Check(D.Item(0).Block(0).Castle=D.Item(0));Check(D.Item(0).Block(1).Castle=D.Item(0));
  Check(D.Item(0).Block(0).PreviousCustomName='Two');Check(D.Item(0).Block(0).NextCustomName='Two');
  Check(D.Item(0).Block(0).Children.Count=1);Check(D.Item(0).Block(0).Child(0).Child(0).Name='leaf');
  // Read does not restore references. Resolve the fixture graph before comparing its serialized form.
  D.Item(0).Block(0).PreviousBlock:=D.Item(0).Block(1);D.Item(0).Block(0).NextBlock:=D.Item(0).Block(1);
  D.Item(0).Block(1).PreviousBlock:=D.Item(0).Block(0);D.Item(0).Block(1).NextBlock:=D.Item(0).Block(0);
  D.WriteToStream(T);Check(T.Size=S.Size);Check(CompareMem(T.Memory,S.Memory,S.Size));
  D.Item(0).Block(0).ClearChildren;Check(D.Item(0).Block(0).Children.Count=0);
  Root:=TXWallConstructor.Create;Player:=TPlayerView.Create;
  Root.Project:=TGraphProjectView.Create;Root.Project.Players:=TPlayersView.Create;Root.Project.Scene:=TSceneNamesView.Create;
  Player.Race:=TRaceView.Create;Player.Race.Name:='race';Root.Castles:=C;Root.Presets:=TXCastleCollection.Create;Root.Walls:=TFixtureWalls.Create;Root.Walls.Data:=TList.Create;
  Check(Root.InstanceSize=128);Check(Integer(@Root.Castles)-Integer(Root)=$30);
  Check(Integer(@Root.Walls)-Integer(Root)=$7c);Check(Integer(@Player.Race)-Integer(Player)=8);
  GraphFixtureHook:=Hook;
  try
   Check(Root.FindBlock('oNe')=B);Check(Root.FindBlock('absent')=nil);
   Root.BeforeSave;Check(C.Count=1);Check(C.Item(0).MainWallBlocks.Count=2);
   W:=TXCastleWall.Create;W.BaseBlock:=B;W.StartPoint.X:=1.25;W.EndPoint.Z:=-7.5;Root.Walls.Add(W);
   S.Clear;Root.WriteToStream(S);Check(Root.CurrentCastle=C.Item(0));
   S.Position:=0;Root.ReadFromStream(S);Check(S.Position=S.Size);
   B:=C.Item(0).Block(0);E:=C.Item(0).Block(1);
   Check(B.NextBlock=E);Check(E.NextBlock=B);Check(B.PreviousBlock=E);Check(E.PreviousBlock=B);
   Check(B.Castle=C.Item(0));Check(Root.CurrentCastle=C.Item(0));
   Check(B.CurrentVariation<>nil);Check(B.CurrentVariation.Name='style');Check(E.CurrentVariation=nil);
   Check(Root.Walls.Count=1);Check(Rebuilds=1);W:=Root.Walls.Item(0);Check(W.BaseBlock=B);Check(W.StartPoint.X=1.25);Check(W.EndPoint.Z=-7.5);
   B.PreviousCustomName:='absent';B.NextCustomName:='';Root.RestoreReferences;Check(B.PreviousBlock=nil);Check(B.NextBlock=nil);
   E.GameObjectCustomName:='missing';Root.BeforeSave;Check(C.Item(0).MainWallBlocks.Count=1);
   C.Item(0).RaceName:='other';Root.BeforeSave;Check(C.Count=0);
   C.AddCastle.PlayerName:='absent';Root.BeforeSave;Check(C.Count=0);
   Root.BeforeLoad;Check(Root.CurrentCastle=nil);Check(C.Count=0);
  finally
   GraphFixtureHook:=nil;Root.Walls.Free;Root.Presets.Free;Root.Project.Scene.Free;Root.Project.Players.Free;Root.Project.Free;Root.Free;Player.Race.Free;Player.Free;
  end;
  W:=TXCastleWall.Create;
  try
   Check(W.StepX=0.25);Check(W.StepY=0.25);Check(W.Count=0);Check(W.RowCount=0);Check(W.Cell(0,0)=nil);
   SetLength(W.Cells,2);SetLength(W.Cells[0],1);SetLength(W.Cells[1],3);W.Cells[1][2]:=TXCastleWallCell.Create;
   Check(W.Count=2);Check(W.RowCount=1);Check(W.Cell(1,2)=W.Cells[1][2]);Check(W.Cell(-1,0)=nil);Check(W.Cell(0,-1)=nil);Check(W.Cell(2,0)=nil);Check(W.Cell(0,1)=nil);W.Cells[1][2].Free;
  finally W.Free;end;
 finally T.Free;S.Free;D.Free;C.Free;end;
end;
begin
 try Run;Writeln('checks ',Checks);except on E:Exception do begin Writeln(E.Message);Halt(1);end;end;
end.

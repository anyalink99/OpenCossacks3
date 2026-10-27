program PresetChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3MapNative in '..\pascal-map-io\C3MapNative.pas',
 C3CastleGraph in '..\pascal-castle-graph\C3CastleGraph.pas',
 C3CastleImport in '..\pascal-castle-import\C3CastleImport.pas',C3CastlePresets;
type PText=^AnsiString;
 TCountedStream=class(TMemoryStream)destructor Destroy;override;end;
var Checks,Created,Destroyed,Loads,FreedStreams:Integer;LastParser:TOSWParserEx;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('check '+IntToStr(Checks));end;
destructor TCountedStream.Destroy;begin Inc(FreedStreams);inherited Destroy;end;
function AddNode(Parent:TOSWParserStruct;const Name:AnsiString;const Value:AnsiString=#0):TOSWParserStruct;
begin Result:=TOSWParserStruct.Create(Parent);Result.Name:=Name;Result.Value:=Value;end;
function Root(P:TOSWParserEx;const Name:AnsiString):TOSWParserStruct;
begin Result:=AddNode(nil,Name);Result.Parser:=P;P.Nodes.Add(Result);end;
procedure Populate(P:TOSWParserEx;Code:Byte);
var R,Group,M,Items,N:TOSWParserStruct;
begin
 if Code=0 then Exit;
 if Code=2 then begin R:=Root(P,'entry');AddNode(R,'name','plain');Exit;end;
 R:=Root(P,'entry');AddNode(R,'name','fort');AddNode(R,'RaceName','race');
 Group:=AddNode(R,'MainWallBlocks');M:=AddNode(Group,'entry');
 AddNode(M,'name','wall');AddNode(M,'basename','wall_base');AddNode(M,'BlockType','btWall');
 if Code=5 then AddNode(M,'Size','invalid')else AddNode(M,'Size','2.5');
 if Code=4 then AddNode(M,'Independent','invalid')else AddNode(M,'Independent','true');
 Items:=AddNode(M,'WallBlocks');
 N:=AddNode(Items,'entry');AddNode(N,'name','a');AddNode(N,'basename','a_base');
 AddNode(N,'OffsetX','1.25');AddNode(N,'OffsetY','-2');AddNode(N,'OffsetZ','3');
 N:=AddNode(Items,'entry');AddNode(N,'Parent','a');AddNode(N,'name','b');AddNode(N,'basename','b_base');
 AddNode(N,'OffsetX','4');AddNode(N,'OffsetY','5');AddNode(N,'OffsetZ','6');
 N:=AddNode(Items,'entry');AddNode(N,'Parent','a.b');AddNode(N,'name','c');AddNode(N,'basename','c_base');
 AddNode(N,'OffsetX','-1');AddNode(N,'OffsetY','-2');AddNode(N,'OffsetZ','-3');
 N:=AddNode(Items,'entry');AddNode(N,'Parent','');AddNode(N,'name','direct');AddNode(N,'basename','direct_base');
 M:=AddNode(Group,'entry');AddNode(M,'name','tower');AddNode(M,'basename','tower_base');
 AddNode(M,'BlockType','btTower');AddNode(M,'Independent','false');
 // A nameless entry retains the preceding current main block, as in native code.
 M:=AddNode(Group,'entry');AddNode(M,'Size','4.5');
 R:=Root(P,'entry');AddNode(R,'name','beta');
 P.Nodes.Add(nil);
end;
function Hook(const Operation:AnsiString;Instance:TObject;A,B,C:Integer):Integer;
var Code:Byte;N:TOSWParserStruct;
begin
 Result:=0;
 if Operation='parser.create'then begin Inc(Created);LastParser:=TOSWParserEx(Instance);end
 else if Operation='parser.destroy'then begin Inc(Destroyed);LastParser:=nil;end
 else if Operation='parser.load'then begin Inc(Loads);TStream(A).ReadBuffer(Code,1);Populate(TOSWParserEx(Instance),Code);if Code<>3 then Result:=1;end
 else if Operation='presets.add_castle'then Result:=Integer(C3CastleGraph.TXCastleCollection(Instance).AddCastle)
 else if Operation='presets.castle'then Result:=Integer(C3CastleGraph.TXCastleCollection(Instance).Item(A))
 else if Operation='presets.add_main'then Result:=Integer(C3CastleGraph.TXMainWallBlockCollection(Instance).AddMain)
 else if Operation='presets.main'then Result:=Integer(C3CastleGraph.TXMainWallBlockCollection(Instance).MainItem(A))
 else if Operation='presets.add_block'then Result:=Integer(C3CastleGraph.TXWallBlockCollection(Instance).Add)
 else if Operation='presets.block'then Result:=Integer(C3CastleGraph.TXWallBlockCollection(Instance).Item(A))
 else if Operation='presets.child'then Result:=Integer(C3CastleGraph.TXWallBlockItem(Instance).FindChild(AnsiString(Pointer(A))))
 else if Operation='presets.type'then Result:=Integer(C3CastleGraph.ParseBlockType(AnsiString(Pointer(A))))
 else if Operation='node.convert'then begin
  if TConvertorClass(C)<>TOSWDC_String then raise Exception.Create('wrong converter');N:=TOSWParserStruct(Instance).Find(AnsiString(Pointer(B)));
  if N<>nil then begin PText(A)^:=N.Value;Result:=1;end;
 end else raise Exception.Create('unexpected boundary '+Operation);
end;
procedure Import(C:TXCastleCollection;Code:Byte);
var S:TCountedStream;Before:Integer;
begin
 S:=TCountedStream.Create;Before:=FreedStreams;
 try S.WriteBuffer(Code,1);S.Position:=0;C3CastlePresets.TCastleCollectionMethods(C).ReadCastlePresets(S);
  Check(S.Position=1);Check(FreedStreams=Before);
 finally S.Free;end;
end;
procedure Run;
var C:TXCastleCollection;M,T:TXMainWallBlockItem;A,B,D:TXWallBlockItem;Before:Integer;Raised:Boolean;
begin
 DecimalSeparator:='.';ImportHook:=Hook;PresetHook:=Hook;C:=TXCastleCollection.Create;
 try
  Import(C,0);Check(C.Count=0);Check(Created=Destroyed);
  Import(C,1);Check(C.Count=3);Check(C.Item(0).Name='fort');Check(C.Item(0).RaceName='race');
  Check(C.Item(0).PlayerName='');Check(C.Item(0).CastleIndex=0);Check(C.Item(0).MainWallBlocks.Count=2);
  Check(C.Item(1).Name='beta');Check(C.Item(1).RaceName='');Check(C.Item(1).CastleIndex=1);Check(C.Item(1).MainWallBlocks.Count=0);
  Check(C.Item(2).Name='Castle2');Check(C.Item(2).CastleIndex=2);Check(C.Item(2).MainWallBlocks.Count=0);
  M:=C.Item(0).MainWallBlocks.MainItem(0);T:=C.Item(0).MainWallBlocks.MainItem(1);
  Check(TPresetBlock.InstanceSize=36);Check(TPresetMainBlock.InstanceSize=108);Check(TPresetCastle.InstanceSize=32);Check(TCastleCollectionMethods.InstanceSize=24);
  Check(SizeOf(TPresetBlockType)=1);Check(Integer(@TPresetBlock(M).Children)-Integer(M)=$14);
  Check(Integer(@TPresetMainBlock(M).BlockType)-Integer(M)=$30);Check(Integer(@TPresetMainBlock(M).Size)-Integer(M)=$34);
  Check(Integer(@TPresetMainBlock(M).Independent)-Integer(M)=$38);Check(Integer(@TPresetMainBlock(M).Castle)-Integer(M)=$3C);
  Check(Integer(@TPresetCastle(C.Item(0)).MainWallBlocks)-Integer(C.Item(0))=$1C);
  Check(M.Name='wall');Check(M.BaseName='wall_base');Check(M.BlockType=btWall);Check(M.Size=2.5);Check(M.Independent);Check(M.Castle=C.Item(0));
  Check(T.Name='tower');Check(T.BaseName='tower_base');Check(T.BlockType=btTower);Check(T.Size=4.5);Check(not T.Independent);Check(T.Castle=C.Item(0));
  Check(M.Children.Count=5);A:=M.Children.Item(0);Check(A.Name='a');Check(A.BaseName='a_base');Check(A.OffsetX=1.25);Check(A.OffsetY=-2);Check(A.OffsetZ=3);
  Check(M.Children.Item(1).Name='');Check(M.Children.Item(2).Name='');Check(M.Children.Item(3).Name='');
  D:=M.Children.Item(4);Check(D.Name='direct');Check(D.BaseName='direct_base');Check(D.OffsetX=0);Check(D.OffsetY=0);Check(D.OffsetZ=0);
  Check(A.Children.Count=1);B:=A.Children.Item(0);Check(B.Name='b');Check(B.BaseName='b_base');Check(B.OffsetX=4);Check(B.OffsetY=5);Check(B.OffsetZ=6);
  Check(B.Children.Count=1);D:=B.Children.Item(0);Check(D.Name='c');Check(D.BaseName='c_base');Check(D.OffsetX=-1);Check(D.OffsetY=-2);Check(D.OffsetZ=-3);Check(D.Children.Count=0);
  Import(C,2);Check(C.Count=4);Check(C.Item(0).Name='fort');Check(C.Item(3).Name='plain');Check(C.Item(3).CastleIndex=3);Check(C.Item(3).MainWallBlocks.Count=0);Check(Created=Destroyed);
 finally C.Free;end;
 C:=TXCastleCollection.Create;
 try Import(C,3);Check(C.Count=3);Check(C.Item(0).Name='fort');Check(Created=Destroyed);finally C.Free;end;
 C:=TXCastleCollection.Create;
 try Import(C,5);Check(C.Item(0).MainWallBlocks.MainItem(0).Size=0);Check(Created=Destroyed);finally C.Free;end;
 C:=TXCastleCollection.Create;Before:=Destroyed;Raised:=False;
 try
  try Import(C,4);except on E:EConvertError do Raised:=True;end;
  Check(Raised);Check(Destroyed=Before);Check(LastParser<>nil);Check(C.Count=1);Check(C.Item(0).MainWallBlocks.Count=1);Check(C.Item(0).MainWallBlocks.MainItem(0).Name='wall');
 finally LastParser.Free;C.Free;end;
 Check(Created=Destroyed);Check(LastParser=nil);Check(Loads=6);Check(FreedStreams=6);
end;
begin Run;Writeln('owned preset checks ',Checks);end.

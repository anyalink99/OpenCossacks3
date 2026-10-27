program ImportChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3MapNative in '..\pascal-map-io\C3MapNative.pas',
 C3CastleGraph in '..\pascal-castle-graph\C3CastleGraph.pas',C3CastleImport;
type
 TCountedStream=class(TMemoryStream)
  destructor Destroy;override;
 end;
 PText=^AnsiString;
 PFlag=^Boolean;
 PInt=^Integer;
 PSmallWord=^Word;
 PFloat=^Single;
 PSmallByte=^Byte;
var Checks,Created,Destroyed,Loads,StreamDestroyed:Integer;RaiseLoad:Boolean;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('check '+IntToStr(Checks));end;
destructor TCountedStream.Destroy;begin Inc(StreamDestroyed);inherited Destroy;end;
function AddNode(Parent:TOSWParserStruct;const Name:AnsiString;const Value:AnsiString=#0):TOSWParserStruct;
begin Result:=TOSWParserStruct.Create(Parent);Result.Name:=Name;Result.Value:=Value;end;
function RootNode(P:TOSWParserEx;const Name:AnsiString):TOSWParserStruct;
begin Result:=AddNode(nil,Name);Result.Parser:=P;P.Nodes.Add(Result);end;
procedure Preset(P:TOSWParserEx);
var Root,Group,Block,Children,Child:TOSWParserStruct;
begin
 Root:=RootNode(P,'entry');AddNode(Root,'name','fort');AddNode(Root,'RaceName','race');
 Group:=AddNode(Root,'MainWallBlocks');Block:=AddNode(Group,'entry');
 AddNode(Block,'name','main');AddNode(Block,'basename','base');AddNode(Block,'BlockType','btTower');AddNode(Block,'Size','2.5');AddNode(Block,'Independent','true');
 Children:=AddNode(Block,'WallBlocks');Child:=AddNode(Children,'entry');
 AddNode(Child,'name','child');AddNode(Child,'basename','child_base');AddNode(Child,'OffsetX','1.25');AddNode(Child,'OffsetY','-2');AddNode(Child,'OffsetZ','3');
 Child:=AddNode(Children,'entry');AddNode(Child,'Parent','child');AddNode(Child,'name','leaf');AddNode(Child,'basename','leaf_base');
end;
procedure Variations(P:TOSWParserEx);
var Root,Group,Block,List,V:TOSWParserStruct;
begin
 Root:=RootNode(P,'entry');AddNode(Root,'CastleName','fort');Group:=AddNode(Root,'MainWallBlocks');Block:=AddNode(Group,'entry');AddNode(Block,'name','main');
 List:=AddNode(Block,'BlockVariations');V:=AddNode(List,'entry');AddNode(V,'NaMe','summer');AddNode(V,'entry1','main');AddNode(V,'entry2','leaf');AddNode(V,'entry3','missing');
 V:=AddNode(List,'entry');AddNode(V,'name','autumn');AddNode(V,'entry1','child');
end;
function Hook(const Operation:AnsiString;Instance:TObject;A,B,C:Integer):Integer;
var P:TOSWParserEx;Node:TOSWParserStruct;Code:Byte;Kind:TConvertorClass;
begin
 Result:=0;
 if Operation='parser.create'then Inc(Created)
 else if Operation='parser.destroy'then Inc(Destroyed)
 else if Operation='parser.load'then begin
  Inc(Loads);if RaiseLoad then raise EReadError.Create('owned load error');
  P:=TOSWParserEx(Instance);TStream(A).ReadBuffer(Code,1);
  if Code=1 then Preset(P)else if Code=2 then Variations(P)else if Code=4 then begin RootNode(P,'partial');Result:=0;Exit;end;
  Result:=1;
 end else if Operation='castles.find'then Result:=Integer(C3CastleGraph.TXCastleCollection(Instance).Find(AnsiString(Pointer(A))))
 else if Operation='castle.find'then Result:=Integer(C3CastleGraph.TXCastleItem(Instance).FindBlock(AnsiString(Pointer(A))))
 else if Operation='blocks.find'then Result:=Integer(C3CastleGraph.TXWallBlockCollection(Instance).FindRecursive(AnsiString(Pointer(A))))
 else if Operation='node.convert'then begin
  Node:=TOSWParserStruct(Instance).Find(AnsiString(Pointer(B)));if Node=nil then Exit;
  Kind:=TConvertorClass(C);
  try
   if Kind=TOSWDC_String then PText(A)^:=Node.Value
   else if Kind=TOSWDC_Integer then PInt(A)^:=StrToInt(Node.Value)
   else if Kind=TOSWDC_Word then PSmallWord(A)^:=StrToInt(Node.Value)
   else if Kind=TOSWDC_Single then PFloat(A)^:=StrToFloat(Node.Value)
   else if Kind=TOSWDC_Boolean then PFlag(A)^:=StrToBool(Node.Value)
   else if Kind=TOSWDC_Byte then PSmallByte(A)^:=StrToInt(Node.Value)
   else raise Exception.Create('unknown converter');
   Result:=1;
  except on E:EConvertError do Result:=0;end;
 end else raise Exception.Create('unexpected boundary '+Operation);
end;
procedure Run;
var P:TOSWParserEx;Root,Child,Leaf,N:TOSWParserStruct;Text:AnsiString;I,Before:Integer;W:Word;B:Byte;F:Single;Flag:Boolean;
    Castles:TXCastleCollection;Main:TXMainWallBlockItem;S:TMemoryStream;Code:Byte;
begin
 ImportHook:=Hook;DecimalSeparator:='.';
 P:=TOSWParserEx.Create;
 try
  Check(P.InstanceSize=16);Check(P.Count=0);Check(P.Item(-1)=nil);Check(P.Item(0)=nil);
  Root:=RootNode(P,'root');Check(Root.InstanceSize=28);Check(Root.Children.InstanceSize=28);
  Check(Integer(@Root.Children)-Integer(Root)=12);Check(Integer(@Root.FValue)-Integer(Root)=16);Check(Integer(@Root.FName)-Integer(Root)=20);
  Check(Root.Value=#0);Check(Root.Parent=nil);Check(Root.Parser=P);Check(not Root.Children.OwnsObjects);
  Child:=AddNode(Root,'child');Leaf:=AddNode(Child,'leaf','hello');
  Check(Child.Parent=Root);Check(Child.Parser=P);Check(Root.Count=1);Check(Root.Item(0)=Child);
  Check(Root.Find('CHILD')=Child);Check(Root.Find(' child.leaf ')=Leaf);Check(Root.Find('child.absent')=nil);Check(Root.Find('absent')=nil);
  N:=AddNode(Root,'CHILD');Check(Root.Find('child')=Child);
  Root.Detach(N);Check(N.Parent=nil);Check(N.Parser=P);Check(Root.Count=1);N.Free;
  Root.Attach(nil);Root.Detach(nil);Check(Root.Count=1);
  Check(Root.GetValue(Text,'child.leaf'));Check(Text='hello');
  Text:='unchanged';Check(not Root.GetValue(Text,'absent'));Check(Text='unchanged');
  AddNode(Root,'integer','-123');Check(Root.GetInteger(I,'integer'));Check(I=-123);
  AddNode(Root,'word','65000');Check(Root.GetWord(W,'word'));Check(W=65000);
  AddNode(Root,'byte','201');Check(Root.GetByte(B,'byte'));Check(B=201);
  AddNode(Root,'single','1.25');Check(Root.GetSingle(F,'single'));Check(F=1.25);
  AddNode(Root,'boolean','true');Check(Root.GetBoolean(Flag,'boolean'));Check(Flag);
  AddNode(Root,'invalid','oops');I:=17;Check(not Root.GetInteger(I,'invalid'));Check(I=17);
  Root.Clear;Check(Root.Count=0);Check(Root.Value=#0);Check(Root.Name='root');Check(P.Item(0)=Root);
  P.Clear;Check(P.Count=0);
  FixtureExists:=False;Before:=Loads;Check(not P.LoadFile('owned.fixture'));Check(Loads=Before);
  FixtureExists:=True;FixtureOpenStream:=nil;Check(not P.LoadFile('owned.fixture'));Check(Loads=Before);
  S:=TCountedStream.Create;Code:=4;S.WriteBuffer(Code,1);S.Position:=0;FixtureOpenStream:=S;Before:=StreamDestroyed;
  Check(not P.LoadFile('owned.fixture'));Check(StreamDestroyed=Before+1);Check(P.Count=1);Check(FixtureMode=$40);
  S:=TCountedStream.Create;Code:=3;S.WriteBuffer(Code,1);S.Position:=0;FixtureOpenStream:=S;Before:=StreamDestroyed;
  Check(P.LoadFile('owned.fixture'));Check(P.Count=0);Check(StreamDestroyed=Before+1);
  S:=TCountedStream.Create;FixtureOpenStream:=S;RaiseLoad:=True;Before:=StreamDestroyed;
  try P.LoadFile('owned.fixture');Check(False);except on E:EReadError do Check(True);end;
  Check(StreamDestroyed=Before+1);RaiseLoad:=False;FixtureOpenStream:=nil;
 finally P.Free;FixtureExists:=False;end;
 Castles:=TXCastleCollection.Create;S:=TMemoryStream.Create;
 try
  Castles.AddCastle;Castles.Item(0).Name:='fort';Castles.Item(0).RaceName:='race';
  Main:=Castles.Item(0).MainWallBlocks.AddMain;Main.Name:='main';
  TXWallBlockItem(Main.Children.Add).Name:='child';
  TXWallBlockItem(Main.Child(0).Children.Add).Name:='leaf';
  S.Clear;Code:=2;S.WriteBuffer(Code,1);S.Position:=0;TCastleCollectionMethods(Castles).ReadBlockVariations(S);
  Check(Main.BlockVariations.Count=2);Check(Main.VariationName='summer');Check(Main.CurrentVariation=Main.BlockVariations.Item(0));
  Check(Main.CurrentVariation.IncludedWallBlocks.Count=3);Check(Main.CurrentVariation.IncludedWallBlocks[0]=Main);Check(Main.CurrentVariation.IncludedWallBlocks[1]=Main.Child(0).Child(0));Check(Main.CurrentVariation.IncludedWallBlocks[2]=nil);
  Check(Main.BlockVariations.Item(1).Name='autumn');Check(Main.BlockVariations.Item(1).IncludedWallBlocks[0]=Main.Child(0));
 finally S.Free;Castles.Free;end;
 Check(Created=Destroyed);ImportHook:=nil;
end;
begin try Run;Writeln('checks ',Checks);except on E:Exception do begin Writeln(E.ClassName+': '+E.Message);Halt(1);end;end;end.

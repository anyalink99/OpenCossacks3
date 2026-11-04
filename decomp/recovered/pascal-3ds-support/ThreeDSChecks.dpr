program ThreeDSChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3File3DS,C3Types3DS,C3Const3DS,C3Utils3DS;
const ExpectedMaterialDirty=True;
var Checks,StreamFrees,ProgressCalls,LastProgress,ProgressMax,FirstProgressMax:Integer;
    FactoryStream:TMemoryStream;
type TCountingStream=class(TMemoryStream)
 destructor Destroy;override;
 end;
 TProgress=class
 procedure Update(Pos,Max:Integer);
 end;
destructor TCountingStream.Destroy;
begin Inc(StreamFrees);inherited Destroy;end;
procedure Check(Value:Boolean;const Why:String);
begin Inc(Checks);if not Value then raise Exception.Create(IntToStr(Checks)+': '+Why);end;
procedure TProgress.Update(Pos,Max:Integer);
begin Inc(ProgressCalls);if ProgressCalls=1 then FirstProgressMax:=Max;LastProgress:=Pos;ProgressMax:=Max;end;
procedure B(S:TStream;Value:Byte);begin S.WriteBuffer(Value,1);end;
procedure W(S:TStream;Value:Word);begin S.WriteBuffer(Value,2);end;
procedure D(S:TStream;Value:Cardinal);begin S.WriteBuffer(Value,4);end;
procedure F(S:TStream;Value:Single);begin S.WriteBuffer(Value,4);end;
procedure Z(S:TStream;const Value:String);
begin if Length(Value)>0 then S.WriteBuffer(Value[1],Length(Value));B(S,0);end;
procedure Header(S:TStream;Tag:Word;Size:Cardinal);begin W(S,Tag);D(S,Size);end;
function Chunk(Tag:Word;Position:Integer=0):PChunk3DS;
begin InitChunk(Result);Result.Tag:=Tag;Result.Position:=Position;Result.Size:=6;end;
function Factory(const Name:String;Mode:Word;Alternative:Boolean):TStream;
begin
 Check((Name='fixture.3ds')and(Mode=$20)and not Alternative,'file factory argument ABI');
 FactoryStream:=TCountingStream.Create;Header(FactoryStream,$4D4D,6);FactoryStream.Position:=0;
 Result:=FactoryStream;
end;
procedure Codec(Source:TFile3DS;C:PChunk3DS);
begin
 if C.Data.Dummy<>nil then Exit;
 Source.InitChunkData(C);
 case C.Tag of
  NODE_ID:C.Data.KFID^:=C.Position;
  NODE_HDR:begin
   C.Data.NodeHdr.ObjName:='node'+IntToStr(C.Position);
   if C.Position=1 then C.Data.NodeHdr.ParentIndex:=-1 else C.Data.NodeHdr.ParentIndex:=1;
  end;
  INSTANCE_NAME:C.Data.InstanceName^:='instance'+IntToStr(C.Position);
 else raise Exception.Create('Unexpected modeled payload codec tag');
 end;
end;

procedure Layouts;
var R:TFile3DS;C:TChunk3DS;N:TNodeList;K:TKeyHeader3DS;T:TTrackHeader3DS;
begin
 Check(SizeOf(Pointer)=4,'x86 ABI');Check(SizeOf(TDatabase3DS)=20,'database width');
 Check(SizeOf(C)=24,'chunk width');Check(Cardinal(@C.Size)-Cardinal(@C)=4,'chunk size offset');
 Check(Cardinal(@C.Position)-Cardinal(@C)=8,'chunk position offset');
 Check(Cardinal(@C.Data)-Cardinal(@C)=12,'chunk data offset');
 Check(Cardinal(@C.Sibling)-Cardinal(@C)=16,'chunk sibling offset');
 Check(Cardinal(@C.Children)-Cardinal(@C)=20,'chunk child offset');
 Check(SizeOf(N)=20,'node width');Check(Cardinal(@N.Name)-Cardinal(@N)=4,'node name');
 Check(Cardinal(@N.Inst)-Cardinal(@N)=8,'node instance');Check(Cardinal(@N.ParentID)-Cardinal(@N)=12,'node parent');
 Check(SizeOf(TMaterial3DS)=2020,'material managed width');Check(SizeOf(TMesh3DS)=240,'mesh managed width');
 Check(SizeOf(TPoint3DS)=12,'point width');Check(SizeOf(T)=16,'track ABI width');Check(SizeOf(K)=28,'key ABI width');
 Check(Cardinal(@T.nu1)-Cardinal(@T)=4,'track padding');Check(Cardinal(@K.Tension)-Cardinal(@K)=8,'key padding');
 R:=TFile3DS.Create;
 try
  Check(R.InstanceSize=64,'reader instance');Check(R.FMaterialList.InstanceSize=12,'materials instance');
  Check(R.FObjectList.InstanceSize=24,'objects instance');Check(R.FKeyFramer.InstanceSize=28,'keyframer instance');
  Check(Cardinal(@R.FStream)-Cardinal(R)=28,'stream offset');Check(Cardinal(@R.FOwnStream)-Cardinal(R)=32,'owns offset');
  Check(Cardinal(@R.FFileName)-Cardinal(R)=48,'managed filename offset');
  Check(Cardinal(@@R.FOnLoadProgress)-Cardinal(R)=56,'callback offset');
  Check((R.FMaterialList.FOwner=R)and(R.FObjectList.FOwner=R)and(R.FKeyFramer.FOwner=R),'constructor owner links');
 finally R.Free;end;
end;

procedure Primitives;
var R:TFile3DS;S:TMemoryStream;I,Mask,J:Integer;P:TPoint3DS;T:TTrackHeader3DS;
    K:TKeyHeader3DS;Tag:Word;Size:Cardinal;Raw:array[0..3]of Byte;V:Single;Text:String;Raised:Boolean;
begin
 R:=TFile3DS.Create;S:=TMemoryStream.Create;R.FStream:=S;
 try
  for I:=0 to 255 do B(S,I);S.Position:=0;
  for I:=0 to 255 do Check(R.ReadByte=I,'byte octet');
  S.Clear;for I:=0 to 511 do W(S,(I*127)and $FFFF);S.Position:=0;
  for I:=0 to 511 do Check(R.ReadWord=((I*127)and $FFFF),'little-endian word');
  S.Clear;W(S,$8000);W(S,$FFFF);D(S,$FEDCBA98);D(S,$80000001);F(S,-12.5);S.Position:=0;
  Check(R.ReadShort=-32768,'signed short minimum');Check(R.ReadShort=-1,'signed short negative');
  Check(R.ReadCardinal=$FEDCBA98,'unsigned cardinal');Check(R.ReadInteger=-2147483647,'signed integer');
  Check(R.ReadSingle=-12.5,'single scalar');
  S.Clear;Header(S,$4D4D,$12345678);F(S,1.25);F(S,-2.5);F(S,3.75);
  W(S,$FEDC);D(S,$10203040);D(S,$50607080);D(S,$90A0B0C0);S.Position:=0;
  R.ReadHeader(Tag,Size);Check((Tag=$4D4D)and(Size=$12345678)and(S.Position=6),'six-byte wire header');
  P:=R.ReadPoint;Check((P.X=1.25)and(P.Y=-2.5)and(P.Z=3.75),'point components');
  T:=R.ReadTrackHeader;Check((T.Flags=$FEDC)and(Cardinal(T.nu1)=$10203040)and(Cardinal(T.nu2)=$50607080)and(Cardinal(T.KeyCount)=$90A0B0C0),'track fields');
  Check(S.Position=32,'track uses fourteen wire bytes despite sixteen ABI bytes');
  for Mask:=0 to 31 do begin
   S.Clear;D(S,123456);W(S,Mask);
   for J:=0 to 4 do if (Mask and(1 shl J))<>0 then F(S,J+0.5);
   S.Position:=0;K:=R.ReadKeyHeader;
   Check((K.Time=123456)and(K.RFlags=Mask),'key flags/time');
   for J:=0 to 4 do begin
    if (Mask and(1 shl J))<>0 then V:=J+0.5 else V:=0;
    Check(PSingle(Cardinal(@K.Tension)+4*J)^=V,'optional key float/default');
   end;
   Check(S.Position=S.Size,'optional key byte consumption');
  end;
  for I:=0 to 255 do begin
   Text:=StringOfChar(Char(65+I mod 26),I);S.Clear;Z(S,Text);B(S,$A5);S.Position:=0;
   Check(R.ReadString=Text,'bounded zero terminated string');Check(R.ReadByte=$A5,'string stops at terminator');
  end;
  S.Clear;B(S,$12);B(S,$34);B(S,$56);B(S,$78);S.Position:=0;R.ReadData(4,@Raw);
  Check((Raw[0]=$12)and(Raw[3]=$78)and(S.Position=4),'raw buffer size/data ABI');
  S.Clear;B(S,1);S.Position:=0;Raised:=False;
  try R.ReadCardinal;except on E:EReadError do Raised:=True;end;
  Check(Raised,'short primitive read propagates EReadError');
 finally R.Free;S.Free;end;
end;

procedure TagsAndAllocation;
const Tags:array[0..16]of Word=($0002,$0010,$0011,$0012,$0013,$0030,$0031,$0100,$4000,$A000,$A087,$B030,$B010,$B013,$B020,$4D4D,$FFFF);
      Sizes:array[0..16]of Integer=(4,12,3,3,12,2,4,4,4,4,4,2,12,12,20,0,7);
var R:TFile3DS;C:TChunk3DS;I,J:Integer;P:Pointer;
begin
 R:=TFile3DS.Create;
 try
  for I:=0 to 65535 do Check(R.IsNode(I)=((I>=$B002)and(I<=$B007)),'node tag classification');
  for I:=Low(Tags) to High(Tags) do begin
   FillChar(C,SizeOf(C),0);C.Tag:=Tags[I];C.Size:=13;P:=R.InitChunkData(@C);
   Check(P=C.Data.Dummy,'allocation return/data alias');Check((P<>nil)=(Sizes[I]>0),'chunk dataless policy');
   for J:=0 to Sizes[I]-1 do Check(PByte(Cardinal(P)+J)^=0,'zero initialized chunk allocation');
   FreeMem(P);
  end;
  for I:=0 to 6 do begin FillChar(C,SizeOf(C),0);C.Tag:=$FFFF;C.Size:=I;Check(R.InitChunkData(@C)=nil,'unknown dataless size');end;
 finally R.Free;end;
end;

procedure Seeks;
const Tags:array[0..12]of Word=($4D4D,$0002,$0010,$0011,$0030,$0031,$B013,$B014,$B009,$4600,$4700,$7001,$FFFF);
      Offsets:array[0..12]of Integer=(0,4,12,3,2,4,12,24,4,12,32,14,7);
var R:TFile3DS;S:TMemoryStream;C:TChunk3DS;I:Integer;
begin
 R:=TFile3DS.Create;S:=TMemoryStream.Create;R.FStream:=S;
 try
  S.SetSize(256);
  for I:=Low(Tags) to High(Tags) do begin FillChar(C,SizeOf(C),0);C.Tag:=Tags[I];C.Size:=13;S.Position:=0;R.SeekChild(@C);Check(S.Position=Offsets[I],'fixed chunk child offset');end;
  FillChar(C,SizeOf(C),0);C.Tag:=$4120;S.Clear;W(S,3);S.SetSize(40);S.Position:=0;R.SeekChild(@C);Check(S.Position=26,'face count plus eight-byte wire faces');
  C.Tag:=$B010;S.Clear;Z(S,'node');S.SetSize(40);S.Position:=0;R.SeekChild(@C);Check(S.Position=11,'node name then six-byte prefix');
  C.Tag:=$B00A;S.Clear;W(S,5);Z(S,'scene');D(S,55);S.Position:=0;R.SeekChild(@C);Check(S.Position=12,'keyframer header variable prefix');
  C.Tag:=$A000;S.Clear;Z(S,'material');B(S,$EE);S.Position:=0;R.SeekChild(@C);Check(R.ReadByte=$EE,'string chunk child position');
 finally R.Free;S.Free;end;
end;

procedure Containers;
var R:TFile3DS;M,Same:PMaterial3DS;Mesh:PMesh3DS;I,Before:Integer;Ambient:PKFAmbient3DS;
    Light:PLight3DS;Camera:PCamera3DS;Motion:PKFMesh3DS;
    Omni:PKFOmni3DS;Spot:PKFSpot3DS;CamMotion:PKFCamera3DS;
begin
 R:=TFile3DS.Create;
 try
  R.InitDatabase;Check(R.FDatabase.MatListDirty=ExpectedMaterialDirty,'editable material dirty default');
  Check(R.FDatabase.ObjListDirty and R.FDatabase.NodeListDirty,'other database dirty defaults');
  R.FDatabase.MatListDirty:=True;MaterialCountFixture:=3;MaterialCountReads:=0;MaterialReads:=0;
  MaterialFixture.Name:='mat';MaterialFixture.Texture.Map.Name:='map.dds';MaterialFixture.Reflect.Mask.Name:='mask.dds';
  Check(R.FMaterialList.GetCount=3,'lazy material count');Check(MaterialCountReads=1,'count boundary once');
  M:=R.FMaterialList.GetMaterial(1);Same:=R.FMaterialList.GetMaterial(1);
  Check((M=Same)and(MaterialReads=1),'material lazy pointer cache');
  Check((M.Name='mat')and(M.Texture.Map.Name='map.dds')and(M.Reflect.Mask.Name='mask.dds'),'nested managed material copy');
  MaterialFixture.Name:='other';Check(M.Name='mat','material owns retained managed strings');
  Check(R.FMaterialList.GetMaterialByName('MAT')=M,'case-insensitive material lookup');
  Before:=ReleaseCalls;R.FMaterialList.ClearList;Check((R.FMaterialList.FLocalList.Count=0)and(ReleaseCalls=Before+2),'clear cached material payloads');
  R.FDatabase.MatListDirty:=False;Check(R.FMaterialList.GetCount=0,'clean empty material count does not repopulate');
  MeshCountFixture:=1;MeshReads:=0;MeshFixture.Name:='mesh';MeshFixture.ProcName:='proc';
  for I:=0 to 5 do MeshFixture.BoxMap[I]:='face'+IntToStr(I);
  Mesh:=R.FObjectList.GetMesh(0);Check((Mesh.Name='mesh')and(Mesh.ProcName='proc'),'mesh managed copy');
  for I:=0 to 5 do Check(Mesh.BoxMap[I]='face'+IntToStr(I),'managed static string array');
  Check((R.FObjectList.GetMesh(0)=Mesh)and(MeshReads=1),'mesh cache');
  Before:=ReleaseCalls;R.FObjectList.ClearLists;Check((R.FObjectList.FMeshList.Count=0)and(ReleaseCalls=Before+1),'mesh clear dispatch');
  New(Light);R.FObjectList.FOmniList.Add(Light);New(Light);R.FObjectList.FSpotList.Add(Light);
  New(Camera);R.FObjectList.FCameraList.Add(Camera);Before:=ReleaseCalls;R.FObjectList.ClearLists;
  Check((ReleaseCalls=Before+3)and(R.FObjectList.FOmniList.Count=0)and(R.FObjectList.FSpotList.Count=0)and(R.FObjectList.FCameraList.Count=0),'light/camera release dispatch');
  New(Motion);R.FKeyFramer.FMeshMotionList.Add(Motion);New(Omni);R.FKeyFramer.FOmniMotionList.Add(Omni);
  New(Spot);R.FKeyFramer.FSpotMotionList.Add(Spot);New(CamMotion);R.FKeyFramer.FCameraMotionList.Add(CamMotion);
  New(Ambient);FillChar(Ambient^,SizeOf(Ambient^),0);R.FKeyFramer.FAmbientMotion:=Ambient;
  Before:=ReleaseCalls;R.FKeyFramer.ClearLists;Check((R.FKeyFramer.FAmbientMotion=nil)and(ReleaseCalls=Before+5),'all motion/ambient payloads released/reset');
  Check((R.FKeyFramer.FMeshMotionList.Count=0)and(R.FKeyFramer.FOmniMotionList.Count=0)and(R.FKeyFramer.FSpotMotionList.Count=0)and(R.FKeyFramer.FCameraMotionList.Count=0),'all motion lists cleared');
  MaterialCountFixture:=0;R.FDatabase.MatListDirty:=True;MeshCountFixture:=0;
  Check(R.FMaterialList.GetMaterial(0)=nil,'empty material fast return');Check(R.FObjectList.GetMesh(0)=nil,'empty mesh fast return');
  Check(R.FMaterialList.GetMaterialByName('absent')=nil,'empty material lookup');
 finally R.ClearLists;R.Free;end;
end;

procedure Nodes;
var R:TFile3DS;Root,First,Second,H1,H2,C,NameChunk:PChunk3DS;N,P:PNodeList;
begin
 R:=TFile3DS.Create;ReadChunkHook:=Codec;
 try
  Root:=Chunk(KFDATA);R.FDatabase.TopChunk:=Root;
  First:=Chunk(OBJECT_NODE_TAG);Second:=Chunk(OBJECT_NODE_TAG);AddChild(Root,First);AddChild(Root,Second);
  H1:=Chunk(NODE_HDR,1);H2:=Chunk(NODE_HDR,2);AddChild(First,H1);AddChild(Second,H2);
  C:=Chunk(NODE_ID,1);AddChild(First,C);C:=Chunk(NODE_ID,2);AddChild(Second,C);
  C:=Chunk(INSTANCE_NAME,1);AddChild(First,C);
  R.ParseDatabase;N:=R.FNodeList;Check((N<>nil)and(N.Name='node1')and(N.Inst='instance1')and(N.ID=1),'first modeled node payload');
  P:=N.Next;Check((P<>nil)and(P.Name='node2')and(P.ParentID=1)and(P.ID=2),'child node graph');
  Check((R.FindNodeByID(2)=P)and(R.FindNodeByID(999)=nil),'node ID lookup');
  R.AssignParentNames;NameChunk:=FindChunk(H2.Children,PARENT_NAME);
  Check((NameChunk<>nil)and(NameChunk.Data.InstanceName^='node1.instance1'),'created parent-instance name');
  N.Name:='renamed';N.Inst:='copy';R.AssignParentNames;
  Check((FindChunk(H2.Children,PARENT_NAME)=NameChunk)and(NameChunk.Data.InstanceName^='renamed.copy'),'existing parent name updated');
  P.ID:=-1;R.CheckListNodeIDs;Check((N.ID=0)and(P.ID=1),'missing node ID renumbers whole list');
  R.ReleaseNodeList;Check(R.FNodeList=nil,'managed node list release');
  R.MakeNode(N);R.MakeNode(P);Check((R.FNodeList=N)and(N.Next=P)and(P.Next=nil),'zeroed append node allocation');
  Check((N.Name='')and(N.Inst=''),'new node managed pointers zero');R.ReleaseNodeList;
 finally ReadChunkHook:=nil;R.Free;end;
end;

procedure StreamsAndTrees;
var R:TFile3DS;S:TMemoryStream;Progress:TProgress;Root,Child:PChunk3DS;Before:Integer;
begin
 R:=TFile3DS.Create;S:=TCountingStream.Create;Progress:=TProgress.Create;
 try
  Header(S,$4D4D,22);Header(S,$3D3D,16);Header(S,$DEAD,10);D(S,$12345678);S.Position:=0;
  R.FOnLoadProgress:=Progress.Update;ProgressCalls:=0;R.LoadFromStream(S);Root:=R.FDatabase.TopChunk;
  Check((Root.Tag=$4D4D)and(Root.Size=22),'root database wire header');
  Child:=Root.Children;Check((Child<>nil)and(Child.Tag=$3D3D)and(Child.Position=6),'nested container position');
  Check((Child.Children<>nil)and(Child.Children.Tag=$DEAD)and(Child.Children.Position=12),'nested leaf tree');
  Check((S.Position=22)and(ProgressCalls=3)and(LastProgress=12)and(ProgressMax=0)and(FirstProgressMax=22),'stream progress trace');
  Check((R.FStream=S)and not R.FOwnStream and(R.FFileName=''),'borrowed stream contract');
  R.ClearLists;Check(R.FDatabase.TopChunk=nil,'database tree release');
  S.Clear;Header(S,$4D4D,22);Header(S,$8001,16);Header(S,$8004,10);F(S,1.5);S.Position:=0;R.LoadFromStream(S);
  Child:=R.FDatabase.TopChunk.Children;
  Check((Child<>nil)and(Child.Children<>nil)and(Child.Children.Tag=$8004)and(S.Position=22),'valid XDATA child retained');
  R.ClearLists;
  S.Clear;Header(S,$4D4D,18);Header(S,$8001,12);Header(S,$4321,6);S.Position:=0;R.LoadFromStream(S);
  Child:=R.FDatabase.TopChunk.Children;Check((Child<>nil)and(Child.Children=nil)and(S.Position=18),'invalid XDATA child discarded at parent end');
  R.ClearLists;S.Clear;Header(S,$4D4D,18);Header(S,$8001,12);Header(S,$8002,100);S.Position:=0;R.LoadFromStream(S);
  Child:=R.FDatabase.TopChunk.Children;Check((Child<>nil)and(Child.Children=nil)and(S.Position=18),'oversized XDATA child discarded');
  Before:=StreamFrees;R.ReleaseStream;Check((R.FStream=nil)and(StreamFrees=Before),'borrowed stream not freed');
 finally R.Free;S.Free;Progress.Free;end;
 R:=TFile3DS.Create;R.FStream:=TCountingStream.Create;R.FOwnStream:=True;Before:=StreamFrees;
 R.ReleaseStream;Check((R.FStream=nil)and not R.FOwnStream and(StreamFrees=Before+1),'owned stream freed/reset');R.Free;
 FileFactoryHook:=Factory;Before:=StreamFrees;R:=TFile3DS.CreateFromFile('fixture.3ds');
 try Check((R.FFileName='fixture.3ds')and(R.FStream=FactoryStream)and not R.FOwnStream,'legacy file-factory stream remains non-owning');
 finally R.Free;end;
 Check(StreamFrees=Before,'factory stream lifetime remains external');FactoryStream.Free;FileFactoryHook:=nil;
end;

begin
 try
  Layouts;Primitives;TagsAndAllocation;Seeks;Containers;Nodes;StreamsAndTrees;
  WriteLn('checks ',Checks);
 except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;
end.

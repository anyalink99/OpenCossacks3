program ClosureChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3ClosureGlobals,C3ClosureNodes,C3ClosureSets,C3OSWProperties,C3TypedState,C3ValueTransfer,C3ClosurePackets,C3ClosureGraph,C3ClosurePlayers,
 C3ClosureValues,C3ClosureDescriptors,C3ClosurePlayerFactory,C3ClosureTerrain,
 C3ClosureNames,C3PacketCodecs,C3StateWire,C3SaveTail,C3MachineState,
 C3DescriptorCore,C3PlayerGraph,C3ObjectGraph,C3TerrainMesh,C3TerrainModelState;
type
 TReadStream=class(TMemoryStream) Limit,Calls,FailAt:Integer;
  function Read(var Buffer;Count:Longint):Longint;override;end;
 TWriteStream=class(TMemoryStream) Calls,FailAt:Integer;
  function Write(const Buffer;Count:Longint):Longint;override;end;
 TQueue=class(TReferenceQueue) Clears:Integer;procedure Clear;override;end;
 TRoot=class(TSceneRoot) Calls:Integer;Last:TObject;procedure Attach(Child:TObject);override;end;
 TControlStandIn=class(TNativeControl) FullOwnedPadding:array[0..63]of Byte;end;
var Checks:Integer;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('Check '+IntToStr(Checks));end;
function TReadStream.Read(var Buffer;Count:Longint):Longint;
begin Inc(Calls);if Calls=FailAt then raise EReadError.Create('owned read failure');if(Limit>0)and(Count>Limit)then Count:=Limit;Result:=inherited Read(Buffer,Count);end;
function TWriteStream.Write(const Buffer;Count:Longint):Longint;
begin Inc(Calls);if Calls=FailAt then raise EWriteError.Create('owned write failure');Result:=inherited Write(Buffer,Count);end;
procedure TQueue.Clear;begin Inc(Clears);Count:=0;end;
procedure TRoot.Attach(Child:TObject);begin Inc(Calls);Last:=Child;end;
procedure Packets;
var P:TPacketTail;S:TReadStream;H:TWireHeader;Data:array[0..31]of Byte;I,Limit,Steps:Integer;Done:Boolean;
begin
 for I:=0 to High(Data)do Data[I]:=Byte(I*7+3);
 for Limit:=1 to 20 do begin
  P:=TPacketTail.Create;S:=TReadStream.Create;
  try
   SetLength(P.FBuffer,14);P.FUnknown10:=-1;S.Limit:=Limit;
   FillChar(H,SizeOf(H),0);H.PayloadSize:=Length(Data);H.Kind:=42;H.RouteA:=$11223344;H.RouteB:=$55667788;
   S.WriteBuffer(H,14);S.WriteBuffer(Data,Length(Data));S.Position:=0;Steps:=0;
   repeat Done:=P.LoadStreamTail(S);Inc(Steps);Check(Steps<100);until Done;
   Check(P.FPosition=46);Check(P.FUnknown10=0);Check(CompareMem(@P.FBuffer[0],@H,14));Check(CompareMem(@P.FBuffer[14],@Data,Length(Data)));
   Check(not P.LoadStreamTail(nil));Check(P.FPosition=0);Check(P.FUnknown10=-1);
  finally S.Free;P.Free;end;
 end;
 P:=TPacketTail.Create;S:=TReadStream.Create;
 try
  SetLength(P.FBuffer,14);P.FUnknown10:=-1;FillChar(H,14,0);H.PayloadSize:=-5;S.WriteBuffer(H,14);S.Position:=0;
  Check(P.LoadStreamTail(S));Check(PWireHeader(P.FBuffer).PayloadSize=0);Check(P.FPosition=14);
  P.ResetRead;S.Position:=0;S.FailAt:=S.Calls+1;Check(not P.LoadStreamTail(S));Check(P.FPosition=0);
 finally S.Free;P.Free;end;
end;
procedure RawPackets;
var P:TPacketTail;D:TDataArg;OutBytes:array[0..31]of Byte;I:Integer;
begin P:=TPacketTail.Create;
 try
  SetLength(P.FBuffer,46);PWireHeader(P.FBuffer).PayloadSize:=32;P.FUnknown10:=0;
  for I:=0 to 31 do P.FBuffer[14+I]:=Byte(I*7+3);
  FillChar(OutBytes,32,$A5);D.Value:=@OutBytes[0];
  Check(P.ReadBytesTail(D,3));Check(P.FUnknown10=3);
  for I:=0 to 2 do Check(OutBytes[I]=P.FBuffer[I+14]);Check(OutBytes[3]=$A5);
  D.Value:=@OutBytes[3];Check(P.ReadBytesTail(D,29));Check(P.FUnknown10=32);
  Check(CompareMem(@OutBytes[0],@P.FBuffer[14],32));
  Check(not P.ReadBytesTail(D,1));Check(P.FUnknown10=32);
  Check(P.ReadBytesTail(D,0));Check(P.FUnknown10=32);
  P.FUnknown10:=-1;Check(not P.ReadBytesTail(D,1));Check(P.FUnknown10=-1);
 finally P.Free;end;
end;
var SetSection:C3OSWProperties.TNode;SetChildren:array[0..9]of C3OSWProperties.TNode;
 SetEnsureCalls:Integer;SetRaise:Boolean;
function EnsureSet(Node:C3OSWProperties.TNode;const Name:AnsiString):C3OSWProperties.TNode;
var I:Integer;
begin Inc(SetEnsureCalls);if SetRaise then raise Exception.Create('owned ensure failure');
 if Name='flags'then Result:=SetSection else begin
  I:=StrToInt(Copy(Name,2,Length(Name)-1));Result:=SetChildren[I];
 end;
end;
procedure Sets;
var Node:C3ClosureSets.TNodeTail;Names:array[0..9]of AnsiString;Bits:array[0..1]of Byte;I:Integer;Raised:Boolean;
begin Node:=C3ClosureSets.TNodeTail.Create;SetSection:=C3OSWProperties.TNode.Create;
 for I:=0 to 9 do begin SetChildren[I]:=C3OSWProperties.TNode.Create;Names[I]:='n'+IntToStr(I);end;
 C3OSWProperties.FixtureMode:=True;FixtureEnsure:=EnsureSet;BooleanCodec:=TBooleanCodec;SetEnsureCalls:=0;
 try
  Bits[0]:=$95;Bits[1]:=2;Node.WriteSetTail('flags',Names,Bits,1);Check(SetEnsureCalls=0);
  Node.WriteSetTail('flags',Names,Bits,9);Check(SetEnsureCalls=0);
  Node.WriteSetTail('flags',Names,Bits,2);Check(SetEnsureCalls=11);
  for I:=0 to 9 do Check((SetChildren[I].Text='true')=(((Bits[I div 8]shr(I mod 8))and 1)<>0));
  Node.WriteSetTail('flags',[],Bits,0);Check(SetEnsureCalls=12);
  SetRaise:=True;Raised:=False;try Node.WriteSetTail('flags',Names,Bits,2);except on E:Exception do Raised:=E.Message='owned ensure failure';end;
  Check(Raised);SetRaise:=False;Node.WriteSetTail('flags',Names,Bits,2);Check(SetChildren[9].Text='true');
 finally
  C3OSWProperties.FixtureMode:=False;FixtureEnsure:=nil;BooleanCodec:=nil;
  for I:=0 to 9 do SetChildren[I].Free;SetSection.Free;Node.Free;
 end;
end;
var NodeRoot,NodeA,NodeB:TParserNode;VariableA,VariableB:C3TypedState.TVariableView;
function NodeModel(Operation:TModelOperation;Instance,A,B,C,D,E,F,G:Pointer):Pointer;
begin Result:=nil;case Operation of
 moNodeCount:Result:=Pointer(2);
 moNodeItem:if Integer(A)=0 then Result:=NodeA else Result:=NodeB;
 moNodeChild:if PAnsiString(A)^='target'then Result:=NodeA;
 moVariableNamed:if PAnsiString(A)^='target'then Result:=VariableA else if PAnsiString(A)^='skip'then Result:=VariableB;
 else raise Exception.Create('unexpected owned node service');end;
end;
procedure Nodes;
var Context:C3ClosureNodes.TContextTail;A:TNameHandle;ValueA,ValueB,Name:AnsiString;Kind:C3TypedState.TTypeView;
begin Context:=C3ClosureNodes.TContextTail.Create;Context.FilterNames:=TStringList.Create;
 NodeRoot:=TParserNode.Create;NodeA:=TParserNode.Create;NodeB:=TParserNode.Create;
 VariableA:=C3TypedState.TVariableView.Create;VariableB:=C3TypedState.TVariableView.Create;
 Kind:=C3TypedState.TTypeView(C3TypedState.TTypeView.NewInstance);Kind.Kind:=4;
 VariableA.ValueType:=Kind;VariableA.Data:=@ValueA;VariableB.ValueType:=Kind;VariableB.Data:=@ValueB;
 NodeRoot.Name:='root';NodeA.Value:='target';NodeA.Name:='alpha';NodeB.Value:='skip';NodeB.Name:='beta';
 ScriptFixtureModels:=True;ModelHook:=NodeModel;ModelCalls:=0;
 try
  A.Value:=0;Context.LoadNodesTail(nil,A,False,False);Check(ModelCalls=0);
  Context.LoadNodesTail(C3ValueTransfer.TNodeView(NodeRoot),A,False,False);Check(ValueA='alpha');Check(ValueB='beta');
  Context.FilterNames.Add('skip');ValueA:='';ValueB:='unchanged';
  Context.LoadNodesTail(C3ValueTransfer.TNodeView(NodeRoot),A,True,False);Check(ValueA='alpha');Check(ValueB='unchanged');
  Name:='target';A.Value:=Integer(Pointer(Name));ValueA:='';
  Context.LoadNodesTail(C3ValueTransfer.TNodeView(NodeRoot),A,False,True);Check(ValueA='alpha');
  Context.LoadNodesTail(C3ValueTransfer.TNodeView(NodeRoot),A,False,False);Check(ValueA='root');
  Context.FilterNames.Add('target');Context.LoadNodesTail(C3ValueTransfer.TNodeView(NodeRoot),A,True,True);Check(ValueA='root');
  Name:='missing';A.Value:=Integer(Pointer(Name));Context.LoadNodesTail(C3ValueTransfer.TNodeView(NodeRoot),A,False,True);Check(ValueA='root');
 finally
  ScriptFixtureModels:=False;ModelHook:=nil;Kind.Free;VariableB.Free;VariableA.Free;
  NodeB.Free;NodeA.Free;NodeRoot.Free;Context.FilterNames.Free;Context.Free;
 end;
end;
procedure Patterns;
var Store:TDefinitionLibraryTail;V:C3TerrainMesh.TVector4;D:C3TerrainMesh.TDefinition;
begin C3TerrainModelState.Enabled:=True;Store:=TDefinitionLibraryTail.Create;D:=C3TerrainMesh.TDefinition.Create;
 try
  FillChar(V,SizeOf(V),0);FindCalls:=0;AddCalls:=0;SpecialResult:=0;FixtureDefinition:=nil;
  Check(Store.GetPatternTail('bad',9,V)=nil);Check(FindCalls=0);
  Check(Store.GetPatternTail('HHHH',9,V)=nil);Check(FindCalls=0);
  Store.Counts[81]:=3;Check(Store.GetPatternTail('HHHH',9,V)=nil);Check(FindCalls=1);Check(AddCalls=1);
  FixtureDefinition:=D;D.Shape:=C3ClosureGlobals.EmptyPattern;
  Check(Store.GetPatternTail('HHHH',8,V)=D);Check(D.UseCount=0);
  D.Shape.X:=1;Check(Store.GetPatternTail('HHHH',8,V)=D);Check(D.UseCount=1);
 finally FixtureDefinition:=nil;D.Free;Store.Free;C3TerrainModelState.Enabled:=False;end;
end;
procedure Values;
var V:TValuesSave;S:TWriteStream;A:TStreamArg;O:TMachineArg;Expected:AnsiString;Raised:Boolean;M:TMachine;P:TParserView;
begin V:=TValuesSave.Create;S:=TWriteStream.Create;M:=TMachine.Create;
 try
  A.Value:=S;O.Value:=nil;V.SaveTail(A,O);Check(S.Size=4);Check(PInteger(S.Memory)^=0);
  S.Clear;SetLength(V.Items,2);V.Items[0].Name:='A';V.Items[0].Value:='one';V.Items[0].Kind:=3;V.Items[1].Name:='B';V.Items[1].Value:='two';V.Items[1].Kind:=9;
  V.SaveTail(A,O);Expected:=#2#0#0#0#5#0#0#0'A=one'#3#5#0#0#0'B=two'#9;
  Check(S.Size=Length(Expected));Check(CompareMem(S.Memory,PChar(Expected),Length(Expected)));
  S.Clear;O.Value:=M;V.SaveTail(A,O);Check(S.Size=Length(Expected));Check(CompareMem(S.Memory,PChar(Expected),Length(Expected)));
  S.Clear;S.FailAt:=S.Calls+2;Raised:=False;try V.SaveTail(A,O);except on E:EWriteError do Raised:=True;end;Check(Raised);Check(S.Size=4);
  S.FailAt:=0;S.Clear;P:=TParserView(TParserView.NewInstance);V.Parser:=P;Raised:=False;
  try V.SaveTail(A,O);except on E:Exception do begin Raised:=Pos('Retained native state boundary',E.Message)>0;end;end;
  Check(Raised);Check(S.Size=0);V.Parser:=nil;P.FreeInstance;
 finally M.Free;S.Free;V.Free;end;
end;
procedure Names;
var R,A,B:C3ClosureNames.TNode;
begin R:=C3ClosureNames.TNode.Create;A:=C3ClosureNames.TNode.Create;B:=C3ClosureNames.TNode.Create;
 try
  R.Key:='root';A.Key:='alpha';B.Key:='beta';Check(R.FullKeyTail='');
  A.Parent:=R;Check(A.FullKeyTail='alpha');B.Parent:=A;Check(B.FullKeyTail='alpha.beta');
  A.Key:='';Check(B.FullKeyTail='.beta');B.Key:='';Check(B.FullKeyTail='.');B.Parent:=nil;Check(B.FullKeyTail='');
 finally B.Free;A.Free;R.Free;end;
end;
procedure Descriptors;
var F:TFunctionTail;Args:TList;Named:TBase;Raised:Boolean;
begin DescriptorModels:=True;F:=TFunctionTail(TFunctionTail.NewInstance);Args:=C3DescriptorCore.TList.Create(nil,False);Named:=TBase(TBase.NewInstance);
 try
  Named.Name:='argument';Args.Add(Named);F.Arguments:=Args;
  Check(F.FindTail('ARGUMENT',0,False)=Named);Check(F.FindTail('argument',4,True)=Named);
  Raised:=False;try F.FindTail('missing',0,False);except on E:Exception do Raised:=Pos('Retained native descriptor service',E.Message)>0;end;Check(Raised);
  Raised:=False;try F.FindTail('argument',1,False);except on E:Exception do Raised:=Pos('Retained native descriptor service',E.Message)>0;end;Check(Raised);
 finally F.Arguments:=nil;F.CleanupInstance;F.FreeInstance;FreeMem(Args.Data);Args.Data:=nil;Args.Free;Named.Free;DescriptorModels:=False;end;
end;
procedure Graph;
var H:TEncodedHandle;G:TPlayersGraph;Q:TQueue;Entries:array[0..3]of TReferenceEntry;Owner:C3ObjectGraph.TObjectPayload;I:Integer;Items:TPlayerItems;
begin
 FillChar(H,4,0);Check(DecodeGroupTail(H,nil)=nil);H.Player:=-32768;Check(DecodeGroupTail(H,nil)=nil);H.Group:=-32768;Check(DecodeGroupTail(H,nil)=nil);
 G:=TPlayersGraph.Create;Q:=TQueue.Create;Owner:=C3ObjectGraph.TObjectPayload.Create;Items:=TPlayerItems.Create;
 try
  G.References:=Q;G.Items:=Items;Q.Count:=0;G.ResolveTail;Check(Q.Clears=1);
  for I:=0 to High(Entries)do begin Entries[I]:=TReferenceEntry.Create;Entries[I].Owner:=Owner;Entries[I].Kind:=Byte(3+I);Entries[I].Index:=-1;end;
  Entries[1].Kind:=7;Entries[2].Kind:=6;Entries[3].Kind:=5;Entries[3].Index:=0;
  Q.Data:=PReferenceEntries(@Entries);Q.Count:=4;Owner.Reference:=TObject(Pointer(1));G.ResolveTail;
  Check(Q.Clears=2);Check(Q.Count=0);Check(Owner.Reference=nil);
  for I:=0 to High(Entries)do Entries[I].Free;
 finally Items.Free;Owner.Free;Q.Free;G.Free;end;
end;
procedure PlayerBoundaries;
var Raised:Boolean;P:C3ClosurePlayerFactory.TPlayer;
begin
 TPlayerSave(nil).SaveTail(nil);Check(True);
 NativeControlClass:=TControlStandIn;Raised:=False;P:=nil;
 try P:=C3ClosurePlayerFactory.TPlayer.Create(nil);except on E:Exception do Raised:=Pos('Retained native player factory service',E.Message)>0;end;
 Check(Raised);Check(P=nil);NativeControlClass:=nil;
end;
procedure Water;
var A:TArchiveTail;R:TRoot;W:TWater;H:TWaterHandler;I:Integer;Raised:Boolean;
begin C3TerrainModelState.Enabled:=True;FixtureBatches:=Classes.TList.Create;
 A:=TArchiveTail.Create;R:=TRoot.Create;H:=TWaterHandler.Create;W:=TWater.Create(nil);
 try
  R.WaterBatches:=TWaterBatches.Create;A.Root:=R;A.WaterHandler:=H;
  A.AttachWaterTail(nil);Check(R.Calls=1);Check(R.Last=nil);Check(FixtureBatches.Count=0);
  A.AttachWaterTail(W);Check(R.Calls=2);Check(R.Last=W);Check(FixtureBatches.Count=1);
  Check(W.DrawState.Water=FixtureBatches[0]);Check(W.DrawState.Water.Value=100);Check(H.Target=W.DrawState.Water);
  C3TerrainModelState.Enabled:=False;Raised:=False;try A.AttachWaterTail(W);except on E:Exception do Raised:=E.Message='Terrain models disabled';end;
  Check(Raised);Check(R.Calls=3);Check(FixtureBatches.Count=1);C3TerrainModelState.Enabled:=True;
 finally
  R.WaterBatches.Free;W.Free;H.Free;R.Free;A.Free;
  for I:=0 to FixtureBatches.Count-1 do TObject(FixtureBatches[I]).Free;
  FixtureBatches.Free;FixtureBatches:=nil;C3TerrainModelState.Enabled:=False;
 end;
end;
begin
 StateFixtureModels:=True;Packets;RawPackets;Sets;Nodes;Patterns;Values;Names;Descriptors;Graph;PlayerBoundaries;Water;
 Writeln('checks ',Checks);StateFixtureModels:=False;
end.

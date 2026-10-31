program TerrainOSWChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,C3TerrainMesh,C3TerrainModelState,C3TerrainOSWModels,C3TerrainDeps,C3TerrainNodes,C3TerrainBatches,C3OSWSerialization,C3OSWProfiles,C3OSWErrors,C3OSWProperties,C3OSWArchive;
const ExpectedHintPrefix=True;
type
 TOwnedNode=class(C3OSWArchive.TNode)
 Items:TList;constructor CreateOwned(Parent:TOwnedNode;const Name:AnsiString);destructor Destroy;override;end;
 TReceiver=class
 Sender:TObject;X,Y:Integer;Flag:Byte;Called:Integer;
 procedure Changed(ASender:TObject;AX,AY:Integer;AFlag:Byte);procedure Before(Sender:TObject);procedure After(Sender:TObject);
 end;
var Checks:Integer;
procedure Check(V:Boolean);begin Inc(Checks);if not V then raise Exception.Create('Check '+IntToStr(Checks));end;
constructor TOwnedNode.CreateOwned(Parent:TOwnedNode;const Name:AnsiString);
begin inherited Create;Self.Parent:=Parent;Key:=Name;Items:=TList.Create;Children:=Items;if Parent<>nil then Parent.Items.Add(Self);end;
destructor TOwnedNode.Destroy;
begin if Parent<>nil then TOwnedNode(Parent).Items.Remove(Self);while Items.Count>0 do TObject(Items[Items.Count-1]).Free;Items.Free;inherited Destroy;end;
function FindNode(Node:C3OSWProperties.TNode;const Name:AnsiString):C3OSWProperties.TNode;
var I:Integer;begin Result:=nil;for I:=0 to TOwnedNode(Node).Items.Count-1 do if TOwnedNode(TOwnedNode(Node).Items[I]).Key=Name then begin Result:=TOwnedNode(TOwnedNode(Node).Items[I]);Exit;end;end;
function EnsureNode(Node:C3OSWProperties.TNode;const Name:AnsiString):C3OSWProperties.TNode;
begin Result:=nil;if Name<>'*'then Result:=FindNode(Node,Name);if Result=nil then Result:=TOwnedNode.CreateOwned(TOwnedNode(Node),Name);end;
function NodeCount(Node:C3OSWProperties.TNode):Integer;begin Result:=TOwnedNode(Node).Items.Count;end;
function NodeAt(Node:C3OSWProperties.TNode;Index:Integer):C3OSWProperties.TNode;begin Result:=TOwnedNode(TOwnedNode(Node).Items[Index]);end;
procedure ClearNode(Node:C3OSWProperties.TNode);begin while NodeCount(Node)>0 do NodeAt(Node,NodeCount(Node)-1).Free;end;
procedure TReceiver.Changed(ASender:TObject;AX,AY:Integer;AFlag:Byte);begin Sender:=ASender;X:=AX;Y:=AY;Flag:=AFlag;Inc(Called);end;
procedure TReceiver.Before(Sender:TObject);begin end;
procedure TReceiver.After(Sender:TObject);begin end;
function Mask(I:Integer):C3TerrainDeps.TMask;
begin Result.A:=I and 1;Result.B:=(I shr 1)and 1;Result.C:=(I shr 2)and 1;Result.D:=(I shr 3)and 1;end;
function Corners(I:Integer):C3TerrainDeps.TInt4;
begin Result.X:=(I shr 3)and 1;Result.Y:=(I shr 1)and 1;Result.Z:=(I shr 2)and 1;Result.W:=I and 1;end;
procedure TerrainValues;
const Patterns:array[0..15]of AnsiString=('HLAA','LHAA','HLBA','LHAB','AAHL','AALH','BAHL','ABLH','HALA','LAHA','HBLA','LAHB','AHAL','ALAH','BHAL','ALBH');
 AX:array[0..15]of Integer=(8,0,10,0,2,0,10,0,8,0,12,0,4,0,12,0);
 BY:array[0..15]of Integer=(0,4,0,5,0,1,0,5,0,2,0,3,0,1,0,3);
 Edges:array[0..3]of Integer=(5,10,3,12);
var I,J,K,N,Want:Integer;A,B,C:C3TerrainDeps.TMask;V,W:C3TerrainDeps.TInt4;F:C3TerrainMesh.TVector4;S:AnsiString;OK:Boolean;
begin
 Check(SizeOf(A)=4);Check(SizeOf(V)=16);
 for I:=0 to 255 do begin V:=C3TerrainDeps.ColorBytes(ShortInt(I),ShortInt(I xor 85),ShortInt(I xor 170),ShortInt(255-I));Check(V.X=ShortInt(I));Check(V.Y=ShortInt(I xor 85));Check(V.Z=ShortInt(I xor 170));Check(V.W=ShortInt(255-I));end;
 for I:=0 to 15 do begin A:=Mask(I);N:=0;for K:=0 to 3 do if I and(1 shl K)<>0 then Inc(N);Check(MaskWeight(A)=N);V:=Corners(I);Check(V.CornerBits=I);
 for J:=0 to 15 do begin B:=Mask(J);Check(C3TerrainDeps.Compatible(A,B)=((I and J)=I));Want:=0;for K:=0 to 3 do if J and(1 shl K)<>0 then Inc(Want);
 C:=C3TerrainDeps.CombineA(A,B);if N<Want then Check(CompareMem(@A,@C,4))else Check(CompareMem(@B,@C,4));
 C:=C3TerrainDeps.CombineB(A,B);if N>Want then Check(CompareMem(@A,@C,4))else Check(CompareMem(@B,@C,4));
 end;
 if(I and 12)=12 then Check(FlipCorner(A)=3)else if(I and 3)=3 then Check(FlipCorner(A)=2)else if(I and 10)=10 then Check(FlipCorner(A)=1)else if(I and 5)=5 then Check(FlipCorner(A)=0);
 end;
 for I:=-8 to 8 do for J:=-8 to 8 do for K:=-8 to 8 do begin OK:=(J<=K)and(I>=J)and(I<=K);Check(C3TerrainDeps.WithinBounds(I,J,K)=OK);end;
 F:=C3TerrainDeps.MakeVector4(1,-2,0.5,4);Check((F.X=1)and(F.Y=-2)and(F.Z=0.5)and(F.W=4));C3TerrainDeps.MakeHeights(-1,2,3,0.25,F);Check((F.X=-1)and(F.Y=2)and(F.Z=3)and(F.W=0.25));
 for I:=0 to 15 do begin V:=Corners(AX[I]);W:=Corners(BY[I]);A:=Mask(Edges[I div 4]);S:='old';MatchCorners(V,W,A,S);Check(S=Patterns[I]);Check(SpecialIndex(Patterns[I]+'0')=2*I);Check(SpecialIndex(Patterns[I]+'1')=2*I+1);Check(SpecialIndex(Patterns[I]+'2')=-1);end;
 for I:=0 to 3 do for J:=0 to 15 do for K:=0 to 15 do begin V:=Corners(J);W:=Corners(K);A:=Mask(Edges[I]);S:='old';MatchCorners(V,W,A,S);Want:=-1;for N:=I*4 to I*4+3 do if(AX[N]=J)and(BY[N]=K)then Want:=N;if Want>=0 then Check(S=Patterns[Want])else Check(S='');end;
 Check(SpecialIndex('')=-1);Check(SpecialIndex('HLAA')=-1);Check(SpecialIndex('hlaa0')=-1);
end;
procedure ConstructorsAndEvents;
var Receiver:TReceiver;G:C3TerrainDeps.TGrid;I,J:Integer;Node:C3TerrainNodes.TBaseNode;Proxy:C3TerrainNodes.TProxyNode;M:C3TerrainNodes.TMatrix;V:array[0..4]of C3TerrainMesh.TVector4;
 P:C3TerrainDeps.TProxy;A,B:C3TerrainMesh.TDefinition;
begin
 Receiver:=TReceiver.Create;G:=C3TerrainDeps.TGrid.Create;try G.Changed(1,2,0);Check(Receiver.Called=0);G.OnChanged:=Receiver.Changed;G.Changed(-4,7,255);Check((Receiver.Sender=G)and(Receiver.X=-4)and(Receiver.Y=7)and(Receiver.Flag=255)and(Receiver.Called=1));finally G.Free;Receiver.Free;end;
 for I:=0 to 15 do M[I]:=I+0.25;for I:=0 to 4 do begin V[I].X:=I;V[I].Y:=I+1;V[I].Z:=I+2;V[I].W:=I+3;end;
 C3TerrainNodes.InitialMatrix:=@M;InitialPosition:=@V[0];InitialRotation:=@V[1];InitialDirection:=@V[2];InitialUp:=@V[3];InitialScale:=@V[4];CoordinateClass:=TCoordinate;
 C3TerrainOSWModels.Reset;Node:=C3TerrainNodes.TBaseNode.Create(nil);try
 Check(Integer(@Node.Flags3C)-Integer(Node)=$3C);Check(Integer(@Node.Position)-Integer(Node)=$44);Check(Integer(@Node.Rotation)-Integer(Node)=$70);Check(Integer(@Node.DrawState)-Integer(Node)=$98);
 Check(Node.Parent=nil);Check(Node.Flags3C=[]);Check(Node.DefaultFlags=[nf0,nf1,nf2,nf3]);Check(Node.Visible);Check((Node.SortMode=0)and(Node.CalcMode=0)and(Node.DrawState=nil)and(Node.Value9C=0));Check(CoordinateCount=5);for I:=0 to 15 do Check(Node.Matrix^[I]=M[I]);for I:=0 to 4 do begin Check(CoordinateValues[I,0]=V[I].X);Check(CoordinateValues[I,3]=V[I].W);end;
 finally FreeMem(Node.Matrix);for I:=0 to C3TerrainOSWModels.Count-1 do if Events[I].Kind=7 then TObject(Events[I].A).Free;Node.Free;end;
 C3TerrainOSWModels.Reset;Proxy:=C3TerrainNodes.TProxyNode.Create(nil);try Check(Proxy.Flags3C=[nf1]);Check(Proxy.Options=[nf0,nf1,nf2]);Check(Integer(@Proxy.Options)-Integer(Proxy)=$A8);finally FreeMem(Proxy.Matrix);for I:=0 to C3TerrainOSWModels.Count-1 do if Events[I].Kind=7 then TObject(Events[I].A).Free;Proxy.Free;end;
 C3TerrainOSWModels.Reset;P:=C3TerrainDeps.TProxy.Create(nil);A:=C3TerrainMesh.TDefinition.Create;B:=C3TerrainMesh.TDefinition.Create;
 try P.SetDefinition(nil);Check(C3TerrainOSWModels.Count=0);P.SetDefinition(A);Check((P.Definition=A)and(C3TerrainOSWModels.Count=1)and(Events[0].Kind=2));P.SetDefinition(A);Check(C3TerrainOSWModels.Count=1);P.SetDefinition(B);Check((P.Definition=B)and(Events[1].Kind=1)and(Events[1].A=A)and(Events[2].Kind=2)and(Events[2].A=B));P.SetDefinition(nil);Check((P.Definition=nil)and(Events[3].Kind=1));finally P.Free;A.Free;B.Free;end;
end;
procedure DefinitionsAndDetail;
var Store:TDefinitionStore;I,J,N:Integer;D:TDefinitionMethods;R:TObject;Detail:C3TerrainDeps.TDetail;List:TNativeList;Settings:array[0..2]of TDetailSetting;
begin
 C3TerrainOSWModels.Reset;Store:=TDefinitionStore.Create;R:=TObject.Create;try Store.Resource:=R;C3TerrainOSWModels.PatternName:='loaded';N:=0;
 for I:=0 to 112 do if I mod 37=0 then begin Store.Counts[I]:=2;GetMem(Store.Patterns[I],8);for J:=0 to 1 do begin D:=TDefinitionMethods.Create;Store.Patterns[I]^[J]:=D;Inc(N);end;end;
 Store.Initialize;Check(Store.Initialized);Check(C3TerrainOSWModels.Count=N*4);J:=0;for I:=0 to C3TerrainOSWModels.Count-1 do begin case I mod 4 of 0:Check(Events[I].Kind=3);1:Check((Events[I].Kind=4)and(Events[I].B=R));2:Check(Events[I].Kind=6);3:Check(Events[I].Kind=5);end;end;
 for I:=0 to 112 do if Store.Counts[I]>0 then for J:=0 to 1 do Check(Store.Patterns[I]^[J].Name='loaded');
 finally for I:=0 to 112 do if Store.Counts[I]>0 then begin for J:=0 to 1 do Store.Patterns[I]^[J].Free;FreeMem(Store.Patterns[I]);end;R.Free;Store.Free;end;
 Detail:=C3TerrainDeps.TDetail.Create;List:=TNativeList.Create;try Detail.Items:=List;Detail.Refresh;Check((Detail.Bounds.MinX=0)and(Detail.Bounds.MaxYValue=0));GetMem(List.Data,12);List.Count:=3;
 for I:=0 to 2 do begin Settings[I]:=TDetailSetting.Create;List.Data^[I]:=Settings[I];Settings[I].Bounds.MinX:=I-2;Settings[I].Bounds.MinXValue:=10+I;Settings[I].Bounds.MaxX:=I+3;Settings[I].Bounds.MaxXValue:=20+I;Settings[I].Bounds.MinY:=-I;Settings[I].Bounds.MinYValue:=30+I;Settings[I].Bounds.MaxY:=I;Settings[I].Bounds.MaxYValue:=40+I;end;
 Check(Detail.Item(1)=Settings[1]);Detail.Refresh;Check((Detail.Bounds.MinX=-2)and(Detail.Bounds.MinXValue=10));Check((Detail.Bounds.MaxX=5)and(Detail.Bounds.MaxXValue=22));Check((Detail.Bounds.MinY=-2)and(Detail.Bounds.MinYValue=32));Check((Detail.Bounds.MaxY=2)and(Detail.Bounds.MaxYValue=42));Settings[0].SetDistance(-0.5);Check((Settings[0].Bounds.MaxX=-0.5)and(Settings[0].Bounds.MaxXValue=0.25));
 finally for I:=0 to 2 do Settings[I].Free;FreeMem(List.Data);List.Free;Detail.Free;end;
end;
procedure Batches;
var Root:C3TerrainBatches.TCliffBatches;I:Integer;Group:TGroup;Receiver:TReceiver;Texture:TTexture;Before,After:TNotifyEvent;
begin
 C3TerrainOSWModels.Reset;Root:=C3TerrainBatches.TCliffBatches.Create;Receiver:=TReceiver.Create;Texture:=TTexture.Create;FixtureDraws:=TList.Create;Root.Main:=TBucketList.Create;Root.Shadow:=TBucketList.Create;Root.Groups:=TGroups.Create;FixtureMainList:=Root.Main;FixtureShadowList:=Root.Shadow;FixtureMain:=TBucket.Create;FixtureShadow:=TBucket.Create;FixtureMain.Buckets:=TRenderBucket.Create;FixtureShadow.Buckets:=TRenderBucket.Create;NativeGroupClass:=TGroup;FixtureFound:=nil;SetLength(FixtureSources,3);SetLength(FixtureTargets,3);
 for I:=0 to 2 do begin FixtureSources[I]:=TSource.Create;FixtureTargets[I]:=TTarget.Create;FixtureSources[I].Key:=Pointer(I+1);FixtureSources[I].ShadowKey:=Pointer(I+11);end;FixtureSources[1].WithoutTexture:=True;FixtureSources[2].WithoutShadow:=True;Before:=Receiver.Before;After:=Receiver.After;
 try
 Group:=Root.Add(nil,Texture,Before,After,0.5);Check(Group=FixtureCreated);Check(FixtureDraws.Count=5);Check(FixtureCallbackCount=5);Check((FixtureTargets[0].MainDraw.Scale=0.5)and(FixtureTargets[0].ShadowDraw.Scale=0.5));Check((FixtureTargets[1].MainDraw.Scale=0.5)and(FixtureTargets[1].ShadowDraw.Scale=0));Check((FixtureTargets[2].Shadow=nil)and(FixtureTargets[2].ShadowDraw=nil));Check((FixtureCallbacks[0].Code=TMethod(Before).Code)and(FixtureCallbacks[0].Data=Receiver));Check((FixtureCallbacks[1].Code=TMethod(After).Code)and(FixtureCallbacks[1].Data=Receiver));Check(Events[C3TerrainOSWModels.Count-1].Kind=12);FixtureFound:=Group;Check(Root.Add(nil,Texture,Before,After,1)=Group);Check(FixtureDraws.Count=5);Group.Free;
 finally for I:=0 to 2 do begin FixtureSources[I].Free;FixtureTargets[I].Free;end;for I:=0 to FixtureDraws.Count-1 do TObject(FixtureDraws[I]).Free;FixtureDraws.Free;FixtureMain.Buckets.Free;FixtureShadow.Buckets.Free;FixtureMain.Free;FixtureShadow.Free;Root.Main.Free;Root.Shadow.Free;Root.Groups.Free;Root.Free;Receiver.Free;Texture.Free;end;
end;
procedure TextCodecs;
const Offsets:array[0..5]of Cardinal=(0,$3080,$E2080,$3C82080,$FA082080,$82082080);
var I,J:Integer;C:Cardinal;S:AnsiString;W,Expected:WideString;
begin
 for I:=0 to 255 do begin UTF8Trails[I]:=0;if I>=$C0 then UTF8Trails[I]:=1;if I>=$E0 then UTF8Trails[I]:=2;if I>=$F0 then UTF8Trails[I]:=3;if I>=$F8 then UTF8Trails[I]:=4;if I>=$FC then UTF8Trails[I]:=5;end;
 for I:=0 to 5 do UTF8Offsets[I]:=Offsets[I];UTF8BMP:=$FFFF;UTF8Maximum:=$7FFFFFFF;UTF8Replacement:=$FFFD;UTF8Shift:=10;UTF8Base:=$10000;UTF8Mask:=$3FF;UTF8High:=$D800;UTF8Low:=$DC00;
 Check(DecodeUTF8('')='');for I:=0 to $FFFF do if(I<$D800)or(I>$DFFF)then begin Expected:=WideChar(I);S:=UTF8Encode(Expected);Check(DecodeUTF8(S)=Expected);end;
 for J:=0 to 4095 do begin C:=$10000+Cardinal(J)*255;S:=AnsiChar($F0 or(C shr 18))+AnsiChar($80 or((C shr 12)and 63))+AnsiChar($80 or((C shr 6)and 63))+AnsiChar($80 or(C and 63));SetLength(Expected,2);Expected[1]:=WideChar($D800+((C-$10000)shr 10));Expected[2]:=WideChar($DC00+((C-$10000)and $3FF));Check(DecodeUTF8(S)=Expected);end;
 W:=DecodeUTF8(#$C0#$80);Check((Length(W)=1)and(W[1]=#0));W:=DecodeUTF8(#$FF#$BF#$BF#$BF#$BF#$BF);Check((Length(W)=1)and(Ord(W[1])=$FFFD));W:=DecodeUTF8(#$80);Check((Length(W)=1)and(Ord(W[1])=$80));
 Check(StripHex(' #$AA ')='$AA');Check(StripHex(' $#AA ')='#AA');Check(StripHex(' ##AA ')='#AA');Check(StripHex(' # ')='');Check(StripHex('normal')='normal');for I:=0 to 255 do begin S:='#'+AnsiChar(I);if I<=32 then Check(StripHex(S)='')else Check(StripHex(S)=AnsiChar(I));end;
end;
procedure OSWProfiles;
var Root,Items,N:TOwnedNode;Profile:TPlayerProfile;GUI:TGUIControl;Cycles:TCycleCollection;Names:TStrings4;I,J:Integer;Tag:AnsiString;Called,CountBefore:Integer;Flags:Byte;
begin
 Root:=TOwnedNode.CreateOwned(nil,'root');Profile:=TPlayerProfile.Create;GUI:=TGUIControl.Create;Cycles:=TCycleCollection.Create;FixtureCycleItems:=TList.Create;
 for I:=0 to 3 do begin Names[I]:='state'+IntToStr(I);EventNames[I]:='event'+IntToStr(I);CycleOptions[I]:='option'+IntToStr(I);end;PlayerStateNames:=@Names;C3TerrainOSWModels.HitMask:='mask';
 try
 Check(Integer(@Profile.States)-Integer(Profile)=$18);Check(Integer(@Profile.LastGame)-Integer(Profile)=$28);Check(Integer(@Profile.Pingtime)-Integer(Profile)=$38);Check(Integer(@GUI.Events)-Integer(GUI)=$170);Check(Integer(@GUI.Hint)-Integer(GUI)=$17C);Check(Integer(@Cycles.Options)-Integer(Cycles)=$50);Check(Integer(@Cycles.CyclesList)-Integer(Cycles)=$51);C3TerrainOSWModels.Reset;GUI.Save(nil);Check(C3TerrainOSWModels.Count=0);GUI.Events:=$A5;GUI.InheritedName:='parent';GUI.Hint:='one'#13#10'two';GUI.Save(Root);Check(FindNode(Root,'Inherited').Text='parent');Check(FindNode(Root,'HitMask').Text='mask');N:=TOwnedNode(FindNode(Root,'Hint'));Check(N.Items.Count=2);if ExpectedHintPrefix then begin Check(NodeAt(N,0).Text=';one');Check(NodeAt(N,1).Text=';two');end else begin Check(NodeAt(N,0).Text='one');Check(NodeAt(N,1).Text='two');end;
 N:=TOwnedNode(FindNode(Root,'Events'));Flags:=$F0;C3OSWArchive.TNode(Root).ReadSet('Events',EventNames,@Flags,1);Check(Flags=$F5);
 ClearNode(Root);ShortDateFormat:='yyyy-mm-dd';LongTimeFormat:='hh:nn:ss';DateSeparator:='-';TimeSeparator:=':';Profile.Nick:='player';Profile.Country:='UA';Profile.ID:=7;Profile.Score:=-12;Profile.GamesPlayed:=10;Profile.GamesWin:=4;Profile.LastGame:=EncodeDate(2000,1,2)+EncodeTime(3,4,5,0);Profile.Info:='info';Profile.Pingtime:=1/86400;
 Profile.Save(Root);Check(FindNode(Root,'Nick').Text='player');Check(FindNode(Root,'Country').Text='UA');Check(FindNode(Root,'ID').Text='7');Check(FindNode(Root,'Score').Text='-12');Check(FindNode(Root,'GamesPlayed').Text='10');Check(FindNode(Root,'GamesWin').Text='4');Check(FindNode(Root,'LastGame').Text='03:04:05');Check(FindNode(Root,'Info').Text='info');Check(FindNode(Root,'Pingtime').Text='1000');
 for I:=0 to 15 do begin Profile.States:=I;Profile.Save(Root);Flags:=$A0;Root.ReadSet('States',Names,@Flags,1);Check(Flags=($A0 or I));end;
 ClearNode(Root);N:=TOwnedNode.CreateOwned(Root,'CyclesList');N.Text:='true';Items:=TOwnedNode.CreateOwned(Root,'items');TOwnedNode.CreateOwned(Items,'a');TOwnedNode.CreateOwned(Items,'b');Cycles.Options:=[nf0,nf7];Cycles.Flags:=255;C3TerrainOSWModels.Reset;Cycles.Read(Root);Check(Cycles.CyclesList);Check((Cycles.Options=[])and(Cycles.Flags=0));Check(FixtureCycleItems.Count=2);Check(Events[0].Kind=22);Called:=0;for I:=0 to C3TerrainOSWModels.Count-1 do if Events[I].Kind=23 then begin Check(Events[I].B=NodeAt(Items,Called));Inc(Called);end;Check(Called=2);
 N.Text:='false';N:=TOwnedNode.CreateOwned(Root,'Options');TOwnedNode.CreateOwned(N,'option0').Text:='true';TOwnedNode.CreateOwned(N,'option1').Text:='false';Cycles.Options:=[nf1,nf7];Cycles.Flags:=9;C3TerrainOSWModels.Reset;Cycles.Read(Root);Check(not Cycles.CyclesList);Check(Cycles.Options=[nf0,nf7]);Check(Cycles.Flags=9);Check(Events[1].Kind=23);Check(Events[1].A=Cycles);Check(Events[1].B=nil);
 C3TerrainOSWModels.Reset;Cycles.Read(nil);Check((C3TerrainOSWModels.Count=1)and(Events[0].Kind=22));
 finally for I:=0 to FixtureCycleItems.Count-1 do TObject(FixtureCycleItems[I]).Free;FixtureCycleItems.Free;Cycles.Free;GUI.Free;Profile.Free;Root.Free;end;
end;
procedure Errors;
var O:TObject;Caught:Boolean;
begin
 O:=TObject.Create;ReadExceptionClass:=EReadError;FilerExceptionClass:=Exception;C3TerrainOSWModels.ResourceName:=' unsupported archive version ';
 try Caught:=False;try RaiseReadTypeError(O);except on E:EReadError do begin Caught:=True;Check(E.Message='TObject, read type error');end;end;Check(Caught);Caught:=False;try RaiseFilerError(O,7);except on E:Exception do begin Caught:=True;Check(E.Message='TObject unsupported archive version 7');end;end;Check(Caught);finally O.Free;end;
end;
begin
 try
 C3TerrainOSWModels.Enabled:=True;C3TerrainModelState.Enabled:=True;C3OSWProperties.FixtureMode:=True;C3OSWProperties.FixtureFind:=FindNode;C3OSWProperties.FixtureEnsure:=EnsureNode;C3OSWProperties.FixtureCount:=NodeCount;C3OSWProperties.FixtureAt:=NodeAt;C3OSWProperties.FixtureClear:=ClearNode;C3OSWProperties.BooleanCodec:=TBooleanCodec;C3OSWProperties.IntegerCodec:=TIntegerCodec;C3OSWProperties.MultilineBuffer:=TStringList.Create;
 TerrainValues;ConstructorsAndEvents;DefinitionsAndDetail;Batches;TextCodecs;OSWProfiles;Errors;
 C3OSWProperties.MultilineBuffer.Free;Writeln('checks ',Checks,' models ',C3TerrainOSWModels.Calls+C3OSWProperties.FixtureCalls+C3TerrainModelState.Calls);
 except on E:Exception do begin Writeln(E.ClassName,': ',E.Message);Halt(1);end;end;
end.

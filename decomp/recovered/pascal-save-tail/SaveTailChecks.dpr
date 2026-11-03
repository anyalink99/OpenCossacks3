program SaveTailChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,Types,Variants,C3SaveTail,C3TailDescriptors,C3TailTerrain,
 C3SaveReaders,C3ScriptArchive,C3StateHelpers,C3CameraArchive,C3TerrainArchive,C3DescriptorCore;
type
 TCompositeFixture=class(TCompositeTail) Hits:Integer;procedure Refresh;override;end;
 TCameraFixture=class(TCameraViewTail) Hits:Integer;procedure Refresh;override;end;
 TListFixture=class(TSaveList) Hits:Integer;procedure Clear;override;procedure Clear48;override;end;
 TTracksFixture=class(TTrackListsTail) Hits:Integer;procedure Clear;override;end;
 TTrackFixture=class(TTrackList) procedure Clear;override;end;
 TThrowStream=class(TMemoryStream) Calls,FailAt:Integer;function Write(const Buffer;Count:Longint):Longint;override;end;
var Checks,Models:Integer;Objects:array[0..2]of TObject;Track:TTrackFixture;Decal:TDecal;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.Create('Check '+IntToStr(Checks));end;
procedure TCompositeFixture.Refresh;begin Inc(Hits);end;
procedure TCameraFixture.Refresh;begin Inc(Hits);end;
procedure TListFixture.Clear;begin Inc(Hits);end;
procedure TListFixture.Clear48;begin Inc(Hits);end;
procedure TTracksFixture.Clear;begin Inc(Hits);end;
procedure TTrackFixture.Clear;begin end;
function TThrowStream.Write(const Buffer;Count:Longint):Longint;
begin Inc(Calls);if Calls=FailAt then raise EWriteError.Create('owned write failure');Result:=inherited Write(Buffer,Count);end;
function Hook(const Operation:ShortString;Instance:TObject;A,B:Integer):Integer;
begin Inc(Models);Result:=0;
 if Operation='TSaveList.Item' then begin if(A<0)or(A>2)then raise ERangeError.Create('owned index');Result:=Integer(Objects[A]);end
 else if Operation='TTrackLists.AddList'then Result:=Integer(Track)
 else if Operation='TTrackList.Finish'then begin end
 else if Operation='TDecals.Add'then Result:=Integer(Decal)
 else if Operation='TDecal.Load'then begin Check(TStream(A).Position=4);end
 else raise Exception.Create('Unexpected model '+Operation);
end;
procedure Scalars;
var A,B:Integer;C:TCompositeFixture;V:TCameraFixture;
begin
 for A:=0 to 255 do for B:=0 to 255 do Check(Word(PackFlagsTail(A,B))=A+B*256);
 for A:=-32768 to 32767 do Check(Cardinal(PackWordsTail(A,SmallInt(not A)))=(Cardinal(Word(A))or(Cardinal(Word(not A))shl 16)));
 C:=TCompositeFixture.Create;V:=TCameraFixture.Create;
 try
 C.SetA0Tail(-123);Check((C.F0A0=-123)and(C.Hits=1));C.SetA0Tail(-123);Check(C.Hits=2);
 C.SetACTail(456);Check((C.F0AC=456)and(C.Hits=3));C.SetB4Tail(Low(Integer));Check((C.F0B4=Low(Integer))and(C.Hits=4));
 C.SetC0Tail(High(Integer));Check((C.F0C0=High(Integer))and(C.Hits=5));C.SetModeTail(7);Check((C.Mode=7)and(C.Hits=6));C.SetModeTail(7);Check(C.Hits=6);
 V.SetA4Tail(33);Check((V.F0A4=33)and(V.F0A8=33)and(V.Hits=1));V.SetA4Tail(33);Check(V.Hits=1);
 V.SetACTail(-9);Check((V.F0AC=-9)and(V.Hits=2));V.SetACTail(-9);Check(V.Hits=2);
 V.SetB0Tail(True);Check(V.FlagB0 and(V.Hits=3));V.SetB0Tail(True);Check(V.Hits=3);
 V.SetF0Tail(12);Check((V.F0F0=12)and(V.Hits=4));V.SetF0Tail(12);Check(V.Hits=5);
 finally C.Free;V.Free;end;
end;
procedure Views;
var K:TCameraTail;Target:TCameraArchive;P:TPoolTail;S:TScenarioTail;R:TReplayTail;E:TEnvironmentTail;L:TObjectListView;I:Integer;
begin
 K:=TCameraTail.Create;Target:=TCameraArchive.Create;Target.Position:=TCoordinates.Create;K.Target:=Target;
 try Target.Position.Vector.X:=1.25;Target.Position.Vector.Y:=-2.5;Target.Position.Vector.Z:=7.75;
 Check(K.TargetXTail=1.25);Check(K.TargetYTail=7.75);Check(K.TargetZTail=-2.5);
 finally Target.Position.Free;Target.Free;K.Free;end;
 P:=TPoolTail.Create;S:=TScenarioTail.Create;R:=TReplayTail.Create;E:=TEnvironmentTail.Create;L:=TObjectListView.Create;L.Count:=3;P.Items:=L;S.Items:=L;R.Packages:=TSaveList(L);
 try
 for I:=0 to 2 do begin Objects[I]:=TObject.Create;Check(P.ItemTail(I)=Objects[I]);Check(S.ItemTail(I)=Objects[I]);Check(R.PackageTail(I)=Objects[I]);end;
 Check(R.PackageTail(-1)=nil);Check(R.PackageTail(3)=nil);Check(E.ItemTail(0)=nil);
 E.Owner:=TListOwner.Create;E.Owner.Items:=L;Check(E.ItemTail(1)=Objects[1]);Check(E.ItemTail(-1)=nil);Check(E.ItemTail(3)=nil);
 try P.ItemTail(3);Check(False);except on ERangeError do Check(True);end;
 finally for I:=0 to 2 do Objects[I].Free;E.Owner.Free;E.Free;P.Free;S.Free;R.Free;L.Free;end;
end;
procedure Loads;
var T:TTracksFixture;D:TDecalsTail;L:TListFixture;M:TMemoryStream;A:TStreamArg;N,I,Z:Integer;
begin
 T:=TTracksFixture.Create;D:=TDecalsTail.Create;L:=TListFixture.Create;Track:=TTrackFixture.Create;Decal:=TDecal.Create;D.Items:=L;M:=TMemoryStream.Create;A.Value:=M;
 try
 A.Value:=nil;T.LoadTail(A);Check(T.Hits=0);A.Value:=M;
 for N:=-1 to 2 do begin M.Clear;M.WriteBuffer(N,4);for I:=1 to N do begin Z:=100+I;M.WriteBuffer(Z,4);Z:=0;M.WriteBuffer(Z,4);M.Seek(16,soCurrent);end;Z:=771;M.WriteBuffer(Z,4);M.Position:=0;
 T.LoadTail(A);Check(T.Value1C=771);Check(M.Position=M.Size);end;
 Check(T.Hits=4);
 M.Clear;N:=2;M.WriteBuffer(N,4);Z:=-919;M.WriteBuffer(Z,4);M.Position:=0;D.LoadTail(A);Check(D.Value1C=-919);Check(L.Hits=1);Check(M.Position=8);
 M.Clear;N:=-1;M.WriteBuffer(N,4);Z:=55;M.WriteBuffer(Z,4);M.Position:=0;D.LoadTail(A);Check(D.Value1C=55);Check(L.Hits=2);
 finally M.Free;Track.Free;Decal.Free;T.Free;D.Free;L.Free;end;
end;
procedure Terrain;
var T:TDataTail;G:TTerrainTail;M:TThrowStream;A:TStreamArg;Tile:TTile;Default:TTile;X,Y,I:Integer;Bytes:array[0..60]of Byte;
begin
 T:=TDataTail.Create;G:=TTerrainTail.Create;M:=TThrowStream.Create;T.Width:=1;T.Height:=1;
 GetMem(T.Heights,8);GetMem(T.Tiles,4);GetMem(T.Cells,4);
 for X:=0 to 1 do begin GetMem(T.Heights^[X],8);for Y:=0 to 1 do T.Heights^[X]^[Y]:=11+X*22+Y*11;end;
 GetMem(T.Tiles^[0],24);GetMem(T.Cells^[0],13);
 for I:=0 to 5 do T.Tiles^[0]^[0].Data[I]:=101+I;
 T.Cells^[0]^[0].A:=201;T.Cells^[0]^[0].B:=202;T.Cells^[0]^[0].C:=203;T.Cells^[0]^[0].Dirty:=True;
 A.Value:=M;
 try
 T.SaveTail(A);Check(M.Size=61);Check(not T.Cells^[0]^[0].Dirty);M.Position:=0;M.ReadBuffer(Bytes,61);
 Check(PInteger(@Bytes[0])^=1);Check(PInteger(@Bytes[4])^=1);Check(PInteger(@Bytes[8])^=11);Check(PInteger(@Bytes[12])^=22);Check(PInteger(@Bytes[16])^=33);Check(PInteger(@Bytes[20])^=44);
 for I:=0 to 5 do Check(PInteger(@Bytes[24+4*I])^=101+I);Check(PInteger(@Bytes[48])^=201);Check(PInteger(@Bytes[52])^=202);Check(PInteger(@Bytes[56])^=203);Check(Bytes[60]=0);
 M.Clear;M.Calls:=0;M.FailAt:=8;T.Cells^[0]^[0].Dirty:=True;try T.SaveTail(A);Check(False);except on EWriteError do Check(True);end;Check(not T.Cells^[0]^[0].Dirty);Check(M.Size=48);
 G.Width:=1;G.Height:=1;G.Tiles:=T.Tiles;FillChar(Default,24,$A7);TailDefaultTile:=@Default;Tile:=G.TileTail(0,0);Check(CompareMem(@Tile,@T.Tiles^[0]^[0],24));Tile:=G.TileTail(-1,0);Check(CompareMem(@Tile,@Default,24));Tile:=G.TileTail(0,1);Check(CompareMem(@Tile,@Default,24));
 finally for X:=0 to 1 do FreeMem(T.Heights^[X]);FreeMem(T.Heights);FreeMem(T.Tiles^[0]);FreeMem(T.Tiles);FreeMem(T.Cells^[0]);FreeMem(T.Cells);T.Free;G.Free;M.Free;TailDefaultTile:=nil;end;
end;
procedure Descriptors;
var V:TVariableTail;C:TConstantTail;K:TType;P:TPoint;I:Integer;Value:Variant;Owner:TBase;
begin
 DescriptorModels:=True;K:=TType(TType.NewInstance);Owner:=TBase(TBase.NewInstance);C:=TConstantTail(TConstantTail.NewInstance);
 try
 P.X:=-17;P.Y:=High(Integer);for I:=0 to 1 do begin if I=0then V:=TVariableTail.CreateTail('owned',[],Owner,K,8,P)else V:=TVariableTail.CreateTail('owned',[4],Owner,K,8,P);
 Check(V.Name='owned');Check(V.Owner=Owner);Check(V.ValueType=K);Check(V.Tag=8+I);Check((V.Position.X=P.X)and(V.Position.Y=P.Y));V.Free;end;
 C.ValueType:=K;K.Kind:=2;Value:=17;C.SetValueTail(Value);Check((C.IntegerValue=17)and(C.FloatValue=17)and C.BooleanValue and(C.TextValue='17')and(C.VariantValue=17));
 K.Kind:=3;Value:=2.5;C.SetValueTail(Value);Check((C.IntegerValue=2)and(C.FloatValue=2.5)and C.BooleanValue);
 K.Kind:=5;Value:=True;C.SetValueTail(Value);Check(C.BooleanValue);Value:=False;C.SetValueTail(Value);Check(not C.BooleanValue);
 K.Kind:=4;Value:='payload';C.SetValueTail(Value);Check((C.TextValue='payload')and(C.IntegerValue=0)and(C.FloatValue=0)and not C.BooleanValue);
 K.Kind:=2;Value:='invalid integer';try C.SetValueTail(Value);Check(False);except on EVariantError do Check(True);end;Check(C.TextValue='invalid integer');
 finally C.Free;K.Free;Owner.Free;end;
end;
procedure LibraryBoundary;
var L:TLibraryTail;B:TBinaryArg;
begin L:=TLibraryTail.Create;TailDocumentClass:=TParserDocument;B.Value:=False;try
 try L.SaveTail(nil,B);Check(False);except on E:Exception do Check(Pos('Retained native',E.Message)>0);end;
 finally L.Free;end;end;
begin Check(SizeOf(TStreamArg)=4);Check(SizeOf(TBinaryArg)=1);Check(SizeOf(TPoint)=8);Check(TVariableTail.InstanceSize=40);Check(TConstantTail.InstanceSize=64);Check(SizeOf(TTile)=24);Check(SizeOf(TCell)=13);SaveFixtureHook:=Hook;Scalars;Views;Loads;Terrain;Descriptors;LibraryBoundary;Writeln('checks ',Checks,' models ',Models);end.

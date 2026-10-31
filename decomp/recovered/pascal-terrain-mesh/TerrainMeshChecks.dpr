program TerrainMeshChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,Math,C3TerrainMesh,C3TerrainModelState;
const ExpectedMeshFlag=True;
var Checks:Integer;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.CreateFmt('Check %d failed',[Checks]);end;
type TRoot=class(TSceneRoot)
 procedure Attach(Child:TObject);override;
 procedure Remove(Child:TObject;FreeObject:Boolean);override;
end;
procedure TRoot.Attach(Child:TObject);begin Inc(AttachCalls);end;
procedure TRoot.Remove(Child:TObject;FreeObject:Boolean);begin Check(not FreeObject);Inc(RemoveCalls);end;
procedure CellChecks;
var C:TCell;R:TCellRecord;I,J,K,L,N,Lo,Hi,A,B:Integer;S:AnsiString;P:TPoint;
begin
 Check(SizeOf(TCell)=13);Check(SizeOf(TCellRecord)=13);Check(SizeOf(TLevels)=4);Check(SizeOf(TPoint)=8);Check(SizeOf(TVector4)=16);
 Check(Integer(@C.Flags)-Integer(@C)=4);Check(Integer(@C.Material)-Integer(@C)=8);Check(Integer(@C.Variant)-Integer(@C)=9);
 Check(Integer(@C.ReservedA)-Integer(@C)=10);Check(Integer(@C.ReservedB)-Integer(@C)=11);Check(Integer(@C.Dirty)-Integer(@C)=12);
 for I:=-128 to 127 do begin
  FillChar(C,SizeOf(C),0);for A:=0 to 1 do for B:=0 to 1 do C.Levels[A,B]:=I;
  Check(C.MinLevel=I);Check(C.MaxLevel=I);Check(C.Height=I);C.Normalize;
  for A:=0 to 1 do for B:=0 to 1 do Check(C.Levels[A,B]=0);
 end;
 for I:=-2 to 2 do for J:=-2 to 2 do for K:=-2 to 2 do for L:=-2 to 2 do begin
  C.Levels[0,0]:=I;C.Levels[0,1]:=J;C.Levels[1,0]:=K;C.Levels[1,1]:=L;
  Lo:=Min(Min(I,J),Min(K,L));Hi:=Max(Max(I,J),Max(K,L));
  Check(C.MinLevel=Lo);Check(C.MaxLevel=Hi);Check(C.Flat=(Hi=0));C.Normalize;
  Check(C.Levels[0,0]=I-Lo);Check(C.Levels[0,1]=J-Lo);Check(C.Levels[1,0]=K-Lo);Check(C.Levels[1,1]=L-Lo);
 end;
 for I:=0 to 80 do begin
  N:=I;S:='AAAA';for J:=4 downto 1 do begin S[J]:=AnsiChar(Ord('A')+N mod 3);N:=N div 3;end;
  Check(PatternIndex(S)=I);Check(PatternIndex(AnsiLowerCase(S))=I);Check(PatternIndex(S+'0')=I);
 end;
 Check(PatternIndex('')=-1);Check(PatternIndex('ABXQ')=-1);Check(PatternIndex('ABC')=-1);
 Check(PatternIndex('AHCA')=81+SpecialResult);Check(SpecialPattern('AHCA'));Check(not SpecialPattern('abca'));
 Check(FlatPattern4('AAAA'));Check(not FlatPattern4('ABCA'));Check(not FlatPattern4('HHHH'));
 Check(not FlatPattern('AAAA'));Check(FlatPattern(#4#4#4#4));
 C.Levels[0,0]:=0;C.Levels[0,1]:=1;C.Levels[1,0]:=2;C.Levels[1,1]:=0;Check(CellPattern(C.Levels)='ACBA');
 for I:=0 to 255 do begin C.Flags[0,0]:=I;C.Flags[0,1]:=I;C.Flags[1,0]:=I;C.Flags[1,1]:=I;Check(C.CountFlag(I)=4);Check(C.CountFlag(Byte(I+1))=0);end;
end;
function Grid:THeightGrid;
var X,Y:Integer;
begin Result:=THeightGrid.Create;Result.Width:=1;Result.Height:=1;SetLength(Result.Values,2,2);end;
procedure GridChecks;
var A,B:THeightGrid;D:TTerrainData;R:TTerrainRender;T:TTerrainArchive;I,J,K,N:Integer;V:Single;
begin
 A:=Grid;B:=Grid;
 try
  for I:=0 to 1 do for J:=0 to 1 do begin A.Values[I,J]:=I*10+J;B.Values[I,J]:=100+I*10+J;end;
  N:=HeightChanges;Check(A.HeightAt(-1,0)=0);Check(A.HeightAt(2,0)=0);A.SetHeight(-1,0,123);Check(HeightChanges=N);
  JoinHorizontal(A,B);Check(A.Values[0,1]=55.5);Check(B.Values[0,0]=55.5);Check(A.Values[1,1]=56.75);Check(B.Values[1,0]=56.75);Check(HeightChanges=N+4);
  for I:=0 to 1 do for J:=0 to 1 do begin A.Values[I,J]:=I*10+J;B.Values[I,J]:=100+I*10+J;end;
  JoinVertical(A,B);Check(A.Values[1,0]=55);Check(B.Values[0,0]=55);Check(A.Values[1,1]=55.5);Check(B.Values[0,1]=55.5);
 finally A.Free;B.Free;end;
 D:=TTerrainData.Create;T:=TTerrainArchive.Create;R:=TTerrainRender.Create;
 try
  D.Width:=2;D.Height:=2;SetLength(D.Heights,3,3);for I:=0 to 2 do for J:=0 to 2 do D.Heights[I,J]:=I*10+J;
  T.Data:=D;R.Archive:=nil;N:=HeightChanges;R.RebuildMesh;Check(HeightChanges=N);R.Archive:=T;
  for K:=0 to 7 do begin R.Layers[K]:=THeightGrid.Create;R.Layers[K].Width:=2;R.Layers[K].Height:=2;SetLength(R.Layers[K].Values,3,3);end;
  R.RebuildMesh;Check(R.FlagF0=ExpectedMeshFlag);Check(R.Layers[0].HeightAt(2,2)=2);Check(R.Layers[2].HeightAt(2,0)=22);Check(R.Layers[7].HeightAt(0,0)=20);Check(R.Layers[5].HeightAt(0,2)=0);
  for I:=0 to 2 do begin Check(R.Layers[1].HeightAt(2,I)=I*10+2);Check(R.Layers[6].HeightAt(0,I)=I*10);Check(R.Layers[3].HeightAt(I,2)=2-I);Check(R.Layers[4].HeightAt(I,0)=22-I);end;
 finally for K:=0 to 7 do R.Layers[K].Free;R.Free;T.Free;D.Free;end;
end;
procedure SceneChecks;
var T:TTerrainArchive;D:TTerrainData;Root:TRoot;Z:TVector4;Template:TDefinitionTemplate;Mat:TMaterial;Tex:TTexture;I,J,N:Integer;A,B:TPoint;
begin
 FixtureBatches:=TList.Create;FixtureLibrary:=TDefinitionLibrary.Create;FixtureDefinition:=TDefinition.Create;
 Template:=TDefinitionTemplate.Create;Mat:=TMaterial.Create;Tex:=TTexture.Create;
 T:=TTerrainArchive.Create;D:=TTerrainData.Create;Root:=TRoot.Create;
 try
  FillChar(Z,SizeOf(Z),0);EmptyVector:=@Z;NativeProxyClass:=TProxy;NativeWaterClass:=TWater;
  Template.Material:=Mat;Mat.Texture:=Tex;Tex.Width:=64;FixtureDefinition.Template:=Template;FixtureDefinition.Name:='ABCA';FixtureDefinition.Shape.X:=1;FixtureDefinition.UseCount:=2;
  FixtureLibrary.Initialized:=True;for I:=0 to 127 do FixtureLibrary.Counts[I]:=1;
  T.Base:=TMaterialLibraries.Create;T.Base.Default:=FixtureLibrary;T.Root:=Root;T.WaterHandler:=TWaterHandler.Create;T.Detail:=TDetail.Create;
  Root.WaterBatches:=TWaterBatches.Create;Root.CliffBatches:=TCliffBatches.Create;
  D.Width:=2;D.Height:=2;T.Width:=2;T.Height:=2;T.Data:=D;
  SetLength(D.Heights,3,3);SetLength(D.Cells,2,2);SetLength(D.Cliffs,2,2);SetLength(D.Waters,2,2);
  Check(Integer(@D.Cliffs)-Integer(D)=$30);Check(Integer(@D.Waters)-Integer(D)=$34);Check(Integer(@T.Root)-Integer(T)=$DC);
  Check(Integer(@FixtureDefinition.Shape)-Integer(FixtureDefinition)=$C8);Check(Integer(@FixtureDefinition.Name)-Integer(FixtureDefinition)=$F0);Check(Integer(@FixtureDefinition.UseCount)-Integer(FixtureDefinition)=$FC);
  for I:=0 to 2 do for J:=0 to 2 do D.Heights[I,J]:=I*10+J;
  for I:=0 to 1 do for J:=0 to 1 do begin D.Cells[I,J].Material:=0;D.Cells[I,J].ReservedA:=-1;D.Cells[I,J].ReservedB:=3;D.Cells[I,J].Levels[0,1]:=1;D.Cells[I,J].Levels[1,0]:=2;D.Cells[I,J].Dirty:=True;end;
  Check(D.MaterialAt(-1,0)=-1);Check(D.MaterialAt(0,0)=0);D.Cells[0,0].Material:=-1;Check(D.MaterialAt(0,0)=-1);D.Cells[0,0].Material:=0;
  D.Cells[0,0].Flags[0,0]:=1;D.Cells[0,0].Flags[1,0]:=1;Check(D.SplitCell(0,0,A,B));Check((A.X=0)and(A.Y=0));Check((B.X=1)and(B.Y=0));
  CompatibleResult:=False;Check(not D.SplitCell(0,0,A,B));CompatibleResult:=True;FillChar(D.Cells[0,0].Flags,4,1);
  N:=NativeCtorCalls;T.UpdateCell(0,0);Check(NativeCtorCalls=N+1);Check(D.CliffAt(0,0)<>nil);Check(not D.Cells[0,0].Dirty);Check(D.CliffAt(0,0).Definition=FixtureDefinition);Check(D.CliffAt(0,0).Position.ModelVector.X=-1);Check(T.Detail.CurrentSize=64);
  N:=NativeCtorCalls;T.UpdateCell(0,0);Check(NativeCtorCalls=N);
  D.Cells[0,0].Dirty:=True;D.Cells[0,0].ReservedA:=0;FixtureDefinition.UseCount:=2;T.RebuildCliffs(0,0);
  Check(D.CliffAt(0,0)<>nil);Check(D.WaterAt(0,0)<>nil);Check(D.WaterAt(0,0).Terrain=T);Check(D.WaterAt(0,0).Position.ModelVector.Y=3);Check(not D.Cells[0,0].Dirty);
  Check(nf3 in D.CliffAt(0,0).Flags3C);Check(nf0 in D.WaterAt(0,0).Flags3C);Check(AttachCalls>0);Check(RemoveCalls>0);
  N:=NativeCtorCalls;T.UpdateCell(-1,0);T.RebuildCliffs(2,0);Check(NativeCtorCalls=N);
 finally
  for I:=0 to 1 do for J:=0 to 1 do begin D.Cliffs[I,J].Free;D.Waters[I,J].Free;end;
  Root.WaterBatches.Free;Root.CliffBatches.Free;Root.Free;T.Base.Free;T.WaterHandler.Free;T.Detail.Free;T.Free;D.Free;
  for I:=0 to FixtureBatches.Count-1 do TObject(FixtureBatches[I]).Free;FixtureBatches.Free;
  FixtureDefinition.Free;FixtureLibrary.Free;Template.Free;Mat.Free;Tex.Free;
 end;
end;
begin
 try Enabled:=True;CellChecks;GridChecks;SceneChecks;WriteLn('checks ',Checks,' models ',Calls);
 except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;
end.

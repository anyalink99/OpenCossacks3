program MeshChecks;
{$APPTYPE CONSOLE}
uses SysUtils,Classes,C3MeshNative,C3MeshSlots,C3MeshGeometry,C3MeshGL,C3MeshDerived;
const ExpectedSecondaryUV=1;ExpectedPrimaryUV=2;
type
 TTestMesh=class(TMeshObject)
  procedure PrepareGeometry;override;procedure RenderGeometry;override;procedure V60;override;
 end;
 TGroup=class(TTexturedFaceGroupView)
  function TriangleCount:Integer;override;
  procedure TriangleTexCoords(Index:Integer;var A,B,C:TAffineVector);override;
  procedure TriangleNormals(Index:Integer;var A,B,C:TAffineVector);override;
 end;
 TReader=class(TVirtualReader)
  Values:array[0..63]of Integer;Used,Pos:Integer;Text:AnsiString;Flag:Boolean;Raw:Byte;
  procedure Read(var Buffer;Count:Integer);override;
  function ReadInteger:Integer;override;function ReadBoolean:Boolean;override;function ReadString:AnsiString;override;
  function NextValue:Integer;override;
  procedure Put(Value:Integer);
 end;
 TWriter=class(TVirtualWriter)
  Events:AnsiString;Ints:array[0..63]of Integer;N:Integer;Text:AnsiString;Flag:Boolean;Raw:Byte;
  procedure Write(const Buffer;Count:Integer);override;procedure WriteInteger(Value:Integer);override;
  procedure WriteBoolean(Value:Boolean);override;procedure WriteString(const Value:AnsiString);override;
 end;
 TGLCall=record Op,A,B,C:Integer;Data:Pointer;end;
var Checks,GLCount,GLFault,ChildCount,ChildFault,DerivedCount,DerivedFault:Integer;
 GLCalls:array[0..511]of TGLCall;ReadList:TPersistentObjectList;ChildLog:array[0..63]of TObject;
 LastDerivedOp,LastA,LastB:Integer;LastFactor:Single;LastDerived:TObject;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.CreateFmt('Check %d failed',[Checks]);end;
procedure Near(A,B:Single);begin Check(Abs(A-B)<0.00002);end;
function Vec(X,Y,Z:Single):TAffineVector;begin Result[0]:=X;Result[1]:=Y;Result[2]:=Z;end;
procedure Same(const A,B:TAffineVector);var K:Integer;begin for K:=0 to 2 do Near(A[K],B[K]);end;
procedure TTestMesh.PrepareGeometry;begin end;procedure TTestMesh.RenderGeometry;begin end;procedure TTestMesh.V60;begin end;
function TGroup.TriangleCount:Integer;
begin case Mode of fgmmTriangles,fgmmFlatTriangles:Result:=VertexIndices.Count div 3;
 fgmmTriangleStrip,fgmmTriangleFan:Result:=VertexIndices.Count-2;
 fgmmQuads:Result:=(VertexIndices.Count div 4)*2;else Result:=0;end;if Result<0 then Result:=0;end;
procedure TGroup.TriangleTexCoords(Index:Integer;var A,B,C:TAffineVector);
begin A:=Vec(10+Index,20,30);B:=Vec(11+Index,21,31);C:=Vec(12+Index,22,32);end;
procedure TGroup.TriangleNormals(Index:Integer;var A,B,C:TAffineVector);
begin A:=Vec(40+Index,50,60);B:=Vec(41+Index,51,61);C:=Vec(42+Index,52,62);end;
procedure TReader.Put(Value:Integer);begin Values[Used]:=Value;Inc(Used);end;
function TReader.ReadInteger:Integer;begin Check(Pos<Used);Result:=Values[Pos];Inc(Pos);end;
function TReader.ReadBoolean:Boolean;begin Result:=Flag;end;
function TReader.ReadString:AnsiString;begin Result:=Text;end;
function TReader.NextValue:Integer;begin Result:=0;end;
procedure TReader.Read(var Buffer;Count:Integer);begin Check(Count=1);Move(Raw,Buffer,Count);end;
procedure TWriter.WriteInteger(Value:Integer);begin Events:=Events+'I';Ints[N]:=Value;Inc(N);end;
procedure TWriter.WriteBoolean(Value:Boolean);begin Events:=Events+'B';Flag:=Value;end;
procedure TWriter.WriteString(const Value:AnsiString);begin Events:=Events+'S';Text:=Value;end;
procedure TWriter.Write(const Buffer;Count:Integer);begin Check(Count=1);Events:=Events+'R';Move(Buffer,Raw,1);end;
procedure ChildHook(IsRead:Boolean;Instance:TObject;Filer:TObject);
begin
 Check(ChildCount<Length(ChildLog));ChildLog[ChildCount]:=Instance;Inc(ChildCount);
 if not IsRead then TWriter(Filer).Events:=TWriter(Filer).Events+'C';
 if IsRead and(Instance=ReadList)then begin end;
 if(ChildFault>0)and(ChildCount=ChildFault)then raise Exception.Create('Child fault');
end;
procedure DerivedHook(Operation:Integer;Instance:TObject;A,B:Integer;Factor:Single);
begin Inc(DerivedCount);LastDerivedOp:=Operation;LastDerived:=Instance;LastA:=A;LastB:=B;LastFactor:=Factor;
 if(DerivedFault>0)and(DerivedCount=DerivedFault)then raise Exception.Create('Derived fault');end;
procedure GLHook(Operation,A,B,C:Integer;Data:Pointer);
begin Check(GLCount<Length(GLCalls));GLCalls[GLCount].Op:=Operation;GLCalls[GLCount].A:=A;
 GLCalls[GLCount].B:=B;GLCalls[GLCount].C:=C;GLCalls[GLCount].Data:=Data;Inc(GLCount);
 if(GLFault>0)and(GLCount=GLFault)then raise Exception.Create('GL fixture fault');end;
function Calls(Op:Integer):Integer;var I:Integer;begin Result:=0;for I:=0 to GLCount-1 do if GLCalls[I].Op=Op then Inc(Result);end;
procedure DefaultsAndBounds;
var M:TTestMesh;L:TMeshObjectList;V,CopyV:TAffineVectorList;I,J,K:Integer;A,B,D,Sum:TAffineVector;N:Integer;
begin
 L:=TMeshObjectList.CreateOwned(nil);M:=TTestMesh.CreateOwned(L);V:=TAffineVectorList.Create;
 try
  Check(L.Count=1);Check(L[0]=M);Check(M.FOwner=L);Check(M.FMode=momTriangles);
  Check(M.FVisible);Check(M.FPrimaryUV=ExpectedPrimaryUV);Check(M.FSecondaryUV=ExpectedSecondaryUV);
  Check(TBaseMeshObject.InstanceSize=48);Check(TMeshObject.InstanceSize=96);Check(TMeshObjectList.InstanceSize=44);
  Check(Integer(@M.FName)-Integer(M)=8);Check(Integer(@M.FMin)-Integer(M)=24);
  Check(Integer(@M.FExtraTexCoords)-Integer(M)=76);Check(Integer(@M.FNativeFlag)-Integer(M)=92);
  M.NativeInterfaceSlot:=Pointer($12345678);
  for I:=0 to 23 do begin
   V.Count:=I;for J:=0 to I-1 do V[J]:=Vec(J*2-I,J mod 5,-J*3);
   M.SetVertices(V);M.SetNormals(V);Check(M.FNormals.Count=I);Check(M.FVertices<>V);Check(M.FVertices.Count=I);
   for J:=0 to I-1 do Same(M.FVertices[J],V[J]);
   M.GetExtents(A,B);L.GetExtents(D,Sum);
   if I=0 then begin Same(A,NullVector);Same(B,NullVector);end
   else for K:=0 to 2 do begin
    for J:=0 to I-1 do begin Check(V[J][K]>=A[K]);Check(V[J][K]<=B[K]);end;
    Same(A,D);Same(B,Sum);
   end;
   M.FMin:=NullVector;M.FMax:=NullVector;M.EnsureExtents;Same(M.FMin,A);Same(M.FMax,B);
   Sum:=NullVector;N:=7;M.ContributeToBarycenter(Sum,N);Check(N=I+7);
   for K:=0 to 2 do begin D[K]:=0;for J:=0 to I-1 do D[K]:=D[K]+V[J][K];end;Same(Sum,D);
   if I>0 then begin Check(M.PointInObject(A));Check(M.PointInObject(B));D:=B;D[0]:=D[0]+1;Check(not M.PointInObject(D));end;
   CopyV:=M.ExtractTriangles;
   try if I mod 3=0 then begin Check(CopyV.Count=I);for J:=0 to I-1 do Same(CopyV[J],V[J]);end else Check(CopyV.Count=0);
   finally CopyV.Free;end;
   for K:=0 to 1 do begin M.FMode:=TMeshObjectMode(K);if K=0 then Check(M.TriangleCount=I div 3)else Check(M.TriangleCount=I-2+(Ord(I<2)*(2-I)));
    Check(L.TriangleCount=M.TriangleCount);end;M.FMode:=momTriangles;
  end;
  for I:=0 to 9 do begin K:=M.FExtraTexCoords.Count;V.Assign(M.ExtraTexCoords(I));
   if I>K-1 then Check(M.FExtraTexCoords.Count=I+2)else Check(M.FExtraTexCoords.Count=K);
   Check(M.ExtraTexCoords(I)=M.FExtraTexCoords[I]);
  end;
  M.SetPrimaryUV(7);M.SetSecondaryUV(8);Check(M.GetPrimaryTexCoords=M.ExtraTexCoords(7));Check(M.GetSecondaryTexCoords=M.ExtraTexCoords(8));
  L.SetSecondaryUV(9);Check(M.FSecondaryUV=9);
  M.PrepareMaterialLibraryCache(nil);M.DropMaterialLibraryCache;L.PrepareMaterialLibraryCache(nil);L.DropMaterialLibraryCache;
  M.Clear;Check(M.FVertices.Count=0);Check(M.FNormals.Count=0);Check(M.FTexCoords.Count=0);Check(M.FColors.Count=0);Check(M.FLightMapTexCoords.Count=0);
  for I:=0 to M.FExtraTexCoords.Count-1 do Check(M.ExtraTexCoords(I).Count=0);
  Check(M.NativeInterfaceSlot=Pointer($12345678));
 finally V.Free;M.Free;Check(L.Count=0);L.Free;end;
end;
procedure ColorsAndEmpty;
var M:TTestMesh;C:TVectorList;I:Integer;L:TMeshObjectList;A,B:TAffineVector;
begin M:=TTestMesh.Create;C:=TVectorList.Create;L:=TMeshObjectList.CreateOwned(nil);
try C.Count:=4;for I:=0 to 63 do PByteArray(C.List)[I]:=Byte(I*7+3);
M.SetColors(C);Check(M.FColors.Count=4);Check(M.FColors<>C);
for I:=0 to 63 do Check(PByteArray(M.FColors.List)[I]=Byte(I*7+3));
Check(L.MorphTargetCount=0);Check(L.SkinVertexCount=0);Check(L.TriangleCount=0);
L.GetExtents(A,B);for I:=0 to 2 do begin Check(A[I]>1e29);Check(B[I]<-1e29);end;
finally M.Free;C.Free;L.Free;end;end;
procedure Normals;
var M:TTestMesh;Indices,OutIndices:TIntegerList;I,J,K,Mode,Shared:Integer;A:TAffineVector;
begin
 for Mode:=0 to 1 do for Shared:=0 to 1 do for K:=0 to 15 do begin
  M:=TTestMesh.Create;Indices:=TIntegerList.Create;OutIndices:=TIntegerList.Create;
  try
   M.FVertices.Count:=4;M.FVertices[0]:=Vec(0,0,0);M.FVertices[1]:=Vec(K+1,0,0);
   M.FVertices[2]:=Vec(0,K+2,0);M.FVertices[3]:=Vec(K+1,K+2,0);
   if Mode=0 then begin Indices.Add(0);Indices.Add(1);Indices.Add(2);Indices.Add(2);Indices.Add(1);Indices.Add(3);end
   else begin Indices.Add(0);Indices.Add(1);Indices.Add(2);Indices.Add(3);end;
   if Shared=0 then M.BuildNormals(Indices,TMeshObjectMode(Mode))
   else begin M.FNormals.Add(Vec(7,8,9));OutIndices.Add(99);M.BuildNormals(Indices,TMeshObjectMode(Mode),OutIndices);end;
   Check(M.FNormals.Count=4+Shared);
   if Shared=1 then begin Same(M.FNormals[0],Vec(7,8,9));Check(OutIndices.Count=7);Check(OutIndices[0]=99);
    for I:=1 to OutIndices.Count-1 do Check((OutIndices[I]>=1)and(OutIndices[I]<=4));end;
   for I:=Shared to M.FNormals.Count-1 do Same(M.FNormals[I],Vec(0,0,1));
   A:=Vec(1,2,3);M.Translate(A);for I:=0 to 3 do Check(M.FVertices[I][2]=3);
  finally OutIndices.Free;Indices.Free;M.Free;end;
 end;
end;
function ExpectedIndex(Mode,Tri,Corner:Integer):Integer;
const Quad:array[0..5]of Integer=(0,1,2,0,2,3);
begin case Mode of
 0,2:Result:=Tri*3+Corner;
 1:Result:=Tri+Corner;
 3:if Corner=0 then Result:=0 else Result:=Tri+Corner;
 4:Result:=(Tri div 2)*4+Quad[(Tri mod 2)*3+Corner];
 else Result:=0;end;
end;
procedure TriangleChannels;
var M:TTestMesh;G:TGroup;Data,Accum:TAffineVectorList;Mode,I,J,K,T,N,Idx:Integer;A,B,C:TAffineVector;
 Expected:array[0..15]of TAffineVector;Values:array[0..2]of TAffineVector;
begin
 for Mode:=0 to 4 do begin
  M:=TTestMesh.Create;G:=TGroup.Create;G.VertexIndices:=TIntegerList.Create;
  Data:=TAffineVectorList.Create;Accum:=TAffineVectorList.Create;
  try
   Data.Count:=16;Accum.Count:=16;for I:=0 to 15 do begin Data[I]:=Vec(2*I+1,3*I+2,5*I-3);Expected[I]:=NullVector;end;
   G.Mode:=TFaceGroupMode(Mode);N:=8;if Mode in[0,2]then N:=6;
   for I:=0 to N-1 do G.VertexIndices.Add((I*3+1)mod 16);
   M.FFaceGroups.Add(G);M.FMode:=momFaceGroups;
   Check(M.TriangleCount=G.TriangleCount);
   for T:=0 to G.TriangleCount-1 do begin
    M.GetTriangleData(T,Data,A,B,C);Same(A,Data[G.VertexIndices[ExpectedIndex(Mode,T,0)]]);
    Same(B,Data[G.VertexIndices[ExpectedIndex(Mode,T,1)]]);Same(C,Data[G.VertexIndices[ExpectedIndex(Mode,T,2)]]);
    M.GetTriangleTexCoords(T,A,B,C);Same(A,Vec(10+T,20,30));Same(B,Vec(11+T,21,31));Same(C,Vec(12+T,22,32));
    M.GetTriangleNormals(T,A,B,C);Same(A,Vec(40+T,50,60));Same(B,Vec(41+T,51,61));Same(C,Vec(42+T,52,62));
    Values[0]:=Vec(T+1,2,3);Values[1]:=Vec(T+4,5,6);Values[2]:=Vec(T+7,8,9);
    M.AccumulateTriangleData(T,Accum,Values[0],Values[1],Values[2]);
    for K:=0 to 2 do begin Idx:=G.VertexIndices[ExpectedIndex(Mode,T,K)];for J:=0 to 2 do Expected[Idx][J]:=Expected[Idx][J]+Values[K][J];end;
   end;
   for I:=0 to 15 do Same(Accum[I],Expected[I]);
   A:=Vec(100,200,300);B:=A;C:=A;M.GetTriangleData(G.TriangleCount,Data,A,B,C);Same(A,Vec(100,200,300));Same(B,A);Same(C,A);
  finally M.FFaceGroups.Clear;G.VertexIndices.Free;G.Free;Data.Free;Accum.Free;M.Free;end;
 end;
end;
procedure TangentPlane;
var M:TTestMesh;I,B,T:Integer;A:TAffineVector;
begin for B:=0 to 1 do for T:=0 to 1 do begin M:=TTestMesh.Create;
 try M.FVertices.Add(Vec(0,0,0));M.FVertices.Add(Vec(1,0,0));M.FVertices.Add(Vec(0,1,0));
  for I:=0 to 2 do M.FNormals.Add(Vec(0,0,1));
  M.FTexCoords.Assign(M.FVertices);M.BuildTangentSpace(B<>0,T<>0);
  if B<>0 then begin Check(M.GetPrimaryTexCoords.Count=3);for I:=0 to 2 do Same(M.GetPrimaryTexCoords[I],Vec(0,-1,0));end else Check(M.GetPrimaryTexCoords.Count=0);
  if T<>0 then begin Check(M.GetSecondaryTexCoords.Count=3);for I:=0 to 2 do Same(M.GetSecondaryTexCoords[I],Vec(-1,0,0));end else Check(M.GetSecondaryTexCoords.Count=0);
 finally M.Free;end;
end;end;
procedure StateStreams;
var M:TTestMesh;W:TWriter;R:TReader;Version,I,F:Integer;Failed:Boolean;
begin
 M:=TTestMesh.Create;W:=TWriter.Create(nil);
 try M.FName:='mesh'+#196+#255;M.FVisible:=False;M.FRenderingOptions:=[moroGroupByMaterial];
  ChildCount:=0;M.WriteToFiler(W);Check(W.Ints[0]=1);Check(W.Ints[1]=2);Check(W.Ints[2]=0);Check(W.Ints[3]=1);
  Check(W.Ints[4]=0);Check(W.Ints[5]=ExpectedPrimaryUV);Check(W.Ints[6]=ExpectedSecondaryUV);
  Check(W.Text=M.FName);Check(not W.Flag);Check(W.Raw=1);Check(ChildCount=6);
  Check(ChildLog[0]=M.FVertices);Check(ChildLog[1]=M.FNormals);Check(ChildLog[2]=M.FTexCoords);Check(ChildLog[3]=M.FLightMapTexCoords);Check(ChildLog[4]=M.FColors);Check(ChildLog[5]=M.FFaceGroups);
  for F:=1 to 6 do begin ChildCount:=0;ChildFault:=F;Failed:=False;try M.WriteToFiler(W);except on E:Exception do Failed:=True;end;Check(Failed);Check(ChildCount=F);W.N:=0;end;ChildFault:=0;
 finally W.Free;M.Free;end;
 for Version:=0 to 2 do begin M:=TTestMesh.Create;R:=TReader.Create(nil);
 try R.Text:='loaded';R.Flag:=False;R.Raw:=1;R.Put(1);R.Put(Version);R.Put(1);R.Put(777);
  if Version=2 then begin R.Put(2);R.Put(5);R.Put(6);end;
  ChildCount:=0;M.ReadFromFiler(R);Check(M.FName='loaded');Check(not M.FVisible);Check(M.FMode=momTriangleStrip);Check(moroGroupByMaterial in M.FRenderingOptions);Check(R.Pos=R.Used);
  if Version=2 then begin Check(M.FPrimaryUV=5);Check(M.FSecondaryUV=6);Check(M.FExtraTexCoords.Count=2);end;
 finally R.Free;M.Free;end;end;
 M:=TTestMesh.Create;R:=TReader.Create(nil);try R.Put(7);Failed:=False;try M.ReadFromFiler(R);except on E:Exception do Failed:=True;end;Check(Failed);finally R.Free;M.Free;end;
end;
procedure RenderArrays;
var M:TTestMesh;RCI:TRenderContextInfo;Mask,I,State:Integer;A:TAffineVector;Failed:Boolean;
begin
 for Mask:=0 to 31 do for State:=0 to 1 do begin M:=TTestMesh.Create;
 try FillChar(RCI,SizeOf(RCI),0);RCI.IgnoreMaterials:=Mask and 1<>0;RCI.DrawState:=State;
  GL_ARB_multitexture:=Mask and 2<>0;GL_EXT_compiled_vertex_array:=Mask and 4<>0;
  if Mask and 8<>0 then begin M.FVertices.Add(Vec(1,2,3));M.FNormals.Add(Vec(0,0,1));M.FTexCoords.Add(Vec(0,1,0));M.FColors.Count:=1;end;
  if Mask and 16<>0 then M.FLightMapTexCoords.Count:=1;
  M.ExtraTexCoords(0).Add(Vec(0,1,2));GLCount:=0;FixtureMapping:=19;
  M.DeclareArraysToOpenGL(RCI);Check(M.FArraysDeclared);Check(not M.FLightMapArrayEnabled);Check(M.FLastLightMapIndex=-1);
  if State=0 then begin Check(M.FCachedFrame=19);Check(Calls(11)=1);end else Check(Calls(11)=0);
  if(not RCI.IgnoreMaterials)and GL_ARB_multitexture then begin Check(Calls(12)>=2);end else Check(Calls(12)=0);
  Check(Calls(17)=Ord(GL_EXT_compiled_vertex_array and(M.FLightMapTexCoords.Count=0)));
  FixtureMapping:=23;GLCount:=0;M.DeclareArraysToOpenGL(RCI);Check(Calls(11)=Ord((State=0)and(not RCI.IgnoreMaterials)and(M.FTexCoords.Count>0)));
  GLCount:=0;M.EnableLightMapArray(RCI);Check(M.FLightMapArrayEnabled=(GL_ARB_multitexture and not RCI.IgnoreMaterials));
  I:=GLCount;M.EnableLightMapArray(RCI);Check(GLCount=I);
  M.DisableOpenGLArrays(RCI);Check(not M.FArraysDeclared);Check(not M.FLightMapArrayEnabled);
 finally M.Free;end;end;
 M:=TTestMesh.Create;try FillChar(RCI,SizeOf(RCI),0);GLCount:=0;GLFault:=1;Failed:=False;
 try M.DeclareArraysToOpenGL(RCI);except on E:Exception do Failed:=True;end;Check(Failed);Check(not M.FArraysDeclared);GLFault:=0;
 finally M.Free;end;
end;
procedure MorphAndOwnership;
var L:TMeshObjectList;M:TMorphableMeshView;S:TSkinnedMeshView;E:TExternalSkeletonMesh;R:TReader;
 Other:TTestMesh;Target:TBaseMeshObject;G:TGroup;RCI:TRenderContextInfo;I,J,Ignore,Ext:Integer;Saw:Boolean;
begin
 L:=TMeshObjectList.CreateOwned(nil);M:=TMorphableMeshView.CreateOwned(L);S:=TSkinnedMeshView.CreateOwned(L);
 E:=TExternalSkeletonMesh.CreateOwned(L);Other:=TTestMesh.CreateOwned(L);R:=TReader.Create(nil);
 M.MorphTargets:=TMorphTargetListView.Create;S.SkeletonData:=TPersistentObjectList.Create;
 try
  M.MorphTargets.Count:=3;S.SkeletonData.Count:=11;
  Check(L.MorphTargetCount=3);M.MorphTargets.Count:=9;Check(L.MorphTargetCount=3);L.FCachedMorphCount:=-1;Check(L.MorphTargetCount=9);M.MorphTargets.Count:=0;
  DerivedCount:=0;L.MorphTo(7);Check(DerivedCount=1);Check(LastDerived=M);Check(LastA=7);
  L.Lerp(2,4,0.25);Check(DerivedCount=2);Check(LastA=2);Check(LastB=4);Near(LastFactor,0.25);
  L.SetSkinVertexCount(8);Check(LastDerived=S);Check(LastA=8);L.SetSkinBoneCount(6);Check(LastDerivedOp=5);Check(LastA=6);Check(L.SkinVertexCount=11);
  ReadList:=L;ChildCount:=0;DerivedCount:=0;L.ReadFromFiler(R);Check(DerivedCount=1);Check(LastDerived=E);
  Check(M.FOwner=L);Check(S.FOwner=L);Check(E.FOwner=L);Check(Other.FOwner=L);ReadList:=nil;
  S.SkeletonData.Count:=0;
 finally M.MorphTargets.Free;S.SkeletonData.Free;M.Free;S.Free;E.Free;Other.Free;R.Free;L.Free;end;
 for Ignore:=0 to 1 do for Ext:=0 to 1 do begin
  L:=TMeshObjectList.CreateOwned(nil);M:=TMorphableMeshView.CreateOwned(L);Target:=TBaseMeshObject.Create;
  M.MorphTargets:=TMorphTargetListView.Create;G:=TGroup.Create;G.VertexIndices:=TIntegerList.Create;G.TexCoords:=TAffineVectorList.Create;
  try
   M.FMode:=momFaceGroups;M.FFaceGroups.Add(G);M.MorphTargets.Add(Target);
   for I:=0 to 7 do Target.FVertices.Add(Vec(I*2+1,I*3+2,I*5+3));
   for I:=0 to 11 do begin G.VertexIndices.Add((I*3+1)mod 8);G.TexCoords.Add(Vec(I,I+1,0));end;
   FillChar(RCI,SizeOf(RCI),0);RCI.IgnoreMaterials:=Ignore<>0;GL_EXT_compiled_vertex_array:=Ext<>0;GLCount:=0;
   L.FastMorphRender(RCI,0);Check(Calls(9)=1-Ignore);Check(Calls(10)=Ignore);Check(Calls(17)=Ext);Check(Calls(18)=Ext);
   Saw:=False;for I:=0 to GLCount-1 do if GLCalls[I].Op=3 then begin Saw:=True;Check(GLCalls[I].A=3);Check(GLCalls[I].C=0);
    if Ignore=0 then for J:=0 to 11 do Same(PVectorArray(GLCalls[I].Data)[J],Target.FVertices[G.VertexIndices[J]])
    else Check(GLCalls[I].Data=Target.FVertices.List);
   end;Check(Saw);
   for I:=0 to 7 do Same(Target.FVertices[I],Vec(I*2+1,I*3+2,I*5+3));
  finally M.FFaceGroups.Clear;G.VertexIndices.Free;G.TexCoords.Free;G.Free;Target.Free;M.MorphTargets.Free;M.Free;L.FTemporary.Free;L.Free;end;
 end;
end;
begin
 try
  FixtureMode:=True;FilerHook:=ChildHook;DerivedFixtureHook:=DerivedHook;FixtureHook:=GLHook;EnableGLFixtures;
  DefaultsAndBounds;ColorsAndEmpty;Normals;TriangleChannels;TangentPlane;StateStreams;RenderArrays;MorphAndOwnership;
  WriteLn('checks ',Checks);
 except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;
end.

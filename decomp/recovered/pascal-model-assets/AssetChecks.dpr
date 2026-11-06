program AssetChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',C3File3DS in '..\pascal-3ds-support\C3File3DS.pas', C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',C3MeshNative in '..\pascal-mesh-geometry\C3MeshNative.pas',
C3MeshSlots in '..\pascal-mesh-geometry\C3MeshSlots.pas',
C3MeshGL in '..\pascal-mesh-geometry\C3MeshGL.pas',
C3MeshGeometry in '..\pascal-mesh-geometry\C3MeshGeometry.pas',
C3MeshDerived in '..\pascal-mesh-geometry\C3MeshDerived.pas',
C3ImportNative in '..\pascal-3ds-import\C3ImportNative.pas',C3ModelMeshABI in '..\pascal-lwo-model\C3ModelMeshABI.pas',C3LWObjects in '..\pascal-lwo-model\C3LWObjects.pas',C3LWOImport in '..\pascal-lwo-model\C3LWOImport.pas',C3OBJSlots in '..\pascal-lwo-model\C3OBJSlots.pas',C3OBJText in '..\pascal-lwo-model\C3OBJText.pas',C3OBJModel,C3OBJModelABI,C3ActorState,C3ActorStateABI;
type TSingleFloatArray=array[0..MaxInt div 8-1]of Single;PSingleArray=^TSingleFloatArray;
var DefaultRCI:TRenderContextInfo;
const EditedBlend=False;
type
 TTestOwner=class(TImportOwner)
 public Meshes:TMeshObjectList;constructor Create;destructor Destroy;override;
 function GetMeshObjects:TMeshObjectList;override;
 end;
 TEvents=class
 public Changed,AtEnd,AtStart,Material:Integer;
 procedure ChangedEvent(Sender:TObject);procedure EndEvent(Sender:TObject);
 procedure StartEvent(Sender:TObject);procedure MaterialEvent(Sender:TObject);
 end;
var Checks,RoundNo,GLCalls,GLVertices,GLBegins,GLMode,NextValue,BoundaryCalls:Integer;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.CreateFmt('check %d round %d',[Checks,RoundNo]);end;
procedure Equal(A,B:Single);begin Check(Abs(A-B)<0.00001);end;
constructor TTestOwner.Create;begin inherited Create;Meshes:=TMeshObjectList.CreateOwned(Self);end;
destructor TTestOwner.Destroy;
var I,J:Integer;M:TModelMesh;G:TOBJGroup;
begin
 for I:=0 to Meshes.Count-1 do begin M:=TModelMesh(Meshes[I]);
  for J:=0 to M.FaceGroups.Count-1 do if TObject(M.FaceGroups[J])is TOBJGroup then begin G:=TOBJGroup(M.FaceGroups[J]);G.FPolygonVertices.Free;G.FPolygonVertices:=nil;end;
 end;
 while Meshes.Count>0 do Meshes.List[Meshes.Count-1].Free;
 Meshes.FTemporary.Free;Meshes.FTemporary:=nil;Meshes.Free;inherited;
end;
function TTestOwner.GetMeshObjects:TMeshObjectList;begin Result:=Meshes;end;
procedure TEvents.ChangedEvent(Sender:TObject);begin Check(Sender is TActor);Inc(Changed);end;
procedure TEvents.EndEvent(Sender:TObject);begin Check(Sender is TActor);Inc(AtEnd);end;
procedure TEvents.StartEvent(Sender:TObject);begin Check(Sender is TActor);Inc(AtStart);end;
procedure TEvents.MaterialEvent(Sender:TObject);begin Check(Sender is TActor);Inc(Material);end;
procedure ActorService(Instance:TObject;Operation:Integer);
var A:TActor;F:TSkeletonFrameView;
begin Inc(BoundaryCalls);
 if Operation=2 then begin F:=TSkeletonFrameView(Instance);F.Position:=TModelVectorList.Create;F.Position.Count:=5;end;
 if Operation=1 then begin A:=TActor(Instance);A.FrameStep:=1;A.FReference:=arOSM;A.FStartFrame:=0;A.FEndFrame:=4;A.FCurrentFrameBlend:=-1;A.FStartFrameBlend:=0;A.FEndFrameBlend:=4;end;
end;
function NextService(Instance:TObject):Integer;begin Check(Instance is TActor);Result:=NextValue;end;
procedure ActorChecks;
var A,B:TActor;E:TEvents;I,K,Before,Old,Expected:Integer;Mode:TActorMode;V:TAffineVector;H:TVector;M,R:TActorMatrix;An:TActorAnimations;Item:TActorAnimation;
begin
 E:=TEvents.Create;A:=TActor.Create(nil);B:=TActor.Create(nil);An:=TActorAnimations.Create;
 try
  Check(A.InstanceSize=340);Check(TActorBaseMesh.InstanceSize=220);Check(TActorAnimation.InstanceSize=28);Check(TActorAnimations.InstanceSize=28);Check(TSkeletonFrameView.InstanceSize=36);
  Check(Cardinal(@A.FCurrentFrame)-Cardinal(A)=$F0);Check(Cardinal(@A.Frame)-Cardinal(A)=$144);Check(Cardinal(@A.Material)-Cardinal(A)=$A0);Check(Cardinal(@A.FAnimations)-Cardinal(A)=$120);
  A.FOnFrameChanged:=E.ChangedEvent;A.FOnEndFrameReached:=E.EndEvent;A.FOnStartFrameReached:=E.StartEvent;A.FOnMaterialChanged:=E.MaterialEvent;
  for K:=0 to 5 do begin
   Mode:=TActorMode(K);
   for I:=-2 to 8 do begin
    A.FAnimationMode:=Mode;Old:=A.FCurrentFrame;Before:=E.Changed;A.FCurrentFrameDelta:=0.75;
    A.SetCurrentFrame(I);Expected:=I;if Expected<0 then Expected:=0;if Expected>4 then Expected:=4;
    Check(A.FCurrentFrame=Expected);Check(E.Changed=Before+Ord(I<>Old));
    if I<>Old then Equal(A.FCurrentFrameDelta,0);
    if(I<>Old)and(Mode=amPlayOnce)and(Expected=4)then Check(A.FAnimationMode=amNone);
    if(I<>Old)and(Mode=amBounceForward)and(Expected=4)then Check(A.FAnimationMode=amBounceBackward);
    if(I<>Old)and(Mode=amBounceBackward)and(Expected=0)then Check(A.FAnimationMode=amBounceForward);
   end;
  end;
  A.FStartFrame:=0;A.FEndFrame:=4;A.FCurrentFrame:=0;A.SetStartFrame(2);Check(A.FStartFrame=2);Check(A.FCurrentFrame=2);
  A.SetStartFrame(8);Check(A.FStartFrame=2);A.SetEndFrame(1);Check(A.FEndFrame=1);Check(A.FCurrentFrame=1);
  A.PrepareMesh;Check(A.FStartFrame=0);Check(A.FEndFrame=4);Check(A.FCurrentFrame=0);Check(A.FCurrentFrameBlend=-1);Check(A.FMaterialIndex=-1);
  for K:=0 to 5 do begin A.FAnimationMode:=TActorMode(K);A.FCurrentFrameBlend:=2;A.FStartFrameBlend:=1;A.FEndFrameBlend:=3;
   if K<4 then Check(A.NextBlendFrameIndex=3)else Check(A.NextBlendFrameIndex=1);
  end;
  A.FAnimationMode:=amLoop;A.FCurrentFrameBlend:=2;NextValue:=4;Before:=E.AtEnd;A.NextFrame(2);Check(A.FCurrentFrameBlend=-1);Check(A.FCurrentFrame=4);Check(E.AtEnd=Before+2);
  A.FCurrentFrameBlend:=-1;NextValue:=0;Before:=E.AtStart;A.NextFrame(2);Check(E.AtStart=Before+2);
  A.SetAnimations(An);Check(A.FAnimations=An);if EditedBlend then Check(A.FCurrentFrameBlend=-2)else Check(A.FCurrentFrameBlend=-1);
  Item:=An.Add;Item.Name:='Walk';Item.StartFrame:=1;Item.EndFrame:=3;Item.AAGroup:=7;
  Check(An.FindName('wAlK')=Item);Check(An.FindName('missing')=nil);Check(An.FindAnimationID('WALK')=Item.ID);Check(An.FindAnimationID('missing')=-1);
  Item:=An.Add;Item.Assign(An[0]);Check(Item.Name='Walk');Check(Item.StartFrame=1);Check(Item.EndFrame=3);Check(Item.AAGroup=7);
  A.FReference:=arOSM;B.FReference:=arOSM;B.FStartFrame:=1;B.FEndFrame:=3;B.FCurrentFrame:=2;B.FCurrentFrameDelta:=0.25;B.FCurrentFrameBlend:=3;B.FStartFrameBlend:=2;B.FEndFrameBlend:=4;
  A.Synchronize(B);Check(A.FStartFrame=1);Check(A.FEndFrame=3);Check(A.FCurrentFrame=2);Equal(A.FCurrentFrameDelta,0.25);Check(A.FCurrentFrameBlend=3);
  B.FCurrentFrame:=8;A.Synchronize(B);Check(A.FCurrentFrame=2);A.Synchronize(nil);Check(A.FCurrentFrame=2);
  V[0]:=2;V[1]:=3;V[2]:=4;A.Frame.Position[1]:=V;H:=A.BonePosition(1);Equal(H[0],2);Equal(H[1],3);Equal(H[2],4);Equal(H[3],0);
  for I:=0 to 15 do PSingleArray(@M)^[I]:=I+0.5;
  A.Frame.MatrixList:=TObject(@M);R:=A.BoneMatrix(0);for I:=0 to 15 do Equal(PSingleArray(@R)^[I],I+0.5);A.Frame.MatrixList:=nil;
  A.ResetMaterial;Check(A.FMaterialIndex=-1);Check(E.Material>0);Check(BoundaryCalls>0);
 finally An.Free;A.Frame.Position.Free;A.Frame.Free;B.Frame.Position.Free;B.Frame.Free;A.Free;B.Free;E.Free;end;
end;
procedure GLService(Operation,A,B,C:Integer;Data:Pointer);
begin Inc(GLCalls);if Operation=30 then begin Inc(GLBegins);GLMode:=A;end;if Operation=35 then Inc(GLVertices);end;
function MaterialService(Reader:TImportVectorFile;const LibraryName,MaterialName:String):String;
begin Check(LibraryName='test.mtl');Result:=MaterialName;end;
function TextOf(S:TMemoryStream):String;begin SetLength(Result,S.Size);S.Position:=0;if S.Size>0 then S.ReadBuffer(Result[1],S.Size);end;
procedure OBJChecks;
const Tri:array[0..5]of Integer=(0,1,2,0,2,3);
var O,P:TTestOwner;F,GReader:TOBJModelFile;M:TModelMesh;G:TOBJGroup;S:TStringStream;OutS:TMemoryStream;T,UV,N:TModelVectorList;I,J,K:Integer;Text,Header:String;Saved:Char;
begin
 for I:=1 to 16 do begin
  RoundNo:=I;O:=TTestOwner.Create;F:=TOBJModelFile.Create(O);OutS:=TMemoryStream.Create;
  Text:='v 0 0 0'#10+'v '+IntToStr(I)+' 0 0'#10+'v '+IntToStr(I)+' 1 0'#10+'v 0 1 0'#10+
   'vt 0 0'#10'vt 1 0'#10'vt 1 1'#10'vt 0 1'#10+'g quad'#10+'f -4/-4 -3/-3 -2/-2 -1/-1'#10;
  S:=TStringStream.Create(Text);
  try
   F.LoadFromStream(S);Check(O.Meshes.Count=1);M:=TModelMesh(O.Meshes[0]);Check(M.Vertices.Count=4);Check(M.TexCoords.Count=4);Check(M.Normals.Count=4);Check(M.FaceGroups.Count=1);
   G:=TOBJGroup(M.FaceGroups[0]);Check(G.Name='quad');Check(G.TriangleCount=2);Check(G.PolygonVertices.Count=1);Check(G.PolygonVertices[0]=4);
   Check(Cardinal(@G.FName)-Cardinal(G)=48);Check(G.InstanceSize=64);Check(Cardinal(@F.FLineNo)-Cardinal(F)=32);Check(F.InstanceSize=44);
   for J:=0 to 3 do begin Check(G.VertexIndices[J]=J);Check(G.TexCoordIndices[J]=J);Equal(M.Normals[J][0],0);Equal(M.Normals[J][1],0);Equal(M.Normals[J][2],1);end;
   T:=TModelVectorList.Create;UV:=TModelVectorList.Create;N:=TModelVectorList.Create;
   try G.AddToTriangles(T,UV,N);Check(T.Count=6);Check(UV.Count=6);Check(N.Count=6);
    for J:=0 to 5 do for K:=0 to 2 do begin Equal(T[J][K],M.Vertices[Tri[J]][K]);Equal(UV[J][K],M.TexCoords[Tri[J]][K]);Equal(N[J][K],1-Ord(K<>2));end;
   finally T.Free;UV.Free;N.Free;end;
   GLCalls:=0;GLVertices:=0;GLBegins:=0;G.BuildList(DefaultRCI);Check(GLBegins=1);Check(GLMode=9);Check(GLVertices=4);Check(GLCalls=14);
   Saved:=DecimalSeparator;DecimalSeparator:=',';try F.SaveToStream(OutS);Check(DecimalSeparator=',');finally DecimalSeparator:=Saved;end;
   Header:=TextOf(OutS);Check(Pos('# OBJ-File exported by One Small Engine',Header)>0);Check(Pos('f 1/1/1 2/2/2 3/3/3 4/4/4',Header)>0);
   P:=TTestOwner.Create;GReader:=TOBJModelFile.Create(P);try OutS.Position:=0;GReader.LoadFromStream(OutS);Check(P.Meshes.Count=1);Check(TModelMesh(P.Meshes[0]).Vertices.Count=4);Check(TOBJGroup(TModelMesh(P.Meshes[0]).FaceGroups[0]).TriangleCount=2);finally GReader.Free;P.Free;end;
  finally F.Free;O.Free;S.Free;OutS.Free;end;
 end;
end;
begin
 FixtureMode:=True;OnActorBoundary:=ActorService;OnRetainedNextFrame:=NextService;C3OBJModelABI.OnMaterialService:=MaterialService;FixtureHook:=GLService;EnableOBJGLFixture;
 ActorChecks;OBJChecks;WriteLn('checks ',Checks);
end.

program MD2Checks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,
 C3MeshNative in '..\pascal-mesh-geometry\C3MeshNative.pas',
 C3MeshSlots in '..\pascal-mesh-geometry\C3MeshSlots.pas',
 C3MeshGL in '..\pascal-mesh-geometry\C3MeshGL.pas',
 C3MeshGeometry in '..\pascal-mesh-geometry\C3MeshGeometry.pas',
 C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',
 C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',
 C3File3DS in '..\pascal-3ds-support\C3File3DS.pas',
 C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',
 C3MeshDerived in '..\pascal-mesh-geometry\C3MeshDerived.pas',
 C3ImportNative in '..\pascal-3ds-import\C3ImportNative.pas',
 C3MD2Types,C3MD2MeshABI,C3MorphFrames,C3MD2Reader,C3MD2Import;

const EditedUVPolicy=False;
type
 TTestOwner=class(TImportOwner)
 public Meshes:TMeshObjectList;constructor Create;destructor Destroy;override;
  function GetMeshObjects:TMeshObjectList;override;
 end;
 TWriter=class(TVirtualWriter)
  procedure Write(const Buffer;Count:Integer);override;
  procedure WriteInteger(Value:Integer);override;
  procedure WriteBoolean(Value:Boolean);override;
  procedure WriteString(const Value:AnsiString);override;
 end;
 TReader=class(TVirtualReader)
  procedure Read(var Buffer;Count:Integer);override;
  function NextValue:Integer;override;
  function ReadInteger:Integer;override;
  function ReadBoolean:Boolean;override;
  function ReadString:AnsiString;override;
 end;
 TThrowStream=class(TMemoryStream)
 public Calls,FailAt:Integer;function Read(var Buffer;Count:Longint):Longint;override;end;
 TTex=record S,T:Single;end;TTexArray=array[0..100]of TTex;PTexArray=^TTexArray;
var Checks,Step:Integer;OldMM,TestMM:TMemoryManager;Tracked:Pointer;Freed:Integer;
procedure Check(B:Boolean);
begin Inc(Checks);if not B then raise Exception.CreateFmt('check %d step %d',[Checks,Step]);end;
procedure Equal(A,B:Single);begin Check(Abs(A-B)<0.00002);end;
function MMGet(Size:Integer):Pointer;begin Result:=OldMM.GetMem(Size);end;
function MMFree(P:Pointer):Integer;begin if(P=Tracked)and(P<>nil)then Inc(Freed);Result:=OldMM.FreeMem(P);end;
function MMRealloc(P:Pointer;Size:Integer):Pointer;begin Result:=OldMM.ReallocMem(P,Size);end;
constructor TTestOwner.Create;begin inherited Create;Meshes:=TMeshObjectList.CreateOwned(Self);end;
destructor TTestOwner.Destroy;
begin while Meshes.Count>0 do Meshes.List[Meshes.Count-1].Free;Meshes.FTemporary.Free;Meshes.FTemporary:=nil;Meshes.Free;inherited;end;
function TTestOwner.GetMeshObjects:TMeshObjectList;begin Result:=Meshes;end;
procedure TWriter.Write(const Buffer;Count:Integer);begin Stream.WriteBuffer(Buffer,Count);end;
procedure TWriter.WriteInteger(Value:Integer);begin Write(Value,4);end;
procedure TWriter.WriteBoolean(Value:Boolean);begin Write(Value,1);end;
procedure TWriter.WriteString(const Value:AnsiString);
begin WriteInteger(Length(Value));if Length(Value)>0 then Write(Value[1],Length(Value));end;
procedure TReader.Read(var Buffer;Count:Integer);begin Stream.ReadBuffer(Buffer,Count);end;
function TReader.NextValue:Integer;begin Result:=0;end;
function TReader.ReadInteger:Integer;begin Read(Result,4);end;
function TReader.ReadBoolean:Boolean;begin Read(Result,1);end;
function TReader.ReadString:AnsiString;var N:Integer;
begin N:=ReadInteger;SetLength(Result,N);if N>0 then Read(Result[1],N);end;
function TThrowStream.Read(var Buffer;Count:Longint):Longint;
begin Inc(Calls);if Calls=FailAt then raise Exception.Create('owned read fault');Result:=inherited Read(Buffer,Count);end;
function Wire(Frames:Integer;Empty:Boolean=False):TMemoryStream;
var H:TMD2Header;Tri:TMD2Triangle;UV:array[0..2]of TVector2s;Skin:array[0..63]of Char;
 Buffer:array[0..51]of Byte;F:PMD2AliasFrame;I,J:Integer;
begin
 Result:=TMemoryStream.Create;FillChar(H,SizeOf(H),0);H.Ident:=$32504449;H.Version:=8;
 H.SkinWidth:=64;H.SkinHeight:=128;H.FrameSize:=52;H.Num_Skins:=1;
 H.Num_Vertices:=3;H.Num_TextureCoords:=3;H.Num_VertexIndices:=1;H.Num_Frames:=Frames;
 if Empty then begin H.Num_Vertices:=0;H.Num_TextureCoords:=0;H.Num_VertexIndices:=0;H.FrameSize:=40;end;
 { Deliberately misleading offsets: the proved reader consumes sections sequentially. }
 H.Offset_frames:=7;H.Offset_tris:=9;H.Offset_st:=11;
 Result.WriteBuffer(H,SizeOf(H));FillChar(Skin,SizeOf(Skin),0);Result.WriteBuffer(Skin,SizeOf(Skin));
 UV[0][0]:=32;UV[0][1]:=-16;UV[1][0]:=16;UV[1][1]:=64;UV[2][0]:=-32;UV[2][1]:=-64;
 if not Empty then begin
  Result.WriteBuffer(UV,SizeOf(UV));for J:=0 to 2 do begin Tri.VertexIndex[J]:=J;Tri.TextureCoordIndex[J]:=J;end;
  Result.WriteBuffer(Tri,SizeOf(Tri));
 end;
 for I:=0 to Frames-1 do begin
  FillChar(Buffer,SizeOf(Buffer),0);F:=PMD2AliasFrame(@Buffer);
  F.Scale[0]:=2;F.Scale[1]:=3;F.Scale[2]:=4;
  F.Translate[0]:=10+I;F.Translate[1]:=-5-I;F.Translate[2]:=1+2*I;
  F.Name[0]:='w';F.Name[1]:='a';F.Name[2]:='l';F.Name[3]:='k';F.Name[4]:='0';F.Name[5]:='1';
  for J:=0 to 2 do F.Vertices[J].V[J]:=1;
  Result.WriteBuffer(Buffer,H.FrameSize);
 end;
 Result.Position:=0;
end;
procedure ReaderChecks;
var R:TFileMD2;S:TMemoryStream;N,I,J:Integer;B:PByte;F:TThrowStream;Raised:Boolean;
begin
 Check(SizeOf(TMD2Header)=68);Check(SizeOf(TMD2VertexIndex)=36);Check(SizeOf(TMD2Triangle)=12);
 Check(SizeOf(TMD2TriangleVertex)=4);Check(SizeOf(TMD2Frames)=4);
 for N:=0 to 24 do begin
  R:=TFileMD2.Create;Check(R.BufferOwner=nil);Check(R.m_index_list=nil);Check(R.m_frame_list=nil);
  S:=Wire(N);
  try
   R.LoadFromStream(S);Check(R.iFrames=N);Check(R.iVertices=3);Check(R.iTriangles=1);Check(S.Position=S.Size);
   Check(Pointer(R.m_index_list)=R.BufferOwner);Check(Integer(R.m_frame_list)-Integer(R.BufferOwner)=36);
   Check(IndexList(R.m_index_list)[0].A=2);Check(IndexList(R.m_index_list)[0].B=1);Check(IndexList(R.m_index_list)[0].C=0);
   Equal(IndexList(R.m_index_list)[0].A_S,-0.5);Equal(IndexList(R.m_index_list)[0].A_T,-0.5);
   Equal(IndexList(R.m_index_list)[0].B_S,0.25);Equal(IndexList(R.m_index_list)[0].B_T,0.5);
   Equal(IndexList(R.m_index_list)[0].C_S,0.5);Equal(IndexList(R.m_index_list)[0].C_T,-0.125);
   for I:=0 to N-1 do begin
    Check(Integer(FrameList(R.m_frame_list)[I])-Integer(R.BufferOwner)=36+N*4+I*36);
    for J:=0 to 2 do begin
     Equal(VertexList(FrameList(R.m_frame_list)[I])[J][0],10+I+2*Ord(J=0));
     Equal(VertexList(FrameList(R.m_frame_list)[I])[J][1],-5-I+3*Ord(J=1));
     Equal(VertexList(FrameList(R.m_frame_list)[I])[J][2],1+2*I+4*Ord(J=2));
    end;
   end;
   Tracked:=R.BufferOwner;Freed:=0;S.Position:=0;R.LoadFromStream(S);Check(Freed=1);
   Tracked:=R.BufferOwner;Freed:=0;R.FreeLists;Check(Freed=1);Check(R.BufferOwner=nil);R.FreeLists;Check(Freed=1);
  finally Tracked:=nil;S.Free;R.Free;end;
 end;
 R:=TFileMD2.Create;S:=Wire(1);F:=TThrowStream.Create;
 try
  F.CopyFrom(S,S.Size);F.Position:=0;F.FailAt:=5;Raised:=False;
  try R.LoadFromStream(F);except on E:Exception do begin Check(E.Message='owned read fault');Raised:=True;end;end;
  Check(Raised);Check(R.BufferOwner<>nil);Tracked:=R.BufferOwner;Freed:=0;R.Free;R:=nil;Check(Freed=1);
 finally Tracked:=nil;R.Free;F.Free;S.Free;end;
end;
procedure ImportChecks;
var Owner:TTestOwner;Imp:TMD2VectorFile;Mesh:TMorphableMeshObject;Group:TMD2FaceGroup;
 S:TMemoryStream;N,I,J:Integer;M:TMeshMorphTarget;TValue:Single;
begin
 Check(TMD2VectorFile.Capabilities=[dfcRead]);
 for N:=0 to 12 do begin
  Owner:=TTestOwner.Create;Imp:=TMD2VectorFile.Create(Owner);S:=Wire(N);
  try
   Imp.LoadFromStream(S);Check(Owner.Meshes.Count=1);Mesh:=TMorphableMeshObject(Owner.Meshes.List[0]);
   Check(Mesh.Owner=Owner.Meshes);Check(Mesh.Mode=momFaceGroups);Check(Mesh.FaceGroups.Count=1);
   Check(Mesh.MorphTargets.Count=N);Check(Mesh.MorphTargets.FOwner=Mesh);
   Group:=TMD2FaceGroup(Mesh.FaceGroups.List[0]);Check(Group.MaterialName='');Check(Group.VertexIndices.Count=3);Check(Group.TexCoords.Count=3);
   for J:=0 to 2 do Check(Group.VertexIndices[J]=2-J);
   Equal(PTexArray(Group.TexCoords.List)[0].S,-0.5);Equal(PTexArray(Group.TexCoords.List)[1].S,0.25);Equal(PTexArray(Group.TexCoords.List)[2].S,0.5);
   Equal(PTexArray(Group.TexCoords.List)[0].T,0.5);Equal(PTexArray(Group.TexCoords.List)[2].T,0.125);
   TValue:=-0.5;if EditedUVPolicy then TValue:=0.5;Equal(PTexArray(Group.TexCoords.List)[1].T,TValue);
   if N=0 then begin Check(Mesh.Vertices.Count=0);Check(Mesh.Normals.Count=0);Mesh.MorphTo(0);end;
   for I:=0 to N-1 do begin
    M:=Mesh.MorphTargets[I];Check(M.FOwner=Mesh.MorphTargets);Check(M.Name=IntToStr(I));Check(M.Vertices.Count=3);Check(M.Normals.Count=3);
    Mesh.MorphTo(I);
    for J:=0 to 2 do begin
     Equal(Mesh.Vertices.List[J][0],10+I+2*Ord(J=0));
     Equal(Mesh.Vertices.List[J][1],-5-I+3*Ord(J=1));
     Equal(Mesh.Vertices.List[J][2],1+2*I+4*Ord(J=2));
     Equal(Mesh.Normals.List[J][0]*Mesh.Normals.List[J][0]+Mesh.Normals.List[J][1]*Mesh.Normals.List[J][1]+Mesh.Normals.List[J][2]*Mesh.Normals.List[J][2],1);
     Equal(Mesh.Normals.List[J][0],-6/Sqrt(61));Equal(Mesh.Normals.List[J][1],-4/Sqrt(61));Equal(Mesh.Normals.List[J][2],-3/Sqrt(61));
    end;
   end;
  finally S.Free;Imp.Free;Owner.Free;end;
 end;
end;
procedure Filer(Reading:Boolean;Instance,Codec:TObject);
var W:TWriter;R:TReader;L:TBaseList;ML:TMeshMorphTargetList;Obj:TMeshMorphTarget;N,I:Integer;P:Pointer;
begin
 W:=nil;R:=nil;if Reading then R:=TReader(Codec)else W:=TWriter(Codec);
 if Instance is TBaseList then begin
  L:=TBaseList(Instance);if Reading then begin N:=R.ReadInteger;L.Count:=N;end else begin N:=L.Count;W.WriteInteger(N);end;
  P:=PPointer(Integer(Instance)+36)^;
  if N>0 then if Reading then R.Read(P^,N*L.FItemSize)else W.Write(P^,N*L.FItemSize);
 end else if Instance is TMeshMorphTargetList then begin
  ML:=TMeshMorphTargetList(Instance);
  if Reading then begin
   ML.Clear;N:=R.ReadInteger;
   for I:=0 to N-1 do begin Obj:=TMeshMorphTarget.CreateOwned(nil);ML.Add(Obj);Obj.ReadFromFiler(R);end;
  end else begin W.WriteInteger(ML.Count);for I:=0 to ML.Count-1 do ML[I].WriteToFiler(W);end;
 end else if Instance is TPersistentObjectList then begin
  if Reading then begin N:=R.ReadInteger;Check(N=0);end else begin Check(TPersistentObjectList(Instance).Count=0);W.WriteInteger(0);end;
 end else raise Exception.Create('unmodeled child codec');
end;
procedure OwnershipChecks;
var M,CopyMesh:TMorphableMeshObject;A,B:TMeshMorphTarget;S:TMemoryStream;W:TWriter;R:TReader;D:TAffineVector;I:Integer;
begin
 M:=TMorphableMeshObject.Create;CopyMesh:=TMorphableMeshObject.Create;
 try
  A:=TMeshMorphTarget.CreateOwned(M.MorphTargets);B:=TMeshMorphTarget.CreateOwned(M.MorphTargets);
  Check(M.MorphTargets.Count=2);Check(A.FOwner=M.MorphTargets);Check(B.FOwner=M.MorphTargets);
  A.Name:='owned frame A';B.Name:='owned frame B';D[0]:=1;D[1]:=2;D[2]:=3;
  A.Vertices.Add(D);B.Vertices.Add(D);A.Normals.Add(D);B.Normals.Add(D);
  M.MorphTargets.Translate(D);Equal(A.Vertices.List[0][0],2);Equal(B.Vertices.List[0][2],6);
  M.MorphTo(0);M.Translate(D);Equal(M.Vertices.List[0][0],3);Equal(A.Vertices.List[0][0],3);Equal(B.Vertices.List[0][1],6);
  S:=TMemoryStream.Create;W:=TWriter.Create(S);R:=TReader.Create(S);FilerHook:=Filer;
  try
   M.WriteToFiler(W);S.Position:=0;CopyMesh.ReadFromFiler(R);Check(S.Position=S.Size);
   Check(CopyMesh.MorphTargets.Count=2);Check(CopyMesh.MorphTargets.FOwner=CopyMesh);
   Check(CopyMesh.MorphTargets[0].Name='owned frame A');Check(CopyMesh.MorphTargets[1].Name='owned frame B');
   for I:=0 to 1 do begin Check(CopyMesh.MorphTargets[I].FOwner=CopyMesh.MorphTargets);Equal(CopyMesh.MorphTargets[I].Vertices.List[0][1],6);end;
   Tracked:=Pointer(Integer(Pointer(CopyMesh.MorphTargets[0].Name))-8);Freed:=0;
   CopyMesh.MorphTargets[0].Free;Check(Freed=1);Tracked:=nil;Check(CopyMesh.MorphTargets.Count=1);Check(CopyMesh.MorphTargets[0].Name='owned frame B');
   CopyMesh.Clear;Check(CopyMesh.MorphTargets.Count=0);Check(CopyMesh.Vertices.Count=0);Check(CopyMesh.Normals.Count=0);
  finally FilerHook:=nil;R.Free;W.Free;S.Free;end;
 finally CopyMesh.Free;M.Free;end;
end;
begin
 FixtureMode:=True;GetMemoryManager(OldMM);TestMM.GetMem:=MMGet;TestMM.FreeMem:=MMFree;TestMM.ReallocMem:=MMRealloc;SetMemoryManager(TestMM);
 try
  try Step:=1;ReaderChecks;Step:=2;ImportChecks;Step:=3;OwnershipChecks;Writeln('checks ',Checks);
  except on E:Exception do begin Writeln('failure step ',Step,' check ',Checks,' ',E.ClassName,' ',E.Message);Flush(Output);Halt(1);end;end;
 finally SetMemoryManager(OldMM);end;
end.

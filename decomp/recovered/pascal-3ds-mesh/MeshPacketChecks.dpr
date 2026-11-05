program MeshPacketChecks;
{$APPTYPE CONSOLE}{$C-}{$R-}
uses
 Classes,SysUtils,
 C3File3DS in '..\pascal-3ds-support\C3File3DS.pas',
 C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',
 C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',
 C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',
 C3Payload3DS in '..\pascal-3ds-payload\C3Payload3DS.pas',
 C3PayloadMemory in '..\pascal-3ds-payload\C3PayloadMemory.pas',
 C3MaterialPacket in '..\pascal-3ds-material\C3MaterialPacket.pas',
 C3MeshPacket;
const ExpectedMapScale=1;
type TWatched=record Address:Pointer;Freed:Boolean;end;
var Checks,WatchCount,StrandedCount,ReadCalls,One:Integer;OldMM,TestMM:TMemoryManager;
 Watches:array[0..4095]of TWatched;Stranded:array[0..255]of Pointer;
procedure Check(Value:Boolean);begin Inc(Checks);if not Value then raise Exception.Create('check '+IntToStr(Checks));end;
procedure Equal(A,B:Single);begin Check(Abs(A-B)<0.00001);end;
function Track(P:Pointer):Integer;begin Check(P<>nil);Result:=WatchCount;Inc(WatchCount);if WatchCount>4096 then Halt(98);Watches[Result].Address:=P;Watches[Result].Freed:=False;end;
function TrackString(const Value:AnsiString):Integer;
begin Result:=Track(Pointer(Integer(Pointer(Value))-8));end;
procedure MarkFreed(P:Pointer);var I:Integer;begin for I:=0 to WatchCount-1 do if(Watches[I].Address=P)and not Watches[I].Freed then Watches[I].Freed:=True;end;
function MMGet(Size:Integer):Pointer;begin Result:=OldMM.GetMem(Size);end;
function MMFree(P:Pointer):Integer;begin if P<>nil then MarkFreed(P);Result:=OldMM.FreeMem(P);end;
function MMRealloc(P:Pointer;Size:Integer):Pointer;begin Result:=OldMM.ReallocMem(P,Size);if Result<>P then MarkFreed(P);end;
function Block(Size:Integer):Pointer;begin GetMem(Result,Size);FillChar(Result^,Size,0);end;
procedure Remember(const S:AnsiString);
begin if Pointer(S)<>nil then begin if StrandedCount>255 then Halt(97);Stranded[StrandedCount]:=Pointer(S);Inc(StrandedCount);end;end;
procedure DropStranded;
var I:Integer;S:AnsiString;
begin
 { Adopt exactly one observed reference left by the original raw release.
   No proved reader/release body is changed to invent managed cleanup. }
 S:='';for I:=0 to StrandedCount-1 do begin Pointer(S):=Stranded[I];S:='';end;StrandedCount:=0;
end;
procedure Decode(Source:TFile3DS;Chunk:PChunk3DS);
var Fresh:Boolean;I:Integer;
begin
 Fresh:=Chunk.Data.Dummy=nil;Inc(ReadCalls);DecodePayload(Source,Chunk);
 if Fresh then case Chunk.Tag of
  NAMED_OBJECT:Remember(Chunk.Data.NamedObject^);
  MAT_NAME:Remember(Chunk.Data.MatName^);
  MSH_MAT_GROUP:Remember(Chunk.Data.MshMatGroup.MatName);
  PROC_NAME:Remember(Chunk.Data.ProcName^);
  MSH_BOXMAP:for I:=0 to 5 do Remember(Chunk.Data.MshBoxmap[I]);
 end;
end;
procedure W16(S:TStream;Value:Word);begin S.WriteBuffer(Value,2);end;
procedure W32(S:TStream;Value:Cardinal);begin S.WriteBuffer(Value,4);end;
procedure WF(S:TStream;Value:Single);begin S.WriteBuffer(Value,4);end;
procedure WS(S:TStream;const Value:AnsiString);var Z:Byte;begin if Length(Value)>0 then S.WriteBuffer(Value[1],Length(Value));Z:=0;S.WriteBuffer(Z,1);end;
function BeginChunk(S:TStream;Tag:Word):Integer;begin Result:=S.Position;W16(S,Tag);W32(S,0);end;
procedure EndChunk(S:TStream;At:Integer);var Finish:Integer;begin Finish:=S.Position;S.Position:=At+2;W32(S,Finish-At);S.Position:=Finish;end;
procedure InitializeFields(var Mesh:TMesh3DS;Flags:Integer);
type TInitInto=procedure(Flags:Integer;var Destination:TMesh3DS);
var Entry:TInitInto;
begin
 { Original D7 helper reads the incoming aggregate-result buffer in EDX.
   A normal assignment to Mesh^ can use a new temporary and loses that input.
   This explicit fixture-only adapter supplies the existing buffer directly. }
 Entry:=TInitInto(@C3MeshPacket.InitMeshObjField);Entry(Flags,Mesh);
end;
procedure Leaf(S:TStream;Tag:Word);var At:Integer;begin At:=BeginChunk(S,Tag);EndChunk(S,At);end;
procedure EmitMesh(S:TStream;const Name:AnsiString;Full:Boolean);
var Obj,Tri,At,Faces,I:Integer;
begin
 Obj:=BeginChunk(S,NAMED_OBJECT);WS(S,Name);Tri:=BeginChunk(S,N_TRI_OBJECT);
 if Full then begin
  At:=BeginChunk(S,POINT_ARRAY);W16(S,3);for I:=0 to 8 do WF(S,I/4);EndChunk(S,At);
  At:=BeginChunk(S,POINT_FLAG_ARRAY);W16(S,3);W16(S,1);W16(S,2);W16(S,4);EndChunk(S,At);
  At:=BeginChunk(S,TEX_VERTS);W16(S,3);for I:=0 to 5 do WF(S,I/8);EndChunk(S,At);
  Faces:=BeginChunk(S,FACE_ARRAY);W16(S,1);W16(S,0);W16(S,1);W16(S,2);W16(S,5);
  At:=BeginChunk(S,MSH_MAT_GROUP);WS(S,'mat-one');W16(S,1);W16(S,0);EndChunk(S,At);
  At:=BeginChunk(S,MSH_MAT_GROUP);WS(S,'mat-two');W16(S,1);W16(S,0);EndChunk(S,At);
  At:=BeginChunk(S,SMOOTH_GROUP);W32(S,$80000001);EndChunk(S,At);
  At:=BeginChunk(S,MSH_BOXMAP);for I:=0 to 5 do WS(S,'face-'+IntToStr(I));EndChunk(S,At);EndChunk(S,Faces);
  At:=BeginChunk(S,MESH_MATRIX);for I:=0 to 11 do WF(S,I+0.5);EndChunk(S,At);
  At:=BeginChunk(S,MESH_TEXTURE_INFO);W16(S,2);WF(S,2);WF(S,3);WF(S,4);WF(S,5);WF(S,6);WF(S,7);for I:=0 to 11 do WF(S,I+8);WF(S,20);WF(S,21);WF(S,22);EndChunk(S,At);
  At:=BeginChunk(S,PROC_NAME);WS(S,'procedural');EndChunk(S,At);
  At:=BeginChunk(S,PROC_DATA);W32(S,$12345678);EndChunk(S,At);
  At:=BeginChunk(S,MESH_COLOR);S.WriteBuffer(Full,1);EndChunk(S,At);
 end;
 EndChunk(S,Tri);
 if Full then begin Leaf(S,OBJ_HIDDEN);Leaf(S,OBJ_VIS_LOFTER);Leaf(S,OBJ_DOESNT_CAST);Leaf(S,OBJ_MATTE);Leaf(S,OBJ_FAST);Leaf(S,OBJ_FROZEN);Leaf(S,OBJ_DONT_RCVSHADOW);Leaf(S,OBJ_PROCEDURAL);end;
 EndChunk(S,Obj);
end;
procedure EmitMaterial(S:TStream;const Name:AnsiString);
var Root,At:Integer;
begin Root:=BeginChunk(S,MAT_ENTRY);At:=BeginChunk(S,MAT_NAME);WS(S,Name);EndChunk(S,At);EndChunk(S,Root);end;
function Wire:TMemoryStream;
var Root,Data,Obj,At,I:Integer;
begin
 Result:=TMemoryStream.Create;Root:=BeginChunk(Result,M3DMAGIC);Data:=BeginChunk(Result,MDATA);
 EmitMaterial(Result,'mat-one');EmitMaterial(Result,'mat-two');
 Obj:=BeginChunk(Result,NAMED_OBJECT);WS(Result,'not-a-mesh');At:=BeginChunk(Result,N_CAMERA);for I:=0 to 7 do WF(Result,0);EndChunk(Result,At);EndChunk(Result,Obj);
 EmitMesh(Result,'mesh-one',True);EmitMesh(Result,'mesh-empty',False);
 EndChunk(Result,Data);EndChunk(Result,Root);Result.Position:=0;
end;
procedure ChunkChecks;
var Root,A,B,C,N:PChunk3DS;List:PChunkList3DS;I,V:Integer;
begin
 for I:=0 to 65535 do begin V:=C3MeshPacket.GetChunkValue(Word(I));Check((V>=0)and(V<=35));end;
 Check(C3MeshPacket.GetChunkValue(NULL_CHUNK)=1);Check(C3MeshPacket.GetChunkValue(MDATA)=6);Check(C3MeshPacket.GetChunkValue(NAMED_OBJECT)=31);Check(C3MeshPacket.GetChunkValue($FFFF)=0);
 Root:=nil;C3MeshPacket.InitChunk(Root);Check(Root.Tag=NULL_CHUNK);Check(Root.Size=0);Check(Root.Position=0);Check(Root.Data.Dummy=nil);Check(Root.Children=nil);Check(Root.Sibling=nil);
 A:=nil;B:=nil;C:=nil;C3MeshPacket.InitChunk(A);C3MeshPacket.InitChunk(B);C3MeshPacket.InitChunk(C);
 A.Tag:=MAT_ENTRY;B.Tag:=NAMED_OBJECT;C.Tag:=M3DMAGIC;C3MeshPacket.AddChildOrdered(Root,A);C3MeshPacket.AddChildOrdered(Root,B);C3MeshPacket.AddChildOrdered(Root,C);
 Check(Root.Children=B);Check(B.Sibling=A);Check(A.Sibling=C);Check(C.Sibling=nil);
 Check(C3MeshPacket.FindChunk(Root,NAMED_OBJECT)=B);Check(C3MeshPacket.FindNextChunk(A,NAMED_OBJECT)=nil);Check(C3MeshPacket.FindChunk(nil,MAT_ENTRY)=nil);Check(C3MeshPacket.FindNextChunk(nil,MAT_ENTRY)=nil);
 N:=nil;C3MeshPacket.InitChunk(N);N.Tag:=MESH_COLOR;C3MeshPacket.AddChild(A,N);Check(A.Children=N);Check(C3MeshPacket.FindChunk(Root,MESH_COLOR)=N);
 I:=Track(N);C3MeshPacket.ReleaseChunk(Root);Check(Root=nil);Check(Watches[I].Freed);
 List:=nil;C3MeshPacket.InitChunkList(List,0);Check(List.Count=0);Check(List.List=nil);C3MeshPacket.ReleaseChunkList(List);Check(List=nil);
 C3MeshPacket.InitChunkList(List,2);Check(List.Count=2);List.List[0].Name:='one';List.List[One].Name:='two';I:=Track(List.List);C3MeshPacket.ReleaseChunkList(List);Check(List=nil);Check(Watches[I].Freed);
 C3MeshPacket.ReleaseChunkList(List);
end;
procedure AllocationChecks;
var Mesh:PMesh3DS;I,J:Integer;Ids:array[0..15]of Integer;
begin
 for I:=0 to 31 do begin
  New(Mesh);Mesh^:=C3MeshPacket.InitMeshObj(I,I,InitTextArray3DS or InitVFlagArray3DS or InitSmoothArray3DS);
  Check(Mesh.NVertices=I);Check(Mesh.NFaces=I);Check(Mesh.NTextVerts=I);Check(Mesh.NVFlags=I);Equal(Mesh.Map.Scale,ExpectedMapScale);Equal(Mesh.Map.TileX,1);Equal(Mesh.Map.TileY,1);Equal(Mesh.Map.Matrix[0],1);Equal(Mesh.Map.Matrix[4],1);
  if I=0 then begin Check(Mesh.VertexArray=nil);Check(Mesh.FaceArray=nil);Check(Mesh.TextArray=nil);Check(Mesh.VFlagArray=nil);Check(Mesh.SmoothArray=nil);end
  else begin
   Ids[0]:=Track(Mesh.VertexArray);Ids[1]:=Track(Mesh.FaceArray);Ids[2]:=Track(Mesh.TextArray);Ids[3]:=Track(Mesh.VFlagArray);Ids[4]:=Track(Mesh.SmoothArray);
   for J:=0 to I-1 do begin Equal(Mesh.VertexArray[J].X,0);Equal(Mesh.TextArray[J].U,0);Check(Mesh.SmoothArray[J]=0);end;
  end;
  C3MeshPacket.ReleaseMeshObj(Mesh);if I>0 then for J:=0 to 4 do Check(Watches[Ids[J]].Freed);
 end;
 New(Mesh);Mesh^:=C3MeshPacket.InitMeshObj(3,2,InitTextArray3DS or InitVFlagArray3DS or InitSmoothArray3DS);
 Mesh.NMats:=2;Mesh.ProcSize:=16;InitializeFields(Mesh^,InitMatArray3DS or InitProcData3DS);
 Check(Mesh.MatArray<>nil);Check(Mesh.ProcData<>nil);Check(Mesh.MatArray[0].Name='');Check(Mesh.MatArray[One].FaceIndex=nil);
 Mesh.VertexArray[0].X:=12.5;PByte(Mesh.ProcData)^:=77;
 Mesh.NVertices:=7;Mesh.NFaces:=5;Mesh.NTextVerts:=7;Mesh.NVFlags:=7;Mesh.NMats:=1;Mesh.ProcSize:=32;
 InitializeFields(Mesh^,InitVertexArray3DS or InitFaceArray3DS or InitTextArray3DS or InitVFlagArray3DS or InitSmoothArray3DS or InitMatArray3DS or InitProcData3DS);
 Equal(Mesh.VertexArray[0].X,12.5);Check(PByte(Mesh.ProcData)^=77);Check(Mesh.NVertices=7);
 Mesh.NVertices:=0;Mesh.NFaces:=0;Mesh.NTextVerts:=0;Mesh.NVFlags:=0;Mesh.NMats:=0;Mesh.ProcSize:=0;
 InitializeFields(Mesh^,InitVertexArray3DS or InitFaceArray3DS or InitTextArray3DS or InitVFlagArray3DS or InitSmoothArray3DS or InitMatArray3DS or InitProcData3DS);
 Check(Mesh.VertexArray=nil);Check(Mesh.FaceArray=nil);Check(Mesh.TextArray=nil);Check(Mesh.SmoothArray=nil);Check(Mesh.MatArray=nil);Check(Mesh.ProcData=nil);Check(Mesh.VFlagArray=nil);
 C3MeshPacket.ReleaseMeshObj(Mesh);
 C3MeshPacket.ReleaseMeshObj(nil);
end;
procedure ReleaseChecks;
var C:PCamera3DS;L:PLight3DS;A:PKFAmbient3DS;CM:PKFCamera3DS;OM:PKFMesh3DS;OL:PKFOmni3DS;SL:PKFSpot3DS;M:PMaterial3DS;
 Ids:array[0..31]of Integer;Ptrs:array[0..15]of Pointer;I,N:Integer;
begin
 New(C);FillChar(C^,SizeOf(C^),0);C.Name:='camera-'+IntToStr(Checks);Ids[0]:=Track(C);Ids[1]:=TrackString(C.Name);C3MeshPacket.ReleaseCamera(C);Check(Watches[Ids[0]].Freed);Check(Watches[Ids[1]].Freed);C3MeshPacket.ReleaseCamera(nil);
 New(L);FillChar(L^,SizeOf(L^),0);L.Name:='light-'+IntToStr(Checks);L.Exclude:=TStringList.Create;L.Exclude.Add('excluded');L.Spot:=Block(SizeOf(TSpotlight3DS));L.Spot.Projector.Bitmap:='projector-'+IntToStr(Checks);
 Ids[0]:=Track(L);Ids[1]:=TrackString(L.Name);Ids[2]:=Track(L.Exclude);Ids[3]:=Track(L.Spot);Ids[4]:=TrackString(L.Spot.Projector.Bitmap);C3MeshPacket.ReleaseLight(L);for I:=0 to 4 do Check(Watches[Ids[I]].Freed);
 New(A);FillChar(A^,SizeOf(A^),0);A.CKeys:=Block(8);A.Color:=Block(12);Ids[0]:=Track(A);Ids[1]:=Track(A.CKeys);Ids[2]:=Track(A.Color);C3MeshPacket.ReleaseAmbientLightMotion(A);for I:=0 to 2 do Check(Watches[Ids[I]].Freed);C3MeshPacket.ReleaseAmbientLightMotion(nil);
 New(CM);FillChar(CM^,SizeOf(CM^),0);CM.Name:='camera motion';CM.Parent:='parent';CM.TParent:='target';
 CM.PKeys:=Block(8);CM.Pos:=Block(8);CM.FKeys:=Block(8);CM.FOV:=Block(8);CM.RKeys:=Block(8);CM.Roll:=Block(8);CM.TKeys:=Block(8);CM.TPos:=Block(8);
 Ptrs[0]:=CM.PKeys;Ptrs[1]:=CM.Pos;Ptrs[2]:=CM.FKeys;Ptrs[3]:=CM.FOV;Ptrs[4]:=CM.RKeys;Ptrs[5]:=CM.Roll;Ptrs[6]:=CM.TKeys;Ptrs[7]:=CM.TPos;
 Ids[0]:=Track(CM);for I:=0 to 7 do Ids[I+1]:=Track(Ptrs[I]);C3MeshPacket.ReleaseCameraMotion(CM);for I:=0 to 8 do Check(Watches[Ids[I]].Freed);C3MeshPacket.ReleaseCameraMotion(nil);
 New(OM);FillChar(OM^,SizeOf(OM^),0);OM.Name:='object';OM.Parent:='parent';OM.Instance:='instance';
 OM.PKeys:=Block(8);OM.Pos:=Block(8);OM.RKeys:=Block(8);OM.Rot:=Block(8);OM.SKeys:=Block(8);OM.Scale:=Block(8);OM.MKeys:=Block(8);OM.Morph:=Block(8);OM.HKeys:=Block(8);
 Ptrs[0]:=OM.PKeys;Ptrs[1]:=OM.Pos;Ptrs[2]:=OM.RKeys;Ptrs[3]:=OM.Rot;Ptrs[4]:=OM.SKeys;Ptrs[5]:=OM.Scale;Ptrs[6]:=OM.MKeys;Ptrs[7]:=OM.Morph;Ptrs[8]:=OM.HKeys;
 Ids[0]:=Track(OM);for I:=0 to 8 do Ids[I+1]:=Track(Ptrs[I]);C3MeshPacket.ReleaseObjectMotion(OM);for I:=0 to 9 do Check(Watches[Ids[I]].Freed);C3MeshPacket.ReleaseObjectMotion(nil);
 New(OL);FillChar(OL^,SizeOf(OL^),0);OL.Name:='omni';OL.Parent:='parent';OL.PKeys:=Block(8);OL.Pos:=Block(8);OL.CKeys:=Block(8);OL.Color:=Block(8);
 Ids[0]:=Track(OL);Ids[1]:=Track(OL.PKeys);Ids[2]:=Track(OL.Pos);Ids[3]:=Track(OL.CKeys);Ids[4]:=Track(OL.Color);C3MeshPacket.ReleaseOmnilightMotion(OL);for I:=0 to 4 do Check(Watches[Ids[I]].Freed);C3MeshPacket.ReleaseOmnilightMotion(nil);
 New(SL);FillChar(SL^,SizeOf(SL^),0);SL.Name:='spot';SL.Parent:='parent';SL.TParent:='target';
 SL.PKeys:=Block(8);SL.Pos:=Block(8);SL.CKeys:=Block(8);SL.Color:=Block(8);SL.HKeys:=Block(8);SL.Hot:=Block(8);SL.FKeys:=Block(8);SL.Fall:=Block(8);SL.RKeys:=Block(8);SL.Roll:=Block(8);SL.TKeys:=Block(8);SL.TPos:=Block(8);
 Ptrs[0]:=SL.PKeys;Ptrs[1]:=SL.Pos;Ptrs[2]:=SL.CKeys;Ptrs[3]:=SL.Color;Ptrs[4]:=SL.HKeys;Ptrs[5]:=SL.Hot;Ptrs[6]:=SL.FKeys;Ptrs[7]:=SL.Fall;Ptrs[8]:=SL.RKeys;Ptrs[9]:=SL.Roll;Ptrs[10]:=SL.TKeys;Ptrs[11]:=SL.TPos;
 Ids[0]:=Track(SL);for I:=0 to 11 do Ids[I+1]:=Track(Ptrs[I]);C3MeshPacket.ReleaseSpotlightMotion(SL);for I:=0 to 12 do Check(Watches[Ids[I]].Freed);C3MeshPacket.ReleaseSpotlightMotion(nil);
 New(M);C3MaterialPacket.InitMaterial(M^);M.Name:='material-'+IntToStr(Checks);
 M.Texture.Map.Data:=Block(4);M.Texture.Mask.Data:=Block(4);M.Texture2.Map.Data:=Block(4);M.Texture2.Mask.Data:=Block(4);M.Opacity.Map.Data:=Block(4);M.Opacity.Mask.Data:=Block(4);M.Reflect.Mask.Data:=Block(4);M.Bump.Map.Data:=Block(4);M.Bump.Mask.Data:=Block(4);M.SpecMap.Map.Data:=Block(4);M.SpecMap.Mask.Data:=Block(4);M.ShinMap.Map.Data:=Block(4);M.ShinMap.Mask.Data:=Block(4);M.IllumMap.Map.Data:=Block(4);M.IllumMap.Mask.Data:=Block(4);
 Ptrs[0]:=M.Texture.Map.Data;Ptrs[1]:=M.Texture.Mask.Data;Ptrs[2]:=M.Texture2.Map.Data;Ptrs[3]:=M.Texture2.Mask.Data;Ptrs[4]:=M.Opacity.Map.Data;Ptrs[5]:=M.Opacity.Mask.Data;Ptrs[6]:=M.Reflect.Mask.Data;Ptrs[7]:=M.Bump.Map.Data;Ptrs[8]:=M.Bump.Mask.Data;Ptrs[9]:=M.SpecMap.Map.Data;Ptrs[10]:=M.SpecMap.Mask.Data;Ptrs[11]:=M.ShinMap.Map.Data;Ptrs[12]:=M.ShinMap.Mask.Data;Ptrs[13]:=M.IllumMap.Map.Data;Ptrs[14]:=M.IllumMap.Mask.Data;
 Ids[0]:=Track(M);Ids[1]:=TrackString(M.Name);for I:=0 to 14 do Ids[I+2]:=Track(Ptrs[I]);C3MeshPacket.ReleaseMaterial(M);for I:=0 to 16 do Check(Watches[Ids[I]].Freed);C3MeshPacket.ReleaseMaterial(nil);
end;
procedure ExtractionChecks;
var S:TMemoryStream;F:TFile3DS;Mesh:PMesh3DS;Mat:PMaterial3DS;P:PChunk3DS;I,J:Integer;Ids:array[0..15]of Integer;Raised:Boolean;
begin
 S:=Wire;F:=TFile3DS.Create;ReadChunkHook:=Decode;
 try
  F.LoadFromStream(S);Check(F.FStream=S);Check(not F.FOwnStream);
  Check(C3MeshPacket.GetMeshCount(F,F.FDatabase)=2);Check(F.FDatabase.ObjList.Count=3);Check(not F.FDatabase.ObjListDirty);Check(F.FDatabase.ObjList.List[One].Name='mesh-one');
  Check(C3MeshPacket.GetMaterialCount(F,F.FDatabase)=2);Check(not F.FDatabase.MatListDirty);
  P:=C3MeshPacket.FindMatEntryByIndex(F,F.FDatabase,1);Check(P<>nil);Check(C3MeshPacket.FindMatEntryByIndex(F,F.FDatabase,2)=nil);
  New(Mat);Mat^:=C3MeshPacket.GetMaterialByIndex(F,F.FDatabase,0);Check(Mat.Name='mat-one');C3MeshPacket.ReleaseMaterial(Mat);
  New(Mesh);Mesh^:=C3MeshPacket.GetMeshByIndex(F,F.FDatabase,0);
  Check(Mesh.Name='mesh-one');Check(Mesh.NVertices=3);Check(Mesh.NFaces=1);Check(Mesh.NTextVerts=3);Check(Mesh.NVFlags=3);Check(Mesh.NMats=2);
  for I:=0 to 2 do begin Equal(Mesh.VertexArray[I].X,I*3/4);Equal(Mesh.VertexArray[I].Y,(I*3+1)/4);Equal(Mesh.VertexArray[I].Z,(I*3+2)/4);Equal(Mesh.TextArray[I].U,I/4);Equal(Mesh.TextArray[I].V,(I*2+1)/8);Check(Mesh.VFlagArray[I]=(1 shl I));end;
  Check(Mesh.FaceArray[0].V1=0);Check(Mesh.FaceArray[0].V2=1);Check(Mesh.FaceArray[0].V3=2);Check(Mesh.FaceArray[0].Flag=5);Check(Mesh.SmoothArray[0]=$80000001);
  Check(Mesh.MatArray[0].Name='mat-one');Check(Mesh.MatArray[One].Name='mat-two');for I:=0 to 1 do begin Check(Mesh.MatArray[I].NFaces=1);Check(Mesh.MatArray[I].FaceIndex[0]=0);end;
  Check(Mesh.UseBoxmap);for I:=0 to 5 do Check(Mesh.Boxmap[I]='face-'+IntToStr(I));for I:=0 to 11 do Equal(Mesh.LocMatrix[I],I+0.5);
  Check(Mesh.UseMapInfo);Check(Mesh.Map.MapType=2);Equal(Mesh.Map.TileX,2);Equal(Mesh.Map.TileY,3);Equal(Mesh.Map.CenX,4);Equal(Mesh.Map.CenY,5);Equal(Mesh.Map.CenZ,6);Equal(Mesh.Map.Scale,7);for I:=0 to 11 do Equal(Mesh.Map.Matrix[I],I+8);Equal(Mesh.Map.PW,20);Equal(Mesh.Map.PH,21);Equal(Mesh.Map.CH,22);
  Check(Mesh.IsHidden);Check(Mesh.IsVisLofter);Check(Mesh.IsNoCast);Check(Mesh.IsMatte);Check(Mesh.IsFast);Check(Mesh.IsFrozen);Check(Mesh.IsNoRcvShad);Check(Mesh.UseProc);Check(Mesh.ProcName='procedural');Check(Mesh.ProcSize=4);Check(PCardinal(Mesh.ProcData)^=$12345678);Check(Mesh.MeshColor=1);
  Ids[0]:=Track(Mesh.VertexArray);Ids[1]:=Track(Mesh.FaceArray);Ids[2]:=Track(Mesh.TextArray);Ids[3]:=Track(Mesh.VFlagArray);Ids[4]:=Track(Mesh.SmoothArray);Ids[5]:=Track(Mesh.MatArray);Ids[6]:=Track(Mesh.MatArray[0].FaceIndex);Ids[7]:=Track(Mesh.MatArray[One].FaceIndex);Ids[8]:=Track(Mesh.ProcData);
  for I:=0 to Mesh.NMats-1 do Remember(Mesh.MatArray[I].Name);
  P:=C3MeshPacket.FindChunk(F.FDatabase.ObjList.List[One].Chunk,POINT_ARRAY);Check(P.Data.Dummy=nil);Check(C3MeshPacket.GetMeshMatCount(C3MeshPacket.FindChunk(F.FDatabase.ObjList.List[One].Chunk,MSH_MAT_GROUP))=2);
  C3MeshPacket.ReleaseMeshObj(Mesh);for I:=0 to 8 do Check(Watches[Ids[I]].Freed);
  New(Mesh);Mesh^:=C3MeshPacket.GetMeshByIndex(F,F.FDatabase,1);Check(Mesh.Name='mesh-empty');Check(Mesh.NVertices=0);Check(Mesh.NFaces=0);Check(Mesh.VertexArray=nil);Check(not Mesh.UseMapInfo);Equal(Mesh.Map.Scale,ExpectedMapScale);C3MeshPacket.ReleaseMeshObj(Mesh);
  New(Mesh);Mesh^:=C3MeshPacket.GetMeshByIndex(F,F.FDatabase,99);Check(Mesh.Name='');Check(Mesh.VertexArray=nil);C3MeshPacket.ReleaseMeshObj(Mesh);
  Raised:=False;try Mat:=nil;New(Mat);Mat^:=C3MeshPacket.GetMaterialByIndex(F,F.FDatabase,99);except on E:E3DSError do Raised:=True;end;Check(Raised);Dispose(Mat);
  Check(ReadCalls>10);
 finally
  C3MeshPacket.ReleaseChunkList(F.FDatabase.ObjList);C3MeshPacket.ReleaseChunkList(F.FDatabase.MatList);
  F.Free;ReadChunkHook:=nil;S.Free;DropStranded;
 end;
end;
procedure ErrorChecks;
var DB:TDatabase3DS;F:TFile3DS;M:TMesh3DS;Raised:Boolean;P:PChunk3DS;
begin
 Raised:=False;try C3MeshPacket.ShowError('fixture error');except on E:E3DSError do begin Raised:=True;Check(E.Message='fixture error');end;end;Check(Raised);
 Raised:=False;try C3MeshPacket.ShowErrorFormatted('item %d',[37]);except on E:E3DSError do begin Raised:=True;Check(E.Message='item 37');end;end;Check(Raised);
 FillChar(DB,SizeOf(DB),0);F:=TFile3DS.Create;try
  Raised:=False;try M:=C3MeshPacket.GetMeshByIndex(F,DB,0);except on E:E3DSError do Raised:=True;end;Check(Raised);
  P:=nil;C3MeshPacket.InitChunk(P);P.Tag:=$1234;DB.TopChunk:=P;Raised:=False;try M:=C3MeshPacket.GetMeshByIndex(F,DB,0);except on E:E3DSError do Raised:=True;end;Check(Raised);
  Raised:=False;try M:=C3MeshPacket.GetMeshEntryChunk(F,P);except on E:E3DSError do Raised:=True;end;Check(Raised);C3MeshPacket.ReleaseChunk(P);
 finally F.Free;end;
end;
begin
 One:=1;GetMemoryManager(OldMM);TestMM.GetMem:=MMGet;TestMM.FreeMem:=MMFree;TestMM.ReallocMem:=MMRealloc;SetMemoryManager(TestMM);
 try ChunkChecks;AllocationChecks;ExtractionChecks;ReleaseChecks;ErrorChecks;Writeln('checks ',Checks);finally SetMemoryManager(OldMM);end;
end.

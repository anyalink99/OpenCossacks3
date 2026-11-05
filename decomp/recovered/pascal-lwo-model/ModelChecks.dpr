program ModelChecks;
{$APPTYPE CONSOLE}
uses Classes,SysUtils,
 C3MeshNative in '..\pascal-mesh-geometry\C3MeshNative.pas',
 C3MeshSlots in '..\pascal-mesh-geometry\C3MeshSlots.pas',
 C3MeshGL in '..\pascal-mesh-geometry\C3MeshGL.pas',
 C3MeshGeometry in '..\pascal-mesh-geometry\C3MeshGeometry.pas',
 C3MeshDerived in '..\pascal-mesh-geometry\C3MeshDerived.pas',
 C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',
 C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',
 C3File3DS in '..\pascal-3ds-support\C3File3DS.pas',
 C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',
 C3ImportNative in '..\pascal-3ds-import\C3ImportNative.pas',
 C3ModelMeshABI,C3LWObjects,C3LWOImport,C3OBJSlots,C3OBJText;
const EditedPath=False;
type TTestOwner=class(TImportOwner)
 public Meshes:TMeshObjectList;constructor Create;destructor Destroy;override;
 function GetMeshObjects:TMeshObjectList;override;
 end;
var Checks,SurfaceCalls,RoundNo:Integer;
procedure Check(B:Boolean);begin Inc(Checks);if not B then raise Exception.CreateFmt('check %d round %d',[Checks,RoundNo]);end;
procedure Equal(A,B:Single);begin Check(Abs(A-B)<0.00001);end;
constructor TTestOwner.Create;begin inherited Create;Meshes:=TMeshObjectList.CreateOwned(Self);end;
destructor TTestOwner.Destroy;
begin while Meshes.Count>0 do Meshes.List[Meshes.Count-1].Free;Meshes.FTemporary.Free;Meshes.FTemporary:=nil;Meshes.Free;inherited;end;
function TTestOwner.GetMeshObjects:TMeshObjectList;begin Result:=Meshes;end;
procedure Surface(Reader:TLWOVectorFile;Surf:TLWSurf;LWO:TLWObjectFile);
begin Check(Surf.Name='mat');Inc(SurfaceCalls);end;
procedure ByteOut(S:TStream;B:Byte);begin S.WriteBuffer(B,1);end;
procedure BE16(S:TStream;W:Word);begin ByteOut(S,W shr 8);ByteOut(S,W);end;
procedure BE32(S:TStream;W:Cardinal);begin ByteOut(S,W shr 24);ByteOut(S,W shr 16);ByteOut(S,W shr 8);ByteOut(S,W);end;
procedure FloatOut(S:TStream;F:Single);var W:Cardinal;begin Move(F,W,4);BE32(S,W);end;
procedure IDOut(S:TStream;const ID:AnsiString);begin Check(Length(ID)=4);S.WriteBuffer(ID[1],4);end;
procedure S0(S:TStream;const Text:AnsiString);
begin if Length(Text)>0 then S.WriteBuffer(Text[1],Length(Text));ByteOut(S,0);if(Length(Text)+1)and 1<>0 then ByteOut(S,0);end;
procedure Chunk(S:TStream;const ID:AnsiString;Data:TMemoryStream);
begin IDOut(S,ID);BE32(S,Data.Size);Data.Position:=0;S.CopyFrom(Data,Data.Size);if Data.Size and 1<>0 then ByteOut(S,0);Data.Clear;end;
function MakeLWO(N:Integer):TMemoryStream;
var D:TMemoryStream;I:Integer;
begin
 Result:=TMemoryStream.Create;D:=TMemoryStream.Create;
 try
  IDOut(Result,'FORM');BE32(Result,0);IDOut(Result,'LWO2');
  BE16(D,0);BE16(D,0);FloatOut(D,0);FloatOut(D,0);FloatOut(D,0);S0(D,'layer');Chunk(Result,'LAYR',D);
  FloatOut(D,0);FloatOut(D,0);FloatOut(D,0);
  FloatOut(D,N+1);FloatOut(D,0);FloatOut(D,0);
  FloatOut(D,N+1);FloatOut(D,1);FloatOut(D,0);
  FloatOut(D,0);FloatOut(D,1);FloatOut(D,0);Chunk(Result,'PNTS',D);
  IDOut(D,'TXUV');BE16(D,2);S0(D,'uv');
  for I:=0 to 3 do begin BE16(D,I);FloatOut(D,I/4);FloatOut(D,I/8);end;Chunk(Result,'VMAP',D);
  IDOut(D,'FACE');BE16(D,4);for I:=0 to 3 do BE16(D,I);Chunk(Result,'POLS',D);
  IDOut(D,'SURF');BE16(D,0);BE16(D,0);Chunk(Result,'PTAG',D);
  S0(D,'mat');Chunk(Result,'TAGS',D);
  S0(D,'mat');S0(D,'');Chunk(Result,'SURF',D);
  Result.Position:=4;BE32(Result,Result.Size-8);Result.Position:=0;
 finally D.Free;end;
end;
procedure Models;
var I,J:Integer;S:TMemoryStream;L:TLWObjectFile;P:TLWPols;Points:TLWPnts;Layer:TLWLayr;
 O:TTestOwner;R:TLWOVectorFile;M:TModelMesh;G:TModelNormalFaceGroup;
 const Indices:array[0..5]of Integer=(0,1,2,0,2,3);
begin
 for I:=0 to 63 do begin
  RoundNo:=I;S:=MakeLWO(I);L:=TLWObjectFile.Create;
  try
   L.LoadFromStream(S);Check(L.ChunkCount=3);Check(L.TagToName(0)='mat');Check(L.SurfaceByTag[0].Name='mat');
   Layer:=TLWLayr(L.Chunks[0]);Check(Layer.Name='layer');Check(Layer.Items.Count=2);
   Points:=TLWPnts(Layer.Items[0]);P:=TLWPols(Layer.Items[1]);
   Check(Points.PntsCount=4);Check(Points.Items.Count=1);Check(P.PolsCount=1);Check(P.IndiceCount=5);
   for J:=0 to 3 do begin Check(P.Indices[J+1]=J);Check(Points.PntsInfo[J].npols=1);end;
   Equal(P.PolsInfo[0].norm[0],0);Equal(P.PolsInfo[0].norm[1],0);Equal(P.PolsInfo[0].norm[2],1);
   Check(Points.RootChunks=L.Chunks);Check(P.ParentChunk=Layer);
  finally L.Free;end;
  O:=TTestOwner.Create;R:=TLWOVectorFile.Create(O);
  try
   S.Position:=0;R.LoadFromStream(S);Check(O.Meshes.Count=1);M:=TModelMesh(O.Meshes[0]);
   Check(M.Name='layer');Check(M.Vertices.Count=4);Check(M.Normals.Count=6);Check(M.FaceGroups.Count=1);
   G:=TModelNormalFaceGroup(M.FaceGroups[0]);Check(G.MaterialName='mat');Check(G.VertexIndices.Count=6);
   for J:=0 to 5 do begin Check(G.VertexIndices[J]=Indices[J]);Check(G.TexCoordIndices[J]=Indices[J]);Check(G.NormalIndices[J]=J);end;
   for J:=0 to 3 do begin Equal(M.TexCoords[J][0],J/4);Equal(M.TexCoords[J][1],J/8);end;
   Equal(M.Vertices[1][0],I+1);Check(M.Owner=O.Meshes);
  finally R.Free;O.Free;S.Free;end;
 end;
 Check(SurfaceCalls=64);
end;
procedure TextModels;
var M:TMTLFile;R:TOBJVectorFile;O:TTestOwner;S:TMemoryStream;A:AnsiString;V,D:TVector;I:Integer;Raised:Boolean;
begin
 M:=TMTLFile.Create;
 try
  M.Add(' # comment ');M.Add('$ ignored');M.Add('');M.Add(' newmtl test ');M.Add('Kd 0.25 0.5 0.75');M.Add('map_Kd a'+#9+'b'+#9+'c');M.Add('NEWMTL next');M.Add('Ka 0.1 0.2 0.3');M.Prepare;
  Check(M.Count=5);Check(M.MaterialStringProperty('TEST','kd')='0.25 0.5 0.75');Check(M.MaterialStringProperty('test','Ka')='');Check(M.MaterialStringProperty('absent','Kd')='');
  Check(M.MaterialStringProperty('test','map_kd')='A B'+#9+'C');
  for I:=0 to 3 do D[I]:=10+I;V:=M.MaterialVectorProperty('test','missing',D);for I:=0 to 3 do Equal(V[I],D[I]);
  V:=M.MaterialVectorProperty('test','kd',D);Equal(V[0],0.25);Equal(V[1],0.5);Equal(V[2],0.75);Equal(V[3],0);
 finally M.Free;end;
 O:=TTestOwner.Create;R:=TOBJVectorFile.Create(O);S:=TMemoryStream.Create;
 try
  A:=StringOfChar('a',10239)+#9+'b'+#13#10+'two'+#10+'last';S.WriteBuffer(A[1],Length(A));S.Position:=0;R.FSourceStream:=S;
  R.ReadLine;Check(Length(R.FLine)=10241);Check(R.FLine[10240]=' ');Check(R.FLine[10241]='b');Check(R.FLineNo=1);
  R.ReadLine;Check(R.FLine='two');R.ReadLine;Check(R.FLine='last');Check(R.FEof);Check(R.FLineNo=3);
  Raised:=False;try R.Error('test error');except on E:EGLOBJFileError do begin Raised:=True;Check(E.LineNo=3);Check(E.Message='test error');end;end;Check(Raised);
 finally S.Free;R.Free;O.Free;end;
 if EditedPath then Check(ToDosPath('a/b/c')='a/b/c')else Check(ToDosPath('a/b/c')='a\b\c');
end;
begin
 try FixtureMode:=True;SurfaceFixture:=Surface;Models;TextModels;WriteLn('checks ',Checks);
 except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message);Halt(1);end;end;
end.

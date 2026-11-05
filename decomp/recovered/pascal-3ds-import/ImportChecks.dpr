program ImportChecks;
{$APPTYPE CONSOLE}
uses
 C3File3DS in '..\pascal-3ds-support\C3File3DS.pas',
 C3Types3DS in '..\pascal-3ds-support\C3Types3DS.pas',
 C3Const3DS in '..\pascal-3ds-support\C3Const3DS.pas',
 C3Utils3DS in '..\pascal-3ds-support\C3Utils3DS.pas',
 C3MeshNative in '..\pascal-mesh-geometry\C3MeshNative.pas',
 C3MeshGeometry in '..\pascal-mesh-geometry\C3MeshGeometry.pas',
 C3MeshSlots in '..\pascal-mesh-geometry\C3MeshSlots.pas',
 C3MeshGL in '..\pascal-mesh-geometry\C3MeshGL.pas',
 C3MeshDerived in '..\pascal-mesh-geometry\C3MeshDerived.pas',
 C3ImportNative,
 C3ImportSlots,
 C3Import3DS,SysUtils,Classes;

const ExpectedDefaultZ=1;
type
 TFixtureOwner=class(TImportOwner)
 public
  Meshes:TMeshObjectList;Calls:Integer;
  function GetMeshObjects:TMeshObjectList;override;
 end;
var Checks,MaterialCalls,MaterialFault:Integer;
 Owner:TFixtureOwner;Reader:TOSW3DSVectorFile;Stream:TMemoryStream;
procedure Check(Value:Boolean;const Why:String);
begin Inc(Checks);if not Value then raise Exception.Create(IntToStr(Checks)+': '+Why);end;
procedure Near(A,B:Single);begin Check(Abs(A-B)<0.00002,'float');end;
function TFixtureOwner.GetMeshObjects:TMeshObjectList;
begin Inc(Calls);Result:=Meshes;end;
function AllocateMaterial(Importer:TImportVectorFile;Materials:TMaterialList;const Name:AnsiString):AnsiString;
begin
 Inc(MaterialCalls);Check(Importer=Reader,'captured importer Self');Check(Materials<>nil,'reader material list');
 if MaterialFault=MaterialCalls then raise Exception.Create('Owned material fault');
 Result:='fixture/'+Name;
end;
procedure ClearMeshes;
var M:TMeshObject;G:TImportGroup;I:Integer;
begin
 while Owner.Meshes.Count>0 do begin
  M:=Owner.Meshes.GetMeshObject(0);
  for I:=0 to M.FaceGroups.Count-1 do begin G:=TImportGroup(M.FaceGroups[I]);G.VertexIndices.Free;G.VertexIndices:=nil;G.Free;end;
  M.FaceGroups.Count:=0;M.Free;
 end;
end;
procedure ClearFixture;
var I:Integer;
begin
 with MeshFixture do begin
  FreeMem(VertexArray);FreeMem(TextArray);FreeMem(FaceArray);FreeMem(SmoothArray);
  if MatArray<>nil then for I:=0 to NMats-1 do begin Finalize(MatArray[I]);FreeMem(MatArray[I].FaceIndex);end;
  FreeMem(MatArray);Finalize(MeshFixture);FillChar(MeshFixture,SizeOf(MeshFixture),0);
 end;
end;
procedure InitFixture(Faces:Integer;UV,Smooth:Boolean;Group:Cardinal);
var I:Integer;
begin
 ClearMeshes;ClearFixture;Owner.Calls:=0;MaterialCalls:=0;MaterialFault:=0;MeshCountFixture:=1;MaterialCountFixture:=0;
 MeshReads:=0;ReleaseCalls:=0;vGLVectorFileObjectsAllocateMaterials:=True;
 with MeshFixture do begin
  Name:='owned mesh';NVertices:=3;NFaces:=Faces;
  GetMem(VertexArray,3*SizeOf(TPoint3DS));FillChar(VertexArray^,3*SizeOf(TPoint3DS),0);
  VertexArray[1].X:=1;VertexArray[2].Y:=1;
  GetMem(FaceArray,Faces*SizeOf(TFace3DS));FillChar(FaceArray^,Faces*SizeOf(TFace3DS),0);
  for I:=0 to Faces-1 do begin FaceArray[I].V1:=0;FaceArray[I].V2:=1;FaceArray[I].V3:=2;end;
  if UV then begin
   NTextVerts:=3;GetMem(TextArray,3*SizeOf(TTexVert3DS));FillChar(TextArray^,3*SizeOf(TTexVert3DS),0);
   TextArray[1].U:=1;TextArray[2].V:=1;
  end;
  if Smooth then begin GetMem(SmoothArray,Faces*4);for I:=0 to Faces-1 do SmoothArray[I]:=Group;end;
 end;
 Stream.Clear;
 I:=$00064d4d;Stream.WriteBuffer(I,4);I:=0;Stream.WriteBuffer(I,2);Stream.Position:=0;
end;
procedure RunImport(Inverted:Boolean);
begin
 if Inverted then Reader.NormalsOrientation:=mnoInvert else Reader.NormalsOrientation:=mnoDefault;
 Reader.LoadFromStream(Stream);Check(Stream.Position=6,'borrowed stream stays alive at parsed end');
end;
procedure CheckMesh(ExpectedVertices,Faces:Integer;UV,Inverted:Boolean);
var M:TMeshObject;G:TImportGroup;I,J,V:Integer;Z:Single;
begin
 Check(Owner.Meshes.Count=1,'one output mesh');Check(Owner.Calls=1,'owner virtual getter');
 Check(MeshReads=1,'cached mesh read once');Check(ReleaseCalls=1,'source reader finally releases cache');
 M:=Owner.Meshes.GetMeshObject(0);Check(M.FName='owned mesh','mesh name');Check(M.FMode=momFaceGroups,'face group mode');
 Check(M.Vertices.Count=ExpectedVertices,'vertex count');Check(M.Normals.Count=ExpectedVertices,'normal count');
 if UV then Check(M.TexCoords.Count=ExpectedVertices,'UV duplication')else Check(M.TexCoords.Count=0,'no UV allocation');
 Z:=ExpectedDefaultZ;if Inverted then Z:=-Z;
 for I:=0 to ExpectedVertices-1 do begin
  V:=I mod 3;Near(M.Vertices[I][0],Ord(V=1));Near(M.Vertices[I][1],Ord(V=2));Near(M.Vertices[I][2],0);
  Near(M.Normals[I][0],0);Near(M.Normals[I][1],0);Near(M.Normals[I][2],Z);
  if UV then begin Near(M.TexCoords[I][0],Ord(V=1));Near(M.TexCoords[I][1],Ord(V=2));Near(M.TexCoords[I][2],0);end;
 end;
 if MeshFixture.NMats=0 then begin
  Check(M.FaceGroups.Count=1,'default group count');G:=TImportGroup(M.FaceGroups[0]);Check(G.MaterialName='','default material');
  Check(G.VertexIndices.Count=Faces*3,'triangle index count');
  for I:=0 to Faces-1 do for J:=0 to 2 do begin V:=MeshFixture.FaceArray[I].FaceRec[J];Check(G.VertexIndices[I*3+J]=V,'remapped triangle index');Check(V<ExpectedVertices,'index range');end;
 end;
end;
procedure GeometryCases;
var F,U,O,K,I,Expected:Integer;Group:Cardinal;
begin
 for U:=0 to 1 do for O:=0 to 1 do for F:=1 to 12 do begin
  InitFixture(F,U<>0,False,0);RunImport(O<>0);CheckMesh(F*3,F,U<>0,O<>0);
  InitFixture(F,U<>0,True,0);RunImport(O<>0);CheckMesh(F*3,F,U<>0,O<>0);
  for K:=0 to 31 do begin
   Group:=Cardinal(1)shl K;InitFixture(F,U<>0,True,Group);RunImport(O<>0);CheckMesh(3,F,U<>0,O<>0);
  end;
 end;
 for K:=0 to 3 do begin
  InitFixture(6,True,True,1);
  for I:=0 to 5 do case K of
   0:MeshFixture.SmoothArray[I]:=1 shl(I mod 2);
   1:MeshFixture.SmoothArray[I]:=1 shl(I mod 3);
   2:MeshFixture.SmoothArray[I]:=3;
   3:if I=0 then MeshFixture.SmoothArray[I]:=0;
  end;
  case K of 0:Expected:=6;1:Expected:=9;2:Expected:=3;else Expected:=6;end;
  RunImport(False);CheckMesh(Expected,6,True,False);
 end;
end;
procedure SkipCases;
var I:Integer;
begin
 for I:=0 to 2 do begin InitFixture(0,False,False,0);MeshFixture.NVertices:=I;RunImport(False);Check(Owner.Meshes.Count=0,'fewer than three vertices skipped');Check(ReleaseCalls=1,'skipped mesh cache released');Check(Owner.Calls=0,'skip before factory');end;
 InitFixture(1,False,False,0);MeshFixture.IsHidden:=True;RunImport(False);Check(Owner.Meshes.Count=0,'hidden mesh skipped');Check(ReleaseCalls=1,'hidden cache released');
 InitFixture(1,False,False,0);MeshCountFixture:=0;RunImport(False);Check(Owner.Meshes.Count=0,'empty object list');Check(MeshReads=0,'empty list not read');
end;
procedure Materials;
var I,J,K,F:Integer;G:TImportGroup;M:TMeshObject;
begin
 for K:=0 to 1 do begin
  InitFixture(6,True,True,1);MeshFixture.NMats:=2;GetMem(MeshFixture.MatArray,2*SizeOf(TObjMat3DS));FillChar(MeshFixture.MatArray^,2*SizeOf(TObjMat3DS),0);
  for I:=0 to 1 do begin MeshFixture.MatArray[I].Name:=Chr(Ord('A')+I);MeshFixture.MatArray[I].NFaces:=3;GetMem(MeshFixture.MatArray[I].FaceIndex,6);for J:=0 to 2 do MeshFixture.MatArray[I].FaceIndex[J]:=J*2+I;end;
  vGLVectorFileObjectsAllocateMaterials:=K<>0;RunImport(False);M:=Owner.Meshes.GetMeshObject(0);
  if K=0 then begin Check(M.FaceGroups.Count=1,'material allocation disabled');Check(MaterialCalls=0,'disabled material callback');Check(TImportGroup(M.FaceGroups[0]).VertexIndices.Count=18,'all faces copied');end
  else begin
   Check(MaterialCalls=2,'two captured material calls');Check(M.FaceGroups.Count=2,'two material groups');
   for I:=0 to 1 do begin G:=TImportGroup(M.FaceGroups[I]);Check(G.MaterialName='fixture/'+Chr(Ord('A')+I),'material name');Check(G.VertexIndices.Count=9,'material index count');for J:=0 to 2 do for F:=0 to 2 do Check(G.VertexIndices[J*3+F]=MeshFixture.FaceArray[J*2+I].FaceRec[F],'material face selection');end;
  end;
 end;
 InitFixture(1,False,True,1);MeshFixture.NMats:=1;GetMem(MeshFixture.MatArray,SizeOf(TObjMat3DS));FillChar(MeshFixture.MatArray^,SizeOf(TObjMat3DS),0);MeshFixture.MatArray[0].Name:='fault';MaterialFault:=1;
 try RunImport(False);Check(False,'material failure expected');except on E:Exception do Check(E.Message='Owned material fault','original callback error propagated');end;
 Check(ReleaseCalls=1,'reader finally on material exception');Check(Owner.Meshes.Count=1,'partial output preserved on exception');
 InitFixture(1,False,False,0);Stream.Size:=1;Stream.Position:=0;
 try RunImport(False);Check(False,'stream failure expected');except on E:EReadError do Check(True,'short input propagates');end;
 Check(Owner.Meshes.Count=0,'no output after header failure');Check(MeshReads=0,'no payload access after header failure');
end;
procedure Layout;
var Mesh:TImportMesh;Group:TImportGroup;
begin
 Check(SizeOf(TAffineVector)=12,'affine width');Check(SizeOf(TTexPoint)=8,'wire UV width');Check(SizeOf(TFace3DS)=8,'wire face width');
 Check(TOSW3DSVectorFile.InstanceSize=20,'reader size');Check(TImportMesh.InstanceSize=96,'mesh factory view size');Check(TImportGroup.InstanceSize=36,'group factory view size');
 Check(Cardinal(@Reader.NormalsOrientation)-Cardinal(Reader)=12,'normals field offset');
 Check(Cardinal(@MeshFixture.NVertices)-Cardinal(@MeshFixture)=12,'wire count offset');Check(Cardinal(@MeshFixture.NMats)-Cardinal(@MeshFixture)=$da,'wire material count offset');
 Check(TOSW3DSVectorFile.Capabilities=[dfcRead],'read capability');
end;
begin
 try
  FixtureMode:=True;Owner:=TFixtureOwner.Create;Owner.Meshes:=TMeshObjectList.CreateOwned(nil);Reader:=TOSW3DSVectorFile.Create(Owner);Stream:=TMemoryStream.Create;MaterialCallback:=AllocateMaterial;
  try Layout;GeometryCases;SkipCases;Materials;
  finally ClearMeshes;ClearFixture;Stream.Free;Reader.Free;Owner.Meshes.Free;Owner.Free;MaterialCallback:=nil;FixtureMode:=False;end;
  WriteLn('checks ',Checks);
 except on E:Exception do begin WriteLn(E.ClassName,': ',E.Message,' after ',Checks,' checks');Halt(1);end;end;
end.

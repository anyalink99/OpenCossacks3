unit C3MeshGeometry;
{ GLScene-derived native mesh geometry. Native boundaries live in C3MeshNative. }
{$C-}
interface
uses Classes,SysUtils,C3MeshNative,C3MeshSlots,C3MeshGL;
type
 TMeshObjectList=class;
 TMeshObjectMode=(momTriangles,momTriangleStrip,momFaceGroups);
 TRenderingOption=(moroGroupByMaterial);TRenderingOptions=set of TRenderingOption;
 TBaseMeshObject=class(TPersistentObject)
 public
  FName:AnsiString;FVertices,FNormals:TAffineVectorList;FVisible:Boolean;
  FMin,FMax:TAffineVector;
  property Vertices:TAffineVectorList read FVertices;property Normals:TAffineVectorList read FNormals;
  constructor Create;override;
  destructor Destroy;override;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  procedure PrepareGeometry;virtual;abstract;
  procedure RenderGeometry;virtual;abstract;
  procedure Clear;virtual;
  procedure GetExtents(var Min,Max:TAffineVector);virtual;
  procedure EnsureExtents;virtual;
  procedure ContributeToBarycenter(var CurrentSum:TAffineVector;var Nb:Integer);virtual;
  procedure Translate(const Delta:TAffineVector);virtual;
  function ExtractTriangles(TexCoords:TAffineVectorList=nil;Normals:TAffineVectorList=nil):TAffineVectorList;virtual;
  procedure V60;virtual;abstract;
  procedure BuildNormals(VertexIndices:TIntegerList;Mode:TMeshObjectMode;NormalIndices:TIntegerList=nil);
  procedure SetVertices(const Val:TAffineVectorList);procedure SetNormals(const Val:TAffineVectorList);
 end;
 TMeshObject=class(TBaseMeshObject)
 public
  FOwner:TMeshObjectList;FTexCoords:TAffineVectorList;FLightMapTexCoords:TTexPointList;
  FColors:TVectorList;FFaceGroups:TFaceGroups;FMode:TMeshObjectMode;FRenderingOptions:TRenderingOptions;
  FArraysDeclared,FLightMapArrayEnabled:Boolean;FLastLightMapIndex:Integer;
  FExtraTexCoords:TList;FPrimaryUV,FSecondaryUV:Integer;FCachedFrame:Integer;FNativeFlag:Boolean;
  property Mode:TMeshObjectMode read FMode;property FaceGroups:TFaceGroups read FFaceGroups;
  property TexCoords:TAffineVectorList read FTexCoords;
  property LightMapTexCoords:TTexPointList read FLightMapTexCoords;
  property Colors:TVectorList read FColors;
  procedure GetTriangleData(Tri:Integer;AList:TAffineVectorList;var V0,V1,V2:TAffineVector);
  procedure GetTriangleTexCoords(Tri:Integer;var V0,V1,V2:TAffineVector);
  procedure GetTriangleNormals(Tri:Integer;var V0,V1,V2:TAffineVector);
  procedure AccumulateTriangleData(Tri:Integer;AList:TAffineVectorList;const V0,V1,V2:TAffineVector);
  procedure BuildTangentSpace(BuildBinormals:Boolean=True;BuildTangents:Boolean=True);
  constructor CreateOwned(AOwner:TMeshObjectList);
  constructor Create;override;destructor Destroy;override;
  procedure WriteToFiler(Writer:TVirtualWriter);override;
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  procedure Clear;override;
  function ExtractTriangles(TexCoords:TAffineVectorList=nil;Normals:TAffineVectorList=nil):TAffineVectorList;override;
  function TriangleCount:Integer;virtual;
  procedure DeclareArraysToOpenGL(var mrci:TRenderContextInfo;EvenIfAlreadyDeclared:Boolean=False);
  procedure DisableOpenGLArrays(var mrci:TRenderContextInfo);
  procedure EnableLightMapArray(var mrci:TRenderContextInfo);
  procedure DisableLightMapArray(var mrci:TRenderContextInfo);
  procedure PrepareBuildList(var mrci:TRenderContextInfo);virtual;
  procedure BuildList(var mrci:TRenderContextInfo);virtual;abstract;
  procedure Prepare;virtual;
  function PointInObject(const APoint:TAffineVector):Boolean;virtual;
  procedure SetTexCoords(const Val:TAffineVectorList);procedure SetColors(const Val:TVectorList);
  procedure PrepareMaterialLibraryCache(MatLib:TObject);procedure DropMaterialLibraryCache;
  function ExtraTexCoords(Index:Integer):TAffineVectorList;
  function GetPrimaryTexCoords:TAffineVectorList;function GetSecondaryTexCoords:TAffineVectorList;
  procedure SetPrimaryUV(Value:Integer);procedure SetSecondaryUV(Value:Integer);
  property TexCoordsEx[Index:Integer]:TAffineVectorList read ExtraTexCoords;
  property Tangents:TAffineVectorList read GetSecondaryTexCoords;
  property Binormals:TAffineVectorList read GetPrimaryTexCoords;
 end;
 TMeshObjectList=class(TPersistentObjectList)
 public
  FOwner:TObject;FUnknown20:Integer;FCachedMorphCount:Integer;FTemporary:TAffineVectorList;
  constructor CreateOwned(AOwner:TObject);
  procedure ReadFromFiler(Reader:TVirtualReader);override;
  function GetMeshObject(Index:Integer):TMeshObject;
  procedure PrepareMaterialLibraryCache(MatLib:TObject);procedure DropMaterialLibraryCache;
  procedure PrepareBuildList(var mrci:TRenderContextInfo);virtual;abstract;
  procedure BuildList(var mrci:TRenderContextInfo);virtual;abstract;
  procedure Translate(const Delta:TAffineVector);
  procedure GetExtents(var Min,Max:TAffineVector);
  function TriangleCount:Integer;
  procedure FastMorphRender(var mrci:TRenderContextInfo;MorphIndex:Integer);
  procedure MorphTo(Index:Integer);procedure Lerp(Index1,Index2:Integer;Factor:Single);
  function MorphTargetCount:Integer;
  procedure SetSecondaryUV(Value:Integer);
  procedure SetSkinVertexCount(Value:Integer);procedure SetSkinBoneCount(Value:Integer);
  function SkinVertexCount:Integer;
  property Items[Index:Integer]:TMeshObject read GetMeshObject;default;
 end;
implementation
uses C3MeshDerived;
constructor TBaseMeshObject.Create;
begin
 FVertices:=TAffineVectorList.Create;FNormals:=TAffineVectorList.Create;FVisible:=True;
 FMin:=NullVector;FMax:=NullVector;inherited Create;
end;
destructor TBaseMeshObject.Destroy;begin FNormals.Free;FVertices.Free;inherited;end;
procedure TBaseMeshObject.WriteToFiler(Writer:TVirtualWriter);
begin
 inherited WriteToFiler(Writer);
 with Writer do begin WriteInteger(1);WriteString(FName);FVertices.WriteToFiler(Writer);FNormals.WriteToFiler(Writer);WriteBoolean(FVisible);end;
end;
procedure TBaseMeshObject.ReadFromFiler(Reader:TVirtualReader);
var ArchiveVersion:Integer;
begin
 inherited ReadFromFiler(Reader);ArchiveVersion:=Reader.ReadInteger;
 if ArchiveVersion in [0..1] then with Reader do begin
  FName:=ReadString;FVertices.ReadFromFiler(Reader);FNormals.ReadFromFiler(Reader);
  if ArchiveVersion>=1 then FVisible:=ReadBoolean else FVisible:=True;
 end else RaiseFilerException(ArchiveVersion);
end;
procedure TBaseMeshObject.Clear;begin FNormals.Clear;FVertices.Clear;end;
procedure TBaseMeshObject.GetExtents(var Min,Max:TAffineVector);begin FVertices.GetExtents(Min,Max);end;
procedure TBaseMeshObject.EnsureExtents;
begin if VectorEquals(FMin,FMax)and VectorEquals(FMin,NullVector)then GetExtents(FMin,FMax);end;
procedure TBaseMeshObject.ContributeToBarycenter(var CurrentSum:TAffineVector;var Nb:Integer);
begin AddVector(CurrentSum,FVertices.Sum);Nb:=Nb+FVertices.Count;end;
{ Carrier fixture model only: native Translate004F7544 remains installed unchanged. }
procedure TBaseMeshObject.Translate(const Delta:TAffineVector);var Mesh:TBaseMeshObject;begin Mesh:=Self;Mesh.FVertices.Translate(Delta);end;
function TBaseMeshObject.ExtractTriangles(TexCoords,Normals:TAffineVectorList):TAffineVectorList;
begin
 Result:=TAffineVectorList.Create;
 if(FVertices.Count mod 3)=0 then begin Result.Assign(FVertices);if Assigned(Normals)then Normals.Assign(FNormals);end;
end;
procedure TBaseMeshObject.SetVertices(const Val:TAffineVectorList);begin FVertices.Assign(Val);end;
procedure TBaseMeshObject.SetNormals(const Val:TAffineVectorList);begin FNormals.Assign(Val);end;
procedure TBaseMeshObject.BuildNormals(vertexIndices : TIntegerList; mode : TMeshObjectMode;
                                       normalIndices : TIntegerList = nil);
var
   i, base : Integer;
   n : TAffineVector;
   newNormals : TIntegerList;

   { Uninstalled model of native helper004F7554. Captured parent frame ABI is pinned. }
   function TranslateNewNormal(vertexIndex : Integer; var delta : TAffineVector):Integer;
   begin
      Result:=newNormals[vertexIndex];
      if Result<base then begin
         Result:=Normals.Add(NullVector);
         newNormals[vertexIndex]:=Result;
      end;
      AddVector(Normals.List[Result], delta);
   end;

begin
   if not Assigned(normalIndices) then begin
      // build bijection
      Normals.Clear;
      Normals.Count:=Vertices.Count;
      case mode of
         momTriangles : begin
            i:=0; while i<=vertexIndices.Count-3 do with Normals do begin
               with Vertices do begin
                  CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+1]],
                                  Items[vertexIndices[i+2]], n);
               end;
               with Normals do begin
                  TranslateItem(vertexIndices[i+0], n);
                  TranslateItem(vertexIndices[i+1], n);
                  TranslateItem(vertexIndices[i+2], n);
               end;
               Inc(i, 3);
            end;
         end;
         momTriangleStrip : begin
            i:=0; while i<=vertexIndices.Count-3 do with Normals do begin
               with Vertices do begin
                  if (i and 1)=0 then
                     CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+1]],
                                     Items[vertexIndices[i+2]], n)
                  else CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+2]],
                                       Items[vertexIndices[i+1]], n);
               end;
               with Normals do begin
                  TranslateItem(vertexIndices[i+0], n);
                  TranslateItem(vertexIndices[i+1], n);
                  TranslateItem(vertexIndices[i+2], n);
               end;
               Inc(i, 1);
            end;
         end;
      else
         Assert(False);
      end;
      Normals.Normalize;
   end else begin
      // add new normals
      base:=Normals.Count;
      newNormals:=TIntegerList.Create;
      newNormals.AddSerie(-1,0,Vertices.Count);
      case mode of
         momTriangles : begin
            i:=0; while i<=vertexIndices.Count-3 do begin
               with Vertices do begin
                  CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+1]],
                                  Items[vertexIndices[i+2]], n);
               end;
               with Normals do begin
                  normalIndices.Add(TranslateNewNormal(vertexIndices[i+0], n));
                  normalIndices.Add(TranslateNewNormal(vertexIndices[i+1], n));
                  normalIndices.Add(TranslateNewNormal(vertexIndices[i+2], n));
               end;
               Inc(i, 3);
            end;
         end;
         momTriangleStrip : begin
            i:=0; while i<=vertexIndices.Count-3 do begin
               with Vertices do begin
                  if (i and 1)=0 then
                     CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+1]],
                                     Items[vertexIndices[i+2]], n)
                  else CalcPlaneNormal(Items[vertexIndices[i+0]], Items[vertexIndices[i+2]],
                                       Items[vertexIndices[i+1]], n);
               end;
               with Normals do begin
                  normalIndices.Add(TranslateNewNormal(vertexIndices[i+0], n));
                  normalIndices.Add(TranslateNewNormal(vertexIndices[i+1], n));
                  normalIndices.Add(TranslateNewNormal(vertexIndices[i+2], n));
               end;
               Inc(i, 1);
            end;
         end;
      else
         Assert(False);
      end;
      for i:=base to Normals.Count-1 do
         NormalizeVector(Normals.List[i]);
      newNormals.Free;
   end;
end;
constructor TMeshObject.CreateOwned(AOwner:TMeshObjectList);
begin FOwner:=AOwner;Create;if Assigned(FOwner)then FOwner.Add(Self);end;
constructor TMeshObject.Create;
begin
 FMode:=momTriangles;FTexCoords:=TAffineVectorList.Create;FLightMapTexCoords:=TTexPointList.Create;
 FColors:=TVectorList.Create;FFaceGroups:=TFaceGroups.CreateOwned(Self);
 FExtraTexCoords:=TList.Create;FSecondaryUV:=1;FPrimaryUV:=2;FNativeFlag:=False;inherited;
end;
destructor TMeshObject.Destroy;
var I:Integer;
begin
 FFaceGroups.Free;FColors.Free;FTexCoords.Free;FLightMapTexCoords.Free;
 for I:=0 to FExtraTexCoords.Count-1 do TObject(FExtraTexCoords[I]).Free;
 FExtraTexCoords.Free;if Assigned(FOwner)then FOwner.Remove(Self);inherited;
end;
procedure TMeshObject.WriteToFiler(Writer:TVirtualWriter);
var I:Integer;
begin
 inherited WriteToFiler(Writer);
 with Writer do begin
  WriteInteger(2);FTexCoords.WriteToFiler(Writer);FLightMapTexCoords.WriteToFiler(Writer);
  FColors.WriteToFiler(Writer);FFaceGroups.WriteToFiler(Writer);WriteInteger(Integer(FMode));
  WriteInteger(SizeOf(FRenderingOptions));Write(FRenderingOptions,SizeOf(FRenderingOptions));
  WriteInteger(FExtraTexCoords.Count);
  for I:=0 to FExtraTexCoords.Count-1 do ExtraTexCoords(I).WriteToFiler(Writer);
  WriteInteger(FPrimaryUV);WriteInteger(FSecondaryUV);
 end;
end;
procedure TMeshObject.ReadFromFiler(Reader:TVirtualReader);
var ArchiveVersion,I,N:Integer;
begin
 inherited ReadFromFiler(Reader);ArchiveVersion:=Reader.ReadInteger;
 if ArchiveVersion in[0..2]then with Reader do begin
  FTexCoords.ReadFromFiler(Reader);
  if ArchiveVersion>=1 then FLightMapTexCoords.ReadFromFiler(Reader)else FLightMapTexCoords.Clear;
  FColors.ReadFromFiler(Reader);FFaceGroups.ReadFromFiler(Reader);FMode:=TMeshObjectMode(ReadInteger);
  if ReadInteger<>SizeOf(FRenderingOptions)then Assert(False);Read(FRenderingOptions,SizeOf(FRenderingOptions));
  if ArchiveVersion>=2 then begin
   N:=ReadInteger;for I:=0 to N-1 do ExtraTexCoords(I).ReadFromFiler(Reader);
   SetPrimaryUV(ReadInteger);SetSecondaryUV(ReadInteger);
  end;
 end else RaiseFilerException(ArchiveVersion);
end;
procedure TMeshObject.Clear;
var I:Integer;
begin inherited;FFaceGroups.Clear;FColors.Clear;FTexCoords.Clear;FLightMapTexCoords.Clear;
 for I:=0 to FExtraTexCoords.Count-1 do ExtraTexCoords(I).Clear;
end;
function TMeshObject.ExtractTriangles(TexCoords,Normals:TAffineVectorList):TAffineVectorList;
begin
 case FMode of
 momTriangles:begin Result:=inherited ExtractTriangles;if Assigned(TexCoords)then TexCoords.Assign(FTexCoords);if Assigned(Normals)then Normals.Assign(FNormals);end;
 momTriangleStrip:begin Result:=TAffineVectorList.Create;ConvertStripToList(FVertices,Result);if Assigned(TexCoords)then ConvertStripToList(FTexCoords,TexCoords);if Assigned(Normals)then ConvertStripToList(FNormals,Normals);end;
 momFaceGroups:begin Result:=TAffineVectorList.Create;FFaceGroups.AddToTriangles(Result,TexCoords,Normals);end;
 else Result:=nil;Assert(False);end;
end;
function TMeshObject.TriangleCount:Integer;
var I:Integer;
begin case FMode of
 momTriangles:Result:=FVertices.Count div 3;
 momTriangleStrip:begin Result:=FVertices.Count-2;if Result<0 then Result:=0;end;
 momFaceGroups:begin Result:=0;for I:=FFaceGroups.Count-1 downto 0 do Result:=Result+FFaceGroups[I].TriangleCount;end;
 else Result:=0;end;
end;
procedure TMeshObject.PrepareMaterialLibraryCache(MatLib:TObject);begin FFaceGroups.PrepareMaterialLibraryCache(MatLib);end;
procedure TMeshObject.DropMaterialLibraryCache;begin FFaceGroups.DropMaterialLibraryCache;end;
procedure TMeshObject.Prepare;
var I:Integer;begin for I:=0 to FFaceGroups.Count-1 do FFaceGroups[I].Prepare;end;
function TMeshObject.PointInObject(const APoint:TAffineVector):Boolean;
var Min,Max:TAffineVector;
begin GetExtents(Min,Max);Result:=(APoint[0]>=Min[0])and(APoint[1]>=Min[1])and(APoint[2]>=Min[2])and(APoint[0]<=Max[0])and(APoint[1]<=Max[1])and(APoint[2]<=Max[2]);end;
procedure TMeshObject.SetTexCoords(const Val:TAffineVectorList);begin FTexCoords.Assign(Val);end;
procedure TMeshObject.SetColors(const Val:TVectorList);begin FColors.Assign(Val);end;
function TMeshObject.ExtraTexCoords(Index:Integer):TAffineVectorList;
var I:Integer;
begin if Index>FExtraTexCoords.Count-1 then for I:=FExtraTexCoords.Count-1 to Index do FExtraTexCoords.Add(TAffineVectorList.Create);Result:=TAffineVectorList(FExtraTexCoords[Index]);end;
function TMeshObject.GetPrimaryTexCoords:TAffineVectorList;begin Result:=ExtraTexCoords(FPrimaryUV);end;
function TMeshObject.GetSecondaryTexCoords:TAffineVectorList;begin Result:=ExtraTexCoords(FSecondaryUV);end;
procedure TMeshObject.SetPrimaryUV(Value:Integer);begin if Value<>FPrimaryUV then FPrimaryUV:=Value;end;
procedure TMeshObject.SetSecondaryUV(Value:Integer);begin if Value<>FSecondaryUV then FSecondaryUV:=Value;end;
procedure TMeshObject.DeclareArraysToOpenGL(var mrci : TRenderContextInfo; evenIfAlreadyDeclared : Boolean = False);
var
   i : Integer;
   currentMapping : Integer;
begin
   if evenIfAlreadyDeclared or (not FArraysDeclared) then begin
      if Vertices.Count>0 then begin
         glEnableClientState(GL_VERTEX_ARRAY);
         glVertexPointer(3, GL_FLOAT, 0, Vertices.List);
      end else glDisableClientState(GL_VERTEX_ARRAY);
      if not mrci.ignoreMaterials then begin
         if Normals.Count>0 then begin
            glEnableClientState(GL_NORMAL_ARRAY);
            glNormalPointer(GL_FLOAT, 0, Normals.List);
         end else glDisableClientState(GL_NORMAL_ARRAY);
         if (Colors.Count>0) and (not mrci.ignoreMaterials) then begin
            glEnableClientState(GL_COLOR_ARRAY);
            glColorPointer(4, GL_FLOAT, 0, Colors.List);
         end else glDisableClientState(GL_COLOR_ARRAY);
         if TexCoords.Count>0 then begin
            xglEnableClientState(GL_TEXTURE_COORD_ARRAY);
            xglTexCoordPointer(2, GL_FLOAT, SizeOf(TAffineVector), TexCoords.List);
         end else xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
         if GL_ARB_multitexture then begin
            if LightMapTexCoords.Count>0 then begin
               glClientActiveTextureARB(GL_TEXTURE1_ARB);
               glTexCoordPointer(2, GL_FLOAT, 8, LightMapTexCoords.List);
               glEnableClientState(GL_TEXTURE_COORD_ARRAY);
            end;
            for i:=0 to FExtraTexCoords.Count-1 do begin
               if TexCoordsEx[i].Count>0 then begin
                  glClientActiveTextureARB(GL_TEXTURE0_ARB + i);
                  glTexCoordPointer(3, GL_FLOAT, SizeOf(TAffineVector), TexCoordsEx[i].List);
                  glEnableClientState(GL_TEXTURE_COORD_ARRAY);
               end;
            end;
            glClientActiveTextureARB(GL_TEXTURE0_ARB);
         end;
      end else begin
         glDisableClientState(GL_NORMAL_ARRAY);
         glDisableClientState(GL_COLOR_ARRAY);
         xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
      end;
      if GL_EXT_compiled_vertex_array and (LightMapTexCoords.Count=0) then
         glLockArraysEXT(0, vertices.Count);
      FLastLightMapIndex:=-1;
      FArraysDeclared:=True;
      FLightMapArrayEnabled:=False;
      if mrci.DrawState<>1 then FCachedFrame:=xglGetBitWiseMapping;
   end else begin
      if(not mrci.ignoreMaterials)and(mrci.DrawState<>1)then
         if TexCoords.Count>0 then begin
         currentMapping:=xglGetBitWiseMapping;
            if FCachedFrame<>currentMapping then begin
               xglEnableClientState(GL_TEXTURE_COORD_ARRAY);
               xglTexCoordPointer(2, GL_FLOAT, SizeOf(TAffineVector), TexCoords.List);
               FCachedFrame:=currentMapping;
            end;
         end;
   end;
end;

// DisableOpenGLArrays
//
procedure TMeshObject.DisableOpenGLArrays(var mrci : TRenderContextInfo);
var
   i : Integer;
begin
   if FArraysDeclared then begin
      DisableLightMapArray(mrci);
      if GL_EXT_compiled_vertex_array and (LightMapTexCoords.Count=0) then
         glUnLockArraysEXT;
      if Vertices.Count>0 then
         glDisableClientState(GL_VERTEX_ARRAY);
      if not mrci.ignoreMaterials then begin
         if Normals.Count>0 then
            glDisableClientState(GL_NORMAL_ARRAY);
         if (Colors.Count>0) and (not mrci.ignoreMaterials) then
            glDisableClientState(GL_COLOR_ARRAY);
         if TexCoords.Count>0 then
            xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
         if GL_ARB_multitexture then begin
            if LightMapTexCoords.Count>0 then begin
               glClientActiveTextureARB(GL_TEXTURE1_ARB);
               glDisableClientState(GL_TEXTURE_COORD_ARRAY);
            end;
            for i:=0 to FExtraTexCoords.Count-1 do begin
               if TexCoordsEx[i].Count>0 then begin
                  glClientActiveTextureARB(GL_TEXTURE0_ARB + i);
                  glDisableClientState(GL_TEXTURE_COORD_ARRAY);
               end;
            end;
            glClientActiveTextureARB(GL_TEXTURE0_ARB);
         end;
      end;
      FArraysDeclared:=False;
   end;
end;

// EnableLightMapArray
//
procedure TMeshObject.EnableLightMapArray(var mrci : TRenderContextInfo);
begin
   if GL_ARB_multitexture and (not mrci.ignoreMaterials) then begin
      Assert(FArraysDeclared);
      if not FLightMapArrayEnabled then begin
         glActiveTextureARB(GL_TEXTURE1_ARB);
         glEnable(GL_TEXTURE_2D);
         glActiveTextureARB(GL_TEXTURE0_ARB);
         FLightMapArrayEnabled:=True;
      end;
   end;
end;

// DisableLightMapArray
//
procedure TMeshObject.DisableLightMapArray(var mrci : TRenderContextInfo);
begin
   if GL_ARB_multitexture and FLightMapArrayEnabled then begin
      glActiveTextureARB(GL_TEXTURE1_ARB);
      glDisable(GL_TEXTURE_2D);
      glActiveTextureARB(GL_TEXTURE0_ARB);
      FLightMapArrayEnabled:=False;
   end;
end;

// PrepareMaterials
//
procedure TMeshObject.PrepareBuildList(var mrci : TRenderContextInfo);
var
   i : Integer;
begin
   if (Mode=momFaceGroups) and Assigned(mrci.materialLibrary) then begin
      for i:=0 to FaceGroups.Count-1 do with TFaceGroup(FaceGroups.List[i]) do begin
         if MaterialCache<>nil then
            MaterialCache.PrepareBuildList;
      end;
   end;
end;



constructor TMeshObjectList.CreateOwned(AOwner:TObject);
begin FOwner:=AOwner;FUnknown20:=0;FCachedMorphCount:=-1;FTemporary:=nil;Create;end;
procedure TMeshObjectList.ReadFromFiler(Reader:TVirtualReader);
var I:Integer;Mesh:TMeshObject;
begin inherited;
 for I:=0 to Count-1 do begin Mesh:=Items[I];Mesh.FOwner:=Self;
 if Mesh is TExternalSkeletonMesh then TExternalSkeletonMesh(Mesh).Prepare;end;
end;
function TMeshObjectList.GetMeshObject(Index:Integer):TMeshObject;begin Result:=TMeshObject(List[Index]);end;
procedure TMeshObjectList.PrepareMaterialLibraryCache(MatLib:TObject);
var I:Integer;begin for I:=0 to Count-1 do TMeshObject(List[I]).PrepareMaterialLibraryCache(MatLib);end;
procedure TMeshObjectList.DropMaterialLibraryCache;
var I:Integer;begin for I:=0 to Count-1 do TMeshObject(List[I]).DropMaterialLibraryCache;end;
procedure TMeshObjectList.Translate(const Delta:TAffineVector);
var I:Integer;begin for I:=0 to Count-1 do Items[I].Translate(Delta);end;
procedure TMeshObjectList.GetExtents(var Min,Max:TAffineVector);
var I,K:Integer;LMin,LMax:TAffineVector;
const Big:Single=1e30;Small:Single=-1e30;
begin SetVector(Min,Big,Big,Big);SetVector(Max,Small,Small,Small);
 for I:=0 to Count-1 do begin Items[I].GetExtents(LMin,LMax);
 for K:=0 to 2 do begin if LMin[K]<Min[K]then Min[K]:=LMin[K];if LMax[K]>Max[K]then Max[K]:=LMax[K];end;end;
end;
function TMeshObjectList.TriangleCount:Integer;
var I:Integer;begin Result:=0;for I:=0 to Count-1 do Result:=Result+Items[I].TriangleCount;end;
procedure TMeshObject.GetTriangleData(tri : Integer;
   AList : TAffineVectorList; var v0, v1, v2 : TAffineVector);
var
   i, LastCount, Count : Integer;
   fg : TFGVertexIndexList;
begin
   case Mode of
      momTriangles : begin
         v0:=AList[3*tri];
         v1:=AList[3*tri+1];
         v2:=AList[3*tri+2];
      end;
      momTriangleStrip : begin
         v0:=AList[tri];
         v1:=AList[tri+1];
         v2:=AList[tri+2];
      end;
      momFaceGroups : begin
         Count:=0;
         for i:=0 to FaceGroups.Count-1 do begin
            LastCount:=Count;
            fg:=TFGVertexIndexList(FaceGroups[i]);
            Count:=Count+fg.TriangleCount;
            if Count>tri then begin
               Count:=tri-LastCount;
               case fg.Mode of
                  fgmmTriangles, fgmmFlatTriangles : begin
                     v0:=AList[fg.VertexIndices[3*Count]];
                     v1:=AList[fg.VertexIndices[3*Count+1]];
                     v2:=AList[fg.VertexIndices[3*Count+2]];
                  end;
                  fgmmTriangleStrip : begin
                     v0:=AList[fg.VertexIndices[Count]];
                     v1:=AList[fg.VertexIndices[Count+1]];
                     v2:=AList[fg.VertexIndices[Count+2]];
                  end;
                  fgmmTriangleFan : begin
                     v0:=AList[fg.VertexIndices[0]];
                     v1:=AList[fg.VertexIndices[Count+1]];
                     v2:=AList[fg.VertexIndices[Count+2]];
                  end;
                  fgmmQuads : begin
                     if Count mod 2 = 0 then begin
                        v0:=AList[fg.VertexIndices[4*(Count div 2)]];
                        v1:=AList[fg.VertexIndices[4*(Count div 2)+1]];
                        v2:=AList[fg.VertexIndices[4*(Count div 2)+2]];
                     end else begin
                        v0:=AList[fg.VertexIndices[4*(Count div 2)]];
                        v1:=AList[fg.VertexIndices[4*(Count div 2)+2]];
                        v2:=AList[fg.VertexIndices[4*(Count div 2)+3]];
                     end;
                  end;
               else
                  Assert(False);
               end;
               break;
            end;
         end;

      end;
   else
      Assert(False);
   end;
end;
procedure TMeshObject.AccumulateTriangleData(tri : Integer;
   AList : TAffineVectorList; const v0, v1, v2 : TAffineVector);
var
   i, LastCount, Count : Integer;
   fg : TFGVertexIndexList;
begin
   case Mode of
      momTriangles : begin
         AddVector(AList.List[3*tri],v0);
         AddVector(AList.List[3*tri+1],v1);
         AddVector(AList.List[3*tri+2],v2);
      end;
      momTriangleStrip : begin
         AddVector(AList.List[tri],v0);
         AddVector(AList.List[tri+1],v1);
         AddVector(AList.List[tri+2],v2);
      end;
      momFaceGroups : begin
         Count:=0;
         for i:=0 to FaceGroups.Count-1 do begin
            LastCount:=Count;
            fg:=TFGVertexIndexList(FaceGroups[i]);
            Count:=Count+fg.TriangleCount;
            if Count>tri then begin
               Count:=tri-LastCount;
               case fg.Mode of
                  fgmmTriangles, fgmmFlatTriangles : begin
                     AddVector(AList.List[fg.VertexIndices[3*Count]],v0);
                     AddVector(AList.List[fg.VertexIndices[3*Count+1]],v1);
                     AddVector(AList.List[fg.VertexIndices[3*Count+2]],v2);
                  end;
                  fgmmTriangleStrip : begin
                     AddVector(AList.List[fg.VertexIndices[Count]],v0);
                     AddVector(AList.List[fg.VertexIndices[Count+1]],v1);
                     AddVector(AList.List[fg.VertexIndices[Count+2]],v2);
                  end;
                  fgmmTriangleFan : begin
                     AddVector(AList.List[fg.VertexIndices[0]],v0);
                     AddVector(AList.List[fg.VertexIndices[Count+1]],v1);
                     AddVector(AList.List[fg.VertexIndices[Count+2]],v2);
                  end;
                  fgmmQuads : begin
                     if Count mod 2 = 0 then begin
                        AddVector(AList.List[fg.VertexIndices[4*(Count div 2)]],v0);
                        AddVector(AList.List[fg.VertexIndices[4*(Count div 2)+1]],v1);
                        AddVector(AList.List[fg.VertexIndices[4*(Count div 2)+2]],v2);
                     end else begin
                        AddVector(AList.List[fg.VertexIndices[4*(Count div 2)]],v0);
                        AddVector(AList.List[fg.VertexIndices[4*(Count div 2)+2]],v1);
                        AddVector(AList.List[fg.VertexIndices[4*(Count div 2)+3]],v2);
                     end;
                  end;
               else
                  Assert(False);
               end;
               break;
            end;
         end;

      end;
   else
      Assert(False);
   end;
end;


procedure TMeshObject.GetTriangleTexCoords(Tri:Integer;var V0,V1,V2:TAffineVector);
var I,LastCount,Count:Integer;FG:TFaceGroup;
begin
 case Mode of
 momTriangles:begin V0:=FTexCoords[3*Tri];V1:=FTexCoords[3*Tri+1];V2:=FTexCoords[3*Tri+2];end;
 momTriangleStrip:begin V0:=FTexCoords[Tri];V1:=FTexCoords[Tri+1];V2:=FTexCoords[Tri+2];end;
 momFaceGroups:begin Count:=0;for I:=0 to FaceGroups.Count-1 do begin
 LastCount:=Count;FG:=FaceGroups[I];Count:=Count+FG.TriangleCount;
 if Count>Tri then begin Count:=Tri-LastCount;FG.TriangleTexCoords(Count,V0,V1,V2);Break;end;end;end;
 end;
end;

procedure TMeshObject.GetTriangleNormals(Tri:Integer;var V0,V1,V2:TAffineVector);
var I,LastCount,Count:Integer;FG:TFaceGroup;
begin
 case Mode of
 momTriangles:begin V0:=FNormals[3*Tri];V1:=FNormals[3*Tri+1];V2:=FNormals[3*Tri+2];end;
 momTriangleStrip:begin V0:=FNormals[Tri];V1:=FNormals[Tri+1];V2:=FNormals[Tri+2];end;
 momFaceGroups:begin Count:=0;for I:=0 to FaceGroups.Count-1 do begin
 LastCount:=Count;FG:=FaceGroups[I];Count:=Count+FG.TriangleCount;
 if Count>Tri then begin Count:=Tri-LastCount;FG.TriangleNormals(Count,V0,V1,V2);Break;end;end;end;
 end;
end;

procedure TMeshObject.BuildTangentSpace(
   buildBinormals : Boolean = True;
   buildTangents : Boolean = True);
var
   i,j        : Integer;
   v,n,t      : array[0..2] of TAffineVector;
   tangent,
   binormal   : array[0..2] of TAffineVector;
   vt,tt      : TAffineVector;
   interp,dot : Single;

   procedure SortVertexData(sortidx : Integer);
   begin
      if t[0][sortidx]<t[1][sortidx] then begin
         vt:=v[0];   tt:=t[0];
         v[0]:=v[1]; t[0]:=t[1];
         v[1]:=vt;   t[1]:=tt;
      end;
      if t[0][sortidx]<t[2][sortidx] then begin
         vt:=v[0];   tt:=t[0];
         v[0]:=v[2]; t[0]:=t[2];
         v[2]:=vt;   t[2]:=tt;
      end;
      if t[1][sortidx]<t[2][sortidx] then begin
         vt:=v[1];   tt:=t[1];
         v[1]:=v[2]; t[1]:=t[2];
         v[2]:=vt;   t[2]:=tt;
      end;
   end;

begin
   Tangents.Clear;
   Binormals.Clear;
   if buildTangents then Tangents.Count:=Vertices.Count;
   if buildBinormals then Binormals.Count:=Vertices.Count;
   for i:=0 to TriangleCount-1 do begin
      // Get triangle data
      GetTriangleData(i,Vertices,v[0],v[1],v[2]);
      GetTriangleNormals(i,n[0],n[1],n[2]);
      GetTriangleTexCoords(i,t[0],t[1],t[2]);

      for j:=0 to 2 do begin
         // Compute tangent
         if buildTangents then begin
            SortVertexData(1);

            if (t[2][1]-t[0][1]) = 0 then interp:=1
            else interp:=(t[1][1]-t[0][1])/(t[2][1]-t[0][1]);

            vt:=VectorLerp(v[0],v[2],interp);
            interp:=t[0][0]+(t[2][0]-t[0][0])*interp;
            vt:=VectorSubtract(vt,v[1]);
            if t[1][0]<interp then vt:=VectorNegate(vt);
            dot:=VectorDotProduct(vt,n[j]);
            vt[0]:=vt[0]-n[j][0]*dot;
            vt[1]:=vt[1]-n[j][1]*dot;
            vt[2]:=vt[2]-n[j][2]*dot;
            tangent[j]:=VectorNormalize(vt);
         end;

         // Compute Bi-Normal
         if buildBinormals then begin
            SortVertexData(0);

            if (t[2][0]-t[0][0]) = 0 then interp:=1
            else interp:=(t[1][0]-t[0][0])/(t[2][0]-t[0][0]);

            vt:=VectorLerp(v[0],v[2],interp);
            interp:=t[0][1]+(t[2][1]-t[0][1])*interp;
            vt:=VectorSubtract(vt,v[1]);
            if t[1][1]<interp then vt:=VectorNegate(vt);
            dot:=VectorDotProduct(vt,n[j]);
            vt[0]:=vt[0]-n[j][0]*dot;
            vt[1]:=vt[1]-n[j][1]*dot;
            vt[2]:=vt[2]-n[j][2]*dot;
            binormal[j]:=VectorNormalize(vt);
         end;
      end;

      if buildTangents then AccumulateTriangleData(i,Tangents,tangent[0],tangent[1],tangent[2]);
      if buildBinormals then AccumulateTriangleData(i,Binormals,binormal[0],binormal[1],binormal[2]);
   end;
   if buildTangents then Tangents.Normalize;
   if buildBinormals then Binormals.Normalize;
end;


procedure TMeshObjectList.MorphTo(Index:Integer);
var I:Integer;begin for I:=0 to Count-1 do if Items[I]is TMorphableMeshView then TMorphableMeshView(Items[I]).MorphTo(Index);end;
procedure TMeshObjectList.Lerp(Index1,Index2:Integer;Factor:Single);
var I:Integer;begin for I:=0 to Count-1 do if Items[I]is TMorphableMeshView then TMorphableMeshView(Items[I]).Lerp(Index1,Index2,Factor);end;
function TMeshObjectList.MorphTargetCount:Integer;
var I:Integer;
begin if FCachedMorphCount=-1 then begin FCachedMorphCount:=MaxInt;
 for I:=0 to Count-1 do if Items[I]is TMorphableMeshView then with TMorphableMeshView(Items[I])do
 if Self.FCachedMorphCount>MorphTargets.Count then Self.FCachedMorphCount:=MorphTargets.Count;
 if FCachedMorphCount=MaxInt then FCachedMorphCount:=0;end;Result:=FCachedMorphCount;
end;
procedure TMeshObjectList.SetSecondaryUV(Value:Integer);
var I:Integer;begin for I:=0 to Count-1 do Items[I].SetSecondaryUV(Value);end;
procedure TMeshObjectList.SetSkinVertexCount(Value:Integer);
var I:Integer;begin for I:=0 to Count-1 do if Items[I]is TSkinnedMeshView then TSkinnedMeshView(Items[I]).SetVertexCount(Value);end;
procedure TMeshObjectList.SetSkinBoneCount(Value:Integer);
var I:Integer;begin for I:=0 to Count-1 do if Items[I]is TSkinnedMeshView then TSkinnedMeshView(Items[I]).SetBoneCount(Value);end;
function TMeshObjectList.SkinVertexCount:Integer;
var I:Integer;begin Result:=0;for I:=0 to Count-1 do if Items[I]is TSkinnedMeshView then Inc(Result,TSkinnedMeshView(Items[I]).GetVertexCount);end;
procedure TMeshObjectList.FastMorphRender(var mrci:TRenderContextInfo;MorphIndex:Integer);
var Mesh:TMorphableMeshView;
 Vertices,Expanded:PVectorArray;Indices:PIntegerArray;FG:TTexturedFaceGroupView;VertexCount,IndexCount,I:Integer;
begin
 if Count>0 then begin
  Mesh:=TMorphableMeshView(Items[0]);
  if(Mesh.FMode=momFaceGroups)and(Mesh.FFaceGroups.Count>0)then begin
   if mrci.IgnoreMaterials then begin
    Vertices:=Mesh.MorphTargets.Item(MorphIndex).FVertices.List;
    VertexCount:=Mesh.MorphTargets.Item(MorphIndex).FVertices.Count;
    Indices:=TFGVertexIndexList(Mesh.FFaceGroups[0]).VertexIndices.List;
    IndexCount:=TFGVertexIndexList(Mesh.FFaceGroups[0]).VertexIndices.Count;
    glEnableClientState(GL_VERTEX_ARRAY);glVertexPointer(3,GL_FLOAT,0,Vertices);
    if GL_EXT_compiled_vertex_array then glLockArraysEXT(0,VertexCount);
    glDrawElements(GL_TRIANGLES,IndexCount,GL_UNSIGNED_INT,Indices);
    if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
    glDisableClientState(GL_VERTEX_ARRAY);
   end else begin
    if FTemporary=nil then FTemporary:=TAffineVectorList.Create;
    FG:=TTexturedFaceGroupView(Mesh.FFaceGroups[0]);
    Vertices:=Mesh.MorphTargets.Item(MorphIndex).FVertices.List;
    Mesh.MorphTargets.Item(MorphIndex);
    Indices:=FG.VertexIndices.List;IndexCount:=FG.VertexIndices.Count;
    if IndexCount<>FTemporary.Count then FTemporary.Count:=IndexCount;
    Expanded:=FTemporary.List;
    for I:=IndexCount-1 downto 0 do Expanded[I]:=Vertices[Indices[I]];
    glEnableClientState(GL_VERTEX_ARRAY);glVertexPointer(3,GL_FLOAT,0,Expanded);
    xglEnableClientState(GL_TEXTURE_COORD_ARRAY);
    xglTexCoordPointer(2,GL_FLOAT,SizeOf(TAffineVector),FG.TexCoords.List);
    if GL_EXT_compiled_vertex_array then glLockArraysEXT(0,IndexCount);
    glDrawArrays(GL_TRIANGLES,0,IndexCount);
    if GL_EXT_compiled_vertex_array then glUnlockArraysEXT;
    xglDisableClientState(GL_TEXTURE_COORD_ARRAY);glDisableClientState(GL_VERTEX_ARRAY);
   end;
  end;
 end;
end;
end.

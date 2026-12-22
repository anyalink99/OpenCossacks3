unit OSWFileLWO;
{$I oc3.inc}

{ The LightWave object loader of the native unit OSWFileLWO (code 0x5571B0..0x558006): TOSWLWOVectorFile
  (VMT 0x55713C, InstanceSize 0x1C; only LoadFromStream, slot 0x20, is overridden). The file is read by
  FileLWO.TLWObjectFile; this unit turns its chunk graph into mesh objects: one mesh per layer (points, TXUV
  vertex maps as texture coordinates, 2/3/4-corner polygons as triangle face groups per surface tag with the
  per-corner normals of FileLWO; texture coordinate index = vertex index), and one library material per surface
  (colour/diffuse/luminosity/specular/glossiness/transparency, reflection image as a cube-map texture).
  Bodies from the game disassembly (the decomp/recovered/pascal-lwo-model recovery as a reference for the five
  routines it covers; AddSurf 0x557918 only from the disassembly). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWApplicationFileIO, OSWVectorFileObjects, FileLWO;

type
  TOSWLWOVectorFile = class(TVectorFile)
  public
    FLWO: TLWObjectFile;                         { 14 }
    FPnts: TLWPnts;                              { 18 }
    procedure AddLayr(Layr: TLWLayr; LWO: TLWObjectFile);                       { 0x5571B0 }
    procedure AddSurf(Surf: TLWSurf; LWO: TLWObjectFile);                       { 0x557918 }
    procedure AddPnts(Pnts: TLWPnts; Mesh: TMeshObject);                        { 0x5572F0 }
    procedure AddPols(Pols: TLWPols; Mesh: TMeshObject);                        { 0x557364 }
    procedure AddVMap(VMap: TLWVMap; Mesh: TMeshObject);                        { 0x557D84 }
  public
    procedure LoadFromStream(AStream: TStream); override;                       { 0x557E9C }
  end;

implementation

uses
  D7Compare, OSWGeometry, OSWVectorLists, OSWTexture;

{ 0x5571B0: one mesh object per layer. As in the original the PNTS chunk is fetched (Items[Idx]) before Idx is
  tested, and the vertex maps are searched in that chunk unconditionally. }
procedure TOSWLWOVectorFile.AddLayr(Layr: TLWLayr; LWO: TLWObjectFile);
var
  Idx: Integer;
  Mesh: TMeshObject;
  Pnts: TLWPnts;
begin
  Mesh := TMeshObject.CreateOwned(Sub_005091FC.Sub_00509C98);
  Mesh.FName := Layr.Name;
  Mesh.FMode := momFaceGroups;

  Idx := Layr.Items.FindChunk(FindChunkById, @ID_PNTS);
  Pnts := TLWPnts(Layr.Items[Idx]);
  if Idx <> -1 then
    AddPnts(Pnts, Mesh);

  Idx := TLWPnts(Layr.Items[Idx]).Items.FindChunk(FindChunkById, @ID_VMAP);
  while Idx <> -1 do
  begin
    AddVMap(TLWVMap(Pnts.Items[Idx]), Mesh);
    Idx := Pnts.Items.FindChunk(FindChunkById, @ID_VMAP, Idx + 1);
  end;

  Idx := Layr.Items.FindChunk(FindChunkById, @ID_POLS);
  while Idx <> -1 do
  begin
    AddPols(TLWPols(Layr.Items[Idx]), Mesh);
    Idx := Layr.Items.FindChunk(FindChunkById, @ID_POLS, Idx + 1);
  end;
  FPnts := nil;
end;

{ 0x5572F0 }
procedure TOSWLWOVectorFile.AddPnts(Pnts: TLWPnts; Mesh: TMeshObject);
var
  i: Integer;
begin
  FPnts := Pnts;
  Mesh.FVertices.SetCapacity(Pnts.PntsCount);
  Mesh.FTexCoords.SetCapacity(Pnts.PntsCount);
  Mesh.FTexCoords.Sub_004A962C(Pnts.PntsCount);
  for i := 0 to Integer(Pnts.PntsCount) - 1 do
    Mesh.FVertices.Sub_004A9C10(PAffineVector(@Pnts.FPnts[i])^);
end;

{ 0x557364: FACE polygons only; for every SURF polygon tag one TFGVertexNormalTexIndexList (triangles) named
  after the surface. 2-corner polygons become the degenerate triangle (1, 2, 1), 4-corner ones (1, 2, 3) and
  (1, 3, 4); each corner adds its normal to the mesh normals. PART/SMGP tags and the CURV/PTCH/MBAL/BONE types
  are only compared, as in the original. }
procedure TOSWLWOVectorFile.AddPols(Pols: TLWPols; Mesh: TMeshObject);
var
  Idx: Integer;
  i, j, k, PolyIdx, NormIdx: Integer;
  TagPolys: TU2DynArray;
  FaceGrp: TFGVertexNormalTexIndexList;
  VertPolys: TU2DynArray;
  PTag: TLWPTag;

  procedure AddCorner(Corner, Normal: Integer);
  begin
    NormIdx := Mesh.FNormals.Sub_004A9C10(PAffineVector(@Pols.PolsInfo[TagPolys[j]].vnorms[Normal])^);
    FaceGrp.Sub_00507BE8(Pols.Indices[PolyIdx + Corner], NormIdx, Pols.Indices[PolyIdx + Corner]);
  end;

begin
  TagPolys := nil;
  VertPolys := nil;
  SetLength(VertPolys, 0);
  if SameID4(Pols.PolsType, POLS_TYPE_FACE) then
  begin
    Idx := Pols.Items.FindChunk(FindChunkById, @ID_PTAG);
    while Idx <> -1 do
    begin
      PTag := TLWPTag(Pols.Items[Idx]);
      if SameID4(PTag.MapType, PTAG_TYPE_SURF) then
      begin
        for i := 0 to PTag.TagCount - 1 do
        begin
          if PTag.GetPolsByTag(PTag.Tags[i], TagPolys) > 0 then
          begin
            FaceGrp := TFGVertexNormalTexIndexList.CreateOwned(Mesh.FFaceGroups);
            FaceGrp.FMaterialName := FLWO.SurfaceByTag[PTag.Tags[i]].Name;
            FaceGrp.FMode := fgmmTriangles;
            for j := 0 to Length(TagPolys) - 1 do
            begin
              PolyIdx := Pols.PolsByIndex[TagPolys[j]];
              case Pols.Indices[PolyIdx] of
                2:
                  begin
                    AddCorner(1, 0);
                    AddCorner(2, 1);
                    AddCorner(1, 0);
                  end;
                3:
                  for k := 1 to 3 do
                    AddCorner(k, k - 1);
                4:
                  begin
                    AddCorner(1, 0);
                    AddCorner(2, 1);
                    AddCorner(3, 2);
                    AddCorner(1, 0);
                    AddCorner(3, 2);
                    AddCorner(4, 3);
                  end;
              end;
            end;
            SetLength(TagPolys, 0);
          end;
        end;
      end
      else if SameID4(PTag.MapType, PTAG_TYPE_PART) then
      begin
      end
      else if SameID4(PTag.MapType, PTAG_TYPE_SMGP) then
      begin
      end;
      Idx := Pols.Items.FindChunk(FindChunkById, @ID_PTAG, Idx + 1);
    end;
  end
  else if SameID4(Pols.PolsType, POLS_TYPE_CURV) then
  begin
  end
  else if SameID4(Pols.PolsType, POLS_TYPE_PTCH) then
  begin
  end
  else if SameID4(Pols.PolsType, POLS_TYPE_MBAL) then
  begin
  end
  else if SameID4(Pols.PolsType, POLS_TYPE_BONE) then
  begin
  end;
  SetLength(TagPolys, 0);
end;

{ 0x557918: a library material per surface (only when the owner is a TOSWBaseMesh with a material library and
  the library has no material of that name yet). Colours: ambient (0, 0, 0, 1); diffuse COLR * DIFF with alpha
  TRAN; emission COLR * LUMI; specular COLR * SPEC; shininess Round(Power(2, 7 * GLOS)); TRAN <> 0 selects
  transparency blending. A double-sided surface (SIDE and 2) calls the inherited AssignTo of this vector file
  with the back properties, which raises EConvertError as in the original (the load is aborted). REFL > 0 with
  RFOP > 1 loads the RIMG clip's STIL image as a cube-map reflection texture (into this material, or into a new
  library material when the texture is already enabled) and sets Texture2Name to 'REFL_' + file name; texture
  errors are ignored when the owner ignores missing textures. }
procedure TOSWLWOVectorFile.AddSurf(Surf: TLWSurf; LWO: TLWObjectFile);
var
  Lib: TOSWMaterialLibrary;
  LibMat, TexLibMat: TOSWLibMaterial;
  Front: TOSWFaceProperties;
  Tran, Refl, Factor: Single;
  Colr: TVec12;
  V: TVector;
  W: Word;
  ClipIdx: Integer;
  ImgName: String;
  Tex: TOSWTexture;
begin
  if not (GetOwner is TOSWBaseMesh) then Exit;
  Lib := TOSWBaseMesh(GetOwner).FMaterialLibrary;
  if Lib = nil then Exit;
  LibMat := Lib.FMaterials.Sub_004F0D48(Surf.FName);
  if LibMat <> nil then Exit;

  LibMat := Lib.FMaterials.Sub_004F0C24;
  LibMat.Name := Surf.FName;
  Front := LibMat.FMaterial.FFrontProperties;

  Tran := Surf.FloatParam[ID_TRAN];
  if Tran <> 0 then
    LibMat.FMaterial.BlendingMode := bmTransparency;

  Colr := Surf.Vec3Param[ID_COLR];
  Sub_004A21E8(V, 0, 0, 0, 1);
  Front.FAmbient.Sub_004E9A90(V);

  Factor := Surf.FloatParam[ID_DIFF];
  Sub_004A21E8(V, Colr[0] * Factor, Colr[1] * Factor, Colr[2] * Factor, Tran);
  Front.FDiffuse.Sub_004E9A90(V);

  Factor := Surf.FloatParam[ID_LUMI];
  Sub_004A21E8(V, Colr[0] * Factor, Colr[1] * Factor, Colr[2] * Factor, 1);
  Front.FEmission.Sub_004E9A90(V);

  Factor := Surf.FloatParam[ID_SPEC];
  Sub_004A21E8(V, Colr[0] * Factor, Colr[1] * Factor, Colr[2] * Factor, 1);
  Front.FSpecular.Sub_004E9A90(V);

  Factor := Surf.FloatParam[ID_GLOS];
  Front.Shininess := Sub_004A6A5C(Sub_004A6410(2, 7 * Factor));

  W := Surf.WordParam[ID_SIDE];
  if (W and 2) = 2 then
    AssignTo(LibMat.FMaterial.BackProperties);

  Refl := Surf.FloatParam[ID_REFL];
  if NotTrue(Refl > 0) then Exit;
  W := Surf.WordParam[ID_RFOP];
  if not (W > 1) then Exit;
  W := Surf.VXParam[ID_RIMG];
  ClipIdx := Surf.RootChunks.FindChunk(FindClipByClipIndex, @W, 0);
  if ClipIdx = -1 then Exit;
  ImgName := String(PAnsiChar(TLWParentChunk(Surf.RootChunks[ClipIdx]).ParamAddr[ID_STIL]));
  ImgName := GetContentDir.FindContent(ToDosPath(ImgName));
  if not Sub_004C3618(ImgName) then Exit;
  try
    if not LibMat.FMaterial.Texture.Sub_004EC1A4 then
      TexLibMat := LibMat
    else
      TexLibMat := Lib.FMaterials.Sub_004F0C24;
    TexLibMat.FMaterial.Texture.FImage.LoadFromFile(ImgName);
    TexLibMat.FMaterial.Texture.Disabled := False;
    Tex := TexLibMat.FMaterial.Texture;
    Tex.MappingMode := tmmCubeMapReflection;
    if Refl < 100 then
      Tex.TextureMode := tmModulate
    else
      Tex.TextureMode := tmDecal;
    LibMat.Texture2Name := 'REFL_' + ExtractFileName(ImgName);
  except
    on ETexture do
      if not TOSWBaseMesh(Sub_005091FC).FIgnoreMissingTextures then
        raise;
  end;
end;

{ 0x557D84: TXUV maps set the texture coordinate of each mapped vertex to (u, v, 0); WGHT/MORF/SPOT only
  compared, as in the original }
procedure TOSWLWOVectorFile.AddVMap(VMap: TLWVMap; Mesh: TMeshObject);
var
  i: Integer;
begin
  if SameID4(VMap.VMapType, VMAP_TYPE_TXUV) then
  begin
    for i := 0 to VMap.ValueCount - 1 do
      Mesh.FTexCoords.Sub_004A9E64(VMap.Value[i].vert,
        Sub_004A2144(VMap.Value[i].values[0], VMap.Value[i].values[1], 0));
  end
  else if SameID4(VMap.VMapType, VMAP_TYPE_WGHT) then
  begin
  end
  else if SameID4(VMap.VMapType, VMAP_TYPE_MORF) then
  begin
  end
  else if SameID4(VMap.VMapType, VMAP_TYPE_SPOT) then
  begin
  end;
end;

{ 0x557E9C: surfaces first (materials), then layers (meshes); the object file is freed in any case }
procedure TOSWLWOVectorFile.LoadFromStream(AStream: TStream);
var
  Ind: Integer;
begin
  FLWO := TLWObjectFile.Create;
  try
    FLWO.LoadFromStream(AStream);
    Ind := FLWO.Chunks.FindChunk(FindChunkById, @ID_SURF, 0);
    while Ind <> -1 do
    begin
      AddSurf(TLWSurf(FLWO.Chunks[Ind]), FLWO);
      Ind := FLWO.Chunks.FindChunk(FindChunkById, @ID_SURF, Ind + 1);
    end;
    Ind := FLWO.Chunks.FindChunk(FindChunkById, @ID_LAYR, 0);
    while Ind <> -1 do
    begin
      AddLayr(TLWLayr(FLWO.Chunks[Ind]), FLWO);
      Ind := FLWO.Chunks.FindChunk(FindChunkById, @ID_LAYR, Ind + 1);
    end;
  finally
    FreeAndNil(FLWO);
  end;
end;

initialization
  { 0x557FE8 }
  Sub_004F70B4('lwo', 'Lightwave3D object file (6.0 or above)', TOSWLWOVectorFile);

end.

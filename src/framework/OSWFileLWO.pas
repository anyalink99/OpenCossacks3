unit OSWFileLWO;

// Adapted from the GLScene LightWave importer by Brian Johns under the Mozilla Public License.

interface

uses Classes, OSWVectorFileObjects, FileLWO;

type
  TOSWLWOVectorFile = class(TVectorFile) // @size $1C
  private
    FLWO: TLWObjectFile; // @offset $14
    FPnts: TLWPnts; // @offset $18
    procedure AddLayr(Layr: TLWLayr; LWO: TLWObjectFile); // @addr $5571B0
    procedure AddSurf(Surf: TLWSurf; LWO: TLWObjectFile); // @addr $557918
    procedure AddPnts(Pnts: TLWPnts; Mesh: TMeshObject); // @addr $5572F0
    procedure AddPols(Pols: TLWPols; Mesh: TMeshObject); // @addr $557364
    procedure AddVMap(VMap: TLWVMap; Mesh: TMeshObject); // @addr $557D84
  public
    procedure LoadFromStream(aStream: TStream); override; // @addr $557E9C @slot $20
  end;

implementation

// @unit-initialization $557FE8
// @unit-finalization $557FB8

uses SysUtils, OSWGeometry, OSWTexture, OSWApplicationFileIO;

function CalcTriNorm(v1,v2,v3: TVec12): TAffineVector;
var
  e1, e2: TAffineVector;
begin

  e1 := VectorSubtract(PAffineVector(@v2)^,PAffineVector(@v1)^);
  e2 := VectorSubtract(PAffineVector(@v3)^,PAffineVector(@v1)^);

  VectorCrossProduct(e1,e2,result);

  result := VectorNormalize(result);

end;

type
  TNormBuffer = record
    Count, LastTag: TU2;
  end;
  TNormBufferDynArray = array of TNormBuffer;

{ @routine $5571B0 TOSWLWOVectorFile_AddLayr }
procedure TOSWLWOVectorFile.AddLayr(Layr: TLWLayr; LWO: TLWObjectFile);
var
  Idx: Integer;
  Mesh: TMeshObject;
  Pnts: TLWPnts;
begin
  Mesh:=TMeshObject.CreateOwned(Owner.GetMeshObjects);

  with Mesh do
  begin
    Name:=Layr.Name;
    Mode:=momFaceGroups;
    Idx:=Layr.Items.FindChunk(FindChunkById,@ID_PNTS);

    if Idx<>-1 then
    begin
      Pnts:=TLWPnts(Layr.Items[Idx]);
      AddPnts(Pnts,Mesh);
      Idx:=Pnts.Items.FindChunk(FindChunkById,@ID_VMAP);

      while Idx<>-1 do
      begin
        AddVMap(TLWVMap(Pnts.Items[Idx]),Mesh);
        Idx := Pnts.Items.FindChunk(FindChunkById,@ID_VMAP,Idx + 1);
      end;
    end;
    Idx:=Layr.Items.FindChunk(FindChunkById,@ID_POLS);
    while Idx<>-1 do
    begin
      AddPols(TLWPols(Layr.Items[Idx]), Mesh);
      Idx := Layr.Items.FindChunk(FindChunkById,@ID_POLS, Idx + 1);
    end;
  end;
  FPnts:=nil;
end;
{ @end $5571B0 }

{ @routine $5572F0 TOSWLWOVectorFile_AddPnts }
procedure TOSWLWOVectorFile.AddPnts(Pnts: TLWPnts; Mesh: TMeshObject);
var
  i: Integer;
begin

  FPnts:=Pnts;
  with Mesh do
  begin
    Vertices.SetCapacity(Pnts.PntsCount);
    TexCoords.SetCapacity(Pnts.PntsCount);
    TexCoords.AddNulls(Pnts.PntsCount);

    for i := 0 to Pnts.PntsCount - 1 do
        Vertices.Add(PAffineVector(@Pnts.Pnts[i])^);
  end;
end;
{ @end $5572F0 }

{ @routine $557364 TOSWLWOVectorFile_AddPols }
procedure TOSWLWOVectorFile.AddPols(Pols: TLWPols; Mesh: TMeshObject);
var
  Idx: Integer;
  i,j,k, PolyIdx, NormIdx: Integer;
  TagPolys: TU2DynArray;
  FaceGrp: TFGVertexNormalTexIndexList;
  VertPolys: TU2DynArray;
begin
   SetLength(VertPolys, 0);
  with Pols do
  begin
    if PolsType=POLS_TYPE_FACE then
    begin

      Idx:=Items.FindChunk(FindChunkById,@ID_PTAG);
      while Idx<>-1 do
      begin
        with TLWPTag(Items[Idx]) do
        begin

          if MapType=PTAG_TYPE_SURF then
          begin
            for i:=0 to TagCount-1 do
            begin
              if GetPolsByTag(Tags[i],TagPolys)>0 then
              begin
                FaceGrp:=TFGVertexNormalTexIndexList.CreateOwned(Mesh.FaceGroups);
                FaceGrp.MaterialName:=FLWO.SurfaceByTag[Tags[i]].Name;
                FaceGrp.Mode:=fgmmTriangles;
                for j:=0 to Length(TagPolys)-1 do
                begin
                  PolyIdx:=PolsByIndex[TagPolys[j]];
                  case Indices[PolyIdx] of

                    2: begin
                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[0])^);
                      FaceGrp.Add(Indices[PolyIdx + 1],NormIdx,Indices[PolyIdx + 1]);

                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[1])^);
                      FaceGrp.Add(Indices[PolyIdx + 2],NormIdx,Indices[PolyIdx + 2]);

                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[0])^);
                      FaceGrp.Add(Indices[PolyIdx + 1],NormIdx,Indices[PolyIdx + 1]);

                    end;

                    3: for k:=1 to 3 do begin

                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[k-1])^);

                      FaceGrp.Add(Indices[PolyIdx + k],NormIdx,Indices[PolyIdx + k]);

                    end;

                    4: begin
                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[0])^);
                      FaceGrp.Add(Indices[PolyIdx + 1],NormIdx,Indices[PolyIdx + 1]);

                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[1])^);
                      FaceGrp.Add(Indices[PolyIdx + 2],NormIdx,Indices[PolyIdx + 2]);

                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[2])^);
                      FaceGrp.Add(Indices[PolyIdx + 3],NormIdx,Indices[PolyIdx + 3]);
                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[0])^);
                      FaceGrp.Add(Indices[PolyIdx + 1],NormIdx,Indices[PolyIdx + 1]);

                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[2])^);
                      FaceGrp.Add(Indices[PolyIdx + 3],NormIdx,Indices[PolyIdx + 3]);

                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[3])^);
                      FaceGrp.Add(Indices[PolyIdx + 4],NormIdx,Indices[PolyIdx + 4]);

                    end;

                  end;

                end;

                SetLength(TagPolys,0);

              end;

            end;

          end else
          if MapType=PTAG_TYPE_PART then
          begin
            {Todo: PTag PART}

          end else

          if MapType=PTAG_TYPE_SMGP then
          begin
            {Todo: PTag Smooth Group}

          end;
          Idx:=Items.FindChunk(FindChunkById,@ID_PTAG,Idx + 1);
        end;
      end;
    end else
    if PolsType=POLS_TYPE_CURV then
    begin
      {Todo: CURV Pols import}

    end else
    if PolsType=POLS_TYPE_PTCH then
    begin
      {Todo: NURBS Patch Pols import}

    end else
    if PolsType=POLS_TYPE_MBAL then
    begin
      {Todo: MetaBall type Pols import}

    end else
    if PolsType=POLS_TYPE_BONE then
    begin
      {Todo: Bone Pols import}

    end;
    SetLength(TagPolys,0);
  end;
end;
{ @end $557364 }

{ @routine $557918 TOSWLWOVectorFile_AddSurf }
procedure TOSWLWOVectorFile.AddSurf(Surf: TLWSurf; LWO: TLWObjectFile);
var
  matLib: TOSWMaterialLibrary;
  libMat: TOSWLibMaterial;
  tex2Mat: TOSWLibMaterial;
  colr: TColr12;
  FloatParm,tran, refl: TF4;
  WordParm: FileLWO.TU2;
  StrParm: string;
  Idx: integer;
begin
  if GetOwner is TOSWBaseMesh then
  begin
    matLib:=TOSWBaseMesh(GetOwner).MaterialLibrary;

    if Assigned(matLib) then
    begin

      libMat:=matLib.Materials.GetLibMaterialByName(Surf.Name);

      if not Assigned(libMat) then
      begin

        libMat:=matLib.Materials.Add;
        libMat.SetName(Surf.Name);

        with libMat.Material.FrontProperties do
        begin

          tran:=Surf.FloatParam[ID_TRAN];

          if tran<>0 then
            libMat.Material.BlendingMode := bmTransparency;

          colr:=Surf.Vec3Param[ID_COLR];
          Ambient.SetColorVector(VectorMake(0,0,0,1));

          (* Diffuse *)
          FloatParm:=Surf.FloatParam[ID_DIFF];
          Diffuse.SetColorVector(VectorMake(colr[0] * FloatParm,colr[1] * FloatParm,colr[2] * FloatParm,tran));

          (* Luminosity -> Emission *)
          FloatParm:=Surf.FloatParam[ID_LUMI];
          Emission.SetColorVector(VectorMake(colr[0] * FloatParm,colr[1] * FloatParm, colr[2] * FloatParm, 1));

          (* Specularity *)
          FloatParm:=Surf.FloatParam[ID_SPEC];
          Specular.SetColorVector(VectorMake(colr[0] * FloatParm,colr[1] * FloatParm, colr[2] * FloatParm, 1));

          (* Glossiness -> Shininess *)
          FloatParm:=Surf.FloatParam[ID_GLOS];
          SetShininess(OSWGeometry.Round(OSWGeometry.Power(2, 7 * FloatParm)));

          (* Polygon sidedness *)
          WordParm:=Surf.WordParam[ID_SIDE];
          if (WordParm and SIDE_BACK)=SIDE_BACK then
            AssignTo(libMat.Material.BackProperties);

          (* Reflection settings *)
          refl:=Surf.FloatParam[ID_REFL];
          if refl>0 then
          begin
            WordParm:=Surf.WordParam[ID_RFOP];
            if WordParm>RFOP_RAYTRACEANDBACKDROP then
            begin

              WordParm:=Surf.VXParam[ID_RIMG];
              Idx:=Surf.RootChunks.FindChunk(FindClipByClipIndex,@WordParm);

              if Idx<>-1 then
              begin
                StrParm:=PChar(TLWClip(Surf.RootChunks[Idx]).ParamAddr[ID_STIL]);
                StrParm:=GetContentDir.FindContent(ToDosPath(StrParm));
                if FileStreamExists(StrParm) then
                try
                  if (not libMat.Material.GetTexture.GetEnabled) then
                    tex2Mat:=libMat
                  else
                    tex2Mat:=matLib.Materials.Add;

                  with tex2Mat do
                  begin

                    Material.GetTexture.Image.LoadFromFile(StrParm);
                    Material.GetTexture.SetDisabled(False);

                    with Material.GetTexture do
                    begin
                      MappingMode := tmmCubeMapReflection;
                      if refl < 100 then
                        SetTextureMode(tmBlend)
                      else
                        SetTextureMode(tmDecal);
                    end;
                  end;
                  libMat.SetTexture2Name('REFL_' + ExtractFileName(StrParm));
                except
                  on E: ETexture do begin
                    if not Self.Owner.IgnoreMissingTextures then
                      raise;
                  end;
                end;
              end;
            end;
          end;

        end;

      end;

    end;

  end;

end;
{ @end $557918 }

{ @routine $557D84 TOSWLWOVectorFile_AddVMap }
procedure TOSWLWOVectorFile.AddVMap(VMap: TLWVMap; Mesh: TMeshObject);
var
  i: integer;
begin

  with VMap, Mesh do
  begin
    if VMapType = VMAP_TYPE_TXUV then
    begin

      for i := 0 to ValueCount - 1 do
        TexCoords.Put(Value[i].vert, AffineVectorMake(Value[i].values[0], Value[i].values[1], 0));

    end else
    if VMapType = VMAP_TYPE_WGHT then
    begin
      {Todo: WeightMap import}

    end else
    if VMapType = VMAP_TYPE_MORF then
    begin
      {Todo: Morph target (relative) import}

    end else
    if VMapType = VMAP_TYPE_SPOT then
    begin
      {Todo: Morph target (absolute) import}

    end;

  end;
end;
{ @end $557D84 }

{ @routine $557E9C TOSWLWOVectorFile_LoadFromStream }
procedure TOSWLWOVectorFile.LoadFromStream(aStream: TStream);
var
  Ind: Integer;
begin
  FLWO := TLWObjectFile.Create;

  with FLWO do
  try

    LoadFromStream(aStream);
    Ind := Chunks.FindChunk(FindChunkById,@ID_SURF,0);

    while Ind <> -1 do
    begin

      AddSurf(TLWSurf(Chunks[Ind]), FLWO);

      Ind := Chunks.FindChunk(FindChunkById,@ID_SURF,Ind + 1);

    end;
    Ind := Chunks.FindChunk(FindChunkById,@ID_LAYR,0);

    while Ind <> -1 do
    begin

      AddLayr(TLWLayr(Chunks[Ind]),FLWO);

      Ind := Chunks.FindChunk(FindChunkById,@ID_LAYR,Ind + 1);

    end;

  finally

    FreeAndNil(FLWO);

  end;
end;
{ @end $557E9C }

initialization
  RegisterVectorFileFormat('lwo', 'Lightwave3D object file (6.0 or above)', TOSWLWOVectorFile);

finalization

end.

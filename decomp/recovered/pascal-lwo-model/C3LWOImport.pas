//
// This unit is part of the GLScene Project, http://glscene.org
//
{: GLFileLWO<p>

    Support-code to load Lightwave LWO Files (v6.0+, partial support).<p>

	<b>History : </b><font size=-1><ul>
      <li>14/11/02 - EG - Added header, fixed warnings
      <li>16/11/02 - BJ - Added smooth normals with crease angle
      <li>17/11/02 - BJ - Added 2 and 4 point ngons -> triangles
      <li>17/11/02 - BJ - Added Enviroment Map Image -> Cubic Projection Map
   </ul><p>

   Original code: "Brian Johns" <brianjohns1@hotmail.com>
}
unit C3LWOImport;

interface

uses Classes,C3ImportNative,C3MeshNative,C3MeshGeometry,C3ModelMeshABI,C3LWObjects;
type TMeshObject=TModelMesh;TFGVertexNormalTexIndexList=TModelNormalFaceGroup;TVectorFile=TImportVectorFile;PVector3f=^TAffineVector;TVector3f=TAffineVector;

type
  TLWOVectorFile = class (TVectorFile)
  public
    FLWO: TLWObjectFile;
    FPnts: TLWPnts;
    procedure AddLayr(Layr: TLWLayr; LWO: TLWObjectFile);
    procedure AddSurf(Surf: TLWSurf; LWO: TLWObjectFile);
    procedure AddPnts(Pnts: TLWPnts; Mesh: TMeshObject);
    procedure AddPols(Pols: TLWPols; Mesh: TMeshObject);
    procedure AddVMap(VMap: TLWVMap; Mesh: TMeshObject);
  public
    procedure LoadFromStream(aStream: TStream); override;
  end;

var SurfaceFixture:procedure(Reader:TLWOVectorFile;Surf:TLWSurf;LWO:TLWObjectFile);
implementation

uses SysUtils;
function AffineVectorMake(X,Y,Z:Single):TAffineVector;begin Result[0]:=X;Result[1]:=Y;Result[2]:=Z;end;

type
  TNormBuffer = record
    count,lasttag: TU2;
  end;
  TNormBufferDynArray = array of TNormBuffer;

{ TLWOVectorFile }

{
******************************* TLWOVectorFile *******************************
}
procedure TLWOVectorFile.AddLayr(Layr: TLWLayr; LWO: TLWObjectFile);
var
  Idx: Integer;
  Mesh: TMeshObject;
  Pnts: TLWPnts;
begin
  // Add mesh
  Mesh:=TMeshObject.CreateOwned(Owner.MeshObjects);

  with Mesh do
  begin
    Name:=Layr.Name;
    Mode:=momFaceGroups;

    // pnts
    Idx:=Layr.Items.FindChunk(FindChunkById,@ID_PNTS);

    Pnts:=TLWPnts(Layr.Items[Idx]);

    if Idx<>-1 then
      AddPnts(Pnts,Mesh);

    // vertex maps
    Idx:=TLWPnts(Layr.Items[Idx]).Items.FindChunk(FindChunkById,@ID_VMAP);

    while Idx<>-1 do
    begin
      AddVMap(TLWVMap(Pnts.Items[Idx]),Mesh);
      Idx := Pnts.Items.FindChunk(FindChunkById,@ID_VMAP,Idx + 1);
    end;

    // Polygons
    Idx:=Layr.Items.FindChunk(FindChunkById,@ID_POLS);
    while Idx<>-1 do
    begin
      AddPols(TLWPols(Layr.Items[Idx]),Mesh);
      Idx := Layr.Items.FindChunk(FindChunkById,@ID_POLS, Idx + 1);
    end;
//    Normals.Normalize;
  end;
  FPnts:=nil;
end;

procedure TLWOVectorFile.AddPnts(Pnts: TLWPnts; Mesh: TMeshObject);
var
  i: Integer;
begin

  FPnts:=Pnts;
  with Mesh do
  begin
    Vertices.Capacity:=Pnts.PntsCount;
    TexCoords.Capacity:=Pnts.PntsCount;
    TexCoords.AddNulls(Pnts.PntsCount);

    for i := 0 to Pnts.PntsCount - 1 do
        Vertices.Add(PAffineVector(@Pnts.Pnts[i])^);
  end;
end;

procedure TLWOVectorFile.AddPols(Pols: TLWPols; Mesh: TMeshObject);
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
    // face type pols chunk
    if PolsType=POLS_TYPE_FACE then
    begin

      Idx:=Items.FindChunk(FindChunkById,@ID_PTAG);
      while Idx<>-1 do
      begin
        with TLWPTag(Items[Idx]) do
        begin

          if MapType=PTAG_TYPE_SURF then
          begin

            // for each tag
            for i:=0 to TagCount-1 do
            begin

              // get polygons using this tag
              if GetPolsByTag(Tags[i],TagPolys)>0 then
              begin
                // make the facegroup and set the material name
                FaceGrp:=TFGVertexNormalTexIndexList.CreateOwned(Mesh.FaceGroups);
                FaceGrp.MaterialName:=FLWO.SurfaceByTag[Tags[i]].Name;
                FaceGrp.Mode:=fgmmTriangles;

                // for each polygon in the current surface Tags[i]
                for j:=0 to Length(TagPolys)-1 do
                begin
                  PolyIdx:=PolsByIndex[TagPolys[j]];

                  // triple 2,3 and 4 point ngons
                  case Indices[PolyIdx] of

                    2: begin

                      // triangle line segment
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

                      // triangle A
                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[0])^);
                      FaceGrp.Add(Indices[PolyIdx + 1],NormIdx,Indices[PolyIdx + 1]);

                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[1])^);
                      FaceGrp.Add(Indices[PolyIdx + 2],NormIdx,Indices[PolyIdx + 2]);

                      NormIdx:=Mesh.Normals.Add(PVector3f(@PolsInfo[TagPolys[j]].vnorms[2])^);
                      FaceGrp.Add(Indices[PolyIdx + 3],NormIdx,Indices[PolyIdx + 3]);

                      // triangle B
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

    // curv type pols chunk (catmull-rom splines)
    if PolsType=POLS_TYPE_CURV then
    begin
      {Todo: CURV Pols import}

    end else

    // nurbs patch pols type chunk
    if PolsType=POLS_TYPE_PTCH then
    begin
      {Todo: NURBS Patch Pols import}

    end else

    // metaball pols type chunk
    if PolsType=POLS_TYPE_MBAL then
    begin
      {Todo: MetaBall type Pols import}

    end else

    // bone pols type chunk
    if PolsType=POLS_TYPE_BONE then
    begin
      {Todo: Bone Pols import}

    end;
    SetLength(TagPolys,0);
  end;
end;

{ Uninstalled native material boundary. Only explicit owned CPU fixtures may supply it. }
procedure TLWOVectorFile.AddSurf(Surf:TLWSurf;LWO:TLWObjectFile);
begin if not Assigned(SurfaceFixture)then raise Exception.Create('Explicit LWO surface fixture required');SurfaceFixture(Self,Surf,LWO);end;

procedure TLWOVectorFile.AddVMap(VMap: TLWVMap; Mesh: TMeshObject);
var
  i: integer;
begin

  with VMap, Mesh do
  begin

    // texture coords
    if VMapType = VMAP_TYPE_TXUV then
    begin

      for i := 0 to ValueCount - 1 do
        TexCoords.Items[Value[i].vert] := AffineVectorMake(Value[i].values[0], Value[i].values[1], 0);

    end else

    // vertex weight map
    if VMapType = VMAP_TYPE_WGHT then
    begin
      {Todo: WeightMap import}

    end else

    // vertex morph (relative)
    if VMapType = VMAP_TYPE_MORF then
    begin
      {Todo: Morph target (relative) import}


    end else

    // vertex morph (absolute)
    if VMapType = VMAP_TYPE_SPOT then
    begin
      {Todo: Morph target (absolute) import}


    end;

  end;
end;

procedure TLWOVectorFile.LoadFromStream(aStream: TStream);
var
  Ind: Integer;
begin
  FLWO := TLWObjectFile.Create;

  with FLWO do
  try

    LoadFromStream(aStream);

    // Add Surfaces to material list
    Ind := Chunks.FindChunk(FindChunkById,@ID_SURF,0);

    while Ind <> -1 do
    begin

      AddSurf(TLWSurf(Chunks[Ind]), FLWO);

      Ind := Chunks.FindChunk(FindChunkById,@ID_SURF,Ind + 1);

    end;

    // Lw layer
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

end.

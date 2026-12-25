unit OSWFile3DS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWApplicationFileIO, OSWVectorFileObjects, OSWVectorTypes;

type
  { InstanceSize 20 }
  TOSW3DSVectorFile = class(TVectorFile)
  public
    function Capabilities: TDataFileCapabilities; override; // @00562E04
    procedure LoadFromStream(Stream: TStream); override;
  end;

implementation

uses
  OSWGeometry, OSWVectorLists, OSWTexture, Types3DS, File3DS;

type
  TSmoothIndexEntry = array[0..31] of Cardinal;
  PTexPoint = ^TTexPoint;
  PSmoothIndexArray = ^TSmoothIndexArray;
  TSmoothIndexArray = array[0..MaxInt shr 8] of TSmoothIndexEntry;

function TOSW3DSVectorFile.Capabilities: TDataFileCapabilities; {@00562E04}
begin
end;

{ Tests the bit of a vertex. }
function IsVertexMarked(P: Pointer; Index: Integer): Boolean; {@00563020}
begin
end;

{ Sets the bit of a vertex and returns its previous state. }
function MarkVertex(P: Pointer; Index: Integer): Boolean; {@00563028}
begin
end;

{ Stores the new vertex index for the lowest smoothing group of the mask. }
procedure StoreSmoothIndex(ThisIndex, SmoothingGroup, NewIndex: Cardinal; P: Pointer); {@00563030}
begin
end;

function GetSmoothIndex(ThisIndex, SmoothingGroup: Cardinal; P: Pointer): Integer; {@0056304C}
begin
end;

procedure TOSW3DSVectorFile.LoadFromStream(Stream: TStream);
var
  Marker: PByteArray;
  CurrentVertexCount: Integer;
  SmoothIndices: PSmoothIndexArray;
  Mesh: TMeshObject;

  { Returns the name of the material in the library of the mesh, creates it there when it is missing. }
  function GetOrAllocateMaterial(Materials: TMaterialList; const Name: string): string;
  var
    Material: PMaterial3DS;
    MatLib: TOSWMaterialLibrary;
    LibMat: TOSWLibMaterial;
    SpecColor: TVector;
  begin
    Material := Materials.MaterialByName[Name];
    if GetOwner is TOSWBaseMesh then
    begin
      MatLib := TOSWBaseMesh(GetOwner).FMaterialLibrary;
      if Assigned(MatLib) then
      begin
        Result := Name;
        LibMat := MatLib.Materials.GetLibMaterialByName(Name);
        if not Assigned(LibMat) then
        begin
          LibMat := MatLib.Materials.Add;
          LibMat.Name := Name;
          with LibMat.Material.FrontProperties do
          begin
            Ambient.Color := VectorMake(Material.Ambient.R, Material.Ambient.G, Material.Ambient.B, 1);
            Diffuse.Color := VectorMake(Material.Diffuse.R, Material.Diffuse.G, Material.Diffuse.B, 1);
            SpecColor := VectorMake(Material.Specular.R, Material.Specular.G, Material.Specular.B, 1);
            ScaleVector(SpecColor, 1 - Material.Shininess);
            Specular.Color := SpecColor;
            Shininess := Round((1 - Material.ShinStrength) * 128);
          end;
          if Trim(Material.Texture.Map.Name) <> '' then
            try
              with LibMat.Material.Texture do
              begin
                Image.LoadFromFile(Material.Texture.Map.Name);
                Disabled := False;
                TextureMode := tmModulate;
              end;
            except
              on E: ETexture do
                if not Owner.IgnoreMissingTextures then
                  raise;
            end;
        end;
      end
      else
        Result := '';
    end
    else
      Result := '';
  end;

  { Appends a copy of a vertex and enlarges the marker and smoothing arrays with it. }
  procedure DuplicateVertex(Index: Integer);
  begin
    with Mesh.FVertices do
      Add(Items[Index]);
    Mesh.FNormals.Add(NullVector);
    ReallocMem(SmoothIndices, (CurrentVertexCount + 1) * SizeOf(TSmoothIndexEntry));
    FillChar(SmoothIndices[CurrentVertexCount], SizeOf(TSmoothIndexEntry), $FF);
    if (CurrentVertexCount + 1) div 8 <> CurrentVertexCount div 8 then
    begin
      ReallocMem(Marker, (CurrentVertexCount + 1) div 8 + 1);
      Marker[CurrentVertexCount div 8 + 1] := 0;
    end;
    with Mesh.FTexCoords do
      if Count > 0 then
        Add(Items[Index]);
    Inc(CurrentVertexCount);
  end;

var
  MatIndex, I, J: Integer;
  FaceGroup: TFGVertexIndexList;
  Face, Vertex, TargetVertex: Integer;
  SmoothingGroup: Cardinal;
  CurrentIndex: Word;
  Vector1, Vector2, Normal: TAffineVector;
  StandardNormalsOrientation: Boolean;
begin
  with TFile3DS.Create do
    try
      LoadFromStream(Stream);
      StandardNormalsOrientation := not (FNormalsOrientation = mnoDefault);
      for I := 0 to FObjectList.MeshCount - 1 do
        with FObjectList.Mesh[I]^ do
        begin
          if IsHidden or (NVertices < 3) then
            Continue;
          Mesh := TMeshObject.CreateOwned(Self.Owner.MeshObjects);
          Mesh.FName := FObjectList.Mesh[I]^.Name;
          with Mesh do
          begin
            FMode := momFaceGroups;
            FVertices.SetCapacity(NVertices);
            FNormals.AddNulls(NVertices);
            if NTextVerts > 0 then
            begin
              FTexCoords.SetCapacity(NVertices);
              for J := 0 to NVertices - 1 do
              begin
                FVertices.Add(PAffineVector(@VertexArray[J])^);
                FTexCoords.Add(PTexPoint(@TextArray[J])^);
              end;
            end
            else
              for J := 0 to NVertices - 1 do
                FVertices.Add(PAffineVector(@VertexArray[J])^);
          end;
          CurrentVertexCount := NVertices;
          Marker := AllocMem(NVertices div 8 + 1);
          GetMem(SmoothIndices, NVertices * SizeOf(TSmoothIndexEntry));

          if SmoothArray = nil then
          begin
            for Face := 0 to NFaces - 1 do
              with FaceArray[Face] do
              begin
                with Mesh.FVertices do
                begin
                  VectorSubtract(Items[V1], Items[V2], Vector1);
                  VectorSubtract(Items[V3], Items[V2], Vector2);
                end;
                if StandardNormalsOrientation then
                  Normal := VectorCrossProduct(Vector1, Vector2)
                else
                  Normal := VectorCrossProduct(Vector2, Vector1);
                for Vertex := 0 to 2 do
                begin
                  CurrentIndex := FaceRec[Vertex];
                  if IsVertexMarked(Marker, CurrentIndex) then
                  begin
                    DuplicateVertex(CurrentIndex);
                    FaceRec[Vertex] := CurrentVertexCount - 1;
                    Mesh.FNormals[CurrentVertexCount - 1] := Normal;
                  end
                  else
                  begin
                    Mesh.FNormals[CurrentIndex] := Normal;
                    MarkVertex(Marker, CurrentIndex);
                  end;
                end;
              end;
          end
          else
          begin
            for Face := 0 to NFaces - 1 do
              with FaceArray[Face] do
              begin
                with Mesh.FVertices do
                begin
                  VectorSubtract(Items[V1], Items[V2], Vector1);
                  VectorSubtract(Items[V3], Items[V2], Vector2);
                end;
                if StandardNormalsOrientation then
                  Normal := VectorCrossProduct(Vector1, Vector2)
                else
                  Normal := VectorCrossProduct(Vector2, Vector1);
                SmoothingGroup := SmoothArray[Face];
                for Vertex := 0 to 2 do
                begin
                  CurrentIndex := FaceRec[Vertex];
                  if IsVertexMarked(Marker, CurrentIndex) then
                  begin
                    if SmoothingGroup = 0 then
                    begin
                      DuplicateVertex(CurrentIndex);
                      FaceRec[Vertex] := CurrentVertexCount - 1;
                      Mesh.FNormals[CurrentVertexCount - 1] := Normal;
                      MarkVertex(Marker, CurrentVertexCount - 1);
                    end
                    else
                    begin
                      { a copy of this vertex may already exist for the smoothing group }
                      TargetVertex := GetSmoothIndex(CurrentIndex, SmoothingGroup, SmoothIndices);
                      if TargetVertex < 0 then
                      begin
                        DuplicateVertex(CurrentIndex);
                        FaceRec[Vertex] := CurrentVertexCount - 1;
                        Mesh.FNormals[CurrentVertexCount - 1] := Normal;
                        StoreSmoothIndex(CurrentIndex, SmoothingGroup, CurrentVertexCount - 1, SmoothIndices);
                        StoreSmoothIndex(CurrentVertexCount - 1, SmoothingGroup, CurrentVertexCount - 1, SmoothIndices);
                        MarkVertex(Marker, CurrentVertexCount - 1);
                      end
                      else
                      begin
                        Mesh.FNormals[TargetVertex] := VectorAdd(Mesh.FNormals[TargetVertex], Normal);
                        FaceRec[Vertex] := TargetVertex;
                      end;
                    end;
                  end
                  else
                  begin
                    Mesh.FNormals[CurrentIndex] := Normal;
                    FillChar(SmoothIndices[CurrentIndex], SizeOf(TSmoothIndexEntry), $FF);
                    if SmoothingGroup <> 0 then
                      StoreSmoothIndex(CurrentIndex, SmoothingGroup, CurrentIndex, SmoothIndices);
                    MarkVertex(Marker, CurrentIndex);
                  end;
                end;
              end;
          end;
          FreeMem(Marker);
          FreeMem(SmoothIndices);

          Mesh.FNormals.Normalize;

          if (NMats = 0) or not vGLVectorFileObjectsAllocateMaterials then
          begin
            FaceGroup := TFGVertexIndexList.CreateOwned(Mesh.FaceGroups);
            with FaceGroup do
            begin
              FMaterialName := '';
              for J := 0 to NFaces - 1 do
              begin
                Add(FaceArray[J].V1);
                Add(FaceArray[J].V2);
                Add(FaceArray[J].V3);
              end;
            end;
          end
          else
            for MatIndex := 0 to NMats - 1 do
            begin
              FaceGroup := TFGVertexIndexList.CreateOwned(Mesh.FaceGroups);
              with FaceGroup do
              begin
                FMaterialName := GetOrAllocateMaterial(FMaterialList, MatArray[MatIndex].Name);
                with MatArray[MatIndex] do
                  for J := 0 to NFaces - 1 do
                  begin
                    Add(FaceArray[FaceIndex[J]].V1);
                    Add(FaceArray[FaceIndex[J]].V2);
                    Add(FaceArray[FaceIndex[J]].V3);
                  end;
              end;
            end;
        end;
    finally
      Free;
    end;
end;

end.

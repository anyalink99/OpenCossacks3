unit OSWFile3DS;
{$I oc3.inc}

{ The 3D Studio mesh loader of the native unit OSWFile3DS (code 0x54EFD8..0x54FA8B): TOSW3DSVectorFile (VMT via
  0x54EF18, adds no fields to TVectorFile). The file itself is read by File3DS.TFile3DS (byte layout of the game's
  .3ds/.prj files); this unit turns its mesh records into mesh objects: vertices and UVs copied, vertices duplicated
  for flat faces and per smoothing group (lowest set bit of the group mask), normals accumulated and normalised,
  one face group per material (materials created in the owner's material library). Bodies from the game
  disassembly; the nested helpers share the loader's frame as in the original. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWApplicationFileIO, OSWVectorFileObjects;

type
  TOSW3DSVectorFile = class(TVectorFile)
  public
    class function Capabilities: TDataFileCapabilities; override;     { 0x54EFD8 }
    procedure LoadFromStream(Stream: TStream); override;               { 0x54F314 }
  end;

{ bit helpers of the loader (0x54F1F4 / 0x54F1FC): test / set bit Index of the bit string at P }
function Sub_0054F1F4(P: Pointer; Index: Integer): Boolean;
function Sub_0054F1FC(P: Pointer; Index: Integer): Boolean;

implementation

uses
  OSWGeometry, OSWVectorLists, OSWTexture, Types3DS, File3DS;

type
  TSmoothIndexEntry = array[0..31] of Integer;
  PSmoothIndexArray = ^TSmoothIndexArray;
  TSmoothIndexArray = array[0..MaxInt shr 8] of TSmoothIndexEntry;

const
  CapsRead: Byte = 1;                            { typed constant 0x54EFE0 = [dfcRead] }

function Sub_0054F1F4(P: Pointer; Index: Integer): Boolean;
begin
  Result := (PByteArray(P)^[Index shr 3] shr (Index and 7)) and 1 <> 0;
end;

function Sub_0054F1FC(P: Pointer; Index: Integer): Boolean;
begin
  Result := (PByteArray(P)^[Index shr 3] shr (Index and 7)) and 1 <> 0;
  PByteArray(P)^[Index shr 3] := PByteArray(P)^[Index shr 3] or (1 shl (Index and 7));
end;

{ 0x54F204: the entry of the lowest set bit of SmoothingGroup }
procedure Sub_0054F204(Index: Integer; SmoothingGroup: Cardinal; Value: Integer; SmoothIndices: PSmoothIndexArray);
var
  B: Integer;
begin
  B := BsfDWord(SmoothingGroup);
  SmoothIndices^[Index][B] := Value;
end;

{ 0x54F220 }
function Sub_0054F220(Index: Integer; SmoothingGroup: Cardinal; SmoothIndices: PSmoothIndexArray): Integer;
var
  B: Integer;
begin
  B := BsfDWord(SmoothingGroup);
  Result := SmoothIndices^[Index][B];
end;

{ 0x54EFD8 }
class function TOSW3DSVectorFile.Capabilities: TDataFileCapabilities;
begin
  Result := TDataFileCapabilities(CapsRead);
end;

{ 0x54F314 }
procedure TOSW3DSVectorFile.LoadFromStream(Stream: TStream);
var
  Marker: PByteArray;                            { -0C }
  CurrentVertexCount: Integer;                   { -14 }
  SmoothIndices: PSmoothIndexArray;              { -08 }
  Mesh: TMeshObject;                             { -10 }

  { 0x54EFE4 }
  function GetOrAllocateMaterial(Materials: TMaterialList; const Name: String): String;
  var
    Mat: PMaterial3DS;
    Lib: TOSWMaterialLibrary;
    LibMat: TOSWLibMaterial;
    FP: TOSWFaceProperties;
    V: TVector;
    Tex: TOSWTexture;
  begin
    Mat := Materials.GetMaterialByName(Name);
    if GetOwner is TOSWBaseMesh then
    begin
      Lib := TOSWBaseMesh(GetOwner).FMaterialLibrary;
      if Lib <> nil then
      begin
        Result := Name;
        LibMat := Lib.FMaterials.Sub_004F0D48(Name);
        if LibMat = nil then
        begin
          LibMat := Lib.FMaterials.Sub_004F0C24;
          LibMat.Name := Name;
          FP := LibMat.FMaterial.FFrontProperties;
          Sub_004A21E8(V, Mat^.Ambient.R, Mat^.Ambient.G, Mat^.Ambient.B, 1);
          FP.FAmbient.Sub_004E9A90(V);
          Sub_004A21E8(V, Mat^.Diffuse.R, Mat^.Diffuse.G, Mat^.Diffuse.B, 1);
          FP.FDiffuse.Sub_004E9A90(V);
          Sub_004A21E8(V, Mat^.Specular.R, Mat^.Specular.G, Mat^.Specular.B, 1);
          Sub_004A35F4(V, 1 - Mat^.Shininess);
          FP.FSpecular.Sub_004E9A90(V);
          FP.Shininess := TShininess(Sub_004A6A5C((1 - Mat^.ShinStrength) * 128));
          if Trim(Mat^.Texture.Map.Name) <> '' then
            try
              Tex := LibMat.FMaterial.GetTexture;
              Tex.FImage.LoadFromFile(Mat^.Texture.Map.Name);
              Tex.Disabled := False;
              Tex.TextureMode := tmModulate;
            except
              on ETexture do
                if not TOSWBaseMesh(Sub_005091FC).FIgnoreMissingTextures then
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

  { 0x54F230 }
  procedure DuplicateVertex(Index: Integer);
  begin
    Mesh.FVertices.Sub_004A9C10(Mesh.FVertices.Sub_004A9D98(Index));
    Mesh.FNormals.Sub_004A9C10(NullVector);
    ReallocMem(SmoothIndices, (CurrentVertexCount + 1) shl 7);
    FillChar(SmoothIndices^[CurrentVertexCount], 128, $FF);
    if (CurrentVertexCount + 1) div 8 <> CurrentVertexCount div 8 then
    begin
      ReallocMem(Marker, (CurrentVertexCount + 1) div 8 + 1);
      Marker^[CurrentVertexCount div 8 + 1] := 0;
    end;
    if Mesh.FTexCoords.Count > 0 then
      Mesh.FTexCoords.Sub_004A9C10(Mesh.FTexCoords.Sub_004A9D98(Index));
    Inc(CurrentVertexCount);
  end;

var
  F3: TFile3DS;
  M: PMesh3DS;
  I, J, IMat, Face, Vertex, TargetVertex: Integer;
  FaceRec: PFace3DS;
  FG: TFGVertexIndexList;
  SmoothingGroup: Cardinal;
  CurrentIndex: Word;
  Vector1, Vector2, Normal, T1, T2: TAffineVector;
  StandardNormalsOrientation: Boolean;
  ObjMat: PObjMat3DS;
begin
  F3 := TFile3DS.Create;
  try
    F3.LoadFromStream(Stream);
    StandardNormalsOrientation := not (FNormalsOrientation = mnoDefault);
    for I := 0 to F3.FObjectList.GetMeshObjectCount - 1 do
    begin
      M := F3.FObjectList.GetMesh(I);
      if M^.IsHidden or (M^.NVertices < 3) then
        Continue;
      Mesh := TMeshObject.CreateOwned(Sub_005091FC.Sub_00509C98);
      Mesh.FName := F3.FObjectList.GetMesh(I)^.Name;
      Mesh.FMode := momFaceGroups;
      Mesh.FVertices.SetCapacity(M^.NVertices);
      Mesh.FNormals.Sub_004A962C(M^.NVertices);
      if M^.NTextVerts > 0 then
      begin
        Mesh.FTexCoords.SetCapacity(M^.NVertices);
        for J := 0 to M^.NVertices - 1 do
        begin
          Mesh.FVertices.Sub_004A9C10(PAffineVector(@M^.VertexArray^[J])^);
          Mesh.FTexCoords.Sub_004A9CDC(PTexPoint(@M^.TextArray^[J])^);
        end;
      end
      else
        for J := 0 to M^.NVertices - 1 do
          Mesh.FVertices.Sub_004A9C10(PAffineVector(@M^.VertexArray^[J])^);
      CurrentVertexCount := M^.NVertices;
      Marker := AllocMem(M^.NVertices shr 3 + 1);
      GetMem(SmoothIndices, M^.NVertices shl 7);

      if M^.SmoothArray = nil then
      begin
        for Face := 0 to M^.NFaces - 1 do
        begin
          FaceRec := @M^.FaceArray^[Face];
          T1 := Mesh.FVertices.Sub_004A9D98(FaceRec^.V2);
          T2 := Mesh.FVertices.Sub_004A9D98(FaceRec^.V1);
          Sub_004A2520(T2, T1, Vector1);
          T1 := Mesh.FVertices.Sub_004A9D98(FaceRec^.V2);
          T2 := Mesh.FVertices.Sub_004A9D98(FaceRec^.V3);
          Sub_004A2520(T2, T1, Vector2);
          if StandardNormalsOrientation then
            Sub_004A2A60(Vector1, Vector2, Normal)
          else
            Sub_004A2A60(Vector2, Vector1, Normal);
          for Vertex := 0 to 2 do
          begin
            CurrentIndex := FaceRec^.FaceRec[Vertex];
            if Sub_0054F1F4(Marker, CurrentIndex) then
            begin
              DuplicateVertex(CurrentIndex);
              FaceRec^.FaceRec[Vertex] := Word(CurrentVertexCount - 1);
              Mesh.FNormals.Sub_004A9E64(CurrentVertexCount - 1, Normal);
            end
            else
            begin
              Mesh.FNormals.Sub_004A9E64(CurrentIndex, Normal);
              Sub_0054F1FC(Marker, CurrentIndex);
            end;
          end;
        end;
      end
      else
      begin
        for Face := 0 to M^.NFaces - 1 do
        begin
          FaceRec := @M^.FaceArray^[Face];
          T1 := Mesh.FVertices.Sub_004A9D98(FaceRec^.V2);
          T2 := Mesh.FVertices.Sub_004A9D98(FaceRec^.V1);
          Sub_004A2520(T2, T1, Vector1);
          T1 := Mesh.FVertices.Sub_004A9D98(FaceRec^.V2);
          T2 := Mesh.FVertices.Sub_004A9D98(FaceRec^.V3);
          Sub_004A2520(T2, T1, Vector2);
          if StandardNormalsOrientation then
            Sub_004A2A60(Vector1, Vector2, Normal)
          else
            Sub_004A2A60(Vector2, Vector1, Normal);
          SmoothingGroup := M^.SmoothArray^[Face];
          for Vertex := 0 to 2 do
          begin
            CurrentIndex := FaceRec^.FaceRec[Vertex];
            if Sub_0054F1F4(Marker, CurrentIndex) then
            begin
              if SmoothingGroup = 0 then
              begin
                DuplicateVertex(CurrentIndex);
                FaceRec^.FaceRec[Vertex] := Word(CurrentVertexCount - 1);
                Mesh.FNormals.Sub_004A9E64(CurrentVertexCount - 1, Normal);
                Sub_0054F1FC(Marker, CurrentVertexCount - 1);
              end
              else
              begin
                TargetVertex := Sub_0054F220(CurrentIndex, SmoothingGroup, SmoothIndices);
                if TargetVertex < 0 then
                begin
                  DuplicateVertex(CurrentIndex);
                  FaceRec^.FaceRec[Vertex] := Word(CurrentVertexCount - 1);
                  Mesh.FNormals.Sub_004A9E64(CurrentVertexCount - 1, Normal);
                  Sub_0054F204(CurrentIndex, SmoothingGroup, CurrentVertexCount - 1, SmoothIndices);
                  Sub_0054F204(CurrentVertexCount - 1, SmoothingGroup, CurrentVertexCount - 1, SmoothIndices);
                  Sub_0054F1FC(Marker, CurrentVertexCount - 1);
                end
                else
                begin
                  T2 := Mesh.FNormals.Sub_004A9D98(TargetVertex);
                  T1 := Sub_004A2338(T2, Normal);
                  Mesh.FNormals.Sub_004A9E64(TargetVertex, T1);
                  FaceRec^.FaceRec[Vertex] := Word(TargetVertex);
                end;
              end;
            end
            else
            begin
              Mesh.FNormals.Sub_004A9E64(CurrentIndex, Normal);
              FillChar(SmoothIndices^[CurrentIndex], 128, $FF);
              if SmoothingGroup <> 0 then
                Sub_0054F204(CurrentIndex, SmoothingGroup, CurrentIndex, SmoothIndices);
              Sub_0054F1FC(Marker, CurrentIndex);
            end;
          end;
        end;
      end;
      FreeMem(Marker);
      FreeMem(SmoothIndices);

      Mesh.FNormals.Normalize;

      if (M^.NMats = 0) or not vGLVectorFileObjectsAllocateMaterials then
      begin
        FG := TFGVertexIndexList.CreateOwned(Mesh.FFaceGroups);
        FG.FMaterialName := '';
        for J := 0 to M^.NFaces - 1 do
        begin
          FG.Sub_00506798(M^.FaceArray^[J].V1);
          FG.Sub_00506798(M^.FaceArray^[J].V2);
          FG.Sub_00506798(M^.FaceArray^[J].V3);
        end;
      end
      else
        for IMat := 0 to M^.NMats - 1 do
        begin
          FG := TFGVertexIndexList.CreateOwned(Mesh.FFaceGroups);
          FG.FMaterialName := GetOrAllocateMaterial(F3.FMaterialList, M^.MatArray^[IMat].Name);
          ObjMat := @M^.MatArray^[IMat];
          for J := 0 to ObjMat^.NFaces - 1 do
          begin
            FG.Sub_00506798(M^.FaceArray^[ObjMat^.FaceIndex^[J]].V1);
            FG.Sub_00506798(M^.FaceArray^[ObjMat^.FaceIndex^[J]].V2);
            FG.Sub_00506798(M^.FaceArray^[ObjMat^.FaceIndex^[J]].V3);
          end;
        end;
    end;
  finally
    F3.Free;
  end;
end;

initialization
  { 0x54FA58 }
  Sub_004F70B4('3ds', '3D Studio files', TOSW3DSVectorFile);
  Sub_004F70B4('prj', '3D Studio project files', TOSW3DSVectorFile);

end.

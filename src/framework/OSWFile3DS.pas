unit OSWFile3DS;

// Adapted from the GLScene 3DS mesh importer and Mike Lischke's 3DS reader.

interface

uses
  Classes, SysUtils, OSWVectorFileObjects, OSWTexture, OSWApplicationFileIO,
  OSWGeometry, OSWVectorLists, File3DS, Types3DS;

type
   TOSW3DSVectorFile = class(TVectorFile) // @size $14
      public
         { Public Declarations }
         class function Capabilities: TDataFileCapabilities; override; // @addr $54EFD8 @slot $10
         procedure LoadFromStream(aStream: TStream); override; // @addr $54F314 @slot $20
   end;

implementation

// @unit-initialization $54FA58
// @unit-finalization $54FA28

{ @routine $54EFD8 TOSW3DSVectorFile_Capabilities }
class function TOSW3DSVectorFile.Capabilities : TDataFileCapabilities;
begin
   Result:=[dfcRead];
end;
{ @end $54EFD8 }

{ @routine $54F314 TOSW3DSVectorFile_LoadFromStream }
procedure TOSW3DSVectorFile.LoadFromStream(aStream: TStream);
type
   PTexPoint = ^TTexPoint;
   TSmoothIndexEntry = array[0..31] of Cardinal;
   PSmoothIndexArray = ^TSmoothIndexArray;
   TSmoothIndexArray = array[0..MaxInt shr 8] of TSmoothIndexEntry;
var
   Marker: PByteArray;
   CurrentVertexCount: Integer;
   SmoothIndices: PSmoothIndexArray;
   mesh : TMeshObject;

   // @nested $54EFE4 GetOrAllocateMaterial
   function GetOrAllocateMaterial(materials : TMaterialList; const name : AnsiString) : AnsiString; // @addr $54EFE4
   var
      material : PMaterial3DS;
      specColor : TVector;
      matLib : TOSWMaterialLibrary;
      libMat : TOSWLibMaterial;
   begin
      material:=Materials.GetMaterialByName(Name);
         if GetOwner is TOSWBaseMesh then begin
         matLib:=TOSWBaseMesh(GetOwner).MaterialLibrary;
         if Assigned(matLib) then begin
            Result:=name;
            libMat:=matLib.Materials.GetLibMaterialByName(name);
            if not Assigned(libMat) then begin
               libMat:=matLib.Materials.Add;
               libMat.SetName(Name);
               with libMat.Material.FrontProperties do begin
                  Ambient.SetColorVector(VectorMake(material.Ambient.R, material.Ambient.G, material.Ambient.B, 1));
                  Diffuse.SetColorVector(VectorMake(material.Diffuse.R, material.Diffuse.G, material.Diffuse.B, 1));
                  specColor:=VectorMake(material.Specular.R, material.Specular.G, material.Specular.B, 1);
                  ScaleVector(specColor, 1 - material.Shininess);
                  Specular.SetColorVector(specColor);
                  SetShininess(OSWGeometry.Round((1 - material.ShinStrength) * 128));
               end;
               if Trim(material.Texture.Map.Name)<>'' then begin
                  try
                     with libMat.Material.GetTexture do begin
                        Image.LoadFromFile(material.Texture.Map.Name);
                        SetDisabled(False);
                        SetTextureMode(tmModulate);
                     end;
                  except
                     on E: ETexture do begin
                        if not Owner.IgnoreMissingTextures then
                           raise;
                     end;
                  end;
               end;
            end;
         end else Result:='';
      end else Result:='';
   end;

   // @nested $54F1F4 IsVertexMarked
   function IsVertexMarked(P: Pointer; Index: Integer): Boolean; {$IFNDEF CPUX86_64}assembler;{$ENDIF} // @addr $54F1F4
   {$IFDEF CPUX86_64}
   begin
     Result := (PByteArray(P)^[Index shr 3] and (1 shl (Index and 7))) <> 0;
   end;
   {$ELSE}
   asm
                     BT [EAX], EDX
                     SETC AL
   end;
   {$ENDIF}

   // @nested $54F1FC MarkVertex
   function MarkVertex(P: Pointer; Index: Integer): Boolean; {$IFNDEF CPUX86_64}assembler;{$ENDIF} // @addr $54F1FC
   {$IFDEF CPUX86_64}
   var
     Mask: Byte;
   begin
     Mask := Byte(1 shl (Index and 7));
     Result := (PByteArray(P)^[Index shr 3] and Mask) <> 0;
     PByteArray(P)^[Index shr 3] := PByteArray(P)^[Index shr 3] or Mask;
   end;
   {$ELSE}
   asm
                     BTS [EAX], EDX
                     SETC AL
   end;
   {$ENDIF}

   // @nested $54F204 StoreSmoothIndex
   procedure StoreSmoothIndex(ThisIndex, SmoothingGroup, NewIndex: Cardinal; P: Pointer); // @addr $54F204
   {$IFDEF CPUX86_64}
   var
     GroupIdx, Mask: Cardinal;
   begin
     GroupIdx := 0;
     Mask := SmoothingGroup;
     if Mask <> 0 then
       while (Mask and 1) = 0 do
       begin
         Mask := Mask shr 1;
         Inc(GroupIdx);
       end;
     PSmoothIndexArray(P)^[ThisIndex][GroupIdx] := NewIndex;
   end;
   {$ELSE}
   asm
                   PUSH EBX
                   BSF EBX, EDX                  // determine smoothing group index (convert flag into an index)
                   MOV EDX, [P]                  // get address of index array
                   SHL EAX, 7                    // ThisIndex * SizeOf(TSmoothIndexEntry)
                   ADD EAX, EDX
                   LEA EDX, [4 * EBX + EAX]      // Address of array + vertex index + smoothing group index
                   MOV [EDX], ECX
                   POP EBX
   end;
   {$ENDIF}

   // @nested $54F220 GetSmoothIndex
   function GetSmoothIndex(ThisIndex, SmoothingGroup: Cardinal; P: Pointer): Integer; // @addr $54F220
   {$IFDEF CPUX86_64}
   var
     GroupIdx, Mask: Cardinal;
   begin
     GroupIdx := 0;
     Mask := SmoothingGroup;
     if Mask <> 0 then
       while (Mask and 1) = 0 do
       begin
         Mask := Mask shr 1;
         Inc(GroupIdx);
       end;
     Result := Integer(PSmoothIndexArray(P)^[ThisIndex][GroupIdx]);
   end;
   {$ELSE}
   asm
                   PUSH EBX
                   BSF EBX, EDX                  // determine smoothing group index
                   SHL EAX, 7                    // ThisIndex * SizeOf(TSmoothIndexEntry)
                   ADD EAX, ECX
                   LEA ECX, [4 * EBX + EAX]      // Address of array + vertex index + smoothing group index
                   MOV EAX, [ECX]
                   POP EBX
   end;
   {$ENDIF}

   // @nested $54F230 DuplicateVertex
   procedure DuplicateVertex(Index: Integer); // @addr $54F230
   begin
      with mesh.Vertices do Add(Items[index]);
      mesh.Normals.Add(NullVector);
      ReallocMem(SmoothIndices, (CurrentVertexCount + 1) * SizeOf(TSmoothIndexEntry));
      FillChar(SmoothIndices[CurrentVertexCount], SizeOf(TSmoothIndexEntry), $FF);
      if (CurrentVertexCount div 8) <> ((CurrentVertexCount + 1) div 8) then begin
         ReallocMem(Marker, ((CurrentVertexCount + 1) div 8) + 1);
         Marker[(CurrentVertexCount div 8) + 1]:=0;
      end;
      with mesh.TexCoords do if Count>0 then Add(Items[index]);
      Inc(CurrentVertexCount);
   end;

var
  iMaterial, i, j : Integer;
  aFaceGroup : TFGVertexIndexList;
  Face, Vertex, TargetVertex: Integer;
  SmoothingGroup: Cardinal;
  CurrentIndex: Word;
  Vector1, Vector2, Normal : TAffineVector;
  standardNormalsOrientation : Boolean;
begin
   with TFile3DS.Create do try
      LoadFromStream(aStream);
      standardNormalsOrientation:=not (FNormalsOrientation=mnoDefault);
      for i:=0 to Objects.MeshCount-1 do with PMesh3DS(Objects.Mesh[I])^ do begin
         if IsHidden or (NVertices<3) then Continue;
         mesh:=TMeshObject.CreateOwned(Owner.GetMeshObjects);
         mesh.Name:=PMesh3DS(Objects.Mesh[I])^.Name;
         with mesh do begin
            Mode:=momFaceGroups;
            Vertices.SetCapacity(NVertices);
            Normals.AddNulls(NVertices);
            if NTextVerts>0 then begin
               TexCoords.SetCapacity(NVertices);
               for j:=0 to NVertices-1 do begin
                  Vertices.Add(PAffineVector(@VertexArray[j])^);
                  TexCoords.Add(PTexPoint(@TextArray[j])^);
               end;
            end else begin
               for j:=0 to NVertices-1 do
                  Vertices.Add(PAffineVector(@VertexArray[j])^);
            end;
         end;
         CurrentVertexCount:=NVertices;
         Marker:=AllocMem((NVertices div 8) + 1); // one bit for each vertex
         GetMem(SmoothIndices, NVertices * SizeOf(TSmoothIndexEntry));
         try
            if SmoothArray=nil then begin
               for face:=0 to NFaces-1 do with FaceArray[Face] do begin
                  with mesh.Vertices do begin
                     VectorSubtract(Items[V1], Items[V2], vector1);
                     VectorSubtract(Items[V3], Items[V2], vector2);
                  end;
                  if standardNormalsOrientation then
                     Normal:=VectorCrossProduct(Vector1, Vector2)
                  else Normal:=VectorCrossProduct(Vector2, Vector1);
                  for Vertex:=0 to 2 do begin
                     CurrentIndex:=FaceRec[Vertex];
                     if IsVertexMarked(Marker, CurrentIndex) then begin
                        DuplicateVertex(CurrentIndex);
                        FaceRec[Vertex]:=CurrentVertexCount-1;
                        mesh.Normals.Put(CurrentVertexCount-1, Normal);
                     end else begin
                        mesh.Normals.Put(CurrentIndex, Normal);
                        MarkVertex(Marker, CurrentIndex);
                     end;
                  end;
               end;
            end else begin
               for Face:=0 to NFaces-1 do with FaceArray[Face] do begin
                  with mesh.Vertices do begin
                     VectorSubtract(Items[V1], Items[V2], vector1);
                     VectorSubtract(Items[V3], Items[V2], vector2);
                  end;
                  if standardNormalsOrientation then
                     Normal:=VectorCrossProduct(Vector1, Vector2)
                  else Normal:=VectorCrossProduct(Vector2, Vector1);
                  SmoothingGroup:=SmoothArray[Face];
                  for Vertex:=0 to 2 do begin
                     currentIndex:=FaceRec[Vertex];
                     if IsVertexMarked(Marker, currentIndex) then begin
                        if SmoothingGroup = 0 then begin
                           DuplicateVertex(CurrentIndex);
                           FaceRec[Vertex]:=CurrentVertexCount - 1;
                           mesh.Normals.Put(CurrentVertexCount - 1, Normal);
                           MarkVertex(Marker, CurrentVertexCount - 1);
                        end else begin
                           TargetVertex:=GetSmoothIndex(CurrentIndex, SmoothingGroup, SmoothIndices);
                           if TargetVertex < 0 then begin
                              DuplicateVertex(CurrentIndex);
                              FaceRec[Vertex]:=CurrentVertexCount - 1;
                              mesh.Normals.Put(CurrentVertexCount - 1, Normal);
                              StoreSmoothIndex(CurrentIndex, SmoothingGroup, CurrentVertexCount - 1, SmoothIndices);
                              StoreSmoothIndex(CurrentVertexCount - 1, SmoothingGroup, CurrentVertexCount - 1, SmoothIndices);
                              MarkVertex(Marker, CurrentVertexCount - 1);
                           end else begin
                              mesh.Normals.Put(TargetVertex, VectorAdd(mesh.Normals[TargetVertex], Normal));
                              FaceRec[Vertex]:=TargetVertex;
                           end;
                        end;
                     end else begin
                        mesh.Normals.Put(CurrentIndex, Normal);
                        FillChar(SmoothIndices[CurrentIndex], SizeOf(TSmoothIndexEntry), $FF);
                        if SmoothingGroup <> 0 then
                           StoreSmoothIndex(CurrentIndex, SmoothingGroup, CurrentIndex, SmoothIndices);
                        MarkVertex(Marker, CurrentIndex);
                     end;
                  end;
               end;
            end;
         finally
            FreeMem(Marker);
            FreeMem(SmoothIndices);
         end;

         mesh.Normals.Normalize;

         if (NMats = 0) or (not vOSWVectorFileObjectsAllocateMaterials) then begin
            aFaceGroup:=TFGVertexIndexList.CreateOwned(mesh.FaceGroups);
            with aFaceGroup do begin
               MaterialName:='';
               for j:=0 to NFaces-1 do begin
                  Add(FaceArray[J].V1);
                  Add(FaceArray[J].V2);
                  Add(FaceArray[J].V3);
               end;
            end;
         end else begin
            for iMaterial:=0 to NMats - 1 do begin
               aFaceGroup:=TFGVertexIndexList.CreateOwned(mesh.FaceGroups);
               with aFaceGroup do begin
                  MaterialName:=GetOrAllocateMaterial(Materials, MatArray[iMaterial].Name);
                  with MatArray[iMaterial] do for j:=0 to NFaces - 1 do begin
                     Add(FaceArray[FaceIndex[J]].V1);
                     Add(FaceArray[FaceIndex[J]].V2);
                     Add(FaceArray[FaceIndex[J]].V3);
                  end;
               end;
            end;
         end;
      end;
   finally
      Free;
   end;
end;
{ @end $54F314 }

initialization

   RegisterVectorFileFormat('3ds', '3D Studio files', TOSW3DSVectorFile);
   RegisterVectorFileFormat('prj', '3D Studio project files', TOSW3DSVectorFile);

end.

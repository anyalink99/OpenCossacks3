library MaterialProbe;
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
 C3ImportNative in '..\pascal-3ds-import\C3ImportNative.pas',
 C3MaterialNative,C3Material3DS,C3MaterialPacket;
var Keep:array[0..53]of Pointer;
procedure Retain;
begin
 Keep[0]:=@TMaterialResolver.Resolve;
 Keep[1]:=Pointer(TMaterialMeshView);
 Keep[2]:=Pointer(TMaterialImage);
 Keep[3]:=Pointer(ETexture);
 Keep[4]:=@TMaterialColor.SetColor;
 Keep[5]:=@TMaterialColor.SetVector;
 Keep[6]:=@TMaterialFace.SetAmbient;
 Keep[7]:=@TMaterialFace.SetDiffuse;
 Keep[8]:=@TMaterialFace.SetEmission;
 Keep[9]:=@TMaterialFace.SetSpecular;
 Keep[10]:=@TMaterialFace.SetPolygonMode;
 Keep[11]:=@TMaterialFace.SetShininess;
 Keep[12]:=@TMaterialTexture.NotifyImageChange;
 Keep[13]:=@TMaterialTexture.NotifyParamsChange;
 Keep[14]:=@TMaterialTexture.MipmapControlEnabledStored;
 Keep[15]:=@TMaterialTexture.SetMipmapControlEnabled;
 Keep[16]:=@TMaterialTexture.GetMipmapControlEnabled;
 Keep[17]:=@TMaterialTexture.SetMipmapControlBaseLevel;
 Keep[18]:=@TMaterialTexture.GetMipmapControlBaseLevel;
 Keep[19]:=@TMaterialTexture.SetMipmapControlMaxLevel;
 Keep[20]:=@TMaterialTexture.GetMipmapControlMaxLevel;
 Keep[21]:=@TMaterialTexture.SetMipmapControlMinLOD;
 Keep[22]:=@TMaterialTexture.GetMipmapControlMinLOD;
 Keep[23]:=@TMaterialTexture.SetMipmapControlMaxLOD;
 Keep[24]:=@TMaterialTexture.GetMipmapControlMaxLOD;
 Keep[25]:=@TMaterialTexture.SetMagFilter;
 Keep[26]:=@TMaterialTexture.SetDisabled;
 Keep[27]:=@TMaterialTexture.GetEnabled;
 Keep[28]:=@TMaterialTexture.SetEnvColor;
 Keep[29]:=@TMaterialTexture.SetNormalMapScale;
 Keep[30]:=@TMaterialTexture.SetFilteringQuality;
 Keep[31]:=@TMaterialTexture.SetMappingSCoordinates;
 Keep[32]:=@TMaterialTexture.SetMappingTCoordinates;
 Keep[33]:=@TMaterialTexture.SetMappingRCoordinates;
 Keep[34]:=@TMaterialTexture.SetMappingQCoordinates;
 Keep[35]:=@TSurfaceMaterial.GetTexture;
 Keep[36]:=@TSurfaceMaterial.SetFrontProperties;
 Keep[37]:=@TSurfaceMaterial.SetBlendingMode;
 Keep[38]:=@TSurfaceMaterial.SetFaceCulling;
 Keep[39]:=@TLibraryMaterials.Add;
 Keep[40]:=Pointer(TSurfaceMaterial);
 Keep[41]:=Pointer(TMaterialTexture);
 Keep[42]:=Pointer(TMaterialColor);
 Keep[43]:=Pointer(TMaterialFace);
 Keep[44]:=Pointer(TLibraryMaterial);
 Keep[45]:=Pointer(TLibraryMaterials);
 Keep[46]:=Pointer(TTextureItemView);
 Keep[47]:=Pointer(TMipmapView);
 Keep[48]:=@TLibraryMaterial.ComputeNameHashKey;
 Keep[49]:=@TLibraryMaterial.SetRequested;
 Keep[50]:=@TLibraryMaterials.GetLibMaterialByName;
 Keep[51]:=@TLibraryMaterials.GetLibMaterialIndexByName;
 Keep[52]:=@ReadMatEntryChunk;
 Keep[53]:=Pointer(TMaterialLibraryView);
end;
exports Retain;
begin Retain;end.

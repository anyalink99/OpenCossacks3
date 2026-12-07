unit GB004FA860;
{ OSWVFOBuildList revision companion: round 146's borrowed views of other units that TMeshObject.BuildList reads
  (game-template-bodies-146, GB004FA860), at their native offsets.
  * TRCI: the render context (OSWTexture's TRenderContextInfo). BuildList tests the material library at +4C, the
    state cache at +64 and the buffer face-cull flag at +100. The accepted record declarations (XDecal revision
    OSWTexture; views of rounds 315, 332, 356) name +48 materialLibrary and +4C lightmapLibrary, but the native code
    puts the material library at +4C: TOSWBaseMesh's render routine stores the mesh's material library (+AC) into
    +4C and its light-map library (+B0) into +50 (0x509D51..0x509D82), the face group's light-map routine tests +50
    with ignoreMaterials (0x50627E), and PrepareBuildList (0x4FA7F0) tests +4C as GLScene's
    `Assigned(mrci.materialLibrary)`. The record is therefore kept as round 146's view here.
  * TGLStates: the state cache (OSWState's TOSWStateCache, its state set at +8C) with the boundaries of its
    UnSetGLState 0x88F148 and SetGLState 0x88F0F0 (GLScene names).
  * TLibMat: the library material (OSWTexture's TOSWLibMaterial, parent TCollectionItem, VMT 0x4E8DCC) with the
    boundaries of its Apply 0x4F00DC and UnApply 0x4F025C (GLScene names); declared under TCollectionItem so that the
    face group's material cache (TFaceGroup.FMaterialCache, TCollectionItem, owner decision B2) compares with it. }
{$G+}
interface
uses Classes;
type
TSt = (st0, st1, st2, st3, stCullFace, st5, st6, st7);
TGLStates = class
  Pad: array[0..$8C-5] of Byte;
  States: set of TSt;
  procedure dep_0088F148(S: TSt);
  procedure dep_0088F0F0(S: TSt);
end;
TRCI = packed record
  Pad: array[0..$4C-1] of Byte;
  materialLibrary: TObject;
  Pad2: array[0..$64-$50-1] of Byte;
  GLStates: TGLStates;
  Pad3: array[0..$100-$68-1] of Byte;
  bufferFaceCull: Boolean;
end;
TLibMat = class(TCollectionItem)
  procedure dep_004F00DC(var mrci: TRCI);
  function dep_004F025C(var mrci: TRCI): Boolean;
end;
implementation
procedure TGLStates.dep_0088F148(S: TSt); begin end;
procedure TGLStates.dep_0088F0F0(S: TSt); begin end;
procedure TLibMat.dep_004F00DC(var mrci: TRCI); begin end;
function TLibMat.dep_004F025C(var mrci: TRCI): Boolean; begin Result := False; end;
end.

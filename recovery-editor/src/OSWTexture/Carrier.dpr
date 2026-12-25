library Carrier;

uses
  OSWTexture;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWColor;
    1: Result := TOSWTextureImage;
    2: Result := TOSWRefTextureImage;
    3: Result := TOSWTextureImageEditor;
    4: Result := TOSWBlankImage;
    5: Result := TOSWPictureImage;
    6: Result := TOSWPersistentImage;
    7: Result := TOSWPicFileImage;
    8: Result := TOSWDDSImage;
    9: Result := TOSWCubeMapImage;
    10: Result := TOSWFloatDataImage;
    11: Result := TOSWShader;
    12: Result := TOSWMipmapControl;
    13: Result := TOSWTexture;
    14: Result := TOSWTextureExItem;
    15: Result := TOSWTextureEx;
    16: Result := TOSWShaderTexExItem;
    17: Result := TOSWShaderTexEx;
    18: Result := TOSWFaceProperties;
    19: Result := TOSWLibTexture;
    20: Result := TOSWTextureLibrary;
    21: Result := TOSWMaterial;
    22: Result := TOSWLibMaterial;
    23: Result := TOSWLibMaterials;
    24: Result := TOSWMaterialLibrary;
    25: Result := ETexture;
    26: Result := @EditOSWTextureImage;
    27: Result := @SetOSWTextureImageClassesToStrings;
    28: Result := @TOSWFaceProperties.SaveToStruct;
    29: Result := @TOSWTextureImage.Edit;
    30: Result := @TOSWTexture.SaveToStruct;
    31: Result := @TOSWShaderTexExItem.SaveToStruct;
    32: Result := @TOSWShaderTexEx.SaveToStruct;
    33: Result := @TOSWMaterial.SaveToStruct;
    34: Result := @TOSWMaterialLibrary.SaveToTextFile;
    35: Result := @ConvertColorVector;
    36: Result := @TOSWLibTexture.SaveToStruct;
    37: Result := @TOSWTextureLibrary.SaveToFile;
    38: Result := @TOSWTextureLibrary.ReloadTextures;
  end;
end;

exports
  Keep;

begin
end.

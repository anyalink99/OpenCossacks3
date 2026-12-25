library Carrier;

uses
  OSWTexture;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @ctOSWTextureCompression;
    1: Result := @ctOSWTextureFilteringQuality;
    2: Result := @ctOSWTextureImageAlpha;
    3: Result := @ctOSWTextureMappingMode;
    4: Result := @ctOSWTextureFormat;
    5: Result := @ctOSWTextureMode;
    6: Result := @ctOSWTextureWrap;
    7: Result := @ctPolygonMode;
    8: Result := @ctBlendingMode;
    9: Result := @ctFaceCulling;
    10: Result := @ctMaterialOption;
    11: Result := TOSWColor;
    12: Result := TOSWTextureImage;
    13: Result := TOSWRefTextureImage;
    14: Result := TOSWTextureImageEditor;
    15: Result := TOSWBlankImage;
    16: Result := TOSWPictureImage;
    17: Result := TOSWPersistentImage;
    18: Result := TOSWPicFileImage;
    19: Result := TOSWDDSImage;
    20: Result := TOSWCubeMapImage;
    21: Result := TOSWFloatDataImage;
    22: Result := TOSWShader;
    23: Result := TOSWMipmapControl;
    24: Result := TOSWTexture;
    25: Result := TOSWTextureExItem;
    26: Result := TOSWTextureEx;
    27: Result := TOSWShaderTexExItem;
    28: Result := TOSWShaderTexEx;
    29: Result := TOSWFaceProperties;
    30: Result := TOSWLibTexture;
    31: Result := TOSWTextureLibrary;
    32: Result := TOSWMaterial;
    33: Result := TOSWLibMaterial;
    34: Result := TOSWLibMaterials;
    35: Result := TOSWMaterialLibrary;
    36: Result := ETexture;
    37: Result := TypeInfo(TOSWColor);
    38: Result := TypeInfo(TOSWTextureImage);
    39: Result := TypeInfo(TOSWRefTextureImage);
    40: Result := TypeInfo(TOSWBlankImage);
    41: Result := TypeInfo(TOSWPictureImage);
    42: Result := TypeInfo(TOSWPersistentImage);
    43: Result := TypeInfo(TOSWPicFileImage);
    44: Result := TypeInfo(TOSWDDSImage);
    45: Result := TypeInfo(TOSWCubeMapImage);
    46: Result := TypeInfo(TOSWFloatDataImage);
    47: Result := TypeInfo(TOSWShader);
    48: Result := TypeInfo(TOSWMipmapControl);
    49: Result := TypeInfo(TOSWTexture);
    50: Result := TypeInfo(TOSWTextureExItem);
    51: Result := TypeInfo(TOSWTextureEx);
    52: Result := TypeInfo(TOSWShaderTexEx);
    53: Result := TypeInfo(TOSWFaceProperties);
    54: Result := TypeInfo(TOSWLibTexture);
    55: Result := TypeInfo(TOSWTextureLibrary);
    56: Result := TypeInfo(TOSWMaterial);
    57: Result := TypeInfo(TOSWLibMaterial);
    58: Result := TypeInfo(TOSWLibMaterials);
    59: Result := TypeInfo(TOSWMaterialLibrary);
    60: Result := TypeInfo(TDrawState);
    61: Result := TypeInfo(TOSWTextureImageAlpha);
    62: Result := TypeInfo(TOSWTextureMode);
    63: Result := TypeInfo(TOSWTextureWrap);
    64: Result := TypeInfo(TOSWTextureFormat);
    65: Result := TypeInfo(TOSWTextureCompression);
    66: Result := TypeInfo(TOSWTextureFilteringQuality);
    67: Result := TypeInfo(TOSWTextureMappingMode);
    68: Result := TypeInfo(TShininess);
    69: Result := TypeInfo(TBlendingMode);
    70: Result := TypeInfo(TMaterialOption);
    71: Result := TypeInfo(TMaterialOptions);
    72: Result := TypeInfo(TFaceCulling);
  end;
end;

exports
  Keep;

begin
end.

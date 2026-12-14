unit XPHDR;

{ Classes of the native unit XPHDR declared by the twenty-first class witness route (class-metadata-witness-21, META15).
  Classes of detached-TypeInfo units whose fields the record's published field accessors name, and the fields their
  installed code evidences (declarations.json: name_evidence).
  Only the layout is described: the methods stay native. }

interface

uses Classes, OSWMisc, OSWPersistentClasses, OSWTexture, OSWContext, XPHDRToneMapShader;

type
  TXPHDR = class;

  TXPHDRCollection = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04 }
    FCurrentHDRIndex: Integer;                   { 08 }
    FHDR: TXPHDR;                               { 0C TXPHDR }
    FLightShader: TOSWShader;                    { 10 TXLightShader }
    FLightPatterns: TCollection;                 { 14 TXLightPatterns }
  end;


  { Wave 2 (class-metadata-witness-202-20261214, Niotid): detached TypeInfo unit. }
  TXPHDR = class(TObject)
  private
    FGauss: TOSWShader; { 04 }
    FFilter: TOSWShader; { 08 }
    FToneMap: TXPHDRToneMapShader; { 0C }
    FColorTexture: TOSWTextureHandle; { 10 }
    FDepthTexture: TOSWTextureHandle; { 14 }
    FScratchTexture: TOSWTextureHandle; { 18 }
    FBlurTexture: TOSWTextureHandle; { 1C }
    FHDRTexture: TOSWTextureHandle; { 20 }
    FMultisampleBuffer: TOSWFBOHandle; { 24 }
    FMultisampleColor: TOSWRBOHandle; { 28 }
    FMultisampleDepth: TOSWRBOHandle; { 2C }
    FColorBuffer: TOSWFBOHandle; { 30 }
    FScratchBuffer: TOSWFBOHandle; { 34 }
    FBlurBuffer: TOSWFBOHandle; { 38 }
    FHDRBuffer: TOSWFBOHandle; { 3C }
    FEnabled: Boolean; { 40 }
    FRendering: Boolean; { 41 }
    FWidth: Integer; { 44 }
    FHeight: Integer; { 48 }
    FBlurWidth: Integer; { 4C }
    FBlurHeight: Integer; { 50 }
    FMultisampleSizeDirty: Boolean; { 54 }
    FBlurSizeDirty: Boolean; { 55 }
    FColorSizeDirty: Boolean; { 56 }
    FDepthSizeDirty: Boolean; { 57 }
    FDepthAttached: Boolean; { 58 }
    BlurPasses: Integer; { 5C }
    HDRPasses: Integer; { 60 }
    FTextureTarget: Cardinal; { 64 }
    Presets: TXPHDRCollection; { 68 }
    FMaterialLibrary: TOSWMaterialLibrary; { 6C }
    FVertexFileName: String; { 70 }
    FFragmentFileName: String; { 74 }
    FMaxSamples: Integer; { 78 }
  end;



implementation

end.

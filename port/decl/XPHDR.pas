unit XPHDR;
{$I oc3.inc}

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
    FField0332: TOSWShader; { 04 }
    FFilter: TOSWShader; { 08 }
    FField0938: TXPHDRToneMapShader; { 0C }
    FField0174: TOSWTextureHandle; { 10 }
    FDepthTexture: TOSWTextureHandle; { 14 }
    FField0749: TOSWTextureHandle; { 18 }
    FField0133: TOSWTextureHandle; { 1C }
    FField0376: TOSWTextureHandle; { 20 }
    FField0509: TOSWFBOHandle; { 24 }
    FField0510: TOSWRBOHandle; { 28 }
    FField0511: TOSWRBOHandle; { 2C }
    FColorBuffer: TOSWFBOHandle; { 30 }
    FField0748: TOSWFBOHandle; { 34 }
    FField0130: TOSWFBOHandle; { 38 }
    FField0373: TOSWFBOHandle; { 3C }
    FEnabled: Boolean; { 40 }
    FRendering: Boolean; { 41 }
    FWidth: Integer; { 44 }
    FHeight: Integer; { 48 }
    FField0134: Integer; { 4C }
    FField0131: Integer; { 50 }
    FField0513: Boolean; { 54 }
    FField0132: Boolean; { 55 }
    FField0173: Boolean; { 56 }
    FField0220: Boolean; { 57 }
    FField0217: Boolean; { 58 }
    Member0035: Integer; { 5C }
    Member1034: Integer; { 60 }
    FTextureTarget: Cardinal; { 64 }
    Presets: TXPHDRCollection; { 68 }
    FMaterialLibrary: TOSWMaterialLibrary; { 6C }
    FField0997: String; { 70 }
    FField0319: String; { 74 }
    FMaxSamples: Integer; { 78 }
  end;



implementation

end.

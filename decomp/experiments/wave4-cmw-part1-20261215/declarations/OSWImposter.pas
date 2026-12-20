unit OSWImposter;

interface

uses
  Windows, Classes, OSWGeometry, OSWPersistentClasses, OSWMisc, OSWScene, OSWTexture;

type
  TComparisonFunction = (cfNever, cfAlways, cfLess, cfLEqual, cfEqual, cfGreater, cfNotEqual, cfGEqual);
  TBlendFunction = (
    bfZero, bfOne, bfSrcColor, bfOneMinusSrcColor, bfDstColor, bfOneMinusDstColor,
    bfSrcAlpha, bfOneMinusSrcAlpha, bfDstAlpha, bfOneMinusDstAlpha, bfConstantColor,
    bfOneMinusConstantColor, bfConstantAlpha, bfOneMinusConstantAlpha, bfSrcAlphaSat
  );
  TDstBlendFunction = bfZero..bfOneMinusConstantAlpha;

  TImposterOption = (impoBlended, impoAlphaTest, impoPerspectiveCorrection, impoRotated);
  TImposterOptions = set of TImposterOption;
  TImposterReference = (irCenter, irTop, irBottom);
  TSIBLigthing = (siblNoLighting, siblStaticLighting, siblLocalLighting);

  TDeclType1221 = procedure(Sender: TObject; var Radius: Single) of object;
  TDeclType1222 = procedure(Sender: TObject; var RCI: TRenderContextInfo) of object;
  TLoadingImposterEvent = function(Sender: TObject; ImpostoredObject: TObject; DestImposter: TObject): TOSWBitmap32 of object;
  TImposterLoadedEvent = procedure(Sender: TObject; ImpostoredObject: TObject; DestImposter: TObject) of object;

  TOSWImposterBuilder = class;
  TOSWStaticImposterBuilderCoronas = class(TCollection);

  TImposter = class(TObject)
  public
    RequestCount: Integer;
    Builder: TOSWImposterBuilder;
    Texture: TOSWTextureHandle;
    ImpostoredObject: TObject;
    Material: TOSWLibMaterial;
    AspectRatio: Single;
    FModulate: Boolean;
    OnEvent1085: TDeclType1221;
    OnRender: TDeclType1222;
    Member1157: TVector;
    LightPosition: TAffineVector;
    LightDirection: TVector;
    Member1050: TVector;
    Member1051: TVector;
    FField0995: TAffineVectorList;
    FField0851: TAffineVectorList;
    FField0531: TAffineVectorList;
    Framebuffer: TOSWFBOHandle;
    FField0476: Boolean;
    FRight: TVector;
    FUp: TVector;
    FBuildOffset: TVector;
    FField0667: array[0..3] of TVector;
    FNormal: TAffineVector;
    FField0124: Single;
    FSavedLighting: Boolean;
    FField0728: Boolean;
    FField0740: Boolean;
    FField0717: Boolean;
    FSavedBlend: Boolean;
    FField0715: TComparisonFunction;
    FField0716: Single;
    FField0739: TBlendFunction;
    FField0730: TDstBlendFunction;
    FSavedColor: TVector;
  end;

  TOSWImposterBuilder = class(TOSWUpdateAbleComponent)
  private
    FBackColor: TOSWColor;
    FBuildOffset: TOSWCoordinates;
    FImposterRegister: TPersistentObjectList;
    FRenderPoint: TOSWRenderPoint;
    FImposterOptions: TImposterOptions;
    FAlphaTreshold: Single;
    FImposterReference: TImposterReference;
    FOnLoadingImposter: TLoadingImposterEvent;
    FOnImposterLoaded: TImposterLoadedEvent;
    FPixelBuffer: TOSWMemoryViewer;
    FFBOEnable: Boolean;
    FMagFilter: TGLMagFilter;
    FMinFilter: TGLMinFilter;
    FCompression: TOSWTextureCompression;
    FMinDistance: Single;
    FMinDistance2: Single;
    FLighting: TSIBLigthing;
  end;

  TOSWStaticImposterBuilderCorona = class(TCollectionItem)
  public
    FSamples: Integer;
    FElevation: Single;
    Member1143: Integer;
  end;

  TStaticImposter = class(TImposter)
  end;

  TOSWStaticImposterBuilder = class(TOSWImposterBuilder)
  public
    FCoronas: TOSWStaticImposterBuilderCoronas;
    FSampleSize: Integer;
    FTextureSize: TPoint;
    FSamplesPerAxis: TPoint;
    FInvSamplesPerAxis: TVector2f;
    FSamplingRatioBias: Single;
    Member1043: Single;
    FSamplesAlphaScale: Single;
  end;

implementation

end.

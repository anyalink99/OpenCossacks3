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

  TImposterRadiusEvent = procedure(Sender: TObject; var Radius: Single) of object;
  TImposterRenderEvent = procedure(Sender: TObject; var RCI: TRenderContextInfo) of object;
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
    OnRadius: TImposterRadiusEvent;
    OnRender: TImposterRenderEvent;
    SceneAmbient: TVector;
    LightPosition: TAffineVector;
    LightDirection: TVector;
    LightAmbient: TVector;
    LightDiffuse: TVector;
    FVertexBuffer: TAffineVectorList;
    FTexCoordBuffer: TAffineVectorList;
    FNormalBuffer: TAffineVectorList;
    Framebuffer: TOSWFBOHandle;
    FMipmapsGenerated: Boolean;
    FRight: TVector;
    FUp: TVector;
    FBuildOffset: TVector;
    FQuadVertices: array[0..3] of TVector;
    FNormal: TAffineVector;
    FBillboardRadius: Single;
    FSavedLighting: Boolean;
    FSavedCull: Boolean;
    FSavedTexture: Boolean;
    FSavedAlphaTest: Boolean;
    FSavedBlend: Boolean;
    FSavedAlphaFunc: TComparisonFunction;
    FSavedAlphaRef: Single;
    FSavedSource: TBlendFunction;
    FSavedDestination: TDstBlendFunction;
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
    SampleBaseIndex: Integer;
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
    InvSamplingRatioBias: Single;
    FSamplesAlphaScale: Single;
  end;

implementation

end.

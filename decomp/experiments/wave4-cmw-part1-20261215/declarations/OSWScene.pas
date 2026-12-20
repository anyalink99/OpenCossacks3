unit OSWScene;

interface

uses
  Classes, Graphics, OSWGeometry, OSWPersistentClasses, OSWMisc;

type
  TRenderContextInfo = record
    Dummy: Integer;
  end;

  TDirectRenderEvent = procedure(Sender: TObject; var RCI: TRenderContextInfo) of object;
  TOSWProgressEvent = procedure(Sender: TObject; const DeltaTime, NewTime: Double) of object;

  TOSWObjectStyle = (osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;

  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;

  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcBoundingSphere, vcObjectBased, vcHierarchical);

  TContextOption = (
    roDoubleBuffer, roStencilBuffer, roRenderToWindow, roTwoSideLighting,
    roStereo, roDestinationAlpha, roNoColorBuffer, roNoColorBufferClear, roNoSwapBuffers
  );
  TContextOptions = set of TContextOption;

  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ);
  TOSWDepthPrecision = (dpDefault, dp16bits, dp24bits, dp32bits);
  TOSWColorDepth = (cdDefault, cd8bits, cd16bits, cd24bits, cdFloat64bits, cdFloat128bits);
  TOSWShadeModel = (smDefault, smSmooth, smFlat);
  TOSWRenderTextureFormat = (rtfRGB, rtfRGBA);
  TOSWRenderTextureTarget = (rttCubeMap, rtt1D, rtt2D);
  TDrawState = (dsRendering, dsPicking, dsPrinting, dsCustom);
  TVSyncMode = (vsmSync, vsmNoSync);

  TOSWScene = class(TComponent);
  TOSWBehaviours = class(TObject);
  TOSWObjectEffects = class(TObject);
  TOSWMaterial = class(TOSWUpdateAbleObject);
  TOSWMaterialLibrary = class(TOSWUpdateAbleComponent);
  TOSWLibMaterial = class(TCollectionItem);
  TOSWStateCache = class(TObject);
  TOSWContext = class(TObject);
  TOSWFogEnvironment = class(TOSWUpdateAbleObject);
  TOSWCamera = class;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public
    FAbsoluteMatrix: PMatrix;
    FField0396: PMatrix;
    FMatrix: PMatrix;
    ObjectStyle: TOSWObjectStyles;
    FListHandle: TOSWListHandle;
    FPosition: TOSWCoordinates;
    FDirection: TOSWCoordinates;
    FUp: TOSWCoordinates;
    FScale: TOSWCoordinates;
    FChanges: TObjectChanges;
    FParent: TOSWBaseSceneObject;
    FScene: TOSWScene;
    FChildren: TPersistentObjectList;
    FVisible: Boolean;
    FUpdateCount: Integer;
    FShowAxes: Boolean;
    FRotation: TOSWCoordinates;
    FField0978: Boolean;
    FObjectsSorting: TOSWObjectsSorting;
    FVisibilityCulling: TOSWVisibilityCulling;
    FOnProgress: TOSWProgressEvent;
    FOnTransformationChanged: TNotifyEvent;
    FOnStructureChanged: TNotifyEvent;
    FBehaviours: TOSWBehaviours;
    FEffects: TOSWObjectEffects;
    FField0788: TObject;
    FTagFloat: Single;
  end;

  TOSWCamera = class(TOSWBaseSceneObject);

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  public
    FMaterial: TOSWMaterial;
    FHint: AnsiString;
  end;

  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  end;

  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  end;

  TOSWDirectOpenGL = class(TOSWImmaterialSceneObject)
  public
    FUseBuildList: Boolean;
    FOnRender: TDirectRenderEvent;
    FBlend: Boolean;
  end;

  TOSWRenderPoint = class(TOSWImmaterialSceneObject)
  public
    FCallBacks: array of TDirectRenderEvent;
    FFreeCallBacks: array of TNotifyEvent;
  end;

  TOSWSceneBuffer = class(TOSWUpdateAbleObject)
  public
    States: TOSWStateCache;
    FRendering: Boolean;
    RenderingContext: TOSWContext;
    FAfterRenderEffects: TPersistentObjectList;
    ProjectionMatrix: TMatrix;
    ModelViewMatrix: TMatrix;
    FModelViewMatrixStack: array of TMatrix;
    FProjectionMatrixStack: array of TMatrix;
    Member1257: TMatrix;
    CameraPosition: TVector;
    Viewport: TRectangle;
    FFaceCulling: Boolean;
    FogEnabled: Boolean;
    FLighting: Boolean;
    FDepthTest: Boolean;
    FBackgroundColor: TColor;
    BackgroundAlpha: Single;
    FAmbientColor: TOSWColor;
    FAntiAliasing: TOSWAntiAliasing;
    FDepthPrecision: TOSWDepthPrecision;
    FColorDepth: TOSWColorDepth;
    FContextOptions: TContextOptions;
    FShadeModel: TOSWShadeModel;
    PixelsPerInch: Integer;
    FFogEnvironment: TOSWFogEnvironment;
    FAccumBits: Integer;
    FRenderTexture: Boolean;
    FRenderDepthTexture: Boolean;
    FRenderTextureMipMap: Boolean;
    FRenderTextureFormat: TOSWRenderTextureFormat;
    FRenderTextureTarget: TOSWRenderTextureTarget;
    Camera: TOSWCamera;
    FFrameCount: Integer;
    FFramesPerSecond: Single;
    FField0289: Int64;
    FField0410: Single;
    FOnChange: TNotifyEvent;
    FOnStructuralChange: TNotifyEvent;
    FField0550: TNotifyEvent;
    FField0542: TNotifyEvent;
    FField0562: TNotifyEvent;
    FField0549: TNotifyEvent;
    FField0539: TNotifyEvent;
    FField0541: TDirectRenderEvent;
    FOnAfterDraw: TDirectRenderEvent;
    FDrawState: TDrawState;
    FField0212: TPersistentObjectList;
    FField0210: TSingleList;
  end;

  TOSWNonVisualViewer = class(TComponent)
  public
    FBuffer: TOSWSceneBuffer;
    FWidth: Integer;
    FHeight: Integer;
  private
    FCubeMapRotIdx: Integer;
    FCubeMapZNear: Single;
    FCubeMapZFar: Single;
    FCubeMapTranslation: TAffineVector;
    FCreateTexture: Boolean;
  end;

  TOSWMemoryViewer = class(TOSWNonVisualViewer);

implementation

end.

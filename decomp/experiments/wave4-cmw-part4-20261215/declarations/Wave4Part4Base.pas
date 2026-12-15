unit Wave4Part4Base;

interface

uses Classes;

type
  TAffineVector = array[0..2] of Single;
  TVector3f = TAffineVector;
  TVector4f = array[0..3] of Single;
  TVector = TVector4f;
  PVector = ^TVector;
  TMatrix = array[0..3] of TVector;
  PMatrix = ^TMatrix;

  TTexPoint = record
    S, T: Single;
  end;
  THeightFieldTexCoord = TTexPoint;

  TXQuadrangle = record
    A, B, C, D: TVector3f;
  end;
  TQuad = TXQuadrangle;
  TFrustumQuad = TQuad;

  TXFloatRect = record
    Left: Single;
    Top: Single;
    Right: Single;
    Bottom: Single;
  end;

  TXSeasonType = (stSummer, stAutumn, stWinter, stSpring);

  TOSWVAlign = (
    valTop, valBottom, valMiddle, valBottomHeight,
    valParentTop, valParentBottom, valParentMiddle, valParentBottomHeight
  );
  TOSWHAlign = (
    halLeft, halRight, halMiddle, halRightWidth,
    halParentLeft, halParentRight, halParentMiddle, halParentRightWidth
  );

  THeightFieldOption = (hfoTextureCoordinates, hfoTwoSided);
  THeightFieldOptions = set of THeightFieldOption;
  THeightFieldColorMode = (hfcmNone, hfcmEmission, hfcmAmbient, hfcmDiffuse, hfcmAmbientAndDiffuse);

  THeightFieldGetHeightEvent = procedure(
    const x, y: Single; var z: Single; var color: TVector4f; var texPoint: TTexPoint
  ) of object;
  THeightFieldGetHeight2Event = procedure(
    Sender: TObject; const x, y: Single; var z: Single; var color: TVector4f; var texPoint: TTexPoint
  ) of object;

  TRenderContextInfo = record
    Dummy: Integer;
  end;

  TDirectRenderEvent = procedure(Sender: TObject; var RCI: TRenderContextInfo) of object;
  TOSWVisibilityDeterminationEvent = function(Sender: TObject; var RCI: TRenderContextInfo): Boolean of object;
  TOSWProgressEvent = procedure(Sender: TObject; const DeltaTime, NewTime: Double) of object;

  TOSWObjectStyle = (osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst, osRenderByMaterial);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation);
  TOSWProxyObjectOption = (pooEffects, pooObjects, pooTransformation);
  TOSWProxyObjectOptions = set of TOSWProxyObjectOption;
  TMeshNormalsOrientation = (mnoDefault, mnoInvert);

  TVirtualReader = class(TObject)
  private
    FStream: TStream;
  end;

  TVirtualWriter = class(TObject)
  private
    FStream: TStream;
  end;

  IPersistentObject = interface(IInterface)
    procedure WriteToFiler(Writer: TVirtualWriter);
    procedure ReadFromFiler(Reader: TVirtualReader);
  end;

  TPersistentObject = class(TPersistent, IPersistentObject)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
    procedure WriteToFiler(Writer: TVirtualWriter);
    procedure ReadFromFiler(Reader: TVirtualReader);
  end;

  TPointerObjectList = array[0..MaxInt shr 3] of TObject;
  PPointerObjectList = ^TPointerObjectList;

  TPersistentObjectList = class(TPersistentObject)
  private
    FList: PPointerObjectList;
    FCount: Integer;
    FCapacity: Integer;
    FGrowthDelta: Integer;
    FOwnsItems: Boolean;
  end;

  TOSWCadenceAbleComponent = class(TComponent)
  protected
    procedure DoProgressStub; virtual;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  protected
    procedure NotifyChangeStub; virtual;
  end;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;
    FLocalMatrix: PMatrix;
    FObjectStyle: TOSWObjectStyles;
    FListHandle: TObject;
    FPosition: TObject;
    FDirection, FUp: TObject;
    FScaling: TObject;
    FChanges: TObjectChanges;
    FParent: TOSWBaseSceneObject;
    FScene: TObject;
    FChildren: TPersistentObjectList;
    FVisible: Boolean;
    FUpdateCount: Integer;
    FShowAxes: Boolean;
    FRotation: TObject;
    FIsCalculating: Boolean;
    FObjectsSorting: TOSWObjectsSorting;
    FVisibilityCulling: TOSWVisibilityCulling;
    FOnProgress: TOSWProgressEvent;
    FOnAddedToParent: TNotifyEvent;
    FOnPicked: TNotifyEvent;
    FGLBehaviours: TObject;
    FGLObjectEffects: TObject;
    FTagObject: TObject;
    FTagFloat: Single;
  end;

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TObject;
    FHint: String;
  end;

  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  end;

  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  private
    FCamInvarianceMode: TOSWCameraInvarianceMode;
  end;

  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  end;

  TOSWBaseMesh = class(TOSWSceneObject)
  private
    FNormalsOrientation: TMeshNormalsOrientation;
    FMaterialLibrary: TObject;
    FLightmapLibrary: TObject;
    FDimensionsCache: TVector;
    FUseMeshMaterials: Boolean;
    FOverlaySkeleton: Boolean;
    FIgnoreMissingTextures: Boolean;
    FAutoCentering: Byte;
    FAutoScaling: TObject;
    FMaterialCachePrepared: Boolean;
    FConnectivity: TObject;
    FMeshObjects: TPersistentObjectList;
    FSkeleton: TPersistentObject;
  end;

  TOSWSprite = class(TOSWCustomSceneObject)
  public
    FWidth: Single;
    FHeight: Single;
    FRotation: Single;
    FTurn: Single;
    FAlphaChannel: Single;
    FMirrorU: Boolean;
    FMirrorV: Boolean;
    FNoZWrite: Boolean;
    FNoZTest: Boolean;
    FUseLifeColor: Boolean;
    FLerpScale: Boolean;
    FLerpRotation: Boolean;
    FStartScale: Single;
    FStartRotation: Single;
    FStartColor: TObject;
    FStartTime: Single;
    FStartPower: Single;
    FLifeColor: TObject;
    FLifeTime: Single;
    FEndScale: Single;
    FEndRotation: Single;
    FEndColor: TObject;
    FEndTime: Single;
    FEndPower: Single;
    FBirthTime: Single;
    FCurrTime: Single;
    FOnEndTimeReached: TNotifyEvent;
    FTimeLoop: Boolean;
    FTimeLoopBackward: Boolean;
    FTimeBounceBackward: Boolean;
    FSleepTime: Single;
    FStartPosition: TAffineVector;
    FEndPosition: TAffineVector;
    FLerpPosition: Boolean;
    FLerpAround: Boolean;
    FTexScale: TAffineVector;
    FTexScroll: TAffineVector;
    FTexOffset: TAffineVector;
    FTurnTime: Single;
    FTurnDelta: Single;
    FScrollTime: Single;
    FScrollDelta: Single;
    FAlphaStartFactor: Single;
    FAlphaEndFactor: Single;
    FAlphaTime: Single;
    FAlphaDelta: Single;
    FAlphaPower: Single;
    FAlphaReset: Boolean;
    FAlphaDisabled: Boolean;
    FAlphaInvisible: Boolean;
    FEnabled: Boolean;
    FAlphaFactor: Single;
  end;

  TOSWDummyCube = class(TOSWCameraInvariantObject)
  private
    FCubeSize: Single;
    FEdgeColor: TObject;
    FVisibleAtRunTime: Boolean;
    FAmalgamate: Boolean;
    FGroupList: TObject;
    FOnVisibilityDetermination: TOSWVisibilityDeterminationEvent;
  end;

  TOSWProxyObject = class(TOSWBaseSceneObject)
  private
    FRendering: Boolean;
    FMasterObject: TOSWBaseSceneObject;
    FProxyOptions: TOSWProxyObjectOptions;
  end;

implementation

function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := 0; end;
function TPersistentObject._Release: Integer; begin Result := 0; end;
procedure TPersistentObject.WriteToFiler(Writer: TVirtualWriter); begin end;
procedure TPersistentObject.ReadFromFiler(Reader: TVirtualReader); begin end;
procedure TOSWCadenceAbleComponent.DoProgressStub; begin end;
procedure TOSWUpdateAbleComponent.NotifyChangeStub; begin end;

end.

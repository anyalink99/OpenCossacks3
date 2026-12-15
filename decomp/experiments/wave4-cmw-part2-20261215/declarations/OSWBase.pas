unit OSWBase;

interface

uses Classes;

type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  TVector4f = TVector;
  PVector4f = ^TVector4f;
  PVectorArray = Pointer;
  TVector4i = array[0..3] of Integer;
  TMatrix = array[0..3] of TVector;
  PMatrix = ^TMatrix;

  TTexPoint = packed record
    S: Single;
    T: Single;
  end;

  TProgressTimes = record
    DeltaTime: Double;
    NewTime: Double;
  end;

  TRenderContextInfo = record
    Data: array[0..$107] of Byte;
  end;

  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
  TOSWObjectStyle = (osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure, ocCollision);
  TObjectChanges = set of TObjectChange;
  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation);
  TMeshMode = (mmTriangleStrip, mmTriangleFan, mmTriangles, mmQuadStrip, mmQuads, mmPolygon);
  TVertexMode = (vmV, vmVN, vmVNC, vmVNCT, vmVNT, vmVT);
  TOSWTextLayout = (tlTop, tlCenter, tlBottom);
  TOSWAtmosphereBlendingMode = (abmOneMinusDstColor, abmOneMinusSrcAlpha);

  TOSWProgressEvent = procedure(Sender: TObject; const DeltaTime, NewTime: Double) of object;

  TOSWCollection = class(TPersistent);

  TOSWCollectionItem = class(TPersistent)
  public
    FOwner: TOSWCollection;
    FName: AnsiString;
  end;

  TOSWUpdateAbleObject = class(TPersistent);
  TOSWCadenceAbleComponent = class(TComponent);
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent);
  TOSWCadencer = class(TComponent);

  TOSWCustomCadencedComponent = class(TOSWUpdateAbleComponent)
  public
    FCadencer: TOSWCadencer;
  end;

  TOSWCadencedComponent = class(TOSWCustomCadencedComponent);

  TOSWColor = class(TOSWUpdateAbleObject);
  TOSWCoordinates = class(TOSWUpdateAbleObject);
  TOSWMaterial = class(TOSWUpdateAbleObject);
  TOSWTexture = class(TOSWUpdateAbleObject);
  TOSWMaterialLibrary = class(TOSWUpdateAbleComponent);
  TOSWLibMaterial = class(TCollectionItem);
  TOSWListHandle = class(TObject);
  TOSWTextureHandle = class(TObject);
  TOSWOcclusionQueryHandle = class(TObject);
  TOSWFBOHandle = class(TObject);
  TOSWBitmap32 = class(TPersistent);
  TPersistentObject = class(TPersistent);
  TPersistentObjectList = class(TPersistentObject);
  TAffineVectorList = class(TPersistentObject);
  TSingleList = class(TPersistentObject);
  TVertexList = class(TPersistentObject);
  TOSWScene = class(TOSWUpdateAbleComponent);

  TOSWBaseBehaviour = class(TOSWCollectionItem);
  TOSWBehaviour = class(TOSWBaseBehaviour);
  TOSWBehaviours = class(TOSWCollection);

  TOSWObjectEffect = class(TOSWBaseBehaviour)
  public
    FRenderDeferred: Boolean;
  end;

  TOSWObjectPostEffect = class(TOSWObjectEffect);
  TOSWObjectEffects = class(TOSWCollection);

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public
    FAbsoluteMatrix: PMatrix;
    FInverseAbsoluteMatrix: PMatrix;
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
    FUpdatingTransformation: Boolean;
    FObjectsSorting: TOSWObjectsSorting;
    FVisibilityCulling: TOSWVisibilityCulling;
    FOnProgress: TOSWProgressEvent;
    FOnTransformationChanged: TNotifyEvent;
    FOnStructureChanged: TNotifyEvent;
    FBehaviours: TOSWBehaviours;
    FEffects: TOSWObjectEffects;
    FSpatialData: TObject;
    FTagFloat: Single;
  end;

  TOSWRenderPoint = class(TOSWBaseSceneObject);

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  public
    FMaterial: TOSWMaterial;
    FHint: AnsiString;
  end;

  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject);
  TOSWSceneObject = class(TOSWImmaterialSceneObject);

  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  private
    FCamInvarianceMode: TOSWCameraInvarianceMode;
  end;

  TOSWMesh = class(TOSWSceneObject)
  private
    FVertices: TVertexList;
  public
    FMode: TMeshMode;
    FVertexMode: TVertexMode;
  private
    FAxisAlignedDimensionsCache: TVector;
  end;

  TOSWCustomAtmosphere = class(TOSWBaseSceneObject)
  public
    FCosCache, FSinCache: array of Single;
    FVertices: PVectorArray;
    FColors: PVectorArray;
    FSlices: Integer;
    FBlendingMode: TOSWAtmosphereBlendingMode;
    FPlanetRadius: Single;
    FAtmosphereRadius: Single;
    FOpacity: Single;
    FLowAtmColor: TOSWColor;
    FHighAtmColor: TOSWColor;
    FSun: TOSWBaseSceneObject;
    FPlanet: TOSWBaseSceneObject;
    FAlphaFactor: Single;
  end;

implementation

end.

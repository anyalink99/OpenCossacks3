unit Wave4Base;

interface

uses
  Windows, Types, Classes;

type
  TVector2f = array[0..1] of Single;
  TVector3f = array[0..2] of Single;
  TAffineVector = TVector3f;
  TVector4f = array[0..3] of Single;
  TVector = TVector4f;
  TMatrix = array[0..3] of TVector4f;
  PMatrix = ^TMatrix;
  TXQuadrangle = array[0..3] of TVector3f;
  TQuad = TXQuadrangle;
  THmgBoundingBox = array[0..7] of TVector4f;
  TBoundingBox = THmgBoundingBox;

  TFrustum = record
    pLeft: TVector4f;
    pTop: TVector4f;
    pRight: TVector4f;
    pBottom: TVector4f;
    pNear: TVector4f;
    pFar: TVector4f;
  end;

  TProgressTimes = record
    DeltaTime: Double;
    NewTime: Double;
  end;

  TRenderContextInfo = record
    Dummy: Integer;
  end;

  TXGetLineNodeEvent = procedure(const x, y: Single; var z: Single) of object;
  TRenderPool = procedure(var RCI: TRenderContextInfo; const Sender: TObject) of object;
  TRayCastFunction = procedure(const x, y: Single; var z: Single) of object;
  TXTracerRayCastFunction = procedure(const x, y: Single; var z: Single) of object;
  TOSWProgressEvent = procedure(sender: TObject; const deltatime, newtime: Double) of object;

  TOSWObjectStyle = (osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
  TXViewerMode = (vmWindow, vmFullScreen, vmMemory);
  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ, aa6x, aa8x, aa16x);
  TVSyncMode = (vsmSync, vsmNoSync);
  TXHDRType = (htNone, htBloom, htHDR);
  TXProjectMode = (pmEditor, pmGame);
  TXGameMapType = (gmtSingle, gmtMultiplayer);
  TXEditorBrushMode = (ebmNone, ebmMove, ebmRotate, ebmScale);
  TXEditorBrushIntersectionVector = (ebivXVector, ebivYVector, ebivZVector);
  TXEditorBrushIntersectionVectors = set of TXEditorBrushIntersectionVector;
  TXAIRegionScanMode = (arsmAll, arsmObjects, arsmGroups);
  TXControlMode = (cmHuman, cmAI, cmNetwork, cmNone);
  TXGridFormat = (gfDefault, gfRectangle, gfSquare);
  TXScenarioProgressMode = (spmPlay, spmStop, spmPause);
  TXTracerFXMode = (tfmNormal, tfmAdditive);

  // External class references (pointer-sized object references only)
  TPersistentObjectList = class(TObject);
  TIntegerList = class(TObject);
  TAffineVectorList = class(TObject);
  TOSWLines = class(TObject);
  TOSWLineBase = class(TObject);
  TOSWLibMaterial = class(TObject);
  TOSWMaterial = class(TObject);
  TOSWListHandle = class(TObject);
  TOSWCoordinates = class(TObject);
  TOSWScene = class(TObject);
  TOSWBehaviours = class(TObject);
  TOSWObjectEffects = class(TObject);
  TOSWColor = class(TObject);
  TOSWFullScreenViewer = class(TObject);
  TOSWSceneViewer = class(TObject);
  TOSWMemoryViewer = class(TObject);
  TOSWCamera = class(TObject);
  TOSWCadencer = class(TObject);
  TOSWDummyCube = class(TObject);
  TOSWLensFlare = class(TObject);
  TOSWTextureLensFlare = class(TObject);
  TOSWParticleFXRenderer = class(TObject);
  TOSWFireFXRenderer = class(TObject);
  TOSWThorFXRenderer = class(TObject);
  TOSWFountainFXRenderer = class(TObject);
  TOSWTrailFXRenderer = class(TObject);
  TOSWAtmosphereFXRenderer = class(TObject);
  TOSWSpriteFXRenderer = class(TObject);
  TOSWAnimatedSpriteFXRenderer = class(TObject);
  TOSWFOWRender = class(TObject);
  TXStateMachine = class(TObject);
  TXStateMachineLibrary = class(TObject);
  TXStateMachineStack = class(TObject);
  TXObjectCollection = class(TObject);
  TXLODActorLibrary = class(TObject);
  TXMaterialLibraryInterface = class(TObject);
  TXDateTimeManager = class(TObject);
  TXColorTableInterface = class(TObject);
  TXSkyDome = class(TObject);
  TXAir = class(TObject);
  TXCloudsBlock = class(TObject);
  TXLightSourceManager = class(TObject);
  TXParticleCubeManager = class(TObject);
  TXHorizonRender = class(TObject);
  TXLightPatterns = class(TObject);
  TXCursorsCollection = class(TObject);
  TXTerrain = class(TObject);
  TXGroup = class(TObject);
  TXGameObject = class(TObject);
  TXGroupDataViewerCollection = class(TObject);
  TXPlayerZonesCollection = class(TObject);
  TXDummyCollection = class(TObject);
  TXSpacePartition = class(TObject);
  TXCameraList = class(TObject);
  TXShadowMap = class(TObject);
  TXBaseControl = class(TObject);
  TXSoundVolumes = class(TObject);
  TXWorldViewer = class(TObject);
  TXPatternMask = class(TObject);
  TXHighlightRender = class(TObject);
  TXTracerFXRenderer = class(TObject);
  TXMiniMap = class(TObject);
  TXPerfView = class(TObject);
  TXStretchBrush = class(TObject);
  TXProgressBar = class(TObject);
  TXViewFrustum = class(TObject);
  TXPHDR = class(TObject);
  TXTerrainBorders = class(TObject);
  TXGraphDebugger = class(TObject);
  TXResource = class(TObject);
  TXMap = class(TObject);
  TXEditManager = class(TObject);
  TXGameManager = class(TObject);
  TXRecordManager = class(TObject);
  TXSoundManager = class(TObject);
  TXWallConstructor = class(TObject);
  TXUserProfile = class(TObject);
  TXMapGenerator = class(TObject);
  TXDecalSetManager = class(TObject);
  TXGlobalMapGenerator = class(TObject);
  TXArmies = class(TObject);
  TXStretchLogicLinesCollection = class(TObject);
  TXFormationLogicBase = class(TObject);
  TXFormationLogicRotate = class(TObject);
  TXProgressPartition = class(TObject);
  TXStretchGroupCollection = class(TObject);
  TXTracerFX = class(TObject);
  TXTracerFXLifePreset = class(TObject);

  TOSWCadenceAbleComponent = class(TComponent)
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  end;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;
    FLocalMatrix: PMatrix;
    FObjectStyle: TOSWObjectStyles;
    FListHandle: TOSWListHandle;
    FPosition: TOSWCoordinates;
    FDirection, FUp: TOSWCoordinates;
    FScaling: TOSWCoordinates;
    FChanges: TObjectChanges;
    FParent: TOSWBaseSceneObject;
    FScene: TOSWScene;
    FChildren: TPersistentObjectList;
    FVisible: Boolean;
    FUpdateCount: Integer;
    FShowAxes: Boolean;
    FRotation: TOSWCoordinates;
    FIsCalculating: Boolean;
    FObjectsSorting: TOSWObjectsSorting;
    FVisibilityCulling: TOSWVisibilityCulling;
    FOnProgress: TOSWProgressEvent;
    FOnAddedToParent: TNotifyEvent;
    FOnPicked: TNotifyEvent;
    FGLBehaviours: TOSWBehaviours;
    FGLObjectEffects: TOSWObjectEffects;
    FTagObject: TObject;
    FTagFloat: Single;
  end;

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  public
    FMaterial: TOSWMaterial;
    FHint: AnsiString;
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
    FStartColor: TOSWColor;
    FStartTime: Single;
    FStartPower: Single;
    FLifeColor: TOSWColor;
    FLifeTime: Single;
    FEndScale: Single;
    FEndRotation: Single;
    FEndColor: TOSWColor;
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

  TOSWHUDSprite = class(TOSWSprite)
  public
    FXTiles: Integer;
    FYTiles: Integer;
  end;

  TXTracerFXManager = class;

  TXTracerParticle = class(TObject)
  public
    Manager: TXTracerFXManager;
    Effect: TXTracerFX;
    MaxPoints: Integer;
    MinStep: Single;
    Points: TPersistentObjectList;
    Offset: TAffineVector;
    PhaseOffset: Single;
    MatOffset: Single;
    CameraDistance: Single;
    Center: TAffineVector;
    Frequency: Single;
    MatScrollSpeed: Single;
    Dispersion: TXTracerFXLifePreset;
  end;

  TXTracerFXManager = class(TOSWCadenceAbleComponent)
  public
    FProgressTimes: TProgressTimes;
    Cadencer: TOSWCadencer;
    PointPool: TPersistentObjectList;
    Particles: TPersistentObjectList;
    Presets: TPersistentObjectList;
    SortedPoints: TPersistentObjectList;
    Renderer: TXTracerFXRenderer;
    FXRenderMode: TXTracerFXMode;
    RayCastFunction: TXTracerRayCastFunction;
    Material: TOSWMaterial;
    MatScrollSpeed: Single;
    LineWidth: Single;
    Frequency: Single;
    MaxPoints: Integer;
    MinStep: Single;
    Offset: TAffineVector;
    UpVector: TAffineVector;
    UpVectorCameraFactor: Single;
    AutoDivide: Boolean;
    RayCast: Boolean;
    Repeatable: Boolean;
    UseSorting: Boolean;
    InternSorting: Boolean;
    WriteZ: Boolean;
    SmoothAlphaEndLength: Single;
    SmoothAlphaStartLength: Single;
    SmoothEndColor: TVector;
    SmoothStartColor: TVector;
    DispersionMatScrollSpeed: Single;
    DispersionFrequency: Single;
    DispersionLineWidth: Single;
    DispersionOffset: TAffineVector;
    DispersionPreset: TXTracerFXLifePreset;
    DispersionPhaseOffset: Single;
    DispersionMatOffset: Single;
    LibManagerName: AnsiString;
  end;

implementation

end.

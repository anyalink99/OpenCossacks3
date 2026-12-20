unit OSWScene;
{$I oc3.inc}

{ Declarations of the native unit OSWScene (RTTI unit name): the behaviour and object-effect items of the
  scene objects. The ancestor TOSWCollectionItem is the accepted OSWCollection unit of the base Pascal layer.
  Every own field is evidenced by the game code (declarations.json: the instructions of installed routines that
  read or write it, with their widths); methods are outside this description. }

interface

uses Classes, OSWCollection, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWContext, OSWTexture, SysUtils, OSWGeometry, Graphics, OSWVectorLists;

type
  { Twenty-sixth route (class-metadata-witness-26, META19), fourth batch (Q-META19-1): the OpenGL error exception of
    OSWScene (VMT 0x4C93B4, IDR segment OSWScene; GLScene 0.9 GLScene.pas declares it alike). The game has a second
    EOpenGLError in the opengl32 import segment _Unit97, which this declaration does not describe. }
  EOpenGLError = class(Exception);

  TOSWBaseBehaviour = class(TOSWCollectionItem);

  TOSWBehaviour = class(TOSWBaseBehaviour);

  TOSWObjectEffect = class(TOSWBaseBehaviour)
  private
    FDeferred: Boolean;
  end;

  TOSWObjectPostEffect = class(TOSWObjectEffect);

  TOSWObjectPrePostEffect = class(TOSWObjectEffect);

  TOSWBehaviours = class(TOSWCollection);

  TOSWObjectEffects = class(TOSWCollection)
  private
    FDeferredCount: Integer;
    FAlpha: Single;
  end;

type
  { Sixth route (class-metadata-witness-6): the scene object root of the OSW fork of GLScene. Every own field is
    evidenced by installed code of the class or of a unit-level routine of OSWScene (declarations.json); the names,
    the enumerations without TypeInfo and the matrix pointer are those of the GLScene ancestor TGLBaseSceneObject and
    of the installed OSWScene template bodies (pascal-game-template-bodies-329, TC004C6550), none reaches the image.
    FScene was declared with the nearest declarable ancestor of its class (owner decision B2) until the
    thirty-third route declared TOSWScene (forward declaration above); FListHandle has its real class TOSWListHandle (fifteenth route: declared OSWContext, unit from
    Q-META12-1; the sixth route typed it TObject while the class had no unit evidence). FChildren has its real class,
    the OSW fork's TPersistentObjectList (seventh route: declared OSWPersistentClasses, owner decision V1). }
  TOSWScene = class;
  TOSWSceneBuffer = class;
  PMatrix = ^TMatrix;
  TOSWObjectStyle = (osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWProgressEvent = procedure(sender: TObject; const deltatime, newtime: Double) of object;
  { The normal direction of the quadric objects; its TypeInfo names OSWScene as EnumUnitName. }
  TNormalDirection = (ndInside, ndOutside);
  { The light source style (eighteenth route: the type of TXLightSourceData.FLightStyle); its TypeInfo names
    OSWScene as EnumUnitName. }
  TLightStyle = (lsSpot, lsOmni, lsParallel);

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
    function dep_004CB5E4: Single;
    function dep_004CB5F4: Single;
    function dep_004CB604: Single;
    procedure dep_004CB1B4(Value: Single);
    procedure dep_004CB374(Value: Single);
    procedure dep_004CB524(Value: Single);
    procedure dep_004CB6C4(Value: Boolean);
    procedure dep_004CB6D0(Value: TOSWCoordinates);
    procedure dep_004CC340(Value: TOSWCoordinates);
    procedure dep_004CC354(Value: TOSWCoordinates);
    procedure dep_004CC37C(Value: TOSWCoordinates);
    procedure dep_004CC3B4(Value: TOSWObjectsSorting);
    procedure dep_004CC3C0(Value: TOSWVisibilityCulling);
    function dep_004CC3E4: TOSWBehaviours;
    procedure dep_004CC3CC(Value: TOSWBehaviours);
    function dep_004CC430: TOSWObjectEffects;
    procedure dep_004CC418(Value: TOSWObjectEffects);
  protected
    procedure dep_004CC3A4(Value: Boolean); virtual;
  public
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write dep_004CC3B4 default osInherited;
    property VisibilityCulling: TOSWVisibilityCulling read FVisibilityCulling write dep_004CC3C0 default vcInherited;
    property Direction: TOSWCoordinates read FDirection write dep_004CC354;
    property PitchAngle: Single read dep_004CB5E4 write dep_004CB1B4;
    property Position: TOSWCoordinates read FPosition write dep_004CC340;
    property RollAngle: Single read dep_004CB604 write dep_004CB374;
    property Scale: TOSWCoordinates read FScaling write dep_004CB6D0;
    property ShowAxes: Boolean read FShowAxes write dep_004CB6C4 default False;
    property TurnAngle: Single read dep_004CB5F4 write dep_004CB524;
    property Up: TOSWCoordinates read FUp write dep_004CC37C;
    property Visible: Boolean read FVisible write dep_004CC3A4 default True;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property Behaviours: TOSWBehaviours read dep_004CC3E4 write dep_004CC3CC stored False;
    property Effects: TOSWObjectEffects read dep_004CC430 write dep_004CC418 stored False;
  end;

  TOSWSceneRootObject = class(TOSWBaseSceneObject);

  { FMaterial: the installed constructor creates TOSWMaterial into it (declared with its nearest declarable ancestor,
    owner decision B2); FHint: the String the native InitTable lists at $A4. Names of GLScene TGLCustomSceneObject. }
  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWMaterial;
    FHint: String;
    procedure dep_004CD0F4(Value: TOSWMaterial);
  public
    property Material: TOSWMaterial read FMaterial write dep_004CD0F4;
    property Hint: String read FHint write FHint;
  end;

  { Tenth route (class-metadata-witness-10): the scene objects that publish the protected and public properties of
    TOSWBaseSceneObject and TOSWCustomSceneObject (GLScene TGLImmaterialSceneObject, TGLCameraInvariantObject,
    TGLProxyObject). Names of the GLScene ancestors; FCamInvarianceMode's enumeration has no TypeInfo in the game. }
  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  published
    property ObjectsSorting;
    property VisibilityCulling;
    property Direction;
    property PitchAngle;
    property Position;
    property RollAngle;
    property Scale;
    property ShowAxes;
    property TurnAngle;
    property Up;
    property Visible;
    property OnProgress;
    property Behaviours;
    property Effects;
    property Hint;
  end;

  { Batch 3 (Niotid): scene object publishing Material and redeclaring inherited properties (no own fields; RTTI unit OSWScene). }
  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  published
    property Material;
    property ObjectsSorting;
    property VisibilityCulling;
    property Direction;
    property PitchAngle;
    property Position;
    property RollAngle;
    property Scale;
    property ShowAxes;
    property TurnAngle;
    property Up;
    property Visible;
    property OnProgress;
    property Behaviours;
    property Effects;
    property Hint;
  end;

  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation);

  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  private
    FCamInvarianceMode: TOSWCameraInvarianceMode;
  end;

  TOSWProxyObjectOption = (pooEffects, pooObjects, pooTransformation);
  TOSWProxyObjectOptions = set of TOSWProxyObjectOption;

  TOSWProxyObject = class(TOSWBaseSceneObject)
  private
    FRendering: Boolean;
    FMasterObject: TOSWBaseSceneObject;
    FProxyOptions: TOSWProxyObjectOptions;
    procedure dep_004CF338(Value: TOSWBaseSceneObject);
    procedure dep_004CF36C(Value: TOSWProxyObjectOptions);
  published
    property MasterObject: TOSWBaseSceneObject read FMasterObject write dep_004CF338;
    property ProxyOptions: TOSWProxyObjectOptions read FProxyOptions write dep_004CF36C default [pooEffects, pooObjects, pooTransformation];
    property ObjectsSorting;
    property Direction;
    property PitchAngle;
    property Position;
    property RollAngle;
    property Scale;
    property ShowAxes;
    property TurnAngle;
    property Up;
    property Visible;
    property OnProgress;
    property Behaviours;
  end;

  { Twenty-second route (class-metadata-witness-22, META16), third batch: the light source and the fog environment
    (GLScene TGLLightSource / TGLFogEnvironment; own fields named by their published field accessors, FLightID and
    FSceneBuffer after the GLScene fields of the same role) and the PropTypes of the fog environment (names and
    EnumUnitName OSWScene of their native TypeInfo records). }
  TFogMode = (fmLinear, fmExp, fmExp2);
  TFogDistance = (fdDefault, fdEyeRadial, fdEyePlane);

  TOSWLightSource = class(TOSWBaseSceneObject)
  private
    FLightID: Cardinal;                          { A0 }
    FSpotDirection: TOSWCoordinates;             { A4 }
    FSpotExponent: Single;                       { A8 }
    FSpotCutOff: Single;                         { AC }
    FConstAttenuation: Single;                   { B0 }
    FLinearAttenuation: Single;                  { B4 }
    FQuadraticAttenuation: Single;               { B8 }
    FShining: Boolean;                           { BC }
    FAmbient: TOSWColor;                         { C0 }
    FDiffuse: TOSWColor;                         { C4 }
    FSpecular: TOSWColor;                        { C8 }
    FLightStyle: TLightStyle;                    { CC }
    procedure dep_004CF75C(Value: TOSWColor);
    procedure dep_004CF78C(Value: Single);
    procedure dep_004CF76C(Value: TOSWColor);
    procedure dep_004CF7AC(Value: Single);
    procedure dep_004CF7CC(Value: Single);
    procedure dep_004CF74C(Value: TLightStyle);
    procedure dep_004CF69C(Value: Boolean);
    procedure dep_004CF77C(Value: TOSWColor);
    procedure dep_004CF6F4(Value: Single);
    procedure dep_004CF6AC(Value: TOSWCoordinates);
    procedure dep_004CF6D4(Value: Single);
  published
    property Ambient: TOSWColor read FAmbient write dep_004CF75C;
    property ConstAttenuation: Single read FConstAttenuation write dep_004CF78C;
    property Diffuse: TOSWColor read FDiffuse write dep_004CF76C;
    property LinearAttenuation: Single read FLinearAttenuation write dep_004CF7AC;
    property QuadraticAttenuation: Single read FQuadraticAttenuation write dep_004CF7CC;
    property Position;
    property LightStyle: TLightStyle read FLightStyle write dep_004CF74C default lsSpot;
    property Shining: Boolean read FShining write dep_004CF69C default True;
    property Specular: TOSWColor read FSpecular write dep_004CF77C;
    property SpotCutOff: Single read FSpotCutOff write dep_004CF6F4;
    property SpotDirection: TOSWCoordinates read FSpotDirection write dep_004CF6AC;
    property SpotExponent: Single read FSpotExponent write dep_004CF6D4;
    property OnProgress;
  end;

  TOSWFogEnvironment = class(TOSWUpdateAbleObject)
  private
    FSceneBuffer: TOSWSceneBuffer;               { 18 }
    FFogColor: TOSWColor;                        { 1C }
    FFogStart: Single;                           { 20 }
    FFogEnd: Single;                             { 24 }
    FFogMode: TFogMode;                          { 28 }
    FFogDistance: TFogDistance;                  { 29 }
    procedure dep_004D0BB0(Value: TOSWColor);
    procedure dep_004D0BC8(Value: Single);
    procedure dep_004D0BE4(Value: Single);
    procedure dep_004D0C9C(Value: TFogMode);
    procedure dep_004D0CA8(Value: TFogDistance);
  published
    property FogColor: TOSWColor read FFogColor write dep_004D0BB0;
    property FogStart: Single read FFogStart write dep_004D0BC8;
    property FogEnd: Single read FFogEnd write dep_004D0BE4;
    property FogMode: TFogMode read FFogMode write dep_004D0C9C default fmLinear;
    property FogDistance: TFogDistance read FFogDistance write dep_004D0CA8 default fdDefault;
  end;

  { Thirty-third route (class-metadata-witness-33, CORE14): the camera TOSWCamera (GLScene TGLCamera), complete
    layout; the event type of OnCustomPerspective with the parameters of its native method TypeInfo 0x4C82FC. }
  { the camera style (native TypeInfo 0x4C828C, EnumUnitName OSWScene) }
  TOSWCameraStyle = (csPerspective, csOrthogonal, csOrtho2D, csCustom, csInfinitePerspective);
  TOnCustomPerspective = procedure(const viewport: TRectangle; width, height: Integer; dpi: Integer;
    var viewPortRadius: Single) of object;

  TOSWCamera = class(TOSWBaseSceneObject)
  private
    FFocalLength: Single;                        { A0 }
    FDepthOfView: Single;                        { A4 }
    FNearPlane: Single;                          { A8 }
    FNearPlaneBias: Single;                      { AC }
    FViewPortRadius: Single;                     { B0 }
    FTargetObject: TOSWBaseSceneObject;          { B4 }
    FLastDirection: TVector;                     { B8 }
    FCameraStyle: TOSWCameraStyle;               { C8 }
    FSceneScaleX: Single;                        { CC }
    FSceneScaleY: Single;                        { D0 }
    FOnCustomApply: TNotifyEvent;                { D8 }
    FOnCustomPerspective: TOnCustomPerspective;  { E0 }
    procedure dep_004CE890(Value: Single);
    procedure dep_004CE8BC(Value: Single);
    procedure dep_004CE9F4(Value: Single);
    function dep_004CEA6C: Boolean;
    procedure dep_004CEA30(Value: Single);
    procedure dep_004CEA9C(Value: Single);
    function dep_004CEAD8: Boolean;
    procedure dep_004CE668(Value: TOSWBaseSceneObject);
    procedure dep_004CE9E4(Value: TOSWCameraStyle);
  published
    property DepthOfView: Single read FDepthOfView write dep_004CE890;
    property DirectDepthOfView: Single read FDepthOfView write FDepthOfView;
    property FocalLength: Single read FFocalLength write dep_004CE8BC;
    property SceneScaleX: Single read FSceneScaleX write dep_004CE9F4 stored dep_004CEA6C;
    property SceneScaleY: Single read FSceneScaleY write dep_004CEA30 stored dep_004CEA6C;
    property NearPlaneBias: Single read FNearPlaneBias write dep_004CEA9C stored dep_004CEAD8;
    property DirectNearPlaneBias: Single read FNearPlaneBias write FNearPlaneBias;
    property TargetObject: TOSWBaseSceneObject read FTargetObject write dep_004CE668;
    property CameraStyle: TOSWCameraStyle read FCameraStyle write dep_004CE9E4 default csPerspective;
    property OnCustomPerspective: TOnCustomPerspective read FOnCustomPerspective write FOnCustomPerspective;
    property OnCustomApply: TNotifyEvent read FOnCustomApply write FOnCustomApply;
    property Position;
    property Direction;
    property Up;
    property OnProgress;
  end;

  { Thirty-third route (class-metadata-witness-33, CORE14): the scene TOSWScene (GLScene TGLScene), complete
    layout (declarations.json: name_evidence, type_evidence); FTag and FNotifyLockCount are descriptive names,
    identifiers not evidenced; the fields of undeclared classes take their nearest declarable ancestor (B2). }
  { the rendering context option (native TypeInfo 0x4C6420, EnumUnitName OSWScene; the set TContextOptions is 2
    bytes) }
  TContextOption = (roDoubleBuffer, roStencilBuffer, roRenderToWindow, roTwoSideLighting, roStereo, roDestinationAlpha, roNoColorBuffer, roNoColorBufferClear, roNoSwapBuffers);
  TContextOptions = set of TContextOption;

  { the depth buffer precision (native TypeInfo 0x4C8A14, EnumUnitName OSWScene) }
  TOSWDepthPrecision = (dpDefault, dp16bits, dp24bits, dp32bits);
  { the shade model (native TypeInfo 0x4C8AD4, EnumUnitName OSWScene) }
  TOSWShadeModel = (smDefault, smSmooth, smFlat);
  { the color buffer depth (native TypeInfo 0x4C8A68, EnumUnitName OSWScene) }
  TOSWColorDepth = (cdDefault, cd8bits, cd16bits, cd24bits, cdFloat64bits, cdFloat128bits);
  { The direct render event of the scene buffer (native method TypeInfo 0x4C7864: sender, var rci). }
  TDirectRenderEvent = procedure(Sender: TObject; var rci: TRenderContextInfo) of object;

  { Thirty-eighth route (class-metadata-witness-38, CORE14): the scene buffer (GLScene TGLSceneBuffer with the fork's
    matrix stacks, render texture options and deferred lists). }
  TOSWSceneBuffer = class(TOSWUpdateAbleObject)
  private
    FGLStates: TObject;                          { 18 TOSWStateCache }
    FRendering: Boolean;                         { 1C }
    FRenderingContext: TOSWContext;              { 20 }
    FAfterRenderEffects: TPersistentObjectList;  { 24 }
    FProjectionMatrix: TMatrix;                  { 28 }
    FModelViewMatrix: TMatrix;                   { 68 }
    FModelViewMatrixStack: array of TMatrix;     { A8 }
    FProjectionMatrixStack: array of TMatrix;    { AC }
    FBaseProjectionMatrix: TMatrix;              { B0 }
    FCameraAbsolutePosition: TVector;            { F0 }
    FViewPort: TRectangle;                       { 100 }
    FFaceCulling: Boolean;                       { 110 }
    FFogEnable: Boolean;                         { 111 }
    FLighting: Boolean;                          { 112 }
    FDepthTest: Boolean;                         { 113 }
    FBackgroundColor: TColor;                    { 114 }
    FBackgroundAlpha: Single;                    { 118 }
    FAmbientColor: TOSWColor;                    { 11C }
    FAntiAliasing: TOSWAntiAliasing;             { 120 }
    FDepthPrecision: TOSWDepthPrecision;         { 121 }
    FColorDepth: TOSWColorDepth;                 { 122 }
    FContextOptions: TContextOptions;            { 123 }
    FShadeModel: TOSWShadeModel;                 { 125 }
    FRenderDPI: Integer;                         { 128 }
    FFogEnvironment: TOSWFogEnvironment;         { 12C }
    FAccumBufferBits: Integer;                   { 130 }
    FRenderTexture: Boolean;                     { 134 }
    FRenderDepthTexture: Boolean;                { 135 }
    FRenderTextureMipMap: Boolean;               { 136 }
    FRenderTextureFormat: TOSWRenderTextureFormat; { 137 }
    FRenderTextureTarget: TOSWRenderTextureTarget; { 138 }
    FCamera: TOSWCamera;                         { 13C }
    FFrameCount: Longint;                        { 140 }
    FFramesPerSecond: Single;                    { 144 }
    FFirstPerfCounter: Int64;                    { 148 }
    FLastFrameTime: Single;                      { 150 }
    FOnChange: TNotifyEvent;                     { 158 }
    FOnStructuralChange: TNotifyEvent;           { 160 }
    FOnPrepareGLContext: TNotifyEvent;           { 168 }
    FBeforeRender: TNotifyEvent;                 { 170 }
    FViewerBeforeRender: TNotifyEvent;           { 178 }
    FPostRender: TNotifyEvent;                   { 180 }
    FAfterRender: TNotifyEvent;                  { 188 }
    FInitiateRendering: TDirectRenderEvent;      { 190 }
    FWrapUpRendering: TDirectRenderEvent;        { 198 }
    FDrawState: TDrawState;                      { 1A0 }
    FDeferredObjList: TPersistentObjectList;     { 1A4 }
    FDeferredDistList: TSingleList;              { 1A8 }
    procedure dep_004D287C(Value: TOSWFogEnvironment);
    function dep_004D2888: Boolean;
    procedure dep_004D274C(Value: TColor);
    procedure dep_004D275C(Value: TOSWColor);
    procedure dep_004D27B4(Value: TContextOptions);
    procedure dep_004D289C(Value: Integer);
    procedure dep_004D27E0(Value: Boolean);
    procedure dep_004D27F0(Value: Boolean);
    procedure dep_004D286C(Value: Boolean);
    procedure dep_004D2800(Value: Boolean);
    procedure dep_004D2810(Value: TOSWAntiAliasing);
    procedure dep_004D2824(Value: TOSWAntiAliasing);
    procedure dep_004D2834(Value: TOSWDepthPrecision);
    procedure dep_004D2848(Value: TOSWColorDepth);
    procedure dep_004D285C(Value: TOSWShadeModel);
    procedure dep_004D28B0(Value: Boolean);
    procedure dep_004D28C4(Value: Boolean);
    procedure dep_004D28D8(Value: Boolean);
    procedure dep_004D28EC(Value: TOSWRenderTextureFormat);
    procedure dep_004D2900(Value: TOSWRenderTextureTarget);
  published
    property FogEnvironment: TOSWFogEnvironment read FFogEnvironment write dep_004D287C stored dep_004D2888;
    property BackgroundColor: TColor read FBackgroundColor write dep_004D274C default -16777201;
    property AmbientColor: TOSWColor read FAmbientColor write dep_004D275C;
    property ContextOptions: TContextOptions read FContextOptions write dep_004D27B4 default [roDoubleBuffer, roRenderToWindow];
    property AccumBufferBits: Integer read FAccumBufferBits write dep_004D289C default 0;
    property DepthTest: Boolean read FDepthTest write dep_004D27E0 default True;
    property FaceCulling: Boolean read FFaceCulling write dep_004D27F0 default True;
    property FogEnable: Boolean read FFogEnable write dep_004D286C default False;
    property Lighting: Boolean read FLighting write dep_004D2800 default True;
    property AntiAliasing: TOSWAntiAliasing read FAntiAliasing write dep_004D2810 default aaDefault;
    property DirectAntiAliasing: TOSWAntiAliasing read FAntiAliasing write dep_004D2824;
    property DepthPrecision: TOSWDepthPrecision read FDepthPrecision write dep_004D2834 default dpDefault;
    property ColorDepth: TOSWColorDepth read FColorDepth write dep_004D2848 default cdDefault;
    property ShadeModel: TOSWShadeModel read FShadeModel write dep_004D285C default smDefault;
    property RenderTexture: Boolean read FRenderTexture write dep_004D28B0;
    property RenderDepthTexture: Boolean read FRenderDepthTexture write dep_004D28C4;
    property RenderTextureMipMap: Boolean read FRenderTextureMipMap write dep_004D28D8;
    property RenderTextureFormat: TOSWRenderTextureFormat read FRenderTextureFormat write dep_004D28EC;
    property RenderTextureTarget: TOSWRenderTextureTarget read FRenderTextureTarget write dep_004D2900;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnStructuralChange: TNotifyEvent read FOnStructuralChange write FOnStructuralChange;
    property BeforeRender: TNotifyEvent read FBeforeRender write FBeforeRender stored False;
    property InitiateRendering: TDirectRenderEvent read FInitiateRendering write FInitiateRendering stored False;
    property WrapUpRendering: TDirectRenderEvent read FWrapUpRendering write FWrapUpRendering stored False;
    property PostRender: TNotifyEvent read FPostRender write FPostRender stored False;
    property AfterRender: TNotifyEvent read FAfterRender write FAfterRender stored False;
    property DrawState: TDrawState read FDrawState write FDrawState default dsRendering;
    property DeferredObjList: TPersistentObjectList read FDeferredObjList write FDeferredObjList;
    property DeferredDistList: TSingleList read FDeferredDistList write FDeferredDistList;
  end;

  { Thirty-eighth route: the non-visual viewer (GLScene TGLNonVisualViewer; its cube map fields are not accessed by
    the routines of the fork). }
  TOSWNonVisualViewer = class(TComponent)
  private
    FBuffer: TOSWSceneBuffer;                    { 30 }
    FWidth: Integer;                             { 34 }
    FHeight: Integer;                            { 38 }
    FCubeMapRotIdx: Integer;                     { 3C: layout from GLScene; no access in the fork }
    FCubeMapZNear: Single;                       { 40: layout from GLScene; no access in the fork }
    FCubeMapZFar: Single;                        { 44: layout from GLScene; no access in the fork }
    FCubeMapTranslation: TAffineVector;          { 48: layout from GLScene; no access in the fork }
    FCreateTexture: Boolean;                     { 54: layout from GLScene; no access in the fork }
    function dep_004D2B90: TOSWCamera;
    procedure dep_004D2B84(Value: TOSWCamera);
    procedure dep_004D2BC4(Value: Integer);
    procedure dep_004D2BE8(Value: Integer);
    function dep_004D2B04: TNotifyEvent;
    procedure dep_004D2AE8(Value: TNotifyEvent);
    function dep_004D2B38: TNotifyEvent;
    procedure dep_004D2B1C(Value: TNotifyEvent);
    function dep_004D2B6C: TNotifyEvent;
    procedure dep_004D2B50(Value: TNotifyEvent);
    procedure dep_004D2B9C(Value: TOSWSceneBuffer);
  published
    property Camera: TOSWCamera read dep_004D2B90 write dep_004D2B84;
    property Width: Integer read FWidth write dep_004D2BC4 default 256;
    property Height: Integer read FHeight write dep_004D2BE8 default 256;
    property BeforeRender: TNotifyEvent read dep_004D2B04 write dep_004D2AE8;
    property PostRender: TNotifyEvent read dep_004D2B38 write dep_004D2B1C;
    property AfterRender: TNotifyEvent read dep_004D2B6C write dep_004D2B50;
    property Buffer: TOSWSceneBuffer read FBuffer write dep_004D2B9C;
  end;

  { Thirty-eighth route: the memory viewer (GLScene TGLMemoryViewer). }
  TOSWMemoryViewer = class(TOSWNonVisualViewer)
  private
    FBufferCount: Integer;                       { 58 }
    procedure dep_004D2CF8(Value: Integer);
  published
    property BufferCount: Integer read FBufferCount write dep_004D2CF8 default 1;
  end;

  TOSWScene = class(TOSWUpdateAbleComponent)
  private
    FUpdateCount: Integer;                       { 30 }
    FNotifyLockCount: Integer;                   { 34 }
    FObjects: TOSWSceneRootObject;               { 38 }
    FCameras: TOSWSceneRootObject;               { 3C }
    FBaseContext: TOSWContext;                   { 40 }
    FLights: TPersistentObjectList;              { 44 }
    FBuffers: TPersistentObjectList;             { 48 }
    FCurrentGLCamera: TOSWCamera;                { 4C }
    FCurrentBuffer: TOSWSceneBuffer;             { 50 }
    FObjectsSorting: TOSWObjectsSorting;         { 54 }
    FVisibilityCulling: TOSWVisibilityCulling;   { 55 }
    FOnProgress: TOSWProgressEvent;              { 58 }
    FRenderedObject: TOSWCustomSceneObject;      { 60 }
    FTag: Integer;                               { 64 }
    FCadencer: TComponent;                       { 68 }
    procedure dep_004CFF18(Value: TOSWObjectsSorting);
    procedure dep_004CFF2C(Value: TOSWVisibilityCulling);
  published
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write dep_004CFF18 default osRenderBlendedLast;
    property VisibilityCulling: TOSWVisibilityCulling read FVisibilityCulling write dep_004CFF2C default vcNone;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
  end;

implementation

function TOSWNonVisualViewer.dep_004D2B90: TOSWCamera; begin end;
procedure TOSWNonVisualViewer.dep_004D2B84(Value: TOSWCamera); begin end;
procedure TOSWNonVisualViewer.dep_004D2BC4(Value: Integer); begin end;
procedure TOSWNonVisualViewer.dep_004D2BE8(Value: Integer); begin end;
function TOSWNonVisualViewer.dep_004D2B04: TNotifyEvent; begin end;
procedure TOSWNonVisualViewer.dep_004D2AE8(Value: TNotifyEvent); begin end;
function TOSWNonVisualViewer.dep_004D2B38: TNotifyEvent; begin end;
procedure TOSWNonVisualViewer.dep_004D2B1C(Value: TNotifyEvent); begin end;
function TOSWNonVisualViewer.dep_004D2B6C: TNotifyEvent; begin end;
procedure TOSWNonVisualViewer.dep_004D2B50(Value: TNotifyEvent); begin end;
procedure TOSWNonVisualViewer.dep_004D2B9C(Value: TOSWSceneBuffer); begin end;
procedure TOSWMemoryViewer.dep_004D2CF8(Value: Integer); begin end;

procedure TOSWSceneBuffer.dep_004D287C(Value: TOSWFogEnvironment); begin end;
function TOSWSceneBuffer.dep_004D2888: Boolean; begin Result := True; end;
procedure TOSWSceneBuffer.dep_004D274C(Value: TColor); begin end;
procedure TOSWSceneBuffer.dep_004D275C(Value: TOSWColor); begin end;
procedure TOSWSceneBuffer.dep_004D27B4(Value: TContextOptions); begin end;
procedure TOSWSceneBuffer.dep_004D289C(Value: Integer); begin end;
procedure TOSWSceneBuffer.dep_004D27E0(Value: Boolean); begin end;
procedure TOSWSceneBuffer.dep_004D27F0(Value: Boolean); begin end;
procedure TOSWSceneBuffer.dep_004D286C(Value: Boolean); begin end;
procedure TOSWSceneBuffer.dep_004D2800(Value: Boolean); begin end;
procedure TOSWSceneBuffer.dep_004D2810(Value: TOSWAntiAliasing); begin end;
procedure TOSWSceneBuffer.dep_004D2824(Value: TOSWAntiAliasing); begin end;
procedure TOSWSceneBuffer.dep_004D2834(Value: TOSWDepthPrecision); begin end;
procedure TOSWSceneBuffer.dep_004D2848(Value: TOSWColorDepth); begin end;
procedure TOSWSceneBuffer.dep_004D285C(Value: TOSWShadeModel); begin end;
procedure TOSWSceneBuffer.dep_004D28B0(Value: Boolean); begin end;
procedure TOSWSceneBuffer.dep_004D28C4(Value: Boolean); begin end;
procedure TOSWSceneBuffer.dep_004D28D8(Value: Boolean); begin end;
procedure TOSWSceneBuffer.dep_004D28EC(Value: TOSWRenderTextureFormat); begin end;
procedure TOSWSceneBuffer.dep_004D2900(Value: TOSWRenderTextureTarget); begin end;

procedure TOSWCamera.dep_004CE890(Value: Single); begin end;
procedure TOSWCamera.dep_004CE8BC(Value: Single); begin end;
procedure TOSWCamera.dep_004CE9F4(Value: Single); begin end;
function TOSWCamera.dep_004CEA6C: Boolean; begin Result := True; end;
procedure TOSWCamera.dep_004CEA30(Value: Single); begin end;
procedure TOSWCamera.dep_004CEA9C(Value: Single); begin end;
function TOSWCamera.dep_004CEAD8: Boolean; begin Result := True; end;
procedure TOSWCamera.dep_004CE668(Value: TOSWBaseSceneObject); begin end;
procedure TOSWCamera.dep_004CE9E4(Value: TOSWCameraStyle); begin end;

procedure TOSWScene.dep_004CFF18(Value: TOSWObjectsSorting); begin end;
procedure TOSWScene.dep_004CFF2C(Value: TOSWVisibilityCulling); begin end;

function TOSWBaseSceneObject.dep_004CB5E4: Single; begin Result := 0; end;
function TOSWBaseSceneObject.dep_004CB5F4: Single; begin Result := 0; end;
function TOSWBaseSceneObject.dep_004CB604: Single; begin Result := 0; end;
procedure TOSWBaseSceneObject.dep_004CB1B4(Value: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB374(Value: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB524(Value: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB6C4(Value: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CB6D0(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC340(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC354(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC37C(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B4(Value: TOSWObjectsSorting); begin end;
procedure TOSWBaseSceneObject.dep_004CC3C0(Value: TOSWVisibilityCulling); begin end;
function TOSWBaseSceneObject.dep_004CC3E4: TOSWBehaviours; begin Result := nil; end;
procedure TOSWBaseSceneObject.dep_004CC3CC(Value: TOSWBehaviours); begin end;
function TOSWBaseSceneObject.dep_004CC430: TOSWObjectEffects; begin Result := nil; end;
procedure TOSWBaseSceneObject.dep_004CC418(Value: TOSWObjectEffects); begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4(Value: Boolean); begin end;
procedure TOSWCustomSceneObject.dep_004CD0F4(Value: TOSWMaterial); begin end;
procedure TOSWProxyObject.dep_004CF338(Value: TOSWBaseSceneObject); begin end;
procedure TOSWProxyObject.dep_004CF36C(Value: TOSWProxyObjectOptions); begin end;

procedure TOSWLightSource.dep_004CF75C(Value: TOSWColor); begin end;
procedure TOSWLightSource.dep_004CF78C(Value: Single); begin end;
procedure TOSWLightSource.dep_004CF76C(Value: TOSWColor); begin end;
procedure TOSWLightSource.dep_004CF7AC(Value: Single); begin end;
procedure TOSWLightSource.dep_004CF7CC(Value: Single); begin end;
procedure TOSWLightSource.dep_004CF74C(Value: TLightStyle); begin end;
procedure TOSWLightSource.dep_004CF69C(Value: Boolean); begin end;
procedure TOSWLightSource.dep_004CF77C(Value: TOSWColor); begin end;
procedure TOSWLightSource.dep_004CF6F4(Value: Single); begin end;
procedure TOSWLightSource.dep_004CF6AC(Value: TOSWCoordinates); begin end;
procedure TOSWLightSource.dep_004CF6D4(Value: Single); begin end;
procedure TOSWFogEnvironment.dep_004D0BB0(Value: TOSWColor); begin end;
procedure TOSWFogEnvironment.dep_004D0BC8(Value: Single); begin end;
procedure TOSWFogEnvironment.dep_004D0BE4(Value: Single); begin end;
procedure TOSWFogEnvironment.dep_004D0C9C(Value: TFogMode); begin end;
procedure TOSWFogEnvironment.dep_004D0CA8(Value: TFogDistance); begin end;

end.

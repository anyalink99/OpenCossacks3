unit OSWScene;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWGeometry, OSWMisc, OSWGraphics, OSWPersistentClasses, OSWVectorLists,
  OSWSerializer, OSWTexture, OSWCollection, OSWCrossPlatform, OSWGeometryBB, OSWSilhouette;

type
  TOSWBaseSceneObject = class;
  TOSWBaseBehaviour = class;
  TOSWBehaviour = class;
  TOSWBehaviours = class;
  TOSWObjectEffect = class;
  TOSWObjectPostEffect = class;
  TOSWObjectPrePostEffect = class;
  TOSWObjectEffects = class;
  TOSWCustomSceneObject = class;
  TOSWSceneRootObject = class;
  TOSWImmaterialSceneObject = class;
  TOSWCameraInvariantObject = class;
  TOSWSceneObject = class;
  TOSWDirectOpenGL = class;
  TOSWRenderPoint = class;
  TOSWProxyObject = class;
  TOSWLightSource = class;
  TOSWCamera = class;
  TOSWScene = class;
  TOSWFogEnvironment = class;
  TOSWSceneBuffer = class;
  TOSWNonVisualViewer = class;
  TOSWMemoryViewer = class;
  EOpenGLError = class;
  TOSWSceneObjectClass = class of TOSWBaseSceneObject;
  TOSWObjectEffectClass = class of TOSWObjectEffect;
  TFogMode = (fmLinear, fmExp, fmExp2);
  TFogDistance = (fdDefault, fdEyeRadial, fdEyePlane);
  TContextOption = (roDoubleBuffer, roStencilBuffer, roRenderToWindow, roTwoSideLighting, roStereo, roDestinationAlpha, roNoColorBuffer, roNoColorBufferClear, roNoSwapBuffers);
  TContextOptions = set of TContextOption;
  TOSWDepthPrecision = (dpDefault, dp16bits, dp24bits, dp32bits);
  TOSWColorDepth = (cdDefault, cd8bits, cd16bits, cd24bits, cdFloat64bits, cdFloat128bits);
  TOSWShadeModel = (smDefault, smSmooth, smFlat);
  TDirectRenderEvent = procedure(sender: TObject; var rci: TRenderContextInfo) of object;
  TOSWProgressEvent = procedure(sender: TObject; const deltatime: Double; const newtime: Double) of object;
  TOSWProxyObjectOption = (pooEffects, pooObjects, pooTransformation);
  TOSWProxyObjectOptions = set of TOSWProxyObjectOption;
  TLightStyle = (lsSpot, lsOmni, lsParallel);
  TOSWCameraStyle = (csPerspective, csOrthogonal, csOrtho2D, csCustom, csInfinitePerspective);
  TOnCustomPerspective = procedure(const viewport: TRectangle; width: Integer; height: Integer; dpi: Integer; var viewPortRadius: Single) of object;
  TNormalDirection = (ndInside, ndOutside);
  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation);
  TOSWObjectStyle = (osDirectDraw, osDoesTemperWithColorsOrFaceWinding, osIgnoreDepthBuffer, osNoVisibilityCulling, osIdentityMatrix, osNoChildrenRecTransformationChanged);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure, ocCollision);
  TObjectChanges = set of TObjectChange;

  { InstanceSize 160 }
  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public
    FPad30: array[0..7] of Byte; // +30
    FLocalMatrix: PMatrix; // +38
    FObjectStyle: TOSWObjectStyles; // +3C
    FListHandle: TOSWListHandle; // +40
    FPosition: TOSWCoordinates; // +44
    FDirection: TOSWCoordinates; // +48
    FUp: TOSWCoordinates; // +4C
    FScale: TOSWCoordinates; // +50
    FChanges: TObjectChanges; // +54
    FParent: TOSWBaseSceneObject; // +58
    FScene: TOSWScene; // +5C
    FChildren: TPersistentObjectList; // +60
    FVisible: Boolean; // +64
    FUpdateCount: Integer; // +68
    FShowAxes: Boolean; // +6C
    FRotation: TOSWCoordinates; // +70
    FIsCalculating: Boolean; // +74
    FObjectsSorting: TOSWObjectsSorting; // +75
    FVisibilityCulling: TOSWVisibilityCulling; // +76
    FOnProgress: TOSWProgressEvent; // +78
    FOnAddedToParent: TNotifyEvent; // +80
    FOnPicked: TNotifyEvent; // +88
    FGLBehaviours: TOSWBehaviours; // +90
    FGLObjectEffects: TOSWObjectEffects; // +94
    FTagObject: TObject; // +98
    FTagFloat: Single; // +9C
    function Get(Index: Integer): TOSWBaseSceneObject; // @004DB17C
    function GetCount: Integer; // @004DB19C
    procedure RecAbsoluteMatrixChanged; // @004DB1AC
    function GetUseIdentityMatrix: Boolean; // @004DB1F4
    procedure SetUseIdentityMatrix(Value: Boolean); // @004DB1FC
    function GetUseNoChildrenRecTransformationChanged: Boolean; // @004DB23C
    procedure SetUseNoChildrenRecTransformationChanged(Value: Boolean); // @004DB244
    procedure RebuildMatrix; // @004DB330
    function BuildMatrix(IgnoreScale, IgnoreRotation, IgnoreTranslation: Boolean): TMatrix; // @004DB3AC
    function BuildAbsoluteMatrix(IgnoreScale, IgnoreRotation, IgnoreTranslation: Boolean): TMatrix; // @004DB498
    procedure ForceLocalMatrix(const AMatrix: TMatrix); // @004DB51C
    function AbsoluteMatrix: TMatrix; // @004DB540
    function AbsoluteMatrixAsAddress: PMatrix; // @004DB560
    function UnscaleAbsoluteMatrix: TMatrix; // @004DB5EC
    function GetAbsoluteScale: TVector; // @004DB624
    function InvAbsoluteMatrix: TMatrix; // @004DB668
    function InvAbsoluteMatrixAsAddress: PMatrix; // @004DB688
    function GetAbsoluteDirection: TVector; // @004DB76C
    procedure SetAbsoluteDirection(const Value: TVector); // @004DB788
    function GetAbsoluteUp: TVector; // @004DB7C4
    procedure SetAbsoluteUp(const Value: TVector); // @004DB7E0
    function AbsoluteRight: TVector; // @004DB81C
    function GetAbsolutePosition: TVector; // @004DB834
    procedure SetAbsolutePosition(const Value: TVector); // @004DB850
    function AbsolutePositionAsAddress: PVector; // @004DB88C
    function AbsolutexVector: TVector; // @004DB89C
    function AbsoluteZVector: TVector; // @004DB8C0
    function AbsoluteToLocal(const V: TVector): TVector; overload; // @004DB8E4
    function AbsoluteToLocal(const V: TAffineVector): TAffineVector; overload; // @004DB904
    function LocalToAbsolute(const V: TVector): TVector; overload; // @004DB924
    function LocalToAbsolute(const V: TAffineVector): TAffineVector; overload; // @004DB944
    function Right: TVector; // @004DB964
    function LeftVector: TVector; // @004DB980
    procedure SetVisible(Value: Boolean); virtual; // @004DDB20
    function GetHierarchicalVisibility: Boolean; virtual; // @004DDB2C
    procedure DestroyHandle; virtual; // @004DADB4
    function ToString: string; virtual; // @004DBF18
    function Blended: Boolean; virtual; // @004DADF8
    function GetHandle(const AValue: TRenderContextInfo): Cardinal; virtual; // @004DAD34
    function BarycenterAbsolutePosition: TVector; virtual; // @004DB99C
    function AxisAlignedDimensionsUnscaled: TVector; virtual; // @004DBA9C
    function AxisAlignedBoundingBox: TAABB; virtual; // @004DBAB8
    function AxisAlignedBoundingBoxUnscaled: TAABB; virtual; // @004DBB4C
    function PointInObject(const Point: TVector): Boolean; virtual; // @004DBC90
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; virtual; // @004DBD00
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; virtual; // @004DBD8C
    function AddNewChild(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; virtual; // @004DB2F0
    function AddNewChildFirst(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; virtual; // @004DB310
    procedure AddChild(AChild: TOSWBaseSceneObject); virtual; // @004DB298
    procedure DeleteChildren; virtual; // @004DAE70
    procedure Insert(AIndex: Integer; AChild: TOSWBaseSceneObject); virtual; // @004DD31C
    procedure Remove(P0: TOSWBaseSceneObject; P1: Boolean); virtual; // @004DD39C
    procedure MoveTo(NewParent: TOSWBaseSceneObject); virtual; // @004DCEEC
    procedure BeginUpdate; virtual; // @004DADFC
    procedure EndUpdate; virtual; // @004DAE00
    procedure BuildList(var rci: TRenderContextInfo); virtual; // @004DAE18
    procedure RenderDeferred(var rci: TRenderContextInfo); virtual; // @004DD4AC
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); virtual; // @004DD6D4
    procedure RenderChildren(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo); virtual; // @004DD730
    procedure StructureChanged; virtual; // @004DCE3C
    procedure CoordinateChanged(Sender: TOSWCoordinates); virtual; // @004DD0C4
    procedure TransformationChanged; virtual; // @004DCEBC
    function IsSceneRootObject: Boolean; virtual; // @004DDC90
    procedure DefineProperties(Filer: TFiler); override; // @004DAEEC
    procedure Assign(Source: TPersistent); override; // @004DBF24
    procedure SetName(const NewName: TComponentName); override; // @004DCCC8
    constructor Create(AOwner: TComponent); override; // @004DAB00
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @004DD280
    procedure NotifyChange(Sender: TObject); override; // @004DD9C4
    destructor Destroy; override; // @004DAC18
    procedure SetParentComponent(Value: TComponent); override; // @004DCD90
    function GetParentComponent: TComponent; override; // @004DC0AC
    function HasParent: Boolean; override; // @004DC0B0
    procedure DestroyAbsoluteMatrix; // @004DAAE0
    function ListHandleAllocated: Boolean; // @004DAD98
    procedure DestroyHandles; // @004DADC4
    procedure DeleteChildCameras; // @004DAE1C
    procedure WriteBehaviours(Stream: TStream); // @004DAF88
    procedure ReadBehaviours(Stream: TStream); // @004DAFE4
    procedure WriteEffects(Stream: TStream); // @004DB040
    procedure ReadEffects(Stream: TStream); // @004DB09C
    procedure DrawAxes(var rci: TRenderContextInfo; Pattern: Word); // @004DB0F8
    function SqrDistanceTo(AnObject: TOSWBaseSceneObject): Single; overload; // @004DB9B8
    function SqrDistanceTo(const Pt: TVector): Single; overload; // @004DB9EC
    function DistanceTo(AnObject: TOSWBaseSceneObject): Single; // @004DBA10
    function BarycenterSqrDistanceTo(const Pt: TVector): Single; // @004DBA44
    function AxisAlignedDimensions: TVector; // @004DBA70
    function BoundingBoxUnscaled: THmgBoundingBox; // @004DBBC4
    function BoundingSphereRadius: Single; // @004DBBE8
    function BoundingSphereRadiusChilds: Single; // @004DBC10
    function BoundingSphereRadiusUnscaled: Single; // @004DBC68
    function IsUpdating: Boolean; // @004DC0A4
    procedure Lift(ADistance: Single); // @004DC0B8
    procedure Move(ADistance: Single); // @004DC0E0
    procedure Slide(ADistance: Single); // @004DC108
    procedure ResetRotations; // @004DC13C
    procedure ResetAndPitchTurnRoll(const DegX, DegY, DegZ: Single); // @004DC1C0
    procedure RotateAbsolute(const RX, RY, RZ: Single); // @004DC360
    procedure Pitch(Angle: Single); // @004DC4D4
    function GetAbsoluteAnglex: Single; // @004DC5C0
    procedure SetPitchAngle(Value: Single); // @004DC65C
    procedure Roll(Angle: Single); // @004DC724
    function GetAbsoluteAnglez: Single; // @004DC81C
    procedure SetRollAngle(Value: Single); // @004DC8B8
    procedure Turn(Angle: Single); // @004DC978
    function GetAbsoluteAngley: Single; // @004DCA68
    procedure SetTurnAngle(Value: Single); // @004DCB04
    function GetPitchAngle: Single; // @004DCBC4
    function GetTurnAngle: Single; // @004DCBD4
    function GetRollAngle: Single; // @004DCBE4
    procedure PointTo(const AbsolutePosition, UpVector: TVector); // @004DCBF4
    procedure SetShowAxes(Value: Boolean); // @004DCCA4
    procedure SetParent(const Val: TOSWBaseSceneObject); // @004DCD00
    function GetIndex: Integer; // @004DCD10
    procedure SetIndex(AValue: Integer); // @004DCD28
    procedure ClearStructureChanged; // @004DCE64
    procedure RecTransformationChanged; // @004DCE70
    procedure MoveObjectAround(ABaseSceneObject: TOSWBaseSceneObject; Value, Value2: Single); // @004DCF28
    procedure DoProgressBehavioursEffects(const ProgressTime: TProgressTimes); // @004DD2F0
    function FindChild(const AName: string; OwnChildrenOnly: Boolean): TOSWBaseSceneObject; // @004DD40C
    procedure Render(var rci: TRenderContextInfo); // @004DD4B4
    function GetMatrix: TMatrix; // @004DD9E4
    function MatrixAsAddress: PMatrix; // @004DDA04
    procedure SetMatrix(const AValue: TMatrix); // @004DDA14
    procedure SetPosition(Value: TOSWCoordinates); // @004DDABC
    procedure SetDirection(Value: TOSWCoordinates); // @004DDAD0
    procedure Setup(Value: TOSWCoordinates); // @004DDAF8
    procedure SetObjectsSorting(Value: TOSWObjectsSorting); // @004DDB30
    procedure SetVisibilityCulling(Value: TOSWVisibilityCulling); // @004DDB3C
    procedure SetBehaviours(Value: TOSWBehaviours); // @004DDB48
    function GetBehaviours: TOSWBehaviours; // @004DDB60
    function GetBehavioursStored: Boolean; // @004DDB88
    procedure SetEffects(Value: TOSWObjectEffects); // @004DDB94
    function GetEffects: TOSWObjectEffects; // @004DDBAC
    function GetEffectsStored: Boolean; // @004DDBD4
    procedure SetScene(const Value: TOSWScene); // @004DDBEC
    procedure Translate(TX, TY, TZ: Single); // @004DDC34
    procedure IncludeObjectStyle(AStyle: TOSWObjectStyle); // @004DDC60
    procedure ExcludeObjectStyle(AStyle: TOSWObjectStyle); // @004DDC78
    property HierarchicalVisibility: Boolean read GetHierarchicalVisibility; // ?
    property Handle[const AValue: TRenderContextInfo]: Cardinal read GetHandle; // ?
    property Count: Integer read GetCount; // ?
    property UseIdentityMatrix: Boolean read GetUseIdentityMatrix write SetUseIdentityMatrix;
    property UseNoChildrenRecTransformationChanged: Boolean read GetUseNoChildrenRecTransformationChanged write SetUseNoChildrenRecTransformationChanged;
    property AbsoluteScale: TVector read GetAbsoluteScale; // ?
    property AbsoluteDirection: TVector read GetAbsoluteDirection write SetAbsoluteDirection;
    property AbsoluteUp: TVector read GetAbsoluteUp write SetAbsoluteUp;
    property AbsolutePosition: TVector read GetAbsolutePosition write SetAbsolutePosition;
    property AbsoluteAnglex: Single read GetAbsoluteAnglex; // ?
    property AbsoluteAnglez: Single read GetAbsoluteAnglez; // ?
    property AbsoluteAngley: Single read GetAbsoluteAngley; // ?
    property PitchAngle: Single read GetPitchAngle write SetPitchAngle;
    property TurnAngle: Single read GetTurnAngle write SetTurnAngle;
    property RollAngle: Single read GetRollAngle write SetRollAngle;
    property Index: Integer read GetIndex write SetIndex;
    property Matrix: TMatrix read GetMatrix write SetMatrix;
    property Behaviours: TOSWBehaviours read GetBehaviours write SetBehaviours;
    property BehavioursStored: Boolean read GetBehavioursStored; // ?
    property Effects: TOSWObjectEffects read GetEffects write SetEffects;
    property EffectsStored: Boolean read GetEffectsStored; // ?
    property Changes: TObjectChanges read FChanges write FChanges;
    property Children: TPersistentObjectList read FChildren write FChildren; // ?
    property Direction: TOSWCoordinates read FDirection write SetDirection;
    property GLBehaviours: TOSWBehaviours read FGLBehaviours write FGLBehaviours; // ?
    property GLObjectEffects: TOSWObjectEffects read FGLObjectEffects write FGLObjectEffects; // ?
    property IsCalculating: Boolean read FIsCalculating write FIsCalculating; // ?
    property ListHandle: TOSWListHandle read FListHandle write FListHandle; // ?
    property LocalMatrix: PMatrix read FLocalMatrix write FLocalMatrix;
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write SetObjectsSorting;
    property ObjectStyle: TOSWObjectStyles read FObjectStyle write FObjectStyle;
    property OnAddedToParent: TNotifyEvent read FOnAddedToParent write FOnAddedToParent;
    property OnPicked: TNotifyEvent read FOnPicked write FOnPicked;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property Parent: TOSWBaseSceneObject read FParent write SetParent;
    property Position: TOSWCoordinates read FPosition write SetPosition;
    property Rotation: TOSWCoordinates read FRotation write FRotation;
    property Scale: TOSWCoordinates read FScale write FScale; // ?
    property Scene: TOSWScene read FScene write SetScene;
    property ShowAxes: Boolean read FShowAxes write SetShowAxes;
    property TagFloat: Single read FTagFloat write FTagFloat;
    property TagObject: TObject read FTagObject write FTagObject;
    property Up: TOSWCoordinates read FUp write Setup;
    property UpdateCount: Integer read FUpdateCount write FUpdateCount; // ?
    property VisibilityCulling: TOSWVisibilityCulling read FVisibilityCulling write SetVisibilityCulling;
    property Visible: Boolean read FVisible write SetVisible;
  end;

  { InstanceSize 12 }
  TOSWBaseBehaviour = class(TOSWCollectionItem)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual; // @004DDD74
    procedure SetBoolProperty(const AName: string; Value: Boolean); virtual; // @004DDF00
    procedure SetIntProperty(const AName: string; Value: Integer); virtual; // @004DDF0C
    procedure SetFloatProperty(const AName: string; AValue: Single); virtual; // @004DDF04
    procedure SetStringProperty(const AName, AValue: string); virtual; // @004DDF10
    procedure SetVectorProperty(const AName: string; Value, Value2, Value3, Value4: Single); virtual; // @004DDF38
    procedure SetAffineVectorProperty(const AName: string; Value, Value2, Value3: Single); virtual; // @004DDF40
    function GetBoolProperty(const AName: string): Boolean; virtual; // @004DDEA4
    function GetIntProperty(const AName: string): Integer; virtual; // @004DDEB4
    function GetFloatProperty(const AName: string): Single; virtual; // @004DDEA8
    function GetStringProperty(const AName: string): string; virtual; // @004DDEB8
    procedure GetVectorProperty(const AName: string; var Value, Value2, Value3, Value4: Single); virtual; // @004DDEC4
    procedure GetAffineVectorProperty(const AName: string; var Value, Value2, Value3: Single); virtual; // @004DDEE4
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; virtual; // @004DDD78
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; virtual; // @004DDDEC
    procedure Reset; virtual; // @004DDE9C
    procedure BeforeDestroy; virtual; // @004DDEA0
    procedure SetName(const Value: string); override; // @004DDCF4
    procedure WriteToFiler(P0: TWriter); override; // @004DDD18
    procedure ReadFromFiler(P0: TReader); override; // @004DDD30
    constructor Create(ACollection: TOSWCollection); override; // @004DDC94
    destructor Destroy; override; // @004DDCCC
    function OwnerBaseSceneObject: TOSWBaseSceneObject; // @004DDD44
    function OwnerHierarchicalVisibility: Boolean; // @004DDD54
    property BoolProperty[const AName: string]: Boolean read GetBoolProperty write SetBoolProperty;
    property IntProperty[const AName: string]: Integer read GetIntProperty write SetIntProperty;
    property FloatProperty[const AName: string]: Single read GetFloatProperty write SetFloatProperty;
    property StringProperty[const AName: string]: string read GetStringProperty write SetStringProperty;
  end;

  { InstanceSize 12 }
  TOSWBehaviour = class(TOSWBaseBehaviour)
  public
  end;

  { InstanceSize 16 }
  TOSWBehaviours = class(TOSWCollection)
  public
    constructor Create(AOwner: TPersistent); override; // @004DDF48
    procedure VirtualSlot5; override; // @004DE030 ?
    function CanAdd(AClass: TOSWCollectionItemClass): Boolean; override; // @004DE04C
    function GetNamePath: string; override; // @004DDF80
    function GetBehaviour(Index: Integer): TOSWBehaviour; // @004DE038
    procedure DoProgress(const ProgressTimes: TProgressTimes); // @004DE07C
    property Behaviour[Index: Integer]: TOSWBehaviour read GetBehaviour; // ?
  end;

  { InstanceSize 16 }
  TOSWObjectEffect = class(TOSWBaseBehaviour)
  public
    FDeferred: Boolean; // +C
    function IsPreEffect: Boolean; virtual; // @004DE2B8
    function IsPostEffect: Boolean; virtual; // @004DE2BC
    function IsAfterEffect: Boolean; virtual; // @004DE2C0
    function IsDrawArrays: Boolean; virtual; // @004DE2C4
    procedure Render(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); virtual; // @004DE2C8
    procedure PreRender(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); virtual; // @004DE2CC
    procedure PostRender(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); virtual; // @004DE2D0
    procedure PreRenderDrawArrays(var rci: TRenderContextInfo); virtual; // @004DE2D4
    procedure PostRenderDrawArrays(var rci: TRenderContextInfo); virtual; // @004DE2D8
    procedure DoApplyDrawArrays(var rci: TRenderContextInfo); virtual; // @004DE2DC
    procedure DoUnApplyDrawArrays(var rci: TRenderContextInfo); virtual; // @004DE2E0
    procedure Assign(Source: TPersistent); override; // @004DE18C
    procedure WriteToFiler(P0: TWriter); override; // @004DE0CC
    procedure ReadFromFiler(P0: TReader); override; // @004DE0F4
    constructor Create(ACollection: TOSWCollection); override; // @004DE120
    procedure SetBoolProperty(const AName: string; Value: Boolean); override; // @004DE1BC
    function GetBoolProperty(const AName: string): Boolean; override; // @004DE1F8
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override; // @004DE230
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override; // @004DE278
    destructor Destroy; override; // @004DE15C
    procedure SetDeferred(const Val: Boolean); // @004DE0A8
    function GetOwnerAlphaBlend: Single; // @004DE2E4
    procedure SetOwnerAlphaBlend(Value: Single); // @004DE300
    property OwnerAlphaBlend: Single read GetOwnerAlphaBlend write SetOwnerAlphaBlend;
    property Deferred: Boolean read FDeferred write SetDeferred;
  end;

  { InstanceSize 16 }
  TOSWObjectPostEffect = class(TOSWObjectEffect)
  public
    function IsPostEffect: Boolean; override; // @004DE314
  end;

  { InstanceSize 16 }
  TOSWObjectPrePostEffect = class(TOSWObjectEffect)
  public
    function IsPreEffect: Boolean; override; // @004DE318
    function IsPostEffect: Boolean; override; // @004DE31C
  end;

  { InstanceSize 24 }
  TOSWObjectEffects = class(TOSWCollection)
  public
    FDeferredCount: Integer; // +10
    FAlpha: Single; // +14
    procedure BeforeDestroyItem(ACollectionItem: TOSWCollectionItem); override; // @004DE430
    constructor Create(AOwner: TPersistent); override; // @004DE320
    procedure VirtualSlot5; override; // @004DE414 ?
    function CanAdd(AClass: TOSWCollectionItemClass): Boolean; override; // @004DE44C
    function GetNamePath: string; override; // @004DE364
    function GetEffect(Index: Integer): TOSWObjectEffect; // @004DE41C
    procedure DoProgress(const ProgressTime: TProgressTimes); // @004DE47C
    procedure RenderPreEffectsImmediate(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); // @004DE4A8
    procedure RenderPostEffectsImmediate(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); // @004DE4FC
    function RequestPreEffects(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo): Boolean; // @004DE57C
    function RenderPreEffects(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo): Boolean; // @004DE5CC
    procedure RenderPostEffects(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); // @004DE66C
    procedure RenderPreEffectsDrawArrays(var rci: TRenderContextInfo); // @004DE6EC
    procedure RenderPostEffectsDrawArrays(var rci: TRenderContextInfo); // @004DE738
    property Effect[Index: Integer]: TOSWObjectEffect read GetEffect; // ?
    property Alpha: Single read FAlpha write FAlpha;
    property DeferredCount: Integer read FDeferredCount write FDeferredCount;
  end;

  { InstanceSize 168 }
  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  public
    FMaterial: TOSWMaterial; // +A0
    FHint: string; // +A4
    procedure Assign(Source: TPersistent); override; // @004DE800
    constructor Create(AOwner: TComponent); override; // @004DE784
    procedure DestroyHandle; override; // @004DE880
    function Blended: Boolean; override; // @004DE84C
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @004DE898
    destructor Destroy; override; // @004DE7D0
    procedure SetMaterial(Value: TOSWMaterial); // @004DE870
    property Hint: string read FHint write FHint;
    property Material: TOSWMaterial read FMaterial write SetMaterial;
  end;

  { InstanceSize 160 }
  TOSWSceneRootObject = class(TOSWBaseSceneObject)
  public
    constructor Create(AOwner: TComponent); override; // @004DE954
    function IsSceneRootObject: Boolean; override; // @004DE9A4
  end;

  { InstanceSize 168 }
  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  public
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @004E0378
    procedure SetPitchAngle(Value: Single); // @004DC65C
    procedure SetRollAngle(Value: Single); // @004DC8B8
    procedure SetTurnAngle(Value: Single); // @004DCB04
    function GetPitchAngle: Single; // @004DCBC4
    function GetTurnAngle: Single; // @004DCBD4
    function GetRollAngle: Single; // @004DCBE4
    procedure SetShowAxes(Value: Boolean); // @004DCCA4
    procedure SetScale(Value: TOSWCoordinates); // @004DCCB0
    procedure SetPosition(Value: TOSWCoordinates); // @004DDABC
    procedure SetDirection(Value: TOSWCoordinates); // @004DDAD0
    procedure SetUp(Value: TOSWCoordinates); // @004DDAF8
    procedure SetObjectsSorting(Value: TOSWObjectsSorting); // @004DDB30
    procedure SetVisibilityCulling(Value: TOSWVisibilityCulling); // @004DDB3C
    procedure SetBehaviours(Value: TOSWBehaviours); // @004DDB48
    function GetBehaviours: TOSWBehaviours; // @004DDB60
    procedure SetEffects(Value: TOSWObjectEffects); // @004DDB94
    function GetEffects: TOSWObjectEffects; // @004DDBAC
  end;

  { InstanceSize 172 }
  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  public
    FCamInvarianceMode: TOSWCameraInvarianceMode; // +A8
    procedure Assign(Source: TPersistent); override; // @004E0410
    constructor Create(AOwner: TComponent); override; // @004E03D4
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @004E0440
    procedure SetCamInvarianceMode(ACameraInvarianceMode: TOSWCameraInvarianceMode); // @004E0584
    property CamInvarianceMode: TOSWCameraInvarianceMode read FCamInvarianceMode write SetCamInvarianceMode;
  end;

  { InstanceSize 168 }
  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  public
    procedure SetMaterial(Value: TOSWMaterial); // @004DE870
  end;

  { InstanceSize 188 }
  TOSWDirectOpenGL = class(TOSWImmaterialSceneObject)
  public
    FUseBuildList: Boolean; // +A8
    FOnRender: TDirectRenderEvent; // +B0
    FBlend: Boolean; // +B8
    procedure Assign(Source: TPersistent); override; // @004E05E0
    constructor Create(AOwner: TComponent); override; // @004E0594
    function Blended: Boolean; override; // @004E06A4
    procedure BuildList(var rci: TRenderContextInfo); override; // @004E0644
    procedure SetUseBuildList(Value: Boolean); // @004E066C
    procedure SetBlend(Value: Boolean); // @004E06AC
    property UseBuildList: Boolean read FUseBuildList write SetUseBuildList;
    property OnRender: TDirectRenderEvent read FOnRender write FOnRender;
    property Blend: Boolean read FBlend write SetBlend;
  end;

  { InstanceSize 176 }
  TOSWRenderPoint = class(TOSWImmaterialSceneObject)
  public
    FCallBacks: array of TDirectRenderEvent; // +A8
    FFreeCallBacks: array of TNotifyEvent; // +AC
    constructor Create(AOwner: TComponent); override; // @004E06C4
    procedure BuildList(var rci: TRenderContextInfo); override; // @004E0738
    destructor Destroy; override; // @004E070C
    procedure RegisterCallBack(RenderEvent: TDirectRenderEvent; RenderPointFreed: TNotifyEvent); // @004E0774
    procedure UnRegisterCallBack(RenderEvent: TDirectRenderEvent); // @004E07F0
    procedure Clear; // @004E08EC
  end;

  { InstanceSize 172 }
  TOSWProxyObject = class(TOSWBaseSceneObject)
  public
    FRendering: Boolean; // +A0
    FMasterObject: TOSWBaseSceneObject; // +A4
    FProxyOptions: TOSWProxyObjectOptions; // +A8
    procedure Assign(Source: TPersistent); override; // @004E09CC
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @004E0B48
    constructor Create(AOwner: TComponent); override; // @004E0948
    function AxisAlignedDimensionsUnscaled: TVector; override; // @004E0B1C
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; override; // @004E0BD4
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; // @004E0D10
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @004E09FC
    destructor Destroy; override; // @004E099C
    procedure SetPitchAngle(Value: Single); // @004DC65C
    procedure SetRollAngle(Value: Single); // @004DC8B8
    procedure SetTurnAngle(Value: Single); // @004DCB04
    function GetPitchAngle: Single; // @004DCBC4
    function GetTurnAngle: Single; // @004DCBD4
    function GetRollAngle: Single; // @004DCBE4
    procedure SetShowAxes(Value: Boolean); // @004DCCA4
    procedure SetScale(Value: TOSWCoordinates); // @004DCCB0
    procedure SetPosition(Value: TOSWCoordinates); // @004DDABC
    procedure SetDirection(Value: TOSWCoordinates); // @004DDAD0
    procedure SetUp(Value: TOSWCoordinates); // @004DDAF8
    procedure SetObjectsSorting(Value: TOSWObjectsSorting); // @004DDB30
    procedure SetBehaviours(Value: TOSWBehaviours); // @004DDB48
    function GetBehaviours: TOSWBehaviours; // @004DDB60
    procedure SetMasterObject(Value: TOSWBaseSceneObject); // @004E0B78
    procedure SetProxyOptions(Value: TOSWProxyObjectOptions); // @004E0BAC
    property MasterObject: TOSWBaseSceneObject read FMasterObject write SetMasterObject;
    property ProxyOptions: TOSWProxyObjectOptions read FProxyOptions write SetProxyOptions;
    property Rendering: Boolean read FRendering write FRendering; // ?
  end;

  { InstanceSize 208 }
  TOSWLightSource = class(TOSWBaseSceneObject)
  public
    FLightID: Cardinal; // +A0
    FSpotDirection: TOSWCoordinates; // +A4
    FSpotExponent: Single; // +A8
    FSpotCutOff: Single; // +AC
    FConstAttenuation: Single; // +B0
    FLinearAttenuation: Single; // +B4
    FQuadraticAttenuation: Single; // +B8
    FShining: Boolean; // +BC
    FAmbient: TOSWColor; // +C0
    FDiffuse: TOSWColor; // +C4
    FSpecular: TOSWColor; // +C8
    FLightStyle: TLightStyle; // +CC
    constructor Create(AOwner: TComponent); override; // @004E0D28
    function GetHandle(const AValue: TRenderContextInfo): Cardinal; override; // @004E0ED8
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; override; // @004E0EA4
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; // @004E0ED4
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @004E0E70
    procedure CoordinateChanged(Sender: TOSWCoordinates); override; // @004E0EB0
    destructor Destroy; override; // @004E0E1C
    procedure SetPosition(Value: TOSWCoordinates); // @004DDABC
    procedure SetShining(Value: Boolean); // @004E0EDC
    procedure SetSpotDirection(Value: TOSWCoordinates); // @004E0EEC
    procedure SetSpotExponent(Value: Single); // @004E0F14
    procedure SetSpotCutOff(Value: Single); // @004E0F34
    procedure SetLightStyle(Value: TLightStyle); // @004E0F8C
    procedure SetAmbient(Value: TOSWColor); // @004E0F9C
    procedure SetDiffuse(Value: TOSWColor); // @004E0FAC
    procedure SetSpecular(Value: TOSWColor); // @004E0FBC
    procedure SetConstAttenuation(Value: Single); // @004E0FCC
    procedure SetLinearAttenuation(Value: Single); // @004E0FEC
    procedure SetQuadraticAttenuation(Value: Single); // @004E100C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @004E102C
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @004E13CC
    property Ambient: TOSWColor read FAmbient write SetAmbient;
    property ConstAttenuation: Single read FConstAttenuation write SetConstAttenuation;
    property Diffuse: TOSWColor read FDiffuse write SetDiffuse;
    property LinearAttenuation: Single read FLinearAttenuation write SetLinearAttenuation;
    property QuadraticAttenuation: Single read FQuadraticAttenuation write SetQuadraticAttenuation;
    property LightStyle: TLightStyle read FLightStyle write SetLightStyle;
    property Shining: Boolean read FShining write SetShining;
    property Specular: TOSWColor read FSpecular write SetSpecular;
    property SpotCutOff: Single read FSpotCutOff write SetSpotCutOff;
    property SpotDirection: TOSWCoordinates read FSpotDirection write SetSpotDirection;
    property SpotExponent: Single read FSpotExponent write SetSpotExponent;
    property LightID: Cardinal read FLightID write FLightID;
  end;

  { InstanceSize 232 }
  TOSWCamera = class(TOSWBaseSceneObject)
  public
    FFocalLength: Single; // +A0
    FDepthOfView: Single; // +A4
    FNearPlane: Single; // +A8
    FNearPlaneBias: Single; // +AC
    FViewPortRadius: Single; // +B0
    FTargetObject: TOSWBaseSceneObject; // +B4
    LastDirection: TVector; // +B8
    FCameraStyle: TOSWCameraStyle; // +C8
    FSceneScaleX: Single; // +CC
    FSceneScaleY: Single; // +D0
    FOnCustomApply: TNotifyEvent; // +D8
    FOnCustomPerspective: TOnCustomPerspective; // +E0
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @004DFE60
    constructor Create(AOwner: TComponent); override; // @004DE9A8
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; override; // @004E036C
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @004E0334
    destructor Destroy; override; // @004DEA40
    procedure SetPosition(Value: TOSWCoordinates); // @004DDABC
    procedure SetDirection(Value: TOSWCoordinates); // @004DDAD0
    procedure SetUp(Value: TOSWCoordinates); // @004DDAF8
    function AbsoluteVectorToTarget: TVector; // @004DEA70
    function AbsoluteRightVectorToTarget: TVector; // @004DEAB0
    function AbsoluteUpVectorToTarget: TVector; // @004DEB18
    procedure ApplyProjection(const Viewport: TRectangle; Width, Height, DPI: Integer; FarPlane: Single); // @004DEB5C
    procedure Apply; // @004DF404
    procedure ApplyPerspective(const Viewport: TRectangle; Width, Height, DPI: Integer); // @004DF5C4
    procedure DoBaseRender(const AViewport: TRectangle; DPI: Integer; Objects: TPersistentObjectList; var Arci: TRenderContextInfo; UseRci: Boolean; var ModelView: TMatrix; ApplyCamera: Boolean); // @004DFA64
    procedure SetTargetObject(Value: TOSWBaseSceneObject); // @004DFE90
    procedure MoveAroundTarget(Value, Value2: Single); // @004DFECC
    procedure MoveAroundParentTarget(Value, Value2: Single); // @004DFEE4
    procedure AdjustDistanceToTarget(DistanceRatio: Single); // @004E003C
    procedure SetDepthOfView(Value: Single); // @004E00D0
    procedure SetFocalLength(Value: Single); // @004E00FC
    function GetFieldOfView(const AViewportDimension: Single): Single; // @004E0140
    procedure SetFieldOfView(const AFieldOfView, AViewportDimension: Single); // @004E01AC
    function GetZFar: Double; // @004E01F4
    function GetZNear: Double; // @004E0210
    procedure SetCameraStyle(Value: TOSWCameraStyle); // @004E0224
    procedure SetSceneScaleX(Value: Single); // @004E0234
    procedure SetSceneScaleY(Value: Single); // @004E0270
    procedure SetNearPlaneBias(Value: Single); // @004E02DC
    property DepthOfView: Single read FDepthOfView write SetDepthOfView;
    property DirectDepthOfView: Single read FDepthOfView write FDepthOfView;
    property FocalLength: Single read FFocalLength write SetFocalLength;
    property SceneScaleX: Single read FSceneScaleX write SetSceneScaleX;
    property SceneScaleY: Single read FSceneScaleY write SetSceneScaleY;
    property NearPlaneBias: Single read FNearPlaneBias write SetNearPlaneBias;
    property DirectNearPlaneBias: Single read FNearPlaneBias write FNearPlaneBias;
    property TargetObject: TOSWBaseSceneObject read FTargetObject write SetTargetObject;
    property CameraStyle: TOSWCameraStyle read FCameraStyle write SetCameraStyle;
    property OnCustomPerspective: TOnCustomPerspective read FOnCustomPerspective write FOnCustomPerspective;
    property OnCustomApply: TNotifyEvent read FOnCustomApply write FOnCustomApply;
    property FieldOfView[const AViewportDimension: Single]: Single read GetFieldOfView write SetFieldOfView;
    property ZFar: Double read GetZFar; // ?
    property ZNear: Double read GetZNear; // ?
    property NearPlane: Single read FNearPlane write FNearPlane;
    property ViewPortRadius: Single read FViewPortRadius write FViewPortRadius;
  end;

  { InstanceSize 108 }
  TOSWScene = class(TOSWUpdateAbleComponent)
  public
    FUpdateCount: Integer; // +30
    FNotifyLockCount: Integer; // +34
    FObjects: TOSWSceneRootObject; // +38
    FCameras: TOSWSceneRootObject; // +3C
    FBaseContext: TOSWContext; // +40
    FLights: TPersistentObjectList; // +44
    FBuffers: TPersistentObjectList; // +48
    FCurrentGLCamera: TOSWCamera; // +4C
    FCurrentBuffer: TOSWSceneBuffer; // +50
    FObjectsSorting: TOSWObjectsSorting; // +54
    FVisibilityCulling: TOSWVisibilityCulling; // +55
    FOnProgress: TOSWProgressEvent; // +58
    FRenderedObject: TOSWCustomSceneObject; // +60
    FTag: Integer; // +64
    FCadencer: TComponent; // +68
    procedure VirtualSlot14; virtual; // @004E2338 ?
    procedure ReadState(Reader: TReader); override; // @004E1A70
    constructor Create(AOwner: TComponent); override; // @004E16BC
    procedure NotifyChange(Sender: TObject); override; // @004E2378
    destructor Destroy; override; // @004E17BC
    procedure SetChildOrder(Child: TComponent; Order: Integer); override; // @004E19E4
    procedure AddLight(ALight: TOSWLightSource); // @004E1804
    procedure RemoveLight(ALight: TOSWLightSource); // @004E183C
    procedure AddLights(AnObj: TOSWBaseSceneObject); // @004E185C
    procedure RemoveLights(AnObj: TOSWBaseSceneObject); // @004E18AC
    procedure AddBuffer(ABuffer: TOSWSceneBuffer); // @004E18FC
    procedure RemoveBuffer(ABuffer: TOSWSceneBuffer); // @004E1964
    function IsUpdating: Boolean; // @004E1A04
    procedure BeginLock; // @004E1A0C
    procedure EndLock; // @004E1A10
    function IsLocking: Boolean; // @004E1A1C
    procedure BeginUpdate; // @004E1A24
    procedure EndUpdate; // @004E1A28
    procedure UnlockUpdating; // @004E1A3C
    procedure SetObjectsSorting(Value: TOSWObjectsSorting); // @004E1A48
    procedure SetVisibilityCulling(Value: TOSWVisibilityCulling); // @004E1A5C
    procedure Progress(const DeltaTime, NewTime: Double); // @004E2204
    function FirstLight: TOSWLightSource; // @004E23C0
    procedure SetupLights(MaxLights: Integer); // @004E23EC
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write SetObjectsSorting;
    property VisibilityCulling: TOSWVisibilityCulling read FVisibilityCulling write SetVisibilityCulling;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property BaseContext: TOSWContext read FBaseContext write FBaseContext; // ?
    property Buffers: TPersistentObjectList read FBuffers write FBuffers; // ?
    property Cadencer: TComponent read FCadencer write FCadencer;
    property Cameras: TOSWSceneRootObject read FCameras write FCameras;
    property CurrentBuffer: TOSWSceneBuffer read FCurrentBuffer write FCurrentBuffer;
    property CurrentGLCamera: TOSWCamera read FCurrentGLCamera write FCurrentGLCamera;
    property Lights: TPersistentObjectList read FLights write FLights;
    property NotifyLockCount: Integer read FNotifyLockCount write FNotifyLockCount; // ?
    property Objects: TOSWSceneRootObject read FObjects write FObjects;
    property RenderedObject: TOSWCustomSceneObject read FRenderedObject write FRenderedObject;
    property Tag: Integer read FTag write FTag;
    property UpdateCount: Integer read FUpdateCount write FUpdateCount; // ?
    property upLights: Integer write SetupLights; // ?
  end;

  { InstanceSize 44 }
  TOSWFogEnvironment = class(TOSWUpdateAbleObject)
  public
    FSceneBuffer: TOSWSceneBuffer; // +18
    FFogColor: TOSWColor; // +1C
    FFogStart: Single; // +20
    FFogEnd: Single; // +24
    FFogMode: TFogMode; // +28
    FFogDistance: TFogDistance; // +29
    procedure Assign(Source: TPersistent); override; // @004E2730
    constructor Create(AOwner: TPersistent); override; // @004E2634
    destructor Destroy; override; // @004E26B0
    procedure SetFogColor(Value: TOSWColor); // @004E26E0
    procedure SetFogStart(Value: Single); // @004E26F8
    procedure SetFogEnd(Value: Single); // @004E2714
    function IsAtDefaultValues: Boolean; // @004E277C
    procedure SetFogMode(Value: TFogMode); // @004E27CC
    procedure SetFogDistance(Value: TFogDistance); // @004E27D8
    procedure ApplyFog(Activate: Boolean); // @004E27E4
    property FogColor: TOSWColor read FFogColor write SetFogColor;
    property FogStart: Single read FFogStart write SetFogStart;
    property FogEnd: Single read FFogEnd write SetFogEnd;
    property FogMode: TFogMode read FFogMode write SetFogMode;
    property FogDistance: TFogDistance read FFogDistance write SetFogDistance;
    property SceneBuffer: TOSWSceneBuffer read FSceneBuffer write FSceneBuffer; // ?
  end;

  { InstanceSize 428 }
  TOSWSceneBuffer = class(TOSWUpdateAbleObject)
  public
    FGLStates: TObject; // +18
    FRendering: Boolean; // +1C
    FRenderingContext: TOSWContext; // +20
    FAfterRenderEffects: TPersistentObjectList; // +24
    ProjectionMatrix: TMatrix; // +28
    ModelViewMatrix: TMatrix; // +68
    FModelViewMatrixStack: array of TMatrix; // +A8
    FProjectionMatrixStack: array of TMatrix; // +AC
    BaseProjectionMatrix: TMatrix; // +B0
    CameraAbsolutePosition: TVector; // +F0
    FViewPort: TRectangle; // +100
    FFaceCulling: Boolean; // +110
    FFogEnable: Boolean; // +111
    FLighting: Boolean; // +112
    FDepthTest: Boolean; // +113
    FBackgroundColor: TColor; // +114
    FBackgroundAlpha: Single; // +118
    FAmbientColor: TOSWColor; // +11C
    FAntiAliasing: TOSWAntiAliasing; // +120
    FDepthPrecision: TOSWDepthPrecision; // +121
    FColorDepth: TOSWColorDepth; // +122
    FPad123: array[0..1] of Byte; // +123
    FShadeModel: TOSWShadeModel; // +125
    FRenderDPI: Integer; // +128
    FFogEnvironment: TOSWFogEnvironment; // +12C
    FAccumBufferBits: Integer; // +130
    FRenderTexture: Boolean; // +134
    FRenderDepthTexture: Boolean; // +135
    FRenderTextureMipMap: Boolean; // +136
    FRenderTextureFormat: TOSWRenderTextureFormat; // +137
    FRenderTextureTarget: TOSWRenderTextureTarget; // +138
    FCamera: TObject; // +13C
    FFrameCount: Integer; // +140
    FFramesPerSecond: Single; // +144
    FFirstPerfCounter: Int64; // +148
    FLastFrameTime: Single; // +150
    FOnChange: TNotifyEvent; // +158
    FOnStructuralChange: TNotifyEvent; // +160
    FOnPrepareGLContext: TNotifyEvent; // +168
    FBeforeRender: TNotifyEvent; // +170
    FViewerBeforeRender: TNotifyEvent; // +178
    FPostRender: TNotifyEvent; // +180
    FAfterRender: TNotifyEvent; // +188
    FInitiateRendering: TDirectRenderEvent; // +190
    FWrapUpRendering: TDirectRenderEvent; // +198
    FDrawState: TDrawState; // +1A0
    FDeferredObjList: TPersistentObjectList; // +1A4
    FDeferredDistList: TSingleList; // +1A8
    constructor Create(AOwner: TPersistent); override; // @004E2918
    procedure NotifyChange(Sender: TObject); override; // @004E3B34
    destructor Destroy; override; // @004E2A24
    procedure PrepareOSWContext; // @004E2A98
    procedure SetupRCOptions(Context: TOSWContext); // @004E2AB8
    procedure CreateRC(DeviceHandle: Cardinal; MemoryContext: Boolean; BufferCount: Integer); // @004E2BF8
    procedure DestroyRC; // @004E2E08
    function RCInstantiated: Boolean; // @004E2E38
    procedure Resize(NewWidth, NewHeight: Integer); // @004E2E40
    procedure SetupRenderingContext; // @004E2F04
    function CreateSnapShot: TOSWBitmap32; // @004E3024
    function CreateSnapShotBitmap: TBitmap; // @004E30E8
    procedure CopyToTexture(ATexture: TOSWTexture; XSrc, YSrc, AWidth, AHeight, XDest, YDest, Target: Integer; ForceCreateTexture: Boolean); // @004E3138
    procedure SetViewPort(Index, Index2, Index3, Index4: Integer); // @004E3370
    function Width: Integer; // @004E3390
    function Height: Integer; // @004E3398
    procedure ResetPerformanceMonitor; // @004E33A0
    procedure CalcPerformanceMonitor(Frames: Integer); // @004E33C8
    procedure PushModelViewMatrix(const NewMatrix: TMatrix); // @004E3480
    procedure PopModelViewMatrix; // @004E34DC
    procedure PushProjectionMatrix(const NewMatrix: TMatrix); // @004E3528
    procedure PopProjectionMatrix; // @004E3584
    function ScreenToWorld(const APoint: TAffineVector): TAffineVector; overload; // @004E35D0
    function ScreenToWorld(const APoint: TVector): TVector; overload; // @004E3690
    function ScreenToWorld(ScreenX, ScreenY: Integer): TAffineVector; overload; // @004E36C4
    function FastWorldToScreen(const APoint: TAffineVector): TAffineVector; // @004E3718
    function WorldToScreen(const APoint: TAffineVector): TAffineVector; overload; // @004E390C
    function WorldToScreen(const APoint: TVector): TVector; overload; // @004E39CC
    function ScreenToVector(const APoint: TVector): TVector; // @004E3A08
    function ScreenVectorIntersectWithPlane(const AScreenPoint, PlanePoint, PlaneNormal: TVector; var IntersectPoint: TVector): Boolean; // @004E3A48
    function ScreenVectorIntersectWithPlaneXZ(const AScreenPoint: TVector; const PlaneY: Single; var IntersectPoint: TVector): Boolean; // @004E3AA8
    procedure ClearBuffers; // @004E3AEC
    procedure PrepareRenderingMatrices(const AViewPort: TRectangle; Resolution: Integer; PickingRect: POSWRect); // @004E3B3C
    procedure DoBaseRender(const AViewPort: TRectangle; Resolution: Integer; ADrawState: TDrawState; BaseObject: TOSWBaseSceneObject); // @004E3C70
    procedure RenderToFBO(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; BaseObject: TOSWBaseSceneObject); // @004E3D7C
    procedure Render(BaseObject: TOSWBaseSceneObject); // @004E4008
    procedure SetBackgroundColor(Value: TColor); // @004E427C
    procedure SetAmbientColor(Value: TOSWColor); // @004E428C
    procedure SetCamera(ACamera: TOSWCamera); // @004E4298
    procedure SetContextOptions(Value: TContextOptions); // @004E42E4
    procedure SetDepthTest(Value: Boolean); // @004E4310
    procedure SetFaceCulling(Value: Boolean); // @004E4320
    procedure SetLighting(Value: Boolean); // @004E4330
    procedure SetAntiAliasing(Value: TOSWAntiAliasing); // @004E4340
    procedure SetDirectAntiAliasing(Value: TOSWAntiAliasing); // @004E4354
    procedure SetDepthPrecision(Value: TOSWDepthPrecision); // @004E4364
    procedure SetColorDepth(Value: TOSWColorDepth); // @004E4378
    procedure SetShadeModel(Value: TOSWShadeModel); // @004E438C
    procedure SetFogEnable(Value: Boolean); // @004E439C
    procedure SetFogEnvironment(Value: TOSWFogEnvironment); // @004E43AC
    function StoreFog: Boolean; // @004E43B8
    procedure SetAccumBufferBits(Value: Integer); // @004E43CC
    procedure SetRenderTexture(Value: Boolean); // @004E43E0
    procedure SetRenderDepthTexture(Value: Boolean); // @004E43F4
    procedure SetRenderTextureMipMap(Value: Boolean); // @004E4408
    procedure SetRenderTextureFormat(Value: TOSWRenderTextureFormat); // @004E441C
    procedure SetRenderTextureTarget(Value: TOSWRenderTextureTarget); // @004E4430
    procedure DoChange; // @004E4444
    procedure DoStructuralChange; // @004E4468
    procedure AddToDeferredList(const AnObject: TOSWBaseSceneObject; Distance: Single; CheckUnique: Boolean); // @004E4488
    property FogEnvironment: TOSWFogEnvironment read FFogEnvironment write SetFogEnvironment;
    property BackgroundColor: TColor read FBackgroundColor write SetBackgroundColor;
    property AmbientColor: TOSWColor read FAmbientColor write SetAmbientColor;
    property ContextOptions: TContextOptions write SetContextOptions;
    property AccumBufferBits: Integer read FAccumBufferBits write SetAccumBufferBits;
    property DepthTest: Boolean read FDepthTest write SetDepthTest;
    property FaceCulling: Boolean read FFaceCulling write SetFaceCulling;
    property FogEnable: Boolean read FFogEnable write SetFogEnable;
    property Lighting: Boolean read FLighting write SetLighting;
    property AntiAliasing: TOSWAntiAliasing read FAntiAliasing write SetAntiAliasing;
    property DirectAntiAliasing: TOSWAntiAliasing read FAntiAliasing write SetDirectAntiAliasing;
    property DepthPrecision: TOSWDepthPrecision read FDepthPrecision write SetDepthPrecision;
    property ColorDepth: TOSWColorDepth read FColorDepth write SetColorDepth;
    property ShadeModel: TOSWShadeModel read FShadeModel write SetShadeModel;
    property RenderTexture: Boolean read FRenderTexture write SetRenderTexture;
    property RenderDepthTexture: Boolean read FRenderDepthTexture write SetRenderDepthTexture;
    property RenderTextureMipMap: Boolean read FRenderTextureMipMap write SetRenderTextureMipMap;
    property RenderTextureFormat: TOSWRenderTextureFormat read FRenderTextureFormat write SetRenderTextureFormat;
    property RenderTextureTarget: TOSWRenderTextureTarget read FRenderTextureTarget write SetRenderTextureTarget;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnStructuralChange: TNotifyEvent read FOnStructuralChange write FOnStructuralChange;
    property BeforeRender: TNotifyEvent read FBeforeRender write FBeforeRender;
    property InitiateRendering: TDirectRenderEvent read FInitiateRendering write FInitiateRendering;
    property WrapUpRendering: TDirectRenderEvent read FWrapUpRendering write FWrapUpRendering;
    property PostRender: TNotifyEvent read FPostRender write FPostRender;
    property AfterRender: TNotifyEvent read FAfterRender write FAfterRender;
    property DrawState: TDrawState read FDrawState write FDrawState;
    property DeferredObjList: TPersistentObjectList read FDeferredObjList write FDeferredObjList;
    property DeferredDistList: TSingleList read FDeferredDistList write FDeferredDistList;
    property AfterRenderEffects: TPersistentObjectList read FAfterRenderEffects write FAfterRenderEffects;
    property BackgroundAlpha: Single read FBackgroundAlpha write FBackgroundAlpha;
    property Camera: TObject read FCamera write FCamera; // ?
    property FirstPerfCounter: Int64 read FFirstPerfCounter write FFirstPerfCounter; // ?
    property FrameCount: Integer read FFrameCount write FFrameCount;
    property FramesPerSecond: Single read FFramesPerSecond write FFramesPerSecond;
    property GLStates: TObject read FGLStates write FGLStates;
    property LastFrameTime: Single read FLastFrameTime write FLastFrameTime;
    property OnPrepareGLContext: TNotifyEvent read FOnPrepareGLContext write FOnPrepareGLContext;
    property RenderDPI: Integer read FRenderDPI write FRenderDPI;
    property Rendering: Boolean read FRendering write FRendering;
    property RenderingContext: TOSWContext read FRenderingContext write FRenderingContext;
    property ViewerBeforeRender: TNotifyEvent read FViewerBeforeRender write FViewerBeforeRender;
    property ViewPort: TRectangle read FViewPort write FViewPort;
    property upRCOptions: TOSWContext write SetupRCOptions; // ?
  end;

  { InstanceSize 88 }
  TOSWNonVisualViewer = class(TComponent)
  public
    FBuffer: TOSWSceneBuffer; // +30
    FWidth: Integer; // +34
    FHeight: Integer; // +38
    FCubeMapRotIdx: Integer; // +3C
    FCubeMapZNear: Single; // +40
    FCubeMapZFar: Single; // +44
    CubeMapTranslation: TAffineVector; // +48
    FCreateTexture: Boolean; // +54
    procedure PrepareOSWContext; virtual; // @004E46E0
    procedure DoBufferChange(Sender: TObject); virtual; // @004E46E4
    procedure DoBufferStructuralChange(Sender: TObject); virtual; // @004E46E8
    procedure Render(ABaseSceneObject: TOSWBaseSceneObject); virtual; abstract;
    procedure CopyToTexture(ATexture: TOSWTexture); overload; virtual; // @004E45D4
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @004E45A0
    constructor Create(AOwner: TComponent); override; // @004E44DC
    destructor Destroy; override; // @004E4570
    procedure CopyToTexture(ATexture: TOSWTexture; XSrc, YSrc, AWidth, AHeight, XDest, YDest: Integer); overload; // @004E45EC
    procedure SetBeforeRender(Value: TNotifyEvent); // @004E4618
    function GetBeforeRender: TNotifyEvent; // @004E4634
    procedure SetPostRender(Value: TNotifyEvent); // @004E464C
    function GetPostRender: TNotifyEvent; // @004E4668
    procedure SetAfterRender(Value: TNotifyEvent); // @004E4680
    function GetAfterRender: TNotifyEvent; // @004E469C
    procedure SetCamera(Value: TOSWCamera); // @004E46B4
    function GetCamera: TOSWCamera; // @004E46C0
    procedure SetBuffer(Value: TOSWSceneBuffer); // @004E46CC
    procedure SetWidth(Value: Integer); // @004E46F4
    procedure SetHeight(Value: Integer); // @004E4718
    property Camera: TOSWCamera read GetCamera write SetCamera;
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
    property BeforeRender: TNotifyEvent read GetBeforeRender write SetBeforeRender;
    property PostRender: TNotifyEvent read GetPostRender write SetPostRender;
    property AfterRender: TNotifyEvent read GetAfterRender write SetAfterRender;
    property Buffer: TOSWSceneBuffer read FBuffer write SetBuffer;
    property CreateTexture: Boolean read FCreateTexture write FCreateTexture; // ?
    property CubeMapRotIdx: Integer read FCubeMapRotIdx write FCubeMapRotIdx; // ?
    property CubeMapZFar: Single read FCubeMapZFar write FCubeMapZFar; // ?
    property CubeMapZNear: Single read FCubeMapZNear write FCubeMapZNear; // ?
  end;

  { InstanceSize 92 }
  TOSWMemoryViewer = class(TOSWNonVisualViewer)
  public
    FBufferCount: Integer; // +58
    constructor Create(AOwner: TComponent); override; // @004E473C
    procedure Render(ABaseSceneObject: TOSWBaseSceneObject); override; // @004E47C0
    procedure InstantiateRenderingContext; // @004E4790
    procedure RenderToFBO(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; BaseObject: TOSWBaseSceneObject); // @004E47EC
    procedure SetBufferCount(Value: Integer); // @004E4828
    property BufferCount: Integer read FBufferCount write SetBufferCount;
  end;

  { InstanceSize 12 }
  EOpenGLError = class(Exception)
  public
  end;

const
  ctLightStyle: array[TLightStyle] of string = (
    'lsSpot', 'lsOmni', 'lsParallel');
  ctOSWObjectStyle: array[0..5] of string = (
    'osDirectDraw', 'osDoesTemperWithColorsOrFaceWinding', 'osIgnoreDepthBuffer', 'osNoVisibilityCulling',
    'osParentMatrix', 'osIdentityChild');

procedure AxesBuildList(var rci: TRenderContextInfo; Pattern: Word; AxisLen: Single); // @004DA8B4

implementation


procedure AxesBuildList(var rci: TRenderContextInfo; Pattern: Word; AxisLen: Single); {@004DA8B4}
begin
end;

procedure TOSWBaseSceneObject.DestroyAbsoluteMatrix; {@004DAAE0}
begin
end;

constructor TOSWBaseSceneObject.Create(AOwner: TComponent); {@004DAB00}
begin
end;

destructor TOSWBaseSceneObject.Destroy; {@004DAC18}
begin
end;

function TOSWBaseSceneObject.GetHandle(const AValue: TRenderContextInfo): Cardinal; {@004DAD34}
begin
end;

function TOSWBaseSceneObject.ListHandleAllocated: Boolean; {@004DAD98}
begin
end;

procedure TOSWBaseSceneObject.DestroyHandle; {@004DADB4}
begin
end;

procedure TOSWBaseSceneObject.DestroyHandles; {@004DADC4}
begin
end;

function TOSWBaseSceneObject.Blended: Boolean; {@004DADF8}
begin
end;

procedure TOSWBaseSceneObject.BeginUpdate; {@004DADFC}
begin
end;

procedure TOSWBaseSceneObject.EndUpdate; {@004DAE00}
begin
end;

procedure TOSWBaseSceneObject.BuildList(var rci: TRenderContextInfo); {@004DAE18}
begin
end;

procedure TOSWBaseSceneObject.DeleteChildCameras; {@004DAE1C}
begin
end;

procedure TOSWBaseSceneObject.DeleteChildren; {@004DAE70}
begin
end;

procedure TOSWBaseSceneObject.DefineProperties(Filer: TFiler); {@004DAEEC}
begin
end;

procedure TOSWBaseSceneObject.WriteBehaviours(Stream: TStream); {@004DAF88}
begin
end;

procedure TOSWBaseSceneObject.ReadBehaviours(Stream: TStream); {@004DAFE4}
begin
end;

procedure TOSWBaseSceneObject.WriteEffects(Stream: TStream); {@004DB040}
begin
end;

procedure TOSWBaseSceneObject.ReadEffects(Stream: TStream); {@004DB09C}
begin
end;

procedure TOSWBaseSceneObject.DrawAxes(var rci: TRenderContextInfo; Pattern: Word); {@004DB0F8}
begin
end;

function TOSWBaseSceneObject.Get(Index: Integer): TOSWBaseSceneObject; {@004DB17C}
begin
end;

function TOSWBaseSceneObject.GetCount: Integer; {@004DB19C}
begin
end;

procedure TOSWBaseSceneObject.RecAbsoluteMatrixChanged; {@004DB1AC}
begin
end;

function TOSWBaseSceneObject.GetUseIdentityMatrix: Boolean; {@004DB1F4}
begin
end;

procedure TOSWBaseSceneObject.SetUseIdentityMatrix(Value: Boolean); {@004DB1FC}
begin
end;

function TOSWBaseSceneObject.GetUseNoChildrenRecTransformationChanged: Boolean; {@004DB23C}
begin
end;

procedure TOSWBaseSceneObject.SetUseNoChildrenRecTransformationChanged(Value: Boolean); {@004DB244}
begin
end;

procedure TOSWBaseSceneObject.AddChild(AChild: TOSWBaseSceneObject); {@004DB298}
begin
end;

function TOSWBaseSceneObject.AddNewChild(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; {@004DB2F0}
begin
end;

function TOSWBaseSceneObject.AddNewChildFirst(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; {@004DB310}
begin
end;

procedure TOSWBaseSceneObject.RebuildMatrix; {@004DB330}
begin
end;

function TOSWBaseSceneObject.BuildMatrix(IgnoreScale, IgnoreRotation, IgnoreTranslation: Boolean): TMatrix; {@004DB3AC}
begin
end;

function TOSWBaseSceneObject.BuildAbsoluteMatrix(IgnoreScale, IgnoreRotation, IgnoreTranslation: Boolean): TMatrix; {@004DB498}
begin
end;

procedure TOSWBaseSceneObject.ForceLocalMatrix(const AMatrix: TMatrix); {@004DB51C}
begin
end;

function TOSWBaseSceneObject.AbsoluteMatrix: TMatrix; {@004DB540}
begin
end;

function TOSWBaseSceneObject.AbsoluteMatrixAsAddress: PMatrix; {@004DB560}
begin
end;

function TOSWBaseSceneObject.UnscaleAbsoluteMatrix: TMatrix; {@004DB5EC}
begin
end;

function TOSWBaseSceneObject.GetAbsoluteScale: TVector; {@004DB624}
begin
end;

function TOSWBaseSceneObject.InvAbsoluteMatrix: TMatrix; {@004DB668}
begin
end;

function TOSWBaseSceneObject.InvAbsoluteMatrixAsAddress: PMatrix; {@004DB688}
begin
end;

function TOSWBaseSceneObject.GetAbsoluteDirection: TVector; {@004DB76C}
begin
end;

procedure TOSWBaseSceneObject.SetAbsoluteDirection(const Value: TVector); {@004DB788}
begin
end;

function TOSWBaseSceneObject.GetAbsoluteUp: TVector; {@004DB7C4}
begin
end;

procedure TOSWBaseSceneObject.SetAbsoluteUp(const Value: TVector); {@004DB7E0}
begin
end;

function TOSWBaseSceneObject.AbsoluteRight: TVector; {@004DB81C}
begin
end;

function TOSWBaseSceneObject.GetAbsolutePosition: TVector; {@004DB834}
begin
end;

procedure TOSWBaseSceneObject.SetAbsolutePosition(const Value: TVector); {@004DB850}
begin
end;

function TOSWBaseSceneObject.AbsolutePositionAsAddress: PVector; {@004DB88C}
begin
end;

function TOSWBaseSceneObject.AbsolutexVector: TVector; {@004DB89C}
begin
end;

function TOSWBaseSceneObject.AbsoluteZVector: TVector; {@004DB8C0}
begin
end;

function TOSWBaseSceneObject.AbsoluteToLocal(const V: TVector): TVector; {@004DB8E4}
begin
end;

function TOSWBaseSceneObject.AbsoluteToLocal(const V: TAffineVector): TAffineVector; {@004DB904}
begin
end;

function TOSWBaseSceneObject.LocalToAbsolute(const V: TVector): TVector; {@004DB924}
begin
end;

function TOSWBaseSceneObject.LocalToAbsolute(const V: TAffineVector): TAffineVector; {@004DB944}
begin
end;

function TOSWBaseSceneObject.Right: TVector; {@004DB964}
begin
end;

function TOSWBaseSceneObject.LeftVector: TVector; {@004DB980}
begin
end;

function TOSWBaseSceneObject.BarycenterAbsolutePosition: TVector; {@004DB99C}
begin
end;

function TOSWBaseSceneObject.SqrDistanceTo(AnObject: TOSWBaseSceneObject): Single; {@004DB9B8}
begin
end;

function TOSWBaseSceneObject.SqrDistanceTo(const Pt: TVector): Single; {@004DB9EC}
begin
end;

function TOSWBaseSceneObject.DistanceTo(AnObject: TOSWBaseSceneObject): Single; {@004DBA10}
begin
end;

function TOSWBaseSceneObject.BarycenterSqrDistanceTo(const Pt: TVector): Single; {@004DBA44}
begin
end;

function TOSWBaseSceneObject.AxisAlignedDimensions: TVector; {@004DBA70}
begin
end;

function TOSWBaseSceneObject.AxisAlignedDimensionsUnscaled: TVector; {@004DBA9C}
begin
end;

function TOSWBaseSceneObject.AxisAlignedBoundingBox: TAABB; {@004DBAB8}
begin
end;

function TOSWBaseSceneObject.AxisAlignedBoundingBoxUnscaled: TAABB; {@004DBB4C}
begin
end;

function TOSWBaseSceneObject.BoundingBoxUnscaled: THmgBoundingBox; {@004DBBC4}
begin
end;

function TOSWBaseSceneObject.BoundingSphereRadius: Single; {@004DBBE8}
begin
end;

function TOSWBaseSceneObject.BoundingSphereRadiusChilds: Single; {@004DBC10}
begin
end;

function TOSWBaseSceneObject.BoundingSphereRadiusUnscaled: Single; {@004DBC68}
begin
end;

function TOSWBaseSceneObject.PointInObject(const Point: TVector): Boolean; {@004DBC90}
begin
end;

function TOSWBaseSceneObject.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@004DBD00}
begin
end;

function TOSWBaseSceneObject.GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; {@004DBD8C}
begin
end;

function TOSWBaseSceneObject.ToString: string; {@004DBF18}
begin
end;

procedure TOSWBaseSceneObject.Assign(Source: TPersistent); {@004DBF24}
begin
end;

function TOSWBaseSceneObject.IsUpdating: Boolean; {@004DC0A4}
begin
end;

function TOSWBaseSceneObject.GetParentComponent: TComponent; {@004DC0AC}
begin
end;

function TOSWBaseSceneObject.HasParent: Boolean; {@004DC0B0}
begin
end;

procedure TOSWBaseSceneObject.Lift(ADistance: Single); {@004DC0B8}
begin
end;

procedure TOSWBaseSceneObject.Move(ADistance: Single); {@004DC0E0}
begin
end;

procedure TOSWBaseSceneObject.Slide(ADistance: Single); {@004DC108}
begin
end;

procedure TOSWBaseSceneObject.ResetRotations; {@004DC13C}
begin
end;

procedure TOSWBaseSceneObject.ResetAndPitchTurnRoll(const DegX, DegY, DegZ: Single); {@004DC1C0}
begin
end;

procedure TOSWBaseSceneObject.RotateAbsolute(const RX, RY, RZ: Single); {@004DC360}
begin
end;

procedure TOSWBaseSceneObject.Pitch(Angle: Single); {@004DC4D4}
begin
end;

function TOSWBaseSceneObject.GetAbsoluteAnglex: Single;
var
  Angle: Single;
  V: TVector;
begin
  V := AbsoluteDirection;
  Angle := -RadToDeg(ArcTan2(V[1], VectorLength(V[0], V[2])));
  if V[0] < 0 then
    if V[1] < 0 then
      Angle := 180 - Angle
    else
      Angle := -180 - Angle;
  Result := Angle;
end;

procedure TOSWBaseSceneObject.SetPitchAngle(Value: Single); {@004DC65C}
begin
end;

procedure TOSWImmaterialSceneObject.SetPitchAngle(Value: Single); {@004DC65C}
begin
end;

procedure TOSWProxyObject.SetPitchAngle(Value: Single); {@004DC65C}
begin
end;

procedure TOSWBaseSceneObject.Roll(Angle: Single); {@004DC724}
begin
end;

function TOSWBaseSceneObject.GetAbsoluteAnglez: Single;
var
  Angle: Single;
  V: TVector;
begin
  V := AbsoluteRight;
  Angle := -RadToDeg(ArcTan2(V[1], VectorLength(V[0], V[2])));
  if V[0] < 0 then
    if V[1] < 0 then
      Angle := 180 - Angle
    else
      Angle := -180 - Angle;
  Result := Angle;
end;

procedure TOSWBaseSceneObject.SetRollAngle(Value: Single); {@004DC8B8}
begin
end;

procedure TOSWImmaterialSceneObject.SetRollAngle(Value: Single); {@004DC8B8}
begin
end;

procedure TOSWProxyObject.SetRollAngle(Value: Single); {@004DC8B8}
begin
end;

procedure TOSWBaseSceneObject.Turn(Angle: Single); {@004DC978}
begin
end;

function TOSWBaseSceneObject.GetAbsoluteAngley: Single;
var
  Angle: Single;
  V: TVector;
begin
  V := AbsoluteDirection;
  Angle := -RadToDeg(ArcTan2(V[0], VectorLength(V[1], V[2])));
  if V[0] < 0 then
    if V[1] < 0 then
      Angle := 180 - Angle
    else
      Angle := -180 - Angle;
  Result := Angle;
end;

procedure TOSWBaseSceneObject.SetTurnAngle(Value: Single); {@004DCB04}
begin
end;

procedure TOSWImmaterialSceneObject.SetTurnAngle(Value: Single); {@004DCB04}
begin
end;

procedure TOSWProxyObject.SetTurnAngle(Value: Single); {@004DCB04}
begin
end;

function TOSWBaseSceneObject.GetPitchAngle: Single; {@004DCBC4}
begin
end;

function TOSWImmaterialSceneObject.GetPitchAngle: Single; {@004DCBC4}
begin
end;

function TOSWProxyObject.GetPitchAngle: Single; {@004DCBC4}
begin
end;

function TOSWBaseSceneObject.GetTurnAngle: Single; {@004DCBD4}
begin
end;

function TOSWImmaterialSceneObject.GetTurnAngle: Single; {@004DCBD4}
begin
end;

function TOSWProxyObject.GetTurnAngle: Single; {@004DCBD4}
begin
end;

function TOSWBaseSceneObject.GetRollAngle: Single; {@004DCBE4}
begin
end;

function TOSWImmaterialSceneObject.GetRollAngle: Single; {@004DCBE4}
begin
end;

function TOSWProxyObject.GetRollAngle: Single; {@004DCBE4}
begin
end;

procedure TOSWBaseSceneObject.PointTo(const AbsolutePosition, UpVector: TVector); {@004DCBF4}
begin
end;

procedure TOSWBaseSceneObject.SetShowAxes(Value: Boolean); {@004DCCA4}
begin
end;

procedure TOSWImmaterialSceneObject.SetShowAxes(Value: Boolean); {@004DCCA4}
begin
end;

procedure TOSWProxyObject.SetShowAxes(Value: Boolean); {@004DCCA4}
begin
end;

procedure TOSWImmaterialSceneObject.SetScale(Value: TOSWCoordinates); {@004DCCB0}
begin
end;

procedure TOSWProxyObject.SetScale(Value: TOSWCoordinates); {@004DCCB0}
begin
end;

procedure TOSWBaseSceneObject.SetName(const NewName: TComponentName); {@004DCCC8}
begin
end;

procedure TOSWBaseSceneObject.SetParent(const Val: TOSWBaseSceneObject); {@004DCD00}
begin
end;

function TOSWBaseSceneObject.GetIndex: Integer; {@004DCD10}
begin
end;

procedure TOSWBaseSceneObject.SetIndex(AValue: Integer); {@004DCD28}
begin
end;

procedure TOSWBaseSceneObject.SetParentComponent(Value: TComponent); {@004DCD90}
begin
end;

procedure TOSWBaseSceneObject.StructureChanged; {@004DCE3C}
begin
end;

procedure TOSWBaseSceneObject.ClearStructureChanged; {@004DCE64}
begin
end;

procedure TOSWBaseSceneObject.RecTransformationChanged; {@004DCE70}
begin
end;

procedure TOSWBaseSceneObject.TransformationChanged; {@004DCEBC}
begin
end;

procedure TOSWBaseSceneObject.MoveTo(NewParent: TOSWBaseSceneObject); {@004DCEEC}
begin
end;

procedure TOSWBaseSceneObject.MoveObjectAround(ABaseSceneObject: TOSWBaseSceneObject; Value, Value2: Single);
var
  TargetToObject, Direction, Right, NewPosition: TVector;
  Pitch, Distance: Single;
begin
  if ABaseSceneObject <> nil then
  begin
    TargetToObject := VectorSubtract(AbsolutePositionAsAddress^, ABaseSceneObject.AbsolutePositionAsAddress^);
    SetVector(Direction, TargetToObject);
    Distance := VectorLength(Direction);
    NormalizeVector(Direction);
    Right := VectorCrossProduct(AbsoluteUp, Direction);
    if VectorLength(Right) < 0.001 then
      SetVector(Right, XVector, 0)
    else
      NormalizeVector(Right);
    Pitch := ArcCos(VectorDotProduct(AbsoluteUp, Direction));
    Pitch := ClampValue(Pitch + DegToRad(Value), 0.025, PI - 0.025);
    SetVector(Direction, AbsoluteUp);
    RotateVector(Direction, Right, -Pitch);
    RotateVector(Direction, AbsoluteUp, -DegToRad(Value2));
    ScaleVector(Direction, Distance);
    NewPosition := VectorAdd(AbsolutePositionAsAddress^, VectorSubtract(Direction, TargetToObject));
    if FParent <> nil then
      NewPosition := FParent.AbsoluteToLocal(NewPosition);
    FPosition.AsVector := NewPosition;
  end;
end;

procedure TOSWBaseSceneObject.CoordinateChanged(Sender: TOSWCoordinates); {@004DD0C4}
begin
end;

procedure TOSWBaseSceneObject.DoProgress(const ProgressTime: TProgressTimes); {@004DD280}
begin
end;

procedure TOSWBaseSceneObject.DoProgressBehavioursEffects(const ProgressTime: TProgressTimes); {@004DD2F0}
begin
end;

procedure TOSWBaseSceneObject.Insert(AIndex: Integer; AChild: TOSWBaseSceneObject); {@004DD31C}
begin
end;

procedure TOSWBaseSceneObject.Remove(P0: TOSWBaseSceneObject; P1: Boolean); {@004DD39C}
begin
end;

function TOSWBaseSceneObject.FindChild(const AName: string; OwnChildrenOnly: Boolean): TOSWBaseSceneObject; {@004DD40C}
begin
end;

procedure TOSWBaseSceneObject.RenderDeferred(var rci: TRenderContextInfo); {@004DD4AC}
begin
end;

procedure TOSWBaseSceneObject.Render(var rci: TRenderContextInfo); {@004DD4B4}
begin
end;

procedure TOSWBaseSceneObject.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@004DD6D4}
begin
end;

procedure TOSWBaseSceneObject.RenderChildren(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo); {@004DD730}
begin
end;

procedure TOSWBaseSceneObject.NotifyChange(Sender: TObject); {@004DD9C4}
begin
end;

function TOSWBaseSceneObject.GetMatrix: TMatrix; {@004DD9E4}
begin
end;

function TOSWBaseSceneObject.MatrixAsAddress: PMatrix; {@004DDA04}
begin
end;

procedure TOSWBaseSceneObject.SetMatrix(const AValue: TMatrix); {@004DDA14}
begin
end;

procedure TOSWBaseSceneObject.SetPosition(Value: TOSWCoordinates); {@004DDABC}
begin
end;

procedure TOSWImmaterialSceneObject.SetPosition(Value: TOSWCoordinates); {@004DDABC}
begin
end;

procedure TOSWProxyObject.SetPosition(Value: TOSWCoordinates); {@004DDABC}
begin
end;

procedure TOSWLightSource.SetPosition(Value: TOSWCoordinates); {@004DDABC}
begin
end;

procedure TOSWCamera.SetPosition(Value: TOSWCoordinates); {@004DDABC}
begin
end;

procedure TOSWBaseSceneObject.SetDirection(Value: TOSWCoordinates); {@004DDAD0}
begin
end;

procedure TOSWImmaterialSceneObject.SetDirection(Value: TOSWCoordinates); {@004DDAD0}
begin
end;

procedure TOSWProxyObject.SetDirection(Value: TOSWCoordinates); {@004DDAD0}
begin
end;

procedure TOSWCamera.SetDirection(Value: TOSWCoordinates); {@004DDAD0}
begin
end;

procedure TOSWBaseSceneObject.Setup(Value: TOSWCoordinates); {@004DDAF8}
begin
end;

procedure TOSWImmaterialSceneObject.SetUp(Value: TOSWCoordinates); {@004DDAF8}
begin
end;

procedure TOSWProxyObject.SetUp(Value: TOSWCoordinates); {@004DDAF8}
begin
end;

procedure TOSWCamera.SetUp(Value: TOSWCoordinates); {@004DDAF8}
begin
end;

procedure TOSWBaseSceneObject.SetVisible(Value: Boolean); {@004DDB20}
begin
end;

function TOSWBaseSceneObject.GetHierarchicalVisibility: Boolean; {@004DDB2C}
begin
end;

procedure TOSWBaseSceneObject.SetObjectsSorting(Value: TOSWObjectsSorting); {@004DDB30}
begin
end;

procedure TOSWImmaterialSceneObject.SetObjectsSorting(Value: TOSWObjectsSorting); {@004DDB30}
begin
end;

procedure TOSWProxyObject.SetObjectsSorting(Value: TOSWObjectsSorting); {@004DDB30}
begin
end;

procedure TOSWBaseSceneObject.SetVisibilityCulling(Value: TOSWVisibilityCulling); {@004DDB3C}
begin
end;

procedure TOSWImmaterialSceneObject.SetVisibilityCulling(Value: TOSWVisibilityCulling); {@004DDB3C}
begin
end;

procedure TOSWBaseSceneObject.SetBehaviours(Value: TOSWBehaviours); {@004DDB48}
begin
end;

procedure TOSWImmaterialSceneObject.SetBehaviours(Value: TOSWBehaviours); {@004DDB48}
begin
end;

procedure TOSWProxyObject.SetBehaviours(Value: TOSWBehaviours); {@004DDB48}
begin
end;

function TOSWBaseSceneObject.GetBehaviours: TOSWBehaviours; {@004DDB60}
begin
end;

function TOSWImmaterialSceneObject.GetBehaviours: TOSWBehaviours; {@004DDB60}
begin
end;

function TOSWProxyObject.GetBehaviours: TOSWBehaviours; {@004DDB60}
begin
end;

function TOSWBaseSceneObject.GetBehavioursStored: Boolean; {@004DDB88}
begin
end;

procedure TOSWBaseSceneObject.SetEffects(Value: TOSWObjectEffects); {@004DDB94}
begin
end;

procedure TOSWImmaterialSceneObject.SetEffects(Value: TOSWObjectEffects); {@004DDB94}
begin
end;

function TOSWBaseSceneObject.GetEffects: TOSWObjectEffects; {@004DDBAC}
begin
end;

function TOSWImmaterialSceneObject.GetEffects: TOSWObjectEffects; {@004DDBAC}
begin
end;

function TOSWBaseSceneObject.GetEffectsStored: Boolean; {@004DDBD4}
begin
end;

procedure TOSWBaseSceneObject.SetScene(const Value: TOSWScene); {@004DDBEC}
begin
end;

procedure TOSWBaseSceneObject.Translate(TX, TY, TZ: Single); {@004DDC34}
begin
end;

procedure TOSWBaseSceneObject.IncludeObjectStyle(AStyle: TOSWObjectStyle); {@004DDC60}
begin
end;

procedure TOSWBaseSceneObject.ExcludeObjectStyle(AStyle: TOSWObjectStyle); {@004DDC78}
begin
end;

function TOSWBaseSceneObject.IsSceneRootObject: Boolean; {@004DDC90}
begin
end;

constructor TOSWBaseBehaviour.Create(ACollection: TOSWCollection); {@004DDC94}
begin
end;

destructor TOSWBaseBehaviour.Destroy; {@004DDCCC}
begin
end;

procedure TOSWBaseBehaviour.SetName(const Value: string); {@004DDCF4}
begin
end;

procedure TOSWBaseBehaviour.WriteToFiler(P0: TWriter); {@004DDD18}
begin
end;

procedure TOSWBaseBehaviour.ReadFromFiler(P0: TReader); {@004DDD30}
begin
end;

function TOSWBaseBehaviour.OwnerBaseSceneObject: TOSWBaseSceneObject; {@004DDD44}
begin
end;

function TOSWBaseBehaviour.OwnerHierarchicalVisibility: Boolean; {@004DDD54}
begin
end;

procedure TOSWBaseBehaviour.DoProgress(const progressTime: TProgressTimes); {@004DDD74}
begin
end;

function TOSWBaseBehaviour.LoadFromStruct(AStruct: TOSWParserStruct): Boolean; {@004DDD78}
begin
end;

function TOSWBaseBehaviour.SaveToStruct(AStruct: TOSWParserStruct): Boolean; {@004DDDEC}
begin
end;

procedure TOSWBaseBehaviour.Reset; {@004DDE9C}
begin
end;

procedure TOSWBaseBehaviour.BeforeDestroy; {@004DDEA0}
begin
end;

function TOSWBaseBehaviour.GetBoolProperty(const AName: string): Boolean; {@004DDEA4}
begin
end;

function TOSWBaseBehaviour.GetFloatProperty(const AName: string): Single; {@004DDEA8}
begin
end;

function TOSWBaseBehaviour.GetIntProperty(const AName: string): Integer; {@004DDEB4}
begin
end;

function TOSWBaseBehaviour.GetStringProperty(const AName: string): string; {@004DDEB8}
begin
end;

procedure TOSWBaseBehaviour.GetVectorProperty(const AName: string; var Value, Value2, Value3, Value4: Single); {@004DDEC4}
begin
end;

procedure TOSWBaseBehaviour.GetAffineVectorProperty(const AName: string; var Value, Value2, Value3: Single); {@004DDEE4}
begin
end;

procedure TOSWBaseBehaviour.SetBoolProperty(const AName: string; Value: Boolean); {@004DDF00}
begin
end;

procedure TOSWBaseBehaviour.SetFloatProperty(const AName: string; AValue: Single); {@004DDF04}
begin
end;

procedure TOSWBaseBehaviour.SetIntProperty(const AName: string; Value: Integer); {@004DDF0C}
begin
end;

procedure TOSWBaseBehaviour.SetStringProperty(const AName, AValue: string); {@004DDF10}
begin
end;

procedure TOSWBaseBehaviour.SetVectorProperty(const AName: string; Value, Value2, Value3, Value4: Single); {@004DDF38}
begin
end;

procedure TOSWBaseBehaviour.SetAffineVectorProperty(const AName: string; Value, Value2, Value3: Single); {@004DDF40}
begin
end;

constructor TOSWBehaviours.Create(AOwner: TPersistent); {@004DDF48}
begin
end;

function TOSWBehaviours.GetNamePath: string; {@004DDF80}
begin
end;

procedure TOSWBehaviours.VirtualSlot5; {@004DE030}
begin
end;

function TOSWBehaviours.GetBehaviour(Index: Integer): TOSWBehaviour; {@004DE038}
begin
end;

function TOSWBehaviours.CanAdd(AClass: TOSWCollectionItemClass): Boolean; {@004DE04C}
begin
end;

procedure TOSWBehaviours.DoProgress(const ProgressTimes: TProgressTimes); {@004DE07C}
begin
end;

procedure TOSWObjectEffect.SetDeferred(const Val: Boolean); {@004DE0A8}
begin
end;

procedure TOSWObjectEffect.WriteToFiler(P0: TWriter); {@004DE0CC}
begin
end;

procedure TOSWObjectEffect.ReadFromFiler(P0: TReader); {@004DE0F4}
begin
end;

constructor TOSWObjectEffect.Create(ACollection: TOSWCollection); {@004DE120}
begin
end;

destructor TOSWObjectEffect.Destroy; {@004DE15C}
begin
end;

procedure TOSWObjectEffect.Assign(Source: TPersistent); {@004DE18C}
begin
end;

procedure TOSWObjectEffect.SetBoolProperty(const AName: string; Value: Boolean); {@004DE1BC}
begin
end;

function TOSWObjectEffect.GetBoolProperty(const AName: string): Boolean; {@004DE1F8}
begin
end;

function TOSWObjectEffect.LoadFromStruct(AStruct: TOSWParserStruct): Boolean; {@004DE230}
begin
end;

function TOSWObjectEffect.SaveToStruct(AStruct: TOSWParserStruct): Boolean; {@004DE278}
begin
end;

function TOSWObjectEffect.IsPreEffect: Boolean; {@004DE2B8}
begin
end;

function TOSWObjectEffect.IsPostEffect: Boolean; {@004DE2BC}
begin
end;

function TOSWObjectEffect.IsAfterEffect: Boolean; {@004DE2C0}
begin
end;

function TOSWObjectEffect.IsDrawArrays: Boolean; {@004DE2C4}
begin
end;

procedure TOSWObjectEffect.Render(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); {@004DE2C8}
begin
end;

procedure TOSWObjectEffect.PreRender(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); {@004DE2CC}
begin
end;

procedure TOSWObjectEffect.PostRender(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); {@004DE2D0}
begin
end;

procedure TOSWObjectEffect.PreRenderDrawArrays(var rci: TRenderContextInfo); {@004DE2D4}
begin
end;

procedure TOSWObjectEffect.PostRenderDrawArrays(var rci: TRenderContextInfo); {@004DE2D8}
begin
end;

procedure TOSWObjectEffect.DoApplyDrawArrays(var rci: TRenderContextInfo); {@004DE2DC}
begin
end;

procedure TOSWObjectEffect.DoUnApplyDrawArrays(var rci: TRenderContextInfo); {@004DE2E0}
begin
end;

function TOSWObjectEffect.GetOwnerAlphaBlend: Single; {@004DE2E4}
begin
end;

procedure TOSWObjectEffect.SetOwnerAlphaBlend(Value: Single); {@004DE300}
begin
end;

function TOSWObjectPostEffect.IsPostEffect: Boolean; {@004DE314}
begin
end;

function TOSWObjectPrePostEffect.IsPreEffect: Boolean; {@004DE318}
begin
end;

function TOSWObjectPrePostEffect.IsPostEffect: Boolean; {@004DE31C}
begin
end;

constructor TOSWObjectEffects.Create(AOwner: TPersistent); {@004DE320}
begin
end;

function TOSWObjectEffects.GetNamePath: string; {@004DE364}
begin
end;

procedure TOSWObjectEffects.VirtualSlot5; {@004DE414}
begin
end;

function TOSWObjectEffects.GetEffect(Index: Integer): TOSWObjectEffect; {@004DE41C}
begin
end;

procedure TOSWObjectEffects.BeforeDestroyItem(ACollectionItem: TOSWCollectionItem); {@004DE430}
begin
end;

function TOSWObjectEffects.CanAdd(AClass: TOSWCollectionItemClass): Boolean; {@004DE44C}
begin
end;

procedure TOSWObjectEffects.DoProgress(const ProgressTime: TProgressTimes); {@004DE47C}
begin
end;

procedure TOSWObjectEffects.RenderPreEffectsImmediate(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); {@004DE4A8}
begin
end;

procedure TOSWObjectEffects.RenderPostEffectsImmediate(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); {@004DE4FC}
begin
end;

function TOSWObjectEffects.RequestPreEffects(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo): Boolean; {@004DE57C}
begin
end;

function TOSWObjectEffects.RenderPreEffects(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo): Boolean; {@004DE5CC}
begin
end;

procedure TOSWObjectEffects.RenderPostEffects(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); {@004DE66C}
begin
end;

procedure TOSWObjectEffects.RenderPreEffectsDrawArrays(var rci: TRenderContextInfo); {@004DE6EC}
begin
end;

procedure TOSWObjectEffects.RenderPostEffectsDrawArrays(var rci: TRenderContextInfo); {@004DE738}
begin
end;

constructor TOSWCustomSceneObject.Create(AOwner: TComponent); {@004DE784}
begin
end;

destructor TOSWCustomSceneObject.Destroy; {@004DE7D0}
begin
end;

procedure TOSWCustomSceneObject.Assign(Source: TPersistent); {@004DE800}
begin
end;

function TOSWCustomSceneObject.Blended: Boolean; {@004DE84C}
begin
end;

procedure TOSWCustomSceneObject.SetMaterial(Value: TOSWMaterial); {@004DE870}
begin
end;

procedure TOSWSceneObject.SetMaterial(Value: TOSWMaterial); {@004DE870}
begin
end;

procedure TOSWCustomSceneObject.DestroyHandle; {@004DE880}
begin
end;

procedure TOSWCustomSceneObject.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@004DE898}
begin
end;

constructor TOSWSceneRootObject.Create(AOwner: TComponent); {@004DE954}
begin
end;

function TOSWSceneRootObject.IsSceneRootObject: Boolean; {@004DE9A4}
begin
end;

constructor TOSWCamera.Create(AOwner: TComponent); {@004DE9A8}
begin
end;

destructor TOSWCamera.Destroy; {@004DEA40}
begin
end;

function TOSWCamera.AbsoluteVectorToTarget: TVector; {@004DEA70}
begin
end;

function TOSWCamera.AbsoluteRightVectorToTarget: TVector;
begin
  if FTargetObject <> nil then
  begin
    VectorSubtract(FTargetObject.AbsolutePositionAsAddress^, AbsolutePositionAsAddress^, Result);
    Result := VectorCrossProduct(Result, AbsoluteUp);
    NormalizeVector(Result);
  end
  else
    Result := AbsoluteRight;
end;

function TOSWCamera.AbsoluteUpVectorToTarget: TVector;
begin
  if FTargetObject <> nil then
    Result := VectorCrossProduct(AbsoluteRightVectorToTarget, AbsoluteVectorToTarget)
  else
    Result := AbsoluteUp;
end;

procedure TOSWCamera.ApplyProjection(const Viewport: TRectangle; Width, Height, DPI: Integer; FarPlane: Single); {@004DEB5C}
begin
end;

procedure TOSWCamera.Apply; {@004DF404}
begin
end;

procedure TOSWCamera.ApplyPerspective(const Viewport: TRectangle; Width, Height, DPI: Integer); {@004DF5C4}
begin
end;

procedure TOSWCamera.DoBaseRender(const AViewport: TRectangle; DPI: Integer; Objects: TPersistentObjectList; var Arci: TRenderContextInfo; UseRci: Boolean; var ModelView: TMatrix; ApplyCamera: Boolean); {@004DFA64}
begin
end;

procedure TOSWCamera.Notification(AComponent: TComponent; Operation: TOperation); {@004DFE60}
begin
end;

procedure TOSWCamera.SetTargetObject(Value: TOSWBaseSceneObject); {@004DFE90}
begin
end;

procedure TOSWCamera.MoveAroundTarget(Value, Value2: Single);
begin
  MoveObjectAround(FTargetObject, Value, Value2);
end;

procedure TOSWCamera.MoveAroundParentTarget(Value, Value2: Single); {@004DFEE4}
begin
end;

procedure TOSWCamera.AdjustDistanceToTarget(DistanceRatio: Single); {@004E003C}
begin
end;

procedure TOSWCamera.SetDepthOfView(Value: Single); {@004E00D0}
begin
end;

procedure TOSWCamera.SetFocalLength(Value: Single); {@004E00FC}
begin
end;

function TOSWCamera.GetFieldOfView(const AViewportDimension: Single): Single; {@004E0140}
begin
end;

procedure TOSWCamera.SetFieldOfView(const AFieldOfView, AViewportDimension: Single); {@004E01AC}
begin
end;

function TOSWCamera.GetZFar: Double; {@004E01F4}
begin
end;

function TOSWCamera.GetZNear: Double; {@004E0210}
begin
end;

procedure TOSWCamera.SetCameraStyle(Value: TOSWCameraStyle); {@004E0224}
begin
end;

procedure TOSWCamera.SetSceneScaleX(Value: Single); {@004E0234}
begin
end;

procedure TOSWCamera.SetSceneScaleY(Value: Single); {@004E0270}
begin
end;

procedure TOSWCamera.SetNearPlaneBias(Value: Single); {@004E02DC}
begin
end;

procedure TOSWCamera.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@004E0334}
begin
end;

function TOSWCamera.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@004E036C}
begin
end;

procedure TOSWImmaterialSceneObject.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@004E0378}
begin
end;

constructor TOSWCameraInvariantObject.Create(AOwner: TComponent); {@004E03D4}
begin
end;

procedure TOSWCameraInvariantObject.Assign(Source: TPersistent); {@004E0410}
begin
end;

procedure TOSWCameraInvariantObject.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@004E0440}
begin
end;

procedure TOSWCameraInvariantObject.SetCamInvarianceMode(ACameraInvarianceMode: TOSWCameraInvarianceMode); {@004E0584}
begin
end;

constructor TOSWDirectOpenGL.Create(AOwner: TComponent); {@004E0594}
begin
end;

procedure TOSWDirectOpenGL.Assign(Source: TPersistent); {@004E05E0}
begin
end;

procedure TOSWDirectOpenGL.BuildList(var rci: TRenderContextInfo); {@004E0644}
begin
end;

procedure TOSWDirectOpenGL.SetUseBuildList(Value: Boolean); {@004E066C}
begin
end;

function TOSWDirectOpenGL.Blended: Boolean; {@004E06A4}
begin
end;

procedure TOSWDirectOpenGL.SetBlend(Value: Boolean); {@004E06AC}
begin
end;

constructor TOSWRenderPoint.Create(AOwner: TComponent); {@004E06C4}
begin
end;

destructor TOSWRenderPoint.Destroy; {@004E070C}
begin
end;

procedure TOSWRenderPoint.BuildList(var rci: TRenderContextInfo); {@004E0738}
begin
end;

procedure TOSWRenderPoint.RegisterCallBack(RenderEvent: TDirectRenderEvent; RenderPointFreed: TNotifyEvent); {@004E0774}
begin
end;

procedure TOSWRenderPoint.UnRegisterCallBack(RenderEvent: TDirectRenderEvent); {@004E07F0}
begin
end;

procedure TOSWRenderPoint.Clear; {@004E08EC}
begin
end;

constructor TOSWProxyObject.Create(AOwner: TComponent); {@004E0948}
begin
end;

destructor TOSWProxyObject.Destroy; {@004E099C}
begin
end;

procedure TOSWProxyObject.Assign(Source: TPersistent); {@004E09CC}
begin
end;

procedure TOSWProxyObject.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@004E09FC}
begin
end;

function TOSWProxyObject.AxisAlignedDimensionsUnscaled: TVector; {@004E0B1C}
begin
end;

procedure TOSWProxyObject.Notification(AComponent: TComponent; Operation: TOperation); {@004E0B48}
begin
end;

procedure TOSWProxyObject.SetMasterObject(Value: TOSWBaseSceneObject); {@004E0B78}
begin
end;

procedure TOSWProxyObject.SetProxyOptions(Value: TOSWProxyObjectOptions); {@004E0BAC}
begin
end;

function TOSWProxyObject.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@004E0BD4}
begin
end;

function TOSWProxyObject.GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; {@004E0D10}
begin
end;

constructor TOSWLightSource.Create(AOwner: TComponent); {@004E0D28}
begin
end;

destructor TOSWLightSource.Destroy; {@004E0E1C}
begin
end;

procedure TOSWLightSource.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@004E0E70}
begin
end;

function TOSWLightSource.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@004E0EA4}
begin
end;

procedure TOSWLightSource.CoordinateChanged(Sender: TOSWCoordinates); {@004E0EB0}
begin
end;

function TOSWLightSource.GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; {@004E0ED4}
begin
end;

function TOSWLightSource.GetHandle(const AValue: TRenderContextInfo): Cardinal; {@004E0ED8}
begin
end;

procedure TOSWLightSource.SetShining(Value: Boolean); {@004E0EDC}
begin
end;

procedure TOSWLightSource.SetSpotDirection(Value: TOSWCoordinates); {@004E0EEC}
begin
end;

procedure TOSWLightSource.SetSpotExponent(Value: Single); {@004E0F14}
begin
end;

procedure TOSWLightSource.SetSpotCutOff(Value: Single); {@004E0F34}
begin
end;

procedure TOSWLightSource.SetLightStyle(Value: TLightStyle); {@004E0F8C}
begin
end;

procedure TOSWLightSource.SetAmbient(Value: TOSWColor); {@004E0F9C}
begin
end;

procedure TOSWLightSource.SetDiffuse(Value: TOSWColor); {@004E0FAC}
begin
end;

procedure TOSWLightSource.SetSpecular(Value: TOSWColor); {@004E0FBC}
begin
end;

procedure TOSWLightSource.SetConstAttenuation(Value: Single); {@004E0FCC}
begin
end;

procedure TOSWLightSource.SetLinearAttenuation(Value: Single); {@004E0FEC}
begin
end;

procedure TOSWLightSource.SetQuadraticAttenuation(Value: Single); {@004E100C}
begin
end;

function TOSWLightSource.LoadFromStruct(Node: TOSWParserStruct): Boolean; {@004E102C}
begin
end;

function TOSWLightSource.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  F: Single;
  S: string;
  B: Boolean;
  V: TVector;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    F := FConstAttenuation;
    AParserStruct.DoAsSingle(F, 'constattenuation');
    F := FLinearAttenuation;
    AParserStruct.DoAsSingle(F, 'linearattenuation');
    F := FQuadraticAttenuation;
    AParserStruct.DoAsSingle(F, 'quadraticattenuation');
    F := FSpotCutOff;
    AParserStruct.DoAsSingle(F, 'spotcutoff');
    S := ctLightStyle[FLightStyle];
    AParserStruct.DoAsString(S, 'lightstyle');
    B := FShining;
    AParserStruct.DoAsBoolean(B, 'shining');
    V := FAmbient.Color;
    AParserStruct.DoAsColor(V, 'ambient', 4);
    V := FDiffuse.Color;
    AParserStruct.DoAsColor(V, 'diffuse', 4);
    V := FSpecular.Color;
    AParserStruct.DoAsColor(V, 'specular', 4);
    V := FPosition.AsVector;
    AParserStruct.DoAsVector(V, 'position', 4);
    V := FSpotDirection.AsVector;
    AParserStruct.DoAsVector(V, 'spotdirection', 4);
    F := FSpotExponent;
    AParserStruct.DoAsSingle(F, 'spotexponent');
    S := Name;
    AParserStruct.DoAsString(S, 'name');
    Result := True;
  end;
end;

constructor TOSWScene.Create(AOwner: TComponent); {@004E16BC}
begin
end;

destructor TOSWScene.Destroy; {@004E17BC}
begin
end;

procedure TOSWScene.AddLight(ALight: TOSWLightSource); {@004E1804}
begin
end;

procedure TOSWScene.RemoveLight(ALight: TOSWLightSource); {@004E183C}
begin
end;

procedure TOSWScene.AddLights(AnObj: TOSWBaseSceneObject); {@004E185C}
begin
end;

procedure TOSWScene.RemoveLights(AnObj: TOSWBaseSceneObject); {@004E18AC}
begin
end;

procedure TOSWScene.AddBuffer(ABuffer: TOSWSceneBuffer); {@004E18FC}
begin
end;

procedure TOSWScene.RemoveBuffer(ABuffer: TOSWSceneBuffer); {@004E1964}
begin
end;

procedure TOSWScene.SetChildOrder(Child: TComponent; Order: Integer); {@004E19E4}
begin
end;

function TOSWScene.IsUpdating: Boolean; {@004E1A04}
begin
end;

procedure TOSWScene.BeginLock; {@004E1A0C}
begin
end;

procedure TOSWScene.EndLock; {@004E1A10}
begin
end;

function TOSWScene.IsLocking: Boolean; {@004E1A1C}
begin
end;

procedure TOSWScene.BeginUpdate; {@004E1A24}
begin
end;

procedure TOSWScene.EndUpdate; {@004E1A28}
begin
end;

procedure TOSWScene.UnlockUpdating; {@004E1A3C}
begin
end;

procedure TOSWScene.SetObjectsSorting(Value: TOSWObjectsSorting); {@004E1A48}
begin
end;

procedure TOSWScene.SetVisibilityCulling(Value: TOSWVisibilityCulling); {@004E1A5C}
begin
end;

procedure TOSWScene.ReadState(Reader: TReader); {@004E1A70}
begin
end;

procedure TOSWScene.Progress(const DeltaTime, NewTime: Double); {@004E2204}
begin
end;

procedure TOSWScene.VirtualSlot14; {@004E2338}
begin
end;

procedure TOSWScene.NotifyChange(Sender: TObject); {@004E2378}
begin
end;

function TOSWScene.FirstLight: TOSWLightSource; {@004E23C0}
begin
end;

procedure TOSWScene.SetupLights(MaxLights: Integer); {@004E23EC}
begin
end;

constructor TOSWFogEnvironment.Create(AOwner: TPersistent); {@004E2634}
begin
end;

destructor TOSWFogEnvironment.Destroy; {@004E26B0}
begin
end;

procedure TOSWFogEnvironment.SetFogColor(Value: TOSWColor); {@004E26E0}
begin
end;

procedure TOSWFogEnvironment.SetFogStart(Value: Single); {@004E26F8}
begin
end;

procedure TOSWFogEnvironment.SetFogEnd(Value: Single); {@004E2714}
begin
end;

procedure TOSWFogEnvironment.Assign(Source: TPersistent); {@004E2730}
begin
end;

function TOSWFogEnvironment.IsAtDefaultValues: Boolean; {@004E277C}
begin
end;

procedure TOSWFogEnvironment.SetFogMode(Value: TFogMode); {@004E27CC}
begin
end;

procedure TOSWFogEnvironment.SetFogDistance(Value: TFogDistance); {@004E27D8}
begin
end;

procedure TOSWFogEnvironment.ApplyFog(Activate: Boolean); {@004E27E4}
begin
end;

constructor TOSWSceneBuffer.Create(AOwner: TPersistent); {@004E2918}
begin
end;

destructor TOSWSceneBuffer.Destroy; {@004E2A24}
begin
end;

procedure TOSWSceneBuffer.PrepareOSWContext; {@004E2A98}
begin
end;

procedure TOSWSceneBuffer.SetupRCOptions(Context: TOSWContext); {@004E2AB8}
begin
end;

procedure TOSWSceneBuffer.CreateRC(DeviceHandle: Cardinal; MemoryContext: Boolean; BufferCount: Integer); {@004E2BF8}
begin
end;

procedure TOSWSceneBuffer.DestroyRC; {@004E2E08}
begin
end;

function TOSWSceneBuffer.RCInstantiated: Boolean; {@004E2E38}
begin
end;

procedure TOSWSceneBuffer.Resize(NewWidth, NewHeight: Integer); {@004E2E40}
begin
end;

procedure TOSWSceneBuffer.SetupRenderingContext; {@004E2F04}
begin
end;

function TOSWSceneBuffer.CreateSnapShot: TOSWBitmap32; {@004E3024}
begin
end;

function TOSWSceneBuffer.CreateSnapShotBitmap: TBitmap; {@004E30E8}
begin
end;

procedure TOSWSceneBuffer.CopyToTexture(ATexture: TOSWTexture; XSrc, YSrc, AWidth, AHeight, XDest, YDest, Target: Integer; ForceCreateTexture: Boolean); {@004E3138}
begin
end;

procedure TOSWSceneBuffer.SetViewPort(Index, Index2, Index3, Index4: Integer); {@004E3370}
begin
end;

function TOSWSceneBuffer.Width: Integer; {@004E3390}
begin
end;

function TOSWSceneBuffer.Height: Integer; {@004E3398}
begin
end;

procedure TOSWSceneBuffer.ResetPerformanceMonitor; {@004E33A0}
begin
end;

procedure TOSWSceneBuffer.CalcPerformanceMonitor(Frames: Integer); {@004E33C8}
begin
end;

procedure TOSWSceneBuffer.PushModelViewMatrix(const NewMatrix: TMatrix); {@004E3480}
begin
end;

procedure TOSWSceneBuffer.PopModelViewMatrix; {@004E34DC}
begin
end;

procedure TOSWSceneBuffer.PushProjectionMatrix(const NewMatrix: TMatrix); {@004E3528}
begin
end;

procedure TOSWSceneBuffer.PopProjectionMatrix; {@004E3584}
begin
end;

function TOSWSceneBuffer.ScreenToWorld(const APoint: TAffineVector): TAffineVector; {@004E35D0}
begin
end;

function TOSWSceneBuffer.ScreenToWorld(const APoint: TVector): TVector; {@004E3690}
begin
end;

function TOSWSceneBuffer.ScreenToWorld(ScreenX, ScreenY: Integer): TAffineVector; {@004E36C4}
begin
end;

function TOSWSceneBuffer.FastWorldToScreen(const APoint: TAffineVector): TAffineVector; {@004E3718}
begin
end;

function TOSWSceneBuffer.WorldToScreen(const APoint: TAffineVector): TAffineVector; {@004E390C}
begin
end;

function TOSWSceneBuffer.WorldToScreen(const APoint: TVector): TVector; {@004E39CC}
begin
end;

function TOSWSceneBuffer.ScreenToVector(const APoint: TVector): TVector; {@004E3A08}
begin
end;

function TOSWSceneBuffer.ScreenVectorIntersectWithPlane(const AScreenPoint, PlanePoint, PlaneNormal: TVector; var IntersectPoint: TVector): Boolean; {@004E3A48}
begin
end;

function TOSWSceneBuffer.ScreenVectorIntersectWithPlaneXZ(const AScreenPoint: TVector; const PlaneY: Single; var IntersectPoint: TVector): Boolean; {@004E3AA8}
begin
end;

procedure TOSWSceneBuffer.ClearBuffers; {@004E3AEC}
begin
end;

procedure TOSWSceneBuffer.NotifyChange(Sender: TObject); {@004E3B34}
begin
end;

procedure TOSWSceneBuffer.PrepareRenderingMatrices(const AViewPort: TRectangle; Resolution: Integer; PickingRect: POSWRect); {@004E3B3C}
begin
end;

procedure TOSWSceneBuffer.DoBaseRender(const AViewPort: TRectangle; Resolution: Integer; ADrawState: TDrawState; BaseObject: TOSWBaseSceneObject); {@004E3C70}
begin
end;

procedure TOSWSceneBuffer.RenderToFBO(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; BaseObject: TOSWBaseSceneObject); {@004E3D7C}
begin
end;

procedure TOSWSceneBuffer.Render(BaseObject: TOSWBaseSceneObject); {@004E4008}
begin
end;

procedure TOSWSceneBuffer.SetBackgroundColor(Value: TColor); {@004E427C}
begin
end;

procedure TOSWSceneBuffer.SetAmbientColor(Value: TOSWColor); {@004E428C}
begin
end;

procedure TOSWSceneBuffer.SetCamera(ACamera: TOSWCamera); {@004E4298}
begin
end;

procedure TOSWSceneBuffer.SetContextOptions(Value: TContextOptions); {@004E42E4}
begin
end;

procedure TOSWSceneBuffer.SetDepthTest(Value: Boolean); {@004E4310}
begin
end;

procedure TOSWSceneBuffer.SetFaceCulling(Value: Boolean); {@004E4320}
begin
end;

procedure TOSWSceneBuffer.SetLighting(Value: Boolean); {@004E4330}
begin
end;

procedure TOSWSceneBuffer.SetAntiAliasing(Value: TOSWAntiAliasing); {@004E4340}
begin
end;

procedure TOSWSceneBuffer.SetDirectAntiAliasing(Value: TOSWAntiAliasing); {@004E4354}
begin
end;

procedure TOSWSceneBuffer.SetDepthPrecision(Value: TOSWDepthPrecision); {@004E4364}
begin
end;

procedure TOSWSceneBuffer.SetColorDepth(Value: TOSWColorDepth); {@004E4378}
begin
end;

procedure TOSWSceneBuffer.SetShadeModel(Value: TOSWShadeModel); {@004E438C}
begin
end;

procedure TOSWSceneBuffer.SetFogEnable(Value: Boolean); {@004E439C}
begin
end;

procedure TOSWSceneBuffer.SetFogEnvironment(Value: TOSWFogEnvironment); {@004E43AC}
begin
end;

function TOSWSceneBuffer.StoreFog: Boolean; {@004E43B8}
begin
end;

procedure TOSWSceneBuffer.SetAccumBufferBits(Value: Integer); {@004E43CC}
begin
end;

procedure TOSWSceneBuffer.SetRenderTexture(Value: Boolean); {@004E43E0}
begin
end;

procedure TOSWSceneBuffer.SetRenderDepthTexture(Value: Boolean); {@004E43F4}
begin
end;

procedure TOSWSceneBuffer.SetRenderTextureMipMap(Value: Boolean); {@004E4408}
begin
end;

procedure TOSWSceneBuffer.SetRenderTextureFormat(Value: TOSWRenderTextureFormat); {@004E441C}
begin
end;

procedure TOSWSceneBuffer.SetRenderTextureTarget(Value: TOSWRenderTextureTarget); {@004E4430}
begin
end;

procedure TOSWSceneBuffer.DoChange; {@004E4444}
begin
end;

procedure TOSWSceneBuffer.DoStructuralChange; {@004E4468}
begin
end;

procedure TOSWSceneBuffer.AddToDeferredList(const AnObject: TOSWBaseSceneObject; Distance: Single; CheckUnique: Boolean); {@004E4488}
begin
end;

constructor TOSWNonVisualViewer.Create(AOwner: TComponent); {@004E44DC}
begin
end;

destructor TOSWNonVisualViewer.Destroy; {@004E4570}
begin
end;

procedure TOSWNonVisualViewer.Notification(AComponent: TComponent; Operation: TOperation); {@004E45A0}
begin
end;

procedure TOSWNonVisualViewer.CopyToTexture(ATexture: TOSWTexture); {@004E45D4}
begin
end;

procedure TOSWNonVisualViewer.CopyToTexture(ATexture: TOSWTexture; XSrc, YSrc, AWidth, AHeight, XDest, YDest: Integer); {@004E45EC}
begin
end;

procedure TOSWNonVisualViewer.SetBeforeRender(Value: TNotifyEvent); {@004E4618}
begin
end;

function TOSWNonVisualViewer.GetBeforeRender: TNotifyEvent; {@004E4634}
begin
end;

procedure TOSWNonVisualViewer.SetPostRender(Value: TNotifyEvent); {@004E464C}
begin
end;

function TOSWNonVisualViewer.GetPostRender: TNotifyEvent; {@004E4668}
begin
end;

procedure TOSWNonVisualViewer.SetAfterRender(Value: TNotifyEvent); {@004E4680}
begin
end;

function TOSWNonVisualViewer.GetAfterRender: TNotifyEvent; {@004E469C}
begin
end;

procedure TOSWNonVisualViewer.SetCamera(Value: TOSWCamera); {@004E46B4}
begin
end;

function TOSWNonVisualViewer.GetCamera: TOSWCamera; {@004E46C0}
begin
end;

procedure TOSWNonVisualViewer.SetBuffer(Value: TOSWSceneBuffer); {@004E46CC}
begin
end;

procedure TOSWNonVisualViewer.PrepareOSWContext; {@004E46E0}
begin
end;

procedure TOSWNonVisualViewer.DoBufferChange(Sender: TObject); {@004E46E4}
begin
end;

procedure TOSWNonVisualViewer.DoBufferStructuralChange(Sender: TObject); {@004E46E8}
begin
end;

procedure TOSWNonVisualViewer.SetWidth(Value: Integer); {@004E46F4}
begin
end;

procedure TOSWNonVisualViewer.SetHeight(Value: Integer); {@004E4718}
begin
end;

constructor TOSWMemoryViewer.Create(AOwner: TComponent); {@004E473C}
begin
end;

procedure TOSWMemoryViewer.InstantiateRenderingContext; {@004E4790}
begin
end;

procedure TOSWMemoryViewer.Render(ABaseSceneObject: TOSWBaseSceneObject); {@004E47C0}
begin
end;

procedure TOSWMemoryViewer.RenderToFBO(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; BaseObject: TOSWBaseSceneObject); {@004E47EC}
begin
end;

procedure TOSWMemoryViewer.SetBufferCount(Value: Integer); {@004E4828}
begin
end;

end.

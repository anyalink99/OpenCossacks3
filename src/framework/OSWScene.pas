unit OSWScene;
interface
uses Types, OSWCrossPlatform, OSWVectorTypes, OSWCollection, OSWSilhouette, Classes, Graphics, OSWGraphics, OSWState, OSWMisc, OSWGeometry, OSWGeometryBB, OSWSerializer, OSWTexture, OSWPersistentClasses, OSWContext, OSWVectorLists, SysUtils;
type
  TOSWProxyObjectOption = (pooEffects, pooObjects, pooTransformation); // @size $01
  TOSWProxyObjectOptions = set of TOSWProxyObjectOption; // @size $01
  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation); // @size $01
  TNormalDirection = (ndInside, ndOutside); // @size $01
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure, ocCollision); // @size $01
  TObjectChanges = set of TObjectChange; // @size $01
  TSceneOperation = (soAdd, soRemove, soMove, soRename, soSelect, soBeginUpdate, soEndUpdate); // @size $01
  TLimitType = (limClipPlanes, limEvalOrder, limLights, limListNesting, limModelViewStack,
    limNameStack, limPixelMapTable, limProjectionStack, limTextureSize, limTextureStack,
    limViewportDims, limAccumAlphaBits, limAccumBlueBits, limAccumGreenBits, limAccumRedBits,
    limAlphaBits, limAuxBuffers, limBlueBits, limGreenBits, limRedBits, limIndexBits, limStereo,
    limDoubleBuffer, limSubpixelBits, limDepthBits, limStencilBits, limNbTextureUnits); // @size $01

  TOSWBehaviour = class;
  TOSWObjectEffect = class;
  TOSWBehaviourClass = class of TOSWBehaviour;
  TOSWObjectEffectClass = class of TOSWObjectEffect;
  TOSWSceneBuffer = class;
  TInvokeInfoForm = procedure(Buffer: TOSWSceneBuffer; Modal: Boolean);
  TOSWBehaviours = class;
  TOSWObjectEffects = class;
  TOSWBaseSceneObject = class;
  TOSWScene = class;

  TContextOption = (roDoubleBuffer, roStencilBuffer, roRenderToWindow, roTwoSideLighting,
    roStereo, roDestinationAlpha, roNoColorBuffer, roNoColorBufferClear, roNoSwapBuffers); // @size $01
  TContextOptions = set of TContextOption; // @size $02
  TOSWProgressEvent = procedure(sender: TObject; const deltatime, newtime: Double) of object;
  TOSWSceneObjectClass = class of TOSWBaseSceneObject;
  TOSWObjectStyle = (osDirectDraw, osDoesTemperWithColorsOrFaceWinding, osIgnoreDepthBuffer,
    osNoVisibilityCulling, osIdentityMatrix, osNoChildrenRecTransformationChanged); // @size $01
  TOSWObjectStyles = set of TOSWObjectStyle; // @size $01
  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent) // @size $A0
  public
    procedure SetScaling(const Value: TOSWCoordinates); // @addr $4CB6D0
    procedure SetVisible(Value: Boolean); virtual; // @addr $4CC3A4 @slot $38
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $4CBB04 @slot $30
    function LocalToAbsolute(const Point: TAffineVector): TAffineVector; overload; // @addr $4CA538 @identity LocalToAbsolutePoint @ida "void __usercall $name(void *Self@<eax>, const float *Point@<edx>, float *Result@<ecx>);"
    constructor Create(AOwner: TComponent); override; // @addr $4C96F4 @slot $2C
    destructor Destroy; override; // @addr $4C980C
    procedure SetName(const NewName: TComponentName); override; // @addr $4CB6E8 @slot $18
    procedure Assign(Source: TPersistent); override; // @addr $4CAB18 @slot $08
  public
    FAbsoluteMatrix: PMatrix; // @offset $30
    FInverseAbsoluteMatrix: PMatrix; // @offset $34
    FMatrix: PMatrix; // @offset $38
    ObjectStyle: TOSWObjectStyles; // @offset $3C
    FListHandle: TOSWListHandle; // @offset $40
    FPosition: TOSWCoordinates; // @offset $44
    FDirection: TOSWCoordinates; // @offset $48
    FUp: TOSWCoordinates; // @offset $4C
    FScale: TOSWCoordinates; // @offset $50
    FChanges: TObjectChanges; // @offset $54
    FParent: TOSWBaseSceneObject; // @offset $58
    FScene: TOSWScene; // @offset $5C
    FChildren: TPersistentObjectList; // @offset $60
    FVisible: Boolean; // @offset $64
    FUpdateCount: Integer; // @offset $68
    FShowAxes: Boolean; // @offset $6C
    FRotation: TOSWCoordinates; // @offset $70
    FUpdatingTransformation: Boolean; // @offset $74
    FObjectsSorting: TOSWObjectsSorting; // @offset $75
    FVisibilityCulling: TOSWVisibilityCulling; // @offset $76
    FOnProgress: TOSWProgressEvent; // @offset $78
    FOnTransformationChanged: TNotifyEvent; // @offset $80
    FOnStructureChanged: TNotifyEvent; // @offset $88
    FBehaviours: TOSWBehaviours; // @offset $90
    FEffects: TOSWObjectEffects; // @offset $94
    FSpatialData: TObject; // @offset $98
    function GetHierarchicalVisibility: Boolean; virtual; // @addr $4CC3B0 @slot $3C
    procedure DestroyHandle; virtual; // @addr $4C99A8 @slot $40
    function ToString: AnsiString; {$IFDEF FPC}override{$ELSE}virtual{$ENDIF}; // @addr $4CAB0C @slot $44
    function Blended: Boolean; virtual; // @addr $4C99EC @slot $48
    function GetHandle(var RCI: TRenderContextInfo): Cardinal; virtual; // @addr $4C9928 @slot $4C
  public
    FTagFloat: Single; // @offset $9C
    function BarycenterAbsolutePosition: TVector; virtual; // @addr $4CA590 @slot $50 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    function AxisAlignedDimensionsUnscaled: TVector; virtual; // @addr $4CA690 @slot $54 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function AxisAlignedBoundingBox: TAABB; virtual; // @addr $4CA6AC @slot $58
    function AxisAlignedBoundingBoxUnscaled: TAABB; virtual; // @addr $4CA740 @slot $5C
    function PointInObject(const Point: TVector): Boolean; virtual; // @addr $4CA884 @slot $60
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean; virtual; // @addr $4CA8F4 @slot $64
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; virtual; // @addr $4CA980 @slot $68
    function AddNewChild(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject; virtual; // @addr $4C9EE4 @slot $6C
    function AddNewChildFirst(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject; virtual; // @addr $4C9F04 @slot $70
    procedure AddChild(Child: TOSWBaseSceneObject); virtual; // @addr $4C9E8C @slot $74
    function BoundingSphereRadius: Single; // @addr $4CA7DC
    function BarycenterSqrDistanceTo(const Point: TVector): Single; // @addr $4CA638
    function MatrixAsAddress: PMatrix; {$IFDEF FPC}inline;{$ENDIF} // @addr $4CC288
    function GetAbsolutePosition: TVector; // @addr $4CA428 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function AbsoluteMatrixAsAddress: PMatrix; // @addr $4CA154
    function AbsolutePositionAsAddress: PVector4f; {$IFDEF FPC}inline;{$ENDIF} // @addr $4CA480
    procedure PointTo(const Target, Up: TVector); overload; // @addr $4CB614
    function AbsoluteToLocal(const V: TVector): TVector; overload; // @addr $4CA4D8 @ida "void __usercall $name(void *Self@<eax>, const float *V@<edx>, float *Result@<ecx>);"
    function GetMatrix: TMatrix; // @addr $4CC268 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure ForceLocalMatrix(const Value: TMatrix); // @addr $4CA110
    function BuildMatrix(Unscale, Unrotate, Unposition: Boolean): TMatrix; // @addr $4C9FA0 @ida "void __userpurge $name(void *Self@<eax>, bool Unscale@<dl>, bool Unrotate@<cl>, bool Unposition@<^4>, float *Result@<^0>);"
    function BuildAbsoluteMatrix(Unscale, Unrotate, Unposition: Boolean): TMatrix; // @addr $4CA08C @ida "void __userpurge $name(void *Self@<eax>, bool Unscale@<dl>, bool Unrotate@<cl>, bool Unposition@<^4>, float *Result@<^0>);"
    function UnscaleAbsoluteMatrix: TMatrix; // @addr $4CA1E0 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetAbsoluteScale: TVector; // @addr $4CA218 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function AbsoluteRight: TVector; // @addr $4CA410 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure SetMatrix(const Value: TMatrix); // @addr $4CC298
    procedure SetUseIdentityMatrix(Value: Boolean); // @addr $4C9DF0
    function Get(Index: Integer): TOSWBaseSceneObject; {$IFDEF FPC}inline;{$ENDIF} // @addr $4C9D70
    procedure SetPitchAngle(Angle: Single); // @addr $4CB1B4
    procedure SetRollAngle(Angle: Single); // @addr $4CB374
    procedure SetTurnAngle(Angle: Single); // @addr $4CB524
    procedure DeleteChildren; virtual; // @addr $4C9A64 @slot $78
    procedure Insert(Index: Integer; Child: TOSWBaseSceneObject); virtual; // @addr $4CBBA0 @slot $7C
    procedure Remove(Child: TOSWBaseSceneObject; KeepChildren: Boolean); virtual; // @addr $4CBC20 @slot $80
    function FindChild(const AName: AnsiString; OwnChildrenOnly: Boolean): TOSWBaseSceneObject; // @addr $4CBC90
    function GetOrCreateChildren: TPersistentObjectList; // @addr $4C9E6C
    function GetCount: Integer; {$IFDEF FPC}inline;{$ENDIF} // @addr $4C9D90
    function GetIndex: Integer; // @addr $4CB730
    procedure SetIndex(i: Integer); // @addr $4CB748
    procedure SetScene(const Value: TOSWScene); // @addr $4CC470
    procedure DestroyHandles; // @addr $4C99B8
    procedure RecTransformationChanged; // @addr $4CB890
    procedure GetChildren(AProc: TGetChildProc; Root: TComponent); override; // @addr $4C9D30 @dmt -3
    procedure SetParentComponent(Value: TComponent); override; // @addr $4CB7B0 @dmt -8
    function GetParentComponent: TComponent; override; // @addr $4CACA0 @dmt -14
    function HasParent: Boolean; override; // @addr $4CACA4 @dmt -15
    procedure SetParent(NewParent: TOSWBaseSceneObject); // @addr $4CB720
    function IsUpdating: Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $4CAC98
    procedure MoveTo(NewParent: TOSWBaseSceneObject); virtual; // @addr $4CB90C @slot $84
    procedure DestroyAbsoluteMatrix; // @addr $4C96D4
    procedure RecAbsoluteMatrixChanged; // @addr $4C9DA0
    procedure RebuildMatrix; // @addr $4C9F24
    function AbsoluteMatrix: TMatrix; // @addr $4CA134 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function InvAbsoluteMatrix: TMatrix; // @addr $4CA25C @ida "void __usercall $name(void *Self@<eax>, TMatrix *Result@<edx>);"
    function InvAbsoluteMatrixAsAddress: PMatrix; // @addr $4CA27C
    function GetAbsoluteDirection: TVector; // @addr $4CA360 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure SetAbsoluteDirection(const Value: TVector); // @addr $4CA37C
    property AbsoluteDirection: TVector read GetAbsoluteDirection;
    function GetAbsoluteUp: TVector; // @addr $4CA3B8 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure SetAbsoluteUp(const Value: TVector); // @addr $4CA3D4
    property AbsoluteUp: TVector read GetAbsoluteUp;
    procedure SetAbsolutePosition(const Value: TVector); // @addr $4CA444
    function AbsoluteYVector: TVector; // @addr $4CA490 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    function AbsoluteZVector: TVector; // @addr $4CA4B4 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    function AbsoluteToLocal(const Point: TAffineVector): TAffineVector; overload; // @addr $4CA4F8 @identity AbsoluteToLocalPoint @ida "void __usercall $name(void *Self@<eax>, TAffineVector *V@<edx>, TAffineVector *Result@<ecx>);"
    function ListHandleAllocated: Boolean; // @addr $4C998C
    function LocalToAbsolute(const V: TVector): TVector; overload; // @addr $4CA518 @ida "void __usercall $name(void *Self@<eax>, TVector *V@<edx>, TVector *Result@<ecx>);"
    function SqrDistanceTo(Other: TOSWBaseSceneObject): Single; overload; // @addr $4CA5AC
    function SqrDistanceTo(const Point: TVector): Single; overload; // @addr $4CA5E0 @identity SqrDistanceToPoint
    function DistanceTo(Other: TOSWBaseSceneObject): Single; overload; // @addr $4CA604
    function AxisAlignedDimensions: TVector; // @addr $4CA664 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    function BoundingBoxUnscaled: THmgBoundingBox; // @addr $4CA7B8 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function BoundingSphereRadiusChilds: Single; // @addr $4CA804
    function BoundingSphereRadiusUnscaled: Single; // @addr $4CA85C
    procedure SetPosition(Value: TOSWCoordinates); // @addr $4CC340
    procedure SetDirection(Value: TOSWCoordinates); // @addr $4CC354
    procedure SetUp(Value: TOSWCoordinates); // @addr $4CC37C
    procedure BeginUpdate; virtual; // @addr $4C99F0 @slot $88
    procedure EndUpdate; virtual; // @addr $4C99F4 @slot $8C
    procedure BuildList(var RCI: TRenderContextInfo); virtual; // @addr $4C9A0C @slot $90
    function Right: TVector; // @addr $4CA558 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function LeftVector: TVector; // @addr $4CA574 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    procedure Lift(Distance: Single); // @addr $4CACAC
    procedure Move(Distance: Single); // @addr $4CACD4
    procedure Translate(Tx, Ty, Tz: Single); // @addr $4CC4B8
    procedure Pitch(angle: Single); // @addr $4CB0C8
    procedure Roll(Angle: Single); // @addr $4CB27C
    procedure Turn(angle: Single); // @addr $4CB434
    procedure ResetRotations; // @addr $4CAD30
    procedure ResetAndPitchTurnRoll(Degx, Degy, Degz: Single); // @addr $4CADB4
    procedure RotateAbsolute(Rx, Ry, Rz: Single); overload; // @addr $4CAF54
    procedure Slide(Distance: Single); // @addr $4CACFC
    function GetPitchAngle: Single; // @addr $4CB5E4
    function GetTurnAngle: Single; // @addr $4CB5F4
    function GetRollAngle: Single; // @addr $4CB604
    procedure RenderDeferred(var RCI: TRenderContextInfo); virtual; // @addr $4CBD30 @slot $94
    procedure DrawAxes(var RCI: TRenderContextInfo; Pattern: Word); // @addr $4C9CEC
    procedure Render(var RCI: TRenderContextInfo); // @addr $4CBD38
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); virtual; // @addr $4CBF58 @slot $98
    procedure RenderChildren(FirstChild, LastChild: Integer; var RCI: TRenderContextInfo); virtual; // @addr $4CBFB4 @slot $9C
    procedure StructureChanged; virtual; // @addr $4CB85C @slot $A0
    procedure CoordinateChanged(Sender: TOSWCoordinates); virtual; // @addr $4CB948 @slot $A4
    procedure TransformationChanged; virtual; // @addr $4CB8DC @slot $A8
    function GetBehaviours: TOSWBehaviours; // @addr $4CC3E4
    function GetBehavioursStored: Boolean; // @addr $4CC40C
    function GetEffects: TOSWObjectEffects; // @addr $4CC430
    function GetEffectsStored: Boolean; // @addr $4CC458
    procedure WriteBehaviours(Stream: TStream); // @addr $4C9B7C
    procedure WriteEffects(Stream: TStream); // @addr $4C9C34
    function GetUseIdentityMatrix: Boolean; {$IFDEF FPC}inline;{$ENDIF} // @addr $4C9DE8
    function GetUseNoChildrenRecTransformationChanged: Boolean; // @addr $4C9E30
    procedure SetUseNoChildrenRecTransformationChanged(const Val: Boolean); // @addr $4C9E38
    procedure SetShowAxes(Value: Boolean); // @addr $4CB6C4
    procedure ReadBehaviours(Stream: TStream); // @addr $4C9BD8
    procedure ReadEffects(Stream: TStream); // @addr $4C9C90
    procedure IncludeObjectStyle(Style: TOSWObjectStyle); // @addr $4CC4E4
    procedure ExcludeObjectStyle(Style: TOSWObjectStyle); // @addr $4CC4FC
    procedure SetObjectsSorting(Value: TOSWObjectsSorting); // @addr $4CC3B4
    procedure SetVisibilityCulling(Value: TOSWVisibilityCulling); // @addr $4CC3C0
    procedure DeleteChildCameras; // @addr $4C9A10
    procedure Loaded; override; // @addr $4C9AA4 @slot $C
    procedure DefineProperties(Filer: TFiler); override; // @addr $4C9AE0 @slot $4
    procedure ClearStructureChanged; // @addr $4CB884
    procedure DoProgressBehavioursEffects(const Times: TProgressTimes); // @addr $4CBB74
    procedure NotifyChange(Sender: TObject); override; // @addr $4CC248 @slot $34
    procedure SetBehaviours(const Value: TOSWBehaviours); // @addr $4CC3CC
    procedure SetEffects(const Value: TOSWObjectEffects); // @addr $4CC418
    class function IsSceneRootObject: Boolean; virtual; // @addr $4CC514 @slot $AC
    property Scene: TOSWScene read FScene;
    property TagObject: TObject read FSpatialData write FSpatialData;
    property Visible: Boolean read FVisible write SetVisible default True;
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write SetObjectsSorting default osInherited;
    property VisibilityCulling: TOSWVisibilityCulling read FVisibilityCulling write SetVisibilityCulling default vcInherited;
    property Direction: TOSWCoordinates read FDirection write SetDirection;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property PitchAngle: Single read GetPitchAngle write SetPitchAngle;
    property Position: TOSWCoordinates read FPosition write SetPosition;
    property RollAngle: Single read GetRollAngle write SetRollAngle;
    property Scale: TOSWCoordinates read FScale write SetScaling;
    property ShowAxes: Boolean read FShowAxes write SetShowAxes default False;
    property TurnAngle: Single read GetTurnAngle write SetTurnAngle;
    property Up: TOSWCoordinates read FUp write SetUp;
    property Behaviours: TOSWBehaviours read GetBehaviours write SetBehaviours stored False;
    property Effects: TOSWObjectEffects read GetEffects write SetEffects stored False;
  public
    constructor CreateAsChild(aParentOwner : TOSWBaseSceneObject); // @unbound
    procedure WriteRotations(stream : TStream); // @unbound
    procedure ReadRotations(stream : TStream); // @unbound
    function GetOrCreateBehaviour(aBehaviour:TOSWBehaviourClass) : TOSWBehaviour; // @unbound
    function AddNewBehaviour(aBehaviour:TOSWBehaviourClass) : TOSWBehaviour; // @unbound
    function GetOrCreateEffect(anEffect:TOSWObjectEffectClass) : TOSWObjectEffect; // @unbound
    function AddNewEffect(anEffect:TOSWObjectEffectClass) : TOSWObjectEffect; // @unbound
    function BoundingBox : THmgBoundingBox; // @unbound
    function AbsoluteXVector : TVector; // @unbound
    procedure SetRotation(aRotation : TOSWCoordinates); // @unbound
    procedure MoveUp; // @unbound
    procedure MoveDown; // @unbound
    procedure MoveObjectAround(anObject : TOSWBaseSceneObject; pitchDelta, turnDelta : Single); // @unbound
    function IndexOfChild(aChild: TOSWBaseSceneObject) : Integer; // @unbound
    procedure MoveChildUp(anIndex : Integer); // @unbound
    procedure MoveChildDown(anIndex : Integer); // @unbound
    function GetAbsoluteAngleX: Single; // @unbound
    function GetAbsoluteAngleZ: Single; // @unbound
    function GetAbsoluteAngleY: Single; // @unbound
    procedure DoProgressBehaviours(const Times: TProgressTimes); // @unbound
    procedure DoProgressEffects(const Times: TProgressTimes); // @unbound
    procedure SetChildrenUseIdentityMatrix(Value: Boolean); // @unbound
  public
    procedure AllocateAbsoluteMatrix; // @unbound
    procedure ForceAbsoluteMatrix(const Value: TMatrix); // @unbound
    function UnscaleMatrix: TMatrix; // @unbound
    function DistanceTo(const Point: TVector): Single; overload; // @unbound @identity DistanceToVector
    procedure PointTo(TargetObject: TOSWBaseSceneObject; const UpVector: TVector); overload; // @unbound @identity PointToObject
    procedure RotateAbsolute(const Axis: TAffineVector; Angle: Single); overload; // @unbound @identity RotateAbsoluteAxis
  end;

  TOSWBaseBehaviour = class(TOSWCollectionItem) // @size $0C
  public
    procedure SetName(const Value: AnsiString); override; // @addr $4CC578 @slot $0C
    procedure WriteToFiler(Writer: TWriter); override; // @addr $4CC59C @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $4CC5B4 @slot $14
    procedure DoProgress(const ProgressTime: TProgressTimes); virtual; // @addr $4CC5F8 @slot $34
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); virtual; // @addr $4CC784 @slot $38
    procedure SetIntProperty(const Key: AnsiString; Value: Integer); virtual; // @addr $4CC790 @slot $3C
    procedure SetFloatProperty(const Key: AnsiString; Value: Single); virtual; // @addr $4CC788 @slot $40
    procedure SetStringProperty(const Key: AnsiString; Value: AnsiString); virtual; // @addr $4CC794 @slot $44
    procedure SetVectorProperty(const Key: AnsiString; X, Y, Z, W: Single); virtual; // @addr $4CC7BC @slot $48
    procedure SetAffineVectorProperty(const Key: AnsiString; X, Y, Z: Single); virtual; // @addr $4CC7C4 @slot $4C
    function GetBoolProperty(const Key: AnsiString): Boolean; virtual; // @addr $4CC728 @slot $50
    function GetIntProperty(const Key: AnsiString): Integer; virtual; // @addr $4CC738 @slot $54
    function GetFloatProperty(const Key: AnsiString): Single; virtual; // @addr $4CC72C @slot $58
    function GetStringProperty(const Key: AnsiString): AnsiString; virtual; // @addr $4CC73C @slot $5C
    procedure GetVectorProperty(const Key: AnsiString; var X, Y, Z, W: Single); virtual; // @addr $4CC748 @slot $60
    procedure GetAffineVectorProperty(const Key: AnsiString; var X, Y, Z: Single); virtual; // @addr $4CC768 @slot $64
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; virtual; // @addr $4CC5FC @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; virtual; // @addr $4CC670 @slot $6C
    procedure Reset; virtual; // @addr $4CC720 @slot $70
    procedure BeforeDestroy; virtual; // @addr $4CC724 @slot $74
    function OwnerBaseSceneObject: TOSWBaseSceneObject; // @addr $4CC5C8
    function OwnerHierarchicalVisibility: Boolean; // @addr $4CC5D8
    constructor Create(AOwner: TOSWCollection); override; // @addr $4CC518 @slot $1C
    destructor Destroy; override; // @addr $4CC550
  public
    function OwnerBaseSceneVisible: Boolean; // @unbound
  end;

  TOSWBehaviour = class(TOSWBaseBehaviour) // @size $0C
  end;

  TOSWBehaviours = class(TOSWCollection) // @size $10
  public
    function GetNamePath: AnsiString; override; // @addr $4CC804 @dmt -2
    constructor Create(AOwner: TPersistent); override; // @addr $4CC7CC @slot $10
    procedure DoProgress(const Times: TProgressTimes); // @addr $4CC900
    function GetBehaviour(Index: Integer): TOSWBehaviour; {$IFDEF FPC}inline;{$ENDIF} // @addr $4CC8BC
    class function ItemsClass: TOSWCollectionItemClass; override; // @addr $4CC8B4 @slot $14
    function CanAdd(ItemClass: TOSWCollectionItemClass): Boolean; override; // @addr $4CC8D0 @slot $18
  end;

  TOSWObjectEffect = class(TOSWBaseBehaviour) // @size $10
  public
    FRenderDeferred: Boolean; // @offset $0C
    procedure SetDeferred(Value: Boolean); // @addr $4CC92C
    function GetOwnerAlphaBlend: Single; // @addr $4CCB68
    procedure SetOwnerAlphaBlend(Value: Single); // @addr $4CCB84
    procedure WriteToFiler(Writer: TWriter); override; // @addr $4CC950 @slot $10
    procedure ReadFromFiler(Reader: TReader); override; // @addr $4CC978 @slot $14
    procedure SetBoolProperty(const Key: AnsiString; Value: Boolean); override; // @addr $4CCA40 @slot $38
    function GetBoolProperty(const Key: AnsiString): Boolean; override; // @addr $4CCA7C @slot $50
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; override; // @addr $4CCAB4 @slot $68
    function SaveToStruct(Node: TOSWParserStruct): Boolean; override; // @addr $4CCAFC @slot $6C
    destructor Destroy; override;// @addr $4CC9E0
    procedure Assign(Source: TPersistent); override; // @addr $4CCA10 @slot $08
    constructor Create(AOwner: TOSWCollection); override; // @addr $4CC9A4 @slot $1C
    class function IsPreEffect: Boolean; virtual; // @addr $4CCB3C @slot $78
    class function IsPostEffect: Boolean; virtual; // @addr $4CCB40 @slot $7C
    class function IsAfterEffect: Boolean; virtual; // @addr $4CCB44 @slot $80
    class function IsDrawArrays: Boolean; virtual; // @addr $4CCB48 @slot $84
    procedure Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); virtual; // @addr $4CCB4C @slot $88
    procedure PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); virtual; // @addr $4CCB50 @slot $8C
    procedure PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); virtual; // @addr $4CCB54 @slot $90
    procedure PreRenderDrawArrays(var RCI: TRenderContextInfo); virtual; // @addr $4CCB58 @slot $94
    procedure PostRenderDrawArrays(var RCI: TRenderContextInfo); virtual; // @addr $4CCB5C @slot $98
    procedure DoApplyDrawArrays(var RCI: TRenderContextInfo); virtual; // @addr $4CCB60 @slot $9C
    procedure DoUnApplyDrawArrays(var RCI: TRenderContextInfo); virtual; // @addr $4CCB64 @slot $A0
  end;

  TOSWObjectPreEffect = class(TOSWObjectEffect) // @size $10
  public
    class function IsPreEffect: Boolean; override; // @unbound
  end;

  TOSWObjectPostEffect = class(TOSWObjectEffect) // @size $10
  public
    class function IsPostEffect: Boolean; override; // @addr $4CCB98 @slot $7C
  end;

  TOSWObjectAfterEffect = class(TOSWObjectEffect) // @size $10
  public
    class function IsAfterEffect: Boolean; override; // @unbound
  end;

  TOSWObjectPrePostEffect = class(TOSWObjectEffect) // @size $10
  public
    class function IsPreEffect: Boolean; override; // @addr $4CCB9C @slot $78
    class function IsPostEffect: Boolean; override; // @addr $4CCBA0 @slot $7C
  end;

  TOSWObjectEffects = class(TOSWCollection) // @size $18
  public
    FDeferredCount: Integer; // @offset $10
    FOwnerAlpha: Single; // @offset $14
    function GetNamePath: AnsiString; override; // @addr $4CCBE8 @dmt -2
    procedure BeforeDestroyItem(Item: TOSWCollectionItem); override; // @addr $4CCCB4 @slot $0C
    function CanAdd(ItemClass: TOSWCollectionItemClass): Boolean; override; // @addr $4CCCD0 @slot $18
    constructor Create(AOwner: TPersistent); override; // @addr $4CCBA4 @slot $10
    procedure DoProgress(const Times: TProgressTimes); // @addr $4CCD00
    function GetEffect(Index: Integer): TOSWObjectEffect; {$IFDEF FPC}inline;{$ENDIF} // @addr $4CCCA0
    class function ItemsClass: TOSWCollectionItemClass; override; // @addr $4CCC98 @slot $14
    function RenderPreEffects(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo): Boolean; // @addr $4CCE50
    procedure RenderPostEffects(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); // @addr $4CCEF0
    procedure RenderPreEffectsImmediate(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); // @addr $4CCD2C
    procedure RenderPostEffectsImmediate(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo); // @addr $4CCD80
    function RequestPreEffects(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo): Boolean; // @addr $4CCE00
    procedure RenderPreEffectsDrawArrays(var RCI: TRenderContextInfo); // @addr $4CCF70
    procedure RenderPostEffectsDrawArrays(var RCI: TRenderContextInfo); // @addr $4CCFBC
  end;

  TOSWCustomSceneObject = class(TOSWBaseSceneObject) // @size $A8
  public
    procedure Assign(Source: TPersistent); override; // @addr $4CD084 @slot $08
  public
    FMaterial: TOSWMaterial; // @offset $A0
    procedure SetMaterial(const Value: TOSWMaterial); // @addr $4CD0F4
    constructor Create(AOwner: TComponent); override; // @addr $4CD008 @slot $2C
  public
    FHint: AnsiString; // @offset $A4
    destructor Destroy; override; // @addr $4CD054
    function Blended: Boolean; override; // @addr $4CD0D0 @slot $48
    procedure Loaded; override; // @addr $4CD0DC @slot $0C
    procedure DestroyHandle; override; // @addr $4CD104 @slot $40
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $4CD11C @slot $98
    property Material: TOSWMaterial read FMaterial write SetMaterial;
    property Hint: AnsiString read FHint write FHint;
  end;

  TOSWSceneRootObject = class(TOSWBaseSceneObject) // @size $A0
  public
    constructor Create(AOwner: TComponent); override; // @addr $4CD1D8 @slot $2C
    class function IsSceneRootObject: Boolean; override; // @addr $4CD228 @slot $AC
  end;

  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject) // @size $A8
  public
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $4CEB38 @slot $98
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

  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject) // @size $AC
  private
    FCamInvarianceMode: TOSWCameraInvarianceMode; // @offset $A8
  protected
    procedure SetCamInvarianceMode(const Value: TOSWCameraInvarianceMode); // @addr $4CED44
    property CamInvarianceMode: TOSWCameraInvarianceMode read FCamInvarianceMode write SetCamInvarianceMode;
  public
    constructor Create(AOwner: TComponent); override; // @addr $4CEB94 @slot $2C
    procedure Assign(Source: TPersistent); override; // @addr $4CEBD0 @slot $08
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $4CEC00 @slot $98
  end;

  TOSWSceneObject = class(TOSWImmaterialSceneObject) // @size $A8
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

  TDirectRenderEvent = procedure(sender: TObject; var rci: TRenderContextInfo) of object;
  TOSWDirectOpenGL = class(TOSWImmaterialSceneObject) // @size $BC
  public
    FUseBuildList: Boolean; // @offset $A8
    FOnRender: TDirectRenderEvent; // @offset $B0
    FBlend: Boolean; // @offset $B8
    constructor Create(AOwner: TComponent); override; // @addr $4CED54 @slot $2C
    procedure SetUseBuildList(Value: Boolean); // @addr $4CEE2C
    procedure SetBlend(Value: Boolean); // @addr $4CEE6C
    procedure Assign(Source: TPersistent); override; // @addr $4CEDA0 @slot $08
    function Blended: Boolean; override; // @addr $4CEE64 @slot $48
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $4CEE04 @slot $90
  published
    property UseBuildList: Boolean read FUseBuildList write SetUseBuildList;
    property OnRender: TDirectRenderEvent read FOnRender write FOnRender;
    property Blend: Boolean read FBlend write SetBlend;
  end;

  TOSWRenderPoint = class(TOSWImmaterialSceneObject) // @size $B0
  public
    FCallBacks: array of TDirectRenderEvent; // @offset $A8
    FFreeCallBacks: array of TNotifyEvent; // @offset $AC
    constructor Create(AOwner: TComponent); override; // @addr $4CEE84
    destructor Destroy; override; // @addr $4CEECC
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $4CEEF8
    procedure RegisterCallBack(RenderEvent: TDirectRenderEvent; RenderPointFreed: TNotifyEvent); // @addr $4CEF34
    procedure UnRegisterCallBack(RenderEvent: TDirectRenderEvent); // @addr $4CEFB0
    procedure Clear; // @addr $4CF0AC
  end;

  TOSWProxyObject = class(TOSWBaseSceneObject) // @size $AC
  public
    FRendering: Boolean; // @offset $A0
    FMasterObject: TOSWBaseSceneObject; // @offset $A4
    FProxyOptions: TOSWProxyObjectOptions; // @offset $A8
    destructor Destroy; override; // @addr $4CF15C
    procedure Assign(Source: TPersistent); override; // @addr $4CF18C @slot $08
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $4CF308 @slot $10
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $4CF2DC @slot $54 @ida "void __usercall $name(void *Self@<eax>, TVector *Result@<edx>);"
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean; override; // @addr $4CF394 @slot $64
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; // @addr $4CF4D0 @slot $68
    procedure SetProxyOptions(const Value: TOSWProxyObjectOptions); // @addr $4CF36C
    procedure SetMasterObject(Value: TOSWBaseSceneObject); // @addr $4CF338
    constructor Create(AOwner: TComponent); override; // @addr $4CF108 @slot $2C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $4CF1BC @slot $98
  published
    property MasterObject: TOSWBaseSceneObject read FMasterObject write SetMasterObject;
    property ProxyOptions: TOSWProxyObjectOptions read FProxyOptions write SetProxyOptions default [pooEffects, pooObjects, pooTransformation];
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

  TOSWColorProxyObject = class(TOSWProxyObject) // @size $B0
  private
    FFrontColor: TOSWFaceProperties; // @offset $AC
  public
    constructor Create(AOwner: TComponent); override; // @unbound
    destructor Destroy; override; // @unbound
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @unbound
  published
    property FrontColor: TOSWFaceProperties read FFrontColor;
  end;

  TLightStyle = (lsSpot, lsOmni, lsParallel); // @size $01
  TOSWLightSource = class(TOSWBaseSceneObject) // @size $D0
  public
    LightID: Cardinal; // @offset $A0
    constructor Create(AOwner: TComponent); override; // @addr $4CF4E8 @slot $2C
    destructor Destroy; override; // @addr $4CF5DC
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $4CF630 @slot $98
    procedure CoordinateChanged(Sender: TOSWCoordinates); override; // @addr $4CF670 @slot $A4
  public
    FSpotDirection: TOSWCoordinates; // @offset $A4
    FSpotExponent: Single; // @offset $A8
    FSpotCutOff: Single; // @offset $AC
    FConstAttenuation: Single; // @offset $B0
    FLinearAttenuation: Single; // @offset $B4
    FQuadraticAttenuation: Single; // @offset $B8
    FShining: Boolean; // @offset $BC
    FAmbient: TOSWColor; // @offset $C0
    FDiffuse: TOSWColor; // @offset $C4
    FSpecular: TOSWColor; // @offset $C8
    FLightStyle: TLightStyle; // @offset $CC
    procedure SetSpotExponent(Value: Single); // @addr $4CF6D4
    procedure SetSpotCutOff(Value: Single); // @addr $4CF6F4
    procedure SetConstAttenuation(Value: Single); // @addr $4CF78C
    procedure SetLinearAttenuation(Value: Single); // @addr $4CF7AC
    procedure SetQuadraticAttenuation(Value: Single); // @addr $4CF7CC
    procedure SetShining(Value: Boolean); // @addr $4CF69C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $4CF7EC
    procedure SetLightStyle(Value: TLightStyle); // @addr $4CF74C
    function GetHandle(var RCI: TRenderContextInfo): Cardinal; override; // @addr $4CF698 @slot $4C
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean; override; // @addr $4CF664 @slot $64
    function GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override; // @addr $4CF694 @slot $68
    procedure SetSpotDirection(Value: TOSWCoordinates); // @addr $4CF6AC
    procedure SetAmbient(Value: TOSWColor); // @addr $4CF75C
    procedure SetDiffuse(Value: TOSWColor); // @addr $4CF76C
    procedure SetSpecular(Value: TOSWColor); // @addr $4CF77C
  published
    property Ambient: TOSWColor read FAmbient write SetAmbient;
    property ConstAttenuation: Single read FConstAttenuation write SetConstAttenuation;
    property Diffuse: TOSWColor read FDiffuse write SetDiffuse;
    property LinearAttenuation: Single read FLinearAttenuation write SetLinearAttenuation;
    property QuadraticAttenuation: Single read FQuadraticAttenuation write SetQuadraticAttenuation;
    property Position;
    property LightStyle: TLightStyle read FLightStyle write SetLightStyle default lsSpot;
    property Shining: Boolean read FShining write SetShining default True;
    property Specular: TOSWColor read FSpecular write SetSpecular;
    property SpotCutOff: Single read FSpotCutOff write SetSpotCutOff;
    property SpotDirection: TOSWCoordinates read FSpotDirection write SetSpotDirection;
    property SpotExponent: Single read FSpotExponent write SetSpotExponent;
    property OnProgress;
  public
    function Attenuated : Boolean; // @unbound
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  end;

  TOSWCameraStyle = (csPerspective, csOrthogonal, csOrtho2D, csCustom, csInfinitePerspective); // @size $01
  TOnCustomPerspective = procedure(const viewport: TRectangle; width, height, dpi: Integer;
    var viewPortRadius: Single) of object;
  TOSWCamera = class(TOSWBaseSceneObject) // @size $E8
  public
    FFocalLength: Single; // @offset $A0
    FDepthOfView: Single; // @offset $A4
    NearPlane: Single; // @offset $A8
    FNearPlaneBias: Single; // @offset $AC
    FViewportRadius: Single; // @offset $B0
    FTargetObject: TOSWBaseSceneObject; // @offset $B4
  protected
    FLastDirection: TVector; // @offset $B8
    FCameraStyle: TOSWCameraStyle; // @offset $C8
    FSceneScaleX: Single; // @offset $CC
    FSceneScaleY: Single; // @offset $D0
    FDeferredApply: TNotifyEvent; // @offset $D8
    FOnCustomPerspective: TOnCustomPerspective; // @offset $E0
  public
    procedure MoveAroundParentTarget(Pitch, Turn: Single); // @addr $4CE6A4
    procedure Apply; // @addr $4CDBDC
    procedure ApplyPerspective(const View: TRectangle; Width, Height, DPI: Integer); // @addr $4CDD9C
    procedure ApplyProjectionFocalLength(const View: TRectangle; Width, Height, DPI: Integer;
      LensFocalLength, ScaleX, ScaleY: Single); overload; // @addr $4CD798
    property LastDirection: TVector read FLastDirection;
    procedure DoBaseRender(const View: TRectangle; DPI: Integer;
      Objects: TPersistentObjectList; var ExistingContext: TRenderContextInfo; UseExistingContext: Boolean;
      var ModelView: TMatrix; ApplyCamera: Boolean); overload; // @addr $4CE23C
    function GetZFar: Double; // @addr $4CE9B4
    function GetZNear: Double; // @addr $4CE9D0
    function AbsoluteVectorToTarget: TVector4f; // @addr $4CD2F4 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    constructor Create(AOwner: TComponent); override; // @addr $4CD22C @slot $2C
    destructor Destroy; override; // @addr $4CD2C4
    procedure SetCameraStyle(Value: TOSWCameraStyle); // @addr $4CE9E4
    procedure SetSceneScaleX(Value: Single); // @addr $4CE9F4
    procedure SetSceneScaleY(Value: Single); // @addr $4CEA30
    procedure SetTargetObject(Value: TOSWBaseSceneObject); // @addr $4CE668
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $4CE638 @slot $10
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean; override; // @addr $4CEB2C @slot $64
    function GetFieldOfView(const ViewportDimension: Single): Single; // @addr $4CE900
    procedure SetFieldOfView(const FieldOfView, ViewportDimension: Single); // @addr $4CE96C
    procedure SetDepthOfView(Value: Single); // @addr $4CE890
    procedure SetFocalLength(Value: Single); // @addr $4CE8BC
    procedure ApplyProjection(const View: TRectangle; Width, Height, DPI: Integer; Depth: Single); // @addr $4CD334
    procedure SetNearPlaneBias(Value: Single); // @addr $4CEA9C
    function StoreNearPlaneBias: Boolean; // @addr $4CEAD8
    function StoreSceneScale: Boolean; // @addr $4CEA6C
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $4CEAF4 @slot $98
    procedure AdjustDistanceToTarget(Factor: Single); // @addr $4CE7FC
  published
    property DepthOfView: Single read FDepthOfView write SetDepthOfView;
    property DirectDepthOfView: Single read FDepthOfView write FDepthOfView;
    property FocalLength: Single read FFocalLength write SetFocalLength;
    property SceneScaleX: Single read FSceneScaleX write SetSceneScaleX stored StoreSceneScale;
    property SceneScaleY: Single read FSceneScaleY write SetSceneScaleY stored StoreSceneScale;
    property NearPlaneBias: Single read FNearPlaneBias write SetNearPlaneBias stored StoreNearPlaneBias;
    property DirectNearPlaneBias: Single read FNearPlaneBias write FNearPlaneBias;
    property TargetObject: TOSWBaseSceneObject read FTargetObject write SetTargetObject;
    property CameraStyle: TOSWCameraStyle read FCameraStyle write SetCameraStyle default csPerspective;
    property OnCustomPerspective: TOnCustomPerspective read FOnCustomPerspective write FOnCustomPerspective;
    property OnCustomApply: TNotifyEvent read FDeferredApply write FDeferredApply;
    property Position;
    property Direction;
    property Up;
    property OnProgress;
  public
    function AbsoluteRightVectorToTarget : TVector; // @unbound
    function AbsoluteUpVectorToTarget : TVector; // @unbound
    procedure AutoLeveling(Factor: Single); // @unbound
    procedure ZoomAll; // @unbound
    procedure RotateObject(obj : TOSWBaseSceneObject; pitchDelta, turnDelta : Single; rollDelta : Single = 0); // @unbound
    procedure RotateTarget(pitchDelta, turnDelta : Single; rollDelta : Single = 0); // @unbound
    procedure MoveAroundTarget(pitchDelta, turnDelta : Single); // @unbound
    procedure MoveInEyeSpace(forwardDistance, rightDistance, upDistance : Single); // @unbound
    procedure MoveTargetInEyeSpace(forwardDistance, rightDistance, upDistance : Single); // @unbound
    function AbsoluteEyeSpaceVector(forwardDistance, rightDistance, upDistance : Single) : TVector; // @unbound
    function DistanceToTarget : Single; // @unbound
    function ScreenDeltaToVector(deltaX, deltaY : Integer; ratio : Single; const planeNormal : TVector) : TVector; // @unbound
    function ScreenDeltaToVectorXY(deltaX, deltaY : Integer; ratio : Single) : TVector; // @unbound
    function ScreenDeltaToVectorXZ(deltaX, deltaY : Integer; ratio : Single) : TVector; // @unbound
    function ScreenDeltaToVectorYZ(deltaX, deltaY : Integer; ratio : Single) : TVector; // @unbound
    function PointInFront(const point: TVector): boolean; // @unbound
    procedure Reset; // @unbound
  public
    procedure ApplyModelView; // @unbound
    procedure ApplyProjectionFocalLength(const View: TRectangle; Width, Height, DPI: Integer;
      LensFocalLength: Single); overload; // @unbound @identity ApplyProjectionFocalLengthWithCameraScale
    procedure DoBaseRender(const View: TRectangle; DPI: Integer; Objects: TPersistentObjectList;
      var ModelView: TMatrix; ApplyCamera: Boolean); overload; // @unbound @identity DoBaseRenderObjects
    procedure DoBaseRender(const View: TRectangle; DPI: Integer; BaseObject: TOSWBaseSceneObject;
      UseExistingContext: Boolean; var ExistingContext: TRenderContextInfo); overload; // @unbound @identity DoBaseRenderObject
  end;

  TOSWScene = class(TOSWUpdateAbleComponent) // @size $6C
  public
    constructor Create(AOwner: TComponent); override; // @addr $4CFB8C @slot $2C
    procedure SetObjectsSorting(Value: TOSWObjectsSorting); // @addr $4CFF18
    procedure ReadState(Reader: TReader); override; // @addr $4CFF40 @slot $14
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override; // @addr $4CFE78 @dmt -3
    procedure SetChildOrder(Child: TComponent; Order: Integer); override; // @addr $4CFEB4 @dmt -7
    procedure SetVisibilityCulling(Value: TOSWVisibilityCulling); // @addr $4CFF2C
  public
    FUpdateCount: Integer; // @offset $30
    FStateLockCount: Integer; // @offset $34
    Objects: TOSWBaseSceneObject; // @offset $38
    Cameras: TOSWBaseSceneObject; // @offset $3C
    BaseContext: TOSWContext; // @offset $40
    Lights: TPersistentObjectList; // @offset $44
    Buffers: TPersistentObjectList; // @offset $48
    CurrentCamera: TOSWCamera; // @offset $4C
    CurrentBuffer: TOSWSceneBuffer; // @offset $50
    FObjectsSorting: TOSWObjectsSorting; // @offset $54
    FVisibilityCulling: TOSWVisibilityCulling; // @offset $55
    FOnProgress: TOSWProgressEvent; // @offset $58
    CurrentObject: TOSWBaseSceneObject; // @offset $60
    FProject: TObject; // @offset $64
    Cadencer: TComponent; // @offset $68
    destructor Destroy; override; // @addr $4CFC8C
    procedure AddLight(Light: TOSWLightSource); // @addr $4CFCD4
    procedure RemoveLight(Light: TOSWLightSource); // @addr $4CFD0C
    procedure AddBuffer(Buffer: TOSWSceneBuffer); // @addr $4CFDCC
    procedure RemoveBuffer(Buffer: TOSWSceneBuffer); // @addr $4CFE34
    function IsUpdating: Boolean; // @addr $4CFED4
    function IsLocking: Boolean; // @addr $4CFEEC
    procedure UnlockUpdating; // @addr $4CFF0C
    procedure Progress(const DeltaTime, NewTime: Double); // @addr $4D06D4
    {$IFDEF FPC}{$IFNDEF LINUX}
    procedure ProgressCamerasOnly(const DeltaTime, NewTime: Double);
    procedure SetCameraProgressOverride(Active: Boolean; const DeltaTime, NewTime: Double);
    {$ENDIF}{$ENDIF}
    procedure NotifyChange(Sender: TObject); override; // @addr $4D0848 @slot $34
    function RayCastIntersect(const RayStart, RayVector: TVector;
      IntersectPoint: PVector4f = nil; IntersectNormal: PVector4f = nil): TOSWBaseSceneObject; virtual; // @addr $4D0808 @slot $38
    function FirstLight: TOSWLightSource; // @addr $4D0890
    procedure SetupLights(MaxLights: Integer); // @addr $4D08BC
    procedure RenderScene(Buffer: TOSWSceneBuffer; const Width, Height: Integer;
      ADrawState: TDrawState; BaseObject: TOSWBaseSceneObject); // @addr $4CFFDC
    procedure RenderSceneToFBO(Texture: TOSWTexture; Framebuffer: TOSWFBOHandle;
      Buffer: TOSWSceneBuffer; const Width, Height: Integer; ADrawState: TDrawState;
      BaseObject: TOSWBaseSceneObject); // @addr $4D02B4
    procedure AddLights(Obj: TOSWBaseSceneObject); // @addr $4CFD2C
    procedure RemoveLights(Obj: TOSWBaseSceneObject); // @addr $4CFD7C
    procedure BeginLock; // @addr $4CFEDC
    procedure EndLock; // @addr $4CFEE0
    procedure BeginUpdate; // @addr $4CFEF4
    procedure EndUpdate; // @addr $4CFEF8
  published
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write SetObjectsSorting default osRenderBlendedLast;
    property VisibilityCulling: TOSWVisibilityCulling read FVisibilityCulling write SetVisibilityCulling default vcNone;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
  public
    procedure SaveToFile(const fileName : AnsiString); // @unbound
    procedure LoadFromFile(const fileName : AnsiString); // @unbound
    procedure SaveToTextFile(const fileName : AnsiString); // @unbound
    procedure LoadFromTextFile(const fileName: AnsiString); // @unbound
    procedure LoadFromStream(aStream : TStream); // @unbound
    procedure SaveToStream(aStream: TStream); // @unbound
    function FindSceneObject(const name : AnsiString) : TOSWBaseSceneObject; // @unbound
    function GetRenderedObject:TOSWCustomSceneObject; // @unbound
    procedure DoAfterRender; // @unbound
    procedure ShutdownAllLights; // @unbound
  end;

  TFogMode = (fmLinear, fmExp, fmExp2); // @size $01
  TFogDistance = (fdDefault, fdEyeRadial, fdEyePlane); // @size $01
  TPickSubObjects = array of Integer;

  TPickRecord = class(TObject) // @size $14
  public
    AObject: TOSWBaseSceneObject; // @offset $04
    SubObjects: TPickSubObjects; // @offset $08
    ZMin: Single; // @offset $0C
    ZMax: Single; // @offset $10
  end;

  TPickSortType = (psDefault, psName, psMinDepth, psMaxDepth); // @size $01

  TOSWPickList = class(TPersistentObjectList) // @size $1C
  private
    function GetFar(Index: Integer): Single; // @unbound
    function GetNear(Index: Integer): Single; // @unbound
    function GetHit(Index: Integer): TOSWBaseSceneObject; // @unbound
    function GetSubObjects(Index: Integer): TPickSubObjects; // @unbound
  public
    constructor Create(SortType: TPickSortType); overload; // @unbound
    procedure AddHit(Obj: TOSWBaseSceneObject; const SubObj: TPickSubObjects; ZMin, ZMax: Single); // @unbound
    procedure Clear; override; // @unbound
    function FindObject(AObject: TOSWBaseSceneObject): Integer; // @unbound
    property FarDistance[Index: Integer]: Single read GetFar;
    property NearDistance[Index: Integer]: Single read GetNear;
    property Hit[Index: Integer]: TOSWBaseSceneObject read GetHit; default;
    property SubObjects[Index: Integer]: TPickSubObjects read GetSubObjects;
  end;

  TOSWFogEnvironment = class(TOSWUpdateAbleObject) // @size $2C
  public
    FBuffer: TOSWSceneBuffer; // @offset $18
    Color: TOSWColor; // @offset $1C
    FFogStart: Single; // @offset $20
    FFogEnd: Single; // @offset $24
    FFogMode: TFogMode; // @offset $28
    FFogDistance: TFogDistance; // @offset $29
    constructor Create(AOwner: TPersistent); override; // @addr $4D0B04 @slot $0C
    destructor Destroy; override; // @addr $4D0B80
    procedure Assign(Source: TPersistent); override; // @addr $4D0C00 @slot $08
    procedure SetFogColor(Value: TOSWColor); // @addr $4D0BB0
    procedure SetFogStart(Value: Single); // @addr $4D0BC8
    procedure SetFogEnd(Value: Single); // @addr $4D0BE4
    function IsAtDefaultValues: Boolean; // @addr $4D0C4C
    procedure SetFogMode(Value: TFogMode); // @addr $4D0C9C
    procedure SetFogDistance(Value: TFogDistance); // @addr $4D0CA8
    procedure ApplyFog(ApplyContext: Boolean); // @addr $4D0CB4
  published
    property FogColor: TOSWColor read Color write SetFogColor;
    property FogStart: Single read FFogStart write SetFogStart;
    property FogEnd: Single read FFogEnd write SetFogEnd;
    property FogMode: TFogMode read FFogMode write SetFogMode default fmLinear;
    property FogDistance: TFogDistance read FFogDistance write SetFogDistance default fdDefault;
  end;

  TOSWDepthPrecision = (dpDefault, dp16bits, dp24bits, dp32bits); // @size $01
  TOSWColorDepth = (cdDefault, cd8bits, cd16bits, cd24bits, cdFloat64bits, cdFloat128bits); // @size $01
  TOSWShadeModel = (smDefault, smSmooth, smFlat); // @size $01
  TOSWSceneBuffer = class(TOSWUpdateAbleObject) // @size $1AC
  public
    States: TOSWStateCache; // @offset $18
    FRendering: Boolean; // @offset $1C
    RenderingContext: TOSWContext; // @offset $20
    FAfterRenderEffects: TPersistentObjectList; // @offset $24
    ProjectionMatrix: TMatrix; // @offset $28
    function Width: Integer; // @addr $4D1860
    function Height: Integer; // @addr $4D1868
    function ScreenToWorld(const Point: TVector): TVector; overload; // @addr $4D1B60 @ida "void __usercall $name(void *Self@<eax>, float *Point@<edx>, float *Result@<ecx>);"
  public
    ModelViewMatrix: TMatrix; // @offset $68
    FModelViewMatrixStack: array of TMatrix; // @offset $A8
    FProjectionMatrixStack: array of TMatrix; // @offset $AC
    ViewMatrix: TMatrix; // @offset $B0
    function ScreenToWorld(const Point: TAffineVector): TAffineVector; overload; // @addr $4D1AA0 @identity ScreenToWorldAffine @ida "void __usercall $name(TOSWSceneBuffer *Self@<eax>, TAffineVector *Point@<edx>, TAffineVector *Result@<ecx>);"
    function ScreenToWorld(X, Y: Integer): TAffineVector; overload; // @addr $4D1B94 @identity ScreenToWorldXY @ida "void __userpurge $name(TOSWSceneBuffer *Self@<eax>, int X@<edx>, int Y@<ecx>, TAffineVector *Result@<^0>);"
    function WorldToScreen(const Point: TVector): TVector; overload; // @addr $4D1E9C @ida "void __usercall $name(TOSWSceneBuffer *Self@<eax>, TVector *Point@<edx>, TVector *Result@<ecx>);"
    function FastWorldToScreen(const Point: TAffineVector): TAffineVector; // @addr $4D1BE8 @ida "void __usercall $name(void *Self@<eax>, float *Point@<edx>, float *Result@<ecx>);"
    function WorldToScreen(const Point: TAffineVector): TAffineVector; overload; // @addr $4D1DDC @identity WorldToScreenAffine @ida "void __usercall $name(TOSWSceneBuffer *Self@<eax>, TAffineVector *Point@<edx>, TAffineVector *Result@<ecx>);"
    function ScreenToVector(const Point: TVector): TVector; overload; // @addr $4D1ED8 @ida "void __usercall $name(TOSWSceneBuffer *Self@<eax>, TVector *Point@<edx>, TVector *Result@<ecx>);"
    function ScreenVectorIntersectWithPlane(const Point, PlanePoint, PlaneNormal: TVector;
      var Intersection: TVector): Boolean; // @addr $4D1F18
    function ScreenVectorIntersectWithPlaneXZ(const Point: TVector; Y: Single; var Intersection: TVector): Boolean; // @addr $4D1F78
    procedure PushModelViewMatrix(const Matrix: TMatrix); // @addr $4D1950
    procedure PopModelViewMatrix; // @addr $4D19AC
    procedure PushProjectionMatrix(const Matrix: TMatrix); // @addr $4D19F8
    procedure PopProjectionMatrix; // @addr $4D1A54
  public
    CameraPosition: TVector; // @offset $F0
    Viewport: TRectangle; // @offset $100
    FFaceCulling: Boolean; // @offset $110
    FogEnabled: Boolean; // @offset $111
    FLighting: Boolean; // @offset $112
    FDepthTest: Boolean; // @offset $113
    FBackgroundColor: TColor; // @offset $114
    BackgroundAlpha: Single; // @offset $118
    FAmbientColor: TOSWColor; // @offset $11C
    FAntiAliasing: TOSWAntiAliasing; // @offset $120
    FDepthPrecision: TOSWDepthPrecision; // @offset $121
    FColorDepth: TOSWColorDepth; // @offset $122
    FContextOptions: TContextOptions; // @offset $123
    FShadeModel: TOSWShadeModel; // @offset $125
    PixelsPerInch: Integer; // @offset $128
    FFogEnvironment: TOSWFogEnvironment; // @offset $12C
    FAccumBits: Integer; // @offset $130
    FRenderTexture: Boolean; // @offset $134
    FRenderDepthTexture: Boolean; // @offset $135
    FRenderTextureMipMap: Boolean; // @offset $136
    FRenderTextureFormat: TOSWRenderTextureFormat; // @offset $137
    FRenderTextureTarget: TOSWRenderTextureTarget; // @offset $138
    Camera: TOSWCamera; // @offset $13C
    FFrameCount: Integer; // @offset $140
    FFramesPerSecond: Single; // @offset $144
    FFirstPerformanceCounter: Int64; // @offset $148
    FLastFrameSeconds: Single; // @offset $150
    FOnChange: TNotifyEvent; // @offset $158
    FOnStructuralChange: TNotifyEvent; // @offset $160
    FOnPrepareContext: TNotifyEvent; // @offset $168
    FOnBeforeRender: TNotifyEvent; // @offset $170
    FOnViewerBeforeRender: TNotifyEvent; // @offset $178
    FOnPostRender: TNotifyEvent; // @offset $180
    FOnAfterRender: TNotifyEvent; // @offset $188
    constructor Create(AOwner: TPersistent); override; // @addr $4D0DE8 @slot $0C
    destructor Destroy; override; // @addr $4D0EF4
    function StoreFog: Boolean; // @addr $4D2888
    procedure CalcPerformanceMonitor(Count: Integer); // @addr $4D1898
    procedure CreateRC(DeviceContext: TOSWDeviceContext; Offscreen: Boolean; BufferCount: Integer); // @addr $4D10C8
    procedure SetupRCOptions(Context: TOSWContext); // @addr $4D0F88
    procedure SetViewport(ALeft, ATop, ARight, ABottom: Integer); // @addr $4D1840
    procedure DestroyRC; // @addr $4D12D8
    function RCInstantiated: Boolean; // @addr $4D1308
    procedure Resize(Width, Height: Integer); // @addr $4D1310
    procedure SetupRenderingContext; // @addr $4D13D4
    procedure ResetPerformanceMonitor; // @addr $4D1870
    procedure DoBaseRender(const View: TRectangle; DPI: Integer; ADrawState: TDrawState;
      BaseObject: TOSWBaseSceneObject); // @addr $4D2140
    procedure RenderToFBO(Texture: TOSWTexture; Framebuffer: TOSWFBOHandle;
      BaseObject: TOSWBaseSceneObject); // @addr $4D224C
    {$IFDEF LINUX}
    procedure RenderToBitmap(Bitmap: TBitmap; DPI: Integer);
    procedure RenderToFile(const FileName: AnsiString; DPI: Integer); overload;
    procedure RenderToFile(const FileName: AnsiString; Width, Height: Integer); overload;
    {$ENDIF}
    function CreateSnapshot: TOSWBitmap32; // @addr $4D14F4
    function CreateSnapshotBitmap: TBitmap; // @addr $4D15B8
    procedure Render(BaseObject: TOSWBaseSceneObject); // @addr $4D24D8
    procedure SetBackgroundColor(Value: TColor); // @addr $4D274C
    procedure SetAmbientColor(Value: TOSWColor); // @addr $4D275C
    procedure SetFogEnvironment(Value: TOSWFogEnvironment); // @addr $4D287C
    procedure SetDepthTest(Value: Boolean); // @addr $4D27E0
    procedure SetDepthPrecision(Value: TOSWDepthPrecision); // @addr $4D2834
    procedure SetColorDepth(Value: TOSWColorDepth); // @addr $4D2848
    procedure SetAccumBufferBits(Value: Integer); // @addr $4D289C
    procedure SetRenderTexture(Value: Boolean); // @addr $4D28B0
    procedure SetRenderDepthTexture(Value: Boolean); // @addr $4D28C4
    procedure SetRenderTextureMipMap(Value: Boolean); // @addr $4D28D8
    procedure SetRenderTextureFormat(Value: TOSWRenderTextureFormat); // @addr $4D28EC
    procedure SetRenderTextureTarget(Value: TOSWRenderTextureTarget); // @addr $4D2900
    procedure SetCamera(Value: TOSWCamera); // @addr $4D2768
    procedure SetContextOptions(Value: TContextOptions); // @addr $4D27B4
    procedure SetFaceCulling(Value: Boolean); // @addr $4D27F0
    procedure SetLighting(Value: Boolean); // @addr $4D2800
    procedure SetAntiAliasing(Value: TOSWAntiAliasing); // @addr $4D2810
    procedure SetDirectAntiAliasing(Value: TOSWAntiAliasing); // @addr $4D2824
    procedure SetShadeModel(Value: TOSWShadeModel); // @addr $4D285C
    procedure SetFogEnable(Value: Boolean); // @addr $4D286C
    procedure NotifyChange(Sender: TObject); override; // @addr $4D2004 @slot $10
    procedure CopyToTexture(Texture: TOSWTexture; X, Y, Width, Height, DestX, DestY: Integer;
      Target: Integer; ForceImage: Boolean); overload; // @addr $4D1608 @identity CopyRegionToTexture
    procedure DoChange; // @addr $4D2914
    procedure DoStructuralChange; // @addr $4D2938
    procedure PrepareOSWContext; // @addr $4D0F68
    procedure ClearBuffers; // @addr $4D1FBC
    {$IFDEF FPC}
    procedure ClearAndSwap;
    {$ENDIF}
    procedure PrepareRenderingMatrices(const View: TRectangle; DPI: Integer; Pick: POSWRect); // @addr $4D200C
  public
    FOnBeforeDraw: TDirectRenderEvent; // @offset $190
    FOnAfterDraw: TDirectRenderEvent; // @offset $198
    FDrawState: TDrawState; // @offset $1A0
    FDeferredObjects: TPersistentObjectList; // @offset $1A4
    FDeferredDistances: TSingleList; // @offset $1A8
    procedure AddToDeferredList(Obj: TOSWBaseSceneObject; Distance: Single; Unique: Boolean); // @addr $4D2958
  published
    property FogEnvironment: TOSWFogEnvironment read FFogEnvironment write SetFogEnvironment stored StoreFog;
    property BackgroundColor: TColor read FBackgroundColor write SetBackgroundColor default clBtnFace;
    property AmbientColor: TOSWColor read FAmbientColor write SetAmbientColor;
    property ContextOptions: TContextOptions read FContextOptions write SetContextOptions default [roDoubleBuffer, roRenderToWindow];
    property AccumBufferBits: Integer read FAccumBits write SetAccumBufferBits default 0;
    property DepthTest: Boolean read FDepthTest write SetDepthTest default True;
    property FaceCulling: Boolean read FFaceCulling write SetFaceCulling default True;
    property FogEnable: Boolean read FogEnabled write SetFogEnable default False;
    property Lighting: Boolean read FLighting write SetLighting default True;
    property AntiAliasing: TOSWAntiAliasing read FAntiAliasing write SetAntiAliasing default aaDefault;
    property DirectAntiAliasing: TOSWAntiAliasing read FAntiAliasing write SetDirectAntiAliasing;
    property DepthPrecision: TOSWDepthPrecision read FDepthPrecision write SetDepthPrecision default dpDefault;
    property ColorDepth: TOSWColorDepth read FColorDepth write SetColorDepth default cdDefault;
    property ShadeModel: TOSWShadeModel read FShadeModel write SetShadeModel default smDefault;
    property RenderTexture: Boolean read FRenderTexture write SetRenderTexture;
    property RenderDepthTexture: Boolean read FRenderDepthTexture write SetRenderDepthTexture;
    property RenderTextureMipMap: Boolean read FRenderTextureMipMap write SetRenderTextureMipMap;
    property RenderTextureFormat: TOSWRenderTextureFormat read FRenderTextureFormat write SetRenderTextureFormat;
    property RenderTextureTarget: TOSWRenderTextureTarget read FRenderTextureTarget write SetRenderTextureTarget;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnStructuralChange: TNotifyEvent read FOnStructuralChange write FOnStructuralChange;
    property BeforeRender: TNotifyEvent read FOnBeforeRender write FOnBeforeRender stored False;
    property InitiateRendering: TDirectRenderEvent read FOnBeforeDraw write FOnBeforeDraw stored False;
    property WrapUpRendering: TDirectRenderEvent read FOnAfterDraw write FOnAfterDraw stored False;
    property PostRender: TNotifyEvent read FOnPostRender write FOnPostRender stored False;
    property AfterRender: TNotifyEvent read FOnAfterRender write FOnAfterRender stored False;
    property DrawState: TDrawState read FDrawState write FDrawState default dsRendering;
    property DeferredObjList: TPersistentObjectList read FDeferredObjects write FDeferredObjects;
    property DeferredDistList: TSingleList read FDeferredDistances write FDeferredDistances;
  public
    function OrthoScreenToWorld(screenX, screenY : Integer) : TAffineVector; // @unbound
    function VectorToScreen(const VectToCam : TAffineVector) : TAffineVector; // @unbound
    function ScreenVectorIntersectWithPlaneXY( const aScreenPoint : TVector; const z : Single; var intersectPoint : TVector) : Boolean; // @unbound
    function ScreenVectorIntersectWithPlaneYZ( const aScreenPoint : TVector; const x : Single; var intersectPoint : TVector) : Boolean; // @unbound
    function PixelRayToWorld(x, y : Integer) : TAffineVector; // @unbound
    function GetPixelColor(x, y : Integer) : TColor; // @unbound
    function GetPixelDepth(x, y : Integer) : Single; // @unbound
    function PixelDepthToDistance(aDepth : Single) : Single; // @unbound
    function PixelToDistance(x,y : integer) : Single; // @unbound
    procedure SetBackgroundAlpha(alpha : Single); // @unbound
    procedure SetDirectWidth(Value: Integer); // @unbound
    procedure SetDirectHeight(Value: Integer); // @unbound
    procedure CopyToTexture(Texture: TOSWTexture); overload; // @unbound
    function ScreenToVector(const aPoint : TAffineVector) : TAffineVector; overload; // @unbound @identity ScreenToVectorAffine
    function ScreenToVector(const x, y : Integer) : TVector; overload; // @unbound @identity ScreenToVectorXY
    function GetLimit(Which: TLimitType): Integer; // @unbound
    procedure PickObjects(const Rect: TRect; PickList: TOSWPickList; ObjectCountGuess: Integer); // @unbound
    function GetPickedObjects(const Rect: TRect; ObjectCountGuess: Integer = 64): TOSWPickList; // @unbound
    function GetPickedObject(X, Y: Integer): TOSWBaseSceneObject; // @unbound
    property LimitOf[Which: TLimitType]: Integer read GetLimit;
    function Acceleration: TOSWContextAcceleration; // @unbound
    procedure ShowInfo(Modal: Boolean); // @unbound
  public
    procedure WorldToScreen(Points: PVector; Count: Integer); overload; // @unbound @identity WorldToScreenPoints
  end;

  TOSWNonVisualViewer = class(TComponent) // @size $58
  public
    FBuffer: TOSWSceneBuffer; // @offset $30
    FWidth: Integer; // @offset $34
    FHeight: Integer; // @offset $38
  private
    FCubeMapRotIdx: Integer; // @offset $3C
    FCubeMapZNear: Single; // @offset $40
    FCubeMapZFar: Single; // @offset $44
    FCubeMapTranslation: TAffineVector; // @offset $48
    FCreateTexture: Boolean; // @offset $54
  public
    procedure SetBeforeRender(const Value: TNotifyEvent); // @addr $4D2AE8
    function GetBeforeRender: TNotifyEvent; // @addr $4D2B04 @ida "void __usercall $name(void *Self@<eax>, TNotifyEvent *Result@<edx>);"
    procedure SetPostRender(const Value: TNotifyEvent); // @addr $4D2B1C
    function GetPostRender: TNotifyEvent; // @addr $4D2B38 @ida "void __usercall $name(void *Self@<eax>, TNotifyEvent *Result@<edx>);"
    procedure SetAfterRender(const Value: TNotifyEvent); // @addr $4D2B50
    function GetAfterRender: TNotifyEvent; // @addr $4D2B6C @ida "void __usercall $name(void *Self@<eax>, TNotifyEvent *Result@<edx>);"
    procedure SetCamera(Value: TOSWCamera); // @addr $4D2B84
    function GetCamera: TOSWCamera; // @addr $4D2B90
    procedure SetBuffer(Value: TOSWSceneBuffer); // @addr $4D2B9C
    procedure SetWidth(Value: Integer); // @addr $4D2BC4
    procedure SetHeight(Value: Integer); // @addr $4D2BE8
    procedure SetupCubeMapCamera(Sender: TObject); // @unbound
    procedure DoOnPrepareOSWContext(Sender: TObject); // @addr $4D2BA8
    procedure PrepareOSWContext; virtual; // @addr $4D2BB0 @slot $30
    procedure DoBufferChange(Sender: TObject); virtual; // @addr $4D2BB4 @slot $34
    procedure DoBufferStructuralChange(Sender: TObject); virtual; // @addr $4D2BB8 @slot $38
  public
    constructor Create(AOwner: TComponent); override; // @addr $4D29AC @slot $2C
    destructor Destroy; override; // @addr $4D2A40
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $4D2A70 @slot $10
    procedure Render(BaseObject: TOSWBaseSceneObject); virtual; abstract; // @slot $3C
    procedure CopyToTexture(Texture: TOSWTexture); overload; virtual; // @addr $4D2AA4 @slot $40
    procedure CopyToTexture(Texture: TOSWTexture; X, Y, Width, Height, DestX, DestY: Integer); overload; // @addr $4D2ABC @identity CopyRegionToTexture
  published
    property Camera: TOSWCamera read GetCamera write SetCamera;
    property Width: Integer read FWidth write SetWidth default 256;
    property Height: Integer read FHeight write SetHeight default 256;
    property BeforeRender: TNotifyEvent read GetBeforeRender write SetBeforeRender;
    property PostRender: TNotifyEvent read GetPostRender write SetPostRender;
    property AfterRender: TNotifyEvent read GetAfterRender write SetAfterRender;
    property Buffer: TOSWSceneBuffer read FBuffer write SetBuffer;
  public
    procedure RenderCubeMapTextures(Texture: TOSWTexture; ZNear, ZFar: Single); // @unbound
  end;

  TOSWMemoryViewer = class(TOSWNonVisualViewer) // @size $5C
  protected
    FBufferCount: Integer; // @offset $58
  public
    procedure SetBufferCount(Value: Integer); // @addr $4D2CF8
    procedure InstantiateRenderingContext; // @addr $4D2C60
    procedure Render(BaseObject: TOSWBaseSceneObject); override; // @addr $4D2C90 @slot $3C
    procedure RenderToFBO(Texture: TOSWTexture; Framebuffer: TOSWFBOHandle; BaseObject: TOSWBaseSceneObject); // @addr $4D2CBC
    constructor Create(AOwner: TComponent); override; // @addr $4D2C0C @slot $2C
  published
    property BufferCount: Integer read FBufferCount write SetBufferCount default 1;
  end;

  EOpenGLError = class(Exception) // @size $0C
  end;

const
  cTLightStyle: array[TLightStyle] of AnsiString = ('lsSpot', 'lsOmni', 'lsParallel'); // @addr $8F4DC8 @indirect $8FC544
  cTOSWObjectStyle: array[TOSWObjectStyle] of AnsiString = ('osDirectDraw', 'osDoesTemperWithColorsOrFaceWinding', 'osIgnoreDepthBuffer', 'osNoVisibilityCulling', 'osParentMatrix', 'osIdentityChild'); // @addr $8F4DD4 @indirect $8FBC84

procedure RegisterInfoForm(InfoForm: TInvokeInfoForm); // @unbound
procedure RegisterOSWBaseSceneObjectNameChangeEvent(Event: TNotifyEvent); // @unbound
procedure DeRegisterOSWBaseSceneObjectNameChangeEvent(Event: TNotifyEvent); // @unbound
procedure RegisterOSWBehaviourNameChangeEvent(Event: TNotifyEvent); // @unbound
procedure DeRegisterOSWBehaviourNameChangeEvent(Event: TNotifyEvent); // @unbound
procedure InvokeInfoForm(Buffer: TOSWSceneBuffer; Modal: Boolean); // @unbound
procedure AxesBuildList(var RCI: TRenderContextInfo; Pattern: Word; AxisLength: Single); // @addr $4C94A8

implementation

// @unit-initialization $4D2D80
// @unit-finalization $4D2D24

uses OSWApplicationFileIO, OSWXOpenGL, OSWOpenGL, OSWStrings{$IFDEF FPC}{$IFNDEF LINUX}, XPortSettings{$ENDIF}{$ENDIF};

var
  vInfoForm: TInvokeInfoForm = nil; // @unbound
  PerformanceCounterFrequency: Int64; // @addr $902E8C
  OnSceneObjectNameChange: TNotifyEvent; // @addr $902E94
  OnBehaviourNameChanged: TNotifyEvent; // @addr $902E9C
  vCachedLimitsContext: TOSWContext = nil;
  vCachedMaxLights: Integer = 0;
  vCachedGreenBits: Cardinal = 0;
  {$IFDEF FPC}{$IFNDEF LINUX}
  gCameraProgressOverrideActive: Boolean = False;
  gCameraProgressOverrideTimes: TProgressTimes;
  {$ENDIF}{$ENDIF}

procedure EnsureCachedContextLimits;
var
  Ctx: TOSWContext;
begin
  Ctx := CurrentOSWContext;
  if (Ctx <> vCachedLimitsContext) or (vCachedMaxLights <= 0) then
  begin
    vCachedMaxLights := 8;
    vCachedGreenBits := 8;
    glGetIntegerv($0D31, @vCachedMaxLights);
    glGetIntegerv($0D54, @vCachedGreenBits);
    vCachedLimitsContext := Ctx;
  end;
end;


type
  TSceneObjectConstructor = class of TOSWBaseSceneObject;

const
  GL_LIGHT0 = $4000;
  GL_AMBIENT = $1200;
  GL_DIFFUSE = $1201;
  GL_SPECULAR = $1202;
  GL_POSITION = $1203;
  GL_SPOT_DIRECTION = $1204;
  GL_SPOT_EXPONENT = $1205;
  GL_SPOT_CUTOFF = $1206;
  GL_CONSTANT_ATTENUATION = $1207;
  GL_LINEAR_ATTENUATION = $1208;
  GL_QUADRATIC_ATTENUATION = $1209;
  GL_DEPTH_BUFFER_BIT = $0100;
  GL_STENCIL_BUFFER_BIT = $0400;
  GL_COLOR_BUFFER_BIT = $4000;
  GL_MODELVIEW = $1700;
  GL_PROJECTION = $1701;

{ @routine $4C94A8 AxesBuildList }
procedure AxesBuildList(var RCI: TRenderContextInfo; Pattern: Word; AxisLength: Single);
var
  Width: Single;
  StippleFactor: Integer;
  StipplePattern: Word;
  BlendSource: TBlendFunction;
  BlendDestination: TDstBlendFunction;
  LightingEnabled, StippleEnabled, BlendEnabled: Boolean;
begin
  LightingEnabled := stLighting in RCI.States.EnabledStates;
  StippleEnabled := stLineStipple in RCI.States.EnabledStates;
  BlendEnabled := stBlend in RCI.States.EnabledStates;
  RCI.States.UnSetGLState(stLighting);
  RCI.States.SetGLState(stLineStipple);
  if not RCI.IgnoreBlendingRequests then
  begin
    RCI.States.SetGLState(stBlend);
    BlendSource := RCI.States.BlendSourceAlpha;
    BlendDestination := RCI.States.BlendDestinationAlpha;
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  end;
  Width := RCI.States.LineWidth;
  StippleFactor := RCI.States.LineStippleFactor;
  StipplePattern := RCI.States.LineStipplePattern;
  RCI.States.SetLineWidth(1);
  RCI.States.SetLineStippleFactor(1);
  RCI.States.SetLineStipplePattern(Pattern);
  glBegin(1);
  glColor3f(0.5, 0, 0);
  glVertex3f(0, 0, 0);
  glVertex3f(-AxisLength, 0, 0);
  glColor3f(1, 0, 0);
  glVertex3f(0, 0, 0);
  glVertex3f(AxisLength, 0, 0);
  glColor3f(0, 0.5, 0);
  glVertex3f(0, 0, 0);
  glVertex3f(0, -AxisLength, 0);
  glColor3f(0, 1, 0);
  glVertex3f(0, 0, 0);
  glVertex3f(0, AxisLength, 0);
  glColor3f(0, 0, 0.5);
  glVertex3f(0, 0, 0);
  glVertex3f(0, 0, -AxisLength);
  glColor3f(0, 0, 1);
  glVertex3f(0, 0, 0);
  glVertex3f(0, 0, AxisLength);
  glEnd;
  RCI.States.SetLineStipplePattern(StipplePattern);
  RCI.States.SetLineStippleFactor(StippleFactor);
  RCI.States.SetLineWidth(Width);
  if not RCI.IgnoreBlendingRequests then
  begin
    RCI.States.SetGLState(stBlend, BlendEnabled);
    RCI.States.SetBlendFunc(BlendSource, BlendDestination);
  end;
  RCI.States.SetGLState(stLineStipple, StippleEnabled);
  RCI.States.SetGLState(stLighting, LightingEnabled);
  {$IFNDEF CPUX86_64}
  asm fclex end;
  {$ENDIF}
end;
{ @end $4C94A8 }

procedure RegisterInfoForm(InfoForm: TInvokeInfoForm);
begin
  vInfoForm := InfoForm;
end;

procedure InvokeInfoForm(Buffer: TOSWSceneBuffer; Modal: Boolean);
begin
  if Assigned(vInfoForm) then
    vInfoForm(Buffer, Modal)
  else
    OSWCrossPlatform.InformationDlg('InfoForm not available.');
end;

procedure RegisterOSWBaseSceneObjectNameChangeEvent(Event: TNotifyEvent);
begin
  OnSceneObjectNameChange := Event;
end;

procedure DeRegisterOSWBaseSceneObjectNameChangeEvent(Event: TNotifyEvent);
begin
  OnSceneObjectNameChange := nil;
end;

procedure RegisterOSWBehaviourNameChangeEvent(Event: TNotifyEvent);
begin
  OnBehaviourNameChanged := Event;
end;

procedure DeRegisterOSWBehaviourNameChangeEvent(Event: TNotifyEvent);
begin
  OnBehaviourNameChanged := nil;
end;

var
  vPickListSortFlag: TPickSortType;

constructor TOSWPickList.Create(SortType: TPickSortType);
begin
  vPickListSortFlag := SortType;
  inherited Create;
end;

function CompareFunction(Item1, Item2: TObject): Integer;
var
  Diff: Single;
begin
  Result := 0;
  case vPickListSortFlag of
    psName:
      Result := CompareText(TPickRecord(Item1).AObject.Name, TPickRecord(Item2).AObject.Name);
    psMinDepth:
      begin
        Diff := TPickRecord(Item1).ZMin - TPickRecord(Item2).ZMin;
        if Diff < 0 then Result := -1
        else if Diff > 0 then Result := 1
        else Result := 0;
      end;
    psMaxDepth:
      begin
        Diff := TPickRecord(Item1).ZMax - TPickRecord(Item2).ZMax;
        if Diff < 0 then Result := -1
        else if Diff > 0 then Result := 1
        else Result := 0;
      end;
  end;
end;

procedure TOSWPickList.AddHit(Obj: TOSWBaseSceneObject; const SubObj: TPickSubObjects; ZMin, ZMax: Single);
var
  Pick: TPickRecord;
begin
  Pick := TPickRecord.Create;
  Pick.AObject := Obj;
  Pick.SubObjects := SubObj;
  Pick.ZMin := ZMin;
  Pick.ZMax := ZMax;
  Add(Pick);
  if vPickListSortFlag <> psDefault then
    Sort(CompareFunction);
end;

procedure TOSWPickList.Clear;
begin
  DoClean;
  inherited Clear;
end;

function TOSWPickList.FindObject(AObject: TOSWBaseSceneObject): Integer;
var
  I: Integer;
begin
  Result := -1;
  if Assigned(AObject) then
    for I := 0 to Count - 1 do
      if Hit[I] = AObject then
      begin
        Result := I;
        Break;
      end;
end;

function TOSWPickList.GetFar(Index: Integer): Single;
begin
  Result := TPickRecord(Get(Index)).ZMax;
end;

function TOSWPickList.GetHit(Index: Integer): TOSWBaseSceneObject;
begin
  Result := TPickRecord(Get(Index)).AObject;
end;

function TOSWPickList.GetNear(Index: Integer): Single;
begin
  Result := TPickRecord(Get(Index)).ZMin;
end;

function TOSWPickList.GetSubObjects(Index: Integer): TPickSubObjects;
begin
  Result := TPickRecord(Get(Index)).SubObjects;
end;

{ @routine $4C96D4 TOSWBaseSceneObject_DestroyAbsoluteMatrix }
procedure TOSWBaseSceneObject.DestroyAbsoluteMatrix;
begin
  if not (osIdentityMatrix in ObjectStyle) then
    FreeMem(FAbsoluteMatrix, 2 * SizeOf(TMatrix));
  FAbsoluteMatrix := nil;
  FInverseAbsoluteMatrix := nil;
end;
{ @end $4C96D4 }

procedure TOSWBaseSceneObject.AllocateAbsoluteMatrix;
begin
  if FAbsoluteMatrix = nil then
  begin
    if osIdentityMatrix in ObjectStyle then
    begin
      if (FParent = nil) or {$IFDEF FPC}(FParent.ClassType = TOSWSceneRootObject){$ELSE}FParent.IsSceneRootObject{$ENDIF} then
      begin
        Exclude(ObjectStyle, osIdentityMatrix);
        GetMem(FAbsoluteMatrix, 2 * SizeOf(TMatrix));
        FInverseAbsoluteMatrix := PMatrix(PAnsiChar(FAbsoluteMatrix) + SizeOf(TMatrix));
      end
      else
      begin
        FAbsoluteMatrix := FParent.AbsoluteMatrixAsAddress;
        FInverseAbsoluteMatrix := FParent.InvAbsoluteMatrixAsAddress;
      end;
    end
    else
    begin
      GetMem(FAbsoluteMatrix, 2 * SizeOf(TMatrix));
      FInverseAbsoluteMatrix := PMatrix(PAnsiChar(FAbsoluteMatrix) + SizeOf(TMatrix));
    end;
  end;
end;

{ @routine $4C96F4 TOSWBaseSceneObject_Create }
constructor TOSWBaseSceneObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FChildren := nil;
  ObjectStyle := [];
  FChanges := [ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure];
  FPosition := TOSWCoordinates.CreateInitialized(Self, NullHmgPoint, csPoint);
  FRotation := TOSWCoordinates.CreateInitialized(Self, NullHmgVector, csVector);
  FDirection := TOSWCoordinates.CreateInitialized(Self, ZHmgVector, csVector);
  FUp := TOSWCoordinates.CreateInitialized(Self, YHmgVector, csVector);
  FScale := TOSWCoordinates.CreateInitialized(Self, XYZHmgVector, csVector);
  GetMem(FMatrix, SizeOf(TMatrix));
  FMatrix^ := IdentityHmgMatrix;
  FVisible := True;
  FObjectsSorting := osInherited;
  FVisibilityCulling := vcInherited;
  FSpatialData := nil;
  FTagFloat := 0;
end;
{ @end $4C96F4 }

constructor TOSWBaseSceneObject.CreateAsChild(aParentOwner : TOSWBaseSceneObject);
begin
   Create(aParentOwner);
   aParentOwner.AddChild(Self);
end;

{ @routine $4C980C TOSWBaseSceneObject_Destroy }
destructor TOSWBaseSceneObject.Destroy;
begin
  DeleteChildCameras;
  FreeMem(FMatrix, SizeOf(TMatrix));
  DestroyAbsoluteMatrix;
  FEffects.Free;
  FBehaviours.Free;
  FListHandle.Free;
  FPosition.Free;
  FRotation.Free;
  FDirection.Free;
  FUp.Free;
  FScale.Free;
  if Assigned(FParent) then
    FParent.Remove(Self, False);
  if Assigned(FChildren) then
  begin
    DeleteChildren;
    FChildren.Free;
  end;
  inherited Destroy;
end;
{ @end $4C980C }

{ @routine $4C9928 TOSWBaseSceneObject_GetHandle }
function TOSWBaseSceneObject.GetHandle(var RCI: TRenderContextInfo): Cardinal;

  // @nested $4C98B8 DoBuild
  procedure DoBuild(var Context: TRenderContextInfo); // @addr $4C98B8
  const
    GL_COMPILE = $1300;
  begin
    if FListHandle.Handle = 0 then
      FListHandle.AllocateHandle;
    glNewList(FListHandle.Handle, GL_COMPILE);
    try
      BuildList(Context);
    finally
      glEndList;
    end;
  end;

begin
  if Assigned(FListHandle) then
    Result := FListHandle.Handle
  else
    Result := 0;
  if (Result = 0) or (ocStructure in FChanges) then
  begin
    ClearStructureChanged;
    if not Assigned(FListHandle) then
      FListHandle := TOSWListHandle.Create;
    DoBuild(RCI);
    Result := FListHandle.Handle;
  end;
end;
{ @end $4C9928 }

{ @routine $4C998C TOSWBaseSceneObject_ListHandleAllocated }
function TOSWBaseSceneObject.ListHandleAllocated: Boolean;
begin
  Result := Assigned(FListHandle) and (FListHandle.Handle <> 0) and not (ocStructure in FChanges);
end;
{ @end $4C998C }

{ @routine $4C99A8 TOSWBaseSceneObject_DestroyHandle }
procedure TOSWBaseSceneObject.DestroyHandle;
begin
  if Assigned(FListHandle) then
    FListHandle.DestroyHandle;
end;
{ @end $4C99A8 }

{ @routine $4C99B8 TOSWBaseSceneObject_DestroyHandles }
procedure TOSWBaseSceneObject.DestroyHandles;
var
  I: Integer;
begin
  for I := 0 to GetCount - 1 do
    Get(I).DestroyHandles;
  DestroyHandle;
end;
{ @end $4C99B8 }

{ @routine $4C99EC TOSWBaseSceneObject_Blended }
function TOSWBaseSceneObject.Blended: Boolean;
begin
  Result := False;
end;
{ @end $4C99EC }

{ @routine $4C99F0 TOSWBaseSceneObject_BeginUpdate }
procedure TOSWBaseSceneObject.BeginUpdate;
begin
  Inc(FUpdateCount);
end;
{ @end $4C99F0 }

{ @routine $4C99F4 TOSWBaseSceneObject_EndUpdate }
procedure TOSWBaseSceneObject.EndUpdate;
begin
  if FUpdateCount > 0 then
  begin
    Dec(FUpdateCount);
    if FUpdateCount = 0 then
      NotifyChange(Self);
  end;
end;
{ @end $4C99F4 }

{ @routine $4C9A0C TOSWBaseSceneObject_BuildList }
procedure TOSWBaseSceneObject.BuildList(var RCI: TRenderContextInfo);
begin
end;
{ @end $4C9A0C }

{ @routine $4C9A10 TOSWBaseSceneObject_DeleteChildCameras }
procedure TOSWBaseSceneObject.DeleteChildCameras;
var
  I: Integer;
  Child: TOSWBaseSceneObject;
begin
  I := 0;
  if Assigned(FChildren) then
    while I < FChildren.Count do
    begin
      Child := TOSWBaseSceneObject(FChildren.List^[I]);
      Child.DeleteChildCameras;
      if Child is TOSWCamera then
      begin
        Remove(Child, True);
        Child.Free;
      end
      else
        Inc(I);
    end;
end;
{ @end $4C9A10 }

{ @routine $4C9A64 TOSWBaseSceneObject_DeleteChildren }
procedure TOSWBaseSceneObject.DeleteChildren;
var
  Child: TOSWBaseSceneObject;
begin
  DeleteChildCameras;
  if Assigned(Scene) then
    Scene.RemoveLights(Self);
  if Assigned(FChildren) then
    while FChildren.Count > 0 do
    begin
      Child := TOSWBaseSceneObject(FChildren.Pop);
      Child.FParent := nil;
      Child.Free;
    end;
end;
{ @end $4C9A64 }

{ @routine $4C9AA4 TOSWBaseSceneObject_Loaded }
procedure TOSWBaseSceneObject.Loaded;
begin
  inherited Loaded;
  FPosition.SetCoordinate(3, 1);
  if Assigned(FBehaviours) then
    FBehaviours.Loaded;
  if Assigned(FEffects) then
    FEffects.Loaded;
end;
{ @end $4C9AA4 }

{ @routine $4C9AE0 TOSWBaseSceneObject_DefineProperties }
procedure TOSWBaseSceneObject.DefineProperties(Filer: TFiler);
begin
  inherited DefineProperties(Filer);
  Filer.DefineBinaryProperty('BehavioursData', ReadBehaviours, WriteBehaviours,
    Assigned(FBehaviours) and (FBehaviours.FCount > 0));
  Filer.DefineBinaryProperty('EffectsData', ReadEffects, WriteEffects,
    Assigned(FEffects) and (FEffects.FCount > 0));
end;
{ @end $4C9AE0 }

{ @routine $4C9B7C TOSWBaseSceneObject_WriteBehaviours }
procedure TOSWBaseSceneObject.WriteBehaviours(Stream: TStream);
var
  Filer: TWriter;
begin
  Filer := TWriter.Create(Stream, 16384);
  try
    Behaviours.WriteToFiler(Filer);
  finally
    Filer.Free;
  end;
end;
{ @end $4C9B7C }

{ @routine $4C9BD8 TOSWBaseSceneObject_ReadBehaviours }
procedure TOSWBaseSceneObject.ReadBehaviours(Stream: TStream);
var
  Filer: TReader;
begin
  Filer := TReader.Create(Stream, 16384);
  try
    Behaviours.ReadFromFiler(Filer);
  finally
    Filer.Free;
  end;
end;
{ @end $4C9BD8 }

{ @routine $4C9C34 TOSWBaseSceneObject_WriteEffects }
procedure TOSWBaseSceneObject.WriteEffects(Stream: TStream);
var
  Filer: TWriter;
begin
  Filer := TWriter.Create(Stream, 16384);
  try
    Effects.WriteToFiler(Filer);
  finally
    Filer.Free;
  end;
end;
{ @end $4C9C34 }

{ @routine $4C9C90 TOSWBaseSceneObject_ReadEffects }
procedure TOSWBaseSceneObject.ReadEffects(Stream: TStream);
var
  Filer: TReader;
begin
  Filer := TReader.Create(Stream, 16384);
  try
    Effects.ReadFromFiler(Filer);
  finally
    Filer.Free;
  end;
end;
{ @end $4C9C90 }

procedure TOSWBaseSceneObject.WriteRotations(stream : TStream);
begin
   stream.Write(FRotation.AsAddress^, 3*SizeOf(Single));
end;

procedure TOSWBaseSceneObject.ReadRotations(stream : TStream);
begin
   stream.Read(FRotation.AsAddress^, 3*SizeOf(Single));
end;

{ @routine $4C9CEC TOSWBaseSceneObject_DrawAxes }
procedure TOSWBaseSceneObject.DrawAxes(var RCI: TRenderContextInfo; Pattern: Word);
begin
  AxesBuildList(RCI, Pattern, Scene.CurrentBuffer.Camera.DepthOfView / GetAbsoluteScale[0]);
end;
{ @end $4C9CEC }

{ @routine $4C9D30 TOSWBaseSceneObject_GetChildren }
procedure TOSWBaseSceneObject.GetChildren(AProc: TGetChildProc; Root: TComponent);
var
  I: Integer;
begin
  if Assigned(FChildren) then
    for I := 0 to FChildren.Count - 1 do
      AProc(TComponent(FChildren.List^[I]));
end;
{ @end $4C9D30 }

{ @routine $4C9D70 TOSWBaseSceneObject_Get }
function TOSWBaseSceneObject.Get(Index: Integer): TOSWBaseSceneObject;
begin
  if Assigned(FChildren) then
    {$IFDEF FPC}
    Result := TOSWBaseSceneObject(FChildren.List^[Index])
    {$ELSE}
    Result := TOSWBaseSceneObject(FChildren[Index])
    {$ENDIF}
  else
    Result := nil;
end;
{ @end $4C9D70 }

{ @routine $4C9D90 TOSWBaseSceneObject_GetCount }
function TOSWBaseSceneObject.GetCount: Integer;
begin
  if Assigned(FChildren) then
    Result := FChildren.Count
  else
    Result := 0;
end;
{ @end $4C9D90 }

{ @routine $4C9DA0 TOSWBaseSceneObject_RecAbsoluteMatrixChanged }
procedure TOSWBaseSceneObject.RecAbsoluteMatrixChanged;
var
  I: Integer;
  List: PPointerObjectList;
  Flags: TObjectChanges;
begin
  Flags := [ocAbsoluteMatrix, ocInvAbsoluteMatrix];
  if Flags * FChanges <> Flags then
    FChanges := FChanges + Flags;
  if Assigned(FChildren) then
  begin
    List := FChildren.List;
    for I := 0 to FChildren.Count - 1 do
      TOSWBaseSceneObject(List^[I]).RecAbsoluteMatrixChanged;
  end;
end;
{ @end $4C9DA0 }

{ @routine $4C9DE8 TOSWBaseSceneObject_GetUseIdentityMatrix }
function TOSWBaseSceneObject.GetUseIdentityMatrix: Boolean;
begin
  Result := osIdentityMatrix in ObjectStyle;
end;
{ @end $4C9DE8 }

{ @routine $4C9DF0 TOSWBaseSceneObject_SetUseIdentityMatrix }
procedure TOSWBaseSceneObject.SetUseIdentityMatrix(Value: Boolean);
begin
  if Value and not (osIdentityMatrix in ObjectStyle) then
  begin
    RecAbsoluteMatrixChanged;
    DestroyAbsoluteMatrix;
    Include(ObjectStyle, osIdentityMatrix);
  end
  else if not Value and (osIdentityMatrix in ObjectStyle) then
  begin
    RecAbsoluteMatrixChanged;
    DestroyAbsoluteMatrix;
    Exclude(ObjectStyle, osIdentityMatrix);
  end;
end;
{ @end $4C9DF0 }

procedure TOSWBaseSceneObject.SetChildrenUseIdentityMatrix(Value: Boolean);
var I: Integer;
begin
  if Assigned(FChildren) then
    for I := 0 to FChildren.Count - 1 do
      TOSWBaseSceneObject(FChildren.List^[I]).SetUseIdentityMatrix(Value);
end;

{ @routine $4C9E30 TOSWBaseSceneObject_GetUseNoChildrenRecTransformationChanged }
function TOSWBaseSceneObject.GetUseNoChildrenRecTransformationChanged: Boolean;
begin
  Result := osNoChildrenRecTransformationChanged in ObjectStyle;
end;
{ @end $4C9E30 }

{ @routine $4C9E38 TOSWBaseSceneObject_SetUseNoChildrenRecTransformationChanged }
procedure TOSWBaseSceneObject.SetUseNoChildrenRecTransformationChanged(const Val: Boolean);
begin
  if Val and not (osNoChildrenRecTransformationChanged in ObjectStyle) then
  begin
    Include(ObjectStyle, osNoChildrenRecTransformationChanged);
    RecAbsoluteMatrixChanged;
  end
  else if not Val and (osNoChildrenRecTransformationChanged in ObjectStyle) then
  begin
    Exclude(ObjectStyle, osNoChildrenRecTransformationChanged);
    RecAbsoluteMatrixChanged;
  end;
end;
{ @end $4C9E38 }

{ @routine $4C9E6C TOSWBaseSceneObject_GetOrCreateChildren }
function TOSWBaseSceneObject.GetOrCreateChildren: TPersistentObjectList;
begin
  if not Assigned(FChildren) then
    FChildren := TPersistentObjectList.Create;
  Result := FChildren;
end;
{ @end $4C9E6C }

{ @routine $4C9E8C TOSWBaseSceneObject_AddChild }
procedure TOSWBaseSceneObject.AddChild(Child: TOSWBaseSceneObject);
begin
  if Assigned(Scene) then
    Scene.AddLights(Child);
  if not Assigned(FChildren) then
    FChildren := TPersistentObjectList.Create;
  FChildren.Add(Child);
  Child.FParent := Self;
  Child.SetScene(Scene);
  TransformationChanged;
  Child.TransformationChanged;
end;
{ @end $4C9E8C }

{ @routine $4C9EE4 TOSWBaseSceneObject_AddNewChild }
function TOSWBaseSceneObject.AddNewChild(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject;
begin
  Result := TSceneObjectConstructor(ChildClass).Create(nil);
  AddChild(Result);
end;
{ @end $4C9EE4 }

{ @routine $4C9F04 TOSWBaseSceneObject_AddNewChildFirst }
function TOSWBaseSceneObject.AddNewChildFirst(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject;
begin
  Result := TSceneObjectConstructor(ChildClass).Create(nil);
  Insert(0, Result);
end;
{ @end $4C9F04 }

function TOSWBaseSceneObject.GetOrCreateBehaviour(aBehaviour:TOSWBehaviourClass) : TOSWBehaviour;
begin
  Result:=TOSWBehaviour(Behaviours.GetOrCreate(aBehaviour));
end;

function TOSWBaseSceneObject.AddNewBehaviour(aBehaviour:TOSWBehaviourClass) : TOSWBehaviour;
begin
  result:= aBehaviour.Create(Behaviours)
end;

function TOSWBaseSceneObject.GetOrCreateEffect(anEffect:TOSWObjectEffectClass) : TOSWObjectEffect;
begin
  Result:=TOSWObjectEffect(Effects.GetOrCreate(anEffect));
end;

function TOSWBaseSceneObject.AddNewEffect(anEffect:TOSWObjectEffectClass) : TOSWObjectEffect;
begin
  result:= anEffect.Create(Effects)
end;

{ @routine $4C9F24 TOSWBaseSceneObject_RebuildMatrix }
procedure TOSWBaseSceneObject.RebuildMatrix;
begin
  if ocTransformation in FChanges then
  begin
    VectorScale(LeftVector, FScale.FCoords[0], FMatrix^[0]);
    VectorScale(FUp.FCoords, FScale.FCoords[1], FMatrix^[1]);
    VectorScale(FDirection.FCoords, FScale.FCoords[2], FMatrix^[2]);
    SetVector(FMatrix^[3], FPosition.FCoords);
    Exclude(FChanges, ocTransformation);
    Include(FChanges, ocAbsoluteMatrix);
    Include(FChanges, ocInvAbsoluteMatrix);
  end;
end;
{ @end $4C9F24 }

{ @routine $4C9FA0 TOSWBaseSceneObject_BuildMatrix }
function TOSWBaseSceneObject.BuildMatrix(Unscale, Unrotate, Unposition: Boolean): TMatrix;
var
  Scale, Position, Direction, Up, Right: TVector;
begin
  if Unscale then
    Scale := XYZHmgVector
  else
    Scale := FScale.FCoords;
  if Unposition then
    Position := NullHmgPoint
  else
    Position := FPosition.FCoords;
  if Unrotate then
  begin
    Direction := ZHmgVector;
    Up := YHmgVector;
  end
  else
  begin
    Direction := FDirection.FCoords;
    Up := FUp.FCoords;
  end;
  Right := VectorCrossProduct(Up, Direction);
  VectorScale(Right, Scale[0], Result[0]);
  VectorScale(Up, Scale[1], Result[1]);
  VectorScale(Direction, Scale[2], Result[2]);
  SetVector(Result[3], Position);
end;
{ @end $4C9FA0 }

{ @routine $4CA08C TOSWBaseSceneObject_BuildAbsoluteMatrix }
function TOSWBaseSceneObject.BuildAbsoluteMatrix(Unscale, Unrotate, Unposition: Boolean): TMatrix;
begin
  if Assigned(FParent) and {$IFDEF FPC}(FParent.ClassType <> TOSWSceneRootObject){$ELSE}not FParent.IsSceneRootObject{$ENDIF} then
    MatrixMultiply(BuildMatrix(Unscale, Unrotate, Unposition),
      FParent.BuildAbsoluteMatrix(Unscale, Unrotate, Unposition), Result)
  else
    Result := BuildMatrix(Unscale, Unrotate, Unposition);
end;
{ @end $4CA08C }

{ @routine $4CA110 TOSWBaseSceneObject_ForceLocalMatrix }
procedure TOSWBaseSceneObject.ForceLocalMatrix(const Value: TMatrix);
begin
  FMatrix^ := Value;
  Exclude(FChanges, ocTransformation);
  Include(FChanges, ocAbsoluteMatrix);
  Include(FChanges, ocInvAbsoluteMatrix);
end;
{ @end $4CA110 }

procedure TOSWBaseSceneObject.ForceAbsoluteMatrix(const Value: TMatrix);
begin
  if osIdentityMatrix in ObjectStyle then
    SetUseIdentityMatrix(False)
  else
    RecAbsoluteMatrixChanged;
  if FAbsoluteMatrix = nil then
  begin
    GetMem(FAbsoluteMatrix, 2 * SizeOf(TMatrix));
    FInverseAbsoluteMatrix := PMatrix(PAnsiChar(FAbsoluteMatrix) + SizeOf(TMatrix));
  end;
  System.Move(Value, FAbsoluteMatrix^, SizeOf(Value));
  Exclude(FChanges, ocAbsoluteMatrix);
end;

{ @routine $4CA134 TOSWBaseSceneObject_AbsoluteMatrix }
function TOSWBaseSceneObject.AbsoluteMatrix: TMatrix;
begin
  Result := AbsoluteMatrixAsAddress^;
end;
{ @end $4CA134 }

{ @routine $4CA154 TOSWBaseSceneObject_AbsoluteMatrixAsAddress }
function TOSWBaseSceneObject.AbsoluteMatrixAsAddress: PMatrix;
begin
  if ocAbsoluteMatrix in FChanges then
  begin
    RebuildMatrix;
    if osIdentityMatrix in ObjectStyle then
      FAbsoluteMatrix := FParent.AbsoluteMatrixAsAddress
    else
    begin
      if not Assigned(FAbsoluteMatrix) then
      begin
        GetMem(FAbsoluteMatrix, SizeOf(TMatrix) * 2);
        FInverseAbsoluteMatrix := PMatrix(PAnsiChar(FAbsoluteMatrix) + SizeOf(TMatrix));
      end;
      if Assigned(FParent) and {$IFDEF FPC}(FParent.ClassType <> TOSWSceneRootObject){$ELSE}not FParent.IsSceneRootObject{$ENDIF} then
        MatrixMultiply(FMatrix^, FParent.AbsoluteMatrixAsAddress^, FAbsoluteMatrix^)
      else
        FAbsoluteMatrix^ := FMatrix^;
    end;
    Exclude(FChanges, ocAbsoluteMatrix);
    Include(FChanges, ocInvAbsoluteMatrix);
  end;
  Result := FAbsoluteMatrix;
end;
{ @end $4CA154 }

function TOSWBaseSceneObject.UnscaleMatrix: TMatrix;
begin
  RebuildMatrix;
  Result := OSWGeometry.UnscaleMatrix(FMatrix^, FScale.GetAsAffineVector);
end;

{ @routine $4CA1E0 TOSWBaseSceneObject_UnscaleAbsoluteMatrix }
function TOSWBaseSceneObject.UnscaleAbsoluteMatrix: TMatrix;
begin
  Result := OSWGeometry.UnScaleMatrix(AbsoluteMatrixAsAddress^, AffineVectorMake(GetAbsoluteScale));
end;
{ @end $4CA1E0 }

{ @routine $4CA218 TOSWBaseSceneObject_GetAbsoluteScale }
function TOSWBaseSceneObject.GetAbsoluteScale: TVector;
{$IFDEF FPC}
var
  P: TOSWBaseSceneObject;
begin
  Result := FScale.FCoords;
  P := FParent;
  while (P <> nil) and (P.ClassType <> TOSWSceneRootObject) do
  begin
    Result[0] := Result[0] * P.FScale.FCoords[0];
    Result[1] := Result[1] * P.FScale.FCoords[1];
    Result[2] := Result[2] * P.FScale.FCoords[2];
    Result[3] := Result[3] * P.FScale.FCoords[3];
    P := P.FParent;
  end;
end;
{$ELSE}
begin
  SetVector(Result, FScale.FCoords);
  if Assigned(FParent) and not FParent.IsSceneRootObject then
    ScaleVector(Result, FParent.GetAbsoluteScale);
end;
{$ENDIF}
{ @end $4CA218 }

{ @routine $4CA25C TOSWBaseSceneObject_InvAbsoluteMatrix }
function TOSWBaseSceneObject.InvAbsoluteMatrix: TMatrix;
begin
  Result := InvAbsoluteMatrixAsAddress^;
end;
{ @end $4CA25C }

{ @routine $4CA27C TOSWBaseSceneObject_InvAbsoluteMatrixAsAddress }
function TOSWBaseSceneObject.InvAbsoluteMatrixAsAddress: PMatrix;
begin
  if ocInvAbsoluteMatrix in FChanges then
  begin
    if osIdentityMatrix in ObjectStyle then
      FInverseAbsoluteMatrix := FParent.InvAbsoluteMatrixAsAddress
    else if VectorEquals(FScale.FCoords, XYZHmgVector) then
    begin
      if not Assigned(FAbsoluteMatrix) then
      begin
        GetMem(FAbsoluteMatrix, SizeOf(TMatrix) * 2);
        FInverseAbsoluteMatrix := PMatrix(PAnsiChar(FAbsoluteMatrix) + SizeOf(TMatrix));
      end;
      RebuildMatrix;
      if Assigned(FParent) then
        FInverseAbsoluteMatrix^ := MatrixMultiply(FParent.InvAbsoluteMatrixAsAddress^,
          AnglePreservingMatrixInvert(FMatrix^))
      else
        FInverseAbsoluteMatrix^ := AnglePreservingMatrixInvert(FMatrix^);
    end
    else
    begin
      FInverseAbsoluteMatrix^ := AbsoluteMatrixAsAddress^;
      InvertMatrix(FInverseAbsoluteMatrix^);
    end;
    Exclude(FChanges, ocInvAbsoluteMatrix);
  end;
  Result := FInverseAbsoluteMatrix;
end;
{ @end $4CA27C }

{ @routine $4CA360 TOSWBaseSceneObject_GetAbsoluteDirection }
function TOSWBaseSceneObject.GetAbsoluteDirection: TVector;
begin
  Result := VectorNormalize(AbsoluteMatrixAsAddress^[2]);
end;
{ @end $4CA360 }

{ @routine $4CA37C TOSWBaseSceneObject_SetAbsoluteDirection }
procedure TOSWBaseSceneObject.SetAbsoluteDirection(const Value: TVector);
begin
  if Assigned(FParent) then
    FDirection.SetAsVector(FParent.AbsoluteToLocal(Value))
  else
    FDirection.SetAsVector(Value);
end;
{ @end $4CA37C }

{ @routine $4CA3B8 TOSWBaseSceneObject_GetAbsoluteUp }
function TOSWBaseSceneObject.GetAbsoluteUp: TVector;
begin
  Result := VectorNormalize(AbsoluteMatrixAsAddress^[1]);
end;
{ @end $4CA3B8 }

{ @routine $4CA3D4 TOSWBaseSceneObject_SetAbsoluteUp }
procedure TOSWBaseSceneObject.SetAbsoluteUp(const Value: TVector);
begin
  if Assigned(FParent) then
    FUp.SetAsVector(FParent.AbsoluteToLocal(Value))
  else
    FUp.SetAsVector(Value);
end;
{ @end $4CA3D4 }

{ @routine $4CA410 TOSWBaseSceneObject_AbsoluteRight }
function TOSWBaseSceneObject.AbsoluteRight: TVector;
begin
  Result := VectorNormalize(AbsoluteMatrixAsAddress^[0]);
end;
{ @end $4CA410 }

{ @routine $4CA428 TOSWBaseSceneObject_GetAbsolutePosition }
function TOSWBaseSceneObject.GetAbsolutePosition: TVector;
begin
  Result := AbsoluteMatrixAsAddress^[3];
end;
{ @end $4CA428 }

{ @routine $4CA444 TOSWBaseSceneObject_SetAbsolutePosition }
procedure TOSWBaseSceneObject.SetAbsolutePosition(const Value: TVector);
begin
  if Assigned(FParent) then
    FPosition.SetAsVector(FParent.AbsoluteToLocal(Value))
  else
    FPosition.SetAsVector(Value);
end;
{ @end $4CA444 }

{ @routine $4CA480 TOSWBaseSceneObject_AbsolutePositionAsAddress }
function TOSWBaseSceneObject.AbsolutePositionAsAddress: PVector4f;
begin
  {$IFDEF FPC}
  if not (ocAbsoluteMatrix in FChanges) then
    Result := @FAbsoluteMatrix^[3]
  else
    Result := @AbsoluteMatrixAsAddress^[3];
  {$ELSE}
  Result := @AbsoluteMatrixAsAddress^[3];
  {$ENDIF}
end;
{ @end $4CA480 }

function TOSWBaseSceneObject.AbsoluteXVector : TVector;
begin
   AbsoluteMatrixAsAddress;
   SetVector(Result, PAffineVector(@FAbsoluteMatrix^[0])^, 0);
end;

{ @routine $4CA490 TOSWBaseSceneObject_AbsoluteYVector }
function TOSWBaseSceneObject.AbsoluteYVector: TVector;
begin
  AbsoluteMatrixAsAddress;
  SetVector(Result, PAffineVector(@FAbsoluteMatrix^[1])^, 0);
end;
{ @end $4CA490 }

{ @routine $4CA4B4 TOSWBaseSceneObject_AbsoluteZVector }
function TOSWBaseSceneObject.AbsoluteZVector: TVector;
begin
  AbsoluteMatrixAsAddress;
  SetVector(Result, PAffineVector(@FAbsoluteMatrix^[2])^, 0);
end;
{ @end $4CA4B4 }

{ @routine $4CA4D8 TOSWBaseSceneObject_AbsoluteToLocal }
function TOSWBaseSceneObject.AbsoluteToLocal(const V: TVector): TVector;
begin
  Result := VectorTransform(V, InvAbsoluteMatrixAsAddress^);
end;
{ @end $4CA4D8 }

{ @routine $4CA4F8 TOSWBaseSceneObject_AbsoluteToLocalPoint }
function TOSWBaseSceneObject.AbsoluteToLocal(const Point: TAffineVector): TAffineVector; // @identity AbsoluteToLocalPoint
begin
  Result := VectorTransform(Point, InvAbsoluteMatrixAsAddress^);
end;
{ @end $4CA4F8 }

{ @routine $4CA518 TOSWBaseSceneObject_LocalToAbsolute }
function TOSWBaseSceneObject.LocalToAbsolute(const V: TVector): TVector;
begin
  Result := VectorTransform(V, AbsoluteMatrixAsAddress^);
end;
{ @end $4CA518 }

{ @routine $4CA538 TOSWBaseSceneObject_LocalToAbsolutePoint }
function TOSWBaseSceneObject.LocalToAbsolute(const Point: TAffineVector): TAffineVector; // @identity LocalToAbsolutePoint
begin
  Result := VectorTransform(Point, AbsoluteMatrixAsAddress^);
end;
{ @end $4CA538 }

{ @routine $4CA558 TOSWBaseSceneObject_Right }
function TOSWBaseSceneObject.Right: TVector;
begin
  Result := VectorCrossProduct(FDirection.FCoords, FUp.FCoords);
end;
{ @end $4CA558 }

{ @routine $4CA574 TOSWBaseSceneObject_LeftVector }
function TOSWBaseSceneObject.LeftVector: TVector;
begin
  Result := VectorCrossProduct(FUp.FCoords, FDirection.FCoords);
end;
{ @end $4CA574 }

{ @routine $4CA590 TOSWBaseSceneObject_BarycenterAbsolutePosition }
function TOSWBaseSceneObject.BarycenterAbsolutePosition: TVector;
begin
  Result := AbsolutePositionAsAddress^;
end;
{ @end $4CA590 }

{ @routine $4CA5AC TOSWBaseSceneObject_SqrDistanceTo }
function TOSWBaseSceneObject.SqrDistanceTo(Other: TOSWBaseSceneObject): Single;
begin
  if Assigned(Other) then
    Result := VectorDistance2(AbsolutePositionAsAddress^, Other.AbsolutePositionAsAddress^)
  else
    Result := 0;
end;
{ @end $4CA5AC }

{ @routine $4CA5E0 TOSWBaseSceneObject_SqrDistanceToPoint }
function TOSWBaseSceneObject.SqrDistanceTo(const Point: TVector): Single; // @identity SqrDistanceToPoint
begin
  Result := VectorDistance2(Point, AbsolutePositionAsAddress^);
end;
{ @end $4CA5E0 }

{ @routine $4CA604 TOSWBaseSceneObject_DistanceTo }
function TOSWBaseSceneObject.DistanceTo(Other: TOSWBaseSceneObject): Single;
begin
  if Assigned(Other) then
    Result := VectorDistance(AbsolutePositionAsAddress^, Other.AbsolutePositionAsAddress^)
  else
    Result := 0;
end;
{ @end $4CA604 }

function TOSWBaseSceneObject.DistanceTo(const Point: TVector): Single; // @identity DistanceToVector
begin
  Result := VectorDistance(AbsolutePositionAsAddress^, Point);
end;

{ @routine $4CA638 TOSWBaseSceneObject_BarycenterSqrDistanceTo }
function TOSWBaseSceneObject.BarycenterSqrDistanceTo(const Point: TVector): Single;
var
  Position: TVector;
begin
  Position := BarycenterAbsolutePosition;
  Result := VectorDistance2(Position, Point);
end;
{ @end $4CA638 }

{ @routine $4CA664 TOSWBaseSceneObject_AxisAlignedDimensions }
function TOSWBaseSceneObject.AxisAlignedDimensions: TVector;
begin
  Result := AxisAlignedDimensionsUnscaled;
  ScaleVector(Result, GetAbsoluteScale);
end;
{ @end $4CA664 }

{ @routine $4CA690 TOSWBaseSceneObject_AxisAlignedDimensionsUnscaled }
function TOSWBaseSceneObject.AxisAlignedDimensionsUnscaled: TVector;
begin
  Result[0] := 0.5;
  Result[1] := 0.5;
  Result[2] := 0.5;
  Result[3] := 0;
end;
{ @end $4CA690 }

{ @routine $4CA6AC TOSWBaseSceneObject_AxisAlignedBoundingBox }
function TOSWBaseSceneObject.AxisAlignedBoundingBox: TAABB;
var
  ChildBounds: TAABB;
  I: Integer;
  Child: TOSWBaseSceneObject;
begin
  SetAABB(Result, AxisAlignedDimensionsUnscaled);
  if Assigned(FChildren) then
    for I := 0 to FChildren.Count - 1 do
    begin
      Child := TOSWBaseSceneObject(FChildren.List^[I]);
      ChildBounds := Child.AxisAlignedBoundingBoxUnscaled;
      AABBTransform(ChildBounds, Child.GetMatrix);
      AddAABB(Result, ChildBounds);
    end;
  AABBScale(Result, FScale.GetAsAffineVector);
end;
{ @end $4CA6AC }

{ @routine $4CA740 TOSWBaseSceneObject_AxisAlignedBoundingBoxUnscaled }
function TOSWBaseSceneObject.AxisAlignedBoundingBoxUnscaled: TAABB;
var
  ChildBounds: TAABB;
  I: Integer;
begin
  SetAABB(Result, AxisAlignedDimensionsUnscaled);
  if Assigned(FChildren) then
    for I := 0 to FChildren.Count - 1 do
    begin
      ChildBounds := TOSWBaseSceneObject(FChildren.List^[I]).AxisAlignedBoundingBoxUnscaled;
      AABBTransform(ChildBounds, TOSWBaseSceneObject(FChildren.List^[I]).GetMatrix);
      AddAABB(Result, ChildBounds);
    end;
end;
{ @end $4CA740 }

function TOSWBaseSceneObject.BoundingBox : THmgBoundingBox;
begin
   Result:=AABBToBB(AxisAlignedBoundingBox);
end;

{ @routine $4CA7B8 TOSWBaseSceneObject_BoundingBoxUnscaled }
function TOSWBaseSceneObject.BoundingBoxUnscaled: THmgBoundingBox;
begin
  Result := AABBToBB(AxisAlignedBoundingBoxUnscaled);
end;
{ @end $4CA7B8 }

{ @routine $4CA7DC TOSWBaseSceneObject_BoundingSphereRadius }
function TOSWBaseSceneObject.BoundingSphereRadius: Single;
{$IFDEF FPC}
var
  D: TVector;
  SX, SY, SZ: Single;
  P: TOSWBaseSceneObject;
begin
  D := AxisAlignedDimensionsUnscaled;
  SX := FScale.FCoords[0];
  SY := FScale.FCoords[1];
  SZ := FScale.FCoords[2];
  P := FParent;
  while (P <> nil) and (P.ClassType <> TOSWSceneRootObject) do
  begin
    SX := SX * P.FScale.FCoords[0];
    SY := SY * P.FScale.FCoords[1];
    SZ := SZ * P.FScale.FCoords[2];
    P := P.FParent;
  end;
  D[0] := D[0] * SX;
  D[1] := D[1] * SY;
  D[2] := D[2] * SZ;
  Result := System.Sqrt(D[0] * D[0] + D[1] * D[1] + D[2] * D[2]);
end;
{$ELSE}
begin
  Result := VectorLength(AxisAlignedDimensions);
end;
{$ENDIF}
{ @end $4CA7DC }

{ @routine $4CA804 TOSWBaseSceneObject_BoundingSphereRadiusChilds }
function TOSWBaseSceneObject.BoundingSphereRadiusChilds: Single;
var
  I: Integer;
begin
  Result := VectorLength(AxisAlignedDimensions);
  if FChildren <> nil then
    for I := 0 to FChildren.Count - 1 do
      Result := Result + TOSWBaseSceneObject(FChildren.List^[I]).BoundingSphereRadiusChilds;
end;
{ @end $4CA804 }

{ @routine $4CA85C TOSWBaseSceneObject_BoundingSphereRadiusUnscaled }
function TOSWBaseSceneObject.BoundingSphereRadiusUnscaled: Single;
begin
  Result := VectorLength(AxisAlignedDimensionsUnscaled);
end;
{ @end $4CA85C }

{ @routine $4CA884 TOSWBaseSceneObject_PointInObject }
function TOSWBaseSceneObject.PointInObject(const Point: TVector): Boolean;
var
  LocalPoint, Dimensions: TVector;
begin
  Dimensions := AxisAlignedDimensions;
  LocalPoint := VectorTransform(Point, InvAbsoluteMatrix);
  Result := (Abs(LocalPoint[0] * FScale.FCoords[0]) <= Dimensions[0]) and
            (Abs(LocalPoint[1] * FScale.FCoords[1]) <= Dimensions[1]) and
            (Abs(LocalPoint[2] * FScale.FCoords[2]) <= Dimensions[2]);
end;
{ @end $4CA884 }

{ @routine $4CA8F4 TOSWBaseSceneObject_RayCastIntersect }
function TOSWBaseSceneObject.RayCastIntersect(const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector4f): Boolean;
var
  NearHit, FarHit, Center: TVector;
begin
  SetVector(Center, AbsolutePositionAsAddress^);
  if RayCastSphereIntersect(RayStart, RayVector, Center, BoundingSphereRadius, NearHit, FarHit) > 0 then
  begin
    Result := True;
    if Assigned(IntersectPoint) then
      SetVector(IntersectPoint^, NearHit);
    if Assigned(IntersectNormal) then
    begin
      SubtractVector(NearHit, Center);
      NormalizeVector(NearHit);
      SetVector(IntersectNormal^, NearHit);
    end;
  end
  else
    Result := False;
end;
{ @end $4CA8F4 }

{ @routine $4CA980 TOSWBaseSceneObject_GenerateSilhouette }
function TOSWBaseSceneObject.GenerateSilhouette(const silhouetteParameters : TOSWSilhouetteParameters) : TOSWSilhouette;
const
   cNbSegments = 21;
var
   i, j : Integer;
   d, r, vr, s, c, angleFactor : Single;
   sVec, tVec : TAffineVector;
begin
   r:=BoundingSphereRadiusUnscaled;
   d:=VectorLength(silhouetteParameters.SeenFrom);
   case silhouetteParameters.Style of
      ssOmni     : vr:=SphereVisibleRadius(d, r);
      ssParallel : vr:=r;
   else
      vr:=r;
   end;
   sVec:=VectorCrossProduct(silhouetteParameters.SeenFrom, XVector);
   if VectorLength(sVec)<1e-3 then
      sVec:=VectorCrossProduct(silhouetteParameters.SeenFrom, YVector);
   tVec:=VectorCrossProduct(silhouetteParameters.SeenFrom, sVec);
   NormalizeVector(sVec);
   NormalizeVector(tVec);
   Result:=TOSWSilhouette.Create;
   angleFactor:=(2*PI)/cNbSegments;
   vr:=vr*0.98;
   for i:=0 to cNbSegments-1 do begin
      OSWGeometry.SinCos(i*angleFactor, vr, s, c);
      Result.Vertices.AddPoint(VectorCombine(sVec, tVec, s, c));
      j:=(i+1) mod cNbSegments;
      Result.Indices.Add(i, j);
      if silhouetteParameters.CappingRequired then
         Result.CapIndices.Add(cNbSegments, i, j)
   end;
   if silhouetteParameters.CappingRequired then
      Result.Vertices.Add(NullHmgPoint);
end;
{ @end $4CA980 }

{ @routine $4CAB0C TOSWBaseSceneObject_ToString }
function TOSWBaseSceneObject.ToString: AnsiString;
begin
  Result := '';
end;
{ @end $4CAB0C }

{ @routine $4CAB18 TOSWBaseSceneObject_Assign }
procedure TOSWBaseSceneObject.Assign(Source: TPersistent);
var
  Child, NewChild: TOSWBaseSceneObject;
  I: Integer;
begin
  if Source is TOSWBaseSceneObject then
  begin
    DestroyHandles;
    with TOSWBaseSceneObject(Source) do
    begin
      Self.FVisible := FVisible;
      RebuildMatrix;
      Self.SetMatrix(FMatrix^);
      Self.FShowAxes := FShowAxes;
      Self.FObjectsSorting := FObjectsSorting;
      Self.FVisibilityCulling := FVisibilityCulling;
      Self.FRotation.Assign(FRotation);
      Self.DeleteChildren;
      Self.SetScene(Scene);
    end;
    if Scene <> nil then
      Scene.BeginUpdate;
    if TOSWBaseSceneObject(Source).FChildren <> nil then
      for I := 0 to TOSWBaseSceneObject(Source).FChildren.Count - 1 do
      begin
        Child := TOSWBaseSceneObject(TOSWBaseSceneObject(Source).FChildren.Get(I));
        NewChild := AddNewChild(TOSWSceneObjectClass(Child.ClassType));
        NewChild.Assign(Child);
      end;
    if Scene <> nil then
      Scene.EndUpdate;
    with TOSWBaseSceneObject(Source) do
    begin
      Self.FOnProgress := FOnProgress;
      Self.FOnTransformationChanged := FOnTransformationChanged;
      Self.FOnStructureChanged := FOnStructureChanged;
      if FBehaviours <> nil then
        Self.Behaviours.Assign(Behaviours)
      else
        OSWCrossPlatform.FreeAndNil(Self.FBehaviours);
      if FEffects <> nil then
        Self.Effects.Assign(Effects)
      else
        OSWCrossPlatform.FreeAndNil(Self.FEffects);
      Self.Tag := Tag;
      Self.FTagFloat := FTagFloat;
    end;
  end
  else
    inherited Assign(Source);
end;
{ @end $4CAB18 }

{ @routine $4CAC98 TOSWBaseSceneObject_IsUpdating }
function TOSWBaseSceneObject.IsUpdating: Boolean;
begin
  Result := FUpdateCount <> 0;
end;
{ @end $4CAC98 }

{ @routine $4CACA0 TOSWBaseSceneObject_GetParentComponent }
function TOSWBaseSceneObject.GetParentComponent: TComponent;
begin
  Result := FParent;
end;
{ @end $4CACA0 }

{ @routine $4CACA4 TOSWBaseSceneObject_HasParent }
function TOSWBaseSceneObject.HasParent: Boolean;
begin
  Result := Assigned(FParent);
end;
{ @end $4CACA4 }

{ @routine $4CACAC TOSWBaseSceneObject_Lift }
procedure TOSWBaseSceneObject.Lift(Distance: Single);
begin
  FPosition.AddScaledVector(Distance, FUp.FCoords);
  TransformationChanged;
end;
{ @end $4CACAC }

{ @routine $4CACD4 TOSWBaseSceneObject_Move }
procedure TOSWBaseSceneObject.Move(Distance: Single);
begin
  FPosition.AddScaledVector(Distance, FDirection.FCoords);
  TransformationChanged;
end;
{ @end $4CACD4 }

{ @routine $4CACFC TOSWBaseSceneObject_Slide }
procedure TOSWBaseSceneObject.Slide(Distance: Single);
begin
  FPosition.AddScaledVector(Distance, Right);
  TransformationChanged;
end;
{ @end $4CACFC }

{ @routine $4CAD30 TOSWBaseSceneObject_ResetRotations }
procedure TOSWBaseSceneObject.ResetRotations;
begin
  FillChar(FMatrix^, SizeOf(TMatrix), 0);
  FMatrix^[0][0] := FScale.FCoords[0];
  FMatrix^[1][1] := FScale.FCoords[1];
  FMatrix^[2][2] := FScale.FCoords[2];
  SetVector(FMatrix^[3], FPosition.FCoords);
  FRotation.FCoords := NullHmgPoint;
  FDirection.FCoords := ZHmgVector;
  FUp.FCoords := YHmgVector;
  TransformationChanged;
  Exclude(FChanges, ocTransformation);
end;
{ @end $4CAD30 }

{ @routine $4CADB4 TOSWBaseSceneObject_ResetAndPitchTurnRoll }
procedure TOSWBaseSceneObject.ResetAndPitchTurnRoll(DegX, DegY, DegZ: Single);
var
  M: TMatrix;
begin
  ResetRotations;
  M := CreateRotationMatrix(Right, DegX * cPIdiv180);
  FUp.FCoords := VectorTransform(FUp.FCoords, M);
  FUp.Normalize;
  FDirection.FCoords := VectorTransform(FDirection.FCoords, M);
  FDirection.Normalize;
  FRotation.FCoords[0] := NormalizeDegAngle(DegX);
  M := CreateRotationMatrix(FUp.FCoords, DegY * cPIdiv180);
  FUp.FCoords := VectorTransform(FUp.FCoords, M);
  FUp.Normalize;
  FDirection.FCoords := VectorTransform(FDirection.FCoords, M);
  FDirection.Normalize;
  FRotation.FCoords[1] := NormalizeDegAngle(DegY);
  M := CreateRotationMatrix(FDirection.FCoords, DegZ * cPIdiv180);
  FUp.FCoords := VectorTransform(FUp.FCoords, M);
  FUp.Normalize;
  FDirection.FCoords := VectorTransform(FDirection.FCoords, M);
  FDirection.Normalize;
  FRotation.FCoords[2] := NormalizeDegAngle(DegZ);
  TransformationChanged;
end;
{ @end $4CADB4 }

{ @routine $4CAF54 TOSWBaseSceneObject_RotateAbsolute }
procedure TOSWBaseSceneObject.RotateAbsolute(Rx, Ry, Rz: Single);
var
  ResultMatrix: TMatrix;
  Axis: TAffineVector;
begin
  ResultMatrix := GetMatrix;
  if Rx <> 0 then
  begin
    SetVector(Axis, AbsoluteToLocal(XVector));
    ResultMatrix := MatrixMultiply(CreateRotationMatrix(Axis, -DegToRad(Rx)), ResultMatrix);
  end;
  if Ry <> 0 then
  begin
    SetVector(Axis, AbsoluteToLocal(YVector));
    ResultMatrix := MatrixMultiply(CreateRotationMatrix(Axis, -DegToRad(Ry)), ResultMatrix);
  end;
  if Rz <> 0 then
  begin
    SetVector(Axis, AbsoluteToLocal(ZVector));
    ResultMatrix := MatrixMultiply(CreateRotationMatrix(Axis, -DegToRad(Rz)), ResultMatrix);
  end;
  SetMatrix(ResultMatrix);
end;
{ @end $4CAF54 }

procedure TOSWBaseSceneObject.RotateAbsolute(const Axis: TAffineVector; Angle: Single); // @identity RotateAbsoluteAxis
var
  LocalAxis: TAffineVector;
begin
  if Angle <> 0 then
  begin
    SetVector(LocalAxis, AbsoluteToLocal(Axis));
    SetMatrix(MatrixMultiply(CreateRotationMatrix(LocalAxis, OSWGeometry.DegToRad(Angle)), GetMatrix));
  end;
end;

{ @routine $4CB0C8 TOSWBaseSceneObject_Pitch }
procedure TOSWBaseSceneObject.Pitch(Angle: Single);
var
  Rotation: Single;
  Axis: TVector;
begin
  FUpdatingTransformation := True;
  Angle := -DegToRad(Angle);
  Axis := Right;
  FUp.Rotate(Axis, Angle);
  FUp.Normalize;
  FDirection.Rotate(Axis, Angle);
  FDirection.Normalize;
  Rotation := -RadToDeg(OSWGeometry.ArcTan2(FDirection.FCoords[1],
    VectorLength(FDirection.FCoords[0], FDirection.FCoords[2])));
  if FDirection.FCoords[0] < 0 then
  begin
    if FDirection.FCoords[1] < 0 then
      Rotation := 180 - Rotation
    else
      Rotation := -180 - Rotation;
  end;
  FRotation.SetCoordinate(0, Rotation);
  FUpdatingTransformation := False;
  TransformationChanged;
end;
{ @end $4CB0C8 }

function TOSWBaseSceneObject.GetAbsoluteAngleX: Single;
var
  Angle: Single;
  Direction: TVector;
begin
  Direction := GetAbsoluteDirection;
  Angle := -RadToDeg(OSWGeometry.ArcTan2(Direction[1], VectorLength(Direction[0], Direction[2])));
  if Direction[0] < 0 then
  begin
    if Direction[1] < 0 then Angle := 180 - Angle else Angle := -180 - Angle;
  end;
  Result := Angle;
end;

{ @routine $4CB1B4 TOSWBaseSceneObject_SetPitchAngle }
procedure TOSWBaseSceneObject.SetPitchAngle(Angle: Single);
var
  Rotation: Single;
  Matrix: TMatrix;
begin
  if Angle <> FRotation.FCoords[0] then
  begin
    FUpdatingTransformation := True;
    Rotation := OSWGeometry.DegToRad(FRotation.FCoords[0] - Angle);
    Matrix := CreateRotationMatrix(Right, Rotation);
    FUp.FCoords := VectorTransform(FUp.AsVector, Matrix);
    FUp.Normalize;
    FDirection.FCoords := VectorTransform(FDirection.AsVector, Matrix);
    FDirection.Normalize;
    TransformationChanged;
    FUpdatingTransformation := False;
    FRotation.FCoords[0] := NormalizeDegAngle(Angle);
  end;
end;
{ @end $4CB1B4 }

{ @routine $4CB27C TOSWBaseSceneObject_Roll }
procedure TOSWBaseSceneObject.Roll(Angle: Single);
var
  Rotation: Single;
  Right, Axis: TVector;
begin
  FUpdatingTransformation := True;
  Angle := DegToRad(Angle);
  Axis := FDirection.FCoords;
  FUp.Rotate(Axis, Angle);
  FUp.Normalize;
  FDirection.Rotate(Axis, Angle);
  FDirection.Normalize;
  Right := Self.Right;
  Rotation := -RadToDeg(OSWGeometry.ArcTan2(Right[1], VectorLength(Right[0], Right[2])));
  if Right[0] < 0 then
  begin
    if Right[1] < 0 then
      Rotation := 180 - Rotation
    else
      Rotation := -180 - Rotation;
  end;
  FRotation.SetCoordinate(2, Rotation);
  FUpdatingTransformation := False;
  TransformationChanged;
end;
{ @end $4CB27C }

function TOSWBaseSceneObject.GetAbsoluteAngleZ: Single;
var
  Angle: Single;
  Direction: TVector;
begin
  Direction := AbsoluteRight;
  Angle := -RadToDeg(OSWGeometry.ArcTan2(Direction[1], VectorLength(Direction[0], Direction[2])));
  if Direction[0] < 0 then
  begin
    if Direction[1] < 0 then Angle := 180 - Angle else Angle := -180 - Angle;
  end;
  Result := Angle;
end;

{ @routine $4CB374 TOSWBaseSceneObject_SetRollAngle }
procedure TOSWBaseSceneObject.SetRollAngle(Angle: Single);
var
  Rotation: Single;
  Matrix: TMatrix;
begin
  if Angle <> FRotation.FCoords[2] then
  begin
    FUpdatingTransformation := True;
    Rotation := OSWGeometry.DegToRad(FRotation.FCoords[2] - Angle);
    Matrix := CreateRotationMatrix(FDirection.FCoords, Rotation);
    FUp.FCoords := VectorTransform(FUp.AsVector, Matrix);
    FUp.Normalize;
    FDirection.FCoords := VectorTransform(FDirection.AsVector, Matrix);
    FDirection.Normalize;
    TransformationChanged;
    FUpdatingTransformation := False;
    FRotation.FCoords[2] := NormalizeDegAngle(Angle);
  end;
end;
{ @end $4CB374 }

{ @routine $4CB434 TOSWBaseSceneObject_Turn }
procedure TOSWBaseSceneObject.Turn(Angle: Single);
var
  Rotation: Single;
  Axis: TVector;
begin
  FUpdatingTransformation := True;
  Angle := DegToRad(Angle);
  Axis := FUp.FCoords;
  FUp.Rotate(Axis, Angle);
  FUp.Normalize;
  FDirection.Rotate(Axis, Angle);
  FDirection.Normalize;
  Rotation := -RadToDeg(OSWGeometry.ArcTan2(FDirection.FCoords[0],
    VectorLength(FDirection.FCoords[1], FDirection.FCoords[2])));
  if FDirection.FCoords[0] < 0 then
  begin
    if FDirection.FCoords[1] < 0 then
      Rotation := 180 - Rotation
    else
      Rotation := -180 - Rotation;
  end;
  FRotation.SetCoordinate(1, Rotation);
  FUpdatingTransformation := False;
  TransformationChanged;
end;
{ @end $4CB434 }

function TOSWBaseSceneObject.GetAbsoluteAngleY: Single;
var
  Angle: Single;
  Direction: TVector;
begin
  Direction := GetAbsoluteDirection;
  Angle := -RadToDeg(OSWGeometry.ArcTan2(Direction[0], VectorLength(Direction[1], Direction[2])));
  if Direction[0] < 0 then
  begin
    if Direction[1] < 0 then Angle := 180 - Angle else Angle := -180 - Angle;
  end;
  Result := Angle;
end;

{ @routine $4CB524 TOSWBaseSceneObject_SetTurnAngle }
procedure TOSWBaseSceneObject.SetTurnAngle(Angle: Single);
var
  Rotation: Single;
  Matrix: TMatrix;
begin
  if Angle <> FRotation.FCoords[1] then
  begin
    FUpdatingTransformation := True;
    Rotation := OSWGeometry.DegToRad(FRotation.FCoords[1] - Angle);
    Matrix := CreateRotationMatrix(FUp.FCoords, Rotation);
    FUp.FCoords := VectorTransform(FUp.AsVector, Matrix);
    FUp.Normalize;
    FDirection.FCoords := VectorTransform(FDirection.AsVector, Matrix);
    FDirection.Normalize;
    TransformationChanged;
    FUpdatingTransformation := False;
    FRotation.FCoords[1] := NormalizeDegAngle(Angle);
  end;
end;
{ @end $4CB524 }

procedure TOSWBaseSceneObject.SetRotation(aRotation : TOSWCoordinates);
begin
   FRotation.Assign(aRotation);
   TransformationChanged;
end;

{ @routine $4CB5E4 TOSWBaseSceneObject_GetPitchAngle }
function TOSWBaseSceneObject.GetPitchAngle: Single;
begin
  Result := FRotation.FCoords[0];
end;
{ @end $4CB5E4 }

{ @routine $4CB5F4 TOSWBaseSceneObject_GetTurnAngle }
function TOSWBaseSceneObject.GetTurnAngle: Single;
begin
  Result := FRotation.FCoords[1];
end;
{ @end $4CB5F4 }

{ @routine $4CB604 TOSWBaseSceneObject_GetRollAngle }
function TOSWBaseSceneObject.GetRollAngle: Single;
begin
  Result := FRotation.FCoords[2];
end;
{ @end $4CB604 }

procedure TOSWBaseSceneObject.PointTo(TargetObject: TOSWBaseSceneObject; const UpVector: TVector); // @identity PointToObject
begin
  PointTo(TargetObject.AbsolutePositionAsAddress^, UpVector);
end;

{ @routine $4CB614 TOSWBaseSceneObject_PointTo }
procedure TOSWBaseSceneObject.PointTo(const Target, Up: TVector);
var
  Direction, Right, NewUp: TVector;
begin
  Direction := VectorSubtract(Target, AbsolutePositionAsAddress^);
  NormalizeVector(Direction);
  Right := VectorCrossProduct(Direction, Up);
  NormalizeVector(Right);
  NewUp := VectorCrossProduct(Right, Direction);
  if Assigned(FParent) then
  begin
    FDirection.SetAsVector(FParent.AbsoluteToLocal(Direction));
    FUp.SetAsVector(FParent.AbsoluteToLocal(NewUp));
  end
  else
  begin
    FDirection.SetAsVector(Direction);
    FUp.SetAsVector(NewUp);
  end;
  TransformationChanged;
end;
{ @end $4CB614 }

{ @routine $4CB6C4 TOSWBaseSceneObject_SetShowAxes }
procedure TOSWBaseSceneObject.SetShowAxes(Value: Boolean);
begin
  if Value <> FShowAxes then
    FShowAxes := Value;
end;
{ @end $4CB6C4 }

{ @routine $4CB6D0 TOSWBaseSceneObject_SetScaling }
procedure TOSWBaseSceneObject.SetScaling(const Value: TOSWCoordinates);
begin
  FScale.Assign(Value);
  TransformationChanged;
end;
{ @end $4CB6D0 }

{ @routine $4CB6E8 TOSWBaseSceneObject_SetName }
procedure TOSWBaseSceneObject.SetName(const NewName: TComponentName);
begin
  if Name <> NewName then
  begin
    inherited SetName(NewName);
    if Assigned(OnSceneObjectNameChange) then OnSceneObjectNameChange(Self);
  end;
end;
{ @end $4CB6E8 }

{ @routine $4CB720 TOSWBaseSceneObject_SetParent }
procedure TOSWBaseSceneObject.SetParent(NewParent: TOSWBaseSceneObject);
begin
  MoveTo(NewParent);
end;
{ @end $4CB720 }

{ @routine $4CB730 TOSWBaseSceneObject_GetIndex }
function TOSWBaseSceneObject.GetIndex: Integer;
begin
  if Assigned(FParent) then
    Result := FParent.FChildren.IndexOf(Self)
  else
    Result := -1;
end;
{ @end $4CB730 }

{ @routine $4CB748 TOSWBaseSceneObject_SetIndex }
procedure TOSWBaseSceneObject.SetIndex(I: Integer);
var
  Count: Integer;
  Parent: TOSWBaseSceneObject;
begin
  if Assigned(FParent) then
  begin
    if I < 0 then I := 0;
    Count := FParent.GetCount;
    if I >= Count then I := Count - 1;
    if I <> GetIndex then
    begin
      if Assigned(Scene) then
        Scene.BeginUpdate;
      Parent := FParent;
      Parent.Remove(Self, False);
      Parent.Insert(I, Self);
      if Assigned(Scene) then
        Scene.EndUpdate;
    end;
  end;
end;
{ @end $4CB748 }

{ @routine $4CB7B0 TOSWBaseSceneObject_SetParentComponent }
procedure TOSWBaseSceneObject.SetParentComponent(Value: TComponent);
var
  TopParent: TComponent;
begin
  inherited SetParentComponent(Value);
  if Assigned(FParent) then
  begin
    FParent.Remove(Self, False);
    FParent := nil;
  end;
  if Assigned(Value) then
  begin
    if Value is TOSWScene then
    begin
      if Self is TOSWCamera then
        TOSWScene(Value).Cameras.AddChild(Self)
      else
        TOSWScene(Value).Objects.AddChild(Self);
    end
    else
    begin
      if Assigned(FParent) and (FParent is TOSWBaseSceneObject) then
        TopParent := FParent
      else if Value is TOSWBaseSceneObject then
        TopParent := Value
      else
        TopParent := nil;
      if Assigned(TopParent) then
        TOSWBaseSceneObject(Value).AddChild(Self)
      else
      begin
        FParent := nil;
        SetScene(nil);
      end;
    end;
  end;
end;
{ @end $4CB7B0 }

{ @routine $4CB85C TOSWBaseSceneObject_StructureChanged }
procedure TOSWBaseSceneObject.StructureChanged;
begin
  if not (ocStructure in FChanges) then
    Include(FChanges, ocStructure);
  if Assigned(FOnStructureChanged) then
    FOnStructureChanged(Self);
end;
{ @end $4CB85C }

{ @routine $4CB884 TOSWBaseSceneObject_ClearStructureChanged }
procedure TOSWBaseSceneObject.ClearStructureChanged;
begin
  Exclude(FChanges, ocStructure);
end;
{ @end $4CB884 }

{ @routine $4CB890 TOSWBaseSceneObject_RecTransformationChanged }
procedure TOSWBaseSceneObject.RecTransformationChanged;
var
  I: Integer;
  List: PPointerObjectList;
  Flags: TObjectChanges;
begin
  Flags := [ocAbsoluteMatrix, ocInvAbsoluteMatrix];
  if Flags * FChanges <> Flags then
  begin
    FChanges := FChanges + Flags;
    if Assigned(FChildren) and not (osNoChildrenRecTransformationChanged in ObjectStyle) then
    begin
      List := FChildren.List;
      for I := 0 to FChildren.Count - 1 do
        TOSWBaseSceneObject(List^[I]).RecTransformationChanged;
    end;
  end;
end;
{ @end $4CB890 }

{ @routine $4CB8DC TOSWBaseSceneObject_TransformationChanged }
procedure TOSWBaseSceneObject.TransformationChanged;
begin
  if not (ocTransformation in FChanges) then
  begin
    Include(FChanges, ocTransformation);
    RecTransformationChanged;
    if Assigned(FOnTransformationChanged) then
      FOnTransformationChanged(Self);
  end;
end;
{ @end $4CB8DC }

{ @routine $4CB90C TOSWBaseSceneObject_MoveTo }
procedure TOSWBaseSceneObject.MoveTo(NewParent: TOSWBaseSceneObject);
begin
  if Assigned(FParent) then
  begin
    FParent.Remove(Self, False);
    FParent := nil;
  end;
  if Assigned(NewParent) then
    NewParent.AddChild(Self)
  else
    SetScene(nil);
end;
{ @end $4CB90C }

procedure TOSWBaseSceneObject.MoveUp;
begin
   if Assigned(FParent) then
      FParent.MoveChildUp(FParent.IndexOfChild(Self));
end;

procedure TOSWBaseSceneObject.MoveDown;
begin
   if Assigned(FParent) then
      FParent.MoveChildDown(FParent.IndexOfChild(Self));
end;

procedure TOSWBaseSceneObject.MoveObjectAround(anObject : TOSWBaseSceneObject;
                                              pitchDelta, turnDelta : Single);
var
   originalT2C, normalT2C, normalCameraRight, newPos : TVector;
   pitchNow, dist: Single;
begin
   if Assigned(anObject) then begin
      originalT2C:=VectorSubtract(AbsolutePositionAsAddress^,
                                  anObject.AbsolutePositionAsAddress^);
      SetVector(normalT2C, originalT2C);
      dist:=VectorLength(normalT2C);
      NormalizeVector(normalT2C);

      normalCameraRight:=VectorCrossProduct(AbsoluteUp, normalT2C);
      if VectorLength(normalCameraRight)<0.001 then
         SetVector(normalCameraRight, XVector, 0)
      else NormalizeVector(normalCameraRight);

      pitchNow:=ArcCos(VectorDotProduct(AbsoluteUp, normalT2C));
      pitchNow:=ClampValue(pitchNow+DegToRad(pitchDelta), 0+0.025, PI-0.025);

      SetVector(normalT2C, AbsoluteUp);
      RotateVector(normalT2C, normalCameraRight, -pitchNow);
      RotateVector(normalT2C, AbsoluteUp, -DegToRad(turnDelta));
      ScaleVector(normalT2C, dist);
      newPos:=VectorAdd(AbsolutePositionAsAddress^, VectorSubtract(normalT2C, originalT2C));
      if Assigned(FParent) then
         newPos:=FParent.AbsoluteToLocal(newPos);
      Position.AsVector:=newPos;
   end;
end;

{ @routine $4CB948 TOSWBaseSceneObject_CoordinateChanged }
procedure TOSWBaseSceneObject.CoordinateChanged(Sender: TOSWCoordinates);
var
  Right: TVector;
begin
  if not FUpdatingTransformation then
  begin
    FUpdatingTransformation := True;
    if Sender = FDirection then
    begin
      if FDirection.VectorLength = 0 then
        FDirection.FCoords := ZHmgVector;
      FDirection.Normalize;
      Right := VectorCrossProduct(FDirection.FCoords, FUp.FCoords);
      if VectorLength(Right) < 1E-5 then
      begin
        Right := VectorCrossProduct(ZHmgVector, FUp.FCoords);
        if VectorLength(Right) < 1E-5 then
          Right := VectorCrossProduct(XHmgVector, FUp.FCoords);
      end;
      FUp.FCoords := VectorCrossProduct(Right, FDirection.FCoords);
      FUp.Normalize;
    end
    else if Sender = FUp then
    begin
      if FUp.VectorLength = 0 then
        FUp.FCoords := YHmgVector;
      FUp.Normalize;
      Right := VectorCrossProduct(FDirection.FCoords, FUp.FCoords);
      if VectorLength(Right) < 1E-5 then
      begin
        Right := VectorCrossProduct(ZHmgVector, FUp.FCoords);
        if VectorLength(Right) < 1E-5 then
          Right := VectorCrossProduct(XHmgVector, FUp.FCoords);
      end;
      FDirection.FCoords := VectorCrossProduct(FUp.FCoords, Right);
      FDirection.Normalize;
    end;
    TransformationChanged;
    FUpdatingTransformation := False;
  end;
end;
{ @end $4CB948 }

{ @routine $4CBB04 TOSWBaseSceneObject_DoProgress }
procedure TOSWBaseSceneObject.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
  {$IFDEF FPC}{$IFNDEF LINUX}
  Child: TOSWBaseSceneObject;
  {$ENDIF}{$ENDIF}
begin
  if Assigned(FChildren) then
    for I := FChildren.Count - 1 downto 0 do
{$IFDEF LINUX}
      if FChildren.Count > 0 then
{$ENDIF}
      {$IFDEF FPC}
      {$IFNDEF LINUX}
      begin
        Child := TOSWBaseSceneObject(FChildren.List^[I]);
        if gCameraProgressOverrideActive and (Child is TOSWCamera) then
          Child.DoProgress(gCameraProgressOverrideTimes)
        else
          Child.DoProgress(Times);
      end;
      {$ELSE}
        TOSWBaseSceneObject(FChildren.List^[I]).DoProgress(Times);
      {$ENDIF}
      {$ELSE}
        TOSWBaseSceneObject(FChildren.List^[I]).DoProgress(Times);
      {$ENDIF}
  if Assigned(FBehaviours){$IFDEF FPC} and (FBehaviours.FCount > 0){$ENDIF} then
    FBehaviours.DoProgress(Times);
  if Assigned(FEffects){$IFDEF FPC} and (FEffects.FCount > 0){$ENDIF} then
    FEffects.DoProgress(Times);
  if Assigned(FOnProgress) then
    FOnProgress(Self, Times.DeltaTime, Times.NewTime);
end;
{ @end $4CBB04 }

procedure TOSWBaseSceneObject.DoProgressBehaviours(const Times: TProgressTimes);
begin
  if Assigned(FBehaviours){$IFDEF FPC} and (FBehaviours.FCount > 0){$ENDIF} then FBehaviours.DoProgress(Times);
end;

procedure TOSWBaseSceneObject.DoProgressEffects(const Times: TProgressTimes);
begin
  if Assigned(FEffects){$IFDEF FPC} and (FEffects.FCount > 0){$ENDIF} then FEffects.DoProgress(Times);
end;

{ @routine $4CBB74 TOSWBaseSceneObject_DoProgressBehavioursEffects }
procedure TOSWBaseSceneObject.DoProgressBehavioursEffects(const Times: TProgressTimes);
begin
  if Assigned(FBehaviours){$IFDEF FPC} and (FBehaviours.FCount > 0){$ENDIF} then
    FBehaviours.DoProgress(Times);
  if Assigned(FEffects){$IFDEF FPC} and (FEffects.FCount > 0){$ENDIF} then
    FEffects.DoProgress(Times);
end;
{ @end $4CBB74 }

{ @routine $4CBBA0 TOSWBaseSceneObject_Insert }
procedure TOSWBaseSceneObject.Insert(Index: Integer; Child: TOSWBaseSceneObject);
var
  Children: TPersistentObjectList;
begin
  if FChildren = nil then
    FChildren := TPersistentObjectList.Create;
  Children := FChildren;
  if Child.FParent <> nil then
    Child.FParent.Remove(Child, False);
  Children.Insert(Index, Child);
  Child.FParent := Self;
  if Child.Scene <> Scene then
    Child.DestroyHandles;
  Child.SetScene(Scene);
  if Scene <> nil then
    Scene.AddLights(Child);
  Child.TransformationChanged;
end;
{ @end $4CBBA0 }

{ @routine $4CBC20 TOSWBaseSceneObject_Remove }
procedure TOSWBaseSceneObject.Remove(Child: TOSWBaseSceneObject; KeepChildren: Boolean);
begin
  if Assigned(FChildren) and (Child.FParent = Self) then
  begin
    if Assigned(Scene) then
      Scene.RemoveLights(Child);
    FChildren.Remove(Child);
    Child.FParent := nil;
    if KeepChildren then
    begin
      BeginUpdate;
      while Child.GetCount > 0 do
        Child.Get(0).MoveTo(Self);
      EndUpdate;
    end;
  end;
end;
{ @end $4CBC20 }

function TOSWBaseSceneObject.IndexOfChild(aChild: TOSWBaseSceneObject) : Integer;
begin
   if Assigned(FChildren) then
      Result:=FChildren.IndexOf(aChild)
   else Result:=-1;
end;

{ @routine $4CBC90 TOSWBaseSceneObject_FindChild }
function TOSWBaseSceneObject.FindChild(const AName: AnsiString; OwnChildrenOnly: Boolean): TOSWBaseSceneObject;
var
  I: Integer;
  DirectChild: TOSWBaseSceneObject;
begin
  DirectChild := nil;
  Result := nil;
  if not Assigned(FChildren) then
    Exit;
  for I := 0 to FChildren.Count - 1 do
    if CompareText(TOSWBaseSceneObject(FChildren.List^[I]).Name, AName) = 0 then
    begin
      DirectChild := TOSWBaseSceneObject(FChildren.List^[I]);
      Break;
    end;
  if not OwnChildrenOnly then
    for I := 0 to FChildren.Count - 1 do
      with TOSWBaseSceneObject(FChildren.List^[I]) do
      begin
        Result := FindChild(AName, OwnChildrenOnly);
        if Assigned(Result) then
          Break;
      end;
  if not Assigned(Result) then
    Result := DirectChild;
end;
{ @end $4CBC90 }

procedure TOSWBaseSceneObject.MoveChildUp(anIndex : Integer);
begin
   if anIndex>0 then begin
      FChildren.Exchange(anIndex, anIndex-1);
   end;
end;

procedure TOSWBaseSceneObject.MoveChildDown(anIndex : Integer);
begin
   if anIndex<FChildren.Count-1 then begin
      FChildren.Exchange(anIndex, anIndex+1);
   end;
end;

{ @routine $4CBD30 TOSWBaseSceneObject_RenderDeferred }
procedure TOSWBaseSceneObject.RenderDeferred(var RCI: TRenderContextInfo);
begin
  Render(RCI);
end;
{ @end $4CBD30 }

{ @routine $4CBD38 TOSWBaseSceneObject_Render }
procedure TOSWBaseSceneObject.Render(var RCI: TRenderContextInfo);
var
  RenderSelf, RenderChildren: Boolean;
  Box: TAABB;
begin
  if RCI.VisibilityCulling in [vcObjectBased, vcHierarchical] then
  begin
    if RCI.VisibilityCulling = vcObjectBased then
    begin
      RenderSelf := (osNoVisibilityCulling in ObjectStyle) or
        IsVolumeClipped1(AbsolutePositionAsAddress^, BoundingSphereRadius, RCI.Frustum);
      RenderChildren := Assigned(FChildren){$IFDEF FPC} and (FChildren.Count > 0){$ENDIF};
    end
    else
    begin
      Box := AxisAlignedBoundingBox;
      RenderSelf := (osNoVisibilityCulling in ObjectStyle) or
        IsVolumeClipped1(Box.Min, Box.Max, RCI.Frustum);
      RenderChildren := RenderSelf and Assigned(FChildren){$IFDEF FPC} and (FChildren.Count > 0){$ENDIF};
    end;
    if not (RenderSelf or RenderChildren) then
      Exit;
  end
  else
  begin
    RenderSelf := True;
    RenderChildren := Assigned(FChildren){$IFDEF FPC} and (FChildren.Count > 0){$ENDIF};
  end;
  glPushMatrix;
  if ocTransformation in FChanges then
    RebuildMatrix;
  glMultMatrixf(FMatrix);
  if RenderSelf then
  begin
    if FShowAxes then
      DrawAxes(RCI, $CCCC);
    if Assigned(FEffects) and (FEffects.FCount > 0) then
    begin
      if FEffects.RenderPreEffects(Scene.CurrentBuffer, RCI) then
      begin
        if osIgnoreDepthBuffer in ObjectStyle then
        begin
          RCI.States.UnSetGLState(stDepthTest);
          DoRender(RCI, True, RenderChildren);
          RCI.States.SetGLState(stDepthTest);
        end
        else
          DoRender(RCI, True, RenderChildren);
        if osDoesTemperWithColorsOrFaceWinding in ObjectStyle then
          {$IFDEF FPC}
          if osDirectDraw in ObjectStyle then
            RCI.States.ResetAllTracked
          else
            RCI.States.ResetAll;
          {$ELSE}
          RCI.States.ResetAll;
          {$ENDIF}
        FEffects.RenderPostEffects(Scene.CurrentBuffer, RCI);
      end;
    end
    else
    begin
      if osIgnoreDepthBuffer in ObjectStyle then
      begin
        RCI.States.UnSetGLState(stDepthTest);
        DoRender(RCI, True, RenderChildren);
        RCI.States.SetGLState(stDepthTest);
      end
      else
        DoRender(RCI, True, RenderChildren);
      if osDoesTemperWithColorsOrFaceWinding in ObjectStyle then
        {$IFDEF FPC}
        if osDirectDraw in ObjectStyle then
          RCI.States.ResetAllTracked
        else
          RCI.States.ResetAll;
        {$ELSE}
        RCI.States.ResetAll;
        {$ENDIF}
    end;
  end
  else if (osIgnoreDepthBuffer in ObjectStyle) and Scene.CurrentBuffer.DepthTest then
  begin
    RCI.States.UnSetGLState(stDepthTest);
    DoRender(RCI, False, RenderChildren);
    RCI.States.SetGLState(stDepthTest);
  end
  else
    DoRender(RCI, False, RenderChildren);
  glPopMatrix;
end;
{ @end $4CBD38 }

{ @routine $4CBF58 TOSWBaseSceneObject_DoRender }
procedure TOSWBaseSceneObject.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if RenderSelf then
  begin
    if (osDirectDraw in ObjectStyle) or RCI.Amalgamating then
      BuildList(RCI)
    else
      glCallList(GetHandle(RCI));
  end;
  if RenderChildren then
    Self.RenderChildren(0, GetCount - 1, RCI);
end;
{ @end $4CBF58 }

{ @routine $4CBFB4 TOSWBaseSceneObject_RenderChildren }
procedure TOSWBaseSceneObject.RenderChildren(FirstChild, LastChild: Integer;
  var RCI: TRenderContextInfo);
var
  I: Integer;
  Objects: TPersistentObjectList;
  Distances: TSingleList;
  List: PPointerObjectList;
  Child: TOSWBaseSceneObject;
  PreviousSorting: TOSWObjectsSorting;
  PreviousCulling: TOSWVisibilityCulling;
begin
  if not Assigned(FChildren) then
    Exit;
  PreviousCulling := RCI.VisibilityCulling;
  if FVisibilityCulling <> vcInherited then
    RCI.VisibilityCulling := FVisibilityCulling;
  if LastChild = FirstChild then
  begin
    Child := TOSWBaseSceneObject(FChildren.List^[FirstChild]);
    if Child.FVisible then
      Child.Render(RCI);
  end
  else if LastChild > FirstChild then
  begin
    PreviousSorting := RCI.ObjectsSorting;
    if FObjectsSorting <> osInherited then
      RCI.ObjectsSorting := FObjectsSorting;
    case RCI.ObjectsSorting of
      osNone:
        begin
          List := FChildren.List;
          for I := FirstChild to LastChild do
          begin
            Child := TOSWBaseSceneObject(List^[I]);
            if Child.FVisible then
              Child.Render(RCI);
          end;
        end;
      osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst:
        begin
          Distances := nil;
          Objects := nil;
          case RCI.ObjectsSorting of
            osRenderBlendedLast:
              for I := FirstChild to LastChild do
              begin
                Child := TOSWBaseSceneObject(FChildren.List^[I]);
                if Child.FVisible then
                  if not Child.Blended then
                    Child.Render(RCI)
                  else
                  begin
                    if Distances = nil then
                    begin
                      Distances := TSingleList.Create;
                      Objects := TPersistentObjectList.Create;
                      Distances.FGrowthDelta := LastChild + 1;
                      Objects.GrowthDelta := Distances.FGrowthDelta;
                    end;
                    Objects.Add(Child);
                    Distances.Add(1 + Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
                  end;
              end;
            osRenderFarthestFirst:
              begin
                Distances := TSingleList.Create;
                Objects := TPersistentObjectList.Create;
                Distances.FGrowthDelta := LastChild + 1;
                Objects.GrowthDelta := Distances.FGrowthDelta;
                for I := FirstChild to LastChild do
                begin
                  Child := TOSWBaseSceneObject(FChildren.List^[I]);
                  if Child.FVisible then
                  begin
                    Objects.Add(Child);
                    Distances.Add(1 + Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
                  end;
                end;
              end;
            osRenderNearestFirst:
              begin
                Distances := TSingleList.Create;
                Objects := TPersistentObjectList.Create;
                Distances.FGrowthDelta := LastChild + 1;
                Objects.GrowthDelta := Distances.FGrowthDelta;
                for I := FirstChild to LastChild do
                begin
                  Child := TOSWBaseSceneObject(FChildren.List^[I]);
                  if Child.FVisible then
                  begin
                    Objects.Add(Child);
                    Distances.Add(-1 - Child.BarycenterSqrDistanceTo(RCI.CameraPosition));
                  end;
                end;
              end;
          end;
          if (Distances <> nil) and (Distances.Count > 0) then
          begin
            if Distances.Count > 1 then
              FastQuickSortLists(0, Distances.Count - 1, Distances, Objects);
            List := Objects.List;
            for I := Objects.Count - 1 downto 0 do
              TOSWBaseSceneObject(List^[I]).Render(RCI);
          end;
          Objects.Free;
          Distances.Free;
        end;
    end;
    RCI.ObjectsSorting := PreviousSorting;
  end;
  RCI.VisibilityCulling := PreviousCulling;
end;
{ @end $4CBFB4 }

{ @routine $4CC248 TOSWBaseSceneObject_NotifyChange }
procedure TOSWBaseSceneObject.NotifyChange(Sender: TObject);
begin
  if Assigned(Scene) and not IsUpdating then
    Scene.NotifyChange(Self);
end;
{ @end $4CC248 }

{ @routine $4CC268 TOSWBaseSceneObject_GetMatrix }
function TOSWBaseSceneObject.GetMatrix: TMatrix;
begin
  RebuildMatrix;
  Result := FMatrix^;
end;
{ @end $4CC268 }

{ @routine $4CC288 TOSWBaseSceneObject_MatrixAsAddress }
function TOSWBaseSceneObject.MatrixAsAddress: PMatrix;
begin
  {$IFDEF FPC}
  if ocTransformation in FChanges then
    RebuildMatrix;
  {$ELSE}
  RebuildMatrix;
  {$ENDIF}
  Result := FMatrix;
end;
{ @end $4CC288 }

{ @routine $4CC298 TOSWBaseSceneObject_SetMatrix }
procedure TOSWBaseSceneObject.SetMatrix(const Value: TMatrix);
begin
  FMatrix^ := Value;
  FDirection.FCoords := VectorNormalize(FMatrix^[2]);
  FUp.FCoords := VectorNormalize(FMatrix^[1]);
  FScale.SetDirectVector(VectorLength(FMatrix^[0]), VectorLength(FMatrix^[1]),
    VectorLength(FMatrix^[2]), 0);
  FPosition.FCoords := FMatrix^[3];
  TransformationChanged;
end;
{ @end $4CC298 }

{ @routine $4CC340 TOSWBaseSceneObject_SetPosition }
procedure TOSWBaseSceneObject.SetPosition(Value: TOSWCoordinates);
begin
  FPosition.SetPoint(Value.FCoords[0], Value.FCoords[1], Value.FCoords[2]);
end;
{ @end $4CC340 }

{ @routine $4CC354 TOSWBaseSceneObject_SetDirection }
procedure TOSWBaseSceneObject.SetDirection(Value: TOSWCoordinates);
begin
  if not VectorIsNull(Value.FCoords) then
    FDirection.SetVector(Value.FCoords[0], Value.FCoords[1], Value.FCoords[2]);
end;
{ @end $4CC354 }

{ @routine $4CC37C TOSWBaseSceneObject_SetUp }
procedure TOSWBaseSceneObject.SetUp(Value: TOSWCoordinates);
begin
  if not VectorIsNull(Value.FCoords) then
    FUp.SetVector(Value.FCoords[0], Value.FCoords[1], Value.FCoords[2]);
end;
{ @end $4CC37C }

{ @routine $4CC3A4 TOSWBaseSceneObject_SetVisible }
procedure TOSWBaseSceneObject.SetVisible(Value: Boolean);
begin
  if Value <> FVisible then
    FVisible := Value;
end;
{ @end $4CC3A4 }

{ @routine $4CC3B0 TOSWBaseSceneObject_GetHierarchicalVisibility }
function TOSWBaseSceneObject.GetHierarchicalVisibility: Boolean;
begin
  Result := FVisible;
end;
{ @end $4CC3B0 }

{ @routine $4CC3B4 TOSWBaseSceneObject_SetObjectsSorting }
procedure TOSWBaseSceneObject.SetObjectsSorting(Value: TOSWObjectsSorting);
begin
  if Value <> FObjectsSorting then
    FObjectsSorting := Value;
end;
{ @end $4CC3B4 }

{ @routine $4CC3C0 TOSWBaseSceneObject_SetVisibilityCulling }
procedure TOSWBaseSceneObject.SetVisibilityCulling(Value: TOSWVisibilityCulling);
begin
  if Value <> FVisibilityCulling then
    FVisibilityCulling := Value;
end;
{ @end $4CC3C0 }

{ @routine $4CC3CC TOSWBaseSceneObject_SetBehaviours }
procedure TOSWBaseSceneObject.SetBehaviours(const Value: TOSWBehaviours);
begin
  Behaviours.Assign(Value);
end;
{ @end $4CC3CC }

{ @routine $4CC3E4 TOSWBaseSceneObject_GetBehaviours }
function TOSWBaseSceneObject.GetBehaviours: TOSWBehaviours;
begin
  if not Assigned(FBehaviours) then
    FBehaviours := TOSWBehaviours.Create(Self);
  Result := FBehaviours;
end;
{ @end $4CC3E4 }

{ @routine $4CC40C TOSWBaseSceneObject_GetBehavioursStored }
function TOSWBaseSceneObject.GetBehavioursStored: Boolean;
begin
  Result := Assigned(FBehaviours);
end;
{ @end $4CC40C }

{ @routine $4CC418 TOSWBaseSceneObject_SetEffects }
procedure TOSWBaseSceneObject.SetEffects(const Value: TOSWObjectEffects);
begin
  Effects.Assign(Value);
end;
{ @end $4CC418 }

{ @routine $4CC430 TOSWBaseSceneObject_GetEffects }
function TOSWBaseSceneObject.GetEffects: TOSWObjectEffects;
begin
  if not Assigned(FEffects) then
    FEffects := TOSWObjectEffects.Create(Self);
  Result := FEffects;
end;
{ @end $4CC430 }

{ @routine $4CC458 TOSWBaseSceneObject_GetEffectsStored }
function TOSWBaseSceneObject.GetEffectsStored: Boolean;
begin
  Result := Assigned(FEffects) and (FEffects.FCount > 0);
end;
{ @end $4CC458 }

{ @routine $4CC470 TOSWBaseSceneObject_SetScene }
procedure TOSWBaseSceneObject.SetScene(const Value: TOSWScene);
var
  I: Integer;
begin
  if Value <> Scene then
  begin
    if Assigned(Scene) then
      DestroyHandles;
    FScene := Value;
    if Assigned(FChildren) then
      for I := 0 to FChildren.Count - 1 do
        Get(I).SetScene(Scene);
  end;
end;
{ @end $4CC470 }

{ @routine $4CC4B8 TOSWBaseSceneObject_Translate }
procedure TOSWBaseSceneObject.Translate(Tx, Ty, Tz: Single);
begin
  FPosition.Translate(AffineVectorMake(Tx, Ty, Tz));
end;
{ @end $4CC4B8 }

{ @routine $4CC4E4 TOSWBaseSceneObject_IncludeObjectStyle }
procedure TOSWBaseSceneObject.IncludeObjectStyle(Style: TOSWObjectStyle);
begin
  Include(ObjectStyle, Style);
end;
{ @end $4CC4E4 }

{ @routine $4CC4FC TOSWBaseSceneObject_ExcludeObjectStyle }
procedure TOSWBaseSceneObject.ExcludeObjectStyle(Style: TOSWObjectStyle);
begin
  Exclude(ObjectStyle, Style);
end;
{ @end $4CC4FC }

{ @routine $4CC514 TOSWBaseSceneObject_IsSceneRootObject }
class function TOSWBaseSceneObject.IsSceneRootObject: Boolean;
begin
  Result := False;
end;
{ @end $4CC514 }

{ @routine $4CC518 TOSWBaseBehaviour_Create }
constructor TOSWBaseBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
end;
{ @end $4CC518 }

{ @routine $4CC550 TOSWBaseBehaviour_Destroy }
destructor TOSWBaseBehaviour.Destroy;
begin
  inherited Destroy;
end;
{ @end $4CC550 }

{ @routine $4CC578 TOSWBaseBehaviour_SetName }
procedure TOSWBaseBehaviour.SetName(const Value: AnsiString);
begin
  inherited SetName(Value);
  if Assigned(OnBehaviourNameChanged) then
    OnBehaviourNameChanged(Self);
end;
{ @end $4CC578 }

{ @routine $4CC59C TOSWBaseBehaviour_WriteToFiler }
procedure TOSWBaseBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited;
  Writer.WriteInteger(0);
end;
{ @end $4CC59C }

{ @routine $4CC5B4 TOSWBaseBehaviour_ReadFromFiler }
procedure TOSWBaseBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited;
  Reader.ReadInteger;
end;
{ @end $4CC5B4 }

{ @routine $4CC5C8 TOSWBaseBehaviour_OwnerBaseSceneObject }
function TOSWBaseBehaviour.OwnerBaseSceneObject: TOSWBaseSceneObject;
begin
  if Assigned(FOwner) then
    Result := TOSWBaseSceneObject(FOwner.Owner)
  else
    Result := nil;
end;
{ @end $4CC5C8 }

function TOSWBaseBehaviour.OwnerBaseSceneVisible: Boolean;
begin
  if OwnerBaseSceneObject <> nil then
    Result := OwnerBaseSceneObject.Visible
  else
    Result := False;
end;

{ @routine $4CC5D8 TOSWBaseBehaviour_OwnerHierarchicalVisibility }
function TOSWBaseBehaviour.OwnerHierarchicalVisibility: Boolean;
begin
  if OwnerBaseSceneObject <> nil then
    Result := OwnerBaseSceneObject.GetHierarchicalVisibility
  else
    Result := False;
end;
{ @end $4CC5D8 }

{ @routine $4CC5F8 TOSWBaseBehaviour_DoProgress }
procedure TOSWBaseBehaviour.DoProgress(const ProgressTime: TProgressTimes);
begin
end;
{ @end $4CC5F8 }

{ @routine $4CC5FC TOSWBaseBehaviour_LoadFromStruct }
function TOSWBaseBehaviour.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    SetName(Node.ReadAsString('Name', FName));
    Result := True;
  end
  else
    Result := False;
end;
{ @end $4CC5FC }

{ @routine $4CC670 TOSWBaseBehaviour_SaveToStruct }
function TOSWBaseBehaviour.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('ClassName', ClassName);
    Node.WriteAsString('Name', FName);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $4CC670 }

{ @routine $4CC720 TOSWBaseBehaviour_Reset }
procedure TOSWBaseBehaviour.Reset;
begin
end;
{ @end $4CC720 }

{ @routine $4CC724 TOSWBaseBehaviour_BeforeDestroy }
procedure TOSWBaseBehaviour.BeforeDestroy;
begin
end;
{ @end $4CC724 }

{ @routine $4CC728 TOSWBaseBehaviour_GetBoolProperty }
function TOSWBaseBehaviour.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  Result := False;
end;
{ @end $4CC728 }

{ @routine $4CC72C TOSWBaseBehaviour_GetFloatProperty }
function TOSWBaseBehaviour.GetFloatProperty(const Key: AnsiString): Single;
begin
  Result := 0.0;
end;
{ @end $4CC72C }

{ @routine $4CC738 TOSWBaseBehaviour_GetIntProperty }
function TOSWBaseBehaviour.GetIntProperty(const Key: AnsiString): Integer;
begin
  Result := 0;
end;
{ @end $4CC738 }

{ @routine $4CC73C TOSWBaseBehaviour_GetStringProperty }
function TOSWBaseBehaviour.GetStringProperty(const Key: AnsiString): AnsiString;
begin
  Result := '';
end;
{ @end $4CC73C }

{ @routine $4CC748 TOSWBaseBehaviour_GetVectorProperty }
procedure TOSWBaseBehaviour.GetVectorProperty(const Key: AnsiString; var X: Single; var Y: Single; var Z: Single; var W: Single);
begin
  X := 0.0;
  Y := 0.0;
  Z := 0.0;
  W := 0.0;
end;
{ @end $4CC748 }

{ @routine $4CC768 TOSWBaseBehaviour_GetAffineVectorProperty }
procedure TOSWBaseBehaviour.GetAffineVectorProperty(const Key: AnsiString; var X: Single; var Y: Single; var Z: Single);
begin
  X := 0.0;
  Y := 0.0;
  Z := 0.0;
end;
{ @end $4CC768 }

{ @routine $4CC784 TOSWBaseBehaviour_SetBoolProperty }
procedure TOSWBaseBehaviour.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
end;
{ @end $4CC784 }

{ @routine $4CC788 TOSWBaseBehaviour_SetFloatProperty }
procedure TOSWBaseBehaviour.SetFloatProperty(const Key: AnsiString; Value: Single);
begin
end;
{ @end $4CC788 }

{ @routine $4CC790 TOSWBaseBehaviour_SetIntProperty }
procedure TOSWBaseBehaviour.SetIntProperty(const Key: AnsiString; Value: Integer);
begin
end;
{ @end $4CC790 }

{ @routine $4CC794 TOSWBaseBehaviour_SetStringProperty }
procedure TOSWBaseBehaviour.SetStringProperty(const Key: AnsiString; Value: AnsiString);
begin
end;
{ @end $4CC794 }

{ @routine $4CC7BC TOSWBaseBehaviour_SetVectorProperty }
procedure TOSWBaseBehaviour.SetVectorProperty(const Key: AnsiString; X: Single; Y: Single; Z: Single; W: Single);
begin
end;
{ @end $4CC7BC }

{ @routine $4CC7C4 TOSWBaseBehaviour_SetAffineVectorProperty }
procedure TOSWBaseBehaviour.SetAffineVectorProperty(const Key: AnsiString; X: Single; Y: Single; Z: Single);
begin
end;
{ @end $4CC7C4 }

{ @routine $4CC7CC TOSWBehaviours_Create }
constructor TOSWBehaviours.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
end;
{ @end $4CC7CC }

{ @routine $4CC804 TOSWBehaviours_GetNamePath }
function TOSWBehaviours.GetNamePath: AnsiString;
var
  OwnerPath: AnsiString;
begin
  Result := ClassName;
  if GetOwner <> nil then
  begin
    OwnerPath := GetOwner.GetNamePath;
    if OwnerPath <> '' then
      Result := OwnerPath + '.Behaviours';
  end;
end;
{ @end $4CC804 }

{ @routine $4CC8B4 TOSWBehaviours_ItemsClass }
class function TOSWBehaviours.ItemsClass: TOSWCollectionItemClass;
begin
  Result := TOSWBehaviour;
end;
{ @end $4CC8B4 }

{ @routine $4CC8BC TOSWBehaviours_GetBehaviour }
function TOSWBehaviours.GetBehaviour(Index: Integer): TOSWBehaviour;
begin
  {$IFDEF FPC}
  Result := TOSWBehaviour(Items.List^[Index]);
  {$ELSE}
  Result := TOSWBehaviour(GetItems(Index));
  {$ENDIF}
end;
{ @end $4CC8BC }

{ @routine $4CC8D0 TOSWBehaviours_CanAdd }
function TOSWBehaviours.CanAdd(ItemClass: TOSWCollectionItemClass): Boolean;
begin
  Result := not TClass(ItemClass).InheritsFrom(TOSWObjectEffect) and inherited CanAdd(ItemClass);
end;
{ @end $4CC8D0 }

{ @routine $4CC900 TOSWBehaviours_DoProgress }
procedure TOSWBehaviours.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
begin
  for I := FCount - 1 downto 0 do
    {$IFDEF FPC}
    TOSWBehaviour(Items.List^[I]).DoProgress(Times);
    {$ELSE}
    TOSWBehaviour(GetItems(I)).DoProgress(Times);
    {$ENDIF}
end;
{ @end $4CC900 }

{ @routine $4CC92C TOSWObjectEffect_SetDeferred }
procedure TOSWObjectEffect.SetDeferred(Value: Boolean);
begin
  if (Value <> FRenderDeferred) and Assigned(FOwner) then
  begin
    if FRenderDeferred then
      TOSWObjectEffects(FOwner).FDeferredCount := TOSWObjectEffects(FOwner).FDeferredCount - 1
    else
      TOSWObjectEffects(FOwner).FDeferredCount := TOSWObjectEffects(FOwner).FDeferredCount + 1;
    FRenderDeferred := Value;
  end;
end;
{ @end $4CC92C }

{ @routine $4CC950 TOSWObjectEffect_WriteToFiler }
procedure TOSWObjectEffect.WriteToFiler(Writer: TWriter);
begin
  inherited;
  Writer.WriteInteger(0);
  Writer.WriteBoolean(FRenderDeferred);
end;
{ @end $4CC950 }

{ @routine $4CC978 TOSWObjectEffect_ReadFromFiler }
procedure TOSWObjectEffect.ReadFromFiler(Reader: TReader);
begin
  inherited;
  Reader.ReadInteger;
  SetDeferred(Reader.ReadBoolean);
end;
{ @end $4CC978 }

{ @routine $4CC9A4 TOSWObjectEffect_Create }
constructor TOSWObjectEffect.Create(AOwner: TOSWCollection);
begin
  inherited;
  FRenderDeferred := False;
end;
{ @end $4CC9A4 }

{ @routine $4CC9E0 TOSWObjectEffect_Destroy }
destructor TOSWObjectEffect.Destroy;
begin
  SetDeferred(False);
  inherited;
end;
{ @end $4CC9E0 }

{ @routine $4CCA10 TOSWObjectEffect_Assign }
procedure TOSWObjectEffect.Assign(Source: TPersistent);
begin
  if Source is TOSWObjectEffect then
    SetDeferred(TOSWObjectEffect(Source).FRenderDeferred);
  inherited;
end;
{ @end $4CCA10 }

{ @routine $4CCA40 TOSWObjectEffect_SetBoolProperty }
procedure TOSWObjectEffect.SetBoolProperty(const Key: AnsiString; Value: Boolean);
begin
  if SysUtils.SameText(Key, 'Deferred') then SetDeferred(Value);
end;
{ @end $4CCA40 }

{ @routine $4CCA7C TOSWObjectEffect_GetBoolProperty }
function TOSWObjectEffect.GetBoolProperty(const Key: AnsiString): Boolean;
begin
  if SameText(Key, 'Deferred') then
    Result := FRenderDeferred
  else
    Result := False;
end;
{ @end $4CCA7C }

{ @routine $4CCAB4 TOSWObjectEffect_LoadFromStruct }
function TOSWObjectEffect.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := inherited LoadFromStruct(Node);
  if Assigned(Node) then
    SetDeferred(Node.ReadAsBoolean('Deferred', FRenderDeferred));
end;
{ @end $4CCAB4 }

{ @routine $4CCAFC TOSWObjectEffect_SaveToStruct }
function TOSWObjectEffect.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := inherited SaveToStruct(Node);
  if Assigned(Node) then
    Node.WriteAsBoolean('Deferred', FRenderDeferred);
end;
{ @end $4CCAFC }

{ @routine $4CCB3C TOSWObjectEffect_IsPreEffect }
class function TOSWObjectEffect.IsPreEffect: Boolean;
begin
  Result := False;
end;
{ @end $4CCB3C }

{ @routine $4CCB40 TOSWObjectEffect_IsPostEffect }
class function TOSWObjectEffect.IsPostEffect: Boolean;
begin
  Result := False;
end;
{ @end $4CCB40 }

{ @routine $4CCB44 TOSWObjectEffect_IsAfterEffect }
class function TOSWObjectEffect.IsAfterEffect: Boolean;
begin
  Result := False;
end;
{ @end $4CCB44 }

{ @routine $4CCB48 TOSWObjectEffect_IsDrawArrays }
class function TOSWObjectEffect.IsDrawArrays: Boolean;
begin
  Result := False;
end;
{ @end $4CCB48 }

{ @routine $4CCB4C TOSWObjectEffect_Render }
procedure TOSWObjectEffect.Render(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
end;
{ @end $4CCB4C }

{ @routine $4CCB50 TOSWObjectEffect_PreRender }
procedure TOSWObjectEffect.PreRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
end;
{ @end $4CCB50 }

{ @routine $4CCB54 TOSWObjectEffect_PostRender }
procedure TOSWObjectEffect.PostRender(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
begin
end;
{ @end $4CCB54 }

{ @routine $4CCB58 TOSWObjectEffect_PreRenderDrawArrays }
procedure TOSWObjectEffect.PreRenderDrawArrays(var RCI: TRenderContextInfo);
begin
end;
{ @end $4CCB58 }

{ @routine $4CCB5C TOSWObjectEffect_PostRenderDrawArrays }
procedure TOSWObjectEffect.PostRenderDrawArrays(var RCI: TRenderContextInfo);
begin
end;
{ @end $4CCB5C }

{ @routine $4CCB60 TOSWObjectEffect_DoApplyDrawArrays }
procedure TOSWObjectEffect.DoApplyDrawArrays(var RCI: TRenderContextInfo);
begin
end;
{ @end $4CCB60 }

{ @routine $4CCB64 TOSWObjectEffect_DoUnApplyDrawArrays }
procedure TOSWObjectEffect.DoUnApplyDrawArrays(var RCI: TRenderContextInfo);
begin
end;
{ @end $4CCB64 }

{ @routine $4CCB68 TOSWObjectEffect_GetOwnerAlphaBlend }
function TOSWObjectEffect.GetOwnerAlphaBlend: Single;
begin
  if Assigned(FOwner) then
    Result := TOSWObjectEffects(FOwner).FOwnerAlpha
  else
    Result := 1;
end;
{ @end $4CCB68 }

{ @routine $4CCB84 TOSWObjectEffect_SetOwnerAlphaBlend }
procedure TOSWObjectEffect.SetOwnerAlphaBlend(Value: Single);
begin
  if Assigned(FOwner) then
    TOSWObjectEffects(FOwner).FOwnerAlpha := Value;
end;
{ @end $4CCB84 }

class function TOSWObjectPreEffect.IsPreEffect: Boolean;
begin
  Result := True;
end;

{ @routine $4CCB98 TOSWObjectPostEffect_IsPostEffect }
class function TOSWObjectPostEffect.IsPostEffect: Boolean;
begin
  Result := True;
end;
{ @end $4CCB98 }

class function TOSWObjectAfterEffect.IsAfterEffect: Boolean;
begin
  Result := True;
end;

{ @routine $4CCB9C TOSWObjectPrePostEffect_IsPreEffect }
class function TOSWObjectPrePostEffect.IsPreEffect: Boolean;
begin
  Result := True;
end;
{ @end $4CCB9C }

{ @routine $4CCBA0 TOSWObjectPrePostEffect_IsPostEffect }
class function TOSWObjectPrePostEffect.IsPostEffect: Boolean;
begin
  Result := True;
end;
{ @end $4CCBA0 }

{ @routine $4CCBA4 TOSWObjectEffects_Create }
constructor TOSWObjectEffects.Create(AOwner: TPersistent);
begin
  FDeferredCount := 0;
  FOwnerAlpha := 1;
  inherited Create(AOwner);
end;
{ @end $4CCBA4 }

{ @routine $4CCBE8 TOSWObjectEffects_GetNamePath }
function TOSWObjectEffects.GetNamePath: AnsiString;
var
  OwnerPath: AnsiString;
begin
  Result := ClassName;
  if GetOwner <> nil then
  begin
    OwnerPath := GetOwner.GetNamePath;
    if OwnerPath <> '' then
      Result := OwnerPath + '.Effects';
  end;
end;
{ @end $4CCBE8 }

{ @routine $4CCC98 TOSWObjectEffects_ItemsClass }
class function TOSWObjectEffects.ItemsClass: TOSWCollectionItemClass;
begin
  Result := TOSWObjectEffect;
end;
{ @end $4CCC98 }

{ @routine $4CCCA0 TOSWObjectEffects_GetEffect }
function TOSWObjectEffects.GetEffect(Index: Integer): TOSWObjectEffect;
begin
  {$IFDEF FPC}
  Result := TOSWObjectEffect(Items.List^[Index]);
  {$ELSE}
  Result := TOSWObjectEffect(GetItems(Index));
  {$ENDIF}
end;
{ @end $4CCCA0 }

{ @routine $4CCCB4 TOSWObjectEffects_BeforeDestroyItem }
procedure TOSWObjectEffects.BeforeDestroyItem(Item: TOSWCollectionItem);
begin
  TOSWObjectEffect(Item).BeforeDestroy;
  TOSWObjectEffect(Item).SetDeferred(False);
end;
{ @end $4CCCB4 }

{ @routine $4CCCD0 TOSWObjectEffects_CanAdd }
function TOSWObjectEffects.CanAdd(ItemClass: TOSWCollectionItemClass): Boolean;
begin
  Result := TClass(ItemClass).InheritsFrom(TOSWObjectEffect) and inherited CanAdd(ItemClass);
end;
{ @end $4CCCD0 }

{ @routine $4CCD00 TOSWObjectEffects_DoProgress }
procedure TOSWObjectEffects.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
begin
  for I := FCount - 1 downto 0 do
    {$IFDEF FPC}
    TOSWObjectEffect(Items.List^[I]).DoProgress(Times);
    {$ELSE}
    TOSWObjectEffect(GetItems(I)).DoProgress(Times);
    {$ENDIF}
end;
{ @end $4CCD00 }

{ @routine $4CCD2C TOSWObjectEffects_RenderPreEffectsImmediate }
procedure TOSWObjectEffects.RenderPreEffectsImmediate(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
var
  I: Integer;
  {$IFDEF FPC}
  Effect: TOSWObjectEffect;
  {$ENDIF}
begin
  for I := 0 to FCount - 1 do
    {$IFDEF FPC}
    begin
      Effect := TOSWObjectEffect(Items.List^[I]);
      if Effect.IsPreEffect then
        Effect.PreRender(Buffer, RCI);
    end;
    {$ELSE}
    with TOSWObjectEffect(GetItems(I)) do
      if IsPreEffect then
        PreRender(Buffer, RCI);
    {$ENDIF}
end;
{ @end $4CCD2C }

{ @routine $4CCD80 TOSWObjectEffects_RenderPostEffectsImmediate }
procedure TOSWObjectEffects.RenderPostEffectsImmediate(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
var
  I: Integer;
  {$IFDEF FPC}
  Effect: TOSWObjectEffect;
  {$ENDIF}
begin
  for I := 0 to FCount - 1 do
    {$IFDEF FPC}
    begin
      Effect := TOSWObjectEffect(Items.List^[I]);
      if Effect.IsPostEffect then
        Effect.PostRender(Buffer, RCI)
      else if Effect.IsAfterEffect and Assigned(Buffer) then
        Buffer.FAfterRenderEffects.Add(Effect);
    end;
    {$ELSE}
    with TOSWObjectEffect(GetItems(I)) do
      if IsPostEffect then
        PostRender(Buffer, RCI)
      else if IsAfterEffect and Assigned(Buffer) then
        Buffer.FAfterRenderEffects.Add(GetItems(I));
    {$ENDIF}
end;
{ @end $4CCD80 }

{ @routine $4CCE00 TOSWObjectEffects_RequestPreEffects }
function TOSWObjectEffects.RequestPreEffects(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo): Boolean;
begin
  if (FDeferredCount > 0) and not RCI.RenderingDeferredObjects then
  begin
    Buffer.AddToDeferredList(TOSWBaseSceneObject(Owner),
      1 + TOSWBaseSceneObject(Owner).BarycenterSqrDistanceTo(RCI.CameraPosition), True);
    Result := False;
  end
  else
    Result := True;
end;
{ @end $4CCE00 }

{ @routine $4CCE50 TOSWObjectEffects_RenderPreEffects }
function TOSWObjectEffects.RenderPreEffects(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo): Boolean;
var
  I: Integer;
  {$IFDEF FPC}
  Effect: TOSWObjectEffect;
  {$ENDIF}
begin
  if (FDeferredCount > 0) and not RCI.RenderingDeferredObjects then
  begin
    Buffer.AddToDeferredList(TOSWBaseSceneObject(Owner),
      1 + TOSWBaseSceneObject(Owner).BarycenterSqrDistanceTo(RCI.CameraPosition), True);
    Result := False;
  end
  else
  begin
    for I := 0 to FCount - 1 do
      {$IFDEF FPC}
      begin
        Effect := TOSWObjectEffect(Items.List^[I]);
        if Effect.IsPreEffect then
          Effect.PreRender(Buffer, RCI);
      end;
      {$ELSE}
      with TOSWObjectEffect(GetItems(I)) do
        if IsPreEffect then
          PreRender(Buffer, RCI);
      {$ENDIF}
    Result := True;
  end;
end;
{ @end $4CCE50 }

{ @routine $4CCEF0 TOSWObjectEffects_RenderPostEffects }
procedure TOSWObjectEffects.RenderPostEffects(Buffer: TOSWSceneBuffer; var RCI: TRenderContextInfo);
var
  I: Integer;
  {$IFDEF FPC}
  Effect: TOSWObjectEffect;
  {$ENDIF}
begin
  for I := 0 to FCount - 1 do
    {$IFDEF FPC}
    begin
      Effect := TOSWObjectEffect(Items.List^[I]);
      if Effect.IsPostEffect then
        Effect.PostRender(Buffer, RCI)
      else if Effect.IsAfterEffect and Assigned(Buffer) then
        Buffer.FAfterRenderEffects.Add(Effect);
    end;
    {$ELSE}
    with TOSWObjectEffect(GetItems(I)) do
      if IsPostEffect then
        PostRender(Buffer, RCI)
      else if IsAfterEffect and Assigned(Buffer) then
        Buffer.FAfterRenderEffects.Add(GetItems(I));
    {$ENDIF}
end;
{ @end $4CCEF0 }

{ @routine $4CCF70 TOSWObjectEffects_RenderPreEffectsDrawArrays }
procedure TOSWObjectEffects.RenderPreEffectsDrawArrays(var RCI: TRenderContextInfo);
var
  I: Integer;
  Effect: TOSWObjectEffect;
begin
  for I := 0 to FCount - 1 do
  begin
    Effect := TOSWObjectEffect({$IFDEF FPC}Items.List^[I]{$ELSE}GetItems(I){$ENDIF});
    if Effect.IsDrawArrays and Effect.IsPreEffect then
      Effect.PreRenderDrawArrays(RCI);
  end;
end;
{ @end $4CCF70 }

{ @routine $4CCFBC TOSWObjectEffects_RenderPostEffectsDrawArrays }
procedure TOSWObjectEffects.RenderPostEffectsDrawArrays(var RCI: TRenderContextInfo);
var
  I: Integer;
  Effect: TOSWObjectEffect;
begin
  for I := 0 to FCount - 1 do
  begin
    Effect := TOSWObjectEffect({$IFDEF FPC}Items.List^[I]{$ELSE}GetItems(I){$ENDIF});
    if Effect.IsDrawArrays and Effect.IsPostEffect then
      Effect.PostRenderDrawArrays(RCI);
  end;
end;
{ @end $4CCFBC }

{ @routine $4CD008 TOSWCustomSceneObject_Create }
constructor TOSWCustomSceneObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMaterial := TOSWMaterial.Create(Self);
end;
{ @end $4CD008 }

{ @routine $4CD054 TOSWCustomSceneObject_Destroy }
destructor TOSWCustomSceneObject.Destroy;
begin
  inherited Destroy;
  FMaterial.Free;
end;
{ @end $4CD054 }

{ @routine $4CD084 TOSWCustomSceneObject_Assign }
procedure TOSWCustomSceneObject.Assign(Source: TPersistent);
begin
  if Source is TOSWCustomSceneObject then
  begin
    FMaterial.Assign(TOSWCustomSceneObject(Source).Material);
    FHint := TOSWCustomSceneObject(Source).FHint;
  end;
  inherited Assign(Source);
end;
{ @end $4CD084 }

{ @routine $4CD0D0 TOSWCustomSceneObject_Blended }
function TOSWCustomSceneObject.Blended: Boolean;
begin
  Result := FMaterial.Blended;
end;
{ @end $4CD0D0 }

{ @routine $4CD0DC TOSWCustomSceneObject_Loaded }
procedure TOSWCustomSceneObject.Loaded;
begin
  inherited Loaded;
  FMaterial.Loaded;
end;
{ @end $4CD0DC }

{ @routine $4CD0F4 TOSWCustomSceneObject_SetMaterial }
procedure TOSWCustomSceneObject.SetMaterial(const Value: TOSWMaterial);
begin
  FMaterial.Assign(Value);
end;
{ @end $4CD0F4 }

{ @routine $4CD104 TOSWCustomSceneObject_DestroyHandle }
procedure TOSWCustomSceneObject.DestroyHandle;
begin
  inherited DestroyHandle;
  FMaterial.DestroyHandles;
end;
{ @end $4CD104 }

{ @routine $4CD11C TOSWCustomSceneObject_DoRender }
procedure TOSWCustomSceneObject.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if RenderSelf then
  begin
    if Assigned(Scene) then
      Scene.CurrentObject := Self;
    if not RCI.IgnoreMaterials then
    begin
      FMaterial.Apply(RCI);
      repeat
        if (osDirectDraw in ObjectStyle) or RCI.Amalgamating then
          BuildList(RCI)
        else
          glCallList(GetHandle(RCI));
      until not FMaterial.UnApply(RCI);
    end
    else
      if (osDirectDraw in ObjectStyle) or RCI.Amalgamating then
        BuildList(RCI)
      else
        glCallList(GetHandle(RCI));
  end;
  if RenderChildren then
    Self.RenderChildren(0, FChildren.Count - 1, RCI);
end;
{ @end $4CD11C }

{ @routine $4CD1D8 TOSWSceneRootObject_Create }
constructor TOSWSceneRootObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw];
  FScene := TOSWScene(AOwner);
end;
{ @end $4CD1D8 }

{ @routine $4CD228 TOSWSceneRootObject_IsSceneRootObject }
class function TOSWSceneRootObject.IsSceneRootObject: Boolean;
begin
  Result := True;
end;
{ @end $4CD228 }

{ @routine $4CD22C TOSWCamera_Create }
constructor TOSWCamera.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFocalLength := 50;
  FDepthOfView := 100;
  FNearPlaneBias := 1;
  FDirection.Initialize(VectorMake(0, 0, -1, 0));
  FCameraStyle := csPerspective;
  FSceneScaleX := 1;
  FSceneScaleY := 1;
end;
{ @end $4CD22C }

{ @routine $4CD2C4 TOSWCamera_Destroy }
destructor TOSWCamera.Destroy;
begin
  SetTargetObject(nil);
  inherited Destroy;
end;
{ @end $4CD2C4 }

{ @routine $4CD2F4 TOSWCamera_AbsoluteVectorToTarget }
function TOSWCamera.AbsoluteVectorToTarget: TVector4f;
begin
  if Assigned(FTargetObject) then
  begin
    VectorSubtract(FTargetObject.AbsolutePositionAsAddress^, AbsolutePositionAsAddress^, Result);
    NormalizeVector(Result);
  end
  else
    Result := GetAbsoluteDirection;
end;
{ @end $4CD2F4 }

function TOSWCamera.AbsoluteRightVectorToTarget : TVector;
begin
   if TargetObject<>nil then begin
      VectorSubtract(TargetObject.AbsolutePositionAsAddress^, AbsolutePositionAsAddress^, Result);
      Result:=VectorCrossProduct(Result, AbsoluteUp);
      NormalizeVector(Result);
   end else Result:=AbsoluteRight;
end;

function TOSWCamera.AbsoluteUpVectorToTarget : TVector;
begin
   if TargetObject<>nil then
      Result:=VectorCrossProduct(AbsoluteRightVectorToTarget, AbsoluteVectorToTarget)
   else Result:=AbsoluteUp;
end;

{ @routine $4CD334 TOSWCamera_ApplyProjection }
procedure TOSWCamera.ApplyProjection(const View: TRectangle; Width, Height, DPI: Integer;
  Depth: Single);
const
  DepthProjectionEpsilon: Single = 0.0001; // @addr $8F4DEC
var
  Left, Right, Top, Bottom, FarClip, MaxDimension, Ratio, Scale: Double;
  Matrix: TMatrix;
begin
  if (Width <= 0) or (Height <= 0) then
    Exit;
  if FCameraStyle = csOrtho2D then
  begin
    gluOrtho2D(0, Width, 0, Height);
  end
  else if FCameraStyle = csCustom then
  begin
    if Assigned(FOnCustomPerspective) then
      FOnCustomPerspective(View, Width, Height, DPI, FViewportRadius);
  end
  else
  begin
    MaxDimension := Width;
    if Height > MaxDimension then
      MaxDimension := Height;

    if FCameraStyle in [csPerspective, csInfinitePerspective] then
      Scale := FNearPlaneBias / (Width * FSceneScaleX)
    else
      Scale := 100 * FNearPlaneBias / (Width * FFocalLength * FSceneScaleX);

    Ratio := (2 * View.Right + 2 * View.Left - Width) * Scale;
    Right := Ratio * Width / (2 * MaxDimension);
    Ratio := (Width - 2 * View.Left) * Scale;
    Left := -Ratio * Width / (2 * MaxDimension);

    if FCameraStyle in [csPerspective, csInfinitePerspective] then
      Scale := FNearPlaneBias / (Height * FSceneScaleY)
    else
      Scale := 100 * FNearPlaneBias / (Height * FFocalLength * FSceneScaleY);

    Ratio := (2 * View.Bottom + 2 * View.Top - Height) * Scale;
    Top := Ratio * Height / (2 * MaxDimension);
    Ratio := (Height - 2 * View.Top) * Scale;
    Bottom := -Ratio * Height / (2 * MaxDimension);

    FarClip := FFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias + Depth;
    case FCameraStyle of
      csPerspective:
        glFrustum(Left, Right, Bottom, Top, (FFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias), FarClip);
      csInfinitePerspective:
        begin
          Matrix := IdentityHmgMatrix;
          Matrix[0][0] := (FFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias) * 2 / (Right - Left);
          Matrix[1][1] := (FFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias) * 2 / (Top - Bottom);
          Matrix[2][0] := (Right + Left) / (Right - Left);
          Matrix[2][1] := (Top + Bottom) / (Top - Bottom);
          Matrix[2][2] := DepthProjectionEpsilon - 1;
          Matrix[2][3] := -1;
          Matrix[3][2] := (FFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias) * (DepthProjectionEpsilon - 2);
          Matrix[3][3] := 0;
          glMultMatrixf(@Matrix);
        end;
      csOrthogonal:
        glOrtho(Left, Right, Bottom, Top, (FFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias), FarClip);
    end;
  end;
end;
{ @end $4CD334 }

procedure TOSWCamera.ApplyProjectionFocalLength(const View: TRectangle; Width, Height, DPI: Integer;
  LensFocalLength: Single); // @identity ApplyProjectionFocalLengthWithCameraScale
const
  ScaledProjectionEpsilon: Single = 0.0001;
var
  Left, Right, Top, Bottom, FarClip, MaxDimension, Ratio, Scale: Double;
  Matrix: TMatrix;
begin
  if (Width <= 0) or (Height <= 0) then
    Exit;
  if FCameraStyle = csOrtho2D then
  begin
    gluOrtho2D(0, Width, 0, Height);
  end
  else if FCameraStyle = csCustom then
  begin
    if Assigned(FOnCustomPerspective) then
      FOnCustomPerspective(View, Width, Height, DPI, FViewportRadius);
  end
  else
  begin
    MaxDimension := Width;
    if Height > MaxDimension then
      MaxDimension := Height;

    if FCameraStyle in [csPerspective, csInfinitePerspective] then
      Scale := FNearPlaneBias / (Width * FSceneScaleX)
    else
      Scale := 100 * FNearPlaneBias / (Width * LensFocalLength * FSceneScaleX);

    Ratio := (2 * View.Right + 2 * View.Left - Width) * Scale;
    Right := Ratio * Width / (2 * MaxDimension);
    Ratio := (Width - 2 * View.Left) * Scale;
    Left := -Ratio * Width / (2 * MaxDimension);

    if FCameraStyle in [csPerspective, csInfinitePerspective] then
      Scale := FNearPlaneBias / (Height * FSceneScaleY)
    else
      Scale := 100 * FNearPlaneBias / (Height * LensFocalLength * FSceneScaleY);

    Ratio := (2 * View.Bottom + 2 * View.Top - Height) * Scale;
    Top := Ratio * Height / (2 * MaxDimension);
    Ratio := (Height - 2 * View.Top) * Scale;
    Bottom := -Ratio * Height / (2 * MaxDimension);

    FarClip := LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias + FDepthOfView;
    case FCameraStyle of
      csPerspective:
        glFrustum(Left, Right, Bottom, Top, (LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias), FarClip);
      csInfinitePerspective:
        begin
          Matrix := IdentityHmgMatrix;
          Matrix[0][0] := (LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias) * 2 / (Right - Left);
          Matrix[1][1] := (LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias) * 2 / (Top - Bottom);
          Matrix[2][0] := (Right + Left) / (Right - Left);
          Matrix[2][1] := (Top + Bottom) / (Top - Bottom);
          Matrix[2][2] := ScaledProjectionEpsilon - 1;
          Matrix[2][3] := -1;
          Matrix[3][2] := (LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias) * (ScaledProjectionEpsilon - 2);
          Matrix[3][3] := 0;
          glMultMatrixf(@Matrix);
        end;
      csOrthogonal:
        glOrtho(Left, Right, Bottom, Top, (LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias), FarClip);
    end;
  end;
end;

{ @routine $4CD798 TOSWCamera_ApplyProjectionFocalLength }
procedure TOSWCamera.ApplyProjectionFocalLength(const View: TRectangle; Width, Height, DPI: Integer;
  LensFocalLength, ScaleX, ScaleY: Single);
const
  ScaledProjectionEpsilon: Single = 0.0001; // @addr $8F4DF0
var
  Left, Right, Top, Bottom, FarClip, MaxDimension, Ratio, Scale: Double;
  Matrix: TMatrix;
begin
  if (Width <= 0) or (Height <= 0) then
    Exit;
  if FCameraStyle = csOrtho2D then
  begin
    gluOrtho2D(0, Width, 0, Height);
  end
  else if FCameraStyle = csCustom then
  begin
    if Assigned(FOnCustomPerspective) then
      FOnCustomPerspective(View, Width, Height, DPI, FViewportRadius);
  end
  else
  begin
    MaxDimension := Width;
    if Height > MaxDimension then
      MaxDimension := Height;

    if FCameraStyle in [csPerspective, csInfinitePerspective] then
      Scale := FNearPlaneBias / (Width * ScaleX)
    else
      Scale := 100 * FNearPlaneBias / (Width * LensFocalLength * ScaleX);

    Ratio := (2 * View.Right + 2 * View.Left - Width) * Scale;
    Right := Ratio * Width / (2 * MaxDimension);
    Ratio := (Width - 2 * View.Left) * Scale;
    Left := -Ratio * Width / (2 * MaxDimension);

    if FCameraStyle in [csPerspective, csInfinitePerspective] then
      Scale := FNearPlaneBias / (Height * ScaleY)
    else
      Scale := 100 * FNearPlaneBias / (Height * LensFocalLength * ScaleY);

    Ratio := (2 * View.Bottom + 2 * View.Top - Height) * Scale;
    Top := Ratio * Height / (2 * MaxDimension);
    Ratio := (Height - 2 * View.Top) * Scale;
    Bottom := -Ratio * Height / (2 * MaxDimension);

    FarClip := LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias + FDepthOfView;
    case FCameraStyle of
      csPerspective:
        glFrustum(Left, Right, Bottom, Top, (LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias), FarClip);
      csInfinitePerspective:
        begin
          Matrix := IdentityHmgMatrix;
          Matrix[0][0] := (LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias) * 2 / (Right - Left);
          Matrix[1][1] := (LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias) * 2 / (Top - Bottom);
          Matrix[2][0] := (Right + Left) / (Right - Left);
          Matrix[2][1] := (Top + Bottom) / (Top - Bottom);
          Matrix[2][2] := ScaledProjectionEpsilon - 1;
          Matrix[2][3] := -1;
          Matrix[3][2] := (LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias) * (ScaledProjectionEpsilon - 2);
          Matrix[3][3] := 0;
          glMultMatrixf(@Matrix);
        end;
      csOrthogonal:
        glOrtho(Left, Right, Bottom, Top, (LensFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias), FarClip);
    end;
  end;
end;
{ @end $4CD798 }

procedure TOSWCamera.ApplyModelView;
var
  Direction, UpVector, Position: TVector;
  ParentMatrix: TMatrix;
begin
  if Assigned(FDeferredApply) then
    FDeferredApply(Self)
  else
  begin
    if Assigned(FTargetObject) then
    begin
      Direction := FTargetObject.AbsolutePositionAsAddress^;
      Position := AbsolutePositionAsAddress^;
      VectorSubtract(Direction, Position, UpVector);
      NormalizeVector(UpVector);
      gluLookAt(Position[0], Position[1], Position[2], Direction[0], Direction[1], Direction[2],
        FUp.FCoords[0], FUp.FCoords[1], FUp.FCoords[2]);
    end
    else
    begin
      ParentMatrix := FParent.AbsoluteMatrixAsAddress^;
      Position := AbsolutePositionAsAddress^;
      Direction := VectorTransform(FDirection.FCoords, ParentMatrix);
      UpVector := VectorTransform(FUp.FCoords, ParentMatrix);
      gluLookAt(Position[0], Position[1], Position[2],
        Position[0] + Direction[0], Position[1] + Direction[1], Position[2] + Direction[2],
        UpVector[0], UpVector[1], UpVector[2]);
    end;
    ClearStructureChanged;
  end;
end;

{ @routine $4CDBDC TOSWCamera_Apply }
procedure TOSWCamera.Apply;
var
  Direction, UpVector, Position: TVector;
  ParentMatrix: TMatrix;
begin
  if Assigned(FDeferredApply) then
    FDeferredApply(Self)
  else
  begin
    if Assigned(FTargetObject) then
    begin
      Direction := FTargetObject.AbsolutePositionAsAddress^;
      Position := AbsolutePositionAsAddress^;
      VectorSubtract(Direction, Position, UpVector);
      NormalizeVector(UpVector);
      FLastDirection := UpVector;
      gluLookAt(Position[0], Position[1], Position[2], Direction[0], Direction[1], Direction[2],
        FUp.FCoords[0], FUp.FCoords[1], FUp.FCoords[2]);
    end
    else
    begin
      ParentMatrix := FParent.AbsoluteMatrixAsAddress^;
      Position := AbsolutePositionAsAddress^;
      Direction := VectorTransform(FDirection.FCoords, ParentMatrix);
      FLastDirection := Direction;
      UpVector := VectorTransform(FUp.FCoords, ParentMatrix);
      gluLookAt(Position[0], Position[1], Position[2],
        Position[0] + Direction[0], Position[1] + Direction[1], Position[2] + Direction[2],
        UpVector[0], UpVector[1], UpVector[2]);
    end;
    ClearStructureChanged;
  end;
end;
{ @end $4CDBDC }

{ @routine $4CDD9C TOSWCamera_ApplyPerspective }
procedure TOSWCamera.ApplyPerspective(const View: TRectangle; Width, Height, DPI: Integer);
const
  InfiniteProjectionEpsilon: Single = 0.0001; // @addr $8F4DF4
var
  Left, Right, Top, Bottom, FarClip, MaxDimension, Ratio, Scale: Double;
  Matrix: TMatrix;
begin
  if (Width <= 0) or (Height <= 0) then
    Exit;
  if FCameraStyle = csOrtho2D then
  begin
    gluOrtho2D(0, Width, 0, Height);
    NearPlane := -1;
    FViewportRadius := VectorLength(Width, Height) / 2;
  end
  else if FCameraStyle = csCustom then
  begin
    FViewportRadius := VectorLength(Width, Height) / 2;
    if Assigned(FOnCustomPerspective) then
      FOnCustomPerspective(View, Width, Height, DPI, FViewportRadius);
  end
  else
  begin
    MaxDimension := Width;
    if Height > MaxDimension then
      MaxDimension := Height;

    if FCameraStyle in [csPerspective, csInfinitePerspective] then
      Scale := FNearPlaneBias / (Width * FSceneScaleX)
    else
      Scale := 100 * FNearPlaneBias / (Width * FFocalLength * FSceneScaleX);

    Ratio := (2 * View.Right + 2 * View.Left - Width) * Scale;
    Right := Ratio * Width / (2 * MaxDimension);
    Ratio := (Width - 2 * View.Left) * Scale;
    Left := -Ratio * Width / (2 * MaxDimension);

    if FCameraStyle in [csPerspective, csInfinitePerspective] then
      Scale := FNearPlaneBias / (Height * FSceneScaleY)
    else
      Scale := 100 * FNearPlaneBias / (Height * FFocalLength * FSceneScaleY);

    Ratio := (2 * View.Bottom + 2 * View.Top - Height) * Scale;
    Top := Ratio * Height / (2 * MaxDimension);
    Ratio := (Height - 2 * View.Top) * Scale;
    Bottom := -Ratio * Height / (2 * MaxDimension);

    NearPlane := FFocalLength * 2 * DPI / (25.4 * MaxDimension) * FNearPlaneBias;
    FarClip := NearPlane + FDepthOfView;
    case FCameraStyle of
      csPerspective:
        glFrustum(Left, Right, Bottom, Top, NearPlane, FarClip);
      csInfinitePerspective:
        begin
          Matrix := IdentityHmgMatrix;
          Matrix[0][0] := 2 * NearPlane / (Right - Left);
          Matrix[1][1] := 2 * NearPlane / (Top - Bottom);
          Matrix[2][0] := (Right + Left) / (Right - Left);
          Matrix[2][1] := (Top + Bottom) / (Top - Bottom);
          Matrix[2][2] := InfiniteProjectionEpsilon - 1;
          Matrix[2][3] := -1;
          Matrix[3][2] := (InfiniteProjectionEpsilon - 2) * NearPlane;
          Matrix[3][3] := 0;
          glMultMatrixf(@Matrix);
        end;
      csOrthogonal:
        glOrtho(Left, Right, Bottom, Top, NearPlane, FarClip);
    end;
    FViewportRadius := VectorLength(Right, Top) / NearPlane;
  end;
end;
{ @end $4CDD9C }

{ @routine $4CE23C TOSWCamera_DoBaseRender }
procedure TOSWCamera.DoBaseRender(const View: TRectangle; DPI: Integer;
  Objects: TPersistentObjectList; var ExistingContext: TRenderContextInfo; UseExistingContext: Boolean;
  var ModelView: TMatrix; ApplyCamera: Boolean);
var
  SavedCamera: TOSWCamera;
  Index: Integer;
  RCI: TRenderContextInfo;
  Projection, OriginalModelView: TMatrix;
begin
  glViewport(View.Left, View.Top, View.Right, View.Bottom);
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glMatrixMode(GL_PROJECTION);
  glLoadIdentity;
  ApplyPerspective(View, View.Right, View.Bottom, DPI);
  glGetFloatv(GL_PROJECTION_MATRIX, @Projection);
  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity;
  SavedCamera := Scene.CurrentCamera;
  Scene.CurrentCamera := Self;
  OriginalModelView := ModelView;
  if ApplyCamera then
  begin
    Apply;
    glMultMatrixf(@ModelView);
    glGetFloatv(GL_MODELVIEW_MATRIX, @ModelView);
  end
  else
    glLoadMatrixf(@ModelView);
  Scene.CurrentBuffer.PushModelViewMatrix(ModelView);
  Scene.CurrentBuffer.PushProjectionMatrix(Projection);

  if UseExistingContext then
  begin
    for Index := 0 to Objects.Count - 1 do
      with TOSWBaseSceneObject(Objects.List^[Index]) do
        if FVisible then
        begin
          glPushMatrix;
          glMultMatrixf(AbsoluteMatrixAsAddress);
          DoRender(ExistingContext, True, GetCount > 0);
          glPopMatrix;
        end;
  end
  else
  begin
    FillChar(RCI, SizeOf(RCI), 0);
    RCI.Scene := Scene;
    RCI.ObjectsSorting := Scene.FObjectsSorting;
    RCI.VisibilityCulling := Scene.FVisibilityCulling;
    RCI.FaceCulling := Scene.CurrentBuffer.FaceCulling;
    RCI.DrawState := dsRendering;
    RCI.AmbientColor := Scene.CurrentBuffer.AmbientColor.Channels;
    RCI.CameraPosition := VectorTransform(AbsolutePositionAsAddress^, OriginalModelView);
    RCI.CameraDirection := VectorTransform(FLastDirection, OriginalModelView);
    NormalizeVector(RCI.CameraDirection);
    RCI.CameraDirection[3] := 0;
    with RCI.Frustum do
    begin
      ViewPosition := RCI.CameraPosition;
      ViewDirection := RCI.CameraDirection;
      ClipDistance := FViewportRadius;
      FarClip := NearPlane + FDepthOfView;
      Planes := ExtractFrustumFromModelViewProjection(MatrixMultiply(ModelView, Projection));
    end;
    RCI.ViewportSize.cx := View.Right;
    RCI.ViewportSize.cy := View.Bottom;
    RCI.PixelsPerInch := Scene.CurrentBuffer.PixelsPerInch;
    RCI.ViewMatrix := @ModelView;
    RCI.States := Scene.CurrentBuffer.States;
    RCI.ProxySubObject := False;
    RCI.IgnoreMaterials := (roNoColorBuffer in Scene.CurrentBuffer.ContextOptions) or (RCI.DrawState = dsPicking);

    for Index := 0 to Objects.Count - 1 do
      with TOSWBaseSceneObject(Objects.List^[Index]) do
        if FVisible then
        begin
          glPushMatrix;
          glMultMatrixf(AbsoluteMatrixAsAddress);
          DoRender(RCI, True, GetCount > 0);
          glPopMatrix;
        end;
  end;

  Scene.CurrentBuffer.PopModelViewMatrix;
  Scene.CurrentBuffer.PopProjectionMatrix;
  Scene.CurrentCamera := SavedCamera;
  glViewport(Scene.CurrentBuffer.Viewport.Left, Scene.CurrentBuffer.Viewport.Top,
    Scene.CurrentBuffer.Viewport.Right, Scene.CurrentBuffer.Viewport.Bottom);
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
  glMatrixMode(GL_PROJECTION);
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
end;
{ @end $4CE23C }

procedure TOSWCamera.DoBaseRender(const View: TRectangle; DPI: Integer;
  Objects: TPersistentObjectList;
  var ModelView: TMatrix; ApplyCamera: Boolean); // @identity DoBaseRenderObjects
var
  SavedCamera: TOSWCamera;
  Index: Integer;
  RCI: TRenderContextInfo;
  Projection, OriginalModelView: TMatrix;
begin
  glViewport(View.Left, View.Top, View.Right, View.Bottom);
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glMatrixMode(GL_PROJECTION);
  glLoadIdentity;
  ApplyPerspective(View, View.Right, View.Bottom, DPI);
  glGetFloatv(GL_PROJECTION_MATRIX, @Projection);
  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity;
  SavedCamera := Scene.CurrentCamera;
  Scene.CurrentCamera := Self;
  OriginalModelView := ModelView;
  if ApplyCamera then
  begin
    Apply;
    glMultMatrixf(@ModelView);
    glGetFloatv(GL_MODELVIEW_MATRIX, @ModelView);
  end
  else
    glLoadMatrixf(@ModelView);
  Scene.CurrentBuffer.PushModelViewMatrix(ModelView);
  Scene.CurrentBuffer.PushProjectionMatrix(Projection);

  FillChar(RCI, SizeOf(RCI), 0);
  RCI.Scene := Scene;
  RCI.ObjectsSorting := Scene.FObjectsSorting;
  RCI.VisibilityCulling := Scene.FVisibilityCulling;
  RCI.FaceCulling := Scene.CurrentBuffer.FaceCulling;
  RCI.DrawState := dsRendering;
  RCI.AmbientColor := Scene.CurrentBuffer.AmbientColor.Channels;
  RCI.CameraPosition := VectorTransform(AbsolutePositionAsAddress^, OriginalModelView);
  RCI.CameraDirection := VectorTransform(FLastDirection, OriginalModelView);
  NormalizeVector(RCI.CameraDirection);
  RCI.CameraDirection[3] := 0;
  with RCI.Frustum do
  begin
    ViewPosition := RCI.CameraPosition;
    ViewDirection := RCI.CameraDirection;
    ClipDistance := FViewportRadius;
    FarClip := NearPlane + FDepthOfView;
    Planes := ExtractFrustumFromModelViewProjection(MatrixMultiply(ModelView, Projection));
  end;
  RCI.ViewportSize.cx := View.Right;
  RCI.ViewportSize.cy := View.Bottom;
  RCI.PixelsPerInch := Scene.CurrentBuffer.PixelsPerInch;
  RCI.ViewMatrix := @ModelView;
  RCI.States := Scene.CurrentBuffer.States;
  RCI.ProxySubObject := False;
  RCI.IgnoreMaterials := (roNoColorBuffer in Scene.CurrentBuffer.ContextOptions) or (RCI.DrawState = dsPicking);

  for Index := 0 to Objects.Count - 1 do
    with TOSWBaseSceneObject(Objects.List^[Index]) do
      if FVisible then
      begin
        glPushMatrix;
        glMultMatrixf(AbsoluteMatrixAsAddress);
        DoRender(RCI, True, GetCount > 0);
        glPopMatrix;
      end;

  Scene.CurrentBuffer.PopModelViewMatrix;
  Scene.CurrentBuffer.PopProjectionMatrix;
  Scene.CurrentCamera := SavedCamera;
  glViewport(Scene.CurrentBuffer.Viewport.Left, Scene.CurrentBuffer.Viewport.Top,
    Scene.CurrentBuffer.Viewport.Right, Scene.CurrentBuffer.Viewport.Bottom);
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
  glMatrixMode(GL_PROJECTION);
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
end;

procedure TOSWCamera.DoBaseRender(const View: TRectangle; DPI: Integer; BaseObject: TOSWBaseSceneObject;
  UseExistingContext: Boolean; var ExistingContext: TRenderContextInfo); // @identity DoBaseRenderObject
var
  SavedCamera: TOSWCamera;
  RCI: TRenderContextInfo;
  Projection, ModelView: TMatrix;
begin
  glViewport(View.Left, View.Top, View.Right, View.Bottom);
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glMatrixMode(GL_PROJECTION);
  glLoadIdentity;
  ApplyPerspective(View, View.Right, View.Bottom, DPI);
  glGetFloatv(GL_PROJECTION_MATRIX, @Projection);
  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity;
  SavedCamera := Scene.CurrentCamera;
  Scene.CurrentCamera := Self;
  Apply;
  glGetFloatv(GL_MODELVIEW_MATRIX, @ModelView);
  Scene.CurrentBuffer.PushModelViewMatrix(ModelView);
  Scene.CurrentBuffer.PushProjectionMatrix(Projection);

  if UseExistingContext then
  begin
    if BaseObject = nil then
      Render(ExistingContext)
    else
      BaseObject.Render(ExistingContext);
  end
  else
  begin
    FillChar(RCI, SizeOf(RCI), 0);
    RCI.Scene := Scene;
    RCI.ObjectsSorting := Scene.FObjectsSorting;
    RCI.VisibilityCulling := Scene.FVisibilityCulling;
    RCI.FaceCulling := Scene.CurrentBuffer.FaceCulling;
    RCI.DrawState := dsRendering;
    RCI.AmbientColor := Scene.CurrentBuffer.AmbientColor.Channels;
    RCI.CameraPosition := VectorTransform(AbsolutePositionAsAddress^, ModelView);
    RCI.CameraDirection := VectorTransform(FLastDirection, ModelView);
    NormalizeVector(RCI.CameraDirection);
    RCI.CameraDirection[3] := 0;
    with RCI.Frustum do
    begin
      ViewPosition := RCI.CameraPosition;
      ViewDirection := RCI.CameraDirection;
      ClipDistance := FViewportRadius;
      FarClip := NearPlane + FDepthOfView;
      Planes := ExtractFrustumFromModelViewProjection(MatrixMultiply(ModelView, Projection));
    end;
    RCI.ViewportSize.cx := View.Right;
    RCI.ViewportSize.cy := View.Bottom;
    RCI.PixelsPerInch := Scene.CurrentBuffer.PixelsPerInch;
    RCI.ViewMatrix := @ModelView;
    RCI.States := Scene.CurrentBuffer.States;
    RCI.ProxySubObject := False;
    RCI.IgnoreMaterials := (roNoColorBuffer in Scene.CurrentBuffer.ContextOptions) or (RCI.DrawState = dsPicking);

    if BaseObject = nil then
      Render(RCI)
    else
      BaseObject.Render(RCI);
  end;

  Scene.CurrentBuffer.PopModelViewMatrix;
  Scene.CurrentBuffer.PopProjectionMatrix;
  Scene.CurrentCamera := SavedCamera;
  glViewport(Scene.CurrentBuffer.Viewport.Left, Scene.CurrentBuffer.Viewport.Top,
    Scene.CurrentBuffer.Viewport.Right, Scene.CurrentBuffer.Viewport.Bottom);
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
  glMatrixMode(GL_PROJECTION);
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
end;

procedure TOSWCamera.AutoLeveling(Factor: Single);
var
  rightVector, rotAxis: TVector;
  angle: Single;
begin
   angle:=RadToDeg(arccos(VectorDotProduct(FUp.AsVector, YVector)));
   rotAxis:=VectorCrossProduct(YHmgVector, FUp.AsVector);
   if (angle > 1) and (VectorLength(rotAxis) > 0) then begin
      rightVector:=VectorCrossProduct(FDirection.AsVector, FUp.AsVector);
      FUp.Rotate(AffineVectorMake(rotAxis), Angle / (10*Factor));
      FUp.Normalize;
      FDirection.DirectVector:=VectorCrossProduct(FUp.AsVector, rightVector);
      FRotation.Z := -RadToDeg(ArcTan2(RightVector[1], VectorLength(RightVector[0], RightVector[2])));
   end;
end;

{ @routine $4CE638 TOSWCamera_Notification }
procedure TOSWCamera.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FTargetObject) then SetTargetObject(nil);
  inherited;
end;
{ @end $4CE638 }

{ @routine $4CE668 TOSWCamera_SetTargetObject }
procedure TOSWCamera.SetTargetObject(Value: TOSWBaseSceneObject);
begin
  if Value <> FTargetObject then
  begin
    if Assigned(FTargetObject) then
      FTargetObject.RemoveFreeNotification(Self);
    FTargetObject := Value;
    if Assigned(FTargetObject) then
      FTargetObject.FreeNotification(Self);
    TransformationChanged;
  end;
end;
{ @end $4CE668 }

procedure TOSWCamera.Reset;
var
  Extent: Single;
begin
  FRotation.Z := 0;
  FFocalLength := 50;
  with FScene.CurrentBuffer do
  begin
    glMatrixMode(GL_PROJECTION);
    glLoadIdentity;
    ApplyPerspective(Viewport, Viewport.Right, Viewport.Bottom, PixelsPerInch);
    FUp.DirectVector := YHmgVector;
    if Viewport.Bottom < Viewport.Right then
      Extent := Viewport.Bottom * 0.25
    else
      Extent := Viewport.Right * 0.25;
  end;
  FPosition.SetPoint(0, 0, NearPlane * Extent);
  FDirection.SetVector(0, 0, -1, 0);
  TransformationChanged;
end;

procedure TOSWCamera.ZoomAll;
var
   extent: Single;
begin
   with Scene.CurrentBuffer do begin
      if Viewport.Bottom<Viewport.Right then
         Extent:=Viewport.Bottom * 0.25
      else Extent:=Viewport.Right * 0.25;
      FPosition.DirectVector:=NullHmgPoint;
      Move(-NearPlane * Extent);
      FDirection.SetVector(-FPosition.X, -FPosition.Y, -FPosition.Z, 0);
     end;
end;

procedure TOSWCamera.RotateObject(obj : TOSWBaseSceneObject; pitchDelta, turnDelta : Single;
                                 rollDelta : Single = 0);
var
   resMat : TMatrix;
   vDir, vUp, vRight : TVector;
   v : TAffineVector;
   position1:TVEctor;
   Scale1:TVector;
begin

   vUp:=AbsoluteUp;
   if TargetObject<>nil then begin
      vDir:=AbsoluteVectorToTarget;
      vRight:=VectorCrossProduct(vDir, vUp);
      vUp:=VectorCrossProduct(vRight, vDir);
   end else begin
      vDir:=AbsoluteDirection;
      vRight:=VectorCrossProduct(vDir, vUp);
   end;

   Scale1:=obj.Scale.AsVector;
   position1:=obj.Position.asVector;
     resMat:=obj.GetMatrix;
   NormalizeMatrix(resMat);
   if rollDelta<>0 then begin
      SetVector(v, obj.AbsoluteToLocal(vDir));
      resMat:=MatrixMultiply(CreateRotationMatrix(v, DegToRad(rollDelta)), resMat);
   end;
   if turnDelta<>0 then begin
      SetVector(v,obj.AbsoluteToLocal(vUp));
      resMat:=MatrixMultiply(CreateRotationMatrix(v, DegToRad(turnDelta)), resMat);
   end;
   if pitchDelta<>0 then begin
      SetVector(v, obj.AbsoluteToLocal(vRight));
      resMat:=MatrixMultiply(CreateRotationMatrix(v, DegToRad(pitchDelta)), resMat);
   end;
   obj.SetMatrix(resMat);
   obj.Scale.AsVector:=Scale1;
   obj.Position.AsVector:=Position1;
end;

procedure TOSWCamera.RotateTarget(pitchDelta, turnDelta : Single; rollDelta : Single = 0);
begin
   if Assigned(FTargetObject) then
      RotateObject(FTargetObject, pitchDelta, turnDelta, rollDelta)
end;

procedure TOSWCamera.MoveAroundTarget(pitchDelta, turnDelta : Single);
begin
   MoveObjectAround(FTargetObject, pitchDelta, turnDelta);
end;

{ @routine $4CE6A4 TOSWCamera_MoveAroundParentTarget }
procedure TOSWCamera.MoveAroundParentTarget(Pitch, Turn: Single);
var
  Start, Radial, Right, Position: TVector;
  Angle, Radius: Single;
begin
  if FTargetObject <> nil then
  begin
    Start := FPosition.FCoords;
    SetVector(Radial, Start);
    Radius := VectorLength(Radial);
    NormalizeVector(Radial);
    Right := VectorCrossProduct(FUp.FCoords, Radial);
    if VectorLength(Right) < 0.001 then SetVector(Right, XVector, 0)
    else NormalizeVector(Right);
    Angle := ArcCos(VectorDotProduct(FUp.FCoords, Radial));
    Angle := ClampValue(DegToRad(Pitch) + Angle, 0.025, Pi - 0.025);
    SetVector(Radial, FUp.FCoords);
    RotateVector(Radial, Right, -Angle);
    RotateVector(Radial, FUp.FCoords, -DegToRad(Turn));
    ScaleVector(Radial, Radius);
    Position := VectorAdd(FPosition.FCoords, VectorSubtract(Radial, Start));
    FPosition.AsVector := Position;
  end;
end;
{ @end $4CE6A4 }

procedure TOSWCamera.MoveInEyeSpace(forwardDistance, rightDistance, upDistance : Single);
var
   trVector : TVector;
begin
   trVector:=AbsoluteEyeSpaceVector(forwardDistance, rightDistance, upDistance);
   Position.Translate(FParent.AbsoluteToLocal(trVector));
end;

procedure TOSWCamera.MoveTargetInEyeSpace(forwardDistance, rightDistance, upDistance : Single);
var
   trVector : TVector;
begin
   if TargetObject<>nil then begin
      trVector:=AbsoluteEyeSpaceVector(forwardDistance, rightDistance, upDistance);
      TargetObject.Position.Translate(TargetObject.FParent.AbsoluteToLocal(trVector));
   end;
end;

function TOSWCamera.AbsoluteEyeSpaceVector(forwardDistance, rightDistance, upDistance : Single) : TVector;
begin
   Result:=NullHmgVector;
   if forwardDistance<>0 then
      CombineVector(Result, AbsoluteVectorToTarget, forwardDistance);
   if rightDistance<>0 then
      CombineVector(Result, AbsoluteRightVectorToTarget, rightDistance);
   if upDistance<>0 then
      CombineVector(Result, AbsoluteUpVectorToTarget, upDistance);
end;

{ @routine $4CE7FC TOSWCamera_AdjustDistanceToTarget }
procedure TOSWCamera.AdjustDistanceToTarget(Factor: Single);
var
  V: TVector;
begin
  if Assigned(FTargetObject) then
  begin
    V := VectorSubtract(AbsolutePositionAsAddress^, FTargetObject.AbsolutePositionAsAddress^);
    ScaleVector(V, -(1 - Factor));
    AddVector(V, AbsolutePositionAsAddress^);
    if Assigned(FParent) then V := FParent.AbsoluteToLocal(V);
    FPosition.SetAsVector(V);
  end;
end;
{ @end $4CE7FC }

function TOSWCamera.DistanceToTarget : Single;
var
   vect : TVector;
begin
   if Assigned(FTargetObject) then begin
      vect:=VectorSubtract(AbsolutePositionAsAddress^, TargetObject.AbsolutePositionAsAddress^);
      Result:=VectorLength(vect);
   end else Result:=1;
end;

function TOSWCamera.ScreenDeltaToVector(deltaX, deltaY : Integer; ratio : Single;
                                     const planeNormal : TVector) : TVector;
var
   screenY, screenX : TVector;
   screenYoutOfPlaneComponent : Single;
begin
   if Assigned(FTargetObject) then
      screenY:=VectorSubtract(TargetObject.AbsolutePositionAsAddress^, AbsolutePositionAsAddress^)
   else screenY:=Direction.AsVector;
   screenYoutOfPlaneComponent:=VectorDotProduct(screenY, planeNormal);
   screenY:=VectorCombine(screenY, planeNormal, 1, -screenYoutOfPlaneComponent);
   NormalizeVector(screenY);
   screenX:=VectorCrossProduct(screenY, planeNormal);
   Result:=VectorCombine(screenX, screenY, deltaX*ratio, deltaY*ratio);
end;

function TOSWCamera.ScreenDeltaToVectorXY(deltaX, deltaY : Integer; ratio : Single) : TVector;
var
   screenY : TVector;
   dxr, dyr, d : Single;
begin
   if Assigned(FTargetObject) then
      screenY:=VectorSubtract(TargetObject.AbsolutePositionAsAddress^, AbsolutePositionAsAddress^)
   else screenY:=Direction.AsVector;
   d:=VectorLength(screenY[0], screenY[1]);
   if d<=1e-10 then d:=ratio else d:=ratio/d;
   dxr:=deltaX*d;
   dyr:=deltaY*d;
   Result[0]:=screenY[1]*dxr+screenY[0]*dyr;
   Result[1]:=screenY[1]*dyr-screenY[0]*dxr;
   Result[2]:=0;
   Result[3]:=0;
end;

function TOSWCamera.ScreenDeltaToVectorXZ(deltaX, deltaY : Integer; ratio : Single) : TVector;
var
   screenY : TVector;
   d, dxr, dzr : Single;
begin
   if Assigned(fTargetObject) then
      screenY:=VectorSubtract(TargetObject.AbsolutePositionAsAddress^, AbsolutePositionAsAddress^)
   else screenY:=Direction.AsVector;
   d:=VectorLength(screenY[0], screenY[2]);
   if d<=1e-10 then d:=ratio else d:=ratio/d;
   dxr:=deltaX*d;
   dzr:=deltaY*d;
   Result[0]:=-screenY[2]*dxr+screenY[0]*dzr;
   Result[1]:=0;
   Result[2]:=screenY[2]*dzr+screenY[0]*dxr;
   Result[3]:=0;
end;

function TOSWCamera.ScreenDeltaToVectorYZ(deltaX, deltaY : Integer; ratio : Single) : TVector;
var
   screenY : TVector;
   d, dyr, dzr : single;
begin
   if Assigned(fTargetObject) then
      screenY:=VectorSubtract(TargetObject.AbsolutePositionAsAddress^,AbsolutePositionAsAddress^)
   else screenY:=Direction.AsVector;
   d:=VectorLength(screenY[1], screenY[2]);
   if d<=1e-10 then d:=ratio else d:=ratio/d;
   dyr:=deltaX*d;
   dzr:=deltaY*d;
   Result[0]:=0;
   Result[1]:=screenY[2]*dyr+screenY[1]*dzr;
   Result[2]:=screenY[2]*dzr-screenY[1]*dyr;
   Result[3]:=0;
end;

function TOSWCamera.PointInFront(const point: TVector): boolean;
begin
  result := PointIsInHalfSpace(point, AbsolutePositionAsAddress^, AbsoluteDirection);
end;

{ @routine $4CE890 TOSWCamera_SetDepthOfView }
procedure TOSWCamera.SetDepthOfView(Value: Single);
begin
  if FDepthOfView <> Value then
  begin
    FDepthOfView := Value;
    TransformationChanged;
  end;
end;
{ @end $4CE890 }

{ @routine $4CE8BC TOSWCamera_SetFocalLength }
procedure TOSWCamera.SetFocalLength(Value: Single);
begin
  if Value <= 0 then
    Value := 1;
  if FFocalLength <> Value then
  begin
    FFocalLength := Value;
    TransformationChanged;
  end;
end;
{ @end $4CE8BC }

{ @routine $4CE900 TOSWCamera_GetFieldOfView }
function TOSWCamera.GetFieldOfView(const ViewportDimension: Single): Single;
begin
  if FFocalLength = 0 then Result := 0
  else Result := OSWGeometry.RadToDeg(2 * OSWGeometry.ArcTan2(ViewportDimension * 0.5, FFocalLength));
end;
{ @end $4CE900 }

{ @routine $4CE96C TOSWCamera_SetFieldOfView }
procedure TOSWCamera.SetFieldOfView(const FieldOfView, ViewportDimension: Single);
begin
  SetFocalLength(ViewportDimension / (2 * OSWGeometry.Tan(OSWGeometry.DegToRad(FieldOfView / 2))));
end;
{ @end $4CE96C }

{ @routine $4CE9B4 TOSWCamera_GetZFar }
function TOSWCamera.GetZFar: Double;
begin
  Result := NearPlane + FDepthOfView;
end;
{ @end $4CE9B4 }

{ @routine $4CE9D0 TOSWCamera_GetZNear }
function TOSWCamera.GetZNear: Double;
begin
  Result := NearPlane;
end;
{ @end $4CE9D0 }

{ @routine $4CE9E4 TOSWCamera_SetCameraStyle }
procedure TOSWCamera.SetCameraStyle(Value: TOSWCameraStyle);
begin
  if Value <> FCameraStyle then
    FCameraStyle := Value;
end;
{ @end $4CE9E4 }

{ @routine $4CE9F4 TOSWCamera_SetSceneScaleX }
procedure TOSWCamera.SetSceneScaleX(Value: Single);
begin
  if Value = 0 then
    Value := 1;
  if FSceneScaleX <> Value then
    FSceneScaleX := Value;
end;
{ @end $4CE9F4 }

{ @routine $4CEA30 TOSWCamera_SetSceneScaleY }
procedure TOSWCamera.SetSceneScaleY(Value: Single);
begin
  if Value = 0 then
    Value := 1;
  if FSceneScaleY <> Value then
    FSceneScaleY := Value;
end;
{ @end $4CEA30 }

{ @routine $4CEA6C TOSWCamera_StoreSceneScale }
function TOSWCamera.StoreSceneScale: Boolean;
begin
  Result := (FSceneScaleX <> 1) and (FSceneScaleY <> 1);
end;
{ @end $4CEA6C }

{ @routine $4CEA9C TOSWCamera_SetNearPlaneBias }
procedure TOSWCamera.SetNearPlaneBias(Value: Single);
begin
  if Value <= 0 then
    Value := 1;
  if FNearPlaneBias <> Value then
    FNearPlaneBias := Value;
end;
{ @end $4CEA9C }

{ @routine $4CEAD8 TOSWCamera_StoreNearPlaneBias }
function TOSWCamera.StoreNearPlaneBias: Boolean;
begin
  Result := FNearPlaneBias <> 1;
end;
{ @end $4CEAD8 }

{ @routine $4CEAF4 TOSWCamera_DoRender }
procedure TOSWCamera.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if RenderChildren and (GetCount > 0) then
    Self.RenderChildren(0, GetCount - 1, RCI);
end;
{ @end $4CEAF4 }

{ @routine $4CEB2C TOSWCamera_RayCastIntersect }
function TOSWCamera.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean;
begin
  Result := False;
end;
{ @end $4CEB2C }

{ @routine $4CEB38 TOSWImmaterialSceneObject_DoRender }
procedure TOSWImmaterialSceneObject.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if RenderSelf then
    if (osDirectDraw in ObjectStyle) or RCI.Amalgamating then
      BuildList(RCI)
    else
      glCallList(GetHandle(RCI));
  if RenderChildren then
    Self.RenderChildren(0, FChildren.Count - 1, RCI);
end;
{ @end $4CEB38 }

{ @routine $4CEB94 TOSWCameraInvariantObject_Create }
constructor TOSWCameraInvariantObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCamInvarianceMode := cimNone;
end;
{ @end $4CEB94 }

{ @routine $4CEBD0 TOSWCameraInvariantObject_Assign }
procedure TOSWCameraInvariantObject.Assign(Source: TPersistent);
begin
  if Source is TOSWCameraInvariantObject then
    FCamInvarianceMode := TOSWCameraInvariantObject(Source).FCamInvarianceMode;
  inherited Assign(Source);
end;
{ @end $4CEBD0 }

{ @routine $4CEC00 TOSWCameraInvariantObject_DoRender }
procedure TOSWCameraInvariantObject.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  Matrix: TMatrix;
begin
  if CamInvarianceMode <> cimNone then
  begin
    glPushMatrix;
    case CamInvarianceMode of
      cimPosition:
        begin
          glLoadMatrixf(@Scene.CurrentBuffer.ModelViewMatrix);
          glTranslatef(RCI.CameraPosition[0], RCI.CameraPosition[1], RCI.CameraPosition[2]);
        end;
      cimOrientation:
        begin
          glLoadIdentity;
          glScalef(1, -1, -1);
        end;
    end;
    glMultMatrixf(FMatrix);
    glGetFloatv($0BA6, @Matrix);
    Scene.CurrentBuffer.PushModelViewMatrix(Matrix);
    try
      if RenderSelf then
      begin
        if (osDirectDraw in ObjectStyle) or RCI.Amalgamating then
          BuildList(RCI)
        else
          glCallList(GetHandle(RCI));
      end;
      if RenderChildren then
        Self.RenderChildren(0, GetCount - 1, RCI);
    finally
      Scene.CurrentBuffer.PopModelViewMatrix;
    end;
    glPopMatrix;
  end
  else
    inherited DoRender(RCI, RenderSelf, RenderChildren);
end;
{ @end $4CEC00 }

{ @routine $4CED44 TOSWCameraInvariantObject_SetCamInvarianceMode }
procedure TOSWCameraInvariantObject.SetCamInvarianceMode(const Value: TOSWCameraInvarianceMode);
begin
  if Value <> FCamInvarianceMode then
  begin
    FCamInvarianceMode := Value;
  end;
end;
{ @end $4CED44 }

{ @routine $4CED54 TOSWDirectOpenGL_Create }
constructor TOSWDirectOpenGL.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osDoesTemperWithColorsOrFaceWinding];
  FBlend := False;
end;
{ @end $4CED54 }

{ @routine $4CEDA0 TOSWDirectOpenGL_Assign }
procedure TOSWDirectOpenGL.Assign(Source: TPersistent);
begin
  if Source is TOSWDirectOpenGL then
  begin
    SetUseBuildList(TOSWDirectOpenGL(Source).FUseBuildList);
    OnRender := TOSWDirectOpenGL(Source).OnRender;
    FOnProgress := TOSWDirectOpenGL(Source).FOnProgress;
    FBlend := TOSWDirectOpenGL(Source).FBlend;
  end;
  inherited Assign(Source);
end;
{ @end $4CEDA0 }

{ @routine $4CEE04 TOSWDirectOpenGL_BuildList }
procedure TOSWDirectOpenGL.BuildList(var RCI: TRenderContextInfo);
begin
  if Assigned(OnRender) then
  begin
    xglMapTexCoordToMain;
    OnRender(Self, RCI);
  end;
end;
{ @end $4CEE04 }

{ @routine $4CEE2C TOSWDirectOpenGL_SetUseBuildList }
procedure TOSWDirectOpenGL.SetUseBuildList(Value: Boolean);
begin
  if Value <> FUseBuildList then
  begin
    FUseBuildList := Value;
    if Value then ObjectStyle := ObjectStyle - [osDirectDraw]
    else ObjectStyle := ObjectStyle + [osDirectDraw];
  end;
end;
{ @end $4CEE2C }

{ @routine $4CEE64 TOSWDirectOpenGL_Blended }
function TOSWDirectOpenGL.Blended: Boolean;
begin
  Result := FBlend;
end;
{ @end $4CEE64 }

{ @routine $4CEE6C TOSWDirectOpenGL_SetBlend }
procedure TOSWDirectOpenGL.SetBlend(Value: Boolean);
begin
  if Value <> FBlend then
  begin
    FBlend := Value;
    StructureChanged;
  end;
end;
{ @end $4CEE6C }

{ @routine $4CEE84 TOSWRenderPoint_Create }
constructor TOSWRenderPoint.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw, osDoesTemperWithColorsOrFaceWinding];
end;
{ @end $4CEE84 }

{ @routine $4CEECC TOSWRenderPoint_Destroy }
destructor TOSWRenderPoint.Destroy;
begin
  Clear;
  inherited;
end;
{ @end $4CEECC }

{ @routine $4CEEF8 TOSWRenderPoint_BuildList }
procedure TOSWRenderPoint.BuildList(var RCI: TRenderContextInfo);
var
  I: Integer;
begin
  for I := 0 to High(FCallBacks) do
    FCallBacks[I](Self, RCI);
end;
{ @end $4CEEF8 }

{ @routine $4CEF34 TOSWRenderPoint_RegisterCallBack }
procedure TOSWRenderPoint.RegisterCallBack(RenderEvent: TDirectRenderEvent; RenderPointFreed: TNotifyEvent);
var
  N: Integer;
begin
  N := Length(FCallBacks);
  SetLength(FCallBacks, N + 1);
  SetLength(FFreeCallBacks, N + 1);
  FCallBacks[N] := RenderEvent;
  FFreeCallBacks[N] := RenderPointFreed;
end;
{ @end $4CEF34 }

{ @routine $4CEFB0 TOSWRenderPoint_UnRegisterCallBack }
procedure TOSWRenderPoint.UnRegisterCallBack(RenderEvent: TDirectRenderEvent);
type
  TEventContainer = record
    Event: TDirectRenderEvent;
  end;
var
  I, J, N: Integer;
  Reference, Callback: TEventContainer;
begin
  Reference.Event := RenderEvent;
  N := Length(FCallBacks);
  for I := 0 to N - 1 do
  begin
    Callback.Event := FCallBacks[I];
    if CompareMem(@Callback, @Reference, SizeOf(TEventContainer)) then
    begin
      for J := I + 1 to N - 1 do
      begin
        FCallBacks[J - 1] := FCallBacks[J];
        FFreeCallBacks[J - 1] := FFreeCallBacks[J];
      end;
      SetLength(FCallBacks, N - 1);
      SetLength(FFreeCallBacks, N - 1);
      Break;
    end;
  end;
end;
{ @end $4CEFB0 }

{ @routine $4CF0AC TOSWRenderPoint_Clear }
procedure TOSWRenderPoint.Clear;
begin
  while Length(FCallBacks) > 0 do
  begin
    FFreeCallBacks[High(FCallBacks)](Self);
    SetLength(FCallBacks, Length(FCallBacks) - 1);
  end;
end;
{ @end $4CF0AC }

{ @routine $4CF108 TOSWProxyObject_Create }
constructor TOSWProxyObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDoesTemperWithColorsOrFaceWinding];
  FProxyOptions := [pooEffects, pooObjects, pooTransformation];
end;
{ @end $4CF108 }

{ @routine $4CF15C TOSWProxyObject_Destroy }
destructor TOSWProxyObject.Destroy;
begin
  SetMasterObject(nil);
  inherited;
end;
{ @end $4CF15C }

{ @routine $4CF18C TOSWProxyObject_Assign }
procedure TOSWProxyObject.Assign(Source: TPersistent);
begin
  if Source is TOSWProxyObject then SetMasterObject(TOSWProxyObject(Source).MasterObject);
  inherited Assign(Source);
end;
{ @end $4CF18C }

{ @routine $4CF1BC TOSWProxyObject_DoRender }
procedure TOSWProxyObject.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  HasMaster, RenderMasterEffects, SavedProxySubObject: Boolean;
begin
  if FRendering then Exit;
  FRendering := True;
  HasMaster := Assigned(FMasterObject);
  RenderMasterEffects := HasMaster and (pooEffects in FProxyOptions) and (FMasterObject.Effects.FCount > 0);
  if HasMaster then
  begin
    if pooObjects in FProxyOptions then
    begin
      SavedProxySubObject := RCI.ProxySubObject;
      RCI.ProxySubObject := True;
      if pooTransformation in FProxyOptions then
        glMultMatrixf(FMasterObject.MatrixAsAddress);
      FMasterObject.DoRender(RCI, RenderSelf, FMasterObject.GetCount > 0);
      RCI.ProxySubObject := SavedProxySubObject;
    end;
  end;
  if RenderChildren and (GetCount > 0) then
    Self.RenderChildren(0, GetCount - 1, RCI);
  if RenderMasterEffects then
    FMasterObject.Effects.RenderPostEffects(Scene.CurrentBuffer, RCI);
  FRendering := False;
  ClearStructureChanged;
end;
{ @end $4CF1BC }

{ @routine $4CF2DC TOSWProxyObject_AxisAlignedDimensionsUnscaled }
function TOSWProxyObject.AxisAlignedDimensionsUnscaled: TVector;
begin
  if Assigned(FMasterObject) then Result := FMasterObject.AxisAlignedDimensionsUnscaled
  else Result := inherited AxisAlignedDimensionsUnscaled;
end;
{ @end $4CF2DC }

{ @routine $4CF308 TOSWProxyObject_Notification }
procedure TOSWProxyObject.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FMasterObject) then SetMasterObject(nil);
  inherited;
end;
{ @end $4CF308 }

{ @routine $4CF338 TOSWProxyObject_SetMasterObject }
procedure TOSWProxyObject.SetMasterObject(Value: TOSWBaseSceneObject);
begin
  if FMasterObject <> Value then
  begin
    if Assigned(FMasterObject) then FMasterObject.RemoveFreeNotification(Self);
    FMasterObject := Value;
    if Assigned(FMasterObject) then FMasterObject.FreeNotification(Self);
  end;
end;
{ @end $4CF338 }

{ @routine $4CF36C TOSWProxyObject_SetProxyOptions }
procedure TOSWProxyObject.SetProxyOptions(const Value: TOSWProxyObjectOptions);
begin
  if FProxyOptions <> Value then
  begin
    FProxyOptions := Value;
    StructureChanged;
  end;
end;
{ @end $4CF36C }

{ @routine $4CF394 TOSWProxyObject_RayCastIntersect }
function TOSWProxyObject.RayCastIntersect(const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector4f): Boolean;
var
  Start, Direction: TVector;
begin
  if FMasterObject <> nil then
  begin
    SetVector(Start, AbsoluteToLocal(RayStart));
    SetVector(Start, FMasterObject.LocalToAbsolute(Start));
    SetVector(Direction, AbsoluteToLocal(RayVector));
    SetVector(Direction, FMasterObject.LocalToAbsolute(Direction));
    NormalizeVector(Direction);
    Result := FMasterObject.RayCastIntersect(Start, Direction, IntersectPoint, IntersectNormal);
    if Result then
    begin
      if IntersectPoint <> nil then
      begin
        SetVector(IntersectPoint^, FMasterObject.AbsoluteToLocal(IntersectPoint^));
        SetVector(IntersectPoint^, LocalToAbsolute(IntersectPoint^));
      end;
      if IntersectNormal <> nil then
      begin
        SetVector(IntersectNormal^, FMasterObject.AbsoluteToLocal(IntersectNormal^));
        SetVector(IntersectNormal^, LocalToAbsolute(IntersectNormal^));
      end;
    end;
  end
  else
    Result := False;
end;
{ @end $4CF394 }

{ @routine $4CF4D0 TOSWProxyObject_GenerateSilhouette }
function TOSWProxyObject.GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
begin
  if Assigned(FMasterObject) then Result := FMasterObject.GenerateSilhouette(SilhouetteParameters)
  else Result := nil;
end;
{ @end $4CF4D0 }

{ @routine $4CF4E8 TOSWLightSource_Create }
constructor TOSWLightSource.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FShining := True;
  FSpotDirection := TOSWCoordinates.CreateInitialized(Self, VectorMake(0, 0, -1, 0), csVector);
  FConstAttenuation := 1;
  FLinearAttenuation := 0;
  FQuadraticAttenuation := 0;
  FSpotCutOff := 180;
  FSpotExponent := 0;
  FLightStyle := lsSpot;
  FAmbient := TOSWColor.Create(Self);
  FDiffuse := TOSWColor.Create(Self);
  FDiffuse.Initialize(clrWhite);
  FSpecular := TOSWColor.Create(Self);
end;
{ @end $4CF4E8 }

{ @routine $4CF5DC TOSWLightSource_Destroy }
destructor TOSWLightSource.Destroy;
begin
  FSpotDirection.Free;
  FAmbient.Free;
  FDiffuse.Free;
  FSpecular.Free;
  inherited Destroy;
end;
{ @end $4CF5DC }

{ @routine $4CF630 TOSWLightSource_DoRender }
procedure TOSWLightSource.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if RenderChildren and Assigned(FChildren) then
    Self.RenderChildren(0, GetCount - 1, RCI);
end;
{ @end $4CF630 }

{ @routine $4CF664 TOSWLightSource_RayCastIntersect }
function TOSWLightSource.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean;
begin
  Result := False;
end;
{ @end $4CF664 }

{ @routine $4CF670 TOSWLightSource_CoordinateChanged }
procedure TOSWLightSource.CoordinateChanged(Sender: TOSWCoordinates);
begin
  inherited CoordinateChanged(Sender);
  if Sender = FSpotDirection then
    TransformationChanged;
end;
{ @end $4CF670 }

{ @routine $4CF694 TOSWLightSource_GenerateSilhouette }
function TOSWLightSource.GenerateSilhouette(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
begin
  Result := nil;
end;
{ @end $4CF694 }

{ @routine $4CF698 TOSWLightSource_GetHandle }
function TOSWLightSource.GetHandle(var RCI: TRenderContextInfo): Cardinal;
begin
  Result := 0;
end;
{ @end $4CF698 }

{ @routine $4CF69C TOSWLightSource_SetShining }
procedure TOSWLightSource.SetShining(Value: Boolean);
begin
  if Value <> FShining then
    FShining := Value;
end;
{ @end $4CF69C }

{ @routine $4CF6AC TOSWLightSource_SetSpotDirection }
procedure TOSWLightSource.SetSpotDirection(Value: TOSWCoordinates);
begin
  FSpotDirection.DirectVector := Value.AsVector;
  FSpotDirection.W := 0;
end;
{ @end $4CF6AC }

{ @routine $4CF6D4 TOSWLightSource_SetSpotExponent }
procedure TOSWLightSource.SetSpotExponent(Value: Single);
begin
  if FSpotExponent <> Value then
    FSpotExponent := Value;
end;
{ @end $4CF6D4 }

{ @routine $4CF6F4 TOSWLightSource_SetSpotCutOff }
procedure TOSWLightSource.SetSpotCutOff(Value: Single);
begin
  if FSpotCutOff <> Value then
    if ((Value >= 0) and (Value <= 90)) or (Value = 180) then
      FSpotCutOff := Value;
end;
{ @end $4CF6F4 }

{ @routine $4CF74C TOSWLightSource_SetLightStyle }
procedure TOSWLightSource.SetLightStyle(Value: TLightStyle);
begin
  if Value <> FLightStyle then
    FLightStyle := Value;
end;
{ @end $4CF74C }

{ @routine $4CF75C TOSWLightSource_SetAmbient }
procedure TOSWLightSource.SetAmbient(Value: TOSWColor);
begin
  FAmbient.SetColorVector(Value.Channels);
end;
{ @end $4CF75C }

{ @routine $4CF76C TOSWLightSource_SetDiffuse }
procedure TOSWLightSource.SetDiffuse(Value: TOSWColor);
begin
  FDiffuse.SetColorVector(Value.Channels);
end;
{ @end $4CF76C }

{ @routine $4CF77C TOSWLightSource_SetSpecular }
procedure TOSWLightSource.SetSpecular(Value: TOSWColor);
begin
  FSpecular.SetColorVector(Value.Channels);
end;
{ @end $4CF77C }

{ @routine $4CF78C TOSWLightSource_SetConstAttenuation }
procedure TOSWLightSource.SetConstAttenuation(Value: Single);
begin
  if FConstAttenuation <> Value then
    FConstAttenuation := Value;
end;
{ @end $4CF78C }

{ @routine $4CF7AC TOSWLightSource_SetLinearAttenuation }
procedure TOSWLightSource.SetLinearAttenuation(Value: Single);
begin
  if FLinearAttenuation <> Value then
    FLinearAttenuation := Value;
end;
{ @end $4CF7AC }

{ @routine $4CF7CC TOSWLightSource_SetQuadraticAttenuation }
procedure TOSWLightSource.SetQuadraticAttenuation(Value: Single);
begin
  if FQuadraticAttenuation <> Value then
    FQuadraticAttenuation := Value;
end;
{ @end $4CF7CC }

function TOSWLightSource.Attenuated : Boolean;
begin
   Result:=    (LightStyle<>lsParallel)
           and ((ConstAttenuation<>1) or (LinearAttenuation<>0) or (QuadraticAttenuation<>0));
end;

{ @routine $4CF7EC TOSWLightSource_LoadFromStruct }
function TOSWLightSource.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Vector: TVector;
  Value: Single;
  Text: AnsiString;
  IsShining: Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Value := FConstAttenuation;
    Node.DoAsSingle(Value, 'constattenuation');
    SetConstAttenuation(Value);
    Value := FLinearAttenuation;
    Node.DoAsSingle(Value, 'linearattenuation');
    SetLinearAttenuation(Value);
    Value := FQuadraticAttenuation;
    Node.DoAsSingle(Value, 'quadraticattenuation');
    SetQuadraticAttenuation(Value);
    Value := FSpotCutOff;
    Node.DoAsSingle(Value, 'spotcutoff');
    SetSpotCutOff(Value);
    Text := cTLightStyle[FLightStyle];
    Node.DoAsString(Text, 'lightstyle');
    SetLightStyle(TLightStyle(GetEnumByName(cTLightStyle, Text, Ord(FLightStyle))));
    IsShining := FShining;
    Node.DoAsBoolean(IsShining, 'shining');
    SetShining(IsShining);
    Vector := FAmbient.Channels;
    Node.DoAsColor(Vector, 'ambient', 4);
    FAmbient.SetColorVector(Vector);
    Vector := FDiffuse.Channels;
    Node.DoAsColor(Vector, 'diffuse', 4);
    FDiffuse.SetColorVector(Vector);
    Vector := FSpecular.Channels;
    Node.DoAsColor(Vector, 'specular', 4);
    FSpecular.SetColorVector(Vector);
    Vector := FPosition.FCoords;
    Node.DoAsVector(Vector, 'position', 4);
    FPosition.SetAsVector(Vector);
    Vector := FSpotDirection.FCoords;
    Node.DoAsVector(Vector, 'spotdirection', 4);
    FSpotDirection.SetAsVector(Vector);
    Value := FSpotExponent;
    Node.DoAsSingle(Value, 'spotexponent');
    SetSpotExponent(Value);
    Text := Name;
    Node.DoAsString(Text, 'name');
    Name := Text;
    Result := True;
  end;
end;
{ @end $4CF7EC }

function TOSWLightSource.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Vector: TVector;
  Value: Single;
  Text: AnsiString;
  IsShining: Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Value := FConstAttenuation;
    Node.DoAsSingle(Value, 'constattenuation');
    Value := FLinearAttenuation;
    Node.DoAsSingle(Value, 'linearattenuation');
    Value := FQuadraticAttenuation;
    Node.DoAsSingle(Value, 'quadraticattenuation');
    Value := FSpotCutOff;
    Node.DoAsSingle(Value, 'spotcutoff');
    Text := cTLightStyle[FLightStyle];
    Node.DoAsString(Text, 'lightstyle');
    IsShining := FShining;
    Node.DoAsBoolean(IsShining, 'shining');
    Vector := FAmbient.Channels;
    Node.DoAsColor(Vector, 'ambient', 4);
    Vector := FDiffuse.Channels;
    Node.DoAsColor(Vector, 'diffuse', 4);
    Vector := FSpecular.Channels;
    Node.DoAsColor(Vector, 'specular', 4);
    Vector := FPosition.FCoords;
    Node.DoAsVector(Vector, 'position', 4);
    Vector := FSpotDirection.FCoords;
    Node.DoAsVector(Vector, 'spotdirection', 4);
    Value := FSpotExponent;
    Node.DoAsSingle(Value, 'spotexponent');
    Text := Name;
    Node.DoAsString(Text, 'name');
    Result := True;
  end;
end;

{ @routine $4CFB8C TOSWScene_Create }
constructor TOSWScene.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Objects := TOSWSceneRootObject.Create(Self);
  Objects.Name := 'ObjectRoot';
  Cameras := TOSWSceneRootObject.Create(Self);
  Cameras.Name := 'CameraRoot';
  Lights := TPersistentObjectList.Create;
  FObjectsSorting := osRenderBlendedLast;
  FVisibilityCulling := vcNone;
  Lights.SetCount(8);
  FStateLockCount := 0;
  FUpdateCount := 0;
  BaseContext := nil;
  Buffers := nil;
  CurrentCamera := nil;
  CurrentBuffer := nil;
  OnProgress := nil;
  CurrentObject := nil;
  FProject := nil;
  Cadencer := nil;
end;
{ @end $4CFB8C }

{ @routine $4CFC8C TOSWScene_Destroy }
destructor TOSWScene.Destroy;
begin
  Objects.DestroyHandles;
  Cameras.Free;
  Objects.Free;
  Lights.Free;
  inherited Destroy;
end;
{ @end $4CFC8C }

{ @routine $4CFCD4 TOSWScene_AddLight }
procedure TOSWScene.AddLight(Light: TOSWLightSource);
var
  I: Integer;
begin
  for I := 0 to Lights.Count - 1 do
    if Lights.List^[I] = nil then
    begin
      Lights.List^[I] := Light;
      Light.LightID := GL_LIGHT0 + I;
      Break;
    end;
end;
{ @end $4CFCD4 }

{ @routine $4CFD0C TOSWScene_RemoveLight }
procedure TOSWScene.RemoveLight(Light: TOSWLightSource);
var
  Index: Integer;
begin
  Index := Lights.IndexOf(Light);
  if Index >= 0 then
    Lights[Index] := nil;
end;
{ @end $4CFD0C }

{ @routine $4CFD2C TOSWScene_AddLights }
procedure TOSWScene.AddLights(Obj: TOSWBaseSceneObject);
var
  I: Integer;
begin
  if {$IFDEF FPC}(Obj <> nil) and (Obj.ClassType = TOSWLightSource){$ELSE}Obj is TOSWLightSource{$ENDIF} then
    AddLight(TOSWLightSource(Obj));
  {$IFDEF FPC}
  if Assigned(Obj.FChildren) then
    for I := 0 to Obj.FChildren.Count - 1 do
      AddLights(TOSWBaseSceneObject(Obj.FChildren.List^[I]));
  {$ELSE}
  for I := 0 to Obj.GetCount - 1 do
    AddLights(Obj.Get(I));
  {$ENDIF}
end;
{ @end $4CFD2C }

{ @routine $4CFD7C TOSWScene_RemoveLights }
procedure TOSWScene.RemoveLights(Obj: TOSWBaseSceneObject);
var
  I: Integer;
begin
  if {$IFDEF FPC}(Obj <> nil) and (Obj.ClassType = TOSWLightSource){$ELSE}Obj is TOSWLightSource{$ENDIF} then
    RemoveLight(TOSWLightSource(Obj));
  {$IFDEF FPC}
  if Assigned(Obj.FChildren) then
    for I := 0 to Obj.FChildren.Count - 1 do
      RemoveLights(TOSWBaseSceneObject(Obj.FChildren.List^[I]));
  {$ELSE}
  for I := 0 to Obj.GetCount - 1 do
    RemoveLights(Obj.Get(I));
  {$ENDIF}
end;
{ @end $4CFD7C }

procedure TOSWScene.ShutdownAllLights;
   procedure DoShutdownLight(Obj: TOSWBaseSceneObject);
   var
      i : integer;
   begin
      if Obj is TOSWLightSource then
         TOSWLightSource(Obj).Shining:=False;
      for i:=0 to Obj.GetCount-1 do
         DoShutDownLight(Obj.Get(i));
   end;
begin
   DoShutdownLight(Objects);
end;

{ @routine $4CFDCC TOSWScene_AddBuffer }
procedure TOSWScene.AddBuffer(Buffer: TOSWSceneBuffer);
begin
  if not Assigned(Buffers) then
    Buffers := TPersistentObjectList.Create;
  if Buffers.IndexOf(Buffer) < 0 then
  begin
    Buffers.Add(Buffer);
    if not Assigned(BaseContext) then
      BaseContext := TOSWSceneBuffer(Buffers[0]).RenderingContext;
    if (Buffers.Count > 1) and Assigned(BaseContext) then
      BaseContext.ShareLists(Buffer.RenderingContext);
  end;
end;
{ @end $4CFDCC }

{ @routine $4CFE34 TOSWScene_RemoveBuffer }
procedure TOSWScene.RemoveBuffer(Buffer: TOSWSceneBuffer);
var
  Index: Integer;
begin
  if Assigned(Buffers) then
  begin
    Index := Buffers.IndexOf(Buffer);
    if Index >= 0 then
      if Buffers.Count = 1 then
      begin
        OSWCrossPlatform.FreeAndNil(Buffers);
        BaseContext := nil;
      end
      else
      begin
        Buffers.Delete(Index);
        BaseContext := TOSWSceneBuffer(Buffers[0]).RenderingContext;
      end;
  end;
end;
{ @end $4CFE34 }

{ @routine $4CFE78 TOSWScene_GetChildren }
procedure TOSWScene.GetChildren(Proc: TGetChildProc; Root: TComponent);
begin
  Objects.GetChildren(Proc, Root);
  Cameras.GetChildren(Proc, Root);
end;
{ @end $4CFE78 }

{ @routine $4CFEB4 TOSWScene_SetChildOrder }
procedure TOSWScene.SetChildOrder(Child: TComponent; Order: Integer);
begin
  (Child as TOSWBaseSceneObject).SetIndex(Order);
end;
{ @end $4CFEB4 }

{ @routine $4CFED4 TOSWScene_IsUpdating }
function TOSWScene.IsUpdating: Boolean;
begin
  Result := FUpdateCount <> 0;
end;
{ @end $4CFED4 }

{ @routine $4CFEDC TOSWScene_BeginLock }
procedure TOSWScene.BeginLock;
begin
  Inc(FStateLockCount);
end;
{ @end $4CFEDC }

{ @routine $4CFEE0 TOSWScene_EndLock }
procedure TOSWScene.EndLock;
begin
  if FStateLockCount >= 1 then
    Dec(FStateLockCount);
end;
{ @end $4CFEE0 }

{ @routine $4CFEEC TOSWScene_IsLocking }
function TOSWScene.IsLocking: Boolean;
begin
  Result := FStateLockCount <> 0;
end;
{ @end $4CFEEC }

{ @routine $4CFEF4 TOSWScene_BeginUpdate }
procedure TOSWScene.BeginUpdate;
begin
  Inc(FUpdateCount);
end;
{ @end $4CFEF4 }

{ @routine $4CFEF8 TOSWScene_EndUpdate }
procedure TOSWScene.EndUpdate;
begin
  Dec(FUpdateCount);
  if FUpdateCount = 0 then
    NotifyChange(Self);
end;
{ @end $4CFEF8 }

{ @routine $4CFF0C TOSWScene_UnlockUpdating }
procedure TOSWScene.UnlockUpdating;
begin
  FStateLockCount := 0;
  FUpdateCount := 0;
end;
{ @end $4CFF0C }

{ @routine $4CFF18 TOSWScene_SetObjectsSorting }
procedure TOSWScene.SetObjectsSorting(Value: TOSWObjectsSorting);
begin
  if Value <> FObjectsSorting then
    if Value = osInherited then
      FObjectsSorting := osRenderBlendedLast
    else
      FObjectsSorting := Value;
end;
{ @end $4CFF18 }

{ @routine $4CFF2C TOSWScene_SetVisibilityCulling }
procedure TOSWScene.SetVisibilityCulling(Value: TOSWVisibilityCulling);
begin
  if Value <> FVisibilityCulling then
    if Value = vcInherited then
      FVisibilityCulling := vcNone
    else
      FVisibilityCulling := Value;
end;
{ @end $4CFF2C }

{ @routine $4CFF40 TOSWScene_ReadState }
procedure TOSWScene.ReadState(Reader: TReader);
var
  SavedRoot: TComponent;
begin
  SavedRoot := Reader.Root;
  try
    if Owner <> nil then Reader.Root := Owner;
    inherited;
  finally
    Reader.Root := SavedRoot;
  end;
end;
{ @end $4CFF40 }

{ @routine $4CFFDC TOSWScene_RenderScene }
procedure TOSWScene.RenderScene(Buffer: TOSWSceneBuffer; const Width, Height: Integer;
  ADrawState: TDrawState; BaseObject: TOSWBaseSceneObject);

// @nested $4CFFA4 GetMVProj
  function GetMVProj: TMatrix; // @addr $4CFFA4 @ida "void __usercall $name(TMatrix *Result@<eax>);"
  var
    Projection, ModelView: TMatrix;
  begin
    glGetFloatv(GL_PROJECTION_MATRIX, @Projection);
    glGetFloatv(GL_MODELVIEW_MATRIX, @ModelView);
    Result := MatrixMultiply(ModelView, Projection);
  end;

var
  I: Integer;
  RCI: TRenderContextInfo;
  CameraRight: TVector;
begin
  CurrentObject := nil;
  Buffer.FAfterRenderEffects.Clear;
  CurrentBuffer := Buffer;
  FillChar(RCI, SizeOf(RCI), 0);
  RCI.Scene := Self;
  RCI.Buffer := Buffer;
  RCI.ObjectsSorting := FObjectsSorting;
  RCI.VisibilityCulling := FVisibilityCulling;
  RCI.FaceCulling := Buffer.FaceCulling;
  RCI.DrawState := ADrawState;
  RCI.AmbientColor := CurrentBuffer.AmbientColor.Channels;
  with Buffer.Camera do
  begin
    RCI.CameraPosition := Buffer.CameraPosition;
    RCI.CameraDirection := FLastDirection;
    NormalizeVector(RCI.CameraDirection);
    RCI.CameraDirection[3] := 0;
    CameraRight := VectorCrossProduct(RCI.CameraDirection, FUp.FCoords);
    RCI.CameraUp := VectorCrossProduct(CameraRight, RCI.CameraDirection);
    NormalizeVector(RCI.CameraUp);
    with RCI.Frustum do
    begin
      ViewPosition := RCI.CameraPosition;
      ViewDirection := RCI.CameraDirection;
      ClipDistance := FViewportRadius;
      FarClip := NearPlane + DepthOfView;
      Planes := ExtractFrustumFromModelViewProjection(GetMVProj);
    end;
  end;
  RCI.ViewportSize.cx := Width;
  RCI.ViewportSize.cy := Height;
  RCI.PixelsPerInch := Buffer.PixelsPerInch;
  RCI.ViewMatrix := @Buffer.ModelViewMatrix;
  RCI.States := Buffer.States;
  RCI.States.ResetStates;
  RCI.ProxySubObject := False;
  RCI.IgnoreMaterials := (roNoColorBuffer in Buffer.ContextOptions) or (RCI.DrawState = dsPicking);
  if RCI.IgnoreMaterials then
    glColorMask(False, False, False, False)
  else
    glColorMask(True, True, True, True);
  if Assigned(Buffer.FOnBeforeDraw) then
    Buffer.FOnBeforeDraw(Buffer, RCI);
  if BaseObject = nil then
    Objects.Render(RCI)
  else
    BaseObject.Render(RCI);
  with Buffer.FAfterRenderEffects do
    if Count > 0 then
      for I := 0 to Count - 1 do
        TOSWObjectEffect(List^[I]).Render(Buffer, RCI);
  if Assigned(Buffer.FOnAfterDraw) then
    Buffer.FOnAfterDraw(Buffer, RCI);
  with RCI.States do
  begin
    UnSetGLState(stBlend);
    UnSetGLState(stTexture2D);
    UnSetGLState(stTextureRect);
    SetGLState(stAlphaTest);
    SetGLAlphaFunction(cfGreater, 0);
  end;
end;
{ @end $4CFFDC }

{ @routine $4D02B4 TOSWScene_RenderSceneToFBO }
procedure TOSWScene.RenderSceneToFBO(Texture: TOSWTexture; Framebuffer: TOSWFBOHandle;
  Buffer: TOSWSceneBuffer; const Width, Height: Integer; ADrawState: TDrawState;
  BaseObject: TOSWBaseSceneObject);

// @nested $4D027C GetMVProj
  function GetMVProj: TMatrix; // @addr $4D027C @ida "void __usercall $name(TMatrix *Result@<eax>);"
  var
    Projection, ModelView: TMatrix;
  begin
    glGetFloatv(GL_PROJECTION_MATRIX, @Projection);
    glGetFloatv(GL_MODELVIEW_MATRIX, @ModelView);
    Result := MatrixMultiply(ModelView, Projection);
  end;

var
  InternalFormat: Integer;
  Target: Cardinal;
  RCI: TRenderContextInfo;
  CameraRight, Background: TVector;
  MaxLights: Integer;
begin
  Background := ConvertWinColor(Buffer.BackgroundColor, Buffer.BackgroundAlpha);
  CurrentObject := nil;
  Buffer.FAfterRenderEffects.Clear;
  CurrentBuffer := Buffer;
  FillChar(RCI, SizeOf(RCI), 0);
  RCI.Scene := Self;
  RCI.Buffer := Buffer;
  RCI.ObjectsSorting := FObjectsSorting;
  RCI.VisibilityCulling := FVisibilityCulling;
  RCI.FaceCulling := Buffer.FaceCulling;
  RCI.DrawState := ADrawState;
  RCI.AmbientColor := CurrentBuffer.AmbientColor.Channels;
  RCI.States := Buffer.States;
  RCI.States.ResetStates;
  if not Texture.IsHandleAllocated then
    if Assigned(Texture.OnAllocate) then
      Texture.GetHandle
    else
    begin
      Texture.AllocateHandle;
      Target := Texture.Image.NativeTextureTarget;
      InternalFormat := Texture.OpenGLTextureFormat;
      glTexImage2D(Target, 0, InternalFormat, Texture.Image.GetWidth, Texture.Image.GetHeight,
        0, $1908, $1401, nil);
      if Texture.IsMipMapped then
        glGenerateMipmapEXT(Target);
      Framebuffer.DestroyDepthBuffer;
      Framebuffer.Initialize(Target, Texture.GetHandle, Texture.Image.GetWidth,
        Texture.Image.GetHeight, Framebuffer.DepthBuffer, False);
    end;
  RCI.States.BindFBOHandle(Framebuffer);
  glViewport(Buffer.Viewport.Left, Buffer.Viewport.Top, Buffer.Viewport.Right, Buffer.Viewport.Bottom);
  Buffer.PrepareRenderingMatrices(Buffer.Viewport, Buffer.PixelsPerInch, nil);
  xglMapTexCoordToNull;
  xglMapTexCoordToMain;
  with Buffer.Camera.Scene do
  begin
    EnsureCachedContextLimits;
    MaxLights := vCachedMaxLights;
    SetupLights(MaxLights);
  end;
  if Buffer.FogEnabled then
  begin
    RCI.States.SetGLState(stFog);
    Buffer.FogEnvironment.ApplyFog(True);
  end
  else
    RCI.States.UnSetGLState(stFog);
  glClearColor(Background[0], Background[1], Background[2], Background[3]);
  Buffer.ClearBuffers;
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
  with Buffer.Camera do
  begin
    RCI.CameraPosition := Buffer.CameraPosition;
    RCI.CameraDirection := FLastDirection;
    NormalizeVector(RCI.CameraDirection);
    RCI.CameraDirection[3] := 0;
    CameraRight := VectorCrossProduct(RCI.CameraDirection, FUp.FCoords);
    RCI.CameraUp := VectorCrossProduct(CameraRight, RCI.CameraDirection);
    NormalizeVector(RCI.CameraUp);
    with RCI.Frustum do
    begin
      ViewPosition := RCI.CameraPosition;
      ViewDirection := RCI.CameraDirection;
      ClipDistance := FViewportRadius;
      FarClip := NearPlane + DepthOfView;
      Planes := ExtractFrustumFromModelViewProjection(GetMVProj);
    end;
  end;
  RCI.ViewportSize.cx := Width;
  RCI.ViewportSize.cy := Height;
  RCI.PixelsPerInch := Buffer.PixelsPerInch;
  RCI.ViewMatrix := @Buffer.ModelViewMatrix;
  RCI.ProxySubObject := False;
  RCI.IgnoreMaterials := (roNoColorBuffer in Buffer.ContextOptions) or (RCI.DrawState = dsPicking);
  if RCI.IgnoreMaterials then
    glColorMask(False, False, False, False)
  else
    glColorMask(True, True, True, True);
  if BaseObject = nil then
    Objects.Render(RCI)
  else
    BaseObject.Render(RCI);
  with RCI.States do
  begin
    UnSetGLState(stBlend);
    UnSetGLState(stTexture2D);
    UnSetGLState(stTextureRect);
    SetGLState(stAlphaTest);
    SetGLAlphaFunction(cfGreater, 0);
  end;
  RCI.States.UnbindFBOHandle(Framebuffer);
  if Texture.IsMipMapped then
  begin
    Texture.Apply(RCI);
    glGenerateMipmapEXT(Texture.Image.NativeTextureTarget);
    Texture.UnApply(RCI);
  end;
end;
{ @end $4D02B4 }

{ @routine $4D06D4 TOSWScene_Progress }
procedure TOSWScene.Progress(const DeltaTime, NewTime: Double);
var
  Times: TProgressTimes;
begin
  Times.DeltaTime := DeltaTime;
  Times.NewTime := NewTime;
  Objects.DoProgress(Times);
  {$IFDEF FPC}{$IFNDEF LINUX}
  if gCameraProgressOverrideActive then
    Cameras.DoProgress(gCameraProgressOverrideTimes)
  else
  {$ENDIF}{$ENDIF}
    Cameras.DoProgress(Times);
end;
{ @end $4D06D4 }

{$IFDEF FPC}
{$IFNDEF LINUX}
procedure TOSWScene.ProgressCamerasOnly(const DeltaTime, NewTime: Double);
var
  Times: TProgressTimes;
  I, J: Integer;
  Buf: TOSWSceneBuffer;
  Cam: TOSWCamera;
  UpdatedCams: array[0..7] of TOSWCamera;
  UpdatedCount: Integer;
  AlreadyDone: Boolean;
begin
  Times.DeltaTime := DeltaTime;
  Times.NewTime := NewTime;
  if Assigned(Cameras) then
    Cameras.DoProgress(Times);
  UpdatedCount := 0;
  if Assigned(Buffers) then
  begin
    for I := 0 to Buffers.Count - 1 do
    begin
      Buf := TOSWSceneBuffer(Buffers.List^[I]);
      if Assigned(Buf) and Assigned(Buf.Camera) then
      begin
        Cam := Buf.Camera;
        if Cam.FParent = Cameras then
          Continue;
        AlreadyDone := False;
        for J := 0 to UpdatedCount - 1 do
          if UpdatedCams[J] = Cam then
          begin
            AlreadyDone := True;
            Break;
          end;
        if not AlreadyDone then
        begin
          if UpdatedCount <= High(UpdatedCams) then
          begin
            UpdatedCams[UpdatedCount] := Cam;
            Inc(UpdatedCount);
          end;
          Cam.DoProgress(Times);
        end;
      end;
    end;
  end;
  if Assigned(CurrentCamera) and (CurrentCamera.FParent <> Cameras) then
  begin
    AlreadyDone := False;
    for J := 0 to UpdatedCount - 1 do
      if UpdatedCams[J] = CurrentCamera then
      begin
        AlreadyDone := True;
        Break;
      end;
    if not AlreadyDone then
      CurrentCamera.DoProgress(Times);
  end;
end;

procedure TOSWScene.SetCameraProgressOverride(Active: Boolean; const DeltaTime, NewTime: Double);
begin
  gCameraProgressOverrideActive := Active;
  gCameraProgressOverrideTimes.DeltaTime := DeltaTime;
  gCameraProgressOverrideTimes.NewTime := NewTime;
end;
{$ENDIF}
{$ENDIF}

procedure TOSWScene.SaveToFile(const fileName : AnsiString);
var
   stream : TStream;
begin
   stream:=CreateFileStream(fileName, fmCreate, False);
   try
      SaveToStream(stream);
   finally
      stream.Free;
   end;
end;

procedure TOSWScene.LoadFromFile(const fileName : AnsiString);
   procedure CheckResFileStream(Stream:TStream);
   var
      N : Integer;
      B : Byte;
   begin
      N := Stream.Position;
      Stream.Read(B,Sizeof(B));
      Stream.Position := N;
      if B=$FF then Stream.ReadResHeader;
   end;
var
   stream : TStream;
begin
   stream:=CreateFileStream(fileName, fmOpenRead, False);
   try
      CheckResFileStream(stream);
      LoadFromStream(stream);
   finally
      stream.Free;
   end;
end;

procedure TOSWScene.SaveToTextFile(const fileName : AnsiString);
var
   mem : TMemoryStream;
   fil : TStream;
begin
   mem:=TMemoryStream.Create;
   fil:=CreateFileStream(fileName, fmCreate, False);
   try
      SaveToStream(mem);
      mem.Position:=0;
      ObjectBinaryToText(mem, fil);
   finally
      fil.Free;
      mem.Free;
   end;
end;

procedure TOSWScene.LoadFromTextFile(const fileName: AnsiString);
var
  Mem : TMemoryStream;
  Fil : TStream;
begin
  Mem := TMemoryStream.Create;
  Fil := CreateFileStream(fileName, fmOpenRead, False);
  try
    ObjectTextToBinary(Fil,Mem);
    Mem.Position := 0;
    LoadFromStream(Mem);
  finally
    Fil.Free;
    Mem.Free;
  end;
end;

procedure TOSWScene.LoadFromStream(aStream : TStream);
var
   fixups : TStringList;
   i : Integer;
   obj : TOSWBaseSceneObject;
begin
   Fixups := TStringList.Create;
   try
      if Assigned(Buffers) then begin
         for i:=0 to Buffers.Count-1 do
            Fixups.AddObject(TOSWSceneBuffer(Buffers[i]).Camera.Name, Buffers[i]);
      end;
      ShutdownAllLights;
      Cameras.DeleteChildren;
      Objects.DeleteChildren;
      aStream.ReadComponent(Self);
      for i:=0 to Fixups.Count-1 do begin
         obj:=FindSceneObject(fixups[I]);
         if obj is TOSWCamera then
            TOSWSceneBuffer(Fixups.Objects[i]).SetCamera(TOSWCamera(obj));
      end;
   finally
      Fixups.Free;
   end;
end;

procedure TOSWScene.SaveToStream(aStream: TStream);
begin
  aStream.WriteComponent(Self);
end;

function TOSWScene.FindSceneObject(const name : AnsiString) : TOSWBaseSceneObject;
begin
   Result:=Objects.FindChild(name, False);
   if not Assigned(Result) then
       Result:=Cameras.FindChild(name, False);
end;

{ @routine $4D0808 TOSWScene_RayCastIntersect }
function TOSWScene.RayCastIntersect(const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector4f): TOSWBaseSceneObject;
var
  BestDistance: Single;
  BestHit: TOSWBaseSceneObject;
  HitPoint, HitNormal: TVector;
  Normal: PVector4f;

  // @nested $4D0714 RecursiveDive
  function RecursiveDive(BaseObject: TOSWBaseSceneObject): TOSWBaseSceneObject; // @addr $4D0714
  var
    I: Integer;
    Child: TOSWBaseSceneObject;
    Distance: Single;
  begin
    Result := nil;
    for I := 0 to BaseObject.GetCount - 1 do
    begin
      Child := BaseObject.Get(I);
      if Child.FVisible then
      begin
        if Child.RayCastIntersect(RayStart, RayVector, @HitPoint, Normal) then
        begin
          Distance := VectorDistance2(RayStart, HitPoint);
          if Distance < BestDistance then
          begin
            BestHit := Child;
            BestDistance := Distance;
            if Assigned(IntersectPoint) then
              IntersectPoint^ := HitPoint;
            if Assigned(IntersectNormal) then
              IntersectNormal^ := HitNormal;
          end;
        end;
        RecursiveDive(Child);
      end;
    end;
  end;

begin
  BestDistance := 1E20;
  BestHit := nil;
  if Assigned(IntersectNormal) then
    Normal := @HitNormal
  else
    Normal := nil;
  RecursiveDive(Objects);
  Result := BestHit;
end;
{ @end $4D0808 }

{ @routine $4D0848 TOSWScene_NotifyChange }
procedure TOSWScene.NotifyChange(Sender: TObject);
var
  I: Integer;
begin
  if not IsUpdating and Assigned(Buffers) and not IsLocking then
    for I := 0 to Buffers.Count - 1 do
      TOSWSceneBuffer(Buffers[I]).NotifyChange(Self);
end;
{ @end $4D0848 }

{ @routine $4D0890 TOSWScene_FirstLight }
function TOSWScene.FirstLight: TOSWLightSource;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Lights.Count - 1 do
  begin
    Result := TOSWLightSource(Lights[I]);
    if Assigned(Result) then
      Break;
  end;
end;
{ @end $4D0890 }

{ @routine $4D08BC TOSWScene_SetupLights }
procedure TOSWScene.SetupLights(MaxLights: Integer);
var
  I, LightCount: Integer;
  Light: TOSWLightSource;
begin
  LightCount := Lights.Count;
  if LightCount > MaxLights then
    LightCount := MaxLights;
  glPushMatrix;
  for I := 0 to LightCount - 1 do
  begin
    Light := TOSWLightSource(Lights.List^[I]);
    if Assigned(Light) then
      with Light do
        if Shining then
        begin
          glEnable(LightID);
          glPopMatrix;
          glPushMatrix;
          RebuildMatrix;
          if FLightStyle = lsParallel then
          begin
            glMultMatrixf(AbsoluteMatrixAsAddress);
            glLightfv(LightID, GL_POSITION, SpotDirection.AsAddress);
          end
          else
          begin
            glMultMatrixf(FParent.AbsoluteMatrixAsAddress);
            glLightfv(LightID, GL_POSITION, FPosition.AsAddress);
          end;
          glLightfv(LightID, GL_AMBIENT, Ambient.AsAddress);
          glLightfv(LightID, GL_DIFFUSE, Diffuse.AsAddress);
          glLightfv(LightID, GL_SPECULAR, Specular.AsAddress);
          if FLightStyle = lsSpot then
          begin
            if SpotCutOff <> 180 then
            begin
              glLightfv(LightID, GL_SPOT_DIRECTION, SpotDirection.AsAddress);
              glLightfv(LightID, GL_SPOT_EXPONENT, @SpotExponent);
            end;
            glLightfv(LightID, GL_SPOT_CUTOFF, @SpotCutOff);
          end
          else
            glLightf(LightID, GL_SPOT_CUTOFF, 180);
          glLightfv(LightID, GL_CONSTANT_ATTENUATION, @ConstAttenuation);
          glLightfv(LightID, GL_LINEAR_ATTENUATION, @LinearAttenuation);
          glLightfv(LightID, GL_QUADRATIC_ATTENUATION, @QuadraticAttenuation);
        end
        else
          glDisable(LightID)
    else
      glDisable(GL_LIGHT0 + I);
  end;
  glPopMatrix;
  for I := LightCount to MaxLights - 1 do
    glDisable(GL_LIGHT0 + I);
end;
{ @end $4D08BC }

function TOSWScene.GetRenderedObject:TOSWCustomSceneObject;
begin
   Result := TOSWCustomSceneObject(CurrentObject);
end;

procedure TOSWScene.DoAfterRender;
begin
end;

{ @routine $4D0B04 TOSWFogEnvironment_Create }
constructor TOSWFogEnvironment.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FBuffer := AOwner as TOSWSceneBuffer;
  Color := TOSWColor.CreateInitialized(Self, OSWTexture.clrBlack);
  FFogMode := fmLinear;
  FFogStart := 10;
  FFogEnd := 1000;
  FFogDistance := fdDefault;
end;
{ @end $4D0B04 }

{ @routine $4D0B80 TOSWFogEnvironment_Destroy }
destructor TOSWFogEnvironment.Destroy;
begin
  Color.Free;
  inherited Destroy;
end;
{ @end $4D0B80 }

{ @routine $4D0BB0 TOSWFogEnvironment_SetFogColor }
procedure TOSWFogEnvironment.SetFogColor(Value: TOSWColor);
begin
  if Assigned(Value) then
    Color.Channels := Value.Channels;
end;
{ @end $4D0BB0 }

{ @routine $4D0BC8 TOSWFogEnvironment_SetFogStart }
procedure TOSWFogEnvironment.SetFogStart(Value: Single);
begin
  if Value <> FFogStart then
    FFogStart := Value;
end;
{ @end $4D0BC8 }

{ @routine $4D0BE4 TOSWFogEnvironment_SetFogEnd }
procedure TOSWFogEnvironment.SetFogEnd(Value: Single);
begin
  if Value <> FFogEnd then
    FFogEnd := Value;
end;
{ @end $4D0BE4 }

{ @routine $4D0C00 TOSWFogEnvironment_Assign }
procedure TOSWFogEnvironment.Assign(Source: TPersistent);
begin
  if Source is TOSWFogEnvironment then
    with TOSWFogEnvironment(Source) do
    begin
      Self.Color.Assign(Color);
      Self.FFogStart := FFogStart;
      Self.FFogEnd := FFogEnd;
      Self.FFogMode := FFogMode;
      Self.FFogDistance := FFogDistance;
    end;
  inherited Assign(Source);
end;
{ @end $4D0C00 }

{ @routine $4D0C4C TOSWFogEnvironment_IsAtDefaultValues }
function TOSWFogEnvironment.IsAtDefaultValues: Boolean;
begin
  Result := VectorEquals(Color.Channels, Color.Channels)
    and (FFogStart = 10) and (FFogEnd = 1000) and (FFogMode = fmLinear) and (FFogDistance = fdDefault);
end;
{ @end $4D0C4C }

{ @routine $4D0C9C TOSWFogEnvironment_SetFogMode }
procedure TOSWFogEnvironment.SetFogMode(Value: TFogMode);
begin
  if Value <> FFogMode then
    FFogMode := Value;
end;
{ @end $4D0C9C }

{ @routine $4D0CA8 TOSWFogEnvironment_SetFogDistance }
procedure TOSWFogEnvironment.SetFogDistance(Value: TFogDistance);
begin
  if Value <> FFogDistance then
    FFogDistance := Value;
end;
{ @end $4D0CA8 }

var
  DefaultFogDistanceMode: Integer = -1; // @addr $8F4DF8

{ @routine $4D0CB4 TOSWFogEnvironment_ApplyFog }
procedure TOSWFogEnvironment.ApplyFog(ApplyContext: Boolean);
begin
  with FBuffer do
  begin
    if Assigned(RenderingContext) then
    begin
      ApplyContext := not RenderingContext.GetActive and ApplyContext;
      if ApplyContext then
        RenderingContext.Activate;
      case FFogMode of
        fmLinear:
          glFogi($0B65, $2601);
        fmExp:
          begin
            glFogi($0B65, $0800);
            glFogf($0B62, Color.Channels[3]);
          end;
        fmExp2:
          begin
            glFogi($0B65, $0801);
            glFogf($0B62, Color.Channels[3]);
          end;
      end;
      glFogfv($0B66, Color.AsAddress);
      glFogf($0B63, FFogStart);
      glFogf($0B64, FFogEnd);
      if GL_NV_fog_distance then
        case FFogDistance of
          fdDefault:
            if DefaultFogDistanceMode = -1 then
              glGetIntegerv($855A, @DefaultFogDistanceMode)
            else
              glFogi($855A, DefaultFogDistanceMode);
          fdEyePlane: glFogi($855A, $855C);
          fdEyeRadial: glFogi($855A, $855B);
        end;
      if ApplyContext then
        FBuffer.RenderingContext.Deactivate;
    end;
  end;
end;
{ @end $4D0CB4 }

{ @routine $4D0DE8 TOSWSceneBuffer_Create }
constructor TOSWSceneBuffer.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FFogEnvironment := TOSWFogEnvironment.Create(Self);
  FBackgroundColor := clBtnFace;
  BackgroundAlpha := 1;
  FAmbientColor := TOSWColor.CreateInitialized(Self, OSWTexture.clrGray20);
  FDepthTest := True;
  FFaceCulling := True;
  FLighting := True;
  FAntiAliasing := aaDefault;
  FDepthPrecision := dpDefault;
  FColorDepth := cdDefault;
  FShadeModel := smDefault;
  FogEnabled := False;
  FAfterRenderEffects := TPersistentObjectList.Create;
  States := TOSWStateCache.Create;
  FContextOptions := [roDoubleBuffer, roRenderToWindow{$IFDEF LINUX}, roTwoSideLighting{$ENDIF}];
  FRenderTexture := False;
  FRenderDepthTexture := False;
  FRenderTextureMipMap := False;
  FRenderTextureFormat := rtfRGB;
  FRenderTextureTarget := rtt2D;
  PixelsPerInch := 96;
  ResetPerformanceMonitor;
end;
{ @end $4D0DE8 }

{ @routine $4D0EF4 TOSWSceneBuffer_Destroy }
destructor TOSWSceneBuffer.Destroy;
begin
  States.Free;
  if Assigned(Camera) and Assigned(Camera.Scene) then
  begin
    Camera.Scene.RemoveBuffer(Self);
    Camera := nil;
  end;
  DestroyRC;
  FAmbientColor.Free;
  FAfterRenderEffects.Free;
  FFogEnvironment.Free;
  inherited Destroy;
end;
{ @end $4D0EF4 }

{ @routine $4D0F68 TOSWSceneBuffer_PrepareOSWContext }
procedure TOSWSceneBuffer.PrepareOSWContext;
begin
  if Assigned(FOnPrepareContext) then
    FOnPrepareContext(Self);
end;
{ @end $4D0F68 }

{ @routine $4D0F88 TOSWSceneBuffer_SetupRCOptions }
procedure TOSWSceneBuffer.SetupRCOptions(Context: TOSWContext);
const
  ContextColorBits: array[0..5] of Integer = (24, 8, 16, 24, 64, 128); // @addr $8F4DFC
  ContextDepthBits: array[0..3] of Integer = (24, 16, 24, 32); // @addr $8F4E14
var
  Options: TOSWRCOptions;
  StencilBits, AlphaBits, ColorBits: Integer;
begin
  Options := [];
  if roDoubleBuffer in FContextOptions then
    Options := Options + [rcoDoubleBuffered];
  if roStereo in FContextOptions then
    Options := Options + [rcoStereo];
  if roNoColorBuffer in FContextOptions then
    ColorBits := 0
  else
    ColorBits := ContextColorBits[Ord(FColorDepth)];
  if roStencilBuffer in FContextOptions then
    StencilBits := 8
  else
    StencilBits := 0;
  if roDestinationAlpha in FContextOptions then
    AlphaBits := 8
  else
    AlphaBits := 0;
  Context.SetOptions(Options);
  Context.SetColorBits(ColorBits);
  Context.SetDepthBits(ContextDepthBits[Ord(FDepthPrecision)]);
  Context.SetStencilBits(StencilBits);
  Context.SetAlphaBits(AlphaBits);
  Context.SetAccumBits(FAccumBits);
  Context.SetAuxBuffers(0);
  Context.SetAntiAliasing(FAntiAliasing);
  Context.SetRenderTexture(FRenderTexture);
  Context.SetRenderDepthTexture(FRenderDepthTexture);
  Context.SetRenderTextureMipmap(FRenderTextureMipMap);
  Context.SetRenderTextureFormat(FRenderTextureFormat);
  Context.SetRenderTextureTarget(FRenderTextureTarget);
  PrepareOSWContext;
end;
{ @end $4D0F88 }

{ @routine $4D10C8 TOSWSceneBuffer_CreateRC }
procedure TOSWSceneBuffer.CreateRC(DeviceContext: TOSWDeviceContext; Offscreen: Boolean; BufferCount: Integer);
var
  Color: TVector;
begin
  DestroyRC;
  FRendering := True;
  try
    RenderingContext := OSWContextManager.CreateContext;
    if RenderingContext = nil then
      raise Exception.Create('Failed to create RenderingContext.');
    SetupRCOptions(RenderingContext);
    with RenderingContext do
      try
        if Offscreen then
          CreateMemoryContext(DeviceContext, Viewport.Right, Viewport.Bottom, BufferCount)
        else
          CreateContext(DeviceContext);
      except
        OSWCrossPlatform.FreeAndNil(RenderingContext);
        raise;
      end;
    if RenderingContext.IsValid then
    begin
      RenderingContext.Activate;
      try
        if not GL_VERSION_1_1 then
          raise EOpenGLError.Create(oswsWrongVersion);
        glViewport(0, 0, Viewport.Right, Viewport.Bottom);
        SetupRenderingContext;
        Color := ConvertWinColor(FBackgroundColor, 1);
        glClearColor(Color[0], Color[1], Color[2], Color[3]);
        {$IFDEF FPC}
        if not Offscreen then
        begin
          if GL_EXT_framebuffer_object and Assigned(glBindFramebufferEXT) then
            glBindFramebufferEXT($8D40, 0);
          ClearBuffers;
          if not (roNoSwapBuffers in FContextOptions) then
            RenderingContext.SwapBuffers;
        end;
        {$ENDIF}
      finally
        RenderingContext.Deactivate;
      end;
    end;
  finally
    FRendering := False;
  end;
end;
{ @end $4D10C8 }

{ @routine $4D12D8 TOSWSceneBuffer_DestroyRC }
procedure TOSWSceneBuffer.DestroyRC;
begin
  if Assigned(RenderingContext) then
  begin
    if vCachedLimitsContext = RenderingContext then
    begin
      vCachedLimitsContext := nil;
      vCachedMaxLights := 0;
    end;
    OSWCrossPlatform.FreeAndNil(RenderingContext);
    if Assigned(Camera) and Assigned(Camera.Scene) then
      Camera.Scene.RemoveBuffer(Self);
  end;
end;
{ @end $4D12D8 }

{ @routine $4D1308 TOSWSceneBuffer_RCInstantiated }
function TOSWSceneBuffer.RCInstantiated: Boolean;
begin
  Result := Assigned(RenderingContext);
end;
{ @end $4D1308 }

{ @routine $4D1310 TOSWSceneBuffer_Resize }
procedure TOSWSceneBuffer.Resize(Width, Height: Integer);
begin
  if Width < 1 then
    Width := 1;
  if Height < 1 then
    Height := 1;
  Viewport.Right := Width;
  Viewport.Bottom := Height;
  if Assigned(RenderingContext) and RenderingContext.IsValid then
  begin
    RenderingContext.Activate;
    try
      glViewport(0, 0, Viewport.Right, Viewport.Bottom);
    finally
      RenderingContext.Deactivate;
    end;
  end;
end;
{ @end $4D1310 }

function TOSWSceneBuffer.Acceleration: TOSWContextAcceleration;
begin
  if Assigned(RenderingContext) then
    Result := RenderingContext.Acceleration
  else
    Result := chaUnknown;
end;

{ @routine $4D13D4 TOSWSceneBuffer_SetupRenderingContext }
procedure TOSWSceneBuffer.SetupRenderingContext;
// @nested $4D139C PerformEnable
  procedure PerformEnable(Enabled: Boolean; State: TOSWState; GLState: Cardinal); // @addr $4D139C
  begin
    if Enabled then
    begin
      States.SetGLState(State);
      glEnable(GLState);
    end
    else
    begin
      States.UnSetGLState(State);
      glDisable(GLState);
    end;
  end;
var
  ColorBits: Cardinal;
begin
  glLightModelfv($0B53, FAmbientColor.AsAddress);
  if roTwoSideLighting in FContextOptions then
    glLightModeli($0B52, 1)
  else
    glLightModeli($0B52, 0);
  PerformEnable(True, stNormalize, $0BA1);
  PerformEnable(FDepthTest, stDepthTest, $0B71);
  PerformEnable(FFaceCulling, stCullFace, $0B44);
  PerformEnable(FLighting, stLighting, $0B50);
  PerformEnable(FogEnabled, stFog, $0B60);
  EnsureCachedContextLimits;
  ColorBits := vCachedGreenBits;
  PerformEnable(ColorBits < 8, stDither, $0BD0);
  States.SetDepthFunc(cfLess);
  glHint($0C50, $1102);
  case FShadeModel of
    smDefault, smSmooth: glShadeModel($1D01);
    smFlat: glShadeModel($1D00);
  end;
end;
{ @end $4D13D4 }

function TOSWSceneBuffer.GetLimit(Which: TLimitType): Integer;
var
  VP: array[0..1] of Double;
begin
  case Which of
    limClipPlanes:
      glGetIntegerv(GL_MAX_CLIP_PLANES, @Result);
    limEvalOrder:
      glGetIntegerv(GL_MAX_EVAL_ORDER, @Result);
    limLights:
      glGetIntegerv(GL_MAX_LIGHTS, @Result);
    limListNesting:
      glGetIntegerv(GL_MAX_LIST_NESTING, @Result);
    limModelViewStack:
      glGetIntegerv(GL_MAX_MODELVIEW_STACK_DEPTH, @Result);
    limNameStack:
      glGetIntegerv(GL_MAX_NAME_STACK_DEPTH, @Result);
    limPixelMapTable:
      glGetIntegerv(GL_MAX_PIXEL_MAP_TABLE, @Result);
    limProjectionStack:
      glGetIntegerv(GL_MAX_PROJECTION_STACK_DEPTH, @Result);
    limTextureSize:
      glGetIntegerv(GL_MAX_TEXTURE_SIZE, @Result);
    limTextureStack:
      glGetIntegerv(GL_MAX_TEXTURE_STACK_DEPTH, @Result);
    limViewportDims:
      begin
        glGetDoublev(GL_MAX_VIEWPORT_DIMS, @VP);
        if VP[0]>VP[1] then Result:=System.Round(VP[0]) else Result:=System.Round(VP[1]);
      end;
    limAccumAlphaBits:
      glGetIntegerv(GL_ACCUM_ALPHA_BITS, @Result);
    limAccumBlueBits:
      glGetIntegerv(GL_ACCUM_BLUE_BITS, @Result);
    limAccumGreenBits:
      glGetIntegerv(GL_ACCUM_GREEN_BITS, @Result);
    limAccumRedBits:
      glGetIntegerv(GL_ACCUM_RED_BITS, @Result);
    limAlphaBits:
      glGetIntegerv(GL_ALPHA_BITS, @Result);
    limAuxBuffers:
      glGetIntegerv(GL_AUX_BUFFERS, @Result);
    limDepthBits:
      glGetIntegerv(GL_DEPTH_BITS, @Result);
    limStencilBits:
      glGetIntegerv(GL_STENCIL_BITS, @Result);
    limBlueBits:
      glGetIntegerv(GL_BLUE_BITS, @Result);
    limGreenBits:
      glGetIntegerv(GL_GREEN_BITS, @Result);
    limRedBits:
      glGetIntegerv(GL_RED_BITS, @Result);
    limIndexBits:
      glGetIntegerv(GL_INDEX_BITS, @Result);
    limStereo:
      glGetIntegerv(GL_STEREO, @Result);
    limDoubleBuffer:
      glGetIntegerv(GL_DOUBLEBUFFER, @Result);
    limSubpixelBits:
      glGetIntegerv(GL_SUBPIXEL_BITS, @Result);
    limNbTextureUnits:
      if GL_ARB_multitexture then
         glGetIntegerv(GL_MAX_TEXTURE_UNITS_ARB, @Result)
      else Result:=1;
  else
    Result:=0;
  end;
end;

{$IFDEF LINUX}
procedure TOSWSceneBuffer.RenderToFile(const FileName: AnsiString; DPI: Integer);
var
  Bitmap: TBitmap;
  Save: Boolean;
  Destination: AnsiString;
begin
  Bitmap := TBitmap.Create;
  try
    Bitmap.Width := Viewport.Right;
    Bitmap.Height := Viewport.Bottom;
    Bitmap.PixelFormat := pf24bit;
    RenderToBitmap(Bitmap, DPI);
    Destination := FileName;
    if Destination = '' then Save := SavePictureDialog(Destination, '') else Save := True;
    if Save then
    begin
      if FileStreamExists(Destination) then Save := QuestionDlg(Format('Overwrite file %s?', [Destination]));
      if Save then Bitmap.SaveToFile(Destination);
    end;
  finally
    Bitmap.Free;
  end;
end;

procedure TOSWSceneBuffer.RenderToFile(const FileName: AnsiString; Width, Height: Integer);
var
  Bitmap: TBitmap;
  Save: Boolean;
  Destination: AnsiString;
begin
  Bitmap := TBitmap.Create;
  try
    Bitmap.Width := Width;
    Bitmap.Height := Height;
    Bitmap.PixelFormat := pf24bit;
    RenderToBitmap(Bitmap, GetDeviceLogicalPixelsX(Bitmap.Canvas.Handle) * Width div Viewport.Right);
    Destination := FileName;
    if Destination = '' then Save := SavePictureDialog(Destination, '') else Save := True;
    if Save then
    begin
      if FileStreamExists(Destination) then Save := QuestionDlg(Format('Overwrite file %s?', [Destination]));
      if Save then Bitmap.SaveToFile(Destination);
    end;
  finally
    Bitmap.Free;
  end;
end;

{$ENDIF}

{ @routine $4D14F4 TOSWSceneBuffer_CreateSnapshot }
function TOSWSceneBuffer.CreateSnapshot: TOSWBitmap32;
begin
  Result := TOSWBitmap32.Create;
  Result.SetWidth(Viewport.Right);
  Result.SetHeight(Viewport.Bottom);
  if Assigned(Camera) and Assigned(Camera.Scene) and Assigned(RenderingContext) and RenderingContext.IsValid then
  begin
    RenderingContext.Activate;
    RenderingContext.SwapBuffers;
    try
      Result.ReadPixels(Rect(0, 0, Viewport.Right, Viewport.Bottom));
    finally
      RenderingContext.Deactivate;
    end;
  end;
end;
{ @end $4D14F4 }

{ @routine $4D15B8 TOSWSceneBuffer_CreateSnapshotBitmap }
function TOSWSceneBuffer.CreateSnapshotBitmap: TBitmap;
var
  Pixels: TOSWBitmap32;
begin
  Pixels := CreateSnapshot;
  try
    Result := Pixels.Create32BitsBitmap(nil);
  finally
    Pixels.Free;
  end;
end;
{ @end $4D15B8 }

procedure TOSWSceneBuffer.CopyToTexture(Texture: TOSWTexture);
begin
  CopyToTexture(Texture, 0, 0, Width, Height, 0, 0, 0, False);
end;

{ @routine $4D1608 TOSWSceneBuffer_CopyRegionToTexture }
procedure TOSWSceneBuffer.CopyToTexture(Texture: TOSWTexture; X, Y, Width, Height, DestX, DestY: Integer;
  Target: Integer; ForceImage: Boolean); // @identity CopyRegionToTexture
var
  Handle: Cardinal;
  BindTarget: Integer;
  Pixels: Pointer;
  Reallocate: Boolean;
begin
  try
    if Assigned(RenderingContext) and RenderingContext.IsValid then
    begin
      RenderingContext.Activate;
      try
        if Target <= 0 then
        begin
          Target := Texture.Image.NativeTextureTarget;
          BindTarget := Target;
        end
        else if (Target >= $8515) and (Target < $851B) then
          BindTarget := $8513
        else
          BindTarget := Target;
        Reallocate := not Texture.IsHandleAllocated;
        if (Texture.MinFilter <> miNearest) and (Texture.MinFilter <> miLinear) and not Reallocate then
        begin
          Texture.DestroyHandles;
          Reallocate := True;
        end;
        if Reallocate then
          Handle := Texture.AllocateHandle
        else
          Handle := Texture.GetHandle;
        Reallocate := Reallocate or ForceImage;
        States.SetGLCurrentTexture(0, BindTarget, Handle);
        if Reallocate then
        begin
          GetMem(Pixels, Width * Height * 4);
          try
            glReadPixels(0, 0, Width, Height, $1908, $1401, Pixels);
            case Texture.MinFilter of
              miNearest, miLinear:
                glTexImage2D(Target, 0, Texture.OpenGLTextureFormat, Width, Height, 0, $1908, $1401, Pixels);
            else
              if GL_SGIS_generate_mipmap and (Target = $0DE1) then
              begin
                glTexParameteri(Target, $8191, 1);
                glTexImage2D(Target, 0, Texture.OpenGLTextureFormat, Width, Height, 0, $1908, $1401, Pixels);
              end
              else
                gluBuild2DMipmaps(Target, Texture.OpenGLTextureFormat, Width, Height, $1908, $1401, Pixels);
            end;
          finally
            FreeMem(Pixels);
          end;
        end
        else
          glCopyTexSubImage2D(Target, 0, DestX, DestY, X, Y, Width, Height);
        ClearGLError;
      finally
        RenderingContext.Deactivate;
      end;
    end;
  except
  end;
end;
{ @end $4D1608 }

{ @routine $4D1840 TOSWSceneBuffer_SetViewport }
procedure TOSWSceneBuffer.SetViewport(ALeft, ATop, ARight, ABottom: Integer);
begin
  with Viewport do
  begin
    Left := ALeft;
    Top := ATop;
    Right := ARight;
    Bottom := ABottom;
  end;
end;
{ @end $4D1840 }

{ @routine $4D1860 TOSWSceneBuffer_Width }
function TOSWSceneBuffer.Width: Integer;
begin
  Result := Viewport.Right;
end;
{ @end $4D1860 }

{ @routine $4D1868 TOSWSceneBuffer_Height }
function TOSWSceneBuffer.Height: Integer;
begin
  Result := Viewport.Bottom;
end;
{ @end $4D1868 }

procedure TOSWSceneBuffer.SetDirectWidth(Value: Integer);
begin
  Viewport.Right := Value;
end;

procedure TOSWSceneBuffer.SetDirectHeight(Value: Integer);
begin
  Viewport.Bottom := Value;
end;

{$IFDEF LINUX}
procedure TOSWSceneBuffer.RenderToBitmap(Bitmap: TBitmap; DPI: Integer);
var
  Context: TOSWContext;
  Color: TVector;
  ColorBits: Integer;
  BitmapViewport, SavedViewport: TRectangle;
  SavedStates: TOSWStateCache;
begin
  FRendering := True;
  try
    ColorBits := PixelFormatToColorBits(Bitmap.PixelFormat);
    if ColorBits < 8 then ColorBits := 8;
    Context := OSWContextManager.CreateContext;
    SetupRCOptions(Context);
    Context.SetOptions([]);
    Context.SetColorBits(ColorBits);
    Context.SetAntiAliasing(aaNone);
    Context.CreateContext(Bitmap.Canvas.Handle);
    try
      OSWContextManager.DestroyAllHandles;
      Context.Activate;
      SavedStates := States;
      States := TOSWStateCache.Create;
      try
        SetupRenderingContext;
        Color := ConvertWinColor(FBackgroundColor, 1);
        glClearColor(Color[0], Color[1], Color[2], Color[3]);
        BitmapViewport.Left := 0;
        BitmapViewport.Top := 0;
        BitmapViewport.Right := Bitmap.Width;
        BitmapViewport.Bottom := Bitmap.Height;
        glViewport(BitmapViewport.Left, BitmapViewport.Top, BitmapViewport.Right, BitmapViewport.Bottom);
        ClearBuffers;
        PixelsPerInch := DPI;
        if PixelsPerInch = 0 then PixelsPerInch := GetDeviceLogicalPixelsX(Bitmap.Canvas.Handle);
        SavedViewport := Viewport;
        Viewport := BitmapViewport;
        DoBaseRender(BitmapViewport, PixelsPerInch, dsPrinting, nil);
        Viewport := SavedViewport;
        glFinish;
      finally
        States.Free;
        States := SavedStates;
        Context.Deactivate;
      end;
      OSWContextManager.DestroyAllHandles;
    finally
      Context.Free;
    end;
  finally
    FRendering := False;
  end;
  if Assigned(FOnAfterRender) and (FOwner is TComponent) then FOnAfterRender(Self);
end;
{$ENDIF}

procedure TOSWSceneBuffer.ShowInfo(Modal: Boolean);
begin
  if not Assigned(RenderingContext) or not RenderingContext.IsValid then Exit;
  RenderingContext.Activate;
  try
    InvokeInfoForm(Self, Modal);
  finally
    RenderingContext.Deactivate;
  end;
end;

{ @routine $4D1870 TOSWSceneBuffer_ResetPerformanceMonitor }
procedure TOSWSceneBuffer.ResetPerformanceMonitor;
begin
  FFramesPerSecond := 0;
  FFrameCount := 0;
  FFirstPerformanceCounter := 0;
end;
{ @end $4D1870 }

{ @routine $4D1898 TOSWSceneBuffer_CalcPerformanceMonitor }
procedure TOSWSceneBuffer.CalcPerformanceMonitor(Count: Integer);
var
  Finished, Start: Int64;
begin
  OSWCrossPlatform.QueryPerformanceCounter(Start);
  if FFrameCount = 0 then
    OSWCrossPlatform.QueryPerformanceCounter(FFirstPerformanceCounter);
  FFrameCount := FFrameCount + Count;
  OSWCrossPlatform.QueryPerformanceCounter(Finished);
  FLastFrameSeconds := (Finished - Start) / PerformanceCounterFrequency;
  Dec(Finished, FFirstPerformanceCounter);
  if Finished > 0 then
    FFramesPerSecond := (FFrameCount * PerformanceCounterFrequency) / Finished;
end;
{ @end $4D1898 }

{ @routine $4D1950 TOSWSceneBuffer_PushModelViewMatrix }
procedure TOSWSceneBuffer.PushModelViewMatrix(const Matrix: TMatrix);
var
  N: Integer;
begin
  N := Length(FModelViewMatrixStack);
  SetLength(FModelViewMatrixStack, N + 1);
  FModelViewMatrixStack[N] := ModelViewMatrix;
  ModelViewMatrix := Matrix;
end;
{ @end $4D1950 }

{ @routine $4D19AC TOSWSceneBuffer_PopModelViewMatrix }
procedure TOSWSceneBuffer.PopModelViewMatrix;
var
  N: Integer;
begin
  N := High(FModelViewMatrixStack);
  ModelViewMatrix := FModelViewMatrixStack[N];
  SetLength(FModelViewMatrixStack, N);
end;
{ @end $4D19AC }

{ @routine $4D19F8 TOSWSceneBuffer_PushProjectionMatrix }
procedure TOSWSceneBuffer.PushProjectionMatrix(const Matrix: TMatrix);
var
  N: Integer;
begin
  N := Length(FProjectionMatrixStack);
  SetLength(FProjectionMatrixStack, N + 1);
  FProjectionMatrixStack[N] := ProjectionMatrix;
  ProjectionMatrix := Matrix;
end;
{ @end $4D19F8 }

{ @routine $4D1A54 TOSWSceneBuffer_PopProjectionMatrix }
procedure TOSWSceneBuffer.PopProjectionMatrix;
var
  N: Integer;
begin
  N := High(FProjectionMatrixStack);
  ProjectionMatrix := FProjectionMatrixStack[N];
  SetLength(FProjectionMatrixStack, N);
end;
{ @end $4D1A54 }

function TOSWSceneBuffer.OrthoScreenToWorld(screenX, screenY : Integer) : TAffineVector;
var
   camPos, camUp, camRight : TAffineVector;
   f : Single;
begin
   if Assigned(Camera) then begin
      SetVector(camPos, CameraPosition);
      if Camera.TargetObject<>nil then begin
         SetVector(camUp, Camera.AbsoluteUpVectorToTarget);
         SetVector(camRight, Camera.AbsoluteRightVectorToTarget);
      end else begin
         SetVector(camUp, Camera.AbsoluteUp);
         SetVector(camRight, Camera.AbsoluteRight);
      end;
      f:=100 * Camera.NearPlaneBias / Camera.FocalLength * ((Camera.SceneScaleX + Camera.SceneScaleY) * 0.5);
      if Viewport.Right>Viewport.Bottom then
         f:=f/Viewport.Right
      else f:=f/Viewport.Bottom;
      SetVector(Result,
                VectorCombine3(camPos, camUp, camRight, 1,
                               (screenY-(Viewport.Bottom div 2))*f,
                               (screenX-(Viewport.Right div 2))*f));
   end else Result:=NullVector;
end;

{ @routine $4D1AA0 TOSWSceneBuffer_ScreenToWorldAffine }
function TOSWSceneBuffer.ScreenToWorld(const Point: TAffineVector): TAffineVector; // @identity ScreenToWorldAffine
var
  Projection, ModelView: TDoubleMatrix;
  X, Y, Z: Double;
begin
  if Assigned(Camera) then
  begin
    OSWGeometry.SetMatrix(Projection, ProjectionMatrix);
    OSWGeometry.SetMatrix(ModelView, ModelViewMatrix);
    gluUnProject(Point[0], Point[1], Point[2], @ModelView, @Projection, @Viewport, @X, @Y, @Z);
    SetVector(Result, X, Y, Z);
  end
  else
    Result := Point;
end;
{ @end $4D1AA0 }

{ @routine $4D1B60 TOSWSceneBuffer_ScreenToWorld }
function TOSWSceneBuffer.ScreenToWorld(const Point: TVector): TVector;
begin
  MakePoint(Result, ScreenToWorld(AffineVectorMake(Point)));
end;
{ @end $4D1B60 }

{ @routine $4D1B94 TOSWSceneBuffer_ScreenToWorldXY }
function TOSWSceneBuffer.ScreenToWorld(X, Y: Integer): TAffineVector; // @identity ScreenToWorldXY
begin
  Result := ScreenToWorld(AffineVectorMake(X, Viewport.Bottom - Y, 0));
end;
{ @end $4D1B94 }

{ @routine $4D1BE8 TOSWSceneBuffer_FastWorldToScreen }
function TOSWSceneBuffer.FastWorldToScreen(const Point: TAffineVector): TAffineVector;
var
  Eye, Clip: TVector;
begin
  if Camera <> nil then
  begin
    Eye[0] := ModelViewMatrix[0][0] * Point[0] + ModelViewMatrix[1][0] * Point[1] +
      ModelViewMatrix[2][0] * Point[2] + ModelViewMatrix[3][0];
    Eye[1] := ModelViewMatrix[0][1] * Point[0] + ModelViewMatrix[1][1] * Point[1] +
      ModelViewMatrix[2][1] * Point[2] + ModelViewMatrix[3][1];
    Eye[2] := ModelViewMatrix[0][2] * Point[0] + ModelViewMatrix[1][2] * Point[1] +
      ModelViewMatrix[2][2] * Point[2] + ModelViewMatrix[3][2];
    Eye[3] := ModelViewMatrix[0][3] * Point[0] + ModelViewMatrix[1][3] * Point[1] +
      ModelViewMatrix[2][3] * Point[2] + ModelViewMatrix[3][3];
    Clip[0] := ProjectionMatrix[0][0] * Eye[0] + ProjectionMatrix[1][0] * Eye[1] +
      ProjectionMatrix[2][0] * Eye[2] + ProjectionMatrix[3][0] * Eye[3];
    Clip[1] := ProjectionMatrix[0][1] * Eye[0] + ProjectionMatrix[1][1] * Eye[1] +
      ProjectionMatrix[2][1] * Eye[2] + ProjectionMatrix[3][1] * Eye[3];
    Clip[2] := ProjectionMatrix[0][2] * Eye[0] + ProjectionMatrix[1][2] * Eye[1] +
      ProjectionMatrix[2][2] * Eye[2] + ProjectionMatrix[3][2] * Eye[3];
    Clip[3] := ProjectionMatrix[0][3] * Eye[0] + ProjectionMatrix[1][3] * Eye[1] +
      ProjectionMatrix[2][3] * Eye[2] + ProjectionMatrix[3][3] * Eye[3];
    if Clip[3] <> 0 then
    begin
      Clip[0] := Clip[0] / Clip[3];
      Clip[1] := Clip[1] / Clip[3];
      Clip[2] := Clip[2] / Clip[3];
    end;
    Result[0] := (Clip[0] * 0.5 + 0.5) * Viewport.Right + Viewport.Left;
    Result[1] := (Clip[1] * 0.5 + 0.5) * Viewport.Bottom + Viewport.Top;
    Result[2] := (1 + Clip[2]) * 0.5;
  end
  else Result := Point;
end;
{ @end $4D1BE8 }

{ @routine $4D1DDC TOSWSceneBuffer_WorldToScreenAffine }
function TOSWSceneBuffer.WorldToScreen(const Point: TAffineVector): TAffineVector; // @identity WorldToScreenAffine
var
  Projection, ModelView: TDoubleMatrix;
  X, Y, Z: Double;
begin
  if Assigned(Camera) then
  begin
    OSWGeometry.SetMatrix(Projection, ProjectionMatrix);
    OSWGeometry.SetMatrix(ModelView, ModelViewMatrix);
    gluProject(Point[0], Point[1], Point[2], @ModelView, @Projection, @Viewport, @X, @Y, @Z);
    SetVector(Result, X, Y, Z);
  end
  else
    Result := Point;
end;
{ @end $4D1DDC }

{ @routine $4D1E9C TOSWSceneBuffer_WorldToScreen }
function TOSWSceneBuffer.WorldToScreen(const Point: TVector): TVector;
begin
  SetVector(Result, WorldToScreen(AffineVectorMake(Point)), 0);
end;
{ @end $4D1E9C }

procedure TOSWSceneBuffer.WorldToScreen(Points: PVector; Count: Integer); // @identity WorldToScreenPoints
var
  I: Integer;
  Projection, ModelView: TDoubleMatrix;
  X, Y, Z: Double;
begin
  if Assigned(Camera) then
  begin
    OSWGeometry.SetMatrix(Projection, ProjectionMatrix);
    OSWGeometry.SetMatrix(ModelView, ModelViewMatrix);
    for I := 0 to Count - 1 do
    begin
      gluProject(Points^[0], Points^[1], Points^[2], @ModelView, @Projection, @Viewport, @X, @Y, @Z);
      Points^[0] := X;
      Points^[1] := Y;
      Points^[2] := Z;
      Points^[3] := 1;
      Inc(Points);
    end;
  end;
end;

function TOSWSceneBuffer.ScreenToVector(const aPoint : TAffineVector) : TAffineVector; // @identity ScreenToVectorAffine
begin
   Result:=VectorSubtract(ScreenToWorld(aPoint),
                          PAffineVector(@CameraPosition)^);
end;

{ @routine $4D1ED8 TOSWSceneBuffer_ScreenToVector }
function TOSWSceneBuffer.ScreenToVector(const Point: TVector): TVector;
begin
  SetVector(Result, VectorSubtract(ScreenToWorld(Point), CameraPosition));
  Result[3] := 0;
end;
{ @end $4D1ED8 }

function TOSWSceneBuffer.ScreenToVector(const x, y : Integer) : TVector; // @identity ScreenToVectorXY
var
   av : TVector;
begin
   av[0]:=x;
   av[1]:=y;
   av[2]:=0;
   SetVector(Result, ScreenToVector(av));
end;

function TOSWSceneBuffer.VectorToScreen(const VectToCam : TAffineVector) : TAffineVector;
begin
 Result:=WorldToScreen(VectorAdd(VectToCam, PAffineVector(@CameraPosition)^));
end;

{ @routine $4D1F18 TOSWSceneBuffer_ScreenVectorIntersectWithPlane }
function TOSWSceneBuffer.ScreenVectorIntersectWithPlane(const Point, PlanePoint, PlaneNormal: TVector;
  var Intersection: TVector): Boolean;
var
  Direction: TVector;
begin
  if Assigned(Camera) then
  begin
    SetVector(Direction, ScreenToVector(Point));
    Result := RayCastPlaneIntersect(CameraPosition, Direction, PlanePoint, PlaneNormal, @Intersection);
    Intersection[3] := 1;
  end
  else
    Result := False;
end;
{ @end $4D1F18 }

function TOSWSceneBuffer.ScreenVectorIntersectWithPlaneXY(
   const aScreenPoint : TVector; const z : Single;
   var intersectPoint : TVector) : Boolean;
begin
   Result:=ScreenVectorIntersectWithPlane(aScreenPoint, VectorMake(0, 0, z, 0),
                                          ZHmgVector, intersectPoint);
   intersectPoint[3]:=0;
end;

function TOSWSceneBuffer.ScreenVectorIntersectWithPlaneYZ(
   const aScreenPoint : TVector; const x : Single;
   var intersectPoint : TVector) : Boolean;
begin
   Result:=ScreenVectorIntersectWithPlane(aScreenPoint, VectorMake(x, 0, 0, 0),
                                          XHmgVector, intersectPoint);
   intersectPoint[3]:=0;
end;

{ @routine $4D1F78 TOSWSceneBuffer_ScreenVectorIntersectWithPlaneXZ }
function TOSWSceneBuffer.ScreenVectorIntersectWithPlaneXZ(const Point: TVector; Y: Single; var Intersection: TVector): Boolean;
begin
  Result := ScreenVectorIntersectWithPlane(Point, VectorMake(0, Y, 0, 0), YHmgVector, Intersection);
  Intersection[3] := 0;
end;
{ @end $4D1F78 }

function TOSWSceneBuffer.PixelRayToWorld(x, y : Integer) : TAffineVector;
var
   dov, np, fp, z, dst,wrpdst : Single;
   vec, cam, targ, rayhit, pix : TAffineVector;
   camAng :real;
begin
   if Camera.CameraStyle=csOrtho2D then
      dov:=2
   else dov:=Camera.DepthOfView;
   np :=Camera.NearPlane;
   fp :=Camera.NearPlane+dov;
   z  :=GetPixelDepth(x,y);
   dst:=(fp*np)/(fp-z*dov);

   vec[0]:=x;
   vec[1]:=Viewport.Bottom-y;
   vec[2]:=0;
   vec   :=ScreenToVector(vec);
   if VectorLength(vec) > 0 then NormalizeVector(vec);
   SetVector(cam, Camera.AbsolutePositionAsAddress^);

   pix[0]:=Viewport.Right*0.5;
   pix[1]:=Viewport.Bottom*0.5;
   pix[2]:=0;
   targ:=self.ScreenToVector(pix);
   camAng:=VectorAngleCosine(targ,vec);
   wrpdst:=dst/camAng;
   rayhit:=cam;
   CombineVector(rayhit,vec,wrpdst);
   result:=rayhit;
end;

{ @routine $4D1FBC TOSWSceneBuffer_ClearBuffers }
procedure TOSWSceneBuffer.ClearBuffers;
var
  Mask: Cardinal;
begin
  Mask := GL_DEPTH_BUFFER_BIT;
  if FContextOptions * [roNoColorBuffer, roNoColorBufferClear] = [] then
    Mask := Mask or GL_COLOR_BUFFER_BIT;
  if roStencilBuffer in FContextOptions then
    Mask := Mask or GL_STENCIL_BUFFER_BIT;
  glClear(Mask);
end;
{ @end $4D1FBC }

{$IFDEF FPC}
procedure TOSWSceneBuffer.ClearAndSwap;
var
  Background: TVector;
begin
  if not FRendering and Assigned(RenderingContext) and RenderingContext.IsValid and not RenderingContext.GetActive then
  begin
    Background := ConvertWinColor(FBackgroundColor, BackgroundAlpha);
    FRendering := True;
    try
      RenderingContext.Activate;
      try
        {$IFDEF DEBUG}
        ClearGLError;
        {$ENDIF}
        if GL_EXT_framebuffer_object and Assigned(glBindFramebufferEXT) then
          glBindFramebufferEXT($8D40, 0);
        if (Viewport.Right > 0) and (Viewport.Bottom > 0) then
          glViewport(Viewport.Left, Viewport.Top, Viewport.Right, Viewport.Bottom);
        glClearColor(Background[0], Background[1], Background[2], Background[3]);
        ClearBuffers;
        if not (roNoSwapBuffers in FContextOptions) then
          RenderingContext.SwapBuffers;
      finally
        RenderingContext.Deactivate;
      end;
    finally
      FRendering := False;
    end;
  end;
end;
{$ENDIF}

{ @routine $4D2004 TOSWSceneBuffer_NotifyChange }
procedure TOSWSceneBuffer.NotifyChange(Sender: TObject);
begin
  DoChange;
end;
{ @end $4D2004 }

procedure TOSWSceneBuffer.PickObjects(const rect : TRect; pickList : TOSWPickList;
                                     objectCountGuess : Integer);
type
   TSelectionBuffer = array[0..MaxInt div SizeOf(Cardinal) - 1] of Cardinal;
   PSelectionBuffer = ^TSelectionBuffer;
var
   buffer : PSelectionBuffer;
   hits : Integer;
   i : Integer;
   current, next : Cardinal;
   szmin, szmax : Single;
   subObj : TPickSubObjects;
   subObjIndex : Cardinal;
   backupProjectionMatrix : TMatrix;
begin
   if not Assigned(Camera) or not Assigned(RenderingContext) or not RenderingContext.IsValid then Exit;
   RenderingContext.Activate;
   FRendering:=True;
   try
      buffer:=nil;
      backupProjectionMatrix:=ProjectionMatrix;
      try
         PixelsPerInch:=96;
         xglMapTexCoordToNull;
         PrepareRenderingMatrices(Viewport, PixelsPerInch, POSWRect(@Rect));
         if objectCountGuess<8 then objectCountGuess:=8;
         hits:=-1;
         repeat
            if hits < 0 then begin
               { Drivers can overrun the selection buffer by one cache line. }
               Inc(objectCountGuess, objectCountGuess);
               ReallocMem(buffer, objectCountGuess * 4 * SizeOf(Integer) + 32 * 4);
            end;
            glSelectBuffer(objectCountGuess*4, @Buffer^);
            glRenderMode(GL_SELECT);
            glInitNames;
            glPushName(0);
            PixelsPerInch:=96;
            if Assigned(Camera) and Assigned(Camera.FScene) then
               Camera.FScene.RenderScene(Self, Viewport.Right, Viewport.Bottom,
                                          dsPicking, nil);
            glFlush;
            Hits:=glRenderMode(GL_RENDER);
         until Hits>-1;
         next:=0;
         PickList.Clear;
         PickList.Capacity:=Hits;
         for I:=0 to Hits-1 do begin
            current:=next;
            next:=current + buffer^[current] + 3;
            szmin:=(buffer^[current + 1] shr 1) * (1/MaxInt);
            szmax:=(buffer^[current + 2] shr 1) * (1/MaxInt);
            subObj:=nil;
            subObjIndex:=current+4;
            if subObjIndex<next then begin
               SetLength(subObj, buffer^[current]-1);
               while subObjIndex<next do begin
                  subObj[subObjIndex-current-4]:=buffer^[subObjIndex];
                  inc(subObjIndex);
               end;
            end;
            PickList.AddHit(TOSWBaseSceneObject({$IFDEF CPU64}PtrUInt{$ENDIF}(buffer^[current+3])),
                            subObj, szmin, szmax);
         end;
      finally
         ProjectionMatrix:=backupProjectionMatrix;
         FreeMem(buffer);
      end;
   finally
      FRendering:=False;
      RenderingContext.Deactivate;
   end;
end;

function TOSWSceneBuffer.GetPickedObjects(const rect : TRect; objectCountGuess : Integer) : TOSWPickList;
begin
   Result:=TOSWPickList.Create(psMinDepth);
   PickObjects(Rect, Result, objectCountGuess);
end;

function TOSWSceneBuffer.GetPickedObject(x, y : Integer) : TOSWBaseSceneObject;
var
   pkList : TOSWPickList;
begin
   pkList:=GetPickedObjects(Rect(x-1, y-1, x+1, y+1));
   try
      if pkList.Count>0 then
         Result:=pkList.Hit[0]
      else Result:=nil;
   finally
      pkList.Free;
   end;
end;

function TOSWSceneBuffer.GetPixelColor(x, y : Integer) : TColor;
var
   buf : array [0..2] of Byte;
begin
   if not Assigned(Camera) then begin
      Result:=0;
      Exit;
   end;
   RenderingContext.Activate;
   try
      glReadPixels(x, Viewport.Bottom-y, 1, 1, $1907, $1401, @buf[0]);
   finally
      RenderingContext.Deactivate;
   end;
   Result:=OSWCrossPlatform.RGB(buf[0], buf[1], buf[2]);
end;

function TOSWSceneBuffer.GetPixelDepth(x, y : Integer) : Single;
begin
   if not Assigned(Camera) then begin
      Result:=0;
      Exit;
   end;
   RenderingContext.Activate;
   try
      glReadPixels(x, Viewport.Bottom-y, 1, 1, $1902, $1406, @Result);
   finally
      RenderingContext.Deactivate;
   end;
end;

function TOSWSceneBuffer.PixelDepthToDistance(aDepth : Single) : Single;
var
   dov, np, fp : Single;
begin
   if Camera.CameraStyle=csOrtho2D then
      dov:=2
   else dov:=Camera.DepthOfView;
   np :=Camera.NearPlane;
   fp :=np+dov;
   Result:=(fp*np)/(fp-aDepth*dov);
end;

function TOSWSceneBuffer.PixelToDistance(x,y : integer) : Single;
var z, dov, np, fp, dst, camAng : Single;
    norm, coord, vec: TAffineVector;
begin
   z:=GetPixelDepth(x,y);
   if Camera.CameraStyle=csOrtho2D then
      dov:=2
   else dov:=Camera.DepthOfView;
   np :=Camera.NearPlane;
   fp :=np+dov;
   dst:=(np*fp)/(fp-z*dov);
   coord[0]:=x;
   coord[1]:=y;
   vec:=self.ScreenToVector(coord);
   coord[0]:=Viewport.Right div 2;
   coord[1]:=Viewport.Bottom div 2;
   norm:=self.ScreenToVector(coord);
   camAng:=VectorAngleCosine(norm,vec);
   Result:=dst/camAng;
end;

{ @routine $4D200C TOSWSceneBuffer_PrepareRenderingMatrices }
procedure TOSWSceneBuffer.PrepareRenderingMatrices(const View: TRectangle; DPI: Integer; Pick: POSWRect);
begin
  glMatrixMode(GL_PROJECTION);
  glLoadIdentity;
  if Assigned(Pick) then
    gluPickMatrix((Pick^.Left + Pick^.Right) div 2,
      Viewport.Bottom - (Pick^.Top + Pick^.Bottom) div 2,
      Abs(Pick^.Right - Pick^.Left), Abs(Pick^.Bottom - Pick^.Top), @Viewport);
  glGetFloatv(GL_PROJECTION_MATRIX, @ViewMatrix);
  if Assigned(Camera) then
  begin
    Camera.ApplyPerspective(View, Viewport.Right, Viewport.Bottom, DPI);
    glGetFloatv(GL_PROJECTION_MATRIX, @ProjectionMatrix);
  end;
  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity;
  if Assigned(Camera) then
  begin
    Camera.Scene.CurrentCamera := Camera;
    Camera.Apply;
    CameraPosition := Camera.AbsolutePositionAsAddress^;
  end;
  glGetFloatv(GL_MODELVIEW_MATRIX, @ModelViewMatrix);
end;
{ @end $4D200C }

{ @routine $4D2140 TOSWSceneBuffer_DoBaseRender }
procedure TOSWSceneBuffer.DoBaseRender(const View: TRectangle; DPI: Integer; ADrawState: TDrawState;
  BaseObject: TOSWBaseSceneObject);
var
  MaxLights: Integer;
begin
  PrepareRenderingMatrices(View, DPI, nil);
  xglMapTexCoordToNull;
  xglMapTexCoordToMain;
  if Assigned(FOnViewerBeforeRender) then
    FOnViewerBeforeRender(Self);
  if Assigned(FOnBeforeRender) and (FOwner is TComponent) then
    FOnBeforeRender(Self);
  if Assigned(Camera) and Assigned(Camera.Scene) then
    with Camera.Scene do
    begin
      EnsureCachedContextLimits;
      MaxLights := vCachedMaxLights;
      SetupLights(MaxLights);
      if FogEnabled then
      begin
        States.SetGLState(stFog);
        FFogEnvironment.ApplyFog(True);
      end
      else
        States.UnSetGLState(stFog);
      RenderScene(Self, View.Right, View.Bottom, ADrawState, BaseObject);
    end;
  if Assigned(FOnPostRender) and (FOwner is TComponent) then
    FOnPostRender(Self);
end;
{ @end $4D2140 }

{ @routine $4D224C TOSWSceneBuffer_RenderToFBO }
procedure TOSWSceneBuffer.RenderToFBO(Texture: TOSWTexture; Framebuffer: TOSWFBOHandle;
  BaseObject: TOSWBaseSceneObject);
var
  Finished, Start: Int64;
  TextureViewport, SavedViewport: TRectangle;
begin
  if GL_EXT_framebuffer_object and not FRendering and Assigned(RenderingContext) and RenderingContext.IsValid
    and Assigned(Camera) and Assigned(Camera.Scene) then
  begin
    OSWCrossPlatform.QueryPerformanceCounter(Start);
    Camera.AbsoluteMatrixAsAddress;
    Camera.Scene.AddBuffer(Self);
    FRendering := True;
    try
      RenderingContext.Activate;
      try
        if FFrameCount = 0 then
          OSWCrossPlatform.QueryPerformanceCounter(FFirstPerformanceCounter);
        PixelsPerInch := 96;
        {$IFDEF DEBUG}
        ClearGLError;
        {$ENDIF}
        SetupRenderingContext;
        TextureViewport.Left := 0;
        TextureViewport.Top := 0;
        TextureViewport.Right := Texture.Image.GetWidth;
        TextureViewport.Bottom := Texture.Image.GetHeight;
        glViewport(TextureViewport.Left, TextureViewport.Top, TextureViewport.Right, TextureViewport.Bottom);
        SavedViewport := Viewport;
        Viewport := TextureViewport;
        Camera.Scene.RenderSceneToFBO(Texture, Framebuffer, Self, Viewport.Right, Viewport.Bottom, FDrawState, BaseObject);
        Viewport := SavedViewport;
        with Viewport do
          glViewport(Left, Top, Right, Bottom);
        {$IFDEF DEBUG}
        CheckOpenGLError;
        {$ENDIF}
        glFinish;
        Inc(FFrameCount);
        OSWCrossPlatform.QueryPerformanceCounter(Finished);
        FLastFrameSeconds := (Finished - Start) / PerformanceCounterFrequency;
        Dec(Finished, FFirstPerformanceCounter);
        if Finished > 0 then
          FFramesPerSecond := (FFrameCount * PerformanceCounterFrequency) / Finished;
        {$IFDEF DEBUG}
        CheckOpenGLError;
        {$ENDIF}
      finally
        RenderingContext.Deactivate;
      end;
    finally
      FRendering := False;
    end;
  end;
end;
{ @end $4D224C }

{ @routine $4D24D8 TOSWSceneBuffer_Render }
procedure TOSWSceneBuffer.Render(BaseObject: TOSWBaseSceneObject);
var
  Finished, Start: Int64;
  Background: TVector;
  {$IFDEF FPC}{$IFNDEF LINUX}
  SwapStart, SwapEnd: Int64;
  SwapDurMs: Single;
  {$ENDIF}{$ENDIF}
begin
  if not FRendering and Assigned(RenderingContext) and RenderingContext.IsValid and not RenderingContext.GetActive
    and Assigned(Camera) and Assigned(Camera.Scene) then
  begin
    Background := ConvertWinColor(FBackgroundColor, BackgroundAlpha);
    OSWCrossPlatform.QueryPerformanceCounter(Start);
    if Assigned(Camera) and Assigned(Camera.Scene) then
    begin
      Camera.AbsoluteMatrixAsAddress;
      Camera.Scene.AddBuffer(Self);
    end;
    FRendering := True;
    try
      RenderingContext.Activate;
      try
        if FFrameCount = 0 then
          OSWCrossPlatform.QueryPerformanceCounter(FFirstPerformanceCounter);
        PixelsPerInch := 96;
        {$IFDEF DEBUG}
        ClearGLError;
        {$ENDIF}
        {$IFDEF FPC}
        if GL_EXT_framebuffer_object and Assigned(glBindFramebufferEXT) then
          glBindFramebufferEXT($8D40, 0);
        if (Viewport.Right > 0) and (Viewport.Bottom > 0) then
          glViewport(Viewport.Left, Viewport.Top, Viewport.Right, Viewport.Bottom);
        {$ENDIF}
        SetupRenderingContext;
        glClearColor(Background[0], Background[1], Background[2], Background[3]);
        ClearBuffers;
        {$IFDEF DEBUG}
        CheckOpenGLError;
        {$ENDIF}
        DoBaseRender(Viewport, PixelsPerInch, FDrawState, BaseObject);
        {$IFDEF DEBUG}
        CheckOpenGLError;
        {$ENDIF}
        if not (roNoSwapBuffers in FContextOptions) then
        begin
          {$IFDEF FPC}{$IFNDEF LINUX}
          OSWCrossPlatform.QueryPerformanceCounter(SwapStart);
          {$ENDIF}{$ENDIF}
          RenderingContext.SwapBuffers;
          {$IFDEF FPC}{$IFNDEF LINUX}
          OSWCrossPlatform.QueryPerformanceCounter(SwapEnd);
          if PerformanceCounterFrequency > 0 then
          begin
            SwapDurMs := ((SwapEnd - SwapStart) * 1000.0) / PerformanceCounterFrequency;
            if SwapDurMs < 0.0001 then
              SwapDurMs := 0.0001;
            if gFrameStageTimings.SwapMs <= 0.0 then
              gFrameStageTimings.SwapMs := SwapDurMs
            else
              gFrameStageTimings.SwapMs := gFrameStageTimings.SwapMs * 0.85 + SwapDurMs * 0.15;
          end;
          Finished := SwapEnd;
          {$ENDIF}{$ENDIF}
        end
        {$IFDEF FPC}{$IFNDEF LINUX}
        else
          OSWCrossPlatform.QueryPerformanceCounter(Finished)
        {$ENDIF}{$ENDIF};
        Inc(FFrameCount);
        {$IFDEF FPC}{$IFDEF LINUX}
        OSWCrossPlatform.QueryPerformanceCounter(Finished);
        {$ENDIF}{$ELSE}
        OSWCrossPlatform.QueryPerformanceCounter(Finished);
        {$ENDIF}
        FLastFrameSeconds := (Finished - Start) / PerformanceCounterFrequency;
        Dec(Finished, FFirstPerformanceCounter);
        if Finished > 0 then
          FFramesPerSecond := (FFrameCount * PerformanceCounterFrequency) / Finished;
        {$IFDEF DEBUG}
        CheckOpenGLError;
        {$ENDIF}
      finally
        RenderingContext.Deactivate;
      end;
      if Assigned(FOnAfterRender) and (FOwner is TComponent) then
        FOnAfterRender(Self);
    finally
      FRendering := False;
    end;
  end;
end;
{ @end $4D24D8 }

{ @routine $4D274C TOSWSceneBuffer_SetBackgroundColor }
procedure TOSWSceneBuffer.SetBackgroundColor(Value: TColor);
begin
  if Value <> FBackgroundColor then
    FBackgroundColor := Value;
end;
{ @end $4D274C }

procedure TOSWSceneBuffer.SetBackgroundAlpha(alpha : Single);
begin
   if BackgroundAlpha<>alpha then begin
      BackgroundAlpha:=alpha;
   end;
end;

{ @routine $4D275C TOSWSceneBuffer_SetAmbientColor }
procedure TOSWSceneBuffer.SetAmbientColor(Value: TOSWColor);
begin
  FAmbientColor.Assign(Value);
end;
{ @end $4D275C }

{ @routine $4D2768 TOSWSceneBuffer_SetCamera }
procedure TOSWSceneBuffer.SetCamera(Value: TOSWCamera);
begin
  if Value <> Camera then
  begin
    if Camera <> nil then
    begin
      if Camera.Scene <> nil then Camera.Scene.RemoveBuffer(Self);
      Camera := nil;
    end;
    if (Value <> nil) and (Value.Scene <> nil) then
    begin
      Camera := Value;
      Camera.TransformationChanged;
    end;
  end;
end;
{ @end $4D2768 }

{ @routine $4D27B4 TOSWSceneBuffer_SetContextOptions }
procedure TOSWSceneBuffer.SetContextOptions(Value: TContextOptions);
begin
  if FContextOptions <> Value then
  begin
    FContextOptions := Value;
    DoStructuralChange
  end;
end;
{ @end $4D27B4 }

{ @routine $4D27E0 TOSWSceneBuffer_SetDepthTest }
procedure TOSWSceneBuffer.SetDepthTest(Value: Boolean);
begin
  if Value <> FDepthTest then
    FDepthTest := Value;
end;
{ @end $4D27E0 }

{ @routine $4D27F0 TOSWSceneBuffer_SetFaceCulling }
procedure TOSWSceneBuffer.SetFaceCulling(Value: Boolean);
begin
  if Value <> FFaceCulling then
    FFaceCulling := Value;
end;
{ @end $4D27F0 }

{ @routine $4D2800 TOSWSceneBuffer_SetLighting }
procedure TOSWSceneBuffer.SetLighting(Value: Boolean);
begin
  if Value <> FLighting then
    FLighting := Value;
end;
{ @end $4D2800 }

{ @routine $4D2810 TOSWSceneBuffer_SetAntiAliasing }
procedure TOSWSceneBuffer.SetAntiAliasing(Value: TOSWAntiAliasing);
begin
  if Value <> FAntiAliasing then
  begin
    FAntiAliasing := Value;
    DoStructuralChange
  end;
end;
{ @end $4D2810 }

{ @routine $4D2824 TOSWSceneBuffer_SetDirectAntiAliasing }
procedure TOSWSceneBuffer.SetDirectAntiAliasing(Value: TOSWAntiAliasing);
begin
  if Value <> FAntiAliasing then
    FAntiAliasing := Value;
end;
{ @end $4D2824 }

{ @routine $4D2834 TOSWSceneBuffer_SetDepthPrecision }
procedure TOSWSceneBuffer.SetDepthPrecision(Value: TOSWDepthPrecision);
begin
  if Value <> FDepthPrecision then
  begin
    FDepthPrecision := Value;
    DoStructuralChange;
  end;
end;
{ @end $4D2834 }

{ @routine $4D2848 TOSWSceneBuffer_SetColorDepth }
procedure TOSWSceneBuffer.SetColorDepth(Value: TOSWColorDepth);
begin
  if Value <> FColorDepth then
  begin
    FColorDepth := Value;
    DoStructuralChange;
  end;
end;
{ @end $4D2848 }

{ @routine $4D285C TOSWSceneBuffer_SetShadeModel }
procedure TOSWSceneBuffer.SetShadeModel(Value: TOSWShadeModel);
begin
  if Value <> FShadeModel then
    FShadeModel := Value;
end;
{ @end $4D285C }

{ @routine $4D286C TOSWSceneBuffer_SetFogEnable }
procedure TOSWSceneBuffer.SetFogEnable(Value: Boolean);
begin
  if Value <> FogEnabled then
    FogEnabled := Value;
end;
{ @end $4D286C }

{ @routine $4D287C TOSWSceneBuffer_SetFogEnvironment }
procedure TOSWSceneBuffer.SetFogEnvironment(Value: TOSWFogEnvironment);
begin
  FFogEnvironment.Assign(Value);
end;
{ @end $4D287C }

{ @routine $4D2888 TOSWSceneBuffer_StoreFog }
function TOSWSceneBuffer.StoreFog: Boolean;
begin
  Result := not FFogEnvironment.IsAtDefaultValues;
end;
{ @end $4D2888 }

{ @routine $4D289C TOSWSceneBuffer_SetAccumBufferBits }
procedure TOSWSceneBuffer.SetAccumBufferBits(Value: Integer);
begin
  if Value <> FAccumBits then
  begin
    FAccumBits := Value;
    DoStructuralChange;
  end;
end;
{ @end $4D289C }

{ @routine $4D28B0 TOSWSceneBuffer_SetRenderTexture }
procedure TOSWSceneBuffer.SetRenderTexture(Value: Boolean);
begin
  if Value <> FRenderTexture then
  begin
    FRenderTexture := Value;
    DoStructuralChange;
  end;
end;
{ @end $4D28B0 }

{ @routine $4D28C4 TOSWSceneBuffer_SetRenderDepthTexture }
procedure TOSWSceneBuffer.SetRenderDepthTexture(Value: Boolean);
begin
  if Value <> FRenderDepthTexture then
  begin
    FRenderDepthTexture := Value;
    DoStructuralChange;
  end;
end;
{ @end $4D28C4 }

{ @routine $4D28D8 TOSWSceneBuffer_SetRenderTextureMipMap }
procedure TOSWSceneBuffer.SetRenderTextureMipMap(Value: Boolean);
begin
  if Value <> FRenderTextureMipMap then
  begin
    FRenderTextureMipMap := Value;
    DoStructuralChange;
  end;
end;
{ @end $4D28D8 }

{ @routine $4D28EC TOSWSceneBuffer_SetRenderTextureFormat }
procedure TOSWSceneBuffer.SetRenderTextureFormat(Value: TOSWRenderTextureFormat);
begin
  if Value <> FRenderTextureFormat then
  begin
    FRenderTextureFormat := Value;
    DoStructuralChange;
  end;
end;
{ @end $4D28EC }

{ @routine $4D2900 TOSWSceneBuffer_SetRenderTextureTarget }
procedure TOSWSceneBuffer.SetRenderTextureTarget(Value: TOSWRenderTextureTarget);
begin
  if Value <> FRenderTextureTarget then
  begin
    FRenderTextureTarget := Value;
    DoStructuralChange;
  end;
end;
{ @end $4D2900 }

{ @routine $4D2914 TOSWSceneBuffer_DoChange }
procedure TOSWSceneBuffer.DoChange;
begin
  if not FRendering and Assigned(FOnChange) then
    FOnChange(Self);
end;
{ @end $4D2914 }

{ @routine $4D2938 TOSWSceneBuffer_DoStructuralChange }
procedure TOSWSceneBuffer.DoStructuralChange;
begin
  if Assigned(FOnStructuralChange) then
    FOnStructuralChange(Self);
end;
{ @end $4D2938 }

{ @routine $4D2958 TOSWSceneBuffer_AddToDeferredList }
procedure TOSWSceneBuffer.AddToDeferredList(Obj: TOSWBaseSceneObject; Distance: Single; Unique: Boolean);
begin
  if Assigned(FDeferredObjects) and Assigned(FDeferredDistances) then
    if not Unique or (FDeferredObjects.IndexOf(Obj) = -1) then
    begin
      FDeferredObjects.Add(Obj);
      FDeferredDistances.Add(Distance);
    end;
end;
{ @end $4D2958 }

{ @routine $4D29AC TOSWNonVisualViewer_Create }
constructor TOSWNonVisualViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FWidth := 256;
  FHeight := 256;
  FBuffer := TOSWSceneBuffer.Create(Self);
  FBuffer.FOnChange := DoBufferChange;
  FBuffer.FOnStructuralChange := DoBufferStructuralChange;
  FBuffer.FOnPrepareContext := DoOnPrepareOSWContext;
end;
{ @end $4D29AC }

{ @routine $4D2A40 TOSWNonVisualViewer_Destroy }
destructor TOSWNonVisualViewer.Destroy;
begin
  FBuffer.Free;
  inherited Destroy;
end;
{ @end $4D2A40 }

{ @routine $4D2A70 TOSWNonVisualViewer_Notification }
procedure TOSWNonVisualViewer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = GetCamera) then SetCamera(nil);
  inherited Notification(AComponent, Operation);
end;
{ @end $4D2A70 }

{ @routine $4D2AA4 TOSWNonVisualViewer_CopyToTexture }
procedure TOSWNonVisualViewer.CopyToTexture(Texture: TOSWTexture);
begin
  CopyToTexture(Texture, 0, 0, FWidth, FHeight, 0, 0);
end;
{ @end $4D2AA4 }

{ @routine $4D2ABC TOSWNonVisualViewer_CopyRegionToTexture }
procedure TOSWNonVisualViewer.CopyToTexture(Texture: TOSWTexture; X, Y, Width, Height, DestX, DestY: Integer); // @identity CopyRegionToTexture
begin
  FBuffer.CopyToTexture(Texture, X, Y, Width, Height, DestX, DestY, 0, False);
end;
{ @end $4D2ABC }

{ @scaffold TOSWNonVisualViewer_SetupCubeMapCamera }
procedure TOSWNonVisualViewer.SetupCubeMapCamera(Sender: TObject);
const
  Rotation: array[0..5, 0..1] of Single =
    ((0, 0), (0, 180), (-90, 90), (90, 90), (0, 90), (0, -90));
begin
  glMatrixMode(GL_PROJECTION);
  glLoadIdentity;
  gluPerspective(90, 1, FCubeMapZNear, FCubeMapZFar);
  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity;
  gluLookAt(0, 0, 0, 1, 0, 0, 0, -1, 0);
  glRotatef(Rotation[FCubeMapRotIdx, 0], 0, 0, 1);
  glRotatef(Rotation[FCubeMapRotIdx, 1], 0, 1, 0);
  glTranslatef(FCubeMapTranslation[0], FCubeMapTranslation[1], FCubeMapTranslation[2]);
end;
{ @endscaffold TOSWNonVisualViewer_SetupCubeMapCamera }

procedure TOSWNonVisualViewer.RenderCubeMapTextures(Texture: TOSWTexture; ZNear, ZFar: Single);
var
  OldEvent: TNotifyEvent;
  ForceCreateTexture: Boolean;
begin
  if ZFar <= 0 then ZFar := FBuffer.Camera.DepthOfView;
  if ZNear <= 0 then ZNear := ZFar * 0.001;
  ForceCreateTexture := not Texture.IsHandleAllocated;
  OldEvent := FBuffer.Camera.FDeferredApply;
  FBuffer.Camera.FDeferredApply := SetupCubeMapCamera;
  FCubeMapZNear := ZNear;
  FCubeMapZFar := ZFar;
  VectorScale(FBuffer.Camera.AbsolutePositionAsAddress^, -1, FCubeMapTranslation);
  try
    FCubeMapRotIdx := 0;
    while FCubeMapRotIdx < 6 do
    begin
      Render(nil);
      FBuffer.CopyToTexture(Texture, 0, 0, Width, Height, 0, 0,
        $8515 + FCubeMapRotIdx, ForceCreateTexture);
      Inc(FCubeMapRotIdx);
    end;
  finally
    FBuffer.Camera.FDeferredApply := OldEvent;
  end;
end;

{ @routine $4D2AE8 TOSWNonVisualViewer_SetBeforeRender }
procedure TOSWNonVisualViewer.SetBeforeRender(const Value: TNotifyEvent);
begin
  FBuffer.FOnBeforeRender := Value;
end;
{ @end $4D2AE8 }

{ @routine $4D2B04 TOSWNonVisualViewer_GetBeforeRender }
function TOSWNonVisualViewer.GetBeforeRender: TNotifyEvent;
begin
  Result := FBuffer.FOnBeforeRender;
end;
{ @end $4D2B04 }

{ @routine $4D2B1C TOSWNonVisualViewer_SetPostRender }
procedure TOSWNonVisualViewer.SetPostRender(const Value: TNotifyEvent);
begin
  FBuffer.FOnPostRender := Value;
end;
{ @end $4D2B1C }

{ @routine $4D2B38 TOSWNonVisualViewer_GetPostRender }
function TOSWNonVisualViewer.GetPostRender: TNotifyEvent;
begin
  Result := FBuffer.FOnPostRender;
end;
{ @end $4D2B38 }

{ @routine $4D2B50 TOSWNonVisualViewer_SetAfterRender }
procedure TOSWNonVisualViewer.SetAfterRender(const Value: TNotifyEvent);
begin
  FBuffer.FOnAfterRender := Value;
end;
{ @end $4D2B50 }

{ @routine $4D2B6C TOSWNonVisualViewer_GetAfterRender }
function TOSWNonVisualViewer.GetAfterRender: TNotifyEvent;
begin
  Result := FBuffer.FOnAfterRender;
end;
{ @end $4D2B6C }

{ @routine $4D2B84 TOSWNonVisualViewer_SetCamera }
procedure TOSWNonVisualViewer.SetCamera(Value: TOSWCamera);
begin
  FBuffer.SetCamera(Value);
end;
{ @end $4D2B84 }

{ @routine $4D2B90 TOSWNonVisualViewer_GetCamera }
function TOSWNonVisualViewer.GetCamera: TOSWCamera;
begin
  Result := FBuffer.Camera;
end;
{ @end $4D2B90 }

{ @routine $4D2B9C TOSWNonVisualViewer_SetBuffer }
procedure TOSWNonVisualViewer.SetBuffer(Value: TOSWSceneBuffer);
begin
  FBuffer.Assign(Value);
end;
{ @end $4D2B9C }

{ @routine $4D2BA8 TOSWNonVisualViewer_DoOnPrepareOSWContext }
procedure TOSWNonVisualViewer.DoOnPrepareOSWContext(Sender: TObject);
begin
  PrepareOSWContext;
end;
{ @end $4D2BA8 }

{ @routine $4D2BB0 TOSWNonVisualViewer_PrepareOSWContext }
procedure TOSWNonVisualViewer.PrepareOSWContext;
begin
end;
{ @end $4D2BB0 }

{ @routine $4D2BB4 TOSWNonVisualViewer_DoBufferChange }
procedure TOSWNonVisualViewer.DoBufferChange(Sender: TObject);
begin
end;
{ @end $4D2BB4 }

{ @routine $4D2BB8 TOSWNonVisualViewer_DoBufferStructuralChange }
procedure TOSWNonVisualViewer.DoBufferStructuralChange(Sender: TObject);
begin
  FBuffer.DestroyRC;
end;
{ @end $4D2BB8 }

{ @routine $4D2BC4 TOSWNonVisualViewer_SetWidth }
procedure TOSWNonVisualViewer.SetWidth(Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    if FWidth < 1 then FWidth := 1;
    DoBufferStructuralChange(Self);
  end;
end;
{ @end $4D2BC4 }

{ @routine $4D2BE8 TOSWNonVisualViewer_SetHeight }
procedure TOSWNonVisualViewer.SetHeight(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    if FHeight < 1 then FHeight := 1;
    DoBufferStructuralChange(Self);
  end;
end;
{ @end $4D2BE8 }

{ @routine $4D2C0C TOSWMemoryViewer_Create }
constructor TOSWMemoryViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetWidth(256);
  SetHeight(256);
  FBufferCount := 1;
end;
{ @end $4D2C0C }

{ @routine $4D2C60 TOSWMemoryViewer_InstantiateRenderingContext }
procedure TOSWMemoryViewer.InstantiateRenderingContext;
begin
  if FBuffer.RenderingContext = nil then
  begin
    FBuffer.SetViewport(0, 0, FWidth, FHeight);
    FBuffer.CreateRC(0, True, FBufferCount);
  end;
end;
{ @end $4D2C60 }

{ @routine $4D2C90 TOSWMemoryViewer_Render }
procedure TOSWMemoryViewer.Render(BaseObject: TOSWBaseSceneObject);
begin
  InstantiateRenderingContext;
  if Assigned(FBuffer.RenderingContext) and FBuffer.RenderingContext.IsValid then FBuffer.Render(BaseObject);
end;
{ @end $4D2C90 }

{ @routine $4D2CBC TOSWMemoryViewer_RenderToFBO }
procedure TOSWMemoryViewer.RenderToFBO(Texture: TOSWTexture; Framebuffer: TOSWFBOHandle; BaseObject: TOSWBaseSceneObject);
begin
  InstantiateRenderingContext;
  if Assigned(FBuffer.RenderingContext) and FBuffer.RenderingContext.IsValid then FBuffer.RenderToFBO(Texture, Framebuffer, BaseObject);
end;
{ @end $4D2CBC }

{ @routine $4D2CF8 TOSWMemoryViewer_SetBufferCount }
procedure TOSWMemoryViewer.SetBufferCount(Value: Integer);
begin
  if Value <> FBufferCount then
  begin
    FBufferCount := Value;
    if FBufferCount < 1 then FBufferCount := 1;
    if FBufferCount > 4 then FBufferCount := 4;
    FBuffer.DestroyRC;
  end;
end;
{ @end $4D2CF8 }

constructor TOSWColorProxyObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFrontColor := TOSWFaceProperties.Create(Self);
end;

destructor TOSWColorProxyObject.Destroy;
begin
  FFrontColor.Free;
  inherited Destroy;
end;

procedure TOSWColorProxyObject.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  HasMaster, RenderMasterEffects, SavedProxySubObject: Boolean;
begin
  if FRendering then Exit;
  FRendering := True;
  HasMaster := Assigned(FMasterObject);
  RenderMasterEffects := HasMaster and (pooEffects in FProxyOptions) and (FMasterObject.Effects.FCount > 0);
  if HasMaster then
  begin
    if pooObjects in FProxyOptions then
    begin
      SavedProxySubObject := RCI.ProxySubObject;
      RCI.ProxySubObject := True;
      if pooTransformation in FProxyOptions then
        glMultMatrixf(FMasterObject.FMatrix);
      TOSWCustomSceneObject(FMasterObject).Material.FrontProperties.Assign(FFrontColor);
      FMasterObject.DoRender(RCI, RenderSelf, RenderChildren);
      RCI.ProxySubObject := SavedProxySubObject;
    end;
  end;
  if RenderChildren and (GetCount > 0) then
    Self.RenderChildren(0, GetCount - 1, RCI);
  if RenderMasterEffects then
    FMasterObject.Effects.RenderPostEffects(Scene.CurrentBuffer, RCI);
  FRendering := False;
  ClearStructureChanged;
end;

initialization
  OSWCrossPlatform.QueryPerformanceFrequency(PerformanceCounterFrequency);
end.

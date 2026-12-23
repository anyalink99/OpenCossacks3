unit OSWScene;

{$I oc3.inc}

{ OSWScene: the scene graph of the game's OSW fork of GLScene (scene objects, behaviours and object effects,
  camera, light source, proxy, render point, scene, fog environment, scene buffer, non-visual and memory viewers).
  Ported from the recovered routine bodies of the unit (bundle OSWScene: 420 routines, 0x4C94A8..0x4D2D94) and, for
  the routines without a recovered body, from the disassembly of the game executable.
  Names: routines with a real name in the game metadata keep it; the others are Sub_<VA> (the real role is given in
  the comment next to the declaration). Virtual methods are declared in the order of their native VMT slots; an
  override keeps the name of the slot's introducing method. Class layouts follow port/decl/OSWScene.pas. }

interface

uses
  D7Types, Windows, Classes, SysUtils, Graphics, Math,
  OSWOpenGL, OSWVectorTypes, OSWGeometry, OSWMisc, OSWCollection, OSWPersistentClasses,
  OSWContext, OSWState, OSWTexture, OSWVectorLists, OSWSilhouette, OSWGraphics, OSWXOpenGL, OSWSerializer,
  OSWCrossPlatform;

type

  { The bounding-box block 0x4C4D90..0x4C5390 of the game image (between OSWCollection and the empty unit that
    follows it; GLScene's GeometryBB routines). The scene code is its main user, so it lives here. }
  THmgBoundingBox = array[0..7] of TVector;
  TAABB = record
    Min: TAffineVector;                          { 00 }
    Max: TAffineVector;                          { 0C }
  end;

  TOSWBaseSceneObject = class;
  TOSWScene = class;
  TOSWSceneBuffer = class;
  TOSWCamera = class;
  TOSWBehaviours = class;
  TOSWObjectEffects = class;

  { The fork's six object styles (the names are the typed constant array 0x8F4DD4). }
  TOSWObjectStyle = (osDirectDraw, osDoesTemperWithColorsOrFaceWinding, osIgnoreDepthBuffer,
    osNoVisibilityCulling, osParentMatrix, osIdentityChild);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWProgressEvent = procedure(Sender: TObject; const DeltaTime, NewTime: Double) of object;
  TNormalDirection = (ndInside, ndOutside);
  TLightStyle = (lsSpot, lsOmni, lsParallel);

  TOSWSceneObjectClass = class of TOSWBaseSceneObject;
  TOSWBehaviourClass = class of TOSWBaseBehaviour;
  TOSWObjectEffectClass = class of TOSWObjectEffect;
  TDirectRenderEvent = procedure(Sender: TObject; var rci: TRenderContextInfo) of object;

  { ------------------------------------------------------------------ behaviours and effects }

  TOSWBaseBehaviour = class(TOSWCollectionItem)
  protected
    procedure SetName(const Value: AnsiString); override;                        { slot 3 }
  public
    constructor Create(AOwner: TOSWCollection); override;                        { slot 7 }
    destructor Destroy; override;
    procedure WriteToFiler(Writer: TWriter); override;                           { slot 4 }
    procedure ReadFromFiler(Reader: TReader); override;                          { slot 5 }
    function Sub_004CC5C8: TOSWBaseSceneObject;                                  { OwnerBaseSceneObject }
    property OwnerBaseSceneObject: TOSWBaseSceneObject read Sub_004CC5C8;        { f5: name used by XBehaviours }
    function Sub_004CC5D8: Boolean;                                              { OwnerBaseSceneVisible }
    procedure Sub_004CC5F8(const ProgressTime: TProgressTimes); virtual;         { 13 DoProgress }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); virtual;    { 14 SetBoolProperty }
    procedure Sub_004CC790(const AName: AnsiString; Value: Integer); virtual;    { 15 SetIntProperty }
    procedure Sub_004CC788(const AName: AnsiString; Value: Single); virtual;     { 16 SetFloatProperty }
    procedure Sub_004CC794(const AName: AnsiString; const Value: AnsiString); virtual; { 17 SetStringProperty }
    procedure Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single); virtual; { 18 SetVectorProperty }
    procedure Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single); virtual;   { 19 SetAffineVectorProperty }
    function Sub_004CC728(const AName: AnsiString): Boolean; virtual;            { 20 GetBoolProperty }
    function Sub_004CC738(const AName: AnsiString): Integer; virtual;            { 21 GetIntProperty }
    function Sub_004CC72C(const AName: AnsiString): Single; virtual;             { 22 GetFloatProperty }
    function Sub_004CC73C(const AName: AnsiString): AnsiString; virtual;         { 23 GetStringProperty }
    procedure Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single); virtual; { 24 GetVectorProperty }
    procedure Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single); virtual; { 25 GetAffineVectorProperty }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; virtual;             { 26 LoadFromStruct }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; virtual;             { 27 SaveToStruct }
    procedure Sub_004CC720; virtual;                                             { 28 Reset }
    procedure Sub_004CC724; virtual;                                             { 29 BeforeDestroy }
  end;

  TOSWBehaviour = class(TOSWBaseBehaviour);

  TOSWBehaviours = class(TOSWCollection)
  public
    constructor Create(AOwner: TPersistent); override;                           { slot 4 }
    function GetNamePath: AnsiString; override;
    class function ItemsClass: TOSWCollectionItemClass; override;                { slot 5 }
    function CanAdd(AClass: TOSWCollectionItemClass): Boolean; override;         { slot 6 }
    function Sub_004CC8BC(Index: Integer): TOSWBehaviour;                        { GetBehaviour }
    procedure Sub_004CC900(const ProgressTimes: TProgressTimes);                 { DoProgress }
    property Behaviour[Index: Integer]: TOSWBehaviour read Sub_004CC8BC; default;
  end;

  TOSWObjectEffect = class(TOSWBaseBehaviour)
  private
    FDeferred: Boolean;                                                          { 0C }
  public
    constructor Create(AOwner: TOSWCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;                             { slot 2 }
    procedure WriteToFiler(Writer: TWriter); override;
    procedure ReadFromFiler(Reader: TReader); override;
    procedure Sub_004CC92C(const Val: Boolean);                                  { SetDeferred }
    procedure Sub_004CC784(const AName: AnsiString; Value: Boolean); override;   { 14 }
    function Sub_004CC728(const AName: AnsiString): Boolean; override;           { 20 }
    function Sub_004CC5FC(Node: TOSWParserStruct): Boolean; override;            { 26 }
    function Sub_004CC670(Node: TOSWParserStruct): Boolean; override;            { 27 }
    function Sub_004CCB3C: Boolean; virtual;                                     { 30 IsPreEffect }
    function Sub_004CCB40: Boolean; virtual;                                     { 31 IsPostEffect }
    function Sub_004CCB44: Boolean; virtual;                                     { 32 IsAfterEffect }
    function Sub_004CCB48: Boolean; virtual;                                     { 33 IsDrawArrays }
    procedure Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); virtual; { 34 Render }
    procedure Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); virtual; { 35 PreRender }
    procedure Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); virtual; { 36 PostRender }
    procedure Sub_004CCB58(var rci: TRenderContextInfo); virtual;                { 37 PreRenderDrawArrays }
    procedure Sub_004CCB5C(var rci: TRenderContextInfo); virtual;                { 38 PostRenderDrawArrays }
    procedure Sub_004CCB60(var rci: TRenderContextInfo); virtual;                { 39 DoApplyDrawArrays }
    procedure Sub_004CCB64(var rci: TRenderContextInfo); virtual;                { 40 DoUnApplyDrawArrays }
    function Sub_004CCB68: Single;                                               { GetOwnerAlphaBlend }
    procedure Sub_004CCB84(Value: Single);                                       { SetOwnerAlphaBlend }
    property Deferred: Boolean read FDeferred write Sub_004CC92C;
  end;

  TOSWObjectPostEffect = class(TOSWObjectEffect)
  public
    function Sub_004CCB40: Boolean; override;
  end;

  TOSWObjectPrePostEffect = class(TOSWObjectEffect)
  public
    function Sub_004CCB3C: Boolean; override;
    function Sub_004CCB40: Boolean; override;
  end;

  TOSWObjectEffects = class(TOSWCollection)
  private
    FDeferredCount: Integer;                                                     { 10 }
    FAlpha: Single;                                                              { 14 }
  protected
    procedure ItemDeleting(Item: TOSWCollectionItem); override;                  { slot 3 BeforeDestroyItem }
  public
    constructor Create(AOwner: TPersistent); override;
    function GetNamePath: AnsiString; override;
    class function ItemsClass: TOSWCollectionItemClass; override;
    function CanAdd(AClass: TOSWCollectionItemClass): Boolean; override;
    function Sub_004CCCA0(Index: Integer): TOSWObjectEffect;                     { GetEffect }
    procedure Sub_004CCD00(const ProgressTime: TProgressTimes);                  { DoProgress }
    procedure Sub_004CCD2C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); { RenderPreEffectsImmediate }
    procedure Sub_004CCD80(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); { RenderPostEffectsImmediate }
    function Sub_004CCE00(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo): Boolean; { RequestPreEffects }
    function Sub_004CCE50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo): Boolean; { RenderPreEffects }
    procedure Sub_004CCEF0(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo); { RenderPostEffects }
    procedure Sub_004CCF70(var rci: TRenderContextInfo);                         { RenderPreEffectsDrawArrays }
    procedure Sub_004CCFBC(var rci: TRenderContextInfo);                         { RenderPostEffectsDrawArrays }
    property ObjectEffect[Index: Integer]: TOSWObjectEffect read Sub_004CCCA0; default;
    property DeferredCount: Integer read FDeferredCount;
    property Alpha: Single read FAlpha write FAlpha;
  end;

  { ------------------------------------------------------------------ scene objects }

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public   { PORT: fields read by other units }
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;                                { 30, 34 }
    FLocalMatrix: PMatrix;                                                       { 38 }
    FObjectStyle: TOSWObjectStyles;                                              { 3C }
    FListHandle: TOSWListHandle;                                                 { 40 }
    FPosition: TOSWCoordinates;                                                  { 44 }
    FDirection, FUp: TOSWCoordinates;                                            { 48, 4C }
    FScaling: TOSWCoordinates;                                                   { 50 }
    FChanges: TObjectChanges;                                                    { 54 }
    FParent: TOSWBaseSceneObject;                                                { 58 }
    FScene: TOSWScene;                                                           { 5C }
    FChildren: TPersistentObjectList;                                            { 60 }
    FVisible: Boolean;                                                           { 64 }
    FUpdateCount: Integer;                                                       { 68 }
    FShowAxes: Boolean;                                                          { 6C }
    FRotation: TOSWCoordinates;                                                  { 70 }
    FIsCalculating: Boolean;                                                     { 74 }
    FObjectsSorting: TOSWObjectsSorting;                                         { 75 }
    FVisibilityCulling: TOSWVisibilityCulling;                                   { 76 }
    FOnProgress: TOSWProgressEvent;                                              { 78 }
    FOnAddedToParent: TNotifyEvent;                                              { 80 }
    FOnPicked: TNotifyEvent;                                                     { 88 }
    FGLBehaviours: TOSWBehaviours;                                               { 90 }
    FGLObjectEffects: TOSWObjectEffects;                                         { 94 }
    FTagObject: TObject;                                                         { 98 }
    FTagFloat: Single;                                                           { 9C }
    procedure SetPosition(APosition: TOSWCoordinates);
    procedure SetDirection(AVector: TOSWCoordinates);
    procedure SetUp(AVector: TOSWCoordinates);
    procedure SetPitchAngle(AValue: Single);
    procedure SetRollAngle(AValue: Single);
    procedure SetTurnAngle(AValue: Single);
    function GetPitchAngle: Single;
    function GetTurnAngle: Single;
    function GetRollAngle: Single;
    procedure SetShowAxes(AValue: Boolean);
    procedure SetScale(AValue: TOSWCoordinates);
    procedure SetObjectsSorting(const Val: TOSWObjectsSorting);
    procedure SetVisibilityCulling(const Val: TOSWVisibilityCulling);
    procedure SetBehaviours(const Val: TOSWBehaviours);
    procedure SetEffects(const Val: TOSWObjectEffects);
  protected
    procedure Loaded; override;
    procedure DefineProperties(Filer: TFiler); override;
    procedure SetName(const NewName: TComponentName); override;
    procedure GetChildren(AProc: TGetChildProc; Root: TComponent); override;
    procedure SetParentComponent(Value: TComponent); override;
  public
    constructor Create(AOwner: TComponent); override;                            { slot 11 }
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function GetParentComponent: TComponent; override;
    function HasParent: Boolean; override;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;        { 12 DoProgress 0x4CBB04 }
    procedure Sub_00890854(Sender: TObject); override;                           { 13 NotifyChange 0x4CC248 }

    procedure SetVisible(AValue: Boolean); virtual;                              { 14 0x4CC3A4 }
    function Sub_004CC3B0: Boolean; virtual;                                     { 15 GetVisible }
    procedure Sub_004C99A8; virtual;                                             { 16 DestroyHandle }
    function Sub_004CAB0C: AnsiString; virtual;                                  { 17 ToString }
    function Sub_004C99EC: Boolean; virtual;                                     { 18 Blended }
    function Sub_004C9928(var rci: TRenderContextInfo): Cardinal; virtual;       { 19 GetHandle }
    function Sub_004CA590: TVector; virtual;                                     { 20 BarycenterAbsolutePosition }
    function Sub_004CA690: TVector; virtual;                                     { 21 AxisAlignedDimensionsUnscaled }
    function Sub_004CA6AC: TAABB; virtual;                                       { 22 AxisAlignedBoundingBox }
    function Sub_004CA740: TAABB; virtual;                                       { 23 AxisAlignedBoundingBoxUnscaled }
    function Sub_004CA884(const Point: TVector): Boolean; virtual;               { 24 PointInObject }
    function Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean; virtual;                         { 25 RayCastIntersect }
    function Sub_004CA980(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; virtual; { 26 GenerateSilhouette }
    function Sub_004C9EE4(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; virtual; { 27 AddNewChild }
    function Sub_004C9F04(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; virtual; { 28 AddNewChildFirst }
    procedure Sub_004C9E8C(AChild: TOSWBaseSceneObject); virtual;                { 29 AddChild }
    procedure Sub_004C9A64; virtual;                                             { 30 DeleteChildren }
    procedure Sub_004CBBA0(AIndex: Integer; AChild: TOSWBaseSceneObject); virtual; { 31 Insert }
    procedure Sub_004CBC20(AChild: TOSWBaseSceneObject; KeepChildren: Boolean); virtual; { 32 Remove }
    procedure Sub_004CB90C(NewParent: TOSWBaseSceneObject); virtual;             { 33 MoveTo }
    procedure Sub_004C99F0; virtual;                                             { 34 BeginUpdate }
    procedure Sub_004C99F4; virtual;                                             { 35 EndUpdate }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); virtual;                { 36 BuildList }
    procedure Sub_004CBD30(var rci: TRenderContextInfo); virtual;                { 37 RenderDeferred }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); virtual; { 38 DoRender }
    procedure Sub_004CBFB4(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo); virtual; { 39 RenderChildren }
    procedure Sub_004CB85C; virtual;                                             { 40 StructureChanged }
    procedure Sub_004CB948(Sender: TOSWCoordinates); virtual;                    { 41 CoordinateChanged }
    procedure Sub_004CB8DC; virtual;                                             { 42 TransformationChanged }
    function Sub_004CC514: Boolean; virtual;                                     { 43 IsSceneRootObject }

    procedure Sub_004C96D4;                                                      { DestroyAbsoluteMatrix }
    function Sub_004C998C: Boolean;                                              { ListHandleAllocated }
    procedure Sub_004C99B8;                                                      { DestroyHandles }
    procedure Sub_004C9A10;                                                      { DeleteChildCameras }
    procedure Sub_004C9B7C(Stream: TStream);                                     { WriteBehaviours }
    procedure Sub_004C9BD8(Stream: TStream);                                     { ReadBehaviours }
    procedure Sub_004C9C34(Stream: TStream);                                     { WriteEffects }
    procedure Sub_004C9C90(Stream: TStream);                                     { ReadEffects }
    procedure Sub_004C9CEC(var rci: TRenderContextInfo; Pattern: Word);          { DrawAxes }
    function Sub_004C9D70(Index: Integer): TOSWBaseSceneObject;                  { Get }
    function Sub_004C9D90: Integer;                                              { GetCount }
    procedure Sub_004C9DA0;                                                      { RecAbsoluteMatrixChanged }
    function Sub_004C9DE8: Boolean;                                              { GetUseIdentityMatrix }
    procedure Sub_004C9DF0(Value: Boolean);                                      { SetUseIdentityMatrix }
    function Sub_004C9E30: Boolean;                                              { GetUseNoChildrenRecTransformationChanged }
    procedure Sub_004C9E38(Value: Boolean);                                      { SetUseNoChildrenRecTransformationChanged }
    function Sub_004C9E6C: TPersistentObjectList;                                { GetOrCreateChildren }
    procedure Sub_004C9F24;                                                      { RebuildMatrix }
    function Sub_004C9FA0(IgnoreScale, IgnoreRotation, IgnoreTranslation: Boolean): TMatrix; { BuildMatrix }
    function Sub_004CA08C(IgnoreScale, IgnoreRotation, IgnoreTranslation: Boolean): TMatrix; { BuildAbsoluteMatrix }
    procedure Sub_004CA110(const AMatrix: TMatrix);                              { ForceLocalMatrix }
    function Sub_004CA134: TMatrix;                                              { AbsoluteMatrix }
    function Sub_004CA154: PMatrix;                                              { AbsoluteMatrixAsAddress }
    procedure Sub_004CA1E0(var Dest: TMatrix);                                   { UnscaleAbsoluteMatrix }
    function Sub_004CA218: TVector;                                              { GetAbsoluteScale }
    function Sub_004CA25C: TMatrix;                                              { InvAbsoluteMatrix }
    function Sub_004CA27C: PMatrix;                                              { InvAbsoluteMatrixAsAddress }
    function Sub_004CA360: TVector;                                              { GetAbsoluteDirection }
    procedure Sub_004CA37C(const V: TVector);                                    { SetAbsoluteDirection }
    function Sub_004CA3B8: TVector;                                              { GetAbsoluteUp }
    procedure Sub_004CA3D4(const V: TVector);                                    { SetAbsoluteUp }
    function Sub_004CA410: TVector;                                              { AbsoluteRight }
    function Sub_004CA428: TVector;                                              { GetAbsolutePosition }
    procedure Sub_004CA444(const V: TVector);                                    { SetAbsolutePosition }
    function Sub_004CA480: PVector;                                              { AbsolutePositionAsAddress }
    function Sub_004CA490: TVector;                                              { AbsoluteYVector }
    function Sub_004CA4B4: TVector;                                              { AbsoluteZVector }
    function Sub_004CA4D8(const V: TVector): TVector;                            { AbsoluteToLocal }
    function Sub_004CA4F8(const V: TAffineVector): TAffineVector;                { AbsoluteToLocal (affine) }
    function Sub_004CA518(const V: TVector): TVector;                            { LocalToAbsolute }
    function Sub_004CA538(const V: TAffineVector): TAffineVector;                { LocalToAbsolute (affine) }
    function Sub_004CA558: TVector;                                              { Right }
    function Sub_004CA574: TVector;                                              { LeftVector }
    function Sub_004CA5AC(AnObject: TOSWBaseSceneObject): Single;                { SqrDistanceTo (object) }
    function Sub_004CA5E0(const Pt: TVector): Single;                            { SqrDistanceTo (point) }
    function Sub_004CA604(AnObject: TOSWBaseSceneObject): Single;                { DistanceTo }
    function Sub_004CA638(const Pt: TVector): Single;                            { BarycenterSqrDistanceTo }
    function Sub_004CA664: TVector;                                              { AxisAlignedDimensions }
    function Sub_004CA7B8: THmgBoundingBox;                                      { BoundingBoxUnscaled }
    function Sub_004CA7DC: Single;                                               { BoundingSphereRadius }
    function Sub_004CA804: Single;                                               { BoundingSphereRadiusChilds }
    function Sub_004CA85C: Single;                                               { BoundingSphereRadiusUnscaled }
    function Sub_004CAC98: Boolean;                                              { IsUpdating }
    procedure Sub_004CACAC(ADistance: Single);                                   { Lift }
    procedure Sub_004CACD4(ADistance: Single);                                   { Move }
    procedure Sub_004CACFC(ADistance: Single);                                   { Slide }
    procedure Sub_004CAD30;                                                      { ResetRotations }
    procedure Sub_004CADB4(const DegX, DegY, DegZ: Single);                      { ResetAndPitchTurnRoll }
    procedure Sub_004CAF54(const RX, RY, RZ: Single);                            { RotateAbsolute }
    procedure Sub_004CB0C8(Angle: Single);                                       { Pitch }
    procedure Sub_004CB27C(Angle: Single);                                       { Roll }
    procedure Sub_004CB434(Angle: Single);                                       { Turn }
    procedure Sub_004CB614(const AbsolutePosition, UpVector: TVector);           { PointTo }
    procedure Sub_004CB720(const Val: TOSWBaseSceneObject);                      { SetParent }
    function Sub_004CB730: Integer;                                              { GetIndex }
    procedure Sub_004CB748(AValue: Integer);                                     { SetIndex }
    procedure Sub_004CB884;                                                      { ClearStructureChanged }
    procedure Sub_004CB890;                                                      { RecTransformationChanged }
    procedure Sub_004CBB74(const ProgressTime: TProgressTimes);                  { DoProgressBehavioursEffects }
    function Sub_004CBC90(const AName: AnsiString; OwnChildrenOnly: Boolean): TOSWBaseSceneObject; { FindChild }
    procedure Sub_004CBD38(var rci: TRenderContextInfo);                         { Render }
    function Sub_004CC268: TMatrix;                                              { GetMatrix }
    function Sub_004CC288: PMatrix;                                              { MatrixAsAddress }
    procedure Sub_004CC298(const AValue: TMatrix);                               { SetMatrix }
    function GetBehaviours: TOSWBehaviours;
    function Sub_004CC40C: Boolean;                                              { GetBehavioursStored }
    function GetEffects: TOSWObjectEffects;
    function Sub_004CC458: Boolean;                                              { GetEffectsStored }
    procedure Sub_004CC470(const Value: TOSWScene);                              { SetScene }
    procedure Sub_004CC4B8(TX, TY, TZ: Single);                                  { Translate }
    procedure Sub_004CC4E4(AStyle: TOSWObjectStyle);                             { IncludeObjectStyle }
    procedure Sub_004CC4FC(AStyle: TOSWObjectStyle);                             { ExcludeObjectStyle }

    property ObjectStyle: TOSWObjectStyles read FObjectStyle write FObjectStyle;
    property Matrix: TMatrix read Sub_004CC268 write Sub_004CC298;
    property LocalMatrix: PMatrix read FLocalMatrix;
    property DirectAbsoluteMatrix: PMatrix read FAbsoluteMatrix;
    property AbsoluteDirection: TVector read Sub_004CA360 write Sub_004CA37C;
    property AbsoluteUp: TVector read Sub_004CA3B8 write Sub_004CA3D4;
    property AbsolutePosition: TVector read Sub_004CA428 write Sub_004CA444;
    property Children[Index: Integer]: TOSWBaseSceneObject read Sub_004C9D70; default;
    property Count: Integer read Sub_004C9D90;
    property Index: Integer read Sub_004CB730 write Sub_004CB748;
    property Rotation: TOSWCoordinates read FRotation;
    property Changes: TObjectChanges read FChanges;
    property Parent: TOSWBaseSceneObject read FParent write Sub_004CB720;
    property Scene: TOSWScene read FScene;
    property OnAddedToParent: TNotifyEvent read FOnAddedToParent write FOnAddedToParent;
    property OnPicked: TNotifyEvent read FOnPicked write FOnPicked;
    property TagObject: TObject read FTagObject write FTagObject;
    property TagFloat: Single read FTagFloat write FTagFloat;
    property UseIdentityMatrix: Boolean read Sub_004C9DE8 write Sub_004C9DF0;
    property UseNoChildrenRecTransformationChanged: Boolean read Sub_004C9E30 write Sub_004C9E38;
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write SetObjectsSorting default osInherited;
    property VisibilityCulling: TOSWVisibilityCulling read FVisibilityCulling write SetVisibilityCulling default vcInherited;
    property Direction: TOSWCoordinates read FDirection write SetDirection;
    property PitchAngle: Single read GetPitchAngle write SetPitchAngle;
    property Position: TOSWCoordinates read FPosition write SetPosition;
    property RollAngle: Single read GetRollAngle write SetRollAngle;
    property Scale: TOSWCoordinates read FScaling write SetScale;
    property ShowAxes: Boolean read FShowAxes write SetShowAxes default False;
    property TurnAngle: Single read GetTurnAngle write SetTurnAngle;
    property Up: TOSWCoordinates read FUp write SetUp;
    property Visible: Boolean read FVisible write SetVisible default True;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property Behaviours: TOSWBehaviours read GetBehaviours write SetBehaviours stored False;
    property Effects: TOSWObjectEffects read GetEffects write SetEffects stored False;
  end;

  TOSWSceneRootObject = class(TOSWBaseSceneObject)
  public
    constructor Create(AOwner: TComponent); override;
    function Sub_004CC514: Boolean; override;
  end;

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWMaterial;                                                     { A0 }
    FHint: AnsiString;                                                           { A4 }
    procedure SetMaterial(AValue: TOSWMaterial);
  protected
    procedure Loaded; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_004C99EC: Boolean; override;
    procedure Sub_004C99A8; override;
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
    property Material: TOSWMaterial read FMaterial write SetMaterial;
    property Hint: AnsiString read FHint write FHint;
  end;

  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  public
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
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

  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  published
    property Material;
  end;

  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation);

  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  private
    FCamInvarianceMode: TOSWCameraInvarianceMode;                                { A8 }
    procedure SetCamInvarianceMode(const Val: TOSWCameraInvarianceMode);
  public
    constructor Create(AOwner: TComponent); override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
    property CamInvarianceMode: TOSWCameraInvarianceMode read FCamInvarianceMode write SetCamInvarianceMode;
  end;

  { Direct OpenGL object (layout from the game code; not in port/decl): FUseBuildList $A8, FOnRender $B0,
    FBlend $B8. }
  TOSWDirectOpenGL = class(TOSWImmaterialSceneObject)
  private
    FUseBuildList: Boolean;
    FOnRender: TDirectRenderEvent;
    FBlend: Boolean;
    procedure SetUseBuildList(const Val: Boolean);
    procedure SetBlend(const Val: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;
    function Sub_004C99EC: Boolean; override;
  published
    property UseBuildList: Boolean read FUseBuildList write SetUseBuildList;
    property OnRender: TDirectRenderEvent read FOnRender write FOnRender;
    property Blend: Boolean read FBlend write SetBlend;
  end;

  { Render point (layout from the game code; not in port/decl): the callback arrays at $A8 / $AC. }
  TOSWRenderPoint = class(TOSWImmaterialSceneObject)
  private
    FCallBacks: array of TDirectRenderEvent;
    FFreeCallBacks: array of TNotifyEvent;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;
    procedure Sub_004CEF34(RenderEvent: TDirectRenderEvent; RenderPointFreed: TNotifyEvent); { RegisterCallBack }
    procedure Sub_004CEFB0(RenderEvent: TDirectRenderEvent);                     { UnRegisterCallBack }
    procedure Sub_004CF0AC;                                                      { Clear }
  end;

  TOSWProxyObjectOption = (pooEffects, pooObjects, pooTransformation);
  TOSWProxyObjectOptions = set of TOSWProxyObjectOption;

  TOSWProxyObject = class(TOSWBaseSceneObject)
  private
    FRendering: Boolean;                                                         { A0 }
    FMasterObject: TOSWBaseSceneObject;                                          { A4 }
    FProxyOptions: TOSWProxyObjectOptions;                                       { A8 }
    procedure SetMasterObject(const Val: TOSWBaseSceneObject);
    procedure SetProxyOptions(const Val: TOSWProxyObjectOptions);
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
    function Sub_004CA690: TVector; override;
    function Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean; override;
    function Sub_004CA980(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override;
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

  TFogMode = (fmLinear, fmExp, fmExp2);
  TFogDistance = (fdDefault, fdEyeRadial, fdEyePlane);

  TOSWLightSource = class(TOSWBaseSceneObject)
  private
    FLightID: Cardinal;                                                          { A0 }
    FSpotDirection: TOSWCoordinates;                                             { A4 }
    FSpotExponent: Single;                                                       { A8 }
    FSpotCutOff: Single;                                                         { AC }
    FConstAttenuation: Single;                                                   { B0 }
    FLinearAttenuation: Single;                                                  { B4 }
    FQuadraticAttenuation: Single;                                               { B8 }
    FShining: Boolean;                                                           { BC }
    FAmbient: TOSWColor;                                                         { C0 }
    FDiffuse: TOSWColor;                                                         { C4 }
    FSpecular: TOSWColor;                                                        { C8 }
    FLightStyle: TLightStyle;                                                    { CC }
    procedure SetAmbient(AValue: TOSWColor);
    procedure SetConstAttenuation(AValue: Single);
    procedure SetDiffuse(AValue: TOSWColor);
    procedure SetLinearAttenuation(AValue: Single);
    procedure SetQuadraticAttenuation(AValue: Single);
    procedure SetLightStyle(const Val: TLightStyle);
    procedure SetShining(AValue: Boolean);
    procedure SetSpecular(AValue: TOSWColor);
    procedure SetSpotCutOff(const Val: Single);
    procedure SetSpotDirection(AVector: TOSWCoordinates);
    procedure SetSpotExponent(AValue: Single);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
    function Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean; override;
    procedure Sub_004CB948(Sender: TOSWCoordinates); override;
    function Sub_004CA980(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette; override;
    function Sub_004C9928(var rci: TRenderContextInfo): Cardinal; override;
    function Sub_004CF7EC(Node: TOSWParserStruct): Boolean;                      { LoadFromStruct }
    property LightID: Cardinal read FLightID;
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
  end;

  TOSWFogEnvironment = class(TOSWUpdateAbleObject)
  private
    FSceneBuffer: TOSWSceneBuffer;                                               { 18 }
    FFogColor: TOSWColor;                                                        { 1C }
    FFogStart: Single;                                                           { 20 }
    FFogEnd: Single;                                                             { 24 }
    FFogMode: TFogMode;                                                          { 28 }
    FFogDistance: TFogDistance;                                                  { 29 }
    procedure SetFogColor(Value: TOSWColor);
    procedure SetFogStart(Value: Single);
    procedure SetFogEnd(Value: Single);
    procedure SetFogMode(Value: TFogMode);
    procedure SetFogDistance(const Val: TFogDistance);
  public
    constructor Create(AOwner: TPersistent); override;                           { slot 3 }
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_004D0C4C: Boolean;                                              { IsAtDefaultValues }
    procedure Sub_004D0CB4(Activate: Boolean);                                   { ApplyFog }
  published
    property FogColor: TOSWColor read FFogColor write SetFogColor;
    property FogStart: Single read FFogStart write SetFogStart;
    property FogEnd: Single read FFogEnd write SetFogEnd;
    property FogMode: TFogMode read FFogMode write SetFogMode default fmLinear;
    property FogDistance: TFogDistance read FFogDistance write SetFogDistance default fdDefault;
  end;

  TOSWCameraStyle = (csPerspective, csOrthogonal, csOrtho2D, csCustom, csInfinitePerspective);
  TOnCustomPerspective = procedure(const Viewport: TRectangle; Width, Height: Integer; DPI: Integer;
    var ViewPortRadius: Single) of object;

  TOSWCamera = class(TOSWBaseSceneObject)
  public                                                                         { fields read by OSWImposter }
    FFocalLength: Single;                                                        { A0 }
    FDepthOfView: Single;                                                        { A4 }
    FNearPlane: Single;                                                          { A8 }
    FNearPlaneBias: Single;                                                      { AC }
    FViewPortRadius: Single;                                                     { B0 }
    FTargetObject: TOSWBaseSceneObject;                                          { B4 }
    FLastDirection: TVector;                                                     { B8 }
    FCameraStyle: TOSWCameraStyle;                                               { C8 }
    FSceneScaleX: Single;                                                        { CC }
    FSceneScaleY: Single;                                                        { D0 }
    FOnCustomApply: TNotifyEvent;                                                { D8 }
    FOnCustomPerspective: TOnCustomPerspective;                                  { E0 }
    procedure SetDepthOfView(AValue: Single);
    procedure SetFocalLength(AValue: Single);
    procedure SetSceneScaleX(Value: Single);
    function IsStoredSceneScaleX: Boolean;
    procedure SetSceneScaleY(Value: Single);
    procedure SetNearPlaneBias(Value: Single);
    function IsStoredNearPlaneBias: Boolean;
    procedure SetTargetObject(const Val: TOSWBaseSceneObject);
    procedure SetCameraStyle(const Val: TOSWCameraStyle);
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
    function Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean; override;
    function Sub_004CD2F4: TVector;                                              { AbsoluteVectorToTarget }
    procedure Sub_004CD334(const Viewport: TRectangle; Width, Height: Integer; DPI: Integer; FarPlane: Single); { ApplyProjection }
    procedure Sub_004CD798(const Viewport: TRectangle; Width, Height: Integer; DPI: Integer;
      AFocalLength, AScaleX, AScaleY: Single);                                   { ApplyProjectionFocalLength }
    procedure Sub_004CDBDC;                                                      { Apply }
    procedure Sub_004CDD9C(const Viewport: TRectangle; Width, Height: Integer; DPI: Integer); { ApplyPerspective }
    procedure Sub_004CE23C(const AViewport: TRectangle; DPI: Integer; Objects: TPersistentObjectList;
      var Arci: TRenderContextInfo; UseRci: Boolean; var ModelView: TMatrix; ApplyCamera: Boolean); { DoBaseRender }
    procedure Sub_004CE6A4(PitchDelta, TurnDelta: Single);                       { MoveAroundTarget }
    procedure Sub_004CE7FC(DistanceRatio: Single);                               { AdjustDistanceToTarget }
    function Sub_004CE900(const AViewportDimension: Single): Single;             { GetFieldOfView }
    procedure Sub_004CE96C(const AFieldOfView, AViewportDimension: Single);      { SetFieldOfView }
    function Sub_004CE9B4: Double;                                               { GetZFar }
    function Sub_004CE9D0: Double;                                               { GetZNear }
    property NearPlane: Single read FNearPlane;
    property ViewPortRadius: Single read FViewPortRadius;
    property LastDirection: TVector read FLastDirection;
  published
    property DepthOfView: Single read FDepthOfView write SetDepthOfView;
    property FocalLength: Single read FFocalLength write SetFocalLength;
    property SceneScaleX: Single read FSceneScaleX write SetSceneScaleX stored IsStoredSceneScaleX;
    property SceneScaleY: Single read FSceneScaleY write SetSceneScaleY stored IsStoredSceneScaleX;
    property NearPlaneBias: Single read FNearPlaneBias write SetNearPlaneBias stored IsStoredNearPlaneBias;
    property TargetObject: TOSWBaseSceneObject read FTargetObject write SetTargetObject;
    property CameraStyle: TOSWCameraStyle read FCameraStyle write SetCameraStyle default csPerspective;
    property OnCustomPerspective: TOnCustomPerspective read FOnCustomPerspective write FOnCustomPerspective;
    property OnCustomApply: TNotifyEvent read FOnCustomApply write FOnCustomApply;
    property Position;
    property Direction;
    property Up;
    property OnProgress;
  published
    property DirectDepthOfView: Single read FDepthOfView write FDepthOfView;
    property DirectNearPlaneBias: Single read FNearPlaneBias write FNearPlaneBias;
  end;

  TContextOption = (roDoubleBuffer, roStencilBuffer, roRenderToWindow, roTwoSideLighting, roStereo,
    roDestinationAlpha, roNoColorBuffer, roNoColorBufferClear, roNoSwapBuffers);
  TContextOptions = set of TContextOption;
  TOSWDepthPrecision = (dpDefault, dp16bits, dp24bits, dp32bits);
  TOSWShadeModel = (smDefault, smSmooth, smFlat);
  TOSWColorDepth = (cdDefault, cd8bits, cd16bits, cd24bits, cdFloat64bits, cdFloat128bits);

  TOSWSceneBuffer = class(TOSWUpdateAbleObject)
  public   { PORT: fields read by other units }
    FGLStates: TOSWStateCache;                   { 18 }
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
    FBackgroundColor: D7Types.TColor;            { 114 }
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
    procedure SetFogEnvironment(AValue: TOSWFogEnvironment);
    function IsStoredFogEnvironment: Boolean;
    procedure SetBackgroundColor(AColor: D7Types.TColor);
    procedure SetAmbientColor(AColor: TOSWColor);
    procedure SetContextOptions(Options: TContextOptions);
    procedure SetAccumBufferBits(const Val: Integer);
    procedure SetDepthTest(AValue: Boolean);
    procedure SetFaceCulling(AValue: Boolean);
    procedure SetFogEnable(AValue: Boolean);
    procedure SetLighting(AValue: Boolean);
    procedure SetAntiAliasing(const Val: TOSWAntiAliasing);
    procedure SetDirectAntiAliasing(const Val: TOSWAntiAliasing);
    procedure SetDepthPrecision(const Val: TOSWDepthPrecision);
    procedure SetColorDepth(const Val: TOSWColorDepth);
    procedure SetShadeModel(const Val: TOSWShadeModel);
    procedure SetRenderTexture(const Val: Boolean);
    procedure SetRenderDepthTexture(const Val: Boolean);
    procedure SetRenderTextureMipMap(const Val: Boolean);
    procedure SetRenderTextureFormat(const Val: TOSWRenderTextureFormat);
    procedure SetRenderTextureTarget(const Val: TOSWRenderTextureTarget);
  public
    constructor Create(AOwner: TPersistent); override;
    destructor Destroy; override;
    procedure Sub_008907BC(Sender: TObject); override;                           { slot 4 NotifyChange 0x4D2004 }
    procedure Sub_004D0F68;                                                      { PrepareGLContext }
    procedure Sub_004D0F88(Context: TOSWContext);                                { SetupRCOptions }
    procedure Sub_004D10C8(DeviceHandle: Cardinal; MemoryContext: Boolean; BufferCount: Integer = 1); { CreateRC }
    procedure Sub_004D12D8;                                                      { DestroyRC }
    function Sub_004D1308: Boolean;                                              { RCInstantiated }
    procedure Sub_004D1310(NewWidth, NewHeight: Integer);                        { Resize }
    procedure Sub_004D13D4;                                                      { SetupRenderingContext }
    function Sub_004D14F4: TOSWBitmap32;                                         { CreateSnapShot }
    function Sub_004D15B8: Graphics.TBitmap;                                     { CreateSnapShotBitmap }
    procedure Sub_004D1608(ATexture: TOSWTexture; XSrc, YSrc, AWidth, AHeight: Integer; XDest, YDest: Integer;
      Target: Integer = 0; ForceCreateTexture: Boolean = False);                 { CopyToTexture }
    procedure Sub_004D1840(X, Y, W, H: Integer);                                 { SetViewPort }
    function Sub_004D1860: Integer;                                              { Width }
    function Sub_004D1868: Integer;                                              { Height }
    procedure Sub_004D1870;                                                      { ResetPerformanceMonitor }
    procedure Sub_004D1898(Frames: Integer);                                     { CalcPerformanceMonitor }
    procedure Sub_004D1950(const NewMatrix: TMatrix);                            { PushModelViewMatrix }
    procedure Sub_004D19AC;                                                      { PopModelViewMatrix }
    procedure Sub_004D19F8(const NewMatrix: TMatrix);                            { PushProjectionMatrix }
    procedure Sub_004D1A54;                                                      { PopProjectionMatrix }
    function Sub_004D1AA0(const APoint: TAffineVector): TAffineVector;           { ScreenToWorld (affine) }
    function Sub_004D1B60(const APoint: TVector): TVector;                       { ScreenToWorld }
    function Sub_004D1B94(ScreenX, ScreenY: Integer): TAffineVector;             { ScreenToWorld (x, y) }
    function Sub_004D1BE8(const APoint: TAffineVector): TAffineVector;           { FastWorldToScreen }
    function Sub_004D1DDC(const APoint: TAffineVector): TAffineVector;           { WorldToScreen (affine) }
    function Sub_004D1E9C(const APoint: TVector): TVector;                       { WorldToScreen }
    function Sub_004D1ED8(const APoint: TVector): TVector;                       { ScreenToVector }
    function Sub_004D1F18(const AScreenPoint: TVector; const PlanePoint, PlaneNormal: TVector;
      var IntersectPoint: TVector): Boolean;                                     { ScreenVectorIntersectWithPlane }
    function Sub_004D1F78(const AScreenPoint: TVector; const PlaneY: Single;
      var IntersectPoint: TVector): Boolean;                                     { ScreenVectorIntersectWithPlaneXZ }
    procedure Sub_004D1FBC;                                                      { ClearBuffers }
    procedure Sub_004D200C(const AViewPort: TRectangle; Resolution: Integer; PickingRect: PRect = nil); { PrepareRenderingMatrices }
    procedure Sub_004D2140(const AViewPort: TRectangle; Resolution: Integer; ADrawState: TDrawState;
      BaseObject: TOSWBaseSceneObject);                                          { DoBaseRender }
    procedure Sub_004D224C(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; BaseObject: TOSWBaseSceneObject); { RenderToFBO }
    procedure Sub_004D24D8(BaseObject: TOSWBaseSceneObject);                     { Render }
    procedure Sub_004D2768(ACamera: TOSWCamera);                                 { SetCamera }
    procedure Sub_004D2914;                                                      { DoChange }
    procedure Sub_004D2938;                                                      { DoStructuralChange }
    procedure Sub_004D2958(const AnObject: TOSWBaseSceneObject; Distance: Single; CheckUnique: Boolean); { AddToDeferredList }
    property GLStates: TOSWStateCache read FGLStates;
    property RenderingContext: TOSWContext read FRenderingContext;
    property Rendering: Boolean read FRendering write FRendering;   { written directly by OSWImposter 0x55F5B0 }
    property AfterRenderEffects: TPersistentObjectList read FAfterRenderEffects;
    property ProjectionMatrix: TMatrix read FProjectionMatrix;
    property ModelViewMatrix: TMatrix read FModelViewMatrix;
    property BaseProjectionMatrix: TMatrix read FBaseProjectionMatrix;
    property CameraAbsolutePosition: TVector read FCameraAbsolutePosition;
    property ViewPort: TRectangle read FViewPort;
    property Camera: TOSWCamera read FCamera write Sub_004D2768;
    property FrameCount: Longint read FFrameCount;
    property FramesPerSecond: Single read FFramesPerSecond;
    property LastFrameTime: Single read FLastFrameTime;
    property BackgroundAlpha: Single read FBackgroundAlpha write FBackgroundAlpha;
    property RenderDPI: Integer read FRenderDPI;
    property OnPrepareGLContext: TNotifyEvent read FOnPrepareGLContext write FOnPrepareGLContext;
    property ViewerBeforeRender: TNotifyEvent read FViewerBeforeRender write FViewerBeforeRender;
  published
    property FogEnvironment: TOSWFogEnvironment read FFogEnvironment write SetFogEnvironment stored IsStoredFogEnvironment;
    property BackgroundColor: D7Types.TColor read FBackgroundColor write SetBackgroundColor default TColor($FF00000F);
    property AmbientColor: TOSWColor read FAmbientColor write SetAmbientColor;
    property ContextOptions: TContextOptions read FContextOptions write SetContextOptions default [roDoubleBuffer, roRenderToWindow];
    property AccumBufferBits: Integer read FAccumBufferBits write SetAccumBufferBits default 0;
    property DepthTest: Boolean read FDepthTest write SetDepthTest default True;
    property FaceCulling: Boolean read FFaceCulling write SetFaceCulling default True;
    property FogEnable: Boolean read FFogEnable write SetFogEnable default False;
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
    property BeforeRender: TNotifyEvent read FBeforeRender write FBeforeRender stored False;
    property InitiateRendering: TDirectRenderEvent read FInitiateRendering write FInitiateRendering stored False;
    property WrapUpRendering: TDirectRenderEvent read FWrapUpRendering write FWrapUpRendering stored False;
    property PostRender: TNotifyEvent read FPostRender write FPostRender stored False;
    property AfterRender: TNotifyEvent read FAfterRender write FAfterRender stored False;
  published
    property DrawState: TDrawState read FDrawState write FDrawState default dsRendering;
    property DeferredObjList: TPersistentObjectList read FDeferredObjList write FDeferredObjList;
    property DeferredDistList: TSingleList read FDeferredDistList write FDeferredDistList;
  end;

  TOSWNonVisualViewer = class(TComponent)
  private
    FBuffer: TOSWSceneBuffer;                    { 30 }
    FWidth: Integer;                             { 34 }
    FHeight: Integer;                            { 38 }
    FCubeMapRotIdx: Integer;                     { 3C }
    FCubeMapZNear: Single;                       { 40 }
    FCubeMapZFar: Single;                        { 44 }
    FCubeMapTranslation: TAffineVector;          { 48 }
    FCreateTexture: Boolean;                     { 54 }
    function GetCamera: TOSWCamera;
    procedure SetCamera(const Val: TOSWCamera);
    procedure SetWidth(const Val: Integer);
    procedure SetHeight(const Val: Integer);
    function GetBeforeRender: TNotifyEvent;
    procedure SetBeforeRender(const Val: TNotifyEvent);
    function GetPostRender: TNotifyEvent;
    procedure SetPostRender(const Val: TNotifyEvent);
    function GetAfterRender: TNotifyEvent;
    procedure SetAfterRender(const Val: TNotifyEvent);
    procedure SetBuffer(const Val: TOSWSceneBuffer);
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure Sub_004D2BA8(Sender: TObject);                                     { DoOnPrepareGLContext }
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_004D2BB0; virtual;                                             { 12 PrepareGLContext }
    procedure Sub_004D2BB4(Sender: TObject); virtual;                            { 13 DoBufferChange }
    procedure Sub_004D2BB8(Sender: TObject); virtual;                            { 14 DoBufferStructuralChange }
    procedure Sub_00403490(BaseObject: TOSWBaseSceneObject = nil); virtual; abstract; { 15 Render }
    procedure Sub_004D2AA4(ATexture: TOSWTexture); virtual;                      { 16 CopyToTexture }
    procedure Sub_004D2ABC(ATexture: TOSWTexture; XSrc, YSrc, AWidth, AHeight: Integer; XDest, YDest: Integer); { CopyToTexture }
  published
    property Camera: TOSWCamera read GetCamera write SetCamera;
    property Width: Integer read FWidth write SetWidth default 256;
    property Height: Integer read FHeight write SetHeight default 256;
    property BeforeRender: TNotifyEvent read GetBeforeRender write SetBeforeRender;
    property PostRender: TNotifyEvent read GetPostRender write SetPostRender;
    property AfterRender: TNotifyEvent read GetAfterRender write SetAfterRender;
    property Buffer: TOSWSceneBuffer read FBuffer write SetBuffer;
  end;

  TOSWMemoryViewer = class(TOSWNonVisualViewer)
  private
    FBufferCount: Integer;                       { 58 }
    procedure SetBufferCount(const Val: Integer);
  public
    constructor Create(AOwner: TComponent); override;
    procedure Sub_004D2C60;                                                      { InstantiateRenderingContext }
    procedure Sub_00403490(BaseObject: TOSWBaseSceneObject = nil); override;     { Render 0x4D2C90 }
    procedure Sub_004D2CBC(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; BaseObject: TOSWBaseSceneObject); { RenderToFBO }
  published
    property BufferCount: Integer read FBufferCount write SetBufferCount default 1;
  end;

  TOSWScene = class(TOSWUpdateAbleComponent)
  public   { PORT: fields read by other units }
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
    procedure SetObjectsSorting(const Val: TOSWObjectsSorting);
    procedure SetVisibilityCulling(const Val: TOSWVisibilityCulling);
  protected
    procedure GetChildren(AProc: TGetChildProc; Root: TComponent); override;
    procedure SetChildOrder(AChild: TComponent; Order: Integer); override;
    procedure ReadState(Reader: TReader); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_00890854(Sender: TObject); override;                           { 13 NotifyChange 0x4D0848 }
    function Sub_004D0808(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): TOSWBaseSceneObject; virtual;             { 14 RayCastIntersect }
    procedure Sub_004CFCD4(ALight: TOSWLightSource);                             { AddLight }
    procedure Sub_004CFD0C(ALight: TOSWLightSource);                             { RemoveLight }
    procedure Sub_004CFD2C(AnObj: TOSWBaseSceneObject);                          { AddLights }
    procedure Sub_004CFD7C(AnObj: TOSWBaseSceneObject);                          { RemoveLights }
    procedure Sub_004CFDCC(ABuffer: TOSWSceneBuffer);                            { AddBuffer }
    procedure Sub_004CFE34(ABuffer: TOSWSceneBuffer);                            { RemoveBuffer }
    function Sub_004CFED4: Boolean;                                              { IsUpdating }
    procedure Sub_004CFEDC;                                                      { BeginLock }
    procedure Sub_004CFEE0;                                                      { EndLock }
    function Sub_004CFEEC: Boolean;                                              { IsLocking }
    procedure Sub_004CFEF4;                                                      { BeginUpdate }
    procedure Sub_004CFEF8;                                                      { EndUpdate }
    procedure Sub_004CFF0C;                                                      { UnlockUpdating }
    procedure Sub_004CFFDC(ABuffer: TOSWSceneBuffer; const ViewPortSizeX, ViewPortSizeY: Integer;
      ADrawState: TDrawState; BaseObject: TOSWBaseSceneObject);                  { RenderScene }
    procedure Sub_004D02B4(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; ABuffer: TOSWSceneBuffer;
      const ViewPortSizeX, ViewPortSizeY: Integer; ADrawState: TDrawState;
      BaseObject: TOSWBaseSceneObject);                                          { RenderSceneToFBO }
    procedure Sub_004D06D4(const DeltaTime, NewTime: Double);                    { Progress }
    function Sub_004D0890: TOSWLightSource;                                      { FirstLight }
    procedure Sub_004D08BC(MaxLights: Integer);                                  { SetupLights }
    property Objects: TOSWSceneRootObject read FObjects;
    property Cameras: TOSWSceneRootObject read FCameras;
    property Lights: TPersistentObjectList read FLights;
    property CurrentGLCamera: TOSWCamera read FCurrentGLCamera;
    property CurrentBuffer: TOSWSceneBuffer read FCurrentBuffer;
    property RenderedObject: TOSWCustomSceneObject read FRenderedObject;
    property Tag: Integer read FTag write FTag;
    property Cadencer: TComponent read FCadencer write FCadencer;
  published
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write SetObjectsSorting default osRenderBlendedLast;
    property VisibilityCulling: TOSWVisibilityCulling read FVisibilityCulling write SetVisibilityCulling default vcNone;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
  end;

procedure Sub_004C4D90(var BB: THmgBoundingBox; const NumPlan: Integer; const Value: Double);   { SetPlanBB }
procedure Sub_004C4DD8(var Dest: TAABB; const Source: TAABB);                  { AddAABB }
procedure Sub_004C4E40(var BB: THmgBoundingBox; const Vector: TVector);        { SetBB }
procedure Sub_004C4ED0(var BB: TAABB; const Vector: TVector);                  { SetAABB }
procedure Sub_004C4F10(var BB: THmgBoundingBox; const Matrix: TMatrix);        { BBTransform }
procedure Sub_004C4F4C(var BB: TAABB; const Matrix: TMatrix);                  { AABBTransform }
procedure Sub_004C50E8(var BB: TAABB; const Matrix: TMatrix);                  { AABBTransform (directions) }
procedure Sub_004C5284(var BB: TAABB; const Scale: TAffineVector);             { AABBScale }
procedure Sub_004C52A0(var BB: TAABB; const Point: TAffineVector);             { AABBInclude }
function Sub_004C5304(const BB: THmgBoundingBox): TAABB;                       { BBToAABB }
function Sub_004C5390(const BB: TAABB): THmgBoundingBox;                       { AABBToBB }

procedure Sub_004C94A8(var rci: TRenderContextInfo; Pattern: Word; AxisLen: Single);   { AxesBuildList }
procedure Sub_004CFFA4(var MVProj: TMatrix);
procedure Sub_004D027C(var MVProj: TMatrix);

const
  ctLightStyle: array[TLightStyle] of AnsiString = ('lsSpot', 'lsOmni', 'lsParallel');   { 0x8F4DC8 }
  ctOSWObjectStyle: array[TOSWObjectStyle] of AnsiString = ('osDirectDraw',
    'osDoesTemperWithColorsOrFaceWinding', 'osIgnoreDepthBuffer', 'osNoVisibilityCulling', 'osParentMatrix',
    'osIdentityChild');                                                                       { 0x8F4DD4 }

var
  vCounterFrequency: Int64;                                                     { 0x902E8C }
  vGLBaseSceneObjectNameChangeEvent: TNotifyEvent;
  vGLBehaviourNameChangeEvent: TNotifyEvent;                                    { 0x902E9C }

var
  { PORT: a trace of the rendered frames for development builds (WinMain, logs\diagtest.txt "trace:render"):
    when not nil, the scene objects visited by the render and the matrices of each frame are added here }
  OC3RenderTrace: TStrings = nil;
  { PORT: development check (ini Diagnostics.GLArrayCheck, WinMain): at the end of every frame the client arrays and
    vertex attribute arrays still enabled go to the session log with the state of the memory they point to }
  OC3GLArrayCheck: Boolean = False;
  { PORT: called by every scene object when it is destroyed (XHighlight: the highlight lists forget it) }
  PortSceneObjectDestroyed: procedure(Obj: TObject) = nil;

type
  TPortSceneObjectHook = procedure(Obj: TObject);

procedure OC3CheckClientArrays(const Where: string);
{ PORT: more units that keep references to scene objects past a frame (behaviours, effects) forget a destroyed
  object through hooks added here; they are called after PortSceneObjectDestroyed }
procedure PortAddSceneObjectDestroyedHook(Hook: TPortSceneObjectHook);

implementation

uses
  D7Compare,
  OC3Diag;

var
  PortSceneObjectHooks: array of TPortSceneObjectHook;

procedure PortAddSceneObjectDestroyedHook(Hook: TPortSceneObjectHook);
var
  I: Integer;
begin
  for I := 0 to High(PortSceneObjectHooks) do
    if @PortSceneObjectHooks[I] = @Hook then
      Exit;
  SetLength(PortSceneObjectHooks, Length(PortSceneObjectHooks) + 1);
  PortSceneObjectHooks[High(PortSceneObjectHooks)] := Hook;
end;

procedure OC3CheckClientArrays(const Where: string);
const
  Caps: array[0..3] of GLenum = (GL_VERTEX_ARRAY, GL_NORMAL_ARRAY, GL_COLOR_ARRAY, GL_TEXTURE_COORD_ARRAY);
  Ptrs: array[0..3] of GLenum = (GL_VERTEX_ARRAY_POINTER, GL_NORMAL_ARRAY_POINTER, GL_COLOR_ARRAY_POINTER,
    GL_TEXTURE_COORD_ARRAY_POINTER);
var
  I, U: Integer;
  En: GLint;
  P: Pointer;

  procedure Rep(const N: string; P: Pointer);
  var
    MBI: TMemoryBasicInformation;
  begin
    FillChar(MBI, SizeOf(MBI), 0);
    VirtualQuery(P, MBI, SizeOf(MBI));
    DiagSessionWrite(Format('gl arrays %s: %s still enabled, ptr %p, memory state %x protect %x',
      [Where, N, P, MBI.State, MBI.Protect]));
  end;

begin
  for U := 0 to 7 do
  begin
    if Assigned(glClientActiveTextureARB) then
      glClientActiveTextureARB(GL_TEXTURE0_ARB + U)
    else if U > 0 then
      Break;
    for I := 0 to 3 do
      if ((I = 3) or (U = 0)) and glIsEnabled(Caps[I]) then
      begin
        P := nil;
        glGetPointerv(Ptrs[I], @P);
        Rep(Format('array %x unit %d', [Caps[I], U]), P);
      end;
  end;
  if Assigned(glClientActiveTextureARB) then
    glClientActiveTextureARB(GL_TEXTURE0_ARB);
  if Assigned(glGetVertexAttribivARB) and Assigned(glGetVertexAttribPointervARB) then
    for I := 0 to 15 do
    begin
      En := 0;
      glGetVertexAttribivARB(I, $8622, @En);                  { GL_VERTEX_ATTRIB_ARRAY_ENABLED }
      if En <> 0 then
      begin
        P := nil;
        glGetVertexAttribPointervARB(I, $8645, @P);           { GL_VERTEX_ATTRIB_ARRAY_POINTER }
        Rep('attrib ' + IntToStr(I), P);
      end;
    end;
end;

{ ------------------------------------------------------------------ bounding boxes (0x4C4D90..0x4C5390) }

type
  TPlanIndices = array[0..3] of Integer;
  TPlanBB = array[0..5] of TPlanIndices;
  TDirPlan = array[0..5] of Integer;

const
  cBBPlans: TPlanBB = ((0, 1, 2, 3), (4, 5, 6, 7), (0, 4, 7, 3), (1, 5, 6, 2), (0, 1, 5, 4), (2, 3, 7, 6)); { 0x8F4D50 }
  cDirPlan: TDirPlan = (0, 0, 1, 1, 2, 2);                                                                  { 0x8F4DB0 }

{ 0x4C4D90 SetPlanBB }
procedure Sub_004C4D90(var BB: THmgBoundingBox; const NumPlan: Integer; const Value: Double);
var
  I: Integer;
begin
  for I := 0 to 3 do
  begin
    BB[cBBPlans[NumPlan][I]][cDirPlan[NumPlan]] := Value;
    BB[cBBPlans[NumPlan][I]][3] := 1;
  end;
end;

{ 0x4C4DD8 AddAABB }
procedure Sub_004C4DD8(var Dest: TAABB; const Source: TAABB);
begin
  if Source.Min[0] < Dest.Min[0] then Dest.Min[0] := Source.Min[0];
  if Source.Min[1] < Dest.Min[1] then Dest.Min[1] := Source.Min[1];
  if Source.Min[2] < Dest.Min[2] then Dest.Min[2] := Source.Min[2];
  if Source.Max[0] > Dest.Max[0] then Dest.Max[0] := Source.Max[0];
  if Source.Max[1] > Dest.Max[1] then Dest.Max[1] := Source.Max[1];
  if Source.Max[2] > Dest.Max[2] then Dest.Max[2] := Source.Max[2];
end;

{ 0x4C4E40 SetBB }
procedure Sub_004C4E40(var BB: THmgBoundingBox; const Vector: TVector);
begin
  Sub_004C4D90(BB, 0, Vector[0]);
  Sub_004C4D90(BB, 1, -Vector[0]);
  Sub_004C4D90(BB, 2, Vector[1]);
  Sub_004C4D90(BB, 3, -Vector[1]);
  Sub_004C4D90(BB, 4, Vector[2]);
  Sub_004C4D90(BB, 5, -Vector[2]);
end;

{ 0x4C4ED0 SetAABB }
procedure Sub_004C4ED0(var BB: TAABB; const Vector: TVector);
begin
  BB.Max[0] := Abs(Vector[0]);
  BB.Max[1] := Abs(Vector[1]);
  BB.Max[2] := Abs(Vector[2]);
  BB.Min[0] := -BB.Max[0];
  BB.Min[1] := -BB.Max[1];
  BB.Min[2] := -BB.Max[2];
end;

{ 0x4C4F10 BBTransform }
procedure Sub_004C4F10(var BB: THmgBoundingBox; const Matrix: TMatrix);
var
  I: Integer;
begin
  for I := 0 to 7 do
    BB[I] := Sub_004A4814(BB[I], Matrix);                 { VectorTransform (hmg) }
end;

{ 0x4C4F4C AABBTransform }
procedure Sub_004C4F4C(var BB: TAABB; const Matrix: TMatrix);
var
  OldMin, OldMax: TAffineVector;
begin
  OldMin := BB.Min;
  OldMax := BB.Max;
  BB.Min := Sub_004A4910(OldMin, Matrix);                 { VectorTransform (affine) }
  BB.Max := BB.Min;
  Sub_004C52A0(BB, Sub_004A4910(Sub_004A2144(OldMin[0], OldMin[1], OldMax[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A4910(Sub_004A2144(OldMin[0], OldMax[1], OldMin[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A4910(Sub_004A2144(OldMin[0], OldMax[1], OldMax[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A4910(Sub_004A2144(OldMax[0], OldMin[1], OldMin[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A4910(Sub_004A2144(OldMax[0], OldMin[1], OldMax[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A4910(Sub_004A2144(OldMax[0], OldMax[1], OldMin[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A4910(OldMax, Matrix));
end;

{ 0x4C50E8 AABBTransform with the direction transform 0x4A49B8 }
procedure Sub_004C50E8(var BB: TAABB; const Matrix: TMatrix);
var
  OldMin, OldMax: TAffineVector;
begin
  OldMin := BB.Min;
  OldMax := BB.Max;
  BB.Min := Sub_004A49B8(OldMin, Matrix);
  BB.Max := BB.Min;
  Sub_004C52A0(BB, Sub_004A49B8(Sub_004A2144(OldMin[0], OldMin[1], OldMax[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A49B8(Sub_004A2144(OldMin[0], OldMax[1], OldMin[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A49B8(Sub_004A2144(OldMin[0], OldMax[1], OldMax[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A49B8(Sub_004A2144(OldMax[0], OldMin[1], OldMin[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A49B8(Sub_004A2144(OldMax[0], OldMin[1], OldMax[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A49B8(Sub_004A2144(OldMax[0], OldMax[1], OldMin[2]), Matrix));
  Sub_004C52A0(BB, Sub_004A49B8(OldMax, Matrix));
end;

{ 0x4C5284 AABBScale }
procedure Sub_004C5284(var BB: TAABB; const Scale: TAffineVector);
begin
  Sub_004A3648(BB.Min, Scale);                            { ScaleVector (affine, per component) }
  Sub_004A3648(BB.Max, Scale);
end;

{ 0x4C52A0 AABBInclude }
procedure Sub_004C52A0(var BB: TAABB; const Point: TAffineVector);
begin
  if Point[0] < BB.Min[0] then BB.Min[0] := Point[0];
  if Point[0] > BB.Max[0] then BB.Max[0] := Point[0];
  if Point[1] < BB.Min[1] then BB.Min[1] := Point[1];
  if Point[1] > BB.Max[1] then BB.Max[1] := Point[1];
  if Point[2] < BB.Min[2] then BB.Min[2] := Point[2];
  if Point[2] > BB.Max[2] then BB.Max[2] := Point[2];
end;

{ 0x4C5304 BBToAABB }
function Sub_004C5304(const BB: THmgBoundingBox): TAABB;
var
  I: Integer;
begin
  Sub_004A21A0(Result.Min, BB[0]);                        { SetVector (affine from hmg) }
  Sub_004A21A0(Result.Max, BB[0]);
  for I := 1 to 7 do
  begin
    if BB[I][0] < Result.Min[0] then Result.Min[0] := BB[I][0];
    if BB[I][0] > Result.Max[0] then Result.Max[0] := BB[I][0];
    if BB[I][1] < Result.Min[1] then Result.Min[1] := BB[I][1];
    if BB[I][1] > Result.Max[1] then Result.Max[1] := BB[I][1];
    if BB[I][2] < Result.Min[2] then Result.Min[2] := BB[I][2];
    if BB[I][2] > Result.Max[2] then Result.Max[2] := BB[I][2];
  end;
end;

{ 0x4C5390 AABBToBB }
function Sub_004C5390(const BB: TAABB): THmgBoundingBox;
begin
  Sub_004C4D90(Result, 0, BB.Max[0]);
  Sub_004C4D90(Result, 1, BB.Min[0]);
  Sub_004C4D90(Result, 2, BB.Max[1]);
  Sub_004C4D90(Result, 3, BB.Min[1]);
  Sub_004C4D90(Result, 4, BB.Max[2]);
  Sub_004C4D90(Result, 5, BB.Min[2]);
end;

{ The typed constants XVector, YVector, ZVector, XHmgVector, YHmgVector, ZHmgVector, XYZHmgVector, NullHmgVector,
  NullHmgPoint, IdentityHmgMatrix, cPIdiv180 (OSWGeometry) and clrBlack, clrGray20, clrWhite (OSWTexture) are used by name. }


function StateCache(var rci: TRenderContextInfo): TOSWStateCache; inline;
begin
  Result := TOSWStateCache(rci.GLStates);
end;

{ ------------------------------------------------------------------ unit routines }

{ 0x4C94A8 AxesBuildList: draws the three axes of the object (negative half dimmed), line stipple Pattern. }
procedure Sub_004C94A8(var rci: TRenderContextInfo; Pattern: Word; AxisLen: Single);
var
  Cache: TOSWStateCache;
  OldLineWidth: Single;
  OldStippleFactor: Integer;
  OldStipplePattern: Word;
  OldBlendSrc, OldBlendDst: TBlendFunction;
  OldLighting, OldLineStipple, OldBlend: Boolean;
begin
  Cache := StateCache(rci);
  OldLighting := stLighting in Cache.States;
  OldLineStipple := stLineStipple in Cache.States;
  OldBlend := stBlend in Cache.States;
  Cache.Sub_0088F148(stLighting);
  Cache.Sub_0088F0F0(stLineStipple);
  if not rci.ignoreBlendingRequests then
  begin
    Cache.Sub_0088F0F0(stBlend);
    OldBlendSrc := Cache.BlendSrc;
    OldBlendDst := Cache.BlendDst;
    Cache.Sub_0088FB78(bfSrcAlpha, bfOneMinusSrcAlpha);
  end;
  OldLineWidth := Cache.LineWidth;
  OldStippleFactor := Cache.LineStippleFactor;
  OldStipplePattern := Cache.LineStipplePattern;
  Cache.Sub_0088FBC0(1);
  Cache.Sub_0088FBE8(1);
  Cache.Sub_0088FC08(Pattern);
  glBegin(GL_LINES);
  glColor3f(0.5, 0.0, 0.0); glVertex3f(0, 0, 0); glVertex3f(-AxisLen, 0, 0);
  glColor3f(1.0, 0.0, 0.0); glVertex3f(0, 0, 0); glVertex3f(AxisLen, 0, 0);
  glColor3f(0.0, 0.5, 0.0); glVertex3f(0, 0, 0); glVertex3f(0, -AxisLen, 0);
  glColor3f(0.0, 1.0, 0.0); glVertex3f(0, 0, 0); glVertex3f(0, AxisLen, 0);
  glColor3f(0.0, 0.0, 0.5); glVertex3f(0, 0, 0); glVertex3f(0, 0, -AxisLen);
  glColor3f(0.0, 0.0, 1.0); glVertex3f(0, 0, 0); glVertex3f(0, 0, AxisLen);
  glEnd;
  Cache.Sub_0088FC08(OldStipplePattern);
  Cache.Sub_0088FBE8(OldStippleFactor);
  Cache.Sub_0088FBC0(OldLineWidth);
  if not rci.ignoreBlendingRequests then
  begin
    Cache.Sub_0088F0E0(stBlend, OldBlend);
    Cache.Sub_0088FB78(OldBlendSrc, OldBlendDst);
  end;
  Cache.Sub_0088F0E0(stLineStipple, OldLineStipple);
  Cache.Sub_0088F0E0(stLighting, OldLighting);
  { the original cleared the x87 exception flags here (fclex: sometimes raised by glEnd) }
  Math.ClearExceptions(False);
end;

{ ------------------------------------------------------------------ TOSWBaseSceneObject }

{ 0x4C96D4 DestroyAbsoluteMatrix }
procedure TOSWBaseSceneObject.Sub_004C96D4;
begin
  if not (osParentMatrix in FObjectStyle) then
    FreeMem(FAbsoluteMatrix);
  FAbsoluteMatrix := nil;
  FInvAbsoluteMatrix := nil;
end;

{ 0x4C96F4 }
constructor TOSWBaseSceneObject.Create(AOwner: TComponent);
begin
  inherited Create(nil);
  FChildren := nil;
  FObjectStyle := [];
  FChanges := [ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure];
  FPosition := TOSWCoordinates.Create(Self, NullHmgPoint, TOSWCoordinatesStyle(0));
  FRotation := TOSWCoordinates.Create(Self, NullHmgVector, TOSWCoordinatesStyle(1));
  FDirection := TOSWCoordinates.Create(Self, ZHmgVector, TOSWCoordinatesStyle(1));
  FUp := TOSWCoordinates.Create(Self, YHmgVector, TOSWCoordinatesStyle(1));
  FScaling := TOSWCoordinates.Create(Self, XYZHmgVector, TOSWCoordinatesStyle(1));
  GetMem(FLocalMatrix, SizeOf(TMatrix));
  FLocalMatrix^ := IdentityHmgMatrix;
  FVisible := True;
  FObjectsSorting := osInherited;
  FVisibilityCulling := vcInherited;
  FTagObject := nil;
  FTagFloat := 0;
end;

{ 0x4C980C }
destructor TOSWBaseSceneObject.Destroy;
var
  PortI: Integer;
begin
  if Assigned(PortSceneObjectDestroyed) then
    PortSceneObjectDestroyed(Self);
  for PortI := 0 to High(PortSceneObjectHooks) do
    PortSceneObjectHooks[PortI](Self);
  Sub_004C9A10;
  FreeMem(FLocalMatrix);
  Sub_004C96D4;
  FGLObjectEffects.Free;
  FGLBehaviours.Free;
  FListHandle.Free;
  FPosition.Free;
  FRotation.Free;
  FDirection.Free;
  FUp.Free;
  FScaling.Free;
  if FParent <> nil then
    FParent.Sub_004CBC20(Self, False);
  if FChildren <> nil then
  begin
    Sub_004C9A64;
    FChildren.Free;
  end;
  inherited Destroy;
end;

{ 0x4C9928 GetHandle (with the nested DoBuild 0x4C98B8) }
function TOSWBaseSceneObject.Sub_004C9928(var rci: TRenderContextInfo): Cardinal;

  procedure DoBuild(var rci: TRenderContextInfo);       { 0x4C98B8 }
  begin
    if FListHandle.Handle = 0 then
      FListHandle.Sub_004C06C0;                          { AllocateHandle }
    glNewList(FListHandle.Handle, GL_COMPILE);
    try
      Sub_004C9A0C(rci);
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
    Sub_004CB884;
    if not Assigned(FListHandle) then
      FListHandle := TOSWListHandle.Create;
    DoBuild(rci);
    Result := FListHandle.Handle;
  end;
end;

{ 0x4C998C ListHandleAllocated }
function TOSWBaseSceneObject.Sub_004C998C: Boolean;
begin
  Result := (FListHandle <> nil) and (FListHandle.Handle <> 0) and not (ocStructure in FChanges);
end;

{ 0x4C99A8 DestroyHandle }
procedure TOSWBaseSceneObject.Sub_004C99A8;
begin
  if FListHandle <> nil then
    FListHandle.Sub_004C0710;                            { DestroyHandle }
end;

{ 0x4C99B8 DestroyHandles }
procedure TOSWBaseSceneObject.Sub_004C99B8;
var
  N, I: Integer;
begin
  N := Sub_004C9D90;
  for I := 0 to N - 1 do
    Sub_004C9D70(I).Sub_004C99B8;
  Sub_004C99A8;
end;

{ 0x4C99EC Blended }
function TOSWBaseSceneObject.Sub_004C99EC: Boolean;
begin
  Result := False;
end;

{ 0x4C99F0 BeginUpdate }
procedure TOSWBaseSceneObject.Sub_004C99F0;
begin
  Inc(FUpdateCount);
end;

{ 0x4C99F4 EndUpdate }
procedure TOSWBaseSceneObject.Sub_004C99F4;
begin
  if FUpdateCount > 0 then
  begin
    Dec(FUpdateCount);
    if FUpdateCount = 0 then
      Sub_00890854(Self);
  end;
end;

{ 0x4C9A0C BuildList }
procedure TOSWBaseSceneObject.Sub_004C9A0C(var rci: TRenderContextInfo);
begin
end;

{ 0x4C9A10 DeleteChildCameras }
procedure TOSWBaseSceneObject.Sub_004C9A10;
var
  I: Integer;
  Child: TOSWBaseSceneObject;
begin
  I := 0;
  if FChildren <> nil then
    while I < FChildren.Count do
    begin
      Child := TOSWBaseSceneObject(FChildren.List^[I]);
      Child.Sub_004C9A10;
      if Child is TOSWCamera then
      begin
        Sub_004CBC20(Child, True);
        Child.Free;
      end
      else
        Inc(I);
    end;
end;

{ 0x4C9A64 DeleteChildren }
procedure TOSWBaseSceneObject.Sub_004C9A64;
var
  Child: TOSWBaseSceneObject;
begin
  Sub_004C9A10;
  if FScene <> nil then
    FScene.Sub_004CFD7C(Self);
  if FChildren <> nil then
    while FChildren.Count > 0 do
    begin
      Child := TOSWBaseSceneObject(FChildren.Sub_0089E560);   { Pop }
      Child.FParent := nil;
      Child.Free;
    end;
end;

{ 0x4C9AA4 }
procedure TOSWBaseSceneObject.Loaded;
begin
  inherited Loaded;
  FPosition.Sub_00890D34(3, 1);   { W }
  if Assigned(FGLBehaviours) then
    FGLBehaviours.Loaded;
  if Assigned(FGLObjectEffects) then
    FGLObjectEffects.Loaded;
end;

{ 0x4C9AE0 }
procedure TOSWBaseSceneObject.DefineProperties(Filer: TFiler);
begin
  inherited DefineProperties(Filer);
  Filer.DefineBinaryProperty('BehavioursData', Sub_004C9BD8, Sub_004C9B7C,
    Assigned(FGLBehaviours) and (FGLBehaviours.Count > 0));
  Filer.DefineBinaryProperty('EffectsData', Sub_004C9C90, Sub_004C9C34,
    Assigned(FGLObjectEffects) and (FGLObjectEffects.Count > 0));
end;

{ 0x4C9B7C WriteBehaviours }
procedure TOSWBaseSceneObject.Sub_004C9B7C(Stream: TStream);
var
  Writer: TWriter;
begin
  Writer := TWriter.Create(Stream, 16384);
  try
    GetBehaviours.WriteToFiler(Writer);
  finally
    Writer.Free;
  end;
end;

{ 0x4C9BD8 ReadBehaviours }
procedure TOSWBaseSceneObject.Sub_004C9BD8(Stream: TStream);
var
  Reader: TReader;
begin
  Reader := TReader.Create(Stream, 16384);
  try
    GetBehaviours.ReadFromFiler(Reader);
  finally
    Reader.Free;
  end;
end;

{ 0x4C9C34 WriteEffects }
procedure TOSWBaseSceneObject.Sub_004C9C34(Stream: TStream);
var
  Writer: TWriter;
begin
  Writer := TWriter.Create(Stream, 16384);
  try
    GetEffects.WriteToFiler(Writer);
  finally
    Writer.Free;
  end;
end;

{ 0x4C9C90 ReadEffects }
procedure TOSWBaseSceneObject.Sub_004C9C90(Stream: TStream);
var
  Reader: TReader;
begin
  Reader := TReader.Create(Stream, 16384);
  try
    GetEffects.ReadFromFiler(Reader);
  finally
    Reader.Free;
  end;
end;

{ 0x4C9CEC DrawAxes }
procedure TOSWBaseSceneObject.Sub_004C9CEC(var rci: TRenderContextInfo; Pattern: Word);
begin
  Sub_004C94A8(rci, Pattern, FScene.FCurrentBuffer.FCamera.FDepthOfView / Sub_004CA218[0]);
end;

{ 0x4C9D30 }
procedure TOSWBaseSceneObject.GetChildren(AProc: TGetChildProc; Root: TComponent);
var
  I: Integer;
begin
  if Assigned(FChildren) then
    for I := 0 to FChildren.Count - 1 do
      AProc(TComponent(FChildren.List^[I]));
end;

{ 0x4C9D70 Get }
function TOSWBaseSceneObject.Sub_004C9D70(Index: Integer): TOSWBaseSceneObject;
begin
  if FChildren <> nil then
    Result := TOSWBaseSceneObject(FChildren.Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x4C9D90 GetCount }
function TOSWBaseSceneObject.Sub_004C9D90: Integer;
begin
  if FChildren <> nil then
    Result := FChildren.Count
  else
    Result := 0;
end;

{ 0x4C9DA0 RecAbsoluteMatrixChanged }
procedure TOSWBaseSceneObject.Sub_004C9DA0;
var
  I: Integer;
begin
  if [ocAbsoluteMatrix, ocInvAbsoluteMatrix] * FChanges <> [ocAbsoluteMatrix, ocInvAbsoluteMatrix] then
    FChanges := FChanges + [ocAbsoluteMatrix, ocInvAbsoluteMatrix];
  if FChildren <> nil then
    for I := 0 to FChildren.Count - 1 do
      TOSWBaseSceneObject(FChildren.List^[I]).Sub_004C9DA0;
end;

{ 0x4C9DE8 GetUseIdentityMatrix }
function TOSWBaseSceneObject.Sub_004C9DE8: Boolean;
begin
  Result := osParentMatrix in FObjectStyle;
end;

{ 0x4C9DF0 SetUseIdentityMatrix }
procedure TOSWBaseSceneObject.Sub_004C9DF0(Value: Boolean);
begin
  if Value and not (osParentMatrix in FObjectStyle) then
  begin
    Sub_004C9DA0;
    Sub_004C96D4;
    Include(FObjectStyle, osParentMatrix);
  end
  else if not Value and (osParentMatrix in FObjectStyle) then
  begin
    Sub_004C9DA0;
    Sub_004C96D4;
    Exclude(FObjectStyle, osParentMatrix);
  end;
end;

{ 0x4C9E30 GetUseNoChildrenRecTransformationChanged }
function TOSWBaseSceneObject.Sub_004C9E30: Boolean;
begin
  Result := osIdentityChild in FObjectStyle;
end;

{ 0x4C9E38 SetUseNoChildrenRecTransformationChanged }
procedure TOSWBaseSceneObject.Sub_004C9E38(Value: Boolean);
begin
  if Value and not (osIdentityChild in FObjectStyle) then
  begin
    Include(FObjectStyle, osIdentityChild);
    Sub_004C9DA0;
  end
  else if not Value and (osIdentityChild in FObjectStyle) then
  begin
    Exclude(FObjectStyle, osIdentityChild);
    Sub_004C9DA0;
  end;
end;

{ 0x4C9E6C GetOrCreateChildren }
function TOSWBaseSceneObject.Sub_004C9E6C: TPersistentObjectList;
begin
  if FChildren = nil then
    FChildren := TPersistentObjectList.Create;
  Result := FChildren;
end;

{ 0x4C9E8C AddChild }
procedure TOSWBaseSceneObject.Sub_004C9E8C(AChild: TOSWBaseSceneObject);
begin
  if FScene <> nil then
    FScene.Sub_004CFD2C(AChild);
  if FChildren = nil then
    FChildren := TPersistentObjectList.Create;
  FChildren.Sub_0089DD90(AChild);
  AChild.FParent := Self;
  AChild.Sub_004CC470(FScene);
  Sub_004CB8DC;
  AChild.Sub_004CB8DC;
end;

{ 0x4C9EE4 AddNewChild }
function TOSWBaseSceneObject.Sub_004C9EE4(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject;
begin
  Result := AChild.Create(nil);
  Sub_004C9E8C(Result);
end;

{ 0x4C9F04 AddNewChildFirst }
function TOSWBaseSceneObject.Sub_004C9F04(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject;
begin
  Result := AChild.Create(nil);
  Sub_004CBBA0(0, Result);
end;

{ 0x4C9F24 RebuildMatrix }
procedure TOSWBaseSceneObject.Sub_004C9F24;
begin
  if ocTransformation in FChanges then
  begin
    Sub_004A36F8(Sub_004CA574, FScaling.X, FLocalMatrix^[0]);
    Sub_004A36F8(FUp.DirectVector, FScaling.Y, FLocalMatrix^[1]);
    Sub_004A36F8(FDirection.DirectVector, FScaling.Z, FLocalMatrix^[2]);
    Sub_004A229C(FLocalMatrix^[3], FPosition.DirectVector);
    Exclude(FChanges, ocTransformation);
    Include(FChanges, ocAbsoluteMatrix);
    Include(FChanges, ocInvAbsoluteMatrix);
  end;
end;

{ 0x4C9FA0 BuildMatrix: the local matrix with the scale, the rotation or the translation left out }
function TOSWBaseSceneObject.Sub_004C9FA0(IgnoreScale, IgnoreRotation, IgnoreTranslation: Boolean): TMatrix;
var
  S, U, F, R, X: TVector;
begin
  if IgnoreScale then S := XYZHmgVector else S := FScaling.DirectVector;
  if IgnoreTranslation then U := NullHmgPoint else U := FPosition.DirectVector;
  if IgnoreRotation then
  begin
    F := ZHmgVector;
    R := YHmgVector;
  end
  else
  begin
    F := FDirection.DirectVector;
    R := FUp.DirectVector;
  end;
  X := Sub_004A2A94(R, F);
  Sub_004A36F8(X, S[0], Result[0]);
  Sub_004A36F8(R, S[1], Result[1]);
  Sub_004A36F8(F, S[2], Result[2]);
  Sub_004A229C(Result[3], U);
end;

{ 0x4CA08C BuildAbsoluteMatrix }
function TOSWBaseSceneObject.Sub_004CA08C(IgnoreScale, IgnoreRotation, IgnoreTranslation: Boolean): TMatrix;
begin
  if (FParent <> nil) and not FParent.Sub_004CC514 then
    Sub_004A4438(Sub_004C9FA0(IgnoreScale, IgnoreRotation, IgnoreTranslation),
      FParent.Sub_004CA08C(IgnoreScale, IgnoreRotation, IgnoreTranslation), Result)
  else
    Result := Sub_004C9FA0(IgnoreScale, IgnoreRotation, IgnoreTranslation);
end;

{ 0x4CA110 ForceLocalMatrix }
procedure TOSWBaseSceneObject.Sub_004CA110(const AMatrix: TMatrix);
begin
  FLocalMatrix^ := AMatrix;
  Exclude(FChanges, ocTransformation);
  Include(FChanges, ocAbsoluteMatrix);
  Include(FChanges, ocInvAbsoluteMatrix);
end;

{ 0x4CA134 AbsoluteMatrix }
function TOSWBaseSceneObject.Sub_004CA134: TMatrix;
begin
  Result := Sub_004CA154^;
end;

{ 0x4CA154 AbsoluteMatrixAsAddress }
function TOSWBaseSceneObject.Sub_004CA154: PMatrix;
begin
  if ocAbsoluteMatrix in FChanges then
  begin
    Sub_004C9F24;
    if osParentMatrix in FObjectStyle then
      FAbsoluteMatrix := FParent.Sub_004CA154
    else
    begin
      if FAbsoluteMatrix = nil then
      begin
        GetMem(FAbsoluteMatrix, 2 * SizeOf(TMatrix));
        FInvAbsoluteMatrix := PMatrix(PByte(FAbsoluteMatrix) + SizeOf(TMatrix));
      end;
      if (FParent <> nil) and not FParent.Sub_004CC514 then
        Sub_004A4438(FLocalMatrix^, FParent.Sub_004CA154^, FAbsoluteMatrix^)
      else
        FAbsoluteMatrix^ := FLocalMatrix^;
    end;
    Exclude(FChanges, ocAbsoluteMatrix);
    Include(FChanges, ocInvAbsoluteMatrix);
  end;
  Result := FAbsoluteMatrix;
end;

{ 0x4CA1E0 UnscaleAbsoluteMatrix: the absolute matrix with the absolute scale divided out }
procedure TOSWBaseSceneObject.Sub_004CA1E0(var Dest: TMatrix);
begin
  Dest := Sub_004A859C(Sub_004CA154^, Sub_004A215C(Sub_004CA218));
end;

{ 0x4CA218 GetAbsoluteScale }
function TOSWBaseSceneObject.Sub_004CA218: TVector;
var
  T: TVector;
begin
  Sub_004A229C(Result, FScaling.DirectVector);
  if (FParent <> nil) and not FParent.Sub_004CC514 then
  begin
    T := FParent.Sub_004CA218;
    Sub_004A3664(Result, T);
  end;
end;

{ 0x4CA25C InvAbsoluteMatrix }
function TOSWBaseSceneObject.Sub_004CA25C: TMatrix;
begin
  Result := Sub_004CA27C^;
end;

{ 0x4CA27C InvAbsoluteMatrixAsAddress }
function TOSWBaseSceneObject.Sub_004CA27C: PMatrix;
var
  M, T: TMatrix;
begin
  if ocInvAbsoluteMatrix in FChanges then
  begin
    if osParentMatrix in FObjectStyle then
      FInvAbsoluteMatrix := FParent.Sub_004CA27C
    else if Sub_004A3830(FScaling.DirectVector, XYZHmgVector) then
    begin
      { unit scale: the angle-preserving inverse }
      if FAbsoluteMatrix = nil then
      begin
        GetMem(FAbsoluteMatrix, 2 * SizeOf(TMatrix));
        FInvAbsoluteMatrix := PMatrix(PByte(FAbsoluteMatrix) + SizeOf(TMatrix));
      end;
      Sub_004C9F24;
      if FParent <> nil then
      begin
        T := Sub_004A5158(FLocalMatrix^);
        M := Sub_004A405C(FParent.Sub_004CA27C^, T);
        FInvAbsoluteMatrix^ := M;
      end
      else
        FInvAbsoluteMatrix^ := Sub_004A5158(FLocalMatrix^);
    end
    else
    begin
      FInvAbsoluteMatrix^ := Sub_004CA154^;
      Sub_004A50B8(FInvAbsoluteMatrix^);
    end;
    Exclude(FChanges, ocInvAbsoluteMatrix);
  end;
  Result := FInvAbsoluteMatrix;
end;

{ 0x4CA360 GetAbsoluteDirection }
function TOSWBaseSceneObject.Sub_004CA360: TVector;
begin
  Result := Sub_004A34A0(Sub_004CA154^[2]);
end;

{ 0x4CA37C SetAbsoluteDirection }
procedure TOSWBaseSceneObject.Sub_004CA37C(const V: TVector);
begin
  if FParent <> nil then
    FDirection.Sub_00890CD0(FParent.Sub_004CA4D8(V))
  else
    FDirection.Sub_00890CD0(V);
end;

{ 0x4CA3B8 GetAbsoluteUp }
function TOSWBaseSceneObject.Sub_004CA3B8: TVector;
begin
  Result := Sub_004A34A0(Sub_004CA154^[1]);
end;

{ 0x4CA3D4 SetAbsoluteUp }
procedure TOSWBaseSceneObject.Sub_004CA3D4(const V: TVector);
begin
  if FParent <> nil then
    FUp.Sub_00890CD0(FParent.Sub_004CA4D8(V))
  else
    FUp.Sub_00890CD0(V);
end;

{ 0x4CA410 AbsoluteRight }
function TOSWBaseSceneObject.Sub_004CA410: TVector;
begin
  Result := Sub_004A34A0(Sub_004CA154^[0]);
end;

{ 0x4CA428 GetAbsolutePosition }
function TOSWBaseSceneObject.Sub_004CA428: TVector;
begin
  Result := Sub_004CA154^[3];
end;

{ 0x4CA444 SetAbsolutePosition }
procedure TOSWBaseSceneObject.Sub_004CA444(const V: TVector);
begin
  if FParent <> nil then
    FPosition.Sub_00890CD0(FParent.Sub_004CA4D8(V))
  else
    FPosition.Sub_00890CD0(V);
end;

{ 0x4CA480 AbsolutePositionAsAddress }
function TOSWBaseSceneObject.Sub_004CA480: PVector;
begin
  Result := @Sub_004CA154^[3];
end;

{ 0x4CA490 AbsoluteYVector }
function TOSWBaseSceneObject.Sub_004CA490: TVector;
begin
  Sub_004CA154;
  Sub_004A227C(Result, PAffineVector(@FAbsoluteMatrix^[1])^, 0);
end;

{ 0x4CA4B4 AbsoluteZVector }
function TOSWBaseSceneObject.Sub_004CA4B4: TVector;
begin
  Sub_004CA154;
  Sub_004A227C(Result, PAffineVector(@FAbsoluteMatrix^[2])^, 0);
end;

{ 0x4CA4D8 AbsoluteToLocal (vector) }
function TOSWBaseSceneObject.Sub_004CA4D8(const V: TVector): TVector;
begin
  Result := Sub_004A4814(V, Sub_004CA27C^);
end;

{ 0x4CA4F8 AbsoluteToLocal (affine vector) }
function TOSWBaseSceneObject.Sub_004CA4F8(const V: TAffineVector): TAffineVector;
begin
  Result := Sub_004A4910(V, Sub_004CA27C^);
end;

{ 0x4CA518 LocalToAbsolute (vector) }
function TOSWBaseSceneObject.Sub_004CA518(const V: TVector): TVector;
begin
  Result := Sub_004A4814(V, Sub_004CA154^);
end;

{ 0x4CA538 LocalToAbsolute (affine vector) }
function TOSWBaseSceneObject.Sub_004CA538(const V: TAffineVector): TAffineVector;
begin
  Result := Sub_004A4910(V, Sub_004CA154^);
end;

{ 0x4CA558 Right: Direction x Up }
function TOSWBaseSceneObject.Sub_004CA558: TVector;
begin
  Result := Sub_004A2A94(FDirection.DirectVector, FUp.DirectVector);
end;

{ 0x4CA574 LeftVector: Up x Direction }
function TOSWBaseSceneObject.Sub_004CA574: TVector;
begin
  Result := Sub_004A2A94(FUp.DirectVector, FDirection.DirectVector);
end;

{ 0x4CA590 BarycenterAbsolutePosition }
function TOSWBaseSceneObject.Sub_004CA590: TVector;
begin
  Result := Sub_004CA480^;
end;

{ 0x4CA5AC SqrDistanceTo (object) }
function TOSWBaseSceneObject.Sub_004CA5AC(AnObject: TOSWBaseSceneObject): Single;
begin
  if AnObject <> nil then
    Result := Sub_004A396C(Sub_004CA480^, AnObject.Sub_004CA480^)
  else
    Result := 0;
end;

{ 0x4CA5E0 SqrDistanceTo (point) }
function TOSWBaseSceneObject.Sub_004CA5E0(const Pt: TVector): Single;
begin
  Result := Sub_004A396C(Pt, Sub_004CA480^);
end;

{ 0x4CA604 DistanceTo (object) }
function TOSWBaseSceneObject.Sub_004CA604(AnObject: TOSWBaseSceneObject): Single;
begin
  if AnObject <> nil then
    Result := Sub_004A3930(Sub_004CA480^, AnObject.Sub_004CA480^)
  else
    Result := 0;
end;

{ 0x4CA638 BarycenterSqrDistanceTo }
function TOSWBaseSceneObject.Sub_004CA638(const Pt: TVector): Single;
var
  R: TVector;
begin
  R := Sub_004CA590;
  Result := Sub_004A396C(R, Pt);
end;

{ 0x4CA664 AxisAlignedDimensions }
function TOSWBaseSceneObject.Sub_004CA664: TVector;
begin
  Result := Sub_004CA690;
  Sub_004A3664(Result, Sub_004CA218);
end;

{ 0x4CA690 AxisAlignedDimensionsUnscaled }
function TOSWBaseSceneObject.Sub_004CA690: TVector;
begin
  Result[0] := 0.5;
  Result[1] := 0.5;
  Result[2] := 0.5;
  Result[3] := 0;
end;

{ 0x4CA6AC AxisAlignedBoundingBox }
function TOSWBaseSceneObject.Sub_004CA6AC: TAABB;
var
  I: Integer;
  Child: TOSWBaseSceneObject;
  ChildBox: TAABB;
begin
  Sub_004C4ED0(Result, Sub_004CA690);
  if FChildren <> nil then
    for I := 0 to FChildren.Count - 1 do
    begin
      Child := TOSWBaseSceneObject(FChildren.List^[I]);
      ChildBox := Child.Sub_004CA740;
      Sub_004C4F4C(ChildBox, Child.Sub_004CC268);
      Sub_004C4DD8(Result, ChildBox);
    end;
  Sub_004C5284(Result, FScaling.Sub_00890D28);
end;

{ 0x4CA740 AxisAlignedBoundingBoxUnscaled }
function TOSWBaseSceneObject.Sub_004CA740: TAABB;
var
  I: Integer;
  Child: TOSWBaseSceneObject;
  ChildBox: TAABB;
begin
  Sub_004C4ED0(Result, Sub_004CA690);
  if FChildren <> nil then
    for I := 0 to FChildren.Count - 1 do
    begin
      Child := TOSWBaseSceneObject(FChildren.List^[I]);
      ChildBox := Child.Sub_004CA740;
      Sub_004C4F4C(ChildBox, Child.Sub_004CC268);
      Sub_004C4DD8(Result, ChildBox);
    end;
end;

{ 0x4CA7B8 BoundingBoxUnscaled }
function TOSWBaseSceneObject.Sub_004CA7B8: THmgBoundingBox;
begin
  Result := Sub_004C5390(Sub_004CA740);
end;

{ 0x4CA7DC BoundingSphereRadius }
function TOSWBaseSceneObject.Sub_004CA7DC: Single;
begin
  Result := Sub_004A3224(Sub_004CA664);
end;

{ 0x4CA804 BoundingSphereRadiusChilds: the radius plus the radii of all the children }
function TOSWBaseSceneObject.Sub_004CA804: Single;
var
  V: TVector;
  I: Integer;
begin
  V := Sub_004CA664;
  Result := Sub_004A3224(V);
  if FChildren <> nil then
    for I := 0 to FChildren.Count - 1 do
      Result := TOSWBaseSceneObject(FChildren.List^[I]).Sub_004CA804 + Result;
end;

{ 0x4CA85C BoundingSphereRadiusUnscaled }
function TOSWBaseSceneObject.Sub_004CA85C: Single;
begin
  Result := Sub_004A3224(Sub_004CA690);
end;

{ 0x4CA884 PointInObject }
function TOSWBaseSceneObject.Sub_004CA884(const Point: TVector): Boolean;
var
  LocalPt, Dim: TVector;
begin
  Dim := Sub_004CA664;
  LocalPt := Sub_004A4814(Point, Sub_004CA25C);
  Result := (Abs(LocalPt[0] * FScaling.X) <= Dim[0]) and (Abs(LocalPt[1] * FScaling.Y) <= Dim[1])
    and (Abs(LocalPt[2] * FScaling.Z) <= Dim[2]);
end;

{ 0x4CA8F4 RayCastIntersect (bounding sphere) }
function TOSWBaseSceneObject.Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
var
  I1, I2, AbsPos: TVector;
begin
  Sub_004A229C(AbsPos, Sub_004CA480^);
  if Sub_004A76EC(RayStart, RayVector, AbsPos, Sub_004CA7DC, I1, I2) > 0 then
  begin
    Result := True;
    if IntersectPoint <> nil then
      Sub_004A229C(IntersectPoint^, I1);
    if IntersectNormal <> nil then
    begin
      Sub_004A264C(I1, AbsPos);
      Sub_004A3418(I1);
      Sub_004A229C(IntersectNormal^, I1);
    end;
  end
  else
    Result := False;
end;

{ 0x4CA980 GenerateSilhouette: a 21-segment disc facing the viewer }
function TOSWBaseSceneObject.Sub_004CA980(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
const
  cNbSegments = 21;
var
  I, J: Integer;
  D, R, VR, S, C, AngleFactor: Single;
  SVec, TVec: TAffineVector;
begin
  R := Sub_004CA85C;
  D := Sub_004A31FC(SilhouetteParameters.SeenFrom);
  case Ord(SilhouetteParameters.Style) of
    0: VR := Sub_004A7B80(D, R);                  { ssOmni: SphereVisibleRadius }
    1: VR := R;                                    { ssParallel }
  else
    VR := R;
  end;
  SVec := Sub_004A2A60(SilhouetteParameters.SeenFrom, XVector);
  if Sub_004A31FC(SVec) < 1e-3 then
    SVec := Sub_004A2A60(SilhouetteParameters.SeenFrom, YVector);
  TVec := Sub_004A2A60(SilhouetteParameters.SeenFrom, SVec);
  Sub_004A328C(SVec);
  Sub_004A328C(TVec);
  Result := TOSWSilhouette.Create;
  AngleFactor := 0.29919930034;                  { 2*Pi/21 as the single 0x3E9930A7 }
  VR := VR * 0.98;
  for I := 0 to cNbSegments - 1 do
  begin
    Sub_004A6644(I * AngleFactor, VR, S, C);       { SinCos(theta, radius, sin, cos) }
    Result.Vertices.Sub_004AA1FC(Sub_004A27D0(SVec, TVec, S, C));
    J := (I + 1) mod cNbSegments;
    Result.Indices.Sub_004AA598(I, J);
    if SilhouetteParameters.CappingRequired then
      Result.CapIndices.Sub_004AA5D0(cNbSegments, I, J);   { 0x4CAAC9: (21, I, J) }
  end;
  if SilhouetteParameters.CappingRequired then
    Result.Vertices.Sub_004AA168(NullHmgPoint);
end;

{ 0x4CAB0C the fork's text form of the object: empty }
function TOSWBaseSceneObject.Sub_004CAB0C: AnsiString;
begin
  Result := '';
end;

{ 0x4CAB18 }
procedure TOSWBaseSceneObject.Assign(Source: TPersistent);
var
  I: Integer;
  Src, Child: TOSWBaseSceneObject;
begin
  if Source is TOSWBaseSceneObject then
  begin
    Src := TOSWBaseSceneObject(Source);
    Sub_004C99B8;
    FVisible := Src.FVisible;
    Src.Sub_004C9F24;
    Sub_004CC298(Src.FLocalMatrix^);
    FShowAxes := Src.FShowAxes;
    FObjectsSorting := Src.FObjectsSorting;
    FVisibilityCulling := Src.FVisibilityCulling;
    FRotation.Assign(Src.FRotation);
    Sub_004C9A64;
    Sub_004CC470(Src.FScene);
    if Assigned(FScene) then
      FScene.Sub_004CFEF4;
    if Assigned(Src.FChildren) then
      for I := 0 to Src.FChildren.Count - 1 do
      begin
        Child := TOSWBaseSceneObject(Src.FChildren.Sub_0089DF30(I));
        Sub_004C9EE4(TOSWSceneObjectClass(Child.ClassType)).Assign(Child);
      end;
    if Assigned(FScene) then
      FScene.Sub_004CFEF8;
    FOnProgress := Src.FOnProgress;
    FOnAddedToParent := Src.FOnAddedToParent;
    FOnPicked := Src.FOnPicked;
    if Assigned(Src.FGLBehaviours) then
      GetBehaviours.Assign(Src.GetBehaviours)
    else
      FreeAndNil(FGLBehaviours);
    if Assigned(Src.FGLObjectEffects) then
      GetEffects.Assign(Src.GetEffects)
    else
      FreeAndNil(FGLObjectEffects);
    Tag := Src.Tag;
    FTagFloat := Src.FTagFloat;
  end
  else
    inherited Assign(Source);
end;

{ 0x4CAC98 IsUpdating }
function TOSWBaseSceneObject.Sub_004CAC98: Boolean;
begin
  Result := FUpdateCount <> 0;
end;

{ 0x4CACA0 }
function TOSWBaseSceneObject.GetParentComponent: TComponent;
begin
  Result := FParent;
end;

{ 0x4CACA4 }
function TOSWBaseSceneObject.HasParent: Boolean;
begin
  Result := FParent <> nil;
end;

{ 0x4CACAC Lift }
procedure TOSWBaseSceneObject.Sub_004CACAC(ADistance: Single);
begin
  FPosition.Sub_00890B1C(FUp.DirectVector, ADistance);
  Sub_004CB8DC;
end;

{ 0x4CACD4 Move }
procedure TOSWBaseSceneObject.Sub_004CACD4(ADistance: Single);
begin
  FPosition.Sub_00890B1C(FDirection.DirectVector, ADistance);
  Sub_004CB8DC;
end;

{ 0x4CACFC Slide }
procedure TOSWBaseSceneObject.Sub_004CACFC(ADistance: Single);
begin
  FPosition.Sub_00890B1C(Sub_004CA558, ADistance);
  Sub_004CB8DC;
end;

{ 0x4CAD30 ResetRotations }
procedure TOSWBaseSceneObject.Sub_004CAD30;
begin
  FillChar(FLocalMatrix^, SizeOf(TMatrix), 0);
  FLocalMatrix^[0][0] := FScaling.X;
  FLocalMatrix^[1][1] := FScaling.Y;
  FLocalMatrix^[2][2] := FScaling.Z;
  Sub_004A229C(FLocalMatrix^[3], FPosition.DirectVector);
  FRotation.DirectVector := NullHmgPoint;
  FDirection.DirectVector := ZHmgVector;
  FUp.DirectVector := YHmgVector;
  Sub_004CB8DC;
  Exclude(FChanges, ocTransformation);
end;

{ 0x4CADB4 ResetAndPitchTurnRoll }
procedure TOSWBaseSceneObject.Sub_004CADB4(const DegX, DegY, DegZ: Single);
var
  RotMatrix: TMatrix;
  V: TVector;
begin
  Sub_004CAD30;
  { set DegX (Pitch) }
  V := Sub_004CA558;
  RotMatrix := Sub_004A4040(V, DegX * cPIdiv180);
  FUp.DirectVector := Sub_004A4814(FUp.DirectVector, RotMatrix);
  FUp.Sub_00890B8C;
  FDirection.DirectVector := Sub_004A4814(FDirection.DirectVector, RotMatrix);
  FDirection.Sub_00890B8C;
  FRotation.DirectX := Sub_004A65BC(DegX);
  { set DegY (Turn) }
  RotMatrix := Sub_004A4040(FUp.DirectVector, DegY * cPIdiv180);
  FUp.DirectVector := Sub_004A4814(FUp.DirectVector, RotMatrix);
  FUp.Sub_00890B8C;
  FDirection.DirectVector := Sub_004A4814(FDirection.DirectVector, RotMatrix);
  FDirection.Sub_00890B8C;
  FRotation.DirectY := Sub_004A65BC(DegY);
  { set DegZ (Roll) }
  RotMatrix := Sub_004A4040(FDirection.DirectVector, DegZ * cPIdiv180);
  FUp.DirectVector := Sub_004A4814(FUp.DirectVector, RotMatrix);
  FUp.Sub_00890B8C;
  FDirection.DirectVector := Sub_004A4814(FDirection.DirectVector, RotMatrix);
  FDirection.Sub_00890B8C;
  FRotation.DirectZ := Sub_004A65BC(DegZ);
  Sub_004CB8DC;
end;

{ 0x4CAF54 RotateAbsolute (around the absolute X, Y and Z axes, degrees) }
procedure TOSWBaseSceneObject.Sub_004CAF54(const RX, RY, RZ: Single);
var
  ResMat: TMatrix;
  V: TAffineVector;
begin
  ResMat := Sub_004CC268;
  if RX <> 0 then
  begin
    Sub_004A21B4(V, Sub_004CA4F8(XVector));
    ResMat := Sub_004A405C(Sub_004A3F34(V, -Sub_004A64E4(RX)), ResMat);
  end;
  if RY <> 0 then
  begin
    Sub_004A21B4(V, Sub_004CA4F8(YVector));
    ResMat := Sub_004A405C(Sub_004A3F34(V, -Sub_004A64E4(RY)), ResMat);
  end;
  if RZ <> 0 then
  begin
    Sub_004A21B4(V, Sub_004CA4F8(ZVector));
    ResMat := Sub_004A405C(Sub_004A3F34(V, -Sub_004A64E4(RZ)), ResMat);
  end;
  Sub_004CC298(ResMat);
end;

{ 0x4CB0C8 Pitch }
procedure TOSWBaseSceneObject.Sub_004CB0C8(Angle: Single);
var
  R: Single;
  RightVector: TVector;
begin
  FIsCalculating := True;
  Angle := -Sub_004A64E4(Angle);
  RightVector := Sub_004CA558;
  FUp.Sub_00890B6C(PAffineVector(@RightVector)^, Angle);
  FUp.Sub_00890B8C;
  FDirection.Sub_00890B6C(PAffineVector(@RightVector)^, Angle);
  FDirection.Sub_00890B8C;
  R := -Sub_004A6520(Sub_004A6838(FDirection.Y, Sub_004A31C8(FDirection.X, FDirection.Z)));
  if FDirection.X < 0 then
    if FDirection.Y < 0 then
      R := 180 - R
    else
      R := -180 - R;
  FRotation.Sub_00890D34(0, R);
  FIsCalculating := False;
  Sub_004CB8DC;
end;

{ 0x4CB1B4 }
procedure TOSWBaseSceneObject.SetPitchAngle(AValue: Single);
var
  Diff: Single;
  RotMatrix: TMatrix;
begin
  if not SameOrNaN(AValue, FRotation.X) then
  begin
    FIsCalculating := True;
    Diff := Sub_004A64B8(FRotation.X - AValue);
    RotMatrix := Sub_004A4040(Sub_004CA558, Diff);
    FUp.DirectVector := Sub_004A4814(FUp.DirectVector, RotMatrix);
    FUp.Sub_00890B8C;
    FDirection.DirectVector := Sub_004A4814(FDirection.DirectVector, RotMatrix);
    FDirection.Sub_00890B8C;
    Sub_004CB8DC;
    FIsCalculating := False;
    FRotation.DirectX := Sub_004A65BC(AValue);
  end;
end;

{ 0x4CB27C Roll }
procedure TOSWBaseSceneObject.Sub_004CB27C(Angle: Single);
var
  R: Single;
  RightVector, DirectionVector: TVector;
begin
  FIsCalculating := True;
  Angle := Sub_004A64E4(Angle);
  DirectionVector := FDirection.DirectVector;
  FUp.Sub_00890B6C(PAffineVector(@DirectionVector)^, Angle);
  FUp.Sub_00890B8C;
  FDirection.Sub_00890B6C(PAffineVector(@DirectionVector)^, Angle);
  FDirection.Sub_00890B8C;
  RightVector := Sub_004CA558;
  R := -Sub_004A6520(Sub_004A6838(RightVector[1], Sub_004A31C8(RightVector[0], RightVector[2])));
  if RightVector[0] < 0 then
    if RightVector[1] < 0 then
      R := 180 - R
    else
      R := -180 - R;
  FRotation.Sub_00890D34(2, R);
  FIsCalculating := False;
  Sub_004CB8DC;
end;

{ 0x4CB374 }
procedure TOSWBaseSceneObject.SetRollAngle(AValue: Single);
var
  Diff: Single;
  RotMatrix: TMatrix;
begin
  if not SameOrNaN(AValue, FRotation.Z) then
  begin
    FIsCalculating := True;
    Diff := Sub_004A64B8(FRotation.Z - AValue);
    RotMatrix := Sub_004A4040(FDirection.DirectVector, Diff);
    FUp.DirectVector := Sub_004A4814(FUp.DirectVector, RotMatrix);
    FUp.Sub_00890B8C;
    FDirection.DirectVector := Sub_004A4814(FDirection.DirectVector, RotMatrix);
    FDirection.Sub_00890B8C;
    Sub_004CB8DC;
    FIsCalculating := False;
    FRotation.DirectZ := Sub_004A65BC(AValue);
  end;
end;

{ 0x4CB434 Turn }
procedure TOSWBaseSceneObject.Sub_004CB434(Angle: Single);
var
  R: Single;
  UpVector: TVector;
begin
  FIsCalculating := True;
  Angle := Sub_004A64E4(Angle);
  UpVector := FUp.DirectVector;
  FUp.Sub_00890B6C(PAffineVector(@UpVector)^, Angle);
  FUp.Sub_00890B8C;
  FDirection.Sub_00890B6C(PAffineVector(@UpVector)^, Angle);
  FDirection.Sub_00890B8C;
  R := -Sub_004A6520(Sub_004A6838(FDirection.X, Sub_004A31C8(FDirection.Y, FDirection.Z)));
  if FDirection.X < 0 then
    if FDirection.Y < 0 then
      R := 180 - R
    else
      R := -180 - R;
  FRotation.Sub_00890D34(1, R);
  FIsCalculating := False;
  Sub_004CB8DC;
end;

{ 0x4CB524 }
procedure TOSWBaseSceneObject.SetTurnAngle(AValue: Single);
var
  Diff: Single;
  RotMatrix: TMatrix;
begin
  if not SameOrNaN(AValue, FRotation.Y) then
  begin
    FIsCalculating := True;
    Diff := Sub_004A64B8(FRotation.Y - AValue);
    RotMatrix := Sub_004A4040(FUp.DirectVector, Diff);
    FUp.DirectVector := Sub_004A4814(FUp.DirectVector, RotMatrix);
    FUp.Sub_00890B8C;
    FDirection.DirectVector := Sub_004A4814(FDirection.DirectVector, RotMatrix);
    FDirection.Sub_00890B8C;
    Sub_004CB8DC;
    FIsCalculating := False;
    FRotation.DirectY := Sub_004A65BC(AValue);
  end;
end;

{ 0x4CB5E4 }
function TOSWBaseSceneObject.GetPitchAngle: Single;
begin
  Result := FRotation.X;
end;

{ 0x4CB5F4 }
function TOSWBaseSceneObject.GetTurnAngle: Single;
begin
  Result := FRotation.Y;
end;

{ 0x4CB604 }
function TOSWBaseSceneObject.GetRollAngle: Single;
begin
  Result := FRotation.Z;
end;

{ 0x4CB614 PointTo (absolute position, up vector) }
procedure TOSWBaseSceneObject.Sub_004CB614(const AbsolutePosition, UpVector: TVector);
var
  AbsDir, AbsRight, AbsUp: TVector;
begin
  AbsDir := Sub_004A257C(AbsolutePosition, Sub_004CA480^);
  Sub_004A3418(AbsDir);
  AbsRight := Sub_004A2A94(AbsDir, UpVector);
  Sub_004A3418(AbsRight);
  AbsUp := Sub_004A2A94(AbsRight, AbsDir);
  if FParent <> nil then
  begin
    FDirection.Sub_00890CD0(FParent.Sub_004CA4D8(AbsDir));
    FUp.Sub_00890CD0(FParent.Sub_004CA4D8(AbsUp));
  end
  else
  begin
    FDirection.Sub_00890CD0(AbsDir);
    FUp.Sub_00890CD0(AbsUp);
  end;
  Sub_004CB8DC;
end;

{ 0x4CB6C4 }
procedure TOSWBaseSceneObject.SetShowAxes(AValue: Boolean);
begin
  if FShowAxes <> AValue then
    FShowAxes := AValue;
end;

{ 0x4CB6D0 }
procedure TOSWBaseSceneObject.SetScale(AValue: TOSWCoordinates);
begin
  FScaling.Assign(AValue);
  Sub_004CB8DC;
end;

{ 0x4CB6E8 }
procedure TOSWBaseSceneObject.SetName(const NewName: TComponentName);
begin
  if Name <> NewName then
  begin
    inherited SetName(NewName);
    if Assigned(vGLBaseSceneObjectNameChangeEvent) then
      vGLBaseSceneObjectNameChangeEvent(Self);
  end;
end;

{ 0x4CB720 SetParent }
procedure TOSWBaseSceneObject.Sub_004CB720(const Val: TOSWBaseSceneObject);
begin
  Sub_004CB90C(Val);
end;

{ 0x4CB730 GetIndex }
function TOSWBaseSceneObject.Sub_004CB730: Integer;
begin
  if FParent <> nil then
    Result := FParent.FChildren.Sub_0089DF38(Self)
  else
    Result := -1;
end;

{ 0x4CB748 SetIndex }
procedure TOSWBaseSceneObject.Sub_004CB748(AValue: Integer);
var
  LCount: Integer;
  ParentBak: TOSWBaseSceneObject;
begin
  if FParent <> nil then
  begin
    if AValue < 0 then
      AValue := 0;
    LCount := FParent.Sub_004C9D90;
    if AValue >= LCount then
      AValue := LCount - 1;
    if AValue <> Sub_004CB730 then
    begin
      if FScene <> nil then
        FScene.Sub_004CFEF4;
      ParentBak := FParent;
      ParentBak.Sub_004CBC20(Self, False);
      ParentBak.Sub_004CBBA0(AValue, Self);
      if FScene <> nil then
        FScene.Sub_004CFEF8;
    end;
  end;
end;

{ 0x4CB7B0 }
procedure TOSWBaseSceneObject.SetParentComponent(Value: TComponent);
var
  NewParent: TOSWBaseSceneObject;
begin
  inherited SetParentComponent(Value);
  if FParent <> nil then
  begin
    FParent.Sub_004CBC20(Self, False);
    FParent := nil;
  end;
  if Value = nil then
    Exit;
  if Value is TOSWScene then
  begin
    if Self is TOSWCamera then
      TOSWScene(Value).FCameras.Sub_004C9E8C(Self)
    else
      TOSWScene(Value).FObjects.Sub_004C9E8C(Self);
  end
  else
  begin
    if Value is TOSWBaseSceneObject then
      NewParent := TOSWBaseSceneObject(Value)
    else
      NewParent := nil;
    if NewParent <> nil then
      NewParent.Sub_004C9E8C(Self)
    else
    begin
      FParent := nil;
      Sub_004CC470(nil);
    end;
  end;
end;

{ 0x4CB85C StructureChanged }
procedure TOSWBaseSceneObject.Sub_004CB85C;
begin
  if not (ocStructure in FChanges) then
    Include(FChanges, ocStructure);
  if Assigned(FOnPicked) then
    FOnPicked(Self);
end;

{ 0x4CB884 ClearStructureChanged }
procedure TOSWBaseSceneObject.Sub_004CB884;
begin
  Exclude(FChanges, ocStructure);
end;

{ 0x4CB890 RecTransformationChanged }
procedure TOSWBaseSceneObject.Sub_004CB890;
var
  I: Integer;
begin
  if [ocAbsoluteMatrix, ocInvAbsoluteMatrix] * FChanges <> [ocAbsoluteMatrix, ocInvAbsoluteMatrix] then
  begin
    FChanges := FChanges + [ocAbsoluteMatrix, ocInvAbsoluteMatrix];
    if (FChildren <> nil) and not (osIdentityChild in FObjectStyle) then
      for I := 0 to FChildren.Count - 1 do
        TOSWBaseSceneObject(FChildren.List^[I]).Sub_004CB890;
  end;
end;

{ 0x4CB8DC TransformationChanged }
procedure TOSWBaseSceneObject.Sub_004CB8DC;
begin
  if ocTransformation in FChanges then
    Exit;
  Include(FChanges, ocTransformation);
  Sub_004CB890;
  if Assigned(FOnAddedToParent) then
    FOnAddedToParent(Self);
end;

{ 0x4CB90C MoveTo }
procedure TOSWBaseSceneObject.Sub_004CB90C(NewParent: TOSWBaseSceneObject);
begin
  if FParent <> nil then
  begin
    FParent.Sub_004CBC20(Self, False);
    FParent := nil;
  end;
  if NewParent <> nil then
    NewParent.Sub_004C9E8C(Self)
  else
    Sub_004CC470(nil);
end;

{ 0x4CB948 CoordinateChanged: keeps Direction and Up orthogonal }
procedure TOSWBaseSceneObject.Sub_004CB948(Sender: TOSWCoordinates);
var
  RightVector: TVector;
begin
  if FIsCalculating then
    Exit;
  FIsCalculating := True;
  if Sender = FDirection then
  begin
    if FDirection.Sub_00890BDC = 0 then
      FDirection.DirectVector := ZHmgVector;
    FDirection.Sub_00890B8C;
    { adjust up vector }
    RightVector := Sub_004A2A94(FDirection.DirectVector, FUp.DirectVector);
    { Rightvector is zero if direction changed exactly by 90 degrees, in this case assume a default vector }
    if Sub_004A3224(RightVector) < 1e-5 then
    begin
      RightVector := Sub_004A2A94(ZHmgVector, FUp.DirectVector);
      if Sub_004A3224(RightVector) < 1e-5 then
        RightVector := Sub_004A2A94(XHmgVector, FUp.DirectVector);
    end;
    FUp.DirectVector := Sub_004A2A94(RightVector, FDirection.DirectVector);
    FUp.Sub_00890B8C;
  end
  else if Sender = FUp then
  begin
    if FUp.Sub_00890BDC = 0 then
      FUp.DirectVector := YHmgVector;
    FUp.Sub_00890B8C;
    { adjust direction vector }
    RightVector := Sub_004A2A94(FDirection.DirectVector, FUp.DirectVector);
    if Sub_004A3224(RightVector) < 1e-5 then
    begin
      RightVector := Sub_004A2A94(ZHmgVector, FUp.DirectVector);
      if Sub_004A3224(RightVector) < 1e-5 then
        RightVector := Sub_004A2A94(XHmgVector, FUp.DirectVector);
    end;
    FDirection.DirectVector := Sub_004A2A94(FUp.DirectVector, RightVector);
    FDirection.Sub_00890B8C;
  end;
  Sub_004CB8DC;
  FIsCalculating := False;
end;

{ 0x4CBB04 DoProgress }
procedure TOSWBaseSceneObject.Sub_00890850(const ProgressTime: TProgressTimes);
var
  I: Integer;
begin
  if Assigned(FChildren) then
    for I := FChildren.Count - 1 downto 0 do
      TOSWBaseSceneObject(FChildren.List^[I]).Sub_00890850(ProgressTime);
  if Assigned(FGLBehaviours) then
    FGLBehaviours.Sub_004CC900(ProgressTime);
  if Assigned(FGLObjectEffects) then
    FGLObjectEffects.Sub_004CCD00(ProgressTime);
  if Assigned(FOnProgress) then
    FOnProgress(Self, ProgressTime.deltaTime, ProgressTime.newTime);
end;

{ 0x4CBB74 DoProgressBehavioursEffects }
procedure TOSWBaseSceneObject.Sub_004CBB74(const ProgressTime: TProgressTimes);
begin
  if FGLBehaviours <> nil then
    FGLBehaviours.Sub_004CC900(ProgressTime);
  if FGLObjectEffects <> nil then
    FGLObjectEffects.Sub_004CCD00(ProgressTime);
end;

{ 0x4CBBA0 Insert }
procedure TOSWBaseSceneObject.Sub_004CBBA0(AIndex: Integer; AChild: TOSWBaseSceneObject);
var
  List: TPersistentObjectList;
begin
  if FChildren = nil then
    FChildren := TPersistentObjectList.Create;
  List := FChildren;
  if AChild.FParent <> nil then
    AChild.FParent.Sub_004CBC20(AChild, False);
  List.Sub_0089DF80(AIndex, AChild);
  AChild.FParent := Self;
  if AChild.FScene <> FScene then
    AChild.Sub_004C99B8;
  AChild.Sub_004CC470(FScene);
  if FScene <> nil then
    FScene.Sub_004CFD2C(AChild);
  AChild.Sub_004CB8DC;
end;

{ 0x4CBC20 Remove }
procedure TOSWBaseSceneObject.Sub_004CBC20(AChild: TOSWBaseSceneObject; KeepChildren: Boolean);
begin
  if (FChildren <> nil) and (AChild.FParent = Self) then
  begin
    if FScene <> nil then
      FScene.Sub_004CFD7C(AChild);
    FChildren.Sub_0089E038(AChild);
    AChild.FParent := nil;
    if KeepChildren then
    begin
      Sub_004C99F0;
      while AChild.Sub_004C9D90 > 0 do
        AChild.Sub_004C9D70(0).Sub_004CB90C(Self);
      Sub_004C99F4;
    end;
  end;
end;

{ 0x4CBC90 FindChild }
function TOSWBaseSceneObject.Sub_004CBC90(const AName: AnsiString; OwnChildrenOnly: Boolean): TOSWBaseSceneObject;
var
  I: Integer;
  Found: TOSWBaseSceneObject;
begin
  Found := nil;
  Result := nil;
  if FChildren <> nil then
  begin
    for I := 0 to FChildren.Count - 1 do
      if CompareText(TOSWBaseSceneObject(FChildren.Sub_0089DF30(I)).Name, AName) = 0 then
      begin
        Found := TOSWBaseSceneObject(FChildren.Sub_0089DF30(I));
        Break;
      end;
    if not OwnChildrenOnly then
      for I := 0 to FChildren.Count - 1 do
      begin
        Result := TOSWBaseSceneObject(FChildren.Sub_0089DF30(I)).Sub_004CBC90(AName, OwnChildrenOnly);
        if Result <> nil then
          Break;
      end;
    if Result = nil then
      Result := Found;
  end;
end;

{ 0x4CBD30 RenderDeferred }
procedure TOSWBaseSceneObject.Sub_004CBD30(var rci: TRenderContextInfo);
begin
  Sub_004CBD38(rci);
end;

{ 0x4CBD38 Render: culling, matrix, axes, object effects }
procedure TOSWBaseSceneObject.Sub_004CBD38(var rci: TRenderContextInfo);
var
  ShouldRenderSelf, ShouldRenderChildren: Boolean;
  ABox: TAABB;
begin
  if (OC3RenderTrace <> nil) and (OC3RenderTrace.Count < 20000) then
    OC3RenderTrace.Add(Format('render %s visible=%d children=%d culling=%d', [ClassName, Ord(FVisible),
      Ord(FChildren <> nil), Ord(rci.visibilityCulling)]));
  if rci.visibilityCulling in [vcObjectBased, vcHierarchical] then
  begin
    if rci.visibilityCulling = vcObjectBased then
    begin
      ShouldRenderSelf := (osNoVisibilityCulling in FObjectStyle)
        or not Sub_004A7E28(PAffineVector(Sub_004CA480)^, rci.rcci, Sub_004CA7DC);
      ShouldRenderChildren := FChildren <> nil;
    end
    else
    begin
      ABox := Sub_004CA6AC;
      ShouldRenderSelf := (osNoVisibilityCulling in FObjectStyle)
        or not Sub_004A8448(ABox.min, ABox.max, rci.rcci);
      ShouldRenderChildren := ShouldRenderSelf and (FChildren <> nil);
    end;
    if not (ShouldRenderSelf or ShouldRenderChildren) then
      Exit;
  end
  else
  begin
    ShouldRenderSelf := True;
    ShouldRenderChildren := FChildren <> nil;
  end;
  glPushMatrix;
  if ocTransformation in FChanges then
    Sub_004C9F24;
  glMultMatrixf(PGLfloat(FLocalMatrix));
  if ShouldRenderSelf then
  begin
    if FShowAxes then
      Sub_004C9CEC(rci, $CCCC);
    if (FGLObjectEffects <> nil) and (FGLObjectEffects.Count > 0) then
    begin
      if FGLObjectEffects.Sub_004CCE50(FScene.FCurrentBuffer, rci) then
      begin
        if osIgnoreDepthBuffer in FObjectStyle then
        begin
          StateCache(rci).Sub_0088F148(stDepthTest);
          Sub_004CBF58(rci, True, ShouldRenderChildren);
          StateCache(rci).Sub_0088F0F0(stDepthTest);
        end
        else
          Sub_004CBF58(rci, True, ShouldRenderChildren);
        if osDoesTemperWithColorsOrFaceWinding in FObjectStyle then
          StateCache(rci).Sub_0088F9FC;
        FGLObjectEffects.Sub_004CCEF0(FScene.FCurrentBuffer, rci);
      end;
    end
    else
    begin
      if osIgnoreDepthBuffer in FObjectStyle then
      begin
        StateCache(rci).Sub_0088F148(stDepthTest);
        Sub_004CBF58(rci, True, ShouldRenderChildren);
        StateCache(rci).Sub_0088F0F0(stDepthTest);
      end
      else
        Sub_004CBF58(rci, True, ShouldRenderChildren);
      if osDoesTemperWithColorsOrFaceWinding in FObjectStyle then
        StateCache(rci).Sub_0088F9FC;
    end;
  end
  else
  begin
    if (osIgnoreDepthBuffer in FObjectStyle) and FScene.FCurrentBuffer.FDepthTest then
    begin
      StateCache(rci).Sub_0088F148(stDepthTest);
      Sub_004CBF58(rci, False, ShouldRenderChildren);
      StateCache(rci).Sub_0088F0F0(stDepthTest);
    end
    else
      Sub_004CBF58(rci, False, ShouldRenderChildren);
  end;
  glPopMatrix;
end;

{ 0x4CBF58 DoRender }
procedure TOSWBaseSceneObject.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  if ARenderSelf then
  begin
    if (osDirectDraw in FObjectStyle) or rci.amalgamating then
      Sub_004C9A0C(rci)
    else
      glCallList(Sub_004C9928(rci));
  end;
  if ARenderChildren then
    Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
end;

{ 0x4CBFB4 RenderChildren: honours the objects sorting and visibility culling of the object }
procedure TOSWBaseSceneObject.Sub_004CBFB4(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo);
var
  I: Integer;
  ObjList: TPersistentObjectList;
  DistList: TSingleList;
  Obj: TOSWBaseSceneObject;
  OldSorting: TOSWObjectsSorting;
  OldCulling: TOSWVisibilityCulling;
begin
  if FChildren = nil then
    Exit;
  OldCulling := rci.visibilityCulling;
  if FVisibilityCulling <> vcInherited then
    rci.visibilityCulling := FVisibilityCulling;
  if FirstChildIndex = LastChildIndex then
  begin
    Obj := TOSWBaseSceneObject(FChildren.List^[FirstChildIndex]);
    if Obj.FVisible then
      Obj.Sub_004CBD38(rci);
  end
  else if FirstChildIndex < LastChildIndex then
  begin
    OldSorting := rci.objectsSorting;
    if FObjectsSorting <> osInherited then
      rci.objectsSorting := FObjectsSorting;
    case rci.objectsSorting of
      osNone:
        for I := FirstChildIndex to LastChildIndex do
        begin
          Obj := TOSWBaseSceneObject(FChildren.List^[I]);
          if Obj.FVisible then
            Obj.Sub_004CBD38(rci);
        end;
      osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst:
        begin
          DistList := TSingleList.Create;
          ObjList := TPersistentObjectList.Create;
          DistList.Capacity := LastChildIndex + 1;
          ObjList.Capacity := LastChildIndex + 1;
          case rci.objectsSorting of
            osRenderBlendedLast:
              for I := FirstChildIndex to LastChildIndex do
              begin
                Obj := TOSWBaseSceneObject(FChildren.List^[I]);
                if Obj.FVisible then
                  if not Obj.Sub_004C99EC then
                    Obj.Sub_004CBD38(rci)
                  else
                  begin
                    ObjList.Sub_0089DD90(Obj);
                    DistList.Sub_004AA7AC(1 + Obj.Sub_004CA638(rci.cameraPosition));
                  end;
              end;
            osRenderFarthestFirst:
              for I := FirstChildIndex to LastChildIndex do
              begin
                Obj := TOSWBaseSceneObject(FChildren.List^[I]);
                if Obj.FVisible then
                begin
                  ObjList.Sub_0089DD90(Obj);
                  DistList.Sub_004AA7AC(1 + Obj.Sub_004CA638(rci.cameraPosition));
                end;
              end;
            osRenderNearestFirst:
              for I := FirstChildIndex to LastChildIndex do
              begin
                Obj := TOSWBaseSceneObject(FChildren.List^[I]);
                if Obj.FVisible then
                begin
                  ObjList.Sub_0089DD90(Obj);
                  DistList.Sub_004AA7AC(-1 - Obj.Sub_004CA638(rci.cameraPosition));
                end;
              end;
          end;
          if DistList.Count > 0 then
          begin
            if DistList.Count > 1 then
              Sub_004A9254(0, DistList.Count - 1, DistList, ObjList);   { FastQuickSortLists }
            for I := ObjList.Count - 1 downto 0 do
              TOSWBaseSceneObject(ObjList.List^[I]).Sub_004CBD38(rci);
          end;
          ObjList.Free;
          DistList.Free;
        end;
    end;
    rci.objectsSorting := OldSorting;
  end;
  rci.visibilityCulling := OldCulling;
end;

{ 0x4CC248 NotifyChange }
procedure TOSWBaseSceneObject.Sub_00890854(Sender: TObject);
begin
  if (FScene <> nil) and not Sub_004CAC98 then
    FScene.Sub_00890854(Self);
end;

{ 0x4CC268 GetMatrix }
function TOSWBaseSceneObject.Sub_004CC268: TMatrix;
begin
  Sub_004C9F24;
  Result := FLocalMatrix^;
end;

{ 0x4CC288 MatrixAsAddress }
function TOSWBaseSceneObject.Sub_004CC288: PMatrix;
begin
  Sub_004C9F24;
  Result := FLocalMatrix;
end;

{ 0x4CC298 SetMatrix }
procedure TOSWBaseSceneObject.Sub_004CC298(const AValue: TMatrix);
begin
  FLocalMatrix^ := AValue;
  FDirection.DirectVector := Sub_004A34A0(FLocalMatrix^[2]);
  FUp.DirectVector := Sub_004A34A0(FLocalMatrix^[1]);
  FScaling.Sub_00890C60(Sub_004A3224(FLocalMatrix^[0]), Sub_004A3224(FLocalMatrix^[1]),
    Sub_004A3224(FLocalMatrix^[2]), 0);
  FPosition.DirectVector := FLocalMatrix^[3];
  Sub_004CB8DC;
end;

{ 0x4CC340 }
procedure TOSWBaseSceneObject.SetPosition(APosition: TOSWCoordinates);
begin
  FPosition.Sub_00890CA4(APosition.X, APosition.Y, APosition.Z);
end;

{ 0x4CC354 }
procedure TOSWBaseSceneObject.SetDirection(AVector: TOSWCoordinates);
begin
  if not Sub_004A38BC(PAffineVector(AVector.Sub_00890CCC)^) then
    FDirection.Sub_00890C10(AVector.X, AVector.Y, AVector.Z);
end;

{ 0x4CC37C }
procedure TOSWBaseSceneObject.SetUp(AVector: TOSWCoordinates);
begin
  if not Sub_004A38BC(PAffineVector(AVector.Sub_00890CCC)^) then
    FUp.Sub_00890C10(AVector.X, AVector.Y, AVector.Z);
end;

{ 0x4CC3A4 }
procedure TOSWBaseSceneObject.SetVisible(AValue: Boolean);
begin
  if FVisible <> AValue then
    FVisible := AValue;
end;

{ 0x4CC3B0 GetVisible }
function TOSWBaseSceneObject.Sub_004CC3B0: Boolean;
begin
  Result := FVisible;
end;

{ 0x4CC3B4 }
procedure TOSWBaseSceneObject.SetObjectsSorting(const Val: TOSWObjectsSorting);
begin
  if FObjectsSorting <> Val then
    FObjectsSorting := Val;
end;

{ 0x4CC3C0 }
procedure TOSWBaseSceneObject.SetVisibilityCulling(const Val: TOSWVisibilityCulling);
begin
  if FVisibilityCulling <> Val then
    FVisibilityCulling := Val;
end;

{ 0x4CC3CC }
procedure TOSWBaseSceneObject.SetBehaviours(const Val: TOSWBehaviours);
begin
  GetBehaviours.Assign(Val);
end;

{ 0x4CC3E4 }
function TOSWBaseSceneObject.GetBehaviours: TOSWBehaviours;
begin
  if not Assigned(FGLBehaviours) then
    FGLBehaviours := TOSWBehaviours.Create(Self);
  Result := FGLBehaviours;
end;

{ 0x4CC40C GetBehavioursStored }
function TOSWBaseSceneObject.Sub_004CC40C: Boolean;
begin
  Result := FGLBehaviours <> nil;
end;

{ 0x4CC418 }
procedure TOSWBaseSceneObject.SetEffects(const Val: TOSWObjectEffects);
begin
  GetEffects.Assign(Val);
end;

{ 0x4CC430 }
function TOSWBaseSceneObject.GetEffects: TOSWObjectEffects;
begin
  if not Assigned(FGLObjectEffects) then
    FGLObjectEffects := TOSWObjectEffects.Create(Self);
  Result := FGLObjectEffects;
end;

{ 0x4CC458 GetEffectsStored }
function TOSWBaseSceneObject.Sub_004CC458: Boolean;
begin
  Result := (FGLObjectEffects <> nil) and (FGLObjectEffects.Count > 0);
end;

{ 0x4CC470 SetScene }
procedure TOSWBaseSceneObject.Sub_004CC470(const Value: TOSWScene);
var
  I: Integer;
begin
  if Value <> FScene then
  begin
    if Assigned(FScene) then
      Sub_004C99B8;
    FScene := Value;
    if Assigned(FChildren) then
      for I := 0 to FChildren.Count - 1 do
        Sub_004C9D70(I).Sub_004CC470(FScene);
  end;
end;

{ 0x4CC4B8 Translate }
procedure TOSWBaseSceneObject.Sub_004CC4B8(TX, TY, TZ: Single);
begin
  FPosition.Sub_00890AF4(Sub_004A2144(TX, TY, TZ));
end;

{ 0x4CC4E4 IncludeObjectStyle }
procedure TOSWBaseSceneObject.Sub_004CC4E4(AStyle: TOSWObjectStyle);
begin
  if Ord(AStyle) <= 7 then
    Include(FObjectStyle, AStyle);
end;

{ 0x4CC4FC ExcludeObjectStyle }
procedure TOSWBaseSceneObject.Sub_004CC4FC(AStyle: TOSWObjectStyle);
begin
  Exclude(FObjectStyle, AStyle);
end;

{ 0x4CC514 IsSceneRootObject }
function TOSWBaseSceneObject.Sub_004CC514: Boolean;
begin
  Result := False;
end;

{ ------------------------------------------------------------------ TOSWBaseBehaviour }

{ 0x4CC518 }
constructor TOSWBaseBehaviour.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
end;

{ 0x4CC550 }
destructor TOSWBaseBehaviour.Destroy;
begin
  inherited Destroy;
end;

{ 0x4CC578 }
procedure TOSWBaseBehaviour.SetName(const Value: AnsiString);
begin
  inherited SetName(Value);
  if Assigned(vGLBehaviourNameChangeEvent) then
    vGLBehaviourNameChangeEvent(Self);
end;

{ 0x4CC59C }
procedure TOSWBaseBehaviour.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);                         { archive version }
end;

{ 0x4CC5B4 }
procedure TOSWBaseBehaviour.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;                             { archive version }
end;

{ 0x4CC5C8 OwnerBaseSceneObject }
function TOSWBaseBehaviour.Sub_004CC5C8: TOSWBaseSceneObject;
begin
  if Owner <> nil then
    Result := TOSWBaseSceneObject(Owner.Owner)
  else
    Result := nil;
end;

{ 0x4CC5D8 OwnerBaseSceneVisible }
function TOSWBaseBehaviour.Sub_004CC5D8: Boolean;
begin
  if Sub_004CC5C8 <> nil then
    Result := Sub_004CC5C8.Sub_004CC3B0
  else
    Result := False;
end;

{ 0x4CC5F8 DoProgress }
procedure TOSWBaseBehaviour.Sub_004CC5F8(const ProgressTime: TProgressTimes);
begin
end;

{ 0x4CC5FC LoadFromStruct: the behaviour name }
function TOSWBaseBehaviour.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  if Node <> nil then
  begin
    S := Node.Sub_00896BAC('Name', Name);
    SetName(S);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x4CC670 SaveToStruct: the class name and the behaviour name }
function TOSWBaseBehaviour.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    Node.Sub_008971C4('ClassName', ClassName);
    Node.Sub_008971C4('Name', Name);
    Result := True;
  end
  else
    Result := False;
end;

{ 0x4CC720 Reset }
procedure TOSWBaseBehaviour.Sub_004CC720;
begin
end;

{ 0x4CC724 BeforeDestroy }
procedure TOSWBaseBehaviour.Sub_004CC724;
begin
end;

{ 0x4CC728 GetBoolProperty }
function TOSWBaseBehaviour.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  Result := False;
end;

{ 0x4CC72C GetFloatProperty }
function TOSWBaseBehaviour.Sub_004CC72C(const AName: AnsiString): Single;
begin
  Result := 0;
end;

{ 0x4CC738 GetIntProperty }
function TOSWBaseBehaviour.Sub_004CC738(const AName: AnsiString): Integer;
begin
  Result := 0;
end;

{ 0x4CC73C GetStringProperty }
function TOSWBaseBehaviour.Sub_004CC73C(const AName: AnsiString): AnsiString;
begin
  Result := '';
end;

{ 0x4CC748 GetVectorProperty }
procedure TOSWBaseBehaviour.Sub_004CC748(const AName: AnsiString; var X, Y, Z, W: Single);
begin
  X := 0;
  Y := 0;
  Z := 0;
  W := 0;
end;

{ 0x4CC768 GetAffineVectorProperty }
procedure TOSWBaseBehaviour.Sub_004CC768(const AName: AnsiString; var X, Y, Z: Single);
begin
  X := 0;
  Y := 0;
  Z := 0;
end;

{ 0x4CC784 SetBoolProperty }
procedure TOSWBaseBehaviour.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
end;

{ 0x4CC788 SetFloatProperty }
procedure TOSWBaseBehaviour.Sub_004CC788(const AName: AnsiString; Value: Single);
begin
end;

{ 0x4CC790 SetIntProperty }
procedure TOSWBaseBehaviour.Sub_004CC790(const AName: AnsiString; Value: Integer);
begin
end;

{ 0x4CC794 SetStringProperty }
procedure TOSWBaseBehaviour.Sub_004CC794(const AName: AnsiString; const Value: AnsiString);
begin
end;

{ 0x4CC7BC SetVectorProperty }
procedure TOSWBaseBehaviour.Sub_004CC7BC(const AName: AnsiString; X, Y, Z, W: Single);
begin
end;

{ 0x4CC7C4 SetAffineVectorProperty }
procedure TOSWBaseBehaviour.Sub_004CC7C4(const AName: AnsiString; X, Y, Z: Single);
begin
end;

{ ------------------------------------------------------------------ TOSWBehaviours }

{ 0x4CC7CC }
constructor TOSWBehaviours.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
end;

{ 0x4CC804 }
function TOSWBehaviours.GetNamePath: AnsiString;
var
  S: AnsiString;
begin
  Result := ClassName;
  if GetOwner = nil then
    Exit;
  S := GetOwner.GetNamePath;
  if S = '' then
    Exit;
  Result := S + '.Behaviours';
end;

{ 0x4CC8B4 }
class function TOSWBehaviours.ItemsClass: TOSWCollectionItemClass;
begin
  Result := TOSWBehaviour;
end;

{ 0x4CC8BC GetBehaviour }
function TOSWBehaviours.Sub_004CC8BC(Index: Integer): TOSWBehaviour;
begin
  Result := TOSWBehaviour(GetItems(Index));
end;

{ 0x4CC8D0 }
function TOSWBehaviours.CanAdd(AClass: TOSWCollectionItemClass): Boolean;
begin
  Result := (not AClass.InheritsFrom(TOSWObjectEffect)) and (inherited CanAdd(AClass));
end;

{ 0x4CC900 DoProgress }
procedure TOSWBehaviours.Sub_004CC900(const ProgressTimes: TProgressTimes);
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
    TOSWBaseBehaviour(GetItems(I)).Sub_004CC5F8(ProgressTimes);
end;

{ ------------------------------------------------------------------ TOSWObjectEffect }

{ 0x4CC92C SetDeferred: keeps the deferred count of the owner collection }
procedure TOSWObjectEffect.Sub_004CC92C(const Val: Boolean);
begin
  if (Val <> FDeferred) and (Owner <> nil) then
  begin
    if FDeferred then
      Dec(TOSWObjectEffects(Owner).FDeferredCount)
    else
      Inc(TOSWObjectEffects(Owner).FDeferredCount);
    FDeferred := Val;
  end;
end;

{ 0x4CC950 }
procedure TOSWObjectEffect.WriteToFiler(Writer: TWriter);
begin
  inherited WriteToFiler(Writer);
  Writer.WriteInteger(0);                         { archive version }
  Writer.WriteBoolean(FDeferred);
end;

{ 0x4CC978 }
procedure TOSWObjectEffect.ReadFromFiler(Reader: TReader);
begin
  inherited ReadFromFiler(Reader);
  Reader.ReadInteger;                             { archive version }
  Sub_004CC92C(Reader.ReadBoolean);
end;

{ 0x4CC9A4 }
constructor TOSWObjectEffect.Create(AOwner: TOSWCollection);
begin
  inherited Create(AOwner);
  FDeferred := False;
end;

{ 0x4CC9E0 }
destructor TOSWObjectEffect.Destroy;
begin
  Sub_004CC92C(False);
  inherited Destroy;
end;

{ 0x4CCA10 }
procedure TOSWObjectEffect.Assign(Source: TPersistent);
begin
  if Source is TOSWObjectEffect then
    Sub_004CC92C(TOSWObjectEffect(Source).FDeferred);
  inherited Assign(Source);
end;

{ 0x4CCA40 SetBoolProperty: 'Deferred' }
procedure TOSWObjectEffect.Sub_004CC784(const AName: AnsiString; Value: Boolean);
begin
  if SameText(AName, 'Deferred') then
    Sub_004CC92C(Value);
end;

{ 0x4CCA7C GetBoolProperty: 'Deferred' }
function TOSWObjectEffect.Sub_004CC728(const AName: AnsiString): Boolean;
begin
  if SameText(AName, 'Deferred') then
    Result := FDeferred
  else
    Result := False;
end;

{ 0x4CCAB4 LoadFromStruct }
function TOSWObjectEffect.Sub_004CC5FC(Node: TOSWParserStruct): Boolean;
begin
  Result := inherited Sub_004CC5FC(Node);
  if Node <> nil then
    Sub_004CC92C(Node.Sub_008967B4('Deferred', FDeferred));
end;

{ 0x4CCAFC SaveToStruct }
function TOSWObjectEffect.Sub_004CC670(Node: TOSWParserStruct): Boolean;
begin
  Result := inherited Sub_004CC670(Node);
  if Node <> nil then
    Node.Sub_00896E90('Deferred', FDeferred);
end;

{ 0x4CCB3C IsPreEffect }
function TOSWObjectEffect.Sub_004CCB3C: Boolean;
begin
  Result := False;
end;

{ 0x4CCB40 IsPostEffect }
function TOSWObjectEffect.Sub_004CCB40: Boolean;
begin
  Result := False;
end;

{ 0x4CCB44 IsAfterEffect }
function TOSWObjectEffect.Sub_004CCB44: Boolean;
begin
  Result := False;
end;

{ 0x4CCB48 IsDrawArrays }
function TOSWObjectEffect.Sub_004CCB48: Boolean;
begin
  Result := False;
end;

{ 0x4CCB4C Render }
procedure TOSWObjectEffect.Sub_004CCB4C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
end;

{ 0x4CCB50 PreRender }
procedure TOSWObjectEffect.Sub_004CCB50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
end;

{ 0x4CCB54 PostRender }
procedure TOSWObjectEffect.Sub_004CCB54(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
begin
end;

{ 0x4CCB58 PreRenderDrawArrays }
procedure TOSWObjectEffect.Sub_004CCB58(var rci: TRenderContextInfo);
begin
end;

{ 0x4CCB5C PostRenderDrawArrays }
procedure TOSWObjectEffect.Sub_004CCB5C(var rci: TRenderContextInfo);
begin
end;

{ 0x4CCB60 DoApplyDrawArrays }
procedure TOSWObjectEffect.Sub_004CCB60(var rci: TRenderContextInfo);
begin
end;

{ 0x4CCB64 DoUnApplyDrawArrays }
procedure TOSWObjectEffect.Sub_004CCB64(var rci: TRenderContextInfo);
begin
end;

{ 0x4CCB68 GetOwnerAlphaBlend }
function TOSWObjectEffect.Sub_004CCB68: Single;
begin
  if Owner <> nil then
    Result := TOSWObjectEffects(Owner).FAlpha
  else
    Result := 1;
end;

{ 0x4CCB84 SetOwnerAlphaBlend }
procedure TOSWObjectEffect.Sub_004CCB84(Value: Single);
begin
  if Owner <> nil then
    TOSWObjectEffects(Owner).FAlpha := Value;
end;

{ 0x4CCB98 }
function TOSWObjectPostEffect.Sub_004CCB40: Boolean;
begin
  Result := True;
end;

{ 0x4CCB9C }
function TOSWObjectPrePostEffect.Sub_004CCB3C: Boolean;
begin
  Result := True;
end;

{ 0x4CCBA0 }
function TOSWObjectPrePostEffect.Sub_004CCB40: Boolean;
begin
  Result := True;
end;

{ ------------------------------------------------------------------ TOSWObjectEffects }

{ 0x4CCBA4 }
constructor TOSWObjectEffects.Create(AOwner: TPersistent);
begin
  FDeferredCount := 0;
  FAlpha := 1.0;
  inherited Create(AOwner);
end;

{ 0x4CCBE8 }
function TOSWObjectEffects.GetNamePath: AnsiString;
var
  S: AnsiString;
begin
  Result := ClassName;
  if GetOwner = nil then
    Exit;
  S := GetOwner.GetNamePath;
  if S = '' then
    Exit;
  Result := S + '.Effects';
end;

{ 0x4CCC98 }
class function TOSWObjectEffects.ItemsClass: TOSWCollectionItemClass;
begin
  Result := TOSWObjectEffect;
end;

{ 0x4CCCA0 GetEffect }
function TOSWObjectEffects.Sub_004CCCA0(Index: Integer): TOSWObjectEffect;
begin
  Result := TOSWObjectEffect(GetItems(Index));
end;

{ 0x4CCCB4 BeforeDestroyItem }
procedure TOSWObjectEffects.ItemDeleting(Item: TOSWCollectionItem);
begin
  TOSWBaseBehaviour(Item).Sub_004CC724;
  TOSWObjectEffect(Item).Sub_004CC92C(False);
end;

{ 0x4CCCD0 }
function TOSWObjectEffects.CanAdd(AClass: TOSWCollectionItemClass): Boolean;
begin
  Result := AClass.InheritsFrom(TOSWObjectEffect) and (inherited CanAdd(AClass));
end;

{ 0x4CCD00 DoProgress }
procedure TOSWObjectEffects.Sub_004CCD00(const ProgressTime: TProgressTimes);
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
    TOSWObjectEffect(GetItems(I)).Sub_004CC5F8(ProgressTime);
end;

{ 0x4CCD2C RenderPreEffectsImmediate }
procedure TOSWObjectEffects.Sub_004CCD2C(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
var
  I: Integer;
  Effect: TOSWObjectEffect;
begin
  for I := 0 to Count - 1 do
  begin
    Effect := TOSWObjectEffect(GetItems(I));
    if Effect.Sub_004CCB3C then
      Effect.Sub_004CCB50(SceneBuffer, rci);
  end;
end;

{ 0x4CCD80 RenderPostEffectsImmediate }
procedure TOSWObjectEffects.Sub_004CCD80(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
var
  I: Integer;
  Effect: TOSWObjectEffect;
begin
  for I := 0 to Count - 1 do
  begin
    Effect := TOSWObjectEffect(GetItems(I));
    if Effect.Sub_004CCB40 then
      Effect.Sub_004CCB54(SceneBuffer, rci)
    else if Effect.Sub_004CCB44 and (SceneBuffer <> nil) then
      SceneBuffer.FAfterRenderEffects.Sub_0089DD90(GetItems(I));
  end;
end;

{ 0x4CCE00 RequestPreEffects: defers the owner to the buffer's deferred list }
function TOSWObjectEffects.Sub_004CCE00(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo): Boolean;
var
  OwnerObject: TOSWBaseSceneObject;
begin
  if (FDeferredCount > 0) and not rci.partitionRendering then
  begin
    OwnerObject := TOSWBaseSceneObject(Owner);
    SceneBuffer.Sub_004D2958(OwnerObject, OwnerObject.Sub_004CA638(rci.cameraPosition) + 1, True);
    Result := False;
  end
  else
    Result := True;
end;

{ 0x4CCE50 RenderPreEffects: defers the owner, or runs the pre-render effects }
function TOSWObjectEffects.Sub_004CCE50(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo): Boolean;
var
  I: Integer;
  Effect: TOSWObjectEffect;
  OwnerObject: TOSWBaseSceneObject;
begin
  if (FDeferredCount > 0) and not rci.partitionRendering then
  begin
    OwnerObject := TOSWBaseSceneObject(Owner);
    SceneBuffer.Sub_004D2958(OwnerObject, OwnerObject.Sub_004CA638(rci.cameraPosition) + 1, True);
    Result := False;
  end
  else
  begin
    for I := 0 to Count - 1 do
    begin
      Effect := TOSWObjectEffect(GetItems(I));
      if Effect.Sub_004CCB3C then
        Effect.Sub_004CCB50(SceneBuffer, rci);
    end;
    Result := True;
  end;
end;

{ 0x4CCEF0 RenderPostEffects }
procedure TOSWObjectEffects.Sub_004CCEF0(SceneBuffer: TOSWSceneBuffer; var rci: TRenderContextInfo);
var
  I: Integer;
  Effect: TOSWObjectEffect;
begin
  for I := 0 to Count - 1 do
  begin
    Effect := TOSWObjectEffect(GetItems(I));
    if Effect.Sub_004CCB40 then
      Effect.Sub_004CCB54(SceneBuffer, rci)
    else if Effect.Sub_004CCB44 and (SceneBuffer <> nil) then
      SceneBuffer.FAfterRenderEffects.Sub_0089DD90(GetItems(I));
  end;
end;

{ 0x4CCF70 RenderPreEffectsDrawArrays }
procedure TOSWObjectEffects.Sub_004CCF70(var rci: TRenderContextInfo);
var
  I: Integer;
  Effect: TOSWObjectEffect;
begin
  for I := 0 to Count - 1 do
  begin
    Effect := TOSWObjectEffect(GetItems(I));
    if Effect.Sub_004CCB48 and Effect.Sub_004CCB3C then
      Effect.Sub_004CCB58(rci);
  end;
end;

{ 0x4CCFBC RenderPostEffectsDrawArrays }
procedure TOSWObjectEffects.Sub_004CCFBC(var rci: TRenderContextInfo);
var
  I: Integer;
  Effect: TOSWObjectEffect;
begin
  for I := 0 to Count - 1 do
  begin
    Effect := TOSWObjectEffect(GetItems(I));
    if Effect.Sub_004CCB48 and Effect.Sub_004CCB40 then
      Effect.Sub_004CCB5C(rci);
  end;
end;

{ ------------------------------------------------------------------ TOSWCustomSceneObject }

{ 0x4CD008 }
constructor TOSWCustomSceneObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMaterial := TOSWMaterial.Create(Self);
end;

{ 0x4CD054 }
destructor TOSWCustomSceneObject.Destroy;
begin
  inherited Destroy;
  FMaterial.Free;
end;

{ 0x4CD084 }
procedure TOSWCustomSceneObject.Assign(Source: TPersistent);
begin
  if Source is TOSWCustomSceneObject then
  begin
    FMaterial.Assign(TOSWCustomSceneObject(Source).FMaterial);
    FHint := TOSWCustomSceneObject(Source).FHint;
  end;
  inherited Assign(Source);
end;

{ 0x4CD0D0 Blended }
function TOSWCustomSceneObject.Sub_004C99EC: Boolean;
begin
  Result := FMaterial.Sub_004EFD28;
end;

{ 0x4CD0DC }
procedure TOSWCustomSceneObject.Loaded;
begin
  inherited Loaded;
  FMaterial.Sub_004EF41C;   { Loaded }
end;

{ 0x4CD0F4 }
procedure TOSWCustomSceneObject.SetMaterial(AValue: TOSWMaterial);
begin
  FMaterial.Assign(AValue);
end;

{ 0x4CD104 DestroyHandle }
procedure TOSWCustomSceneObject.Sub_004C99A8;
begin
  inherited Sub_004C99A8;
  FMaterial.Sub_004EFD18;                         { DestroyHandles, 0x4CD114 }
end;

{ 0x4CD11C DoRender: material passes }
procedure TOSWCustomSceneObject.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  if ARenderSelf then
  begin
    if FScene <> nil then
      FScene.FRenderedObject := Self;
    if not rci.ignoreMaterials then
    begin
      FMaterial.Sub_004EF810(rci);                { Apply }
      repeat
        if (osDirectDraw in FObjectStyle) or rci.amalgamating then
          Sub_004C9A0C(rci)
        else
          glCallList(Sub_004C9928(rci));
      until not FMaterial.Sub_004EFAFC(rci);      { UnApply: True while more passes }
    end
    else
    begin
      if (osDirectDraw in FObjectStyle) or rci.amalgamating then
        Sub_004C9A0C(rci)
      else
        glCallList(Sub_004C9928(rci));
    end;
  end;
  if ARenderChildren then
    Sub_004CBFB4(0, FChildren.Count - 1, rci);
end;

{ ------------------------------------------------------------------ TOSWSceneRootObject }

{ 0x4CD1D8 }
constructor TOSWSceneRootObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := FObjectStyle + [osDirectDraw];
  FScene := TOSWScene(AOwner);
end;

{ 0x4CD228 IsSceneRootObject }
function TOSWSceneRootObject.Sub_004CC514: Boolean;
begin
  Result := True;
end;

{ ------------------------------------------------------------------ TOSWCamera }

{ 0x4CD22C }
constructor TOSWCamera.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFocalLength := 50;
  FDepthOfView := 100;
  FNearPlaneBias := 1;
  FDirection.Sub_00890910(Sub_004A21E8(0, 0, -1, 0));    { Initialize }
  FCameraStyle := csPerspective;
  FSceneScaleX := 1;
  FSceneScaleY := 1;
end;

{ 0x4CD2C4 }
destructor TOSWCamera.Destroy;
begin
  SetTargetObject(nil);
  inherited Destroy;
end;

{ 0x4CD2F4 AbsoluteVectorToTarget }
function TOSWCamera.Sub_004CD2F4: TVector;
begin
  if FTargetObject <> nil then
  begin
    Sub_004A25C4(FTargetObject.Sub_004CA480^, Sub_004CA480^, Result);
    Sub_004A3418(Result);
  end
  else
    Result := Sub_004CA360;
end;

{ The frustum of 0x4CD334 / 0x4CD798 / 0x4CDD9C: extents of the near plane from the viewport, the window size,
  the scene scales and the near plane distance (all Double as in the game code). }
procedure CameraFrustum(Camera: TOSWCamera; const Viewport: TRectangle; Width, Height: Integer;
  FocalLength, SceneScaleX, SceneScaleY: Single; out vLeft, vRight, vBottom, vTop: Double);
var
  MaxDim, Ratio, F: Double;
begin
  MaxDim := Width;
  if Height > MaxDim then
    MaxDim := Height;
  if Camera.FCameraStyle in [csPerspective, csInfinitePerspective] then
    F := Camera.FNearPlaneBias / (Width * SceneScaleX)
  else
    F := 100 * Camera.FNearPlaneBias / (Width * FocalLength * SceneScaleX);
  Ratio := (2 * Viewport.Width + 2 * Viewport.Left - Width) * F;
  vRight := Ratio * Width / (2 * MaxDim);
  Ratio := (Width - 2 * Viewport.Left) * F;
  vLeft := -Ratio * Width / (2 * MaxDim);
  if Camera.FCameraStyle in [csPerspective, csInfinitePerspective] then
    F := Camera.FNearPlaneBias / (Height * SceneScaleY)
  else
    F := 100 * Camera.FNearPlaneBias / (Height * FocalLength * SceneScaleY);
  Ratio := (2 * Viewport.Height + 2 * Viewport.Top - Height) * F;
  vTop := Ratio * Height / (2 * MaxDim);
  Ratio := (Height - 2 * Viewport.Top) * F;
  vBottom := -Ratio * Height / (2 * MaxDim);
end;

procedure InfinitePerspective(vLeft, vRight, vBottom, vTop, vNear: Double; Epsilon: Single);
var
  Mat: TMatrix;
begin
  Mat := IdentityHmgMatrix;
  Mat[0][0] := 2 * vNear / (vRight - vLeft);
  Mat[1][1] := 2 * vNear / (vTop - vBottom);
  Mat[2][0] := (vRight + vLeft) / (vRight - vLeft);
  Mat[2][1] := (vTop + vBottom) / (vTop - vBottom);
  Mat[2][2] := Epsilon - 1;
  Mat[2][3] := -1;
  Mat[3][2] := vNear * (Epsilon - 2);
  Mat[3][3] := 0;
  glMultMatrixf(@Mat);
end;

const
  cInfPerspEpsilon1: Single = 1e-4;               { 0x8F4DEC }
  cInfPerspEpsilon2: Single = 1e-4;               { 0x8F4DF0 }
  cInfPerspEpsilon3: Single = 1e-4;               { 0x8F4DF4 }

{ 0x4CD334 ApplyProjection: the projection with an explicit far plane distance }
procedure TOSWCamera.Sub_004CD334(const Viewport: TRectangle; Width, Height: Integer; DPI: Integer; FarPlane: Single);
var
  vLeft, vRight, vBottom, vTop, vNear, vFar, MaxDim: Double;
begin
  if (Width <= 0) or (Height <= 0) then
    Exit;
  if FCameraStyle = csOrtho2D then
  begin
    gluOrtho2D(0, Width, 0, Height);
    Exit;
  end;
  if FCameraStyle = csCustom then
  begin
    if Assigned(FOnCustomPerspective) then
      FOnCustomPerspective(Viewport, Width, Height, DPI, FViewPortRadius);
    Exit;
  end;
  CameraFrustum(Self, Viewport, Width, Height, FFocalLength, FSceneScaleX, FSceneScaleY,
    vLeft, vRight, vBottom, vTop);
  MaxDim := Width;
  if Height > MaxDim then
    MaxDim := Height;
  vNear := FFocalLength * 2 * DPI / (25.4 * MaxDim) * FNearPlaneBias;
  vFar := vNear + FarPlane;
  case FCameraStyle of
    csPerspective: glFrustum(vLeft, vRight, vBottom, vTop, vNear, vFar);
    csInfinitePerspective: InfinitePerspective(vLeft, vRight, vBottom, vTop, vNear, cInfPerspEpsilon1);
    csOrthogonal: glOrtho(vLeft, vRight, vBottom, vTop, vNear, vFar);
  end;
end;

{ 0x4CD798 ApplyProjectionFocalLength: the projection with an explicit focal length and scene scales }
procedure TOSWCamera.Sub_004CD798(const Viewport: TRectangle; Width, Height: Integer; DPI: Integer;
  AFocalLength, AScaleX, AScaleY: Single);
var
  vLeft, vRight, vBottom, vTop, vNear, vFar, MaxDim: Double;
begin
  if (Width <= 0) or (Height <= 0) then
    Exit;
  if FCameraStyle = csOrtho2D then
  begin
    gluOrtho2D(0, Width, 0, Height);
    Exit;
  end;
  if FCameraStyle = csCustom then
  begin
    if Assigned(FOnCustomPerspective) then
      FOnCustomPerspective(Viewport, Width, Height, DPI, FViewPortRadius);
    Exit;
  end;
  CameraFrustum(Self, Viewport, Width, Height, AFocalLength, AScaleX, AScaleY, vLeft, vRight, vBottom, vTop);
  MaxDim := Width;
  if Height > MaxDim then
    MaxDim := Height;
  vNear := AFocalLength * 2 * DPI / (25.4 * MaxDim) * FNearPlaneBias;
  vFar := vNear + FDepthOfView;
  case FCameraStyle of
    csPerspective: glFrustum(vLeft, vRight, vBottom, vTop, vNear, vFar);
    csInfinitePerspective: InfinitePerspective(vLeft, vRight, vBottom, vTop, vNear, cInfPerspEpsilon2);
    csOrthogonal: glOrtho(vLeft, vRight, vBottom, vTop, vNear, vFar);
  end;
end;

{ 0x4CDBDC Apply: the model view of the camera }
procedure TOSWCamera.Sub_004CDBDC;
var
  V, D, AbsPos: TVector;
  M: TMatrix;
begin
  if Assigned(FOnCustomApply) then
    FOnCustomApply(Self)
  else
  begin
    if FTargetObject <> nil then
    begin
      V := FTargetObject.Sub_004CA480^;
      AbsPos := Sub_004CA480^;
      Sub_004A25C4(V, AbsPos, D);
      Sub_004A3418(D);
      FLastDirection := D;
      gluLookAt(AbsPos[0], AbsPos[1], AbsPos[2], V[0], V[1], V[2], FUp.X, FUp.Y, FUp.Z);
    end
    else
    begin
      M := FParent.Sub_004CA154^;
      AbsPos := Sub_004CA480^;
      V := Sub_004A4814(FDirection.DirectVector, M);
      FLastDirection := V;
      D := Sub_004A4814(FUp.DirectVector, M);
      gluLookAt(AbsPos[0], AbsPos[1], AbsPos[2], AbsPos[0] + V[0], AbsPos[1] + V[1], AbsPos[2] + V[2],
        D[0], D[1], D[2]);
    end;
    Sub_004CB884;
  end;
end;

{ 0x4CDD9C ApplyPerspective }
procedure TOSWCamera.Sub_004CDD9C(const Viewport: TRectangle; Width, Height: Integer; DPI: Integer);
var
  vLeft, vRight, vBottom, vTop, vFar, MaxDim: Double;
begin
  if (Width <= 0) or (Height <= 0) then
    Exit;
  if FCameraStyle = csOrtho2D then
  begin
    gluOrtho2D(0, Width, 0, Height);
    FNearPlane := -1;
    FViewPortRadius := Sub_004A31C8(Width, Height) / 2;
  end
  else if FCameraStyle = csCustom then
  begin
    FViewPortRadius := Sub_004A31C8(Width, Height) / 2;
    if Assigned(FOnCustomPerspective) then
      FOnCustomPerspective(Viewport, Width, Height, DPI, FViewPortRadius);
  end
  else
  begin
    CameraFrustum(Self, Viewport, Width, Height, FFocalLength, FSceneScaleX, FSceneScaleY,
      vLeft, vRight, vBottom, vTop);
    MaxDim := Width;
    if Height > MaxDim then
      MaxDim := Height;
    FNearPlane := FFocalLength * 2 * DPI / (25.4 * MaxDim) * FNearPlaneBias;
    vFar := FNearPlane + FDepthOfView;
    case FCameraStyle of
      csPerspective: glFrustum(vLeft, vRight, vBottom, vTop, FNearPlane, vFar);
      csInfinitePerspective: InfinitePerspective(vLeft, vRight, vBottom, vTop, FNearPlane, cInfPerspEpsilon3);
      csOrthogonal: glOrtho(vLeft, vRight, vBottom, vTop, FNearPlane, vFar);
    end;
    FViewPortRadius := Sub_004A31C8(vRight, vTop) / FNearPlane;
  end;
end;

{ 0x4CE23C DoBaseRender: renders a list of objects from this camera into the current buffer }
procedure TOSWCamera.Sub_004CE23C(const AViewport: TRectangle; DPI: Integer; Objects: TPersistentObjectList;
  var Arci: TRenderContextInfo; UseRci: Boolean; var ModelView: TMatrix; ApplyCamera: Boolean);
var
  SavedCamera: TOSWCamera;
  rci: TRenderContextInfo;
  Proj, MV: TMatrix;
  I: Integer;
  Obj: TOSWBaseSceneObject;
  Buffer: TOSWSceneBuffer;
begin
  glViewport(AViewport.Left, AViewport.Top, AViewport.Width, AViewport.Height);
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glMatrixMode(GL_PROJECTION);
  glLoadIdentity;
  Sub_004CDD9C(AViewport, AViewport.Width, AViewport.Height, DPI);
  glGetFloatv(GL_PROJECTION_MATRIX, @Proj);
  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity;
  SavedCamera := FScene.FCurrentGLCamera;
  FScene.FCurrentGLCamera := Self;
  MV := ModelView;
  if ApplyCamera then
  begin
    Sub_004CDBDC;
    glMultMatrixf(@ModelView);
    glGetFloatv(GL_MODELVIEW_MATRIX, @ModelView);
  end
  else
    glLoadMatrixf(@ModelView);
  Buffer := FScene.FCurrentBuffer;
  Buffer.Sub_004D1950(ModelView);
  Buffer.Sub_004D19F8(Proj);
  if UseRci then
  begin
    for I := 0 to Objects.Count - 1 do
    begin
      Obj := TOSWBaseSceneObject(Objects.Sub_0089DF30(I));
      if Obj.FVisible then
      begin
        glPushMatrix;
        glMultMatrixf(PGLfloat(Obj.Sub_004CA154));
        Obj.Sub_004CBF58(Arci, True, Obj.Sub_004C9D90 > 0);
        glPopMatrix;
      end;
    end;
  end
  else
  begin
    FillChar(rci, SizeOf(rci), 0);
    rci.scene := FScene;
    rci.objectsSorting := FScene.FObjectsSorting;
    rci.visibilityCulling := FScene.FVisibilityCulling;
    rci.bufferFaceCull := Buffer.FFaceCulling;
    rci.drawState := dsRendering;
    rci.sceneAmbientColor := Buffer.FAmbientColor.Color;
    rci.cameraPosition := Sub_004A4814(Sub_004CA480^, MV);
    rci.cameraDirection := Sub_004A4814(FLastDirection, MV);
    Sub_004A3418(rci.cameraDirection);
    rci.cameraDirection[3] := 0;
    rci.rcci.origin := rci.cameraPosition;
    rci.rcci.clippingDirection := rci.cameraDirection;
    rci.rcci.viewPortRadius := FViewPortRadius;
    rci.rcci.farClippingDistance := FNearPlane + FDepthOfView;
    rci.rcci.frustum := Sub_004A7D00(Sub_004A405C(ModelView, Proj));
    rci.viewPortSize.cx := AViewport.Width;
    rci.viewPortSize.cy := AViewport.Height;
    rci.renderDPI := Buffer.FRenderDPI;
    rci.modelViewMatrix := @ModelView;
    rci.GLStates := Buffer.FGLStates;
    rci.proxySubObject := False;
    rci.ignoreMaterials := (roNoColorBuffer in Buffer.FContextOptions) or (rci.drawState = dsPicking);
    for I := 0 to Objects.Count - 1 do
    begin
      Obj := TOSWBaseSceneObject(Objects.Sub_0089DF30(I));
      if Obj.FVisible then
      begin
        glPushMatrix;
        glMultMatrixf(PGLfloat(Obj.Sub_004CA154));
        Obj.Sub_004CBF58(rci, True, Obj.Sub_004C9D90 > 0);
        glPopMatrix;
      end;
    end;
  end;
  Buffer.Sub_004D19AC;
  Buffer.Sub_004D1A54;
  FScene.FCurrentGLCamera := SavedCamera;
  glViewport(Buffer.FViewPort.Left, Buffer.FViewPort.Top, Buffer.FViewPort.Width, Buffer.FViewPort.Height);
  glMatrixMode(GL_PROJECTION);
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
  glMatrixMode(GL_PROJECTION);
end;

{ 0x4CE638 }
procedure TOSWCamera.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FTargetObject) then
    SetTargetObject(nil);
  inherited Notification(AComponent, Operation);
end;

{ 0x4CE668 }
procedure TOSWCamera.SetTargetObject(const Val: TOSWBaseSceneObject);
begin
  if FTargetObject <> Val then
  begin
    if FTargetObject <> nil then
      FTargetObject.RemoveFreeNotification(Self);
    FTargetObject := Val;
    if FTargetObject <> nil then
      FTargetObject.FreeNotification(Self);
    Sub_004CB8DC;
  end;
end;

{ 0x4CE6A4 MoveAroundTarget }
procedure TOSWCamera.Sub_004CE6A4(PitchDelta, TurnDelta: Single);
var
  OriginalT2C, NormalT2C, NormalCameraRight, NewPos: TVector;
  PitchNow, Dist: Single;
begin
  if FTargetObject <> nil then
  begin
    { normalT2C points away from the direction the camera is looking }
    OriginalT2C := FPosition.DirectVector;
    Sub_004A229C(NormalT2C, OriginalT2C);
    Dist := Sub_004A3224(NormalT2C);
    Sub_004A3418(NormalT2C);
    { normalRight points to the camera's right; the camera is pitching around this axis }
    NormalCameraRight := Sub_004A2A94(FUp.DirectVector, NormalT2C);
    if Sub_004A3224(NormalCameraRight) < 0.001 then
      Sub_004A227C(NormalCameraRight, XVector, 0)
    else
      Sub_004A3418(NormalCameraRight);
    { calculate the current pitch: 0 is looking down and Pi is looking up }
    PitchNow := Sub_004A67B8(Sub_004A29E8(FUp.DirectVector, NormalT2C));
    PitchNow := Sub_004A6E64(PitchNow + Sub_004A64E4(PitchDelta), 0 + 0.025, Pi - 0.025);
    { create a new vector pointing up and then rotate it down into the new position }
    Sub_004A229C(NormalT2C, FUp.DirectVector);
    Sub_004A3AC4(NormalT2C, PAffineVector(@NormalCameraRight)^, -PitchNow);
    Sub_004A3AC4(NormalT2C, PAffineVector(FUp.Sub_00890CCC)^, -Sub_004A64E4(TurnDelta));
    Sub_004A35F4(NormalT2C, Dist);
    NewPos := Sub_004A238C(FPosition.DirectVector, Sub_004A257C(NormalT2C, OriginalT2C));
    FPosition.Sub_00890CD0(NewPos);
  end;
end;

{ 0x4CE7FC AdjustDistanceToTarget }
procedure TOSWCamera.Sub_004CE7FC(DistanceRatio: Single);
var
  V: TVector;
begin
  if FTargetObject <> nil then
  begin
    { calculate vector from target to camera in absolute coordinates }
    Sub_004A257C(Sub_004CA480^, FTargetObject.Sub_004CA480^, V);
    { ratio -> translation vector }
    Sub_004A35F4(V, -(1 - DistanceRatio));
    Sub_004A2430(V, Sub_004CA480^);
    if FParent <> nil then
      V := FParent.Sub_004CA4D8(V);
    FPosition.Sub_00890CD0(V);
  end;
end;

{ 0x4CE890 }
procedure TOSWCamera.SetDepthOfView(AValue: Single);
begin
  if FDepthOfView <> AValue then
  begin
    FDepthOfView := AValue;
    Sub_004CB8DC;   { slot 42 TransformationChanged, as the original }
  end;
end;

{ 0x4CE8BC }
procedure TOSWCamera.SetFocalLength(AValue: Single);
begin
  if AValue <= 0 then
    AValue := 1;
  if FFocalLength <> AValue then
  begin
    FFocalLength := AValue;
    Sub_004CB8DC;   { slot 42 TransformationChanged, as the original }
  end;
end;

{ 0x4CE900 GetFieldOfView }
function TOSWCamera.Sub_004CE900(const AViewportDimension: Single): Single;
begin
  if FFocalLength = 0 then
    Result := 0
  else
    Result := Sub_004A64F4(Sub_004A6828(AViewportDimension * 0.5, FFocalLength) * 2);
end;

{ 0x4CE96C SetFieldOfView }
procedure TOSWCamera.Sub_004CE96C(const AFieldOfView, AViewportDimension: Single);
begin
  SetFocalLength(AViewportDimension / (Sub_004A6914(Sub_004A64B8(AFieldOfView / 2)) * 2));
end;

{ 0x4CE9B4 GetZFar }
function TOSWCamera.Sub_004CE9B4: Double;
begin
  Result := FNearPlane + FDepthOfView;
end;

{ 0x4CE9D0 GetZNear }
function TOSWCamera.Sub_004CE9D0: Double;
begin
  Result := FNearPlane;
end;

{ 0x4CE9E4 }
procedure TOSWCamera.SetCameraStyle(const Val: TOSWCameraStyle);
begin
  if FCameraStyle <> Val then
    FCameraStyle := Val;
end;

{ 0x4CE9F4 }
procedure TOSWCamera.SetSceneScaleX(Value: Single);
begin
  if Value = 0 then
    Value := 1;
  if FSceneScaleX <> Value then
    FSceneScaleX := Value;
end;

{ 0x4CEA30 }
procedure TOSWCamera.SetSceneScaleY(Value: Single);
begin
  if Value = 0 then
    Value := 1;
  if FSceneScaleY <> Value then
    FSceneScaleY := Value;
end;

{ 0x4CEA6C }
function TOSWCamera.IsStoredSceneScaleX: Boolean;
begin
  Result := (FSceneScaleX <> 1) and (FSceneScaleY <> 1);
end;

{ 0x4CEA9C }
procedure TOSWCamera.SetNearPlaneBias(Value: Single);
begin
  if Value <= 0 then
    Value := 1;
  if FNearPlaneBias <> Value then
    FNearPlaneBias := Value;
end;

{ 0x4CEAD8 }
function TOSWCamera.IsStoredNearPlaneBias: Boolean;
begin
  Result := FNearPlaneBias <> 1;
end;

{ 0x4CEAF4 DoRender: only the children }
procedure TOSWCamera.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  if ARenderChildren and (Sub_004C9D90 > 0) then
    Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
end;

{ 0x4CEB2C RayCastIntersect }
function TOSWCamera.Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
begin
  Result := False;
end;

{ ------------------------------------------------------------------ TOSWImmaterialSceneObject }

{ 0x4CEB38 DoRender (no material) }
procedure TOSWImmaterialSceneObject.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  if ARenderSelf then
  begin
    if (osDirectDraw in FObjectStyle) or rci.amalgamating then
      Sub_004C9A0C(rci)
    else
      glCallList(Sub_004C9928(rci));
  end;
  if ARenderChildren then
    Sub_004CBFB4(0, FChildren.Count - 1, rci);
end;

{ ------------------------------------------------------------------ TOSWCameraInvariantObject }

{ 0x4CEB94 }
constructor TOSWCameraInvariantObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCamInvarianceMode := cimNone;
end;

{ 0x4CEBD0 }
procedure TOSWCameraInvariantObject.Assign(Source: TPersistent);
begin
  if Source is TOSWCameraInvariantObject then
    FCamInvarianceMode := TOSWCameraInvariantObject(Source).FCamInvarianceMode;
  inherited Assign(Source);
end;

{ 0x4CEC00 DoRender }
procedure TOSWCameraInvariantObject.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  M: TMatrix;
begin
  if FCamInvarianceMode <> cimNone then
  begin
    glPushMatrix;
    case FCamInvarianceMode of
      cimPosition:
        begin
          glLoadMatrixf(@FScene.FCurrentBuffer.FModelViewMatrix);
          glTranslatef(rci.cameraPosition[0], rci.cameraPosition[1], rci.cameraPosition[2]);
        end;
      cimOrientation:
        begin
          { makes the coordinates system more 'intuitive' (Z+ forward) }
          glLoadIdentity;
          glScalef(1, -1, -1);
        end;
    end;
    glMultMatrixf(PGLfloat(FLocalMatrix));
    glGetFloatv(GL_MODELVIEW_MATRIX, @M);
    FScene.FCurrentBuffer.Sub_004D1950(M);
    try
      if ARenderSelf then
      begin
        if (osDirectDraw in FObjectStyle) or rci.amalgamating then
          Sub_004C9A0C(rci)
        else
          glCallList(Sub_004C9928(rci));
      end;
      if ARenderChildren then
        Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
    finally
      FScene.FCurrentBuffer.Sub_004D19AC;
    end;
    glPopMatrix;
  end
  else
    inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
end;

{ 0x4CED44 }
procedure TOSWCameraInvariantObject.SetCamInvarianceMode(const Val: TOSWCameraInvarianceMode);
begin
  if FCamInvarianceMode <> Val then
    FCamInvarianceMode := Val;
end;

{ ------------------------------------------------------------------ TOSWDirectOpenGL }

{ 0x4CED54 }
constructor TOSWDirectOpenGL.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := FObjectStyle + [osDirectDraw, osDoesTemperWithColorsOrFaceWinding];
  FBlend := False;
end;

{ 0x4CEDA0 }
procedure TOSWDirectOpenGL.Assign(Source: TPersistent);
begin
  if Source is TOSWDirectOpenGL then
  begin
    SetUseBuildList(TOSWDirectOpenGL(Source).FUseBuildList);
    FOnRender := TOSWDirectOpenGL(Source).FOnRender;
    FOnProgress := TOSWDirectOpenGL(Source).FOnProgress;
    FBlend := TOSWDirectOpenGL(Source).FBlend;
  end;
  inherited Assign(Source);
end;

{ 0x4CEE04 BuildList }
procedure TOSWDirectOpenGL.Sub_004C9A0C(var rci: TRenderContextInfo);
begin
  if Assigned(FOnRender) then
  begin
    Sub_004BEB0C;                                 { xglMapTexCoordToMain: single texturing by default }
    FOnRender(Self, rci);
  end;
end;

{ 0x4CEE2C }
procedure TOSWDirectOpenGL.SetUseBuildList(const Val: Boolean);
begin
  if FUseBuildList <> Val then
  begin
    FUseBuildList := Val;
    if Val then
      FObjectStyle := FObjectStyle - [osDirectDraw]
    else
      FObjectStyle := FObjectStyle + [osDirectDraw];
  end;
end;

{ 0x4CEE64 Blended }
function TOSWDirectOpenGL.Sub_004C99EC: Boolean;
begin
  Result := FBlend;
end;

{ 0x4CEE6C }
procedure TOSWDirectOpenGL.SetBlend(const Val: Boolean);
begin
  if FBlend <> Val then
  begin
    FBlend := Val;
    Sub_004CB85C;
  end;
end;

{ ------------------------------------------------------------------ TOSWRenderPoint }

{ 0x4CEE84 }
constructor TOSWRenderPoint.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := FObjectStyle + [osDirectDraw, osDoesTemperWithColorsOrFaceWinding];
end;

{ 0x4CEECC }
destructor TOSWRenderPoint.Destroy;
begin
  Sub_004CF0AC;
  inherited Destroy;
end;

{ 0x4CEEF8 BuildList }
procedure TOSWRenderPoint.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  I: Integer;
begin
  for I := 0 to High(FCallBacks) do
    FCallBacks[I](Self, rci);
end;

{ 0x4CEF34 RegisterCallBack }
procedure TOSWRenderPoint.Sub_004CEF34(RenderEvent: TDirectRenderEvent; RenderPointFreed: TNotifyEvent);
var
  N: Integer;
begin
  N := Length(FCallBacks);
  SetLength(FCallBacks, N + 1);
  SetLength(FFreeCallBacks, N + 1);
  FCallBacks[N] := RenderEvent;
  FFreeCallBacks[N] := RenderPointFreed;
end;

{ 0x4CEFB0 UnRegisterCallBack }
procedure TOSWRenderPoint.Sub_004CEFB0(RenderEvent: TDirectRenderEvent);
type
  TEventContainer = record
    Event: TDirectRenderEvent;
  end;
var
  I, J, N: Integer;
  RefContainer, ListContainer: TEventContainer;
begin
  RefContainer.Event := RenderEvent;
  N := Length(FCallBacks);
  for I := 0 to N - 1 do
  begin
    ListContainer.Event := FCallBacks[I];
    if CompareMem(@ListContainer, @RefContainer, SizeOf(TEventContainer)) then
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

{ 0x4CF0AC Clear }
procedure TOSWRenderPoint.Sub_004CF0AC;
begin
  while Length(FCallBacks) > 0 do
  begin
    FFreeCallBacks[High(FCallBacks)](Self);
    SetLength(FCallBacks, Length(FCallBacks) - 1);
  end;
end;

{ ------------------------------------------------------------------ TOSWProxyObject }

{ 0x4CF108 }
constructor TOSWProxyObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := FObjectStyle + [osDoesTemperWithColorsOrFaceWinding];
  FProxyOptions := [pooEffects, pooObjects, pooTransformation];
end;

{ 0x4CF15C }
destructor TOSWProxyObject.Destroy;
begin
  SetMasterObject(nil);
  inherited Destroy;
end;

{ 0x4CF18C }
procedure TOSWProxyObject.Assign(Source: TPersistent);
begin
  if Source is TOSWProxyObject then
    SetMasterObject(TOSWProxyObject(Source).FMasterObject);
  inherited Assign(Source);
end;

{ 0x4CF1BC DoRender }
procedure TOSWProxyObject.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
var
  GotMaster, MasterGotEffects, OldProxySubObject: Boolean;
begin
  if FRendering then
    Exit;
  FRendering := True;
  GotMaster := FMasterObject <> nil;
  MasterGotEffects := GotMaster and (pooEffects in FProxyOptions)
    and (FMasterObject.GetEffects.Count > 0);
  if GotMaster and (pooObjects in FProxyOptions) then
  begin
    OldProxySubObject := rci.proxySubObject;
    rci.proxySubObject := True;
    if pooTransformation in FProxyOptions then
      glMultMatrixf(PGLfloat(FMasterObject.Sub_004CC288));
    FMasterObject.Sub_004CBF58(rci, ARenderSelf, FMasterObject.Sub_004C9D90 > 0);
    rci.proxySubObject := OldProxySubObject;
  end;
  { now render self stuff (our children, our effects, etc.) }
  if ARenderChildren and (Sub_004C9D90 > 0) then
    Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
  if MasterGotEffects then
    FMasterObject.GetEffects.Sub_004CCEF0(FScene.FCurrentBuffer, rci);
  FRendering := False;
  Sub_004CB884;
end;

{ 0x4CF2DC AxisAlignedDimensionsUnscaled }
function TOSWProxyObject.Sub_004CA690: TVector;
begin
  if FMasterObject <> nil then
    Result := FMasterObject.Sub_004CA690
  else
    Result := inherited Sub_004CA690;
end;

{ 0x4CF308 }
procedure TOSWProxyObject.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FMasterObject) then
    SetMasterObject(nil);
  inherited Notification(AComponent, Operation);
end;

{ 0x4CF338 }
procedure TOSWProxyObject.SetMasterObject(const Val: TOSWBaseSceneObject);
begin
  if FMasterObject <> Val then
  begin
    if Assigned(FMasterObject) then
      FMasterObject.RemoveFreeNotification(Self);
    FMasterObject := Val;
    if Assigned(FMasterObject) then
      FMasterObject.FreeNotification(Self);
    Sub_004CB85C;
  end;
end;

{ 0x4CF36C }
procedure TOSWProxyObject.SetProxyOptions(const Val: TOSWProxyObjectOptions);
begin
  if FProxyOptions <> Val then
  begin
    FProxyOptions := Val;
    Sub_004CB85C;
  end;
end;

{ 0x4CF394 RayCastIntersect: through the master object }
function TOSWProxyObject.Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
var
  LocalRayStart, LocalRayVector: TVector;
begin
  if Assigned(FMasterObject) then
  begin
    Sub_004A229C(LocalRayStart, Sub_004CA4D8(RayStart));
    Sub_004A229C(LocalRayStart, FMasterObject.Sub_004CA518(LocalRayStart));
    Sub_004A229C(LocalRayVector, Sub_004CA4D8(RayVector));
    Sub_004A229C(LocalRayVector, FMasterObject.Sub_004CA518(LocalRayVector));
    Sub_004A3418(LocalRayVector);
    Result := FMasterObject.Sub_004CA8F4(LocalRayStart, LocalRayVector, IntersectPoint, IntersectNormal);
    if Result then
    begin
      if Assigned(IntersectPoint) then
      begin
        Sub_004A229C(IntersectPoint^, FMasterObject.Sub_004CA4D8(IntersectPoint^));
        Sub_004A229C(IntersectPoint^, Sub_004CA518(IntersectPoint^));
      end;
      if Assigned(IntersectNormal) then
      begin
        Sub_004A229C(IntersectNormal^, FMasterObject.Sub_004CA4D8(IntersectNormal^));
        Sub_004A229C(IntersectNormal^, Sub_004CA518(IntersectNormal^));
      end;
    end;
  end
  else
    Result := False;
end;

{ 0x4CF4D0 GenerateSilhouette }
function TOSWProxyObject.Sub_004CA980(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
begin
  if Assigned(FMasterObject) then
    Result := FMasterObject.Sub_004CA980(SilhouetteParameters)
  else
    Result := nil;
end;

{ ------------------------------------------------------------------ TOSWLightSource }

{ 0x4CF4E8 }
constructor TOSWLightSource.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FShining := True;
  FSpotDirection := TOSWCoordinates.Create(Self, Sub_004A21E8(0, 0, -1, 0), TOSWCoordinatesStyle(1));
  FConstAttenuation := 1;
  FLinearAttenuation := 0;
  FQuadraticAttenuation := 0;
  FSpotCutOff := 180;
  FSpotExponent := 0;
  FLightStyle := lsSpot;
  FAmbient := TOSWColor.Create(Self);
  FDiffuse := TOSWColor.Create(Self);
  FDiffuse.Sub_004E9A58(clrWhite);                { Initialize }
  FSpecular := TOSWColor.Create(Self);
end;

{ 0x4CF5DC }
destructor TOSWLightSource.Destroy;
begin
  FSpotDirection.Free;
  FAmbient.Free;
  FDiffuse.Free;
  FSpecular.Free;
  inherited Destroy;
end;

{ 0x4CF630 DoRender: only the children }
procedure TOSWLightSource.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  if ARenderChildren and Assigned(FChildren) then
    Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
end;

{ 0x4CF664 RayCastIntersect }
function TOSWLightSource.Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
begin
  Result := False;
end;

{ 0x4CF670 CoordinateChanged }
procedure TOSWLightSource.Sub_004CB948(Sender: TOSWCoordinates);
begin
  inherited Sub_004CB948(Sender);
  if Sender = FSpotDirection then
    Sub_004CB8DC;
end;

{ 0x4CF694 GenerateSilhouette }
function TOSWLightSource.Sub_004CA980(const SilhouetteParameters: TOSWSilhouetteParameters): TOSWSilhouette;
begin
  Result := nil;
end;

{ 0x4CF698 GetHandle }
function TOSWLightSource.Sub_004C9928(var rci: TRenderContextInfo): Cardinal;
begin
  Result := 0;
end;

{ 0x4CF69C }
procedure TOSWLightSource.SetShining(AValue: Boolean);
begin
  if AValue <> FShining then
    FShining := AValue;
end;

{ 0x4CF6AC }
procedure TOSWLightSource.SetSpotDirection(AVector: TOSWCoordinates);
begin
  FSpotDirection.DirectVector := AVector.DirectVector;
  FSpotDirection.Sub_00890D34(3, 0);              { W := 0 }
end;

{ 0x4CF6D4 }
procedure TOSWLightSource.SetSpotExponent(AValue: Single);
begin
  if FSpotExponent <> AValue then
    FSpotExponent := AValue;
end;

{ 0x4CF6F4 }
procedure TOSWLightSource.SetSpotCutOff(const Val: Single);
begin
  if FSpotCutOff <> Val then
    if ((Val >= 0) and (Val <= 90)) or (Val = 180) then
      FSpotCutOff := Val;
end;

{ 0x4CF74C }
procedure TOSWLightSource.SetLightStyle(const Val: TLightStyle);
begin
  if FLightStyle <> Val then
    FLightStyle := Val;
end;

{ 0x4CF75C }
procedure TOSWLightSource.SetAmbient(AValue: TOSWColor);
begin
  FAmbient.Sub_004E9A90(AValue.Color);
end;

{ 0x4CF76C }
procedure TOSWLightSource.SetDiffuse(AValue: TOSWColor);
begin
  FDiffuse.Sub_004E9A90(AValue.Color);
end;

{ 0x4CF77C }
procedure TOSWLightSource.SetSpecular(AValue: TOSWColor);
begin
  FSpecular.Sub_004E9A90(AValue.Color);
end;

{ 0x4CF78C }
procedure TOSWLightSource.SetConstAttenuation(AValue: Single);
begin
  if FConstAttenuation <> AValue then
    FConstAttenuation := AValue;
end;

{ 0x4CF7AC }
procedure TOSWLightSource.SetLinearAttenuation(AValue: Single);
begin
  if FLinearAttenuation <> AValue then
    FLinearAttenuation := AValue;
end;

{ 0x4CF7CC }
procedure TOSWLightSource.SetQuadraticAttenuation(AValue: Single);
begin
  if FQuadraticAttenuation <> AValue then
    FQuadraticAttenuation := AValue;
end;

{ 0x4CF7EC LoadFromStruct: the light parameters by name }
function TOSWLightSource.Sub_004CF7EC(Node: TOSWParserStruct): Boolean;
var
  V: Single;
  S: AnsiString;
  B: Boolean;
  Vec: TVector;
  Idx: Integer;
begin
  Result := False;
  if Node <> nil then
  begin
    V := FConstAttenuation;
    Node.Sub_00895F10(V, 'constattenuation');
    SetConstAttenuation(V);
    V := FLinearAttenuation;
    Node.Sub_00895F10(V, 'linearattenuation');
    SetLinearAttenuation(V);
    V := FQuadraticAttenuation;
    Node.Sub_00895F10(V, 'quadraticattenuation');
    SetQuadraticAttenuation(V);
    V := FSpotCutOff;
    Node.Sub_00895F10(V, 'spotcutoff');
    SetSpotCutOff(V);
    S := ctLightStyle[FLightStyle];
    Node.Sub_00895F6C(S, 'lightstyle');
    Idx := Sub_00895358(ctLightStyle, S, Ord(FLightStyle));
    SetLightStyle(TLightStyle(Idx));
    B := FShining;
    Node.Sub_00895DFC(B, 'shining');
    SetShining(B);
    Vec := FAmbient.Color;
    Node.Sub_0089667C(Vec, 'ambient', 4);
    FAmbient.Sub_004E9A90(Vec);
    Vec := FDiffuse.Color;
    Node.Sub_0089667C(Vec, 'diffuse', 4);
    FDiffuse.Sub_004E9A90(Vec);
    Vec := FSpecular.Color;
    Node.Sub_0089667C(Vec, 'specular', 4);
    FSpecular.Sub_004E9A90(Vec);
    Vec := FPosition.DirectVector;
    Node.Sub_00896550(Vec, 'position', 4);
    FPosition.Sub_00890CD0(Vec);
    Vec := FSpotDirection.DirectVector;
    Node.Sub_00896550(Vec, 'spotdirection', 4);
    FSpotDirection.Sub_00890CD0(Vec);
    V := FSpotExponent;
    Node.Sub_00895F10(V, 'spotexponent');
    SetSpotExponent(V);
    S := Name;
    Node.Sub_00895F6C(S, 'name');
    SetName(S);
    Result := True;
  end;
end;

{ ------------------------------------------------------------------ TOSWScene }

{ 0x4CFB8C }
constructor TOSWScene.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  { root creation }
  FObjects := TOSWSceneRootObject.Create(Self);
  FObjects.SetName('ObjectRoot');
  FCameras := TOSWSceneRootObject.Create(Self);
  FCameras.SetName('CameraRoot');
  FLights := TPersistentObjectList.Create;
  FObjectsSorting := osRenderBlendedLast;
  FVisibilityCulling := vcNone;
  { the light slots }
  FLights.Sub_0089E0F0(8);                        { Count := 8 }
  FNotifyLockCount := 0;
  FUpdateCount := 0;
  FBaseContext := nil;
  FBuffers := nil;
  FCurrentGLCamera := nil;
  FCurrentBuffer := nil;
  FOnProgress := nil;
  FRenderedObject := nil;
  FTag := 0;
  FCadencer := nil;
end;

{ 0x4CFC8C }
destructor TOSWScene.Destroy;
begin
  FObjects.Sub_004C99B8;
  FCameras.Free;
  FObjects.Free;
  FLights.Free;
  inherited Destroy;
end;

{ 0x4CFCD4 AddLight: the first free light slot; the GL light id is GL_LIGHT0 + slot }
procedure TOSWScene.Sub_004CFCD4(ALight: TOSWLightSource);
var
  I: Integer;
begin
  for I := 0 to FLights.Count - 1 do
    if FLights.List^[I] = nil then
    begin
      FLights.List^[I] := ALight;
      ALight.FLightID := GL_LIGHT0 + I;
      Break;
    end;
end;

{ 0x4CFD0C RemoveLight }
procedure TOSWScene.Sub_004CFD0C(ALight: TOSWLightSource);
var
  Idx: Integer;
begin
  Idx := FLights.Sub_0089DF38(ALight);
  if Idx >= 0 then
    FLights.Sub_0089E030(Idx, nil);
end;

{ 0x4CFD2C AddLights }
procedure TOSWScene.Sub_004CFD2C(AnObj: TOSWBaseSceneObject);
var
  I: Integer;
begin
  if AnObj is TOSWLightSource then
    Sub_004CFCD4(TOSWLightSource(AnObj));
  for I := 0 to AnObj.Sub_004C9D90 - 1 do
    Sub_004CFD2C(AnObj.Sub_004C9D70(I));
end;

{ 0x4CFD7C RemoveLights }
procedure TOSWScene.Sub_004CFD7C(AnObj: TOSWBaseSceneObject);
var
  I: Integer;
begin
  if AnObj is TOSWLightSource then
    Sub_004CFD0C(TOSWLightSource(AnObj));
  for I := 0 to AnObj.Sub_004C9D90 - 1 do
    Sub_004CFD7C(AnObj.Sub_004C9D70(I));
end;

{ 0x4CFDCC AddBuffer }
procedure TOSWScene.Sub_004CFDCC(ABuffer: TOSWSceneBuffer);
begin
  if FBuffers = nil then
    FBuffers := TPersistentObjectList.Create;
  if FBuffers.Sub_0089DF38(ABuffer) < 0 then
  begin
    FBuffers.Sub_0089DD90(ABuffer);
    if FBaseContext = nil then
      FBaseContext := TOSWSceneBuffer(FBuffers.Sub_0089DF30(0)).FRenderingContext;
    if (FBuffers.Count > 1) and (FBaseContext <> nil) then
      FBaseContext.Sub_004C02CC(ABuffer.FRenderingContext);     { ShareLists }
  end;
end;

{ 0x4CFE34 RemoveBuffer }
procedure TOSWScene.Sub_004CFE34(ABuffer: TOSWSceneBuffer);
var
  I: Integer;
begin
  if FBuffers <> nil then
  begin
    I := FBuffers.Sub_0089DF38(ABuffer);
    if I >= 0 then
    begin
      if FBuffers.Count = 1 then
      begin
        FreeAndNil(FBuffers);
        FBaseContext := nil;
      end
      else
      begin
        FBuffers.Sub_0089DE54(I);
        FBaseContext := TOSWSceneBuffer(FBuffers.Sub_0089DF30(0)).FRenderingContext;
      end;
    end;
  end;
end;

{ 0x4CFE78 }
procedure TOSWScene.GetChildren(AProc: TGetChildProc; Root: TComponent);
begin
  FObjects.GetChildren(AProc, Root);
  FCameras.GetChildren(AProc, Root);
end;

{ 0x4CFEB4 }
procedure TOSWScene.SetChildOrder(AChild: TComponent; Order: Integer);
begin
  (AChild as TOSWBaseSceneObject).Sub_004CB748(Order);
end;

{ 0x4CFED4 IsUpdating }
function TOSWScene.Sub_004CFED4: Boolean;
begin
  Result := FUpdateCount <> 0;
end;

{ 0x4CFEDC BeginLock }
procedure TOSWScene.Sub_004CFEDC;
begin
  Inc(FNotifyLockCount);
end;

{ 0x4CFEE0 EndLock }
procedure TOSWScene.Sub_004CFEE0;
begin
  if FNotifyLockCount >= 1 then
    Dec(FNotifyLockCount);
end;

{ 0x4CFEEC IsLocking }
function TOSWScene.Sub_004CFEEC: Boolean;
begin
  Result := FNotifyLockCount <> 0;
end;

{ 0x4CFEF4 BeginUpdate }
procedure TOSWScene.Sub_004CFEF4;
begin
  Inc(FUpdateCount);
end;

{ 0x4CFEF8 EndUpdate }
procedure TOSWScene.Sub_004CFEF8;
begin
  Dec(FUpdateCount);
  if FUpdateCount = 0 then
    Sub_00890854(Self);
end;

{ 0x4CFF0C UnlockUpdating }
procedure TOSWScene.Sub_004CFF0C;
begin
  FUpdateCount := 0;
  FNotifyLockCount := 0;
end;

{ 0x4CFF18 }
procedure TOSWScene.SetObjectsSorting(const Val: TOSWObjectsSorting);
begin
  if FObjectsSorting <> Val then
    if Val = osInherited then
      FObjectsSorting := osRenderBlendedLast
    else
      FObjectsSorting := Val;
end;

{ 0x4CFF2C }
procedure TOSWScene.SetVisibilityCulling(const Val: TOSWVisibilityCulling);
begin
  if FVisibilityCulling <> Val then
    if Val = vcInherited then
      FVisibilityCulling := vcNone
    else
      FVisibilityCulling := Val;
end;

{ 0x4CFF40 }
procedure TOSWScene.ReadState(Reader: TReader);
var
  SaveRoot: TComponent;
begin
  SaveRoot := Reader.Root;
  try
    if Owner <> nil then
      Reader.Root := Owner;
    inherited ReadState(Reader);
  finally
    Reader.Root := SaveRoot;
  end;
end;

{ 0x4CFFA4 GetMVProj (nested in RenderScene): modelview x projection }
procedure Sub_004CFFA4(var MVProj: TMatrix);
var
  Proj, MV: TMatrix;
begin
  glGetFloatv(GL_PROJECTION_MATRIX, @Proj);
  glGetFloatv(GL_MODELVIEW_MATRIX, @MV);
  Sub_004A405C(MV, Proj, MVProj);
end;

{ Fills the camera part of the render context of a buffer render (shared by 0x4CFFDC and 0x4D02B4). }
procedure SetupRenderContext(ABuffer: TOSWSceneBuffer; var rci: TRenderContextInfo;
  ViewPortSizeX, ViewPortSizeY: Integer; const MVProj: TMatrix);
var
  Cam: TOSWCamera;
  T: TVector;
begin
  Cam := ABuffer.FCamera;
  rci.cameraPosition := ABuffer.FCameraAbsolutePosition;
  rci.cameraDirection := Cam.FLastDirection;
  Sub_004A3418(rci.cameraDirection);
  rci.cameraDirection[3] := 0;
  T := Sub_004A2A94(rci.cameraDirection, Cam.FUp.DirectVector);
  rci.cameraUp := Sub_004A2A94(T, rci.cameraDirection);
  Sub_004A3418(rci.cameraUp);
  rci.rcci.origin := rci.cameraPosition;
  rci.rcci.clippingDirection := rci.cameraDirection;
  rci.rcci.viewPortRadius := Cam.FViewPortRadius;
  rci.rcci.farClippingDistance := Cam.FNearPlane + Cam.FDepthOfView;
  rci.rcci.frustum := Sub_004A7D00(MVProj);
  rci.viewPortSize.cx := ViewPortSizeX;
  rci.viewPortSize.cy := ViewPortSizeY;
  rci.renderDPI := ABuffer.FRenderDPI;
  rci.modelViewMatrix := @ABuffer.FModelViewMatrix;
end;

{ 0x4CFFDC RenderScene }
procedure TOSWScene.Sub_004CFFDC(ABuffer: TOSWSceneBuffer; const ViewPortSizeX, ViewPortSizeY: Integer;
  ADrawState: TDrawState; BaseObject: TOSWBaseSceneObject);
var
  I: Integer;
  rci: TRenderContextInfo;
  MVProj: TMatrix;
begin
  FRenderedObject := nil;
  ABuffer.FAfterRenderEffects.Clear;
  FCurrentBuffer := ABuffer;
  FillChar(rci, SizeOf(rci), 0);
  rci.scene := Self;
  rci.buffer := ABuffer;
  rci.objectsSorting := FObjectsSorting;
  rci.visibilityCulling := FVisibilityCulling;
  rci.bufferFaceCull := ABuffer.FFaceCulling;
  rci.drawState := ADrawState;
  rci.sceneAmbientColor := FCurrentBuffer.FAmbientColor.Color;
  Sub_004CFFA4(MVProj);
  SetupRenderContext(ABuffer, rci, ViewPortSizeX, ViewPortSizeY, MVProj);
  rci.GLStates := ABuffer.FGLStates;
  StateCache(rci).Sub_0088FA20;
  rci.proxySubObject := False;
  rci.ignoreMaterials := (roNoColorBuffer in ABuffer.FContextOptions) or (rci.drawState = dsPicking);
  if rci.ignoreMaterials then
    glColorMask(False, False, False, False)
  else
    glColorMask(True, True, True, True);
  if Assigned(ABuffer.FInitiateRendering) then
    ABuffer.FInitiateRendering(ABuffer, rci);
  if BaseObject = nil then
    FObjects.Sub_004CBD38(rci)
  else
    BaseObject.Sub_004CBD38(rci);
  with ABuffer.FAfterRenderEffects do
    if Count > 0 then
      for I := 0 to Count - 1 do
        TOSWObjectEffect(Sub_0089DF30(I)).Sub_004CCB4C(ABuffer, rci);
  if Assigned(ABuffer.FWrapUpRendering) then
    ABuffer.FWrapUpRendering(ABuffer, rci);
  StateCache(rci).Sub_0088F148(stBlend);
  StateCache(rci).Sub_0088F148(stTexture2D);
  StateCache(rci).Sub_0088F148(stTextureRect);
  StateCache(rci).Sub_0088F0F0(stAlphaTest);
  StateCache(rci).Sub_0088FB34(cfGreater, 0);
end;

{ 0x4D027C GetMVProj (nested in RenderSceneToFBO) }
procedure Sub_004D027C(var MVProj: TMatrix);
var
  Proj, MV: TMatrix;
begin
  glGetFloatv(GL_PROJECTION_MATRIX, @Proj);
  glGetFloatv(GL_MODELVIEW_MATRIX, @MV);
  Sub_004A405C(MV, Proj, MVProj);
end;

{ 0x4D02B4 RenderSceneToFBO: renders into a texture through a frame buffer object }
procedure TOSWScene.Sub_004D02B4(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; ABuffer: TOSWSceneBuffer;
  const ViewPortSizeX, ViewPortSizeY: Integer; ADrawState: TDrawState; BaseObject: TOSWBaseSceneObject);
var
  Target: Cardinal;
  TexFormat: Cardinal;
  LightCount: Integer;
  rci: TRenderContextInfo;
  BackColor: TVector;
  MVProj: TMatrix;
begin
  BackColor := Sub_004F20C4(ABuffer.FBackgroundColor, ABuffer.FBackgroundAlpha);   { ConvertWinColor }
  FRenderedObject := nil;
  ABuffer.FAfterRenderEffects.Clear;
  FCurrentBuffer := ABuffer;
  FillChar(rci, SizeOf(rci), 0);
  rci.scene := Self;
  rci.buffer := ABuffer;
  rci.objectsSorting := FObjectsSorting;
  rci.visibilityCulling := FVisibilityCulling;
  rci.bufferFaceCull := ABuffer.FFaceCulling;
  rci.drawState := ADrawState;
  rci.sceneAmbientColor := FCurrentBuffer.FAmbientColor.Color;
  rci.GLStates := ABuffer.FGLStates;
  StateCache(rci).Sub_0088FA20;
  if not ATexture.Sub_004ED140 then                   { the texture handle is not allocated yet }
  begin
    if Assigned(ATexture.OnTextureNeeded) then
      ATexture.Handle                                 { the handle getter (slot 5) allocates through the event }
    else
    begin
      ATexture.Sub_004ED0D8;
      Target := ATexture.Image.NativeTextureTarget;   { image slot 12 }
      TexFormat := ATexture.Sub_004ED28C;
      glTexImage2D(Target, 0, TexFormat, ATexture.Image.Width, ATexture.Image.Height, 0, GL_RGBA,
        GL_UNSIGNED_BYTE, nil);
      if ATexture.Sub_004ED284 then                   { mipmapped }
        glGenerateMipmapEXT(Target);
      AFBO.Sub_004C1B84;                              { Bind }
      AFBO.Sub_004C18C0(Target, ATexture.Handle, ATexture.Image.Width, ATexture.Image.Height, AFBO.DepthBuffer,
        False);  { 0x4D03F4..0x4D041D: pushes GetWidth (VMT +1C), GetHeight (+18), [fbo+10], 0 }
    end;
  end;
  StateCache(rci).Sub_0088F2D0(AFBO);                 { BindFBOHandle }
  glViewport(ABuffer.FViewPort.Left, ABuffer.FViewPort.Top, ABuffer.FViewPort.Width, ABuffer.FViewPort.Height);
  ABuffer.Sub_004D200C(ABuffer.FViewPort, ABuffer.FRenderDPI, nil);
  Sub_004BEA50;
  Sub_004BEB0C;
  glGetIntegerv(GL_MAX_LIGHTS, @LightCount);
  ABuffer.FCamera.FScene.Sub_004D08BC(LightCount);
  if ABuffer.FFogEnable then
  begin
    StateCache(rci).Sub_0088F0F0(stFog);
    ABuffer.FFogEnvironment.Sub_004D0CB4(True);
  end
  else
    StateCache(rci).Sub_0088F148(stFog);
  glClearColor(BackColor[0], BackColor[1], BackColor[2], BackColor[3]);
  ABuffer.Sub_004D1FBC;
  Sub_004B0304;                                       { CheckOpenGLError }
  Sub_004D027C(MVProj);
  SetupRenderContext(ABuffer, rci, ViewPortSizeX, ViewPortSizeY, MVProj);
  rci.proxySubObject := False;
  rci.ignoreMaterials := (roNoColorBuffer in ABuffer.FContextOptions) or (rci.drawState = dsPicking);
  if rci.ignoreMaterials then
    glColorMask(False, False, False, False)
  else
    glColorMask(True, True, True, True);
  if BaseObject = nil then
    FObjects.Sub_004CBD38(rci)
  else
    BaseObject.Sub_004CBD38(rci);
  StateCache(rci).Sub_0088F148(stBlend);
  StateCache(rci).Sub_0088F148(stTexture2D);
  StateCache(rci).Sub_0088F148(stTextureRect);
  StateCache(rci).Sub_0088F0F0(stAlphaTest);
  StateCache(rci).Sub_0088FB34(cfGreater, 0);
  StateCache(rci).Sub_0088F318(AFBO);                 { UnBindFBOHandle }
  if ATexture.Sub_004ED284 then
  begin
    ATexture.Sub_004EC794(rci);                       { Apply }
    glGenerateMipmapEXT(ATexture.Image.NativeTextureTarget);
    ATexture.Sub_004ECB24(rci);                       { UnApply }
  end;
end;

{ 0x4D06D4 Progress }
procedure TOSWScene.Sub_004D06D4(const DeltaTime, NewTime: Double);
var
  PT: TProgressTimes;
begin
  PT.deltaTime := DeltaTime;
  PT.newTime := NewTime;
  FObjects.Sub_00890850(PT);
  FCameras.Sub_00890850(PT);
end;

{ 0x4D0808 RayCastIntersect (with the nested RecursiveDive 0x4D0714) }
function TOSWScene.Sub_004D0808(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): TOSWBaseSceneObject;
var
  BestDist2: Single;
  BestHit: TOSWBaseSceneObject;
  IPoint, INormal: TVector;
  PINormal: PVector;

  procedure RecursiveDive(BaseObject: TOSWBaseSceneObject);    { 0x4D0714 }
  var
    I: Integer;
    CurObj: TOSWBaseSceneObject;
    Dist2: Single;
  begin
    for I := 0 to BaseObject.Sub_004C9D90 - 1 do
    begin
      CurObj := BaseObject.Sub_004C9D70(I);
      if CurObj.FVisible then
      begin
        if CurObj.Sub_004CA8F4(RayStart, RayVector, @IPoint, PINormal) then
        begin
          Dist2 := Sub_004A396C(RayStart, IPoint);
          if Dist2 < BestDist2 then
          begin
            BestHit := CurObj;
            BestDist2 := Dist2;
            if Assigned(IntersectPoint) then
              IntersectPoint^ := IPoint;
            if Assigned(IntersectNormal) then
              IntersectNormal^ := INormal;
          end;
        end;
        RecursiveDive(CurObj);
      end;
    end;
  end;

begin
  BestDist2 := 1e20;
  BestHit := nil;
  if Assigned(IntersectNormal) then
    PINormal := @INormal
  else
    PINormal := nil;
  RecursiveDive(FObjects);
  Result := BestHit;
end;

{ 0x4D0848 NotifyChange }
procedure TOSWScene.Sub_00890854(Sender: TObject);
var
  I: Integer;
begin
  if Sub_004CFED4 then
    Exit;
  if FBuffers = nil then
    Exit;
  if Sub_004CFEEC then
    Exit;
  for I := 0 to FBuffers.Count - 1 do
    TOSWSceneBuffer(FBuffers.Sub_0089DF30(I)).Sub_008907BC(Self);
end;

{ 0x4D0890 FirstLight }
function TOSWScene.Sub_004D0890: TOSWLightSource;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FLights.Count - 1 do
  begin
    Result := TOSWLightSource(FLights.Sub_0089DF30(I));
    if Result <> nil then
      Exit;
  end;
end;

{ 0x4D08BC SetupLights }
procedure TOSWScene.Sub_004D08BC(MaxLights: Integer);
var
  I: Integer;
  LightSource: TOSWLightSource;
  NbLights: Integer;
begin
  NbLights := FLights.Count;
  if NbLights > MaxLights then
    NbLights := MaxLights;
  { set up all light sources }
  glPushMatrix;
  for I := 0 to NbLights - 1 do
  begin
    LightSource := TOSWLightSource(FLights.Sub_0089DF30(I));
    if Assigned(LightSource) then
      with LightSource do
      begin
        if FShining then
        begin
          glEnable(FLightID);
          glPopMatrix;
          glPushMatrix;
          Sub_004C9F24;
          if FLightStyle = lsParallel then
          begin
            glMultMatrixf(PGLfloat(Sub_004CA154));
            glLightfv(FLightID, GL_POSITION, PGLfloat(FSpotDirection.Sub_00890CCC));
          end
          else
          begin
            glMultMatrixf(PGLfloat(FParent.Sub_004CA154));
            glLightfv(FLightID, GL_POSITION, PGLfloat(FPosition.Sub_00890CCC));
          end;
          glLightfv(FLightID, GL_AMBIENT, PGLfloat(FAmbient.Sub_004E9BEC));
          glLightfv(FLightID, GL_DIFFUSE, PGLfloat(FDiffuse.Sub_004E9BEC));
          glLightfv(FLightID, GL_SPECULAR, PGLfloat(FSpecular.Sub_004E9BEC));
          if FLightStyle = lsSpot then
          begin
            if FSpotCutOff <> 180 then
            begin
              glLightfv(FLightID, GL_SPOT_DIRECTION, PGLfloat(FSpotDirection.Sub_00890CCC));
              glLightfv(FLightID, GL_SPOT_EXPONENT, @FSpotExponent);
            end;
            glLightfv(FLightID, GL_SPOT_CUTOFF, @FSpotCutOff);
          end
          else
            glLightf(FLightID, GL_SPOT_CUTOFF, 180);
          glLightfv(FLightID, GL_CONSTANT_ATTENUATION, @FConstAttenuation);
          glLightfv(FLightID, GL_LINEAR_ATTENUATION, @FLinearAttenuation);
          glLightfv(FLightID, GL_QUADRATIC_ATTENUATION, @FQuadraticAttenuation);
        end
        else
          glDisable(FLightID);
      end
    else
      glDisable(GL_LIGHT0 + I);
  end;
  glPopMatrix;
  { turn off other lights }
  for I := NbLights to MaxLights - 1 do
    glDisable(GL_LIGHT0 + I);
end;

{ ------------------------------------------------------------------ TOSWFogEnvironment }

var
  vImplemDependantFogDistanceDefault: Integer = -1;    { 0x8F4DF8 }

{ 0x4D0B04 }
constructor TOSWFogEnvironment.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FSceneBuffer := (AOwner as TOSWSceneBuffer);
  FFogColor := TOSWColor.Create(Self, clrBlack, nil);
  FFogMode := fmLinear;
  FFogStart := 10;
  FFogEnd := 1000;
  FFogDistance := fdDefault;
end;

{ 0x4D0B80 }
destructor TOSWFogEnvironment.Destroy;
begin
  FFogColor.Free;
  inherited Destroy;
end;

{ 0x4D0BB0 }
procedure TOSWFogEnvironment.SetFogColor(Value: TOSWColor);
begin
  if Assigned(Value) then
    FFogColor.Color := Value.Color;
end;

{ 0x4D0BC8 }
procedure TOSWFogEnvironment.SetFogStart(Value: Single);
begin
  if Value <> FFogStart then
    FFogStart := Value;
end;

{ 0x4D0BE4 }
procedure TOSWFogEnvironment.SetFogEnd(Value: Single);
begin
  if Value <> FFogEnd then
    FFogEnd := Value;
end;

{ 0x4D0C00 }
procedure TOSWFogEnvironment.Assign(Source: TPersistent);
begin
  if Source is TOSWFogEnvironment then
  begin
    FFogColor.Assign(TOSWFogEnvironment(Source).FFogColor);
    FFogStart := TOSWFogEnvironment(Source).FFogStart;
    FFogEnd := TOSWFogEnvironment(Source).FFogEnd;
    FFogMode := TOSWFogEnvironment(Source).FFogMode;
    FFogDistance := TOSWFogEnvironment(Source).FFogDistance;
  end;
  inherited Assign(Source);
end;

{ 0x4D0C4C IsAtDefaultValues. The game compares the fog color with itself (always equal); kept as is. }
function TOSWFogEnvironment.Sub_004D0C4C: Boolean;
begin
  Result := Sub_004A3830(FFogColor.Color, FFogColor.Color)
    and (FFogStart = 10) and (FFogEnd = 1000) and (FFogMode = fmLinear) and (FFogDistance = fdDefault);
end;

{ 0x4D0C9C }
procedure TOSWFogEnvironment.SetFogMode(Value: TFogMode);
begin
  if Value <> FFogMode then
    FFogMode := Value;
end;

{ 0x4D0CA8 }
procedure TOSWFogEnvironment.SetFogDistance(const Val: TFogDistance);
begin
  if Val <> FFogDistance then
    FFogDistance := Val;
end;

{ 0x4D0CB4 ApplyFog (Activate: activate the rendering context around the calls if it is not active) }
procedure TOSWFogEnvironment.Sub_004D0CB4(Activate: Boolean);
var
  TempActivation: Boolean;
begin
  if FSceneBuffer.FRenderingContext = nil then
    Exit;
  TempActivation := Activate and not FSceneBuffer.FRenderingContext.Sub_004C00DC;     { Active }
  if TempActivation then
    FSceneBuffer.FRenderingContext.Sub_004C0464;                                    { Activate }
  case FFogMode of
    fmLinear: glFogi(GL_FOG_MODE, GL_LINEAR);
    fmExp:
      begin
        glFogi(GL_FOG_MODE, GL_EXP);
        glFogf(GL_FOG_DENSITY, FFogColor.Alpha);
      end;
    fmExp2:
      begin
        glFogi(GL_FOG_MODE, GL_EXP2);
        glFogf(GL_FOG_DENSITY, FFogColor.Alpha);
      end;
  end;
  glFogfv(GL_FOG_COLOR, PGLfloat(FFogColor.Sub_004E9BEC));
  glFogf(GL_FOG_START, FFogStart);
  glFogf(GL_FOG_END, FFogEnd);
  if GL_NV_fog_distance then
    case FFogDistance of
      fdDefault:
        if vImplemDependantFogDistanceDefault = -1 then
          glGetIntegerv(GL_FOG_DISTANCE_MODE_NV, @vImplemDependantFogDistanceDefault)
        else
          glFogi(GL_FOG_DISTANCE_MODE_NV, vImplemDependantFogDistanceDefault);
      fdEyePlane: glFogi(GL_FOG_DISTANCE_MODE_NV, GL_EYE_PLANE_ABSOLUTE_NV);
      fdEyeRadial: glFogi(GL_FOG_DISTANCE_MODE_NV, GL_EYE_RADIAL_NV);
    end;
  if TempActivation then
    FSceneBuffer.FRenderingContext.Sub_004C04C8;                                    { Deactivate }
end;

{ ------------------------------------------------------------------ TOSWSceneBuffer }

const
  cColorBits: array[TOSWColorDepth] of Integer = (24, 8, 16, 24, 64, 128);          { 0x8F4DFC }
  cDepthBits: array[TOSWDepthPrecision] of Integer = (24, 16, 24, 32);              { 0x8F4E14 }

{ 0x4D0DE8 }
constructor TOSWSceneBuffer.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  { initialize private state variables }
  FFogEnvironment := TOSWFogEnvironment.Create(Self);
  FBackgroundColor := TColor($FF00000F);
  FBackgroundAlpha := 1;
  FAmbientColor := TOSWColor.Create(Self, clrGray20, nil);
  FDepthTest := True;
  FFaceCulling := True;
  FLighting := True;
  FAntiAliasing := aaDefault;
  FDepthPrecision := dpDefault;
  FColorDepth := cdDefault;
  FShadeModel := smDefault;
  FFogEnable := False;
  FAfterRenderEffects := TPersistentObjectList.Create;
  FGLStates := TOSWStateCache.Create;
  FContextOptions := [roDoubleBuffer, roRenderToWindow];
  FRenderTexture := False;
  FRenderDepthTexture := False;
  FRenderTextureMipMap := False;
  FRenderTextureFormat := rtfRGB;
  FRenderTextureTarget := rtt2D;
  Sub_004D1870;
end;

{ 0x4D0EF4 }
destructor TOSWSceneBuffer.Destroy;
begin
  FGLStates.Free;
  if (FCamera <> nil) and (FCamera.FScene <> nil) then
  begin
    FCamera.FScene.Sub_004CFE34(Self);
    FCamera := nil;
  end;
  Sub_004D12D8;
  FAmbientColor.Free;
  FAfterRenderEffects.Free;
  FFogEnvironment.Free;
  inherited Destroy;
end;

{ 0x4D0F68 PrepareGLContext }
procedure TOSWSceneBuffer.Sub_004D0F68;
begin
  if Assigned(FOnPrepareGLContext) then
    FOnPrepareGLContext(Self);
end;

{ 0x4D0F88 SetupRCOptions }
procedure TOSWSceneBuffer.Sub_004D0F88(Context: TOSWContext);
var
  LOptions: TOSWRCOptions;
  ColorBits, StencilBits, AlphaBits: Integer;
begin
  LOptions := [];
  if roDoubleBuffer in FContextOptions then
    LOptions := LOptions + [rcoDoubleBuffered];
  if roStereo in FContextOptions then
    LOptions := LOptions + [rcoStereo];
  if roNoColorBuffer in FContextOptions then
    ColorBits := 0
  else
    ColorBits := cColorBits[FColorDepth];
  if roStencilBuffer in FContextOptions then
    StencilBits := 8
  else
    StencilBits := 0;
  if roDestinationAlpha in FContextOptions then
    AlphaBits := 8
  else
    AlphaBits := 0;
  Context.Sub_004BFFF8(LOptions);                 { Options }
  Context.Sub_004BFD70(ColorBits);                { ColorBits }
  Context.Sub_004BFE48(cDepthBits[FDepthPrecision]);   { DepthBits }
  Context.Sub_004BFEB4(StencilBits);              { StencilBits }
  Context.Sub_004BFDDC(AlphaBits);                { AlphaBits }
  Context.Sub_004BFF20(FAccumBufferBits);         { AccumBits }
  Context.Sub_004BFF8C(0);                        { AuxBuffers }
  Context.Sub_004C0070(FAntiAliasing);            { AntiAliasing }
  Context.Sub_004BFB54(FRenderTexture);
  Context.Sub_004BFBC0(FRenderDepthTexture);
  Context.Sub_004BFC2C(FRenderTextureMipMap);
  Context.Sub_004BFC98(FRenderTextureFormat);
  Context.Sub_004BFD04(FRenderTextureTarget);
  Sub_004D0F68;
end;

{ 0x4D10C8 CreateRC }
procedure TOSWSceneBuffer.Sub_004D10C8(DeviceHandle: Cardinal; MemoryContext: Boolean; BufferCount: Integer);
var
  BackColor: TVector;
begin
  Sub_004D12D8;
  FRendering := True;
  try
    { will be freed in DestroyWindowHandle }
    FRenderingContext := OSWContextManager.Sub_004C1C18;     { CreateContext }
    if not Assigned(FRenderingContext) then
      raise Exception.Create('Failed to create RenderingContext.');
    Sub_004D0F88(FRenderingContext);
    with FRenderingContext do
    try
      if MemoryContext then
        Sub_004C01A8(DeviceHandle, FViewPort.Width, FViewPort.Height, BufferCount)   { CreateMemoryContext }
      else
        Sub_004C0110(DeviceHandle);                                                  { CreateContext }
    except
      FreeAndNil(FRenderingContext);
      raise;
    end;
    if FRenderingContext.IsValid then
    begin
      FRenderingContext.Sub_004C0464;
      try
        { this one should NOT be replaced with an assert }
        if not GL_VERSION_1_1 then
          raise EOpenGLError.Create('Need at least OpenGL version 1.1');            { resourcestring 0x4C62B4 }
        { define viewport, this is necessary because the first WM_SIZE message is posted before the
          rendering context has been created }
        glViewport(0, 0, FViewPort.Width, FViewPort.Height);
        { set up initial context states }
        Sub_004D13D4;
        BackColor := Sub_004F20C4(FBackgroundColor, 1);   // PORT: the game passes only the color here (alpha default)
        glClearColor(BackColor[0], BackColor[1], BackColor[2], BackColor[3]);
      finally
        FRenderingContext.Sub_004C04C8;
      end;
    end;
  finally
    FRendering := False;
  end;
end;

{ 0x4D12D8 DestroyRC }
procedure TOSWSceneBuffer.Sub_004D12D8;
begin
  if FRenderingContext <> nil then
  begin
    FreeAndNil(FRenderingContext);
    if (FCamera <> nil) and (FCamera.FScene <> nil) then
      FCamera.FScene.Sub_004CFE34(Self);
  end;
end;

{ 0x4D1308 RCInstantiated }
function TOSWSceneBuffer.Sub_004D1308: Boolean;
begin
  Result := FRenderingContext <> nil;
end;

{ 0x4D1310 Resize }
procedure TOSWSceneBuffer.Sub_004D1310(NewWidth, NewHeight: Integer);
begin
  if NewWidth < 1 then
    NewWidth := 1;
  if NewHeight < 1 then
    NewHeight := 1;
  FViewPort.Width := NewWidth;
  FViewPort.Height := NewHeight;
  if FRenderingContext <> nil then
  begin
    FRenderingContext.Sub_004C0464;
    try
      { Part of workaround for MS OpenGL "black borders" bug }
      glViewport(0, 0, FViewPort.Width, FViewPort.Height);
    finally
      FRenderingContext.Sub_004C04C8;
    end;
  end;
end;

{ 0x4D13D4 SetupRenderingContext (with the nested PerformEnable 0x4D139C) }
procedure TOSWSceneBuffer.Sub_004D13D4;

  procedure PerformEnable(Value: Boolean; State: TOSWState; Cap: Cardinal);   { 0x4D139C }
  begin
    if Value then
    begin
      FGLStates.Sub_0088F0F0(State);
      glEnable(Cap);
    end
    else
    begin
      FGLStates.Sub_0088F148(State);
      glDisable(Cap);
    end;
  end;

var
  ColorDepth: Cardinal;
begin
  glLightModelfv(GL_LIGHT_MODEL_AMBIENT, PGLfloat(FAmbientColor.Sub_004E9BEC));
  if roTwoSideLighting in FContextOptions then
    glLightModeli(GL_LIGHT_MODEL_TWO_SIDE, GL_TRUE)
  else
    glLightModeli(GL_LIGHT_MODEL_TWO_SIDE, GL_FALSE);
  PerformEnable(True, stNormalize, GL_NORMALIZE);
  PerformEnable(FDepthTest, stDepthTest, GL_DEPTH_TEST);
  PerformEnable(FFaceCulling, stCullFace, GL_CULL_FACE);
  PerformEnable(FLighting, stLighting, GL_LIGHTING);
  PerformEnable(FFogEnable, stFog, GL_FOG);
  glGetIntegerv(GL_BLUE_BITS, @ColorDepth);       { could've used red or green too }
  PerformEnable(ColorDepth < 8, stDither, GL_DITHER);
  FGLStates.Sub_0088FB14(cfLess);                  { depth function }
  glHint(GL_PERSPECTIVE_CORRECTION_HINT, GL_NICEST);
  case FShadeModel of
    smDefault, smSmooth: glShadeModel(GL_SMOOTH);
    smFlat: glShadeModel(GL_FLAT);
  end;
end;

{ 0x4D14F4 CreateSnapShot }
function TOSWSceneBuffer.Sub_004D14F4: TOSWBitmap32;
begin
  Result := TOSWBitmap32.Create;
  Result.Sub_004C26F8(FViewPort.Width);           { Width }
  Result.Sub_004C272C(FViewPort.Height);          { Height }
  if (FCamera <> nil) and (FCamera.FScene <> nil) then
  begin
    FRenderingContext.Sub_004C0464;
    FRenderingContext.SwapBuffers;            // PORT: TOSWContext VMT slot 11 (+$2C) called before the read
    try
      Result.Sub_004C2B68(Classes.Bounds(0, 0, FViewPort.Width, FViewPort.Height));   { ReadPixels }
    finally
      FRenderingContext.Sub_004C04C8;
    end;
  end;
end;

{ 0x4D15B8 CreateSnapShotBitmap }
function TOSWSceneBuffer.Sub_004D15B8: Graphics.TBitmap;
var
  Bmp: TOSWBitmap32;
begin
  Bmp := Sub_004D14F4;
  try
    Result := Bmp.Sub_004C25FC(nil);              { Create32BitsBitmap }
  finally
    Bmp.Free;
  end;
end;

{ 0x4D1608 CopyToTexture }
procedure TOSWSceneBuffer.Sub_004D1608(ATexture: TOSWTexture; XSrc, YSrc, AWidth, AHeight: Integer;
  XDest, YDest: Integer; Target: Integer; ForceCreateTexture: Boolean);
var
  Handle, BindTarget: Integer;
  Buf: PByte;
  CreateTexture: Boolean;
begin
  try
    if (FRenderingContext <> nil) and FRenderingContext.IsValid then
    begin
      FRenderingContext.Sub_004C0464;
      try
        if Target <= 0 then
        begin
          Target := ATexture.Image.NativeTextureTarget;
          BindTarget := Target;
        end
        else if (Target >= GL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB) and (Target < GL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB + 6) then
          BindTarget := GL_TEXTURE_CUBE_MAP_ARB
        else
          BindTarget := Target;
        CreateTexture := not ATexture.Sub_004ED140;
        if (ATexture.MinFilter <> miNearest) and (ATexture.MinFilter <> miLinear) and not CreateTexture then
        begin
          ATexture.Sub_004ED22C;                  { DestroyHandles: mipmaps need a new texture }
          CreateTexture := True;
        end;
        if CreateTexture then
          Handle := ATexture.Sub_004ED0D8         { AllocateHandle }
        else
          Handle := ATexture.Handle;
        CreateTexture := CreateTexture or ForceCreateTexture;
        FGLStates.Sub_0088F8A8(0, BindTarget, Handle);   { SetGLCurrentTexture }
        if CreateTexture then
        begin
          GetMem(Buf, AWidth * AHeight * 4);
          try
            glReadPixels(0, 0, AWidth, AHeight, GL_RGBA, GL_UNSIGNED_BYTE, Buf);
            case ATexture.MinFilter of
              miNearest, miLinear:
                glTexImage2D(Target, 0, ATexture.Sub_004ED28C, AWidth, AHeight, 0, GL_RGBA, GL_UNSIGNED_BYTE, Buf);
            else
              if GL_SGIS_generate_mipmap and (Target = GL_TEXTURE_2D) then
              begin
                { hardware-accelerated when supported }
                glTexParameteri(Target, GL_GENERATE_MIPMAP_SGIS, GL_TRUE);
                glTexImage2D(Target, 0, ATexture.Sub_004ED28C, AWidth, AHeight, 0, GL_RGBA, GL_UNSIGNED_BYTE, Buf);
              end
              else
                { slower (software mode) }
                gluBuild2DMipmaps(Target, ATexture.Sub_004ED28C, AWidth, AHeight, GL_RGBA, GL_UNSIGNED_BYTE, Buf);
            end;
          finally
            FreeMem(Buf);
          end;
        end
        else
          glCopyTexSubImage2D(Target, 0, XDest, YDest, XSrc, YSrc, AWidth, AHeight);
        ClearGLError;
      finally
        FRenderingContext.Sub_004C04C8;
      end;
    end;
  except
    { the game swallows any error here }
  end;
end;

{ 0x4D1840 SetViewPort }
procedure TOSWSceneBuffer.Sub_004D1840(X, Y, W, H: Integer);
begin
  with FViewPort do
  begin
    Left := X;
    Top := Y;
    Width := W;
    Height := H;
  end;
end;

{ 0x4D1860 Width }
function TOSWSceneBuffer.Sub_004D1860: Integer;
begin
  Result := FViewPort.Width;
end;

{ 0x4D1868 Height }
function TOSWSceneBuffer.Sub_004D1868: Integer;
begin
  Result := FViewPort.Height;
end;

{ 0x4D1870 ResetPerformanceMonitor }
procedure TOSWSceneBuffer.Sub_004D1870;
begin
  FFramesPerSecond := 0;
  FFrameCount := 0;
  FFirstPerfCounter := 0;
end;

{ 0x4D1898 CalcPerformanceMonitor }
procedure TOSWSceneBuffer.Sub_004D1898(Frames: Integer);
var
  PerfCounter, FrameStart: Int64;
begin
  Sub_00891630(FrameStart);                       { QueryPerformanceCounter }
  if FFrameCount = 0 then
    Sub_00891630(FFirstPerfCounter);
  Inc(FFrameCount, Frames);
  Sub_00891630(PerfCounter);
  FLastFrameTime := (PerfCounter - FrameStart) / vCounterFrequency;
  Dec(PerfCounter, FFirstPerfCounter);
  if PerfCounter > 0 then
    FFramesPerSecond := (FFrameCount * vCounterFrequency) / PerfCounter;
end;

{ 0x4D1950 PushModelViewMatrix }
procedure TOSWSceneBuffer.Sub_004D1950(const NewMatrix: TMatrix);
var
  N: Integer;
begin
  N := Length(FModelViewMatrixStack);
  SetLength(FModelViewMatrixStack, N + 1);
  FModelViewMatrixStack[N] := FModelViewMatrix;
  FModelViewMatrix := NewMatrix;
end;

{ 0x4D19AC PopModelViewMatrix }
procedure TOSWSceneBuffer.Sub_004D19AC;
var
  N: Integer;
begin
  N := High(FModelViewMatrixStack);
  FModelViewMatrix := FModelViewMatrixStack[N];
  SetLength(FModelViewMatrixStack, N);
end;

{ 0x4D19F8 PushProjectionMatrix }
procedure TOSWSceneBuffer.Sub_004D19F8(const NewMatrix: TMatrix);
var
  N: Integer;
begin
  N := Length(FProjectionMatrixStack);
  SetLength(FProjectionMatrixStack, N + 1);
  FProjectionMatrixStack[N] := FProjectionMatrix;
  FProjectionMatrix := NewMatrix;
end;

{ 0x4D1A54 PopProjectionMatrix }
procedure TOSWSceneBuffer.Sub_004D1A54;
var
  N: Integer;
begin
  N := High(FProjectionMatrixStack);
  FProjectionMatrix := FProjectionMatrixStack[N];
  SetLength(FProjectionMatrixStack, N);
end;

{ 0x4D1AA0 ScreenToWorld (vector) }
function TOSWSceneBuffer.Sub_004D1AA0(const APoint: TAffineVector): TAffineVector;   { frame 0x4D1B60: 12-byte in/out }
var
  Proj, MV: THomogeneousDblMatrix;
  X, Y, Z: Double;
begin
  if FCamera <> nil then
  begin
    Sub_004A3D40(Proj, FProjectionMatrix);
    Sub_004A3D40(MV, FModelViewMatrix);
    gluUnProject(APoint[0], APoint[1], APoint[2], @MV, @Proj, PGLint(@FViewPort), @X, @Y, @Z);
    Result := Sub_004A2188(X, Y, Z);
  end
  else
    Result := APoint;
end;

{ 0x4D1B60 ScreenToWorld (vector): SetVector(Result, ScreenToWorld(affine)) }
function TOSWSceneBuffer.Sub_004D1B60(const APoint: TVector): TVector;
begin
  Sub_004A22D8(Result, Sub_004D1AA0(Sub_004A215C(APoint)));
end;

{ 0x4D1B94 ScreenToWorld (window coordinates, Y from the top) }
function TOSWSceneBuffer.Sub_004D1B94(ScreenX, ScreenY: Integer): TAffineVector;
begin
  Result := Sub_004D1AA0(Sub_004A2144(ScreenX, FViewPort.Height - ScreenY, 0));   { 0x4D1BD7 }
end;

{ 0x4D1BE8 FastWorldToScreen: the projection with the cached matrices }
function TOSWSceneBuffer.Sub_004D1BE8(const APoint: TAffineVector): TAffineVector;
var
  V, R: TVector;
begin
  if FCamera <> nil then
  begin
    V[0] := FModelViewMatrix[0][0] * APoint[0] + FModelViewMatrix[1][0] * APoint[1]
      + FModelViewMatrix[2][0] * APoint[2] + FModelViewMatrix[3][0];
    V[1] := FModelViewMatrix[0][1] * APoint[0] + FModelViewMatrix[1][1] * APoint[1]
      + FModelViewMatrix[2][1] * APoint[2] + FModelViewMatrix[3][1];
    V[2] := FModelViewMatrix[0][2] * APoint[0] + FModelViewMatrix[1][2] * APoint[1]
      + FModelViewMatrix[2][2] * APoint[2] + FModelViewMatrix[3][2];
    V[3] := FModelViewMatrix[0][3] * APoint[0] + FModelViewMatrix[1][3] * APoint[1]
      + FModelViewMatrix[2][3] * APoint[2] + FModelViewMatrix[3][3];
    R[0] := FProjectionMatrix[0][0] * V[0] + FProjectionMatrix[1][0] * V[1]
      + FProjectionMatrix[2][0] * V[2] + FProjectionMatrix[3][0] * V[3];
    R[1] := FProjectionMatrix[0][1] * V[0] + FProjectionMatrix[1][1] * V[1]
      + FProjectionMatrix[2][1] * V[2] + FProjectionMatrix[3][1] * V[3];
    R[2] := FProjectionMatrix[0][2] * V[0] + FProjectionMatrix[1][2] * V[1]
      + FProjectionMatrix[2][2] * V[2] + FProjectionMatrix[3][2] * V[3];
    R[3] := FProjectionMatrix[0][3] * V[0] + FProjectionMatrix[1][3] * V[1]
      + FProjectionMatrix[2][3] * V[2] + FProjectionMatrix[3][3] * V[3];
    if R[3] <> 0 then
    begin
      R[0] := R[0] / R[3];
      R[1] := R[1] / R[3];
      R[2] := R[2] / R[3];
    end;
    Result[0] := (R[0] * 0.5 + 0.5) * FViewPort.Width + FViewPort.Left;
    Result[1] := (R[1] * 0.5 + 0.5) * FViewPort.Height + FViewPort.Top;
    Result[2] := (1 + R[2]) * 0.5;
  end
  else
    Result := APoint;
end;

{ 0x4D1DDC WorldToScreen (affine vector) }
function TOSWSceneBuffer.Sub_004D1DDC(const APoint: TAffineVector): TAffineVector;
var
  Proj, MV: THomogeneousDblMatrix;
  X, Y, Z: Double;
begin
  if FCamera <> nil then
  begin
    Sub_004A3D40(Proj, FProjectionMatrix);
    Sub_004A3D40(MV, FModelViewMatrix);
    gluProject(APoint[0], APoint[1], APoint[2], @MV, @Proj, PGLint(@FViewPort), @X, @Y, @Z);
    Result := Sub_004A2188(X, Y, Z);
  end
  else
    Result := APoint;
end;

{ 0x4D1E9C WorldToScreen (vector) }
function TOSWSceneBuffer.Sub_004D1E9C(const APoint: TVector): TVector;
var
  A: TAffineVector;
begin
  A := Sub_004D1DDC(Sub_004A215C(APoint));
  Sub_004A227C(Result, A, 0);
end;

{ 0x4D1ED8 ScreenToVector }
function TOSWSceneBuffer.Sub_004D1ED8(const APoint: TVector): TVector;
var
  R: TVector;
begin
  R := Sub_004A257C(Sub_004D1B60(APoint), FCameraAbsolutePosition);
  Sub_004A229C(Result, R);
  Result[3] := 0;
end;

{ 0x4D1F18 ScreenVectorIntersectWithPlane }
function TOSWSceneBuffer.Sub_004D1F18(const AScreenPoint: TVector; const PlanePoint, PlaneNormal: TVector;
  var IntersectPoint: TVector): Boolean;
var
  V, T: TVector;
begin
  if FCamera <> nil then
  begin
    T := Sub_004D1ED8(AScreenPoint);
    Sub_004A229C(V, T);
    Result := Sub_004A74DC(FCameraAbsolutePosition, V, PlanePoint, PlaneNormal, @IntersectPoint);
    IntersectPoint[3] := 1;
  end
  else
    Result := False;
end;

{ 0x4D1F78 ScreenVectorIntersectWithPlaneXZ }
function TOSWSceneBuffer.Sub_004D1F78(const AScreenPoint: TVector; const PlaneY: Single;
  var IntersectPoint: TVector): Boolean;
begin
  Result := Sub_004D1F18(AScreenPoint, Sub_004A21E8(0, PlaneY, 0, 0), YHmgVector, IntersectPoint);
  IntersectPoint[3] := 0;
end;

{ 0x4D1FBC ClearBuffers }
procedure TOSWSceneBuffer.Sub_004D1FBC;
var
  BufferBits: GLbitfield;
begin
  BufferBits := GL_DEPTH_BUFFER_BIT;
  if FContextOptions * [roNoColorBuffer, roNoColorBufferClear] = [] then
    BufferBits := BufferBits or GL_COLOR_BUFFER_BIT;
  if roStencilBuffer in FContextOptions then
    BufferBits := BufferBits or GL_STENCIL_BUFFER_BIT;
  glClear(BufferBits);
end;

{ 0x4D2004 NotifyChange }
procedure TOSWSceneBuffer.Sub_008907BC(Sender: TObject);
begin
  Sub_004D2914;
end;

{ 0x4D200C PrepareRenderingMatrices }
procedure TOSWSceneBuffer.Sub_004D200C(const AViewPort: TRectangle; Resolution: Integer; PickingRect: PRect);
begin
  glMatrixMode(GL_PROJECTION);
  glLoadIdentity;
  if Assigned(PickingRect) then
    gluPickMatrix((PickingRect^.Left + PickingRect^.Right) div 2,
      FViewPort.Height - ((PickingRect^.Top + PickingRect^.Bottom) div 2),
      Abs(PickingRect^.Right - PickingRect^.Left), Abs(PickingRect^.Bottom - PickingRect^.Top),
      PGLint(@FViewPort));
  glGetFloatv(GL_PROJECTION_MATRIX, @FBaseProjectionMatrix);
  if Assigned(FCamera) then
  begin
    FCamera.Sub_004CDD9C(AViewPort, FViewPort.Width, FViewPort.Height, Resolution);
    glGetFloatv(GL_PROJECTION_MATRIX, @FProjectionMatrix);
  end;
  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity;
  if Assigned(FCamera) then
  begin
    FCamera.FScene.FCurrentGLCamera := FCamera;
    FCamera.Sub_004CDBDC;
    FCameraAbsolutePosition := FCamera.Sub_004CA480^;
  end;
  glGetFloatv(GL_MODELVIEW_MATRIX, @FModelViewMatrix);
end;

{ 0x4D2140 DoBaseRender }
procedure OC3TraceMatrices(const What: string);
var
  M: TMatrix;
  I: Integer;
  T: string;
begin
  if (OC3RenderTrace = nil) or (OC3RenderTrace.Count >= 20000) then Exit;
  OC3RenderTrace.Add(What);
  glGetFloatv(GL_PROJECTION_MATRIX, @M);
  T := 'projection';
  for I := 0 to 3 do
    T := T + Format(' [%.3f %.3f %.3f %.3f]', [M[I][0], M[I][1], M[I][2], M[I][3]]);
  OC3RenderTrace.Add(T);
  glGetFloatv(GL_MODELVIEW_MATRIX, @M);
  T := 'modelview';
  for I := 0 to 3 do
    T := T + Format(' [%.3f %.3f %.3f %.3f]', [M[I][0], M[I][1], M[I][2], M[I][3]]);
  OC3RenderTrace.Add(T);
end;

procedure TOSWSceneBuffer.Sub_004D2140(const AViewPort: TRectangle; Resolution: Integer; ADrawState: TDrawState;
  BaseObject: TOSWBaseSceneObject);
var
  Scene: TOSWScene;
  MaxLights: Integer;
begin
  Sub_004D200C(AViewPort, Resolution, nil);
  if OC3RenderTrace <> nil then
    OC3TraceMatrices(Format('frame viewport %d %d %d %d camera %s', [AViewPort.Left, AViewPort.Top, AViewPort.Width,
      AViewPort.Height, BoolToStr(FCamera <> nil, FCamera.ClassName, 'nil')]));
  Sub_004BEA50;                                   { xglMapTexCoordToNull }
  Sub_004BEB0C;                                   { xglMapTexCoordToMain }
  if Assigned(FViewerBeforeRender) then
    FViewerBeforeRender(Self);
  if Assigned(FBeforeRender) and (GetOwner is TComponent) then
    FBeforeRender(Self);
  if Assigned(FCamera) and Assigned(FCamera.FScene) then
  begin
    Scene := FCamera.FScene;
    glGetIntegerv(GL_MAX_LIGHTS, @MaxLights);
    Scene.Sub_004D08BC(MaxLights);
    if FFogEnable then
    begin
      FGLStates.Sub_0088F0F0(stFog);
      FFogEnvironment.Sub_004D0CB4(True);
    end
    else
      FGLStates.Sub_0088F148(stFog);
    Scene.Sub_004CFFDC(Self, AViewPort.Width, AViewPort.Height, ADrawState, BaseObject);
  end;
  if Assigned(FPostRender) and (GetOwner is TComponent) then
    FPostRender(Self);
end;

{ 0x4D224C RenderToFBO }
procedure TOSWSceneBuffer.Sub_004D224C(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; BaseObject: TOSWBaseSceneObject);
var
  PerfCounter, FrameStart: Int64;
  R, SaveViewPort: TRectangle;
begin
  if GL_EXT_framebuffer_object and not FRendering and (FRenderingContext <> nil) and (FCamera <> nil)
    and (FCamera.FScene <> nil) then
  begin
    Sub_00891630(FrameStart);
    FCamera.Sub_004CA154;
    FCamera.FScene.Sub_004CFDCC(Self);
    FRendering := True;
    try
      FRenderingContext.Sub_004C0464;
      try
        if FFrameCount = 0 then
          Sub_00891630(FFirstPerfCounter);
        FRenderDPI := 96;                         { default value for screen }
        ClearGLError;
        Sub_004D13D4;
        R.Left := 0;
        R.Top := 0;
        R.Width := ATexture.Image.Width;
        R.Height := ATexture.Image.Height;
        glViewport(R.Left, R.Top, R.Width, R.Height);
        SaveViewPort := FViewPort;
        FViewPort := R;
        FCamera.FScene.Sub_004D02B4(ATexture, AFBO, Self, FViewPort.Width, FViewPort.Height, FDrawState, BaseObject);
        FViewPort := SaveViewPort;
        with FViewPort do
          glViewport(Left, Top, Width, Height);
        CheckOpenGLError;
        glFinish;
        Inc(FFrameCount);
        Sub_00891630(PerfCounter);
        FLastFrameTime := (PerfCounter - FrameStart) / vCounterFrequency;
        Dec(PerfCounter, FFirstPerfCounter);
        if PerfCounter > 0 then
          FFramesPerSecond := (FFrameCount * vCounterFrequency) / PerfCounter;
        CheckOpenGLError;
      finally
        FRenderingContext.Sub_004C04C8;
      end;
    finally
      FRendering := False;
    end;
  end;
end;

{ 0x4D24D8 Render }
procedure TOSWSceneBuffer.Sub_004D24D8(BaseObject: TOSWBaseSceneObject);
var
  PerfCounter, FrameStart: Int64;
  BackColor: TVector;
begin
  if (not FRendering) and (FRenderingContext <> nil) and (not FRenderingContext.Sub_004C00DC)
    and (FCamera <> nil) and (FCamera.FScene <> nil) then
  begin
    BackColor := Sub_004F20C4(FBackgroundColor, FBackgroundAlpha);   { ConvertWinColor }
    Sub_00891630(FrameStart);
    if (FCamera <> nil) and (FCamera.FScene <> nil) then
    begin
      FCamera.Sub_004CA154;                       { 0x4D2569: EAX = FCamera }
      FCamera.FScene.Sub_004CFDCC(Self);
    end;
    FRendering := True;
    try
      FRenderingContext.Sub_004C0464;
      try
        if FFrameCount = 0 then
          Sub_00891630(FFirstPerfCounter);
        FRenderDPI := 96;                         { default value for screen }
        ClearGLError;
        Sub_004D13D4;
        { clear the buffers }
        glClearColor(BackColor[0], BackColor[1], BackColor[2], BackColor[3]);
        Sub_004D1FBC;
        CheckOpenGLError;
        { render }
        Sub_004D2140(FViewPort, FRenderDPI, FDrawState, BaseObject);
        CheckOpenGLError;
        if not (roNoSwapBuffers in FContextOptions) then
          FRenderingContext.SwapBuffers;      // PORT: TOSWContext VMT slot 11 (+$2C), SwapBuffers
        { yes, calculate frames per second... }
        Inc(FFrameCount);
        Sub_00891630(PerfCounter);
        FLastFrameTime := (PerfCounter - FrameStart) / vCounterFrequency;
        Dec(PerfCounter, FFirstPerfCounter);
        if PerfCounter > 0 then
          FFramesPerSecond := (FFrameCount * vCounterFrequency) / PerfCounter;
        CheckOpenGLError;
      finally
        if OC3GLArrayCheck then
          OC3CheckClientArrays('frame');      { PORT: development check, see OC3GLArrayCheck }
        FRenderingContext.Sub_004C04C8;
      end;
      if Assigned(FAfterRender) and (GetOwner is TComponent) then
        FAfterRender(Self);
    finally
      FRendering := False;
    end;
  end;
end;

{ 0x4D274C }
procedure TOSWSceneBuffer.SetBackgroundColor(AColor: D7Types.TColor);
begin
  if FBackgroundColor <> AColor then
    FBackgroundColor := AColor;
end;

{ 0x4D275C }
procedure TOSWSceneBuffer.SetAmbientColor(AColor: TOSWColor);
begin
  FAmbientColor.Assign(AColor);
end;

{ 0x4D2768 SetCamera }
procedure TOSWSceneBuffer.Sub_004D2768(ACamera: TOSWCamera);
begin
  if ACamera <> FCamera then
  begin
    if FCamera <> nil then
    begin
      if FCamera.FScene <> nil then
        FCamera.FScene.Sub_004CFE34(Self);
      FCamera := nil;
    end;
    if (ACamera <> nil) and (ACamera.FScene <> nil) then
    begin
      FCamera := ACamera;
      FCamera.Sub_004CB8DC;
    end;
  end;
end;

{ 0x4D27B4 }
procedure TOSWSceneBuffer.SetContextOptions(Options: TContextOptions);
begin
  if FContextOptions <> Options then
  begin
    FContextOptions := Options;
    Sub_004D2938;
  end;
end;

{ 0x4D27E0 }
procedure TOSWSceneBuffer.SetDepthTest(AValue: Boolean);
begin
  if FDepthTest <> AValue then
    FDepthTest := AValue;
end;

{ 0x4D27F0 }
procedure TOSWSceneBuffer.SetFaceCulling(AValue: Boolean);
begin
  if FFaceCulling <> AValue then
    FFaceCulling := AValue;
end;

{ 0x4D2800 }
procedure TOSWSceneBuffer.SetLighting(AValue: Boolean);
begin
  if FLighting <> AValue then
    FLighting := AValue;
end;

{ 0x4D2810 }
procedure TOSWSceneBuffer.SetAntiAliasing(const Val: TOSWAntiAliasing);
begin
  if FAntiAliasing <> Val then
  begin
    FAntiAliasing := Val;
    Sub_004D2938;
  end;
end;

{ 0x4D2824 }
procedure TOSWSceneBuffer.SetDirectAntiAliasing(const Val: TOSWAntiAliasing);
begin
  if FAntiAliasing <> Val then
    FAntiAliasing := Val;
end;

{ 0x4D2834 }
procedure TOSWSceneBuffer.SetDepthPrecision(const Val: TOSWDepthPrecision);
begin
  if FDepthPrecision <> Val then
  begin
    FDepthPrecision := Val;
    Sub_004D2938;
  end;
end;

{ 0x4D2848 }
procedure TOSWSceneBuffer.SetColorDepth(const Val: TOSWColorDepth);
begin
  if FColorDepth <> Val then
  begin
    FColorDepth := Val;
    Sub_004D2938;
  end;
end;

{ 0x4D285C }
procedure TOSWSceneBuffer.SetShadeModel(const Val: TOSWShadeModel);
begin
  if FShadeModel <> Val then
    FShadeModel := Val;
end;

{ 0x4D286C }
procedure TOSWSceneBuffer.SetFogEnable(AValue: Boolean);
begin
  if FFogEnable <> AValue then
    FFogEnable := AValue;
end;

{ 0x4D287C }
procedure TOSWSceneBuffer.SetFogEnvironment(AValue: TOSWFogEnvironment);
begin
  FFogEnvironment.Assign(AValue);
end;

{ 0x4D2888 }
function TOSWSceneBuffer.IsStoredFogEnvironment: Boolean;
begin
  Result := not FFogEnvironment.Sub_004D0C4C;
end;

{ 0x4D289C }
procedure TOSWSceneBuffer.SetAccumBufferBits(const Val: Integer);
begin
  if FAccumBufferBits <> Val then
  begin
    FAccumBufferBits := Val;
    Sub_004D2938;
  end;
end;

{ 0x4D28B0 }
procedure TOSWSceneBuffer.SetRenderTexture(const Val: Boolean);
begin
  if FRenderTexture <> Val then
  begin
    FRenderTexture := Val;
    Sub_004D2938;
  end;
end;

{ 0x4D28C4 }
procedure TOSWSceneBuffer.SetRenderDepthTexture(const Val: Boolean);
begin
  if FRenderDepthTexture <> Val then
  begin
    FRenderDepthTexture := Val;
    Sub_004D2938;
  end;
end;

{ 0x4D28D8 }
procedure TOSWSceneBuffer.SetRenderTextureMipMap(const Val: Boolean);
begin
  if FRenderTextureMipMap <> Val then
  begin
    FRenderTextureMipMap := Val;
    Sub_004D2938;
  end;
end;

{ 0x4D28EC }
procedure TOSWSceneBuffer.SetRenderTextureFormat(const Val: TOSWRenderTextureFormat);
begin
  if FRenderTextureFormat <> Val then
  begin
    FRenderTextureFormat := Val;
    Sub_004D2938;
  end;
end;

{ 0x4D2900 }
procedure TOSWSceneBuffer.SetRenderTextureTarget(const Val: TOSWRenderTextureTarget);
begin
  if FRenderTextureTarget <> Val then
  begin
    FRenderTextureTarget := Val;
    Sub_004D2938;
  end;
end;

{ 0x4D2914 DoChange }
procedure TOSWSceneBuffer.Sub_004D2914;
begin
  if not FRendering and Assigned(FOnChange) then
    FOnChange(Self);
end;

{ 0x4D2938 DoStructuralChange }
procedure TOSWSceneBuffer.Sub_004D2938;
begin
  if Assigned(FOnStructuralChange) then
    FOnStructuralChange(Self);
end;

{ 0x4D2958 AddToDeferredList }
procedure TOSWSceneBuffer.Sub_004D2958(const AnObject: TOSWBaseSceneObject; Distance: Single; CheckUnique: Boolean);
begin
  if (FDeferredObjList <> nil) and (FDeferredDistList <> nil) then
    if not CheckUnique or (FDeferredObjList.Sub_0089DF38(AnObject) = -1) then
    begin
      FDeferredObjList.Sub_0089DD90(AnObject);
      FDeferredDistList.Sub_004AA7AC(Distance);
    end;
end;

{ ------------------------------------------------------------------ TOSWNonVisualViewer }

{ 0x4D29AC }
constructor TOSWNonVisualViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FWidth := 256;
  FHeight := 256;
  FBuffer := TOSWSceneBuffer.Create(Self);
  FBuffer.FOnChange := Sub_004D2BB4;
  FBuffer.FOnStructuralChange := Sub_004D2BB8;
  FBuffer.FOnPrepareGLContext := Sub_004D2BA8;
end;

{ 0x4D2A40 }
destructor TOSWNonVisualViewer.Destroy;
begin
  FBuffer.Free;
  inherited Destroy;
end;

{ 0x4D2A70 }
procedure TOSWNonVisualViewer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = GetCamera) then
    SetCamera(nil);
  inherited Notification(AComponent, Operation);
end;

{ 0x4D2AA4 CopyToTexture (whole viewer) }
procedure TOSWNonVisualViewer.Sub_004D2AA4(ATexture: TOSWTexture);
begin
  Sub_004D2ABC(ATexture, 0, 0, FWidth, FHeight, 0, 0);
end;

{ 0x4D2ABC CopyToTexture }
procedure TOSWNonVisualViewer.Sub_004D2ABC(ATexture: TOSWTexture; XSrc, YSrc, AWidth, AHeight: Integer;
  XDest, YDest: Integer);
begin
  FBuffer.Sub_004D1608(ATexture, XSrc, YSrc, AWidth, AHeight, XDest, YDest, 0, False);
end;

{ 0x4D2AE8 }
procedure TOSWNonVisualViewer.SetBeforeRender(const Val: TNotifyEvent);
begin
  FBuffer.FBeforeRender := Val;
end;

{ 0x4D2B04 }
function TOSWNonVisualViewer.GetBeforeRender: TNotifyEvent;
begin
  Result := FBuffer.FBeforeRender;
end;

{ 0x4D2B1C }
procedure TOSWNonVisualViewer.SetPostRender(const Val: TNotifyEvent);
begin
  FBuffer.FPostRender := Val;
end;

{ 0x4D2B38 }
function TOSWNonVisualViewer.GetPostRender: TNotifyEvent;
begin
  Result := FBuffer.FPostRender;
end;

{ 0x4D2B50 }
procedure TOSWNonVisualViewer.SetAfterRender(const Val: TNotifyEvent);
begin
  FBuffer.FAfterRender := Val;
end;

{ 0x4D2B6C }
function TOSWNonVisualViewer.GetAfterRender: TNotifyEvent;
begin
  Result := FBuffer.FAfterRender;
end;

{ 0x4D2B84 }
procedure TOSWNonVisualViewer.SetCamera(const Val: TOSWCamera);
begin
  FBuffer.Sub_004D2768(Val);
end;

{ 0x4D2B90 }
function TOSWNonVisualViewer.GetCamera: TOSWCamera;
begin
  Result := FBuffer.FCamera;
end;

{ 0x4D2B9C }
procedure TOSWNonVisualViewer.SetBuffer(const Val: TOSWSceneBuffer);
begin
  FBuffer.Assign(Val);
end;

{ 0x4D2BA8 DoOnPrepareGLContext }
procedure TOSWNonVisualViewer.Sub_004D2BA8(Sender: TObject);
begin
  Sub_004D2BB0;
end;

{ 0x4D2BB0 PrepareGLContext }
procedure TOSWNonVisualViewer.Sub_004D2BB0;
begin
end;

{ 0x4D2BB4 DoBufferChange }
procedure TOSWNonVisualViewer.Sub_004D2BB4(Sender: TObject);
begin
end;

{ 0x4D2BB8 DoBufferStructuralChange }
procedure TOSWNonVisualViewer.Sub_004D2BB8(Sender: TObject);
begin
  FBuffer.Sub_004D12D8;
end;

{ 0x4D2BC4 }
procedure TOSWNonVisualViewer.SetWidth(const Val: Integer);
begin
  if Val <> FWidth then
  begin
    FWidth := Val;
    if FWidth < 1 then
      FWidth := 1;
    Sub_004D2BB8(Self);
  end;
end;

{ 0x4D2BE8 }
procedure TOSWNonVisualViewer.SetHeight(const Val: Integer);
begin
  if Val <> FHeight then
  begin
    FHeight := Val;
    if FHeight < 1 then
      FHeight := 1;
    Sub_004D2BB8(Self);
  end;
end;

{ ------------------------------------------------------------------ TOSWMemoryViewer }

{ 0x4D2C0C }
constructor TOSWMemoryViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetWidth(256);
  SetHeight(256);
  FBufferCount := 1;
end;

{ 0x4D2C60 InstantiateRenderingContext }
procedure TOSWMemoryViewer.Sub_004D2C60;
begin
  if FBuffer.FRenderingContext = nil then
  begin
    FBuffer.Sub_004D1840(0, 0, FWidth, FHeight);
    FBuffer.Sub_004D10C8(0, True, FBufferCount);
  end;
end;

{ 0x4D2C90 Render }
procedure TOSWMemoryViewer.Sub_00403490(BaseObject: TOSWBaseSceneObject);
begin
  Sub_004D2C60;
  if not FBuffer.FRenderingContext.IsValid then
    Exit;
  FBuffer.Sub_004D24D8(BaseObject);
end;

{ 0x4D2CBC RenderToFBO }
procedure TOSWMemoryViewer.Sub_004D2CBC(ATexture: TOSWTexture; AFBO: TOSWFBOHandle; BaseObject: TOSWBaseSceneObject);
begin
  Sub_004D2C60;
  if not FBuffer.FRenderingContext.IsValid then
    Exit;
  FBuffer.Sub_004D224C(ATexture, AFBO, BaseObject);
end;

{ 0x4D2CF8 }
procedure TOSWMemoryViewer.SetBufferCount(const Val: Integer);
begin
  if Val <> FBufferCount then
  begin
    FBufferCount := Val;
    if FBufferCount < 1 then
      FBufferCount := 1;
    if FBufferCount > 4 then
      FBufferCount := 4;
    FBuffer.Sub_004D12D8;
  end;
end;

{ the hook of OSWMisc's TOSWCoordinates.NotifyChange (0x890A94): a change of Position, Direction, Up, Scaling or
  Rotation of a scene object reaches its CoordinateChanged, which marks its matrices for a rebuild. Without it a
  scene object keeps the matrix it got first: the camera stays where it was made and the scene is not seen. }
procedure CoordinatesOwnerChanged(AOwner: TPersistent; Sender: TOSWCoordinates);
begin
  TOSWBaseSceneObject(AOwner).Sub_004CB948(Sender);
end;

{ 0x4D2D80 Initialization; 0x4D2D24 Finalization (the typed constant name arrays 0x8F4DD4 / 0x8F4DC8 are
  finalized by the compiler). }
initialization
  Sub_00891638(vCounterFrequency);               { QueryPerformanceFrequency }
  OSWMisc.vCoordinatesOwnerClass := TOSWBaseSceneObject;
  OSWMisc.vCoordinatesOwnerChanged := @CoordinatesOwnerChanged;

end.

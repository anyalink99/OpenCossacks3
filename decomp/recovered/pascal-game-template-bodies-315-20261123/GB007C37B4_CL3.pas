unit GB007C37B4_CL3;

{ XGameObject: TXGameObject.Release (0x7C37B4, called by Destroy 0x7C3498 with False): releases the object's game-side
  state: leaves its world sector, restores the state-machine state name, detaches the space child kept in TagObject,
  hands the decal back to the project's decal manager, unregisters from the player, frees the owned properties,
  helper objects and non-default material/sector holder, and optionally removes itself from its scene parent. }

{$A4}

interface

uses Classes, GC008FA508_P12_CL3;

type
  TVector = array[0..3] of Single;
  PVector = ^TVector;
  TMatrix = array[0..3] of TVector;
  { ---- OSWScene / OSWObjects scene-object chain: reconstructed declarations (CL3, wave 5) ----
    TOSWBaseSceneObject (VMT 0x4C659C, size 0xA0, parent TOSWUpdateAbleComponent): GLScene TGLBaseSceneObject
    fields in GLScene order, offsets checked against the OSW code:
      ctor 0x4C96F4: FChildren(60) := nil, FObjectStyle(3C), FChanges(54), FPosition(44) FRotation(70)
      FDirection(48) FUp(4C) FScaling(50) := TOSWCoordinates.Create, FLocalMatrix(38) := GetMem(64) identity,
      FVisible(64) := True, FObjectsSorting(75), FVisibilityCulling(76), FTagObject(98) := nil, FTagFloat(9C) := 0;
      Destroy 0x4C980C frees FLocalMatrix, FGLObjectEffects(94), FGLBehaviours(90), FListHandle(40), the five
      coordinates, removes itself from FParent(58) (virtual Remove) and frees FChildren;
      Assign 0x4CAB18 copies FVisible, FShowAxes(6C), FObjectsSorting, FVisibilityCulling, FRotation, FScene(5C),
      the three events 78/80/88, behaviours/effects (GetBehaviours 0x4CC3E4 / GetEffects 0x4CC430 create 90/94 on
      demand), Tag and FTagFloat (9C);
      the events: 78 FOnProgress (GLScene), 80 fired by TransformationChanged 0x4CB8DC (slot 42, sets
      ocTransformation), 88 fired by StructureChanged 0x4CB85C (slot 40, sets ocStructure): OSW TNotifyEvent additions.
    Virtual slots 14..43 at their native VAs (as the accepted round-259 declaration), GLScene names where the slot is
    identified: SetVisible 14, GetHandle 19, RayCastIntersect 25, Remove 32, StructureChanged 40,
    TransformationChanged 42.
    TOSWCustomSceneObject (0x4C6DF8, 0xA8): FMaterial A0, FHint A4 (accepted round 259);
    TOSWImmaterialSceneObject (0x4C708C, 0xA8); TOSWCameraInvariantObject (0x4C73F0, 0xAC): FCamInvarianceMode A8
    (RTTI of TOSWDummyCube, ctor 0x4CEB94);
    TOSWDummyCube (0x8739A4, 0xC8): RTTI CubeSize B0, EdgeColor B4, VisibleAtRunTime B8, Amalgamate B9,
    OnVisibilityDetermination C0; ctor 0x8753B8: FCubeSize := 1, FEdgeColor := TOSWColor.Create, FGroupList(BC) :=
    TOSWVirtualHandle.Create; the 4 bytes at AC are read or written nowhere in the image (ctor, Destroy 0x875450,
    Assign 0x87548C, the DummyCube methods and TXTerrain, its only descendant): UNRESOLVED field, declared below
    with that note.
    ALIGNMENT: the native sizes are not rounded to 8 although the chain holds method pointers (TOSWCameraInvariantObject
    0xAC, TOSWDummyCube 0xC8 + TXTerrain fields from C8): dcc32 7 rounds such classes to 8 under A8 (measured: the
    probe compiler puts TOSWCameraInvariantObject at 0xB0), so these units were compiled with 4-byte field alignment;
    the including unit states $A4. }

  TProgressTimes = record
    deltaTime, newTime: Double;
  end;
  PMatrix = ^TMatrix;
  TOSWObjectStyle = (osDirectDraw, osDoesTemperWithColorsOrFaceWinding, osIgnoreDepthBuffer,
    osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
  TOSWProgressEvent = procedure(Sender: TObject; const deltaTime, newTime: Double) of object;
  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation);

  TOSWCoordinates = class(TObject);       { OSWMisc (type reference) }
  TOSWListHandle = class(TObject);        { OSWContext (type reference) }
  TOSWVirtualHandle = class(TObject);     { _Unit100 (type reference) }
  TOSWColor = class(TObject);             { OSWTexture (type reference) }
  TOSWScene = class(TComponent);          { OSWScene (type reference) }
  TOSWBehaviours = class(TObject);        { OSWScene (type reference) }
  TOSWObjectEffects = class(TObject);     { OSWScene (type reference) }
  TOSWMaterial = class(TObject);          { OSWTexture (type reference) }
  TPersistentObjectList = class(TObject); { OSWPersistentClasses (type reference) }
  TRenderContextInfo = record end;        { OSWRenderContextInfo (type reference) }

  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual;
  end;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;   { 30, 34 }
    FLocalMatrix: PMatrix;                          { 38 }
    FObjectStyle: TOSWObjectStyles;                 { 3C }
    FListHandle: TOSWListHandle;                    { 40 }
    FPosition: TOSWCoordinates;                     { 44 }
    FDirection, FUp: TOSWCoordinates;               { 48, 4C }
    FScaling: TOSWCoordinates;                      { 50 }
    FChanges: TObjectChanges;                       { 54 }
    FParent: TOSWBaseSceneObject;                   { 58 }
    FScene: TOSWScene;                              { 5C }
    FChildren: TPersistentObjectList;               { 60 }
    FVisible: Boolean;                              { 64 }
    FUpdateCount: Integer;                          { 68 }
    FShowAxes: Boolean;                             { 6C }
    FRotation: TOSWCoordinates;                     { 70 }
    FIsCalculating: Boolean;                        { 74 }
    FObjectsSorting: TOSWObjectsSorting;            { 75 }
    FVisibilityCulling: TOSWVisibilityCulling;      { 76 }
    FOnProgress: TOSWProgressEvent;                 { 78 }
    FOnTransformationChanged: TNotifyEvent;         { 80 }
    FOnStructureChanged: TNotifyEvent;              { 88 }
    FGLBehaviours: TOSWBehaviours;                  { 90 }
    FGLObjectEffects: TOSWObjectEffects;            { 94 }
    FTagObject: TObject;                            { 98 }
    FTagFloat: Single;                              { 9C }
  public
    procedure SetVisible(aValue: Boolean); virtual;                 { 14  0x4CC3A4 }
    procedure dep_004CC3B0; virtual;                                { 15 }
    procedure dep_004C99A8; virtual;                                { 16 }
    procedure dep_004CAB0C; virtual;                                { 17 }
    procedure dep_004C99EC; virtual;                                { 18 }
    function GetHandle(var rci: TRenderContextInfo): Cardinal; virtual; { 19  0x4C9928 }
    procedure dep_004CA590; virtual;                                { 20 }
    procedure dep_004CA690; virtual;                                { 21 }
    procedure dep_004CA6AC; virtual;                                { 22 }
    procedure dep_004CA740; virtual;                                { 23 }
    procedure dep_004CA884; virtual;                                { 24 }
    function RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector = nil;
      intersectNormal: PVector = nil): Boolean; virtual;            { 25  0x4CA8F4 }
    procedure dep_004CA980; virtual;                                { 26 }
    procedure dep_004C9EE4; virtual;                                { 27 }
    procedure dep_004C9F04; virtual;                                { 28 }
    procedure dep_004C9E8C; virtual;                                { 29 }
    procedure dep_004C9A64; virtual;                                { 30 }
    procedure dep_004CBBA0; virtual;                                { 31 }
    procedure Remove(aChild: TOSWBaseSceneObject; keepChildren: Boolean); virtual; { 32  0x4CBC20 }
    procedure dep_004CB90C; virtual;                                { 33 }
    procedure dep_004C99F0; virtual;                                { 34 }
    procedure dep_004C99F4; virtual;                                { 35 }
    procedure dep_004C9A0C; virtual;                                { 36 }
    procedure dep_004CBD30; virtual;                                { 37 }
    procedure dep_004CBF58; virtual;                                { 38 }
    procedure dep_004CBFB4; virtual;                                { 39 }
    procedure StructureChanged; virtual;                            { 40  0x4CB85C }
    procedure dep_004CB948; virtual;                                { 41 }
    procedure TransformationChanged; virtual;                       { 42  0x4CB8DC }
    procedure dep_004CC514; virtual;                                { 43 }
    property Parent: TOSWBaseSceneObject read FParent;
    property TagObject: TObject read FTagObject;
  end;

  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWMaterial;                        { A0 }
    FHint: string;                                  { A4 }
  end;

  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  end;

  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  end;

  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  private
    FCamInvarianceMode: TOSWCameraInvarianceMode;   { A8 }
  end;

  TOSWVisibilityDeterminationEvent = function(Sender: TObject; var rci: TRenderContextInfo): Boolean of object;

  TOSWDummyCube = class(TOSWCameraInvariantObject)
  private
    FUnresolvedAC: Integer;                         { AC  UNRESOLVED: 4 bytes no code reads or writes }
    FCubeSize: Single;                              { B0 }
    FEdgeColor: TOSWColor;                          { B4 }
    FVisibleAtRunTime, FAmalgamate: Boolean;        { B8, B9 }
    FGroupList: TOSWVirtualHandle;                  { BC }
    FOnVisibilityDetermination: TOSWVisibilityDeterminationEvent; { C0 }
  end;

  { XShadowMap.TXSpaceChild (VMT 0081ECA4, size 80): named by its VMT-76 slot for the checked VMT binding }
  TC0081EC58 = class(TObject)
  end;

  TXWorldSector = class(TObject)
  public
    procedure dep_007D7630(AHolder: TObject);  { forwards AHolder to its +58 object (0x84E074 reads edx) }
  end;

  TXSectorHolder = class(TObject)
  private
    FSector: TXWorldSector;
  end;

  TXProperties = class;
  { _Unit333.TXBaseProperty (VMT 0x836BB8, size 0x0C): virtual ctor Create(AOwner) at slot 2 (0x839408 stores the
    owner at 04), slots 0/1/3/4 = 0x83959C/0x8394E8/0x839454/0x839468, Destroy 0x83942C; 08 and 09 are the two flags
    0x84610C/0x846754/0x846764 test }
  TXBaseProperty = class(TObject)
  private
    FOwner: TXProperties;           { 04 }
    FEnabled: Boolean;              { 08 }
    FInherited: Boolean;            { 09 }
  public
    procedure dep_0083959C; virtual;
    procedure dep_008394E8; virtual;
    constructor Create(AOwner: TXProperties); virtual;
    procedure dep_00839454; virtual;
    procedure dep_00839468; virtual;
    destructor Destroy; override;
  end;
  TXBasePropertyClass = class of TXBaseProperty;
  TXMainProperty = class(TXBaseProperty);
  TXDebugProperty = class(TXBaseProperty);
  TXDesignProperty = class(TXBaseProperty);
  TXStringProperty = class(TXBaseProperty);
  TXCollisionMaskProperty = class(TXBaseProperty);
  TXCollisionMeshProperty = class(TXBaseProperty);
  TXActorProperty = class(TXBaseProperty);
  TXMaterialProperty = class(TXBaseProperty);
  TXMoveProperty = class(TXBaseProperty);
  TXRotateProperty = class(TXBaseProperty);
  TXSoundProperty = class(TXBaseProperty);
  TXPFXProperty = class(TXBaseProperty);
  TXFrameAnimationProperty = class(TXBaseProperty);
  TXScaleProperty = class(TXBaseProperty);
  TXDirectionUpProperty = class(TXBaseProperty);
  TXDispersitionProperty = class(TXBaseProperty);
  TXOffsetProperty = class(TXBaseProperty);
  TXAutoChildrenProperty = class(TXBaseProperty);
  TXSelectionProperty = class(TXBaseProperty);
  TXDecalProperty = class(TXBaseProperty);
  TXCmdsProperty = class(TXBaseProperty);
  { TXStateMachineProperty (VMT 0x83795C, size 0x48; RTTI managed strings 14/18/1C/28/30/38/40) }
  TXStateMachine = class(TObject);   { _Unit323 (type reference) }
  TXStateMachineProperty = class(TXBaseProperty)
  private
    FActive: Boolean;               { 0C  False in the ctor 0x83FBF0 }
    FStateMachine: TXStateMachine;  { 10  TXStateMachine.Create }
    FFileName: string;              { 14 }
    FStateName: string;             { 18  restored by TXGameObject.Release 0x7C37B4 }
    FInitState: string;             { 1C }
    FMode1, FMode2: Byte;           { 20, 21  := 3 }
    F24: Integer;                   { 24  := 0 }
    FEvent1: string;                { 28 }
    FEvent1Id: Integer;             { 2C  := -1 }
    FEvent2: string;                { 30 }
    FEvent2Id: Integer;             { 34  := -1 }
    FEvent3: string;                { 38 }
    FEvent3Id: Integer;             { 3C  := -1 }
    FEvent4: string;                { 40 }
    FEvent4Id: Integer;             { 44  := -2 }
  end;
  { _Unit333.TXProperties (VMT 0x838F34, size 0x64): FOwner 04, the 22 property objects 08..5C (setters 0x845B78..
    0x845E18 in this order, each replacing the field through 0x8460C8 with its class), FStateMachineLibrary 60 (ctor
    0x846244, Get/Set 0x8460AC/0x8460BC); Destroy 0x846280. Members in implementation (MAP) order, except that the
    public predicates 0x846754/0x846764 (called from other units, so public) are declared before the constructor:
    the release code of TXGameObject (0x7C37B4) keeps the field in edi only when TXProperties.Destroy sits at
    declaration position 55..62 (measured sweep); MAP order alone gives 54. }
  TXProperties = class(TObject)
  private
    FOwner: TXProperties;
    FMainProperty: TXMainProperty;
    FDebugProperty: TXDebugProperty;
    FDesignProperty: TXDesignProperty;
    FStringProperty: TXStringProperty;
    FCollisionMaskProperty: TXCollisionMaskProperty;
    FCollisionMeshProperty: TXCollisionMeshProperty;
    FActorProperty: TXActorProperty;
    FMaterialProperty: TXMaterialProperty;
    FStateMachineProperty: TXStateMachineProperty;
    FMoveProperty: TXMoveProperty;
    FRotateProperty: TXRotateProperty;
    FSoundProperty: TXSoundProperty;
    FPFXProperty: TXPFXProperty;
    FFrameAnimationProperty: TXFrameAnimationProperty;
    FScaleProperty: TXScaleProperty;
    FDirectionUpProperty: TXDirectionUpProperty;
    FDispersitionProperty: TXDispersitionProperty;
    FOffsetProperty: TXOffsetProperty;
    FAutoChildrenProperty: TXAutoChildrenProperty;
    FSelectionProperty: TXSelectionProperty;
    FDecalProperty: TXDecalProperty;
    FCmdsProperty: TXCmdsProperty;
    FStateMachineLibrary: TObject;
    procedure SetMainProperty(const Value: TXMainProperty);
    procedure SetDebugProperty(const Value: TXDebugProperty);
    procedure SetDesignProperty(const Value: TXDesignProperty);
    procedure SetStringProperty(const Value: TXStringProperty);
    procedure SetCollisionMaskProperty(const Value: TXCollisionMaskProperty);
    procedure SetCollisionMeshProperty(const Value: TXCollisionMeshProperty);
    procedure SetActorProperty(const Value: TXActorProperty);
    procedure SetMaterialProperty(const Value: TXMaterialProperty);
    procedure SetStateMachineProperty(const Value: TXStateMachineProperty);
    procedure SetMoveProperty(const Value: TXMoveProperty);
    procedure SetRotateProperty(const Value: TXRotateProperty);
    procedure SetSoundProperty(const Value: TXSoundProperty);
    procedure SetPFXProperty(const Value: TXPFXProperty);
    procedure SetFrameAnimationProperty(const Value: TXFrameAnimationProperty);
    procedure SetScaleProperty(const Value: TXScaleProperty);
    procedure SetDirectionUpProperty(const Value: TXDirectionUpProperty);
    procedure SetDispersitionProperty(const Value: TXDispersitionProperty);
    procedure SetOffsetProperty(const Value: TXOffsetProperty);
    procedure SetAutoChildrenProperty(const Value: TXAutoChildrenProperty);
    procedure SetSelectionProperty(const Value: TXSelectionProperty);
    procedure SetDecalProperty(const Value: TXDecalProperty);
    procedure SetCmdsProperty(const Value: TXCmdsProperty);
    procedure SetOwner(const Value: TXProperties);
    function GetStateMachineLibrary: TObject;
    procedure SetStateMachineLibrary(const Value: TObject);
    function ReplaceProperty(AClass: TClass; AOld, ANew: TXBaseProperty): TXBaseProperty;  { 0x8460C8 }
    function CopyProperty(AClass: TXBasePropertyClass; ASource: TXBaseProperty): TXBaseProperty;  { 0x84610C }
    procedure FreeOwnProperty(AProperty: TXBaseProperty);  { 0x84614C }
    procedure Clear;  { 0x846160 }
  public
    function PropertyEnabled(AProperty: TXBaseProperty): Boolean;    { 0x846754: AProperty.FEnabled (XPlayer, _Unit388, XObjectCollection) }
    function PropertyInherited(AProperty: TXBaseProperty): Boolean;  { 0x846764: AProperty.FInherited (XPlayer) }
    constructor Create(AOwner: TXProperties);
    destructor Destroy; override;
    procedure AssignOwner(Source: TXProperties);   { 0x8462AC: SetOwner(Source.FOwner) (XObjectCollection) }
    procedure Assign(Source: TXProperties);        { 0x8462BC (XObjectCollection) }
    procedure dep_0084631C;
    property MainProperty: TXMainProperty read FMainProperty write SetMainProperty;
    property DebugProperty: TXDebugProperty read FDebugProperty write SetDebugProperty;
    property DesignProperty: TXDesignProperty read FDesignProperty write SetDesignProperty;
    property StringProperty: TXStringProperty read FStringProperty write SetStringProperty;
    property CollisionMaskProperty: TXCollisionMaskProperty read FCollisionMaskProperty write SetCollisionMaskProperty;
    property CollisionMeshProperty: TXCollisionMeshProperty read FCollisionMeshProperty write SetCollisionMeshProperty;
    property ActorProperty: TXActorProperty read FActorProperty write SetActorProperty;
    property MaterialProperty: TXMaterialProperty read FMaterialProperty write SetMaterialProperty;
    property StateMachineProperty: TXStateMachineProperty read FStateMachineProperty write SetStateMachineProperty;
    property MoveProperty: TXMoveProperty read FMoveProperty write SetMoveProperty;
    property RotateProperty: TXRotateProperty read FRotateProperty write SetRotateProperty;
    property SoundProperty: TXSoundProperty read FSoundProperty write SetSoundProperty;
    property PFXProperty: TXPFXProperty read FPFXProperty write SetPFXProperty;
    property FrameAnimationProperty: TXFrameAnimationProperty read FFrameAnimationProperty write SetFrameAnimationProperty;
    property ScaleProperty: TXScaleProperty read FScaleProperty write SetScaleProperty;
    property DirectionUpProperty: TXDirectionUpProperty read FDirectionUpProperty write SetDirectionUpProperty;
    property DispersitionProperty: TXDispersitionProperty read FDispersitionProperty write SetDispersitionProperty;
    property OffsetProperty: TXOffsetProperty read FOffsetProperty write SetOffsetProperty;
    property AutoChildrenProperty: TXAutoChildrenProperty read FAutoChildrenProperty write SetAutoChildrenProperty;
    property SelectionProperty: TXSelectionProperty read FSelectionProperty write SetSelectionProperty;
    property DecalProperty: TXDecalProperty read FDecalProperty write SetDecalProperty;
    property CmdsProperty: TXCmdsProperty read FCmdsProperty write SetCmdsProperty;
    property Owner: TXProperties read FOwner write SetOwner;
    property StateMachineLibrary: TObject read GetStateMachineLibrary write SetStateMachineLibrary;
  end;

  TXPlayer = class(TObject)
  public
    procedure dep_0078ED30(AObject: TObject);
  end;

  TXAnimationController = class(TObject);   { _Unit353 (type reference) }
  TAffineVector = array[0..2] of Single;

  { XGameObject.TXGameObject (VMT 0x7C31AC, size 0x1B8): fields from the init helper 0x7C34C8 (called by the ctor
    0x7C3458), the release routine 0x7C37B4 and the RTTI managed strings 128/12C/130; names are descriptive
    where the role is not shown by the code; members marked UNRESOLVED are 4-byte slots no code initialises
    or reads (layout only). Methods: only the ones this routine calls are declared (their declaration
    positions do not affect this body: 64-position sweep). }
  TXGameObject = class(TOSWBaseSceneObject)
  private
    FActive: Boolean;                         { A0  := False }
    FLODProxy: TOSWBaseSceneObject;           { A4  child made by AddNewChild (class cell 0x5686E4) }
    FPlayer: TXPlayer;                        { A8 }
    FValueAC, FValueB0, FValueB4: Integer;    { AC, B0, B4  := 0 }
    FVectorB8: TAffineVector;                 { B8  := global 0x8FC308 }
    FValueC4: Integer;                        { C4  := 0 }
    FProperties: TXProperties;                { C8  _Unit333.TXProperties (created by 0x7C7180) }
    FMaterial: TObject;                       { CC  := default object 0x8FA5D8 }
    FSectorHolder: TXSectorHolder;            { D0  := default holder 0x8FA5DC }
    FAnimationController: TXAnimationController; { D4  TXAnimationController.Create }
    FDecal: TObject;                          { D8 }
    FVectorDC: TAffineVector;                 { DC  := global 0x8FC6BC }
    FVectorE8: TAffineVector;                 { E8  set as a whole by 0x7CC340/0x7CC45C }
    FVectorF4: TAffineVector;                 { F4  := global 0x8FC834 }
    FVector100: TAffineVector;                { 100 := FVectorF4 }
    FFlag10C: Boolean;                        { 10C := True }
    FOn110, FOn118, FOn120: TNotifyEvent;     { 110, 118, 120  nil (zeroed as pairs) }
    FString128, FString12C, FString130: string; { 128, 12C, 130 }
    FIndex134, FIndex138, FIndex13C: Integer; { := -1 }
    FValue140: Integer;                       { 140 := 0 }
    FValue144: Integer;                       { 144 read by 0x7D00F0 }
    FOn148: TNotifyEvent;                     { 148 nil }
    FFlag150: Boolean;                        { 150 := False }
    FValue154, FValue158: Integer;            { := 0 }
    FFlag15C: Boolean;                        { 15C := False }
    FIndex160, FIndex164, FIndex168, FIndex16C: Integer; { := -1 }
    FValue170, FValue174: Integer;            { := 0 }
    FValue178: Single;                        { 178 := -1.0 }
    FValue17C: Single;                        { 17C := 0 }
    FValue180, FValue184: Integer;            { := 0 }
    FObject188: TObject;                      { 188 compared/stored by 0x7CEE7C }
    FUnresolved18C: Integer;                  { 18C UNRESOLVED }
    FFlags190: set of 0..7;                   { 190 or-ed by 0x7CA548..0x7CA6D0, 0x7CEE7C }
    FOwned194, FOwned198: TObject;            { 194, 198 destroyed by 0x7C37B4 }
    FReleased: Boolean;                       { 19C := False }
    FValue1A0, FValue1A4: Integer;            { := 0 }
    FFlag1A8: Boolean;                        { 1A8 tested by 0x7C81A4, address taken by 0x7C965C }
    FUnresolved1AC: Integer;                  { 1AC UNRESOLVED }
    FOn1B0: TNotifyEvent;                     { 1B0 nil }
    function dep_007C330C: Boolean;
    function dep_007C3328: Boolean;
    procedure dep_007C39A0;
    procedure dep_007CA310(const AName: string);
    procedure dep_007CE44C(AValue: Boolean);
    procedure dep_007CE4CC(AValue: Boolean);
    procedure dep_007CED58;
    procedure dep_007CEF24(AChild: TC0081EC58);
  public
    procedure sub_007C37B4(ARemoveFromParent: Boolean);
  end;

var
  dep_008FA5D8: TObject;
  dep_008FA5DC: TXSectorHolder;

implementation

procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWBaseSceneObject.SetVisible(aValue: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
function TOSWBaseSceneObject.GetHandle(var rci: TRenderContextInfo): Cardinal; begin Result := 0; end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.Remove(aChild: TOSWBaseSceneObject; keepChildren: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.dep_004C9A0C; begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.StructureChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.TransformationChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
function TOSWBaseSceneObject.RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector;
  intersectNormal: PVector): Boolean; begin Result := False; end;
procedure TXBaseProperty.dep_0083959C; begin end;
procedure TXBaseProperty.dep_008394E8; begin end;
constructor TXBaseProperty.Create(AOwner: TXProperties); begin end;
procedure TXBaseProperty.dep_00839454; begin end;
procedure TXBaseProperty.dep_00839468; begin end;
destructor TXBaseProperty.Destroy; begin end;
procedure TXProperties.SetMainProperty(const Value: TXMainProperty); begin end;
procedure TXProperties.SetDebugProperty(const Value: TXDebugProperty); begin end;
procedure TXProperties.SetDesignProperty(const Value: TXDesignProperty); begin end;
procedure TXProperties.SetStringProperty(const Value: TXStringProperty); begin end;
procedure TXProperties.SetCollisionMaskProperty(const Value: TXCollisionMaskProperty); begin end;
procedure TXProperties.SetCollisionMeshProperty(const Value: TXCollisionMeshProperty); begin end;
procedure TXProperties.SetActorProperty(const Value: TXActorProperty); begin end;
procedure TXProperties.SetMaterialProperty(const Value: TXMaterialProperty); begin end;
procedure TXProperties.SetStateMachineProperty(const Value: TXStateMachineProperty); begin end;
procedure TXProperties.SetMoveProperty(const Value: TXMoveProperty); begin end;
procedure TXProperties.SetRotateProperty(const Value: TXRotateProperty); begin end;
procedure TXProperties.SetSoundProperty(const Value: TXSoundProperty); begin end;
procedure TXProperties.SetPFXProperty(const Value: TXPFXProperty); begin end;
procedure TXProperties.SetFrameAnimationProperty(const Value: TXFrameAnimationProperty); begin end;
procedure TXProperties.SetScaleProperty(const Value: TXScaleProperty); begin end;
procedure TXProperties.SetDirectionUpProperty(const Value: TXDirectionUpProperty); begin end;
procedure TXProperties.SetDispersitionProperty(const Value: TXDispersitionProperty); begin end;
procedure TXProperties.SetOffsetProperty(const Value: TXOffsetProperty); begin end;
procedure TXProperties.SetAutoChildrenProperty(const Value: TXAutoChildrenProperty); begin end;
procedure TXProperties.SetSelectionProperty(const Value: TXSelectionProperty); begin end;
procedure TXProperties.SetDecalProperty(const Value: TXDecalProperty); begin end;
procedure TXProperties.SetCmdsProperty(const Value: TXCmdsProperty); begin end;
procedure TXProperties.SetOwner(const Value: TXProperties); begin end;
function TXProperties.GetStateMachineLibrary: TObject; begin Result := nil; end;
procedure TXProperties.SetStateMachineLibrary(const Value: TObject); begin end;
function TXProperties.ReplaceProperty(AClass: TClass; AOld, ANew: TXBaseProperty): TXBaseProperty; begin Result := nil; end;
function TXProperties.CopyProperty(AClass: TXBasePropertyClass; ASource: TXBaseProperty): TXBaseProperty; begin Result := nil; end;
procedure TXProperties.FreeOwnProperty(AProperty: TXBaseProperty); begin end;
procedure TXProperties.Clear; begin end;
constructor TXProperties.Create(AOwner: TXProperties); begin end;
destructor TXProperties.Destroy; begin end;
procedure TXProperties.AssignOwner(Source: TXProperties); begin end;
procedure TXProperties.Assign(Source: TXProperties); begin end;
procedure TXProperties.dep_0084631C; begin end;
function TXProperties.PropertyEnabled(AProperty: TXBaseProperty): Boolean; begin Result := False; end;
function TXProperties.PropertyInherited(AProperty: TXBaseProperty): Boolean; begin Result := False; end;
procedure TXWorldSector.dep_007D7630(AHolder: TObject); begin end;
procedure TXPlayer.dep_0078ED30(AObject: TObject); begin end;
function TXGameObject.dep_007C330C: Boolean; begin Result := False; end;
function TXGameObject.dep_007C3328: Boolean; begin Result := False; end;
procedure TXGameObject.dep_007C39A0; begin end;
procedure TXGameObject.dep_007CA310(const AName: string); begin end;
procedure TXGameObject.dep_007CE44C(AValue: Boolean); begin end;
procedure TXGameObject.dep_007CE4CC(AValue: Boolean); begin end;
procedure TXGameObject.dep_007CED58; begin end;
procedure TXGameObject.dep_007CEF24(AChild: TC0081EC58); begin end;

procedure TXGameObject.sub_007C37B4(ARemoveFromParent: Boolean);
begin
  if FSectorHolder.FSector <> nil then
    FSectorHolder.FSector.dep_007D7630(FSectorHolder);
  dep_007C39A0;
  if (FProperties <> nil) and dep_007C330C and dep_007C3328
    and (Length(FProperties.StateMachineProperty.FStateName) > 0) then
    dep_007CA310(FProperties.StateMachineProperty.FStateName);
  if FProperties <> nil then
  begin
    dep_007CE44C(False);
    dep_007CE4CC(False);
  end;
  if TagObject is TC0081EC58 then
    dep_007CEF24(TC0081EC58(TagObject));
  if not FActive then
    dep_007CED58;
  if FDecal <> nil then
  begin
    if dep_008FA508.dep_00710220 <> nil then
      dep_008FA508.dep_00710220.dep_0080C7D0(FDecal)
    else
      FDecal.Destroy;
    FDecal := nil;
  end;
  if (FPlayer <> nil) and FActive then
    FPlayer.dep_0078ED30(Self);
  FPlayer := nil;
  if FMaterial <> dep_008FA5D8 then
  begin
    FMaterial.Destroy;
    FMaterial := dep_008FA5D8;
  end;
  if FSectorHolder <> dep_008FA5DC then
  begin
    FSectorHolder.Destroy;
    FSectorHolder := dep_008FA5DC;
  end;
  if FProperties <> nil then
  begin
    FProperties.Destroy;
    FProperties := nil;
  end;
  if FAnimationController <> nil then
  begin
    FAnimationController.Destroy;
    FAnimationController := nil;
  end;
  if FOwned194 <> nil then
  begin
    FOwned194.Destroy;
    FOwned194 := nil;
  end;
  if FOwned198 <> nil then
  begin
    FOwned198.Destroy;
    FOwned198 := nil;
  end;
  FReleased := False;
  if ARemoveFromParent and (FParent <> nil) then
    FParent.Remove(Self, False);
end;

end.

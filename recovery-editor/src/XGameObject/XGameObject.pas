unit XGameObject;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWGeometry, OSWMisc, OSWTexture, OSWGeometryBB, OSWScene, OSWVectorFileObjects, XTypes,
  XAnimation, XCmd, XCollisionMask, XRenderPool, XShaderLOD, XTile, XDecal, XLODActor, XLODProxyActor, XStateMachine,
  XStateMachineLibrary, XProperty, XRace, XSoundLibrary, XTrackPoint;

type
  TXGameObject = class;

  { InstanceSize 440 }
  TXGameObject = class(TOSWBaseSceneObject)
  public
    FActive: Boolean; // +A0
    FActor: TXLODProxyActor; // +A4
    FOwnerPlayer: TObject; // +A8
    FGroup: Pointer; // +AC
    FStateTargetObject: TObject; // +B0
    FField0408: TXGameObject; // +B4
    FStateTargetPosition: TAffineVector; // +B8
    FField0794: Single; // +C4
    FObjectData: TXProperties; // +C8
    FField0495: TObject; // +CC
    FCollisionData: TXCollisionInterface; // +D0
    FAnimationController: TXAnimationController; // +D4
    FDecal: TXDecal; // +D8
    FField0433: TAffineVector; // +DC
    FField0148: TAffineVector; // +E8
    FField0432: TAffineVector; // +F4
    FField0146: TAffineVector; // +100
    FField0226: Boolean; // +10C
    FField0544: TNotifyEvent; // +110
    OnEvent1081: TNotifyEvent; // +118
    OnEvent1082: TNotifyEvent; // +120
    FField0556: string; // +128
    FField0553: string; // +12C
    FField0558: string; // +130
    FField0557: Integer; // +134
    FField0554: Integer; // +138
    FField0559: Integer; // +13C
    FField0801: Single; // +140
    FField0418: Double; // +148
    FPicked: Boolean; // +150
    FField0378: Integer; // +154
    FField0370: Integer; // +158
    FField0379: Boolean; // +15C
    FField0163: Integer; // +160
    FField0164: Integer; // +164
    FField0165: Integer; // +168
    FField0166: Integer; // +16C
    FCollidedTag: Integer; // +170
    FUniqueID: Integer; // +174
    FField0743: Single; // +178
    FField0746: Integer; // +17C
    FField0694: TObject; // +180
    FField0771: TXRenderShaderLODList; // +184
    FField0808: Integer; // +188
    FField0638: Integer; // +18C
    FField0799: Byte; // +190
    DynamicUniforms: TObject; // +194
    FCollisionInertia: TObject; // +198
    FField0169: Boolean; // +19C
    FField0651: TObject; // +1A0
    FField0843: Integer; // +1A4
    FField0741: Boolean; // +1A8
    FField0337: TNotifyEvent; // +1B0
    function GetHierarchicalVisibility: Boolean; override; // @00936B54
    function GetInitialized: Boolean; // @00936B70
    function GetStateMachine: TXStateMachine; // @00936B88
    function GetStateMachineEnabled: Boolean; // @00936BA8
    function GetStateMachineActive: Boolean; // @00936BC4
    procedure SetStateMachineActive(Value: Boolean); // @00936BD4
    function GetStateMachineInterval: Integer; // @00936C20
    procedure SetStateMachineInterval(Value: Integer); // @00936C30
    procedure SetStateMachineDirectInterval(Value: Integer); // @00936C7C
    function GetCurrentStateName: string; // @00936CC8
    constructor Create(AOwner: TComponent); override; // @00936CF4
    destructor Destroy; override; // @00936D34
    procedure Recreate(AOwner: TOSWBaseSceneObject); // @00936D64
    procedure ReDestroy(ARemoveFromParent: Boolean); // @00937050
    procedure DeleteGameObjects; // @0093723C
    procedure Assign(Source: TPersistent); override; // @0093727C
    procedure RenderDeferred(var rci: TRenderContextInfo); override; // @0093765C
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @00937D14
    procedure RequestRenderVisibility(var rci: TRenderContextInfo; var ARenderSelf, ARenderChildren: Boolean); // @00937DBC
    function RequestRenderChild(var rci: TRenderContextInfo): Integer; // @00937E80
    procedure RequestRenderChildren(var rci: TRenderContextInfo); // @00937F54
    procedure DoRenderMatPool(var rci: TRenderContextInfo); // @00938034
    procedure DoRenderMeshPool(var rci: TRenderContextInfo; Distance2: Single); // @00938150
    procedure StateMachineEvaluate; // @00938440
    procedure DirectStateMachineEvaluate; // @00938458
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @00938470
    procedure DoPlayerProgress(const ProgressTime: TProgressTimes); // @00938564
    procedure DoChildProgress(const ProgressTime: TProgressTimes); // @0093864C
    procedure DoFastFrameAnimationProgress(const ProgressTime: TProgressTimes); // @00938734
    procedure DoFastFrmAnimProgressChildren(const ProgressTime: TProgressTimes); // @00938740
    procedure DoFrameAnimationProgress(const AValue: TProgressTimes);
    procedure DoMovementProgress(const ProgressTime: TProgressTimes; AFlag: Boolean); // @00938788
    procedure DoStateMachineProgress(const ProgressTime: TProgressTimes); // @009387EC
    function BarycenterAbsolutePosition: TVector; override; // @00938808
    function AxisAlignedDimensionsUnscaled: TVector; override; // @0093881C
    function AxisAlignedBoundingBox: TAABB; override; // @00938834
    function AxisAlignedBoundingBoxUnscaled: TAABB; override; // @009388B8
    function Blended: Boolean; override; // @0093892C
    function AddNewChild(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; override; // @00938938
    function AddNewChildFirst(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; override; // @00938958
    procedure AddChild(AChild: TOSWBaseSceneObject); override; // @00938978
    procedure Insert(AIndex: Integer; AChild: TOSWBaseSceneObject); override; // @00938A24
    procedure SetLODProxyActor(ALODProxyActor: TXLODProxyActor);
    procedure AddNewGameObject(const AName, ARace: string; A1, A2, A3, A4, A5, A6, A7: TXBaseProperty); // @00938AD4
    function FastAddNewGameObject(const AName, ARace: string): TXGameObject; // @00938B80
    procedure SetActorProperty(AActorProperty: TXActorProperty); // @00938C04
    procedure SetMaterialProperty(AMaterialProperty: TXMaterialProperty); // @00938CE0
    procedure SetScaleProperty(AScaleProperty: TXScaleProperty); // @00938E30
    procedure SetDirectionUpProperty(ADirectionUpProperty: TXDirectionUpProperty); // @00938EDC
    procedure SetDispersitionProperty(ADispersitionProperty: TXDispersitionProperty); // @00939060
    procedure SetAutoChildrenProperty(AAutoChildrenProperty: TXAutoChildrenProperty); // @009391F4
    procedure SetDecalProperty(ADecalProperty: TXDecalProperty); // @00939504
    procedure SetCollisionMaskProperty(ACollisionMaskProperty: TXCollisionMaskProperty); // @0093960C
    procedure SetMoveProperty(AMoveProperty: TXMoveProperty); // @009396E0
    procedure SetRotateProperty(ARotateProperty: TXRotateProperty); // @00939764
    procedure SetSoundProperty(ASoundProperty: TXSoundProperty); // @009397F0
    procedure SetPFXProperty(APFXProperty: TXPFXProperty); // @00939884
    procedure SetFrameAnimationProperty(AFrameAnimationProperty: TXFrameAnimationProperty); // @00939C04
    procedure SetSelectionProperty(ASelectionProperty: TXSelectionProperty); // @00939C8C
    procedure SetCollisionMeshProperty(ACollisionMeshProperty: TXCollisionMeshProperty); // @00939D00
    procedure SetProperty(ABaseProperty: TXBaseProperty); // @00939E40
    procedure SetRunProperties(AProperties: TXProperties; const APosition: TAffineVector; A1, A2, A3, A4, A5, A6, A7: TXBaseProperty); // @0093A6C4
    procedure SetProperties(AProperties: TXProperties); // @0093AA0C
    procedure SetDirectProperties(AProperties: TXProperties); // @0093AA1C
    procedure SetPlayer(APlayer: TObject); // @0093AB9C
    function GetGroupName: string; // @0093AC44
    procedure SetCollisionInterface(ACollisionInterface: TXCollisionInterface);
    function GetPositionOnWorld: TPoint;
    function VectorToWorldPoint(const V: TAffineVector): TPoint;
    function GetCmds: TXCmds; // @0093AC6C
    function GetRace: TXRace; // @0093AC98
    procedure SetTrackPoint(ATrackPoint: TXTrackPoint);
    function GetActorName: string; // @0093ACF4
    procedure SetActorName(const AName: string); // @0093AD0C
    function GetActorIndex: Integer; // @0093AD38
    procedure SetActorIndex(Index: Integer); // @0093AD48
    function GetLibActorName: string; // @0093AD64
    procedure SetLibActorName(const AName: string); // @0093AD84
    procedure SetLibActorIndex(Index: Integer); // @0093AE64
    function GetLODActor: TXLODActor; // @0093AF44
    procedure SetLODActor(AActor: TXLODActor); // @0093AF54
    function GetLODIndex: Integer;
    procedure SetLODIndex(Value: Integer); // @0093AF78
    function GetStartFrame: Integer; // @0093AF88
    procedure SetStartFrame(Value: Integer); // @0093AF98
    function GetEndFrame: Integer; // @0093AFA8
    procedure SetEndFrame(Value: Integer); // @0093AFB8
    function GetCurrentFrame: Integer; // @0093AFC8
    procedure SetCurrentFrame(Value: Integer); // @0093AFD8
    function GetCurrentFrameBlend: Integer; // @0093AFE8
    procedure SetCurrentFrameBlend(Value: Integer); // @0093AFF8
    function GetCurrentFrameDelta: Single;
    procedure SetCurrentFrameDelta(Value: Single); // @0093B008
    function GetAnimationMode: TActorAnimationMode; // @0093B020
    procedure SetAnimationMode(Value: TActorAnimationMode); // @0093B030
    function GetFrameCount: Integer;
    function GetFrameAnimationName: string; // @0093B134
    procedure SetFrameAnimationName(const AName: string); // @0093B14C
    function GetFrameAnimationIndex: Integer; // @0093B33C
    procedure SetFrameAnimationIndex(Index: Integer; AForce: Boolean); // @0093B34C
    function GetMaterialName: string; // @0093B540
    procedure SetMaterialName(const AName: string); // @0093B558
    function GetMaterialIndex: Integer; // @0093B570
    procedure SetMaterialIndex(Value: Integer); // @0093B580
    procedure SetMaterialVariationIndex(Value: Integer);
    procedure DoMaterialChanged; // @0093B6AC
    function GetOnMaterialChanged: TNotifyEvent;
    procedure SetOnMaterialChanged(Value: TNotifyEvent);
    function GetCustomName: string; // @0093B6FC
    procedure SetCustomName(const Value: string); // @0093B738
    function GetBaseName: string; // @0093B76C
    procedure SetBaseName(const Value: string);
    function GetRaceName: string; // @0093B7A8
    procedure SetRaceName(const Value: string);
    procedure SetPlayerName(const AName: string); // @0093B7E4
    function GetPlayerName: string; // @0093B80C
    function GetPriority: Integer;
    procedure SetPriority(Value: Integer); // @0093B834
    function GetPlayableObject: Boolean; // @0093B860
    procedure SetPlayableObject(Value: Boolean); // @0093B88C
    procedure PositionChanged; // @0093B8F0
    procedure CoordinateChanged(Sender: TOSWCoordinates); override; // @0093B99C
    procedure TransformationChanged; override; // @0093B9E4
    procedure SwitchToFrameAnimation(const AName: string; ARandom, ABlend: Boolean); overload; // @0093BA00
    procedure SwitchToFrameAnimation(Index: Integer; ARandom, ABlend: Boolean); overload; // @0093BA44
    procedure SetCurrentFramePosition(Value: Single); // @0093BA8C
    procedure ResetFrameAnimationBlend; // @0093BB24
    procedure SaveToBinFile(const S: string);
    procedure LoadFromBinFile(const S: string);
    function LoadFromBinStream(Stream: TStream): Boolean; // @0093BB58
    procedure SaveToBinStream(Stream: TStream); // @0093D010
    procedure TagStatesChangedExecuteState; // @0093DC8C
    procedure SwitchToState(const AState: string); // @0093DCB0
    procedure ExecuteState(const AState: string); // @0093DCC4
    procedure DirectExecuteState(const AState: string); // @0093DD14
    procedure DirectExecuteStateByIndex(Index: Integer); // @0093DD28
    procedure DelayExecuteStateByIndex(Index: Integer; Delay: Single); // @0093DD3C
    procedure DelayExecuteState(const AState: string; Delay: Single); // @0093DDCC
    procedure CancelDelayExecuteState; // @0093DE74
    procedure SwitchToStateByIndex(Index: Integer); // @0093DE98
    procedure ExecuteStateByIndex(Index: Integer); // @0093DEAC
    procedure SetStateTargetObject(Value: TObject); // @0093DEFC
    procedure SetStateTargetPosition(const Value: TAffineVector); // @0093DF28
    procedure SetStateTargetPositionxz(Value, Value2: Single); // @0093DF74
    procedure SetStateTargetAngleDir(Value: Single); // @0093DFC4
    function GetStateTargetAngle: Single; // @0093DFFC
    procedure SetStateTargetAngle(Value: Single); // @0093E020
    function GetStateTargetAnglelb: Byte; // @0093E078
    procedure SetStateTargetAnglelb(Value: Byte); // @0093E084
    procedure DoCollisionInterfaceFailed(Sender: TObject); // @0093E0D4
    procedure SetAutoRaycast(Value: Boolean); // @0093E0D8
    function GetAutoRaycast: Boolean; // @0093E1D8
    function GetRaycastOffsety: Single; // @0093E1F8
    function GetAutoPlateauTerrain: Boolean; // @0093E224
    function GetAutoPlateauTerrainRadius: Single; // @0093E260
    procedure DoSeasonChanged; // @0093E28C
    procedure DoPlateauTerrain(ANotify: Boolean); // @0093E434
    function DoBlockingVolumeTest(V, V2: TVector; var O1, O2: TVector): Boolean; // @0093EB48
    procedure DoRaycastIntersect(var Value: Single); // @0093F12C
    procedure DoRaycast(ANotify: Boolean); // @0093F41C
    procedure DoCollisionInterfaceChanged; // @0093F6F0
    procedure SetAnimationController(AAnimationController: TXAnimationController);
    procedure SetAnimationCyclesList(AAnimationCyclesList: TXAnimationCyclesList);
    function GetAnimationCyclesList: TXAnimationCyclesList;
    function GetRandomOffsetFrameAnimationCycles: Integer; // @0093F810
    function GetRandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation; // @0093F83C
    procedure DoRandomOffsetFrameAnimation(Value: Single); // @0093F868
    procedure DoSyncAnimation; // @0093F998
    procedure SetVirtualDirection(const Value: TAffineVector); // @0093FAEC
    function GetVirtualDirectionFromGroup: TAffineVector; // @0093FB10
    function GetVirtualDirectionFromTrackPoint: TAffineVector; // @0093FB6C
    function GetVirtualUpTransformed: TAffineVector; // @0093FCF4
    function GetVirtualDirectionTransformed: TAffineVector; // @0093FE10
    function GetVirtualAbsDirectionTransformed: TAffineVector; // @0093FF2C
    function GetRelativePosition(AObject: TXGameObject): TXRelativePosition; // @0093FFEC
    function GetRelativeAngle(AObject: TXGameObject): Single; // @0094006C
    function GetRelativeQuarter(AObject: TXGameObject): TXRelativeQuarter; // @009400C8
    function GetRelativeQuarterEXT(AObject: TXGameObject; Fov: Single): TXRelativeQuarter; overload; // @009401BC
    function GetRelativeQuarterEXT(Value, Value2, Value3, Fov: Single): TXRelativeQuarter; overload; // @009402DC
    procedure VirtualMove(Distance: Single); // @00940400
    procedure VirtualTurn(Value: Single); // @00940428
    procedure MoveObjectAroundPosition(const Pivot: TVector; Vertical, Horizontal: Single); // @00940438
    function CountChildGameObject: Integer; // @009405CC
    function FindChildGameObject(ARace, ABase: string; ARecursive: Boolean): TXGameObject; overload; // @009405DC
    function FindChildGameObject(AName: string; ARecursive: Boolean): TXGameObject; overload; // @009406EC
    function GetChildGameObject(Index: Integer): TXGameObject; // @009407B4
    function GetSoundLibrary: TXSoundLibrary; // @009407DC
    procedure FrameChanged(Sender: TObject); // @00940824
    procedure EndFrameReached(Sender: TObject); // @00940888
    procedure StartFrameReached(Sender: TObject); // @009408EC
    function GetLibMaterial: TOSWLibMaterial; // @00940950
    function GetRaycastIntersectEnabled: Boolean; // @009409AC
    function GetbvRaycastIntersectEnabled: Boolean; // @009409E0
    function GetRaycastUsingTLF: Boolean; // @00940A14
    function GetRaycastNotifyState: string; // @00940A48
    function GetbvTestEnabled: Boolean; // @00940A84
    function GetbvTestShpereRadius: Single; // @00940AB8
    procedure SetbvTestEnabled(Value: Boolean); // @00940AF4
    procedure SetbvTestShpereRadius(Value: Single); // @00940B24
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; override; // @00940B58
    function OctreeRayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; // @00940B94
    function OctreeRayCastIntersectChildren(const RayStart, RayVector: TVector; var IntersectPoint, IntersectNormal: TVector): Boolean; // @00940BB0
    function OctreeSphereSweepIntersect(const AValue, AValue2: TVector; AValue3: Single; var AValue4, AValue5, AValue6: TVector): Boolean; // @0094109C
    function GetCollisionRadius: Single; // @00941480
    procedure SetCollisionRadius(Value: Single); // @009414AC
    procedure DoCollidedMesh(Sender, AObject: TOSWBaseSceneObject); // @009414E0
    procedure DoUncollidedMesh(Sender, AObject: TOSWBaseSceneObject); // @00941920
    function CountCollidedObjects: Integer; // @00941D74
    function GetCollidedObject(Index: Integer): TOSWBaseSceneObject; // @00941D80
    function GetCollidedStateIndex: Integer; // @00941DB0
    function GetCollidedStateName: string; // @00941DE4
    procedure SetCollidedStateName(const Value: string); // @00941E00
    function GetUncollidedStateIndex: Integer; // @00941E30
    function GetUncollidedStateName: string; // @00941E64
    procedure SetUncollidedStateName(const Value: string); // @00941E80
    function GetCollisionExecAsFunc: Boolean; // @00941EB0
    procedure SetCollisionExecAsFunc(Value: Boolean); // @00941EC0
    function GetEnemyInCollisionList: Boolean; // @00941ED0
    function GetDepthUnderWater: Single; // @00941F20
    function GetPositionInWater: Boolean; // @00941FC0
    function GetTileBlock: TXTileBlock; // @00942058
    function GetCollidesFrontFriendCounter: Integer; // @00942080
    function GetCollidesSTOCounter: Integer; // @009420F8
    function GetAbsoluteBoundingSphereRadius: Single;
    function IsImpPoolRequested: Boolean; // @00942144
    function IsMeshPoolRequested: Boolean; // @00942160
    function IsrsLODPoolRequested: Boolean; // @00942184
    procedure PrepareDynamicUniforms; // @009421A8
    procedure PrepareChildrenDynamicUniforms; // @00942240
    procedure ApplyDynamicUniforms(const AValue: TRenderContextInfo);
    function RequestImpPool: TXRenderPoolItem; // @009422C0
    procedure UnRequestImpPool; // @00942340
    function RequestMeshPool: TXRenderPoolItem; // @00942374
    procedure UnRequestMeshPool; // @009424F4
    function RequestrsLODPool: TXRenderShaderLODList; // @00942514
    procedure UnRequestrsLODPool; // @009426C8
    procedure RequestPools; // @009426E8
    procedure UnRequestPools; // @0094270C
    procedure RequestPoolsChildren; // @00942730
    procedure UnRequestPoolsChildren; // @00942768
    procedure RequestPoolsChildrenByLODActor(AActor: TXLODActor); // @009427A0
    procedure UnRequestPoolsChildrenByLODActor(AActor: TXLODActor); // @009427E8
    procedure SetTagStates(Value: Integer); // @00942830
    function ToString: string; override; // @0094285C
    procedure OnDestroySpaceChild(Sender: TObject); // @009428D8
    procedure DoRaycastNormalize(Index: Integer; Value: Boolean); // @00942934
    procedure RaycastNormalizeFrameChanged(AObject: TObject); // @00942E90
    procedure RaycastUsingTLFFrameChanged(Sender: TObject); // @00942EA8
    procedure TLFToMatrix; // @00942F3C
    procedure TLFAnimationStop; // @009431BC
    procedure AssignTrackPointFromParent; // @00943250
    procedure DoDirectToCenter; // @009432C8
    procedure SetCollisionInertiaEnabled(Value: Boolean); // @009433D8
    procedure OnLODActorChanged(Sender: TObject; OldMaster: TXLODActor); // @00943450
    function CalcPath(const First, Last: TAffineVector; AClear: Boolean; Current, Skip, MaxDepth: Integer): Integer; // @009434B0
    function DirectCalcPath(const V, V2: TAffineVector; Value: Boolean; Index, Index2: Integer): Integer;
    function GetRootParent: TXGameObject; // @009436BC
    procedure SetPositionIgnorebv(const Value: TAffineVector); // @009436D0
    function IsIdentityChildrenMatrix: Boolean; // @00943700
    function TryRootUseNoChildrenRecTransformation: Boolean; // @00943754
    procedure UseNoChildrenRecTransformation;
    procedure SetupIdentityRecTransformation(var ACount: Integer); // @00943794
    function GetOrCreateTrackPoint: TXTrackPoint; // @00943828
    function GetCollisionPriority: Integer; // @00943858
    procedure SetCollisionPriority(Value: Integer); // @00943870
    procedure MoveToParent(AParent: TXGameObject); // @00943884
    function GetTransformationFrameMatrix(var AValue: TMatrix): Boolean; // @00943AA4
    function GetTransformedFrameMatrix: TMatrix;
    function GetAbsoluteTransformedFrameMatrix: TMatrix; // @00943BC4
    function GetStateMachineLibrary: TXStateMachineLibrary; // @00943C34
    function GetCollidedExecrQFR: TXCollidedExecRQ; // @00943C4C
    procedure SetCollidedExecrQFR(Value: TXCollidedExecRQ); // @00943C5C
    function GetCollidedExecRqfovfr: Single; // @00943C6C
    procedure SetCollidedExecRqfovfr(A0: Single); // @00943C84
    function GetCollidedExecmmNonefr: Boolean; // @00943CA0
    procedure SetCollidedExecmmNonefr(Value: Boolean); // @00943CB0
    function GetCollidedExecrqen: TXCollidedExecRQ; // @00943CC0
    procedure SetCollidedExecrqen(Value: TXCollidedExecRQ); // @00943CD0
    function GetCollidedExecRqfoven: Single; // @00943CE0
    procedure SetCollidedExecRqfoven(A0: Single); // @00943CF8
    function GetCollidedExecmmNoneen: Boolean; // @00943D14
    procedure SetCollidedExecmmNoneen(Value: Boolean); // @00943D24
    function GetCollidedExecrqnl: TXCollidedExecRQ; // @00943D34
    procedure SetCollidedExecrqnl(Value: TXCollidedExecRQ); // @00943D44
    function GetCollidedExecRqfovnl: Single; // @00943D54
    procedure SetCollidedExecRqfovnl(A0: Single); // @00943D6C
    function GetCollidedExecmmNonenl: Boolean; // @00943D88
    procedure SetCollidedExecmmNonenl(Value: Boolean); // @00943D98
    function GetUncollidedExecrQFR: TXCollidedExecRQ; // @00943DA8
    procedure SetUncollidedExecrQFR(Value: TXCollidedExecRQ); // @00943DB8
    function GetUncollidedExecRqfovfr: Single; // @00943DC8
    procedure SetUncollidedExecRqfovfr(A0: Single); // @00943DE0
    function GetUncollidedExecmmNonefr: Boolean; // @00943DFC
    procedure SetUncollidedExecmmNonefr(Value: Boolean); // @00943E0C
    function GetUncollidedExecrqTestAllFrontfr: Boolean; // @00943E1C
    procedure SetUncollidedExecrqTestAllFrontfr(Value: Boolean); // @00943E2C
    function GetUncollidedExecrqen: TXCollidedExecRQ; // @00943E3C
    procedure SetUncollidedExecrqen(Value: TXCollidedExecRQ); // @00943E4C
    function GetUncollidedExecRqfoven: Single; // @00943E5C
    procedure SetUncollidedExecRqfoven(A0: Single); // @00943E74
    function GetUncollidedExecmmNoneen: Boolean; // @00943E90
    procedure SetUncollidedExecmmNoneen(Value: Boolean); // @00943EA0
    function GetUncollidedExecrqnl: TXCollidedExecRQ; // @00943EB0
    procedure SetUncollidedExecrqnl(Value: TXCollidedExecRQ); // @00943EC0
    function GetUncollidedExecRqfovnl: Single; // @00943ED0
    procedure SetUncollidedExecRqfovnl(A0: Single); // @00943EE8
    function GetUncollidedExecmmNonenl: Boolean; // @00943F04
    procedure SetUncollidedExecmmNonenl(Value: Boolean); // @00943F14
    procedure SetOnStateFrameChanged(const Value: string); // @00943F24
    procedure SetOnStateEndFrameReached(const Value: string); // @00943F58
    procedure SetOnStateStartFrameReached(const Value: string); // @00943F8C
    property Initialized: Boolean read GetInitialized; // ?
    property StateMachine: TXStateMachine read GetStateMachine; // ?
    property StateMachineEnabled: Boolean read GetStateMachineEnabled; // ?
    property StateMachineActive: Boolean read GetStateMachineActive write SetStateMachineActive;
    property StateMachineInterval: Integer read GetStateMachineInterval write SetStateMachineInterval;
    property CurrentStateName: string read GetCurrentStateName; // ?
    property GroupName: string read GetGroupName; // ?
    property Cmds: TXCmds read GetCmds; // ?
    property Race: TXRace read GetRace; // ?
    property ActorName: string read GetActorName write SetActorName;
    property ActorIndex: Integer read GetActorIndex write SetActorIndex;
    property LibActorName: string read GetLibActorName write SetLibActorName;
    property LODActor: TXLODActor read GetLODActor write SetLODActor;
    property StartFrame: Integer read GetStartFrame write SetStartFrame;
    property EndFrame: Integer read GetEndFrame write SetEndFrame;
    property CurrentFrame: Integer read GetCurrentFrame write SetCurrentFrame;
    property CurrentFrameBlend: Integer read GetCurrentFrameBlend write SetCurrentFrameBlend;
    property AnimationMode: TActorAnimationMode read GetAnimationMode write SetAnimationMode;
    property FrameAnimationName: string read GetFrameAnimationName write SetFrameAnimationName;
    property FrameAnimationIndex: Integer read GetFrameAnimationIndex; // ?
    property MaterialName: string read GetMaterialName write SetMaterialName;
    property MaterialIndex: Integer read GetMaterialIndex write SetMaterialIndex;
    property CustomName: string read GetCustomName write SetCustomName;
    property BaseName: string read GetBaseName; // ?
    property RaceName: string read GetRaceName; // ?
    property PlayerName: string read GetPlayerName write SetPlayerName;
    property PlayableObject: Boolean read GetPlayableObject write SetPlayableObject;
    property StateTargetAngle: Single read GetStateTargetAngle write SetStateTargetAngle;
    property StateTargetAnglelb: Byte read GetStateTargetAnglelb write SetStateTargetAnglelb;
    property AutoRaycast: Boolean read GetAutoRaycast write SetAutoRaycast;
    property RaycastOffsety: Single read GetRaycastOffsety; // ?
    property AutoPlateauTerrain: Boolean read GetAutoPlateauTerrain; // ?
    property AutoPlateauTerrainRadius: Single read GetAutoPlateauTerrainRadius; // ?
    property RandomOffsetFrameAnimationCycles: Integer read GetRandomOffsetFrameAnimationCycles; // ?
    property RandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation read GetRandomOffsetFrameAnimation; // ?
    property VirtualDirectionFromGroup: TAffineVector read GetVirtualDirectionFromGroup; // ?
    property VirtualDirectionFromTrackPoint: TAffineVector read GetVirtualDirectionFromTrackPoint; // ?
    property VirtualUpTransformed: TAffineVector read GetVirtualUpTransformed; // ?
    property VirtualDirectionTransformed: TAffineVector read GetVirtualDirectionTransformed; // ?
    property VirtualAbsDirectionTransformed: TAffineVector read GetVirtualAbsDirectionTransformed; // ?
    property RelativePosition[AObject: TXGameObject]: TXRelativePosition read GetRelativePosition; // ?
    property RelativeAngle[AObject: TXGameObject]: Single read GetRelativeAngle; // ?
    property RelativeQuarter[AObject: TXGameObject]: TXRelativeQuarter read GetRelativeQuarter; // ?
    property ChildGameObject[Index: Integer]: TXGameObject read GetChildGameObject; // ?
    property SoundLibrary: TXSoundLibrary read GetSoundLibrary; // ?
    property LibMaterial: TOSWLibMaterial read GetLibMaterial; // ?
    property RaycastIntersectEnabled: Boolean read GetRaycastIntersectEnabled; // ?
    property bvRaycastIntersectEnabled: Boolean read GetbvRaycastIntersectEnabled; // ?
    property RaycastUsingTLF: Boolean read GetRaycastUsingTLF; // ?
    property RaycastNotifyState: string read GetRaycastNotifyState; // ?
    property bvTestEnabled: Boolean read GetbvTestEnabled write SetbvTestEnabled;
    property bvTestShpereRadius: Single read GetbvTestShpereRadius write SetbvTestShpereRadius;
    property CollisionRadius: Single read GetCollisionRadius write SetCollisionRadius;
    property CollidedObject[Index: Integer]: TOSWBaseSceneObject read GetCollidedObject; // ?
    property CollidedStateIndex: Integer read GetCollidedStateIndex; // ?
    property CollidedStateName: string read GetCollidedStateName write SetCollidedStateName;
    property UncollidedStateIndex: Integer read GetUncollidedStateIndex; // ?
    property UncollidedStateName: string read GetUncollidedStateName write SetUncollidedStateName;
    property CollisionExecAsFunc: Boolean read GetCollisionExecAsFunc write SetCollisionExecAsFunc;
    property EnemyInCollisionList: Boolean read GetEnemyInCollisionList; // ?
    property DepthUnderWater: Single read GetDepthUnderWater; // ?
    property PositionInWater: Boolean read GetPositionInWater; // ?
    property TileBlock: TXTileBlock read GetTileBlock; // ?
    property CollidesFrontFriendCounter: Integer read GetCollidesFrontFriendCounter; // ?
    property CollidesSTOCounter: Integer read GetCollidesSTOCounter; // ?
    property RootParent: TXGameObject read GetRootParent; // ?
    property OrCreateTrackPoint: TXTrackPoint read GetOrCreateTrackPoint; // ?
    property CollisionPriority: Integer read GetCollisionPriority write SetCollisionPriority;
    property AbsoluteTransformedFrameMatrix: TMatrix read GetAbsoluteTransformedFrameMatrix; // ?
    property StateMachineLibrary: TXStateMachineLibrary read GetStateMachineLibrary; // ?
    property CollidedExecrQFR: TXCollidedExecRQ read GetCollidedExecrQFR write SetCollidedExecrQFR;
    property CollidedExecRqfovfr: Single read GetCollidedExecRqfovfr write SetCollidedExecRqfovfr;
    property CollidedExecmmNonefr: Boolean read GetCollidedExecmmNonefr write SetCollidedExecmmNonefr;
    property CollidedExecrqen: TXCollidedExecRQ read GetCollidedExecrqen write SetCollidedExecrqen;
    property CollidedExecRqfoven: Single read GetCollidedExecRqfoven write SetCollidedExecRqfoven;
    property CollidedExecmmNoneen: Boolean read GetCollidedExecmmNoneen write SetCollidedExecmmNoneen;
    property CollidedExecrqnl: TXCollidedExecRQ read GetCollidedExecrqnl write SetCollidedExecrqnl;
    property CollidedExecRqfovnl: Single read GetCollidedExecRqfovnl write SetCollidedExecRqfovnl;
    property CollidedExecmmNonenl: Boolean read GetCollidedExecmmNonenl write SetCollidedExecmmNonenl;
    property UncollidedExecrQFR: TXCollidedExecRQ read GetUncollidedExecrQFR write SetUncollidedExecrQFR;
    property UncollidedExecRqfovfr: Single read GetUncollidedExecRqfovfr write SetUncollidedExecRqfovfr;
    property UncollidedExecmmNonefr: Boolean read GetUncollidedExecmmNonefr write SetUncollidedExecmmNonefr;
    property UncollidedExecrqTestAllFrontfr: Boolean read GetUncollidedExecrqTestAllFrontfr write SetUncollidedExecrqTestAllFrontfr;
    property UncollidedExecrqen: TXCollidedExecRQ read GetUncollidedExecrqen write SetUncollidedExecrqen;
    property UncollidedExecRqfoven: Single read GetUncollidedExecRqfoven write SetUncollidedExecRqfoven;
    property UncollidedExecmmNoneen: Boolean read GetUncollidedExecmmNoneen write SetUncollidedExecmmNoneen;
    property UncollidedExecrqnl: TXCollidedExecRQ read GetUncollidedExecrqnl write SetUncollidedExecrqnl;
    property UncollidedExecRqfovnl: Single read GetUncollidedExecRqfovnl write SetUncollidedExecRqfovnl;
    property UncollidedExecmmNonenl: Boolean read GetUncollidedExecmmNonenl write SetUncollidedExecmmNonenl;
    property Active: Boolean read FActive write FActive;
    property Actor: TXLODProxyActor read FActor write FActor;
    property AnimationController: TXAnimationController read FAnimationController write FAnimationController;
    property CollidedTag: Integer read FCollidedTag write FCollidedTag;
    property CollisionData: TXCollisionInterface read FCollisionData write FCollisionData;
    property CollisionInertia: TObject read FCollisionInertia write FCollisionInertia;
    property Decal: TXDecal read FDecal write FDecal;
    property DynamicUniformsValue: TObject read DynamicUniforms write DynamicUniforms;
    property Field0169: Boolean read FField0169 write FField0169;
    property Field0379: Boolean read FField0379 write FField0379;
    property Field0408: TXGameObject read FField0408 write FField0408;
    property Field0418: Double read FField0418 write FField0418;
    property Field0433: TAffineVector read FField0433 write FField0433;
    property Field0495: TObject read FField0495 write FField0495;
    property Field0553: string read FField0553 write FField0553;
    property Field0556: string read FField0556 write FField0556;
    property Field0558: string read FField0558 write FField0558;
    property Field0638: Integer read FField0638 write FField0638;
    property Field0743: Single read FField0743 write FField0743;
    property Field0746: Integer read FField0746 write FField0746;
    property Field0799: Byte read FField0799 write FField0799;
    property Field0808: Integer read FField0808 write FField0808;
    property Field0843: Integer read FField0843 write FField0843;
    property Group: Pointer read FGroup write FGroup;
    property ObjectData: TXProperties read FObjectData write FObjectData;
    property OwnerPlayer: TObject read FOwnerPlayer write FOwnerPlayer;
    property Picked: Boolean read FPicked write FPicked;
    property StateTargetObject: TObject read FStateTargetObject write SetStateTargetObject;
    property StateTargetPosition: TAffineVector read FStateTargetPosition write SetStateTargetPosition;
    property TrackPoint: TObject read FField0495 write FField0495;
    property UniqueID: Integer read FUniqueID write FUniqueID;
    property StateMachineDirectInterval: Integer write SetStateMachineDirectInterval; // ?
    property ActorProperty: TXActorProperty write SetActorProperty; // ?
    property MaterialProperty: TXMaterialProperty write SetMaterialProperty; // ?
    property ScaleProperty: TXScaleProperty write SetScaleProperty; // ?
    property DirectionUpProperty: TXDirectionUpProperty write SetDirectionUpProperty; // ?
    property DispersitionProperty: TXDispersitionProperty write SetDispersitionProperty; // ?
    property AutoChildrenProperty: TXAutoChildrenProperty write SetAutoChildrenProperty; // ?
    property DecalProperty: TXDecalProperty write SetDecalProperty; // ?
    property CollisionMaskProperty: TXCollisionMaskProperty write SetCollisionMaskProperty; // ?
    property MoveProperty: TXMoveProperty write SetMoveProperty; // ?
    property RotateProperty: TXRotateProperty write SetRotateProperty; // ?
    property SoundProperty: TXSoundProperty write SetSoundProperty; // ?
    property PFXProperty: TXPFXProperty write SetPFXProperty; // ?
    property FrameAnimationProperty: TXFrameAnimationProperty write SetFrameAnimationProperty; // ?
    property SelectionProperty: TXSelectionProperty write SetSelectionProperty; // ?
    property CollisionMeshProperty: TXCollisionMeshProperty write SetCollisionMeshProperty; // ?
    property Properties: TXProperties write SetProperties; // ?
    property DirectProperties: TXProperties write SetDirectProperties; // ?
    property Player: TObject read FOwnerPlayer write SetPlayer; // ?
    property LibActorIndex: Integer write SetLibActorIndex; // ?
    property LODIndex: Integer write SetLODIndex; // ?
    property CurrentFrameDelta: Single write SetCurrentFrameDelta; // ?
    property MaterialVariationIndex: Integer write SetMaterialVariationIndex; // ?
    property Priority: Integer write SetPriority; // ?
    property CurrentFramePosition: Single write SetCurrentFramePosition; // ?
    property StateTargetAngleDir: Single read FField0794 write SetStateTargetAngleDir; // ?
    property VirtualDirection: TAffineVector write SetVirtualDirection; // ?
    property TagStates: Integer read FField0808 write SetTagStates; // ?
    property CollisionInertiaEnabled: Boolean write SetCollisionInertiaEnabled; // ?
    property PositionIgnorebv: TAffineVector write SetPositionIgnorebv; // ?
    property OnStateFrameChanged: string read FField0556 write SetOnStateFrameChanged; // ?
    property OnStateEndFrameReached: string read FField0553 write SetOnStateEndFrameReached; // ?
    property OnStateStartFrameReached: string read FField0558 write SetOnStateStartFrameReached; // ?
  end;


implementation

uses
  XMap, XProject, XSeason, XSeasonType;

function TXGameObject.GetHierarchicalVisibility: Boolean; {@00936B54}
begin
end;

function TXGameObject.GetInitialized: Boolean; {@00936B70}
begin
end;

function TXGameObject.GetStateMachine: TXStateMachine; {@00936B88}
begin
end;

function TXGameObject.GetStateMachineEnabled: Boolean; {@00936BA8}
begin
end;

function TXGameObject.GetStateMachineActive: Boolean; {@00936BC4}
begin
end;

procedure TXGameObject.SetStateMachineActive(Value: Boolean); {@00936BD4}
begin
end;

function TXGameObject.GetStateMachineInterval: Integer; {@00936C20}
begin
end;

procedure TXGameObject.SetStateMachineInterval(Value: Integer); {@00936C30}
begin
end;

procedure TXGameObject.SetStateMachineDirectInterval(Value: Integer); {@00936C7C}
begin
end;

function TXGameObject.GetCurrentStateName: string; {@00936CC8}
begin
end;

constructor TXGameObject.Create(AOwner: TComponent); {@00936CF4}
begin
end;

destructor TXGameObject.Destroy; {@00936D34}
begin
end;

procedure TXGameObject.Recreate(AOwner: TOSWBaseSceneObject); {@00936D64}
begin
end;

procedure TXGameObject.ReDestroy(ARemoveFromParent: Boolean); {@00937050}
begin
end;

procedure TXGameObject.DeleteGameObjects; {@0093723C}
begin
end;

procedure TXGameObject.Assign(Source: TPersistent); {@0093727C}
begin
end;

procedure TXGameObject.RenderDeferred(var rci: TRenderContextInfo); {@0093765C}
begin
end;

procedure TXGameObject.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@00937D14}
begin
end;

procedure TXGameObject.RequestRenderVisibility(var rci: TRenderContextInfo; var ARenderSelf, ARenderChildren: Boolean); {@00937DBC}
begin
end;

function TXGameObject.RequestRenderChild(var rci: TRenderContextInfo): Integer; {@00937E80}
begin
end;

procedure TXGameObject.RequestRenderChildren(var rci: TRenderContextInfo); {@00937F54}
begin
end;

procedure TXGameObject.DoRenderMatPool(var rci: TRenderContextInfo); {@00938034}
begin
end;

procedure TXGameObject.DoRenderMeshPool(var rci: TRenderContextInfo; Distance2: Single); {@00938150}
begin
end;

procedure TXGameObject.StateMachineEvaluate; {@00938440}
begin
end;

procedure TXGameObject.DirectStateMachineEvaluate; {@00938458}
begin
end;

procedure TXGameObject.DoProgress(const ProgressTime: TProgressTimes); {@00938470}
begin
end;

procedure TXGameObject.DoPlayerProgress(const ProgressTime: TProgressTimes); {@00938564}
begin
end;

procedure TXGameObject.DoChildProgress(const ProgressTime: TProgressTimes); {@0093864C}
begin
end;

procedure TXGameObject.DoFastFrameAnimationProgress(const ProgressTime: TProgressTimes); {@00938734}
begin
end;

procedure TXGameObject.DoFastFrmAnimProgressChildren(const ProgressTime: TProgressTimes); {@00938740}
begin
end;

procedure TXGameObject.DoFrameAnimationProgress(const AValue: TProgressTimes);
begin
end;

procedure TXGameObject.DoMovementProgress(const ProgressTime: TProgressTimes; AFlag: Boolean); {@00938788}
begin
end;

procedure TXGameObject.DoStateMachineProgress(const ProgressTime: TProgressTimes); {@009387EC}
begin
end;

function TXGameObject.BarycenterAbsolutePosition: TVector; {@00938808}
begin
end;

function TXGameObject.AxisAlignedDimensionsUnscaled: TVector; {@0093881C}
begin
end;

function TXGameObject.AxisAlignedBoundingBox: TAABB; {@00938834}
begin
end;

function TXGameObject.AxisAlignedBoundingBoxUnscaled: TAABB; {@009388B8}
begin
end;

function TXGameObject.Blended: Boolean; {@0093892C}
begin
end;

function TXGameObject.AddNewChild(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; {@00938938}
begin
end;

function TXGameObject.AddNewChildFirst(AChild: TOSWSceneObjectClass): TOSWBaseSceneObject; {@00938958}
begin
end;

procedure TXGameObject.AddChild(AChild: TOSWBaseSceneObject); {@00938978}
begin
end;

procedure TXGameObject.Insert(AIndex: Integer; AChild: TOSWBaseSceneObject); {@00938A24}
begin
end;

procedure TXGameObject.SetLODProxyActor(ALODProxyActor: TXLODProxyActor);
begin
end;

procedure TXGameObject.AddNewGameObject(const AName, ARace: string; A1, A2, A3, A4, A5, A6, A7: TXBaseProperty); {@00938AD4}
begin
end;

function TXGameObject.FastAddNewGameObject(const AName, ARace: string): TXGameObject; {@00938B80}
begin
end;

procedure TXGameObject.SetActorProperty(AActorProperty: TXActorProperty); {@00938C04}
begin
end;

procedure TXGameObject.SetMaterialProperty(AMaterialProperty: TXMaterialProperty); {@00938CE0}
begin
end;

procedure TXGameObject.SetScaleProperty(AScaleProperty: TXScaleProperty); {@00938E30}
begin
end;

procedure TXGameObject.SetDirectionUpProperty(ADirectionUpProperty: TXDirectionUpProperty); {@00938EDC}
begin
end;

procedure TXGameObject.SetDispersitionProperty(ADispersitionProperty: TXDispersitionProperty); {@00939060}
begin
end;

procedure TXGameObject.SetAutoChildrenProperty(AAutoChildrenProperty: TXAutoChildrenProperty); {@009391F4}
begin
end;

procedure TXGameObject.SetDecalProperty(ADecalProperty: TXDecalProperty); {@00939504}
begin
end;

procedure TXGameObject.SetCollisionMaskProperty(ACollisionMaskProperty: TXCollisionMaskProperty); {@0093960C}
begin
end;

procedure TXGameObject.SetMoveProperty(AMoveProperty: TXMoveProperty); {@009396E0}
begin
end;

procedure TXGameObject.SetRotateProperty(ARotateProperty: TXRotateProperty); {@00939764}
begin
end;

procedure TXGameObject.SetSoundProperty(ASoundProperty: TXSoundProperty); {@009397F0}
begin
end;

procedure TXGameObject.SetPFXProperty(APFXProperty: TXPFXProperty); {@00939884}
begin
end;

procedure TXGameObject.SetFrameAnimationProperty(AFrameAnimationProperty: TXFrameAnimationProperty); {@00939C04}
begin
end;

procedure TXGameObject.SetSelectionProperty(ASelectionProperty: TXSelectionProperty); {@00939C8C}
begin
end;

procedure TXGameObject.SetCollisionMeshProperty(ACollisionMeshProperty: TXCollisionMeshProperty); {@00939D00}
begin
end;

procedure TXGameObject.SetProperty(ABaseProperty: TXBaseProperty); {@00939E40}
begin
end;

procedure TXGameObject.SetRunProperties(AProperties: TXProperties; const APosition: TAffineVector; A1, A2, A3, A4, A5, A6, A7: TXBaseProperty); {@0093A6C4}
begin
end;

procedure TXGameObject.SetProperties(AProperties: TXProperties); {@0093AA0C}
begin
end;

procedure TXGameObject.SetDirectProperties(AProperties: TXProperties); {@0093AA1C}
begin
end;

procedure TXGameObject.SetPlayer(APlayer: TObject); {@0093AB9C}
begin
end;

function TXGameObject.GetGroupName: string; {@0093AC44}
begin
end;

procedure TXGameObject.SetCollisionInterface(ACollisionInterface: TXCollisionInterface);
begin
end;

function TXGameObject.GetPositionOnWorld: TPoint;
begin
end;

function TXGameObject.VectorToWorldPoint(const V: TAffineVector): TPoint;
begin
end;

function TXGameObject.GetCmds: TXCmds; {@0093AC6C}
begin
end;

function TXGameObject.GetRace: TXRace; {@0093AC98}
begin
end;

procedure TXGameObject.SetTrackPoint(ATrackPoint: TXTrackPoint);
begin
end;

function TXGameObject.GetActorName: string; {@0093ACF4}
begin
end;

procedure TXGameObject.SetActorName(const AName: string); {@0093AD0C}
begin
end;

function TXGameObject.GetActorIndex: Integer; {@0093AD38}
begin
end;

procedure TXGameObject.SetActorIndex(Index: Integer); {@0093AD48}
begin
end;

function TXGameObject.GetLibActorName: string; {@0093AD64}
begin
end;

procedure TXGameObject.SetLibActorName(const AName: string); {@0093AD84}
begin
end;

procedure TXGameObject.SetLibActorIndex(Index: Integer); {@0093AE64}
begin
end;

function TXGameObject.GetLODActor: TXLODActor; {@0093AF44}
begin
end;

procedure TXGameObject.SetLODActor(AActor: TXLODActor); {@0093AF54}
begin
end;

function TXGameObject.GetLODIndex: Integer;
begin
end;

procedure TXGameObject.SetLODIndex(Value: Integer); {@0093AF78}
begin
end;

function TXGameObject.GetStartFrame: Integer; {@0093AF88}
begin
end;

procedure TXGameObject.SetStartFrame(Value: Integer); {@0093AF98}
begin
end;

function TXGameObject.GetEndFrame: Integer; {@0093AFA8}
begin
end;

procedure TXGameObject.SetEndFrame(Value: Integer); {@0093AFB8}
begin
end;

function TXGameObject.GetCurrentFrame: Integer; {@0093AFC8}
begin
end;

procedure TXGameObject.SetCurrentFrame(Value: Integer); {@0093AFD8}
begin
end;

function TXGameObject.GetCurrentFrameBlend: Integer; {@0093AFE8}
begin
end;

procedure TXGameObject.SetCurrentFrameBlend(Value: Integer); {@0093AFF8}
begin
end;

function TXGameObject.GetCurrentFrameDelta: Single;
begin
end;

procedure TXGameObject.SetCurrentFrameDelta(Value: Single); {@0093B008}
begin
end;

function TXGameObject.GetAnimationMode: TActorAnimationMode; {@0093B020}
begin
end;

procedure TXGameObject.SetAnimationMode(Value: TActorAnimationMode); {@0093B030}
begin
end;

function TXGameObject.GetFrameCount: Integer;
begin
end;

function TXGameObject.GetFrameAnimationName: string; {@0093B134}
begin
end;

procedure TXGameObject.SetFrameAnimationName(const AName: string); {@0093B14C}
begin
end;

function TXGameObject.GetFrameAnimationIndex: Integer; {@0093B33C}
begin
end;

procedure TXGameObject.SetFrameAnimationIndex(Index: Integer; AForce: Boolean); {@0093B34C}
begin
end;

function TXGameObject.GetMaterialName: string; {@0093B540}
begin
end;

procedure TXGameObject.SetMaterialName(const AName: string); {@0093B558}
begin
end;

function TXGameObject.GetMaterialIndex: Integer; {@0093B570}
begin
end;

procedure TXGameObject.SetMaterialIndex(Value: Integer); {@0093B580}
begin
end;

procedure TXGameObject.SetMaterialVariationIndex(Value: Integer);
var
  MeshMaterial: TXMeshMaterialProperty;
  Materials: TStrings;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FMaterialProperty) then
  begin
    MeshMaterial := FObjectData.FMaterialProperty.GetMeshMaterial(FActor.FLOD);
    if MeshMaterial <> nil then
    begin
      if MeshMaterial.FUseSeasonMaterial and (gProject.FMap.FSeasonSet <> nil) then
      begin
        if gProject.FMap.FSeasonSet.FSeasonIndex = stSummer then
          Materials := MeshMaterial.FUseableSummerMaterials
        else if gProject.FMap.FSeasonSet.FSeasonIndex = stAutumn then
          Materials := MeshMaterial.FUseableAutumnMaterials
        else if gProject.FMap.FSeasonSet.FSeasonIndex = stWinter then
          Materials := MeshMaterial.FUseableWinterMaterials
        else if gProject.FMap.FSeasonSet.FSeasonIndex = stSpring then
          Materials := MeshMaterial.FUseableSpringMaterials;
      end
      else
        Materials := MeshMaterial.GetUseableMaterials;
      if Materials.Count > Value then
        SetMaterialName(Materials[Value]);
    end;
  end;
end;

procedure TXGameObject.DoMaterialChanged; {@0093B6AC}
begin
end;

function TXGameObject.GetOnMaterialChanged: TNotifyEvent;
begin
end;

procedure TXGameObject.SetOnMaterialChanged(Value: TNotifyEvent);
begin
end;

function TXGameObject.GetCustomName: string; {@0093B6FC}
begin
end;

procedure TXGameObject.SetCustomName(const Value: string); {@0093B738}
begin
end;

function TXGameObject.GetBaseName: string; {@0093B76C}
begin
end;

procedure TXGameObject.SetBaseName(const Value: string);
begin
end;

function TXGameObject.GetRaceName: string; {@0093B7A8}
begin
end;

procedure TXGameObject.SetRaceName(const Value: string);
begin
end;

procedure TXGameObject.SetPlayerName(const AName: string); {@0093B7E4}
begin
end;

function TXGameObject.GetPlayerName: string; {@0093B80C}
begin
end;

function TXGameObject.GetPriority: Integer;
begin
end;

procedure TXGameObject.SetPriority(Value: Integer); {@0093B834}
begin
end;

function TXGameObject.GetPlayableObject: Boolean; {@0093B860}
begin
end;

procedure TXGameObject.SetPlayableObject(Value: Boolean); {@0093B88C}
begin
end;

procedure TXGameObject.PositionChanged; {@0093B8F0}
begin
end;

procedure TXGameObject.CoordinateChanged(Sender: TOSWCoordinates); {@0093B99C}
begin
end;

procedure TXGameObject.TransformationChanged; {@0093B9E4}
begin
end;

procedure TXGameObject.SwitchToFrameAnimation(const AName: string; ARandom, ABlend: Boolean); {@0093BA00}
begin
end;

procedure TXGameObject.SwitchToFrameAnimation(Index: Integer; ARandom, ABlend: Boolean); {@0093BA44}
begin
end;

procedure TXGameObject.SetCurrentFramePosition(Value: Single); {@0093BA8C}
begin
end;

procedure TXGameObject.ResetFrameAnimationBlend; {@0093BB24}
begin
end;

procedure TXGameObject.SaveToBinFile(const S: string);
begin
end;

procedure TXGameObject.LoadFromBinFile(const S: string);
begin
end;

function TXGameObject.LoadFromBinStream(Stream: TStream): Boolean; {@0093BB58}
begin
end;

procedure TXGameObject.SaveToBinStream(Stream: TStream); {@0093D010}
begin
end;

procedure TXGameObject.TagStatesChangedExecuteState; {@0093DC8C}
begin
end;

procedure TXGameObject.SwitchToState(const AState: string); {@0093DCB0}
begin
end;

procedure TXGameObject.ExecuteState(const AState: string); {@0093DCC4}
begin
end;

procedure TXGameObject.DirectExecuteState(const AState: string); {@0093DD14}
begin
end;

procedure TXGameObject.DirectExecuteStateByIndex(Index: Integer); {@0093DD28}
begin
end;

procedure TXGameObject.DelayExecuteStateByIndex(Index: Integer; Delay: Single); {@0093DD3C}
begin
end;

procedure TXGameObject.DelayExecuteState(const AState: string; Delay: Single); {@0093DDCC}
begin
end;

procedure TXGameObject.CancelDelayExecuteState; {@0093DE74}
begin
end;

procedure TXGameObject.SwitchToStateByIndex(Index: Integer); {@0093DE98}
begin
end;

procedure TXGameObject.ExecuteStateByIndex(Index: Integer); {@0093DEAC}
begin
end;

procedure TXGameObject.SetStateTargetObject(Value: TObject); {@0093DEFC}
begin
end;

procedure TXGameObject.SetStateTargetPosition(const Value: TAffineVector); {@0093DF28}
begin
end;

procedure TXGameObject.SetStateTargetPositionxz(Value, Value2: Single); {@0093DF74}
begin
end;

procedure TXGameObject.SetStateTargetAngleDir(Value: Single); {@0093DFC4}
begin
end;

function TXGameObject.GetStateTargetAngle: Single; {@0093DFFC}
begin
end;

procedure TXGameObject.SetStateTargetAngle(Value: Single); {@0093E020}
begin
end;

function TXGameObject.GetStateTargetAnglelb: Byte; {@0093E078}
begin
end;

procedure TXGameObject.SetStateTargetAnglelb(Value: Byte); {@0093E084}
begin
end;

procedure TXGameObject.DoCollisionInterfaceFailed(Sender: TObject); {@0093E0D4}
begin
end;

procedure TXGameObject.SetAutoRaycast(Value: Boolean); {@0093E0D8}
begin
end;

function TXGameObject.GetAutoRaycast: Boolean; {@0093E1D8}
begin
end;

function TXGameObject.GetRaycastOffsety: Single; {@0093E1F8}
begin
end;

function TXGameObject.GetAutoPlateauTerrain: Boolean; {@0093E224}
begin
end;

function TXGameObject.GetAutoPlateauTerrainRadius: Single; {@0093E260}
begin
end;

procedure TXGameObject.DoSeasonChanged; {@0093E28C}
begin
end;

procedure TXGameObject.DoPlateauTerrain(ANotify: Boolean); {@0093E434}
begin
end;

function TXGameObject.DoBlockingVolumeTest(V, V2: TVector; var O1, O2: TVector): Boolean; {@0093EB48}
begin
end;

procedure TXGameObject.DoRaycastIntersect(var Value: Single); {@0093F12C}
begin
end;

procedure TXGameObject.DoRaycast(ANotify: Boolean); {@0093F41C}
begin
end;

procedure TXGameObject.DoCollisionInterfaceChanged; {@0093F6F0}
begin
end;

procedure TXGameObject.SetAnimationController(AAnimationController: TXAnimationController);
begin
end;

procedure TXGameObject.SetAnimationCyclesList(AAnimationCyclesList: TXAnimationCyclesList);
begin
end;

function TXGameObject.GetAnimationCyclesList: TXAnimationCyclesList;
begin
end;

function TXGameObject.GetRandomOffsetFrameAnimationCycles: Integer; {@0093F810}
begin
end;

function TXGameObject.GetRandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation; {@0093F83C}
begin
end;

procedure TXGameObject.DoRandomOffsetFrameAnimation(Value: Single); {@0093F868}
begin
end;

procedure TXGameObject.DoSyncAnimation; {@0093F998}
begin
end;

procedure TXGameObject.SetVirtualDirection(const Value: TAffineVector); {@0093FAEC}
begin
end;

function TXGameObject.GetVirtualDirectionFromGroup: TAffineVector; {@0093FB10}
begin
end;

function TXGameObject.GetVirtualDirectionFromTrackPoint: TAffineVector; {@0093FB6C}
begin
end;

function TXGameObject.GetVirtualUpTransformed: TAffineVector; {@0093FCF4}
begin
end;

function TXGameObject.GetVirtualDirectionTransformed: TAffineVector; {@0093FE10}
begin
end;

function TXGameObject.GetVirtualAbsDirectionTransformed: TAffineVector; {@0093FF2C}
begin
end;

function TXGameObject.GetRelativePosition(AObject: TXGameObject): TXRelativePosition; {@0093FFEC}
begin
end;

function TXGameObject.GetRelativeAngle(AObject: TXGameObject): Single; {@0094006C}
begin
end;

function TXGameObject.GetRelativeQuarter(AObject: TXGameObject): TXRelativeQuarter; {@009400C8}
begin
end;

function TXGameObject.GetRelativeQuarterEXT(AObject: TXGameObject; Fov: Single): TXRelativeQuarter; {@009401BC}
begin
end;

function TXGameObject.GetRelativeQuarterEXT(Value, Value2, Value3, Fov: Single): TXRelativeQuarter; {@009402DC}
begin
end;

procedure TXGameObject.VirtualMove(Distance: Single); {@00940400}
begin
end;

procedure TXGameObject.VirtualTurn(Value: Single); {@00940428}
begin
end;

procedure TXGameObject.MoveObjectAroundPosition(const Pivot: TVector; Vertical, Horizontal: Single); {@00940438}
begin
end;

function TXGameObject.CountChildGameObject: Integer; {@009405CC}
begin
end;

function TXGameObject.FindChildGameObject(ARace, ABase: string; ARecursive: Boolean): TXGameObject; {@009405DC}
begin
end;

function TXGameObject.FindChildGameObject(AName: string; ARecursive: Boolean): TXGameObject; {@009406EC}
begin
end;

function TXGameObject.GetChildGameObject(Index: Integer): TXGameObject; {@009407B4}
begin
end;

function TXGameObject.GetSoundLibrary: TXSoundLibrary; {@009407DC}
begin
end;

procedure TXGameObject.FrameChanged(Sender: TObject); {@00940824}
begin
end;

procedure TXGameObject.EndFrameReached(Sender: TObject); {@00940888}
begin
end;

procedure TXGameObject.StartFrameReached(Sender: TObject); {@009408EC}
begin
end;

function TXGameObject.GetLibMaterial: TOSWLibMaterial; {@00940950}
begin
end;

function TXGameObject.GetRaycastIntersectEnabled: Boolean; {@009409AC}
begin
end;

function TXGameObject.GetbvRaycastIntersectEnabled: Boolean; {@009409E0}
begin
end;

function TXGameObject.GetRaycastUsingTLF: Boolean; {@00940A14}
begin
end;

function TXGameObject.GetRaycastNotifyState: string; {@00940A48}
begin
end;

function TXGameObject.GetbvTestEnabled: Boolean; {@00940A84}
begin
end;

function TXGameObject.GetbvTestShpereRadius: Single; {@00940AB8}
begin
end;

procedure TXGameObject.SetbvTestEnabled(Value: Boolean); {@00940AF4}
begin
end;

procedure TXGameObject.SetbvTestShpereRadius(Value: Single); {@00940B24}
begin
end;

function TXGameObject.RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@00940B58}
begin
end;

function TXGameObject.OctreeRayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector): Boolean; {@00940B94}
begin
end;

function TXGameObject.OctreeRayCastIntersectChildren(const RayStart, RayVector: TVector; var IntersectPoint, IntersectNormal: TVector): Boolean; {@00940BB0}
begin
end;

function TXGameObject.OctreeSphereSweepIntersect(const AValue, AValue2: TVector; AValue3: Single; var AValue4, AValue5, AValue6: TVector): Boolean; {@0094109C}
begin
end;

function TXGameObject.GetCollisionRadius: Single; {@00941480}
begin
end;

procedure TXGameObject.SetCollisionRadius(Value: Single); {@009414AC}
begin
end;

procedure TXGameObject.DoCollidedMesh(Sender, AObject: TOSWBaseSceneObject); {@009414E0}
begin
end;

procedure TXGameObject.DoUncollidedMesh(Sender, AObject: TOSWBaseSceneObject); {@00941920}
begin
end;

function TXGameObject.CountCollidedObjects: Integer; {@00941D74}
begin
end;

function TXGameObject.GetCollidedObject(Index: Integer): TOSWBaseSceneObject; {@00941D80}
begin
end;

function TXGameObject.GetCollidedStateIndex: Integer; {@00941DB0}
begin
end;

function TXGameObject.GetCollidedStateName: string; {@00941DE4}
begin
end;

procedure TXGameObject.SetCollidedStateName(const Value: string); {@00941E00}
begin
end;

function TXGameObject.GetUncollidedStateIndex: Integer; {@00941E30}
begin
end;

function TXGameObject.GetUncollidedStateName: string; {@00941E64}
begin
end;

procedure TXGameObject.SetUncollidedStateName(const Value: string); {@00941E80}
begin
end;

function TXGameObject.GetCollisionExecAsFunc: Boolean; {@00941EB0}
begin
end;

procedure TXGameObject.SetCollisionExecAsFunc(Value: Boolean); {@00941EC0}
begin
end;

function TXGameObject.GetEnemyInCollisionList: Boolean; {@00941ED0}
begin
end;

function TXGameObject.GetDepthUnderWater: Single; {@00941F20}
begin
end;

function TXGameObject.GetPositionInWater: Boolean; {@00941FC0}
begin
end;

function TXGameObject.GetTileBlock: TXTileBlock; {@00942058}
begin
end;

function TXGameObject.GetCollidesFrontFriendCounter: Integer; {@00942080}
begin
end;

function TXGameObject.GetCollidesSTOCounter: Integer; {@009420F8}
begin
end;

function TXGameObject.GetAbsoluteBoundingSphereRadius: Single;
begin
end;

function TXGameObject.IsImpPoolRequested: Boolean; {@00942144}
begin
end;

function TXGameObject.IsMeshPoolRequested: Boolean; {@00942160}
begin
end;

function TXGameObject.IsrsLODPoolRequested: Boolean; {@00942184}
begin
end;

procedure TXGameObject.PrepareDynamicUniforms; {@009421A8}
begin
end;

procedure TXGameObject.PrepareChildrenDynamicUniforms; {@00942240}
begin
end;

procedure TXGameObject.ApplyDynamicUniforms(const AValue: TRenderContextInfo);
begin
end;

function TXGameObject.RequestImpPool: TXRenderPoolItem; {@009422C0}
begin
end;

procedure TXGameObject.UnRequestImpPool; {@00942340}
begin
end;

function TXGameObject.RequestMeshPool: TXRenderPoolItem; {@00942374}
begin
end;

procedure TXGameObject.UnRequestMeshPool; {@009424F4}
begin
end;

function TXGameObject.RequestrsLODPool: TXRenderShaderLODList; {@00942514}
begin
end;

procedure TXGameObject.UnRequestrsLODPool; {@009426C8}
begin
end;

procedure TXGameObject.RequestPools; {@009426E8}
begin
end;

procedure TXGameObject.UnRequestPools; {@0094270C}
begin
end;

procedure TXGameObject.RequestPoolsChildren; {@00942730}
begin
end;

procedure TXGameObject.UnRequestPoolsChildren; {@00942768}
begin
end;

procedure TXGameObject.RequestPoolsChildrenByLODActor(AActor: TXLODActor); {@009427A0}
begin
end;

procedure TXGameObject.UnRequestPoolsChildrenByLODActor(AActor: TXLODActor); {@009427E8}
begin
end;

procedure TXGameObject.SetTagStates(Value: Integer); {@00942830}
begin
end;

function TXGameObject.ToString: string; {@0094285C}
begin
end;

procedure TXGameObject.OnDestroySpaceChild(Sender: TObject); {@009428D8}
begin
end;

procedure TXGameObject.DoRaycastNormalize(Index: Integer; Value: Boolean); {@00942934}
begin
end;

procedure TXGameObject.RaycastNormalizeFrameChanged(AObject: TObject); {@00942E90}
begin
end;

procedure TXGameObject.RaycastUsingTLFFrameChanged(Sender: TObject); {@00942EA8}
begin
end;

procedure TXGameObject.TLFToMatrix; {@00942F3C}
begin
end;

procedure TXGameObject.TLFAnimationStop; {@009431BC}
begin
end;

procedure TXGameObject.AssignTrackPointFromParent; {@00943250}
begin
end;

procedure TXGameObject.DoDirectToCenter; {@009432C8}
begin
end;

procedure TXGameObject.SetCollisionInertiaEnabled(Value: Boolean); {@009433D8}
begin
end;

procedure TXGameObject.OnLODActorChanged(Sender: TObject; OldMaster: TXLODActor); {@00943450}
begin
end;

function TXGameObject.CalcPath(const First, Last: TAffineVector; AClear: Boolean; Current, Skip, MaxDepth: Integer): Integer; {@009434B0}
begin
end;

function TXGameObject.DirectCalcPath(const V, V2: TAffineVector; Value: Boolean; Index, Index2: Integer): Integer;
begin
end;

function TXGameObject.GetRootParent: TXGameObject; {@009436BC}
begin
end;

procedure TXGameObject.SetPositionIgnorebv(const Value: TAffineVector); {@009436D0}
begin
end;

function TXGameObject.IsIdentityChildrenMatrix: Boolean; {@00943700}
begin
end;

function TXGameObject.TryRootUseNoChildrenRecTransformation: Boolean; {@00943754}
begin
end;

procedure TXGameObject.UseNoChildrenRecTransformation;
begin
end;

procedure TXGameObject.SetupIdentityRecTransformation(var ACount: Integer); {@00943794}
begin
end;

function TXGameObject.GetOrCreateTrackPoint: TXTrackPoint; {@00943828}
begin
end;

function TXGameObject.GetCollisionPriority: Integer; {@00943858}
begin
end;

procedure TXGameObject.SetCollisionPriority(Value: Integer); {@00943870}
begin
end;

procedure TXGameObject.MoveToParent(AParent: TXGameObject); {@00943884}
begin
end;

function TXGameObject.GetTransformationFrameMatrix(var AValue: TMatrix): Boolean; {@00943AA4}
begin
end;

function TXGameObject.GetTransformedFrameMatrix: TMatrix;
begin
end;

function TXGameObject.GetAbsoluteTransformedFrameMatrix: TMatrix; {@00943BC4}
begin
end;

function TXGameObject.GetStateMachineLibrary: TXStateMachineLibrary; {@00943C34}
begin
end;

function TXGameObject.GetCollidedExecrQFR: TXCollidedExecRQ; {@00943C4C}
begin
end;

procedure TXGameObject.SetCollidedExecrQFR(Value: TXCollidedExecRQ); {@00943C5C}
begin
end;

function TXGameObject.GetCollidedExecRqfovfr: Single; {@00943C6C}
begin
end;

procedure TXGameObject.SetCollidedExecRqfovfr(A0: Single); {@00943C84}
begin
end;

function TXGameObject.GetCollidedExecmmNonefr: Boolean; {@00943CA0}
begin
end;

procedure TXGameObject.SetCollidedExecmmNonefr(Value: Boolean); {@00943CB0}
begin
end;

function TXGameObject.GetCollidedExecrqen: TXCollidedExecRQ; {@00943CC0}
begin
end;

procedure TXGameObject.SetCollidedExecrqen(Value: TXCollidedExecRQ); {@00943CD0}
begin
end;

function TXGameObject.GetCollidedExecRqfoven: Single; {@00943CE0}
begin
end;

procedure TXGameObject.SetCollidedExecRqfoven(A0: Single); {@00943CF8}
begin
end;

function TXGameObject.GetCollidedExecmmNoneen: Boolean; {@00943D14}
begin
end;

procedure TXGameObject.SetCollidedExecmmNoneen(Value: Boolean); {@00943D24}
begin
end;

function TXGameObject.GetCollidedExecrqnl: TXCollidedExecRQ; {@00943D34}
begin
end;

procedure TXGameObject.SetCollidedExecrqnl(Value: TXCollidedExecRQ); {@00943D44}
begin
end;

function TXGameObject.GetCollidedExecRqfovnl: Single; {@00943D54}
begin
end;

procedure TXGameObject.SetCollidedExecRqfovnl(A0: Single); {@00943D6C}
begin
end;

function TXGameObject.GetCollidedExecmmNonenl: Boolean; {@00943D88}
begin
end;

procedure TXGameObject.SetCollidedExecmmNonenl(Value: Boolean); {@00943D98}
begin
end;

function TXGameObject.GetUncollidedExecrQFR: TXCollidedExecRQ; {@00943DA8}
begin
end;

procedure TXGameObject.SetUncollidedExecrQFR(Value: TXCollidedExecRQ); {@00943DB8}
begin
end;

function TXGameObject.GetUncollidedExecRqfovfr: Single; {@00943DC8}
begin
end;

procedure TXGameObject.SetUncollidedExecRqfovfr(A0: Single); {@00943DE0}
begin
end;

function TXGameObject.GetUncollidedExecmmNonefr: Boolean; {@00943DFC}
begin
end;

procedure TXGameObject.SetUncollidedExecmmNonefr(Value: Boolean); {@00943E0C}
begin
end;

function TXGameObject.GetUncollidedExecrqTestAllFrontfr: Boolean; {@00943E1C}
begin
end;

procedure TXGameObject.SetUncollidedExecrqTestAllFrontfr(Value: Boolean); {@00943E2C}
begin
end;

function TXGameObject.GetUncollidedExecrqen: TXCollidedExecRQ; {@00943E3C}
begin
end;

procedure TXGameObject.SetUncollidedExecrqen(Value: TXCollidedExecRQ); {@00943E4C}
begin
end;

function TXGameObject.GetUncollidedExecRqfoven: Single; {@00943E5C}
begin
end;

procedure TXGameObject.SetUncollidedExecRqfoven(A0: Single); {@00943E74}
begin
end;

function TXGameObject.GetUncollidedExecmmNoneen: Boolean; {@00943E90}
begin
end;

procedure TXGameObject.SetUncollidedExecmmNoneen(Value: Boolean); {@00943EA0}
begin
end;

function TXGameObject.GetUncollidedExecrqnl: TXCollidedExecRQ; {@00943EB0}
begin
end;

procedure TXGameObject.SetUncollidedExecrqnl(Value: TXCollidedExecRQ); {@00943EC0}
begin
end;

function TXGameObject.GetUncollidedExecRqfovnl: Single; {@00943ED0}
begin
end;

procedure TXGameObject.SetUncollidedExecRqfovnl(A0: Single); {@00943EE8}
begin
end;

function TXGameObject.GetUncollidedExecmmNonenl: Boolean; {@00943F04}
begin
end;

procedure TXGameObject.SetUncollidedExecmmNonenl(Value: Boolean); {@00943F14}
begin
end;

procedure TXGameObject.SetOnStateFrameChanged(const Value: string); {@00943F24}
begin
end;

procedure TXGameObject.SetOnStateEndFrameReached(const Value: string); {@00943F58}
begin
end;

procedure TXGameObject.SetOnStateStartFrameReached(const Value: string); {@00943F8C}
begin
end;

end.

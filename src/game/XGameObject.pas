unit XGameObject;
{$IFDEF FPC}
  {$IFNDEF LINUX}
    {$DEFINE FAST_UNIT_RESPONSE_WIN64}
  {$ENDIF}
{$ENDIF}

// TXGameObject and its ancestor are native RTTI identities. Field and method
// names describe observed behavior unless a retained property name establishes it.
interface

uses OSWState, OSWVectorFileObjects, OSWOctree, OSWTexture, XRenderPool, XLightShader, XLODActor, XAnimation, XViewFrustum, OSWScene, OSWMisc, OSWGeometry, XMath, SysUtils, XTrackPoint, XProperty, XLODProxyActor, XSpacePartition, XCollisionInertia, XStateMachine, Classes, XRace, XDecal, XStateMachineLibrary, XCmd, XTile, XSoundLibrary, XCollisionMask, XTypes, Types, XShaderLOD, XTerrain;

type
  TXGameObjectTagUpdate = (gotuSTO, gotuSTP, gotuSTA, gotuTagStates, gotuNeedToRecord); // @size $01
  TXGameObjectTagUpdates = set of TXGameObjectTagUpdate; // @size $01

  TXGameObject = class(TOSWBaseSceneObject) // @size $1B8
  public
    FActive: Boolean; // @offset $A0
    FActor: TXLODProxyActor; // @offset $A4
    FOwnerPlayer: TObject; // @offset $A8
    FGroup: Pointer; // @offset $AC
    FStateTargetObject: TObject; // @offset $B0
    FLastCollisionOther: TXGameObject; // @offset $B4
    FStateTargetPosition: TAffineVector; // @offset $B8
    FSTArrowAngle: Single; // @offset $C4
    FObjectData: TXProperties; // @offset $C8
    FMoveData: TXTrackPoint; // @offset $CC
    FCollisionData: TXCollisionInterface; // @offset $D0
    FAnimationController: TXAnimationController; // @offset $D4
    FDecal: TXDecal; // @offset $D8
    FLocalUp: TAffineVector; // @offset $DC
    FCachedUp: TAffineVector; // @offset $E8
    FLocalDirection: TAffineVector; // @offset $F4
    FCachedDirection: TAffineVector; // @offset $100
    FDirectionCacheDirty: Boolean; // @offset $10C
    FOnHeightChanged: TNotifyEvent; // @offset $110
    OnAnimationEndFrame: TNotifyEvent; // @offset $118
    OnAnimationStartFrame: TNotifyEvent; // @offset $120
    FOnStateFrameChanged: AnsiString; // @offset $128
    FOnStateEndFrameReached: AnsiString; // @offset $12C
    FOnStateStartFrameReached: AnsiString; // @offset $130
    FOnStateFrameChangedIndex: Integer; // @offset $134
    FOnStateEndFrameReachedIndex: Integer; // @offset $138
    FOnStateStartFrameReachedIndex: Integer; // @offset $13C
    FStateInterval: Single; // @offset $140
    FLastStateTime: Double; // @offset $148
    FPicked: Boolean; // @offset $150
    FHeightCollisionCount: Integer; // @offset $154
    FGroupValue: Integer; // @offset $158
    FHeightUpdated: Boolean; // @offset $15C
    FCollisionEnterState: Integer; // @offset $160
    FCollisionExitState: Integer; // @offset $164
    FCollisionIndex1: Integer; // @offset $168
    FCollisionIndex2: Integer; // @offset $16C
    FCollidedTag: Integer; // @offset $170
    FUniqueID: Integer; // @offset $174
    FScheduledDelay: Single; // @offset $178
    FScheduledState: Integer; // @offset $17C
    FRenderPool: TXRenderPoolItem; // @offset $180
    FShaderRenderPool: TXRenderShaderLODList; // @offset $184
    FStatesTagDirect: Integer; // @offset $188
    FPrevStatesTag: Integer; // @offset $18C
    FStateChanges: TXGameObjectTagUpdates; // @offset $190
    DynamicUniforms: TXDynamicUniforms; // @offset $194
    FCollisionInertia: TXCollisionInertia; // @offset $198
    FCollisionParticipation: Boolean; // @offset $19C
    FProgressSection: TObject; // @offset $1A0
    FTagPathDataThread: Integer; // @offset $1A4
    FSaveFlag: Boolean; // @offset $1A8
    FGroundHeight: TOnRayCast; // @offset $1B0
    {$IFDEF FPC}
    FStateTickScale: Byte;
    FStateTickSkip: Byte;
    FSimPoolTailIdx: Integer;
    FSimPoolPrepIdx: Integer;
    FScriptHandleCache: Integer;
    {$IFNDEF LINUX}
    FVisVel: TAffineVector;
    FVisVelTime: Double;
    FVisVelMaxDt: Single;
    {$ENDIF}
    {$ENDIF}
    constructor Create(AOwner: TComponent); override; // @addr $7C3458 @slot $2C
    destructor Destroy; override; // @addr $7C3498
    procedure RenderDeferred(var RCI: TRenderContextInfo); override; // @addr $7C3DC0 @slot $94
    procedure Assign(Source: TPersistent); override; // @addr $7C39E0 @slot $08
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $7C4BD4 @slot $30
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $7C4478 @slot $98
    procedure TransformationChanged; override; // @addr $7C8030 @slot $A8
    function ToString: AnsiString; override; // @addr $7CEEA8 @slot $44
    function GetHierarchicalVisibility: Boolean; override; // @addr $7C32B8 @slot $3C
    function BarycenterAbsolutePosition: TVector; override; // @addr $7C4F6C @slot $50 @ida "void __usercall $name(TXGameObject *Self@<eax>, TVector *Result@<edx>);"
    function AxisAlignedDimensionsUnscaled: TVector; override; // @addr $7C4F80 @slot $54 @ida "void __usercall $name(TXGameObject *Self@<eax>, TVector *Result@<edx>);"
    function AxisAlignedBoundingBox: TAABB; override; // @addr $7C4F98 @slot $58
    function Blended: Boolean; override; // @addr $7C5090 @slot $48
    function AddNewChild(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject; override; // @addr $7C509C @slot $6C
    function AddNewChildFirst(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject; override; // @addr $7C50BC @slot $70
    procedure AddChild(Child: TOSWBaseSceneObject); override; // @addr $7C50DC @slot $74
    procedure Insert(Index: Integer; Child: TOSWBaseSceneObject); override; // @addr $7C5188 @slot $7C
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean; override; // @addr $7CD1A4 @slot $64
    function AxisAlignedBoundingBoxUnscaled: TAABB; override; // @addr $7C501C @slot $5C
    procedure CoordinateChanged(Sender: TOSWCoordinates); override; // @addr $7C7FE8 @slot $A4
    procedure ReCreate(AParent: TOSWBaseSceneObject); // @addr $7C34C8
    procedure ReDestroy(RemoveFromParent: Boolean); // @addr $7C37B4
    procedure FrameChanged(Sender: TObject); // @addr $7CCE70
    procedure EndFrameReached(Sender: TObject); // @addr $7CCED4
    procedure StartFrameReached(Sender: TObject); // @addr $7CCF38
    procedure RequestRenderVisibility(var RCI: TRenderContextInfo; var RenderSelf, RenderChildren: Boolean); // @addr $7C4520
    function RequestRenderChild(var RCI: TRenderContextInfo): Integer; // @addr $7C45E4
    procedure RequestRenderChildren(var RCI: TRenderContextInfo); // @addr $7C46B8
    procedure DoRenderMatPool(var RCI: TRenderContextInfo); // @addr $7C4798
    {$IFDEF FPC}
    procedure SyncInactiveForMatPool(const Times: TProgressTimes);
    {$IFNDEF LINUX}
    procedure UpdateVisualExtrapolationVelocity(OldX, OldY, OldZ: Single; const OldTime, NewTime: Double); inline;
    {$ENDIF}
    {$ENDIF}
    procedure DoRenderMeshPool(var RCI: TRenderContextInfo; Distance2: Single); // @addr $7C48B4
    procedure ExecuteStateByIndex(Index: Integer); // @addr $7CA4F8
    procedure SwitchToFrameAnimation(Index: Integer; Progress, ResetBlend: Boolean); overload; // @addr $7C8090 @identity SwitchToFrameAnimationByIndex
    procedure TagStatesChangedExecuteState; // @addr $7CA2D8
    procedure ExecuteState(const Name: AnsiString); // @addr $7CA310
    procedure SwitchToState(const Name: AnsiString); // @addr $7CA2FC
    procedure SwitchToStateByIndex(Index: Integer); // @addr $7CA4E4
    procedure DoStateMachineProgress(const Times: TProgressTimes); // @addr $7C4F50
    procedure StateMachineEvaluate; // @addr $7C4BA4
    function GetRootParent: TXGameObject; // @addr $7CFD08
    function FindChildGameObject(Name: AnsiString; Recursive: Boolean): TXGameObject; overload; // @addr $7CCD38
    procedure DoCollidedMesh(Sender, Other: TOSWBaseSceneObject); // @addr $7CDB2C
    procedure DoUncollidedMesh(Sender, Other: TOSWBaseSceneObject); // @addr $7CDF6C
    function GetLODActor: TXLODActor; // @addr $7C76A8
    function GetRayCastOffsetY: Single; // @addr $7CA844
    function GetRayCastNotifyState: AnsiString; // @addr $7CD094
    procedure DirectExecuteState(const Script: AnsiString); // @addr $7CA360
    function DoRayCastIntersect(var Height: Single; const Position: TVector; HitPos, HitNormal: PVector; Triangle: POctreeTriangleInfo): Boolean; overload; // @addr $7CAE88 @identity DoRayCastIntersectTriInfo
    function OctreeRayCastIntersectTriInfo(const Origin, Direction: TVector; Point, Normal: PVector; Triangle: POctreeTriangleInfo): Boolean; // @addr $7CD1C0
    function OctreeRayCastIntersect(const Origin, Direction: TVector; Point, Normal: PVector): Boolean; // @addr $7CD1E0
    function GetRayCastIntersectEnabled: Boolean; // @addr $7CCFF8
    function GetBVRayCastIntersectEnabled: Boolean; // @addr $7CD02C
    function GetRayCastUsingTLF: Boolean; // @addr $7CD060
    function GetBVTestEnabled: Boolean; // @addr $7CD0D0
    procedure DoRayCastIntersect(var Height: Single); overload; // @addr $7CB778
    procedure DoRayCast(Notify: Boolean); // @addr $7CBA68
    function GetTransformationFrameMatrix(var Matrix: TMatrix): Boolean; // @addr $7D00F0
    function GetCurrentFrameBlend: Integer; // @addr $7C774C
    procedure VirtualTurn(Angle: Single); // @addr $7CCA74
    procedure DoDirectToCenter; // @addr $7CF914
    procedure DoCollisionInterfaceChanged; // @addr $7CBD3C
    procedure DoCollisionInterfaceFailed(Sender: TObject); // @addr $7CA720
    function GetVirtualDirectionFromGroup: TAffineVector; // @addr $7CC15C @ida "void __usercall $name(TXGameObject *Self@<eax>, TAffineVector *Result@<edx>);"
    function GetAnimationCyclesList: TXAnimationCyclesList; // @addr $7CBE5C
    procedure RayCastNormalizeFrameChanged(Sender: TObject); // @addr $7CF4DC
    procedure RayCastUsingTLFFrameChanged(Sender: TObject); // @addr $7CF4F4
    procedure DoRayCastNormalize(Frame: Integer; UseBounds: Boolean); // @addr $7CEF80
    procedure TLFToMatrix; // @addr $7CF588
    procedure DoRandomOffsetFrameAnimation(Delta: Single); // @addr $7CBEB4
    procedure SetDirectionUpProperty(Value: TXDirectionUpProperty); // @addr $7C5640
    procedure SetDispersitionProperty(Value: TXDispersitionProperty); // @addr $7C57C4
    procedure UnRequestPools; // @addr $7CED58
    procedure RequestPoolsChildren; // @addr $7CED7C
    procedure UnrequestPoolsChildren; // @addr $7CEDB4
    procedure RequestPools; // @addr $7CED34
    function IsIdentityChildrenMatrix: Boolean; // @addr $7CFD4C
    function TryRootUseNoChildrenRecTransformation: Boolean; // @addr $7CFDA0
    procedure MoveToParent(NewParent: TXGameObject); // @addr $7CFED0
    function GetVirtualDirectionFromTrackPoint: TAffineVector; // @addr $7CC1B8 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetBVTestShpereRadius: Single; // @addr $7CD104
    function OctreeSphereSweepIntersect(const StartPos, EndPos: TVector; Radius: Single; var HitPos, HitPoint, HitNormal: TVector): Boolean; // @addr $7CD6E8
    function DoBlockingVolumeTest(StartPos, EndPos: TVector; var Position, Normal: TVector): Boolean; // @addr $7CB194 @ida "bool __userpurge $name@<al>(void *Self@<eax>, float *StartPos@<edx>, float *EndPos@<ecx>, float *Normal@<^0>, float *Position@<^4>);"
    procedure MoveObjectAroundPosition(Target: TVector; Pitch, Turn: Single); // @addr $7CCA84 @ida "void __userpurge $name(void *Self@<eax>, float *Target@<edx>, float Turn@<^0>, float Pitch@<^4>);"
    function GetRaceName: AnsiString; // @addr $7C7DF4
    function GetRace: TXRace; // @addr $7C73FC
    function GetBaseName: AnsiString; // @addr $7C7DB8
    function FindChildGameObject(TypeName, ObjectName: AnsiString; Recursive: Boolean): TXGameObject; overload; // @addr $7CCC28 @identity FindChildGameObjectByType
    procedure SetVirtualDirection(const Value: TAffineVector); // @addr $7CC138
    function GetVirtualUpTransformed: TAffineVector; // @addr $7CC340 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetVirtualDirectionTransformed: TAffineVector; // @addr $7CC45C @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetVirtualAbsDirectionTransformed: TAffineVector; // @addr $7CC578 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    function GetRelativePosition(Other: TXGameObject): TXRelativePosition; // @addr $7CC638
    function GetRelativeAngle(Other: TXGameObject): Single; // @addr $7CC6B8
    function GetRelativeQuarter(Other: TXGameObject): TXRelativeQuarter; // @addr $7CC714
    function GetRelativeQuarterExt(Other: TXGameObject; Angle: Single): TXRelativeQuarter; overload; // @addr $7CC808
    function GetRelativeQuarterExt(X, Y, Z, Angle: Single): TXRelativeQuarter; overload; // @addr $7CC928 @identity GetRelativeQuarterExtAtPoint
    function GetStateMachineEnabled: Boolean; // @addr $7C330C
    function GetStateMachineActive: Boolean; // @addr $7C3328
    procedure SetStateMachineActive(Active: Boolean); // @addr $7C3338
    function GetStateMachineInterval: Integer; // @addr $7C3384
    procedure SetStateMachineDirectInterval(Interval: Integer); // @addr $7C33E0
    function GetCurrentStateName: AnsiString; // @addr $7C342C
    function GetGroupName: AnsiString; // @addr $7C73A8
    function GetActorName: AnsiString; // @addr $7C7458
    procedure SetActorName(const Actorname: AnsiString); // @addr $7C7470
    function GetActorIndex: Integer; // @addr $7C749C
    procedure SetActorIndex(Aindex: Integer); // @addr $7C74AC
    procedure SetLibActorName(const Lodactorname: AnsiString); // @addr $7C74E8
    procedure SetLibActorIndex(Index: Integer); // @addr $7C75C8
    function GetStartFrame: Integer; // @addr $7C76EC
    function GetEndFrame: Integer; // @addr $7C770C
    function GetCurrentFrame: Integer; // @addr $7C772C
    function GetFrameAnimationName: AnsiString; // @addr $7C7898
    function GetCustomName: AnsiString; // @addr $7C7D48
    procedure SetCustomName(const Sname: AnsiString); // @addr $7C7D84
    procedure SetPlayerName(const Newplayername: AnsiString); // @addr $7C7E30
    function GetPlayerName: AnsiString; // @addr $7C7E58
    function GetPlayableObject: Boolean; // @addr $7C7EAC
    procedure SetPlayableObject(Playableobject: Boolean); // @addr $7C7ED8
    procedure ResetFrameAnimationBlend; // @addr $7C8170
    procedure DelayExecuteStateByIndex(Index: Integer; Delay: Single); // @addr $7CA388
    procedure DelayExecuteState(const StateName: AnsiString; Delay: Single); // @addr $7CA418
    procedure CancelDelayExecuteState; // @addr $7CA4C0
    function GetStateTargetAngle: Single; // @addr $7CA648
    procedure SetStateTargetAngle(Angle: Single); // @addr $7CA66C
    procedure SetAutoRayCast(Autooffset: Boolean); // @addr $7CA724
    procedure VirtualMove(Distance: Single); // @addr $7CCA4C
    function CountChildGameObject: Integer; // @addr $7CCC18
    procedure SetBVTestEnabled(Val: Boolean); // @addr $7CD140
    procedure SetBVTestShpereRadius(Val: Single); // @addr $7CD170
    function CountCollidedObjects: Integer; // @addr $7CE3C0
    function GetCollidedObject(Index: Integer): TOSWBaseSceneObject; // @addr $7CE3CC
    function GetCollidedStateName: AnsiString; // @addr $7CE430
    procedure SetCollidedStateName(const Statename: AnsiString); // @addr $7CE44C
    function GetUncollidedStateName: AnsiString; // @addr $7CE4B0
    procedure SetUncollidedStateName(const Statename: AnsiString); // @addr $7CE4CC
    procedure SetCollisionExecAsFunc(Val: Boolean); // @addr $7CE50C
    function GetEnemyInCollisionList: Boolean; // @addr $7CE51C
    function GetPositionInWater: Boolean; // @addr $7CE60C
    function GetCollidesFrontFriendCounter: Integer; // @addr $7CE6CC
    function GetCollidesSTOCounter: Integer; // @addr $7CE744
    procedure SetTagStates(Astatestag: Integer); // @addr $7CEE7C
    procedure TLFAnimationStop; // @addr $7CF808
    procedure AssignTrackPointFromParent; // @addr $7CF89C
    procedure SetCollisionInertiaEnabled(Collisioninertia: Boolean); // @addr $7CFA24
    function GetCollisionPriority: Integer; // @addr $7CFEA4
    procedure SetCollisionPriority(Aprior: Integer); // @addr $7CFEBC
    procedure SetOnStateFrameChanged(const State: AnsiString); // @addr $7D0570
    procedure SetOnStateEndFrameReached(const State: AnsiString); // @addr $7D05A4
    procedure SetOnStateStartFrameReached(const State: AnsiString); // @addr $7D05D8
    function GetStateMachine: TXStateMachine; // @addr $7C32EC
    function GetLibActorName: AnsiString; // @addr $7C74C8
    function GetAnimationMode: TActorAnimationMode; // @addr $7C7784
    function GetStateTargetAngleLB: Byte; // @addr $7CA6C4
    procedure SetStateTargetAngleLB(b: Byte); // @addr $7CA6D0
    function GetAutoRayCast: Boolean; // @addr $7CA824
    function GetCollidedExecRQFr: TXCollidedExecRQ; // @addr $7D0298
    procedure SetCollidedExecRQFr(Value: TXCollidedExecRQ); // @addr $7D02A8
    function GetCollidedExecRQFOVFr: Single; // @addr $7D02B8
    procedure SetCollidedExecRQFOVFr(Value: Single); // @addr $7D02D0
    function GetCollidedExecMMNoneFr: Boolean; // @addr $7D02EC
    procedure SetCollidedExecMMNoneFr(Value: Boolean); // @addr $7D02FC
    function GetCollidedExecRQEn: TXCollidedExecRQ; // @addr $7D030C
    procedure SetCollidedExecRQEn(Value: TXCollidedExecRQ); // @addr $7D031C
    function GetCollidedExecRQFOVEn: Single; // @addr $7D032C
    procedure SetCollidedExecRQFOVEn(Value: Single); // @addr $7D0344
    function GetCollidedExecMMNoneEn: Boolean; // @addr $7D0360
    procedure SetCollidedExecMMNoneEn(Value: Boolean); // @addr $7D0370
    function GetCollidedExecRQNl: TXCollidedExecRQ; // @addr $7D0380
    procedure SetCollidedExecRQNl(Value: TXCollidedExecRQ); // @addr $7D0390
    function GetCollidedExecRQFOVNl: Single; // @addr $7D03A0
    procedure SetCollidedExecRQFOVNl(Value: Single); // @addr $7D03B8
    function GetCollidedExecMMNoneNl: Boolean; // @addr $7D03D4
    procedure SetCollidedExecMMNoneNl(Value: Boolean); // @addr $7D03E4
    function GetUnCollidedExecRQFr: TXCollidedExecRQ; // @addr $7D03F4
    procedure SetUnCollidedExecRQFr(Value: TXCollidedExecRQ); // @addr $7D0404
    function GetUnCollidedExecRQFOVFr: Single; // @addr $7D0414
    procedure SetUnCollidedExecRQFOVFr(Value: Single); // @addr $7D042C
    function GetUnCollidedExecMMNoneFr: Boolean; // @addr $7D0448
    procedure SetUnCollidedExecMMNoneFr(Value: Boolean); // @addr $7D0458
    function GetUnCollidedExecRQTestAllFrontFr: Boolean; // @addr $7D0468
    procedure SetUnCollidedExecRQTestAllFrontFr(Value: Boolean); // @addr $7D0478
    function GetUnCollidedExecRQEn: TXCollidedExecRQ; // @addr $7D0488
    procedure SetUnCollidedExecRQEn(Value: TXCollidedExecRQ); // @addr $7D0498
    function GetUnCollidedExecRQFOVEn: Single; // @addr $7D04A8
    procedure SetUnCollidedExecRQFOVEn(Value: Single); // @addr $7D04C0
    function GetUnCollidedExecMMNoneEn: Boolean; // @addr $7D04DC
    procedure SetUnCollidedExecMMNoneEn(Value: Boolean); // @addr $7D04EC
    function GetUnCollidedExecRQNl: TXCollidedExecRQ; // @addr $7D04FC
    procedure SetUnCollidedExecRQNl(Value: TXCollidedExecRQ); // @addr $7D050C
    function GetUnCollidedExecRQFOVNl: Single; // @addr $7D051C
    procedure SetUnCollidedExecRQFOVNl(Value: Single); // @addr $7D0534
    function GetUnCollidedExecMMNoneNl: Boolean; // @addr $7D0550
    procedure SetUnCollidedExecMMNoneNl(Value: Boolean); // @addr $7D0560
    procedure SetCurrentFrame(Value: Integer); // @addr $7C773C
    procedure SetCurrentFrameBlend(Value: Integer); // @addr $7C775C
    procedure SetCurrentFrameDelta(Value: Single); // @addr $7C776C
    function GetCollisionExecAsFunc: Boolean; // @addr $7CE4FC
    procedure SetAnimationMode(Mode: TActorAnimationMode); // @addr $7C7794
    procedure SetCollisionRadius(r: Single); // @addr $7CDAF8
    function GetCollisionRadius: Single; // @addr $7CDACC
    procedure SetStateTargetPosition(const Value: TAffineVector); // @addr $7CA574
    function GetDepthUnderWater: Single; // @addr $7CE56C
    function GetFrameAnimationIndex: Integer; // @addr $7C7AA0
    function GetMaterialIndex: Integer; // @addr $7C7CD4
    function GetMaterialName: AnsiString; // @addr $7C7CA4
    procedure SaveToBinStream(Stream: TStream); // @addr $7C965C
    procedure DoPlayerProgress(const Times: TProgressTimes); // @addr $7C4CC8
    procedure SetStateMachineInterval(Interval: Integer); // @addr $7C3394
    procedure DeleteGameObjects; // @addr $7C39A0
    procedure SetRunProperties(Properties: TXProperties; Position: TAffineVector; Actor: TXActorProperty; Material: TXMaterialProperty; Scale: TXScaleProperty; DirectionUp: TXDirectionUpProperty; Dispersition: TXDispersitionProperty; AutoChildren: TXAutoChildrenProperty; Decal: TXDecalProperty); // @addr $7C6E28 @ida "void __userpurge $name(void *Self@<eax>, void *Properties@<edx>, const float *Position@<ecx>, void *Decal@<^0>, void *AutoChildren@<^4>, void *Dispersition@<^8>, void *DirectionUp@<^12>, void *Scale@<^16>, void *Material@<^20>, void *Actor@<^24>);"
    procedure SetPlayer(Player: TObject); // @addr $7C7300
    procedure SetLODActor(Value: TXLODActor); // @addr $7C76B8
    procedure SetLODIndex(Index: Integer); // @addr $7C76DC
    procedure SetMaterialIndex(Index: Integer); // @addr $7C7CE4
    procedure DoMaterialChanged; // @addr $7C7CF8
    procedure SetFrameAnimationName(const Name: AnsiString); // @addr $7C78B0
    procedure SetFrameAnimationIndex(Index: Integer; Force: Boolean); // @addr $7C7AB0
    procedure SwitchToFrameAnimation(const Name: AnsiString; Progress, ResetBlend: Boolean); overload; // @addr $7C804C
    procedure DirectExecuteStateByIndex(Index: Integer); // @addr $7CA374
    procedure DoSeasonChanged; // @addr $7CA8D8
    function GetRandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation; // @addr $7CBE88
    procedure PrepareChildrenDynamicUniforms; // @addr $7CE88C
    procedure OnLODActorChanged(Sender: TObject; Previous: TXLODActor); // @addr $7CFA9C
    function LoadFromBinStream(Stream: TStream): Boolean; // @addr $7C81A4
    procedure SetCollisionMaskProperty(Value: TXCollisionMaskProperty); // @addr $7C5D70
    procedure SetActorProperty(Value: TXActorProperty); // @addr $7C5368
    procedure SetMaterialProperty(Value: TXMaterialProperty); // @addr $7C5444
    procedure SetMoveProperty(Value: TXMoveProperty); // @addr $7C5E44
    procedure SetRotateProperty(Value: TXRotateProperty); // @addr $7C5EC8
    procedure SetSoundProperty(Value: TXSoundProperty); // @addr $7C5F54
    function GetSoundLibrary: TXSoundLibrary; // @addr $7CCE28
    procedure SetPFXProperty(Value: TXPFXProperty); // @addr $7C5FE8
    procedure SetFrameAnimationProperty(Value: TXFrameAnimationProperty); // @addr $7C6368
    procedure SetScaleProperty(Value: TXScaleProperty); // @addr $7C5594
    procedure SetAutoChildrenProperty(Value: TXAutoChildrenProperty); // @addr $7C5958
    procedure SetSelectionProperty(Value: TXSelectionProperty); // @addr $7C63F0
    procedure SetDecalProperty(Value: TXDecalProperty); // @addr $7C5C68
    procedure SetCollisionMeshProperty(Value: TXCollisionMeshProperty); // @addr $7C6464
    procedure SetProperty(Value: TXBaseProperty); // @addr $7C65A4
    procedure SetProperties(Properties: TXProperties); // @addr $7C7170
    procedure SetDirectProperties(Properties: TXProperties); // @addr $7C7180
    procedure SetMaterialName(const Name: AnsiString); // @addr $7C7CBC
    procedure OnDestroySpaceChild(Sender: TObject); // @addr $7CEF24
    function GetStateMachineLibrary: TXStateMachineLibrary; // @addr $7D0280
    procedure RequestPoolsChildrenByLODActor(Actor: TXLODActor); // @addr $7CEDEC
    procedure UnRequestPoolsChildrenByLODActor(Actor: TXLODActor); // @addr $7CEE34
    function GetOrCreateTrackPoint: TXTrackPoint; // @addr $7CFE74
    procedure SetStartFrame(Frame: Integer); // @addr $7C76FC
    procedure SetEndFrame(Frame: Integer); // @addr $7C771C
    function GetInitialized: Boolean; // @addr $7C32D4
    function GetPriority: Integer; // @addr $7C7E80
    procedure SetPositionIgnoreBV(Position: TAffineVector); // @addr $7CFD1C @ida "void __usercall $name(TXGameObject *Self@<eax>, const float *Position@<edx>);"
    procedure SetCurrentFramePosition(Value: Single); // @addr $7C80D8
    procedure SetStateTargetObject(Value: TObject); // @addr $7CA548
    procedure SetStateTargetPositionXZ(X, Z: Single); // @addr $7CA5C0
    procedure SetStateTargetAngleDir(Value: Single); // @addr $7CA610
    function GetCmds: TXCmds; // @addr $7C73D0
    procedure DirectStateMachineEvaluate; // @addr $7C4BBC
    function GetCollidedStateIndex: Integer; // @addr $7CE3FC
    function GetUncollidedStateIndex: Integer; // @addr $7CE47C
    function GetTileBlock: TXTileBlock; // @addr $7CE6A4
    procedure PrepareDynamicUniforms; // @addr $7CE7F4
    function OctreeRayCastIntersectChildren(const Origin, RayDirection: TVector; var Point, Normal: TVector): Boolean; // @addr $7CD1FC
    function GetAbsoluteTransformedFrameMatrix: TMatrix; // @addr $7D0210 @ida "void __usercall $name(TXGameObject *Self@<eax>, float *Result@<edx>);"
    function GetAutoPlateauTerrain: Boolean; // @addr $7CA870
    function GetAutoPlateauTerrainRadius: Single; // @addr $7CA8AC
    procedure DoPlateauTerrain(Notify: Boolean); // @addr $7CAA80
    procedure PositionChanged; // @addr $7C7F3C
    procedure DoFastFrameAnimationProgress(const Times: TProgressTimes); // @addr $7C4E98
    procedure DoFastFrmAnimProgressChildren(const Times: TProgressTimes); // @addr $7C4EA4
    procedure DoMovementProgress(const Times: TProgressTimes; AnimationMode: Boolean); // @addr $7C4EEC
    procedure DoChildProgress(const Times: TProgressTimes); // @addr $7C4DB0
    function GetChildGameObject(Index: Integer): TXGameObject; // @addr $7CCE00
    function FastAddNewGameObject(const ObjectName, RaceName: AnsiString): TXGameObject; // @addr $7C52E4
    function AddNewGameObject(const ObjectName, RaceName: AnsiString; Actor: TXActorProperty; Material: TXMaterialProperty; Scale: TXScaleProperty; DirectionUp: TXDirectionUpProperty; Dispersition: TXDispersitionProperty; AutoChildren: TXAutoChildrenProperty; Decal: TXDecalProperty): TXGameObject; // @addr $7C5238
    procedure SetupIdentityRecTransformation(var DynamicCount: Integer); // @addr $7CFDE0
    function GetLibMaterial: TOSWLibMaterial; // @addr $7CCF9C
    procedure DoSyncAnimation; // @addr $7CBFE4
    function CalcPath(const Start, Finish: TAffineVector; UseClear: Boolean; CurrentIndex, SkipCount, MaxWaveDepth: Integer): Integer; // @addr $7CFAFC
    function IsImpPoolRequested: Boolean; // @addr $7CE790
    function IsMeshPoolRequested: Boolean; // @addr $7CE7AC
    function IsRSLODPoolRequested: Boolean; // @addr $7CE7D0
    function RequestImpPool: TXRenderPoolItem; // @addr $7CE90C
    procedure UnrequestImpPool; // @addr $7CE98C
    function RequestMeshPool: TXRenderPoolItem; // @addr $7CE9C0
    procedure UnrequestMeshPool; // @addr $7CEB40
    function RequestRSLODPool: TXRenderShaderLODList; // @addr $7CEB60
    procedure UnRequestRSLODPool; // @addr $7CED14
    procedure DoFrameAnimationProgress(const Times: TProgressTimes); // @unbound
    procedure SetLODProxyActor(Value: TXLODProxyActor); // @unbound
    procedure SetCollisionInterface(Value: TXCollisionInterface); // @unbound
    procedure SetTrackPoint(Value: TXTrackPoint); // @unbound
    function GetPositionOnWorld: TPoint; // @unbound
    function VectorToWorldPoint(Value: TAffineVector): TPoint; // @unbound
    function GetLODIndex: Integer; // @unbound
    function GetCurrentFrameDelta: Single; // @unbound
    function GetFrameCount: Integer; // @unbound
    procedure SetBaseName(const Value: AnsiString); // @unbound
    procedure SetRaceName(const Value: AnsiString); // @unbound
    procedure SetPriority(Value: Integer); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SetAnimationController(Value: TXAnimationController); // @unbound
    function GetOnMaterialChanged: TNotifyEvent; // @unbound
    procedure SetOnMaterialChanged(const Value: TNotifyEvent); // @unbound
    function GetRandomOffsetFrameAnimationCycles: TXAnimationControllerSwitchAnimation; // @unbound
    procedure UseNoChildrenRecTransformation; // @unbound
    function GetTransformedFrameMatrix: TMatrix; // @unbound
    function DirectCalcPath(const Start, Finish: TAffineVector; UseClear: Boolean; CurrentIndex, SkipCount: Integer): Integer; // @unbound
    procedure SetAnimationCyclesList(Value: TXAnimationCyclesList); // @unbound
    procedure ApplyDynamicUniforms(var RCI: TRenderContextInfo); // @unbound
    procedure SetMaterialVariationIndex(Index: Integer); // @unbound
    function GetAbsoluteBoundingSphereRadius: Single; // @unbound
    {$IFDEF FPC}
    procedure SetStateTickScale(Scale: Integer);
    function TryFastThreadSafeAnimProgress(const Times: TProgressTimes; TimeFactor: Single): Boolean;
    function HasNoActiveBehavioursOrEffects: Boolean; inline;
    function TryDoProgressBehavioursThreadSafe(const Times: TProgressTimes; TimeFactor: Single): Boolean;
    function CanDeferAnimProgressToPool(const Times: TProgressTimes; TimeFactor: Single): Boolean;
    procedure RebuildMatricesThreadSafe(SpacePart: TOSWBaseSceneObject; const ParentAbsMat: TMatrix);
    function CanRunIsolatedSimTail: Boolean;
    procedure DoIsolatedMovementTail;
    {$IFNDEF LINUX}
    procedure ApplyPreparedMoveCoordinateChanged(const Prep: TMovePrepResult);
    procedure DoMovementProgressWithPrep(const Times: TProgressTimes; AnimationMode: Boolean; Prep: PMovePrepResult);
    function DoProgressWithPrep(const Times: TProgressTimes; Prep: PMovePrepResult): Byte;
    function DoPlayerProgressPhase1(const Times: TProgressTimes; TimeFactor: Single; Prep: PMovePrepResult): Byte;
    {$ELSE}
    function DoPlayerProgressPhase1(const Times: TProgressTimes): Boolean;
    {$ENDIF}
    procedure FinishPlayerProgressTailSerial(const Times: TProgressTimes);
    procedure FinishBehavioursEffectsSerial(const Times: TProgressTimes);
    {$ENDIF}
  end;

{$IFDEF FPC}
const
  SIMPOOL_TAIL_NONE            = 0;
  SIMPOOL_TAIL_ISOLATED_IDLE   = 1;
  SIMPOOL_TAIL_ACTIVE_ANIM_MAT = 2;
  SIMPOOL_TAIL_SPACE_BEHAV     = 3;
{$IFNDEF LINUX}
var
  gTerrainHeightGen: Cardinal = 0;
{$ENDIF}
{$ENDIF}

implementation

uses XSeasonType, XPlayer, XGroup, XProject, OSWCadencer, XDScriptMisc, OSWOpenGL, XObjectCollection, XLODActorLibrary, XCliff, XTerrainData, XHeightField, Math, XResource, XMaterialLibraryInterface, XDateTimeManager, OSWGeometryBB, OSWImposter, XPath, XWorld, XParticleFX, OSWCollection, XMisc, XShadowMap, OSWSound, OSWApplicationFileIO{$IFDEF FPC}, XObjectEffect, XBehaviours{$ENDIF}{$IFDEF CPUX86_64}, XScriptHandleTable{$ENDIF}{$IFDEF FAST_UNIT_RESPONSE_WIN64}, XRecordManager, XPortSettings, XScriptPerfTelemetry{$ENDIF};

function GameObjectToScriptReg(Obj: TObject): PtrInt; {$IFDEF FPC}inline;{$ENDIF}
begin
  {$IFDEF CPUX86_64}
  Result := ScriptObjToHandle(Obj);
  {$ELSE}
  Result := PtrInt(Obj);
  {$ENDIF}
end;

{$IFDEF FAST_UNIT_RESPONSE_WIN64}
var
  gLastSimTickTime: Double = -1.0;
  gSimTickUnitCount: Integer = 0;
  gSimWindowPeakUnits: Integer = 0;
  gSimWindowStartTime: Double = -1.0;

procedure WakeGameObjectStateMachineOnOrder(Obj: TXGameObject); inline;
var
  S: PPortSettings;
begin
  if (Obj = nil) or (not Obj.FActive) or (Obj.FObjectData = nil) or
     (Obj.FObjectData.FStateMachine = nil) or (not Obj.FObjectData.FStateMachine.FActive) then
    Exit;
  { Reset any script-requested tick scaling so new orders wake the object immediately }
  Obj.FStateTickScale := 1;
  Obj.FStateTickSkip := 255;
  if (Obj.FOwnerPlayer = nil) or (TXPlayer(Obj.FOwnerPlayer).FControlModeInt <> cmPlayer) then
    Exit;
  if (gProject = nil) or (gProject.FRecordManager = nil) or
     (gProject.FRecordManager.FGameMode <> rgmSingle) then
    Exit;
  S := GetPortSettings;
  if (S = nil) or S^.FastUnitResponse then
  begin
    if Obj.FStateInterval < 1.0 then
      Obj.FStateInterval := 1.0;
  end;
end;
{$ENDIF}

{$IFDEF FPC}
function FastCurrentIntervalFactor: Single; inline;
var
  Mgr: TXDateTimeManager;
  Spd, Norm: Single;
begin
  Mgr := ActiveManager;
  Spd := Mgr.FSpeedFactor;
  Norm := Mgr.FNormalSpeedFactor;
  if Spd = Norm then
    Result := 1.0
  else
  begin
    if Spd = 0 then Spd := 200.0;
    if Norm = 0 then Norm := 200.0;
    Result := Spd / Norm;
  end;
end;

{ Fast inline behaviours/effects progress: avoids virtual calls when empty and skips
  TXHighlightEffect which has an empty DoProgress body. }
procedure DoFastProgressBehavioursEffects(Obj: TXGameObject; const Times: TProgressTimes); inline;
var
  I, Cnt: Integer;
  Eff: TOSWObjectEffect;
begin
  if Obj.FBehaviours <> nil then
  begin
    Cnt := Obj.FBehaviours.FCount;
    if Cnt = 1 then
      TOSWBehaviour(Obj.FBehaviours.Items.List^[0]).DoProgress(Times)
    else if Cnt > 1 then
      Obj.FBehaviours.DoProgress(Times);
  end;
  if Obj.FEffects <> nil then
  begin
    Cnt := Obj.FEffects.FCount;
    if Cnt = 1 then
    begin
      Eff := TOSWObjectEffect(Obj.FEffects.Items.List^[0]);
      if Eff.ClassType <> TXHighlightEffect then
        Eff.DoProgress(Times);
    end
    else if Cnt > 1 then
    begin
      for I := Cnt - 1 downto 0 do
      begin
        Eff := TOSWObjectEffect(Obj.FEffects.Items.List^[I]);
        if Eff.ClassType <> TXHighlightEffect then
          Eff.DoProgress(Times);
      end;
    end;
  end;
end;
{$ENDIF}

var
  DefaultGameObject: TXGameObject = nil; // @addr $8FA5D4
  DefaultTrackPoint: TXTrackPoint = nil; // @addr $8FA5D8
  DefaultCollisionInterface: TXCollisionInterface = nil; // @addr $8FA5DC
  DefaultGameObjectMaterials: TOSWMaterialLibrary = nil; // @addr $8FA5E0
  DefaultGameObjectMaterial: TOSWLibMaterial = nil; // @addr $8FA5E4
  ChildActorProperty: TXActorProperty; // @addr $9051E8
  ChildMaterialProperty: TXMaterialProperty; // @addr $9051EC

{ @routine $7C32B8 TXGameObject_GetHierarchicalVisibility }
function TXGameObject.GetHierarchicalVisibility: Boolean;
begin
  if FVisible and not FActive then Result := FParent.GetHierarchicalVisibility
  else Result := FVisible;
end;
{ @end $7C32B8 }

{ @routine $7C32D4 TXGameObject_GetInitialized }
function TXGameObject.GetInitialized: Boolean;
begin
  Result := (FOwnerPlayer <> nil) and (FObjectData <> nil);
end;
{ @end $7C32D4 }

{ @routine $7C32EC TXGameObject_GetStateMachine }
function TXGameObject.GetStateMachine: TXStateMachine;
begin
  if GetStateMachineEnabled then
    Result := FObjectData.FStateMachine.FStateMachine
  else
    Result := nil;
end;
{ @end $7C32EC }

{ @routine $7C330C TXGameObject_GetStateMachineEnabled }
function TXGameObject.GetStateMachineEnabled: Boolean;
begin
  Result := (FObjectData.FStateMachine <> nil) and FObjectData.FStateMachine.FEnabled;
end;
{ @end $7C330C }

{ @routine $7C3328 TXGameObject_GetStateMachineActive }
function TXGameObject.GetStateMachineActive: Boolean;
begin
  Result := FObjectData.FStateMachine.FActive;
end;
{ @end $7C3328 }

{ @routine $7C3338 TXGameObject_SetStateMachineActive }
procedure TXGameObject.SetStateMachineActive(Active: Boolean);
begin
  if not FObjectData.GetPropertyStatic(FObjectData.FStateMachine) then
  begin
    FObjectData.FStateMachine.FActive := Active;
    if FActive and (FOwnerPlayer <> nil) then TXPlayer(FOwnerPlayer).UpdateGameObject(Self);
  end;
end;
{ @end $7C3338 }

{ @routine $7C3384 TXGameObject_GetStateMachineInterval }
function TXGameObject.GetStateMachineInterval: Integer;
begin
  Result := FObjectData.FStateMachine.FInterval;
end;
{ @end $7C3384 }

{ @routine $7C3394 TXGameObject_SetStateMachineInterval }
procedure TXGameObject.SetStateMachineInterval(Interval: Integer);
begin
  if not FObjectData.GetPropertyStatic(FObjectData.FStateMachine) then
  begin
    FObjectData.FStateMachine.FInterval := Interval;
    if FActive and (FOwnerPlayer <> nil) then TXPlayer(FOwnerPlayer).UpdateGameObject(Self);
  end;
end;
{ @end $7C3394 }

{ @routine $7C33E0 TXGameObject_SetStateMachineDirectInterval }
procedure TXGameObject.SetStateMachineDirectInterval(Interval: Integer);
begin
  if not FObjectData.GetPropertyStatic(FObjectData.FStateMachine) then
  begin
    FObjectData.FStateMachine.FInterval := Interval;
    if FActive and (FOwnerPlayer <> nil) then TXPlayer(FOwnerPlayer).SetUpdateSection(True);
  end;
end;
{ @end $7C33E0 }

{ @routine $7C342C TXGameObject_GetCurrentStateName }
function TXGameObject.GetCurrentStateName: AnsiString;
begin
  if GetStateMachineEnabled then Result := GetStateMachine.GetCurrentStateName else Result := '';
end;
{ @end $7C342C }

{ @routine $7C3458 TXGameObject_Create }
constructor TXGameObject.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ReCreate(nil);
end;
{ @end $7C3458 }

{ @routine $7C3498 TXGameObject_Destroy }
destructor TXGameObject.Destroy;
begin
  ReDestroy(False);
  inherited Destroy;
end;
{ @end $7C3498 }

{ @routine $7C34C8 TXGameObject_ReCreate }
procedure TXGameObject.ReCreate(AParent: TOSWBaseSceneObject);
begin
  if Assigned(AParent) then AParent.AddChild(Self);
  SetObjectsSorting(osNone);
  SetVisibilityCulling(vcNone);
  FScheduledDelay := -1;
  FScheduledState := 0;
  FCollisionIndex1 := -1;
  FCollisionIndex2 := -1;
  FActive := False;
  if FActor = nil then
  begin
    FActor := TXLODProxyActor(AddNewChild(TXLODProxyActor));
    FActor.FOnFrameChanged := FrameChanged;
    FActor.FOnEndFrameReached := EndFrameReached;
    FActor.FOnStartFrameReached := StartFrameReached;
    FActor.FOnMasterChanged := OnLODActorChanged;
    if Assigned(gProject) and Assigned(gProject.FCadencer) then
      FActor.SetProgress(gProject.FCadencer.GetProgressTimes);
  end;
  FOnHeightChanged := nil;
  OnAnimationEndFrame := nil;
  OnAnimationStartFrame := nil;
  FOwnerPlayer := nil;
  FGroup := nil;
  FStateTargetObject := nil;
  FLastCollisionOther := nil;
  FStateTargetPosition := NullVector;
  FSTArrowAngle := 0;
  FObjectData := nil;
  FMoveData := DefaultTrackPoint;
  FCollisionData := DefaultCollisionInterface;
  FAnimationController := TXAnimationController.Create;
  FAnimationController.SetGameObject(Self);
  FDecal := nil;
  FLocalUp := YVector;
  FLocalDirection := XVector;
  FCachedDirection := FLocalDirection;
  FDirectionCacheDirty := True;
  FOnStateFrameChanged := '';
  FOnStateEndFrameReached := '';
  FOnStateStartFrameReached := '';
  FOnStateFrameChangedIndex := -1;
  FOnStateEndFrameReachedIndex := -1;
  FOnStateStartFrameReachedIndex := -1;
  FStateInterval := 0;
  {$IFDEF FPC}
  FStateTickScale := 1;
  FStateTickSkip := 255;
  FSimPoolTailIdx := -1;
  FSimPoolPrepIdx := -1;
  FScriptHandleCache := 0;
  {$IFNDEF LINUX}
  FVisVel := NullVector;
  FVisVelTime := 0.0;
  FVisVelMaxDt := 0.0;
  {$ENDIF}
  {$ENDIF}
  FLastStateTime := 0;
  FPicked := False;
  FHeightCollisionCount := 0;
  FGroupValue := 0;
  FHeightUpdated := False;
  FCollisionEnterState := -1;
  FCollisionExitState := -1;
  FCollidedTag := 0;
  FUniqueID := 0;
  FRenderPool := nil;
  FShaderRenderPool := nil;
  DynamicUniforms := nil;
  FCollisionInertia := nil;
  FCollisionParticipation := False;
  FProgressSection := nil;
  FTagPathDataThread := 0;
  FGroundHeight := nil;
end;
{ @end $7C34C8 }

{ @routine $7C37B4 TXGameObject_ReDestroy }
procedure TXGameObject.ReDestroy(RemoveFromParent: Boolean);
{$IFDEF CPUX86_64}
var
  I: Integer;
{$ENDIF}
begin
  if Assigned(FCollisionData.World) then TXWorld(FCollisionData.World).PathDataThreadRemove(FCollisionData);
  DeleteGameObjects;
  if Assigned(FObjectData) and GetStateMachineEnabled and GetStateMachineActive and
    (Length(FObjectData.FStateMachine.FDestroyStateName) > 0) then
    ExecuteState(FObjectData.FStateMachine.FDestroyStateName);
  {$IFDEF CPUX86_64}
  if GetBehavioursStored then
    for I := Behaviours.FCount - 1 downto 0 do
      ScriptUnregisterObj(Behaviours.GetItems(I));
  if GetEffectsStored then
    for I := Effects.FCount - 1 downto 0 do
      ScriptUnregisterObj(Effects.GetItems(I));
  if Assigned(FDecal) then ScriptUnregisterObj(FDecal);
  if Assigned(FObjectData) and (GetStateMachine <> nil) then ScriptUnregisterObj(GetStateMachine);
  ScriptUnregisterObj(Self);
  {$ENDIF}
  if Assigned(FObjectData) then
  begin
    SetCollidedStateName('');
    SetUncollidedStateName('');
  end;
  if FSpatialData is TXSpaceChild then OnDestroySpaceChild(FSpatialData);
  if not FActive then UnRequestPools;
  if Assigned(FDecal) then
  begin
    if gProject.GetDecalManager <> nil then TXDecalManager(gProject.GetDecalManager).DeleteDecalAndFree(FDecal)
    else FDecal.Destroy;
    FDecal := nil;
  end;
  if Assigned(FOwnerPlayer) and FActive then TXPlayer(FOwnerPlayer).RemoveGameObject(Self);
  FOwnerPlayer := nil;
  if FMoveData <> DefaultTrackPoint then
  begin
    FMoveData.Destroy;
    FMoveData := DefaultTrackPoint;
  end;
  if FCollisionData <> DefaultCollisionInterface then
  begin
    FCollisionData.Destroy;
    FCollisionData := DefaultCollisionInterface;
  end;
  if Assigned(FObjectData) then
  begin
    FObjectData.Destroy;
    FObjectData := nil;
  end;
  if Assigned(FAnimationController) then
  begin
    FAnimationController.Destroy;
    FAnimationController := nil;
  end;
  if Assigned(DynamicUniforms) then
  begin
    DynamicUniforms.Destroy;
    DynamicUniforms := nil;
  end;
  if Assigned(FCollisionInertia) then
  begin
    FCollisionInertia.Destroy;
    FCollisionInertia := nil;
  end;
  FCollisionParticipation := False;
  if RemoveFromParent and Assigned(FParent) then FParent.Remove(Self, False);
end;
{ @end $7C37B4 }

{ @routine $7C39A0 TXGameObject_DeleteGameObjects }
procedure TXGameObject.DeleteGameObjects;
var
  I: Integer;
begin
  for I := GetCount - 1 downto 0 do
    if Get(I) <> FActor then Get(I).Destroy;
end;
{ @end $7C39A0 }

{ @routine $7C39E0 TXGameObject_Assign }
procedure TXGameObject.Assign(Source: TPersistent);
begin
  if Source is TXGameObject then
    with TXGameObject(Source) do
    begin
      Self.FActive := FActive;
      Self.SetPlayer(FOwnerPlayer);
      Self.SetRunProperties(FObjectData, FPosition.GetAsAffineVector, nil, nil, nil, nil, nil, nil, nil);
      Self.FActor.Assign(FActor);
      Self.FActor.FOnFrameChanged := Self.FrameChanged;
      Self.FActor.FOnEndFrameReached := Self.EndFrameReached;
      Self.FActor.FOnStartFrameReached := Self.StartFrameReached;
      Self.FStateTargetObject := FStateTargetObject;
      Self.FLastCollisionOther := FLastCollisionOther;
      Self.FStateTargetPosition := FStateTargetPosition;
      Self.FSTArrowAngle := FSTArrowAngle;
      if FMoveData <> DefaultTrackPoint then
      begin
        if Self.FMoveData = DefaultTrackPoint then Self.FMoveData := TXTrackPoint.Create(Self);
        Self.FMoveData.Assign(FMoveData);
      end
      else if Self.FMoveData <> DefaultTrackPoint then
      begin
        Self.FMoveData.Destroy;
        Self.FMoveData := DefaultTrackPoint;
      end;
      if FCollisionData <> DefaultCollisionInterface then
      begin
        if Self.FCollisionData = DefaultCollisionInterface then Self.FCollisionData := TXCollisionInterface.Create;
        Self.FCollisionData.Assign(FCollisionData);
      end
      else if Self.FCollisionData <> DefaultCollisionInterface then
      begin
        Self.FCollisionData.Destroy;
        Self.FCollisionData := DefaultCollisionInterface;
      end;
      Self.FAnimationController.Assign(FAnimationController);
      Self.FAnimationController.SetGameObject(Self);
      Self.FAnimationController.CycleList := Self.GetAnimationCyclesList;
      Self.FLocalUp := FLocalUp;
      Self.FLocalDirection := FLocalDirection;
      Self.FCachedDirection := FCachedDirection;
      Self.FDirectionCacheDirty := FDirectionCacheDirty;
      Self.FOnHeightChanged := nil;
      Self.OnAnimationEndFrame := nil;
      Self.OnAnimationStartFrame := nil;
      Self.FOnStateFrameChanged := FOnStateFrameChanged;
      Self.FOnStateEndFrameReached := FOnStateEndFrameReached;
      Self.FOnStateStartFrameReached := FOnStateStartFrameReached;
      Self.FOnStateFrameChangedIndex := FOnStateFrameChangedIndex;
      Self.FOnStateEndFrameReachedIndex := FOnStateEndFrameReachedIndex;
      Self.FOnStateStartFrameReachedIndex := FOnStateStartFrameReachedIndex;
      Self.FStateInterval := FStateInterval;
      Self.FLastStateTime := FLastStateTime;
      Self.FPicked := FPicked;
      Self.FHeightCollisionCount := FHeightCollisionCount;
      Self.FGroupValue := FGroupValue;
      Self.FUp.Assign(FUp);
      Self.FDirection.Assign(FDirection);
      Self.FScale.Assign(FScale);
      Self.FCollisionEnterState := FCollisionEnterState;
      Self.FCollisionExitState := FCollisionExitState;
      Self.FCollidedTag := FCollidedTag;
      Self.FRenderPool := FRenderPool;
      Self.FShaderRenderPool := FShaderRenderPool;
      if Self.DynamicUniforms <> nil then Self.DynamicUniforms.Assign(DynamicUniforms);
      Self.SetCollisionInertiaEnabled(FCollisionParticipation);
      if Self.FCollisionInertia <> nil then Self.FCollisionInertia.Assign(FCollisionInertia);
      Self.FGroundHeight := FGroundHeight;
    end;
end;
{ @end $7C39E0 }

{ @routine $7C3DC0 TXGameObject_RenderDeferred }
procedure TXGameObject.RenderDeferred(var RCI: TRenderContextInfo);
var
  Distance2: Single;
  ShaderID, I: Integer;
  SavedActor: TXLODActor;
  UseShader, MaterialApplied: Boolean;
  Root: TXGameObject;
  SceneParent: TOSWBaseSceneObject;
  NearPool, FarPool: TXRenderPoolItem;
  ShaderPool: TXRenderShaderLODList;
  Light: TXLightShader;
  LOD: TXShaderLOD;
  Shader: TXCustomShader;
  Times: TProgressTimes;
begin
  if FActive then
  begin
    Root := Self;
    SceneParent := FParent;
    FarPool := TXSpaceChild(FSpatialData).FFarRenderGroup;
    NearPool := TXSpaceChild(FSpatialData).FNearRenderGroup;
    ShaderPool := TXSpaceChild(FSpatialData).FRenderCallbacks;
  end
  else
  begin
    Root := GetRootParent;
    SceneParent := Root.FParent;
    FarPool := nil;
    NearPool := FRenderPool;
    ShaderPool := TXRenderShaderLODList(FShaderRenderPool);
  end;
  Light := TXShadowMap(SceneParent.FParent).LightShader;
  UseShader := Light.Enabled and Light.GetGLSLSupport;
  Distance2 := VectorDistance2(RCI.CameraPosition, AbsolutePositionAsAddress^);
  if (FarPool <> nil) and not RCI.IgnoreMaterials and (Distance2 >= FarPool.MinDist2) then
  begin
    if UseShader then
    begin
      Light.PrepareShaderByID(-7);
      RCI.States.ApplyShader(Light, @RCI, Self);
    end;
    TImposter(FarPool.Mesh).RenderOnce(RCI, AbsolutePositionAsAddress^,
      VectorSubtract(RCI.CameraPosition, AbsolutePositionAsAddress^), FScale.MaxXYZ);
    if UseShader then RCI.States.UnApplyShader(Light, @RCI);
  end
  else if (NearPool <> nil) and ((not RCI.IgnoreMaterials and (Distance2 >= NearPool.MinDist2)) or
          (RCI.IgnoreMaterials and (Distance2 >= NearPool.MinDistIM2))) then
  begin
    if (not RCI.IgnoreMaterials and (Distance2 < NearPool.MaxDist2)) or
       (RCI.IgnoreMaterials and (Distance2 < NearPool.MaxDistIM2)) then
    begin
      if UseShader then
      begin
        Light.PrepareShaderByID(-7);
        RCI.States.ApplyShader(Light, @RCI, Self);
      end;
      TOSWLibMaterial(NearPool.Material).Apply(RCI);
      TXLODActor(NearPool.Mesh).MeshObjectsLibrary.ClearEffects;
      TXLODActor(NearPool.Mesh).BeginPoolRenderDrawArrays(RCI, 1);
      with FActor do
      begin
        if not RCI.IgnoreMaterials then
        begin
          FMasterObject.SqrDistanceToCamera := Distance2;
          FPreviousLOD := FMasterObject.GetActor(FLOD).GetLODIndexMeshPoolByDistance(Distance2);
        end
        else
        begin
          FMasterObject.SqrDistanceToCamera := FMasterObject.MeshPoolMinDist2;
          FPreviousLOD := FMasterObject.GetActor(FLOD).GetLODIndexMeshPoolByDistance(FMasterObject.MeshPoolMinDist2);
        end;
        SavedActor := FMasterObject;
        if not FActive then DoSyncAnimation;
        SetFieldsToLODActor;
        if (FProgressTimes.NewTime > FLastProgressTime) and (FActive or (FObjectData.FFrameAnimation.FMode = fasoAnimation)) then
        begin
          FMasterObject.DoProgressFrameAnimation(FProgressTimes);
          FLastProgressTime := FProgressTimes.NewTime;
        end;
        if SavedActor = FMasterObject then
          if Self.GetEffectsStored then
          begin
            Self.Effects.RenderPreEffectsDrawArrays(RCI);
            FMasterObject.DoPoolRenderDrawArrays(RCI, Self.AbsoluteMatrixAsAddress^);
            Self.Effects.RenderPostEffectsDrawArrays(RCI);
          end
          else FMasterObject.DoPoolRenderDrawArrays(RCI, Self.AbsoluteMatrixAsAddress^);
        GetFieldsFromLODActor;
      end;
      TXLODActor(NearPool.Mesh).MeshObjectsLibrary.DoApplyEffects(RCI);
      TXLODActor(NearPool.Mesh).EndPoolRenderDrawArrays(RCI);
      TXLODActor(NearPool.Mesh).MeshObjectsLibrary.DoUnApplyEffects(RCI);
      TOSWLibMaterial(NearPool.Material).UnApply(RCI);
      if UseShader then RCI.States.UnApplyShader(Light, @RCI);
    end;
  end
  else if ShaderPool <> nil then
  begin
    if not RCI.IgnoreMaterials then LOD := ShaderPool.GetShaderLODByDist(Distance2)
    else LOD := ShaderPool.GetShaderLODByDistIM(Distance2);
    if LOD <> nil then
    begin
      if RCI.IgnoreMaterials then
      begin
        if LOD.NoRenderInIMMode then Shader := nil
        else
        begin
          ShaderID := LOD.ShaderIDIM;
          Shader := Light.GetShaderByID(ShaderID);
        end;
      end
      else
      begin
        ShaderID := LOD.ShaderID;
        Shader := Light.GetShaderByID(ShaderID);
      end;
      if UseShader then
      begin
        if Shader <> nil then
        begin
          Light.PrepareShaderByID(ShaderID);
          RCI.States.ApplyShader(Light, @RCI, Self);
        end
        else
        begin
          Light.PrepareShaderByID(-7);
          RCI.States.ApplyShader(Light, @RCI, Self);
        end;
      end;
      RCI.CurrentLibMaterial := ShaderPool.LibMaterial;
      if RCI.CurrentLibMaterial <> nil then
        if RCI.IgnoreMaterials then
        begin
          if (TOSWLibMaterial(RCI.CurrentLibMaterial).Material.BlendingMode = bmAlphaTest50) or
             (TOSWLibMaterial(RCI.CurrentLibMaterial).Material.BlendingMode = bmAlphaTest100) then
          begin
            MaterialApplied := True;
            TOSWLibMaterial(RCI.CurrentLibMaterial).Apply(RCI);
          end
          else
          begin
            MaterialApplied := False;
            RCI.States.UnSetGLState(stAlphaTest);
          end;
        end
        else
        begin
          MaterialApplied := True;
          TOSWLibMaterial(RCI.CurrentLibMaterial).Apply(RCI);
          if stagMultiTextured in RCI.States.ShaderOptions then TOSWLibMaterial(RCI.CurrentLibMaterial).FShaderTextures.Apply(RCI);
        end
      else MaterialApplied := False;
      if not FActive then
      begin
        Times := TOSWCadencer(Scene.Cadencer).GetProgressTimes;
        if Times.NewTime > FLastStateTime then
        begin
          {$IFDEF FPC}
          DoFastProgressBehavioursEffects(Self, Times);
          {$ELSE}
          DoProgressBehavioursEffects(Times);
          {$ENDIF}
          FLastStateTime := Times.NewTime;
        end;
        DoSyncAnimation;
      end;
      glPushMatrix;
      glMultMatrixf(AbsoluteMatrixAsAddress);
      if (DynamicUniforms <> nil) and (stagDynamicUniforms in RCI.States.ShaderOptions) then
        TXLightShader(RCI.States.AppliedShader).ActiveShader.ApplyDynamicUniforms(DynamicUniforms);
      if GetEffectsStored then Effects.RenderPreEffectsImmediate(Scene.CurrentBuffer, RCI);
      if osIgnoreDepthBuffer in ObjectStyle then RCI.States.UnSetGLState(stDepthTest);
      FActor.DoRender(RCI, Distance2);
      if osIgnoreDepthBuffer in ObjectStyle then RCI.States.SetGLState(stDepthTest);
      if osDoesTemperWithColorsOrFaceWinding in ObjectStyle then RCI.States.ResetAll;
      if GetEffectsStored then Effects.RenderPostEffectsImmediate(Scene.CurrentBuffer, RCI);
      glPopMatrix;
      if MaterialApplied then
      begin
        if stagMultiTextured in RCI.States.ShaderOptions then TOSWLibMaterial(RCI.CurrentLibMaterial).FShaderTextures.UnApply(RCI);
        TOSWLibMaterial(RCI.CurrentLibMaterial).UnApply(RCI);
      end;
      RCI.CurrentLibMaterial := nil;
      if UseShader then RCI.States.UnApplyShader(Light, @RCI);
      if (GetCount <= 1) or (Assigned(ShaderPool) and
          ((Distance2 >= ShaderPool.ShaderLODs.ChildPoolMax2) or
           (ShaderPool.ShaderLODs.ChildPooled = poNone))) then Exit;
      for I := 1 to GetCount - 1 do Get(I).RenderDeferred(RCI);
    end;
  end;
end;
{ @end $7C3DC0 }

{ @routine $7C4478 TXGameObject_DoRender }
procedure TXGameObject.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  Space: TXSpaceChild;
begin
  if RenderSelf and FActive then
  begin
    Space := TXSpaceChild(FSpatialData);
    if (DynamicUniforms <> nil) and (stagDynamicUniforms in RCI.States.ShaderOptions) then
      TXLightShader(RCI.States.AppliedShader).ActiveShader.ApplyDynamicUniforms(DynamicUniforms);
    FActor.DoRender(RCI, Space.FViewDistance);
    if (GetCount > 1) and (RenderChildren and
      not ((Space.FRenderCallbacks <> nil) and
        ((Space.FViewDistance >= Space.FRenderCallbacks.ShaderLODs.ChildPoolMax2) or
         (Space.FRenderCallbacks.ShaderLODs.ChildPooled = poNone)))) then
      RequestRenderChildren(RCI);
  end;
end;
{ @end $7C4478 }

{ @routine $7C4520 TXGameObject_RequestRenderVisibility }
procedure TXGameObject.RequestRenderVisibility(var RCI: TRenderContextInfo; var RenderSelf, RenderChildren: Boolean);
var
  Bounds: TAABB;
begin
  if RCI.VisibilityCulling in [vcObjectBased, vcHierarchical] then
  begin
    if RCI.VisibilityCulling = vcObjectBased then
    begin
      RenderSelf := (osNoVisibilityCulling in ObjectStyle) or IsVolumeClipped1(AbsolutePositionAsAddress^, BoundingSphereRadius, RCI.Frustum);
      RenderChildren := GetCount > 1;
    end
    else
    begin
      Bounds := AxisAlignedBoundingBox;
      RenderSelf := (osNoVisibilityCulling in ObjectStyle) or IsVolumeClipped1(Bounds.Min, Bounds.Max, RCI.Frustum);
      RenderChildren := RenderSelf and (GetCount > 1);
    end;
  end
  else
  begin
    RenderSelf := True;
    RenderChildren := GetCount > 1;
  end;
end;
{ @end $7C4520 }

{ @routine $7C45E4 TXGameObject_RequestRenderChild }
function TXGameObject.RequestRenderChild(var RCI: TRenderContextInfo): Integer;
var
  DistanceSquared: Single;
begin
  Result := -1;
  if (FRenderPool <> nil) or (FShaderRenderPool <> nil) then
  begin
    DistanceSquared := VectorDistance2(RCI.CameraPosition, AbsolutePositionAsAddress^);
    if RCI.IgnoreMaterials then
    begin
      if (FRenderPool <> nil) and (DistanceSquared >= FRenderPool.MinDistIM2) then
      begin
        if DistanceSquared < FRenderPool.MaxDistIM2 then FRenderPool.Objects.Add(Self);
      end
      else
      begin
        if TXRenderShaderLODList(FShaderRenderPool) <> nil then Result := TXRenderShaderLODList(FShaderRenderPool).AddIM(DistanceSquared, Self);
      end;
    end
    else
    begin
      if (FRenderPool <> nil) and (DistanceSquared >= FRenderPool.MinDist2) then
      begin
        if DistanceSquared < FRenderPool.MaxDist2 then FRenderPool.Objects.Add(Self);
      end
      else
      begin
        if TXRenderShaderLODList(FShaderRenderPool) <> nil then Result := TXRenderShaderLODList(FShaderRenderPool).AddNormal(DistanceSquared, Self);
      end;
    end;
  end;
end;
{ @end $7C45E4 }

{ @routine $7C46B8 TXGameObject_RequestRenderChildren }
procedure TXGameObject.RequestRenderChildren(var RCI: TRenderContextInfo);
var
  PreviousCulling: TOSWVisibilityCulling;
  RenderSelf, RenderChildren: Boolean;
  I, Last: Integer;
  Child: TXGameObject;
  RenderIndex: Integer;
begin
  PreviousCulling := RCI.VisibilityCulling;
  if FVisibilityCulling <> vcInherited then RCI.VisibilityCulling := FVisibilityCulling;
  Last := GetCount - 1;
  for I := 1 to Last do
  begin
    Child := TXGameObject(FChildren.List^[I]);
    if Child.FVisible then
    begin
      Child.RequestRenderVisibility(RCI, RenderSelf, RenderChildren);
      if RenderSelf then
        if GetEffectsStored then
        begin
          if Effects.RequestPreEffects(Scene.CurrentBuffer, RCI) then
          begin
            RenderIndex := Child.RequestRenderChild(RCI);
            {$IFNDEF UTILITY}
            if (RenderIndex <> -1) and RenderChildren then
              Child.RequestRenderChildren(RCI);
            {$ENDIF}
          end;
        end
        else
        begin
          RenderIndex := Child.RequestRenderChild(RCI);
          {$IFNDEF UTILITY}
          if (RenderIndex <> -1) and RenderChildren then
            Child.RequestRenderChildren(RCI);
          {$ENDIF}
        end;
    end;
  end;
  RCI.VisibilityCulling := PreviousCulling;
end;
{ @end $7C46B8 }

{ @routine $7C4798 TXGameObject_DoRenderMatPool }
procedure TXGameObject.DoRenderMatPool(var RCI: TRenderContextInfo);
var
  Times: TProgressTimes;
begin
  if not FActive then
  begin
    Times := TOSWCadencer(Scene.Cadencer).GetProgressTimes;
    if Times.NewTime > FLastStateTime then
    begin
      {$IFDEF FPC}
      DoFastProgressBehavioursEffects(Self, Times);
      {$ELSE}
      DoProgressBehavioursEffects(Times);
      {$ENDIF}
      FLastStateTime := Times.NewTime;
    end;
    DoSyncAnimation;
  end;
  glPushMatrix;
  glMultMatrixf(AbsoluteMatrixAsAddress);
  if (DynamicUniforms <> nil) and (stagDynamicUniforms in RCI.States.ShaderOptions) then
    TXLightShader(RCI.States.AppliedShader).ActiveShader.ApplyDynamicUniforms(DynamicUniforms);
  if GetEffectsStored then
  begin
    Effects.RenderPreEffectsImmediate(Scene.CurrentBuffer, RCI);
    FActor.DoRender(RCI, VectorDistance2(RCI.CameraPosition, AbsolutePositionAsAddress^));
    Effects.RenderPostEffectsImmediate(Scene.CurrentBuffer, RCI);
  end
  else
    FActor.DoRender(RCI, VectorDistance2(RCI.CameraPosition, AbsolutePositionAsAddress^));
  glPopMatrix;
end;
{ @end $7C4798 }

{$IFDEF FPC}
procedure TXGameObject.SyncInactiveForMatPool(const Times: TProgressTimes);
begin
  if not FActive then
  begin
    if Times.NewTime > FLastStateTime then
    begin
      DoFastProgressBehavioursEffects(Self, Times);
      FLastStateTime := Times.NewTime;
    end;
    DoSyncAnimation;
  end;
end;

{$IFNDEF LINUX}
procedure TXGameObject.UpdateVisualExtrapolationVelocity(OldX, OldY, OldZ: Single; const OldTime, NewTime: Double); inline;
var
  Dt, InvDt, DX, DY, DZ, D2, MaxDt: Single;
begin
  if (FMoveData = DefaultTrackPoint) or (FMoveData.FMode = mmNone) then
  begin
    FVisVelMaxDt := 0.0;
    Exit;
  end;
  Dt := NewTime - OldTime;
  if (Dt >= 0.004) and (Dt <= 0.25) then
  begin
    DX := FPosition.FCoords[0] - OldX;
    DY := FPosition.FCoords[1] - OldY;
    DZ := FPosition.FCoords[2] - OldZ;
    D2 := DX * DX + DY * DY + DZ * DZ;
    if (D2 > 1e-7) and (D2 < 4.0) then
    begin
      InvDt := 1.0 / Dt;
      FVisVel[0] := DX * InvDt;
      FVisVel[1] := DY * InvDt;
      FVisVel[2] := DZ * InvDt;
      FVisVelTime := NewTime;
      MaxDt := Dt * 0.90;
      if MaxDt > 0.075 then
        MaxDt := 0.075;
      FVisVelMaxDt := MaxDt;
      Exit;
    end;
  end;
  FVisVelMaxDt := 0.0;
end;
{$ENDIF}
{$ENDIF}

{ @routine $7C48B4 TXGameObject_DoRenderMeshPool }
procedure TXGameObject.DoRenderMeshPool(var RCI: TRenderContextInfo; Distance2: Single);
var
  SavedActor: TXLODActor;
  Material: TOSWLibMaterial;
  I: Integer;
  Child: TXGameObject;
begin
  with FActor do
  begin
    if not RCI.IgnoreMaterials then
    begin
      FMasterObject.SqrDistanceToCamera := Distance2;
      FPreviousLOD := FMasterObject.GetActor(FLOD).GetLODIndexMeshPoolByDistance(Distance2);
    end
    else
    begin
      if (FMasterObject.Tag = 300) and (Distance2 > FMasterObject.FTagFloat) then Exit;
      FMasterObject.SqrDistanceToCamera := FMasterObject.MeshPoolMinDist2;
      FPreviousLOD := FMasterObject.GetActor(FLOD).GetLODIndexMeshPoolByDistance(FMasterObject.MeshPoolMinDist2);
    end;
    SavedActor := FMasterObject;
    if not FActive then DoSyncAnimation;
    SetFieldsToLODActor;
    if (FProgressTimes.NewTime > FLastProgressTime) and (FActive or (FObjectData.FFrameAnimation.FMode = fasoAnimation)) then
    begin
      FMasterObject.DoProgressFrameAnimation(FProgressTimes);
      FLastProgressTime := FProgressTimes.NewTime;
    end;
    if SavedActor = FMasterObject then
    begin
      if Self.GetEffectsStored then
      begin
        Self.Effects.RenderPreEffectsDrawArrays(RCI);
        FMasterObject.DoPoolRenderDrawArrays(RCI, Self.AbsoluteMatrixAsAddress^);
        Self.Effects.RenderPostEffectsDrawArrays(RCI);
      end
      else FMasterObject.DoPoolRenderDrawArrays(RCI, Self.AbsoluteMatrixAsAddress^);
    end;
    GetFieldsFromLODActor;
  end;
  if FActive and (Distance2 < FActor.FMasterObject.MeshChildPoolMaxDist2) and (FActor.FMasterObject.MeshChildPooled <> poNone) then
  begin
    Material := GetLibMaterial;
    if not RCI.IgnoreMaterials then
    begin
      for I := 1 to GetCount - 1 do
      begin
        Child := TXGameObject(Get(I));
        if Child.FVisible and (Child.FRenderPool <> nil) and (Distance2 >= Child.FRenderPool.MinDist2) and (Distance2 < Child.FRenderPool.MaxDist2) then
          if Child.FRenderPool.Material = Material then Child.DoRenderMeshPool(RCI, Distance2)
          else if FActor.FMasterObject.MeshChildPooled = poFull then Child.FRenderPool.Objects.Add(Child);
      end;
    end
    else
    begin
      for I := 1 to GetCount - 1 do
      begin
        Child := TXGameObject(Get(I));
        if Child.FVisible and (Child.FRenderPool <> nil) and (Distance2 < Child.FRenderPool.MaxDistIM2) then
          if Child.FRenderPool.Material = Material then Child.DoRenderMeshPool(RCI, Distance2)
          else if FActor.FMasterObject.MeshChildPooled = poFull then Child.FRenderPool.Objects.Add(Child);
      end;
    end;
  end;
  vMeshPoolRenderCount := vMeshPoolRenderCount + 1;
end;
{ @end $7C48B4 }

{ @routine $7C4BA4 TXGameObject_StateMachineEvaluate }
procedure TXGameObject.StateMachineEvaluate;
var
  Machine: TXStateMachine;
begin
  Machine := FObjectData.FStateMachine.FStateMachine;
  Machine.FTagObjectByStateMachine := PtrInt(Self);
  Machine.Evaluate;
end;
{ @end $7C4BA4 }

{ @routine $7C4BBC TXGameObject_DirectStateMachineEvaluate }
procedure TXGameObject.DirectStateMachineEvaluate;
begin
  with FObjectData.FStateMachine.FStateMachine do
  begin
    FTagObjectByStateMachine := PtrInt(Self);
    DirectEvaluate;
  end;
end;
{ @end $7C4BBC }

{ @routine $7C4BD4 TXGameObject_DoProgress }
procedure TXGameObject.DoProgress(const Times: TProgressTimes);
var
  Fraction: Single;
  {$IFDEF FPC}
  SMProp: TXStateMachineProperty;
  Machine: TXStateMachine;
  Interval: Integer;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  OldX, OldY, OldZ: Single;
  OldStateTime: Double;
  {$ENDIF}
  {$IFNDEF LINUX}
  SubT0, SubT1: Int64;
  {$ENDIF}
  {$ENDIF}
begin
  if FActive and (Times.NewTime > FLastStateTime) then
  begin
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    if gScriptPerfCaptureActive then
      ScriptPerfRecordSimUnitCounters(1, 0, 0, 0, 0);
    {$ENDIF}
    SMProp := FObjectData.FStateMachine;
    if SMProp.FActive and (SMProp.FProgressOption <> smpoNever) then
    begin
      Interval := SMProp.FInterval;
      if Interval > 0 then
        FStateInterval := FastCurrentIntervalFactor * (Times.DeltaTime * 1000) / Interval + FStateInterval;
      if FStateInterval > 1 then
      begin
        if FStateInterval > 1000 then
          Fraction := 0
        else
          Fraction := Frac(FStateInterval);
        Machine := SMProp.FStateMachine;
        Machine.FTagObjectByStateMachine := PtrInt(Self);
        {$IFNDEF LINUX}
        if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
        {$ENDIF}
        if Machine.FCurrentState <> nil then
          Machine.Evaluate;
        {$IFNDEF LINUX}
        if gScriptPerfCaptureActive then
        begin
          SubT1 := ScriptPerfNowTicks;
          ScriptPerfRecordSimSub(SIM_SUB_UNIT_STATEMACHINE, SubT1 - SubT0);
        end;
        {$ENDIF}
        FStateInterval := Fraction;
      end;
    end;
    FHeightUpdated := False;
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    OldX := FPosition.FCoords[0];
    OldY := FPosition.FCoords[1];
    OldZ := FPosition.FCoords[2];
    OldStateTime := FLastStateTime;
    {$ENDIF}
    {$IFNDEF LINUX}
    if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
    {$ENDIF}
    DoMovementProgress(Times, False);
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    UpdateVisualExtrapolationVelocity(OldX, OldY, OldZ, OldStateTime, Times.NewTime);
    {$ENDIF}
    {$IFNDEF LINUX}
    if gScriptPerfCaptureActive then
    begin
      SubT1 := ScriptPerfNowTicks;
      ScriptPerfRecordSimSub(SIM_SUB_UNIT_MOVEMENT, SubT1 - SubT0);
    end;
    if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
    {$ENDIF}
    DoFastProgressBehavioursEffects(Self, Times);
    {$IFNDEF LINUX}
    if gScriptPerfCaptureActive then
    begin
      SubT1 := ScriptPerfNowTicks;
      ScriptPerfRecordSimSub(SIM_SUB_UNIT_ANIM_BEHAV, SubT1 - SubT0);
    end;
    {$ENDIF}
    FLastStateTime := Times.NewTime;
    {$ELSE}
    with FObjectData.FStateMachine do
      if FActive and (FProgressOption <> smpoNever) then
      begin
        FStateInterval := ActiveManager.GetCurrentIntervalFactor * (Times.DeltaTime * 1000) /
          GetStateMachineInterval + FStateInterval;
        if FStateInterval > 1 then
        begin
          Fraction := Frac(FStateInterval);
          DoStateMachineProgress(Times);
          FStateInterval := Fraction;
        end;
      end;
    FHeightUpdated := False;
    DoMovementProgress(Times, False);
    DoProgressBehavioursEffects(Times);
    FLastStateTime := Times.NewTime;
    {$ENDIF}
  end;
  FActor.DoProgress(Times);
end;
{ @end $7C4BD4 }

{$IFDEF FPC}
procedure TXGameObject.SetStateTickScale(Scale: Integer);
begin
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  if gSimDecoupleBlocked or (Scale <= 1) then
  begin
    FStateTickScale := 1;
    FStateTickSkip := 255;
    Exit;
  end;
  {$ELSE}
  if Scale <= 1 then
  begin
    FStateTickScale := 1;
    FStateTickSkip := 255;
    Exit;
  end;
  {$ENDIF}
  if Scale > 8 then
    Scale := 8;
  if FStateTickScale <> Byte(Scale) then
  begin
    FStateTickScale := Byte(Scale);
    FStateTickSkip := 255;
  end;
end;

function TXGameObject.TryFastThreadSafeAnimProgress(const Times: TProgressTimes; TimeFactor: Single): Boolean;
var
  Proxy: TXLODProxyActor;
  Master: TXLODActor;
  Col: TXLODActorCollection;
  CurItem: TXLODActorItem;
  AnimMeshes: TMeshObjectList;
  StartF, EndF, CurF, IntervalVal, FrameCnt, Steps, Span, NewTrans: Integer;
  AnimDelta: Double;
  NewDelta, Remainder: Single;
  M, MEnd: TMethod;
  StdEvt: TNotifyEvent;
begin
  Result := False;
  Proxy := FActor;
  if Proxy = nil then
    Exit;
  if Times.NewTime <= Proxy.FLastProgressTime then
  begin
    Result := True;
    Exit;
  end;
  Master := Proxy.FMasterObject;
  if Master = nil then
    Exit;
  if Proxy.FLastFrame <> -1 then
    Exit;

  StartF := Proxy.AnimationStartFrame;
  EndF := Proxy.AnimationEndFrame;
  CurF := Proxy.FCurrentFrame;
  if (CurF > EndF) or (CurF < StartF) then
    CurF := StartF;

  if (Proxy.FAnimationMode = aamNone) or (StartF = EndF) then
  begin
    Proxy.FCurrentFrame := CurF;
    Proxy.FLastProgressTime := Times.NewTime;
    Result := True;
    Exit;
  end;

  if Proxy.FIntervalFactor = 1.0 then
    IntervalVal := Master.FOrignInterval
  else if Proxy.FIntervalFactor > OSWGeometry.EPSILON then
    IntervalVal := OSWGeometry.Round(Master.FOrignInterval / Proxy.FIntervalFactor)
  else
    IntervalVal := 0;

  if IntervalVal <= 0 then
  begin
    Proxy.FCurrentFrame := CurF;
    Proxy.FLastProgressTime := Times.NewTime;
    Result := True;
    Exit;
  end;

  if ((Proxy.FAnimationMode <> aamLoop) and (Proxy.FAnimationMode <> aamPlayOnce)) or
     (StartF < 0) or (StartF >= EndF) or (TimeFactor < 0) then
    Exit;

  case Master.FActorType of
    aarMorph:
      begin
        if (Master.Actors = nil) or (Proxy.FLOD < 0) or (Proxy.FLOD >= Master.Actors.Count) then
          Exit;
        Col := TXLODActorCollection(Master.Actors.List^[Proxy.FLOD]);
        if (Col = nil) or (Col.Items = nil) or
           (Proxy.FPreviousLOD < 0) or (Proxy.FPreviousLOD >= Col.Items.Count) then
          Exit;
        CurItem := TXLODActorItem(Col.Items.List^[Proxy.FPreviousLOD]);
        if (CurItem = nil) or (CurItem.MeshData = nil) then
          Exit;
        AnimMeshes := CurItem.MeshData.MeshObjects;
        if (AnimMeshes = nil) or (AnimMeshes.FCachedMorphTargetCount < 0) then
          Exit;
        FrameCnt := AnimMeshes.FCachedMorphTargetCount * CurItem.FScaleFrames;
      end;
    aarTransform:
      begin
        if Master.FRootFrame <> nil then
          FrameCnt := Master.FRootFrame.SkeletonCount
        else
          FrameCnt := 0;
      end;
  else
    FrameCnt := 0;
  end;

  if FrameCnt <= 1 then
  begin
    Proxy.FCurrentFrame := CurF;
    Proxy.FLastProgressTime := Times.NewTime;
    Result := True;
    Exit;
  end;
  if EndF >= FrameCnt then
    Exit;

  AnimDelta := Times.NewTime - Proxy.FLastProgressTime;
  NewDelta := Proxy.FFrameDelta + AnimDelta * TimeFactor * 1000 / IntervalVal;
  if NewDelta <= 1 then
  begin
    Proxy.FCurrentFrame := CurF;
    Proxy.FFrameDelta := NewDelta;
    Proxy.FLastProgressTime := Times.NewTime;
    Result := True;
    Exit;
  end;
  if NewDelta > 1000000.0 then
    Exit;

  Remainder := OSWGeometry.Frac(NewDelta);
  Steps := OSWGeometry.Trunc(NewDelta);
  if Steps <= 0 then
    Exit;

  { FrameChanged is a no-op when no state hook or height-change callback is bound. }
  M := TMethod(Proxy.FOnFrameChanged);
  if M.Code <> nil then
  begin
    StdEvt := Self.FrameChanged;
    if (M.Data <> TMethod(StdEvt).Data) or (M.Code <> TMethod(StdEvt).Code) or
       (Length(FOnStateFrameChanged) > 0) or Assigned(FOnHeightChanged) then
      Exit;
  end;

  { If advancing stays strictly before EndF, neither EndFrameReached nor StartFrameReached fires. }
  if CurF + Steps < EndF then
  begin
    if Proxy.FTransitionFrame > -1 then
    begin
      NewTrans := Proxy.FTransitionFrame + Steps;
      if NewTrans > Proxy.FEndFrame then
        Proxy.FTransitionFrame := -1
      else
        Proxy.FTransitionFrame := NewTrans;
    end;
    Proxy.FCurrentFrame := CurF + Steps;
    Proxy.FFrameDelta := Remainder;
    Proxy.FLastProgressTime := Times.NewTime;
    Result := True;
    Exit;
  end;

  { Check EndFrameReached hook before handling boundary for aamLoop or aamPlayOnce. }
  M := TMethod(Proxy.FOnEndFrameReached);
  if M.Code <> nil then
  begin
    StdEvt := Self.EndFrameReached;
    if (M.Data <> TMethod(StdEvt).Data) or (M.Code <> TMethod(StdEvt).Code) or
       (Length(FOnStateEndFrameReached) > 0) then
      Exit;
    if Assigned(OnAnimationEndFrame) then
    begin
      if FAnimationController = nil then
        Exit;
      MEnd := TMethod(OnAnimationEndFrame);
      StdEvt := FAnimationController.DoEndFrameReached;
      if (MEnd.Data <> TMethod(StdEvt).Data) or
         (MEnd.Code <> TMethod(StdEvt).Code) or
         ((acsEnabled in FAnimationController.Flags) and (FAnimationController.CycleMode <> acmNone)) then
        Exit;
    end;
  end;

  if Proxy.FAnimationMode = aamPlayOnce then
  begin
    Proxy.FCurrentFrame := EndF;
    Proxy.FFrameDelta := Remainder;
    Proxy.FAnimationMode := aamNone;
    Proxy.FTransitionFrame := -1;
    Proxy.FLastProgressTime := Times.NewTime;
    Result := True;
    Exit;
  end;

  if Proxy.FAnimationMode <> aamLoop then
    Exit;

  if CurF + Steps > EndF then
  begin
    M := TMethod(Proxy.FOnStartFrameReached);
    if M.Code <> nil then
    begin
      StdEvt := Self.StartFrameReached;
      if (M.Data <> TMethod(StdEvt).Data) or (M.Code <> TMethod(StdEvt).Code) or
         (Length(FOnStateStartFrameReached) > 0) or Assigned(OnAnimationStartFrame) then
        Exit;
    end;
  end;

  if Proxy.FTransitionFrame > -1 then
  begin
    NewTrans := Proxy.FTransitionFrame + Steps;
    if NewTrans > Proxy.FEndFrame then
      Proxy.FTransitionFrame := -1
    else
      Proxy.FTransitionFrame := NewTrans;
  end;
  Span := EndF - StartF + 1;
  Proxy.FCurrentFrame := StartF + ((CurF - StartF + Steps) mod Span);
  Proxy.FFrameDelta := Remainder;
  Proxy.FLastProgressTime := Times.NewTime;
  Result := True;
end;

function TXGameObject.HasNoActiveBehavioursOrEffects: Boolean; inline;
var
  Cnt: Integer;
begin
  Result := False;
  if FBehaviours <> nil then
  begin
    Cnt := FBehaviours.FCount;
    if Cnt > 1 then
      Exit;
    if (Cnt = 1) and (TOSWBehaviour(FBehaviours.Items.List^[0]).ClassType <> TXMiniMapPrimitiveBehaviour) then
      Exit;
  end;
  if FEffects <> nil then
  begin
    Cnt := FEffects.FCount;
    if Cnt > 1 then
      Exit;
    if (Cnt = 1) and (TOSWObjectEffect(FEffects.Items.List^[0]).ClassType <> TXHighlightEffect) then
      Exit;
  end;
  Result := True;
end;

function TXGameObject.TryDoProgressBehavioursThreadSafe(const Times: TProgressTimes; TimeFactor: Single): Boolean;
var
  Cnt: Integer;
  Behav: TOSWBehaviour;
begin
  if (FBehaviours = nil) or (FBehaviours.FCount = 0) then
  begin
    Result := True;
    Exit;
  end;
  Cnt := FBehaviours.FCount;
  if Cnt = 1 then
  begin
    Behav := TOSWBehaviour(FBehaviours.Items.List^[0]);
    if Behav.ClassType = TXMiniMapPrimitiveBehaviour then
    begin
      Result := TXMiniMapPrimitiveBehaviour(Behav).TryDoProgressThreadSafe(Times, TimeFactor);
      Exit;
    end;
  end;
  Result := False;
end;

function TXGameObject.CanDeferAnimProgressToPool(const Times: TProgressTimes; TimeFactor: Single): Boolean;
var
  Proxy: TXLODProxyActor;
  Master: TXLODActor;
  StartF, EndF, CurF, IntervalVal, RemFrames: Integer;
  AnimDelta: Double;
  M, MEnd: TMethod;
  StdEvt: TNotifyEvent;
  HasEndOrStartCB: Boolean;
begin
  Result := False;
  Proxy := FActor;
  if Proxy = nil then
    Exit;
  if Times.NewTime <= Proxy.FLastProgressTime then
  begin
    Result := True;
    Exit;
  end;
  if Proxy.FLastFrame <> -1 then
    Exit;
  Master := Proxy.FMasterObject;
  if Master = nil then
    Exit;

  StartF := Proxy.AnimationStartFrame;
  EndF := Proxy.AnimationEndFrame;
  CurF := Proxy.FCurrentFrame;
  if (CurF > EndF) or (CurF < StartF) then
    CurF := StartF;

  if (Proxy.FAnimationMode = aamNone) or (StartF = EndF) then
  begin
    Result := True;
    Exit;
  end;

  if ((Proxy.FAnimationMode <> aamLoop) and (Proxy.FAnimationMode <> aamPlayOnce)) or
     (StartF < 0) or (StartF >= EndF) or (TimeFactor < 0) then
    Exit;

  if Proxy.FIntervalFactor = 1.0 then
    IntervalVal := Master.FOrignInterval
  else if Proxy.FIntervalFactor > OSWGeometry.EPSILON then
    IntervalVal := OSWGeometry.Round(Master.FOrignInterval / Proxy.FIntervalFactor)
  else
    IntervalVal := 0;

  if IntervalVal <= 0 then
  begin
    Result := True;
    Exit;
  end;

  if (Length(FOnStateFrameChanged) > 0) or Assigned(FOnHeightChanged) then
    Exit;
  M := TMethod(Proxy.FOnFrameChanged);
  if M.Code <> nil then
  begin
    StdEvt := Self.FrameChanged;
    if (M.Data <> TMethod(StdEvt).Data) or (M.Code <> TMethod(StdEvt).Code) then
      Exit;
  end;

  HasEndOrStartCB := (Length(FOnStateEndFrameReached) > 0) or
                     (Length(FOnStateStartFrameReached) > 0) or
                     Assigned(OnAnimationStartFrame);
  if not HasEndOrStartCB then
  begin
    M := TMethod(Proxy.FOnEndFrameReached);
    if M.Code <> nil then
    begin
      StdEvt := Self.EndFrameReached;
      if (M.Data <> TMethod(StdEvt).Data) or (M.Code <> TMethod(StdEvt).Code) then
        HasEndOrStartCB := True
      else if Assigned(OnAnimationEndFrame) then
      begin
        if FAnimationController = nil then
          HasEndOrStartCB := True
        else
        begin
          MEnd := TMethod(OnAnimationEndFrame);
          StdEvt := FAnimationController.DoEndFrameReached;
          if (MEnd.Data <> TMethod(StdEvt).Data) or
             (MEnd.Code <> TMethod(StdEvt).Code) or
             ((acsEnabled in FAnimationController.Flags) and (FAnimationController.CycleMode <> acmNone)) then
            HasEndOrStartCB := True;
        end;
      end;
    end;
  end;
  if not HasEndOrStartCB then
  begin
    M := TMethod(Proxy.FOnStartFrameReached);
    if M.Code <> nil then
    begin
      StdEvt := Self.StartFrameReached;
      if (M.Data <> TMethod(StdEvt).Data) or (M.Code <> TMethod(StdEvt).Code) then
        HasEndOrStartCB := True;
    end;
  end;

  if not HasEndOrStartCB then
  begin
    Result := True;
    Exit;
  end;

  RemFrames := EndF - CurF;
  if RemFrames <= 0 then
    Exit;
  AnimDelta := Times.NewTime - Proxy.FLastProgressTime;
  if (Proxy.FFrameDelta + 0.01) * IntervalVal + AnimDelta * TimeFactor * 1000.0 < RemFrames * IntervalVal then
    Result := True;
end;

procedure TXGameObject.RebuildMatricesThreadSafe(SpacePart: TOSWBaseSceneObject; const ParentAbsMat: TMatrix);
var
  DirMat: TMatrix;
  LeftVec: TVector;
begin
  if FDirectionCacheDirty then
  begin
    SetVector(DirMat[0], VectorCrossProduct(FUp.FCoords, FDirection.FCoords));
    SetVector(DirMat[1], FUp.FCoords);
    SetVector(DirMat[2], FDirection.FCoords);
    SetVector(DirMat[3], 0, 0, 0, 0);
    DirMat[0][3] := 0;
    DirMat[1][3] := 0;
    DirMat[2][3] := 0;
    DirMat[3][3] := 0;
    NormalizeVector(DirMat[0]);
    NormalizeVector(DirMat[1]);
    NormalizeVector(DirMat[2]);
    FCachedDirection := VectorTransform(FLocalDirection, DirMat);
    FCachedUp := VectorTransform(FLocalUp, DirMat);
    FDirectionCacheDirty := False;
  end;
  if ocTransformation in FChanges then
  begin
    LeftVec := VectorCrossProduct(FUp.FCoords, FDirection.FCoords);
    VectorScale(LeftVec, FScale.FCoords[0], FMatrix^[0]);
    VectorScale(FUp.FCoords, FScale.FCoords[1], FMatrix^[1]);
    VectorScale(FDirection.FCoords, FScale.FCoords[2], FMatrix^[2]);
    SetVector(FMatrix^[3], FPosition.FCoords);
    Exclude(FChanges, ocTransformation);
    Include(FChanges, ocAbsoluteMatrix);
    Include(FChanges, ocInvAbsoluteMatrix);
  end;
  if (ocAbsoluteMatrix in FChanges) and (FAbsoluteMatrix <> nil) and
     (not (osIdentityMatrix in ObjectStyle)) then
  begin
    if (FParent = nil) or (FParent.ClassType = TOSWSceneRootObject) then
    begin
      FAbsoluteMatrix^ := FMatrix^;
      Exclude(FChanges, ocAbsoluteMatrix);
      Include(FChanges, ocInvAbsoluteMatrix);
    end
    else if (SpacePart <> nil) and (FParent = SpacePart) then
    begin
      MatrixMultiply(FMatrix^, ParentAbsMat, FAbsoluteMatrix^);
      Exclude(FChanges, ocAbsoluteMatrix);
      Include(FChanges, ocInvAbsoluteMatrix);
    end;
  end;
end;

function TXGameObject.CanRunIsolatedSimTail: Boolean;
var
  MoveData: TXTrackPoint;
  Cnt: Integer;
begin
  Result := False;
  if FActor = nil then
    Exit;
  if FBehaviours <> nil then
  begin
    Cnt := FBehaviours.FCount;
    if Cnt > 1 then
      Exit;
    if (Cnt = 1) and (TOSWBehaviour(FBehaviours.Items.List^[0]).ClassType <> TXMiniMapPrimitiveBehaviour) then
      Exit;
  end;
  if FEffects <> nil then
  begin
    Cnt := FEffects.FCount;
    if Cnt > 1 then
      Exit;
    if (Cnt = 1) and (TOSWObjectEffect(FEffects.Items.List^[0]).ClassType <> TXHighlightEffect) then
      Exit;
  end;
  MoveData := FMoveData;
  if MoveData <> DefaultTrackPoint then
  begin
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    if not gPortSettings.IdleMovementFastPath then
      Exit;
    {$ENDIF}
    if (MoveData.FMode <> mmNone) or (ocCollision in FChanges) or
       (MoveData.FFacingMode <> trmNone) or MoveData.FUseTurnPosition then
      Exit;
    if FGroup <> nil then
    begin
      if (MoveData.FFormationIndex >= 0) or
         ((MoveData.FPreset <> nil) and MoveData.FPreset.GetIsValid) then
        Exit;
    end;
  end;
  Result := True;
end;

procedure TXGameObject.DoIsolatedMovementTail;
var
  MoveData: TXTrackPoint;
begin
  FHeightUpdated := False;
  MoveData := FMoveData;
  if MoveData <> DefaultTrackPoint then
  begin
    MoveData.FAnimationMode := True;
    if (MoveData.FPreset <> nil) and MoveData.FPreset.GetIsValid and MoveData.FSelectBySpeed then
      FActor.FIntervalFactor := 1;
    MoveData.FMovementTimeLeft := 0;
  end;
end;

procedure TXGameObject.FinishPlayerProgressTailSerial(const Times: TProgressTimes);
begin
  FHeightUpdated := False;
  DoMovementProgress(Times, True);
  if not TryFastThreadSafeAnimProgress(Times, FastCurrentIntervalFactor) then
    FActor.DoProgressFrameAnimation(Times);
  DoFastProgressBehavioursEffects(Self, Times);
  FLastStateTime := Times.NewTime;
end;

procedure TXGameObject.FinishBehavioursEffectsSerial(const Times: TProgressTimes);
begin
  DoFastProgressBehavioursEffects(Self, Times);
end;

{$IFNDEF LINUX}
procedure TXGameObject.ApplyPreparedMoveCoordinateChanged(const Prep: TMovePrepResult);
var
  CanUseBakedMatrix: Boolean;
  ChildIdx: Integer;
begin
  if FCollisionParticipation then
    FCollisionInertia.PositionChanged;

  CanUseBakedMatrix := False;
  if FActive then
  begin
    if FDecal <> nil then
      FDecal.FPosition.SetAsAffineVector(FPosition.GetAsAffineVector);

    if Assigned(FGroundHeight) and (not FMoveData.FUseTurnPosition) then
    begin
      if (Prep.HasTerrainY = 1) and (gTerrainHeightGen = Prep.SnapTerrainGen) and
         (not FHeightUpdated) and (FHeightCollisionCount = 0) and
         ((FGroupValue = 0) or (not GetBVTestEnabled)) then
      begin
        FPosition.FCoords[1] := Prep.TerrainY;
        FHeightUpdated := True;
        CanUseBakedMatrix := (Prep.HasLocalMatrix = 1);
      end
      else
      begin
        DoRayCast(False);
        CanUseBakedMatrix := False;
      end;
    end
    else
      CanUseBakedMatrix := (Prep.HasLocalMatrix = 1) and (Prep.HasTerrainY = 0);

    if (FObjectData.FOffset <> nil) and FObjectData.FOffset.FAutoExt and
       FObjectData.GetPropertyEnabled(FObjectData.FOffset) then
    begin
      with FObjectData.FOffset do
      begin
        if FAutoPlateauTerrain then DoPlateauTerrain(False);
        if FAutoNormalizeTerrain then DoRayCastNormalize(0, False);
        if FAutoDirectToCenter then DoDirectToCenter;
      end;
      CanUseBakedMatrix := False;
    end;
  end;

  if CanUseBakedMatrix and (not FUpdatingTransformation) and (not (ocTransformation in FChanges)) then
  begin
    FUpdatingTransformation := True;
    if FActive then DoCollisionInterfaceChanged;
    if not (ocTransformation in FChanges) then
    begin
      FMatrix^ := Prep.LocalMatrix;
      if (Prep.HasAbsMatrix = 1) and (FAbsoluteMatrix <> nil) and
         (not (osIdentityMatrix in ObjectStyle)) then
      begin
        FAbsoluteMatrix^ := Prep.AbsMatrix;
        Exclude(FChanges, ocAbsoluteMatrix);
        Include(FChanges, ocInvAbsoluteMatrix);
      end
      else
      begin
        Include(FChanges, ocAbsoluteMatrix);
        Include(FChanges, ocInvAbsoluteMatrix);
      end;
      if Assigned(FChildren) and (not (osNoChildrenRecTransformationChanged in ObjectStyle)) then
      begin
        for ChildIdx := 0 to FChildren.Count - 1 do
          TOSWBaseSceneObject(FChildren.List^[ChildIdx]).RecTransformationChanged;
      end;
      if Assigned(FOnTransformationChanged) then
        FOnTransformationChanged(Self);
    end;
    FUpdatingTransformation := False;
  end
  else
    inherited CoordinateChanged(FPosition);
end;

procedure TXGameObject.DoMovementProgressWithPrep(const Times: TProgressTimes; AnimationMode: Boolean; Prep: PMovePrepResult);
var
  Delta: Double;
  MoveData: TXTrackPoint;
begin
  MoveData := FMoveData;
  if MoveData <> DefaultTrackPoint then
  begin
    MoveData.FAnimationMode := AnimationMode;
    if (Prep <> nil) and TryApplyPreparedMove(MoveData, Times, Prep^) then
    begin
      {$IFDEF FAST_UNIT_RESPONSE_WIN64}
      if gScriptPerfCaptureActive then Inc(gPerfPrepApplied);
      {$ENDIF}
      if (MoveData.FFacingMode = trmNone) and (not MoveData.FUseTurnPosition) then
        Exit;
      Delta := Times.NewTime - FLastStateTime;
      if MoveData.FFacingMode <> trmNone then
        MoveData.Observation(Delta);
      if MoveData.FUseTurnPosition then
        MoveData.Arrow(Delta);
      Exit;
    end;
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    if gScriptPerfCaptureActive and (Prep <> nil) and (Prep^.Kind <> MOVE_PREP_NONE) then
      ScriptPerfRecordMovePrepReject(9);
    {$ENDIF}
    DoMovementProgress(Times, AnimationMode);
  end;
end;

function TXGameObject.DoProgressWithPrep(const Times: TProgressTimes; Prep: PMovePrepResult): Byte;
var
  Fraction: Single;
  SMProp: TXStateMachineProperty;
  Machine: TXStateMachine;
  Interval: Integer;
  OldX, OldY, OldZ: Single;
  OldStateTime: Double;
  SubT0, SubT1: Int64;
begin
  Result := SIMPOOL_TAIL_NONE;
  if FActive and (Times.NewTime > FLastStateTime) then
  begin
    SMProp := FObjectData.FStateMachine;
    if SMProp.FActive and (SMProp.FProgressOption <> smpoNever) then
    begin
      Interval := SMProp.FInterval;
      if Interval > 0 then
        FStateInterval := FastCurrentIntervalFactor * (Times.DeltaTime * 1000) / Interval + FStateInterval;
      if FStateInterval > 1 then
      begin
        if FStateInterval > 1000 then
          Fraction := 0
        else
          Fraction := Frac(FStateInterval);
        Machine := SMProp.FStateMachine;
        Machine.FTagObjectByStateMachine := PtrInt(Self);
        if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
        if Machine.FCurrentState <> nil then
          Machine.Evaluate;
        if SubT0 <> 0 then
        begin
          SubT1 := ScriptPerfNowTicks;
          ScriptPerfRecordSimSub(SIM_SUB_UNIT_STATEMACHINE, SubT1 - SubT0);
        end;
        FStateInterval := Fraction;
      end;
    end;
    FHeightUpdated := False;
    OldX := FPosition.FCoords[0];
    OldY := FPosition.FCoords[1];
    OldZ := FPosition.FCoords[2];
    OldStateTime := FLastStateTime;
    if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
    DoMovementProgressWithPrep(Times, False, Prep);
    UpdateVisualExtrapolationVelocity(OldX, OldY, OldZ, OldStateTime, Times.NewTime);
    if SubT0 <> 0 then
    begin
      SubT1 := ScriptPerfNowTicks;
      ScriptPerfRecordSimSub(SIM_SUB_UNIT_MOVEMENT, SubT1 - SubT0);
    end;
    if HasNoActiveBehavioursOrEffects then
    begin
      FLastStateTime := Times.NewTime;
      Result := SIMPOOL_TAIL_SPACE_BEHAV;
      Exit;
    end;
    if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
    DoFastProgressBehavioursEffects(Self, Times);
    if SubT0 <> 0 then
    begin
      SubT1 := ScriptPerfNowTicks;
      ScriptPerfRecordSimSub(SIM_SUB_UNIT_ANIM_BEHAV, SubT1 - SubT0);
    end;
    FLastStateTime := Times.NewTime;
  end;
  if FActor <> nil then
    FActor.DoProgress(Times);
end;

function TXGameObject.DoPlayerProgressPhase1(const Times: TProgressTimes; TimeFactor: Single; Prep: PMovePrepResult): Byte;
var
  Fraction: Single;
  SMProp: TXStateMachineProperty;
  Machine: TXStateMachine;
  Interval: Integer;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  OldX, OldY, OldZ: Single;
  OldStateTime: Double;
  SubT0, SubT1: Int64;
  {$ENDIF}
begin
  Result := SIMPOOL_TAIL_NONE;
  if FActive and (Times.NewTime > FLastStateTime) then
  begin
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    { Track rolling 0.5 s peak active object count per sim tick }
    if Times.NewTime <> gLastSimTickTime then
    begin
      if gSimTickUnitCount > gSimWindowPeakUnits then
        gSimWindowPeakUnits := gSimTickUnitCount;
      if (Times.NewTime < gSimWindowStartTime) or
         ((Times.NewTime - gSimWindowStartTime) >= 0.5) then
      begin
        XPortSettings.gActiveSimUnitLoad := gSimWindowPeakUnits;
        gSimWindowPeakUnits := 0;
        gSimWindowStartTime := Times.NewTime;
      end
      else if gSimWindowPeakUnits > XPortSettings.gActiveSimUnitLoad then
        XPortSettings.gActiveSimUnitLoad := gSimWindowPeakUnits;
      gSimTickUnitCount := 1;
      gLastSimTickTime := Times.NewTime;
    end
    else
      Inc(gSimTickUnitCount);
    {$ENDIF}
    SMProp := FObjectData.FStateMachine;
    if SMProp.FActive and (SMProp.FProgressOption <> smpoNever) then
    begin
      Interval := SMProp.FInterval;
      if Interval > 0 then
        FStateInterval := TimeFactor * (Times.DeltaTime * 1000) / Interval + FStateInterval;
      if FStateInterval > 1 then
      begin
        if FStateInterval > 1000 then
          Fraction := 0
        else
          Fraction := Frac(FStateInterval);
        Machine := SMProp.FStateMachine;
        {$IFDEF FAST_UNIT_RESPONSE_WIN64}
        if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
        if gSimDecoupleBlocked then
        begin
          FStateTickScale := 1;
          FStateTickSkip := 255;
          Machine.FTagObjectByStateMachine := PtrInt(Self);
          if Machine.FCurrentState <> nil then
            Machine.Evaluate;
        end
        else if FStateTickScale > 1 then
        begin
          if FStateTickSkip = 255 then
            FStateTickSkip := Byte(LongWord(FUniqueID) mod LongWord(FStateTickScale));
          if FStateTickSkip > 0 then
            Dec(FStateTickSkip)
          else
          begin
            FStateTickSkip := Byte(FStateTickScale - 1);
            Machine.FTagObjectByStateMachine := PtrInt(Self);
            if Machine.FCurrentState <> nil then
              Machine.Evaluate;
          end;
        end
        else
        begin
          Machine.FTagObjectByStateMachine := PtrInt(Self);
          if Machine.FCurrentState <> nil then
            Machine.Evaluate;
        end;
        if SubT0 <> 0 then
        begin
          SubT1 := ScriptPerfNowTicks;
          ScriptPerfRecordSimSub(SIM_SUB_UNIT_STATEMACHINE, SubT1 - SubT0);
        end;
        {$ELSE}
        if FStateTickScale > 1 then
        begin
          if FStateTickSkip = 255 then
            FStateTickSkip := Byte(LongWord(FUniqueID) mod LongWord(FStateTickScale));
          if FStateTickSkip > 0 then
            Dec(FStateTickSkip)
          else
          begin
            FStateTickSkip := Byte(FStateTickScale - 1);
            Machine.FTagObjectByStateMachine := PtrInt(Self);
            if Machine.FCurrentState <> nil then
              Machine.Evaluate;
          end;
        end
        else
        begin
          Machine.FTagObjectByStateMachine := PtrInt(Self);
          if Machine.FCurrentState <> nil then
            Machine.Evaluate;
        end;
        {$ENDIF}
        FStateInterval := Fraction;
      end;
    end;
    if FActive and (Times.NewTime > FLastStateTime) then
    begin
      if CanRunIsolatedSimTail then
      begin
        {$IFDEF FAST_UNIT_RESPONSE_WIN64}
        FVisVelMaxDt := 0.0;
        {$ENDIF}
        Result := SIMPOOL_TAIL_ISOLATED_IDLE;
      end
      else
      begin
        { Moving / fighting / active unit: apply movement on main thread in exact order
          (using parallel MovePrep results when valid), then offload animation & matrix
          recomputation to Phase 2 parallel workers whenever no callback crosses on this tick. }
        FHeightUpdated := False;
        {$IFDEF FAST_UNIT_RESPONSE_WIN64}
        if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
        OldX := FPosition.FCoords[0];
        OldY := FPosition.FCoords[1];
        OldZ := FPosition.FCoords[2];
        OldStateTime := FLastStateTime;
        {$ENDIF}
        DoMovementProgressWithPrep(Times, True, Prep);
        {$IFDEF FAST_UNIT_RESPONSE_WIN64}
        UpdateVisualExtrapolationVelocity(OldX, OldY, OldZ, OldStateTime, Times.NewTime);
        if SubT0 <> 0 then
        begin
          SubT1 := ScriptPerfNowTicks;
          ScriptPerfRecordSimSub(SIM_SUB_UNIT_MOVEMENT, SubT1 - SubT0);
        end;
        {$ENDIF}
        if FActive and (Times.NewTime > FLastStateTime) then
        begin
          {$IFDEF FAST_UNIT_RESPONSE_WIN64}
          if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
          {$ENDIF}
          if HasNoActiveBehavioursOrEffects and (FActor <> nil) then
          begin
            if CanDeferAnimProgressToPool(Times, TimeFactor) then
            begin
              FLastStateTime := Times.NewTime;
              Result := SIMPOOL_TAIL_ACTIVE_ANIM_MAT;
            end
            else
            begin
              FActor.DoProgressFrameAnimation(Times);
              FLastStateTime := Times.NewTime;
              Result := SIMPOOL_TAIL_SPACE_BEHAV;
            end;
          end
          else
          begin
            if not TryFastThreadSafeAnimProgress(Times, TimeFactor) then
              FActor.DoProgressFrameAnimation(Times);
            DoFastProgressBehavioursEffects(Self, Times);
            FLastStateTime := Times.NewTime;
          end;
          {$IFDEF FAST_UNIT_RESPONSE_WIN64}
          if SubT0 <> 0 then
          begin
            SubT1 := ScriptPerfNowTicks;
            ScriptPerfRecordSimSub(SIM_SUB_UNIT_ANIM_BEHAV, SubT1 - SubT0);
          end;
          {$ENDIF}
        end;
      end;
    end;
  end;
end;
{$ELSE}
function TXGameObject.DoPlayerProgressPhase1(const Times: TProgressTimes): Boolean;
var
  Fraction: Single;
  SMProp: TXStateMachineProperty;
  Machine: TXStateMachine;
  Interval: Integer;
begin
  Result := False;
  if FActive and (Times.NewTime > FLastStateTime) then
  begin
    SMProp := FObjectData.FStateMachine;
    if SMProp.FActive and (SMProp.FProgressOption <> smpoNever) then
    begin
      Interval := SMProp.FInterval;
      if Interval > 0 then
        FStateInterval := FastCurrentIntervalFactor * (Times.DeltaTime * 1000) / Interval + FStateInterval;
      if FStateInterval > 1 then
      begin
        if FStateInterval > 1000 then
          Fraction := 0
        else
          Fraction := Frac(FStateInterval);
        Machine := SMProp.FStateMachine;
        if FStateTickScale > 1 then
        begin
          if FStateTickSkip = 255 then
            FStateTickSkip := Byte(LongWord(FUniqueID) mod LongWord(FStateTickScale));
          if FStateTickSkip > 0 then
            Dec(FStateTickSkip)
          else
          begin
            FStateTickSkip := Byte(FStateTickScale - 1);
            Machine.FTagObjectByStateMachine := PtrInt(Self);
            if Machine.FCurrentState <> nil then
              Machine.Evaluate;
          end;
        end
        else
        begin
          Machine.FTagObjectByStateMachine := PtrInt(Self);
          if Machine.FCurrentState <> nil then
            Machine.Evaluate;
        end;
        FStateInterval := Fraction;
      end;
    end;
    if FActive and (Times.NewTime > FLastStateTime) and CanRunIsolatedSimTail then
      Result := True
    else
      FinishPlayerProgressTailSerial(Times);
  end;
end;
{$ENDIF}
{$ENDIF}

{ @routine $7C4CC8 TXGameObject_DoPlayerProgress }
procedure TXGameObject.DoPlayerProgress(const Times: TProgressTimes);
var
  Fraction: Single;
  {$IFDEF FPC}
  SMProp: TXStateMachineProperty;
  Machine: TXStateMachine;
  Interval: Integer;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  OldX, OldY, OldZ: Single;
  OldStateTime: Double;
  SubT0, SubT1: Int64;
  {$ENDIF}
  {$ENDIF}
begin
  if FActive and (Times.NewTime > FLastStateTime) then
  begin
    {$IFDEF FPC}
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    { Track rolling 0.5 s peak active object count per sim tick }
    if Times.NewTime <> gLastSimTickTime then
    begin
      if gSimTickUnitCount > gSimWindowPeakUnits then
        gSimWindowPeakUnits := gSimTickUnitCount;
      if (Times.NewTime < gSimWindowStartTime) or
         ((Times.NewTime - gSimWindowStartTime) >= 0.5) then
      begin
        XPortSettings.gActiveSimUnitLoad := gSimWindowPeakUnits;
        gSimWindowPeakUnits := 0;
        gSimWindowStartTime := Times.NewTime;
      end
      else if gSimWindowPeakUnits > XPortSettings.gActiveSimUnitLoad then
        XPortSettings.gActiveSimUnitLoad := gSimWindowPeakUnits;
      gSimTickUnitCount := 1;
      gLastSimTickTime := Times.NewTime;
    end
    else
      Inc(gSimTickUnitCount);
    {$ENDIF}
    SMProp := FObjectData.FStateMachine;
    if SMProp.FActive and (SMProp.FProgressOption <> smpoNever) then
    begin
      Interval := SMProp.FInterval;
      if Interval > 0 then
        FStateInterval := FastCurrentIntervalFactor * (Times.DeltaTime * 1000) / Interval + FStateInterval;
      if FStateInterval > 1 then
      begin
        if FStateInterval > 1000 then
          Fraction := 0
        else
          Fraction := Frac(FStateInterval);
        Machine := SMProp.FStateMachine;
        {$IFDEF FAST_UNIT_RESPONSE_WIN64}
        if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
        if gSimDecoupleBlocked then
        begin
          FStateTickScale := 1;
          FStateTickSkip := 255;
          Machine.FTagObjectByStateMachine := PtrInt(Self);
          if Machine.FCurrentState <> nil then
            Machine.Evaluate;
        end
        else if FStateTickScale > 1 then
        begin
          if FStateTickSkip = 255 then
            FStateTickSkip := Byte(LongWord(FUniqueID) mod LongWord(FStateTickScale));
          if FStateTickSkip > 0 then
            Dec(FStateTickSkip)
          else
          begin
            FStateTickSkip := Byte(FStateTickScale - 1);
            Machine.FTagObjectByStateMachine := PtrInt(Self);
            if Machine.FCurrentState <> nil then
              Machine.Evaluate;
          end;
        end
        else
        begin
          Machine.FTagObjectByStateMachine := PtrInt(Self);
          if Machine.FCurrentState <> nil then
            Machine.Evaluate;
        end;
        if SubT0 <> 0 then
        begin
          SubT1 := ScriptPerfNowTicks;
          ScriptPerfRecordSimSub(SIM_SUB_UNIT_STATEMACHINE, SubT1 - SubT0);
        end;
        {$ELSE}
        if FStateTickScale > 1 then
        begin
          if FStateTickSkip = 255 then
            FStateTickSkip := Byte(LongWord(FUniqueID) mod LongWord(FStateTickScale));
          if FStateTickSkip > 0 then
            Dec(FStateTickSkip)
          else
          begin
            FStateTickSkip := Byte(FStateTickScale - 1);
            Machine.FTagObjectByStateMachine := PtrInt(Self);
            if Machine.FCurrentState <> nil then
              Machine.Evaluate;
          end;
        end
        else
        begin
          Machine.FTagObjectByStateMachine := PtrInt(Self);
          if Machine.FCurrentState <> nil then
            Machine.Evaluate;
        end;
        {$ENDIF}
        FStateInterval := Fraction;
      end;
    end;
    FHeightUpdated := False;
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    OldX := FPosition.FCoords[0];
    OldY := FPosition.FCoords[1];
    OldZ := FPosition.FCoords[2];
    OldStateTime := FLastStateTime;
    {$ENDIF}
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    if gScriptPerfCaptureActive then SubT0 := ScriptPerfNowTicks else SubT0 := 0;
    {$ENDIF}
    DoMovementProgress(Times, True);
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    if SubT0 <> 0 then ScriptPerfRecordSimSub(SIM_SUB_UNIT_MOVEMENT, ScriptPerfNowTicks - SubT0);
    UpdateVisualExtrapolationVelocity(OldX, OldY, OldZ, OldStateTime, Times.NewTime);
    {$ENDIF}
    if not TryFastThreadSafeAnimProgress(Times, FastCurrentIntervalFactor) then
      FActor.DoProgressFrameAnimation(Times);
    DoFastProgressBehavioursEffects(Self, Times);
    FLastStateTime := Times.NewTime;
    {$ELSE}
    if FObjectData.FStateMachine.FActive then
    begin
      FStateInterval := ActiveManager.GetCurrentIntervalFactor * (Times.DeltaTime * 1000) / GetStateMachineInterval + FStateInterval;
      if FStateInterval > 1 then
      begin
        Fraction := Frac(FStateInterval);
        DoStateMachineProgress(Times);
        FStateInterval := Fraction;
      end;
    end;
    FHeightUpdated := False;
    DoMovementProgress(Times, True);
    DoFastFrameAnimationProgress(Times);
    DoProgressBehavioursEffects(Times);
    FLastStateTime := Times.NewTime;
    {$ENDIF}
  end;
end;
{ @end $7C4CC8 }

{ @routine $7C4DB0 TXGameObject_DoChildProgress }
procedure TXGameObject.DoChildProgress(const Times: TProgressTimes);
var
  Fraction: Single;
  {$IFDEF FPC}
  SMProp: TXStateMachineProperty;
  Machine: TXStateMachine;
  Interval: Integer;
  {$IFDEF FAST_UNIT_RESPONSE_WIN64}
  OldX, OldY, OldZ: Single;
  OldStateTime: Double;
  {$ENDIF}
  {$ENDIF}
begin
  if Times.NewTime > FLastStateTime then
  begin
    {$IFDEF FPC}
    SMProp := FObjectData.FStateMachine;
    if SMProp.FActive and (SMProp.FProgressOption <> smpoNever) then
    begin
      Interval := SMProp.FInterval;
      if Interval > 0 then
        FStateInterval := FastCurrentIntervalFactor * (Times.DeltaTime * 1000) / Interval + FStateInterval;
      if FStateInterval > 1 then
      begin
        if FStateInterval > 1000 then
          Fraction := 0
        else
          Fraction := Frac(FStateInterval);
        Machine := SMProp.FStateMachine;
        Machine.FTagObjectByStateMachine := PtrInt(Self);
        if Machine.FCurrentState <> nil then
          Machine.Evaluate;
        FStateInterval := Fraction;
      end;
    end;
    FHeightUpdated := False;
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    OldX := FPosition.FCoords[0];
    OldY := FPosition.FCoords[1];
    OldZ := FPosition.FCoords[2];
    OldStateTime := FLastStateTime;
    {$ENDIF}
    DoMovementProgress(Times, True);
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    UpdateVisualExtrapolationVelocity(OldX, OldY, OldZ, OldStateTime, Times.NewTime);
    {$ENDIF}
    DoFastProgressBehavioursEffects(Self, Times);
    FLastStateTime := Times.NewTime;
    {$ELSE}
    if FObjectData.FStateMachine.FActive and (FObjectData.FStateMachine.FProgressOption <> smpoNever) then
    begin
      FStateInterval := ActiveManager.GetCurrentIntervalFactor * (Times.DeltaTime * 1000) / GetStateMachineInterval + FStateInterval;
      if FStateInterval > 1 then
      begin
        Fraction := Frac(FStateInterval);
        DoStateMachineProgress(Times);
        FStateInterval := Fraction;
      end;
    end;
    FHeightUpdated := False;
    DoMovementProgress(Times, True);
    DoProgressBehavioursEffects(Times);
    FLastStateTime := Times.NewTime;
    {$ENDIF}
  end;
  FActor.DoProgress(Times);
end;
{ @end $7C4DB0 }

{ @routine $7C4E98 TXGameObject_DoFastFrameAnimationProgress }
procedure TXGameObject.DoFastFrameAnimationProgress(const Times: TProgressTimes);
begin
  FActor.DoProgressFrameAnimation(Times);
end;
{ @end $7C4E98 }

{ @routine $7C4EA4 TXGameObject_DoFastFrmAnimProgressChildren }
procedure TXGameObject.DoFastFrmAnimProgressChildren(const Times: TProgressTimes);
var
  I: Integer;
begin
  FActor.DoProgressFrameAnimation(Times);
  for I := 1 to GetCount - 1 do
    TXGameObject(Get(I)).FActor.DoProgressFrameAnimation(Times);
end;
{ @end $7C4EA4 }

procedure TXGameObject.DoFrameAnimationProgress(const Times: TProgressTimes);
begin
  FActor.DoProgressFrameAnimation(Times);
end;

{ @routine $7C4EEC TXGameObject_DoMovementProgress }
procedure TXGameObject.DoMovementProgress(const Times: TProgressTimes; AnimationMode: Boolean);
var
  Delta: Double;
  {$IFDEF FPC}
  MoveData: TXTrackPoint;
  {$ENDIF}
begin
  {$IFDEF FPC}
  MoveData := FMoveData;
  if MoveData <> DefaultTrackPoint then
  begin
    MoveData.FAnimationMode := AnimationMode;
    { Idle fast-path: skip Move/Observation/Arrow when stationary with no collision,
      flagman follow, facing rotation, or arrow flight active. }
    if {$IFDEF FAST_UNIT_RESPONSE_WIN64}(not gSimDecoupleBlocked) and gPortSettings.IdleMovementFastPath and {$ENDIF}
       (MoveData.FMode = mmNone) and (not (ocCollision in FChanges)) and
       ((FGroup = nil) or (MoveData.FFormationIndex < 0)) then
    begin
      if (MoveData.FPreset <> nil) and MoveData.FPreset.GetIsValid then
      begin
        if MoveData.FSelectBySpeed then
          FActor.FIntervalFactor := 1;
        MoveData.FMovementTimeLeft := 0;
        if FGroup <> nil then
        begin
          if (TXGroup(FGroup).FUnitMinAlign = nil) or
             (TXGroup(FGroup).FUnitMinAlign.FMoveData.FGroupDistance > MoveData.FGroupDistance) then
            TXGroup(FGroup).FUnitMinAlign := Self;
          if (TXGroup(FGroup).FUnitMaxAlign = nil) or
             (TXGroup(FGroup).FUnitMaxAlign.FMoveData.FGroupDistance < MoveData.FGroupDistance) then
            TXGroup(FGroup).FUnitMaxAlign := Self;
        end;
      end
      else
        MoveData.FMovementTimeLeft := 0;
      if (MoveData.FFacingMode = trmNone) and (not MoveData.FUseTurnPosition) then
        Exit;
      Delta := Times.NewTime - FLastStateTime;
      if MoveData.FFacingMode <> trmNone then
        MoveData.Observation(Delta);
      if MoveData.FUseTurnPosition then
        MoveData.Arrow(Delta);
      Exit;
    end;
    Delta := Times.NewTime - FLastStateTime;
    MoveData.Move(Delta);
    if MoveData.FFacingMode <> trmNone then
      MoveData.Observation(Delta);
    if MoveData.FUseTurnPosition then
      MoveData.Arrow(Delta);
  end;
  {$ELSE}
  if FMoveData <> DefaultTrackPoint then
  begin
    FMoveData.FAnimationMode := AnimationMode;
    Delta := Times.NewTime - FLastStateTime;
    FMoveData.Move(Delta);
    FMoveData.Observation(Delta);
    FMoveData.Arrow(Delta);
  end;
  {$ENDIF}
end;
{ @end $7C4EEC }

{ @routine $7C4F50 TXGameObject_DoStateMachineProgress }
procedure TXGameObject.DoStateMachineProgress(const Times: TProgressTimes);
{$IFDEF FPC}
var
  SMProp: TXStateMachineProperty;
  Machine: TXStateMachine;
{$ENDIF}
begin
  {$IFDEF FPC}
  SMProp := FObjectData.FStateMachine;
  if SMProp.FActive and (SMProp.FProgressOption <> smpoNever) then
  begin
    Machine := SMProp.FStateMachine;
    Machine.FTagObjectByStateMachine := PtrInt(Self);
    if Machine.FCurrentState <> nil then
      Machine.Evaluate;
  end;
  {$ELSE}
  if FObjectData.FStateMachine.FActive and (FObjectData.FStateMachine.FProgressOption <> smpoNever) then
    StateMachineEvaluate;
  {$ENDIF}
end;
{ @end $7C4F50 }

{ @routine $7C4F6C TXGameObject_BarycenterAbsolutePosition }
function TXGameObject.BarycenterAbsolutePosition: TVector;
begin
  Result := inherited BarycenterAbsolutePosition;
end;
{ @end $7C4F6C }

{ @routine $7C4F80 TXGameObject_AxisAlignedDimensionsUnscaled }
function TXGameObject.AxisAlignedDimensionsUnscaled: TVector;
begin
  Result := FActor.AxisAlignedDimensionsUnscaled;
end;
{ @end $7C4F80 }

{ @routine $7C4F98 TXGameObject_AxisAlignedBoundingBox }
function TXGameObject.AxisAlignedBoundingBox: TAABB;
var
  Child: TOSWBaseSceneObject;
  ChildBounds: TAABB;
  I: Integer;
begin
  FActor.GetExtents(Result.Min, Result.Max);
  for I := 1 to GetCount - 1 do
  begin
    Child := Get(I);
    ChildBounds := Child.AxisAlignedBoundingBoxUnscaled;
    AABBTransform(ChildBounds, Child.MatrixAsAddress^);
    AddAABB(Result, ChildBounds);
  end;
  AABBTransformNorm(Result, MatrixAsAddress^);
end;
{ @end $7C4F98 }

{ @routine $7C501C TXGameObject_AxisAlignedBoundingBoxUnscaled }
function TXGameObject.AxisAlignedBoundingBoxUnscaled: TAABB;
var
  Child: TOSWBaseSceneObject;
  ChildBounds: TAABB;
  I: Integer;
begin
  FActor.GetExtents(Result.Min, Result.Max);
  for I := 1 to GetCount - 1 do
  begin
    Child := Get(I);
    ChildBounds := Child.AxisAlignedBoundingBoxUnscaled;
    AABBTransform(ChildBounds, Child.MatrixAsAddress^);
    AddAABB(Result, ChildBounds);
  end;
end;
{ @end $7C501C }

{ @routine $7C5090 TXGameObject_Blended }
function TXGameObject.Blended: Boolean;
begin
  Result := FActor.Blended;
end;
{ @end $7C5090 }

{ @routine $7C509C TXGameObject_AddNewChild }
function TXGameObject.AddNewChild(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject;
begin
  Result := ChildClass.Create(Self);
  AddChild(Result);
end;
{ @end $7C509C }

{ @routine $7C50BC TXGameObject_AddNewChildFirst }
function TXGameObject.AddNewChildFirst(ChildClass: TOSWSceneObjectClass): TOSWBaseSceneObject;
begin
  Result := ChildClass.Create(Self);
  Insert(0, Result);
end;
{ @end $7C50BC }

{ @routine $7C50DC TXGameObject_AddChild }
procedure TXGameObject.AddChild(Child: TOSWBaseSceneObject);
begin
  Child.SetUseIdentityMatrix(True);
  inherited AddChild(Child);
  if Child is TXGameObject then
  begin
    Child.SetMatrix(IdentityHmgMatrix);
    if TXGameObject(Child).GetInitialized then
    begin
      TXGameObject(Child).SwitchToFrameAnimation(TXGameObject(Child).FActor.GetFrameAnimationName, False, True);
      TXGameObject(Child).SetPlayer(FOwnerPlayer);
      TXGameObject(Child).FActive := False;
    end;
  end;
end;
{ @end $7C50DC }

{ @routine $7C5188 TXGameObject_Insert }
procedure TXGameObject.Insert(Index: Integer; Child: TOSWBaseSceneObject);
begin
  Child.SetUseIdentityMatrix(True);
  inherited Insert(Index, Child);
  if Child is TXGameObject then
  begin
    Child.SetMatrix(IdentityHmgMatrix);
    if TXGameObject(Child).GetInitialized then
    begin
      TXGameObject(Child).SwitchToFrameAnimation(TXGameObject(Child).FActor.GetFrameAnimationName, False, True);
      TXGameObject(Child).SetPlayer(FOwnerPlayer);
      TXGameObject(Child).FActive := False;
    end;
  end;
end;
{ @end $7C5188 }

procedure TXGameObject.SetLODProxyActor(Value: TXLODProxyActor);
begin
  FActor.Assign(Value);
end;

{ @routine $7C5238 TXGameObject_AddNewGameObject }
function TXGameObject.AddNewGameObject(const ObjectName, RaceName: AnsiString; Actor: TXActorProperty; Material: TXMaterialProperty; Scale: TXScaleProperty; DirectionUp: TXDirectionUpProperty; Dispersition: TXDispersitionProperty; AutoChildren: TXAutoChildrenProperty; Decal: TXDecalProperty): TXGameObject;
var
  Race: TXRace;
  Item: TXObjectItem;
begin
  Result := nil;
  if GetInitialized then
  begin
    Race := gProject.Races.GetRaceByName(RaceName);
    if Race <> nil then
    begin
      Item := Race.GetObjectItemByBaseName(ObjectName);
      if Item <> nil then
      begin
        Result := TXGameObject(AddNewChild(TXGameObject));
        Result.SetLODActor(Item.GetLODActor);
        Result.SetPlayer(FOwnerPlayer);
        Result.SetRunProperties(Item.GetProperties, NullVector, Actor, Material, Scale,
          DirectionUp, Dispersition, AutoChildren, Decal);
      end;
    end;
  end;
end;
{ @end $7C5238 }

{ @routine $7C52E4 TXGameObject_FastAddNewGameObject }
function TXGameObject.FastAddNewGameObject(const ObjectName, RaceName: AnsiString): TXGameObject;
var
  Race: TXRace;
  Item: TXObjectItem;
begin
  Race := gProject.Races.GetRaceByName(RaceName);
  if Race <> nil then
  begin
    Item := Race.GetObjectItemByBaseName(ObjectName);
    if Item <> nil then
    begin
      Result := TXGameObject(AddNewChild(TXGameObject));
      Result.SetLODActor(Item.GetLODActor);
      Result.FOwnerPlayer := TXPlayer(FOwnerPlayer);
      Result.SetRunProperties(Item.GetProperties, NullVector, nil, nil, nil, nil, nil, nil, nil);
    end;
  end;
end;
{ @end $7C52E4 }

{ @routine $7C5368 TXGameObject_SetActorProperty }
procedure TXGameObject.SetActorProperty(Value: TXActorProperty);
var
  I, EnabledCount, Choice, Seen: Integer;
begin
  if Assigned(Value) and FObjectData.GetPropertyEnabled(FObjectData.FActor) then
  begin
    SetLibActorName(Value.FLODActorName);
    FActor.SetActorIndex(0);
    FActor.SetActorName(Value.FDefaultMeshName);
    if Value.FRandomMeshName then
    begin
      EnabledCount := 0;
      for I := 0 to Value.GetCountUseableMeshes - 1 do
        if Value.GetUseableMesh(I) then Inc(EnabledCount);
      Choice := Random(EnabledCount);
      Seen := 0;
      for I := 0 to Value.GetCountUseableMeshes - 1 do
      begin
        if Seen = Choice then
        begin
          FActor.SetActorIndex(I);
          Break;
        end;
        if Value.GetUseableMesh(I) then Inc(Seen);
      end;
    end;
  end;
end;
{ @end $7C5368 }

{ @routine $7C5444 TXGameObject_SetMaterialProperty }
procedure TXGameObject.SetMaterialProperty(Value: TXMaterialProperty);
var
  Item: TXMeshMaterialProperty;
  Materials: TStrings;
begin
  if Assigned(Value) and FObjectData.GetPropertyEnabled(FObjectData.FMaterial) then
  begin
    SetMaterialIndex(0);
    Item := Value.GetMeshMaterial(FActor.FLOD);
    if Assigned(Item) then
    begin
      Materials := nil;
      FActor.SetMaterialName(Item.FDefaultMaterialName);
      if Item.FUseSeasonMaterial and Assigned(gProject.FMap.FSeasonSet) then
        begin
          if gProject.FMap.FSeasonSet.DefaultIndex = stSummer then Materials := Item.FUseableSummerMaterials
          else if gProject.FMap.FSeasonSet.DefaultIndex = stAutumn then Materials := Item.FUseableAutumnMaterials
          else if gProject.FMap.FSeasonSet.DefaultIndex = stWinter then Materials := Item.FUseableWinterMaterials
          else if gProject.FMap.FSeasonSet.DefaultIndex = stSpring then Materials := Item.FUseableSpringMaterials;
        end
      else
        Materials := Item.GetUseableMaterials;
      if Item.FRandomMaterialName and Assigned(Materials) and (Materials.Count > 0) then
        SetMaterialName(Materials[Random(Materials.Count)])
      else if Item.FUseSeasonMaterial then DoSeasonChanged;
    end;
  end;
end;
{ @end $7C5444 }

{ @routine $7C5594 TXGameObject_SetScaleProperty }
procedure TXGameObject.SetScaleProperty(Value: TXScaleProperty);
var
  Factor: Single;
begin
  if (Value <> nil) and FObjectData.GetPropertyEnabled(FObjectData.FScale) and FActive then
  begin
    FScale.SetDirectAffine(Value.FDefaultScale);
    if Value.FRandomScale and (Value.FMinScaleFactor <> Value.FMaxScaleFactor) then
      Factor := Min(Value.FMinScaleFactor, Value.FMaxScaleFactor) +
        Abs(Value.FMinScaleFactor - Value.FMaxScaleFactor) * Random
    else
      Factor := Value.FDefaultScaleFactor;
    FScale.FCoords[0] := FScale.FCoords[0] * Factor;
    FScale.FCoords[1] := FScale.FCoords[1] * Factor;
    FScale.FCoords[2] := FScale.FCoords[2] * Factor;
  end;
end;
{ @end $7C5594 }

{ @routine $7C5640 TXGameObject_SetDirectionUpProperty }
procedure TXGameObject.SetDirectionUpProperty(Value: TXDirectionUpProperty);
var Angle: Integer;
begin
  if Value = nil then Exit;
  if FObjectData.GetPropertyEnabled(FObjectData.FDirectionUp) and FActive then
  begin
    FDirection.FCoords := Value.FDirection;
    FUp.FCoords := Value.FUp;
    if Value.FRandomPitch then
    begin
      Angle := Random(360);
      if Value.FPitchStep > 0 then
      begin
        Angle := (Angle div OSWGeometry.Round(Value.FPitchStep)) * OSWGeometry.Round(Value.FPitchStep);
      end;
    end
    else Angle := OSWGeometry.Round(Value.FPitch);
    if Angle <> 0 then SetPitchAngle(Angle);
    if Value.FRandomTurn then
    begin
      Angle := Random(360);
      if Value.FTurnStep > 0 then
      begin
        Angle := (Angle div OSWGeometry.Round(Value.FTurnStep)) * OSWGeometry.Round(Value.FTurnStep);
      end;
    end
    else Angle := OSWGeometry.Round(Value.FTurn);
    if Angle <> 0 then SetRollAngle(Angle);
    if Value.FRandomRoll then
    begin
      Angle := Random(360);
      if Value.FRollStep > 0 then
      begin
        Angle := (Angle div OSWGeometry.Round(Value.FRollStep)) * OSWGeometry.Round(Value.FRollStep);
      end;
    end
    else Angle := OSWGeometry.Round(Value.FRoll);
    if Angle <> 0 then SetTurnAngle(Angle);
  end;
end;
{ @end $7C5640 }

{ @routine $7C57C4 TXGameObject_SetDispersitionProperty }
procedure TXGameObject.SetDispersitionProperty(Value: TXDispersitionProperty);
var
  Phase, SinAngle, Angle: Single;
  V: TAffineVector;
  Matrix: TAffineMatrix;
begin
  if Value <> nil then
    if FObjectData.GetPropertyEnabled(FObjectData.FDispersition) then
      if FActive then
        if Value.FMaximumAngle > 0 then
        begin
          if Value.FRandom then Angle := Random(OSWGeometry.Round(Value.FMaximumAngle))
          else Angle := Value.FAngle;
          SinAngle := Sin(OSWGeometry.DegToRad(Angle));
          Phase := Random * (2 * Pi);
          SetVector(V, Sin(Phase) * SinAngle, Cos(Phase) * SinAngle, -Cos(OSWGeometry.DegToRad(Angle)));
          SetVector(Matrix[0], FUp.AsAffineVector);
          SetVector(Matrix[1], FDirection.AsAffineVector);
          SetVector(Matrix[2], VectorCrossProduct(FUp.AsAffineVector, FDirection.AsAffineVector));
          V := VectorTransform(V, Matrix);
          FUp.SetDirectAffine(V);
        end;
end;
{ @end $7C57C4 }

{ @routine $7C5958 TXGameObject_SetAutoChildrenProperty }
procedure TXGameObject.SetAutoChildrenProperty(Value: TXAutoChildrenProperty);
var
  I: Integer;
  SavedChanges: TObjectChanges;
  Child: TXGameObject;
  Item: TXObjectItem;
  MeshName, MaterialName: AnsiString;
  Material: TXMaterialProperty;
  LOD: TXLODActorCollection;
  Children: TXMeshChildrenProperty;
  Entry: TXChildProperty;
  Race: TXRace;
begin
  Children := nil;
  if (Value <> nil) and FObjectData.GetPropertyEnabled(FObjectData.FAutoChildren) then
  begin
    Children := Value.Get(GetActorIndex);
    FSaveFlag := Value.FCustom;
  end;
  if (Children <> nil) and (Children.Count > 0) then
  begin
    DeleteGameObjects;
    for I := 0 to Children.Count - 1 do
    begin
      Entry := Children.Get(I);
      if (Entry <> nil) and ((Entry.FOption = achildRequered) or (Random(2) = 1)) and (Entry.FOption <> achildDisabled) then
      begin
        Race := gProject.Races.GetRaceByName(Entry.FRaceName);
        if Race <> nil then
        begin
          Item := Race.GetObjectItemByBaseName(Entry.FBaseName);
          if Item <> nil then
          begin
            SavedChanges := FChanges;
            FChanges := FChanges + [ocTransformation];
            Child := TXGameObject(AddNewChild(TXGameObject));
            FChanges := SavedChanges;
            Child.SetLODActor(Item.GetLODActor);
            Child.SetPlayer(FOwnerPlayer);
            if Entry.FRandomMeshName and (Entry.FMesh.Count > 0) then
              MeshName := Entry.FMesh[Random(Entry.FMesh.Count)]
            else MeshName := Entry.FDefaultMeshName;
            ChildActorProperty.Assign(Item.GetProperties.FActor);
            ChildActorProperty.FRandomMeshName := False;
            ChildActorProperty.FDefaultMeshName := MeshName;
            Material := nil;
            if (Length(Entry.FDefaultMaterialName) > 0) or
              (Entry.FRandomMaterialName and (Entry.FMaterials.Count > 0)) then
            begin
              LOD := Child.GetLODActor.GetActor(MeshName);
              if LOD <> nil then
              begin
                if Entry.FRandomMaterialName and (Entry.FMaterials.Count > 0) then
                  MaterialName := Entry.FMaterials[Random(Entry.FMaterials.Count)]
                else MaterialName := Entry.FDefaultMaterialName;
                if (LOD.Index >= 0) and (LOD.Index < Item.GetProperties.FMaterial.GetMeshMaterialsCount) then
                begin
                  Material := ChildMaterialProperty;
                  Material.Assign(Item.GetProperties.FMaterial);
                  Material.GetMeshMaterial(LOD.Index).FRandomMaterialName := False;
                  Material.GetMeshMaterial(LOD.Index).FDefaultMaterialName := MaterialName;
                end;
              end;
            end;
            Child.SetRunProperties(Item.GetProperties, NullVector, ChildActorProperty, Material, nil, nil, nil, nil, nil);
            if Length(Entry.FStartStateName) > 0 then Child.ExecuteState(Entry.FStartStateName);
          end;
        end;
      end;
    end;
  end;
end;
{ @end $7C5958 }

{ @routine $7C5C68 TXGameObject_SetDecalProperty }
procedure TXGameObject.SetDecalProperty(Value: TXDecalProperty);
var
  Name: AnsiString;
begin
  if (Value <> nil) and FObjectData.GetPropertyEnabled(FObjectData.FDecal) and FActive then
  begin
    if FDecal <> nil then
    begin
      TXDecalManager(gProject.GetDecalManager).DeleteDecalAndFree(FDecal);
      FDecal := nil;
    end;
    if Value.FRandomDecal and (Value.FDecalLibraryNames.Count > 0) then
      Name := Value.FDecalLibraryNames[Random(Value.FDecalLibraryNames.Count)]
    else
      Name := Value.FDefaultDecalName;
    FDecal := TXDecalManager(gProject.GetDecalManager).AddNewDecal(gProject.GetSpacePartition, Name);
    FDecal.Tag := PtrInt(Self);
    CoordinateChanged(FPosition);
  end;
end;
{ @end $7C5C68 }

{ @routine $7C5D70 TXGameObject_SetCollisionMaskProperty }
procedure TXGameObject.SetCollisionMaskProperty(Value: TXCollisionMaskProperty);
begin
  if FActive then
  begin
    if FCollisionData = DefaultCollisionInterface then
      FCollisionData := TXCollisionInterface.Create
    else
      FCollisionData.DeleteMaskFromWorld;
    FCollisionData.SetWorld(gProject.FMap.FWorld);
    FCollisionData.FOwner := Self;
    FCollisionData.SetMask(Value.FMask);
    FCollisionData.Priority := Value.FPriority;
    FCollisionData.BackgroundPriority := Value.FNullPriority;
    FCollisionData.FAngle := Value.FRotate;
    FCollisionData.FScale := Value.FScaleFactor;
    FCollisionData.FTransformFlags := Value.FTransformMaskOptions;
    FCollisionData.FMaskFlags := Value.FLayerOptions;
    FCollisionData.FFlags := Value.FOptions;
    FCollisionData.FMode := Value.FTestTypeOption;
    FCollisionData.PriorityComparison := Value.FTestPriorityOption;
    FCollisionData.FOnPlacementRejected := DoCollisionInterfaceFailed;
    Exit;
  end;
  if FCollisionData <> DefaultCollisionInterface then
  begin
    FCollisionData.Destroy;
    FCollisionData := DefaultCollisionInterface;
  end;
end;
{ @end $7C5D70 }

{ @routine $7C5E44 TXGameObject_SetMoveProperty }
procedure TXGameObject.SetMoveProperty(Value: TXMoveProperty);
begin
  if FActive then
  begin
    if FMoveData = DefaultTrackPoint then FMoveData := TXTrackPoint.Create(Self);
    FMoveData.FMoveRate := Value.FDistanceStepInterval;
    FMoveData.SetMoveStep(Value.FDistanceStep);
    FMoveData.FArrivalRadius := Value.FEpsilonDistance;
    SetVirtualDirection(Value.FVirtualDirection);
  end
  else if FMoveData <> DefaultTrackPoint then
  begin
    FMoveData.Destroy;
    FMoveData := DefaultTrackPoint;
  end;
end;
{ @end $7C5E44 }

{ @routine $7C5EC8 TXGameObject_SetRotateProperty }
procedure TXGameObject.SetRotateProperty(Value: TXRotateProperty);
begin
  if FActive then
  begin
    if FMoveData = DefaultTrackPoint then FMoveData := TXTrackPoint.Create(Self);
    FMoveData.FTurnRate := Value.FTurnStepInterval;
    FMoveData.FTurnSpeed := Value.FTurnStep;
    FMoveData.FDirectionCosine := Value.FEpsilonAngle;
    FLocalUp := Value.FVirtualUp;
  end
  else if FMoveData <> DefaultTrackPoint then
  begin
    FMoveData.Destroy;
    FMoveData := DefaultTrackPoint;
  end;
end;
{ @end $7C5EC8 }

{ @routine $7C5F54 TXGameObject_SetSoundProperty }
procedure TXGameObject.SetSoundProperty(Value: TXSoundProperty);
var
  SoundLibrary: TXSoundLibrary;
  Emitter: TOSWBSoundEmitter;
begin
  if (Length(Value.FSoundLibraryName) > 0) and (Length(Value.FSoundSourceName) > 0) then
  begin
    SoundLibrary := GetSoundLibrary;
    if SoundLibrary <> nil then
    begin
      Emitter := GetOrCreateSoundEmitter(-1, Self);
      Emitter.FSource.SetSoundLibrary(SoundLibrary);
      Emitter.FSource.SetSoundName(Value.FSoundSourceName);
      if Emitter.FSource.Sample <> nil then
        Emitter.FSource.Assign(Emitter.FSource.Sample);
      Emitter.FSource.SetVolumeRadius(Value.FSoundRadius);
      Emitter.FSource.SetVolume(Value.FSoundVolume);
      Emitter.SetPlaying(True, False, 0);
    end;
  end;
end;
{ @end $7C5F54 }

{ @routine $7C5FE8 TXGameObject_SetPFXProperty }
procedure TXGameObject.SetPFXProperty(Value: TXPFXProperty);
var
  Names: TStringList;
  Index: Integer;
  ItemClass: TOSWCollectionItemClass;
  Item: TOSWBaseBehaviour;
begin
  if Length(Trim(Value.FLibSourceName)) > 0 then
  begin
    Names := TStringList.Create;
    Names.CommaText := Value.FLibSourceName;
    for Index := 0 to Names.Count - 1 do
      if Length(Names[Index]) > 0 then
        gProject.Resources.FPFXSourceLibrary.GetOrCreateEffect(Self, Names[Index], Names[Index]);
    Names.Free;
  end;
  if Length(Trim(Value.FBehaviourClass)) > 0 then
  begin
    ItemClass := FindOSWCollectionItemClass(Value.FBehaviourClass);
    if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
    begin
      Item := TOSWBaseBehaviour(Behaviours.GetOrCreate(ItemClass));
      if Item <> nil then
      begin
        Item.Reset;
        if Value.FBehaviourStruct.GetCount > 0 then Item.LoadFromStruct(Value.FBehaviourStruct);
      end;
    end;
  end;
  if Length(Trim(Value.FEffectClass)) > 0 then
  begin
    ItemClass := FindOSWCollectionItemClass(Value.FEffectClass);
    if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
    begin
      Item := TOSWBaseBehaviour(Effects.GetOrCreate(ItemClass));
      if Item <> nil then
      begin
        Item.Reset;
        if Value.FEffectStruct.GetCount > 0 then Item.LoadFromStruct(Value.FEffectStruct);
      end;
    end;
  end;
  if (Value.FEffects <> nil) and (Value.FEffects.GetCount > 0) then
    for Index := 0 to Value.FEffects.GetCount - 1 do
    begin
      ItemClass := FindOSWCollectionItemClass(Value.FEffects.GetChildByIndex(Index).ReadAsString('ClassName', ''));
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      begin
        Item := TOSWBaseBehaviour(Effects.GetOrCreate(ItemClass));
        if Item <> nil then
        begin
          Item.Reset;
          if Value.FEffects.GetChildByIndex(Index).GetCount > 0 then
            Item.LoadFromStruct(Value.FEffects.GetChildByIndex(Index));
        end;
      end;
    end;
  if (Value.FBehaviours <> nil) and (Value.FBehaviours.GetCount > 0) then
    for Index := 0 to Value.FBehaviours.GetCount - 1 do
    begin
      ItemClass := FindOSWCollectionItemClass(Value.FBehaviours.GetChildByIndex(Index).ReadAsString('ClassName', ''));
      if (ItemClass <> nil) and TClass(ItemClass).InheritsFrom(TOSWBaseBehaviour) then
      begin
        Item := TOSWBaseBehaviour(Behaviours.GetOrCreate(ItemClass));
        if Item <> nil then
        begin
          Item.Reset;
          if Value.FBehaviours.GetChildByIndex(Index).GetCount > 0 then
            Item.LoadFromStruct(Value.FBehaviours.GetChildByIndex(Index));
        end;
      end;
    end;
  if Length(Trim(Value.FRunCode)) > 0 then Value.DoRunCode(Self);
end;
{ @end $7C5FE8 }

{ @routine $7C6368 TXGameObject_SetFrameAnimationProperty }
procedure TXGameObject.SetFrameAnimationProperty(Value: TXFrameAnimationProperty);
begin
  SetAnimationMode(Value.FDefaultFrameAnimationMode);
  SwitchToFrameAnimation(Value.FDefaultFrameAnimationName, Value.FRandomOffsetFrameAnimation = acsaRandom, True);
  FAnimationController.CycleList := gProject.Resources.FAnimationsLibrary.GetAnimationCyclesListName(Value.FFrameAnimationCyclesLibName);
  if FAnimationController.CycleList = nil then
    FAnimationController.CycleList := gProject.Resources.FAnimationsLibrary.DefaultCycles;
  if Length(Value.FDefaultFrameAnimationCycles) > 0 then
    FAnimationController.SwitchToAnimationCycles(Value.FDefaultFrameAnimationCycles, Value.FRandomOffsetFrameAnimationCycles, Value.FRandomOffsetFrameAnimation);
end;
{ @end $7C6368 }

{ @routine $7C63F0 TXGameObject_SetSelectionProperty }
procedure TXGameObject.SetSelectionProperty(Value: TXSelectionProperty);
var
  LibraryItem: TXMaterialLibraryInterfaceItem;
begin
  if (Value.FMaterial.MaterialLibrary = nil) and (Length(Value.FMaterialLibraryName) > 0) and
    (Length(Value.FMaterialName) > 0) then
  begin
    LibraryItem := gProject.Resources.FMaterialLibraryInterfaceCollection.GetItemsByName(Value.FMaterialLibraryName);
    if LibraryItem <> nil then
    begin
      if not LibraryItem.GetMaterialLibraryInterfaceLoaded then LibraryItem.SetMaterialLibraryInterfaceLoaded(True);
      Value.FMaterial.SetMaterialLibrary(LibraryItem.FMaterialLibrary.MaterialLibrary);
      Value.FMaterial.SetLibMaterialName(Value.FMaterialName);
    end;
  end;
end;
{ @end $7C63F0 }

{ @routine $7C6464 TXGameObject_SetCollisionMeshProperty }
procedure TXGameObject.SetCollisionMeshProperty(Value: TXCollisionMeshProperty);
var
  Space: TXSpaceChild;
begin
  if FSpatialData is TXSpaceChild then
  begin
    Space := TXSpaceChild(FSpatialData);
    Space.SetCollisionBoundingMode(Value.FBoundingMode);
    Space.SetCollisionBoundingData(Value.FBoundingData);
    Space.SetCollisionBoundingSpace(Value.FBoundingSpace);
    Space.SetCollisionCustomBoundingAABB(Value.FCustomBounds);
    Space.SetCollisionCustomBoundingSphere(Value.FCustomBoundingSphere);
    Space.SetCollisionDetection(Value.FDetection);
    Space.FCollisionMargin := Value.FUncollideDelta;
    Space.SetCameraCollider(Value.FUseCameraCollision);
    Space.SetNoSPCull(Value.FUseNoSPCull);
    Space.SetCustTransformed(Value.FUseCustTransformed);
    Space.SetCustAABBforSPDirect(Value.FUseCustAABBinSP);
    if Value.FDetection and Value.FCIEnabled then
    begin
      SetCollisionInertiaEnabled(True);
      FCollisionInertia.FCIMovable := Value.FCIMovable;
      FCollisionInertia.FCIMass := Value.FCIMass;
      FCollisionInertia.FCIIntersectRadius := Value.FCIIntersectRadius;
      FCollisionInertia.FCIMaxDistKoef := Value.FCIMaxDistKoef;
      FCollisionInertia.FCIDeltaStep := Value.FCIDeltaStep;
      FCollisionInertia.FCIRotationSpeed := Value.FCIRotationSpeed;
      FCollisionInertia.FCIStuckAngle := Value.FCIStuckAngle;
      FCollisionInertia.FCIEpsilonAngle := Value.FCIEpsilonAngle;
      FCollisionInertia.FCIEpsilonShift := Value.FCIEpsilonShift;
      FCollisionInertia.FCIEpsilonMove := Value.FCIEpsilonMove;
      FCollisionInertia.FCIDistExtPointEpsilon := Value.FCIDistExtPointEpsilon;
      FCollisionInertia.FCIAvoidPointMaxAngle := Value.FCIAvoidPointMaxAngle;
      FCollisionInertia.FCIMaxCollideCounter := Value.FCIMaxCollideCounter;
      FCollisionInertia.FCIMaxProcessObject := Value.FCIMaxProcessObject;
    end
    else SetCollisionInertiaEnabled(False);
  end;
  if Value.FDetection and Value.FRayCastIntersect and Value.FRayCastUsingTLF then FOnHeightChanged := RayCastUsingTLFFrameChanged
  else FOnHeightChanged := nil;
end;
{ @end $7C6464 }

{ @routine $7C65A4 TXGameObject_SetProperty }
procedure TXGameObject.SetProperty(Value: TXBaseProperty);
var
  Player: TXPlayer;
begin
  if Assigned(Value) then
  begin
    if (Value is TXMainProperty) and not FObjectData.GetPropertyStatic(FObjectData.FMain) then
    begin
      if FObjectData.FMain <> TXMainProperty(Value) then
      begin
        FObjectData.FMain.FBaseName := TXMainProperty(Value).FBaseName;
        FObjectData.FMain.FPriority := TXMainProperty(Value).FPriority;
        FObjectData.FMain.FPlayableObject := TXMainProperty(Value).FPlayableObject;
        FObjectData.FMain.FTargetObject := TXMainProperty(Value).FTargetObject;
        FObjectData.FMain.FCustomName := TXMainProperty(Value).FCustomName;
        Player := TXPlayer(TXPlayer(FOwnerPlayer).FOwner.GetPlayerByName(TXMainProperty(Value).FPlayerName));
        if Assigned(Player) then
        begin
          FObjectData.FMain.FRaceName := TXMainProperty(Value).FRaceName;
          FObjectData.FMain.FPlayerID := TXMainProperty(Value).FPlayerID;
          FObjectData.FMain.FPlayerName := TXMainProperty(Value).FPlayerName;
          SetPlayer(Player);
        end;
      end
      else if Assigned(FOwnerPlayer) then
      begin
        FObjectData.FMain.CustomName := FObjectData.FMain.BaseName + IntToStr(TXPlayer(FOwnerPlayer).GetPlayerIndex) + '.' + IntToStr(gProject.GetSpacePartition.FUniqIdCounter);
        FObjectData.FMain.FPlayerID := TXPlayer(FOwnerPlayer).GetPlayerIndex;
        FObjectData.FMain.FPlayerName := TXPlayer(FOwnerPlayer).FCurrentPlayerName;
      end;
    end
    else if (Value is TXDebugProperty) and FObjectData.GetPropertyEnabled(FObjectData.FDebug) then
    begin
      FObjectData.FDebug.AssignDynamic(Value);
      SetShowAxes(TXDebugProperty(Value).FDebugShowAxes);
    end
    else if (Value is TXStringProperty) and FObjectData.GetPropertyEnabled(FObjectData.FString) then
    begin
      FObjectData.FString.AssignDynamic(Value);
    end
    else if (Value is TXCollisionMaskProperty) and FObjectData.GetPropertyEnabled(FObjectData.FCollisionMask) then
    begin
      FObjectData.FCollisionMask.AssignDynamic(Value);
      SetCollisionMaskProperty(TXCollisionMaskProperty(Value));
    end
    else if (Value is TXActorProperty) and FObjectData.GetPropertyEnabled(FObjectData.FActor) then
    begin
      FObjectData.FActor.AssignDynamic(Value);
      SetActorProperty(TXActorProperty(Value));
    end
    else if (Value is TXMaterialProperty) and FObjectData.GetPropertyEnabled(FObjectData.FMaterial) then
    begin
      FObjectData.FMaterial.AssignDynamic(Value);
      SetMaterialProperty(TXMaterialProperty(Value));
    end
    else if (Value is TXStateMachineProperty) and FObjectData.GetPropertyEnabled(FObjectData.FStateMachine) then
    begin
      FObjectData.FStateMachine.AssignDynamic(Value);
      FObjectData.FStateMachine.FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
      if FActive and Assigned(FOwnerPlayer) and Assigned(FProgressSection) then
        TXPlayer(FOwnerPlayer).UpdateGameObject(Self);
    end
    else if (Value is TXMoveProperty) and FObjectData.GetPropertyEnabled(FObjectData.FMove) then
    begin
      FObjectData.FMove.AssignDynamic(Value);
      SetMoveProperty(TXMoveProperty(Value));
    end
    else if (Value is TXRotateProperty) and FObjectData.GetPropertyEnabled(FObjectData.FRotate) then
    begin
      FObjectData.FRotate.AssignDynamic(Value);
      SetRotateProperty(TXRotateProperty(Value));
    end
    else if (Value is TXSoundProperty) and FObjectData.GetPropertyEnabled(FObjectData.FSound) then
    begin
      FObjectData.FSound.AssignDynamic(Value);
      SetSoundProperty(TXSoundProperty(Value));
    end
    else if (Value is TXPFXProperty) and FObjectData.GetPropertyEnabled(FObjectData.FPFX) then
    begin
      FObjectData.FPFX.AssignDynamic(Value);
      SetPFXProperty(TXPFXProperty(Value));
    end
    else if (Value is TXFrameAnimationProperty) and FObjectData.GetPropertyEnabled(FObjectData.FFrameAnimation) then
    begin
      FObjectData.FFrameAnimation.AssignDynamic(Value);
      SetFrameAnimationProperty(TXFrameAnimationProperty(Value));
    end
    else if (Value is TXScaleProperty) and FObjectData.GetPropertyEnabled(FObjectData.FScale) then
    begin
      FObjectData.FScale.AssignDynamic(Value);
      SetScaleProperty(TXScaleProperty(Value));
    end
    else if (Value is TXDirectionUpProperty) and FObjectData.GetPropertyEnabled(FObjectData.FDirectionUp) then
    begin
      FObjectData.FDirectionUp.AssignDynamic(Value);
      SetDirectionUpProperty(TXDirectionUpProperty(Value));
    end
    else if (Value is TXDispersitionProperty) and FObjectData.GetPropertyEnabled(FObjectData.FDispersition) then
    begin
      FObjectData.FDispersition.AssignDynamic(Value);
      SetDispersitionProperty(TXDispersitionProperty(Value));
    end
    else if (Value is TXOffsetProperty) and FObjectData.GetPropertyEnabled(FObjectData.FOffset) then
    begin
      FObjectData.FOffset.AssignDynamic(Value);
      if FObjectData.FOffset.FAutoOffset then
      begin
        if FActive then
        begin
          case FObjectData.FOffset.FCollideOption of
            ocoTerrain: FGroundHeight := gProject.GetTerrain.GetOnRayCastGround;
            ocoWater: FGroundHeight := gProject.GetTerrain.GetOnRayCastWater;
            ocoTerrainWater: FGroundHeight := gProject.GetTerrain.GetOnRayCastGroundWater;
            ocoNone: FGroundHeight := nil;
          end;
        end
        else
        begin
          FGroundHeight := nil;
          FPosition.FCoords[0] := FPosition.FCoords[0] + FObjectData.FOffset.FOffset[0];
          FPosition.FCoords[1] := FPosition.FCoords[1] + FObjectData.FOffset.FOffset[1];
          FPosition.FCoords[2] := FPosition.FCoords[2] + FObjectData.FOffset.FOffset[2];
          if not VectorEquals(FObjectData.FOffset.FOffset, NullVector) then
          begin
            GetRootParent.SetUseNoChildrenRecTransformationChanged(False);
            SetUseIdentityMatrix(False);
          end;
        end;
      end
      else
        FGroundHeight := nil;
    end
    else if (Value is TXAutoChildrenProperty) and FObjectData.GetPropertyEnabled(FObjectData.FAutoChildren) then
    begin
      FObjectData.FAutoChildren.AssignDynamic(Value);
      SetAutoChildrenProperty(TXAutoChildrenProperty(Value));
    end
    else if (Value is TXSelectionProperty) and FObjectData.GetPropertyEnabled(FObjectData.FSelection) then
    begin
      FObjectData.FSelection.AssignDynamic(Value);
      SetSelectionProperty(TXSelectionProperty(Value));
    end
    else if (Value is TXDecalProperty) and FObjectData.GetPropertyEnabled(FObjectData.FDecal) then
    begin
      FObjectData.FDecal.AssignDynamic(Value);
      SetDecalProperty(TXDecalProperty(Value));
    end
    else if (Value is TXCmdsProperty) and FObjectData.GetPropertyEnabled(FObjectData.FCmds) then
    begin
      FObjectData.FCmds.AssignDynamic(Value);
    end
    else if (Value is TXCollisionMeshProperty) and FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) then
    begin
      FObjectData.FCollisionMesh.AssignDynamic(Value);
      SetCollisionMeshProperty(TXCollisionMeshProperty(Value));
    end;
  end;
end;
{ @end $7C65A4 }

{ @routine $7C6E28 TXGameObject_SetRunProperties }
procedure TXGameObject.SetRunProperties(Properties: TXProperties; Position: TAffineVector; Actor: TXActorProperty; Material: TXMaterialProperty; Scale: TXScaleProperty; DirectionUp: TXDirectionUpProperty; Dispersition: TXDispersitionProperty; AutoChildren: TXAutoChildrenProperty; Decal: TXDecalProperty);
begin
  if not Assigned(FOwnerPlayer) then Exit;
  FLastStateTime := gProject.Time;
  if FParent is TXGameObject then FActive := False
  else
  begin
    FActive := True;
    if FSpatialData is TXSpaceChild then TXSpaceChild(FSpatialData).FOnDestroy := OnDestroySpaceChild;
    SetUseNoChildrenRecTransformationChanged(True);
  end;
  FPosition.SetDirectAffine(Position);
  if Properties <> FObjectData then SetProperties(Properties);
  if not Assigned(Actor) then Actor := FObjectData.FActor;
  SetProperty(Actor);
  if not Assigned(Material) then Material := FObjectData.FMaterial;
  SetProperty(Material);
  if not Assigned(Scale) then Scale := FObjectData.FScale;
  SetProperty(Scale);
  if not Assigned(DirectionUp) then DirectionUp := FObjectData.FDirectionUp;
  SetProperty(DirectionUp);
  if not Assigned(Dispersition) then Dispersition := FObjectData.FDispersition;
  SetProperty(Dispersition);
  if not Assigned(AutoChildren) then AutoChildren := FObjectData.FAutoChildren;
  SetProperty(AutoChildren);
  if not Assigned(Decal) then Decal := FObjectData.FDecal;
  SetProperty(Decal);
  if FObjectData.GetPropertyEnabled(FObjectData.FFrameAnimation) then
  begin
    SetAnimationMode(FObjectData.FFrameAnimation.FDefaultFrameAnimationMode);
    SwitchToFrameAnimation(FObjectData.FFrameAnimation.FDefaultFrameAnimationName, FObjectData.FFrameAnimation.FRandomOffsetFrameAnimation = acsaRandom, True);
    FAnimationController.CycleList := gProject.Resources.FAnimationsLibrary.GetAnimationCyclesListName(FObjectData.FFrameAnimation.FFrameAnimationCyclesLibName);
    if FAnimationController.CycleList = nil then
      FAnimationController.CycleList := gProject.Resources.FAnimationsLibrary.DefaultCycles;
    if Length(FObjectData.FFrameAnimation.FDefaultFrameAnimationCycles) > 0 then
      FAnimationController.SwitchToAnimationCycles(FObjectData.FFrameAnimation.FDefaultFrameAnimationCycles, FObjectData.FFrameAnimation.FRandomOffsetFrameAnimationCycles, FObjectData.FFrameAnimation.FRandomOffsetFrameAnimation);
  end;
  if not Assigned(FAnimationController.CycleList) then
    FAnimationController.CycleList := gProject.Resources.FAnimationsLibrary.DefaultCycles;
  if GetStateMachineActive then
  begin
    if GetStateMachine <> nil then GetStateMachine.Compile;
    if (TXPlayer(FOwnerPlayer).GetProjectMode = pmEdit) and (Length(FObjectData.FStateMachine.FDesignInitStateName) > 0) then
      ExecuteState(FObjectData.FStateMachine.FDesignInitStateName)
    else if Length(FObjectData.FStateMachine.FInitStateName) > 0 then
      ExecuteState(FObjectData.FStateMachine.FInitStateName);
  end;
  if FActive then TXSpaceChild(FSpatialData).ClearFromSpaceSectors(True);
  FDirectionCacheDirty := True;
  if FActive then CoordinateChanged(FPosition);
  RequestPools;
  FActor.FTransitionFrame := -1;
  FActor.FStartFrame := -1;
  FActor.FEndFrame := -1;
  FActor.FLastFrame := -1;
end;
{ @end $7C6E28 }

{ @routine $7C7170 TXGameObject_SetProperties }
procedure TXGameObject.SetProperties(Properties: TXProperties);
begin
  if Assigned(FOwnerPlayer) then SetDirectProperties(Properties);
end;
{ @end $7C7170 }

{ @routine $7C7180 TXGameObject_SetDirectProperties }
procedure TXGameObject.SetDirectProperties(Properties: TXProperties);
begin
  if Assigned(Properties) then
  begin
    if not Assigned(FObjectData) then FObjectData := TXProperties.Create(Properties)
    else FObjectData.SetOwner(Properties);
    SetProperty(FObjectData.FMain);
    SetProperty(FObjectData.FDebug);
    SetProperty(FObjectData.FDesign);
    SetProperty(FObjectData.FString);
    SetProperty(nil);
    SetProperty(nil);
    SetProperty(FObjectData.FStateMachine);
    SetProperty(FObjectData.FMove);
    SetProperty(FObjectData.FRotate);
    SetProperty(FObjectData.FCollisionMask);
    SetProperty(FObjectData.FSound);
    SetProperty(FObjectData.FPFX);
    SetProperty(FObjectData.FFrameAnimation);
    SetProperty(nil);
    SetProperty(nil);
    SetProperty(nil);
    SetProperty(FObjectData.FOffset);
    SetProperty(nil);
    SetProperty(FObjectData.FSelection);
    SetProperty(nil);
    SetProperty(FObjectData.FCmds);
    SetProperty(FObjectData.FCollisionMesh);
  end
  else
  begin
    FObjectData.Free;
    FObjectData := nil;
  end;
end;
{ @end $7C7180 }

{ @routine $7C7300 TXGameObject_SetPlayer }
procedure TXGameObject.SetPlayer(Player: TObject);
begin
  if Player <> FOwnerPlayer then
  begin
    if FOwnerPlayer <> nil then TXPlayer(FOwnerPlayer).RemoveGameObject(Self);
    FOwnerPlayer := Player;
    FCollisionIndex1 := -1;
    FCollisionIndex2 := -1;
    if (Player <> nil) and (FObjectData <> nil) then
    begin
      if not FObjectData.GetPropertyStatic(FObjectData.FMain) then
        with TXPlayer(Player) do
        begin
          FObjectData.FMain.FPlayerName := FCurrentPlayerName;
          FObjectData.FMain.FPlayerID := GetPlayerIndex;
        end;
      if FActive then
        with TXPlayer(Player) do
        begin
          RemoveGameObject(Self);
          AddGameObject(Self);
        end;
    end;
  end;
end;
{ @end $7C7300 }

{ @routine $7C73A8 TXGameObject_GetGroupName }
function TXGameObject.GetGroupName: AnsiString;
begin
  if TXGroup(FGroup) <> nil then Result := TXGroup(FGroup).GroupName else Result := '';
end;
{ @end $7C73A8 }

procedure TXGameObject.SetCollisionInterface(Value: TXCollisionInterface);
begin
  if Value <> DefaultCollisionInterface then
    if FCollisionData <> DefaultCollisionInterface then
    begin
      FCollisionData.Assign(Value);
      DoCollisionInterfaceChanged;
    end;
end;

function TXGameObject.GetPositionOnWorld: TPoint;
begin
  Result.X := System.Round((Position.X + gProject.FMap.FWidth div 2) * Sqrt(gProject.FMap.CellsPerTile));
  Result.Y := System.Round((Position.Z + gProject.FMap.FHeight div 2) * Sqrt(gProject.FMap.CellsPerTile));
end;

function TXGameObject.VectorToWorldPoint(Value: TAffineVector): TPoint;
begin
  Result.X := System.Round((Value[0] + gProject.FMap.FWidth div 2) * Sqrt(gProject.FMap.CellsPerTile));
  Result.Y := System.Round((Value[2] + gProject.FMap.FHeight div 2) * Sqrt(gProject.FMap.CellsPerTile));
end;

{ @routine $7C73D0 TXGameObject_GetCmds }
function TXGameObject.GetCmds: TXCmds;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FCmds) then Result := FObjectData.FCmds.FCmds
  else Result := nil;
end;
{ @end $7C73D0 }

{ @routine $7C73FC TXGameObject_GetRace }
function TXGameObject.GetRace: TXRace;
begin
  Result := gProject.Races.GetRaceByName(GetRaceName);
end;
{ @end $7C73FC }

procedure TXGameObject.SetTrackPoint(Value: TXTrackPoint);
begin
  if Value <> DefaultTrackPoint then
    if FMoveData <> DefaultTrackPoint then
      FMoveData.Assign(Value);
end;

{ @routine $7C7458 TXGameObject_GetActorName }
function TXGameObject.GetActorName: AnsiString;
begin
  Result := FActor.GetActorName;
end;
{ @end $7C7458 }

{ @routine $7C7470 TXGameObject_SetActorName }
procedure TXGameObject.SetActorName(const Actorname: AnsiString);
begin
  FActor.SetActorName(Actorname);
  SetAutoChildrenProperty(FObjectData.FAutoChildren);
  StructureChanged;
end;
{ @end $7C7470 }

{ @routine $7C749C TXGameObject_GetActorIndex }
function TXGameObject.GetActorIndex: Integer;
begin
  Result := FActor.FLOD;
end;
{ @end $7C749C }

{ @routine $7C74AC TXGameObject_SetActorIndex }
procedure TXGameObject.SetActorIndex(Aindex: Integer);
begin
  FActor.SetActorIndex(Aindex);
  StructureChanged;
end;
{ @end $7C74AC }

{ @routine $7C74C8 TXGameObject_GetLibActorName }
function TXGameObject.GetLibActorName: AnsiString;
begin
  Result := GetLODActor.LibActorName;
end;
{ @end $7C74C8 }

{ @routine $7C74E8 TXGameObject_SetLibActorName }
procedure TXGameObject.SetLibActorName(const Lodactorname: AnsiString);
var
  Item: TXLODActorLibItem;
begin
  if gProject.Resources.FLODActorLibrary <> nil then
  begin
    Item := gProject.Resources.FLODActorLibrary.GetLibItemsByName(Lodactorname);
    if Item <> nil then
    begin
      if not Item.GetLODActorLoaded then Item.SetLODActorLoaded(True);
      FActor.ResetDeferredFrameBlend;
      SetLODActor(TXLODActor(Item.FActor));
      GetLODActor.SetMaterialIndex(FActor.FMaterialIndex);
      GetLODActor.SetCurrentFrame(FActor.FCurrentFrame);
      GetLODActor.CurrentFrameBlend := FActor.FTransitionFrame;
      GetLODActor.CurrentFrameDelta := FActor.FFrameDelta;
      GetLODActor.AnimationMode := FActor.FAnimationMode;
      RequestPools;
    end;
  end;
end;
{ @end $7C74E8 }

{ @routine $7C75C8 TXGameObject_SetLibActorIndex }
procedure TXGameObject.SetLibActorIndex(Index: Integer);
var
  Item: TXLODActorLibItem;
begin
  if gProject.Resources.FLODActorLibrary <> nil then
  begin
    Item := gProject.Resources.FLODActorLibrary.GetLibItems(Index);
    if Item <> nil then
    begin
      if not Item.GetLODActorLoaded then Item.SetLODActorLoaded(True);
      FActor.ResetDeferredFrameBlend;
      SetLODActor(TXLODActor(Item.FActor));
      GetLODActor.SetMaterialIndex(FActor.FMaterialIndex);
      GetLODActor.SetCurrentFrame(FActor.FCurrentFrame);
      GetLODActor.CurrentFrameBlend := FActor.FTransitionFrame;
      GetLODActor.CurrentFrameDelta := FActor.FFrameDelta;
      GetLODActor.AnimationMode := FActor.FAnimationMode;
      RequestPools;
    end;
  end;
end;
{ @end $7C75C8 }

{ @routine $7C76A8 TXGameObject_GetLODActor }
function TXGameObject.GetLODActor: TXLODActor;
begin
  Result := FActor.FMasterObject;
end;
{ @end $7C76A8 }

{ @routine $7C76B8 TXGameObject_SetLODActor }
procedure TXGameObject.SetLODActor(Value: TXLODActor);
begin
  FActor.FMasterObject := Value;
  if osIgnoreDepthBuffer in Value.ObjectStyle then IncludeObjectStyle(osIgnoreDepthBuffer) else ExcludeObjectStyle(osIgnoreDepthBuffer);
end;
{ @end $7C76B8 }

function TXGameObject.GetLODIndex: Integer;
begin
  Result := FActor.FPreviousLOD;
end;

{ @routine $7C76DC TXGameObject_SetLODIndex }
procedure TXGameObject.SetLODIndex(Index: Integer);
begin
  FActor.FPreviousLOD := Index;
end;
{ @end $7C76DC }

{ @routine $7C76EC TXGameObject_GetStartFrame }
function TXGameObject.GetStartFrame: Integer;
begin
  Result := FActor.AnimationStartFrame;
end;
{ @end $7C76EC }

{ @routine $7C76FC TXGameObject_SetStartFrame }
procedure TXGameObject.SetStartFrame(Frame: Integer);
begin
  FActor.AnimationStartFrame := Frame;
end;
{ @end $7C76FC }

{ @routine $7C770C TXGameObject_GetEndFrame }
function TXGameObject.GetEndFrame: Integer;
begin
  Result := FActor.AnimationEndFrame;
end;
{ @end $7C770C }

{ @routine $7C771C TXGameObject_SetEndFrame }
procedure TXGameObject.SetEndFrame(Frame: Integer);
begin
  FActor.AnimationEndFrame := Frame;
end;
{ @end $7C771C }

{ @routine $7C772C TXGameObject_GetCurrentFrame }
function TXGameObject.GetCurrentFrame: Integer;
begin
  Result := FActor.FCurrentFrame;
end;
{ @end $7C772C }

{ @routine $7C773C TXGameObject_SetCurrentFrame }
procedure TXGameObject.SetCurrentFrame(Value: Integer);
begin
  FActor.FCurrentFrame := Value;
end;
{ @end $7C773C }

{ @routine $7C774C TXGameObject_GetCurrentFrameBlend }
function TXGameObject.GetCurrentFrameBlend: Integer;
begin
  Result := FActor.FTransitionFrame;
end;
{ @end $7C774C }

{ @routine $7C775C TXGameObject_SetCurrentFrameBlend }
procedure TXGameObject.SetCurrentFrameBlend(Value: Integer);
begin
  FActor.FTransitionFrame := Value;
end;
{ @end $7C775C }

function TXGameObject.GetCurrentFrameDelta: Single;
begin
  Result := FActor.FFrameDelta;
end;

{ @routine $7C776C TXGameObject_SetCurrentFrameDelta }
procedure TXGameObject.SetCurrentFrameDelta(Value: Single);
begin
  FActor.FFrameDelta := Value;
end;
{ @end $7C776C }

{ @routine $7C7784 TXGameObject_GetAnimationMode }
function TXGameObject.GetAnimationMode: TActorAnimationMode;
begin
  Result := FActor.FAnimationMode;
end;
{ @end $7C7784 }

{ @routine $7C7794 TXGameObject_SetAnimationMode }
procedure TXGameObject.SetAnimationMode(Mode: TActorAnimationMode);
var
  I: Integer;
begin
  if Mode = aamNone then
  begin
    FActor.ResetDeferredFrameBlend;
    if FActor.FAnimationMode = aamPlayOnce then
    begin
      FActor.FCurrentFrame := FActor.AnimationEndFrame;
      FActor.SyncCurr;
    end;
  end;
  FActor.FAnimationMode := Mode;
  if not (FObjectData.GetPropertyEnabled(FObjectData.FFrameAnimation)) then Exit;
  if FActive then
  begin
    if FObjectData.FFrameAnimation.FChildren then
      for I := 1 to GetCount - 1 do
        TXGameObject(Get(I)).SetAnimationMode(Mode);
  end
  else
    with FObjectData.FFrameAnimation do
    begin
      if (FMode = fasoInherited) or (FMode = fasoAnimation) then FActor.FAnimationMode := TXGameObject(FParent).GetAnimationMode;
      if FChildren then
        for I := 1 to GetCount - 1 do
          TXGameObject(Get(I)).SetAnimationMode(FActor.FAnimationMode);
    end;
end;
{ @end $7C7794 }

function TXGameObject.GetFrameCount: Integer;
begin
  Result := FActor.FrameCount;
end;

{ @routine $7C7898 TXGameObject_GetFrameAnimationName }
function TXGameObject.GetFrameAnimationName: AnsiString;
begin
  Result := FActor.GetFrameAnimationName;
end;
{ @end $7C7898 }

{ @routine $7C78B0 TXGameObject_SetFrameAnimationName }
procedure TXGameObject.SetFrameAnimationName(const Name: AnsiString);
var
  I: Integer;
  ParentActor: TXLODProxyActor;
  Animation: TXFrameAnimationProperty;
begin
  Animation := FObjectData.FFrameAnimation;
  if not (FObjectData.GetPropertyEnabled(Animation)) then Exit;
  if FActive then
  begin
    FActor.SetFrameAnimationName(Name);
    if Animation.FChildren then
      for I := 1 to GetCount - 1 do
        TXGameObject(Get(I)).SetFrameAnimationName(Name);
  end
  else if (Animation.FMode = fasoInherited) or (Animation.FMode = fasoFrame) then
  begin
    FActor.DoSynchronize(TXGameObject(FParent).FActor);
    if TXGameObject(FParent).FActor.FMasterObject.AAGroup <> FActor.FMasterObject.AAGroup then
      FActor.SwitchAAGroup(TXGameObject(FParent).FActor.FMasterObject.AAGroup);
  end
  else if Animation.FMode = fasoAnimation then
    with FActor do
    begin
      ParentActor := TXGameObject(Self.FParent).FActor;
      FMinFrameBlend := ParentActor.FMinFrameBlend;
      FMaxFrameBlend := ParentActor.FMaxFrameBlend;
      FDeferredFrameBlend := ParentActor.FDeferredFrameBlend;
      FIntervalFactor := ParentActor.FIntervalFactor;
      FFrameDelta := ParentActor.FFrameDelta;
      FAnimationMode := ParentActor.FAnimationMode;
      if ParentActor.FTransitionFrame <> -1 then DoBlendAnimation;
      SwitchToAnimation(ParentActor.GetFrameAnimationName, True);
    end
  else if (Animation.FMode = fasoNone) then
    FActor.SetFrameAnimationName(Name);
  if Animation.FChildren then
    for I := 1 to GetCount - 1 do
      TXGameObject(Get(I)).SetFrameAnimationName(FActor.GetFrameAnimationName);
end;
{ @end $7C78B0 }

{ @routine $7C7AA0 TXGameObject_GetFrameAnimationIndex }
function TXGameObject.GetFrameAnimationIndex: Integer;
begin
  Result := FActor.CurrentAnimationIndex;
end;
{ @end $7C7AA0 }

{ @routine $7C7AB0 TXGameObject_SetFrameAnimationIndex }
procedure TXGameObject.SetFrameAnimationIndex(Index: Integer; Force: Boolean);
var
  I: Integer;
  ParentActor: TXLODProxyActor;
  Animation: TXFrameAnimationProperty;
begin
  Animation := FObjectData.FFrameAnimation;
  if not (FObjectData.GetPropertyEnabled(Animation)) then Exit;
  if FActive then
  begin
    FActor.SetFrameAnimationIndex(Index);
    if Animation.FChildren then
      for I := 1 to GetCount - 1 do
        TXGameObject(Get(I)).SetFrameAnimationIndex(Index, False);
  end
  else if (Animation.FMode = fasoInherited) or (Animation.FMode = fasoFrame) then
  begin
    FActor.DoSynchronize(TXGameObject(FParent).FActor);
    if TXGameObject(FParent).FActor.FMasterObject.AAGroup <> FActor.FMasterObject.AAGroup then
      FActor.SwitchAAGroup(TXGameObject(FParent).FActor.FMasterObject.AAGroup);
  end
  else if Animation.FMode = fasoAnimation then
    with FActor do
    begin
      ParentActor := TXGameObject(Self.FParent).FActor;
      FMinFrameBlend := ParentActor.FMinFrameBlend;
      FMaxFrameBlend := ParentActor.FMaxFrameBlend;
      FDeferredFrameBlend := ParentActor.FDeferredFrameBlend;
      FIntervalFactor := ParentActor.FIntervalFactor;
      FFrameDelta := ParentActor.FFrameDelta;
      FAnimationMode := ParentActor.FAnimationMode;
      if ParentActor.FTransitionFrame <> -1 then DoBlendAnimation;
      SwitchToAnimation(ParentActor.GetFrameAnimationName, True);
    end
  else if Force or (Animation.FMode = fasoNone) then
    FActor.SetFrameAnimationIndex(Index);
  if Animation.FChildren then
    for I := 1 to GetCount - 1 do
      TXGameObject(Get(I)).SetFrameAnimationIndex(FActor.CurrentAnimationIndex, False);
end;
{ @end $7C7AB0 }

{ @routine $7C7CA4 TXGameObject_GetMaterialName }
function TXGameObject.GetMaterialName: AnsiString;
begin
  Result := FActor.GetMaterialName;
end;
{ @end $7C7CA4 }

{ @routine $7C7CBC TXGameObject_SetMaterialName }
procedure TXGameObject.SetMaterialName(const Name: AnsiString);
begin
  FActor.SetMaterialName(Name);
  DoMaterialChanged;
end;
{ @end $7C7CBC }

{ @routine $7C7CD4 TXGameObject_GetMaterialIndex }
function TXGameObject.GetMaterialIndex: Integer;
begin
  Result := FActor.FMaterialIndex;
end;
{ @end $7C7CD4 }

{ @routine $7C7CE4 TXGameObject_SetMaterialIndex }
procedure TXGameObject.SetMaterialIndex(Index: Integer);
begin
  FActor.FMaterialIndex := Index;
  DoMaterialChanged;
end;
{ @end $7C7CE4 }

procedure TXGameObject.SetMaterialVariationIndex(Index: Integer);
var
  Item: TXMeshMaterialProperty;
  Materials: TStrings;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FMaterial) then
  begin
    Item := FObjectData.FMaterial.GetMeshMaterial(FActor.FLOD);
    if Assigned(Item) then
    begin
      Materials := nil;
      if Item.FUseSeasonMaterial and Assigned(gProject.FMap.FSeasonSet) then
      begin
        if gProject.FMap.FSeasonSet.DefaultIndex = stSummer then Materials := Item.FUseableSummerMaterials
        else if gProject.FMap.FSeasonSet.DefaultIndex = stAutumn then Materials := Item.FUseableAutumnMaterials
        else if gProject.FMap.FSeasonSet.DefaultIndex = stWinter then Materials := Item.FUseableWinterMaterials
        else if gProject.FMap.FSeasonSet.DefaultIndex = stSpring then Materials := Item.FUseableSpringMaterials;
      end
      else
        Materials := Item.GetUseableMaterials;
      if Assigned(Materials) and (Index < Materials.Count) then SetMaterialName(Materials[Index]);
    end;
  end;
end;

{ @routine $7C7CF8 TXGameObject_DoMaterialChanged }
procedure TXGameObject.DoMaterialChanged;
begin
  if IsImpPoolRequested then
  begin
    UnrequestImpPool;
    RequestImpPool;
  end;
  if IsMeshPoolRequested then
  begin
    UnrequestMeshPool;
    RequestMeshPool;
  end;
  if IsRSLODPoolRequested then
  begin
    UnRequestRSLODPool;
    RequestRSLODPool;
  end;
end;
{ @end $7C7CF8 }

function TXGameObject.GetOnMaterialChanged: TNotifyEvent;
begin
  Result := FActor.FOnMaterialChanged;
end;

procedure TXGameObject.SetOnMaterialChanged(const Value: TNotifyEvent);
begin
  FActor.FOnMaterialChanged := Value;
end;

{ @routine $7C7D48 TXGameObject_GetCustomName }
function TXGameObject.GetCustomName: AnsiString;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FMain) then Result := FObjectData.FMain.FCustomName
  else Result := '';
end;
{ @end $7C7D48 }

{ @routine $7C7D84 TXGameObject_SetCustomName }
procedure TXGameObject.SetCustomName(const Sname: AnsiString);
begin
  if not FObjectData.GetPropertyStatic(FObjectData.FMain) then FObjectData.FMain.FCustomName := Sname;
end;
{ @end $7C7D84 }

{ @routine $7C7DB8 TXGameObject_GetBaseName }
function TXGameObject.GetBaseName: AnsiString;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FMain) then Result := FObjectData.FMain.FBaseName
  else Result := '';
end;
{ @end $7C7DB8 }

procedure TXGameObject.SetBaseName(const Value: AnsiString);
begin
  if not FObjectData.GetPropertyStatic(FObjectData.FMain) then
    FObjectData.FMain.FBaseName := Value;
end;

{ @routine $7C7DF4 TXGameObject_GetRaceName }
function TXGameObject.GetRaceName: AnsiString;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FMain) then Result := FObjectData.FMain.FRaceName
  else Result := '';
end;
{ @end $7C7DF4 }

procedure TXGameObject.SetRaceName(const Value: AnsiString);
begin
  if not FObjectData.GetPropertyStatic(FObjectData.FMain) then
    FObjectData.FMain.FRaceName := Value;
end;

{ @routine $7C7E30 TXGameObject_SetPlayerName }
procedure TXGameObject.SetPlayerName(const Newplayername: AnsiString);
var
  Player: TXPlayer;
begin
  if FOwnerPlayer <> nil then
    Player := TXPlayer(FOwnerPlayer).FOwner.GetPlayerByName(Newplayername)
  else
    Player := nil;
  if Player <> nil then SetPlayer(Player);
end;
{ @end $7C7E30 }

{ @routine $7C7E58 TXGameObject_GetPlayerName }
function TXGameObject.GetPlayerName: AnsiString;
begin
  if FOwnerPlayer <> nil then Result := TXPlayer(FOwnerPlayer).FCurrentPlayerName else Result := '';
end;
{ @end $7C7E58 }

{ @routine $7C7E80 TXGameObject_GetPriority }
function TXGameObject.GetPriority: Integer;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FMain) then Result := FObjectData.FMain.FPriority
  else Result := 0;
end;
{ @end $7C7E80 }

procedure TXGameObject.SetPriority(Value: Integer);
begin
  if not FObjectData.GetPropertyStatic(FObjectData.FMain) then
    FObjectData.FMain.FPriority := Value;
end;

{ @routine $7C7EAC TXGameObject_GetPlayableObject }
function TXGameObject.GetPlayableObject: Boolean;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FMain) then
    Result := FObjectData.FMain.FPlayableObject
  else Result := False;
end;
{ @end $7C7EAC }

{ @routine $7C7ED8 TXGameObject_SetPlayableObject }
procedure TXGameObject.SetPlayableObject(Playableobject: Boolean);
begin
  if not FObjectData.GetPropertyStatic(FObjectData.FMain) and (Playableobject <> FObjectData.FMain.FPlayableObject) then
  begin
    if FActive then TXSpaceChild(FSpatialData).ClearFromSpaceSectors(True);
    FObjectData.FMain.FPlayableObject := Playableobject;
    if FActive then TXSpaceChild(FSpatialData).Update;
  end;
end;
{ @end $7C7ED8 }

{ @routine $7C7F3C TXGameObject_PositionChanged }
procedure TXGameObject.PositionChanged;
begin
  if FActive then
  begin
    if FDecal <> nil then FDecal.FPosition.SetAsAffineVector(FPosition.GetAsAffineVector);
    if Assigned(FGroundHeight) and not FMoveData.FUseTurnPosition then DoRayCast(False);
    {$IFDEF FPC}
    if (FObjectData.FOffset <> nil) and FObjectData.FOffset.FAutoExt and
       FObjectData.GetPropertyEnabled(FObjectData.FOffset) then
      with FObjectData.FOffset do
      begin
        if FAutoPlateauTerrain then DoPlateauTerrain(False);
        if FAutoNormalizeTerrain then DoRayCastNormalize(0, False);
        if FAutoDirectToCenter then DoDirectToCenter;
      end;
    {$ELSE}
    if FObjectData.GetPropertyEnabled(FObjectData.FOffset) then
      with FObjectData.FOffset do
        if FAutoExt then
        begin
          if FAutoPlateauTerrain then DoPlateauTerrain(False);
          if FAutoNormalizeTerrain then DoRayCastNormalize(0, False);
          if FAutoDirectToCenter then DoDirectToCenter;
        end;
    {$ENDIF}
  end;
end;
{ @end $7C7F3C }

{ @routine $7C7FE8 TXGameObject_CoordinateChanged }
procedure TXGameObject.CoordinateChanged(Sender: TOSWCoordinates);
begin
  if Sender = FPosition then
  begin
    if FCollisionParticipation then FCollisionInertia.PositionChanged;
    PositionChanged;
  end
  else if (Sender = FDirection) or (Sender = FUp) then
    FDirectionCacheDirty := True;
  inherited CoordinateChanged(Sender);
end;
{ @end $7C7FE8 }

{ @routine $7C8030 TXGameObject_TransformationChanged }
procedure TXGameObject.TransformationChanged;
begin
  if FActive then DoCollisionInterfaceChanged;
  inherited TransformationChanged;
end;
{ @end $7C8030 }

{ @routine $7C804C TXGameObject_SwitchToFrameAnimation }
procedure TXGameObject.SwitchToFrameAnimation(const Name: AnsiString; Progress, ResetBlend: Boolean);
begin
  if ResetBlend then FActor.DoBlendAnimation;
  SetFrameAnimationName(Name);
  if Progress then DoRandomOffsetFrameAnimation(AnimationRandomHalf);
end;
{ @end $7C804C }

{ @routine $7C8090 TXGameObject_SwitchToFrameAnimationByIndex }
procedure TXGameObject.SwitchToFrameAnimation(Index: Integer; Progress, ResetBlend: Boolean); // @identity SwitchToFrameAnimationByIndex
begin
  if ResetBlend then FActor.DoBlendAnimation;
  SetFrameAnimationIndex(Index, True);
  if Progress then DoRandomOffsetFrameAnimation(AnimationRandomHalf);
end;
{ @end $7C8090 }

{ @routine $7C80D8 TXGameObject_SetCurrentFramePosition }
procedure TXGameObject.SetCurrentFramePosition(Value: Single);
var
  Index: Integer;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FFrameAnimation) then
  begin
    FActor.SetCurrentFramePosition(Value);
    if not FActive and (FObjectData.FFrameAnimation.FMode <> fasoNone) then
      FActor.FIntervalFactor := TXGameObject(FParent).FActor.FIntervalFactor;
    if FObjectData.FFrameAnimation.FChildren then
      for Index := GetCount - 1 downto 1 do
        TXGameObject(Get(Index)).SetCurrentFramePosition(Value);
  end;
end;
{ @end $7C80D8 }

{ @routine $7C8170 TXGameObject_ResetFrameAnimationBlend }
procedure TXGameObject.ResetFrameAnimationBlend;
var
  I: Integer;
begin
  FActor.ResetDeferredFrameBlend;
  for I := GetCount - 1 downto 1 do TXGameObject(Get(I)).ResetFrameAnimationBlend;
end;
{ @end $7C8170 }

procedure TXGameObject.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXGameObject.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not FileStreamExists(FileName) then Exit;
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
  try
    LoadFromBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $7C81A4 TXGameObject_LoadFromBinStream }
function TXGameObject.LoadFromBinStream(Stream: TStream): Boolean;
var
  ObjectName, TypeName, CustomName, PlayerName, ReferenceType: AnsiString;
  Playable: Boolean;
  RefPlayer, RefObject, RefType, RefCustom, RefGroup, DecalName, ActorName, AnimationName: AnsiString;
  AnimationIndex: Integer;
  MaterialName: AnsiString;
  MaterialIndex: Integer;
  UnusedActorLocal: array[0..3] of Byte;
  ActorIndex: Integer;
  LODName: AnsiString;
  PreviousLOD: Integer;
  ReservedFlag1, ReservedFlag2: Boolean;
  SavedStart, SavedEnd: Integer;
  ActorType: TActorAnimationReference;
  CurrentFrame: Integer;
  FrameDelta: Single;
  Interpolation: TActorFrameInterpolation;
  FrameInterval: Integer;
  AnimationMode: TActorAnimationMode;
  Reserved1, Reserved2, Reserved3: Integer;
  ShowAxes, Visible: Boolean;
  ChildCount, Index, OtherIndex: Integer;
  ChildType, ChildName, ChildCustomName: AnsiString;
  Child: TXGameObject;
  Item: TXObjectItem;
  Direction, Up, Position, Scale, LocalDirection, LocalUp: TAffineVector;
  EnterAllySector: TXCollidedExecRQ;
  EnterAllyAngle: Single;
  EnterAllyStationary: Boolean;
  EnterEnemySector: TXCollidedExecRQ;
  EnterEnemyAngle: Single;
  EnterEnemyStationary: Boolean;
  EnterNeutralSector: TXCollidedExecRQ;
  EnterNeutralAngle: Single;
  EnterNeutralStationary: Boolean;
  ExitAllySector: TXCollidedExecRQ;
  ExitAllyAngle: Single;
  ExitAllyAlways: Boolean;
  ExitAllyStationary: Boolean;
  ExitEnemySector: TXCollidedExecRQ;
  ExitEnemyAngle: Single;
  ExitEnemyStationary: Boolean;
  ExitNeutralSector: TXCollidedExecRQ;
  ExitNeutralAngle: Single;
  ExitNeutralStationary: Boolean;
  Elapsed: Double;
  Flag: Boolean;
  Delay: Single;
  ScheduledState, Interval: Integer;
  MachineState: Byte;
  Uniforms: TXDynamicUniforms;
  FileVersion: Integer;
  OldActor: TXLODActor;
  Race: TXRace;
begin
  Result := True;
  if Assigned(Stream) then
  begin
    Result := True;
    EnterAllySector := cerqNone;
    EnterEnemySector := cerqNone;
    EnterNeutralSector := cerqNone;
    ExitAllySector := cerqNone;
    ExitEnemySector := cerqNone;
    ExitNeutralSector := cerqNone;
    FCollisionIndex1 := -1;
    FCollisionIndex2 := -1;
    CustomName := LoadStrStream(Stream);
    ObjectName := LoadStrStream(Stream);
    TypeName := LoadStrStream(Stream);
    PlayerName := LoadStrStream(Stream);
    Stream.Read(Playable, SizeOf(Playable));
    if GetStateMachine <> nil then GetStateMachine.LoadFromBinStream(Stream);
    if FObjectData.GetPropertyEnabled(FObjectData.FCollisionMask) then
      FCollisionData.SetMask(FObjectData.FCollisionMask.FMask)
    else
      FCollisionData.SetMask(nil);
    Stream.Read(Elapsed, SizeOf(Elapsed));
    FLastStateTime := TOSWCadencer(Scene.Cadencer).CurrentTime;
    ReferenceType := LoadStrStream(Stream);
    FStateTargetObject := nil;
    FLastCollisionOther := nil;
    if SameText(ReferenceType, cTargetType[ttGameObject]) then
    begin
      RefPlayer := LoadStrStream(Stream);
      RefObject := LoadStrStream(Stream);
      RefType := LoadStrStream(Stream);
      RefCustom := LoadStrStream(Stream);
      if Assigned(FOwnerPlayer) then TXPlayer(FOwnerPlayer).FOwner.AddToTargetInfoList(Self, ttGameObject, 0, 0, RefPlayer, RefCustom);
    end
    else if SameText(ReferenceType, cTargetType[ttGroup]) then
    begin
      RefGroup := LoadStrStream(Stream);
      if Assigned(FOwnerPlayer) then TXPlayer(FOwnerPlayer).FOwner.AddToTargetInfoList(Self, ttGroup, 0, 0, RefGroup, '');
    end
    else if SameText(ReferenceType, cTargetType[ttPlayer]) then
    begin
      RefPlayer := LoadStrStream(Stream);
      if Assigned(FOwnerPlayer) then TXPlayer(FOwnerPlayer).FOwner.AddToTargetInfoList(Self, ttPlayer, 0, 0, RefPlayer, '');
    end
    else if SameText(ReferenceType, cTargetType[ttObjectIndex]) then
    begin
      Stream.Read(Index, SizeOf(Index));
      Stream.Read(OtherIndex, SizeOf(OtherIndex));
      if Assigned(FOwnerPlayer) then TXPlayer(FOwnerPlayer).FOwner.AddToTargetInfoList(Self, ttObjectIndex, Index, OtherIndex, '', '');
    end
    else if SameText(ReferenceType, cTargetType[ttObjectUID]) then
    begin
      Stream.Read(Index, SizeOf(Index));
      if Assigned(FOwnerPlayer) then TXPlayer(FOwnerPlayer).FOwner.AddToTargetInfoList(Self, ttObjectUID, Index, 0, '', '');
    end
    else if SameText(ReferenceType, cTargetType[ttGroupHandle]) then
    begin
      Stream.Read(Index, SizeOf(Index));
      if Assigned(FOwnerPlayer) then TXPlayer(FOwnerPlayer).FOwner.AddToTargetInfoList(Self, ttGroupHandle, Index, 0, '', '');
    end
    else if SameText(ReferenceType, cTargetType[ttPlayerIndex]) then
    begin
      Stream.Read(Index, SizeOf(Index));
      if Assigned(FOwnerPlayer) then TXPlayer(FOwnerPlayer).FOwner.AddToTargetInfoList(Self, ttPlayerIndex, Index, 0, '', '');
    end;
    Stream.Read(FStateTargetPosition, SizeOf(TAffineVector));
    Stream.Read(FStateInterval, SizeOf(FStateInterval));
    Stream.Read(FPicked, SizeOf(FPicked));
    FPicked := False;
    ActorName := LoadStrStream(Stream);
    Stream.Read(ActorIndex, SizeOf(ActorIndex));
    Stream.Read(PreviousLOD, SizeOf(PreviousLOD));
    Stream.Read(ReservedFlag1, SizeOf(ReservedFlag1));
    Stream.Read(ReservedFlag2, SizeOf(ReservedFlag2));
    Stream.Read(SavedStart, SizeOf(SavedStart));
    Stream.Read(SavedEnd, SizeOf(SavedEnd));
    Stream.Read(ActorType, SizeOf(ActorType));
    Stream.Read(CurrentFrame, SizeOf(CurrentFrame));
    Stream.Read(FrameDelta, SizeOf(FrameDelta));
    Stream.Read(Interpolation, SizeOf(Interpolation));
    Stream.Read(FrameInterval, SizeOf(FrameInterval));
    Stream.Read(AnimationMode, SizeOf(AnimationMode));
    AnimationName := LoadStrStream(Stream);
    Stream.Read(AnimationIndex, SizeOf(AnimationIndex));
    MaterialName := LoadStrStream(Stream);
    Stream.Read(MaterialIndex, SizeOf(MaterialIndex));
    Stream.Read(MachineState, SizeOf(MachineState));
    Stream.Read(Interval, SizeOf(Interval));
    Stream.Read(Reserved1, SizeOf(Reserved1));
    Stream.Read(Reserved2, SizeOf(Reserved2));
    Stream.Read(Reserved3, SizeOf(Reserved3));
    LODName := LoadStrStream(Stream);
    Stream.Read(Direction, SizeOf(Direction));
    Stream.Read(Index, SizeOf(Index));
    if (gProject.GetSpacePartition <> nil) and (Index <> FUniqueID) then
      gProject.GetSpacePartition.ChangeUniqIDIndex(Self, Index);
    Stream.Read(Position, SizeOf(Position));
    Stream.Read(Delay, SizeOf(Delay));
    Stream.Read(Scale, SizeOf(Scale));
    Stream.Read(ShowAxes, SizeOf(ShowAxes));
    Stream.Read(ScheduledState, SizeOf(ScheduledState));
    Stream.Read(Up, SizeOf(Up));
    Stream.Read(Visible, SizeOf(Visible));
    Stream.Read(LocalUp, SizeOf(LocalUp));
    Stream.Read(LocalDirection, SizeOf(LocalDirection));
    FAnimationController.LoadFromBinStream(Stream);
    DecalName := LoadStrStream(Stream);
    if (DecalName <> '') and (DecalName <> 'null') then
    begin
      if not Assigned(FDecal) then
      begin
        FDecal := TXDecalManager(gProject.GetDecalManager).AddNewDecal(gProject.GetSpacePartition, DecalName);
        FDecal.Tag := PtrInt(Self);
        DecalName := FDecal.FName;
      end;
      FDecal.LoadFromBinStream(Stream);
      FDecal.FName := DecalName;
    end;
    FCollisionData.LoadFromBinStream(Stream);
    FMoveData.LoadFromBinStream(Stream);
    Stream.Read(EnterAllySector, SizeOf(EnterAllySector));
    Stream.Read(EnterAllyAngle, SizeOf(EnterAllyAngle));
    Stream.Read(EnterAllyStationary, SizeOf(EnterAllyStationary));
    Stream.Read(EnterEnemySector, SizeOf(EnterEnemySector));
    Stream.Read(EnterEnemyAngle, SizeOf(EnterEnemyAngle));
    Stream.Read(EnterEnemyStationary, SizeOf(EnterEnemyStationary));
    Stream.Read(EnterNeutralSector, SizeOf(EnterNeutralSector));
    Stream.Read(EnterNeutralAngle, SizeOf(EnterNeutralAngle));
    Stream.Read(EnterNeutralStationary, SizeOf(EnterNeutralStationary));
    Stream.Read(ExitAllySector, SizeOf(ExitAllySector));
    Stream.Read(ExitAllyAngle, SizeOf(ExitAllyAngle));
    Stream.Read(ExitAllyStationary, SizeOf(ExitAllyStationary));
    Stream.Read(ExitAllyAlways, SizeOf(ExitAllyAlways));
    Stream.Read(ExitEnemySector, SizeOf(ExitEnemySector));
    Stream.Read(ExitEnemyAngle, SizeOf(ExitEnemyAngle));
    Stream.Read(ExitEnemyStationary, SizeOf(ExitEnemyStationary));
    Stream.Read(ExitNeutralSector, SizeOf(ExitNeutralSector));
    Stream.Read(ExitNeutralAngle, SizeOf(ExitNeutralAngle));
    Stream.Read(ExitNeutralStationary, SizeOf(ExitNeutralStationary));
    if not FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) then
    begin
      LoadStrStream(Stream);
      LoadStrStream(Stream);
    end
    else
    begin
      SetCollidedStateName(LoadStrStream(Stream));
      SetUncollidedStateName(LoadStrStream(Stream));
    end;
    if FSpatialData is TXSpaceChild then
    begin
      TXSpaceChild(FSpatialData).LoadFromBinStream(Stream);
      if FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) and FObjectData.FCollisionMesh.FDetection and
         FObjectData.FCollisionMesh.FCIEnabled and not FObjectData.FCollisionMesh.FCIMovable and FCollisionParticipation then
      begin
        TXSpaceChild(FSpatialData).SetCollisionBoundingMode(FObjectData.FCollisionMesh.FBoundingMode);
        TXSpaceChild(FSpatialData).SetCollisionBoundingData(FObjectData.FCollisionMesh.FBoundingData);
        TXSpaceChild(FSpatialData).SetCollisionBoundingSpace(FObjectData.FCollisionMesh.FBoundingSpace);
        TXSpaceChild(FSpatialData).SetCollisionCustomBoundingAABB(FObjectData.FCollisionMesh.FCustomBounds);
        TXSpaceChild(FSpatialData).SetCollisionCustomBoundingSphere(FObjectData.FCollisionMesh.FCustomBoundingSphere);
        TXSpaceChild(FSpatialData).SetCollisionDetection(FObjectData.FCollisionMesh.FDetection);
        TXSpaceChild(FSpatialData).FCollisionMargin := FObjectData.FCollisionMesh.FUncollideDelta;
        TXSpaceChild(FSpatialData).SetCustAABBforSP(FObjectData.FCollisionMesh.FUseCustAABBinSP);
        TXSpaceChild(FSpatialData).SetCameraCollider(FObjectData.FCollisionMesh.FUseCameraCollision);
        TXSpaceChild(FSpatialData).SetNoSPCull(FObjectData.FCollisionMesh.FUseNoSPCull);
        TXSpaceChild(FSpatialData).SetCustTransformed(FObjectData.FCollisionMesh.FUseCustTransformed);
      end;
    end;
    Stream.Read(FStatesTagDirect, SizeOf(FStatesTagDirect));
    Stream.Read(FPrevStatesTag, SizeOf(FPrevStatesTag));
    Stream.Read(FStateChanges, SizeOf(FStateChanges));
    Stream.Read(FCollidedTag, SizeOf(FCollidedTag));
    Uniforms := nil;
    Stream.Read(Index, SizeOf(Index));
    if Index = 1 then
    begin
      Uniforms := TXDynamicUniforms.Create;
      Uniforms.LoadFromBinStream(Stream);
    end;
    Stream.Read(FileVersion, SizeOf(FileVersion));
    if FileVersion >= 1 then
    begin
      Stream.Read(FSaveFlag, SizeOf(FSaveFlag));
      if FSaveFlag then DeleteGameObjects;
    end;
    if FileVersion >= 2 then
    begin
      Stream.Read(Flag, SizeOf(Flag));
      SetUseIdentityMatrix(Flag);
      Stream.Read(Flag, SizeOf(Flag));
      SetUseNoChildrenRecTransformationChanged(Flag);
    end;
    if FileVersion >= 4 then Stream.Read(FSTArrowAngle, SizeOf(FSTArrowAngle));
    SetCustomName(CustomName);
    SetPlayableObject(Playable);
    if (LODName <> '') and not SameText(GetLibActorName, LODName) then
    begin
      OldActor := FActor.FMasterObject;
      SetLibActorName(LODName);
      if FActor.FMasterObject.AAGroup <> OldActor.AAGroup then OnLODActorChanged(FActor, OldActor);
    end;
    if FActor.FMasterObject.GetActorCount - 1 < ActorIndex then ActorIndex := 0;
    SetActorIndex(ActorIndex);
    if FActor.FMasterObject.GetActor(ActorIndex).GetCountLOD - 1 < PreviousLOD then PreviousLOD := 0;
    SetLODIndex(PreviousLOD);
    SetCurrentFrameDelta(FrameDelta);
    SetAnimationMode(AnimationMode);
    FActor.FTransitionFrame := -1;
    FActor.FLastFrame := -1;
    if FActive then
      if GetStateMachine <> nil then
      begin
        OtherIndex := FObjectData.FStateMachine.GetInLoadStateIndex;
        if OtherIndex >= 0 then
        begin
          Index := GetStateMachine.FCurrentStateIndex;
          DirectExecuteStateByIndex(OtherIndex);
          GetStateMachine.SetCurrentIndex(Index);
        end;
      end;
    Stream.Read(ChildCount, SizeOf(ChildCount));
    for Index := 0 to ChildCount - 1 do
    begin
      ChildType := LoadStrStream(Stream);
      ChildName := LoadStrStream(Stream);
      ChildCustomName := LoadStrStream(Stream);
      if not FSaveFlag then
        Child := FindChildGameObject(ChildType, ChildName, False)
      else
        Child := nil;
      if Assigned(Child) then
        Result := Child.LoadFromBinStream(Stream)
      else
      begin
        Race := gProject.Races.GetRaceByName(ChildType);
        if Assigned(Race) then
        begin
          Item := Race.GetObjectItemByBaseName(ChildName);
          if Assigned(Item) then
          begin
            Child := TXGameObject(AddNewChild(TXGameObject));
            Child.SetLODActor(Item.GetLODActor);
            Child.SetPlayer(FOwnerPlayer);
            Child.SetRunProperties(Item.GetProperties, NullVector, nil, nil, nil, nil, nil, nil, nil);
            Result := Child.LoadFromBinStream(Stream);
          end;
        end;
        if not Assigned(Child) then Result := False;
        if not Result then Break;
      end;
    end;
    if (FileVersion >= 2) and FObjectData.GetPropertyEnabled(FObjectData.FPFX) then
    begin
      if FObjectData.FPFX.FBehavioursStored then
      begin
        Stream.Read(Index, SizeOf(Index));
        if Index > 0 then ReadBehaviours(Stream);
      end;
      if FObjectData.FPFX.FEffectsStored then
      begin
        Stream.Read(Index, SizeOf(Index));
        if Index > 0 then ReadEffects(Stream);
      end;
    end;
    if Delay > 0 then TXPlayer(FOwnerPlayer).AddDelayGameObject(Self, Delay, ScheduledState - 1);
    SwitchToFrameAnimation(AnimationName, GetRandomOffsetFrameAnimation = acsaRandom, False);
    if FActor.FMasterObject.GetActorCount - 1 < ActorIndex then
    begin
      ActorIndex := 0;
      SetActorIndex(ActorIndex);
    end;
    if FActor.FMasterObject.GetActor(ActorIndex).GetCountLOD - 1 < PreviousLOD then PreviousLOD := 0;
    SetLODIndex(PreviousLOD);
    if SavedEnd > SavedStart then
      SetCurrentFrame(Trunc(GetStartFrame + (GetEndFrame - GetStartFrame) * ((CurrentFrame - SavedStart) / (SavedEnd - SavedStart))))
    else
      SetCurrentFrame(CurrentFrame);
    if FActive and (GetEndFrame - GetStartFrame > 0) and (FActor.FAnimationMode = aamNone) then
      for Index := 0 to GetCount - 1 do
        if (Get(Index) is TXGameObject) and
           TXGameObject(Get(Index)).FObjectData.FMain.FStaticObject and
           TXGameObject(Get(Index)).FObjectData.GetPropertyEnabled(TXGameObject(Get(Index)).FObjectData.FFrameAnimation) and
           (TXGameObject(Get(Index)).FObjectData.FFrameAnimation.FMode = fasoAnimation) and
           (TXGameObject(Get(Index)).GetEndFrame - TXGameObject(Get(Index)).GetStartFrame > 0) then
          TXGameObject(Get(Index)).SetCurrentFrame(TXGameObject(Get(Index)).GetStartFrame +
            Trunc((TXGameObject(Get(Index)).GetEndFrame - TXGameObject(Get(Index)).GetStartFrame) *
            ((GetCurrentFrame - GetStartFrame) / (GetEndFrame - GetStartFrame))));
    if FActor.GetMaterialLibrary <> nil then
    begin
      Index := FActor.GetMaterialLibrary.Materials.GetIndexMaterialByName(MaterialName);
      if (Index >= 0) and (Index < FActor.GetMaterialLibrary.Materials.Count) then SetMaterialIndex(Index);
    end;
    SetShowAxes(ShowAxes);
    SetVisible(Visible);
    FDirection.SetDirectAffine(Direction);
    FUp.SetDirectAffine(Up);
    FPosition.SetDirectAffine(Position);
    FScale.SetDirectAffine(Scale);
    FLocalDirection := LocalDirection;
    FLocalUp := LocalUp;
    if MachineState > 0 then
    begin
      SetStateMachineInterval(Interval);
      SetStateMachineActive(MachineState = 1);
    end;
    if FActive then DoSeasonChanged;
    CoordinateChanged(FDirection);
    CoordinateChanged(FPosition);
    RequestPools;
    if Assigned(DynamicUniforms) and Assigned(Uniforms) then
    begin
      DynamicUniforms.AssignWithCompare(Uniforms);
      Uniforms.Free;
    end
    else if Assigned(Uniforms) then
      Uniforms.Free;
    if FActive then PrepareChildrenDynamicUniforms;
    if FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) and not FObjectData.GetPropertyStatic(FObjectData.FCollisionMesh) then
    begin
      SetCollidedExecRQFr(EnterAllySector);
      SetCollidedExecRQFOVFr(EnterAllyAngle);
      SetCollidedExecMMNoneFr(EnterAllyStationary);
      SetCollidedExecRQEn(EnterEnemySector);
      SetCollidedExecRQFOVEn(EnterEnemyAngle);
      SetCollidedExecMMNoneEn(EnterEnemyStationary);
      SetCollidedExecRQNl(EnterNeutralSector);
      SetCollidedExecRQFOVNl(EnterNeutralAngle);
      SetCollidedExecMMNoneNl(EnterNeutralStationary);
      SetUnCollidedExecRQFr(ExitAllySector);
      SetUnCollidedExecRQFOVFr(ExitAllyAngle);
      SetUnCollidedExecMMNoneFr(ExitAllyStationary);
      SetUnCollidedExecRQTestAllFrontFr(ExitAllyAlways);
      SetUnCollidedExecRQEn(ExitEnemySector);
      SetUnCollidedExecRQFOVEn(ExitEnemyAngle);
      SetUnCollidedExecMMNoneEn(ExitEnemyStationary);
      SetUnCollidedExecRQNl(ExitNeutralSector);
      SetUnCollidedExecRQFOVNl(ExitNeutralAngle);
      SetUnCollidedExecMMNoneNl(ExitNeutralStationary);
    end;
  end;
end;
{ @end $7C81A4 }

{ @routine $7C965C TXGameObject_SaveToBinStream }
procedure TXGameObject.SaveToBinStream(Stream: TStream);
var
  Elapsed: Double;
  Flag: Boolean;
  Index, Count: Integer;
  Child: TXGameObject;
  FileVersion: Integer;
  MachineState: Byte;
  Interval, Reserved3, Reserved2, Reserved1: Integer;
  EnterAllySector: TXCollidedExecRQ;
  EnterAllyAngle: Single;
  EnterAllyStationary: Boolean;
  EnterEnemySector: TXCollidedExecRQ;
  EnterEnemyAngle: Single;
  EnterEnemyStationary: Boolean;
  EnterNeutralSector: TXCollidedExecRQ;
  EnterNeutralAngle: Single;
  EnterNeutralStationary: Boolean;
  ExitAllySector: TXCollidedExecRQ;
  ExitAllyAngle: Single;
  ExitAllyAlways: Boolean;
  ExitAllyStationary: Boolean;
  ExitEnemySector: TXCollidedExecRQ;
  ExitEnemyAngle: Single;
  ExitEnemyStationary: Boolean;
  ExitNeutralSector: TXCollidedExecRQ;
  ExitNeutralAngle: Single;
  ExitNeutralStationary: Boolean;
begin
  if Assigned(Stream) then
  begin
    SaveStrStream(Stream, GetCustomName);
    SaveStrStream(Stream, GetBaseName);
    SaveStrStream(Stream, GetRaceName);
    SaveStrStream(Stream, GetPlayerName);
    Flag := GetPlayableObject;
    Stream.Write(Flag, SizeOf(Flag));
    if (GetStateMachine <> nil) then GetStateMachine.SaveToBinStream(Stream);
    Elapsed := TOSWCadencer(Scene.Cadencer).CurrentTime - FLastStateTime;
    Stream.Write(Elapsed, SizeOf(Elapsed));
    if FStateTargetObject is TXGameObject then
    begin
      if TXGameObject(FStateTargetObject).FUniqueID > 0 then
      begin
        SaveStrStream(Stream, cTargetType[ttObjectUID]);
        Stream.Write(TXGameObject(FStateTargetObject).FUniqueID, SizeOf(TXGameObject(FStateTargetObject).FUniqueID));
      end
      else if Assigned(TXGameObject(FStateTargetObject).FOwnerPlayer) then
      begin
        SaveStrStream(Stream, cTargetType[ttObjectIndex]);
        Index := TXPlayer(TXGameObject(FStateTargetObject).FOwnerPlayer).GetPlayerIndex;
        Stream.Write(Index, SizeOf(Index));
        Index := TXPlayer(TXGameObject(FStateTargetObject).FOwnerPlayer).IndexOfGameObject(TXGameObject(FStateTargetObject));
        Stream.Write(Index, SizeOf(Index));
      end
      else
      begin
        SaveStrStream(Stream, cTargetType[ttGameObject]);
        SaveStrStream(Stream, TXGameObject(FStateTargetObject).GetPlayerName);
        SaveStrStream(Stream, TXGameObject(FStateTargetObject).GetBaseName);
        SaveStrStream(Stream, TXGameObject(FStateTargetObject).GetRaceName);
        SaveStrStream(Stream, TXGameObject(FStateTargetObject).GetCustomName);
      end;
    end
    else if FStateTargetObject is TXGroup then
    begin
      SaveStrStream(Stream, cTargetType[ttGroupHandle]);
      Index := GetScriptHandleByGroup(TXGroup(FStateTargetObject));
      Stream.Write(Index, SizeOf(Index));
    end
    else if FStateTargetObject is TXPlayer then
    begin
      SaveStrStream(Stream, cTargetType[ttPlayerIndex]);
      Index := TXPlayer(FStateTargetObject).GetPlayerIndex;
      Stream.Write(Index, SizeOf(Index));
    end
    else
      SaveStrStream(Stream, '');
    Stream.Write(FStateTargetPosition, SizeOf(TAffineVector));
    Stream.Write(FStateInterval, SizeOf(FStateInterval));
    Stream.Write(FPicked, SizeOf(FPicked));
    SaveStrStream(Stream, GetActorName);
    Stream.Write(FActor.FLOD, SizeOf(FActor.FLOD));
    Stream.Write(FActor.FPreviousLOD, SizeOf(FActor.FPreviousLOD));
    Stream.Write(Flag, SizeOf(Flag));
    Stream.Write(Flag, SizeOf(Flag));
    Stream.Write(FActor.AnimationStartFrame, SizeOf(FActor.AnimationStartFrame));
    Stream.Write(FActor.AnimationEndFrame, SizeOf(FActor.AnimationEndFrame));
    Stream.Write(FActor.FMasterObject.FActorType, SizeOf(FActor.FMasterObject.FActorType));
    Stream.Write(FActor.FCurrentFrame, SizeOf(FActor.FCurrentFrame));
    Stream.Write(FActor.FFrameDelta, SizeOf(FActor.FFrameDelta));
    Stream.Write(FActor.FMasterObject.FrameInterpolation, SizeOf(FActor.FMasterObject.FrameInterpolation));
    Stream.Write(FActor.FMasterObject.FInterval, SizeOf(FActor.FMasterObject.FInterval));
    Stream.Write(FActor.FAnimationMode, SizeOf(FActor.FAnimationMode));
    SaveStrStream(Stream, GetFrameAnimationName);
    Index := GetFrameAnimationIndex;
    Stream.Write(Index, SizeOf(Index));
    if (FActor.GetMaterialLibrary <> nil) and (FActor.FMaterialIndex >= 0) and
       (FActor.FMaterialIndex < FActor.GetMaterialLibrary.Materials.Count) then
      SaveStrStream(Stream, GetMaterialName)
    else
      SaveStrStream(Stream, '');
    Index := GetMaterialIndex;
    Stream.Write(Index, SizeOf(Index));
    Reserved1 := 0;
    Reserved2 := 0;
    Reserved3 := 0;
    if Assigned(FObjectData.FStateMachine) then
    begin
      Interval := FObjectData.FStateMachine.FInterval;
      if FObjectData.FStateMachine.FActive then MachineState := 1 else MachineState := 2;
    end
    else
    begin
      Interval := 0;
      MachineState := 0;
    end;
    Stream.Write(MachineState, SizeOf(MachineState));
    Stream.Write(Interval, SizeOf(Interval));
    Stream.Write(Reserved1, SizeOf(Reserved1));
    Stream.Write(Reserved2, SizeOf(Reserved2));
    Stream.Write(Reserved3, SizeOf(Reserved3));
    SaveStrStream(Stream, GetLibActorName);
    Stream.Write(FDirection.FCoords[0], SizeOf(FDirection.FCoords[0]));
    Stream.Write(FDirection.FCoords[1], SizeOf(FDirection.FCoords[1]));
    Stream.Write(FDirection.FCoords[2], SizeOf(FDirection.FCoords[2]));
    Stream.Write(FUniqueID, SizeOf(FUniqueID));
    Stream.Write(FPosition.FCoords[0], SizeOf(FPosition.FCoords[0]));
    Stream.Write(FPosition.FCoords[1], SizeOf(FPosition.FCoords[1]));
    Stream.Write(FPosition.FCoords[2], SizeOf(FPosition.FCoords[2]));
    Stream.Write(FScheduledDelay, SizeOf(FScheduledDelay));
    Stream.Write(FScale.FCoords[0], SizeOf(FScale.FCoords[0]));
    Stream.Write(FScale.FCoords[1], SizeOf(FScale.FCoords[1]));
    Stream.Write(FScale.FCoords[2], SizeOf(FScale.FCoords[2]));
    Flag := FShowAxes;
    Stream.Write(Flag, SizeOf(Flag));
    Stream.Write(FScheduledState, SizeOf(FScheduledState));
    Stream.Write(FUp.FCoords[0], SizeOf(FUp.FCoords[0]));
    Stream.Write(FUp.FCoords[1], SizeOf(FUp.FCoords[1]));
    Stream.Write(FUp.FCoords[2], SizeOf(FUp.FCoords[2]));
    Flag := FVisible;
    Stream.Write(Flag, SizeOf(Flag));
    Stream.Write(FLocalUp, SizeOf(FLocalUp));
    Stream.Write(FLocalDirection, SizeOf(FLocalDirection));
    FAnimationController.SaveToBinStream(Stream);
    if Assigned(FDecal) then
    begin
      SaveStrStream(Stream, FDecal.FName);
      FDecal.SaveToBinStream(Stream);
    end
    else
      SaveStrStream(Stream, '');
    FCollisionData.SaveToBinStream(Stream);
    FMoveData.SaveToBinStream(Stream);
    if FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) then
    begin
      EnterAllySector := GetCollidedExecRQFr;
      EnterAllyAngle := GetCollidedExecRQFOVFr;
      EnterAllyStationary := GetCollidedExecMMNoneFr;
      EnterEnemySector := GetCollidedExecRQEn;
      EnterEnemyAngle := GetCollidedExecRQFOVEn;
      EnterEnemyStationary := GetCollidedExecMMNoneEn;
      EnterNeutralSector := GetCollidedExecRQNl;
      EnterNeutralAngle := GetCollidedExecRQFOVNl;
      EnterNeutralStationary := GetCollidedExecMMNoneNl;
      ExitAllySector := GetUnCollidedExecRQFr;
      ExitAllyAngle := GetUnCollidedExecRQFOVFr;
      ExitAllyStationary := GetUnCollidedExecMMNoneFr;
      ExitAllyAlways := GetUnCollidedExecRQTestAllFrontFr;
      ExitEnemySector := GetUnCollidedExecRQEn;
      ExitEnemyAngle := GetUnCollidedExecRQFOVEn;
      ExitEnemyStationary := GetUnCollidedExecMMNoneEn;
      ExitNeutralSector := GetUnCollidedExecRQNl;
      ExitNeutralAngle := GetUnCollidedExecRQFOVNl;
      ExitNeutralStationary := GetUnCollidedExecMMNoneNl;
    end;
    Stream.Write(EnterAllySector, SizeOf(EnterAllySector));
    Stream.Write(EnterAllyAngle, SizeOf(EnterAllyAngle));
    Stream.Write(EnterAllyStationary, SizeOf(EnterAllyStationary));
    Stream.Write(EnterEnemySector, SizeOf(EnterEnemySector));
    Stream.Write(EnterEnemyAngle, SizeOf(EnterEnemyAngle));
    Stream.Write(EnterEnemyStationary, SizeOf(EnterEnemyStationary));
    Stream.Write(EnterNeutralSector, SizeOf(EnterNeutralSector));
    Stream.Write(EnterNeutralAngle, SizeOf(EnterNeutralAngle));
    Stream.Write(EnterNeutralStationary, SizeOf(EnterNeutralStationary));
    Stream.Write(ExitAllySector, SizeOf(ExitAllySector));
    Stream.Write(ExitAllyAngle, SizeOf(ExitAllyAngle));
    Stream.Write(ExitAllyStationary, SizeOf(ExitAllyStationary));
    Stream.Write(ExitAllyAlways, SizeOf(ExitAllyAlways));
    Stream.Write(ExitEnemySector, SizeOf(ExitEnemySector));
    Stream.Write(ExitEnemyAngle, SizeOf(ExitEnemyAngle));
    Stream.Write(ExitEnemyStationary, SizeOf(ExitEnemyStationary));
    Stream.Write(ExitNeutralSector, SizeOf(ExitNeutralSector));
    Stream.Write(ExitNeutralAngle, SizeOf(ExitNeutralAngle));
    Stream.Write(ExitNeutralStationary, SizeOf(ExitNeutralStationary));
    if not FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) then
    begin
      SaveStrStream(Stream, '');
      SaveStrStream(Stream, '');
    end
    else
    begin
      SaveStrStream(Stream, GetCollidedStateName);
      SaveStrStream(Stream, GetUncollidedStateName);
    end;
    if FSpatialData is TXSpaceChild then TXSpaceChild(FSpatialData).SaveToBinStream(Stream);
    Stream.Write(FStatesTagDirect, SizeOf(FStatesTagDirect));
    Stream.Write(FPrevStatesTag, SizeOf(FPrevStatesTag));
    Stream.Write(FStateChanges, SizeOf(FStateChanges));
    Stream.Write(FCollidedTag, SizeOf(FCollidedTag));
    if Assigned(DynamicUniforms) then
    begin
      Index := 1;
      Stream.Write(Index, SizeOf(Index));
      DynamicUniforms.SaveToBinStream(Stream);
    end
    else
    begin
      Index := 0;
      Stream.Write(Index, SizeOf(Index));
    end;
    FileVersion := 4;
    Stream.Write(FileVersion, SizeOf(FileVersion));
    Stream.Write(FSaveFlag, SizeOf(FSaveFlag));
    Flag := GetUseIdentityMatrix;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := GetUseNoChildrenRecTransformationChanged;
    Stream.Write(Flag, SizeOf(Flag));
    Stream.Write(FSTArrowAngle, SizeOf(FSTArrowAngle));
    Count := 0;
    for Index := 0 to GetCount - 1 do
      if (Get(Index) is TXGameObject) and
         not TXGameObject(Get(Index)).FObjectData.FMain.FStaticObject then
        Count := Count + 1;
    Stream.Write(Count, SizeOf(Count));
    if Count > 0 then
      for Index := 0 to GetCount - 1 do
        if (Get(Index) is TXGameObject) and
         not TXGameObject(Get(Index)).FObjectData.FMain.FStaticObject then
        begin
          Child := TXGameObject(Get(Index));
          SaveStrStream(Stream, Child.GetRaceName);
          SaveStrStream(Stream, Child.GetBaseName);
          SaveStrStream(Stream, Child.GetCustomName);
          Child.SaveToBinStream(Stream);
        end;
    if FObjectData.GetPropertyEnabled(FObjectData.FPFX) then
    begin
      if FObjectData.FPFX.FBehavioursStored then
      begin
        if GetBehavioursStored then Count := Behaviours.FCount else Count := 0;
        Stream.Write(Count, SizeOf(Count));
        if Count > 0 then WriteBehaviours(Stream);
      end;
      if FObjectData.FPFX.FEffectsStored then
      begin
        if GetEffectsStored then Count := Effects.FCount else Count := 0;
        Stream.Write(Count, SizeOf(Count));
        if Count > 0 then WriteEffects(Stream);
      end;
    end;
  end;
end;
{ @end $7C965C }

{ @routine $7CA2D8 TXGameObject_TagStatesChangedExecuteState }
procedure TXGameObject.TagStatesChangedExecuteState;
begin
  if FObjectData.FStateMachine <> nil then
    DirectExecuteStateByIndex(FObjectData.FStateMachine.GetTagChangedStateIndex);
end;
{ @end $7CA2D8 }

{ @routine $7CA2FC TXGameObject_SwitchToState }
procedure TXGameObject.SwitchToState(const Name: AnsiString);
begin
  FObjectData.FStateMachine.FStateMachine.SwitchToState(Name);
end;
{ @end $7CA2FC }

{ @routine $7CA310 TXGameObject_ExecuteState }
procedure TXGameObject.ExecuteState(const Name: AnsiString);
var
  Times: TProgressTimes;
begin
  Times.DeltaTime := gProject.FDeltaTime;
  Times.NewTime := gProject.Time;
  SwitchToState(Name);
  DoStateMachineProgress(Times);
end;
{ @end $7CA310 }

{ @routine $7CA360 TXGameObject_DirectExecuteState }
procedure TXGameObject.DirectExecuteState(const Script: AnsiString);
begin
  SwitchToState(Script);
  DirectStateMachineEvaluate;
end;
{ @end $7CA360 }

{ @routine $7CA374 TXGameObject_DirectExecuteStateByIndex }
procedure TXGameObject.DirectExecuteStateByIndex(Index: Integer);
begin
  SwitchToStateByIndex(Index);
  DirectStateMachineEvaluate;
end;
{ @end $7CA374 }

{ @routine $7CA388 TXGameObject_DelayExecuteStateByIndex }
procedure TXGameObject.DelayExecuteStateByIndex(Index: Integer; Delay: Single);
var
  PreviousState: Integer;
begin
  if FScheduledDelay > 0.0 then
  begin
    PreviousState := FScheduledState;
    TXPlayer(FOwnerPlayer).RemoveDelayGameObject(Self);
    FObjectData.FStateMachine.FStateMachine.SwitchToStateByIndex(PreviousState - 1);
    FObjectData.FStateMachine.FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
    FObjectData.FStateMachine.FStateMachine.Evaluate;
  end;
  if Index >= 0 then
    if Delay <= 0.0 then
      ExecuteStateByIndex(Index)
    else
      TXPlayer(FOwnerPlayer).AddDelayGameObject(Self, Delay, Index);
end;
{ @end $7CA388 }

{ @routine $7CA418 TXGameObject_DelayExecuteState }
procedure TXGameObject.DelayExecuteState(const StateName: AnsiString; Delay: Single);
var
  Index: Integer;
begin
  if FScheduledDelay > 0.0 then
  begin
    Index := FScheduledState;
    TXPlayer(FOwnerPlayer).RemoveDelayGameObject(Self);
    FObjectData.FStateMachine.FStateMachine.SwitchToStateByIndex(Index - 1);
    FObjectData.FStateMachine.FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
    FObjectData.FStateMachine.FStateMachine.Evaluate;
  end;
  Index := FObjectData.FStateMachine.FStateMachine.IndexOfState(StateName);
  if Index >= 0 then
    if Delay <= 0.0 then
      ExecuteStateByIndex(Index)
    else
      TXPlayer(FOwnerPlayer).AddDelayGameObject(Self, Delay, Index);
end;
{ @end $7CA418 }

{ @routine $7CA4C0 TXGameObject_CancelDelayExecuteState }
procedure TXGameObject.CancelDelayExecuteState;
begin
  if FScheduledDelay > 0.0 then
    TXPlayer(FOwnerPlayer).RemoveDelayGameObject(Self);
end;
{ @end $7CA4C0 }

{ @routine $7CA4E4 TXGameObject_SwitchToStateByIndex }
procedure TXGameObject.SwitchToStateByIndex(Index: Integer);
begin
  FObjectData.FStateMachine.FStateMachine.SwitchToStateByIndex(Index);
end;
{ @end $7CA4E4 }

{ @routine $7CA4F8 TXGameObject_ExecuteStateByIndex }
procedure TXGameObject.ExecuteStateByIndex(Index: Integer);
var
  Times: TProgressTimes;
begin
  Times.DeltaTime := gProject.FDeltaTime;
  Times.NewTime := gProject.Time;
  SwitchToStateByIndex(Index);
  DoStateMachineProgress(Times);
end;
{ @end $7CA4F8 }

{ @routine $7CA548 TXGameObject_SetStateTargetObject }
procedure TXGameObject.SetStateTargetObject(Value: TObject);
begin
  if Value <> FStateTargetObject then
  begin
    FStateChanges := FStateChanges + [gotuSTO, gotuNeedToRecord];
    FStateTargetObject := Value;
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    if Value <> nil then
      WakeGameObjectStateMachineOnOrder(Self);
    {$ENDIF}
  end;
end;
{ @end $7CA548 }

{ @routine $7CA574 TXGameObject_SetStateTargetPosition }
procedure TXGameObject.SetStateTargetPosition(const Value: TAffineVector);
begin
  if not VectorEquals(FStateTargetPosition, Value) then
  begin
    FStateChanges := FStateChanges + [gotuSTP, gotuNeedToRecord];
    FStateTargetPosition[0] := Value[0];
    FStateTargetPosition[1] := Value[1];
    FStateTargetPosition[2] := Value[2];
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    WakeGameObjectStateMachineOnOrder(Self);
    {$ENDIF}
  end;
end;
{ @end $7CA574 }

{ @routine $7CA5C0 TXGameObject_SetStateTargetPositionXZ }
procedure TXGameObject.SetStateTargetPositionXZ(X, Z: Single);
begin
  if (FStateTargetPosition[0] <> X) or (FStateTargetPosition[2] <> Z) then
  begin
    FStateChanges := FStateChanges + [gotuSTP, gotuNeedToRecord];
    FStateTargetPosition[0] := X;
    FStateTargetPosition[2] := Z;
    {$IFDEF FAST_UNIT_RESPONSE_WIN64}
    WakeGameObjectStateMachineOnOrder(Self);
    {$ENDIF}
  end;
end;
{ @end $7CA5C0 }

{ @routine $7CA610 TXGameObject_SetStateTargetAngleDir }
procedure TXGameObject.SetStateTargetAngleDir(Value: Single);
begin
  if FSTArrowAngle <> Value then
  begin
    FStateChanges := FStateChanges + [gotuSTA, gotuNeedToRecord];
    FSTArrowAngle := Value;
  end;
end;
{ @end $7CA610 }

{ @routine $7CA648 TXGameObject_GetStateTargetAngle }
function TXGameObject.GetStateTargetAngle: Single;
var
  Bits: Cardinal;
  Angle: Single absolute Bits;
begin
  Angle := FSTArrowAngle;
  Bits := Bits and $FFFFFF00;
  Result := Angle;
end;
{ @end $7CA648 }

{ @routine $7CA66C TXGameObject_SetStateTargetAngle }
procedure TXGameObject.SetStateTargetAngle(Angle: Single);
var
  Bits: Cardinal;
begin
  if FSTArrowAngle <> Angle then
  begin
    FStateChanges := FStateChanges + [gotuSTA, gotuNeedToRecord];
    Bits := PCardinal(@Angle)^ and $FFFFFF00;
    Bits := Bits + (PCardinal(@FSTArrowAngle)^ and $FF);
    FSTArrowAngle := PSingle(@Bits)^;
  end;
end;
{ @end $7CA66C }

{ @routine $7CA6C4 TXGameObject_GetStateTargetAngleLB }
function TXGameObject.GetStateTargetAngleLB: Byte;
var
  Value: Integer;
begin
  Value := PInteger(@FSTArrowAngle)^;
  Result := Value and $FF;
end;
{ @end $7CA6C4 }

{ @routine $7CA6D0 TXGameObject_SetStateTargetAngleLB }
procedure TXGameObject.SetStateTargetAngleLB(b: Byte);
var
  Bits: Cardinal;
begin
  Bits := (PCardinal(@FSTArrowAngle)^ and $FFFFFF00) + B;
  if FSTArrowAngle <> PSingle(@Bits)^ then
  begin
    FStateChanges := FStateChanges + [gotuSTA, gotuNeedToRecord];
    FSTArrowAngle := PSingle(@Bits)^;
  end;
end;
{ @end $7CA6D0 }

{ @routine $7CA720 TXGameObject_DoCollisionInterfaceFailed }
procedure TXGameObject.DoCollisionInterfaceFailed(Sender: TObject);
begin
end;
{ @end $7CA720 }

{ @routine $7CA724 TXGameObject_SetAutoRayCast }
procedure TXGameObject.SetAutoRayCast(Autooffset: Boolean);
begin
  if FActive and FObjectData.GetPropertyEnabled(FObjectData.FOffset) then
  begin
    if not FObjectData.GetPropertyStatic(FObjectData.FOffset) then FObjectData.FOffset.FAutoOffset := Autooffset;
    if Autooffset then
      case FObjectData.FOffset.FCollideOption of
        ocoTerrain: FGroundHeight := gProject.GetTerrain.GetOnRayCastGround;
        ocoWater: FGroundHeight := gProject.GetTerrain.GetOnRayCastWater;
        ocoTerrainWater: FGroundHeight := gProject.GetTerrain.GetOnRayCastGroundWater;
        ocoNone: FGroundHeight := nil;
      end
    else FGroundHeight := nil;
  end
  else FGroundHeight := nil;
end;
{ @end $7CA724 }

{ @routine $7CA824 TXGameObject_GetAutoRayCast }
function TXGameObject.GetAutoRayCast: Boolean;
begin
  Result := Assigned(FGroundHeight) and not FMoveData.FUseTurnPosition;
end;
{ @end $7CA824 }

{ @routine $7CA844 TXGameObject_GetRayCastOffsetY }
function TXGameObject.GetRayCastOffsetY: Single;
begin
  if GetAutoRayCast then Result := FObjectData.FOffset.FOffset[1] else Result := 0;
end;
{ @end $7CA844 }

{ @routine $7CA870 TXGameObject_GetAutoPlateauTerrain }
function TXGameObject.GetAutoPlateauTerrain: Boolean;
begin
  Result := FActive and FObjectData.GetPropertyEnabled(FObjectData.FOffset) and
    FObjectData.FOffset.FAutoPlateauTerrain;
end;
{ @end $7CA870 }

{ @routine $7CA8AC TXGameObject_GetAutoPlateauTerrainRadius }
function TXGameObject.GetAutoPlateauTerrainRadius: Single;
begin
  if GetAutoPlateauTerrain then Result := FObjectData.FOffset.FAutoPlateauTerrainRadius
  else Result := 0;
end;
{ @end $7CA8AC }

{ @routine $7CA8D8 TXGameObject_DoSeasonChanged }
procedure TXGameObject.DoSeasonChanged;
var
  Materials: TStrings;
  Item: TXMeshMaterialProperty;
  Index: Integer;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FMaterial) and (GetMaterialIndex >= 0) then
  begin
    Item := FObjectData.FMaterial.GetMeshMaterial(GetActorIndex);
    if (Item <> nil) and Item.FUseSeasonMaterial then
    begin
      Index := Item.FUseableSummerMaterials.IndexOf(GetMaterialName);
      if Index = -1 then Index := Item.FUseableAutumnMaterials.IndexOf(GetMaterialName);
      if Index = -1 then Index := Item.FUseableWinterMaterials.IndexOf(GetMaterialName);
      if Index = -1 then Index := Item.FUseableSpringMaterials.IndexOf(GetMaterialName);
      if Index >= 0 then
      begin
        Materials := nil;
        if gProject.FMap.FSeasonSet.DefaultIndex = stSummer then Materials := Item.FUseableSummerMaterials
        else if gProject.FMap.FSeasonSet.DefaultIndex = stAutumn then Materials := Item.FUseableAutumnMaterials
        else if gProject.FMap.FSeasonSet.DefaultIndex = stWinter then Materials := Item.FUseableWinterMaterials
        else if gProject.FMap.FSeasonSet.DefaultIndex = stSpring then Materials := Item.FUseableSpringMaterials;
        if (Materials <> nil) and (Index < Materials.Count) then
          SetMaterialName(Materials[Index]);
      end;
    end;
    for Index := 1 to GetCount - 1 do
      TXGameObject(Get(Index)).DoSeasonChanged;
  end;
end;
{ @end $7CA8D8 }

{ @routine $7CAA80 TXGameObject_DoPlateauTerrain }
procedure TXGameObject.DoPlateauTerrain(Notify: Boolean);
var
  Radius: Single;
  I: Integer;
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  Inc(gTerrainHeightGen);
  {$ENDIF}
  {$ENDIF}
  Radius := GetAutoPlateauTerrainRadius;
  gProject.GetTerrain.Plateau(OSWGeometry.Round(FPosition.FCoords[0]), -OSWGeometry.Round(FPosition.FCoords[2]), True, OSWGeometry.Round(Radius), False);
  gProject.GetTerrain.Plateau(OSWGeometry.Round(FPosition.FCoords[0]), -OSWGeometry.Round(FPosition.FCoords[2]), True, OSWGeometry.Round(Radius), True);
  for I := 0 to 9 do
    gProject.GetTerrain.Smooth(OSWGeometry.Round(FPosition.FCoords[0]), -OSWGeometry.Round(FPosition.FCoords[2]), True, 2 * OSWGeometry.Round(Radius));
  if GetAutoRayCast then DoRayCast(Notify);
end;
{ @end $7CAA80 }

{ @routine $7CAE88 TXGameObject_DoRayCastIntersectTriInfo }
function TXGameObject.DoRayCastIntersect(var Height: Single; const Position: TVector; HitPos, HitNormal: PVector; Triangle: POctreeTriangleInfo): Boolean; // @identity DoRayCastIntersectTriInfo
var
  Offset: TVector;
  LocalTriangle: TOctreeTriangleInfo;
  Scale: TAffineVector;
  Origin, Direction, Point, Normal: TVector;
  I: Integer;
  Obj: TXGameObject;

  // @nested $7CAB64 DoChildrenRayCastIntersect
  procedure DoChildrenRayCastIntersect(Parent: TXGameObject); // @addr $7CAB64
  var J: Integer;
  begin
    for J := 1 to Parent.GetCount - 1 do
      if TXGameObject(Parent.Get(J)).GetRayCastIntersectEnabled then
      begin
        SetVector(Origin, Position);
        SetVector(Scale, TXGameObject(Parent.Get(J)).GetAbsoluteScale);
        Origin[1] := Origin[1] + TXGameObject(Parent.Get(J)).AbsolutePositionAsAddress^[1] + MaxXYZComponent(VectorScale(TXGameObject(Parent.Get(J)).FActor.GetMaxExtent, Scale));
        if TXGameObject(Parent.Get(J)).GetRayCastUsingTLF and (TXGameObject(Parent.Get(J)).FActor.FMasterObject.FActorType = aarTransform) then
        begin
          Offset := TXGameObject(Parent.Get(J)).FActor.FMasterObject.GetTransformationFrameListPosition(TXGameObject(Parent.Get(J)).FActor.FCurrentFrame);
          Offset := VectorTransform(Offset, TXGameObject(Parent.Get(J)).AbsoluteMatrixAsAddress^);
          Origin[0] := Origin[0] - Offset[0];
          Origin[2] := Origin[2] - Offset[2];
        end
        else SetVector(Offset, NullVector, 0);
        if TXGameObject(Parent.Get(J)).OctreeRayCastIntersectTriInfo(Origin, Direction, @Point, @Normal, @LocalTriangle) then
        begin
          if Point[1] + Offset[1] > Height then
          begin
            Result := True;
            Height := Point[1] + GetRayCastOffsetY + Offset[1];
            HitPos^ := Point;
            HitNormal^ := Normal;
            Triangle^ := LocalTriangle;
          end;
          if Length(TXGameObject(Parent.Get(J)).GetRayCastNotifyState) > 0 then
          begin
            gIntRegister0 := GameObjectToScriptReg(TXGameObject(Parent.Get(J)));
            gIntRegister1 := GameObjectToScriptReg(Self);
            Parent.DirectExecuteState(TXGameObject(Parent.Get(J)).GetRayCastNotifyState);
          end;
        end;
        DoChildrenRayCastIntersect(TXGameObject(Parent.Get(J)));
      end;
  end;
begin
  Result := False;
  SetVector(Origin, Position);
  Origin[1] := 0.2 + Origin[1];
  VectorSubtract(Position, Origin, Direction);
  NormalizeVector(Direction);
  for I := 0 to TXSpaceChild(FSpatialData).CountOfCollidedObjects - 1 do
    if TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject).GetRayCastIntersectEnabled then
    begin
      Obj := TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject);
      SetVector(Origin, Position);
      SetVector(Scale, Obj.GetAbsoluteScale);
      Origin[1] := Origin[1] + Obj.AbsolutePositionAsAddress^[1] + MaxXYZComponent(VectorScale(Obj.FActor.GetMaxExtent, Scale));
      if Obj.GetRayCastUsingTLF and (Obj.FActor.FMasterObject.FActorType = aarTransform) then
      begin
        Offset := Obj.FActor.FMasterObject.GetTransformationFrameListPosition(Obj.FActor.FCurrentFrame);
        Offset := VectorTransform(Offset, Obj.AbsoluteMatrixAsAddress^);
        Origin[0] := Origin[0] - Offset[0];
        Origin[2] := Origin[2] - Offset[2];
      end
      else SetVector(Offset, NullVector, 0);
      if Obj.OctreeRayCastIntersectTriInfo(Origin, Direction, @Point, @Normal, @LocalTriangle) then
      begin
        if Point[1] + Offset[1] > Height then
        begin
          Result := True;
          Height := Point[1] + GetRayCastOffsetY + Offset[1];
          HitPos^ := Point;
          HitNormal^ := Normal;
          Triangle^ := LocalTriangle;
          if Length(Obj.GetRayCastNotifyState) > 0 then
          begin
            gIntRegister0 := GameObjectToScriptReg(Obj);
            gIntRegister1 := GameObjectToScriptReg(Self);
            Obj.DirectExecuteState(Obj.GetRayCastNotifyState);
          end;
        end;
      end;
      DoChildrenRayCastIntersect(TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject));
    end;
end;
{ @end $7CAE88 }

{ @routine $7CB194 TXGameObject_DoBlockingVolumeTest }
function TXGameObject.DoBlockingVolumeTest(StartPos, EndPos: TVector; var Position, Normal: TVector): Boolean;
type
  TVectorViews = record
    case Integer of
      0: (Affine: TAffineVector);
      1: (Homogeneous: TVector);
  end;
var
  Radius, Projection: Single;
  HitPos, HitPoint: TVectorViews;
  HitNormal, Delta, Up: TVector;
  Iteration: Integer;
begin
  Result := False;
  Radius := GetBVTestShpereRadius;
  Normal := YHmgVector;
  if Radius < 0.000001 then
  begin
    Position := EndPos;
    Exit;
  end;
  SetVector(Up, FLocalUp, 0);
  StartPos := VectorAdd(StartPos, VectorScale(Up, Radius));
  StartPos[3] := 1;
  EndPos := VectorAdd(EndPos, VectorScale(Up, Radius));
  EndPos[3] := 1;
  Position := EndPos;
  Iteration := 0;
  while True do
  begin
    Iteration := Iteration + 1;
    if OctreeSphereSweepIntersect(StartPos, EndPos, Radius, HitPos.Homogeneous, HitPoint.Homogeneous, HitNormal) then
    begin
      Result := True;
      if (VectorDistance2(Position, HitPos.Homogeneous) < 0.000001 * 0.000001) or (Iteration >= 4) then
      begin
        Position := HitPos.Homogeneous;
        Break;
      end;
      HitNormal := VectorDirection(HitPoint.Homogeneous, HitPos.Homogeneous);
      if Abs(VectorDotProduct(HitNormal, YVector)) <
         Abs(VectorDotProduct(Normal, YVector)) then
        Normal := HitNormal;
      Delta := VectorSubtract(HitPos.Homogeneous, EndPos);
      Projection := VectorDotProduct(Delta, HitNormal);
      EndPos := VectorAdd(EndPos, VectorScale(HitNormal, Projection));
      StartPos := HitPos.Homogeneous;
      StartPos := VectorAdd(StartPos, VectorScale(HitNormal, 0.000001));
      EndPos := VectorAdd(EndPos, VectorScale(HitNormal, 0.000001));
    end
    else
    begin
      Position := EndPos;
      Break;
    end;
  end;
  Position := VectorAdd(Position, VectorScale(Up, -Radius));
  Position[3] := 1;
  Normal := VectorNormalize(Normal);
end;
{ @end $7CB194 }

{ @routine $7CB778 TXGameObject_DoRayCastIntersect }
procedure TXGameObject.DoRayCastIntersect(var Height: Single);
var
  Matrix, InverseMatrix: TMatrix;
  Scale: TAffineVector;
  Origin, Direction, Point, Normal: TVector;
  I: Integer;
  Obj: TXGameObject;

  // @nested $7CB48C DoChildrenRayCastIntersect
  procedure DoChildrenRayCastIntersect(Parent: TXGameObject); // @addr $7CB48C
  var J: Integer;
  begin
    for J := 1 to Parent.GetCount - 1 do
      if TXGameObject(Parent.Get(J)).GetRayCastIntersectEnabled then
      begin
        if TXGameObject(Parent.Get(J)).GetRayCastUsingTLF and (TXGameObject(Parent.Get(J)).FActor.FMasterObject.FActorType = aarTransform) then
      begin
        Matrix := TXGameObject(Parent.Get(J)).FActor.FMasterObject.GetTransformationFrameListMatrix(TXGameObject(Parent.Get(J)).FActor.FCurrentFrame);
        InverseMatrix := Matrix;
        InvertMatrix(InverseMatrix);
        if TXGameObject(Parent.Get(J)).FActor.OctreeRayCastIntersectTransformed(Matrix, InverseMatrix, Origin, Direction, @Point, @Normal) then
        begin
          if Point[1] > Height then Height := Point[1] + GetRayCastOffsetY;
          if Length(TXGameObject(Parent.Get(J)).GetRayCastNotifyState) > 0 then
            begin
              gIntRegister0 := GameObjectToScriptReg(TXGameObject(Parent.Get(J)));
              gIntRegister1 := GameObjectToScriptReg(Self);
              Parent.DirectExecuteState(TXGameObject(Parent.Get(J)).GetRayCastNotifyState);
            end;
        end;
      end
      else
      begin
        if TXGameObject(Parent.Get(J)).OctreeRayCastIntersect(Origin, Direction, @Point, @Normal) then
        begin
          if Point[1] > Height then Height := Point[1] + GetRayCastOffsetY;
          if Length(TXGameObject(Parent.Get(J)).GetRayCastNotifyState) > 0 then
            begin
              gIntRegister0 := GameObjectToScriptReg(TXGameObject(Parent.Get(J)));
              gIntRegister1 := GameObjectToScriptReg(Self);
              Parent.DirectExecuteState(TXGameObject(Parent.Get(J)).GetRayCastNotifyState);
            end;
        end;
      end;
        DoChildrenRayCastIntersect(TXGameObject(Parent.Get(J)));
      end;
  end;
begin
  SetVector(Origin, AbsolutePositionAsAddress^);
  Origin[1] := 0.2 + Origin[1];
  VectorSubtract(AbsolutePositionAsAddress^, Origin, Direction);
  NormalizeVector(Direction);
  for I := 0 to TXSpaceChild(FSpatialData).CountOfCollidedObjects - 1 do
    if TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject).GetRayCastIntersectEnabled then
    begin
      Obj := TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject);
      if Obj.GetRayCastUsingTLF and (Obj.FActor.FMasterObject.FActorType = aarTransform) then
      begin
        Matrix := Obj.FActor.FMasterObject.GetTransformationFrameListMatrix(Obj.FActor.FCurrentFrame);
        InverseMatrix := Matrix;
        InvertMatrix(InverseMatrix);
        if Obj.FActor.OctreeRayCastIntersectTransformed(Matrix, InverseMatrix, Origin, Direction, @Point, @Normal) then
        begin
          if Point[1] > Height then
          begin
            Height := GetRayCastOffsetY + Point[1];
            if Length(Obj.GetRayCastNotifyState) > 0 then
            begin
              gIntRegister0 := GameObjectToScriptReg(Obj);
              gIntRegister1 := GameObjectToScriptReg(Self);
              Obj.DirectExecuteState(Obj.GetRayCastNotifyState);
            end;
          end;
        end;
      end
      else
      begin
        if Obj.OctreeRayCastIntersect(Origin, Direction, @Point, @Normal) then
        begin
          if Point[1] > Height then
          begin
            Height := GetRayCastOffsetY + Point[1];
            if Length(Obj.GetRayCastNotifyState) > 0 then
            begin
              gIntRegister0 := GameObjectToScriptReg(Obj);
              gIntRegister1 := GameObjectToScriptReg(Self);
              Obj.DirectExecuteState(Obj.GetRayCastNotifyState);
            end;
          end;
        end;
      end;
      DoChildrenRayCastIntersect(TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject));
    end;
end;
{ @end $7CB778 }

{ @routine $7CBA68 TXGameObject_DoRayCast }
procedure TXGameObject.DoRayCast(Notify: Boolean);
var
  Height, Radius: Single;
  StartPos, EndPos, Up, Normal, Position, HitPos, HitPoint, HitNormal: TVector;
  Collided, GroundCollided: Boolean;
begin
  if not FHeightUpdated then
  begin
    if {$IFDEF FPC}(FGroupValue > 0) and GetBVTestEnabled{$ELSE}GetBVTestEnabled and (FGroupValue > 0){$ENDIF} then
    begin
      StartPos := FMatrix^[3];
      EndPos := FPosition.FCoords;
      EndPos[1] := StartPos[1];
      Collided := DoBlockingVolumeTest(StartPos, EndPos, Position, Normal);
      if Collided then
        FMoveData.BlockedByVolume(PVector3f(@StartPos)^, PVector3f(@EndPos)^,
          PVector3f(@Position)^, PVector3f(@Normal)^);
      SetVector(Up, FLocalUp, 0);
      Radius := GetBVTestShpereRadius;
      StartPos := VectorAdd(Position, VectorScale(Up, Radius));
      StartPos[3] := 1;
      Position[1] := FGroundHeight(Position[0], Position[1], Position[2], FObjectData.FOffset.FOffset[1]);
      Position[0] := 0.001 + Position[0];
      Position := VectorAdd(Position, VectorScale(Up, Radius));
      Position[3] := 1;
      GroundCollided := OctreeSphereSweepIntersect(StartPos, Position, Radius, HitPos, HitPoint, HitNormal);
      if GroundCollided then Position := HitPos
      else Position := StartPos;
      if not Collided and not GroundCollided then
        FPosition.FCoords[1] := FGroundHeight(FPosition.FCoords[0], FPosition.FCoords[1],
          FPosition.FCoords[2], FObjectData.FOffset.FOffset[1])
      else
      begin
        Position := VectorAdd(Position, VectorScale(Up, -Radius));
        Position[3] := 1;
        FPosition.FCoords := Position;
      end;
      if Notify then TransformationChanged;
    end
    else
    begin
      Height := FGroundHeight(FPosition.FCoords[0], FPosition.FCoords[1], FPosition.FCoords[2], FObjectData.FOffset.FOffset[1]);
      if FHeightCollisionCount > 0 then DoRayCastIntersect(Height);
      if Height <> FPosition.FCoords[1] then
      begin
        FPosition.FCoords[1] := Height;
        if Notify then TransformationChanged;
      end;
    end;
    FHeightUpdated := True;
  end;
end;
{ @end $7CBA68 }

{ @routine $7CBD3C TXGameObject_DoCollisionInterfaceChanged }
procedure TXGameObject.DoCollisionInterfaceChanged;
var
  Cell: TCellPoint;
  Direction: TAffineVector;
  Angle: Integer;
  {$IFDEF FPC}
  CD: TXCollisionInterface;
  W: TXWorld;
  {$ENDIF}
begin
  if FActive and (FCollisionData <> DefaultCollisionInterface) and
    FCollisionData.IsEnabled then
  begin
    {$IFDEF FPC}
    CD := FCollisionData;
    W := TXWorld(CD.World);
    Cell := W.PositionToWorld(FPosition.GetAsAffineVector);
    if CD.FRegistered and (Cell.X = CD.FPreviousX) and (Cell.Y = CD.FPreviousY) and
       (not (tmoRotate in CD.FTransformFlags)) and
       (CD.FScale = CD.FPreviousScale) and
       (CD.FTransformFlags = CD.FPreviousFlags) and
       (CD.FMaskFlags = CD.FPreviousMaskFlags) and
       (CD.FFlags = CD.FPreviousOptions) and
       (CD.FMode = CD.FPreviousMode) and
       (CD.PriorityComparison = CD.FPreviousPriorityComparison) and
       (CD.FBackgroundComparison = CD.FPreviousBackgroundComparison) then
    begin
      if (not (coTest in CD.FFlags)) or (CD.FMode = cttoNone) then
        Exit;
      if (CD.Mask.Width < 2) and (CD.Mask.Height < 2) and
         (Cardinal(Cell.X) < Cardinal(W.Width)) and (Cardinal(Cell.Y) < Cardinal(W.Height)) and
         ((CD.FMode <> cttoPriority) or (CD.PriorityComparison <> ctpoNever)) and
         (W.Cells[Cell.Y, Cell.X].Priority = 1) then
        Exit;
    end;
    {$ELSE}
    Cell := TXWorld(FCollisionData.World).PositionToWorld(FPosition.GetAsAffineVector);
    {$ENDIF}
    if FCollisionData.TestMaskWithWorld(Cell.X, Cell.Y) then
    begin
      if tmoRotate in FCollisionData.FTransformFlags then
      begin
        Direction := GetVirtualDirectionTransformed;
        Angle := OSWGeometry.Round(OSWGeometry.RadToDeg(OSWGeometry.ArcCos(VectorAngleCosine(Direction, XVector))));
        if VectorCrossProduct(Direction, XVector)[1] < 0 then Angle := 360 - Angle;
        FCollisionData.FAngle := Angle;
      end;
      FCollisionData.StandMaskToWorld(Cell.X, Cell.Y);
    end
    else DoCollisionInterfaceFailed(Self);
  end;
end;
{ @end $7CBD3C }

procedure TXGameObject.SetAnimationController(Value: TXAnimationController);
begin
  FAnimationController.Assign(Value);
  FAnimationController.SetGameObject(Self);
end;

procedure TXGameObject.SetAnimationCyclesList(Value: TXAnimationCyclesList);
begin
  if not FObjectData.GetPropertyStatic(FObjectData.FFrameAnimation) then
  begin
    FObjectData.FFrameAnimation.FFrameAnimationCyclesLibName := Value.Name;
    FAnimationController.CycleList := Value;
  end;
  if FAnimationController.CycleList = nil then
    FAnimationController.CycleList := gProject.Resources.FAnimationsLibrary.DefaultCycles;
end;

{ @routine $7CBE5C TXGameObject_GetAnimationCyclesList }
function TXGameObject.GetAnimationCyclesList: TXAnimationCyclesList;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FFrameAnimation) then
    Result := FAnimationController.CycleList
  else Result := nil;
end;
{ @end $7CBE5C }

function TXGameObject.GetRandomOffsetFrameAnimationCycles: TXAnimationControllerSwitchAnimation;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FFrameAnimation) then
    Result := FObjectData.FFrameAnimation.FRandomOffsetFrameAnimationCycles
  else
    Result := acsaDefault;
end;

{ @routine $7CBE88 TXGameObject_GetRandomOffsetFrameAnimation }
function TXGameObject.GetRandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FFrameAnimation) then Result := FObjectData.FFrameAnimation.FRandomOffsetFrameAnimation else Result := acsaDefault;
end;
{ @end $7CBE88 }

{ @routine $7CBEB4 TXGameObject_DoRandomOffsetFrameAnimation }
procedure TXGameObject.DoRandomOffsetFrameAnimation(Delta: Single);
var
  I: Integer;
  ParentActor: TXLODProxyActor;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FFrameAnimation) then
  begin
    if FActive then
    begin
      FActor.DoRandomCurrentFrame(Delta);
      if FObjectData.FFrameAnimation.FChildren then
        for I := 1 to GetCount - 1 do TXGameObject(Get(I)).DoRandomOffsetFrameAnimation(Delta);
    end
    else
    begin
      with FObjectData.FFrameAnimation do
      begin
        if (FMode = fasoInherited) or (FMode = fasoFrame) then
        begin
          with FActor do
          begin
            ParentActor := TXGameObject(Self.FParent).FActor;
            FCurrentFrame := ParentActor.FCurrentFrame;
            FFrameDelta := ParentActor.FFrameDelta;
            FLastFrame := ParentActor.FLastFrame;
          end;
        end
        else if FMode = fasoAnimation then
        begin
          with FActor do
          begin
            DoRandomCurrentFrame(Delta);
            FFrameDelta := TXGameObject(Self.FParent).FActor.FFrameDelta;
          end;
        end;
        if FChildren then
          for I := 1 to GetCount - 1 do TXGameObject(Get(I)).DoRandomOffsetFrameAnimation(Delta);
      end;
    end;
  end;
end;
{ @end $7CBEB4 }

{ @routine $7CBFE4 TXGameObject_DoSyncAnimation }
procedure TXGameObject.DoSyncAnimation;
var
  Animation: TXFrameAnimationProperty;
  Actor, ParentActor: TXLODProxyActor;
begin
  Animation := FObjectData.FrameAnimationProperty;
  if not FObjectData.GetPropertyEnabled(Animation) then Exit;
  if (Animation.FMode = fasoInherited) or (Animation.FMode = fasoFrame) then
    FActor.DoSynchronize(TXGameObject(FParent).FActor)
  else if Animation.FMode = fasoAnimation then
  begin
    Actor := FActor;
    ParentActor := TXGameObject(FParent).FActor;
    Actor.DoProgress(ParentActor.FProgressTimes);
    if not SameText(ParentActor.GetFrameAnimationName, Actor.GetFrameAnimationName) then
    begin
      Actor.FMinFrameBlend := ParentActor.FMinFrameBlend;
      Actor.FMaxFrameBlend := ParentActor.FMaxFrameBlend;
      Actor.FDeferredFrameBlend := ParentActor.FDeferredFrameBlend;
      if ParentActor.FTransitionFrame <> -1 then Actor.DoBlendAnimation;
      Actor.SwitchToAnimation(ParentActor.GetFrameAnimationName, True);
    end;
    Actor.FIntervalFactor := ParentActor.FIntervalFactor;
  end
  else if (FActor.FAnimationMode <> aamNone) then FActor.DoProgress(TOSWCadencer(Scene.Cadencer).GetProgressTimes);
end;
{ @end $7CBFE4 }

{ @routine $7CC138 TXGameObject_SetVirtualDirection }
procedure TXGameObject.SetVirtualDirection(const Value: TAffineVector);
begin
  FLocalDirection := Value;
  FDirectionCacheDirty := True;
end;
{ @end $7CC138 }

{ @routine $7CC15C TXGameObject_GetVirtualDirectionFromGroup }
function TXGameObject.GetVirtualDirectionFromGroup: TAffineVector;
var
  Direction: TAffineVector;
begin
  Result := GetVirtualDirectionTransformed;
  if FGroup <> nil then
  begin
    Direction := VectorSubtract(FPosition.GetAsAffineVector, TXGroup(FGroup).TargetPosition);
    if not VectorEqualsEpsilon(Direction, NullVector) then Result := VectorNormalize(Direction);
  end;
end;
{ @end $7CC15C }

{ @routine $7CC1B8 TXGameObject_GetVirtualDirectionFromTrackPoint }
function TXGameObject.GetVirtualDirectionFromTrackPoint: TAffineVector;
begin
  if FMoveData.GetPointCount > 1 then
  begin
    if FMoveData.IsEndPointIndex then Result := GetVirtualDirectionTransformed
    else
    begin
      if Integer(FMoveData.FCurrentIndex) <= FMoveData.FPathIndex then
      begin
        Result := VectorSubtract(FMoveData.GetPointsInfo(FMoveData.FPathIndex).Position,
          FMoveData.GetPointsInfo(FMoveData.FPathIndex - 1).Position);
        Result[1] := 0;
        if VectorLength(Result) < 0.1 then Result := GetVirtualDirectionTransformed
        else NormalizeVector(Result);
      end
      else if Integer(FMoveData.FCurrentIndex) > FMoveData.FPathIndex then
      begin
        Result := VectorSubtract(FMoveData.GetPointsInfo(FMoveData.FCurrentIndex).Position,
          FMoveData.GetPointsInfo(FMoveData.FCurrentIndex - 1).Position);
        Result[1] := 0;
        if VectorLength(Result) < 0.1 then Result := GetVirtualDirectionTransformed
        else NormalizeVector(Result);
      end
      else
      begin
        Result := VectorSubtract(FMoveData.GetPointsInfo(FMoveData.GetPointCount - 1).Position,
          FPosition.GetDirectAffine);
        Result[1] := 0;
        if VectorLength(Result) < 0.1 then Result := GetVirtualDirectionTransformed
        else NormalizeVector(Result);
      end;
    end;
  end
  else Result := GetVirtualDirectionTransformed;
end;
{ @end $7CC1B8 }

{ @routine $7CC340 TXGameObject_GetVirtualUpTransformed }
function TXGameObject.GetVirtualUpTransformed: TAffineVector;
var
  Matrix: TMatrix;
begin
  if FDirectionCacheDirty then
  begin
    {$IFDEF FPC}
    SetVector(Matrix[0], VectorCrossProduct(FUp.FCoords, FDirection.FCoords));
    SetVector(Matrix[1], FUp.FCoords);
    SetVector(Matrix[2], FDirection.FCoords);
    {$ELSE}
    SetVector(Matrix[0], VectorCrossProduct(FUp.AsVector, FDirection.AsVector));
    SetVector(Matrix[1], FUp.AsVector);
    SetVector(Matrix[2], FDirection.AsVector);
    {$ENDIF}
    SetVector(Matrix[3], 0, 0, 0, 0);
    Matrix[0][3] := 0;
    Matrix[1][3] := 0;
    Matrix[2][3] := 0;
    Matrix[3][3] := 0;
    NormalizeVector(Matrix[0]);
    NormalizeVector(Matrix[1]);
    NormalizeVector(Matrix[2]);
    FCachedDirection := VectorTransform(FLocalDirection, Matrix);
    FCachedUp := VectorTransform(FLocalUp, Matrix);
    FDirectionCacheDirty := False;
  end;
  Result := FCachedUp;
end;
{ @end $7CC340 }

{ @routine $7CC45C TXGameObject_GetVirtualDirectionTransformed }
function TXGameObject.GetVirtualDirectionTransformed: TAffineVector;
var
  Matrix: TMatrix;
begin
  if FDirectionCacheDirty then
  begin
    {$IFDEF FPC}
    SetVector(Matrix[0], VectorCrossProduct(FUp.FCoords, FDirection.FCoords));
    SetVector(Matrix[1], FUp.FCoords);
    SetVector(Matrix[2], FDirection.FCoords);
    {$ELSE}
    SetVector(Matrix[0], VectorCrossProduct(FUp.AsVector, FDirection.AsVector));
    SetVector(Matrix[1], FUp.AsVector);
    SetVector(Matrix[2], FDirection.AsVector);
    {$ENDIF}
    SetVector(Matrix[3], 0, 0, 0, 0);
    Matrix[0][3] := 0;
    Matrix[1][3] := 0;
    Matrix[2][3] := 0;
    Matrix[3][3] := 0;
    NormalizeVector(Matrix[0]);
    NormalizeVector(Matrix[1]);
    NormalizeVector(Matrix[2]);
    FCachedDirection := VectorTransform(FLocalDirection, Matrix);
    FCachedUp := VectorTransform(FLocalUp, Matrix);
    FDirectionCacheDirty := False;
  end;
  Result := FCachedDirection;
end;
{ @end $7CC45C }

{ @routine $7CC578 TXGameObject_GetVirtualAbsDirectionTransformed }
function TXGameObject.GetVirtualAbsDirectionTransformed: TAffineVector;
var
  Matrix: TMatrix;
begin
  SetVector(Matrix[0], VectorCrossProduct(AbsoluteUp, AbsoluteDirection));
  SetVector(Matrix[1], AbsoluteUp);
  SetVector(Matrix[2], AbsoluteDirection);
  SetVector(Matrix[3], 0, 0, 0, 0);
  Matrix[0][3] := 0;
  Matrix[1][3] := 0;
  Matrix[2][3] := 0;
  Matrix[3][3] := 0;
  NormalizeVector(Matrix[0]);
  NormalizeVector(Matrix[1]);
  NormalizeVector(Matrix[2]);
  Result := VectorTransform(FLocalDirection, Matrix);
end;
{ @end $7CC578 }

{ @routine $7CC638 TXGameObject_GetRelativePosition }
function TXGameObject.GetRelativePosition(Other: TXGameObject): TXRelativePosition;
var
  Delta, Direction, Cross: TAffineVector;
begin
  Result := rpNone;
  if Other <> nil then
  begin
    Direction := GetVirtualDirectionTransformed;
    Delta := VectorSubtract(Other.FPosition.AsAffineVector, FPosition.AsAffineVector);
    Direction[1] := 0;
    Delta[1] := 0;
    Cross := VectorCrossProduct(Direction, Delta);
    if Cross[1] > 0 then
      Result := rpRight
    else
      Result := rpLeft;
  end;
end;
{ @end $7CC638 }

{ @routine $7CC6B8 TXGameObject_GetRelativeAngle }
function TXGameObject.GetRelativeAngle(Other: TXGameObject): Single;
var
  Direction, OtherDirection: TAffineVector;
begin
  Result := 0;
  if Other <> nil then
  begin
    Direction := GetVirtualDirectionTransformed;
    OtherDirection := Other.GetVirtualDirectionTransformed;
    Result := OSWGeometry.RadToDeg(OSWGeometry.ArcCos(VectorAngleCosine(Direction, OtherDirection)));
  end;
end;
{ @end $7CC6B8 }

{ @routine $7CC714 TXGameObject_GetRelativeQuarter }
function TXGameObject.GetRelativeQuarter(Other: TXGameObject): TXRelativeQuarter;
var
  Dot, Side: Single;
  MyPosition, OtherPosition, Delta, Direction: TAffineVector;
begin
  MyPosition := FPosition.AsAffineVector;
  OtherPosition := Other.FPosition.AsAffineVector;
  MyPosition[1] := 0;
  OtherPosition[1] := 0;
  if VectorEqualsEpsilon(MyPosition, OtherPosition) then
  begin
    Result := rqFront;
    Exit;
  end;
  Direction := GetVirtualDirectionTransformed;
  Delta := VectorSubtract(MyPosition, OtherPosition);
  NormalizeVector(Direction);
  NormalizeVector(Delta);
  Dot := VectorDotProduct(Direction, Delta);
  Side := VectorCrossProduct(Direction, Delta)[1];
  if Cos(OSWGeometry.DegToRad(45)) < Dot then
  begin
    Result := rqBack;
    Exit;
  end;
  if Cos(OSWGeometry.DegToRad(135)) > Dot then
  begin
    Result := rqFront;
    Exit;
  end;
  if Side < 0 then Result := rqLeft else Result := rqRight;
end;
{ @end $7CC714 }

{ @routine $7CC808 TXGameObject_GetRelativeQuarterExt }
function TXGameObject.GetRelativeQuarterExt(Other: TXGameObject; Angle: Single): TXRelativeQuarter;
var
  Dot, Side: Single;
  MyPosition, OtherPosition, Delta, Direction: TAffineVector;
begin
  if Angle > 90 then Angle := 90;
  MyPosition := FPosition.AsAffineVector;
  OtherPosition := Other.FPosition.AsAffineVector;
  MyPosition[1] := 0;
  OtherPosition[1] := 0;
  if VectorEqualsEpsilon(MyPosition, OtherPosition) then
  begin
    Result := rqFront;
    Exit;
  end;
  Direction := GetVirtualDirectionTransformed;
  Delta := VectorSubtract(MyPosition, OtherPosition);
  NormalizeVector(Direction);
  NormalizeVector(Delta);
  Dot := VectorDotProduct(Direction, Delta);
  Side := VectorCrossProduct(Direction, Delta)[1];
  if Cos(OSWGeometry.DegToRad(Angle * 0.5)) < Dot then
  begin
    Result := rqBack;
    Exit;
  end;
  if Cos(OSWGeometry.DegToRad(180 - Angle * 0.5)) > Dot then
  begin
    Result := rqFront;
    Exit;
  end;
  if Side < 0 then Result := rqLeft else Result := rqRight;
end;
{ @end $7CC808 }

{ @routine $7CC928 TXGameObject_GetRelativeQuarterExtAtPoint }
function TXGameObject.GetRelativeQuarterExt(X, Y, Z, Angle: Single): TXRelativeQuarter; // @identity GetRelativeQuarterExtAtPoint
var
  Dot, Side: Single;
  MyPosition, OtherPosition, Delta, Direction: TAffineVector;
begin
  if Angle > 90 then Angle := 90;
  MyPosition := FPosition.AsAffineVector;
  OtherPosition[0] := X;
  OtherPosition[1] := Y;
  OtherPosition[2] := Z;
  MyPosition[1] := 0;
  OtherPosition[1] := 0;
  if VectorEqualsEpsilon(MyPosition, OtherPosition) then
  begin
    Result := rqFront;
    Exit;
  end;
  Direction := GetVirtualDirectionTransformed;
  Delta := VectorSubtract(MyPosition, OtherPosition);
  NormalizeVector(Direction);
  NormalizeVector(Delta);
  Dot := VectorDotProduct(Direction, Delta);
  Side := VectorCrossProduct(Direction, Delta)[1];
  if Cos(OSWGeometry.DegToRad(Angle * 0.5)) < Dot then
  begin
    Result := rqBack;
    Exit;
  end;
  if Cos(OSWGeometry.DegToRad(180 - Angle * 0.5)) > Dot then
  begin
    Result := rqFront;
    Exit;
  end;
  if Side < 0 then Result := rqLeft else Result := rqRight;
end;
{ @end $7CC928 }

{ @routine $7CCA4C TXGameObject_VirtualMove }
procedure TXGameObject.VirtualMove(Distance: Single);
begin
  FPosition.AddScaledVector(Distance, GetVirtualDirectionTransformed);
end;
{ @end $7CCA4C }

{ @routine $7CCA74 TXGameObject_VirtualTurn }
procedure TXGameObject.VirtualTurn(Angle: Single);
begin
  Roll(Angle);
end;
{ @end $7CCA74 }

{ @routine $7CCA84 TXGameObject_MoveObjectAroundPosition }
procedure TXGameObject.MoveObjectAroundPosition(Target: TVector; Pitch, Turn: Single);
var
  Angle, Distance: Single;
  Offset, Direction, Side, Position: TVector;
begin
  Offset := VectorSubtract(AbsolutePositionAsAddress^, Target);
  SetVector(Direction, Offset);
  Distance := VectorLength(Direction);
  NormalizeVector(Direction);
  Side := VectorCrossProduct(AbsoluteUp, Direction);
  if VectorLength(Side) < 0.001 then
    SetVector(Side, XVector, 0)
  else NormalizeVector(Side);
  Angle := OSWGeometry.ArcCos(VectorDotProduct(AbsoluteUp, Direction));
  Angle := ClampValue(OSWGeometry.DegToRad(Pitch) + Angle, 0.025, Pi - 0.025);
  SetVector(Direction, AbsoluteUp);
  RotateVector(Direction, Side, -Angle);
  RotateVector(Direction, AbsoluteUp, -OSWGeometry.DegToRad(Turn));
  ScaleVector(Direction, Distance);
  Position := VectorAdd(AbsolutePositionAsAddress^, VectorSubtract(Direction, Offset));
  if FParent <> nil then Position := FParent.AbsoluteToLocal(Position);
  FPosition.AsVector := Position;
end;
{ @end $7CCA84 }

{ @routine $7CCC18 TXGameObject_CountChildGameObject }
function TXGameObject.CountChildGameObject: Integer;
begin
  Result := GetCount - 1;
end;
{ @end $7CCC18 }

{ @routine $7CCC28 TXGameObject_FindChildGameObjectByType }
function TXGameObject.FindChildGameObject(TypeName, ObjectName: AnsiString; Recursive: Boolean): TXGameObject; // @identity FindChildGameObjectByType
var
  I: Integer;
begin
  Result := nil;
  for I := 1 to GetCount - 1 do
  begin
    if ((TypeName = '') or SameText(TXGameObject(Get(I)).GetRaceName, TypeName)) and
      SameText(TXGameObject(Get(I)).GetBaseName, ObjectName) then
    begin
      Result := TXGameObject(Get(I));
      Break;
    end;
    if Recursive then
    begin
      Result := TXGameObject(Get(I)).FindChildGameObject(TypeName, ObjectName, Recursive);
      if Result <> nil then Break;
    end;
  end;
end;
{ @end $7CCC28 }

{ @routine $7CCD38 TXGameObject_FindChildGameObject }
function TXGameObject.FindChildGameObject(Name: AnsiString; Recursive: Boolean): TXGameObject;
var
  I: Integer;
begin
  Result := nil;
  for I := 1 to GetCount - 1 do
  begin
    if SameText(TXGameObject(Get(I)).GetCustomName, Name) then
    begin
      Result := TXGameObject(Get(I));
      Break;
    end
    else if Recursive then
    begin
      Result := TXGameObject(Get(I)).FindChildGameObject(Name, Recursive);
      if Result <> nil then Break;
    end;
  end;
end;
{ @end $7CCD38 }

{ @routine $7CCE00 TXGameObject_GetChildGameObject }
function TXGameObject.GetChildGameObject(Index: Integer): TXGameObject;
begin
  if (Index >= 0) and (Index < CountChildGameObject) then Result := TXGameObject(Get(Index + 1))
  else Result := nil;
end;
{ @end $7CCE00 }

{ @routine $7CCE28 TXGameObject_GetSoundLibrary }
function TXGameObject.GetSoundLibrary: TXSoundLibrary;
var
  Item: TXSoundLibraryItem;
begin
  Result := nil;
  if FObjectData.GetPropertyEnabled(FObjectData.FSound) then
  begin
    Item := gProject.Resources.FSoundLibraryCollection.FindName(FObjectData.FSound.FSoundLibraryName);
    if Item <> nil then Result := Item.FSoundLibrary;
  end;
end;
{ @end $7CCE28 }

{ @routine $7CCE70 TXGameObject_FrameChanged }
procedure TXGameObject.FrameChanged(Sender: TObject);
begin
  if Length(FOnStateFrameChanged) > 0 then
  begin
    if FOnStateFrameChangedIndex < 0 then
      FOnStateFrameChangedIndex := FObjectData.FStateMachine.FStateMachine.IndexOfState(FOnStateFrameChanged);
    ExecuteStateByIndex(FOnStateFrameChangedIndex);
  end;
  if Assigned(FOnHeightChanged) then FOnHeightChanged(Sender);
end;
{ @end $7CCE70 }

{ @routine $7CCED4 TXGameObject_EndFrameReached }
procedure TXGameObject.EndFrameReached(Sender: TObject);
begin
  if Length(FOnStateEndFrameReached) > 0 then
  begin
    if FOnStateEndFrameReachedIndex < 0 then
      FOnStateEndFrameReachedIndex := FObjectData.FStateMachine.FStateMachine.IndexOfState(FOnStateEndFrameReached);
    ExecuteStateByIndex(FOnStateEndFrameReachedIndex);
  end;
  if Assigned(OnAnimationEndFrame) then OnAnimationEndFrame(Sender);
end;
{ @end $7CCED4 }

{ @routine $7CCF38 TXGameObject_StartFrameReached }
procedure TXGameObject.StartFrameReached(Sender: TObject);
begin
  if Length(FOnStateStartFrameReached) > 0 then
  begin
    if FOnStateStartFrameReachedIndex < 0 then
      FOnStateStartFrameReachedIndex := FObjectData.FStateMachine.FStateMachine.IndexOfState(FOnStateStartFrameReached);
    ExecuteStateByIndex(FOnStateStartFrameReachedIndex);
  end;
  if Assigned(OnAnimationStartFrame) then OnAnimationStartFrame(Sender);
end;
{ @end $7CCF38 }

{ @routine $7CCF9C TXGameObject_GetLibMaterial }
function TXGameObject.GetLibMaterial: TOSWLibMaterial;
begin
  if (FActor <> nil) and (GetMaterialIndex >= 0) and (GetMaterialIndex < FActor.GetMaterialLibrary.Materials.Count) then
    Result := FActor.GetMaterialLibrary.Materials.GetItems(GetMaterialIndex)
  else Result := nil;
end;
{ @end $7CCF9C }

{ @routine $7CCFF8 TXGameObject_GetRayCastIntersectEnabled }
function TXGameObject.GetRayCastIntersectEnabled: Boolean;
begin
  Result := FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) and
    FObjectData.FCollisionMesh.FRayCastIntersect;
end;
{ @end $7CCFF8 }

{ @routine $7CD02C TXGameObject_GetBVRayCastIntersectEnabled }
function TXGameObject.GetBVRayCastIntersectEnabled: Boolean;
begin
  Result := FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) and
    FObjectData.FCollisionMesh.FBVRayCastIntersect;
end;
{ @end $7CD02C }

{ @routine $7CD060 TXGameObject_GetRayCastUsingTLF }
function TXGameObject.GetRayCastUsingTLF: Boolean;
begin
  Result := FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) and
    FObjectData.FCollisionMesh.FRayCastUsingTLF;
end;
{ @end $7CD060 }

{ @routine $7CD094 TXGameObject_GetRayCastNotifyState }
function TXGameObject.GetRayCastNotifyState: AnsiString;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) then
    Result := FObjectData.FCollisionMesh.FRayCastNotifyState
  else Result := '';
end;
{ @end $7CD094 }

{ @routine $7CD0D0 TXGameObject_GetBVTestEnabled }
function TXGameObject.GetBVTestEnabled: Boolean;
begin
  Result := FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) and
    FObjectData.FCollisionMesh.FBVTestEnabled;
end;
{ @end $7CD0D0 }

{ @routine $7CD104 TXGameObject_GetBVTestShpereRadius }
function TXGameObject.GetBVTestShpereRadius: Single;
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) then
    Result := FObjectData.FCollisionMesh.FBVTestShpereRadius
  else Result := 0;
end;
{ @end $7CD104 }

{ @routine $7CD140 TXGameObject_SetBVTestEnabled }
procedure TXGameObject.SetBVTestEnabled(Val: Boolean);
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) then
    FObjectData.FCollisionMesh.FBVTestEnabled := Val;
end;
{ @end $7CD140 }

{ @routine $7CD170 TXGameObject_SetBVTestShpereRadius }
procedure TXGameObject.SetBVTestShpereRadius(Val: Single);
begin
  if FObjectData.GetPropertyEnabled(FObjectData.FCollisionMesh) then
    FObjectData.FCollisionMesh.FBVTestShpereRadius := Val;
end;
{ @end $7CD170 }

{ @routine $7CD1A4 TXGameObject_RayCastIntersect }
function TXGameObject.RayCastIntersect(const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector4f): Boolean;
begin
  Result := FActor.RayCastIntersect(RayStart, RayVector, IntersectPoint, IntersectNormal);
end;
{ @end $7CD1A4 }

{ @routine $7CD1C0 TXGameObject_OctreeRayCastIntersectTriInfo }
function TXGameObject.OctreeRayCastIntersectTriInfo(const Origin, Direction: TVector; Point, Normal: PVector;
  Triangle: POctreeTriangleInfo): Boolean;
begin
  Result := FActor.OctreeRayCastIntersectTriInfo(Origin, Direction, Point, Normal, Triangle);
end;
{ @end $7CD1C0 }

{ @routine $7CD1E0 TXGameObject_OctreeRayCastIntersect }
function TXGameObject.OctreeRayCastIntersect(const Origin, Direction: TVector; Point, Normal: PVector): Boolean;
begin
  Result := FActor.OctreeRayCastIntersect(Origin, Direction, Point, Normal);
end;
{ @end $7CD1E0 }

{ @routine $7CD1FC TXGameObject_OctreeRayCastIntersectChildren }
function TXGameObject.OctreeRayCastIntersectChildren(const Origin, RayDirection: TVector; var Point, Normal: TVector): Boolean;
var
  I: Integer;
  Nearest, Distance: Single;
  HitPoint, HitNormal: TVector;
begin
  Result := OctreeRayCastIntersect(Origin, RayDirection, @Point, @Normal);
  if Result then Nearest := VectorDistance(Origin, Point);
  with Self do
    for I := 1 to GetCount - 1 do
    begin
      if not Get(I).FVisible then Continue;
      if TXGameObject(Get(I)).OctreeRayCastIntersect(Origin, RayDirection, @HitPoint, @HitNormal) then
      begin
        Distance := VectorDistance(Origin, HitPoint);
        if not Result or (Distance < Nearest) then
        begin
          Result := True;
          Nearest := Distance;
          Point := HitPoint;
          Normal := HitNormal;
        end;
      end;
    end;
  if Result then NormalizeVector(Normal);
end;
{ @end $7CD1FC }

{ @routine $7CD6E8 TXGameObject_OctreeSphereSweepIntersect }
function TXGameObject.OctreeSphereSweepIntersect(const StartPos, EndPos: TVector; Radius: Single; var HitPos, HitPoint, HitNormal: TVector): Boolean;
var
  Distance: Single;
  // The nested routine locates the surrounding variables across three unused local ranges.
  UnusedAfterDistance: array[0..19] of Byte;
  Candidate: TVector;
  UnusedAfterCandidate: array[0..7] of Byte;
  RayDirection: TVector;
  UnusedAfterDirection: array[0..15] of Byte;
  Matrix, InverseMatrix: TMatrix;
  BestPos, BestPoint, BestNormal: TVector;
  I: Integer;
  Obj: TXGameObject;

  // @nested $7CD2E8 DoChildrenRayCastIntersect
  procedure DoChildrenRayCastIntersect(Parent: TXGameObject); // @addr $7CD2E8
  var J: Integer;
  begin
    for J := 1 to Parent.GetCount - 1 do
      if TXGameObject(Parent.Get(J)).GetRayCastIntersectEnabled and
         TXGameObject(Parent.Get(J)).GetBVRayCastIntersectEnabled then
      begin
        if TXGameObject(Parent.Get(J)).GetRayCastUsingTLF and (TXGameObject(Parent.Get(J)).FActor.FMasterObject.FActorType = aarTransform) then
        begin
          Matrix := TXGameObject(Parent.Get(J)).FActor.FMasterObject.GetTransformationFrameListMatrix(TXGameObject(Parent.Get(J)).FActor.FCurrentFrame);
          InverseMatrix := Matrix;
          InvertMatrix(InverseMatrix);
          if TXGameObject(Parent.Get(J)).FActor.OctreeSphereSweepIntersectTransformed(Matrix, InverseMatrix, StartPos, RayDirection, Distance, Radius, @HitPoint, @HitNormal) and
             LineSphereIntersect(StartPos, RayDirection, HitPoint, Radius, HitPos, Candidate) then
          begin
            if VectorDistance2(StartPos, HitPos) > VectorDistance2(StartPos, Candidate) then HitPos := Candidate;
            if not Result or (VectorDistance2(StartPos, BestPos) > VectorDistance2(StartPos, HitPos)) then
            begin
              BestPos := HitPos;
              BestPoint := HitPoint;
              BestNormal := HitNormal;
              Result := True;
            end;
          end;
        end
        else
        begin
          if TXGameObject(Parent.Get(J)).FActor.OctreeSphereSweepIntersect(StartPos, RayDirection, Distance, Radius, @HitPoint, @HitNormal) and
             LineSphereIntersect(StartPos, RayDirection, HitPoint, Radius, HitPos, Candidate) then
          begin
            if VectorDistance2(StartPos, HitPos) > VectorDistance2(StartPos, Candidate) then HitPos := Candidate;
            if not Result or (VectorDistance2(StartPos, BestPos) > VectorDistance2(StartPos, HitPos)) then
            begin
              BestPos := HitPos;
              BestPoint := HitPoint;
              BestNormal := HitNormal;
              Result := True;
            end;
          end;
        end;
        DoChildrenRayCastIntersect(TXGameObject(Parent.Get(J)));
      end;
  end;
begin
  Result := False;
  BestPos := EndPos;
  BestPoint := EndPos;
  Distance := VectorDistance(StartPos, EndPos);
  if Distance < 0.000001 then Exit;
  RayDirection := VectorDirection(StartPos, EndPos);
  for I := 0 to TXSpaceChild(FSpatialData).CountOfCollidedObjects - 1 do
    if TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject).GetRayCastIntersectEnabled and
       TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject).GetBVRayCastIntersectEnabled then
    begin
      Obj := TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject);
      if Obj.GetRayCastUsingTLF and (Obj.FActor.FMasterObject.FActorType = aarTransform) then
      begin
        Matrix := Obj.FActor.FMasterObject.GetTransformationFrameListMatrix(Obj.FActor.FCurrentFrame);
        InverseMatrix := Matrix;
        InvertMatrix(InverseMatrix);
        if Obj.FActor.OctreeSphereSweepIntersectTransformed(Matrix, InverseMatrix, StartPos, RayDirection, Distance, Radius, @HitPoint, @HitNormal) and
           LineSphereIntersect(StartPos, RayDirection, HitPoint, Radius, HitPos, Candidate) then
        begin
          if VectorDistance2(StartPos, HitPos) > VectorDistance2(StartPos, Candidate) then HitPos := Candidate;
          if not Result or (VectorDistance2(StartPos, BestPos) > VectorDistance2(StartPos, HitPos)) then
          begin
            BestPos := HitPos;
            BestPoint := HitPoint;
            BestNormal := HitNormal;
            Result := True;
          end;
        end;
      end
      else
      begin
        if Obj.FActor.OctreeSphereSweepIntersect(StartPos, RayDirection, Distance, Radius, @HitPoint, @HitNormal) and
           LineSphereIntersect(StartPos, RayDirection, HitPoint, Radius, HitPos, Candidate) then
        begin
          if VectorDistance2(StartPos, HitPos) > VectorDistance2(StartPos, Candidate) then HitPos := Candidate;
          if not Result or (VectorDistance2(StartPos, BestPos) > VectorDistance2(StartPos, HitPos)) then
          begin
            BestPos := HitPos;
            BestPoint := HitPoint;
            BestNormal := HitNormal;
            Result := True;
          end;
        end;
      end;
      DoChildrenRayCastIntersect(TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject));
    end;
  HitPos := BestPos;
  HitPoint := BestPoint;
  HitNormal := BestNormal;
  if Result then NormalizeVector(HitNormal);
end;
{ @end $7CD6E8 }

{ @routine $7CDACC TXGameObject_GetCollisionRadius }
function TXGameObject.GetCollisionRadius: Single;
begin
  if FActive then Result := TXSpaceChild(FSpatialData).CollisionBoundingSphereRadius
  else Result := BoundingSphereRadius;
end;
{ @end $7CDACC }

{ @routine $7CDAF8 TXGameObject_SetCollisionRadius }
procedure TXGameObject.SetCollisionRadius(r: Single);
begin
  FCollisionIndex1 := -1;
  FCollisionIndex2 := -1;
  if FActive then
    TXSpaceChild(FSpatialData).SetCollisionCustomBoundingSphere(r);
end;
{ @end $7CDAF8 }

{ @routine $7CDB2C TXGameObject_DoCollidedMesh }
procedure TXGameObject.DoCollidedMesh(Sender, Other: TOSWBaseSceneObject);
var
  Collision: TXCollisionMeshProperty;
begin
  FCollisionIndex1 := -1;
  FCollisionIndex2 := -1;
  TXGameObject(Other).FCollisionIndex1 := -1;
  TXGameObject(Other).FCollisionIndex2 := -1;
  if GetRayCastIntersectEnabled then
  begin
    if not TXGameObject(Other).GetRayCastIntersectEnabled then
      Inc(TXGameObject(Other).FHeightCollisionCount);
  end
  else if TXGameObject(Other).GetRayCastIntersectEnabled then
    Inc(FHeightCollisionCount);
  if GetBVRayCastIntersectEnabled then
  begin
    if not TXGameObject(Other).GetBVRayCastIntersectEnabled then
    begin
      Inc(TXGameObject(Other).FGroupValue);
      if (TXGroup(TXGameObject(Other).FGroup) <> nil) and FObjectData.FCollisionMesh.FAffectGroup then
        TXGroup(TXGameObject(Other).FGroup).FBVRayCastIntersected := TXGroup(TXGameObject(Other).FGroup).FBVRayCastIntersected + 1;
    end;
  end
  else if TXGameObject(Other).GetBVRayCastIntersectEnabled then
  begin
    Inc(FGroupValue);
    if (TXGroup(FGroup) <> nil) and TXGameObject(Other).FObjectData.FCollisionMesh.FAffectGroup then
      TXGroup(FGroup).FBVRayCastIntersected := TXGroup(FGroup).FBVRayCastIntersected + 1;
  end;
  if FCollisionParticipation and (FMoveData.FMode <> mmNone) and TXGameObject(Other).FCollisionParticipation then
    FCollisionInertia.FastAvoidObject(Other);
  if FObjectData.FCollisionMesh.FOnEnter <> EmptyStr then
  begin
    Collision := FObjectData.FCollisionMesh;
    FLastCollisionOther := TXGameObject(Other);
    if (Collision.FCollidedExecRQFr <> cerqNone) and
      ((FOwnerPlayer = TXGameObject(Other).FOwnerPlayer) or TXPlayer(FOwnerPlayer).IsFriendPlayer(TXPlayer(TXGameObject(Other).FOwnerPlayer))) then
    begin
      if not Collision.FCollidedExecMMNoneFr or (TXGameObject(Other).FMoveData.FMode = mmNone) then
        case Collision.FCollidedExecRQFr of
          cerqFull: Collision.DoCollide(Self);
          cerqBack: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVFr) = rqBack then
               Collision.DoCollide(Self);
          cerqLeft: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVFr) = rqLeft then
               Collision.DoCollide(Self);
          cerqFront: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVFr) = rqFront then
               Collision.DoCollide(Self);
          cerqRight: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVFr) = rqRight then
               Collision.DoCollide(Self);
        end;
    end
    else if (Collision.FCollidedExecRQEn <> cerqNone) and
      (FOwnerPlayer <> TXGameObject(Other).FOwnerPlayer) and TXPlayer(FOwnerPlayer).IsEnemyPlayer(TXPlayer(TXGameObject(Other).FOwnerPlayer)) then
    begin
      if not Collision.FCollidedExecMMNoneEn or (TXGameObject(Other).FMoveData.FMode = mmNone) then
        case Collision.FCollidedExecRQEn of
          cerqFull: Collision.DoCollide(Self);
          cerqBack: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVEn) = rqBack then
               Collision.DoCollide(Self);
          cerqLeft: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVEn) = rqLeft then
               Collision.DoCollide(Self);
          cerqFront: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVEn) = rqFront then
               Collision.DoCollide(Self);
          cerqRight: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVEn) = rqRight then
               Collision.DoCollide(Self);
        end;
    end
    else if Collision.FCollidedExecRQNl <> cerqNone then
    begin
      if not Collision.FCollidedExecMMNoneNl or (TXGameObject(Other).FMoveData.FMode = mmNone) then
        case Collision.FCollidedExecRQNl of
          cerqFull: Collision.DoCollide(Self);
          cerqBack: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVNl) = rqBack then
               Collision.DoCollide(Self);
          cerqLeft: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVNl) = rqLeft then
               Collision.DoCollide(Self);
          cerqFront: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVNl) = rqFront then
               Collision.DoCollide(Self);
          cerqRight: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FCollidedExecRQFOVNl) = rqRight then
               Collision.DoCollide(Self);
        end;
    end;
  end;
end;
{ @end $7CDB2C }

{ @routine $7CDF6C TXGameObject_DoUncollidedMesh }
procedure TXGameObject.DoUncollidedMesh(Sender, Other: TOSWBaseSceneObject);
var
  Collision: TXCollisionMeshProperty;
begin
  FCollisionIndex1 := -1;
  FCollisionIndex2 := -1;
  with TXGameObject(Other) do
  begin
    FCollisionIndex1 := -1;
    FCollisionIndex2 := -1;
  end;
  if GetRayCastIntersectEnabled then
  begin
    with TXGameObject(Other) do
      if not GetRayCastIntersectEnabled and (FHeightCollisionCount > 0) then
        Dec(FHeightCollisionCount);
  end
  else if TXGameObject(Other).GetRayCastIntersectEnabled and (FHeightCollisionCount > 0) then
    Dec(FHeightCollisionCount);
  if GetBVRayCastIntersectEnabled then
  begin
    with TXGameObject(Other) do
      if not GetBVRayCastIntersectEnabled and (FGroupValue > 0) then
      begin
        Dec(FGroupValue);
        if (TXGroup(TXGameObject(Other).FGroup) <> nil) and Self.FObjectData.FCollisionMesh.FAffectGroup then
          TXGroup(TXGameObject(Other).FGroup).FBVRayCastIntersected := TXGroup(TXGameObject(Other).FGroup).FBVRayCastIntersected - 1;
      end;
  end
  else if TXGameObject(Other).GetBVRayCastIntersectEnabled and (FGroupValue > 0) then
  begin
    Dec(FGroupValue);
    if (TXGroup(FGroup) <> nil) and TXGameObject(Other).FObjectData.FCollisionMesh.FAffectGroup then
      TXGroup(FGroup).FBVRayCastIntersected := TXGroup(FGroup).FBVRayCastIntersected - 1;
  end;
  if FObjectData.FCollisionMesh.FOnExit <> EmptyStr then
  begin
    Collision := FObjectData.FCollisionMesh;
    FLastCollisionOther := TXGameObject(Other);
    if (Collision.FUnCollidedExecRQFr <> cerqNone) and
      ((FOwnerPlayer = TXGameObject(Other).FOwnerPlayer) or TXPlayer(FOwnerPlayer).IsFriendPlayer(TXPlayer(TXGameObject(Other).FOwnerPlayer))) then
    begin
      if not Collision.FUnCollidedExecMMNoneFr or (TXGameObject(Other).FMoveData.FMode = mmNone) then
        if Collision.FUnCollidedExecRQTestAllFrontFr then
          Collision.DoUncollide(Self)
        else
        case Collision.FUnCollidedExecRQFr of
          cerqFull: Collision.DoUncollide(Self);
          cerqBack: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVFr) = rqBack then
               Collision.DoUncollide(Self);
          cerqLeft: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVFr) = rqLeft then
               Collision.DoUncollide(Self);
          cerqFront: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVFr) = rqFront then
               Collision.DoUncollide(Self);
          cerqRight: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVFr) = rqRight then
               Collision.DoUncollide(Self);
        end;
    end
    else if (Collision.FUnCollidedExecRQEn <> cerqNone) and
      (FOwnerPlayer <> TXGameObject(Other).FOwnerPlayer) and TXPlayer(FOwnerPlayer).IsEnemyPlayer(TXPlayer(TXGameObject(Other).FOwnerPlayer)) then
    begin
      if not Collision.FUnCollidedExecMMNoneEn or (TXGameObject(Other).FMoveData.FMode = mmNone) then
        case Collision.FUnCollidedExecRQEn of
          cerqFull: Collision.DoUncollide(Self);
          cerqBack: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVEn) = rqBack then
               Collision.DoUncollide(Self);
          cerqLeft: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVEn) = rqLeft then
               Collision.DoUncollide(Self);
          cerqFront: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVEn) = rqFront then
               Collision.DoUncollide(Self);
          cerqRight: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVEn) = rqRight then
               Collision.DoUncollide(Self);
        end;
    end
    else if Collision.FUnCollidedExecRQNl <> cerqNone then
    begin
      if not Collision.FUnCollidedExecMMNoneNl or (TXGameObject(Other).FMoveData.FMode = mmNone) then
        case Collision.FUnCollidedExecRQNl of
          cerqFull: Collision.DoUncollide(Self);
          cerqBack: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVNl) = rqBack then
               Collision.DoUncollide(Self);
          cerqLeft: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVNl) = rqLeft then
               Collision.DoUncollide(Self);
          cerqFront: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVNl) = rqFront then
               Collision.DoUncollide(Self);
          cerqRight: if GetRelativeQuarterExt(TXGameObject(Other), Collision.FUnCollidedExecRQFOVNl) = rqRight then
               Collision.DoUncollide(Self);
        end;
    end;
  end;
end;
{ @end $7CDF6C }

{ @routine $7CE3C0 TXGameObject_CountCollidedObjects }
function TXGameObject.CountCollidedObjects: Integer;
begin
  Result := TXSpaceChild(FSpatialData).CountOfCollidedObjects;
end;
{ @end $7CE3C0 }

{ @routine $7CE3CC TXGameObject_GetCollidedObject }
function TXGameObject.GetCollidedObject(Index: Integer): TOSWBaseSceneObject;
begin
  if (Index >= 0) and (Index < CountCollidedObjects) then
    Result := TXSpaceChild(FSpatialData).GetCollidedObject(Index).FSceneObject
  else
    Result := nil;
end;
{ @end $7CE3CC }

{ @routine $7CE3FC TXGameObject_GetCollidedStateIndex }
function TXGameObject.GetCollidedStateIndex: Integer;
begin
  if FCollisionEnterState < 0 then
    FCollisionEnterState := FObjectData.FStateMachine.FStateMachine.IndexOfState(FObjectData.FCollisionMesh.FOnEnter);
  Result := FCollisionEnterState;
end;
{ @end $7CE3FC }

{ @routine $7CE430 TXGameObject_GetCollidedStateName }
function TXGameObject.GetCollidedStateName: AnsiString;
begin
  Result := FObjectData.FCollisionMesh.FOnEnter;
end;
{ @end $7CE430 }

{ @routine $7CE44C TXGameObject_SetCollidedStateName }
procedure TXGameObject.SetCollidedStateName(const Statename: AnsiString);
begin
  if Length(Statename) > 0 then FCollisionEnterState := -1;
  FObjectData.FCollisionMesh.SetCollidedStateName(Statename);
end;
{ @end $7CE44C }

{ @routine $7CE47C TXGameObject_GetUncollidedStateIndex }
function TXGameObject.GetUncollidedStateIndex: Integer;
begin
  if FCollisionExitState < 0 then
    FCollisionExitState := FObjectData.FStateMachine.FStateMachine.IndexOfState(FObjectData.FCollisionMesh.FOnExit);
  Result := FCollisionExitState;
end;
{ @end $7CE47C }

{ @routine $7CE4B0 TXGameObject_GetUncollidedStateName }
function TXGameObject.GetUncollidedStateName: AnsiString;
begin
  Result := FObjectData.FCollisionMesh.FOnExit;
end;
{ @end $7CE4B0 }

{ @routine $7CE4CC TXGameObject_SetUncollidedStateName }
procedure TXGameObject.SetUncollidedStateName(const Statename: AnsiString);
begin
  if Length(Statename) > 0 then FCollisionExitState := -1;
  FObjectData.FCollisionMesh.SetUncollidedStateName(Statename);
end;
{ @end $7CE4CC }

{ @routine $7CE4FC TXGameObject_GetCollisionExecAsFunc }
function TXGameObject.GetCollisionExecAsFunc: Boolean;
begin
  Result := FObjectData.FCollisionMesh.FExecStateAsFunc;
end;
{ @end $7CE4FC }

{ @routine $7CE50C TXGameObject_SetCollisionExecAsFunc }
procedure TXGameObject.SetCollisionExecAsFunc(Val: Boolean);
begin
  FObjectData.FCollisionMesh.FExecStateAsFunc := Val;
end;
{ @end $7CE50C }

{ @routine $7CE51C TXGameObject_GetEnemyInCollisionList }
function TXGameObject.GetEnemyInCollisionList: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to TXSpaceChild(FSpatialData).CountOfCollidedObjects - 1 do
  begin
    Result := TXPlayer(FOwnerPlayer).IsEnemyPlayer(TXPlayer(TXGameObject(TXSpaceChild(FSpatialData).GetCollidedObject(I).FSceneObject).FOwnerPlayer));
    if Result then Break;
  end;
end;
{ @end $7CE51C }

{ @routine $7CE56C TXGameObject_GetDepthUnderWater }
function TXGameObject.GetDepthUnderWater: Single;
var
  Water: TXWaterProxy;
begin
  Water := gProject.GetTerrain.TerrainData.GetWaterProxy(
    OSWGeometry.Floor(FPosition.FCoords[0]) + gProject.GetTerrain.Width div 2,
    OSWGeometry.Floor(FPosition.FCoords[2]) + gProject.GetTerrain.Height div 2);
  if Water <> nil then
    Result := Water.GetWaterOffset + Water.FPosition.FCoords[1] - FPosition.FCoords[1]
  else
    Result := -1;
end;
{ @end $7CE56C }

{ @routine $7CE60C TXGameObject_GetPositionInWater }
function TXGameObject.GetPositionInWater: Boolean;
var
  Water: TXWaterProxy;
begin
  Water := gProject.GetTerrain.TerrainData.GetWaterProxy(
    OSWGeometry.Floor(FPosition.FCoords[0]) + gProject.GetTerrain.Width div 2,
    OSWGeometry.Floor(FPosition.FCoords[2]) + gProject.GetTerrain.Height div 2);
  Result := (Water <> nil) and (Water.GetWaterOffset + Water.FPosition.FCoords[1] > FPosition.FCoords[1]);
end;
{ @end $7CE60C }

{ @routine $7CE6A4 TXGameObject_GetTileBlock }
function TXGameObject.GetTileBlock: TXTileBlock;
begin
  Result := gProject.GetTerrain.FHeightField.GetTileBlock(FPosition.FCoords[0], FPosition.FCoords[2]);
end;
{ @end $7CE6A4 }

{ @routine $7CE6CC TXGameObject_GetCollidesFrontFriendCounter }
function TXGameObject.GetCollidesFrontFriendCounter: Integer;
var
  I: Integer;
  Other: TXGameObject;
begin
  if FCollisionIndex2 < 0 then
  begin
    FCollisionIndex2 := 0;
    for I := 0 to CountCollidedObjects - 1 do
    begin
      Other := TXGameObject(GetCollidedObject(I));
      if ((FOwnerPlayer = Other.FOwnerPlayer) or TXPlayer(FOwnerPlayer).IsFriendPlayer(TXPlayer(Other.FOwnerPlayer))) and
        (GetRelativeQuarter(Other) = rqFront) then
        Inc(FCollisionIndex2);
    end;
  end;
  Result := FCollisionIndex2;
end;
{ @end $7CE6CC }

{ @routine $7CE744 TXGameObject_GetCollidesSTOCounter }
function TXGameObject.GetCollidesSTOCounter: Integer;
var
  I: Integer;
  Other: TXGameObject;
begin
  if FCollisionIndex1 < 0 then
  begin
    FCollisionIndex1 := 0;
    for I := 0 to CountCollidedObjects - 1 do
    begin
      Other := TXGameObject(GetCollidedObject(I));
      if Other.FStateTargetObject = Self then Inc(FCollisionIndex1);
    end;
  end;
  Result := FCollisionIndex1;
end;
{ @end $7CE744 }

function TXGameObject.GetAbsoluteBoundingSphereRadius: Single;
var
  Box: TAABB;
  Sphere: TBSphere;
begin
  Box := AxisAlignedBoundingBox;
  AABBToBSphere(Box, Sphere);
  Result := Sphere.Radius;
end;

{ @routine $7CE790 TXGameObject_IsImpPoolRequested }
function TXGameObject.IsImpPoolRequested: Boolean;
begin
  Result := FActive and (TXSpaceChild(FSpatialData).FFarRenderGroup <> nil);
end;
{ @end $7CE790 }

{ @routine $7CE7AC TXGameObject_IsMeshPoolRequested }
function TXGameObject.IsMeshPoolRequested: Boolean;
begin
  if FActive then Result := TXSpaceChild(FSpatialData).FNearRenderGroup <> nil
  else Result := FRenderPool <> nil;
end;
{ @end $7CE7AC }

{ @routine $7CE7D0 TXGameObject_IsRSLODPoolRequested }
function TXGameObject.IsRSLODPoolRequested: Boolean;
begin
  if FActive then Result := TXSpaceChild(FSpatialData).FRenderCallbacks <> nil
  else Result := FShaderRenderPool <> nil;
end;
{ @end $7CE7D0 }

{ @routine $7CE7F4 TXGameObject_PrepareDynamicUniforms }
procedure TXGameObject.PrepareDynamicUniforms;
begin
  if GetLODActor.DynamicUniforms.Count > 0 then
    if DynamicUniforms = nil then
    begin
      DynamicUniforms := TXDynamicUniforms.Create;
      DynamicUniforms.Assign(GetLODActor.DynamicUniforms);
      DynamicUniforms.SourceObject := Self;
    end
    else if not GetLODActor.DynamicUniforms.IsSame(DynamicUniforms) then
    begin
      DynamicUniforms.Assign(GetLODActor.DynamicUniforms);
      DynamicUniforms.SourceObject := Self;
    end;
end;
{ @end $7CE7F4 }

{ @routine $7CE88C TXGameObject_PrepareChildrenDynamicUniforms }
procedure TXGameObject.PrepareChildrenDynamicUniforms;
var
  I: Integer;
  Child: TXGameObject;
begin
  if (DynamicUniforms <> nil) and (DynamicUniforms.Count > 0) then
    for I := 1 to GetCount - 1 do
    begin
      Child := TXGameObject(Get(I));
      if (Child.DynamicUniforms <> nil) and (Child.DynamicUniforms.Count = DynamicUniforms.Count) then
      begin
        Child.DynamicUniforms.Assign(DynamicUniforms);
        Child.PrepareChildrenDynamicUniforms;
      end;
    end;
end;
{ @end $7CE88C }

procedure TXGameObject.ApplyDynamicUniforms(var RCI: TRenderContextInfo);
begin
  if (DynamicUniforms <> nil) and (stagDynamicUniforms in RCI.States.ShaderOptions) then
    TXLightShader(RCI.States.AppliedShader).ActiveShader.ApplyDynamicUniforms(DynamicUniforms);
end;

{ @routine $7CE90C TXGameObject_RequestImpPool }
function TXGameObject.RequestImpPool: TXRenderPoolItem;
var
  Imposter: TImposter;
begin
  UnrequestImpPool;
  Imposter := GetLODActor.RequestImposterFor(GetActorIndex, GetLibMaterial);
  if Imposter <> nil then
    TXSpaceChild(FSpatialData).FFarRenderGroup := gProject.GetSpacePartition.FFarPools.RequestPoolFor(
      Imposter, nil, Imposter.Builder.MinDistance, Imposter.Builder.MinDistance,
      gProject.GetSpacePartition.DoRenderImposterPool);
  Result := TXSpaceChild(FSpatialData).FFarRenderGroup;
end;
{ @end $7CE90C }

{ @routine $7CE98C TXGameObject_UnrequestImpPool }
procedure TXGameObject.UnrequestImpPool;
begin
  if TXSpaceChild(FSpatialData).FFarRenderGroup <> nil then
  begin
    FActor.FMasterObject.UnRequestImposter(TImposter(TXSpaceChild(FSpatialData).FFarRenderGroup.Mesh));
    TXSpaceChild(FSpatialData).FFarRenderGroup := nil;
  end;
end;
{ @end $7CE98C }

{ @routine $7CE9C0 TXGameObject_RequestMeshPool }
function TXGameObject.RequestMeshPool: TXRenderPoolItem;
begin
  if FActive then
  begin
    if GetLODActor.MeshPooled then
    begin
      TXSpaceChild(FSpatialData).FNearRenderGroup := gProject.GetSpacePartition.FNearPools.RequestPoolFor(
        GetLODActor, GetLibMaterial, GetLODActor.MeshPoolMinDist,
        GetLODActor.MeshPoolMaxDist, GetLODActor.MeshPoolMinDistIM2,
        GetLODActor.MeshPoolMaxDistIM2, gProject.GetSpacePartition.DoRenderMeshPool);
      TXSpaceChild(FSpatialData).FNearRenderGroup.RenderData := GetLODActor.SortID;
    end
    else TXSpaceChild(FSpatialData).FNearRenderGroup := nil;
    Result := TXSpaceChild(FSpatialData).FNearRenderGroup;
  end
  else
  begin
    if GetLODActor.MeshPooled then
    begin
      FRenderPool := gProject.GetSpacePartition.FExtraPools.RequestPoolFor(
        GetLODActor, GetLibMaterial, GetLODActor.MeshPoolMinDist,
        GetLODActor.MeshPoolMaxDist, GetLODActor.MeshPoolMinDistIM2,
        GetLODActor.MeshPoolMaxDistIM2, gProject.GetSpacePartition.DoRenderMeshPoolChild);
      FRenderPool.RenderData := GetLODActor.SortID;
    end
    else FRenderPool := nil;
    Result := FRenderPool;
  end;
end;
{ @end $7CE9C0 }

{ @routine $7CEB40 TXGameObject_UnrequestMeshPool }
procedure TXGameObject.UnrequestMeshPool;
begin
  if FActive then TXSpaceChild(FSpatialData).FNearRenderGroup := nil
  else FRenderPool := nil;
end;
{ @end $7CEB40 }

{ @routine $7CEB60 TXGameObject_RequestRSLODPool }
function TXGameObject.RequestRSLODPool: TXRenderShaderLODList;
var
  Material: TOSWLibMaterial;
begin
  if FActive then
  begin
    if GetLODActor.ShaderLODList.Enabled then
    begin
      GetLODActor.DoShaderLODTestGPU(gProject.GetRender.Tree.FShadowMap.LightShader);
      PrepareDynamicUniforms;
      Material := GetLibMaterial;
      if Material = nil then Material := DefaultGameObjectMaterial;
      TXSpaceChild(FSpatialData).FRenderCallbacks := TXRenderShaderLODList(
        gProject.GetSpacePartition.FShaderPools.RequestPoolFor(GetLODActor.ShaderLODList,
        Material, gProject.GetSpacePartition.DoRenderMatPool,
        gProject.GetSpacePartition.DoRenderMatPool, GetLODActor.SortID));
    end
    else TXSpaceChild(FSpatialData).FRenderCallbacks := nil;
    Result := TXSpaceChild(FSpatialData).FRenderCallbacks;
  end
  else
  begin
    if GetLODActor.ShaderLODList.Enabled then
    begin
      GetLODActor.DoShaderLODTestGPU(gProject.GetRender.Tree.FShadowMap.LightShader);
      PrepareDynamicUniforms;
      Material := GetLibMaterial;
      if Material = nil then Material := DefaultGameObjectMaterial;
      FShaderRenderPool := TXRenderShaderLODList(gProject.GetSpacePartition.FExtraShaderPools.RequestPoolFor(
        GetLODActor.ShaderLODList, Material, gProject.GetSpacePartition.DoRenderMatPoolChild,
        gProject.GetSpacePartition.DoRenderMatPoolChild, GetLODActor.SortID));
    end
    else FShaderRenderPool := nil;
    Result := FShaderRenderPool;
  end;
end;
{ @end $7CEB60 }

{ @routine $7CED14 TXGameObject_UnRequestRSLODPool }
procedure TXGameObject.UnRequestRSLODPool;
begin
  if FActive then TXSpaceChild(FSpatialData).FRenderCallbacks := nil
  else FShaderRenderPool := nil;
end;
{ @end $7CED14 }

{ @routine $7CED34 TXGameObject_RequestPools }
procedure TXGameObject.RequestPools;
begin
  if FActive then RequestImpPool;
  RequestMeshPool;
  RequestRSLODPool;
end;
{ @end $7CED34 }

{ @routine $7CED58 TXGameObject_UnRequestPools }
procedure TXGameObject.UnRequestPools;
begin
  if FActive then UnrequestImpPool;
  UnrequestMeshPool;
  UnRequestRSLODPool;
end;
{ @end $7CED58 }

{ @routine $7CED7C TXGameObject_RequestPoolsChildren }
procedure TXGameObject.RequestPoolsChildren;
var
  I: Integer;
begin
  RequestPools;
  for I := 1 to GetCount - 1 do TXGameObject(Get(I)).RequestPoolsChildren;
end;
{ @end $7CED7C }

{ @routine $7CEDB4 TXGameObject_UnrequestPoolsChildren }
procedure TXGameObject.UnrequestPoolsChildren;
var
  I: Integer;
begin
  UnRequestPools;
  for I := 1 to GetCount - 1 do TXGameObject(Get(I)).UnrequestPoolsChildren;
end;
{ @end $7CEDB4 }

{ @routine $7CEDEC TXGameObject_RequestPoolsChildrenByLODActor }
procedure TXGameObject.RequestPoolsChildrenByLODActor(Actor: TXLODActor);
var
  I: Integer;
begin
  if Actor = GetLODActor then
    RequestPools;
  for I := 1 to GetCount - 1 do
    TXGameObject(Get(I)).RequestPoolsChildrenByLODActor(Actor);
end;
{ @end $7CEDEC }

{ @routine $7CEE34 TXGameObject_UnRequestPoolsChildrenByLODActor }
procedure TXGameObject.UnRequestPoolsChildrenByLODActor(Actor: TXLODActor);
var
  I: Integer;
begin
  if Actor = GetLODActor then
    UnRequestPools;
  for I := 1 to GetCount - 1 do
    TXGameObject(Get(I)).UnRequestPoolsChildrenByLODActor(Actor);
end;
{ @end $7CEE34 }

{ @routine $7CEE7C TXGameObject_SetTagStates }
procedure TXGameObject.SetTagStates(Astatestag: Integer);
begin
  if Astatestag <> FStatesTagDirect then
  begin
    FStateChanges := FStateChanges + [gotuTagStates, gotuNeedToRecord];
    FStatesTagDirect := Astatestag;
    {$IFDEF FPC}
    FStateTickScale := 1;
    FStateTickSkip := 255;
    {$ENDIF}
  end;
end;
{ @end $7CEE7C }

{ @routine $7CEEA8 TXGameObject_ToString }
function TXGameObject.ToString: AnsiString;
begin
  Result := GetBaseName + ':' + GetCustomName;
end;
{ @end $7CEEA8 }

{ @routine $7CEF24 TXGameObject_OnDestroySpaceChild }
procedure TXGameObject.OnDestroySpaceChild(Sender: TObject);
begin
  if FSpatialData = Sender then
  begin
    TXSpaceChild(FSpatialData).FOnDestroy := nil;
    SetCollidedStateName('');
    if TXSpaceChild(FSpatialData).FCollisionEnabled then TXSpaceChild(FSpatialData).SetCollisionDetection(False);
    TXSpaceChild(FSpatialData).ClearCollidedObjects;
    UnRequestPools;
    TXSpaceChild(FSpatialData).ClearFromSpaceSectors(True);
    FSpatialData := nil;
  end;
end;
{ @end $7CEF24 }

{ @routine $7CEF80 TXGameObject_DoRayCastNormalize }
procedure TXGameObject.DoRayCastNormalize(Frame: Integer; UseBounds: Boolean);
var
  Height: Single;
  Matrix, AbsoluteMatrix, ParentMatrix: TMatrix;
  Right, Cross, Point: TVector;
  Normal, Edge1, Edge2: TAffineVector;
  InverseParent: TMatrix;
  Up, Direction: TVector;
  Minimum, Maximum: TAffineVector;
  HitPos, HitNormal: TVector;
  Center, A, B, C: TAffineVector;
  Triangle: TOctreeTriangleInfo;
begin
  if UseBounds then
  begin
    FActor.FMasterObject.GetActor(FActor.FLOD).GetExtentsFrame(Frame, Minimum, Maximum);
    Center := NullVector;
    AbsoluteMatrix := AbsoluteMatrixAsAddress^;
    SetVector(AbsoluteMatrix[3], NullHmgPoint);
    Minimum := VectorTransform(Minimum, AbsoluteMatrix);
    Maximum := VectorTransform(Maximum, AbsoluteMatrix);
    AddVector(Center, Minimum);
    AddVector(Center, Maximum);
    ScaleVector(Center, 0.5);
    AddVector(Center, AbsolutePositionAsAddress^);
  end
  else
    SetVector(Center, AbsolutePositionAsAddress^);
  SetVector(Point, Center, 1);
  Height := gProject.GetTerrain.RayCastIntersect2(Point[0], -Point[2]) + GetRayCastOffsetY;
  if FHeightCollisionCount > 0 then
  begin
    if DoRayCastIntersect(Height, Point, @HitPos, @HitNormal, @Triangle) then
    begin
      SetVector(A, Triangle.Vertex[0]);
      SetVector(B, Triangle.Vertex[1]);
      SetVector(C, Triangle.Vertex[2]);
    end
    else
      gProject.GetTerrain.GetOnTriVerts(Center, A, B, C);
  end
  else
    gProject.GetTerrain.GetOnTriVerts(Center, A, B, C);
  if not FActive then
  begin
    ParentMatrix := FParent.MatrixAsAddress^;
    InverseParent := ParentMatrix;
    InvertMatrix(InverseParent);
  end
  else
  begin
    ParentMatrix := IdentityHmgMatrix;
    InverseParent := IdentityHmgMatrix;
  end;
  Edge1 := VectorSubtract(B, A);
  Edge2 := VectorSubtract(C, A);
  Normal := VectorCrossProduct(Edge1, Edge2);
  NormalizeVector(Normal);
  Up := VectorTransform(FUp.AsVector, ParentMatrix);
  Direction := VectorTransform(FDirection.AsVector, ParentMatrix);
  Direction := VectorMake(Normal, 0);
  NormalizeVector(Direction);
  Cross := VectorCrossProduct(Up, Direction);
  Up := VectorCrossProduct(Direction, Cross);
  NormalizeVector(Up);
  Right := VectorCrossProduct(Up, Direction);
  Right := VectorTransform(Right, InverseParent);
  Up := VectorTransform(Up, InverseParent);
  Direction := VectorTransform(Direction, InverseParent);
  NormalizeVector(Right);
  NormalizeVector(Up);
  NormalizeVector(Direction);
  Matrix[0] := VectorScale(Right, FScale.FCoords[0]);
  Matrix[1] := VectorScale(Up, FScale.FCoords[1]);
  Matrix[2] := VectorScale(Direction, FScale.FCoords[2]);
  Matrix[3] := FPosition.AsVector;
  FHeightUpdated := True;
  SetMatrix(Matrix);
end;
{ @end $7CEF80 }

{ @routine $7CF4DC TXGameObject_RayCastNormalizeFrameChanged }
procedure TXGameObject.RayCastNormalizeFrameChanged(Sender: TObject);
begin
  DoRayCastNormalize(GetCurrentFrame, True);
end;
{ @end $7CF4DC }

{ @routine $7CF4F4 TXGameObject_RayCastUsingTLFFrameChanged }
procedure TXGameObject.RayCastUsingTLFFrameChanged(Sender: TObject);
var
  I: Integer;
  Space: TXSpaceChild;
begin
  if GetRayCastUsingTLF and (FActor.FMasterObject.FActorType = aarTransform) and
    (FActor.FAnimationMode <> aamNone) then
  begin
    if FActive then Space := TXSpaceChild(FSpatialData)
    else Space := TXSpaceChild(FParent.FSpatialData);
    if Space <> nil then
      for I := Space.CountOfCollidedObjects - 1 downto 0 do
        if not TXGameObject(Space.GetCollidedObject(I).FSceneObject).GetRayCastIntersectEnabled then
          TXGameObject(Space.GetCollidedObject(I).FSceneObject).FHeightUpdated := False;
  end;
end;
{ @end $7CF4F4 }

{ @routine $7CF588 TXGameObject_TLFToMatrix }
procedure TXGameObject.TLFToMatrix;
var
  FirstPosition, SecondPosition: TVector;
  Blend, Delta: Single;
  StartFrame: Integer;
  BlendedMatrix: TMatrix;
  Position: TVector;
  Rotation, FirstMatrix, SecondMatrix: TMatrix;
  CurrentFrame, EndFrame, TransitionFrame: Integer;
begin
  if FActor.FMasterObject.FRootFrame.SkeletonCount > 0 then
  begin
    if GetCurrentFrameBlend <> -1 then
    begin
      with FActor do
      begin
        CurrentFrame := FCurrentFrame;
        Delta := FFrameDelta;
        StartFrame := FStartFrame;
        EndFrame := FEndFrame;
        TransitionFrame := FTransitionFrame;
      end;
      Blend := ClampValue((EndFrame - (TransitionFrame + Delta)) /
        (EndFrame - StartFrame), 0, 1);
      FirstMatrix := FActor.FMasterObject.GetTransformationFrameListRotMat(CurrentFrame);
      SecondMatrix := FActor.FMasterObject.GetTransformationFrameListRotMat(TransitionFrame);
      MatrixLerp(FirstMatrix, SecondMatrix, Blend, BlendedMatrix);
      FirstPosition := FActor.FMasterObject.GetTransformationFrameListPosition(CurrentFrame);
      SecondPosition := FActor.FMasterObject.GetTransformationFrameListPosition(TransitionFrame);
      Position := VectorLerp(FirstPosition, SecondPosition, Blend);
      Rotation := BlendedMatrix;
      Position := VectorTransform(Position, MatrixAsAddress^);
      FPosition.AsVector := VectorAdd(FPosition.AsVector, Position);
      SetMatrix(MatrixMultiply(Rotation, MatrixAsAddress^));
    end
    else
    begin
      Position := FActor.FMasterObject.GetTransformationFrameListPosition(FActor.FCurrentFrame);
      Rotation := FActor.FMasterObject.GetTransformationFrameListRotMat(FActor.FCurrentFrame);
      Position := VectorTransform(Position, MatrixAsAddress^);
      FPosition.AsVector := VectorAdd(FPosition.AsVector, Position);
      SetMatrix(MatrixMultiply(Rotation, MatrixAsAddress^));
    end;
  end;
end;
{ @end $7CF588 }

{ @routine $7CF808 TXGameObject_TLFAnimationStop }
procedure TXGameObject.TLFAnimationStop;
begin
  if FActor.FMasterObject.FRootFrame.SkeletonCount > 0 then
  begin
    SetAnimationMode(aamNone);
    SetStartFrame(FActor.FMasterObject.GetIdentityTLFFrame);
    SetEndFrame(FActor.FMasterObject.GetIdentityTLFFrame);
    SetCurrentFrame(FActor.FMasterObject.GetIdentityTLFFrame);
    FActor.FLastFrame := -1;
    FActor.FTransitionFrame := -1;
  end;
end;
{ @end $7CF808 }

{ @routine $7CF89C TXGameObject_AssignTrackPointFromParent }
procedure TXGameObject.AssignTrackPointFromParent;
begin
  if not FActive then
    if TXGameObject(FParent).FMoveData <> DefaultTrackPoint then
    begin
      if FMoveData = DefaultTrackPoint then FMoveData := TXTrackPoint.Create(Self);
      FMoveData.Assign(TXGameObject(FParent).FMoveData);
    end
    else if FMoveData <> DefaultTrackPoint then
    begin
      FMoveData.Destroy;
      FMoveData := DefaultTrackPoint;
    end;
end;
{ @end $7CF89C }

{ @routine $7CF914 TXGameObject_DoDirectToCenter }
procedure TXGameObject.DoDirectToCenter;
var
  Delta, Direction: TAffineVector;
  Cosine: Single;
begin
  VectorSubtract(NullVector, FPosition.AsAffineVector, Delta);
  Delta[1] := 0;
  Direction := GetVirtualDirectionTransformed;
  Direction[1] := 0;
  NormalizeVector(Direction);
  if VectorEqualsEpsilon(Delta, NullVector) then
    Delta := Direction;
  Cosine := ClampValue(VectorAngleCosine(Delta, Direction), -1, 1);
  if VectorCrossProduct(Delta, Direction)[1] > 0 then
    VirtualTurn(OSWGeometry.RadToDeg(OSWGeometry.ArcCos(Cosine)))
  else
    VirtualTurn(-OSWGeometry.RadToDeg(OSWGeometry.ArcCos(Cosine)));
  FDirectionCacheDirty := True;
end;
{ @end $7CF914 }

{ @routine $7CFA24 TXGameObject_SetCollisionInertiaEnabled }
procedure TXGameObject.SetCollisionInertiaEnabled(Collisioninertia: Boolean);
begin
  if FActive and (Collisioninertia <> FCollisionParticipation) then
  begin
    if FCollisionParticipation then
    begin
      FCollisionInertia.Free;
      FCollisionInertia := nil;
      TXSpaceChild(FSpatialData).FCollisionObject := nil;
    end
    else
    begin
      if FCollisionInertia = nil then FCollisionInertia := TXCollisionInertia.Create(Self);
      TXSpaceChild(FSpatialData).FCollisionObject := FCollisionInertia;
    end;
    FCollisionParticipation := Collisioninertia;
  end;
end;
{ @end $7CFA24 }

{ @routine $7CFA9C TXGameObject_OnLODActorChanged }
procedure TXGameObject.OnLODActorChanged(Sender: TObject; Previous: TXLODActor);
var
  I: Integer;
  Group: Cardinal;
begin
  RequestPools;
  Group := FActor.FMasterObject.AAGroup;
  for I := 1 to GetCount - 1 do
    with TXGameObject(Get(I)).FActor do
      if FMasterObject.AAGroup >= 0 then SwitchAAGroup(Group);
end;
{ @end $7CFA9C }

{ @routine $7CFAFC TXGameObject_CalcPath }
function TXGameObject.CalcPath(const Start, Finish: TAffineVector; UseClear: Boolean;
  CurrentIndex, SkipCount, MaxWaveDepth: Integer): Integer;
var
  Position: TAffineVector;
  Cell: TPoint;
begin
  if FCollisionData.CheckLine(Start, Finish, Position) <> ctsNone then
  begin
    FCollisionData.Path.FStartPoint := TXWorld(FCollisionData.World).PositionToWorld(Start);
    FCollisionData.Path.FEndPoint := TXWorld(FCollisionData.World).PositionToWorld(Finish);
    if MaxWaveDepth > 0 then
    begin
      FCollisionData.Path.GetNearestCell(
        FCollisionData.Path.FEndPoint.Y,
        FCollisionData.Path.FEndPoint.X, MaxWaveDepth, Cell.Y, Cell.X);
      FCollisionData.Path.FEndPoint := Cell;
    end;
    if FCollisionData.TestPriorityWithWorld(
      FCollisionData.Path.FEndPoint.X,
      FCollisionData.Path.FEndPoint.Y) then
    begin
      if MaxWaveDepth > 0 then
      begin
        FCollisionData.Path.GetNearestCell(
          FCollisionData.Path.FStartPoint.Y,
          FCollisionData.Path.FStartPoint.X, MaxWaveDepth, Cell.Y, Cell.X);
        FCollisionData.Path.FStartPoint := Cell;
      end;
      if FCollisionData.TestPriorityWithWorld(
        FCollisionData.Path.FStartPoint.X,
        FCollisionData.Path.FStartPoint.Y) then
      begin
        if FCollisionData.Path.GetPath then
        begin
          if UseClear then FMoveData.ClearPoints;
          FCollisionData.Path.BuildPathTrack;
          if UseClear then
          begin
            FMoveData.SetCurrentPointIndex(CurrentIndex);
            FMoveData.FPathIndex := SkipCount;
          end;
          FMoveData.GetCurrentTargetPoint;
          Result := 1;
        end
        else Result := 0;
      end
      else Result := -2;
    end
    else Result := -1;
  end
  else
  begin
    if UseClear then FMoveData.ClearPoints;
    FMoveData.AddPoint(Start);
    FMoveData.AddPoint(Finish);
    if UseClear then
    begin
      FMoveData.SetCurrentPointIndex(CurrentIndex);
      FMoveData.FPathIndex := SkipCount;
    end;
    FMoveData.GetCurrentTargetPoint;
    Result := 1;
  end;
end;
{ @end $7CFAFC }

function TXGameObject.DirectCalcPath(const Start, Finish: TAffineVector; UseClear: Boolean; CurrentIndex, SkipCount: Integer): Integer;
var
  CollisionPosition: TAffineVector;
begin
  if FCollisionData.CheckLine(Start, Finish, CollisionPosition) = ctsNone then
  begin
    if UseClear then FMoveData.ClearPoints;
    FMoveData.AddPoint(Start);
    FMoveData.AddPoint(Finish);
    if UseClear then
    begin
      FMoveData.SetCurrentPointIndex(CurrentIndex);
      FMoveData.FPathIndex := SkipCount;
    end;
    FMoveData.GetCurrentTargetPoint;
    Result := 1;
  end
  else
    Result := 0;
end;

{ @routine $7CFD08 TXGameObject_GetRootParent }
function TXGameObject.GetRootParent: TXGameObject;
begin
  if not FActive then Result := TXGameObject(FParent).GetRootParent
  else Result := Self;
end;
{ @end $7CFD08 }

{ @routine $7CFD1C TXGameObject_SetPositionIgnoreBV }
procedure TXGameObject.SetPositionIgnoreBV(Position: TAffineVector);
begin
  FHeightUpdated := True;
  FPosition.SetAsAffineVector(Position);
  FHeightUpdated := False;
end;
{ @end $7CFD1C }

{ @routine $7CFD4C TXGameObject_IsIdentityChildrenMatrix }
function TXGameObject.IsIdentityChildrenMatrix: Boolean;
var
  I: Integer;
begin
  for I := 1 to GetCount - 1 do
    if not MatrixEquals(Get(I).FMatrix^, IdentityHmgMatrix) or
       not TXGameObject(Get(I)).IsIdentityChildrenMatrix then
    begin
      Result := False;
      Exit;
    end;
  Result := True;
end;
{ @end $7CFD4C }

{ @routine $7CFDA0 TXGameObject_TryRootUseNoChildrenRecTransformation }
function TXGameObject.TryRootUseNoChildrenRecTransformation: Boolean;
var
  Root: TXGameObject;
begin
  if FActive then Root := Self else Root := GetRootParent;
  if Root.IsIdentityChildrenMatrix then
    Root.SetUseNoChildrenRecTransformationChanged(True)
  else Root.SetUseNoChildrenRecTransformationChanged(False);
  Result := Root.GetUseNoChildrenRecTransformationChanged;
end;
{ @end $7CFDA0 }

procedure TXGameObject.UseNoChildrenRecTransformation;
var
  I: Integer;
begin
  SetUseNoChildrenRecTransformationChanged(False);
  SetUseIdentityMatrix(False);
  for I := 1 to GetCount - 1 do
    TXGameObject(Get(I)).UseNoChildrenRecTransformation;
end;

{ @routine $7CFDE0 TXGameObject_SetupIdentityRecTransformation }
procedure TXGameObject.SetupIdentityRecTransformation(var DynamicCount: Integer);
var
  ChildCount, I: Integer;
begin
  if FActive then DynamicCount := 0
  else if not MatrixEquals(FMatrix^, IdentityHmgMatrix) or not GetUseIdentityMatrix then
  begin
    SetUseIdentityMatrix(False);
    DynamicCount := DynamicCount + 1;
  end
  else SetUseIdentityMatrix(True);
  ChildCount := 0;
  for I := 1 to GetCount - 1 do
    TXGameObject(Get(I)).SetupIdentityRecTransformation(ChildCount);
  SetUseNoChildrenRecTransformationChanged(ChildCount = 0);
  DynamicCount := DynamicCount + ChildCount;
end;
{ @end $7CFDE0 }

{ @routine $7CFE74 TXGameObject_GetOrCreateTrackPoint }
function TXGameObject.GetOrCreateTrackPoint: TXTrackPoint;
begin
  if FMoveData = DefaultTrackPoint then
    FMoveData := TXTrackPoint.Create(Self);
  Result := FMoveData;
end;
{ @end $7CFE74 }

{ @routine $7CFEA4 TXGameObject_GetCollisionPriority }
function TXGameObject.GetCollisionPriority: Integer;
begin
  if FActive then Result := TXSpaceChild(FSpatialData).FPriority else Result := 0;
end;
{ @end $7CFEA4 }

{ @routine $7CFEBC TXGameObject_SetCollisionPriority }
procedure TXGameObject.SetCollisionPriority(Aprior: Integer);
begin
  if FActive then TXSpaceChild(FSpatialData).FPriority := Aprior;
end;
{ @end $7CFEBC }

{ @routine $7CFED0 TXGameObject_MoveToParent }
procedure TXGameObject.MoveToParent(NewParent: TXGameObject);
var
  Matrix: TMatrix;
  MeanScale: Single;
  Scale, Up, Direction, Position, Right: TVector;
begin
  if NewParent.FActive then
  begin
    UnRequestPools;
    Scale := GetAbsoluteScale;
    Right := AbsoluteRight;
    Up := AbsoluteUp;
    Direction := AbsoluteDirection;
    Position := AbsolutePositionAsAddress^;
    MoveTo(NewParent);
    FActive := False;
    FDirectionCacheDirty := True;
    if FOwnerPlayer <> nil then TXPlayer(FOwnerPlayer).RemoveGameObject(Self);
    FSpatialData := nil;
    RequestPools;
    Scale := NewParent.AbsoluteToLocal(Scale);
    MeanScale := (Abs(Scale[0]) + Abs(Scale[1]) + Abs(Scale[2])) / 3;
    SetVector(Scale, MeanScale, MeanScale, MeanScale, 0);
    Position := NewParent.AbsoluteToLocal(Position);
    Direction := NewParent.AbsoluteToLocal(Direction);
    Up := NewParent.AbsoluteToLocal(Up);
    Right := NewParent.AbsoluteToLocal(Right);
    VectorScale(Right, Scale[0], Matrix[0]);
    VectorScale(Up, Scale[1], Matrix[1]);
    VectorScale(Direction, Scale[2], Matrix[2]);
    SetVector(Matrix[3], Position);
    SetMatrix(Matrix);
    FScale.AsVector := Scale;
    SetUseIdentityMatrix(False);
    NewParent.TryRootUseNoChildrenRecTransformation;
  end;
end;
{ @end $7CFED0 }

{ @routine $7D00F0 TXGameObject_GetTransformationFrameMatrix }
function TXGameObject.GetTransformationFrameMatrix(var Matrix: TMatrix): Boolean;
var
  First, Second: TMatrix;
  Blend: Single;
begin
  with FActor do
    if (FMasterObject.FActorType = aarTransform) and (FMasterObject.FRootFrame.SkeletonCount > 0) then
    begin
      if FTransitionFrame > -1 then
      begin
        Blend := ClampValue((FEndFrame - (FTransitionFrame + FFrameDelta)) /
          (FEndFrame - FStartFrame), 0, 1);
        First := FMasterObject.GetTransformationFrameListMatrix(FCurrentFrame);
        Second := FMasterObject.GetTransformationFrameListMatrix(FTransitionFrame);
        MatrixLerp(First, Second, Blend, Matrix);
      end
      else Matrix := FMasterObject.GetTransformationFrameListMatrix(FCurrentFrame);
      Result := True;
    end
    else
    begin
      Matrix := IdentityHmgMatrix;
      Result := False;
    end;
end;
{ @end $7D00F0 }

function TXGameObject.GetTransformedFrameMatrix: TMatrix;
var
  Frame: TMatrix;
begin
  if GetTransformationFrameMatrix(Frame) then
    Result := MatrixMultiply(GetMatrix, Frame)
  else
    Result := GetMatrix;
end;

{ @routine $7D0210 TXGameObject_GetAbsoluteTransformedFrameMatrix }
function TXGameObject.GetAbsoluteTransformedFrameMatrix: TMatrix;
var
  Frame: TMatrix;
begin
  if GetTransformationFrameMatrix(Frame) then
    Result := MatrixMultiply(MatrixMultiply(GetMatrix, Frame), FParent.AbsoluteMatrixAsAddress^)
  else
    Result := AbsoluteMatrixAsAddress^;
end;
{ @end $7D0210 }

{ @routine $7D0280 TXGameObject_GetStateMachineLibrary }
function TXGameObject.GetStateMachineLibrary: TXStateMachineLibrary;
begin
  if Assigned(FObjectData) then Result := FObjectData.GetStateMachineLibrary else Result := nil;
end;
{ @end $7D0280 }

{ @routine $7D0298 TXGameObject_GetCollidedExecRQFr }
function TXGameObject.GetCollidedExecRQFr: TXCollidedExecRQ;
begin
  Result := FObjectData.FCollisionMesh.FCollidedExecRQFr;
end;
{ @end $7D0298 }

{ @routine $7D02A8 TXGameObject_SetCollidedExecRQFr }
procedure TXGameObject.SetCollidedExecRQFr(Value: TXCollidedExecRQ);
begin
  FObjectData.FCollisionMesh.FCollidedExecRQFr := Value;
end;
{ @end $7D02A8 }

{ @routine $7D02B8 TXGameObject_GetCollidedExecRQFOVFr }
function TXGameObject.GetCollidedExecRQFOVFr: Single;
begin
  Result := FObjectData.FCollisionMesh.FCollidedExecRQFOVFr;
end;
{ @end $7D02B8 }

{ @routine $7D02D0 TXGameObject_SetCollidedExecRQFOVFr }
procedure TXGameObject.SetCollidedExecRQFOVFr(Value: Single);
begin
  FObjectData.FCollisionMesh.FCollidedExecRQFOVFr := Value;
end;
{ @end $7D02D0 }

{ @routine $7D02EC TXGameObject_GetCollidedExecMMNoneFr }
function TXGameObject.GetCollidedExecMMNoneFr: Boolean;
begin
  Result := FObjectData.FCollisionMesh.FCollidedExecMMNoneFr;
end;
{ @end $7D02EC }

{ @routine $7D02FC TXGameObject_SetCollidedExecMMNoneFr }
procedure TXGameObject.SetCollidedExecMMNoneFr(Value: Boolean);
begin
  FObjectData.FCollisionMesh.FCollidedExecMMNoneFr := Value;
end;
{ @end $7D02FC }

{ @routine $7D030C TXGameObject_GetCollidedExecRQEn }
function TXGameObject.GetCollidedExecRQEn: TXCollidedExecRQ;
begin
  Result := FObjectData.FCollisionMesh.FCollidedExecRQEn;
end;
{ @end $7D030C }

{ @routine $7D031C TXGameObject_SetCollidedExecRQEn }
procedure TXGameObject.SetCollidedExecRQEn(Value: TXCollidedExecRQ);
begin
  FObjectData.FCollisionMesh.FCollidedExecRQEn := Value;
end;
{ @end $7D031C }

{ @routine $7D032C TXGameObject_GetCollidedExecRQFOVEn }
function TXGameObject.GetCollidedExecRQFOVEn: Single;
begin
  Result := FObjectData.FCollisionMesh.FCollidedExecRQFOVEn;
end;
{ @end $7D032C }

{ @routine $7D0344 TXGameObject_SetCollidedExecRQFOVEn }
procedure TXGameObject.SetCollidedExecRQFOVEn(Value: Single);
begin
  FObjectData.FCollisionMesh.FCollidedExecRQFOVEn := Value;
end;
{ @end $7D0344 }

{ @routine $7D0360 TXGameObject_GetCollidedExecMMNoneEn }
function TXGameObject.GetCollidedExecMMNoneEn: Boolean;
begin
  Result := FObjectData.FCollisionMesh.FCollidedExecMMNoneEn;
end;
{ @end $7D0360 }

{ @routine $7D0370 TXGameObject_SetCollidedExecMMNoneEn }
procedure TXGameObject.SetCollidedExecMMNoneEn(Value: Boolean);
begin
  FObjectData.FCollisionMesh.FCollidedExecMMNoneEn := Value;
end;
{ @end $7D0370 }

{ @routine $7D0380 TXGameObject_GetCollidedExecRQNl }
function TXGameObject.GetCollidedExecRQNl: TXCollidedExecRQ;
begin
  Result := FObjectData.FCollisionMesh.FCollidedExecRQNl;
end;
{ @end $7D0380 }

{ @routine $7D0390 TXGameObject_SetCollidedExecRQNl }
procedure TXGameObject.SetCollidedExecRQNl(Value: TXCollidedExecRQ);
begin
  FObjectData.FCollisionMesh.FCollidedExecRQNl := Value;
end;
{ @end $7D0390 }

{ @routine $7D03A0 TXGameObject_GetCollidedExecRQFOVNl }
function TXGameObject.GetCollidedExecRQFOVNl: Single;
begin
  Result := FObjectData.FCollisionMesh.FCollidedExecRQFOVNl;
end;
{ @end $7D03A0 }

{ @routine $7D03B8 TXGameObject_SetCollidedExecRQFOVNl }
procedure TXGameObject.SetCollidedExecRQFOVNl(Value: Single);
begin
  FObjectData.FCollisionMesh.FCollidedExecRQFOVNl := Value;
end;
{ @end $7D03B8 }

{ @routine $7D03D4 TXGameObject_GetCollidedExecMMNoneNl }
function TXGameObject.GetCollidedExecMMNoneNl: Boolean;
begin
  Result := FObjectData.FCollisionMesh.FCollidedExecMMNoneNl;
end;
{ @end $7D03D4 }

{ @routine $7D03E4 TXGameObject_SetCollidedExecMMNoneNl }
procedure TXGameObject.SetCollidedExecMMNoneNl(Value: Boolean);
begin
  FObjectData.FCollisionMesh.FCollidedExecMMNoneNl := Value;
end;
{ @end $7D03E4 }

{ @routine $7D03F4 TXGameObject_GetUnCollidedExecRQFr }
function TXGameObject.GetUnCollidedExecRQFr: TXCollidedExecRQ;
begin
  Result := FObjectData.FCollisionMesh.FUnCollidedExecRQFr;
end;
{ @end $7D03F4 }

{ @routine $7D0404 TXGameObject_SetUnCollidedExecRQFr }
procedure TXGameObject.SetUnCollidedExecRQFr(Value: TXCollidedExecRQ);
begin
  FObjectData.FCollisionMesh.FUnCollidedExecRQFr := Value;
end;
{ @end $7D0404 }

{ @routine $7D0414 TXGameObject_GetUnCollidedExecRQFOVFr }
function TXGameObject.GetUnCollidedExecRQFOVFr: Single;
begin
  Result := FObjectData.FCollisionMesh.FUnCollidedExecRQFOVFr;
end;
{ @end $7D0414 }

{ @routine $7D042C TXGameObject_SetUnCollidedExecRQFOVFr }
procedure TXGameObject.SetUnCollidedExecRQFOVFr(Value: Single);
begin
  FObjectData.FCollisionMesh.FUnCollidedExecRQFOVFr := Value;
end;
{ @end $7D042C }

{ @routine $7D0448 TXGameObject_GetUnCollidedExecMMNoneFr }
function TXGameObject.GetUnCollidedExecMMNoneFr: Boolean;
begin
  Result := FObjectData.FCollisionMesh.FUnCollidedExecMMNoneFr;
end;
{ @end $7D0448 }

{ @routine $7D0458 TXGameObject_SetUnCollidedExecMMNoneFr }
procedure TXGameObject.SetUnCollidedExecMMNoneFr(Value: Boolean);
begin
  FObjectData.FCollisionMesh.FUnCollidedExecMMNoneFr := Value;
end;
{ @end $7D0458 }

{ @routine $7D0468 TXGameObject_GetUnCollidedExecRQTestAllFrontFr }
function TXGameObject.GetUnCollidedExecRQTestAllFrontFr: Boolean;
begin
  Result := FObjectData.FCollisionMesh.FUnCollidedExecRQTestAllFrontFr;
end;
{ @end $7D0468 }

{ @routine $7D0478 TXGameObject_SetUnCollidedExecRQTestAllFrontFr }
procedure TXGameObject.SetUnCollidedExecRQTestAllFrontFr(Value: Boolean);
begin
  FObjectData.FCollisionMesh.FUnCollidedExecRQTestAllFrontFr := Value;
end;
{ @end $7D0478 }

{ @routine $7D0488 TXGameObject_GetUnCollidedExecRQEn }
function TXGameObject.GetUnCollidedExecRQEn: TXCollidedExecRQ;
begin
  Result := FObjectData.FCollisionMesh.FUnCollidedExecRQEn;
end;
{ @end $7D0488 }

{ @routine $7D0498 TXGameObject_SetUnCollidedExecRQEn }
procedure TXGameObject.SetUnCollidedExecRQEn(Value: TXCollidedExecRQ);
begin
  FObjectData.FCollisionMesh.FUnCollidedExecRQEn := Value;
end;
{ @end $7D0498 }

{ @routine $7D04A8 TXGameObject_GetUnCollidedExecRQFOVEn }
function TXGameObject.GetUnCollidedExecRQFOVEn: Single;
begin
  Result := FObjectData.FCollisionMesh.FUnCollidedExecRQFOVEn;
end;
{ @end $7D04A8 }

{ @routine $7D04C0 TXGameObject_SetUnCollidedExecRQFOVEn }
procedure TXGameObject.SetUnCollidedExecRQFOVEn(Value: Single);
begin
  FObjectData.FCollisionMesh.FUnCollidedExecRQFOVEn := Value;
end;
{ @end $7D04C0 }

{ @routine $7D04DC TXGameObject_GetUnCollidedExecMMNoneEn }
function TXGameObject.GetUnCollidedExecMMNoneEn: Boolean;
begin
  Result := FObjectData.FCollisionMesh.FUnCollidedExecMMNoneEn;
end;
{ @end $7D04DC }

{ @routine $7D04EC TXGameObject_SetUnCollidedExecMMNoneEn }
procedure TXGameObject.SetUnCollidedExecMMNoneEn(Value: Boolean);
begin
  FObjectData.FCollisionMesh.FUnCollidedExecMMNoneEn := Value;
end;
{ @end $7D04EC }

{ @routine $7D04FC TXGameObject_GetUnCollidedExecRQNl }
function TXGameObject.GetUnCollidedExecRQNl: TXCollidedExecRQ;
begin
  Result := FObjectData.FCollisionMesh.FUnCollidedExecRQNl;
end;
{ @end $7D04FC }

{ @routine $7D050C TXGameObject_SetUnCollidedExecRQNl }
procedure TXGameObject.SetUnCollidedExecRQNl(Value: TXCollidedExecRQ);
begin
  FObjectData.FCollisionMesh.FUnCollidedExecRQNl := Value;
end;
{ @end $7D050C }

{ @routine $7D051C TXGameObject_GetUnCollidedExecRQFOVNl }
function TXGameObject.GetUnCollidedExecRQFOVNl: Single;
begin
  Result := FObjectData.FCollisionMesh.FUnCollidedExecRQFOVNl;
end;
{ @end $7D051C }

{ @routine $7D0534 TXGameObject_SetUnCollidedExecRQFOVNl }
procedure TXGameObject.SetUnCollidedExecRQFOVNl(Value: Single);
begin
  FObjectData.FCollisionMesh.FUnCollidedExecRQFOVNl := Value;
end;
{ @end $7D0534 }

{ @routine $7D0550 TXGameObject_GetUnCollidedExecMMNoneNl }
function TXGameObject.GetUnCollidedExecMMNoneNl: Boolean;
begin
  Result := FObjectData.FCollisionMesh.FUnCollidedExecMMNoneNl;
end;
{ @end $7D0550 }

{ @routine $7D0560 TXGameObject_SetUnCollidedExecMMNoneNl }
procedure TXGameObject.SetUnCollidedExecMMNoneNl(Value: Boolean);
begin
  FObjectData.FCollisionMesh.FUnCollidedExecMMNoneNl := Value;
end;
{ @end $7D0560 }

{ @routine $7D0570 TXGameObject_SetOnStateFrameChanged }
procedure TXGameObject.SetOnStateFrameChanged(const State: AnsiString);
begin
  if not SameText(State, FOnStateFrameChanged) then
  begin
    FOnStateFrameChanged := State;
    FOnStateFrameChangedIndex := -1;
  end;
end;
{ @end $7D0570 }

{ @routine $7D05A4 TXGameObject_SetOnStateEndFrameReached }
procedure TXGameObject.SetOnStateEndFrameReached(const State: AnsiString);
begin
  if not SameText(State, FOnStateEndFrameReached) then
  begin
    FOnStateEndFrameReached := State;
    FOnStateEndFrameReachedIndex := -1;
  end;
end;
{ @end $7D05A4 }

{ @routine $7D05D8 TXGameObject_SetOnStateStartFrameReached }
procedure TXGameObject.SetOnStateStartFrameReached(const State: AnsiString);
begin
  if not SameText(State, FOnStateStartFrameReached) then
  begin
    FOnStateStartFrameReached := State;
    FOnStateStartFrameReachedIndex := -1;
  end;
end;
{ @end $7D05D8 }

// @unit-initialization $7D06A4
// @unit-finalization $7D060C
initialization
  if DefaultCollisionInterface = nil then DefaultCollisionInterface := TXCollisionInterface.Create;
  if DefaultTrackPoint = nil then DefaultTrackPoint := TXTrackPoint.Create(nil);
  if ChildActorProperty = nil then ChildActorProperty := TXActorProperty.Create(nil);
  if ChildMaterialProperty = nil then ChildMaterialProperty := TXMaterialProperty.Create(nil);
  if DefaultGameObject = nil then DefaultGameObject := TXGameObject.Create(nil);
  DefaultTrackPoint.FOwner := DefaultGameObject;
  DefaultGameObject.SetDirectProperties(_NullProperties);
  if DefaultGameObjectMaterials = nil then
  begin
    DefaultGameObjectMaterials := TOSWMaterialLibrary.Create(nil);
    DefaultGameObjectMaterial := DefaultGameObjectMaterials.Materials.Add;
  end;
finalization
  DefaultGameObject.Free;
  DefaultGameObject := nil;
  ChildMaterialProperty.Free;
  ChildMaterialProperty := nil;
  ChildActorProperty.Free;
  ChildActorProperty := nil;
  DefaultTrackPoint.Free;
  DefaultTrackPoint := nil;
  TObject(DefaultCollisionInterface).Free;
  DefaultCollisionInterface := nil;
  DefaultGameObjectMaterials.Free;
  DefaultGameObjectMaterials := nil;
end.

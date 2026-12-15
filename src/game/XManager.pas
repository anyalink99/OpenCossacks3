unit XManager;

interface

uses XGameObject, XTypes, XGroup, OSWVectorTypes, XTerrainData, XCmd, XEditorBrushes, XStretchBrush, XGui, XCamera, XTerrain, XRenderer, XSelectionBrush, XPlayer, OSWMisc, OSWPersistentClasses, OSWGeometry, XPicked, OSWSerializer, XWorld, XPatternMask, Classes, XArrowBrush, XBrush, Controls, Types;

type
  TXGameManagerMouseState = (gmmsNone, gmmsShortCut, gmmsMiniMap, gmmsGui); // @size $01
  TXBrushStateType = (bstNone, bstStart, bstProcess, bstEnd); // @size $01
  TNotifyFilterEvent = procedure(sender: TObject; State: TXBrushStateType) of object; // @size $08
  TXEventBrush = record // @size $44
    StartX: Integer; // @offset $00
    StartY: Integer; // @offset $04
    EndX: Integer; // @offset $08
    EndY: Integer; // @offset $0C
    StartGround: TAffineVector; // @offset $10
    EndGround: TAffineVector; // @offset $1C
    StartPosition: TAffineVector; // @offset $28
    EndPosition: TAffineVector; // @offset $34
    State: TXBrushStateType; // @offset $40
  end;
  TXEventTerrainChangeHeight = record // @size $1C
    Mode: TXBrushHeight; // @offset $00
    X: Integer; // @offset $04
    Y: Integer; // @offset $08
    Circular: Boolean; // @offset $0C
    Radius: Integer; // @offset $10
    Delta: Single; // @offset $14
    Apply: Boolean; // @offset $18
  end;

  TXEventGameObject = record // @size $4C
    Brush: TXBrushGameObject; // @offset $00
    TranslateX: Single; // @offset $34
    TranslateZ: Single; // @offset $38
    RotateTarget: TVector4f; // @offset $3C
  end;

  TXEventDecalPaint = record // @size $18
    X: Single; // @offset $00
    Z: Single; // @offset $04
    Name: AnsiString; // @offset $08
    Rotation: Single; // @offset $0C
    Scale: Single; // @offset $10
    Height: Single; // @offset $14
  end;
  TXEventPatternPaint = record // @size $0C
    X: Single; // @offset $00
    Y: Single; // @offset $04
    Name: AnsiString; // @offset $08
  end;

  TXEventCamera = record // @size $18
    Target: TAffineVector; // @offset $00
    DistanceFactor: Single; // @offset $0C
    RotationX: Single; // @offset $10
    RotationY: Single; // @offset $14
  end;

  TXEventTerrainPaint = record // @size $20
    X: Single; // @offset $00
    Y: Single; // @offset $04
    Tool: TXTerrainBrush; // @offset $08
    Enabled: Boolean; // @offset $1C
    Reset: Boolean; // @offset $1D
  end;

  TXEventCollisionChange = record // @size $14
    X: Single; // @offset $00
    Y: Single; // @offset $04
    Value: Integer; // @offset $08
    Radius: Single; // @offset $0C
    Circular: Boolean; // @offset $10
  end;

  TXEventPatternMaskChange = record // @size $10
    X: Single; // @offset $00
    Y: Single; // @offset $04
    Radius: Single; // @offset $08
    Circular: Boolean; // @offset $0C
    ApplyMode: Boolean; // @offset $0D
  end;

  TXEventColorPaint = record // @size $28
    X: Single; // @offset $00
    Y: Single; // @offset $04
    Radius: Integer; // @offset $08
    Circular: Boolean; // @offset $0C
    Exponent: Single; // @offset $10
    Tool: TXBrushColorPaint; // @offset $14
  end;

  TEventManipulator = record // @size $FC
    Transform: TXEditorBrushIntersection; // @offset $00
    StartX: Integer; // @offset $C4
    StartY: Integer; // @offset $C8
    X: Integer; // @offset $CC
    Y: Integer; // @offset $D0
    StartPosition: TAffineVector; // @offset $D4
    Point: TAffineVector; // @offset $E0
    State: TXBrushStateType; // @offset $EC
    Offset: TAffineVector; // @offset $F0
  end;

  TXGameVars = record // @size $08
    MouseDistanceSpeed: Single; // @offset $00
    MouseRotateFactor: Single; // @offset $04
  end;

  TXBrushData = class(TObject) // @size $A0
  public
    Name: AnsiString; // @offset $04
    BrushType: TXBrushType; // @offset $08
    Terrain: TXTerrainBrush; // @offset $0C
    FirstHeight: Boolean; // @offset $20
    FirstSurface: Boolean; // @offset $21
    Color: TXBrushColorPaint; // @offset $24
    HeightMode: TXBrushHeight; // @offset $38
    Strength: Single; // @offset $3C
    Decal: TXBrushDecalPaint; // @offset $40
    Pattern: TXBrushPatternPaint; // @offset $50
    GameObject: TXEventGameObject; // @offset $54
  end;

  TXEditManager = class(TObject) // @size $2F0
  public
    function GetTerrainBrushRound: Boolean; // @unbound
    function GetTerrainBrushSize: Integer; // @unbound
    function GetEventCollisionChangeRound: Boolean; // @unbound
    function GetEventCollisionChangeSize: Single; // @unbound
    function GetEventPatternMaskChangeRound: Boolean; // @unbound
    function GetEventPatternMaskChangeSize: Single; // @unbound
    function GetBrushGameObject: TXBrushGameObject; // @unbound
    function NumBrushDataList: Integer; // @unbound
    procedure SetOnGetAreaNotify(const Value: TNotifyEvent); // @unbound
    procedure SetTerrainBrush(const Value: TXTerrainBrush); // @unbound
    procedure DestroyPickedGameObjects; // @unbound
    procedure SetBrushGameObject(const Value: TXBrushGameObject); // @unbound
    function IndBrushDataList(const Name: AnsiString): Integer; // @unbound
    function GetBrushDataList(const Name: AnsiString): TXBrushData; overload; // @unbound
    function DelBrushDataList(const Name: AnsiString): Boolean; overload; // @unbound
    function GetBrushDataList(Index: Integer): TXBrushData; overload; // @unbound
    function DelBrushDataList(Index: Integer): Boolean; overload; // @unbound
    function AddBrushDataList(const Name: AnsiString): TXBrushData; // @unbound
    function RestoreBrushDataList(Index: Integer): Boolean; overload; // @unbound
    function RestoreBrushDataList(const Name: AnsiString): Boolean; overload; // @unbound
  public
    FProject: TObject; // @offset $04
    FPendingEvents: TXEditEvents; // @offset $08
    FEditMode: TXBrushType; // @offset $0C
    FCameraBrushEvent: TXEventBrush; // @offset $10
    FCameraEvent: TXEventCamera; // @offset $54
    FGameObjectEvent: TXEventGameObject; // @offset $6C
    FSurfaceEvent: TXEventTerrainPaint; // @offset $B8
    FHeightEvent: TXEventTerrainChangeHeight; // @offset $D8
    FCollisionEvent: TXEventCollisionChange; // @offset $F4
    FPatternMaskEvent: TXEventPatternMaskChange; // @offset $108
    FDecalPlacement: TXEventDecalPaint; // @offset $118
    FPatternPlacement: TXEventPatternPaint; // @offset $130
    FColorEvent: TXEventColorPaint; // @offset $13C
    FPickedObjects: TXPickedObjects; // @offset $164
    FMouseGround: TVector4f; // @offset $168
    FLastPlacement: TVector4f; // @offset $178
    FFirstHeight: Boolean; // @offset $188
    FFirstSurface: Boolean; // @offset $189
    FTerrainChanged: Boolean; // @offset $18A
    FSurfaceSettings: TXTerrainBrush; // @offset $18C
    FHeightToolMode: TXBrushHeight; // @offset $1A0
    FDecalSettings: TXBrushDecalPaint; // @offset $1A4
    FPatternSettings: TXBrushPatternPaint; // @offset $1B4
    FColorSettings: TXBrushColorPaint; // @offset $1B8
    FBrushStrength: Single; // @offset $1CC
    FPriorityPaintMode: TXBrushCollision; // @offset $1D0
    FMaskPaintMode: TXBrushPatternMask; // @offset $1D1
    FTransformEvent: TXEditTransformationEvent; // @offset $1D2
    FMouseShift: TShiftState; // @offset $1D3
    FOnEditChange: TNotifyFilterEvent; // @offset $1D8
    FPlacementCount: Integer; // @offset $1E0
    FPlacementSpread: Single; // @offset $1E4
    FOnSelectionEnd: TNotifyEvent; // @offset $1E8
    FManipulatorEvent: TEventManipulator; // @offset $1F0
    FBrushDataList: TPersistentObjectList; // @offset $2EC
    function GetRenderTree: TXRenderTree; // @addr $73EA48
    function GetTerrain: TXTerrain; // @addr $73EA00
    function GetCameraList: TXCameraList; // @addr $73EA54
    function GetSelectionBrush: TXSelectionBrush; // @addr $73EA34
    function GetPatternMask: TXPatternMask; // @addr $73EA20
    function GetWorld: TXWorld; // @addr $73EA14
    function GetSelectionBrushState: TXBrushStateType; // @addr $73EA68
    procedure SetSelectionBrushState(const Value: TXBrushStateType); // @addr $73EA6C
    procedure SetEditBrushType(Value: TXBrushType); // @addr $73E6C0
    procedure IncludeEditEvent(Value: TXEditEvent); // @addr $73DBDC
    procedure ExcludeEditEvent(Value: TXEditEvent); // @addr $73DBF4
    procedure ClearEditEvents; // @addr $73DC0C
    function IsEditEventExists(Value: TXEditEvent): Boolean; // @addr $73DC1C
    function GetIsMouseNavigationMode: Boolean; // @addr $73C328
    procedure SetCameraPosition(Value: TAffineVector); // @addr $73EAF8 @ida "void __usercall $name(void *Self@<eax>, TAffineVector *Value@<edx>);"
    procedure SetCameraLift(Delta: Single); // @addr $73EB28
    procedure SetCameraDistance(Factor: Single); // @addr $73EB50
    procedure SetCameraRotate(X, Y: Single); // @addr $73EB6C
    procedure GetSelectionBrushHeight(const X, Y: Single; var Height: Single); // @addr $73E8C0
    procedure UpdatePicked; // @addr $73E750
    procedure SelectionBrushPickObjects; // @addr $73E8E4
    procedure SelectionBrushChanged; // @addr $73E954
    function EditorBrush: TXEditorBrush; // @addr $73E6C4
    constructor Create(AProject: TObject); // @addr $73C290
    destructor Destroy; override; // @addr $73C2E8
    procedure Reset; // @addr $73D864
    procedure OnShutdownManager; // @addr $73DA98
    procedure OnStartManager; // @addr $73DAB8
    procedure DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); // @addr $73C330
    procedure MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $73DC30
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $73E7BC
    procedure MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $73E7D4
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @addr $73E82C
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @addr $73E7EC
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @addr $73E814
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $73E804
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $73E80C
    procedure SetSelectionBrushMouse1; // @addr $73EA80
    procedure SetSelectionBrushMouse2; // @addr $73EABC
    procedure SetCreateGameObject; // @addr $73EB8C
    procedure MovePickedGameObjects; // @addr $73ECE0
    procedure OnSelectionChanged; // @addr $73E674
    procedure RotatePickedGameObjects; // @addr $73EDBC
    procedure SetPaintTerrain(X, Y: Single; Tool: TXTerrainBrush; Enabled, Reset: Boolean); // @addr $73EE34 @ida "void __userpurge $name(TXEditManager *Self@<eax>, TXTerrainBrush *Tool@<edx>, bool Enabled@<cl>, bool Reset@<^0>, float Y@<^4>, float X@<^8>);"
    procedure SetHeightTerrain(Mode: TXBrushHeight; X, Y: Integer; Circular: Boolean; Radius: Integer; Delta: Single; Apply: Boolean); // @addr $73EE94
    procedure SetCollision(X, Y: Single; Value: Integer; Radius: Single; Circular: Boolean); // @addr $73EEEC
    procedure SetPatternMask(X, Y, Radius: Single; Circular, ApplyMode: Boolean); // @addr $73EF30
    procedure SetColorTerrain(X, Y: Single; const Tool: TXBrushColorPaint; Circular: Boolean; Radius: Integer; Exponent: Single); // @addr $73EF78
  end;

  TXGameManager = class(TObject) // @size $194
  public
    procedure SetCameraPosition(Value: TAffineVector); // @unbound
    function GetArrowStartPosition: TAffineVector; // @unbound
    function GetArrowEndPosition: TAffineVector; // @unbound
    function GetStretchStartPosition: TAffineVector; // @unbound
    function GetStretchEndPosition: TAffineVector; // @unbound
    function GetGroups: TXGroups; // @addr $74093C
    procedure SetGUICommandTargetPosition(Value: TOSWCoordinates); // @addr $74085C
  public
    FProject: TObject; // @offset $04
    FPendingEvents: TXGameEvents; // @offset $08
    FSelectionEvent: TXEventBrush; // @offset $0C
    FArrowEvent: TXEventBrush; // @offset $50
    FStretchEvent: TXEventBrush; // @offset $94
    FEventPoint: TAffineVector; // @offset $D8
    FEventDistance: Single; // @offset $E4
    FEventOffsetX: Single; // @offset $E8
    FEventOffsetY: Single; // @offset $EC
    FPickedObjects: TXPickedGameObjects; // @offset $F0
    FCommands: TXCmds; // @offset $F4
    FActiveCommand: TXCmd; // @offset $F8
    FCommandTargetObject: TObject; // @offset $FC
    FCommandTarget: TOSWCoordinates; // @offset $100
    FCommandMode: TXGameCursor; // @offset $104
    FPlayer: TXPlayer; // @offset $108
    FGameVars: TXGameVars; // @offset $10C
    FMouseShift: TShiftState; // @offset $114
    FCameraControlMode: TXCameraControlMode; // @offset $115
    FControlMouseWheelRotate: Boolean; // @offset $116
    FControlMouseWheelDistance: Boolean; // @offset $117
    FStretchPending: Boolean; // @offset $118
    FPickMode: TXSelectionPickingMode; // @offset $119
    FAllowSelectDecals: Boolean; // @offset $11A
    FRestrictSelection: Boolean; // @offset $11B
    FSelectInScreenSpace: Boolean; // @offset $11C
    FStretchLogic: TXFormationLogicBase; // @offset $120
    FSelectionDepth: Integer; // @offset $124
    FSelectionChanged: Boolean; // @offset $128
    FMouseState: TXGameManagerMouseState; // @offset $129
    FSelectionCommands: TPersistentObjectList; // @offset $12C
    FStretchGroupCollection: TXStretchGroupCollection; // @offset $130
    FStretchTargetMode: Boolean; // @offset $134
    FPickedTarget: Boolean; // @offset $135
    FVisibleStretchBrushRender: Boolean; // @offset $136
    FStretchPreview: Boolean; // @offset $137
    FStretchRayStart: TAffineVector; // @offset $138
    FStretchRayEnd: TAffineVector; // @offset $144
    FStretchGameObject: TXGameObject; // @offset $150
    FStretchRayHit: TAffineVector; // @offset $154
    FStretchBrushLocked: Boolean; // @offset $160
    FStretchWallStart: TAffineVector; // @offset $164
    FStretchWallEnd: TAffineVector; // @offset $170
    FStretchBrushLockedOffset: Single; // @offset $17C
    FStretchWallNormal: TAffineVector; // @offset $180
    FStretchRayObjects: TPersistentObjectList; // @offset $18C
    FSelectionRebuildGUICommands: Boolean; // @offset $190
    procedure SetPlayer(Value: TXPlayer); // @addr $740878
    procedure BuildGUI; // @addr $741C90
    procedure BeginSelection; // @addr $7425E0
    procedure EndSelection; // @addr $742600
    procedure SetUseTargetBrush(Btargetmode: Boolean); // @addr $742A2C
    procedure SetCameraDistance(const dist: Single); // @addr $7414F0
    procedure StartBrush; // @addr $742688
    procedure SetGameVarsMouseDistanceSpeed(const val: Single); // @addr $742AA0
    procedure SetGameVarsMouseRotateFactor(const val: Single); // @addr $742AB0
    function GetStretchBrush: TXStretchBrush; // @addr $742070
    procedure Reset; // @addr $741258
    function GetGuiBaseControl: TXBaseControl; // @addr $7406D0
    function GetRenderTree: TXRenderTree; // @addr $740748
    function GetCameraList: TXCameraList; // @addr $740754
    function GetTerrain: TXTerrain; // @addr $7406DC
    function GetSelectionBrush: TXSelectionBrush; // @addr $740700
    procedure SetGUIGameCursor(Value: TXGameCursor); // @addr $740768
    procedure SetGUICommand(Value: TXCmd); // @addr $740770
    function GetPlayers: TXPlayers; // @addr $740868
    procedure SetDirectPlayer(Player: TXPlayer); // @addr $7408E4
    constructor Create(AProject: TObject); // @addr $740950
    destructor Destroy; override; // @addr $740A48
    procedure ArrowBrushChanged; // @addr $73F868
    function GetSelectionBrushState: TXBrushStateType; // @addr $7413D0
    procedure SetSelectionBrushState(const Value: TXBrushStateType); // @addr $7413D4
    procedure SetSelectionBrushMouse1; // @addr $7413E8
    procedure SetSelectionBrushMouse2; // @addr $741438
    function GetArrowBrushState: TXBrushStateType; // @addr $74148C
    procedure SetArrowBrushState(const Value: TXBrushStateType); // @addr $741494
    procedure SetArrowBrushStartPosition(const PlanePosition: TAffineVector); // @addr $7414A8
    procedure SetArrowBrushEndPosition(const PlanePosition: TAffineVector); // @addr $7414D4
    procedure SetCameraRotate(X, Y: Single); // @addr $741510
    procedure IncludeGameEvent(Value: TXGameEvent); // @addr $741538
    procedure ExcludeGameEvent(Value: TXGameEvent); // @addr $74155C
    procedure ClearGameEvents; // @addr $741574
    function IsGameEventExists(Value: TXGameEvent): Boolean; // @addr $7415A0
    procedure LoadFromIniStruct(Node: TOSWParserStruct); // @addr $742054
    procedure SaveToIniStruct(Node: TOSWParserStruct); // @addr $74206C
    function GetStretchBrushState: TXBrushStateType; // @addr $742094
    procedure SetStretchBrushEndPosition(const PlanePosition: TAffineVector; X, Y: Integer); // @addr $74209C
    procedure SetFormationSLogic(Logic: TXFormationLogicBase); // @addr $7424FC
    procedure CancelSelection(ClearCommand: Boolean); // @addr $742628
    procedure ClearSelection; // @addr $742674
    function IsStretchBrushMode: Boolean; // @addr $742A48
    procedure OnShutdownManager; // @addr $7422CC
    procedure OnStartManager; // @addr $7422D0
    function GetIsMouseNavigationMode: Boolean; // @addr $7424B8
    procedure SetCameraControlMode(Value: TXCameraControlMode); // @addr $7424C0
    procedure DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); // @addr $740AB8
    procedure MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $7415B4
    function GetArrowBrush: TXArrowBrush; // @addr $740724
    procedure GetSelectionBrushHeight(const X, Z: Single; var Height: Single); // @addr $73EFCC
    procedure SetStretchBrushState(const Mode: TXBrushStateType); // @addr $7422B8
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $7417E4
    procedure MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $74191C
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @addr $741B50
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @addr $741BE8
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @addr $741C00
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $741C18
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $741C54
    procedure SelectionBrushChanged; // @addr $73F45C
    procedure SelectionBrushPickObjects; // @addr $73EFF0
    procedure CancelBrush(ClearCommand: Boolean); // @addr $742890
    function RayTrace(Objects: TPersistentObjectList; const Start, Finish: TAffineVector; var HitObject: TXGameObject; var Hit: TAffineVector): Boolean; // @addr $73FA38
    procedure StretchBrushRayTrace(Groups: TXStretchGroupCollection); // @addr $73FC60
    procedure ProcessBrushStateStart; // @addr $742918
    procedure StretchBrushChanged; // @addr $73FD54
    procedure SetStretchBrushStartPosition(const PlanePosition: TAffineVector; X, Y: Integer); // @addr $7420D8
    procedure OnClickCmd(Sender: TObject); // @addr $742010
    procedure StartSelection(Mode: TXSelectionPickingMode); // @addr $742518
  published
    property IsMouseNavigationMode: Boolean read GetIsMouseNavigationMode;
    property GuiBaseControl: TXBaseControl read GetGuiBaseControl;
    property Terrain: TXTerrain read GetTerrain;
    property SelectionBrush: TXSelectionBrush read GetSelectionBrush;
    property ArrowBrush: TXArrowBrush read GetArrowBrush;
    property StretchBrush: TXStretchBrush read GetStretchBrush;
    property UserStretchGroups: TXStretchGroupCollection read FStretchGroupCollection;
    property PickedObjects: TXPickedGameObjects read FPickedObjects;
    property RenderTree: TXRenderTree read GetRenderTree;
    property CameraList: TXCameraList read GetCameraList;
    property GUICommands: TXCmds read FCommands;
    property GUICommand: TXCmd read FActiveCommand write SetGUICommand;
    property GUICommandTargetObject: TObject read FCommandTargetObject write FCommandTargetObject;
    property GUICommandTargetPosition: TOSWCoordinates read FCommandTarget write SetGUICommandTargetPosition;
    property GUIGameCursor: TXGameCursor read FCommandMode write SetGUIGameCursor;
    property Players: TXPlayers read GetPlayers;
    property Player: TXPlayer read FPlayer write SetPlayer;
    property DirectPlayer: TXPlayer read FPlayer write SetDirectPlayer;
    property Groups: TXGroups read GetGroups;
    property ShiftState: TShiftState read FMouseShift write FMouseShift;
    property CameraControlMode: TXCameraControlMode read FCameraControlMode write SetCameraControlMode;
    property CameraControlMouseWheelRotate: Boolean read FControlMouseWheelRotate write FControlMouseWheelRotate;
    property CameraControlMouseWheelDistance: Boolean read FControlMouseWheelDistance write FControlMouseWheelDistance;
    property PickingMode: TXSelectionPickingMode read FPickMode;
    property PickFrustum: Boolean read FAllowSelectDecals write FAllowSelectDecals;
    property RestrictSelection: Boolean read FRestrictSelection write FRestrictSelection;
    property FormationSLogic: TXFormationLogicBase read FStretchLogic write SetFormationSLogic;
    property UseTargetBrush: Boolean read FStretchTargetMode write SetUseTargetBrush;
    property ShowStretchBrush: Boolean read FVisibleStretchBrushRender write FVisibleStretchBrushRender;
    property EventBrushStarted: Boolean read FStretchPreview write FStretchPreview;
    property StretchGameObject: TXGameObject read FStretchGameObject;
    property StretchBrushLocked: Boolean read FStretchBrushLocked write FStretchBrushLocked;
    property StretchBrushLockedOffset: Single read FStretchBrushLockedOffset write FStretchBrushLockedOffset;
    property RayTraceList: TPersistentObjectList read FStretchRayObjects write FStretchRayObjects;
    property RebuildGUICommands: Boolean read FSelectionRebuildGUICommands write FSelectionRebuildGUICommands;
  end;


implementation

uses SysUtils, XMovement, XProject, OSWScene, OSWGui, XDecal, XViewFrustum, XMath, XCursor, XSpacePartition, OSWKeyboard, {$IFDEF LINUX}LCLType{$ELSE}Windows{$ENDIF}, XButton, XWallConstructor, XMap, XResource, XPattern, XHorizonRender, XBits;

{ @routine $73C290 TXEditManager_Create }
constructor TXEditManager.Create(AProject: TObject);
begin
  FProject := AProject;
  FPickedObjects := TXPickedObjects.Create(FProject);
  Reset;
end;
{ @end $73C290 }

{ @routine $73C2E8 TXEditManager_Destroy }
destructor TXEditManager.Destroy;
begin
  FPickedObjects.Destroy;
  FBrushDataList.CleanFree;
  inherited Destroy;
end;
{ @end $73C2E8 }

{ @routine $73C328 TXEditManager_GetIsMouseNavigationMode }
function TXEditManager.GetIsMouseNavigationMode: Boolean;
begin
  Result := IsEditEventExists(eetCameraRotate);
end;
{ @end $73C328 }

{ @routine $73C330 TXEditManager_DoProgress }
procedure TXEditManager.DoProgress(Sender: TObject; const DeltaTime, NewTime: Double);
var
  Position: TAffineVector;
  Cell: TCellPoint;
  I: Integer;
  Point: TAffineVector;
  Plane, PlaneX, PlaneY, PlaneZ: TVector;
  Scale: Single;
  CameraPosition, Ray: TAffineVector;
  Angle: Single;
  ToOrigin, Offset: TAffineVector;
  J: Integer;
  Player: TXPlayer;
  Pattern: TXPattern;
  Decal: TXDecal;
begin
  if IsEditEventExists(eetManipulator) then
  begin
    if FManipulatorEvent.State = bstStart then
    begin
      FManipulatorEvent.State := bstProcess;
      EditorBrush.BeginTransform(FManipulatorEvent.Transform);
    end;

    if FManipulatorEvent.State = bstProcess then
    begin
      PlaneX := PlaneMake(FManipulatorEvent.Transform.Origin, FManipulatorEvent.Transform.XAxis);
      PlaneY := PlaneMake(FManipulatorEvent.Transform.Origin, FManipulatorEvent.Transform.YAxis);
      PlaneZ := PlaneMake(FManipulatorEvent.Transform.Origin, FManipulatorEvent.Transform.ZAxis);
      CameraPosition := AffineVectorMake(TXProject(FProject).Camera.GetAbsolutePosition);
      Ray := VectorDirection(CameraPosition, FManipulatorEvent.Point);

      if FManipulatorEvent.Transform.Mode = ebmRotate then
      begin
        if [ebivXVector] = FManipulatorEvent.Transform.Axes then
        begin
          if IntersectLinePlane(CameraPosition, Ray, PlaneX, @Point) = 1 then
          begin
            ToOrigin := VectorDirection(Point, FManipulatorEvent.Transform.Origin);
            Offset := VectorNormalize(FManipulatorEvent.Offset);
            Angle := ArcCos(VectorAngleCosine(ToOrigin, Offset));
            if VectorDotProduct(VectorCrossProduct(ToOrigin, Offset), FManipulatorEvent.Transform.XAxis) < 0 then
              Angle := cPI * 2 - Angle;
            EditorBrush.TransformRotateObjects(FManipulatorEvent.Transform, FManipulatorEvent.Transform.XAxis, Angle);
          end;
        end
        else if [ebivYVector] = FManipulatorEvent.Transform.Axes then
        begin
          if IntersectLinePlane(CameraPosition, Ray, PlaneY, @Point) = 1 then
          begin
            ToOrigin := VectorDirection(Point, FManipulatorEvent.Transform.Origin);
            Offset := VectorNormalize(FManipulatorEvent.Offset);
            Angle := ArcCos(VectorAngleCosine(ToOrigin, Offset));
            if VectorDotProduct(VectorCrossProduct(ToOrigin, Offset), FManipulatorEvent.Transform.YAxis) < 0 then
              Angle := cPI * 2 - Angle;
            EditorBrush.TransformRotateObjects(FManipulatorEvent.Transform, FManipulatorEvent.Transform.YAxis, Angle);
          end;
        end
        else if [ebivZVector] = FManipulatorEvent.Transform.Axes then
          if IntersectLinePlane(CameraPosition, Ray, PlaneZ, @Point) = 1 then
          begin
            ToOrigin := VectorDirection(Point, FManipulatorEvent.Transform.Origin);
            Offset := VectorNormalize(FManipulatorEvent.Offset);
            Angle := ArcCos(VectorAngleCosine(ToOrigin, Offset));
            if VectorDotProduct(VectorCrossProduct(ToOrigin, Offset), FManipulatorEvent.Transform.ZAxis) < 0 then
              Angle := cPI * 2 - Angle;
            EditorBrush.TransformRotateObjects(FManipulatorEvent.Transform, FManipulatorEvent.Transform.ZAxis, Angle);
          end;
      end
      else if FManipulatorEvent.Transform.Mode = ebmMove then
      begin
        if [ebivXVector] = FManipulatorEvent.Transform.Axes then
        begin
          if Abs(VectorDotProduct(FManipulatorEvent.Transform.YAxis, Ray)) > Abs(VectorDotProduct(FManipulatorEvent.Transform.ZAxis, Ray)) then
            Plane := PlaneMake(FManipulatorEvent.Point, CameraPosition, VectorAdd(CameraPosition, FManipulatorEvent.Transform.ZAxis))
          else
            Plane := PlaneMake(FManipulatorEvent.Point, CameraPosition, VectorAdd(CameraPosition, FManipulatorEvent.Transform.YAxis));
          Cast3PlanesIntersect(PlaneY, PlaneZ, Plane, Point);
          Scale := VectorDotProduct(FManipulatorEvent.Offset, FManipulatorEvent.Transform.XAxis);
          EditorBrush.TransformMoveObjects(FManipulatorEvent.Transform, VectorAdd(Point, VectorScale(FManipulatorEvent.Transform.XAxis, Scale)));
        end
        else if [ebivYVector] = FManipulatorEvent.Transform.Axes then
        begin
          if Abs(VectorDotProduct(FManipulatorEvent.Transform.XAxis, Ray)) > Abs(VectorDotProduct(FManipulatorEvent.Transform.ZAxis, Ray)) then
            Plane := PlaneMake(FManipulatorEvent.Point, CameraPosition, VectorAdd(CameraPosition, FManipulatorEvent.Transform.ZAxis))
          else
            Plane := PlaneMake(FManipulatorEvent.Point, CameraPosition, VectorAdd(CameraPosition, FManipulatorEvent.Transform.XAxis));
          Cast3PlanesIntersect(PlaneX, PlaneZ, Plane, Point);
          Scale := VectorDotProduct(FManipulatorEvent.Offset, FManipulatorEvent.Transform.YAxis);
          EditorBrush.TransformMoveObjects(FManipulatorEvent.Transform, VectorAdd(Point, VectorScale(FManipulatorEvent.Transform.YAxis, Scale)));
        end
        else if [ebivZVector] = FManipulatorEvent.Transform.Axes then
        begin
          if Abs(VectorDotProduct(FManipulatorEvent.Transform.YAxis, Ray)) > Abs(VectorDotProduct(FManipulatorEvent.Transform.XAxis, Ray)) then
            Plane := PlaneMake(FManipulatorEvent.Point, CameraPosition, VectorAdd(CameraPosition, FManipulatorEvent.Transform.XAxis))
          else
            Plane := PlaneMake(FManipulatorEvent.Point, CameraPosition, VectorAdd(CameraPosition, FManipulatorEvent.Transform.YAxis));
          Cast3PlanesIntersect(PlaneX, PlaneY, Plane, Point);
          Scale := VectorDotProduct(FManipulatorEvent.Offset, FManipulatorEvent.Transform.ZAxis);
          EditorBrush.TransformMoveObjects(FManipulatorEvent.Transform, VectorAdd(Point, VectorScale(FManipulatorEvent.Transform.ZAxis, Scale)));
        end
        else if [ebivXVector, ebivYVector] = FManipulatorEvent.Transform.Axes then
        begin
          if IntersectLinePlane(CameraPosition, Ray, PlaneZ, @Point) = 1 then
            EditorBrush.TransformMoveObjects(FManipulatorEvent.Transform, VectorAdd(Point, FManipulatorEvent.Offset));
        end
        else if [ebivXVector, ebivZVector] = FManipulatorEvent.Transform.Axes then
        begin
          if IntersectLinePlane(CameraPosition, Ray, PlaneY, @Point) = 1 then
            EditorBrush.TransformMoveObjects(FManipulatorEvent.Transform, VectorAdd(Point, FManipulatorEvent.Offset));
        end
        else if [ebivYVector, ebivZVector] = FManipulatorEvent.Transform.Axes then
        begin
          if IntersectLinePlane(CameraPosition, Ray, PlaneX, @Point) = 1 then
            EditorBrush.TransformMoveObjects(FManipulatorEvent.Transform, VectorAdd(Point, FManipulatorEvent.Offset));
        end
        else if [ebivXVector, ebivYVector, ebivZVector] = FManipulatorEvent.Transform.Axes then
          EditorBrush.TransformMoveObjects(FManipulatorEvent.Transform, VectorAdd(FManipulatorEvent.Point, FManipulatorEvent.Offset));
      end;
    end
    else if FManipulatorEvent.State = bstEnd then
    begin
      FManipulatorEvent.State := bstNone;
      ExcludeEditEvent(eetManipulator);
      EditorBrush.EndTransform(FManipulatorEvent.Transform);
    end;
  end
  else if IsEditEventExists(eetGameObjectsMove) then
  begin
    MovePickedGameObjects;
    ClearEditEvents;
  end
  else if IsEditEventExists(eetGameObjectsRotate) then
  begin
    RotatePickedGameObjects;
    ClearEditEvents;
  end
  else if IsEditEventExists(eetPick) then
  begin

    if FCameraBrushEvent.State = bstStart then
    begin
      GetSelectionBrush.SetVisible(True);
      GetSelectionBrush.OnGetHeight := GetSelectionBrushHeight;
      SelectionBrushChanged;
      FCameraBrushEvent.State := bstProcess;
      UpdatePicked;
    end
    else if FCameraBrushEvent.State = bstProcess then
    begin
      SelectionBrushChanged;
      SelectionBrushPickObjects;
    end
    else if FCameraBrushEvent.State = bstEnd then
    begin
      FCameraBrushEvent.State := bstNone;
      SelectionBrushChanged;
      SelectionBrushPickObjects;
    end
    else if FCameraBrushEvent.State = bstNone then
    begin
      GetSelectionBrush.SetVisible(False);
      ExcludeEditEvent(eetPick);
      if FEditMode = mbtArea then
      begin
        if Assigned(FOnSelectionEnd) then FOnSelectionEnd(Self);
        SetEditBrushType(mbtNone);
      end
      else
      begin
        if Assigned(FOnEditChange) then FOnEditChange(Self, bstEnd);
        UpdatePicked;
      end;
      OnSelectionChanged;
    end;
  end
  else if IsEditEventExists(eetDecalPaint) then
  begin
    Decal := TXDecalManager(TXProject(FProject).FMap.FDecalManager).AddNewDecal(FDecalPlacement.Name);
    if Decal <> nil then
    begin
      Position := Decal.FPosition.GetAsAffineVector;
      Position[0] := FDecalPlacement.X;
      Position[2] := FDecalPlacement.Z;
      Decal.FPosition.SetAsAffineVector(Position);
    end;
    ExcludeEditEvent(eetDecalPaint);
  end
  else if IsEditEventExists(eetPatternPaint) then
  begin
    with TXProject(FProject) do
      Player := FPlayers.GetPlayerByName(FPatternPlayerName);
    if Player = nil then
    begin
      Player := TXProject(FProject).FPlayers.Add;
      Player.FCurrentPlayerName := TXProject(FProject).FPatternPlayerName;
      Player.SetControlMode(cmNone);
      Player.FsGlobalStateMachineEnabled := False;
      Player.FGroupsStateMachineEnabled := False;
    end;
    Pattern := TXPatternCollection(TXProject(FProject).Resources.FPatternCollection).GetPatternByName(FPatternPlacement.Name);
    if Pattern <> nil then
    begin
      if FPatternMaskEvent.ApplyMode then
        Pattern.StandGroup(Player, FPatternPlacement.X, FPatternPlacement.Y, DegToRad(Pattern.FRotationAngle), True)
      else Pattern.Stand(Player, FPatternPlacement.X, FPatternPlacement.Y, DegToRad(Pattern.FRotationAngle), True);
      GetPatternMask.StartPoint := AffineVectorMake(Round(FPatternPlacement.X - Pattern.FWidth / 2), 0,
        -Round(FPatternPlacement.Y - Pattern.FHeight / 2));
      GetPatternMask.EndPoint := AffineVectorMake(GetPatternMask.StartPoint[0] + Pattern.FWidth - 2, 0,
        GetPatternMask.StartPoint[2] - Pattern.FHeight + 2);
    end;
    if TXProject(FProject).RenderTree.FHorizon.FEnabled then
      TXProject(FProject).RenderTree.FHorizon.UpdateHorizonTexture;
    ExcludeEditEvent(eetPatternPaint);
  end
  else
  begin
    if IsEditEventExists(eetCameraPosition) then
    begin
      TXProject(FProject).Camera.SetTargetX(FCameraEvent.Target[0]);
      TXProject(FProject).Camera.SetTargetY(FCameraEvent.Target[2]);
      ExcludeEditEvent(eetCameraPosition);
    end;
    if IsEditEventExists(eetCameraLift) then
    begin
      TXProject(FProject).Camera.SetTargetZ(FCameraEvent.Target[1]);
      ExcludeEditEvent(eetCameraLift);
    end;
    if IsEditEventExists(eetCameraDistance) then
    begin
      TXProject(FProject).Camera.AdjustDistanceToTarget(FCameraEvent.DistanceFactor);
      ExcludeEditEvent(eetCameraDistance);
    end;
    if IsEditEventExists(eetCameraRotate) then
    begin
      TXProject(FProject).Camera.MoveAroundParentTarget(-FCameraEvent.RotationY * 0.5, FCameraEvent.RotationX * 0.5);
      ExcludeEditEvent(eetCameraRotate);
    end;
    if IsEditEventExists(eetGameObjectCreate) then
    begin
      SetCreateGameObject;
      ExcludeEditEvent(eetGameObjectCreate);
    end;
    if IsEditEventExists(eetTerrainPaint) then
    begin
      if FSurfaceEvent.Reset then
      begin
        GetTerrain.PaintTerrain(FSurfaceEvent.X, FSurfaceEvent.Y, FSurfaceEvent.Tool, False);
        GetTerrain.PaintTerrain(FSurfaceEvent.X, FSurfaceEvent.Y, FSurfaceEvent.Tool, True);
      end
      else
        GetTerrain.PaintTerrain(FSurfaceEvent.X, FSurfaceEvent.Y, FSurfaceEvent.Tool, True);
      ExcludeEditEvent(eetTerrainPaint);
    end;
    if IsEditEventExists(eetColorPaint) then
    begin
      GetTerrain.ColorTerrain(FColorEvent.X, FColorEvent.Y, FColorEvent.Tool.Mode, FColorEvent.Tool.Blend,
        FColorEvent.Tool.Color, Byte(FColorEvent.Radius), FColorEvent.Circular, FColorEvent.Exponent);
      ExcludeEditEvent(eetColorPaint);
    end;
    if IsEditEventExists(eetTerrainChangeHeight) then
    begin

      if FHeightEvent.Mode = mbhLower then
        GetTerrain.LowerTerrain(FHeightEvent.X, FHeightEvent.Y, FHeightEvent.Circular, Byte(FHeightEvent.Radius), FHeightEvent.Delta)
      else if FHeightEvent.Mode = mbhRaise then
        GetTerrain.RaiseTerrain(FHeightEvent.X, FHeightEvent.Y, FHeightEvent.Circular, Byte(FHeightEvent.Radius), FHeightEvent.Delta)
      else if FHeightEvent.Mode = mbhSmooth then
        GetTerrain.Smooth(FHeightEvent.X, FHeightEvent.Y, FHeightEvent.Circular, Byte(FHeightEvent.Radius))
      else if FHeightEvent.Mode = mbhRandom then
        GetTerrain.RandomHeight(FHeightEvent.X, FHeightEvent.Y, FHeightEvent.Circular, Byte(FHeightEvent.Radius), FHeightEvent.Delta * 100)
      else if FHeightEvent.Mode = mbhPlateau then
        GetTerrain.Plateau(FHeightEvent.X, FHeightEvent.Y, FHeightEvent.Circular, Byte(FHeightEvent.Radius), FHeightEvent.Apply);
      ExcludeEditEvent(eetTerrainChangeHeight);
    end;
    if IsEditEventExists(eetPatternMaskPaint) then
    begin
      Position[0] := FPatternMaskEvent.X;
      Position[1] := 0;
      Position[2] := FPatternMaskEvent.Y;
      Cell := GetPatternMask.PositionToMask(Position);

      if FMaskPaintMode = mbpDraw then
      begin
        if FPatternMaskEvent.Circular then
        begin
          for I := -Round(FPatternMaskEvent.Radius) to Round(FPatternMaskEvent.Radius) do
            for J := -Round(FPatternMaskEvent.Radius) to Round(FPatternMaskEvent.Radius) do
              if I * I + J * J < FPatternMaskEvent.Radius * FPatternMaskEvent.Radius then
                GetPatternMask.SetCell(Cell.Y + I, Cell.X + J, True);
        end
        else
          for I := -Round(FPatternMaskEvent.Radius) to Round(FPatternMaskEvent.Radius) do
            for J := -Round(FPatternMaskEvent.Radius) to Round(FPatternMaskEvent.Radius) do
              GetPatternMask.SetCell(Cell.Y + I, Cell.X + J, True);
      end
      else if FMaskPaintMode = mbpClear then
      begin
        if FPatternMaskEvent.Circular then
        begin
          for I := -Round(FPatternMaskEvent.Radius) to Round(FPatternMaskEvent.Radius) do
            for J := -Round(FPatternMaskEvent.Radius) to Round(FPatternMaskEvent.Radius) do
              if I * I + J * J < FPatternMaskEvent.Radius * FPatternMaskEvent.Radius then
                GetPatternMask.SetCell(Cell.Y + I, Cell.X + J, False);
        end
        else
          for I := -Round(FPatternMaskEvent.Radius) to Round(FPatternMaskEvent.Radius) do
            for J := -Round(FPatternMaskEvent.Radius) to Round(FPatternMaskEvent.Radius) do
              GetPatternMask.SetCell(Cell.Y + I, Cell.X + J, False);
      end
      else GetPatternMask.Fill(Position[0], Position[2]);
      ExcludeEditEvent(eetPatternMaskPaint);
    end;
    if IsEditEventExists(eetCollisionPaint) then
    begin
      Position[0] := FCollisionEvent.X;
      Position[1] := 0;
      Position[2] := FCollisionEvent.Y;
      Cell := GetWorld.PositionToWorld(Position);

      if FPriorityPaintMode = mbcDraw then
      begin
        if FCollisionEvent.Circular then
        begin
          for I := -Round(FCollisionEvent.Radius) to Round(FCollisionEvent.Radius) do
            for J := -Round(FCollisionEvent.Radius) to Round(FCollisionEvent.Radius) do
              if (Cell.Y + I >= 0) and (Cell.Y + I < GetWorld.Height) then
                if (Cell.X + J >= 0) and (Cell.X + J < GetWorld.Width) then
                  if I * I + J * J < FCollisionEvent.Radius * FCollisionEvent.Radius then
                    GetWorld.SetCellTag(Cell.Y + I, Cell.X + J, FCollisionEvent.Value);
        end
        else
          for I := -Round(FCollisionEvent.Radius) to Round(FCollisionEvent.Radius) do
            for J := -Round(FCollisionEvent.Radius) to Round(FCollisionEvent.Radius) do
              if (Cell.Y + I >= 0) and (Cell.Y + I < GetWorld.Height) then
                if (Cell.X + J >= 0) and (Cell.X + J < GetWorld.Width) then
                  GetWorld.SetCellTag(Cell.Y + I, Cell.X + J, FCollisionEvent.Value);
      end
      else if FPriorityPaintMode = mbcClear then
      begin
        if FCollisionEvent.Circular then
        begin
          for I := -Round(FCollisionEvent.Radius) to Round(FCollisionEvent.Radius) do
            for J := -Round(FCollisionEvent.Radius) to Round(FCollisionEvent.Radius) do
              if (Cell.Y + I >= 0) and (Cell.Y + I < GetWorld.Height) then
                if (Cell.X + J >= 0) and (Cell.X + J < GetWorld.Width) then
                  if I * I + J * J < FCollisionEvent.Radius * FCollisionEvent.Radius then
                    GetWorld.SetCellTag(Cell.Y + I, Cell.X + J, 0);
        end
        else
          for I := -Round(FCollisionEvent.Radius) to Round(FCollisionEvent.Radius) do
            for J := -Round(FCollisionEvent.Radius) to Round(FCollisionEvent.Radius) do
              if (Cell.Y + I >= 0) and (Cell.Y + I < GetWorld.Height) then
                if (Cell.X + J >= 0) and (Cell.X + J < GetWorld.Width) then
                  GetWorld.SetCellTag(Cell.Y + I, Cell.X + J, 0);
      end;
      ExcludeEditEvent(eetCollisionPaint);
    end;
  end;
end;
{ @end $73C330 }

{ @routine $73D864 TXEditManager_Reset }
procedure TXEditManager.Reset;
begin
  ClearEditEvents;
  FMouseShift := [];
  FCameraBrushEvent.StartX := 0;
  FCameraBrushEvent.StartY := 0;
  FCameraBrushEvent.EndX := 0;
  FCameraBrushEvent.EndY := 0;
  FCameraBrushEvent.StartGround := NullVector;
  FCameraBrushEvent.EndGround := NullVector;
  FCameraBrushEvent.State := bstNone;
  if GetSelectionBrush <> nil then GetSelectionBrush.Reset;
  FCameraEvent.Target := NullVector;
  FCameraEvent.DistanceFactor := 0;
  FCameraEvent.RotationX := 0;
  FCameraEvent.RotationY := 0;
  FGameObjectEvent.Brush.ObjectName := '';
  FGameObjectEvent.Brush.RaceName := '';
  SetVector(FGameObjectEvent.Brush.Position, NullVector);
  FGameObjectEvent.Brush.Actor := nil;
  FGameObjectEvent.Brush.Material := nil;
  FGameObjectEvent.Brush.Scale := nil;
  FGameObjectEvent.Brush.DirectionUp := nil;
  FGameObjectEvent.Brush.Dispersition := nil;
  FGameObjectEvent.Brush.AutoChildren := nil;
  FGameObjectEvent.Brush.Decal := nil;
  FGameObjectEvent.Brush.Player := nil;
  FSurfaceEvent.X := 0;
  FSurfaceEvent.Y := 0;
  FSurfaceEvent.Enabled := True;
  FSurfaceEvent.Reset := True;
  FSurfaceEvent.Tool.SurfaceIndex := 0;
  FSurfaceEvent.Tool.CliffIndex := 0;
  FSurfaceEvent.Tool.EdgeIndex := 0;
  FSurfaceEvent.Tool.Ramp := False;
  FSurfaceEvent.Tool.Action := caNone;
  FSurfaceEvent.Tool.SampleLevel := 0;
  FSurfaceEvent.Tool.Radius := 0;
  FSurfaceEvent.Tool.Circular := False;
  FSurfaceEvent.Tool.MinimumSlopeX := 0;
  FSurfaceEvent.Tool.MinimumSlopeY := 0;
  FHeightEvent.Mode := mbhNone;
  FHeightEvent.X := 0;
  FHeightEvent.Y := 0;
  FHeightEvent.Circular := False;
  FHeightEvent.Radius := 0;
  FHeightEvent.Delta := 0;
  FHeightEvent.Apply := True;
  FCollisionEvent.X := 0;
  FCollisionEvent.Y := 0;
  FCollisionEvent.Value := 99;
  FCollisionEvent.Radius := 1;
  FCollisionEvent.Circular := True;
  FEditMode := mbtNone;
  FFirstHeight := True;
  FFirstSurface := False;
  FTerrainChanged := False;
  SetNullBrush(FSurfaceSettings);
  FHeightToolMode := mbhNone;
  FBrushStrength := 0.01;
  FTransformEvent := eteMove;
  FPickedObjects.Reset;
  if FBrushDataList = nil then FBrushDataList := TPersistentObjectList.Create;
  FBrushDataList.Clean;
end;
{ @end $73D864 }

{ @routine $73DA98 TXEditManager_OnShutdownManager }
procedure TXEditManager.OnShutdownManager;
begin
  EditorBrush.ClearTargetObjects;
  EditorBrush.SetVisible(False);
end;
{ @end $73DA98 }

{ @routine $73DAB8 TXEditManager_OnStartManager }
procedure TXEditManager.OnStartManager;
var
  Camera: TXCamera;
  Bounds: TXCameraRestrictInfo;
begin
  TXProject(FProject).FViewer.SetCursor(0);
  TXCursorLayer(TXProject(FProject).GetCursorLayer).SetCursor(0);
  Camera := TXProject(FProject).Camera;
  if Camera <> nil then
  begin
    Bounds := Camera.FRestrictInfo;
    Bounds.MinX := -(TXProject(FProject).GetTerrain.Width / 2.0 - 1);
    Bounds.MaxX := TXProject(FProject).GetTerrain.Width / 2.0 - 1;
    Bounds.MinZ := -(TXProject(FProject).GetTerrain.Height / 2.0 - 1);
    Bounds.MaxZ := TXProject(FProject).GetTerrain.Height / 2.0 - 1;
    Camera.SetRestrictInfo(Bounds);
    Camera.SetAllowElasticMode(False);
    Camera.FProgressEnabled := True;
    Camera.SetBounded(False);
    Camera.FDynamicFocalLength := False;
    Camera.FDynamicDOF := False;
  end;
  EditorBrush.ClearTargetObjects;
  EditorBrush.SetVisible(True);
end;
{ @end $73DAB8 }

{ @routine $73DBDC TXEditManager_IncludeEditEvent }
procedure TXEditManager.IncludeEditEvent(Value: TXEditEvent);
begin
  Include(FPendingEvents, Value);
end;
{ @end $73DBDC }

{ @routine $73DBF4 TXEditManager_ExcludeEditEvent }
procedure TXEditManager.ExcludeEditEvent(Value: TXEditEvent);
begin
  Exclude(FPendingEvents, Value);
end;
{ @end $73DBF4 }

{ @routine $73DC0C TXEditManager_ClearEditEvents }
procedure TXEditManager.ClearEditEvents;
begin
  FPendingEvents := [];
end;
{ @end $73DC0C }

{ @routine $73DC1C TXEditManager_IsEditEventExists }
function TXEditManager.IsEditEventExists(Value: TXEditEvent): Boolean;
begin
  if Value in FPendingEvents then
    Result := True
  else
    Result := False;
end;
{ @end $73DC1C }

{ @routine $73DC30 TXEditManager_MouseMove }
procedure TXEditManager.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  TerrainX, TerrainY: Integer;
  CameraTarget: TAffineVector;
  Distance: Single;
  PreviousShift: TShiftState;
begin
  PreviousShift := FMouseShift;
  FMouseShift := Shift;
  if Shift = [] then
  begin
    FFirstHeight := True;
    FFirstSurface := True;
  end;

  FMouseGround[0] := TXProject(FProject).MouseRayX;
  FMouseGround[1] := 0;
  FMouseGround[2] := -TXProject(FProject).MouseRayZ;
  TerrainX := OSWGeometry.Round(TXProject(FProject).MouseRayX);
  TerrainY := OSWGeometry.Round(TXProject(FProject).MouseRayZ);
  if IsEditEventExists(eetManipulator) then
  begin
    FManipulatorEvent.X := X;
    FManipulatorEvent.Y := Y;
    FManipulatorEvent.Point := AffineVectorMake(TXProject(FProject).MouseRayX,
      TXProject(FProject).MouseRayY, -TXProject(FProject).MouseRayZ);
    if (ssLeft in Shift) = False then
    begin
      EditorBrush.MouseMove(X, Y);
      FManipulatorEvent.State := bstEnd;
    end;
    Exit;
  end;

  if EditorBrush.MouseMove(X, Y) and (ssLeft in Shift) and ((ssLeft in PreviousShift) = False) then
  begin
    IncludeEditEvent(eetManipulator);
    FManipulatorEvent.Transform := EditorBrush.SelectedTransform;
    FManipulatorEvent.State := bstStart;
    FManipulatorEvent.StartX := X;
    FManipulatorEvent.StartY := Y;
    FManipulatorEvent.X := X;
    FManipulatorEvent.Y := Y;
    FManipulatorEvent.StartPosition := AffineVectorMake(TXProject(FProject).MouseRayX, TXProject(FProject).MouseRayY, -TXProject(FProject).MouseRayZ);
    FManipulatorEvent.Point := AffineVectorMake(TXProject(FProject).MouseRayX, TXProject(FProject).MouseRayY, -TXProject(FProject).MouseRayZ);
    FManipulatorEvent.Offset := VectorSubtract(FManipulatorEvent.Transform.Origin, FManipulatorEvent.Transform.Hit);
    Exit;
  end;

  if (ssCtrl in Shift) and (ssLeft in Shift) and not IsEditEventExists(eetPick) then
  begin
    if ssLeft in Shift then FTransformEvent := eteMove;
    if FPickedObjects.CountOfPickedObjects > 0 then
    begin
      if FPickedObjects.GetPickedObject(FPickedObjects.CountOfPickedObjects - 1) is TXGameObject then
      begin
        SetVector(FGameObjectEvent.RotateTarget, FMouseGround);
        FGameObjectEvent.TranslateX := (FGameObjectEvent.RotateTarget[0] -
          TXGameObject(FPickedObjects.GetPickedObject(FPickedObjects.CountOfPickedObjects - 1)).FPosition.FCoords[0]) / 2;
        FGameObjectEvent.TranslateZ := (FGameObjectEvent.RotateTarget[2] -
          TXGameObject(FPickedObjects.GetPickedObject(FPickedObjects.CountOfPickedObjects - 1)).FPosition.FCoords[2]) / 2;
        if FTransformEvent = eteMove then IncludeEditEvent(eetGameObjectsMove) else IncludeEditEvent(eetGameObjectsRotate);
        Exit;
      end
      else if FPickedObjects.GetPickedObject(FPickedObjects.CountOfPickedObjects - 1) is TXDecal then
      begin
        SetVector(FGameObjectEvent.RotateTarget, FMouseGround);
        FGameObjectEvent.TranslateX := (FGameObjectEvent.RotateTarget[0] -
          TXDecal(FPickedObjects.GetPickedObject(FPickedObjects.CountOfPickedObjects - 1)).FPosition.FCoords[0]) / 2;
        FGameObjectEvent.TranslateZ := (FGameObjectEvent.RotateTarget[2] -
          TXDecal(FPickedObjects.GetPickedObject(FPickedObjects.CountOfPickedObjects - 1)).FPosition.FCoords[2]) / 2;
        if FTransformEvent = eteMove then IncludeEditEvent(eetGameObjectsMove) else IncludeEditEvent(eetGameObjectsRotate);
        Exit;
      end;
    end;
  end;

  if ssMiddle in Shift then
    SetCameraRotate(TXProject(FProject).FMouseScreenDeltaX * 0.5, TXProject(FProject).FMouseScreenDeltaY * 0.5);
  if ssRight in Shift then
  begin
    if GetSelectionBrushState <> bstNone then
    begin
      SetSelectionBrushMouse2;
      SetSelectionBrushState(bstEnd);
    end;
    if ssLeft in Shift then
      SetCameraLift((TXProject(FProject).FPreviousMouseY - TXProject(FProject).FMouseY) / 10)
    else
    begin
      CameraTarget[0] := GetCameraList.FCamera.GetTargetX + (TXProject(FProject).FMousePlane[0] -
        TXProject(FProject).FPreviousMousePlane[0]);
      CameraTarget[2] := GetCameraList.FCamera.GetTargetY + (TXProject(FProject).FMousePlane[2] -
        TXProject(FProject).FPreviousMousePlane[2]);
      SetCameraPosition(CameraTarget);
    end;
  end
  else if ssLeft in Shift then
    case FEditMode of
      mbtGameObject:
        if VectorDistance(FLastPlacement, FMouseGround) > 0.5 then
        begin
          SetVector(FGameObjectEvent.Brush.Position, FMouseGround);
          IncludeEditEvent(eetGameObjectCreate);
          SetVector(FLastPlacement, FMouseGround);
          FTerrainChanged := True;
        end;
      mbtTexture:
        begin
          if FFirstSurface then
          begin
            SetPaintTerrain(TXProject(FProject).MouseRayX, TXProject(FProject).MouseRayZ, FSurfaceSettings, True, FFirstSurface);
            GetTerrain.PaintTerrain(FSurfaceEvent.X, FSurfaceEvent.Y, FSurfaceEvent.Tool, False);
            FFirstSurface := False;
            FTerrainChanged := True;
          end
          else
            SetPaintTerrain(TXProject(FProject).MouseRayX, TXProject(FProject).MouseRayZ, FSurfaceSettings, True, FFirstSurface);
          if FColorSettings.Mode <> mbcoNone then
            SetColorTerrain(TXProject(FProject).MouseRayX, TXProject(FProject).MouseRayZ,
              FColorSettings, FSurfaceSettings.Circular, FSurfaceSettings.Radius,
              ((FBrushStrength - 0.01) * 0.5 + 1) * FColorSettings.Color[3]);
        end;
      mbtColor:
        begin
          SetColorTerrain(TXProject(FProject).MouseRayX, TXProject(FProject).MouseRayZ,
            FColorSettings, FSurfaceSettings.Circular, FSurfaceSettings.Radius,
            ((FBrushStrength - 0.01) * 0.5 + 1) * FColorSettings.Color[3]);
          FTerrainChanged := True;
        end;
      mbtHeight:
        begin
          if (FHeightToolMode = mbhLower) or (FHeightToolMode = mbhRaise) or (FHeightToolMode = mbhSmooth) or (FHeightToolMode = mbhRandom) then
          begin
            SetHeightTerrain(FHeightToolMode, TerrainX, TerrainY, FSurfaceSettings.Circular, FSurfaceSettings.Radius, FBrushStrength, False);
            FTerrainChanged := True;
          end
          else if FHeightToolMode = mbhPlateau then
          begin
            FTerrainChanged := True;
            if FFirstHeight then
            begin
              SetHeightTerrain(FHeightToolMode, TerrainX, TerrainY, FSurfaceSettings.Circular, FSurfaceSettings.Radius, FBrushStrength, False);
              FFirstHeight := False;
            end
            else
              SetHeightTerrain(FHeightToolMode, TerrainX, TerrainY, FSurfaceSettings.Circular, FSurfaceSettings.Radius, FBrushStrength, True);
          end;
        end;
      mbtCollision:
        begin
          if FPriorityPaintMode = mbcDraw then
            SetCollision(TXProject(FProject).MouseRayX, -TXProject(FProject).MouseRayZ, FCollisionEvent.Value, FCollisionEvent.Radius, FCollisionEvent.Circular);
          if FPriorityPaintMode = mbcClear then
            SetCollision(TXProject(FProject).MouseRayX, -TXProject(FProject).MouseRayZ, FCollisionEvent.Value, FCollisionEvent.Radius, FCollisionEvent.Circular);
        end;
      mbtPatternMask:
        begin
          if FMaskPaintMode = mbpDraw then
            SetPatternMask(TXProject(FProject).MouseRayX, -TXProject(FProject).MouseRayZ,
              FPatternMaskEvent.Radius, FPatternMaskEvent.Circular, FPatternMaskEvent.ApplyMode);
          if FMaskPaintMode = mbpClear then
            SetPatternMask(TXProject(FProject).MouseRayX, -TXProject(FProject).MouseRayZ,
              FPatternMaskEvent.Radius, FPatternMaskEvent.Circular, FPatternMaskEvent.ApplyMode);
          if FMaskPaintMode = mbpFill then
            SetPatternMask(TXProject(FProject).MouseRayX, -TXProject(FProject).MouseRayZ,
              FPatternMaskEvent.Radius, FPatternMaskEvent.Circular, FPatternMaskEvent.ApplyMode);
        end;
      mbtDecal:
        begin
          IncludeEditEvent(eetDecalPaint);
          with FDecalPlacement do
          begin
            Name := FDecalSettings.Name;
            Rotation := FDecalSettings.Rotation;
            Scale := FDecalSettings.Scale;
            Height := FDecalSettings.Height;
            X := TXProject(FProject).MouseRayX;
            Z := -TXProject(FProject).MouseRayZ;
          end;
        end;
      mbtPattern:
        with FPatternPlacement do
        begin
          Distance := Sqrt(Sqr(TXProject(FProject).MouseRayX - X) + Sqr(TXProject(FProject).MouseRayZ + Y));
          if ((X = 0) and (Y = 0)) or (Distance > 0.2) then
          begin
            IncludeEditEvent(eetPatternPaint);
            Name := FPatternSettings.Name;
            X := TXProject(FProject).MouseRayX;
            Y := -TXProject(FProject).MouseRayZ;
          end;
        end;
      mbtNone, mbtConstructor, mbtArea:
        if GetSelectionBrushState = bstNone then
        begin
          SetSelectionBrushMouse1;
          SetSelectionBrushMouse2;
          SetSelectionBrushState(bstStart);
        end
        else if GetSelectionBrushState = bstProcess then
          SetSelectionBrushMouse2;
    end
  else if GetSelectionBrushState <> bstNone then
  begin
    SetSelectionBrushMouse2;
    SetSelectionBrushState(bstEnd);
  end;
end;
{ @end $73DC30 }

{ @routine $73E674 TXEditManager_OnSelectionChanged }
procedure TXEditManager.OnSelectionChanged;
begin
  if FEditMode = mbtConstructor then
  begin
    TXWallConstructor(TXProject(FProject).WallConstructor).PlacementOrigin := FCameraBrushEvent.EndPosition;
    if not TXWallConstructor(TXProject(FProject).WallConstructor).CheckBlockPosition(True) then
      TXWallConstructor(TXProject(FProject).WallConstructor).AddTower(FCameraBrushEvent.EndPosition[0], FCameraBrushEvent.EndPosition[2], False);
  end;
end;
{ @end $73E674 }

{ @routine $73E6C0 TXEditManager_SetEditBrushType }
procedure TXEditManager.SetEditBrushType(Value: TXBrushType);
begin
  FEditMode := Value;
end;
{ @end $73E6C0 }

{ @routine $73E6C4 TXEditManager_EditorBrush }
function TXEditManager.EditorBrush: TXEditorBrush;
begin
  Result := TXEditorBrush(TXProject(FProject).RenderTree.FOverlayRoot.FindChild('editorbrush', True));
  if Result = nil then
  begin
    Result := TXEditorBrush(TXProject(FProject).RenderTree.FOverlayRoot.AddNewChild(TXEditorBrush));
    Result.Name := 'editorbrush';
    Result.FShowGroupTransform := True;
    Result.FShowWorldTransform := False;
    Result.FShowBoundingBox := True;
    Result.FMode := ebmMove;
    Result.FProject := FProject;
  end;
end;
{ @end $73E6C4 }

function TXEditManager.RestoreBrushDataList(const Name: AnsiString): Boolean;
begin
  // The name overload restores the brush and leaves its return value unspecified.
  RestoreBrushDataList(IndBrushDataList(Name));
end;

function TXEditManager.RestoreBrushDataList(Index: Integer): Boolean;
var
  Data: TXBrushData;
begin
  Data := GetBrushDataList(Index);
  if Assigned(Data) then
  begin
    SetEditBrushType(Data.BrushType);
    FSurfaceSettings := Data.Terrain;
    FFirstHeight := Data.FirstHeight;
    FFirstSurface := Data.FirstSurface;
    FColorSettings := Data.Color;
    FHeightToolMode := Data.HeightMode;
    FBrushStrength := Data.Strength;
    FDecalSettings := Data.Decal;
    FPatternSettings := Data.Pattern;
    FGameObjectEvent := Data.GameObject;
    Result := True;
  end
  else Result := False;
end;

function TXEditManager.IndBrushDataList(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FBrushDataList.Count - 1 do
    if SameText(TXBrushData(FBrushDataList.List^[I]).Name, Name) then
    begin
      Result := I;
      Break;
    end;
end;

function TXEditManager.GetBrushDataList(const Name: AnsiString): TXBrushData;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FBrushDataList.Count - 1 do
    if SameText(TXBrushData(FBrushDataList.List^[I]).Name, Name) then
    begin
      Result := TXBrushData(FBrushDataList.List^[I]);
      Break;
    end;
end;

function TXEditManager.GetBrushDataList(Index: Integer): TXBrushData;
begin
  if (Index >= 0) and (Index < FBrushDataList.Count) then Result := TXBrushData(FBrushDataList.List^[Index])
  else Result := nil;
end;

function TXEditManager.AddBrushDataList(const Name: AnsiString): TXBrushData;
begin
  Result := TXBrushData.Create;
  Result.Name := Name;
  Result.BrushType := FEditMode;
  Result.Terrain := FSurfaceSettings;
  Result.FirstHeight := FFirstHeight;
  Result.FirstSurface := FFirstSurface;
  Result.Color := FColorSettings;
  Result.HeightMode := FHeightToolMode;
  Result.Strength := FBrushStrength;
  Result.Decal := FDecalSettings;
  Result.Pattern := FPatternSettings;
  Result.GameObject := FGameObjectEvent;
  FBrushDataList.Add(Result);
end;

function TXEditManager.DelBrushDataList(Index: Integer): Boolean;
begin
  if (Index >= 0) and (Index < FBrushDataList.Count) then
  begin
    FBrushDataList.DeleteAndFree(Index);
    Result := True;
  end
  else Result := False;
end;

function TXEditManager.DelBrushDataList(const Name: AnsiString): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to FBrushDataList.Count - 1 do
    if SameText(TXBrushData(FBrushDataList.List^[I]).Name, Name) then
    begin
      Result := True;
      Break;
    end;
end;

function TXEditManager.NumBrushDataList: Integer;
begin
  Result := FBrushDataList.Count;
end;

{ @routine $73E750 TXEditManager_UpdatePicked }
procedure TXEditManager.UpdatePicked;
var
  I: Integer;
begin
  EditorBrush.ClearTargetObjects;
  for I := FPickedObjects.CountOfPickedObjects - 1 downto 0 do
    if TObject(FPickedObjects.FItems.Get(I)) is TOSWBaseSceneObject then
      EditorBrush.AddTargetObject(TOSWBaseSceneObject(FPickedObjects.FItems.Get(I)));
end;
{ @end $73E750 }

procedure TXEditManager.SetOnGetAreaNotify(const Value: TNotifyEvent);
begin
  if Assigned(Value) then FEditMode := mbtArea;
  FOnSelectionEnd := Value;
end;

{ @routine $73E7BC TXEditManager_MouseDown }
procedure TXEditManager.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  MouseMove(Sender, Shift, X, Y);
end;
{ @end $73E7BC }

{ @routine $73E7D4 TXEditManager_MouseUp }
procedure TXEditManager.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  MouseMove(Sender, Shift, X, Y);
end;
{ @end $73E7D4 }

{ @routine $73E7EC TXEditManager_MouseWheelUp }
procedure TXEditManager.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;
{ @end $73E7EC }

{ @routine $73E804 TXEditManager_KeyDown }
procedure TXEditManager.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
end;
{ @end $73E804 }

{ @routine $73E80C TXEditManager_KeyUp }
procedure TXEditManager.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
end;
{ @end $73E80C }

{ @routine $73E814 TXEditManager_MouseWheelDown }
procedure TXEditManager.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;
{ @end $73E814 }

{ @routine $73E82C TXEditManager_MouseWheel }
procedure TXEditManager.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  if (ssShift in Shift) or (ssCtrl in Shift) then
    SetCameraLift(-WheelDelta / 120 * 0.1)
  else
    SetCameraDistance(OSWGeometry.Power(1.1, -WheelDelta / 120));
end;
{ @end $73E82C }

procedure TXEditManager.SetTerrainBrush(const Value: TXTerrainBrush);
begin
  FSurfaceSettings := Value;
end;

function TXEditManager.GetTerrainBrushRound: Boolean;
begin
  Result := FSurfaceSettings.Circular;
end;

function TXEditManager.GetTerrainBrushSize: Integer;
begin
  Result := FSurfaceSettings.Radius;
end;

function TXEditManager.GetEventCollisionChangeRound: Boolean;
begin
  Result := FCollisionEvent.Circular;
end;

function TXEditManager.GetEventCollisionChangeSize: Single;
begin
  Result := FCollisionEvent.Radius;
end;

function TXEditManager.GetEventPatternMaskChangeRound: Boolean;
begin
  Result := FPatternMaskEvent.Circular;
end;

function TXEditManager.GetEventPatternMaskChangeSize: Single;
begin
  Result := FPatternMaskEvent.Radius;
end;

procedure TXEditManager.DestroyPickedGameObjects;
begin
  FPickedObjects.DestroyPickedObjects;
end;

{ @routine $73E8C0 TXEditManager_GetSelectionBrushHeight }
procedure TXEditManager.GetSelectionBrushHeight(const X, Y: Single; var Height: Single);
begin
  Height := GetTerrain.RayCastIntersect(X, Y);
end;
{ @end $73E8C0 }

{ @routine $73E8E4 TXEditManager_SelectionBrushPickObjects }
procedure TXEditManager.SelectionBrushPickObjects;
begin
  if FEditMode <> mbtArea then
  begin
    FPickedObjects.PickArea(GetSelectionBrush.TopLeft[0],
      GetSelectionBrush.TopLeft[1], GetSelectionBrush.BottomRight[0],
      GetSelectionBrush.BottomRight[1], True);
    if Assigned(FOnEditChange) then FOnEditChange(Self, bstProcess);
    UpdatePicked;
  end;
end;
{ @end $73E8E4 }

{ @routine $73E954 TXEditManager_SelectionBrushChanged }
procedure TXEditManager.SelectionBrushChanged;
var
  StartWorld, EndWorld: TAffineVector;
begin
  if GetSelectionBrush <> nil then
  begin
    StartWorld := TXProject(FProject).PixelRayToWorld(FCameraBrushEvent.StartX, FCameraBrushEvent.StartY);
    EndWorld := TXProject(FProject).PixelRayToWorld(FCameraBrushEvent.EndX, FCameraBrushEvent.EndY);
    GetSelectionBrush.SetByMinMax3D(StartWorld[0], StartWorld[2], EndWorld[0], EndWorld[2]);
    if GetPatternMask <> nil then
    begin
      GetPatternMask.StartPoint := StartWorld;
      GetPatternMask.EndPoint := EndWorld;
    end;
  end;
end;
{ @end $73E954 }

{ @routine $73EA00 TXEditManager_GetTerrain }
function TXEditManager.GetTerrain: TXTerrain;
begin
  Result := GetRenderTree.FTerrain;
end;
{ @end $73EA00 }

{ @routine $73EA14 TXEditManager_GetWorld }
function TXEditManager.GetWorld: TXWorld;
begin
  Result := TXProject(FProject).FMap.FWorld;
end;
{ @end $73EA14 }

{ @routine $73EA20 TXEditManager_GetPatternMask }
function TXEditManager.GetPatternMask: TXPatternMask;
begin
  Result := TXProject(FProject).RenderTree.FPatternMask;
end;
{ @end $73EA20 }

{ @routine $73EA34 TXEditManager_GetSelectionBrush }
function TXEditManager.GetSelectionBrush: TXSelectionBrush;
begin
  Result := GetRenderTree.FSelectionBrush;
end;
{ @end $73EA34 }

{ @routine $73EA48 TXEditManager_GetRenderTree }
function TXEditManager.GetRenderTree: TXRenderTree;
begin
  Result := TXProject(FProject).RenderTree;
end;
{ @end $73EA48 }

{ @routine $73EA54 TXEditManager_GetCameraList }
function TXEditManager.GetCameraList: TXCameraList;
begin
  Result := GetRenderTree.FCameras;
end;
{ @end $73EA54 }

{ @routine $73EA68 TXEditManager_GetSelectionBrushState }
function TXEditManager.GetSelectionBrushState: TXBrushStateType;
begin
  Result := FCameraBrushEvent.State;
end;
{ @end $73EA68 }

{ @routine $73EA6C TXEditManager_SetSelectionBrushState }
procedure TXEditManager.SetSelectionBrushState(const Value: TXBrushStateType);
begin
  FCameraBrushEvent.State := Value;
  if FCameraBrushEvent.State <> bstEnd then IncludeEditEvent(eetPick);
end;
{ @end $73EA6C }

{ @routine $73EA80 TXEditManager_SetSelectionBrushMouse1 }
procedure TXEditManager.SetSelectionBrushMouse1;
begin
  with TXProject(FProject) do
  begin
    SetVector(FCameraBrushEvent.StartPosition, FMouseTerrainPosition[0], 0, -FMouseTerrainPosition[1]);
    FCameraBrushEvent.StartX := FMouseX;
    FCameraBrushEvent.StartY := FMouseY;
  end;
end;
{ @end $73EA80 }

{ @routine $73EABC TXEditManager_SetSelectionBrushMouse2 }
procedure TXEditManager.SetSelectionBrushMouse2;
begin
  with TXProject(FProject) do
  begin
    SetVector(FCameraBrushEvent.EndPosition, FMouseTerrainPosition[0], 0, -FMouseTerrainPosition[1]);
    FCameraBrushEvent.EndX := FMouseX;
    FCameraBrushEvent.EndY := FMouseY;
  end;
end;
{ @end $73EABC }

{ @routine $73EAF8 TXEditManager_SetCameraPosition }
procedure TXEditManager.SetCameraPosition(Value: TAffineVector);
begin
  IncludeEditEvent(eetCameraPosition);
  FCameraEvent.Target[0] := Value[0];
  FCameraEvent.Target[2] := Value[2];
end;
{ @end $73EAF8 }

{ @routine $73EB28 TXEditManager_SetCameraLift }
procedure TXEditManager.SetCameraLift(Delta: Single);
begin
  IncludeEditEvent(eetCameraLift);
  FCameraEvent.Target[1] := TXProject(FProject).Camera.GetTargetZ + Delta;
end;
{ @end $73EB28 }

{ @routine $73EB50 TXEditManager_SetCameraDistance }
procedure TXEditManager.SetCameraDistance(Factor: Single);
begin
  IncludeEditEvent(eetCameraDistance);
  FCameraEvent.DistanceFactor := Factor;
end;
{ @end $73EB50 }

{ @routine $73EB6C TXEditManager_SetCameraRotate }
procedure TXEditManager.SetCameraRotate(X, Y: Single);
begin
  IncludeEditEvent(eetCameraRotate);
  FCameraEvent.RotationX := X;
  FCameraEvent.RotationY := Y;
end;
{ @end $73EB6C }

{ @routine $73EB8C TXEditManager_SetCreateGameObject }
procedure TXEditManager.SetCreateGameObject;
var
  I: Integer;
  NewObject: TXGameObject;
  Offset: TAffineVector;
begin
  if FGameObjectEvent.Brush.Player <> nil then
  begin
    for I := 0 to FPlacementCount - 1 do
    begin
      if I = 0 then
      begin
        Offset[0] := 0;
        Offset[1] := 0;
        Offset[2] := 0;
      end
      else
      begin
        Offset[0] := OSWGeometry.Lerp(-FPlacementSpread / 2, FPlacementSpread / 2, Random);
        Offset[1] := 0;
        Offset[2] := OSWGeometry.Lerp(-FPlacementSpread / 2, FPlacementSpread / 2, Random);
      end;
      if TXProject(FProject).FPlayers.IndexOf(TXPlayer(FGameObjectEvent.Brush.Player)) >= 0 then
      begin
        NewObject := TXPlayer(FGameObjectEvent.Brush.Player).AddNewGameObject(FGameObjectEvent.Brush.RaceName, FGameObjectEvent.Brush.ObjectName,
          VectorAdd(FGameObjectEvent.Brush.Position, Offset), FGameObjectEvent.Brush.Actor, FGameObjectEvent.Brush.Material, FGameObjectEvent.Brush.Scale,
          FGameObjectEvent.Brush.DirectionUp, FGameObjectEvent.Brush.Dispersition, FGameObjectEvent.Brush.AutoChildren, FGameObjectEvent.Brush.Decal);
        FPickedObjects.PickObject(NewObject);
        UpdatePicked;
      end;
    end;
  end;
end;
{ @end $73EB8C }

{ @routine $73ECE0 TXEditManager_MovePickedGameObjects }
procedure TXEditManager.MovePickedGameObjects;
var
  I: Integer;
  Offset: TAffineVector;
begin
  for I := 0 to FPickedObjects.CountOfPickedObjects - 1 do
  begin
    if FPickedObjects.GetPickedObject(I) is TXGameObject then
    begin
      SetVector(Offset, FGameObjectEvent.TranslateX, 0, FGameObjectEvent.TranslateZ);
      TXGameObject(FPickedObjects.GetPickedObject(I)).FHeightUpdated := False;
      TXGameObject(FPickedObjects.GetPickedObject(I)).FPosition.Translate(Offset);
    end
    else if FPickedObjects.GetPickedObject(I) is TXDecal then
    begin
      SetVector(Offset, FGameObjectEvent.TranslateX, 0, FGameObjectEvent.TranslateZ);
      TXDecal(FPickedObjects.GetPickedObject(I)).FPosition.Translate(Offset);
    end;
  end;
end;
{ @end $73ECE0 }

{ @routine $73EDBC TXEditManager_RotatePickedGameObjects }
procedure TXEditManager.RotatePickedGameObjects;
var
  I: Integer;
  Up: TVector;
begin
  for I := 0 to FPickedObjects.CountOfPickedObjects - 1 do
    if FPickedObjects.GetPickedObject(I) is TXGameObject then
    begin
      SetVector(Up, TOSWBaseSceneObject(FPickedObjects.GetPickedObject(I)).FDirection.FCoords);
      TOSWBaseSceneObject(FPickedObjects.GetPickedObject(I)).PointTo(FGameObjectEvent.RotateTarget, Up);
    end;
end;
{ @end $73EDBC }

procedure TXEditManager.SetBrushGameObject(const Value: TXBrushGameObject);
begin
  SetEditBrushType(mbtGameObject);
  FGameObjectEvent.Brush := Value;
end;

function TXEditManager.GetBrushGameObject: TXBrushGameObject;
begin
  Result := FGameObjectEvent.Brush;
end;

{ @routine $73EE34 TXEditManager_SetPaintTerrain }
procedure TXEditManager.SetPaintTerrain(X, Y: Single; Tool: TXTerrainBrush; Enabled, Reset: Boolean);
begin
  IncludeEditEvent(eetTerrainPaint);
  FSurfaceEvent.X := X;
  FSurfaceEvent.Y := Y;
  FSurfaceEvent.Reset := Reset;
  FSurfaceEvent.Enabled := Enabled;
  if Reset then FSurfaceEvent.Tool := Tool;
end;
{ @end $73EE34 }

{ @routine $73EE94 TXEditManager_SetHeightTerrain }
procedure TXEditManager.SetHeightTerrain(Mode: TXBrushHeight; X, Y: Integer; Circular: Boolean; Radius: Integer; Delta: Single; Apply: Boolean);
begin
  IncludeEditEvent(eetTerrainChangeHeight);
  FHeightEvent.Mode := Mode;
  FHeightEvent.X := X;
  FHeightEvent.Y := Y;
  FHeightEvent.Circular := Circular;
  FHeightEvent.Radius := Radius;
  FHeightEvent.Delta := Delta;
  FHeightEvent.Apply := Apply;
end;
{ @end $73EE94 }

{ @routine $73EEEC TXEditManager_SetCollision }
procedure TXEditManager.SetCollision(X, Y: Single; Value: Integer; Radius: Single; Circular: Boolean);
begin
  IncludeEditEvent(eetCollisionPaint);
  FCollisionEvent.X := X;
  FCollisionEvent.Y := Y;
  FCollisionEvent.Value := Value;
  FCollisionEvent.Radius := Radius;
  FCollisionEvent.Circular := Circular;
end;
{ @end $73EEEC }

{ @routine $73EF30 TXEditManager_SetPatternMask }
procedure TXEditManager.SetPatternMask(X, Y, Radius: Single; Circular, ApplyMode: Boolean);
begin
  IncludeEditEvent(eetPatternMaskPaint);
  FPatternMaskEvent.X := X;
  FPatternMaskEvent.Y := Y;
  FPatternMaskEvent.Radius := Radius;
  FPatternMaskEvent.Circular := Circular;
  FPatternMaskEvent.ApplyMode := ApplyMode;
end;
{ @end $73EF30 }

{ @routine $73EF78 TXEditManager_SetColorTerrain }
procedure TXEditManager.SetColorTerrain(X, Y: Single; const Tool: TXBrushColorPaint; Circular: Boolean; Radius: Integer; Exponent: Single);
begin
  IncludeEditEvent(eetColorPaint);
  FColorEvent.X := X;
  FColorEvent.Y := Y;
  FColorEvent.Radius := Radius;
  FColorEvent.Circular := Circular;
  FColorEvent.Exponent := Exponent;
  FColorEvent.Tool := Tool;
end;
{ @end $73EF78 }

{ @routine $73EFCC TXGameManager_GetSelectionBrushHeight }
procedure TXGameManager.GetSelectionBrushHeight(const X, Z: Single; var Height: Single);
begin
  Height := GetTerrain.RayCastIntersect(X, Z);
end;
{ @end $73EFCC }

{ @routine $73EFF0 TXGameManager_SelectionBrushPickObjects }
procedure TXGameManager.SelectionBrushPickObjects;
var
  X1, Y1, X2, Y2: Integer;
  Quad: TQuad;
  UnreferencedSelectionLocals: array[0..63] of Byte;
  Screen: TAffineVector;
  UnreferencedValue: array[0..3] of Byte;
begin
  if GetSelectionBrush <> nil then
  begin
    FStretchPending := True;
    X1 := FSelectionEvent.StartX;
    Y1 := FSelectionEvent.StartY;
    X2 := FSelectionEvent.EndX;
    Y2 := FSelectionEvent.EndY;
    if X1 = X2 then X1 := X1 - 1;
    if Y1 = Y2 then Y1 := Y1 - 1;
    if FRestrictSelection then
    begin
      Quad[0] := TXProject(FProject).PixelRayToWorld(X1, Y1);
      Quad[1] := TXProject(FProject).PixelRayToWorld(X2, Y1);
      Quad[2] := TXProject(FProject).PixelRayToWorld(X2, Y2);
      Quad[3] := TXProject(FProject).PixelRayToWorld(X1, Y2);
    end
    else
    begin
      Quad[0] := AffineVectorMake(GetSelectionBrush.TopLeft[0], 0, GetSelectionBrush.TopLeft[1]);
      Quad[1] := AffineVectorMake(GetSelectionBrush.BottomLeft[0], 0, GetSelectionBrush.BottomLeft[1]);
      Quad[2] := AffineVectorMake(GetSelectionBrush.BottomRight[0], 0, GetSelectionBrush.BottomRight[1]);
      Quad[3] := AffineVectorMake(GetSelectionBrush.TopRight[0], 0, GetSelectionBrush.TopRight[1]);
    end;
    Quad[0][2] := -Quad[0][2];
    Quad[1][2] := -Quad[1][2];
    Quad[2][2] := -Quad[2][2];
    Quad[3][2] := -Quad[3][2];
    if FRestrictSelection and (FProject <> nil) and (TXProject(FProject).FViewer <> nil)
      and (TXProject(FProject).FViewer.GetBuffer <> nil) then FSelectInScreenSpace := FAllowSelectDecals
    else if GetRenderTree.FViewFrustum.PointInFrustum(FSelectionEvent.StartGround[0], FSelectionEvent.StartGround[1], -FSelectionEvent.StartGround[2])
      and GetRenderTree.FViewFrustum.PointInFrustum(FSelectionEvent.EndGround[0], FSelectionEvent.EndGround[1], -FSelectionEvent.EndGround[2]) then
    begin
      FSelectInScreenSpace := True;
      Screen := FSelectionEvent.StartGround;
      Screen[2] := -Screen[2];
      Screen := TXProject(FProject).FViewer.GetBuffer.FastWorldToScreen(Screen);
      X1 := OSWGeometry.Round(Screen[0]);
      Y1 := OSWGeometry.Round(TXProject(FProject).FViewer.GetBuffer.Height - Screen[1]);
      Screen := FSelectionEvent.EndGround;
      Screen[2] := -Screen[2];
      Screen := TXProject(FProject).FViewer.GetBuffer.FastWorldToScreen(Screen);
      X2 := OSWGeometry.Round(Screen[0]);
      Y2 := OSWGeometry.Round(TXProject(FProject).FViewer.GetBuffer.Height - Screen[1]);
      GetSelectionBrush.SetByMinMax2D(X1, Y1, X2, Y2);
    end
    else FSelectInScreenSpace := False;
    FPickedTarget := False;
    if FSelectInScreenSpace then
      FPickedObjects.PickFrustum(X1, Y1, X2, Y2, FPickMode, FPlayer)
    else FPickedObjects.PickQuadrangle(Quad, FPickMode, FPlayer);
    FStretchPending := False;
    BuildGUI;
  end;
end;
{ @end $73EFF0 }

{ @routine $73F45C TXGameManager_SelectionBrushChanged }
procedure TXGameManager.SelectionBrushChanged;
var
  Left, Top, Right, Bottom: Single;
  P1, P2, P3, P4, A, B, C, UnreferencedVector: TAffineVector;
  PlanePoint, Hit: TVector;
  CameraDirection, Ray: TAffineVector;
  EdgePlane, Horizontal, ViewPlane: TVector;
  UnreferencedSelectionLocals: array[0..27] of Byte;
begin
  if GetSelectionBrush = nil then Exit;
  if FRestrictSelection then
    GetSelectionBrush.SetByMinMax2D(FSelectionEvent.StartX, FSelectionEvent.StartY, FSelectionEvent.EndX, FSelectionEvent.EndY)
  else
  begin
    with TXProject(FProject) do FSelectionEvent.EndGround := PixelRayToWorld(FMouseX, FMouseY);
    P1 := FSelectionEvent.StartGround;
    P3 := FSelectionEvent.EndGround;
    P1[2] := -P1[2];
    P3[2] := -P3[2];
    Left := FSelectionEvent.StartX;
    Top := FSelectionEvent.StartY;
    Right := FSelectionEvent.EndX;
    Bottom := FSelectionEvent.EndY;
    with TXProject(FProject).FViewer do
    begin
      A := GetBuffer.ScreenToWorld(AffineVectorMake(Right, GetBuffer.Height - 1, 0));
      B := GetBuffer.ScreenToWorld(AffineVectorMake(Right, 1, 0));
    end;
    C := FSelectionEvent.EndGround;
    C[2] := -C[2];
    EdgePlane := PlaneMake(A, B, C);
    Horizontal := PlaneMake(P1, YVector);
    CameraDirection := AffineVectorMake(TXProject(FProject).Camera.AbsoluteVectorToTarget);
    ViewPlane := PlaneMake(P1, CameraDirection);
    Cast3PlanesIntersect(EdgePlane, Horizontal, ViewPlane, P2);
    A := P1;
    B := AffineVectorMake(TXProject(FProject).Camera.GetAbsolutePosition);
    with TXFrustumBases(TXProject(FProject).RenderTree.FViewFrustum.Corners) do
    begin
      PlanePoint := VectorMake(NearQuad[0], 0);
      Ray := VectorSubtract(B, A);
      RayCastPlaneIntersect(VectorMake(A, 0), VectorMake(Ray, 0),
        PlanePoint, VectorMake(CameraDirection, 0), @Hit);
      C := AffineVectorMake(Hit);
      C := VectorAdd(C, VectorScale(VectorSubtract(NearQuad[0], FarQuad[0]), 1));
    end;
    EdgePlane := PlaneMake(A, B, C);
    Horizontal := PlaneMake(P3, YVector);
    ViewPlane := PlaneMake(P3, CameraDirection);
    Cast3PlanesIntersect(EdgePlane, Horizontal, ViewPlane, P4);
    GetSelectionBrush.SetRectangle3D(P1[0], -P1[2], P2[0], -P2[2], P3[0], -P3[2], P4[0], -P4[2]);
  end;
end;
{ @end $73F45C }

{ @routine $73F868 TXGameManager_ArrowBrushChanged }
procedure TXGameManager.ArrowBrushChanged;
begin
  if GetArrowBrush <> nil then
  begin
    GetArrowBrush.FStartPoint.AsAffineVector := FArrowEvent.StartPosition;
    GetArrowBrush.FEndPoint.AsAffineVector := FArrowEvent.EndPosition;
    GetArrowBrush.FSelectionCenter.AsAffineVector := GetObjectsCentralPosition(FPickedObjects.FItems);
    GetArrowBrush.FSelectionStart.AsAffineVector := GetArrowBrush.FStartPoint.AsAffineVector;
  end;
end;
{ @end $73F868 }

{ @routine $73FA38 TXGameManager_RayTrace }
function TXGameManager.RayTrace(Objects: TPersistentObjectList; const Start, Finish: TAffineVector; var HitObject: TXGameObject; var Hit: TAffineVector): Boolean;
var
  RayDirection, RayStart, Point: TVector;
  Found: Boolean;
  TerrainHit: TVector;
  I: Integer;
  // @nested $73F8F8 DoChildsRayCast
  procedure DoChildsRayCast(Root, Parent: TXGameObject); // @addr $73F8F8 @ida "void __usercall $name(void *Root@<eax>, void *Parent@<edx>, void *Frame@<^0>);"
  var
    J: Integer;
  begin
    if Parent <> nil then
      for J := 1 to Parent.GetCount - 1 do
        if TXGameObject(Parent.Get(J)).GetRayCastIntersectEnabled then
        begin
          if TXGameObject(Parent.Get(J)).OctreeRayCastIntersect(RayStart, RayDirection, @Point, nil) then
          begin
            if not Found then
            begin
              Found := True;
              Hit := AffineVectorMake(Point);
              HitObject := Root;
            end
            else if VectorDistance(AffineVectorMake(RayStart), Hit) > VectorDistance(RayStart, Point) then
            begin
              Hit := AffineVectorMake(Point);
              HitObject := Root;
            end;
          end;
          DoChildsRayCast(Root, TXGameObject(Parent.Get(J)));
        end;
  end;

begin
  RayStart := VectorMake(Start, 1);
  RayDirection := VectorMake(VectorNormalize(VectorSubtract(Finish, Start)), 0);
  if Objects = nil then Objects := FStretchRayObjects;
  Objects.Count := 0;
  TXProject(FProject).GetSpacePartition.GetPickedObjectsInRayChilds(Objects, Start, Finish);
  HitObject := nil;
  Found := False;
  for I := 0 to Objects.Count - 1 do
    if TObject(Objects.Get(I)) is TXGameObject then
      if TXGameObject(Objects.Get(I)).GetRayCastIntersectEnabled then
      begin
        if TXGameObject(Objects.Get(I)).OctreeRayCastIntersect(RayStart, RayDirection, @Point, nil) then
        begin
          if not Found then
          begin
            Found := True;
            Hit := AffineVectorMake(Point);
            HitObject := TXGameObject(Objects.Get(I));
          end
          else if VectorDistance(AffineVectorMake(RayStart), Hit) > VectorDistance(RayStart, Point) then
          begin
            Hit := AffineVectorMake(Point);
            HitObject := TXGameObject(Objects.Get(I));
          end;
        end;
        DoChildsRayCast(TXGameObject(Objects.Get(I)), TXGameObject(Objects.Get(I)));
      end;
  if HitObject <> nil then
    if Found then
      if TXProject(FProject).GetTerrain.RayCastIntersect(RayStart, RayDirection, @TerrainHit, nil) then
      begin
        Point := VectorMake(Hit, 0);
        if VectorDistance(RayStart, TerrainHit) < VectorDistance(RayStart, Point) then
        begin
          Hit := AffineVectorMake(TerrainHit);
          HitObject := nil;
          Found := False;
        end;
      end;
  Result := Found;
end;
{ @end $73FA38 }

{ @routine $73FC60 TXGameManager_StretchBrushRayTrace }
procedure TXGameManager.StretchBrushRayTrace(Groups: TXStretchGroupCollection);
var
  I: Integer;
  Obj: TXGameObject;
  Hit: TAffineVector;
begin
  if Groups <> nil then
    for I := 0 to Groups.GetGroupsCount - 1 do
      if RayTrace(FStretchRayObjects, AffineVectorMake(Groups.Infos.GetItems(I).Target[0],
        Groups.Infos.GetItems(I).Target[1] + 100, Groups.Infos.GetItems(I).Target[2]), Groups.Infos.GetItems(I).Target, Obj, Hit) then
      begin
        with Groups.Infos.GetItems(I) do
        begin
          WallObject := Obj;
          WallHit := Hit;
          HasWall := True;
          WallHeight := Hit[1];
        end;
      end
      else
        with Groups.Infos.GetItems(I) do
        begin
          WallObject := nil;
          HasWall := False;
        end;
end;
{ @end $73FC60 }

{ @routine $73FD54 TXGameManager_StretchBrushChanged }
procedure TXGameManager.StretchBrushChanged;
var
  Changed: Boolean;
  HitObject: TXGameObject;
  Hit, Left, Right: TAffineVector;
begin
  if not IsGameEventExists(getStretch) or (FPlayer = nil) then Exit;
  Changed := False;
  if FStretchLogic is TXFormationLogicRotate then
  begin
    if GetStretchBrushState = bstProcess then
    begin
      Changed := True;
      with TXFormationLogicRotate(FStretchLogic) do
      begin
        Position := FStretchEvent.StartPosition;
        Direction := VectorSubtract(FStretchEvent.EndPosition, FStretchEvent.StartPosition);
        Process(FStretchGroupCollection, FFindFreePosition);
        if FFindFreePosition then FStretchEvent.StartPosition := Position;
        if FStretchResult = 0 then CancelBrush(True);
      end;
    end;
  end
  else
  begin
    Changed := True;
    if not IsStretchBrushMode then
    begin
      if FStretchLogic = nil then Exit;
      FStretchEvent.StartPosition[0] := FStretchGroupCollection.ClampX(FStretchEvent.StartPosition[0]);
      FStretchEvent.StartPosition[2] := FStretchGroupCollection.ClampZ(FStretchEvent.StartPosition[2]);
      SetVector(FStretchRayStart, TXProject(FProject).FMouseTerrainPosition[0], TXProject(FProject).FMouseTerrainPosition[2], -TXProject(FProject).FMouseTerrainPosition[1]);
      FStretchGameObject := nil;
      if RayTrace(FStretchRayObjects, AffineVectorMake(TXProject(FProject).Camera.GetAbsolutePosition),
        FStretchRayStart, FStretchGameObject, FStretchRayHit) then
      begin
        if FStretchBrushLocked then
        begin
          Left := VectorAdd(FStretchWallStart, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));
          Right := VectorAdd(FStretchWallEnd, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));

          FStretchLogic.Position := ProjectPointOnLine(FStretchRayHit, Left, VectorNormalize(VectorSubtract(Right, Left)));
        end
        else FStretchLogic.Position := FStretchRayHit;
      end
      else
      begin
        if FStretchBrushLocked then
        begin
          Left := VectorAdd(FStretchWallStart, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));
          Right := VectorAdd(FStretchWallEnd, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));

          FStretchLogic.Position := ProjectPointOnLine(FStretchEvent.StartPosition, Left, VectorNormalize(VectorSubtract(Right, Left)));
        end
        else FStretchLogic.Position := FStretchEvent.StartPosition;
      end;
      if FStretchBrushLocked then
      begin
        GetPlayers.FStretchLines.SetCurrentFormation(FStretchLogic);
        GetPlayers.FStretchLines.FWallMode := FStretchBrushLocked;
        GetPlayers.FStretchLines.FStartPoint := FStretchWallStart;
        GetPlayers.FStretchLines.FEndPoint := FStretchWallEnd;
        GetPlayers.FStretchLines.FWallObject := FStretchGameObject;
        GetPlayers.FStretchLines.Process(FStretchGroupCollection);
      end
      else FStretchLogic.Process(FStretchGroupCollection);
      FStretchGroupCollection.CopyToTemporary;
      GetStretchBrush.FTargetMode := FStretchTargetMode;
    end
    else
    begin
      FStretchEvent.StartPosition[0] := FStretchGroupCollection.ClampX(FStretchEvent.StartPosition[0]);
      FStretchEvent.StartPosition[2] := FStretchGroupCollection.ClampZ(FStretchEvent.StartPosition[2]);
      FStretchEvent.EndPosition[0] := FStretchGroupCollection.ClampX(FStretchEvent.EndPosition[0]);
      FStretchEvent.EndPosition[2] := FStretchGroupCollection.ClampZ(FStretchEvent.EndPosition[2]);
      SetVector(FStretchRayEnd, TXProject(FProject).FMouseTerrainPosition[0], TXProject(FProject).FMouseTerrainPosition[2], -TXProject(FProject).FMouseTerrainPosition[1]);
      FStretchGameObject := nil;
      if RayTrace(FStretchRayObjects, AffineVectorMake(TXProject(FProject).Camera.GetAbsolutePosition),
        FStretchRayStart, FStretchGameObject, FStretchRayHit) then
      begin
        if FStretchBrushLocked then
        begin
          Left := VectorAdd(FStretchWallStart, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));
          Right := VectorAdd(FStretchWallEnd, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));

          GetPlayers.FStretchLines.FStartPoint := ProjectPointOnLine(FStretchRayHit, Left, VectorNormalize(VectorSubtract(Right, Left)));
        end
        else GetPlayers.FStretchLines.FStartPoint := FStretchRayHit;
      end
      else
      begin
        if FStretchBrushLocked then
        begin
          Left := VectorAdd(FStretchWallStart, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));
          Right := VectorAdd(FStretchWallEnd, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));

          GetPlayers.FStretchLines.FStartPoint := ProjectPointOnLine(FStretchEvent.StartPosition, Left, VectorNormalize(VectorSubtract(Right, Left)));
        end
        else GetPlayers.FStretchLines.FStartPoint := FStretchEvent.StartPosition;
      end;
      if RayTrace(FStretchRayObjects, AffineVectorMake(TXProject(FProject).Camera.GetAbsolutePosition),
        FStretchRayEnd, HitObject, Hit) then
      begin
        if FStretchBrushLocked then
        begin
          Left := VectorAdd(FStretchWallStart, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));
          Right := VectorAdd(FStretchWallEnd, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));

          GetPlayers.FStretchLines.FEndPoint := ProjectPointOnLine(Hit, Left, VectorNormalize(VectorSubtract(Right, Left)));
        end
        else GetPlayers.FStretchLines.FEndPoint := Hit;
      end
      else
      begin
        if FStretchBrushLocked then
        begin
          Left := VectorAdd(FStretchWallStart, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));
          Right := VectorAdd(FStretchWallEnd, VectorScale(FStretchWallNormal, FStretchBrushLockedOffset));

          GetPlayers.FStretchLines.FEndPoint := ProjectPointOnLine(FStretchEvent.EndPosition, Left, VectorNormalize(VectorSubtract(Right, Left)));
        end
        else GetPlayers.FStretchLines.FEndPoint := FStretchEvent.EndPosition;
      end;
      GetPlayers.FStretchLines.SetCurrentFormation(FStretchLogic);
      GetPlayers.FStretchLines.FWallMode := FStretchBrushLocked;
      GetPlayers.FStretchLines.FWallObject := FStretchGameObject;
      GetPlayers.FStretchLines.Process(FStretchGroupCollection);
      FStretchGroupCollection.CopyToTemporary;
      GetStretchBrush.FTargetMode := False;
    end;
    StretchBrushRayTrace(FStretchGroupCollection);
  end;
  if Changed then GetStretchBrush.SetGroupsInfo(FStretchGroupCollection);
  if not FStretchGroupCollection.Completed and (FStretchGroupCollection.GetGroupsCount = 0) then
    SetStretchBrushState(bstEnd);
end;
{ @end $73FD54 }

{ @routine $7406D0 TXGameManager_GetGuiBaseControl }
function TXGameManager.GetGuiBaseControl: TXBaseControl;
begin
  Result := TXProject(FProject).GetGuiBaseControl;
end;
{ @end $7406D0 }

{ @routine $7406DC TXGameManager_GetTerrain }
function TXGameManager.GetTerrain: TXTerrain;
begin
  if GetRenderTree <> nil then
    Result := GetRenderTree.FTerrain
  else
    Result := nil;
end;
{ @end $7406DC }

{ @routine $740700 TXGameManager_GetSelectionBrush }
function TXGameManager.GetSelectionBrush: TXSelectionBrush;
begin
  if GetRenderTree <> nil then
    Result := GetRenderTree.FSelectionBrush
  else
    Result := nil;
end;
{ @end $740700 }

{ @routine $740724 TXGameManager_GetArrowBrush }
function TXGameManager.GetArrowBrush: TXArrowBrush;
begin
  if GetRenderTree <> nil then
    Result := GetRenderTree.FArrowBrush
  else
    Result := nil;
end;
{ @end $740724 }

{ @routine $740748 TXGameManager_GetRenderTree }
function TXGameManager.GetRenderTree: TXRenderTree;
begin
  Result := TXProject(FProject).RenderTree;
end;
{ @end $740748 }

{ @routine $740754 TXGameManager_GetCameraList }
function TXGameManager.GetCameraList: TXCameraList;
begin
  Result := GetRenderTree.FCameras;
end;
{ @end $740754 }

{ @routine $740768 TXGameManager_SetGUIGameCursor }
procedure TXGameManager.SetGUIGameCursor(Value: TXGameCursor);
begin
  FCommandMode := Value;
end;
{ @end $740768 }

{ @routine $740770 TXGameManager_SetGUICommand }
procedure TXGameManager.SetGUICommand(Value: TXCmd);
begin
  FActiveCommand := Value;
  SetGUIGameCursor(mgcNone);
  ClearGameEvents;
  FCommandTargetObject := nil;
  FCommandTarget.SetAsVector(NullHmgVector);
  if FActiveCommand <> nil then
  begin
    if FActiveCommand.FNeedTargetUnit and FActiveCommand.FNeedTargetStretchLine then
      SetGUIGameCursor(mgcStretchPointOrObject)
    else if FActiveCommand.FNeedTargetStretchLine then
      SetGUIGameCursor(mgcStretch)
    else if FActiveCommand.FNeedTargetUnit and FActiveCommand.FNeedTargetArrowLine then
      SetGUIGameCursor(mgcArrowPointOrObject)
    else if FActiveCommand.FNeedTargetUnit and FActiveCommand.FNeedTargetTerrain then
      SetGUIGameCursor(mgcTargetPointOrObject)
    else if FActiveCommand.FNeedTargetArrowLine then
      SetGUIGameCursor(mgcArrowPoint)
    else if FActiveCommand.FNeedTargetUnit then
      SetGUIGameCursor(mgcTargetObject)
    else if FActiveCommand.FNeedTargetTerrain then
      SetGUIGameCursor(mgcTargetPoint);
    if FCommandMode = mgcNone then
      IncludeGameEvent(getGUICommandExecute);
  end;
end;
{ @end $740770 }

{ @routine $74085C TXGameManager_SetGUICommandTargetPosition }
procedure TXGameManager.SetGUICommandTargetPosition(Value: TOSWCoordinates);
begin
  FCommandTarget.Assign(Value);
end;
{ @end $74085C }

{ @routine $740868 TXGameManager_GetPlayers }
function TXGameManager.GetPlayers: TXPlayers;
begin
  if FProject <> nil then
    Result := TXProject(FProject).FPlayers
  else
    Result := nil;
end;
{ @end $740868 }

{ @routine $740878 TXGameManager_SetPlayer }
procedure TXGameManager.SetPlayer(Value: TXPlayer);
begin
  Reset;
  FPlayer := Value;
  if Value <> nil then FPlayer.SetControlMode(cmPlayer);
  if (FStretchGroupCollection = nil) or (FStretchGroupCollection.Owner <> FPlayer) then
  begin
    FStretchGroupCollection.Free;
    FStretchGroupCollection := TXStretchGroupCollection.Create(FPlayer);
    FStretchGroupCollection.FUsePlayerBounds := True;
  end;
  TXProject(FProject).Camera.FBoundaryPlayer := Value;
end;
{ @end $740878 }

{ @routine $7408E4 TXGameManager_SetDirectPlayer }
procedure TXGameManager.SetDirectPlayer(Player: TXPlayer);
begin
  FPlayer := Player;
  if (FStretchGroupCollection = nil) or (FStretchGroupCollection.Owner <> FPlayer) then
  begin
    FStretchGroupCollection.Free;
    FStretchGroupCollection := TXStretchGroupCollection.Create(FPlayer);
    FStretchGroupCollection.FUsePlayerBounds := True;
  end;
  TXProject(FProject).Camera.FBoundaryPlayer := Player;
end;
{ @end $7408E4 }

{ @routine $74093C TXGameManager_GetGroups }
function TXGameManager.GetGroups: TXGroups;
begin
  if FPlayer <> nil then Result := TXGroups(FPlayer.FGroups)
  else Result := nil;
end;
{ @end $74093C }

{ @routine $740950 TXGameManager_Create }
constructor TXGameManager.Create(AProject: TObject);
begin
  FGameVars.MouseDistanceSpeed := 1;
  FGameVars.MouseRotateFactor := 0.5;
  FProject := AProject;
  FSelectionCommands := TPersistentObjectList.Create;
  FPickedObjects := TXPickedGameObjects.Create(FProject);
  FCommands := TXCmds.Create;
  FCommandTarget := TOSWCoordinates.Create(nil);
  FPlayer := nil;
  FAllowSelectDecals := False;
  FRestrictSelection := True;
  FStretchGroupCollection := nil;
  FVisibleStretchBrushRender := True;
  FStretchPreview := False;
  FStretchRayObjects := TPersistentObjectList.Create;
  FStretchRayObjects.ReleaseStorageOnClear := False;
  FSelectionRebuildGUICommands := True;
  Reset;
  FPickedObjects.FNotifySelection := True;
end;
{ @end $740950 }

{ @routine $740A48 TXGameManager_Destroy }
destructor TXGameManager.Destroy;
begin
  FSelectionCommands.Destroy;
  FPickedObjects.Destroy;
  FCommands.Destroy;
  FCommandTarget.Destroy;
  FStretchGroupCollection.Free;
  FStretchRayObjects.Free;
  inherited Destroy;
end;
{ @end $740A48 }

{ @routine $740AB8 TXGameManager_DoProgress }
procedure TXGameManager.DoProgress(Sender: TObject; const DeltaTime, NewTime: Double);
var
  Candidates: TPersistentObjectList;
  Target: TXGameObject;
  Command: TXCmd;
  I, CursorIndex: Integer;
  Camera: TXCamera;
  Control: TOSWBaseGuiControl;
begin
  if not GetGuiBaseControl.GetProgressControlThread and TOSWKeyboard.UpdateKeysUpState then GetGuiBaseControl.ProgressShortcuts;
  with TXProject(FProject) do
    if FMouseDownPending and FMouseUpPending then
    begin
      if getArrow in FPendingEvents then SetArrowBrushState(bstEnd);
      if getStretch in FPendingEvents then SetStretchBrushState(bstEnd);
    end;
  TXProject(FProject).WasMouseDown := False;
  TXProject(FProject).WasMouseUp := False;
  if IsGameEventExists(getPick) then
  begin
    if FPickMode = spmNone then FSelectionEvent.State := bstEnd;
    case FSelectionEvent.State of
      bstStart:
        begin
          GetSelectionBrush.SetVisible(True);
          GetSelectionBrush.OnGetHeight := GetSelectionBrushHeight;
          SelectionBrushChanged;
          FSelectionEvent.State := bstProcess;
          SelectionBrushChanged;
        end;
      bstProcess:
        begin
          SelectionBrushChanged;
          if (FPickMode = spmRunTime) or (FPickMode = spmAdd) or (FPickMode = spmRemove) then
          begin
            SelectionBrushPickObjects;
            GetGuiBaseControl.DoOnProcessSelection(FPickedTarget);
          end;
        end;
      bstEnd:
        begin
          FSelectionEvent.State := bstNone;
          SelectionBrushChanged;
          SelectionBrushPickObjects;
          GetGuiBaseControl.DoOnProcessSelection(FPickedTarget);
        end;
    end;
    if FSelectionEvent.State = bstNone then CancelSelection(False);
  end;
  if IsGameEventExists(getArrow) then
  begin
    case FArrowEvent.State of
      bstStart:
        begin
          GetArrowBrush.SetVisible(True);
          GetArrowBrush.FOnGetHeight := GetSelectionBrushHeight;
          ArrowBrushChanged;
          FArrowEvent.State := bstProcess;
        end;
      bstProcess: ArrowBrushChanged;
      bstEnd:
        begin
          FArrowEvent.State := bstNone;
          ArrowBrushChanged;
          if (FActiveCommand <> nil) and FActiveCommand.FNeedTargetArrowLine then
          begin
            SetObjectsTargetPosition(FPickedObjects.FItems, FCommandTarget.AsAffineVector);
            for I := FPickedObjects.CountOfPickedObjects - 1 downto 0 do
              if FPickedObjects.GetPickedObject(I) is TXGameObject then
                TXGameObject(FPickedObjects.GetPickedObject(I)).SetStateTargetAngle(GetArrowBrush.GetAngle)
              else if FPickedObjects.GetPickedObject(I) is TXGroup then
                TXGroup(FPickedObjects.GetPickedObject(I)).SetStateTargetAngle(GetArrowBrush.GetAngle);
            IncludeGameEvent(getGUICommandExecute);
          end
          else FActiveCommand := nil;
        end;
    end;
    if FArrowEvent.State = bstNone then CancelBrush(False);
  end;
  if IsGameEventExists(getStretch) then
  begin
    case FStretchEvent.State of
      bstStart: ProcessBrushStateStart;
      bstProcess:
        begin
          FStretchGroupCollection.CopyFromTemporary;
          GetStretchBrush.SetGroupsInfo(FStretchGroupCollection);
          if TXProject(FProject).FMouseMoved then StretchBrushChanged;
        end;
      bstEnd:
        begin
          FStretchEvent.State := bstNone;
          if TXProject(FProject).FMouseMoved then StretchBrushChanged;
          if FStretchPreview then
          begin
            FStretchGroupCollection.CopyFromTemporary;
            if (FActiveCommand <> nil) and FActiveCommand.FNeedTargetStretchLine then
            begin
              if FStretchGroupCollection.Completed then
              begin
                for I := FStretchGroupCollection.GetGroupsCount - 1 downto 0 do
                  TXGroup(FStretchGroupCollection.GetGroupByIndex(I)).ApplyStretchBrush;
                IncludeGameEvent(getGUICommandExecute);
              end
              else FActiveCommand := nil;
            end;
          end
          else FActiveCommand := nil;
          FStretchBrushLocked := False;
          FStretchPreview := False;
        end;
    end;
    if FStretchEvent.State = bstNone then CancelBrush(False);
  end;
  if IsGameEventExists(getGUIPickObject) then
  begin
    if GUICommand <> nil then
      if GUICommand.NeedTargetUnit then
      begin
        Candidates := TPersistentObjectList.Create;
        FPickedObjects.GetObjectsInPoint(FCommandTarget.FCoords[0], FCommandTarget.FCoords[2], Candidates);
        FCommandTargetObject := nil;
        for I := 0 to Candidates.Count - 1 do
          if TObject(Candidates.Get(I)) is TXGameObject then
          begin
            Target := TXGameObject(Candidates.Get(I));
            if FActiveCommand.IsValidTargetObject(Target) then
            begin
              if Assigned(Target.FGroup) then FCommandTargetObject := Target.FGroup
              else FCommandTargetObject := Target;
              Break;
            end;
          end;
        if FCommandTargetObject <> nil then IncludeGameEvent(getGUICommandExecute);
        Candidates.Destroy;
      end;
    ExcludeGameEvent(getGUIPickObject);
  end;
  if IsGameEventExists(getGUIPickPoint) then
  begin
    if GUICommand <> nil then
      if GUICommand.NeedTargetTerrain then IncludeGameEvent(getGUICommandExecute);
    ExcludeGameEvent(getGUIPickPoint);
  end;
  if IsGameEventExists(getGUICommandExecute) then
  begin
    Command := GUICommand;
    FActiveCommand := nil;
    ExcludeGameEvent(getGUICommandExecute);
    if Assigned(Command) then
      if GetGuiBaseControl.DoBeforeCommandExecute(Command) then
      begin
        if Command.FStateName <> '' then
          for I := 0 to FPickedObjects.CountOfPickedObjects - 1 do
            if FPickedObjects.GetPickedObject(I) is TXGameObject then
            begin
              if Command.FStateRun then TXGameObject(FPickedObjects.GetPickedObject(I)).ExecuteState(Command.FStateName)
              else TXGameObject(FPickedObjects.GetPickedObject(I)).SwitchToState(Command.FStateName);
            end
            else if FPickedObjects.GetPickedObject(I) is TXGroup then
            begin
              if Command.FStateRun then TXGroup(FPickedObjects.GetPickedObject(I)).ExecuteState(Command.FStateName)
              else TXGroup(FPickedObjects.GetPickedObject(I)).SwitchToState(Command.FStateName);
            end;
        GetGuiBaseControl.DoAfterCommandExecute(Command);
      end;
  end;
  Camera := TXProject(FProject).Camera;
  if IsGameEventExists(getCameraPosition) then
  begin
    Camera.SetTargetX(FEventPoint[0]);
    Camera.SetTargetY(FEventPoint[2]);
    ExcludeGameEvent(getCameraPosition);
  end;
  if IsGameEventExists(getCameraDistance) then
  begin
    Camera.SetElasticCameraDist(FEventDistance);
    ExcludeGameEvent(getCameraDistance);
    GetGuiBaseControl.DoOnCameraDistance;
  end;
  if IsGameEventExists(getCameraRotate) then
  begin
    if not Camera.FFreeRotation then Camera.MoveCameraAround(FEventOffsetX * FGameVars.MouseRotateFactor)
    else if not Camera.FMoveToTarget and not Camera.FTransitionActive and not Camera.FMoveToMarkObject
      and not Camera.FTurnToMarkObject and not Camera.FTracking then
      Camera.MoveFreeRotationAroundTarget(-FEventOffsetY * 0.5, FEventOffsetX * 0.5);
    ExcludeGameEvent(getCameraRotate);
    GetGuiBaseControl.DoOnCameraRotate;
  end;
  Control := TOSWBaseGuiControl(GetGuiBaseControl.ElementUnderMouse);
  if (Control <> nil) and (Control.FCursorByIndex >= 0) then CursorIndex := Control.FCursorByIndex
  else CursorIndex := GetGuiBaseControl.FCursorByIndex;
  if CursorIndex = 0 then CursorIndex := GetGuiBaseControl.FDefaultCursorIndex;
  TXCursorLayer(TXProject(FProject).GetCursorLayer).SetCursor(CursorIndex);
end;
{ @end $740AB8 }

{ @routine $741258 TXGameManager_Reset }
procedure TXGameManager.Reset;
begin
  ClearGameEvents;
  FSelectionDepth := 0;
  FSelectionChanged := False;
  FSelectionEvent.StartX := 0;
  FSelectionEvent.StartY := 0;
  FSelectionEvent.EndX := 0;
  FSelectionEvent.EndY := 0;
  FSelectionEvent.StartGround := NullVector;
  FSelectionEvent.EndGround := NullVector;
  FSelectionEvent.State := bstNone;
  if GetSelectionBrush <> nil then
    GetSelectionBrush.Reset;
  SetVector(FArrowEvent.StartPosition, NullVector);
  SetVector(FArrowEvent.EndPosition, NullVector);
  FArrowEvent.State := bstNone;
  ArrowBrushChanged;
  FStretchEvent.State := bstNone;
  FEventPoint := NullVector;
  FEventDistance := 0;
  FEventOffsetX := 0;
  FEventOffsetY := 0;
  FPickedObjects.Reset;
  FCommands.Clear;
  GetGuiBaseControl.ClearElements;
  SetGUICommand(nil);
  FCommandMode := mgcNone;
  FCameraControlMode := ccmRTS;
  FControlMouseWheelRotate := True;
  FControlMouseWheelDistance := True;
  FMouseState := gmmsNone;
  if (FStretchGroupCollection = nil) or (FStretchGroupCollection.Owner <> FPlayer) then
  begin
    FStretchGroupCollection.Free;
    FStretchGroupCollection := TXStretchGroupCollection.Create(FPlayer);
    FStretchGroupCollection.FUsePlayerBounds := True;
  end;
  FStretchBrushLocked := False;
  FStretchGameObject := nil;
end;
{ @end $741258 }

{ @routine $7413D0 TXGameManager_GetSelectionBrushState }
function TXGameManager.GetSelectionBrushState: TXBrushStateType;
begin
  Result := FSelectionEvent.State;
end;
{ @end $7413D0 }

{ @routine $7413D4 TXGameManager_SetSelectionBrushState }
procedure TXGameManager.SetSelectionBrushState(const Value: TXBrushStateType);
begin
  FSelectionEvent.State := Value;
  if FSelectionEvent.State <> bstEnd then IncludeGameEvent(getPick);
end;
{ @end $7413D4 }

{ @routine $7413E8 TXGameManager_SetSelectionBrushMouse1 }
procedure TXGameManager.SetSelectionBrushMouse1;
begin
  with TXProject(FProject) do
  begin
    FSelectionEvent.StartX := FMouseX;
    FSelectionEvent.StartY := FMouseY;
  end;
  if not FRestrictSelection then
    FSelectionEvent.StartGround := TXProject(FProject).PixelRayToWorld(FSelectionEvent.StartX, FSelectionEvent.StartY);
end;
{ @end $7413E8 }

{ @routine $741438 TXGameManager_SetSelectionBrushMouse2 }
procedure TXGameManager.SetSelectionBrushMouse2;
var
  Owner: TXProject;
begin
  Owner := TXProject(FProject);
  FSelectionEvent.EndX := Owner.FMouseX;
  FSelectionEvent.EndY := Owner.FMouseY;
  if not FRestrictSelection then
    FSelectionEvent.EndGround := Owner.PixelRayToWorld(Owner.FMouseX, Owner.FMouseY);
end;
{ @end $741438 }

{ @routine $74148C TXGameManager_GetArrowBrushState }
function TXGameManager.GetArrowBrushState: TXBrushStateType;
begin
  Result := FArrowEvent.State;
end;
{ @end $74148C }

{ @routine $741494 TXGameManager_SetArrowBrushState }
procedure TXGameManager.SetArrowBrushState(const Value: TXBrushStateType);
begin
  FArrowEvent.State := Value;
  if FArrowEvent.State <> bstNone then IncludeGameEvent(getArrow);
end;
{ @end $741494 }

{ @routine $7414A8 TXGameManager_SetArrowBrushStartPosition }
procedure TXGameManager.SetArrowBrushStartPosition(const PlanePosition: TAffineVector);
begin
  SetVector(FArrowEvent.StartPosition, PlanePosition[0], 0, -PlanePosition[1]);
  FCommandTarget.SetAsAffineVector(FArrowEvent.StartPosition);
end;
{ @end $7414A8 }

{ @routine $7414D4 TXGameManager_SetArrowBrushEndPosition }
procedure TXGameManager.SetArrowBrushEndPosition(const PlanePosition: TAffineVector);
begin
  SetVector(FArrowEvent.EndPosition, PlanePosition[0], 0, -PlanePosition[1]);
end;
{ @end $7414D4 }

function TXGameManager.GetArrowStartPosition: TAffineVector;
begin
  Result := FArrowEvent.StartPosition;
end;

function TXGameManager.GetArrowEndPosition: TAffineVector;
begin
  Result := FArrowEvent.EndPosition;
end;

procedure TXGameManager.SetCameraPosition(Value: TAffineVector);
begin
  IncludeGameEvent(getCameraPosition);
  SetVector(FEventPoint, Value);
end;

{ @routine $7414F0 TXGameManager_SetCameraDistance }
procedure TXGameManager.SetCameraDistance(const dist: Single);
begin
  IncludeGameEvent(getCameraDistance);
  FEventDistance := dist;
end;
{ @end $7414F0 }

{ @routine $741510 TXGameManager_SetCameraRotate }
procedure TXGameManager.SetCameraRotate(X, Y: Single);
begin
  IncludeGameEvent(getCameraRotate);
  FEventOffsetX := X;
  FEventOffsetY := Y;
end;
{ @end $741510 }

{ @routine $741538 TXGameManager_IncludeGameEvent }
procedure TXGameManager.IncludeGameEvent(Value: TXGameEvent);
begin
  if not (Value in FPendingEvents) then Include(FPendingEvents, Value);
end;
{ @end $741538 }

{ @routine $74155C TXGameManager_ExcludeGameEvent }
procedure TXGameManager.ExcludeGameEvent(Value: TXGameEvent);
begin
  Exclude(FPendingEvents, Value);
end;
{ @end $74155C }

{ @routine $741574 TXGameManager_ClearGameEvents }
procedure TXGameManager.ClearGameEvents;
begin
  FPendingEvents := [];
  FArrowEvent.State := bstNone;
  FStretchEvent.State := bstNone;
  FSelectionEvent.State := bstNone;
  FStretchPending := False;
end;
{ @end $741574 }

{ @routine $7415A0 TXGameManager_IsGameEventExists }
function TXGameManager.IsGameEventExists(Value: TXGameEvent): Boolean;
begin
  if Value in FPendingEvents then
    Result := True
  else
    Result := False;
end;
{ @end $7415A0 }

{ @routine $7415B4 TXGameManager_MouseMove }
procedure TXGameManager.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  Button: TMouseButton;
begin
  FMouseShift := Shift;
  if not ((FRestrictSelection and IsGameEventExists(getPick)) or IsGameEventExists(getStretch) or IsGameEventExists(getArrow)) then
  begin
    if FMouseState = gmmsMiniMap then
    begin
      if GetGuiBaseControl.IsMiniMapUnderPoint(X, Y) and ([ssLeft, ssRight, ssMiddle] * Shift <> []) then
      begin
        if ssLeft in Shift then Button := mbLeft
        else if ssRight in Shift then Button := mbRight
        else Button := mbMiddle;
        GetGuiBaseControl.DoOnPressMiniMap(0, Button, Shift,
          OSWGeometry.Round(GetGuiBaseControl.FMiniMap.MouseXToTerrainX(X)), OSWGeometry.Round(GetGuiBaseControl.FMiniMap.MouseYToTerrainY(Y)));
      end;
      Exit;
    end
    else
    begin
      GetGuiBaseControl.MouseMove(Sender, Shift, X, Y);
      if GetGuiBaseControl.ElementUnderMouse <> nil then Exit;
    end;
  end
  else
  begin
    if (GetGuiBaseControl.FCameraControl <> nil) and GetGuiBaseControl.FCameraControl.FVisible then
      GetGuiBaseControl.FCameraControl.MouseMove(Sender, Shift, X, Y);
    GetGuiBaseControl.DoOnMouseMove;
  end;
  if (ssMiddle in Shift) and (FCameraControlMode = ccmRTS) and FControlMouseWheelRotate then
    SetCameraRotate(TXProject(FProject).FMouseScreenDeltaX, TXProject(FProject).FMouseScreenDeltaY);
  if GetStretchBrushState <> bstNone then
    SetStretchBrushEndPosition(TXProject(FProject).FMouseTerrainPosition, TXProject(FProject).FMouseX, TXProject(FProject).FMouseY);
  if GetArrowBrushState <> bstNone then SetArrowBrushEndPosition(TXProject(FProject).FMouseTerrainPosition);
  if GetSelectionBrushState <> bstNone then SetSelectionBrushMouse2;
end;
{ @end $7415B4 }

{ @routine $7417E4 TXGameManager_MouseDown }
procedure TXGameManager.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FMouseShift := Shift;
  GetGuiBaseControl.MouseDown(Sender, Button, Shift, X, Y);
  if GetGuiBaseControl.ElementUnderMouse <> nil then FMouseState := gmmsGui
  else if GetGuiBaseControl.IsMiniMapUnderPoint(X, Y) then
  begin
    FMouseState := gmmsMiniMap;
    GetGuiBaseControl.DoOnPressMiniMap(-1, Button, Shift,
      OSWGeometry.Round(GetGuiBaseControl.FMiniMap.MouseXToTerrainX(X)), OSWGeometry.Round(GetGuiBaseControl.FMiniMap.MouseYToTerrainY(Y)));
  end
  else
  begin
    FMouseState := gmmsShortCut;
    case Button of
      mbLeft: TOSWKeyboard.KeyDown(VK_LBUTTON);
      mbRight: TOSWKeyboard.KeyDown(VK_RBUTTON);
      mbMiddle: TOSWKeyboard.KeyDown(VK_MBUTTON);
    end;
    GetGuiBaseControl.ProgressShortcuts;
  end;
  MouseMove(Sender, Shift, X, Y);
end;
{ @end $7417E4 }

{ @routine $74191C TXGameManager_MouseUp }
procedure TXGameManager.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FMouseShift := Shift;
  GetGuiBaseControl.MouseUp(Sender, Button, Shift, X, Y);
  if Button = mbRight then
    case FCommandMode of
      mgcArrowPoint, mgcArrowPointOrObjectClick:
        begin
          SetArrowBrushEndPosition(TXProject(FProject).FMouseTerrainPosition);
          SetArrowBrushState(bstEnd);
          if FCommandMode = mgcArrowPointOrObjectClick then
          begin
            IncludeGameEvent(getGUIPickObject);
            FCommandMode := mgcNone;
          end;
        end;
      mgcStretch, mgcStretchPointOrObjectClick:
        begin
          SetStretchBrushEndPosition(TXProject(FProject).FMouseTerrainPosition, TXProject(FProject).FMouseX, TXProject(FProject).FMouseY);
          if FStretchEvent.State = bstStart then ProcessBrushStateStart;
          SetStretchBrushState(bstEnd);
          if FCommandMode = mgcStretchPointOrObjectClick then FCommandMode := mgcNone;
        end;
      mgcTargetPointClick:
        begin
          IncludeGameEvent(getGUIPickPoint);
          FCommandMode := mgcNone;
        end;
      mgcTargetObjectClick:
        begin
          IncludeGameEvent(getGUIPickObject);
          FCommandMode := mgcNone;
        end;
      mgcTargetPointOrObjectClick:
        begin
          IncludeGameEvent(getGUIPickPoint);
          IncludeGameEvent(getGUIPickObject);
          FCommandMode := mgcNone;
        end;
    end
  else if (Button = mbLeft) and (GetSelectionBrushState <> bstNone) then SetSelectionBrushState(bstEnd);
  MouseMove(Sender, Shift, X, Y);
  if FMouseState = gmmsShortCut then
  begin
    case Button of
      mbLeft: TOSWKeyboard.KeyUp(VK_LBUTTON);
      mbRight: TOSWKeyboard.KeyUp(VK_RBUTTON);
      mbMiddle: TOSWKeyboard.KeyUp(VK_MBUTTON);
    end;
    GetGuiBaseControl.ProgressShortcuts;
  end
  else if FMouseState = gmmsMiniMap then
    GetGuiBaseControl.DoOnPressMiniMap(1, Button, Shift,
      OSWGeometry.Round(GetGuiBaseControl.FMiniMap.MouseXToTerrainX(X)), OSWGeometry.Round(GetGuiBaseControl.FMiniMap.MouseYToTerrainY(Y)));
  FMouseState := gmmsNone;
end;
{ @end $74191C }

{ @routine $741B50 TXGameManager_MouseWheel }
procedure TXGameManager.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  GetGuiBaseControl.MouseWheel(Sender, Shift, WheelDelta, MousePos);
  if (FCameraControlMode = ccmRTS) and FControlMouseWheelDistance then
    if WheelDelta > 0 then
      SetCameraDistance(TXProject(FProject).Camera.FElasticDistance - FGameVars.MouseDistanceSpeed)
    else
      SetCameraDistance(TXProject(FProject).Camera.FElasticDistance + FGameVars.MouseDistanceSpeed);
end;
{ @end $741B50 }

{ @routine $741BE8 TXGameManager_MouseWheelUp }
procedure TXGameManager.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;
{ @end $741BE8 }

{ @routine $741C00 TXGameManager_MouseWheelDown }
procedure TXGameManager.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
end;
{ @end $741C00 }

{ @routine $741C18 TXGameManager_KeyDown }
procedure TXGameManager.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  TOSWKeyboard.KeyDown(Key);
  GetGuiBaseControl.ProgressKeyDown(Key, Shift);
  GetGuiBaseControl.ProgressShortcuts;
end;
{ @end $741C18 }

{ @routine $741C54 TXGameManager_KeyUp }
procedure TXGameManager.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  TOSWKeyboard.KeyUp(Key);
  GetGuiBaseControl.ProgressKeyUp(Key, Shift);
  GetGuiBaseControl.ProgressShortcuts;
end;
{ @end $741C54 }

{ @routine $741C90 TXGameManager_BuildGUI }
procedure TXGameManager.BuildGUI;
var
  I: Integer;
  Group: TXGroup;
  Obj: TXGameObject;
  Button: TXButton;
  Command: TXCmd;
  Changed: Boolean;
  Child: TOSWBaseSceneObject;
  Commands: TXCmds;
begin
  FSelectionChanged := True;
  if (FProject = nil) or (TXProject(FProject).GetScene = nil) or
    (GetGuiBaseControl = nil) or FStretchPending or
    ((FSelectionDepth > 0) and (FPickMode <> spmRunTime)) then Exit;
  TXProject(FProject).GetScene.BeginLock;
  if FSelectionRebuildGUICommands then
  begin
    if FPickedObjects.CountOfPickedObjects > 0 then
    begin
      Commands := TXCmds.Create;
      for I := 0 to FPickedObjects.CountOfPickedObjects - 1 do
        if FPickedObjects.GetPickedObject(I) is TXGroup then
        begin
          Group := TXGroup(FPickedObjects.GetPickedObject(I));
          Commands.AddUniqueCmd(Group.FCmds);
        end
        else if FPickedObjects.GetPickedObject(I) is TXGameObject then
        begin
          Obj := TXGameObject(FPickedObjects.GetPickedObject(I));
          if Obj.GetCmds <> nil then Commands.AddUniqueCmd(Obj.GetCmds);
        end;
      Changed := False;
      if Commands.Count = FCommands.Count then
      begin
        for I := 0 to Commands.Count - 1 do
          if not Commands.ExistsCmd(FCommands.GetItems(I)) then
          begin
            Changed := True;
            Break;
          end;
      end
      else Changed := True;
      if Changed then
        with GetGuiBaseControl do
        begin
          FCommands.Assign(Commands);
          FSelectionCommands.Clear;
          for I := FTopLayer.GetCount - 1 downto 0 do
          begin
            Child := FTopLayer.Get(I);
            if Child is TXButton then
            begin
              TXButton(Child).Visible := False;
              Child.Tag := 0;
              TXButton(Child).FName := '';
              FSelectionCommands.Push(Child);
            end;
          end;
          for I := 0 to FCommands.Count - 1 do
          begin
            Command := FCommands.GetItems(I);
            if Command.FVisible then
            begin
              Button := TXButton(FSelectionCommands.Pop);
              if Button = nil then Button := AddNewElementParent('', '', 0, FTopLayer);
              SetupCmdElement(Button, Command);
              Button.FOnClick := OnClickCmd;
              Button.Visible := True;
              Button.Tag := PtrInt(Command);
            end;
          end;
        end;
      Commands.Destroy;
    end
    else
    begin
      FCommands.Clear;
      with GetGuiBaseControl do
        for I := FTopLayer.GetCount - 1 downto 0 do
        begin
          Child := FTopLayer.Get(I);
          if Child is TXButton then
          begin
            TXButton(Child).Visible := False;
            Child.Tag := 0;
            TXButton(Child).FName := '';
          end;
        end;
    end;
  end;
  if FSelectionDepth = 0 then
  begin
    if FSelectionChanged then GetGuiBaseControl.DoEndSelection;
    FSelectionChanged := False;
  end;
  TXProject(FProject).GetScene.EndLock;
end;
{ @end $741C90 }

{ @routine $742010 TXGameManager_OnClickCmd }
procedure TXGameManager.OnClickCmd(Sender: TObject);
var
  Command: TXCmd;
begin
  TXProject(FProject).GetScene.BeginLock;
  if Sender is TXButton then
  begin
    Command := TXCmd(PtrInt(TXButton(Sender).Tag));
    if Command is TXCmd then SetGUICommand(Command);
  end;
  TXProject(FProject).GetScene.EndLock;
end;
{ @end $742010 }

{ @routine $742054 TXGameManager_LoadFromIniStruct }
procedure TXGameManager.LoadFromIniStruct(Node: TOSWParserStruct);
begin
  FGameVars.MouseDistanceSpeed := 1;
  FGameVars.MouseRotateFactor := 0.5;
end;
{ @end $742054 }

{ @routine $74206C TXGameManager_SaveToIniStruct }
procedure TXGameManager.SaveToIniStruct(Node: TOSWParserStruct);
begin
end;
{ @end $74206C }

{ @routine $742070 TXGameManager_GetStretchBrush }
function TXGameManager.GetStretchBrush: TXStretchBrush;
begin
  if GetRenderTree <> nil then
    Result := GetRenderTree.FStretchBrush
  else
    Result := nil;
end;
{ @end $742070 }

{ @routine $742094 TXGameManager_GetStretchBrushState }
function TXGameManager.GetStretchBrushState: TXBrushStateType;
begin
  Result := FStretchEvent.State;
end;
{ @end $742094 }

function TXGameManager.GetStretchEndPosition: TAffineVector;
begin
  Result := FStretchEvent.StartPosition;
end;

function TXGameManager.GetStretchStartPosition: TAffineVector;
begin
  Result := FStretchEvent.EndPosition;
end;

{ @routine $74209C TXGameManager_SetStretchBrushEndPosition }
procedure TXGameManager.SetStretchBrushEndPosition(const PlanePosition: TAffineVector; X, Y: Integer);
begin
  SetVector(FStretchEvent.EndPosition, PlanePosition[0], 0, -PlanePosition[1]);
  FStretchEvent.EndX := X;
  FStretchEvent.EndY := Y;
end;
{ @end $74209C }

{ @routine $7420D8 TXGameManager_SetStretchBrushStartPosition }
procedure TXGameManager.SetStretchBrushStartPosition(const PlanePosition: TAffineVector; X, Y: Integer);
var
  MousePoint: TVector;
  StartPoint: TAffineVector;
  Objects: TPersistentObjectList;
begin
  Objects := TPersistentObjectList.Create;
  TXProject(FProject).RayCastMouseRay(MousePoint);
  TXProject(FProject).GetSpacePartition.GetPickedObjectsInRay(Objects,
    AffineVectorMake(TXProject(FProject).Camera.GetAbsolutePosition), AffineVectorMake(MousePoint));
  TXProject(FProject).GetSpacePartition.SortPickedObjectsByDistance(Objects,
    AffineVectorMake(TXProject(FProject).Camera.GetAbsolutePosition));
  if not FStretchLogic.RayCastGameObjects or (Objects.Count = 0) then
    SetVector(FStretchEvent.StartPosition, MousePoint[0], 0, MousePoint[2])
  else
  begin
    if TObject(Objects.Get(0)) is TXGameObject then
      StartPoint := AffineVectorMake(TXGameObject(Objects.Get(0)).GetAbsolutePosition)
    else StartPoint := AffineVectorMake(MousePoint);
    SetVector(FStretchEvent.StartPosition, StartPoint[0], 0, StartPoint[2]);
  end;
  RayTrace(FStretchRayObjects, AffineVectorMake(TXProject(FProject).Camera.GetAbsolutePosition),
    AffineVectorMake(TXProject(FProject).FMouseTerrainPosition[0], TXProject(FProject).FMouseTerrainPosition[2], -TXProject(FProject).FMouseTerrainPosition[1]),
    FStretchGameObject, FStretchRayHit);
  FCommandTarget.AsAffineVector := FStretchEvent.StartPosition;
  FStretchEvent.StartX := X;
  FStretchEvent.StartY := Y;
  if not FRestrictSelection then FStretchEvent.StartGround := TXProject(FProject).PixelRayToWorld(X, Y);
  Objects.Destroy;
end;
{ @end $7420D8 }

{ @routine $7422B8 TXGameManager_SetStretchBrushState }
procedure TXGameManager.SetStretchBrushState(const Mode: TXBrushStateType);
begin
  FStretchEvent.State := Mode;
  if FStretchEvent.State <> bstNone then IncludeGameEvent(getStretch);
end;
{ @end $7422B8 }

{ @routine $7422CC TXGameManager_OnShutdownManager }
procedure TXGameManager.OnShutdownManager;
begin
end;
{ @end $7422CC }

{ @routine $7422D0 TXGameManager_OnStartManager }
procedure TXGameManager.OnStartManager;
var
  Bounds: TXCameraRestrictInfo;
  Camera: TXCamera;
  I: Integer;
begin
  FVisibleStretchBrushRender := True;
  TOSWKeyboard.ClearKeys;
  GetGuiBaseControl.UnregisterAllShortcuts;
  FStretchLogic := GetPlayers.Point;
  FPickMode := spmNone;
  Camera := TXProject(FProject).Camera;
  if Camera <> nil then
  begin
    Camera.SetElasticTargetObject(nil);
    Bounds := Camera.FRestrictInfo;
    Bounds.MinX := -(TXProject(FProject).GetTerrain.Width / 2.0 - 1);
    Bounds.MaxX := TXProject(FProject).GetTerrain.Width / 2.0 - 1;
    Bounds.MinZ := -(TXProject(FProject).GetTerrain.Height / 2.0 - 1);
    Bounds.MaxZ := TXProject(FProject).GetTerrain.Height / 2.0 - 1;
    Camera.SetRestrictInfo(Bounds);
    Camera.SetAllowElasticMode(True);
  end;
  if (FStretchGroupCollection = nil) or (FStretchGroupCollection.Owner <> FPlayer) then
  begin
    FStretchGroupCollection.Free;
    FStretchGroupCollection := TXStretchGroupCollection.Create(FPlayer);
    FStretchGroupCollection.FUsePlayerBounds := True;
  end;
  FStretchPending := True;
  if FPlayer <> nil then
    for I := 0 to FPlayer.FGroups.Count - 1 do
      if TXGroups(FPlayer.FGroups).GetItems(I).FPicked then
        FPickedObjects.PickObject(TXGroups(FPlayer.FGroups).GetItems(I));
  FStretchPending := False;
  BuildGUI;
  TXProject(FProject).Camera.FBoundaryPlayer := FPlayer;
  with TXProject(FProject).Camera do
  begin
    FDynamicFocalLength := True;
    FDynamicDOF := True;
    if FBounded then PrepareBoundedMode;
  end;
end;
{ @end $7422D0 }

{ @routine $7424B8 TXGameManager_GetIsMouseNavigationMode }
function TXGameManager.GetIsMouseNavigationMode: Boolean;
begin
  Result := IsGameEventExists(getCameraRotate);
end;
{ @end $7424B8 }

{ @routine $7424C0 TXGameManager_SetCameraControlMode }
procedure TXGameManager.SetCameraControlMode(Value: TXCameraControlMode);
begin
  FCameraControlMode := Value;
  TXProject(FProject).Camera.SetAllowElasticMode(Value = ccmRTS);
  with TXProject(FProject).Camera do
    FDisableAutoHeight := not FAllowElasticMode;
end;
{ @end $7424C0 }

{ @routine $7424FC TXGameManager_SetFormationSLogic }
procedure TXGameManager.SetFormationSLogic(Logic: TXFormationLogicBase);
begin
  if Logic = nil then Logic := GetPlayers.Point;
  FStretchLogic := Logic;
end;
{ @end $7424FC }

{ @routine $742518 TXGameManager_StartSelection }
procedure TXGameManager.StartSelection(Mode: TXSelectionPickingMode);
begin
  if not IsGameEventExists(getPick) then
  begin
    CancelBrush(True);
    if Mode <> spmNone then
    begin
      SetGUICommand(nil);
      BeginSelection;
      FPickMode := Mode;
      SetSelectionBrushState(bstStart);
      SetSelectionBrushMouse1;
      with TXProject(FProject).FMouseDownPosition do
      begin
        FSelectionEvent.StartX := X;
        FSelectionEvent.StartY := Y;
        FSelectionEvent.EndX := X;
        FSelectionEvent.EndY := Y;
        if not FRestrictSelection then
        begin
          FSelectionEvent.StartGround := TXProject(FProject).PixelRayToWorld(X, Y);
          FSelectionEvent.EndGround := TXProject(FProject).PixelRayToWorld(X, Y);
        end;
      end;
    end;
  end;
end;
{ @end $742518 }

{ @routine $7425E0 TXGameManager_BeginSelection }
procedure TXGameManager.BeginSelection;
begin
  Inc(FSelectionDepth);
  if FSelectionDepth = 1 then GetGuiBaseControl.DoBeginSelection;
end;
{ @end $7425E0 }

{ @routine $742600 TXGameManager_EndSelection }
procedure TXGameManager.EndSelection;
begin
  if FSelectionDepth > 0 then
  begin
    Dec(FSelectionDepth);
    if (FSelectionDepth = 0) and FSelectionChanged then
      BuildGUI;
  end;
end;
{ @end $742600 }

{ @routine $742628 TXGameManager_CancelSelection }
procedure TXGameManager.CancelSelection(ClearCommand: Boolean);
begin
  if IsGameEventExists(getPick) then
  begin
    FSelectionEvent.State := bstNone;
    GetSelectionBrush.SetVisible(False);
    ExcludeGameEvent(getPick);
    FPickMode := spmNone;
    EndSelection;
    if ClearCommand then FActiveCommand := nil;
  end;
end;
{ @end $742628 }

{ @routine $742674 TXGameManager_ClearSelection }
procedure TXGameManager.ClearSelection;
begin
  GetGuiBaseControl.DoClearSelection;
end;
{ @end $742674 }

{ @routine $742688 TXGameManager_StartBrush }
procedure TXGameManager.StartBrush;
begin
  CancelSelection(True);
  if FActiveCommand = nil then SetGUICommand(FCommands.GetDefaultCmd);
  if (FCommandMode = mgcStretch) or (FCommandMode = mgcStretchPointOrObject) or (FCommandMode = mgcStretchPointOrObjectClick) then
  begin
    if FCommandMode = mgcStretchPointOrObject then
    begin
      FCommandTarget.SetCoordinate(0, TXProject(FProject).FMouseTerrainPosition[0]);
      FCommandTarget.SetCoordinate(1, 0);
      FCommandTarget.SetCoordinate(2, -TXProject(FProject).FMouseTerrainPosition[1]);
      FCommandMode := mgcStretchPointOrObjectClick;
    end;
    SetStretchBrushState(bstStart);
    SetStretchBrushStartPosition(TXProject(FProject).FMouseTerrainPosition, TXProject(FProject).FMouseX, TXProject(FProject).FMouseY);
    SetStretchBrushEndPosition(TXProject(FProject).FMouseTerrainPosition, TXProject(FProject).FMouseX, TXProject(FProject).FMouseY);
  end
  else if (FCommandMode = mgcTargetPoint) or (FCommandMode = mgcTargetObject) or (FCommandMode = mgcTargetPointOrObject) then
  begin
    FCommandTarget.SetCoordinate(0, TXProject(FProject).FMouseTerrainPosition[0]);
    FCommandTarget.SetCoordinate(1, 0);
    FCommandTarget.SetCoordinate(2, -TXProject(FProject).FMouseTerrainPosition[1]);
    if FCommandMode = mgcTargetPoint then FCommandMode := mgcTargetPointClick
    else if FCommandMode = mgcTargetObject then FCommandMode := mgcTargetObjectClick
    else if FCommandMode = mgcTargetPointOrObject then FCommandMode := mgcTargetPointOrObjectClick;
  end
  else if (FCommandMode = mgcArrowPoint) or (FCommandMode = mgcArrowPointOrObject) or (FCommandMode = mgcArrowPointOrObjectClick) then
  begin
    if FCommandMode = mgcArrowPointOrObject then
    begin
      FCommandTarget.SetCoordinate(0, TXProject(FProject).FMouseTerrainPosition[0]);
      FCommandTarget.SetCoordinate(1, 0);
      FCommandTarget.SetCoordinate(2, -TXProject(FProject).FMouseTerrainPosition[1]);
      FCommandMode := mgcArrowPointOrObjectClick;
    end;
    SetArrowBrushState(bstStart);
    SetArrowBrushStartPosition(TXProject(FProject).FMouseTerrainPosition);
    SetArrowBrushEndPosition(TXProject(FProject).FMouseTerrainPosition);
  end;
end;
{ @end $742688 }

{ @routine $742890 TXGameManager_CancelBrush }
procedure TXGameManager.CancelBrush(ClearCommand: Boolean);
begin
  if IsGameEventExists(getStretch) then
  begin
    FStretchEvent.State := bstNone;
    GetStretchBrush.Hide(False);
    ExcludeGameEvent(getStretch);
    FCommandMode := mgcNone;
    if ClearCommand then FActiveCommand := nil;
  end;
  if IsGameEventExists(getArrow) then
  begin
    FStretchEvent.State := bstNone;
    GetArrowBrush.SetVisible(False);
    ExcludeGameEvent(getArrow);
    FCommandMode := mgcNone;
    if ClearCommand then FActiveCommand := nil;
  end;
end;
{ @end $742890 }

{ @routine $742918 TXGameManager_ProcessBrushStateStart }
procedure TXGameManager.ProcessBrushStateStart;
var
  I: Integer;
begin
  FStretchGroupCollection.Assign(FPlayer.StretchGroups);
  FStretchGroupCollection.ClearGroups;
  for I := FPickedObjects.FItems.Count - 1 downto 0 do
    if TObject(FPickedObjects.FItems.Get(I)) is TXGroup then
      if TXGroup(FPickedObjects.FItems.Get(I)).GetCountGameObjects > 0 then
        FStretchGroupCollection.AddGroup(TXGroup(FPickedObjects.FItems.Get(I)));
  GetGuiBaseControl.DoBeforeSWallProcess;
  if FStretchGroupCollection.GetGroupsCount > 0 then
  begin
    GetStretchBrush.FOnGroundHeight := GetSelectionBrushHeight;
    if FVisibleStretchBrushRender then GetStretchBrush.Show
    else GetStretchBrush.Hide(False);
    FStretchEvent.State := bstProcess;
    FStretchPreview := True;
    StretchBrushChanged;
  end
  else
  begin
    FStretchEvent.State := bstNone;
    ExcludeGameEvent(getStretch);
  end;
end;
{ @end $742918 }

{ @routine $742A2C TXGameManager_SetUseTargetBrush }
procedure TXGameManager.SetUseTargetBrush(Btargetmode: Boolean);
begin
  FStretchTargetMode := Btargetmode;
  GetStretchBrush.FTargetMode := Btargetmode;
end;
{ @end $742A2C }

{ @routine $742A48 TXGameManager_IsStretchBrushMode }
function TXGameManager.IsStretchBrushMode: Boolean;
begin
  Result := not (VectorNorm(FStretchEvent.StartX - FStretchEvent.EndX, FStretchEvent.StartY - FStretchEvent.EndY) < 25);
end;
{ @end $742A48 }

{ @routine $742AA0 TXGameManager_SetGameVarsMouseDistanceSpeed }
procedure TXGameManager.SetGameVarsMouseDistanceSpeed(const val: Single);
begin
  FGameVars.MouseDistanceSpeed := val;
end;
{ @end $742AA0 }

{ @routine $742AB0 TXGameManager_SetGameVarsMouseRotateFactor }
procedure TXGameManager.SetGameVarsMouseRotateFactor(const val: Single);
begin
  FGameVars.MouseRotateFactor := val;
end;
{ @end $742AB0 }

// @unit-initialization $742AF0
// @unit-finalization $742AC0
initialization
finalization
end.

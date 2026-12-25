unit XManager;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWSerializer, XTypes, XCmd, XTerrainData, XTerrain,
  XGameObject, XSelectionBrush, XArrowBrush, XBrush, XCamera, XEditorBrushes, XGroup, XGui, XPatternMask, XPicked,
  XStretchBrush, XWorld, XPlayer, XRenderer;

type
  TXBrushData = class;
  TXEditManager = class;
  TXGameManager = class;
  TXBrushStateType = (bstNone, bstStart, bstProcess, bstEnd);

  TXEventGameObject = record
    Brush: TXBrushGameObject;
    X, Z: Single;
    Point: TVector;
  end;

  TXEventTerrainPaint = record
    X, Z: Single;
    Brush: TXTerrainBrush;
    SnapToGrid: Boolean;
    Apply: Boolean;
  end;

  TXEventTerrainChangeHeight = record
    Mode: TXHeightBrushMode;
    X, Z: Integer;
    Round: Boolean;
    Size: Integer;
    Factor: Single;
    Reproduce: Boolean;
  end;

  TXEventCollisionChange = record
    X, Z: Single;
    Value: Integer;
    Size: Single;
    Round: Boolean;
  end;

  TXEventPatternMaskChange = record
    X, Z: Single;
    Size: Single;
    Round: Boolean;
    Value: Boolean;
  end;

  TXEventDecalPaint = record
    X, Z: Single;
    Name: string;
    Angle, Width, Height: Single;
  end;

  TXEventPatternPaint = record
    X, Z: Single;
    Name: string;
  end;

  TXEventColorPaint = record
    X, Z: Single;
    Size: Integer;
    Round: Boolean;
    Factor: Single;
    Brush: TXBrushColorPaint;
  end;

  TXEditManagerEvent = procedure(Sender: TObject; State: TXBrushStateType) of object;

  { InstanceSize 160 }
  TXBrushData = class(TObject)
  public
    Name: string;
    BrushKindValue: TXBrushType;
    GroundBrush: TXTerrainBrush;
    TerrainPaintTiles: Boolean;
    TerrainPaintWater: Boolean;
    ColorPaint: TXBrushColorPaint;
    HeightBrushMode: TXHeightBrushMode;
    HeightFactor: Single;
    DecalPaint: TXBrushDecalPaint;
    PatternPaint: TXBrushPatternPaint;
    GameObject: TXEventGameObject;
  end;

  { InstanceSize 752 }
  TXEditManager = class(TObject)
  public
    FProject: TObject;
    FEditEvents: set of 0..31;
    FEditBrushType: TXBrushType;
    FSelectionX1, FSelectionY1: Integer;
    FSelectionX2, FSelectionY2: Integer;
    FSelectionPoint1, FSelectionPoint2: TAffineVector;
    FSelectionCorner1, FSelectionCorner2: TAffineVector;
    FSelectionBrushState: TXBrushStateType;
    FCameraPosition: TAffineVector;
    FCameraLift: Single;
    FCameraTurnAngle, FCameraPitchAngle: Single;
    FEventGameObject: TXEventGameObject;
    FEventTerrainPaint: TXEventTerrainPaint;
    FEventTerrainChangeHeight: TXEventTerrainChangeHeight;
    FEventCollisionChange: TXEventCollisionChange;
    FEventPatternMaskChange: TXEventPatternMaskChange;
    FEventDecalPaint: TXEventDecalPaint;
    FEventPatternPaint: TXEventPatternPaint;
    FEventColorPaint: TXEventColorPaint;
    FPickedObjects: TXPickedObjects;
    FCursorPoint: TVector;
    FPlacementPoint: TVector;
    FTerrainPaintTiles: Boolean;
    FTerrainPaintWater: Boolean;
    FMouseNavigation: Boolean;
    FMousePressed: Boolean;
    FTerrainBrush: TXTerrainBrush;
    FHeightBrushMode: TXHeightBrushMode;
    FDecalPaint: TXBrushDecalPaint;
    FPatternPaint: TXBrushPatternPaint;
    FColorPaint: TXBrushColorPaint;
    FHeightFactor: Single;
    FCollisionBrushMode: TXMaskBrushMode;
    FPatternBrushMode: TXMaskBrushMode;
    FOnPicked: TXEditManagerEvent;
    FGameObjectCount: Integer;
    FGameObjectRadius: Single;
    FOnGetAreaNotify: TNotifyEvent;
    FEditorBrushHit: array[0..48] of Integer;
    FDragStartX, FDragStartY: Integer;
    FDragX, FDragY: Integer;
    FDragStartPoint: TAffineVector;
    FDragPoint: TAffineVector;
    FDragState: TXBrushStateType;
    FDragOffset: TAffineVector;
    FBrushEntries: TPersistentObjectList;
    destructor Destroy; override; // @008A7A70
    constructor Create(AOwner: TObject); // @008A7A18
    function GetIsMouseNavigationMode: Boolean; // @008A7AB0
    procedure DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); // @008A7AB8
    procedure Reset; // @008A8FEC
    procedure OnShutdownManager; // @008A9220
    procedure OnStartManager; // @008A9240
    procedure IncludeEditEvent(AEditEvent: TXEditEvent); // @008A9364
    procedure ExcludeEditEvent(AEditEvent: TXEditEvent); // @008A937C
    procedure ClearEditEvents; // @008A9394
    function IsEditEventExists(AEditEvent: TXEditEvent): Boolean; // @008A93A4
    procedure MouseMove(Sender: TObject; Shift: TShiftState; Index, Index2: Integer); // @008A93B8
    procedure OnSelectionChanged; // @008A9DFC
    procedure SetEditBrushType(Value: TXBrushType); // @008A9E48
    function EditorBrush: TXEditorBrush; // @008A9E4C
    function RestoreBrushDataList(Index: Integer): Boolean; // @008A9ED8
    function GetBrushDataList(Index: Integer): TXBrushData; // @008A9F80
    function AddBrushDataList(const S: string): TXBrushData; // @008A9FA0
    function DelBrushDataList(Index: Integer): Boolean; // @008AA058
    function NumBrushDataList: Integer; // @008AA078
    procedure UpdatePicked; // @008AA084
    procedure SetOnGetAreaNotify(Value: TNotifyEvent); // @008AA0F0
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); // @008AA114
    procedure MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); // @008AA12C
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @008AA144
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @008AA15C
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @008AA164
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @008AA16C
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @008AA184
    procedure SetTerrainBrush(const ATerrainBrush: TXTerrainBrush); // @008AA218
    function GetTerrainBrushRound: Boolean; // @008AA22C
    function GetTerrainBrushSize: Integer; // @008AA234
    function GetEventCollisionChangeRound: Boolean; // @008AA23C
    function GetEventCollisionChangeSize: Single; // @008AA244
    function GetEventPatternMaskChangeRound: Boolean; // @008AA254
    function GetEventPatternMaskChangeSize: Single; // @008AA25C
    procedure DestroyPickedGameObjects; // @008AA26C
    procedure GetSelectionBrushHeight(var Value: Single; Value2, Value3: Single); // @008AA278
    procedure SelectionBrushPickObjects; // @008AA29C
    procedure SelectionBrushChanged; // @008AA30C
    function GetTerrain: TXTerrain; // @008AA3B8
    function GetWorld: TXWorld; // @008AA3CC
    function GetPatternMask: TXPatternMask; // @008AA3D8
    function GetSelectionBrush: TXSelectionBrush; // @008AA3EC
    function GetRenderTree: TXRenderTree; // @008AA400
    function GetCameraList: TXCameraList; // @008AA40C
    function GetSelectionBrushState: TXBrushStateType; // @008AA420
    procedure SetSelectionBrushState(Value: TXBrushStateType); // @008AA424
    procedure SetSelectionBrushMouse1; // @008AA438
    procedure SetSelectionBrushMouse2; // @008AA474
    procedure SetCameraPosition(const Value: TAffineVector); // @008AA4B0
    procedure SetCameraLift(Value: Single); // @008AA4E0
    procedure SetCameraDistance(Value: Single); // @008AA508
    procedure SetCameraRotate(Value, Value2: Single); // @008AA524
    procedure SetCreateGameObject; // @008AA544
    procedure MovePickedGameObjects; // @008AA698
    procedure RotatePickedGameObjects; // @008AA774
    procedure SetBrushGameObject(const ABrushGameObject: TXBrushGameObject); // @008AA7EC
    function GetBrushGameObject: TXBrushGameObject; // @008AA810
    procedure SetPaintTerrain(const Value: Single; AD4: Single; const AB8: TXTerrainBrush; ABC, AD5: Boolean); // @008AA82C
    procedure SetHeightTerrain(AD8: Byte; ADC, AE0: Integer; AE4: Byte; AE8: Integer; AEC: Single; AF0: Boolean); // @008AA88C
    procedure SetCollision(AFC, Value: Single; AF4: Integer; AF8: Single; Value2: Boolean); // @008AA8E4
    procedure SetPatternMask(Value, Value2, A108: Single; Value3, Value4: Boolean); // @008AA928
    procedure SetColorTerrain(var AValue: Byte; A148: Byte; A13C, A140: Single; A144: Integer; A14C: Single); // @008AA970
    property IsMouseNavigationMode: Boolean read GetIsMouseNavigationMode; // ?
    property BrushDataList[Index: Integer]: TXBrushData read GetBrushDataList; // ?
    property TerrainBrushRound: Boolean read GetTerrainBrushRound; // ?
    property TerrainBrushSize: Integer read GetTerrainBrushSize; // ?
    property EventCollisionChangeRound: Boolean read GetEventCollisionChangeRound; // ?
    property EventCollisionChangeSize: Single read GetEventCollisionChangeSize; // ?
    property EventPatternMaskChangeRound: Boolean read GetEventPatternMaskChangeRound; // ?
    property EventPatternMaskChangeSize: Single read GetEventPatternMaskChangeSize; // ?
    property Terrain: TXTerrain read GetTerrain; // ?
    property World: TXWorld read GetWorld; // ?
    property PatternMask: TXPatternMask read GetPatternMask; // ?
    property SelectionBrush: TXSelectionBrush read GetSelectionBrush; // ?
    property RenderTree: TXRenderTree read GetRenderTree; // ?
    property CameraList: TXCameraList read GetCameraList; // ?
    property SelectionBrushState: TXBrushStateType read GetSelectionBrushState write SetSelectionBrushState;
    property PickedObjects: TXPickedObjects read FPickedObjects;
    property Project: TObject read FProject write FProject; // ?
    property EditBrushType: TXBrushType read FEditBrushType write SetEditBrushType;
    property OnGetAreaNotify: TNotifyEvent write SetOnGetAreaNotify; // ?
    property GroundBrush: TXTerrainBrush write SetTerrainBrush; // ?
    property CameraPosition: TAffineVector write SetCameraPosition; // ?
    property CameraLift: Single write SetCameraLift; // ?
    property CameraDistance: Single write SetCameraDistance; // ?
    property BrushGameObject: TXBrushGameObject read GetBrushGameObject write SetBrushGameObject;
  end;

  { InstanceSize 404 }
  TXGameManager = class(TObject)
  public
    FProject: TObject; // +4
    FField0590: Word; // +8
    FField0760: array[0..16] of Integer; // +C
    FField0112: array[0..16] of Integer; // +50
    FField0826: array[0..16] of Integer; // +94
    FField0261: TAffineVector; // +D8
    FField0258: Single; // +E4
    FField0259: Single; // +E8
    FField0260: Single; // +EC
    FPickedObjects: TXPickedGameObjects; // +F0
    FCommands: TXCmds; // +F4
    FActiveCommand: TXCmd; // +F8
    FField0175: TObject; // +FC
    FCommandTarget: TOSWCoordinates; // +100
    FCommandMode: TXGameCursor; // +104
    FPlayer: TXPlayer; // +108
    FField0330: array[0..1] of Integer; // +10C
    FField0487: TShiftState; // +114
    FCameraControlMode: TXCameraControlMode; // +115
    FField0180: Boolean; // +116
    FField0179: Boolean; // +117
    FField0830: Boolean; // +118
    FField0600: TXSelectionPickingMode; // +119
    FField0101: Boolean; // +11A
    FRestrictSelection: Boolean; // +11B
    FField0756: Boolean; // +11C
    FField0829: TXFormationLogicBase; // +120
    FField0759: Integer; // +124
    FSelectionChanged: Boolean; // +128
    FMouseState: Byte; // +129
    FField0758: TPersistentObjectList; // +12C
    FField0827: TXStretchGroupCollection; // +130
    FField0836: Boolean; // +134
    FField0599: Boolean; // +135
    FField1011: Boolean; // +136
    FField0831: Boolean; // +137
    FField0835: TAffineVector; // +138
    FField0832: TAffineVector; // +144
    FStretchGameObject: TXGameObject; // +150
    FField0833: TAffineVector; // +154
    FStretchBrushLocked: Boolean; // +160
    FField0839: TAffineVector; // +164
    FField0837: TAffineVector; // +170
    FStretchBrushLockedOffset: Single; // +17C
    FField0838: TAffineVector; // +180
    FField0834: TPersistentObjectList; // +18C
    FField0762: Boolean; // +190
    destructor Destroy; override; // @008AC440
    procedure GetSelectionBrushHeight(var Value: Single; Value2, Value3: Single); // @008AA9C4
    procedure SelectionBrushPickObjects; // @008AA9E8
    procedure SelectionBrushChanged; // @008AAE54
    procedure ArrowBrushChanged; // @008AB260
    function RayTrace(AValue: Integer; const AValue2, AValue3: TAffineVector; var AValue4: TObject; var AValue5: TAffineVector): Boolean; // @008AB430
    procedure StretchBrushRayTrace(AGroups: TXStretchGroupCollection); // @008AB658
    procedure StretchBrushChanged; // @008AB74C
    function GetGuiBaseControl: TXBaseControl; // @008AC0C8
    function GetTerrain: TXTerrain; // @008AC0D4
    function GetSelectionBrush: TXSelectionBrush; // @008AC0F8
    function GetArrowBrush: TXArrowBrush; // @008AC11C
    function GetRenderTree: TXRenderTree; // @008AC140
    function GetCameraList: TXCameraList; // @008AC14C
    procedure SetGUIGameCursor(P0: TXGameCursor); // @008AC160
    procedure SetGUICommand(ACmd: TXCmd); // @008AC168
    procedure SetGUICommandTargetPosition(ACoordinates: TOSWCoordinates); // @008AC254
    function GetPlayers: TXPlayers; // @008AC260
    procedure SetPlayer(APlayer: TXPlayer); // @008AC270
    procedure SetDirectPlayer(Value: TXPlayer); // @008AC2DC
    function GetGroups: TXGroups; // @008AC334
    constructor Create(AOwner: TObject); // @008AC348
    procedure DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); // @008AC4B0
    procedure Reset; // @008ACC50
    function GetSelectionBrushState: TXBrushStateType; // @008ACDC8
    procedure SetSelectionBrushState(Value: TXBrushStateType); // @008ACDCC
    procedure SetSelectionBrushMouse1; // @008ACDE0
    procedure SetSelectionBrushMouse2; // @008ACE30
    function GetArrowBrushState: TXBrushStateType; // @008ACE84
    procedure SetArrowBrushState(Value: TXBrushStateType); // @008ACE8C
    procedure SetArrowBrushStartPosition(const Value: TAffineVector); // @008ACEA0
    procedure SetArrowBrushEndPosition(const Value: TAffineVector); // @008ACECC
    procedure SetCameraDistance(Value: Single); // @008ACEE8
    procedure IncludeGameEvent(AGameEvent: TXGameEvent); // @008ACF30
    procedure ExcludeGameEvent(AGameEvent: TXGameEvent); // @008ACF54
    procedure ClearGameEvents; // @008ACF6C
    function IsGameEventExists(AGameEvent: TXGameEvent): Boolean; // @008ACF98
    procedure MouseMove(Sender: TObject; Shift: TShiftState; Index, Index2: Integer); // @008ACFAC
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); // @008AD1DC
    procedure MouseUp(Sender: TObject; var Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); // @008AD314
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @008AD548
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @008AD5E0
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @008AD5F8
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @008AD610
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @008AD64C
    procedure BuildGUI; // @008AD688
    procedure OnClickCmd(AObject: TObject); // @008ADA08
    procedure LoadFromIniStruct(Node: TOSWParserStruct); // @008ADA4C
    procedure SaveToIniStruct(Node: TOSWParserStruct); // @008ADA64
    function GetStretchBrush: TXStretchBrush; // @008ADA68
    function GetStretchBrushState: TXBrushStateType; // @008ADA8C
    procedure SetStretchBrushEndPosition(const V: TAffineVector; Index, Index2: Integer); // @008ADA94
    procedure SetStretchBrushStartPosition(const V: TAffineVector; Index, Index2: Integer); // @008ADAD0
    procedure SetStretchBrushState(Value: TXBrushStateType); // @008ADCB0
    procedure OnShutdownManager; // @008ADCC4
    procedure OnStartManager; // @008ADCC8
    function GetIsMouseNavigationMode: Boolean; // @008ADEB0
    procedure SetCameraControlMode(P0: TXCameraControlMode); // @008ADEB8
    procedure SetFormationSLogic(AFormationLogicBase: TXFormationLogicBase); // @008ADEF4
    procedure StartSelection(ASelectionPickingMode: TXSelectionPickingMode); // @008ADF10
    procedure BeginSelection; // @008ADFD8
    procedure EndSelection; // @008ADFF8
    procedure CancelSelection(Clear: Boolean); // @008AE020
    procedure ClearSelection; // @008AE06C
    procedure StartBrush; // @008AE080
    procedure CancelBrush(Clear: Boolean); // @008AE288
    procedure ProcessBrushStateStart; // @008AE310
    procedure SetUseTargetBrush(Value: Boolean); // @008AE424
    function IsStretchBrushMode: Boolean; // @008AE440
    procedure SetGameVarsMouseDistanceSpeed(Value: Single); // @008AE498
    procedure SetGameVarsMouseRotateFactor(Value: Single); // @008AE4A8
    property SelectionBrushState: TXBrushStateType read GetSelectionBrushState write SetSelectionBrushState;
    property ArrowBrushState: TXBrushStateType read GetArrowBrushState write SetArrowBrushState;
    property StretchBrushState: TXBrushStateType read GetStretchBrushState write SetStretchBrushState;
    property ActiveCommand: TXCmd read FActiveCommand write FActiveCommand; // ?
    property CommandMode: TXGameCursor read FCommandMode write FCommandMode; // ?
    property Commands: TXCmds read FCommands write FCommands; // ?
    property CommandTarget: TOSWCoordinates read FCommandTarget write FCommandTarget; // ?
    property F130: TXStretchGroupCollection read FField0827 write FField0827;
    property FField108: TXPlayer read FPlayer write FPlayer;
    property MouseState: Byte read FMouseState write FMouseState; // ?
    property Project: TObject read FProject write FProject; // ?
    property SelectionChanged: Boolean read FSelectionChanged write FSelectionChanged; // ?
    property ArrowBrushStartPosition: TAffineVector write SetArrowBrushStartPosition; // ?
    property ArrowBrushEndPosition: TAffineVector write SetArrowBrushEndPosition; // ?
    property CameraDistance: Single write SetCameraDistance; // ?
    property GameVarsMouseDistanceSpeed: Single write SetGameVarsMouseDistanceSpeed; // ?
    property GameVarsMouseRotateFactor: Single write SetGameVarsMouseRotateFactor; // ?
  published
    property IsMouseNavigationMode: Boolean read GetIsMouseNavigationMode;
    property GuiBaseControl: TXBaseControl read GetGuiBaseControl;
    property Terrain: TXTerrain read GetTerrain;
    property SelectionBrush: TXSelectionBrush read GetSelectionBrush;
    property ArrowBrush: TXArrowBrush read GetArrowBrush;
    property StretchBrush: TXStretchBrush read GetStretchBrush;
    property UserStretchGroups: TXStretchGroupCollection read FField0827;
    property PickedObjects: TXPickedGameObjects read FPickedObjects;
    property RenderTree: TXRenderTree read GetRenderTree;
    property CameraList: TXCameraList read GetCameraList;
    property GUICommands: TXCmds read FCommands;
    property GUICommand: TXCmd read FActiveCommand write SetGUICommand;
    property GUICommandTargetObject: TObject read FField0175 write FField0175;
    property GUICommandTargetPosition: TOSWCoordinates read FCommandTarget write SetGUICommandTargetPosition;
    property GUIGameCursor: TXGameCursor read FCommandMode write SetGUIGameCursor;
    property Players: TXPlayers read GetPlayers;
    property Player: TXPlayer read FPlayer write SetPlayer;
    property DirectPlayer: TXPlayer read FPlayer write SetDirectPlayer;
    property Groups: TXGroups read GetGroups;
    property ShiftState: TShiftState read FField0487 write FField0487;
    property CameraControlMode: TXCameraControlMode read FCameraControlMode write SetCameraControlMode;
    property CameraControlMouseWheelRotate: Boolean read FField0180 write FField0180;
    property CameraControlMouseWheelDistance: Boolean read FField0179 write FField0179;
    property PickingMode: TXSelectionPickingMode read FField0600;
    property PickFrustum: Boolean read FField0101 write FField0101;
    property RestrictSelection: Boolean read FRestrictSelection write FRestrictSelection;
    property FormationSLogic: TXFormationLogicBase read FField0829 write SetFormationSLogic;
    property UseTargetBrush: Boolean read FField0836 write SetUseTargetBrush;
    property ShowStretchBrush: Boolean read FField1011 write FField1011;
    property EventBrushStarted: Boolean read FField0831 write FField0831;
    property StretchGameObject: TXGameObject read FStretchGameObject;
    property StretchBrushLocked: Boolean read FStretchBrushLocked write FStretchBrushLocked;
    property StretchBrushLockedOffset: Single read FStretchBrushLockedOffset write FStretchBrushLockedOffset;
    property RayTraceList: TPersistentObjectList read FField0834 write FField0834;
    property RebuildGUICommands: Boolean read FField0762 write FField0762;
  end;


implementation


constructor TXEditManager.Create(AOwner: TObject); {@008A7A18}
begin
end;

destructor TXEditManager.Destroy; {@008A7A70}
begin
end;

function TXEditManager.GetIsMouseNavigationMode: Boolean; {@008A7AB0}
begin
end;

procedure TXEditManager.DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); {@008A7AB8}
begin
end;

procedure TXEditManager.Reset; {@008A8FEC}
begin
end;

procedure TXEditManager.OnShutdownManager; {@008A9220}
begin
end;

procedure TXEditManager.OnStartManager; {@008A9240}
begin
end;

procedure TXEditManager.IncludeEditEvent(AEditEvent: TXEditEvent); {@008A9364}
begin
end;

procedure TXEditManager.ExcludeEditEvent(AEditEvent: TXEditEvent); {@008A937C}
begin
end;

procedure TXEditManager.ClearEditEvents; {@008A9394}
begin
end;

function TXEditManager.IsEditEventExists(AEditEvent: TXEditEvent): Boolean; {@008A93A4}
begin
end;

procedure TXEditManager.MouseMove(Sender: TObject; Shift: TShiftState; Index, Index2: Integer); {@008A93B8}
begin
end;

procedure TXEditManager.OnSelectionChanged; {@008A9DFC}
begin
end;

procedure TXEditManager.SetEditBrushType(Value: TXBrushType); {@008A9E48}
begin
end;

function TXEditManager.EditorBrush: TXEditorBrush; {@008A9E4C}
begin
end;

function TXEditManager.RestoreBrushDataList(Index: Integer): Boolean;
var
  Data: TXBrushData;
begin
  Data := GetBrushDataList(Index);
  if Data <> nil then
  begin
    SetEditBrushType(Data.BrushKindValue);
    FTerrainBrush := Data.GroundBrush;
    FTerrainPaintTiles := Data.TerrainPaintTiles;
    FTerrainPaintWater := Data.TerrainPaintWater;
    FColorPaint := Data.ColorPaint;
    FHeightBrushMode := Data.HeightBrushMode;
    FHeightFactor := Data.HeightFactor;
    FDecalPaint := Data.DecalPaint;
    FPatternPaint := Data.PatternPaint;
    FEventGameObject := Data.GameObject;
    Result := True;
  end
  else
    Result := False;
end;

function TXEditManager.GetBrushDataList(Index: Integer): TXBrushData;
begin
  if (Index >= 0) and (Index < FBrushEntries.Count) then
    Result := TXBrushData(FBrushEntries.List[Index])
  else
    Result := nil;
end;

function TXEditManager.AddBrushDataList(const S: string): TXBrushData;
begin
  Result := TXBrushData.Create;
  Result.Name := S;
  Result.BrushKindValue := FEditBrushType;
  Result.GroundBrush := FTerrainBrush;
  Result.TerrainPaintTiles := FTerrainPaintTiles;
  Result.TerrainPaintWater := FTerrainPaintWater;
  Result.ColorPaint := FColorPaint;
  Result.HeightBrushMode := FHeightBrushMode;
  Result.HeightFactor := FHeightFactor;
  Result.DecalPaint := FDecalPaint;
  Result.PatternPaint := FPatternPaint;
  Result.GameObject := FEventGameObject;
  FBrushEntries.Add(Result);
end;

function TXEditManager.DelBrushDataList(Index: Integer): Boolean;
begin
  if (Index >= 0) and (Index < FBrushEntries.Count) then
  begin
    FBrushEntries.DeleteAndFree(Index);
    Result := True;
  end
  else
    Result := False;
end;

function TXEditManager.NumBrushDataList: Integer;
begin
  Result := FBrushEntries.Count;
end;

procedure TXEditManager.UpdatePicked; {@008AA084}
begin
end;

procedure TXEditManager.SetOnGetAreaNotify(Value: TNotifyEvent);
begin
  if Assigned(Value) then
    FEditBrushType := mbtArea;
  FOnGetAreaNotify := Value;
end;

procedure TXEditManager.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); {@008AA114}
begin
end;

procedure TXEditManager.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); {@008AA12C}
begin
end;

procedure TXEditManager.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); {@008AA144}
begin
end;

procedure TXEditManager.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); {@008AA15C}
begin
end;

procedure TXEditManager.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); {@008AA164}
begin
end;

procedure TXEditManager.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); {@008AA16C}
begin
end;

procedure TXEditManager.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); {@008AA184}
begin
end;

procedure TXEditManager.SetTerrainBrush(const ATerrainBrush: TXTerrainBrush);
begin
  FTerrainBrush := ATerrainBrush;
end;

function TXEditManager.GetTerrainBrushRound: Boolean;
begin
  Result := FTerrainBrush.Round;
end;

function TXEditManager.GetTerrainBrushSize: Integer;
begin
  Result := FTerrainBrush.Size;
end;

function TXEditManager.GetEventCollisionChangeRound: Boolean;
begin
  Result := FEventCollisionChange.Round;
end;

function TXEditManager.GetEventCollisionChangeSize: Single;
begin
  Result := FEventCollisionChange.Size;
end;

function TXEditManager.GetEventPatternMaskChangeRound: Boolean;
begin
  Result := FEventPatternMaskChange.Round;
end;

function TXEditManager.GetEventPatternMaskChangeSize: Single;
begin
  Result := FEventPatternMaskChange.Size;
end;

procedure TXEditManager.DestroyPickedGameObjects;
begin
  FPickedObjects.DestroyPickedObjects;
end;

procedure TXEditManager.GetSelectionBrushHeight(var Value: Single; Value2, Value3: Single); {@008AA278}
begin
end;

procedure TXEditManager.SelectionBrushPickObjects; {@008AA29C}
begin
end;

procedure TXEditManager.SelectionBrushChanged; {@008AA30C}
begin
end;

function TXEditManager.GetTerrain: TXTerrain; {@008AA3B8}
begin
end;

function TXEditManager.GetWorld: TXWorld; {@008AA3CC}
begin
end;

function TXEditManager.GetPatternMask: TXPatternMask; {@008AA3D8}
begin
end;

function TXEditManager.GetSelectionBrush: TXSelectionBrush; {@008AA3EC}
begin
end;

function TXEditManager.GetRenderTree: TXRenderTree; {@008AA400}
begin
end;

function TXEditManager.GetCameraList: TXCameraList; {@008AA40C}
begin
end;

function TXEditManager.GetSelectionBrushState: TXBrushStateType; {@008AA420}
begin
end;

procedure TXEditManager.SetSelectionBrushState(Value: TXBrushStateType); {@008AA424}
begin
end;

procedure TXEditManager.SetSelectionBrushMouse1; {@008AA438}
begin
end;

procedure TXEditManager.SetSelectionBrushMouse2; {@008AA474}
begin
end;

procedure TXEditManager.SetCameraPosition(const Value: TAffineVector); {@008AA4B0}
begin
end;

procedure TXEditManager.SetCameraLift(Value: Single); {@008AA4E0}
begin
end;

procedure TXEditManager.SetCameraDistance(Value: Single); {@008AA508}
begin
end;

procedure TXEditManager.SetCameraRotate(Value, Value2: Single); {@008AA524}
begin
end;

procedure TXEditManager.SetCreateGameObject; {@008AA544}
begin
end;

procedure TXEditManager.MovePickedGameObjects; {@008AA698}
begin
end;

procedure TXEditManager.RotatePickedGameObjects; {@008AA774}
begin
end;

procedure TXEditManager.SetBrushGameObject(const ABrushGameObject: TXBrushGameObject);
begin
  SetEditBrushType(mbtGameObject);
  FEventGameObject.Brush := ABrushGameObject;
end;

function TXEditManager.GetBrushGameObject: TXBrushGameObject;
begin
  Result := FEventGameObject.Brush;
end;

procedure TXEditManager.SetPaintTerrain(const Value: Single; AD4: Single; const AB8: TXTerrainBrush; ABC, AD5: Boolean); {@008AA82C}
begin
end;

procedure TXEditManager.SetHeightTerrain(AD8: Byte; ADC, AE0: Integer; AE4: Byte; AE8: Integer; AEC: Single; AF0: Boolean); {@008AA88C}
begin
end;

procedure TXEditManager.SetCollision(AFC, Value: Single; AF4: Integer; AF8: Single; Value2: Boolean); {@008AA8E4}
begin
end;

procedure TXEditManager.SetPatternMask(Value, Value2, A108: Single; Value3, Value4: Boolean); {@008AA928}
begin
end;

procedure TXEditManager.SetColorTerrain(var AValue: Byte; A148: Byte; A13C, A140: Single; A144: Integer; A14C: Single); {@008AA970}
begin
end;

procedure TXGameManager.GetSelectionBrushHeight(var Value: Single; Value2, Value3: Single); {@008AA9C4}
begin
end;

procedure TXGameManager.SelectionBrushPickObjects; {@008AA9E8}
begin
end;

procedure TXGameManager.SelectionBrushChanged; {@008AAE54}
begin
end;

procedure TXGameManager.ArrowBrushChanged; {@008AB260}
begin
end;

function TXGameManager.RayTrace(AValue: Integer; const AValue2, AValue3: TAffineVector; var AValue4: TObject; var AValue5: TAffineVector): Boolean; {@008AB430}
begin
end;

procedure TXGameManager.StretchBrushRayTrace(AGroups: TXStretchGroupCollection); {@008AB658}
begin
end;

procedure TXGameManager.StretchBrushChanged; {@008AB74C}
begin
end;

function TXGameManager.GetGuiBaseControl: TXBaseControl; {@008AC0C8}
begin
end;

function TXGameManager.GetTerrain: TXTerrain; {@008AC0D4}
begin
end;

function TXGameManager.GetSelectionBrush: TXSelectionBrush; {@008AC0F8}
begin
end;

function TXGameManager.GetArrowBrush: TXArrowBrush; {@008AC11C}
begin
end;

function TXGameManager.GetRenderTree: TXRenderTree; {@008AC140}
begin
end;

function TXGameManager.GetCameraList: TXCameraList; {@008AC14C}
begin
end;

procedure TXGameManager.SetGUIGameCursor(P0: TXGameCursor); {@008AC160}
begin
end;

procedure TXGameManager.SetGUICommand(ACmd: TXCmd); {@008AC168}
begin
end;

procedure TXGameManager.SetGUICommandTargetPosition(ACoordinates: TOSWCoordinates); {@008AC254}
begin
end;

function TXGameManager.GetPlayers: TXPlayers; {@008AC260}
begin
end;

procedure TXGameManager.SetPlayer(APlayer: TXPlayer); {@008AC270}
begin
end;

procedure TXGameManager.SetDirectPlayer(Value: TXPlayer); {@008AC2DC}
begin
end;

function TXGameManager.GetGroups: TXGroups; {@008AC334}
begin
end;

constructor TXGameManager.Create(AOwner: TObject); {@008AC348}
begin
end;

destructor TXGameManager.Destroy; {@008AC440}
begin
end;

procedure TXGameManager.DoProgress(Sender: TObject; const DeltaTime, NewTime: Double); {@008AC4B0}
begin
end;

procedure TXGameManager.Reset; {@008ACC50}
begin
end;

function TXGameManager.GetSelectionBrushState: TXBrushStateType; {@008ACDC8}
begin
end;

procedure TXGameManager.SetSelectionBrushState(Value: TXBrushStateType); {@008ACDCC}
begin
end;

procedure TXGameManager.SetSelectionBrushMouse1; {@008ACDE0}
begin
end;

procedure TXGameManager.SetSelectionBrushMouse2; {@008ACE30}
begin
end;

function TXGameManager.GetArrowBrushState: TXBrushStateType; {@008ACE84}
begin
end;

procedure TXGameManager.SetArrowBrushState(Value: TXBrushStateType); {@008ACE8C}
begin
end;

procedure TXGameManager.SetArrowBrushStartPosition(const Value: TAffineVector); {@008ACEA0}
begin
end;

procedure TXGameManager.SetArrowBrushEndPosition(const Value: TAffineVector); {@008ACECC}
begin
end;

procedure TXGameManager.SetCameraDistance(Value: Single); {@008ACEE8}
begin
end;

procedure TXGameManager.IncludeGameEvent(AGameEvent: TXGameEvent); {@008ACF30}
begin
end;

procedure TXGameManager.ExcludeGameEvent(AGameEvent: TXGameEvent); {@008ACF54}
begin
end;

procedure TXGameManager.ClearGameEvents; {@008ACF6C}
begin
end;

function TXGameManager.IsGameEventExists(AGameEvent: TXGameEvent): Boolean; {@008ACF98}
begin
end;

procedure TXGameManager.MouseMove(Sender: TObject; Shift: TShiftState; Index, Index2: Integer); {@008ACFAC}
begin
end;

procedure TXGameManager.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); {@008AD1DC}
begin
end;

procedure TXGameManager.MouseUp(Sender: TObject; var Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); {@008AD314}
begin
end;

procedure TXGameManager.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); {@008AD548}
begin
end;

procedure TXGameManager.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); {@008AD5E0}
begin
end;

procedure TXGameManager.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); {@008AD5F8}
begin
end;

procedure TXGameManager.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); {@008AD610}
begin
end;

procedure TXGameManager.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); {@008AD64C}
begin
end;

procedure TXGameManager.BuildGUI; {@008AD688}
begin
end;

procedure TXGameManager.OnClickCmd(AObject: TObject); {@008ADA08}
begin
end;

procedure TXGameManager.LoadFromIniStruct(Node: TOSWParserStruct); {@008ADA4C}
begin
end;

procedure TXGameManager.SaveToIniStruct(Node: TOSWParserStruct); {@008ADA64}
begin
end;

function TXGameManager.GetStretchBrush: TXStretchBrush; {@008ADA68}
begin
end;

function TXGameManager.GetStretchBrushState: TXBrushStateType; {@008ADA8C}
begin
end;

procedure TXGameManager.SetStretchBrushEndPosition(const V: TAffineVector; Index, Index2: Integer); {@008ADA94}
begin
end;

procedure TXGameManager.SetStretchBrushStartPosition(const V: TAffineVector; Index, Index2: Integer); {@008ADAD0}
begin
end;

procedure TXGameManager.SetStretchBrushState(Value: TXBrushStateType); {@008ADCB0}
begin
end;

procedure TXGameManager.OnShutdownManager; {@008ADCC4}
begin
end;

procedure TXGameManager.OnStartManager; {@008ADCC8}
begin
end;

function TXGameManager.GetIsMouseNavigationMode: Boolean; {@008ADEB0}
begin
end;

procedure TXGameManager.SetCameraControlMode(P0: TXCameraControlMode); {@008ADEB8}
begin
end;

procedure TXGameManager.SetFormationSLogic(AFormationLogicBase: TXFormationLogicBase); {@008ADEF4}
begin
end;

procedure TXGameManager.StartSelection(ASelectionPickingMode: TXSelectionPickingMode); {@008ADF10}
begin
end;

procedure TXGameManager.BeginSelection; {@008ADFD8}
begin
end;

procedure TXGameManager.EndSelection; {@008ADFF8}
begin
end;

procedure TXGameManager.CancelSelection(Clear: Boolean); {@008AE020}
begin
end;

procedure TXGameManager.ClearSelection; {@008AE06C}
begin
end;

procedure TXGameManager.StartBrush; {@008AE080}
begin
end;

procedure TXGameManager.CancelBrush(Clear: Boolean); {@008AE288}
begin
end;

procedure TXGameManager.ProcessBrushStateStart; {@008AE310}
begin
end;

procedure TXGameManager.SetUseTargetBrush(Value: Boolean); {@008AE424}
begin
end;

function TXGameManager.IsStretchBrushMode: Boolean; {@008AE440}
begin
end;

procedure TXGameManager.SetGameVarsMouseDistanceSpeed(Value: Single); {@008AE498}
begin
end;

procedure TXGameManager.SetGameVarsMouseRotateFactor(Value: Single); {@008AE4A8}
begin
end;

end.

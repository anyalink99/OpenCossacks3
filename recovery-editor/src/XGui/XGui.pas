unit XGui;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWMisc, OSWPersistentClasses, OSWTexture, OSWScene, OSWGui, XCmd, XStateMachine, XButton, XGuiLayer,
  XLanCommands, XLan, XMiniMap, OSWVectorTypes;

type
  TDelayTimeExec = class;
  TDelayTimeFree = class;
  TXShortCutInfo = class;
  TXGUICameraControl = class;
  TXBaseControl = class;
  TXProgressControl = class;
  TXShortCutPressInfo = (spiNone, spiDown, spiUp, spiDownRepeat);

  { InstanceSize 12 }
  TDelayTimeExec = class(TObject)
  public
    FTime: Single; // +4
    FState: string; // +8
    property State: string read FState write FState; // ?
    property Time: Single read FTime write FTime; // ?
  end;

  { InstanceSize 12 }
  TDelayTimeFree = class(TObject)
  public
    FTime: Single; // +4
    FObject: TObject; // +8
    property Time: Single read FTime write FTime; // ?
  end;

  { InstanceSize 48 }
  TXShortCutInfo = class(TObject)
  public
    FKey: Byte; // +4
    FShortcut: string; // +8
    FOptions: TShiftState; // +C
    FState: string; // +10
    FTag: Integer; // +14
    FPressType: Pointer; // +18
    FName: string; // +1C
    FPressed: Boolean; // +20
    FIgnoreFocus: Boolean; // +21
    FIgnoreOptions: TShiftState; // +22
    FPad23: array[0..12] of Byte; // +23
    property IgnoreFocus: Boolean read FIgnoreFocus write FIgnoreFocus; // ?
    property IgnoreOptions: TShiftState read FIgnoreOptions write FIgnoreOptions; // ?
    property Key: Byte read FKey write FKey; // ?
    property Name: string read FName write FName; // ?
    property Options: TShiftState read FOptions write FOptions; // ?
    property Pressed: Boolean read FPressed write FPressed; // ?
    property PressType: Pointer read FPressType write FPressType; // ?
    property Shortcut: string read FShortcut write FShortcut; // ?
    property State: string read FState write FState; // ?
    property Tag: Integer read FTag write FTag; // ?
  end;

  { InstanceSize 392 }
  TXGUICameraControl = class(TOSWBaseGuiControl)
  public
    function MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer): Boolean; override; // @008E2300
    function MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer): Boolean; override; // @008E2424
    function MouseMove(Sender: TObject; Shift: TShiftState; Index, Index2: Integer): Boolean; override; // @008E230C
  end;

  { InstanceSize 940 }
  TXBaseControl = class(TXGuiLayer)
  public
    FShortcuts: TPersistentObjectList; // +280
    FLastKey: Word; // +284
    FLastShift: TShiftState; // +286
    FKeyRepeatDelay: Single; // +288
    FKeyDoubleDelay: Single; // +28C
    FHintWaitDelay: Single; // +290
    FKeyRepeatTime: Single; // +294
    FDoubleTime: Single; // +298
    FHintTime: Single; // +29C
    FLastObject: TObject; // +2A0
    FClickCount: Integer; // +2A4
    FHintElement: TComponent; // +2A8
    FCameraControl: TOSWBaseGuiControl; // +2AC
    FLayer2B0: TXGuiLayer; // +2B0
    FLayer2B4: TXGuiLayer; // +2B4
    FLayer2B8: TXGuiLayer; // +2B8
    FMiniMap: TXMiniMap; // +2BC
    FStateMachine: TXStateMachine; // +2C0
    FStateOnCreateGUI: string; // +2C4
    FStateOnDestroyGUI: string; // +2C8
    FStateOnUpdateGUI: string; // +2CC
    FStateOnPressGUI: string; // +2D0
    FStateOnUnPressGUI: string; // +2D4
    FStateOnClickGUI: string; // +2D8
    FStateOnProgressGUI: string; // +2DC
    FStateOnPressMiniMap: string; // +2E0
    FStateOnResizeGUI: string; // +2E4
    FStateOnMouseEnterGUI: string; // +2E8
    FStateOnMouseLeaveGUI: string; // +2EC
    FStateOnMouseMove: string; // +2F0
    FStateOnMouseDown: string; // +2F4
    FStateOnMouseUp: string; // +2F8
    FStateOnHintGUI: string; // +2FC
    FStateOnClearSelection: string; // +300
    FStateOnProcessSelection: string; // +304
    FStateOnBeginSelection: string; // +308
    FStateOnEndSelection: string; // +30C
    FStateOnCameraRotate: string; // +310
    FStateOnCameraDistance: string; // +314
    FStateOnCmdExecute: string; // +318
    FStateOnBeforeCmdExecute: string; // +31C
    FStateOnBeforeSWallProcess: string; // +320
    FStateOnKeyDown: string; // +324
    FStateOnChange: string; // +328
    FStateOnLanChange: string; // +32C
    FStateOnGUIHookEvent: string; // +330
    FStateOnBeforeLoadMap: string; // +334
    FStateOnAfterLoadMap: string; // +338
    FStateOnAfterFullLoadMap: string; // +33C
    FStateOnBeforeSaveMap: string; // +340
    FStateOnAfterSaveMap: string; // +344
    FProgressInterval: Integer; // +348
    FProgressTime: Double; // +350
    FProgressEnabled: Boolean; // +358
    FUpdateRequest: Boolean; // +359
    FProject: TObject; // +35C
    FPrevMouseX: Integer; // +360
    FPrevMouseY: Integer; // +364
    FMouseX: Integer; // +368
    FMouseY: Integer; // +36C
    FMouseButton: Pointer; // +370
    FGuiFileName: string; // +374
    MouseDownPos: TPoint; // +378
    FNeedRecreate: Boolean; // +380
    FFreeList: TPersistentObjectList; // +384
    FStateQueue: TStringList; // +388
    FDelayFreeList: TPersistentObjectList; // +38C
    FEventInfo: Byte; // +390
    FEventList: TPersistentObjectList; // +394
    FEventSender: TObject; // +398
    FDelayExecList: TPersistentObjectList; // +39C
    FStateOnMouseWheel: string; // +3A0
    FMouseWheelDelta: Integer; // +3A4
    FProgressControl: TXProgressControl; // +3A8
    constructor Create(AOwner: TComponent); override; // @008DC9EC
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @008DD1F4
    procedure DeleteChildren; override; // @008DD7D4
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; // @008DD6E4
    procedure InternalHookEvent(Sender: TOSWBaseGuiControl; AGuiEvent: TOSWGuiEvent); override; // @008E20B0
    function MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer): Boolean; override; // @008DCF1C
    function MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer): Boolean; override; // @008DD04C
    function MouseMove(Sender: TObject; Shift: TShiftState; Index, Index2: Integer): Boolean; override; // @008DCE34
    destructor Destroy; override; // @008DCD74
    procedure SetMiniMap(Value: TXMiniMap); // @008DC8D4
    function GetStateMachineFileName: string; // @008DC8EC
    procedure SetStateMachineFileName(const FileName: string); // @008DC914
    function GetOrCreateProgressControlThread: TXProgressControl; // @008DC928
    procedure DestroyProgressControlThread; // @008DC950
    procedure SetProgressControlThread(Value: Boolean); // @008DC9A4
    function GetProgressControlThread: Boolean; // @008DC9B4
    procedure SetProgressControlPriority(Value: TThreadPriority); // @008DC9D8
    function MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; const MousePos: TPoint): Boolean; // @008DD0AC
    function FindChild(AObj, Target: TOSWBaseSceneObject): Boolean; // @008DD104
    function IsObjectDelayDestroy(Target: TObject): Boolean; // @008DD164
    procedure ResetFonts(ABaseSceneObject: TOSWBaseSceneObject); // @008DD848
    function IsMiniMapUnderPoint(Index, Index2: Integer): Boolean; // @008DD910
    procedure StateMachineEvaluate; // @008DDA7C
    procedure ExecuteState(Index: Integer); // @008DDAAC
    procedure DoCreateGUI; // @008DDAE0
    procedure DoDestroyGUI; // @008DDBE4
    procedure DoUpdateGUI; // @008DDC14
    procedure DoOnPressGUI; // @008DDC44
    procedure DoOnGUIHookEvent; // @008DDC74
    procedure DoOnBeforeLoadMap; // @008DDCA4
    procedure DoOnAfterLoadMap; // @008DDCD4
    procedure DoOnAfterFullLoadMap; // @008DDD04
    procedure DoOnBeforeSaveMap; // @008DDD34
    procedure DoOnAfterSaveMap; // @008DDD64
    procedure DoOnUnPressGUI; // @008DDD94
    procedure DoOnClickGUI; // @008DDDC4
    procedure DoProgressGUI; // @008DDDF4
    procedure DoOnPressMiniMap(Press: Integer; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); // @008DDE24
    procedure DoResizeGUI; // @008DE068
    procedure DoOnMouseMove; // @008DE14C
    procedure DoOnMouseDown; // @008DE17C
    procedure DoOnMouseUp; // @008DE1AC
    procedure DoOnHintGUI; // @008DE1DC
    procedure DoOnChangeGUI; // @008DE2C0
    procedure DoOnLanChangeServersList(Sender: TXLan); // @008DE2F0
    procedure DoOnLanClientInfoChanged(Sender: TXLan; Client: TXLanClientInfoBase); // @008DE328
    procedure DoOnLanParserReceive(Sender: TXLan; Client: TXLanClientInfoBase); // @008DE3AC
    procedure DoOnLanError(Sender: TXLan; Client: TXLanClientInfoBase); // @008DE430
    procedure DoOnLanUserConnect(Sender: TXLan; Client: TXLanClientInfoBase); // @008DE4B4
    procedure DoOnLanUserDisconnect(Sender: TXLan; Client: TXLanClientInfoBase); // @008DE538
    procedure DoOnLanTerminated(Sender: TXLan; Id: Integer); // @008DE5BC
    procedure DoOnLanReady(Sender: TXLan); // @008DE654
    procedure DoOnLanCommand(Sender: TXLan; Info: TLanEvent); // @008DE68C
    procedure DoOnLanInvalidSynch(Sender: TXLan; Id: Integer); // @008DE6C8
    procedure DoOnLanGenerate(Sender: TXLan); // @008DE70C
    procedure DoOnLanLoaded(Sender: TXLan; Client: TXLanClientInfoBase); // @008DE744
    procedure DoShortcutGUI(Item: TXShortCutInfo); // @008DE798
    procedure UnPress(Sender: TObject); // @008DE988
    procedure OnPress(Sender: TObject); // @008DEBEC
    procedure OnClick(Sender: TObject); // @008DEE58
    procedure OnElementMouseDown(Sender: TObject; AValue: TMouseButton; Shift: TShiftState; Index, Index2: Integer); // @008DF0BC
    procedure OnElementMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); // @008DF0C8
    procedure OnElementMouseEnter(Sender: TObject); // @008DF0D4
    procedure OnElementMouseLeave(Sender: TObject); // @008DF1EC
    procedure OnSelectItem(Sender: TObject); // @008DF300
    procedure OnFadeIn(Sender: TObject); // @008DF438
    procedure OnFadeOut(Sender: TObject); // @008DF590
    procedure OnFadeFreeze(Sender: TObject); // @008DF6E8
    procedure OnScroll(Sender: TObject); // @008DF844
    procedure ProgressKeyDown(var Key: Word; Shift: TShiftState); // @008DF984
    procedure ProgressKeyRepeat(var Key: Word; Shift: TShiftState); // @008DFAB0
    procedure ProgressKeyup(var Key: Word; Shift: TShiftState); // @008DFBDC
    procedure LoadFromFile(const FileName: string); // @008DFD08
    procedure LoadFromStream(Stream: TStream); // @008DFDB4
    procedure SaveToFile(const S: string); // @008E08A4
    procedure SaveToStream(Stream: TStream); // @008E0950
    procedure LoadFromBinStream(Stream: TStream); // @008E1164
    procedure SaveToBinStream(Stream: TStream); // @008E11D4
    procedure SetupCmdElement(Button: TXButton; Cmd: TXCmd); // @008E1208
    function AddNewElement(const StyleName, ElementName: string; Tag: Integer): TXButton; // @008E12DC
    function AddNewElementParent(const StyleName, ElementName: string; Tag: Integer; Owner: TOSWBaseSceneObject): TXButton; // @008E12F8
    function AddNewElementByClassName(const ElementName, ClassName: string; Tag: Integer): TOSWBaseGuiControl; // @008E13DC
    function AddNewElementByClassNameParent(const ElementName, ClassName: string; Tag: Integer; Owner: TOSWBaseSceneObject): TOSWBaseGuiControl; // @008E13F8
    function AddNewElementLayer(Parent: TXButton; StyleName: string): TXButton; // @008E1668
    procedure ClearElements; // @008E16F0
    procedure DelayClearElements; // @008E1730
    function ElementUnderMouse: TOSWBaseGuiControl; // @008E1858
    function TestElementUnderMouse: TOSWBaseGuiControl; // @008E1880
    function UpdateElementUnderMouse: TOSWBaseGuiControl; // @008E1894
    procedure DoClearSelection; // @008E18AC
    procedure DoBeginSelection; // @008E18DC
    procedure DoEndSelection; // @008E190C
    procedure DoAfterCommandExecute(Item: TXCmd); // @008E193C
    function DoBeforeCommandExecute(Item: TXCmd): Boolean; // @008E19D0
    procedure DoBeforesWallProcess; // @008E1A80
    procedure DoOnProcessSelection(Dot: Boolean); // @008E1AB0
    procedure DoOnCameraRotate; // @008E1B40
    procedure DoOnCameraDistance; // @008E1B70
    procedure DoOnKeyDown; // @008E1BA0
    procedure RegisterShortcut(const Shortcut, IgnoreShift: string; P4: Byte; const Name, State: string; Tag: Integer; IgnoreFocus: Byte); // @008E1BD0 ?
    procedure UnregisterShortcut(Name: string); // @008E1D10
    procedure UnregisterAllShortcuts; // @008E1DB4
    procedure EmulateShortcut(Name: string); // @008E1DC8
    function GetShortcutsByName(Name: string): TXShortCutInfo; // @008E1E20
    procedure ProgressShortcuts; // @008E1EA8
    procedure SetLastDouble(Obj: TObject); // @008E2070
    function IsDoubleObject(Obj: TObject): Boolean; // @008E209C
    procedure SetProject(AProject: TObject); // @008E21A8
    procedure StoreElementToFile(Obj: TOSWBaseGuiControl; const FileName: string); // @008E21B0
    procedure SetupElementFromFile(Obj: TOSWBaseGuiControl; const FileName: string); // @008E2214
    procedure SetElementHandlerState(Obj: TOSWBaseGuiControl; const StateName: string); // @008E2298
    function GetElementHandlerState(Obj: TOSWBaseGuiControl): string; // @008E22C8
    function LoadBitmapToMaterial(const Material: string; AValue: TGraphic): Boolean; // @008E2430
    function SetMinimapTextureToMaterial(const Material: string): Boolean; // @008E24D0
    procedure DelayRemoveElement(Obj: TOSWBaseGuiControl); // @008E2598
    function AddDelayTimeFree(Obj: TOSWBaseGuiControl; Time: Single): TDelayTimeFree; // @008E25E4
    procedure ProgressDelayTimeFree(const progressTime: TProgressTimes); // @008E262C
    function IsDelayTimeFree(Obj: TOSWBaseGuiControl): Boolean; // @008E2694
    procedure RemoveDelayTimeFree(Obj: TOSWBaseGuiControl); // @008E26E0
    procedure AddDelayState(const S: string; Unique, First: Boolean); // @008E2724
    procedure RemoveDelayState(const S: string); // @008E2774
    function FindDelayState(const S: string): Integer; // @008E27C8
    procedure EvaluateDelayStates; // @008E27D4
    procedure SetEvent(Info: TOSWGuiEvent; Sender: TOSWBaseGuiControl); // @008E285C
    procedure AddSender(Obj: TOSWBaseGuiControl); // @008E286C
    procedure ClearEvents; // @008E2894
    function EventToParent(Obj: TOSWBaseGuiControl): Boolean; // @008E28B4
    function EventToInherited(Obj: TOSWBaseGuiControl): Boolean; // @008E292C
    function IsEventAccepted(Obj: TOSWBaseGuiControl): Boolean; // @008E29B4
    procedure EventAccepted(Obj: TOSWBaseGuiControl); // @008E29D0
    function AddDelayTimeExec(const State: string; Value: Single; Value2: Boolean): Integer; // @008E29D8
    procedure DeleteDelayTimeExec(Index: Integer; Evaluate: Boolean); // @008E2A44
    procedure ClearDelayTimeExec(Evaluate: Boolean); // @008E2A78
    function FindDelayTimeExec(const State: string): Integer; // @008E2AA0
    procedure EvaluateDelayTimeExec(Index: Integer); overload; // @008E2AEC
    procedure EvaluateDelayTimeExec; overload; // @008E2B64
    procedure ProgressDelayTimeExec(const progressTime: TProgressTimes); // @008E2B8C
    function NextDelayTimeExec: TDelayTimeExec; // @008E2BEC
    function NextStateDelayTimeExec: string; // @008E2C8C
    function NextTimeDelayTimeExec: Single; // @008E2CB4
    function GetDelayTimeExec(Index: Integer): TDelayTimeExec; // @008E2CD0
    property StateMachineFileName: string read GetStateMachineFileName write SetStateMachineFileName;
    property OrCreateProgressControlThread: TXProgressControl read GetOrCreateProgressControlThread; // ?
    property ProgressControlThread: Boolean read GetProgressControlThread write SetProgressControlThread;
    property ShortcutsByName[Name: string]: TXShortCutInfo read GetShortcutsByName; // ?
    property ElementHandlerState[Obj: TOSWBaseGuiControl]: string read GetElementHandlerState write SetElementHandlerState;
    property DelayTimeExec[Index: Integer]: TDelayTimeExec read GetDelayTimeExec; // ?
    property CameraControl: TOSWBaseGuiControl read FCameraControl write FCameraControl; // ?
    property ClickCount: Integer read FClickCount write FClickCount; // ?
    property DelayExecList: TPersistentObjectList read FDelayExecList write FDelayExecList; // ?
    property DelayFreeList: TPersistentObjectList read FDelayFreeList write FDelayFreeList; // ?
    property DoubleTime: Single read FDoubleTime write FDoubleTime; // ?
    property EventInfo: Byte read FEventInfo write FEventInfo; // ?
    property EventList: TPersistentObjectList read FEventList write FEventList; // ?
    property EventSender: TObject read FEventSender write FEventSender; // ?
    property FreeList: TPersistentObjectList read FFreeList write FFreeList; // ?
    property GuiFileName: string read FGuiFileName write FGuiFileName; // ?
    property HintElement: TComponent read FHintElement write FHintElement; // ?
    property HintTime: Single read FHintTime write FHintTime; // ?
    property HintWaitDelay: Single read FHintWaitDelay write FHintWaitDelay; // ?
    property KeyDoubleDelay: Single read FKeyDoubleDelay write FKeyDoubleDelay; // ?
    property KeyRepeatDelay: Single read FKeyRepeatDelay write FKeyRepeatDelay; // ?
    property KeyRepeatTime: Single read FKeyRepeatTime write FKeyRepeatTime; // ?
    property LastKey: Word read FLastKey write FLastKey; // ?
    property LastObject: TObject read FLastObject write FLastObject; // ?
    property LastShift: TShiftState read FLastShift write FLastShift; // ?
    property Layer2B0: TXGuiLayer read FLayer2B0 write FLayer2B0; // ?
    property Layer2B4: TXGuiLayer read FLayer2B4 write FLayer2B4; // ?
    property Layer2B8: TXGuiLayer read FLayer2B8 write FLayer2B8; // ?
    property MiniMap: TXMiniMap read FMiniMap write SetMiniMap;
    property MouseButton: Pointer read FMouseButton write FMouseButton; // ?
    property MouseWheelDelta: Integer read FMouseWheelDelta write FMouseWheelDelta; // ?
    property MouseX: Integer read FMouseX write FMouseX; // ?
    property MouseY: Integer read FMouseY write FMouseY; // ?
    property NeedRecreate: Boolean read FNeedRecreate write FNeedRecreate; // ?
    property PrevMouseX: Integer read FPrevMouseX write FPrevMouseX; // ?
    property PrevMouseY: Integer read FPrevMouseY write FPrevMouseY; // ?
    property ProgressControl: TXProgressControl read FProgressControl write FProgressControl; // ?
    property ProgressEnabled: Boolean read FProgressEnabled write FProgressEnabled; // ?
    property ProgressInterval: Integer read FProgressInterval write FProgressInterval; // ?
    property ProgressTime: Double read FProgressTime write FProgressTime; // ?
    property Project: TObject read FProject write SetProject;
    property Shortcuts: TPersistentObjectList read FShortcuts write FShortcuts; // ?
    property StateMachine: TXStateMachine read FStateMachine write FStateMachine; // ?
    property StateOnAfterFullLoadMap: string read FStateOnAfterFullLoadMap write FStateOnAfterFullLoadMap; // ?
    property StateOnAfterLoadMap: string read FStateOnAfterLoadMap write FStateOnAfterLoadMap; // ?
    property StateOnAfterSaveMap: string read FStateOnAfterSaveMap write FStateOnAfterSaveMap; // ?
    property StateOnBeforeCmdExecute: string read FStateOnBeforeCmdExecute write FStateOnBeforeCmdExecute; // ?
    property StateOnBeforeLoadMap: string read FStateOnBeforeLoadMap write FStateOnBeforeLoadMap; // ?
    property StateOnBeforeSaveMap: string read FStateOnBeforeSaveMap write FStateOnBeforeSaveMap; // ?
    property StateOnBeforeSWallProcess: string read FStateOnBeforeSWallProcess write FStateOnBeforeSWallProcess; // ?
    property StateOnBeginSelection: string read FStateOnBeginSelection write FStateOnBeginSelection; // ?
    property StateOnCameraDistance: string read FStateOnCameraDistance write FStateOnCameraDistance; // ?
    property StateOnCameraRotate: string read FStateOnCameraRotate write FStateOnCameraRotate; // ?
    property StateOnChange: string read FStateOnChange write FStateOnChange; // ?
    property StateOnClearSelection: string read FStateOnClearSelection write FStateOnClearSelection; // ?
    property StateOnClickGUI: string read FStateOnClickGUI write FStateOnClickGUI; // ?
    property StateOnCmdExecute: string read FStateOnCmdExecute write FStateOnCmdExecute; // ?
    property StateOnCreateGUI: string read FStateOnCreateGUI write FStateOnCreateGUI; // ?
    property StateOnDestroyGUI: string read FStateOnDestroyGUI write FStateOnDestroyGUI; // ?
    property StateOnEndSelection: string read FStateOnEndSelection write FStateOnEndSelection; // ?
    property StateOnGUIHookEvent: string read FStateOnGUIHookEvent write FStateOnGUIHookEvent; // ?
    property StateOnHintGUI: string read FStateOnHintGUI write FStateOnHintGUI; // ?
    property StateOnKeyDown: string read FStateOnKeyDown write FStateOnKeyDown; // ?
    property StateOnLanChange: string read FStateOnLanChange write FStateOnLanChange; // ?
    property StateOnMouseDown: string read FStateOnMouseDown write FStateOnMouseDown; // ?
    property StateOnMouseEnterGUI: string read FStateOnMouseEnterGUI write FStateOnMouseEnterGUI; // ?
    property StateOnMouseLeaveGUI: string read FStateOnMouseLeaveGUI write FStateOnMouseLeaveGUI; // ?
    property StateOnMouseMove: string read FStateOnMouseMove write FStateOnMouseMove; // ?
    property StateOnMouseUp: string read FStateOnMouseUp write FStateOnMouseUp; // ?
    property StateOnMouseWheel: string read FStateOnMouseWheel write FStateOnMouseWheel; // ?
    property StateOnPressGUI: string read FStateOnPressGUI write FStateOnPressGUI; // ?
    property StateOnPressMiniMap: string read FStateOnPressMiniMap write FStateOnPressMiniMap; // ?
    property StateOnProcessSelection: string read FStateOnProcessSelection write FStateOnProcessSelection; // ?
    property StateOnProgressGUI: string read FStateOnProgressGUI write FStateOnProgressGUI; // ?
    property StateOnResizeGUI: string read FStateOnResizeGUI write FStateOnResizeGUI; // ?
    property StateOnUnPressGUI: string read FStateOnUnPressGUI write FStateOnUnPressGUI; // ?
    property StateOnUpdateGUI: string read FStateOnUpdateGUI write FStateOnUpdateGUI; // ?
    property StateQueue: TStringList read FStateQueue write FStateQueue; // ?
    property UpdateRequest: Boolean read FUpdateRequest write FUpdateRequest; // ?
    property ProgressControlPriority: TThreadPriority write SetProgressControlPriority; // ?
    property LastDouble: TObject write SetLastDouble; // ?
  end;

  { InstanceSize 68 }
  TXProgressControl = class(TThread)
  public
    FOwner: TXBaseControl; // +40
    destructor Destroy; override; // @008E2F4C
    procedure ProgressGUI; // @008E2CF0
    procedure ProgressKey; // @008E2DBC
    constructor Create(AOwner: TXBaseControl); // @008E2F04
    property Owner: TXBaseControl read FOwner write FOwner; // ?
  end;

const
  ctXShortCutPressInfo: array[0..3] of string = (
    'spiNone', 'spiDown', 'spiUp', 'spiRepeat');

function StringToShortcutPress(S: string): TXShortCutPressInfo; // @008DC870

implementation

uses
  OSWApplicationFileIO, XMisc, OSWSerializer;


function StringToShortcutPress(S: string): TXShortCutPressInfo; {@008DC870}
begin
end;

procedure TXBaseControl.SetMiniMap(Value: TXMiniMap); {@008DC8D4}
begin
end;

function TXBaseControl.GetStateMachineFileName: string; {@008DC8EC}
begin
end;

procedure TXBaseControl.SetStateMachineFileName(const FileName: string); {@008DC914}
begin
end;

function TXBaseControl.GetOrCreateProgressControlThread: TXProgressControl; {@008DC928}
begin
end;

procedure TXBaseControl.DestroyProgressControlThread; {@008DC950}
begin
end;

procedure TXBaseControl.SetProgressControlThread(Value: Boolean); {@008DC9A4}
begin
end;

function TXBaseControl.GetProgressControlThread: Boolean; {@008DC9B4}
begin
end;

procedure TXBaseControl.SetProgressControlPriority(Value: TThreadPriority); {@008DC9D8}
begin
end;

constructor TXBaseControl.Create(AOwner: TComponent); {@008DC9EC}
begin
end;

destructor TXBaseControl.Destroy; {@008DCD74}
begin
end;

function TXBaseControl.MouseMove(Sender: TObject; Shift: TShiftState; Index, Index2: Integer): Boolean; {@008DCE34}
begin
end;

function TXBaseControl.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer): Boolean; {@008DCF1C}
begin
end;

function TXBaseControl.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer): Boolean; {@008DD04C}
begin
end;

function TXBaseControl.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; const MousePos: TPoint): Boolean; {@008DD0AC}
begin
end;

function TXBaseControl.FindChild(AObj, Target: TOSWBaseSceneObject): Boolean; {@008DD104}
begin
end;

function TXBaseControl.IsObjectDelayDestroy(Target: TObject): Boolean; {@008DD164}
begin
end;

procedure TXBaseControl.DoProgress(const ProgressTime: TProgressTimes); {@008DD1F4}
begin
end;

procedure TXBaseControl.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); {@008DD6E4}
begin
end;

procedure TXBaseControl.DeleteChildren; {@008DD7D4}
begin
end;

procedure TXBaseControl.ResetFonts(ABaseSceneObject: TOSWBaseSceneObject); {@008DD848}
begin
end;

function TXBaseControl.IsMiniMapUnderPoint(Index, Index2: Integer): Boolean; {@008DD910}
begin
end;

procedure TXBaseControl.StateMachineEvaluate; {@008DDA7C}
begin
end;

procedure TXBaseControl.ExecuteState(Index: Integer); {@008DDAAC}
begin
end;

procedure TXBaseControl.DoCreateGUI; {@008DDAE0}
begin
end;

procedure TXBaseControl.DoDestroyGUI; {@008DDBE4}
begin
end;

procedure TXBaseControl.DoUpdateGUI; {@008DDC14}
begin
end;

procedure TXBaseControl.DoOnPressGUI; {@008DDC44}
begin
end;

procedure TXBaseControl.DoOnGUIHookEvent; {@008DDC74}
begin
end;

procedure TXBaseControl.DoOnBeforeLoadMap; {@008DDCA4}
begin
end;

procedure TXBaseControl.DoOnAfterLoadMap; {@008DDCD4}
begin
end;

procedure TXBaseControl.DoOnAfterFullLoadMap; {@008DDD04}
begin
end;

procedure TXBaseControl.DoOnBeforeSaveMap; {@008DDD34}
begin
end;

procedure TXBaseControl.DoOnAfterSaveMap; {@008DDD64}
begin
end;

procedure TXBaseControl.DoOnUnPressGUI; {@008DDD94}
begin
end;

procedure TXBaseControl.DoOnClickGUI; {@008DDDC4}
begin
end;

procedure TXBaseControl.DoProgressGUI; {@008DDDF4}
begin
end;

procedure TXBaseControl.DoOnPressMiniMap(Press: Integer; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); {@008DDE24}
begin
end;

procedure TXBaseControl.DoResizeGUI; {@008DE068}
begin
end;

procedure TXBaseControl.DoOnMouseMove; {@008DE14C}
begin
end;

procedure TXBaseControl.DoOnMouseDown; {@008DE17C}
begin
end;

procedure TXBaseControl.DoOnMouseUp; {@008DE1AC}
begin
end;

procedure TXBaseControl.DoOnHintGUI; {@008DE1DC}
begin
end;

procedure TXBaseControl.DoOnChangeGUI; {@008DE2C0}
begin
end;

procedure TXBaseControl.DoOnLanChangeServersList(Sender: TXLan); {@008DE2F0}
begin
end;

procedure TXBaseControl.DoOnLanClientInfoChanged(Sender: TXLan; Client: TXLanClientInfoBase); {@008DE328}
begin
end;

procedure TXBaseControl.DoOnLanParserReceive(Sender: TXLan; Client: TXLanClientInfoBase); {@008DE3AC}
begin
end;

procedure TXBaseControl.DoOnLanError(Sender: TXLan; Client: TXLanClientInfoBase); {@008DE430}
begin
end;

procedure TXBaseControl.DoOnLanUserConnect(Sender: TXLan; Client: TXLanClientInfoBase); {@008DE4B4}
begin
end;

procedure TXBaseControl.DoOnLanUserDisconnect(Sender: TXLan; Client: TXLanClientInfoBase); {@008DE538}
begin
end;

procedure TXBaseControl.DoOnLanTerminated(Sender: TXLan; Id: Integer); {@008DE5BC}
begin
end;

procedure TXBaseControl.DoOnLanReady(Sender: TXLan); {@008DE654}
begin
end;

procedure TXBaseControl.DoOnLanCommand(Sender: TXLan; Info: TLanEvent); {@008DE68C}
begin
end;

procedure TXBaseControl.DoOnLanInvalidSynch(Sender: TXLan; Id: Integer); {@008DE6C8}
begin
end;

procedure TXBaseControl.DoOnLanGenerate(Sender: TXLan); {@008DE70C}
begin
end;

procedure TXBaseControl.DoOnLanLoaded(Sender: TXLan; Client: TXLanClientInfoBase); {@008DE744}
begin
end;

procedure TXBaseControl.DoShortcutGUI(Item: TXShortCutInfo); {@008DE798}
begin
end;

procedure TXBaseControl.UnPress(Sender: TObject); {@008DE988}
begin
end;

procedure TXBaseControl.OnPress(Sender: TObject); {@008DEBEC}
begin
end;

procedure TXBaseControl.OnClick(Sender: TObject); {@008DEE58}
begin
end;

procedure TXBaseControl.OnElementMouseDown(Sender: TObject; AValue: TMouseButton; Shift: TShiftState; Index, Index2: Integer); {@008DF0BC}
begin
end;

procedure TXBaseControl.OnElementMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer); {@008DF0C8}
begin
end;

procedure TXBaseControl.OnElementMouseEnter(Sender: TObject); {@008DF0D4}
begin
end;

procedure TXBaseControl.OnElementMouseLeave(Sender: TObject); {@008DF1EC}
begin
end;

procedure TXBaseControl.OnSelectItem(Sender: TObject); {@008DF300}
begin
end;

procedure TXBaseControl.OnFadeIn(Sender: TObject); {@008DF438}
begin
end;

procedure TXBaseControl.OnFadeOut(Sender: TObject); {@008DF590}
begin
end;

procedure TXBaseControl.OnFadeFreeze(Sender: TObject); {@008DF6E8}
begin
end;

procedure TXBaseControl.OnScroll(Sender: TObject); {@008DF844}
begin
end;

procedure TXBaseControl.ProgressKeyDown(var Key: Word; Shift: TShiftState); {@008DF984}
begin
end;

procedure TXBaseControl.ProgressKeyRepeat(var Key: Word; Shift: TShiftState); {@008DFAB0}
begin
end;

procedure TXBaseControl.ProgressKeyup(var Key: Word; Shift: TShiftState); {@008DFBDC}
begin
end;

procedure TXBaseControl.LoadFromFile(const FileName: string); {@008DFD08}
begin
end;

procedure TXBaseControl.LoadFromStream(Stream: TStream); {@008DFDB4}
begin
end;

procedure TXBaseControl.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  if FileCreateValid(S) then
  begin
    Stream := CreateFileStream(S, fmCreate);
    try
      SaveToStream(Stream);
      FGuiFileName := ApplicationRelFilePath(S);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXBaseControl.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    Section.WriteAsString('StateMachineFileName', StateMachineFileName);
    Section.WriteAsString('StateCreateGUI', FStateOnCreateGUI);
    Section.WriteAsString('StateDestroyGUI', FStateOnDestroyGUI);
    Section.WriteAsString('StateUpdateGUI', FStateOnUpdateGUI);
    Section.WriteAsString('StateOnPressGUI', FStateOnPressGUI);
    Section.WriteAsString('StateOnUnPressGUI', FStateOnUnPressGUI);
    Section.WriteAsString('StateOnClickGUI', FStateOnClickGUI);
    Section.WriteAsString('StateOnMouseEnterGUI', FStateOnMouseEnterGUI);
    Section.WriteAsString('StateOnMouseLeaveGUI', FStateOnMouseLeaveGUI);
    Section.WriteAsString('StateOnMouseMove', FStateOnMouseMove);
    Section.WriteAsString('StateOnMouseDown', FStateOnMouseDown);
    Section.WriteAsString('StateOnMouseUp', FStateOnMouseUp);
    Section.WriteAsString('StateOnClearSelection', FStateOnClearSelection);
    Section.WriteAsString('StateOnProcessSelection', FStateOnProcessSelection);
    Section.WriteAsString('StateOnBeginSelection', FStateOnBeginSelection);
    Section.WriteAsString('StateOnEndSelection', FStateOnEndSelection);
    Section.WriteAsString('StateOnCameraRotate', FStateOnCameraRotate);
    Section.WriteAsString('StateOnCameraDistance', FStateOnCameraDistance);
    Section.WriteAsString('StateOnCmdExecute', FStateOnCmdExecute);
    Section.WriteAsString('StateOnBeforeCmdExecute', FStateOnBeforeCmdExecute);
    Section.WriteAsString('StateOnBeforeSWallProcess', FStateOnBeforeSWallProcess);
    Section.WriteAsString('StateProgressGUI', FStateOnProgressGUI);
    Section.WriteAsString('StateOnPressMiniMap', FStateOnPressMiniMap);
    Section.WriteAsString('StateResizeGUI', FStateOnResizeGUI);
    Section.WriteAsString('StateOnKeyDown', FStateOnKeyDown);
    Section.WriteAsString('StateOnHintGUI', FStateOnHintGUI);
    Section.WriteAsString('StateOnChange', FStateOnChange);
    Section.WriteAsString('StateOnLanChange', FStateOnLanChange);
    Section.WriteAsString('StateOnGUIHookEvent', FStateOnGUIHookEvent);
    Section.WriteAsString('StateOnBeforeLoadMap', FStateOnBeforeLoadMap);
    Section.WriteAsString('StateOnAfterLoadMap', FStateOnAfterLoadMap);
    Section.WriteAsString('StateOnAfterFullLoadMap', FStateOnAfterFullLoadMap);
    Section.WriteAsString('StateOnBeforeSaveMap', FStateOnBeforeSaveMap);
    Section.WriteAsString('StateOnAfterSaveMap', FStateOnAfterSaveMap);
    Section.WriteAsInteger('ProgressInterval', FProgressInterval);
    Section.WriteAsDouble('ProgressDeltaTime', FProgressTime);
    Section.WriteAsBoolean('ProgressEnabled', FProgressEnabled);
    Section.WriteAsInteger('DefaultCursorIndex', FDefaultCursorIndex);
    Section.WriteAsSingle('KeyRepeatDelay', FKeyRepeatDelay);
    Section.WriteAsSingle('KeyDoubleDelay', FKeyDoubleDelay);
    Section.WriteAsSingle('HintWaitDelay', FHintWaitDelay);
    Section.WriteAsString('StateOnMouseWheel', FStateOnMouseWheel);
    Parser.SaveToStream(Stream);
    Parser.Free;
  end;
end;

procedure TXBaseControl.LoadFromBinStream(Stream: TStream); {@008E1164}
begin
end;

procedure TXBaseControl.SaveToBinStream(Stream: TStream); {@008E11D4}
begin
end;

procedure TXBaseControl.SetupCmdElement(Button: TXButton; Cmd: TXCmd); {@008E1208}
begin
end;

function TXBaseControl.AddNewElement(const StyleName, ElementName: string; Tag: Integer): TXButton; {@008E12DC}
begin
end;

function TXBaseControl.AddNewElementParent(const StyleName, ElementName: string; Tag: Integer; Owner: TOSWBaseSceneObject): TXButton; {@008E12F8}
begin
end;

function TXBaseControl.AddNewElementByClassName(const ElementName, ClassName: string; Tag: Integer): TOSWBaseGuiControl; {@008E13DC}
begin
end;

function TXBaseControl.AddNewElementByClassNameParent(const ElementName, ClassName: string; Tag: Integer; Owner: TOSWBaseSceneObject): TOSWBaseGuiControl; {@008E13F8}
begin
end;

function TXBaseControl.AddNewElementLayer(Parent: TXButton; StyleName: string): TXButton; {@008E1668}
begin
end;

procedure TXBaseControl.ClearElements; {@008E16F0}
begin
end;

procedure TXBaseControl.DelayClearElements; {@008E1730}
begin
end;

function TXBaseControl.ElementUnderMouse: TOSWBaseGuiControl; {@008E1858}
begin
end;

function TXBaseControl.TestElementUnderMouse: TOSWBaseGuiControl; {@008E1880}
begin
end;

function TXBaseControl.UpdateElementUnderMouse: TOSWBaseGuiControl; {@008E1894}
begin
end;

procedure TXBaseControl.DoClearSelection; {@008E18AC}
begin
end;

procedure TXBaseControl.DoBeginSelection; {@008E18DC}
begin
end;

procedure TXBaseControl.DoEndSelection; {@008E190C}
begin
end;

procedure TXBaseControl.DoAfterCommandExecute(Item: TXCmd); {@008E193C}
begin
end;

function TXBaseControl.DoBeforeCommandExecute(Item: TXCmd): Boolean; {@008E19D0}
begin
end;

procedure TXBaseControl.DoBeforesWallProcess; {@008E1A80}
begin
end;

procedure TXBaseControl.DoOnProcessSelection(Dot: Boolean); {@008E1AB0}
begin
end;

procedure TXBaseControl.DoOnCameraRotate; {@008E1B40}
begin
end;

procedure TXBaseControl.DoOnCameraDistance; {@008E1B70}
begin
end;

procedure TXBaseControl.DoOnKeyDown; {@008E1BA0}
begin
end;

procedure TXBaseControl.RegisterShortcut(const Shortcut, IgnoreShift: string; P4: Byte; const Name, State: string; Tag: Integer; IgnoreFocus: Byte); {@008E1BD0}
begin
end;

procedure TXBaseControl.UnregisterShortcut(Name: string); {@008E1D10}
begin
end;

procedure TXBaseControl.UnregisterAllShortcuts; {@008E1DB4}
begin
end;

procedure TXBaseControl.EmulateShortcut(Name: string); {@008E1DC8}
begin
end;

function TXBaseControl.GetShortcutsByName(Name: string): TXShortCutInfo; {@008E1E20}
begin
end;

procedure TXBaseControl.ProgressShortcuts; {@008E1EA8}
begin
end;

procedure TXBaseControl.SetLastDouble(Obj: TObject); {@008E2070}
begin
end;

function TXBaseControl.IsDoubleObject(Obj: TObject): Boolean; {@008E209C}
begin
end;

procedure TXBaseControl.InternalHookEvent(Sender: TOSWBaseGuiControl; AGuiEvent: TOSWGuiEvent); {@008E20B0}
begin
end;

procedure TXBaseControl.SetProject(AProject: TObject); {@008E21A8}
begin
end;

procedure TXBaseControl.StoreElementToFile(Obj: TOSWBaseGuiControl; const FileName: string); {@008E21B0}
begin
end;

procedure TXBaseControl.SetupElementFromFile(Obj: TOSWBaseGuiControl; const FileName: string); {@008E2214}
begin
end;

procedure TXBaseControl.SetElementHandlerState(Obj: TOSWBaseGuiControl; const StateName: string); {@008E2298}
begin
end;

function TXBaseControl.GetElementHandlerState(Obj: TOSWBaseGuiControl): string; {@008E22C8}
begin
end;

function TXGUICameraControl.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer): Boolean; {@008E2300}
begin
end;

function TXGUICameraControl.MouseMove(Sender: TObject; Shift: TShiftState; Index, Index2: Integer): Boolean; {@008E230C}
begin
end;

function TXGUICameraControl.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; Index, Index2: Integer): Boolean; {@008E2424}
begin
end;

function TXBaseControl.LoadBitmapToMaterial(const Material: string; AValue: TGraphic): Boolean; {@008E2430}
begin
end;

function TXBaseControl.SetMinimapTextureToMaterial(const Material: string): Boolean; {@008E24D0}
begin
end;

procedure TXBaseControl.DelayRemoveElement(Obj: TOSWBaseGuiControl); {@008E2598}
begin
end;

function TXBaseControl.AddDelayTimeFree(Obj: TOSWBaseGuiControl; Time: Single): TDelayTimeFree; {@008E25E4}
begin
end;

procedure TXBaseControl.ProgressDelayTimeFree(const progressTime: TProgressTimes); {@008E262C}
begin
end;

function TXBaseControl.IsDelayTimeFree(Obj: TOSWBaseGuiControl): Boolean; {@008E2694}
begin
end;

procedure TXBaseControl.RemoveDelayTimeFree(Obj: TOSWBaseGuiControl); {@008E26E0}
begin
end;

procedure TXBaseControl.AddDelayState(const S: string; Unique, First: Boolean); {@008E2724}
begin
end;

procedure TXBaseControl.RemoveDelayState(const S: string); {@008E2774}
begin
end;

function TXBaseControl.FindDelayState(const S: string): Integer; {@008E27C8}
begin
end;

procedure TXBaseControl.EvaluateDelayStates; {@008E27D4}
begin
end;

procedure TXBaseControl.SetEvent(Info: TOSWGuiEvent; Sender: TOSWBaseGuiControl); {@008E285C}
begin
end;

procedure TXBaseControl.AddSender(Obj: TOSWBaseGuiControl); {@008E286C}
begin
end;

procedure TXBaseControl.ClearEvents; {@008E2894}
begin
end;

function TXBaseControl.EventToParent(Obj: TOSWBaseGuiControl): Boolean; {@008E28B4}
begin
end;

function TXBaseControl.EventToInherited(Obj: TOSWBaseGuiControl): Boolean; {@008E292C}
begin
end;

function TXBaseControl.IsEventAccepted(Obj: TOSWBaseGuiControl): Boolean; {@008E29B4}
begin
end;

procedure TXBaseControl.EventAccepted(Obj: TOSWBaseGuiControl); {@008E29D0}
begin
end;

function TXBaseControl.AddDelayTimeExec(const State: string; Value: Single; Value2: Boolean): Integer; {@008E29D8}
begin
end;

procedure TXBaseControl.DeleteDelayTimeExec(Index: Integer; Evaluate: Boolean); {@008E2A44}
begin
end;

procedure TXBaseControl.ClearDelayTimeExec(Evaluate: Boolean); {@008E2A78}
begin
end;

function TXBaseControl.FindDelayTimeExec(const State: string): Integer; {@008E2AA0}
begin
end;

procedure TXBaseControl.EvaluateDelayTimeExec(Index: Integer); {@008E2AEC}
begin
end;

procedure TXBaseControl.EvaluateDelayTimeExec; {@008E2B64}
begin
end;

procedure TXBaseControl.ProgressDelayTimeExec(const progressTime: TProgressTimes); {@008E2B8C}
begin
end;

function TXBaseControl.NextDelayTimeExec: TDelayTimeExec; {@008E2BEC}
begin
end;

function TXBaseControl.NextStateDelayTimeExec: string; {@008E2C8C}
begin
end;

function TXBaseControl.NextTimeDelayTimeExec: Single; {@008E2CB4}
begin
end;

function TXBaseControl.GetDelayTimeExec(Index: Integer): TDelayTimeExec; {@008E2CD0}
begin
end;

procedure TXProgressControl.ProgressGUI; {@008E2CF0}
begin
end;

procedure TXProgressControl.ProgressKey; {@008E2DBC}
begin
end;

constructor TXProgressControl.Create(AOwner: TXBaseControl); {@008E2F04}
begin
end;

destructor TXProgressControl.Destroy; {@008E2F4C}
begin
end;

end.

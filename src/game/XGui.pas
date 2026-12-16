unit XGui;

interface

uses Classes, OSWGui, OSWPersistentClasses, OSWScene, XGuiLayer, XGuiScroll,
  XMiniMap, XStateMachine, Types, Controls, XCmd, XButton, Graphics, OSWState, OSWMisc, XLan, XLanCommands, OSWTexture;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

type
  TXProgressControl = class;

  TDelayTimeExec = class(TObject) // @size $0C
  public
    RemainingTime: Single; // @offset $04
    State: AnsiString; // @offset $08
  end;

  TDelayTimeFree = class(TObject) // @size $0C
  public
    RemainingTime: Single; // @offset $04
    Control: TOSWBaseGuiControl; // @offset $08
  end;

  TXShortCutPressInfo = (spiNone, spiDown, spiUp, spiDownRepeat); // @size $01

  TXShortCutInfo = class(TObject) // @size $30
  public
    KeyCode: Byte; // @offset $04
    KeyName: AnsiString; // @offset $08
    Shift: TShiftState; // @offset $0C
    State: AnsiString; // @offset $10
    Tag: Integer; // @offset $14
    PressKind: TXShortCutPressInfo; // @offset $18
    Name: AnsiString; // @offset $1C
    KeyState: Byte; // @offset $20
    AllowWhileTyping: Boolean; // @offset $21
    ExcludedShift: TShiftState; // @offset $22
    FUnknown28: Int64; // @offset $28
  end;

  TXGUICameraControl = class(TOSWBaseGuiControl) // @size $188
  public
    function MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean; override; // @addr $770920 @slot $11C
    function MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean; override; // @addr $770A44 @slot $120
    function MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean; override; // @addr $77092C @slot $124
  end;

  TXBaseControl = class(TXGuiLayer) // @size $3AC
  public
    procedure SetMiniMap(Value: TXMiniMap); // @addr $76B7B4
  public
    FShortcuts: TPersistentObjectList; // @offset $280
    FLastKey: Word; // @offset $284
    FLastKeyShift: TShiftState; // @offset $286
    FKeyRepeatDelay: Single; // @offset $288
    FKeyDoubleDelay: Single; // @offset $28C
    FHintWaitDelay: Single; // @offset $290
    FKeyRepeatTimer: Single; // @offset $294
    FKeyDoubleTimer: Single; // @offset $298
    FHintTimer: Single; // @offset $29C
    FLastPress: TObject; // @offset $2A0
    FPressCount: Integer; // @offset $2A4
    FHintControl: TOSWBaseGuiControl; // @offset $2A8
    FCameraControl: TOSWBaseGuiControl; // @offset $2AC
    FBottomLayer: TXGuiLayer; // @offset $2B0
    FInputLayer: TXGuiLayer; // @offset $2B4
    FTopLayer: TXGuiLayer; // @offset $2B8
    FMiniMap: TXMiniMap; // @offset $2BC
    FStateMachine: TXStateMachine; // @offset $2C0
    FStateOnCreateGUI: AnsiString; // @offset $2C4
    FStateOnDestroyGUI: AnsiString; // @offset $2C8
    FStateOnUpdateGUI: AnsiString; // @offset $2CC
    FStateOnPressGUI: AnsiString; // @offset $2D0
    FStateOnUnPressGUI: AnsiString; // @offset $2D4
    FStateOnClickGUI: AnsiString; // @offset $2D8
    FStateOnProgressGUI: AnsiString; // @offset $2DC
    FStateOnPressMiniMap: AnsiString; // @offset $2E0
    FStateOnResizeGUI: AnsiString; // @offset $2E4
    FStateOnMouseEnterGUI: AnsiString; // @offset $2E8
    FStateOnMouseLeaveGUI: AnsiString; // @offset $2EC
    FStateOnMouseMove: AnsiString; // @offset $2F0
    FStateOnMouseDown: AnsiString; // @offset $2F4
    FStateOnMouseUp: AnsiString; // @offset $2F8
    FStateOnHintGUI: AnsiString; // @offset $2FC
    FStateOnClearSelection: AnsiString; // @offset $300
    FStateOnProcessSelection: AnsiString; // @offset $304
    FStateOnBeginSelection: AnsiString; // @offset $308
    FStateOnEndSelection: AnsiString; // @offset $30C
    FStateOnCameraRotate: AnsiString; // @offset $310
    FStateOnCameraDistance: AnsiString; // @offset $314
    FStateOnCmdExecute: AnsiString; // @offset $318
    FStateOnBeforeCmdExecute: AnsiString; // @offset $31C
    FStateOnBeforeSWallProcess: AnsiString; // @offset $320
    FStateOnKeyDown: AnsiString; // @offset $324
    FStateOnChange: AnsiString; // @offset $328
    FStateOnLanChange: AnsiString; // @offset $32C
    FStateOnGUIHookEvent: AnsiString; // @offset $330
    FStateOnBeforeLoadMap: AnsiString; // @offset $334
    FStateOnAfterLoadMap: AnsiString; // @offset $338
    FStateOnAfterFullLoadMap: AnsiString; // @offset $33C
    FStateOnBeforeSaveMap: AnsiString; // @offset $340
    FStateOnAfterSaveMap: AnsiString; // @offset $344
    FProgressInterval: Integer; // @offset $348
    FProgressDeltaTime: Double; // @offset $350
    FProgressEnabled: Boolean; // @offset $358
    FStatePending: Boolean; // @offset $359
    FProject: TObject; // @offset $35C
    FPreviousMouseX: Integer; // @offset $360
    FPreviousMouseY: Integer; // @offset $364
    FMouseX: Integer; // @offset $368
    FMouseY: Integer; // @offset $36C
    FMouseButton: TMouseButton; // @offset $370
    FFileName: AnsiString; // @offset $374
    FMouseDownPosition: TPoint; // @offset $378
    FRestartPending: Boolean; // @offset $380
    FRemovedControls: TPersistentObjectList; // @offset $384
    FDelayedStates: TStringList; // @offset $388
    FDeferredChanges: TPersistentObjectList; // @offset $38C
    FEventKind: TOSWGuiEvent; // @offset $390
    FEventControls: TPersistentObjectList; // @offset $394
    FSender: PtrInt; // @offset $398
    FTimedStates: TPersistentObjectList; // @offset $39C
    FStateOnMouseWheel: AnsiString; // @offset $3A0
    FMouseWheelDelta: Integer; // @offset $3A4
    FProgressThread: TXProgressControl; // @offset $3A8
    procedure SetProject(Value: TObject); // @addr $7707C8
    procedure SetEvent(Kind: TOSWGuiEvent; Sender: TOSWBaseGuiControl); // @addr $770E7C
    procedure ClearEvents; // @addr $770EB4
    procedure AddSender(Control: TOSWBaseGuiControl); // @addr $770E8C
    procedure SetLastDouble(Sender: TObject); // @addr $770690
    function IsDoubleObject(Sender: TObject): Boolean; // @addr $7706BC
    procedure DoOnHintGUI; // @addr $76D0BC
    procedure DoOnPressMiniMap(Press: Integer; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $76CD04
    procedure UnPress(Sender: TObject); // @addr $76D868
    procedure OnPress(Sender: TObject); // @addr $76DACC
    procedure OnClick(Sender: TObject); // @addr $76DD38
    procedure OnElementMouseEnter(Sender: TObject); // @addr $76DFB4
    procedure OnElementMouseLeave(Sender: TObject); // @addr $76E0CC
    procedure OnSelectItem(Sender: TObject); // @addr $76E1E0
    procedure OnScroll(Sender: TObject); // @addr $76E724
    procedure OnElementMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $76DF9C
    procedure OnElementMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $76DFA8
    procedure OnFadeIn(Sender: TObject); // @addr $76E318
    procedure OnFadeOut(Sender: TObject); // @addr $76E470
    procedure OnFadeFreeze(Sender: TObject); // @addr $76E5C8
    procedure ProgressKeyDown(var Key: Word; Shift: TShiftState = []); // @addr $76E864
    procedure ProgressKeyRepeat(var Key: Word; Shift: TShiftState = []); // @addr $76E990
    procedure ProgressKeyUp(var Key: Word; Shift: TShiftState = []); // @addr $76EABC
    procedure EvaluateDelayTimeExec; overload; // @addr $771184 @identity EvaluateAllDelayTimeExec
    procedure ProgressDelayTimeExec(const Times: TProgressTimes); // @addr $7711AC
    function NextDelayTimeExec: TDelayTimeExec; // @addr $77120C
    function GetDelayTimeExec(Index: Integer): TDelayTimeExec; // @addr $7712F0
    constructor Create(AOwner: TComponent); override; // @addr $76B8CC @slot $2C
    destructor Destroy; override; // @addr $76BC54
    procedure DestroyProgressControlThread; // @addr $76B830
    function GetOrCreateProgressControlThread: TXProgressControl; // @addr $76B808
    function GetProgressControlPriority: TThreadPriority; // @addr $76B8A0
    function GetShortcutCount: Integer; // @unbound
    function GetShortcutsByIndex(Index: Integer): TXShortCutInfo; // @unbound
    function GetShortcutsByName(AName: AnsiString): TXShortCutInfo; // @addr $770440
    procedure DoShortcutGUI(Shortcut: TXShortCutInfo); // @addr $76D678
    function FindChild(Parent, Control: TOSWBaseSceneObject): Boolean; // @addr $76BFE4
    function IsObjectDelayDestroy(Control: TObject): Boolean; // @addr $76C044
    procedure DelayRemoveElement(Control: TOSWBaseGuiControl); // @addr $770BB8
    procedure CleanDelayTimeFree; // @unbound
    procedure ProgressDelayTimeFree(const Times: TProgressTimes); // @addr $770C4C
    procedure DoAfterCommandExecute(Command: TXCmd); // @addr $76FF5C
    function DoBeforeCommandExecute(Command: TXCmd): Boolean; // @addr $76FFF0
    procedure DoOnProcessSelection(PointSelection: Boolean); // @addr $7700D0
    procedure DoOnLanChangeServersList(Sender: TXLan); // @addr $76D1D0
    procedure DoOnLanReady(Sender: TXLan); // @addr $76D534
    procedure DoOnLanCommand(Sender: TXLan; Event: TLanEvent); // @addr $76D56C
    procedure DoOnLanGenerate(Sender: TXLan); // @addr $76D5EC
    procedure DoOnLanClientInfoChanged(Sender: TXLan; Info: TXLanClientInfoBase); // @addr $76D208
    procedure DoOnLanParserReceive(Sender: TXLan; Info: TXLanClientInfoBase); // @addr $76D28C
    procedure DoOnLanError(Sender: TXLan; Info: TXLanClientInfoBase); // @addr $76D310
    procedure DoOnLanUserConnect(Sender: TXLan; Info: TXLanClientInfoBase); // @addr $76D394
    procedure DoOnLanUserDisconnect(Sender: TXLan; Info: TXLanClientInfoBase); // @addr $76D418
    procedure DoOnLanTerminated(Sender: TXLan; Tag: Integer); // @addr $76D49C
    procedure DoOnLanLoaded(Sender: TXLan; Info: TXLanClientInfoBase); // @addr $76D624
    procedure StoreElementToFile(Control: TOSWBaseGuiControl; const FileName: AnsiString); // @addr $7707D0
    procedure SetupElementFromFile(Control: TOSWBaseGuiControl; const FileName: AnsiString); // @addr $770834
    procedure DeleteChildren; override; // @addr $76C6B4 @slot $78
    procedure DoCreateGUI; // @addr $76C9C0
    procedure DoResizeGUI; // @addr $76CF48
    function GetStateMachineFileName: AnsiString; // @addr $76B7CC
    procedure SetStateMachineFileName(const FileName: AnsiString); // @addr $76B7F4
    procedure StateMachineEvaluate; // @addr $76C95C
    procedure DoDestroyGUI; // @addr $76CAC4
    procedure DoUpdateGUI; // @addr $76CAF4
    procedure DoOnPressGUI; // @addr $76CB24
    procedure DoOnGUIHookEvent; // @addr $76CB54
    procedure DoOnBeforeLoadMap; // @addr $76CB84
    procedure DoOnAfterLoadMap; // @addr $76CBB4
    procedure DoOnAfterFullLoadMap; // @addr $76CBE4
    procedure DoOnBeforeSaveMap; // @addr $76CC14
    procedure DoOnAfterSaveMap; // @addr $76CC44
    procedure DoOnUnPressGUI; // @addr $76CC74
    procedure DoOnClickGUI; // @addr $76CCA4
    procedure DoProgressGUI; // @addr $76CCD4
    procedure DoOnMouseDown; // @unbound
    procedure DoOnMouseUp; // @unbound
    procedure DoOnMouseEnterGUI; // @addr $76D02C
    procedure DoOnMouseLeaveGUI; // @addr $76D05C
    procedure DoOnMouseMove; // @addr $76D08C
    procedure DoOnChangeGUI; // @addr $76D1A0
    procedure DoClearSelection; // @addr $76FECC
    procedure DoBeginSelection; // @addr $76FEFC
    procedure DoEndSelection; // @addr $76FF2C
    procedure DoBeforeSWallProcess; // @addr $7700A0
    procedure DoOnCameraRotate; // @addr $770160
    procedure DoOnCameraDistance; // @addr $770190
    procedure DoOnKeyDown; // @addr $7701C0
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromStream(Stream: TStream); // @addr $76EC94
    procedure SetProgressControlThread(const V: Boolean); // @addr $76B884
    function GetProgressControlThread: Boolean; // @addr $76B894
    procedure Restart; // @addr $76C710
    procedure ClearElements; // @addr $76FD10
    procedure DelayClearElements; // @addr $76FD50
    function ElementUnderMouse: TOSWBaseGuiControl; // @addr $76FE78
    function TestElementUnderMouse: TOSWBaseGuiControl; // @addr $76FEA0
    function UpdateElementUnderMouse: TOSWBaseGuiControl; // @addr $76FEB4
    procedure UnregisterShortcut(AName: AnsiString); // @addr $770330
    procedure UnregisterAllShortcuts; // @addr $7703D4
    procedure EmulateShortcut(AName: AnsiString); // @addr $7703E8
    procedure ProgressShortcuts; // @addr $7704C8
    procedure RemoveDelayState(const State: AnsiString); // @addr $770D94
    procedure ClearDelayStates; // @addr $770DD0
    function CountDelayStates: Integer; // @addr $770DDC
    function FindDelayState(const State: AnsiString): Integer; // @addr $770DE8
    procedure EvaluateDelayStates; // @addr $770DF4
    procedure DeleteDelayTimeExec(const Ind: Integer; const Evaluate: Boolean); // @addr $771064
    procedure ClearDelayTimeExec(const Evaluate: Boolean); // @addr $771098
    function CountDelayTimeExec: Integer; // @addr $7710B4
    function FindDelayTimeExec(const State: AnsiString): Integer; // @addr $7710C0
    procedure EvaluateDelayTimeExec(const Ind: Integer); overload; // @addr $77110C
    function NextIndexDelayTimeExec: Integer; // @addr $771258
    function NextStateDelayTimeExec: AnsiString; // @addr $7712AC
    procedure SetProgressControlPriority(const V: TThreadPriority); // @addr $76B8B8
    function NextTimeDelayTimeExec: Single; // @addr $7712D4
    procedure LoadFromFile(const FileName: AnsiString); // @addr $76EBE8
    function AddNewElement(const buttonname, elementname: AnsiString; tag: Integer): TXButton; // @addr $76F8FC
    function AddNewElementByClassName(const elementname, classname: AnsiString; tag: Integer): TOSWBaseGuiControl; // @addr $76F9FC
    procedure AddDelayState(const State: AnsiString; Unique, First: Boolean); // @addr $770D44
    function AddDelayTimeExec(const State: AnsiString; const Time: Single; const Uniq: Boolean): Integer; // @addr $770FF8
    procedure SaveToBinStream(Stream: TStream); // @addr $76F7F4
    procedure LoadFromBinStream(Stream: TStream); // @addr $76F784
    function MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint): Boolean; // @addr $76BF8C
    procedure ExecuteState(Index: Integer); // @addr $76C98C
    procedure DoOnLanInvalidSynch(Sender: TXLan; ObjectID: Integer); // @addr $76D5A8
    function MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean; override; // @addr $76BDFC
    function MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean; override; // @addr $76BF2C
    function MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean; override; // @addr $76BD14
    function IsMiniMapUnderPoint(X, Y: Integer): Boolean; // @addr $76C7F0
    procedure SetupCmdElement(Button: TXButton; Command: TXCmd); // @addr $76F828
    function AddNewElementParent(const ButtonName, ElementName: AnsiString; Tag: Integer; Parent: TOSWBaseSceneObject): TXButton; // @addr $76F918
    function AddNewElementByClassNameParent(const ElementName, ClassName: AnsiString; Tag: Integer; Parent: TOSWBaseSceneObject): TOSWBaseGuiControl; // @addr $76FA18
    function AddNewElementLayer(Layer: TXButton; ButtonName: AnsiString): TXButton; // @addr $76FC88
    procedure SetElementHandlerState(Control: TOSWBaseGuiControl; const StateName: AnsiString); // @addr $7708B8
    function GetElementHandlerState(Control: TOSWBaseGuiControl): AnsiString; // @addr $7708E8
    procedure RegisterShortcut(const Shortcut, IgnoreShift: AnsiString; PressKind: TXShortCutPressInfo; Name, ExecuteState: AnsiString; Tag: Integer; IgnoreFocus: Boolean); // @addr $7701F0
    procedure ResetFonts(Parent: TOSWBaseSceneObject); // @addr $76C728
    function LoadBitmapToMaterial(const MaterialName: AnsiString; Graphic: TGraphic): Boolean; // @addr $770A50
    function SetMiniMapTextureToMaterial(const MaterialName: AnsiString): Boolean; // @addr $770AF0
    function AddDelayTimeFree(Control: TOSWBaseGuiControl; Delay: Single): TDelayTimeFree; // @addr $770C04
    function IsDelayTimeFree(Control: TOSWBaseGuiControl): Boolean; // @addr $770CB4
    procedure RemoveDelayTimeFree(Control: TOSWBaseGuiControl); // @addr $770D00
    function EventToParent(Control: TOSWBaseGuiControl): Boolean; // @addr $770ED4
    function EventToInherited(Control: TOSWBaseGuiControl): Boolean; // @addr $770F4C
    function IsEventAccepted(Control: TOSWBaseGuiControl): Boolean; // @addr $770FD4
    procedure EventAccepted(Control: TOSWBaseGuiControl); // @addr $770FF0
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $76C5C4 @slot $98
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $76C0D4 @slot $30
    procedure InternalHookEvent(Control: TOSWBaseGuiControl; EventCode: TOSWGuiEvent); override; // @addr $7706D0 @slot $118
  end;

  TXProgressControl = class(TThread) // @size $44
  public
    FControl: TXBaseControl; // @offset $40
    constructor Create(Control: TXBaseControl); // @addr $771524
    destructor Destroy; override; // @addr $77156C
    procedure Execute; override; // @addr $7714A0 @slot $04
    procedure ProgressGUI; // @addr $771310
    procedure ProgressKey; // @addr $7713DC
  end;

function StringToShortcutPress(Name: AnsiString): TXShortCutPressInfo; // @addr $76B750

const
  cTXShortCutPressInfo: array[TXShortCutPressInfo] of AnsiString =
    ('spiNone', 'spiDown', 'spiUp', 'spiRepeat'); // @addr $8FA55C

implementation

uses XTypes, OSWSerializer, XMisc, SysUtils, {$IFNDEF LINUX}Windows, {$ENDIF}XProject, XDScriptLan, XDScriptMisc, OSWKeyboard, XGuiComboBox, XGuiPageControl, XGuiBackground, XFont, XWideFont, debug, OSWApplicationFileIO{$IFDEF FPC}{$IFNDEF LINUX}, XLiveModSwitcher{$ENDIF}{$IFDEF CPUX86_64}, XScriptHandleTable{$ENDIF}{$ENDIF};

function GuiElementHandleStr(Obj: TObject): AnsiString;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := IntToStr(ScriptObjToHandle(Obj));
  {$ELSE}
  Result := IntToStr(PtrInt(Obj));
  {$ENDIF}{$ELSE}
  Result := IntToStr(PtrInt(Obj));
  {$ENDIF}
end;

{$IFDEF CPUX86_64}
{$IFDEF FPC}
procedure UnregisterGuiControlTree(Control: TOSWBaseSceneObject);
var
  I: Integer;
begin
  if Control = nil then Exit;
  for I := Control.GetCount - 1 downto 0 do
    UnregisterGuiControlTree(Control.Get(I));
  ScriptUnregisterObj(Control);
end;

procedure UnregisterGuiControlChildren(Control: TOSWBaseSceneObject);
var
  I: Integer;
begin
  if Control = nil then Exit;
  for I := Control.GetCount - 1 downto 0 do
    UnregisterGuiControlTree(Control.Get(I));
end;
{$ENDIF}
{$ENDIF}

{ @routine $76B750 StringToShortcutPress }
function StringToShortcutPress(Name: AnsiString): TXShortCutPressInfo;
var
  Kind: TXShortCutPressInfo;
begin
  for Kind := Low(TXShortCutPressInfo) to High(TXShortCutPressInfo) do
    if SameText(Name, cTXShortCutPressInfo[Kind]) then
    begin
      Result := Kind;
      Exit;
    end;
  Result := spiNone;
end;
{ @end $76B750 }

{ @routine $76B7B4 TXBaseControl_SetMiniMap }
procedure TXBaseControl.SetMiniMap(Value: TXMiniMap);
begin
  FMiniMap := Value;
  Insert(0, FMiniMap);
end;
{ @end $76B7B4 }

{ @routine $76B7CC TXBaseControl_GetStateMachineFileName }
function TXBaseControl.GetStateMachineFileName: AnsiString;
begin
  if Assigned(FStateMachine) then
    Result := FStateMachine.FFileScript
  else
    Result := '';
end;
{ @end $76B7CC }

{ @routine $76B7F4 TXBaseControl_SetStateMachineFileName }
procedure TXBaseControl.SetStateMachineFileName(const FileName: AnsiString);
begin
  if Assigned(FStateMachine) then
    FStateMachine.LoadFromTextFile(FileName);
end;
{ @end $76B7F4 }

{ @routine $76B808 TXBaseControl_GetOrCreateProgressControlThread }
function TXBaseControl.GetOrCreateProgressControlThread: TXProgressControl;
begin
  if FProgressThread = nil then FProgressThread := TXProgressControl.Create(Self);
  Result := FProgressThread;
end;
{ @end $76B808 }

{ @routine $76B830 TXBaseControl_DestroyProgressControlThread }
procedure TXBaseControl.DestroyProgressControlThread;
begin
  if FProgressThread <> nil then
  begin
    if not FProgressThread.Terminated then
    begin
      FProgressThread.Terminate;
      if FProgressThread.ThreadID <> GetCurrentThreadId then
      begin
        if FProgressThread.Suspended then
          FProgressThread.Resume;
        FProgressThread.WaitFor;
      end;
    end;
    FreeAndNil(FProgressThread);
  end;
end;
{ @end $76B830 }

{ @routine $76B884 TXBaseControl_SetProgressControlThread }
procedure TXBaseControl.SetProgressControlThread(const V: Boolean);
begin
  if V then GetOrCreateProgressControlThread else DestroyProgressControlThread;
end;
{ @end $76B884 }

{ @routine $76B894 TXBaseControl_GetProgressControlThread }
function TXBaseControl.GetProgressControlThread: Boolean;
begin
  Result := FProgressThread <> nil;
end;
{ @end $76B894 }

{ @routine $76B8A0 TXBaseControl_GetProgressControlPriority }
function TXBaseControl.GetProgressControlPriority: TThreadPriority;
begin
  if FProgressThread <> nil then
    Result := FProgressThread.Priority
  else
    Result := tpHigher;
end;
{ @end $76B8A0 }

{ @routine $76B8B8 TXBaseControl_SetProgressControlPriority }
procedure TXBaseControl.SetProgressControlPriority(const V: TThreadPriority);
begin
  if FProgressThread <> nil then
    FProgressThread.Priority := V;
end;
{ @end $76B8B8 }

{ @routine $76B8CC TXBaseControl_Create }
constructor TXBaseControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDeferredChanges := TPersistentObjectList.Create;
  FRemovedControls := TPersistentObjectList.Create;
  FDelayedStates := TStringList.Create;
  FDelayedStates.CaseSensitive := False;
  FInputLayer := TXGuiLayer(AddNewChild(TXGuiLayer));
  FTopLayer := TXGuiLayer(AddNewChild(TXGuiLayer));
  FBottomLayer := TXGuiLayer(AddNewChild(TXGuiLayer));
  FInputLayer.FInputOptions := [ceMouse];
  FBottomLayer.FInputOptions := [];
  FTopLayer.FInputOptions := [];
  FInputLayer.FOnMouseEnter := OnElementMouseEnter;
  FInputLayer.FOnMouseLeave := OnElementMouseLeave;
  FMiniMap := nil;
  FStateMachine := nil;
  FStateOnCreateGUI := '';
  FStateOnDestroyGUI := '';
  FStateOnUpdateGUI := '';
  FStateOnPressGUI := '';
  FStateOnUnPressGUI := '';
  FStateOnClickGUI := '';
  FStateOnProgressGUI := '';
  FStateOnPressMiniMap := '';
  FStateOnResizeGUI := '';
  FStateOnMouseEnterGUI := '';
  FStateOnMouseLeaveGUI := '';
  FStateOnMouseMove := '';
  FStateOnMouseDown := '';
  FStateOnMouseUp := '';
  FStateOnClearSelection := '';
  FStateOnProcessSelection := '';
  FStateOnBeginSelection := '';
  FStateOnEndSelection := '';
  FStateOnCameraRotate := '';
  FStateOnCameraDistance := '';
  FStateOnCmdExecute := '';
  FStateOnBeforeCmdExecute := '';
  FStateOnBeforeSWallProcess := '';
  FStateOnKeyDown := '';
  FStateOnHintGUI := '';
  FStateOnChange := '';
  FStateOnLanChange := '';
  FStateOnGUIHookEvent := '';
  FStateOnBeforeLoadMap := '';
  FStateOnAfterLoadMap := '';
  FStateOnAfterFullLoadMap := '';
  FStateOnBeforeSaveMap := '';
  FStateOnAfterSaveMap := '';
  FProgressInterval := 1000;
  FProgressDeltaTime := 0;
  FProgressEnabled := False;
  FStatePending := False;
  FShortcuts := TPersistentObjectList.Create;
  FLastKey := 0;
  FLastKeyShift := [];
  FKeyRepeatDelay := 0.2;
  FKeyDoubleDelay := 0.5;
  FHintWaitDelay := 1;
  FKeyRepeatTimer := 0;
  FKeyDoubleTimer := 0;
  FHintTimer := 0;
  FHintControl := nil;
  FLastPress := nil;
  FPressCount := 0;
  FCameraControl := nil;
  FEventKind := geNone;
  FEventControls := TPersistentObjectList.Create;
  FSender := 0;
  FTimedStates := TPersistentObjectList.Create;
  FStateOnMouseWheel := '';
  FMouseWheelDelta := 0;
  FProgressThread := nil;
end;
{ @end $76B8CC }

{ @routine $76BC54 TXBaseControl_Destroy }
destructor TXBaseControl.Destroy;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Idx: Integer;
{$ENDIF}{$ENDIF}
begin
  DestroyProgressControlThread;
  if ActiveDropDownComboBox <> nil then
    ActiveDropDownComboBox.CloseUp;
  ClearElements;
  UnregisterAllShortcuts;
  FreeAndNil(FShortcuts);
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  UnregisterGuiControlTree(FMiniMap);
  UnregisterGuiControlTree(FBottomLayer);
  UnregisterGuiControlTree(FInputLayer);
  UnregisterGuiControlTree(FTopLayer);
  for Idx := 0 to FRemovedControls.Count - 1 do
    UnregisterGuiControlTree(TOSWBaseSceneObject(FRemovedControls.List^[Idx]));
  for Idx := 0 to FDeferredChanges.Count - 1 do
    UnregisterGuiControlTree(TDelayTimeFree(FDeferredChanges.List^[Idx]).Control);
  ScriptUnregisterObj(Self);
  {$ENDIF}{$ENDIF}
  FreeAndNil(FMiniMap);
  FreeAndNil(FBottomLayer);
  FreeAndNil(FInputLayer);
  FreeAndNil(FTopLayer);
  FRemovedControls.CleanFree;
  FRemovedControls := nil;
  FDeferredChanges.CleanFree;
  FDeferredChanges := nil;
  FreeAndNil(FDelayedStates);
  FreeAndNil(FEventControls);
  FTimedStates.CleanFree;
  FTimedStates := nil;
  inherited Destroy;
end;
{ @end $76BC54 }

{ @routine $76BD14 TXBaseControl_MouseMove }
function TXBaseControl.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean;
begin
  FPreviousMouseX := FMouseX;
  FPreviousMouseY := FMouseY;
  FMouseX := X;
  FMouseY := Y;
  if ActiveDropDownComboBox <> nil then
  begin
    Result := ActiveDropDownComboBox.MouseMove(Sender, Shift, X, Y);
    if not Result then Result := inherited MouseMove(Sender, Shift, X, Y);
  end
  else Result := inherited MouseMove(Sender, Shift, X, Y);
  if (Shift * [ssLeft, ssRight, ssMiddle, ssDouble]) <> [] then FHintControl := nil;
  if (X <> FPreviousMouseX) or (FPreviousMouseY <> Y) then FHintTimer := FHintWaitDelay;
  DoOnMouseMove;
end;
{ @end $76BD14 }

{ @routine $76BDFC TXBaseControl_MouseDown }
function TXBaseControl.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean;
var
  HadComboBox: Boolean;
begin
  FMouseButton := Button;
  if (FLastPress is TXShortCutInfo) and (TXShortCutInfo(FLastPress).Shift * [ssLeft, ssRight, ssMiddle] <> []) then
  begin
    if Abs(FMouseDownPosition.X - X) > 2 then FLastPress := nil;
    if Abs(FMouseDownPosition.Y - Y) > 2 then FLastPress := nil;
  end;
  FMouseDownPosition := Types.Point(X, Y);
  if ActiveDropDownComboBox <> nil then
  begin
    HadComboBox := True;
    Result := ActiveDropDownComboBox.MouseDown(Sender, Button, Shift, X, Y);
    if Result then Exit;
  end
  else HadComboBox := False;
  Result := inherited MouseDown(Sender, Button, Shift, X, Y);
  if HadComboBox and (ActiveDropDownComboBox <> nil) and
    ((GetControlUnderMouse = nil) or not GetControlUnderMouse.IsOwner(ActiveDropDownComboBox)) then
    ActiveDropDownComboBox.CloseUp;
end;
{ @end $76BDFC }

{ @routine $76BF2C TXBaseControl_MouseUp }
function TXBaseControl.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean;
begin
  FMouseButton := Button;
  if ActiveDropDownComboBox <> nil then
  begin
    Result := ActiveDropDownComboBox.MouseUp(Sender, Button, Shift, X, Y);
    if Result then Exit;
  end;
  Result := inherited MouseUp(Sender, Button, Shift, X, Y);
end;
{ @end $76BF2C }

{ @routine $76BF8C TXBaseControl_MouseWheel }
function TXBaseControl.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint): Boolean;
begin
  FMouseWheelDelta := WheelDelta;
  if (FStateOnMouseWheel <> '') and (FStateMachine <> nil) then
  begin
    FStateMachine.SwitchToState(FStateOnMouseWheel);
    StateMachineEvaluate;
    Result := True;
  end
  else Result := False;
end;
{ @end $76BF8C }

{ @routine $76BFE4 TXBaseControl_FindChild }
function TXBaseControl.FindChild(Parent, Control: TOSWBaseSceneObject): Boolean;
var
  Index: Integer;
begin
  Result := False;
  if (Parent = nil) or (Control = nil) then Exit;
  for Index := 0 to Parent.GetCount - 1 do
  begin
    if Parent.Get(Index) = Control then
      Result := True
    else
      Result := FindChild(Parent.Get(Index), Control);
    if Result then
      Break;
  end;
end;
{ @end $76BFE4 }

{ @routine $76C044 TXBaseControl_IsObjectDelayDestroy }
function TXBaseControl.IsObjectDelayDestroy(Control: TObject): Boolean;
var
  Index: Integer;
begin
  Result := False;
  if Control = nil then Exit;
  for Index := 0 to FRemovedControls.Count - 1 do
  begin
    if Control = FRemovedControls.List^[Index] then
      Result := True
    else
      Result := FindChild(TOSWBaseSceneObject(FRemovedControls.List^[Index]), TOSWBaseSceneObject(Control));
    if Result then
      Break;
  end;
  if not Result then
    for Index := 0 to FDeferredChanges.Count - 1 do
    begin
      if Control = TDelayTimeFree(FDeferredChanges.List^[Index]).Control then
        Result := True
      else
        Result := FindChild(TDelayTimeFree(FDeferredChanges.List^[Index]).Control, TOSWBaseSceneObject(Control));
      if Result then
        Break;
    end;
end;
{ @end $76C044 }

{ @routine $76C0D4 TXBaseControl_DoProgress }
procedure TXBaseControl.DoProgress(const Times: TProgressTimes);
var
  ProgressRemainder: Single;
  Shortcut: TXShortCutInfo;
  RepeatKey, NewKey: Boolean;
  KeyCode, Key: Word;
  Character: Char;
  Index: Integer;
begin
  if Scene <> nil then Scene.BeginLock;
  try
    if IsObjectDelayDestroy(FLastPress) then FLastPress := nil;
    if (FHintControl <> nil) and IsObjectDelayDestroy(FHintControl) then FHintControl := nil;
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    for Index := 0 to FRemovedControls.Count - 1 do
      UnregisterGuiControlTree(TOSWBaseSceneObject(FRemovedControls.List^[Index]));
    {$ENDIF}{$ENDIF}
    FRemovedControls.Clean;
    ProgressDelayTimeFree(Times);
  finally
    if Scene <> nil then Scene.EndLock;
  end;
  EvaluateDelayStates;
  if (FProject = nil) or (TXProject(FProject).FProjectMode <> pmRun) then Exit;
  if (Scene <> nil) and (Scene.CurrentBuffer <> nil) then
  begin
    SetLogicWidth(Scene.CurrentBuffer.Width);
    SetLogicHeight(Scene.CurrentBuffer.Height);
  end;
  FBottomLayer.SetLogicWidth(FLogicWidth);
  FBottomLayer.SetLogicHeight(FLogicHeight);
  FInputLayer.SetLogicWidth(FLogicWidth);
  FInputLayer.SetLogicHeight(FLogicHeight);
  FTopLayer.SetLogicWidth(FLogicWidth);
  FTopLayer.SetLogicHeight(FLogicHeight);
  if FRestartPending then
  begin
    DoDestroyGUI;
    DoCreateGUI;
    DoUpdateGUI;
    FRestartPending := False;
  end;
  RepeatKey := FKeyRepeatTimer <= 0;
  if RepeatKey then FKeyRepeatTimer := FKeyRepeatDelay;
  if (GetFocusedControl <> nil) and (ceKeyboard in GetFocusedControl.FInputOptions) then
  begin
    KeyCode := TOSWKeyboard.KeyPressed(0);
    if KeyCode > 0 then
    begin
      if KeyCode < 32 then
      begin
        Key := TOSWKeyboard.KeyPressed(32);
        if Key > 0 then KeyCode := Key;
      end;
      NewKey := False;
      if FLastKey <> KeyCode then
      begin
        if FLastKey <> 0 then
          GetFocusedControl.KeyUp(Self, FLastKey, FLastKeyShift);
        GetFocusedControl.KeyDown(Self, KeyCode, TOSWKeyboard.ShiftState);
        FKeyRepeatTimer := FKeyRepeatDelay * 10;
        NewKey := True;
      end;
      if RepeatKey or NewKey then
      begin
        GetFocusedControl.KeyRepeat(Self, KeyCode, TOSWKeyboard.ShiftState);
        {$IFDEF LINUX}
        Character := vLastKeyPress;
        vLastKeyPress := #0;
        {$ELSE}
        Character := TOSWKeyboard.VirtualKeyToChar(KeyCode);
        {$ENDIF}
        if Character <> #0 then GetFocusedControl.KeyPress(Self, Character);
      end;
      FLastKey := KeyCode;
      FLastKeyShift := TOSWKeyboard.ShiftState;
    end
    else if FLastKey <> 0 then
    begin
      GetFocusedControl.KeyUp(Self, FLastKey, FLastKeyShift);
      FLastKey := 0;
    end;
    if RepeatKey then
      for Index := FShortcuts.Count - 1 downto 0 do
        begin
          Shortcut := TXShortCutInfo(FShortcuts.List^[Index]);
          if (Shortcut.PressKind = spiDownRepeat) and (Shortcut.KeyState = 1) and Shortcut.AllowWhileTyping then
            DoShortcutGUI(Shortcut);
        end;
  end
  else if RepeatKey then
  begin
    if FStateOnKeyDown <> '' then
      for KeyCode := 1 to 255 do
        if TOSWKeyboard.IsKeyDown(KeyCode) then
        begin
          Key := KeyCode;
          ProgressKeyRepeat(Key, TOSWKeyboard.ShiftState);
        end;
    for Index := FShortcuts.Count - 1 downto 0 do
    begin
      Shortcut := TXShortCutInfo(FShortcuts.List^[Index]);
      if (Shortcut.PressKind = spiDownRepeat) and (Shortcut.KeyState = 1) then
        DoShortcutGUI(Shortcut);
    end;
  end;
  FKeyRepeatTimer := FKeyRepeatTimer - Times.DeltaTime;
  FKeyDoubleTimer := FKeyDoubleTimer - Times.DeltaTime;
  if FKeyDoubleTimer < 0 then
  begin
    FKeyDoubleTimer := 0;
    FLastPress := nil;
    FPressCount := 0;
  end;
  FHintTimer := FHintTimer - Times.DeltaTime;
  if FHintTimer < 0 then
  begin
    FHintTimer := 0;
    DoOnHintGUI;
  end;
  if FStatePending then StateMachineEvaluate;
  ProgressDelayTimeExec(Times);
  if FProgressEnabled and (FProgressInterval > 0) and FVisible then
  begin
    FProgressDeltaTime := FProgressDeltaTime + Times.DeltaTime * 1000 / FProgressInterval;
    if (FProgressDeltaTime > 1) and not GetProgressControlThread then
    begin
      ProgressRemainder := System.Frac(FProgressDeltaTime);
      DoProgressGUI;
      FProgressDeltaTime := ProgressRemainder;
    end;
  end;
  inherited DoProgress(Times);
  FPreviousMouseX := FMouseX;
  FPreviousMouseY := FMouseY;
end;
{ @end $76C0D4 }

{ @routine $76C5C4 TXBaseControl_DoRender }
procedure TXBaseControl.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if (Scene <> nil) and (Scene.CurrentBuffer <> nil) then
  begin
    SetLogicWidth(Scene.CurrentBuffer.Width);
    SetLogicHeight(Scene.CurrentBuffer.Height);
  end;
  FBottomLayer.SetLogicWidth(FLogicWidth);
  FBottomLayer.SetLogicHeight(FLogicHeight);
  FInputLayer.SetLogicWidth(FLogicWidth);
  FInputLayer.SetLogicHeight(FLogicHeight);
  FTopLayer.SetLogicWidth(FLogicWidth);
  FTopLayer.SetLogicHeight(FLogicHeight);
  inherited DoRender(RCI, RenderSelf, RenderChildren);
  if ActiveDropDownComboBox <> nil then ActiveDropDownComboBox.RenderComboBox(RCI);
end;
{ @end $76C5C4 }

{ @routine $76C6B4 TXBaseControl_DeleteChildren }
procedure TXBaseControl.DeleteChildren;
var
  Index: Integer;
  Child: TOSWBaseSceneObject;
begin
  FLastPress := nil;
  FHintControl := nil;
  FCameraControl := nil;
  for Index := GetCount - 1 downto 0 do
  begin
    Child := Get(Index);
    if (Child <> FBottomLayer) and (Child <> FInputLayer) and
      (Child <> FTopLayer) and (Child <> FMiniMap) then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      UnregisterGuiControlTree(Child);
      {$ENDIF}{$ENDIF}
      Child.Free;
    end;
  end;
end;
{ @end $76C6B4 }

{ @routine $76C710 TXBaseControl_Restart }
procedure TXBaseControl.Restart;
var
  Project: TXProject;
begin
  Project := TXProject(FProject);
  if (Project <> nil) and (Project.FProjectMode = pmRun) then
    FRestartPending := True;
end;
{ @end $76C710 }

{ @routine $76C728 TXBaseControl_ResetFonts }
procedure TXBaseControl.ResetFonts(Parent: TOSWBaseSceneObject);
var
  Root, Child: TOSWBaseSceneObject;
  Index: Integer;
  Font: TXFontItem;
  WideFont: TXWideFontItem;
begin
  if Parent = nil then Root := Self else Root := Parent;
  for Index := Root.GetCount - 1 downto 0 do
  begin
    Child := Root.Get(Index);
    if Child is TOSWBaseGuiTextControl then
    begin
      if FFonts <> nil then
        Font := FFonts.GetItemByName(TOSWBaseGuiTextControl(Child).FFont)
      else
        Font := nil;
      if Font <> nil then
      begin
        TOSWBaseGuiTextControl(Child).SetBitmapFont(Font.Font);
        TOSWBaseGuiTextControl(Child).SetVectorFont(nil);
      end
      else
      begin
        TOSWBaseGuiTextControl(Child).SetBitmapFont(nil);
        if FWideFonts <> nil then
          WideFont := FWideFonts.GetItemByID(TOSWBaseGuiTextControl(Child).FFont)
        else
          WideFont := nil;
        if WideFont <> nil then
          TOSWBaseGuiTextControl(Child).SetVectorFont(WideFont.GetFont)
        else TOSWBaseGuiTextControl(Child).SetVectorFont(nil);
      end;
    end;
    ResetFonts(Child);
  end;
end;
{ @end $76C728 }

{ @routine $76C7F0 TXBaseControl_IsMiniMapUnderPoint }
function TXBaseControl.IsMiniMapUnderPoint(X, Y: Integer): Boolean;
begin
  if (FMiniMap <> nil) and FMiniMap.FVisible and
    (X >= FMiniMap.GetAlignX - Round(FMiniMap.FWidth / 2)) and
    (X <= FMiniMap.GetAlignX - Round(FMiniMap.FWidth / 2) + FMiniMap.FWidth) and
    (Y >= FMiniMap.GetAlignY - Round(FMiniMap.FHeight / 2)) and
    (Y <= FMiniMap.GetAlignY - Round(FMiniMap.FHeight / 2) + FMiniMap.FHeight) then Result := True
  else Result := False;
end;
{ @end $76C7F0 }

{ @routine $76C95C TXBaseControl_StateMachineEvaluate }
procedure TXBaseControl.StateMachineEvaluate;
begin
  if Scene <> nil then Scene.BeginLock;
  try
    try
      if Assigned(FStateMachine) then
      begin
        FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
        FStateMachine.Evaluate;
      end;
    except
      on E: Exception do
      begin
        {$IFNDEF UTILITY}
        if Assigned(FStateMachine) then
          eLog('TXBaseControl.StateMachineEvaluate(%s) exception: %s: %s',
            [FStateMachine.GetCurrentStateName, E.ClassName, E.Message])
        else
          eLog('TXBaseControl.StateMachineEvaluate exception: %s: %s',
            [E.ClassName, E.Message]);
        {$ENDIF}
        raise;
      end;
    end;
  finally
    FStatePending := False;
    if Scene <> nil then Scene.EndLock;
  end;
end;
{ @end $76C95C }

{ @routine $76C98C TXBaseControl_ExecuteState }
procedure TXBaseControl.ExecuteState(Index: Integer);
var
  PreviousIndex: Integer;
begin
  if FStateMachine <> nil then
  begin
    PreviousIndex := FStateMachine.FCurrentStateIndex;
    FStateMachine.SwitchToStateByIndex(Index);
    FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
    try
      FStateMachine.Evaluate;
    finally
      FStateMachine.SetCurrentIndex(PreviousIndex);
    end;
  end;
end;
{ @end $76C98C }

{ @routine $76C9C0 TXBaseControl_DoCreateGUI }
procedure TXBaseControl.DoCreateGUI;
begin
  if (Scene <> nil) and (Scene.CurrentBuffer <> nil) then
  begin
    SetLogicWidth(Scene.CurrentBuffer.Width);
    SetLogicHeight(Scene.CurrentBuffer.Height);
  end;
  FBottomLayer.SetLogicWidth(FLogicWidth);
  FBottomLayer.SetLogicHeight(FLogicHeight);
  FInputLayer.SetLogicWidth(FLogicWidth);
  FInputLayer.SetLogicHeight(FLogicHeight);
  FTopLayer.SetLogicWidth(FLogicWidth);
  FTopLayer.SetLogicHeight(FLogicHeight);
  FHintControl := nil;
  FLastPress := nil;
  FPressCount := 0;
  FCameraControl := nil;
  if (FStateOnCreateGUI <> '') and (FStateMachine <> nil) then
  begin
    FStateMachine.SwitchToState(FStateOnCreateGUI);
    StateMachineEvaluate;
  end;
end;
{ @end $76C9C0 }

{ @routine $76CAC4 TXBaseControl_DoDestroyGUI }
procedure TXBaseControl.DoDestroyGUI;
begin
  if (FStateOnDestroyGUI <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnDestroyGUI);
    StateMachineEvaluate;
  end;
end;
{ @end $76CAC4 }

{ @routine $76CAF4 TXBaseControl_DoUpdateGUI }
procedure TXBaseControl.DoUpdateGUI;
begin
  if (FStateOnUpdateGUI <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnUpdateGUI);
    StateMachineEvaluate;
  end;
end;
{ @end $76CAF4 }

{ @routine $76CB24 TXBaseControl_DoOnPressGUI }
procedure TXBaseControl.DoOnPressGUI;
begin
  if (FStateOnPressGUI <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnPressGUI);
    StateMachineEvaluate;
  end;
end;
{ @end $76CB24 }

{ @routine $76CB54 TXBaseControl_DoOnGUIHookEvent }
procedure TXBaseControl.DoOnGUIHookEvent;
begin
  if (FStateOnGUIHookEvent <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnGUIHookEvent);
    StateMachineEvaluate;
  end;
end;
{ @end $76CB54 }

{ @routine $76CB84 TXBaseControl_DoOnBeforeLoadMap }
procedure TXBaseControl.DoOnBeforeLoadMap;
begin
  if (FStateOnBeforeLoadMap <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnBeforeLoadMap);
    StateMachineEvaluate;
  end;
end;
{ @end $76CB84 }

{ @routine $76CBB4 TXBaseControl_DoOnAfterLoadMap }
procedure TXBaseControl.DoOnAfterLoadMap;
begin
  if (FStateOnAfterLoadMap <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnAfterLoadMap);
    StateMachineEvaluate;
  end;
end;
{ @end $76CBB4 }

{ @routine $76CBE4 TXBaseControl_DoOnAfterFullLoadMap }
procedure TXBaseControl.DoOnAfterFullLoadMap;
begin
  if (FStateOnAfterFullLoadMap <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnAfterFullLoadMap);
    StateMachineEvaluate;
  end;
end;
{ @end $76CBE4 }

{ @routine $76CC14 TXBaseControl_DoOnBeforeSaveMap }
procedure TXBaseControl.DoOnBeforeSaveMap;
begin
  if (FStateOnBeforeSaveMap <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnBeforeSaveMap);
    StateMachineEvaluate;
  end;
end;
{ @end $76CC14 }

{ @routine $76CC44 TXBaseControl_DoOnAfterSaveMap }
procedure TXBaseControl.DoOnAfterSaveMap;
begin
  if (FStateOnAfterSaveMap <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnAfterSaveMap);
    StateMachineEvaluate;
  end;
end;
{ @end $76CC44 }

{ @routine $76CC74 TXBaseControl_DoOnUnPressGUI }
procedure TXBaseControl.DoOnUnPressGUI;
begin
  if (FStateOnUnPressGUI <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnUnPressGUI);
    StateMachineEvaluate;
  end;
end;
{ @end $76CC74 }

{ @routine $76CCA4 TXBaseControl_DoOnClickGUI }
procedure TXBaseControl.DoOnClickGUI;
begin
  if (FStateOnClickGUI <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnClickGUI);
    StateMachineEvaluate;
  end;
end;
{ @end $76CCA4 }

{ @routine $76CCD4 TXBaseControl_DoProgressGUI }
procedure TXBaseControl.DoProgressGUI;
begin
  if (FStateOnProgressGUI <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnProgressGUI);
    StateMachineEvaluate;
  end;
end;
{ @end $76CCD4 }

{ @routine $76CD04 TXBaseControl_DoOnPressMiniMap }
procedure TXBaseControl.DoOnPressMiniMap(Press: Integer; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (FStateOnPressMiniMap <> '') and (FStateMachine <> nil) then
  begin
    FLastPress := nil;
    FPressCount := 0;
    FStateMachine.SetValue('x', IntToStr(X));
    FStateMachine.SetValue('y', IntToStr(Y));
    if ssDouble in Shift then
      FStateMachine.SetValue('Double', '1')
    else
      FStateMachine.SetValue('Double', '0');
    if Press < 0 then
      FStateMachine.SetValue('Press', 'd')
    else if Press > 0 then
      FStateMachine.SetValue('Press', 'u')
    else
      FStateMachine.SetValue('Press', 'r');
    case Button of
      mbRight: FStateMachine.SetValue('key', 'RButton');
      mbLeft: FStateMachine.SetValue('key', 'LButton');
      mbMiddle: FStateMachine.SetValue('key', 'MButton');
    end;
    FStateMachine.SwitchToState(FStateOnPressMiniMap);
    StateMachineEvaluate;
  end;
end;
{ @end $76CD04 }

{ @routine $76CF48 TXBaseControl_DoResizeGUI }
procedure TXBaseControl.DoResizeGUI;
begin
  if (Scene <> nil) and (Scene.CurrentBuffer <> nil) then
  begin
    SetLogicWidth(Scene.CurrentBuffer.Width);
    SetLogicHeight(Scene.CurrentBuffer.Height);
  end;
  FBottomLayer.SetLogicWidth(FLogicWidth);
  FBottomLayer.SetLogicHeight(FLogicHeight);
  FInputLayer.SetLogicWidth(FLogicWidth);
  FInputLayer.SetLogicHeight(FLogicHeight);
  FTopLayer.SetLogicWidth(FLogicWidth);
  FTopLayer.SetLogicHeight(FLogicHeight);
  if (FStateOnResizeGUI <> '') and (FStateMachine <> nil) then
  begin
    FStateMachine.SwitchToState(FStateOnResizeGUI);
    StateMachineEvaluate;
  end;
end;
{ @end $76CF48 }

{ @routine $76D02C TXBaseControl_DoOnMouseEnterGUI }
procedure TXBaseControl.DoOnMouseEnterGUI;
begin
  if (FStateOnMouseEnterGUI <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnMouseEnterGUI);
    StateMachineEvaluate;
  end;
end;
{ @end $76D02C }

{ @routine $76D05C TXBaseControl_DoOnMouseLeaveGUI }
procedure TXBaseControl.DoOnMouseLeaveGUI;
begin
  if (FStateOnMouseLeaveGUI <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnMouseLeaveGUI);
    StateMachineEvaluate;
  end;
end;
{ @end $76D05C }

{ @routine $76D08C TXBaseControl_DoOnMouseMove }
procedure TXBaseControl.DoOnMouseMove;
begin
  if (FStateOnMouseMove <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnMouseMove);
    StateMachineEvaluate;
  end;
end;
{ @end $76D08C }

procedure TXBaseControl.DoOnMouseDown;
begin
  if (FStateOnMouseDown <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnMouseDown);
    StateMachineEvaluate;
  end;
end;

procedure TXBaseControl.DoOnMouseUp;
begin
  if (FStateOnMouseUp <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnMouseUp);
    StateMachineEvaluate;
  end;
end;

{ @routine $76D0BC TXBaseControl_DoOnHintGUI }
procedure TXBaseControl.DoOnHintGUI;
begin
  if FHintControl <> nil then
  begin
    if (FStateOnHintGUI <> '') and (FStateMachine <> nil) then
    begin
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(FHintControl));
      FStateMachine.SetValue('tag', IntToStr(FHintControl.Tag));
      FStateMachine.SwitchToState(FStateOnHintGUI);
      StateMachineEvaluate;
    end;
    FHintControl := nil;
  end;
end;
{ @end $76D0BC }

{ @routine $76D1A0 TXBaseControl_DoOnChangeGUI }
procedure TXBaseControl.DoOnChangeGUI;
begin
  if (FStateOnChange <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D1A0 }

{ @routine $76D1D0 TXBaseControl_DoOnLanChangeServersList }
procedure TXBaseControl.DoOnLanChangeServersList(Sender: TXLan);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    gLanEvent := leLocalSrvList;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D1D0 }

{ @routine $76D208 TXBaseControl_DoOnLanClientInfoChanged }
procedure TXBaseControl.DoOnLanClientInfoChanged(Sender: TXLan; Info: TXLanClientInfoBase);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    if Info = nil then
      FStateMachine.SetValue('tag', '0')
    else
      FStateMachine.SetIntValue('tag', Info.ID);
    gLanEvent := leClientInfo;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D208 }

{ @routine $76D28C TXBaseControl_DoOnLanParserReceive }
procedure TXBaseControl.DoOnLanParserReceive(Sender: TXLan; Info: TXLanClientInfoBase);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    if Info = nil then
      FStateMachine.SetValue('tag', '0')
    else
      FStateMachine.SetIntValue('tag', Info.ID);
    gLanEvent := leParser;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D28C }

{ @routine $76D310 TXBaseControl_DoOnLanError }
procedure TXBaseControl.DoOnLanError(Sender: TXLan; Info: TXLanClientInfoBase);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    if Info = nil then
      FStateMachine.SetValue('tag', '0')
    else
      FStateMachine.SetIntValue('tag', Info.ID);
    gLanEvent := leError;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D310 }

{ @routine $76D394 TXBaseControl_DoOnLanUserConnect }
procedure TXBaseControl.DoOnLanUserConnect(Sender: TXLan; Info: TXLanClientInfoBase);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    if Info = nil then
      FStateMachine.SetValue('tag', '0')
    else
      FStateMachine.SetIntValue('tag', Info.ID);
    gLanEvent := leConnect;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D394 }

{ @routine $76D418 TXBaseControl_DoOnLanUserDisconnect }
procedure TXBaseControl.DoOnLanUserDisconnect(Sender: TXLan; Info: TXLanClientInfoBase);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    if Info = nil then
      FStateMachine.SetValue('tag', '0')
    else
      FStateMachine.SetIntValue('tag', Info.ID);
    gLanEvent := leDisconnect;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D418 }

{ @routine $76D49C TXBaseControl_DoOnLanTerminated }
procedure TXBaseControl.DoOnLanTerminated(Sender: TXLan; Tag: Integer);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    gLanEvent := leTerminated;
    FStateMachine.SetValue('tag', IntToStr(Tag));
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D49C }

{ @routine $76D534 TXBaseControl_DoOnLanReady }
procedure TXBaseControl.DoOnLanReady(Sender: TXLan);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    gLanEvent := leReady;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D534 }

{ @routine $76D56C TXBaseControl_DoOnLanCommand }
procedure TXBaseControl.DoOnLanCommand(Sender: TXLan; Event: TLanEvent);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    gLanEvent := Event;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D56C }

{ @routine $76D5A8 TXBaseControl_DoOnLanInvalidSynch }
procedure TXBaseControl.DoOnLanInvalidSynch(Sender: TXLan; ObjectID: Integer);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    gLanUID := ObjectID;
    gLanEvent := leInvalidSynch;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D5A8 }

{ @routine $76D5EC TXBaseControl_DoOnLanGenerate }
procedure TXBaseControl.DoOnLanGenerate(Sender: TXLan);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    gLanEvent := leGenerate;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D5EC }

{ @routine $76D624 TXBaseControl_DoOnLanLoaded }
procedure TXBaseControl.DoOnLanLoaded(Sender: TXLan; Info: TXLanClientInfoBase);
begin
  if (FStateOnLanChange <> '') and (FStateMachine <> nil) then
  begin
    if Info = nil then
      gLanUID := 0
    else
      gLanUID := Info.ID;
    gLanEvent := leLoaded;
    FStateMachine.SwitchToState(FStateOnLanChange);
    StateMachineEvaluate;
  end;
end;
{ @end $76D624 }

{ @routine $76D678 TXBaseControl_DoShortcutGUI }
procedure TXBaseControl.DoShortcutGUI(Shortcut: TXShortCutInfo);
begin
  if FStateMachine <> nil then
  begin
    case Shortcut.PressKind of
      spiDown:
        begin
          SetLastDouble(Shortcut);
          FStateMachine.SetValue('Press', 'd');
        end;
      spiDownRepeat: FStateMachine.SetValue('Press', 'r');
    else
      FStateMachine.SetValue('Press', 'u');
    end;
    if IsDoubleObject(Shortcut) and (FPressCount > 0) then
      FStateMachine.SetValue('Double', '1')
    else
      FStateMachine.SetValue('Double', '0');
    FStateMachine.SetValue('tag', IntToStr(Shortcut.Tag));
    FStateMachine.SetValue('Status', 'shortcut');
    FStateMachine.SetValue('name', Shortcut.Name);
    FStateMachine.SetValue('key', Shortcut.KeyName);
    FStateMachine.SwitchToState(Shortcut.State);
    StateMachineEvaluate;
  end;
end;
{ @end $76D678 }

{ @routine $76D868 TXBaseControl_UnPress }
procedure TXBaseControl.UnPress(Sender: TObject);
begin
  if (Sender is TOSWBaseGuiControl) and (FStateMachine <> nil) then
    with TOSWBaseGuiControl(Sender) do
    begin
      SetEvent(geMouseUp, TOSWBaseGuiControl(Sender));
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Sender));
      FStateMachine.SetValue('tag', IntToStr(Tag));
      FStateMachine.SetValue('Status', 'button');
      FStateMachine.SetValue('Press', 'u');
      if IsDoubleObject(Sender) and (FPressCount > 1) then
        FStateMachine.SetValue('Double', '1')
      else
        FStateMachine.SetValue('Double', '0');
      case FMouseButton of
        mbRight: FStateMachine.SetValue('key', 'RButton');
        mbLeft: FStateMachine.SetValue('key', 'LButton');
        mbMiddle: FStateMachine.SetValue('key', 'MButton');
      end;
      if TOSWBaseGuiControl(Sender).FScriptStateIndex >= 0 then
      begin
        FStateMachine.SwitchToStateByIndex(TOSWBaseGuiControl(Sender).FScriptStateIndex);
        StateMachineEvaluate;
      end
      else
        DoOnUnPressGUI;
      ClearEvents;
    end;
end;
{ @end $76D868 }

{ @routine $76DACC TXBaseControl_OnPress }
procedure TXBaseControl.OnPress(Sender: TObject);
begin
  if (Sender is TOSWBaseGuiControl) and (FStateMachine <> nil) then
    with TOSWBaseGuiControl(Sender) do
    begin
      SetEvent(geMouseDown, TOSWBaseGuiControl(Sender));
      SetLastDouble(Sender);
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Sender));
      FStateMachine.SetValue('tag', IntToStr(Tag));
      FStateMachine.SetValue('Status', 'button');
      FStateMachine.SetValue('Press', 'd');
      if IsDoubleObject(Sender) and (FPressCount > 0) then
        FStateMachine.SetValue('Double', '1')
      else
        FStateMachine.SetValue('Double', '0');
      case FMouseButton of
        mbRight: FStateMachine.SetValue('key', 'RButton');
        mbLeft: FStateMachine.SetValue('key', 'LButton');
        mbMiddle: FStateMachine.SetValue('key', 'MButton');
      end;
      if TOSWBaseGuiControl(Sender).FScriptStateIndex >= 0 then
      begin
        FStateMachine.SwitchToStateByIndex(TOSWBaseGuiControl(Sender).FScriptStateIndex);
        StateMachineEvaluate;
      end
      else
        DoOnPressGUI;
      ClearEvents;
    end;
end;
{ @end $76DACC }

{ @routine $76DD38 TXBaseControl_OnClick }
procedure TXBaseControl.OnClick(Sender: TObject);
begin
  if (Sender is TOSWBaseGuiControl) and (FStateMachine <> nil) then
    with TOSWBaseGuiControl(Sender) do
    begin
      SetEvent(geClick, TOSWBaseGuiControl(Sender));
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Sender));
      FStateMachine.SetValue('tag', IntToStr(Tag));
      FStateMachine.SetValue('Status', 'button');
      FStateMachine.SetValue('Press', 'c');
      if IsDoubleObject(Sender) and (FPressCount > 0) then
        FStateMachine.SetValue('Double', '1')
      else
        FStateMachine.SetValue('Double', '0');
      case FMouseButton of
        mbRight: FStateMachine.SetValue('key', 'RButton');
        mbLeft: FStateMachine.SetValue('key', 'LButton');
        mbMiddle: FStateMachine.SetValue('key', 'MButton');
      end;
      if TOSWBaseGuiControl(Sender).FScriptStateIndex >= 0 then
      begin
        FStateMachine.SwitchToStateByIndex(TOSWBaseGuiControl(Sender).FScriptStateIndex);
        StateMachineEvaluate;
      end
      else
        DoOnClickGUI;
      ClearEvents;
    end;
end;
{ @end $76DD38 }

{ @routine $76DF9C TXBaseControl_OnElementMouseDown }
procedure TXBaseControl.OnElementMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  OnPress(Sender);
end;
{ @end $76DF9C }

{ @routine $76DFA8 TXBaseControl_OnElementMouseUp }
procedure TXBaseControl.OnElementMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  UnPress(Sender);
end;
{ @end $76DFA8 }

{ @routine $76DFB4 TXBaseControl_OnElementMouseEnter }
procedure TXBaseControl.OnElementMouseEnter(Sender: TObject);
begin
  if (Sender is TOSWBaseGuiControl) and (FStateMachine <> nil) then
    with TOSWBaseGuiControl(Sender) do
    begin
      SetEvent(geMouseEnter, TOSWBaseGuiControl(Sender));
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Sender));
      FStateMachine.SetValue('tag', IntToStr(Tag));
      FStateMachine.SetValue('Status', 'mouseenter');
      DoOnMouseEnterGUI;
      FHintControl := TOSWBaseGuiControl(Sender);
      ClearEvents;
    end;
end;
{ @end $76DFB4 }

{ @routine $76E0CC TXBaseControl_OnElementMouseLeave }
procedure TXBaseControl.OnElementMouseLeave(Sender: TObject);
begin
  if (Sender is TOSWBaseGuiControl) and (FStateMachine <> nil) then
    with TOSWBaseGuiControl(Sender) do
    begin
      SetEvent(geMouseLeave, TOSWBaseGuiControl(Sender));
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Sender));
      FStateMachine.SetValue('tag', IntToStr(Tag));
      FStateMachine.SetValue('Status', 'mouseleave');
      DoOnMouseLeaveGUI;
      if FHintControl = Sender then FHintControl := nil;
      ClearEvents;
    end;
end;
{ @end $76E0CC }

{ @routine $76E1E0 TXBaseControl_OnSelectItem }
procedure TXBaseControl.OnSelectItem(Sender: TObject);
begin
  if (Sender is TOSWBaseGuiControl) and (FStateMachine <> nil) then
    with TOSWBaseGuiControl(Sender) do
    begin
      SetEvent(geSelect, TOSWBaseGuiControl(Sender));
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Sender));
      FStateMachine.SetValue('tag', IntToStr(Tag));
      FStateMachine.SetValue('Status', 'select');
      if TOSWBaseGuiControl(Sender).FScriptStateIndex >= 0 then
      begin
        FStateMachine.SwitchToStateByIndex(TOSWBaseGuiControl(Sender).FScriptStateIndex);
        StateMachineEvaluate;
      end
      else
        DoOnChangeGUI;
      ClearEvents;
    end;
end;
{ @end $76E1E0 }

{ @routine $76E318 TXBaseControl_OnFadeIn }
procedure TXBaseControl.OnFadeIn(Sender: TObject);
begin
  if (Sender is TOSWBaseGuiControl) and (FStateMachine <> nil) then
    with TOSWBaseGuiControl(Sender) do
    begin
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Sender));
      FStateMachine.SetValue('tag', IntToStr(Tag));
      FStateMachine.SetValue('Status', 'fade');
      FStateMachine.SetValue('Press', 'in');
      if FScriptStateIndex >= 0 then
      begin
        FStateMachine.SwitchToStateByIndex(FScriptStateIndex);
        StateMachineEvaluate;
      end
      else
        DoOnChangeGUI;
    end;
end;
{ @end $76E318 }

{ @routine $76E470 TXBaseControl_OnFadeOut }
procedure TXBaseControl.OnFadeOut(Sender: TObject);
begin
  if (Sender is TOSWBaseGuiControl) and (FStateMachine <> nil) then
    with TOSWBaseGuiControl(Sender) do
    begin
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Sender));
      FStateMachine.SetValue('tag', IntToStr(Tag));
      FStateMachine.SetValue('Status', 'fade');
      FStateMachine.SetValue('Press', 'out');
      if FScriptStateIndex >= 0 then
      begin
        FStateMachine.SwitchToStateByIndex(FScriptStateIndex);
        StateMachineEvaluate;
      end
      else
        DoOnChangeGUI;
    end;
end;
{ @end $76E470 }

{ @routine $76E5C8 TXBaseControl_OnFadeFreeze }
procedure TXBaseControl.OnFadeFreeze(Sender: TObject);
begin
  if (Sender is TOSWBaseGuiControl) and (FStateMachine <> nil) then
    with TOSWBaseGuiControl(Sender) do
    begin
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Sender));
      FStateMachine.SetValue('tag', IntToStr(Tag));
      FStateMachine.SetValue('Status', 'fade');
      FStateMachine.SetValue('Press', 'freeze');
      if FScriptStateIndex >= 0 then
      begin
        FStateMachine.SwitchToStateByIndex(FScriptStateIndex);
        StateMachineEvaluate;
      end
      else
        DoOnChangeGUI;
    end;
end;
{ @end $76E5C8 }

{ @routine $76E724 TXBaseControl_OnScroll }
procedure TXBaseControl.OnScroll(Sender: TObject);
begin
  if (Sender is TXGuiScroll) and (FStateMachine <> nil) then
    with TOSWBaseGuiControl(Sender) do
    begin
      SetEvent(geScroll, TOSWBaseGuiControl(Sender));
      FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Sender));
      FStateMachine.SetValue('tag', IntToStr(Tag));
      FStateMachine.SetValue('Status', 'scroll');
      SetLastDouble(nil);
      if TOSWBaseGuiControl(Sender).FScriptStateIndex >= 0 then
      begin
        FStateMachine.SwitchToStateByIndex(TOSWBaseGuiControl(Sender).FScriptStateIndex);
        StateMachineEvaluate;
      end
      else
        DoOnChangeGUI;
      ClearEvents;
    end;
end;
{ @end $76E724 }

{ @routine $76E864 TXBaseControl_ProgressKeyDown }
procedure TXBaseControl.ProgressKeyDown(var Key: Word; Shift: TShiftState);
begin
  if (FStateOnKeyDown <> '') and (FStateMachine <> nil) then
  begin
    SetEvent(geKeyDown, nil);
    FStateMachine.SetValue('ElementHandle', '0');
    FStateMachine.SetValue('tag', IntToStr(Key));
    FStateMachine.SetValue('Status', 'key');
    FStateMachine.SetValue('Press', 'd');
    DoOnKeyDown;
    ClearEvents;
  end;
end;
{ @end $76E864 }

{ @routine $76E990 TXBaseControl_ProgressKeyRepeat }
procedure TXBaseControl.ProgressKeyRepeat(var Key: Word; Shift: TShiftState);
begin
  if (FStateOnKeyDown <> '') and (FStateMachine <> nil) then
  begin
    SetEvent(geKeyRepeat, nil);
    FStateMachine.SetValue('ElementHandle', '0');
    FStateMachine.SetValue('tag', IntToStr(Key));
    FStateMachine.SetValue('Status', 'key');
    FStateMachine.SetValue('Press', 'r');
    DoOnKeyDown;
    ClearEvents;
  end;
end;
{ @end $76E990 }

{ @routine $76EABC TXBaseControl_ProgressKeyUp }
procedure TXBaseControl.ProgressKeyUp(var Key: Word; Shift: TShiftState);
begin
  if (FStateOnKeyDown <> '') and (FStateMachine <> nil) then
  begin
    SetEvent(geKeyUp, nil);
    FStateMachine.SetValue('ElementHandle', '0');
    FStateMachine.SetValue('tag', IntToStr(Key));
    FStateMachine.SetValue('Status', 'key');
    FStateMachine.SetValue('Press', 'u');
    DoOnKeyDown;
    ClearEvents;
  end;
end;
{ @end $76EABC }

{ @routine $76EBE8 TXBaseControl_LoadFromFile }
procedure TXBaseControl.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, $20, False);
    try
      LoadFromStream(Stream);
      FFileName := ApplicationRelFilePath(FileName);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $76EBE8 }

{ @routine $76EC94 TXBaseControl_LoadFromStream }
procedure TXBaseControl.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    try
      if Parser.LoadFromStream(Stream) then
      begin
        Node := Parser.GetSection(0);
        if Assigned(Node) then
        begin
          SetStateMachineFileName(Node.ReadAsString('StateMachineFileName', GetStateMachineFileName));
          FStateOnCreateGUI := Node.ReadAsString('StateCreateGUI', FStateOnCreateGUI);
          FStateOnDestroyGUI := Node.ReadAsString('StateDestroyGUI', FStateOnDestroyGUI);
          FStateOnUpdateGUI := Node.ReadAsString('StateUpdateGUI', FStateOnUpdateGUI);
          FStateOnPressGUI := Node.ReadAsString('StateOnPressGUI', FStateOnPressGUI);
          FStateOnUnPressGUI := Node.ReadAsString('StateOnUnPressGUI', FStateOnUnPressGUI);
          FStateOnClickGUI := Node.ReadAsString('StateOnClickGUI', FStateOnClickGUI);
          FStateOnMouseEnterGUI := Node.ReadAsString('StateOnMouseEnterGUI', FStateOnMouseEnterGUI);
          FStateOnMouseLeaveGUI := Node.ReadAsString('StateOnMouseLeaveGUI', FStateOnMouseLeaveGUI);
          FStateOnMouseMove := Node.ReadAsString('StateOnMouseMove', FStateOnMouseMove);
          FStateOnMouseDown := Node.ReadAsString('StateOnMouseDown', FStateOnMouseDown);
          FStateOnMouseUp := Node.ReadAsString('StateOnMouseUp', FStateOnMouseUp);
          FStateOnClearSelection := Node.ReadAsString('StateOnClearSelection', FStateOnClearSelection);
          FStateOnProcessSelection := Node.ReadAsString('StateOnProcessSelection', FStateOnProcessSelection);
          FStateOnBeginSelection := Node.ReadAsString('StateOnBeginSelection', FStateOnBeginSelection);
          FStateOnEndSelection := Node.ReadAsString('StateOnEndSelection', FStateOnEndSelection);
          FStateOnCameraRotate := Node.ReadAsString('StateOnCameraRotate', FStateOnCameraRotate);
          FStateOnCameraDistance := Node.ReadAsString('StateOnCameraDistance', FStateOnCameraDistance);
          FStateOnCmdExecute := Node.ReadAsString('StateOnCmdExecute', FStateOnCmdExecute);
          FStateOnBeforeCmdExecute := Node.ReadAsString('StateOnBeforeCmdExecute', FStateOnBeforeCmdExecute);
          FStateOnBeforeSWallProcess := Node.ReadAsString('StateOnBeforeSWallProcess', FStateOnBeforeSWallProcess);
          FStateOnProgressGUI := Node.ReadAsString('StateProgressGUI', FStateOnProgressGUI);
          FStateOnPressMiniMap := Node.ReadAsString('StateOnPressMiniMap', FStateOnPressMiniMap);
          FStateOnResizeGUI := Node.ReadAsString('StateResizeGUI', FStateOnResizeGUI);
          FStateOnKeyDown := Node.ReadAsString('StateOnKeyDown', FStateOnKeyDown);
          FStateOnHintGUI := Node.ReadAsString('StateOnHintGUI', FStateOnHintGUI);
          FStateOnChange := Node.ReadAsString('StateOnChange', FStateOnChange);
          FStateOnLanChange := Node.ReadAsString('StateOnLanChange', FStateOnLanChange);
          FStateOnGUIHookEvent := Node.ReadAsString('StateOnGUIHookEvent', FStateOnGUIHookEvent);
          FStateOnBeforeLoadMap := Node.ReadAsString('StateOnBeforeLoadMap', FStateOnBeforeLoadMap);
          FStateOnAfterLoadMap := Node.ReadAsString('StateOnAfterLoadMap', FStateOnAfterLoadMap);
          FStateOnAfterFullLoadMap := Node.ReadAsString('StateOnAfterFullLoadMap', FStateOnAfterFullLoadMap);
          FStateOnBeforeSaveMap := Node.ReadAsString('StateOnBeforeSaveMap', FStateOnBeforeSaveMap);
          FStateOnAfterSaveMap := Node.ReadAsString('StateOnAfterSaveMap', FStateOnAfterSaveMap);
          FProgressInterval := Node.ReadAsInteger('ProgressInterval', 1000);
          FProgressDeltaTime := Node.ReadAsInteger('ProgressDeltaTime', 0);
          FProgressEnabled := Node.ReadAsBoolean('ProgressEnabled', FProgressEnabled);
          FCursorByIndex := 0;
          FDefaultCursorIndex := Node.ReadAsInteger('DefaultCursorIndex', 0);
          FKeyRepeatDelay := Node.ReadAsSingle('KeyRepeatDelay', FKeyRepeatDelay);
          FKeyDoubleDelay := Node.ReadAsSingle('KeyDoubleDelay', FKeyDoubleDelay);
          FHintWaitDelay := Node.ReadAsSingle('HintWaitDelay', FHintWaitDelay);
          FStateOnMouseWheel := Node.ReadAsString('StateOnMouseWheel', FStateOnMouseWheel);
        end;
      end;
    finally
      Parser.Free;
    end;
  end;
end;
{ @end $76EC94 }

procedure TXBaseControl.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    try
      SaveToStream(Stream);
      FFileName := ApplicationRelFilePath(FileName);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXBaseControl.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if Assigned(Stream) then
  begin
    Parser := TOSWParserEx.Create;
    try
      Node := Parser.AddSection(nil, '', '', '');
      Node.WriteAsString('StateMachineFileName', GetStateMachineFileName);
      Node.WriteAsString('StateCreateGUI', FStateOnCreateGUI);
      Node.WriteAsString('StateDestroyGUI', FStateOnDestroyGUI);
      Node.WriteAsString('StateUpdateGUI', FStateOnUpdateGUI);
      Node.WriteAsString('StateOnPressGUI', FStateOnPressGUI);
      Node.WriteAsString('StateOnUnPressGUI', FStateOnUnPressGUI);
      Node.WriteAsString('StateOnClickGUI', FStateOnClickGUI);
      Node.WriteAsString('StateOnMouseEnterGUI', FStateOnMouseEnterGUI);
      Node.WriteAsString('StateOnMouseLeaveGUI', FStateOnMouseLeaveGUI);
      Node.WriteAsString('StateOnMouseMove', FStateOnMouseMove);
      Node.WriteAsString('StateOnMouseDown', FStateOnMouseDown);
      Node.WriteAsString('StateOnMouseUp', FStateOnMouseUp);
      Node.WriteAsString('StateOnClearSelection', FStateOnClearSelection);
      Node.WriteAsString('StateOnProcessSelection', FStateOnProcessSelection);
      Node.WriteAsString('StateOnBeginSelection', FStateOnBeginSelection);
      Node.WriteAsString('StateOnEndSelection', FStateOnEndSelection);
      Node.WriteAsString('StateOnCameraRotate', FStateOnCameraRotate);
      Node.WriteAsString('StateOnCameraDistance', FStateOnCameraDistance);
      Node.WriteAsString('StateOnCmdExecute', FStateOnCmdExecute);
      Node.WriteAsString('StateOnBeforeCmdExecute', FStateOnBeforeCmdExecute);
      Node.WriteAsString('StateOnBeforeSWallProcess', FStateOnBeforeSWallProcess);
      Node.WriteAsString('StateProgressGUI', FStateOnProgressGUI);
      Node.WriteAsString('StateOnPressMiniMap', FStateOnPressMiniMap);
      Node.WriteAsString('StateResizeGUI', FStateOnResizeGUI);
      Node.WriteAsString('StateOnKeyDown', FStateOnKeyDown);
      Node.WriteAsString('StateOnHintGUI', FStateOnHintGUI);
      Node.WriteAsString('StateOnChange', FStateOnChange);
      Node.WriteAsString('StateOnLanChange', FStateOnLanChange);
      Node.WriteAsString('StateOnGUIHookEvent', FStateOnGUIHookEvent);
      Node.WriteAsString('StateOnBeforeLoadMap', FStateOnBeforeLoadMap);
      Node.WriteAsString('StateOnAfterLoadMap', FStateOnAfterLoadMap);
      Node.WriteAsString('StateOnAfterFullLoadMap', FStateOnAfterFullLoadMap);
      Node.WriteAsString('StateOnBeforeSaveMap', FStateOnBeforeSaveMap);
      Node.WriteAsString('StateOnAfterSaveMap', FStateOnAfterSaveMap);
      Node.WriteAsInteger('ProgressInterval', FProgressInterval);
      Node.WriteAsDouble('ProgressDeltaTime', FProgressDeltaTime);
      Node.WriteAsBoolean('ProgressEnabled', FProgressEnabled);
      Node.WriteAsInteger('DefaultCursorIndex', FDefaultCursorIndex);
      Node.WriteAsSingle('KeyRepeatDelay', FKeyRepeatDelay);
      Node.WriteAsSingle('KeyDoubleDelay', FKeyDoubleDelay);
      Node.WriteAsSingle('HintWaitDelay', FHintWaitDelay);
      Node.WriteAsString('StateOnMouseWheel', FStateOnMouseWheel);
      Parser.SaveToStream(Stream);
    finally
      Parser.Free;
    end;
  end;
end;

{ @routine $76F784 TXBaseControl_LoadFromBinStream }
procedure TXBaseControl.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    DoOnBeforeLoadMap;
    LoadFromFile(LoadStrStream(Stream));
    Stream.Seek(Int64(8), soCurrent);
    DoOnAfterLoadMap;
  end;
end;
{ @end $76F784 }

{ @routine $76F7F4 TXBaseControl_SaveToBinStream }
procedure TXBaseControl.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    DoOnBeforeSaveMap;
    SaveStrStream(Stream, FFileName);
    FillStreamZeroBytes(Stream, 8);
    DoOnAfterSaveMap;
  end;
end;
{ @end $76F7F4 }

{ @routine $76F828 TXBaseControl_SetupCmdElement }
procedure TXBaseControl.SetupCmdElement(Button: TXButton; Command: TXCmd);
begin
  if (Button <> nil) and (Command <> nil) then
  begin
    FButtons.SetupElement(Button, Command.FButtonName);
    Button.FOnRelease := nil;
    Button.FOnPress := nil;
    Button.FOnClick := nil;
    Button.FOnMouseEnter := OnElementMouseEnter;
    Button.FOnMouseLeave := OnElementMouseLeave;
    Button.FOnPointerMove := nil;
    Button.FOnMouseDown := nil;
    Button.FOnMouseUp := nil;
    Button.FName := Command.FButtonName;
    Button.Tag := 0;
    Button.FScriptStateIndex := -1;
    if Button.FCursorByIndex < 1 then Button.FCursorByIndex := FDefaultCursorIndex;
  end;
end;
{ @end $76F828 }

{ @routine $76F8FC TXBaseControl_AddNewElement }
function TXBaseControl.AddNewElement(const buttonname, elementname: AnsiString; tag: Integer): TXButton;
begin
  Result := AddNewElementParent(buttonname, elementname, tag, FBottomLayer);
end;
{ @end $76F8FC }

{ @routine $76F918 TXBaseControl_AddNewElementParent }
function TXBaseControl.AddNewElementParent(const ButtonName, ElementName: AnsiString; Tag: Integer; Parent: TOSWBaseSceneObject): TXButton;
begin
  if (FButtons <> nil) and (Parent <> nil) then
  begin
    Result := FButtons.AddNewButton(Parent, ButtonName);
    if Result <> nil then
    begin
      Result.FOnRelease := UnPress;
      Result.FOnPress := OnPress;
      Result.FOnClick := OnClick;
      Result.FOnMouseEnter := OnElementMouseEnter;
      Result.FOnMouseLeave := OnElementMouseLeave;
      Result.FName := ElementName;
      Result.FOnFadeIn := OnFadeIn;
      Result.FOnFadeOut := OnFadeOut;
      Result.FOnFreeze := OnFadeFreeze;
      if Result.FCursorByIndex < 1 then Result.FCursorByIndex := FDefaultCursorIndex;
      Result.Tag := Tag;
    end;
  end
  else Result := nil;
end;
{ @end $76F918 }

{ @routine $76F9FC TXBaseControl_AddNewElementByClassName }
function TXBaseControl.AddNewElementByClassName(const elementname, classname: AnsiString; tag: Integer): TOSWBaseGuiControl;
begin
  Result := AddNewElementByClassNameParent(elementname, classname, tag, FBottomLayer);
end;
{ @end $76F9FC }

{ @routine $76FA18 TXBaseControl_AddNewElementByClassNameParent }
function TXBaseControl.AddNewElementByClassNameParent(const ElementName, ClassName: AnsiString; Tag: Integer; Parent: TOSWBaseSceneObject): TOSWBaseGuiControl;
var
  ControlClass: TOSWBaseGuiControlClass;
begin
  Result := nil;
  if Parent <> nil then
  begin
    ControlClass := GetRegisterdGuiClass(ClassName);
    if ControlClass <> nil then
    begin
      if Scene <> nil then Scene.BeginLock;
      try
        Result := TOSWBaseGuiControl(Parent.AddNewChild(ControlClass));
        if Result <> nil then
        begin
          if Result is TXButton then
            with TXButton(Result) do
            begin
              FOnRelease := UnPress;
              FOnPress := OnPress;
              FOnClick := OnClick;
            end
          else if Result is TXGuiLayer then
          begin
            with TXGuiLayer(Result) do
            begin
              SetButtonCollection(Self.FButtons);
              FFonts := Self.FFonts;
              FWideFonts := Self.FWideFonts;
            end;
            Result.FOnMouseUp := OnElementMouseUp;
            Result.FOnMouseDown := OnElementMouseDown;
          end
          else if Result is TXGuiScroll then
            TXGuiScroll(Result).FOnChange := OnScroll
          else if Result is TXGuiListBox then
            TXGuiListBox(Result).FOnChange := OnSelectItem
          else if Result is TXGuiComboBox then
            TXGuiComboBox(Result).FOnChange := OnSelectItem
          else if Result is TXGuiPageControl then
            TXGuiPageControl(Result).FOnChange := OnSelectItem
          else
          begin
            Result.FOnMouseUp := OnElementMouseUp;
            Result.FOnMouseDown := OnElementMouseDown;
          end;
          if Result is TOSWImageGuiControl then
            with TOSWImageGuiControl(Result) do
            begin
              if (Self.FButtons <> nil) and (Self.FButtons.MaterialLibraryInterface <> nil) then
                SetMaterialLibrary(Self.FButtons.MaterialLibraryInterface.MaterialLibrary);
              FOnFadeIn := OnFadeIn;
              FOnFadeOut := OnFadeOut;
              FOnFreeze := OnFadeFreeze;
            end
          else if Result is TXGuiBackground then
            if (FButtons <> nil) and (FButtons.MaterialLibraryInterface <> nil) then
              TXGuiBackground(Result).SetMaterialLibrary(FButtons.MaterialLibraryInterface.MaterialLibrary);
          Result.FOnMouseEnter := OnElementMouseEnter;
          Result.FOnMouseLeave := OnElementMouseLeave;
          Result.FName := ElementName;
          if Result.FCursorByIndex < 1 then Result.FCursorByIndex := FDefaultCursorIndex;
          Result.Tag := Tag;
        end;
      finally
        if Scene <> nil then Scene.EndLock;
      end;
    end;
  end;
end;
{ @end $76FA18 }

{ @routine $76FC88 TXBaseControl_AddNewElementLayer }
function TXBaseControl.AddNewElementLayer(Layer: TXButton; ButtonName: AnsiString): TXButton;
begin
  if (FButtons <> nil) and (Layer <> nil) then
  begin
    if Scene <> nil then Scene.BeginLock;
    try
      Result := FButtons.AddNewButton(Layer, ButtonName);
      if Result <> nil then
        Layer.OnAddLayer(Result);
    finally
      if Scene <> nil then Scene.EndLock;
    end;
  end
  else Result := nil;
end;
{ @end $76FC88 }

{ @routine $76FD10 TXBaseControl_ClearElements }
procedure TXBaseControl.ClearElements;
begin
  if Scene <> nil then Scene.BeginLock;
  try
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterGuiControlChildren(FBottomLayer);
    UnregisterGuiControlChildren(FInputLayer);
    UnregisterGuiControlChildren(FTopLayer);
    {$ENDIF}{$ENDIF}
    FBottomLayer.DeleteChildren;
    FInputLayer.DeleteChildren;
    FTopLayer.DeleteChildren;
    DeleteChildren;
  finally
    if Scene <> nil then Scene.EndLock;
  end;
end;
{ @end $76FD10 }

{ @routine $76FD50 TXBaseControl_DelayClearElements }
procedure TXBaseControl.DelayClearElements;
var
  Index: Integer;
begin
  for Index := FBottomLayer.GetCount - 1 downto 0 do
    if FBottomLayer.Get(Index) is TOSWBaseGuiControl then
      DelayRemoveElement(TOSWBaseGuiControl(FBottomLayer.Get(Index)));
  for Index := FInputLayer.GetCount - 1 downto 0 do
    if FInputLayer.Get(Index) is TOSWBaseGuiControl then
      DelayRemoveElement(TOSWBaseGuiControl(FInputLayer.Get(Index)));
  for Index := FTopLayer.GetCount - 1 downto 0 do
    if FTopLayer.Get(Index) is TOSWBaseGuiControl then
      DelayRemoveElement(TOSWBaseGuiControl(FTopLayer.Get(Index)));
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGuiControl then
      DelayRemoveElement(TOSWBaseGuiControl(Get(Index)));
end;
{ @end $76FD50 }

{ @routine $76FE78 TXBaseControl_ElementUnderMouse }
function TXBaseControl.ElementUnderMouse: TOSWBaseGuiControl;
var
  Control: TOSWBaseGuiControl;
begin
  Control := GetControlUnderMouse;
  if (Control = Self) or (Control = FBottomLayer) or
    (Control = FInputLayer) or (Control = FTopLayer) then
    Control := nil;
  Result := Control;
end;
{ @end $76FE78 }

{ @routine $76FEA0 TXBaseControl_TestElementUnderMouse }
function TXBaseControl.TestElementUnderMouse: TOSWBaseGuiControl;
begin
  Result := TestElement(FMouseX, FMouseY);
end;
{ @end $76FEA0 }

{ @routine $76FEB4 TXBaseControl_UpdateElementUnderMouse }
function TXBaseControl.UpdateElementUnderMouse: TOSWBaseGuiControl;
begin
  SetControlUnderMouse(TestElementUnderMouse);
  Result := GetControlUnderMouse;
end;
{ @end $76FEB4 }

{ @routine $76FECC TXBaseControl_DoClearSelection }
procedure TXBaseControl.DoClearSelection;
begin
  if (FStateOnClearSelection <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnClearSelection);
    StateMachineEvaluate;
  end;
end;
{ @end $76FECC }

{ @routine $76FEFC TXBaseControl_DoBeginSelection }
procedure TXBaseControl.DoBeginSelection;
begin
  if (FStateOnBeginSelection <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnBeginSelection);
    StateMachineEvaluate;
  end;
end;
{ @end $76FEFC }

{ @routine $76FF2C TXBaseControl_DoEndSelection }
procedure TXBaseControl.DoEndSelection;
begin
  if (FStateOnEndSelection <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnEndSelection);
    StateMachineEvaluate;
  end;
end;
{ @end $76FF2C }

{ @routine $76FF5C TXBaseControl_DoAfterCommandExecute }
procedure TXBaseControl.DoAfterCommandExecute(Command: TXCmd);
begin
  if (FStateOnCmdExecute <> '') and (FStateMachine <> nil) then
  begin
    FStateMachine.SetValue('tag', IntToStr(Command.Index));
    FStateMachine.SwitchToState(FStateOnCmdExecute);
    StateMachineEvaluate;
  end;
end;
{ @end $76FF5C }

{ @routine $76FFF0 TXBaseControl_DoBeforeCommandExecute }
function TXBaseControl.DoBeforeCommandExecute(Command: TXCmd): Boolean;
begin
  if (FStateOnBeforeCmdExecute <> '') and (FStateMachine <> nil) then
  begin
    gIntStateMachineResult := 1;
    FStateMachine.SetValue('tag', IntToStr(Command.Index));
    FStateMachine.SwitchToState(FStateOnBeforeCmdExecute);
    StateMachineEvaluate;
    Result := gIntStateMachineResult <> 0;
  end
  else
    Result := True;
end;
{ @end $76FFF0 }

{ @routine $7700A0 TXBaseControl_DoBeforeSWallProcess }
procedure TXBaseControl.DoBeforeSWallProcess;
begin
  if (FStateOnBeforeSWallProcess <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnBeforeSWallProcess);
    StateMachineEvaluate;
  end;
end;
{ @end $7700A0 }

{ @routine $7700D0 TXBaseControl_DoOnProcessSelection }
procedure TXBaseControl.DoOnProcessSelection(PointSelection: Boolean);
begin
  if (FStateOnProcessSelection <> '') and (FStateMachine <> nil) then
  begin
    if PointSelection then
      FStateMachine.SetValue('Status', 'dot')
    else
      FStateMachine.SetValue('Status', 'rect');
    FStateMachine.SwitchToState(FStateOnProcessSelection);
    StateMachineEvaluate;
  end;
end;
{ @end $7700D0 }

{ @routine $770160 TXBaseControl_DoOnCameraRotate }
procedure TXBaseControl.DoOnCameraRotate;
begin
  if (FStateOnCameraRotate <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnCameraRotate);
    StateMachineEvaluate;
  end;
end;
{ @end $770160 }

{ @routine $770190 TXBaseControl_DoOnCameraDistance }
procedure TXBaseControl.DoOnCameraDistance;
begin
  if (FStateOnCameraDistance <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnCameraDistance);
    StateMachineEvaluate;
  end;
end;
{ @end $770190 }

{ @routine $7701C0 TXBaseControl_DoOnKeyDown }
procedure TXBaseControl.DoOnKeyDown;
begin
  if (FStateOnKeyDown <> '') and Assigned(FStateMachine) then
  begin
    FStateMachine.SwitchToState(FStateOnKeyDown);
    StateMachineEvaluate;
  end;
end;
{ @end $7701C0 }

{ @routine $7701F0 TXBaseControl_RegisterShortcut }
procedure TXBaseControl.RegisterShortcut(const Shortcut, IgnoreShift: AnsiString; PressKind: TXShortCutPressInfo; Name, ExecuteState: AnsiString; Tag: Integer; IgnoreFocus: Boolean);
var
  Key: Char;
  Shift, ExcludedShift: TShiftState;
  Info: TXShortCutInfo;
begin
  ExecuteState := Trim(ExecuteState);
  if (ExecuteState <> '') and (PressKind <> spiNone) and (Name <> '') and
     TOSWKeyboard.KeyNameToShortcut(IgnoreShift, ExcludedShift, Key) and
     TOSWKeyboard.KeyNameToShortcut(Shortcut, Shift, Key) then
  begin
    Info := GetShortcutsByName(Name);
    if Info = nil then
    begin
      Info := TXShortCutInfo.Create;
      Info.Name := Name;
      FShortcuts.Add(Info);
    end;
    Info.AllowWhileTyping := IgnoreFocus;
    Info.KeyName := Shortcut;
    Info.KeyCode := Ord(Key);
    Info.Shift := Shift;
    Info.Tag := Tag;
    Info.PressKind := PressKind;
    Info.State := ExecuteState;
    Info.ExcludedShift := ExcludedShift - Shift;
  end;
end;
{ @end $7701F0 }

{ @routine $770330 TXBaseControl_UnregisterShortcut }
procedure TXBaseControl.UnregisterShortcut(AName: AnsiString);
var
  Index: Integer;
begin
  for Index := 0 to FShortcuts.Count - 1 do
    if SameText(TXShortCutInfo(FShortcuts.Get(Index)).Name, AName) then
    begin
      if FShortcuts.Get(Index) = FLastPress then
        FLastPress := nil;
      FShortcuts.DeleteAndFree(Index);
      Break;
    end;
end;
{ @end $770330 }

{ @routine $7703D4 TXBaseControl_UnregisterAllShortcuts }
procedure TXBaseControl.UnregisterAllShortcuts;
begin
  FLastPress := nil;
  FShortcuts.Clean;
end;
{ @end $7703D4 }

{ @routine $7703E8 TXBaseControl_EmulateShortcut }
procedure TXBaseControl.EmulateShortcut(AName: AnsiString);
var
  Shortcut: TXShortCutInfo;
begin
  Shortcut := GetShortcutsByName(AName);
  if Shortcut <> nil then
    DoShortcutGUI(Shortcut);
end;
{ @end $7703E8 }

function TXBaseControl.GetShortcutCount: Integer;
begin
  Result := FShortcuts.Count;
end;

{ @routine $770440 TXBaseControl_GetShortcutsByName }
function TXBaseControl.GetShortcutsByName(AName: AnsiString): TXShortCutInfo;
var
  Index: Integer;
begin
  for Index := 0 to FShortcuts.Count - 1 do
  begin
    Result := TXShortCutInfo(FShortcuts.Get(Index));
    if SameText(Result.Name, AName) then
      Exit;
  end;
  Result := nil;
end;
{ @end $770440 }

function TXBaseControl.GetShortcutsByIndex(Index: Integer): TXShortCutInfo;
begin
  if (Index < FShortcuts.Count) and (Index >= 0) then Result := TXShortCutInfo(FShortcuts.Get(Index))
  else Result := nil;
end;

{ @routine $7704C8 TXBaseControl_ProgressShortcuts }
procedure TXBaseControl.ProgressShortcuts;
var
  CurrentShift: TShiftState;
  I: Integer;
  Shortcut: TXShortCutInfo;
begin
  CurrentShift := TOSWKeyboard.ShiftState;
  for I := FShortcuts.Count - 1 downto 0 do
  begin
    Shortcut := TXShortCutInfo(FShortcuts.List^[I]);
    if not TOSWKeyboard.IsKeyDown(Shortcut.KeyCode) or
       (CurrentShift * Shortcut.Shift <> Shortcut.Shift) or
       (CurrentShift * Shortcut.ExcludedShift <> []) then
    begin
      if (Shortcut.KeyState <> 0) and (Shortcut.PressKind = spiUp) then
      begin
        Shortcut.KeyState := 0;
        DoShortcutGUI(Shortcut);
      end
      else Shortcut.KeyState := 0;
    end;
  end;
  if (GetFocusedControl = nil) or not (ceKeyboard in GetFocusedControl.FInputOptions) then
    for I := FShortcuts.Count - 1 downto 0 do
    begin
      Shortcut := TXShortCutInfo(FShortcuts.List^[I]);
      if TOSWKeyboard.IsKeyDown(Shortcut.KeyCode) and
         (CurrentShift * Shortcut.Shift = Shortcut.Shift) and
         (CurrentShift * Shortcut.ExcludedShift = []) then
      begin
        if (Shortcut.KeyState = 0) and (Shortcut.PressKind <> spiUp) then
        begin
          if Shortcut.PressKind = spiDownRepeat then FKeyRepeatTimer := FKeyRepeatDelay * 10;
          Shortcut.KeyState := 1;
          DoShortcutGUI(Shortcut);
        end
        else Shortcut.KeyState := 1;
      end;
    end
  else
    for I := FShortcuts.Count - 1 downto 0 do
    begin
      Shortcut := TXShortCutInfo(FShortcuts.List^[I]);
      if Shortcut.AllowWhileTyping and TOSWKeyboard.IsKeyDown(Shortcut.KeyCode) and
         (CurrentShift * Shortcut.Shift = Shortcut.Shift) and
         (CurrentShift * Shortcut.ExcludedShift = []) then
      begin
        if (Shortcut.KeyState = 0) and (Shortcut.PressKind <> spiUp) then
        begin
          if Shortcut.PressKind = spiDownRepeat then FKeyRepeatTimer := FKeyRepeatDelay * 10;
          Shortcut.KeyState := 1;
          DoShortcutGUI(Shortcut);
        end
        else Shortcut.KeyState := 1;
      end;
    end;
end;
{ @end $7704C8 }

{ @routine $770690 TXBaseControl_SetLastDouble }
procedure TXBaseControl.SetLastDouble(Sender: TObject);
begin
  if Sender = FLastPress then
    Inc(FPressCount)
  else
    FPressCount := 0;
  FLastPress := Sender;
  FKeyDoubleTimer := FKeyDoubleDelay;
end;
{ @end $770690 }

{ @routine $7706BC TXBaseControl_IsDoubleObject }
function TXBaseControl.IsDoubleObject(Sender: TObject): Boolean;
begin
  if Sender = nil then
    Result := False
  else
    Result := Sender = FLastPress;
end;
{ @end $7706BC }

{ @routine $7706D0 TXBaseControl_InternalHookEvent }
procedure TXBaseControl.InternalHookEvent(Control: TOSWBaseGuiControl; EventCode: TOSWGuiEvent);
begin
  if (FStateOnGUIHookEvent <> '') and (FStateMachine <> nil) then
  begin
    FStateMachine.SetValue('ElementHandle', GuiElementHandleStr(Control));
    if Control <> nil then
      FStateMachine.SetValue('tag', IntToStr(Control.Tag))
    else
      FStateMachine.SetValue('tag', '0');
    FStateMachine.SetValue('Status', cTOSWGUIEvent[EventCode]);
    DoOnGUIHookEvent;
  end;
  inherited InternalHookEvent(Control, EventCode);
end;
{ @end $7706D0 }

{ @routine $7707C8 TXBaseControl_SetProject }
procedure TXBaseControl.SetProject(Value: TObject);
begin
  FProject := Value;
end;
{ @end $7707C8 }

{ @routine $7707D0 TXBaseControl_StoreElementToFile }
procedure TXBaseControl.StoreElementToFile(Control: TOSWBaseGuiControl; const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  try
    SaveToStructChild(Parser.AddSection(nil, '', '', '').AddChild('Setup'), Control);
    Parser.SaveToFile(FileName);
  finally
    Parser.Free;
  end;
end;
{ @end $7707D0 }

{ @routine $770834 TXBaseControl_SetupElementFromFile }
procedure TXBaseControl.SetupElementFromFile(Control: TOSWBaseGuiControl; const FileName: AnsiString);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  try
    if Parser.LoadFromFile(FileName) and (Parser.GetCount > 0) then
    begin
      Control.LoadFromStruct(Parser.GetSection(0), False);
      LoadFromStructChild(Parser.GetSection(0).GetChild('Setup'), Control);
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $770834 }

{ @routine $7708B8 TXBaseControl_SetElementHandlerState }
procedure TXBaseControl.SetElementHandlerState(Control: TOSWBaseGuiControl; const StateName: AnsiString);
begin
  if (Control <> nil) and (FStateMachine <> nil) then
    Control.FScriptStateIndex := FStateMachine.IndexOfState(StateName);
end;
{ @end $7708B8 }

{ @routine $7708E8 TXBaseControl_GetElementHandlerState }
function TXBaseControl.GetElementHandlerState(Control: TOSWBaseGuiControl): AnsiString;
begin
  if (Control = nil) or (FStateMachine = nil) then Result := ''
  else Result := FStateMachine.StateNameByIndex(Control.FScriptStateIndex);
end;
{ @end $7708E8 }

{ @routine $770920 TXGUICameraControl_MouseDown }
function TXGUICameraControl.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean;
begin
  Result := False;
end;
{ @end $770920 }

{ @routine $77092C TXGUICameraControl_MouseMove }
function TXGUICameraControl.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean;
var
  Index: Integer;
begin
  Result := FVisible;
  if not Result then Exit;
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGuiControl then
      if TOSWBaseGuiControl(Get(Index)).MouseMove(Sender, Shift, X, Y) then Exit;
  Result := (ceMouse in FInputOptions) and
    (FRenderBounds.Left <= X) and (FRenderBounds.Right > X) and
    (FRenderBounds.Top <= Y) and (FRenderBounds.Bottom > Y);
  if Result then
  begin
    if Self <> GetControlUnderMouse then InternalMouseEnter(Shift, X, Y);
    InternalMouseMove(Shift, X, Y);
  end
  else if Self = GetControlUnderMouse then InternalMouseLeave(Shift, X, Y);
end;
{ @end $77092C }

{ @routine $770A44 TXGUICameraControl_MouseUp }
function TXGUICameraControl.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean;
begin
  Result := False;
end;
{ @end $770A44 }

{ @routine $770A50 TXBaseControl_LoadBitmapToMaterial }
function TXBaseControl.LoadBitmapToMaterial(const MaterialName: AnsiString; Graphic: TGraphic): Boolean;
var
  Material: TOSWLibMaterial;
begin
  Result := False;
  if (FButtons = nil) or (FButtons.MaterialLibraryInterface = nil) then Exit;
  Material := FButtons.MaterialLibraryInterface.GetMaterialLib(MaterialName);
  if Material <> nil then
  begin
    if not (Material.Material.GetTexture.Image is TOSWPersistentImage) then
      Material.Material.GetTexture.SetImageClassName('TOSWPersistentImage');
    Material.Material.GetTexture.DestroyHandles;
    TOSWPersistentImage(Material.Material.GetTexture.Image).Picture.Graphic := Graphic;
    Material.Material.GetTexture.SetDisabled(False);
    Result := True;
  end;
end;
{ @end $770A50 }

{ @routine $770AF0 TXBaseControl_SetMiniMapTextureToMaterial }
function TXBaseControl.SetMiniMapTextureToMaterial(const MaterialName: AnsiString): Boolean;
var
  Material: TOSWLibMaterial;
begin
  Result := False;
  if (FButtons = nil) or (FButtons.MaterialLibraryInterface = nil) or (FMiniMap = nil) then Exit;
  Material := FButtons.MaterialLibraryInterface.GetMaterialLib(MaterialName);
  if Material <> nil then
  begin
    if not (Material.Material.GetTexture.Image is TOSWRefTextureImage) then
      Material.Material.GetTexture.SetImageClassName('TOSWRefTextureImage');
    if FMiniMap.FUseCustomMaterial then
      TOSWRefTextureImage(Material.Material.GetTexture.Image).ReferenceImage := FMiniMap.FCustomMaterial.GetTexture.Image
    else
      TOSWRefTextureImage(Material.Material.GetTexture.Image).ReferenceImage := FMiniMap.Material.GetTexture.Image;
    Material.Material.GetTexture.SetDisabled(False);
    Result := True;
  end;
end;
{ @end $770AF0 }

{ @routine $770BB8 TXBaseControl_DelayRemoveElement }
procedure TXBaseControl.DelayRemoveElement(Control: TOSWBaseGuiControl);
begin
  if (Control <> nil) and not IsObjectDelayDestroy(Control) then
  begin
    if FHintControl = Control then FHintControl := nil;
    FRemovedControls.Push(Control);
    if Scene <> nil then Scene.BeginLock;
    try
      Control.SetVisible(False);
      Control.SetParent(nil);
    finally
      if Scene <> nil then Scene.EndLock;
    end;
  end;
end;
{ @end $770BB8 }

{ @routine $770C04 TXBaseControl_AddDelayTimeFree }
function TXBaseControl.AddDelayTimeFree(Control: TOSWBaseGuiControl; Delay: Single): TDelayTimeFree;
begin
  Result := nil;
  if (Control <> nil) and not IsObjectDelayDestroy(Control) then
  begin
    Result := TDelayTimeFree.Create;
    Result.Control := Control;
    Result.RemainingTime := Delay;
    FDeferredChanges.Push(Result);
  end;
end;
{ @end $770C04 }

procedure TXBaseControl.CleanDelayTimeFree;
var
  Index: Integer;
begin
  for Index := 0 to FDeferredChanges.Count - 1 do
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    UnregisterGuiControlTree(TDelayTimeFree(FDeferredChanges.List^[Index]).Control);
    {$ENDIF}{$ENDIF}
    TDelayTimeFree(FDeferredChanges.List^[Index]).Control.Free;
  end;
  FDeferredChanges.Clean;
end;

{ @routine $770C4C TXBaseControl_ProgressDelayTimeFree }
procedure TXBaseControl.ProgressDelayTimeFree(const Times: TProgressTimes);
var
  Index: Integer;
  Entry: TDelayTimeFree;
begin
  for Index := FDeferredChanges.Count - 1 downto 0 do
  begin
    Entry := TDelayTimeFree(FDeferredChanges.List^[Index]);
    Entry.RemainingTime := Entry.RemainingTime - Times.DeltaTime;
    if Entry.RemainingTime <= 0 then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      UnregisterGuiControlTree(Entry.Control);
      {$ENDIF}{$ENDIF}
      Entry.Control.Free;
      Entry.Free;
      FDeferredChanges.Delete(Index);
    end;
  end;
end;
{ @end $770C4C }

{ @routine $770CB4 TXBaseControl_IsDelayTimeFree }
function TXBaseControl.IsDelayTimeFree(Control: TOSWBaseGuiControl): Boolean;
var
  Index: Integer;
begin
  Result := False;
  for Index := 0 to FDeferredChanges.Count - 1 do
  begin
    if Control = TDelayTimeFree(FDeferredChanges.List^[Index]).Control then Result := True
    else Result := FindChild(TDelayTimeFree(FDeferredChanges.List^[Index]).Control, Control);
    if Result then Break;
  end;
end;
{ @end $770CB4 }

{ @routine $770D00 TXBaseControl_RemoveDelayTimeFree }
procedure TXBaseControl.RemoveDelayTimeFree(Control: TOSWBaseGuiControl);
var
  Index: Integer;
begin
  for Index := FDeferredChanges.Count - 1 downto 0 do
    if TDelayTimeFree(FDeferredChanges.List^[Index]).Control = Control then
    begin
      TDelayTimeFree(FDeferredChanges.List^[Index]).Free;
      FDeferredChanges.Delete(Index);
      Exit;
    end;
end;
{ @end $770D00 }

{ @routine $770D44 TXBaseControl_AddDelayState }
procedure TXBaseControl.AddDelayState(const State: AnsiString; Unique, First: Boolean);
begin
  if (Unique and (FDelayedStates.IndexOf(State) < 0)) or not Unique then
  begin
    if First then
      FDelayedStates.Insert(0, State)
    else
      FDelayedStates.Add(State);
  end;
end;
{ @end $770D44 }

{ @routine $770D94 TXBaseControl_RemoveDelayState }
procedure TXBaseControl.RemoveDelayState(const State: AnsiString);
var
  Index: Integer;
begin
  while FDelayedStates.IndexOf(State) >= 0 do
  begin
    Index := FDelayedStates.IndexOf(State);
    FDelayedStates.Delete(Index);
  end;
end;
{ @end $770D94 }

{ @routine $770DD0 TXBaseControl_ClearDelayStates }
procedure TXBaseControl.ClearDelayStates;
begin
  FDelayedStates.Clear;
end;
{ @end $770DD0 }

{ @routine $770DDC TXBaseControl_CountDelayStates }
function TXBaseControl.CountDelayStates: Integer;
begin
  Result := FDelayedStates.Count;
end;
{ @end $770DDC }

{ @routine $770DE8 TXBaseControl_FindDelayState }
function TXBaseControl.FindDelayState(const State: AnsiString): Integer;
begin
  Result := FDelayedStates.IndexOf(State);
end;
{ @end $770DE8 }

{ @routine $770DF4 TXBaseControl_EvaluateDelayStates }
procedure TXBaseControl.EvaluateDelayStates;
begin
  if FStateMachine <> nil then
    while FDelayedStates.Count > 0 do
    begin
      FStateMachine.SwitchToState(FDelayedStates[0]);
      StateMachineEvaluate;
      if FDelayedStates.Count > 0 then
        FDelayedStates.Delete(0);
    end;
end;
{ @end $770DF4 }

{ @routine $770E7C TXBaseControl_SetEvent }
procedure TXBaseControl.SetEvent(Kind: TOSWGuiEvent; Sender: TOSWBaseGuiControl);
begin
  FEventKind := Kind;
  FSender := PtrInt(Sender);
end;
{ @end $770E7C }

{ @routine $770E8C TXBaseControl_AddSender }
procedure TXBaseControl.AddSender(Control: TOSWBaseGuiControl);
begin
  if FEventControls.IndexOf(Control) = -1 then
    FEventControls.Add(Control);
end;
{ @end $770E8C }

{ @routine $770EB4 TXBaseControl_ClearEvents }
procedure TXBaseControl.ClearEvents;
begin
  FEventKind := geNone;
  FEventControls.Clear;
  FSender := 0;
end;
{ @end $770EB4 }

{ @routine $770ED4 TXBaseControl_EventToParent }
function TXBaseControl.EventToParent(Control: TOSWBaseGuiControl): Boolean;
var
  Count: Integer;
begin
  if (FStateMachine <> nil) and (FEventKind <> geNone) and (Control <> nil) and
     (Control is TOSWBaseGuiControl) and (Control.FParent is TOSWBaseGuiControl) and
     (TOSWBaseGuiControl(Control.FParent).FScriptStateIndex >= 0) then
  begin
    Count := FEventControls.Count;
    FStateMachine.SwitchToStateByIndex(TOSWBaseGuiControl(Control.FParent).FScriptStateIndex);
    StateMachineEvaluate;
    Result := Count < FEventControls.Count;
  end
  else Result := False;
end;
{ @end $770ED4 }

{ @routine $770F4C TXBaseControl_EventToInherited }
function TXBaseControl.EventToInherited(Control: TOSWBaseGuiControl): Boolean;
var
  Count: Integer;
begin
  if (FStateMachine <> nil) and (FEventKind <> geNone) and (Control <> nil) and
     (Control is TOSWBaseGuiControl) and (Control.FParent is TOSWBaseGuiControl) then
  begin
    if TOSWBaseGuiControl(Control.FParent).FScriptStateIndex >= 0 then
    begin
      Count := FEventControls.Count;
      FStateMachine.SwitchToStateByIndex(TOSWBaseGuiControl(Control.FParent).FScriptStateIndex);
      StateMachineEvaluate;
      if Count < FEventControls.Count then Result := True
      else Result := EventToInherited(TOSWBaseGuiControl(Control.FParent));
    end
    else Result := EventToInherited(TOSWBaseGuiControl(Control.FParent));
  end
  else Result := False;
end;
{ @end $770F4C }

{ @routine $770FD4 TXBaseControl_IsEventAccepted }
function TXBaseControl.IsEventAccepted(Control: TOSWBaseGuiControl): Boolean;
begin
  Result := FEventControls.IndexOf(Control) >= 0;
end;
{ @end $770FD4 }

{ @routine $770FF0 TXBaseControl_EventAccepted }
procedure TXBaseControl.EventAccepted(Control: TOSWBaseGuiControl);
begin
  AddSender(Control);
end;
{ @end $770FF0 }

{ @routine $770FF8 TXBaseControl_AddDelayTimeExec }
function TXBaseControl.AddDelayTimeExec(const State: AnsiString; const Time: Single; const Uniq: Boolean): Integer;
var
  Index: Integer;
  Entry: TDelayTimeExec;
begin
  if Uniq then
  begin
    Index := FindDelayTimeExec(State);
    Entry := GetDelayTimeExec(Index);
  end
  else
  begin
    Index := -1;
    Entry := nil;
  end;
  if Entry = nil then
  begin
    Entry := TDelayTimeExec.Create;
    Index := FTimedStates.Add(Entry);
  end;
  Entry.State := State;
  Entry.RemainingTime := Time;
  Result := Index;
end;
{ @end $770FF8 }

{ @routine $771064 TXBaseControl_DeleteDelayTimeExec }
procedure TXBaseControl.DeleteDelayTimeExec(const Ind: Integer; const Evaluate: Boolean);
begin
  if (Ind >= 0) and (Ind < FTimedStates.Count) then
  begin
    if Evaluate then
      EvaluateDelayTimeExec(Ind);
    FTimedStates.DeleteAndFree(Ind);
  end;
end;
{ @end $771064 }

{ @routine $771098 TXBaseControl_ClearDelayTimeExec }
procedure TXBaseControl.ClearDelayTimeExec(const Evaluate: Boolean);
begin
  if Evaluate then
    EvaluateDelayTimeExec;
  FTimedStates.Clean;
end;
{ @end $771098 }

{ @routine $7710B4 TXBaseControl_CountDelayTimeExec }
function TXBaseControl.CountDelayTimeExec: Integer;
begin
  Result := FTimedStates.Count;
end;
{ @end $7710B4 }

{ @routine $7710C0 TXBaseControl_FindDelayTimeExec }
function TXBaseControl.FindDelayTimeExec(const State: AnsiString): Integer;
var
  Index: Integer;
begin
  Result := -1;
  for Index := 0 to FTimedStates.Count - 1 do
    if SameText(State, GetDelayTimeExec(Index).State) then
    begin
      Result := Index;
      Break;
    end;
end;
{ @end $7710C0 }

{ @routine $77110C TXBaseControl_EvaluateDelayTimeExec }
procedure TXBaseControl.EvaluateDelayTimeExec(const Ind: Integer);
begin
  try
    if (FStateMachine <> nil) and (Ind >= 0) and (Ind < FTimedStates.Count) and
      (GetDelayTimeExec(Ind).State <> '') then
    begin
      FStateMachine.SwitchToState(GetDelayTimeExec(Ind).State);
      StateMachineEvaluate;
    end;
  except
    on E: Exception do
      {$IFNDEF UTILITY}eLog('TXBaseControl.EvaluateDelayTimeExec(%d) exception: %s: %s', [Ind, E.ClassName, E.Message]){$ENDIF};
  end;
end;
{ @end $77110C }

{ @routine $771184 TXBaseControl_EvaluateAllDelayTimeExec }
procedure TXBaseControl.EvaluateDelayTimeExec; // @identity EvaluateAllDelayTimeExec
var
  Index: Integer;
begin
  for Index := 0 to FTimedStates.Count - 1 do
    EvaluateDelayTimeExec(Index);
end;
{ @end $771184 }

{ @routine $7711AC TXBaseControl_ProgressDelayTimeExec }
procedure TXBaseControl.ProgressDelayTimeExec(const Times: TProgressTimes);
var
  Index: Integer;
  Pending: TDelayTimeExec;
begin
  for Index := FTimedStates.Count - 1 downto 0 do
  begin
    if Index >= FTimedStates.Count then Continue;
    Pending := TDelayTimeExec(FTimedStates.List^[Index]);
    Pending.RemainingTime := Pending.RemainingTime - Times.DeltaTime;
    if Pending.RemainingTime <= 0 then
    begin
      EvaluateDelayTimeExec(Index);
      if (Index >= 0) and (Index < FTimedStates.Count) and (FTimedStates.List^[Index] = Pending) then
        FTimedStates.DeleteAndFree(Index);
    end;
  end;
end;
{ @end $7711AC }

{ @routine $77120C TXBaseControl_NextDelayTimeExec }
function TXBaseControl.NextDelayTimeExec: TDelayTimeExec;
var
  Index: Integer;
begin
  if FTimedStates.Count > 0 then
  begin
    Result := TDelayTimeExec(FTimedStates.List^[0]);
    for Index := 1 to FTimedStates.Count - 1 do
      if TDelayTimeExec(FTimedStates.List^[Index]).RemainingTime < Result.RemainingTime then
        Result := TDelayTimeExec(FTimedStates.List^[Index]);
  end
  else
    Result := nil;
end;
{ @end $77120C }

{ @routine $771258 TXBaseControl_NextIndexDelayTimeExec }
function TXBaseControl.NextIndexDelayTimeExec: Integer;
var
  Index: Integer;
begin
  if FTimedStates.Count > 0 then
  begin
    Result := 0;
    for Index := 1 to FTimedStates.Count - 1 do
      if TDelayTimeExec(FTimedStates.List^[Index]).RemainingTime <
        TDelayTimeExec(FTimedStates.List^[Result]).RemainingTime then
        Result := Index;
  end
  else
    Result := -1;
end;
{ @end $771258 }

{ @routine $7712AC TXBaseControl_NextStateDelayTimeExec }
function TXBaseControl.NextStateDelayTimeExec: AnsiString;
var
  Entry: TDelayTimeExec;
begin
  Entry := NextDelayTimeExec;
  if Entry = nil then
    Result := ''
  else
    Result := Entry.State;
end;
{ @end $7712AC }

{ @routine $7712D4 TXBaseControl_NextTimeDelayTimeExec }
function TXBaseControl.NextTimeDelayTimeExec: Single;
var
  Entry: TDelayTimeExec;
begin
  Entry := NextDelayTimeExec;
  if Entry = nil then
    Result := 0
  else
    Result := Entry.RemainingTime;
end;
{ @end $7712D4 }

{ @routine $7712F0 TXBaseControl_GetDelayTimeExec }
function TXBaseControl.GetDelayTimeExec(Index: Integer): TDelayTimeExec;
begin
  if (Index >= 0) and (Index < FTimedStates.Count) then
    Result := TDelayTimeExec(FTimedStates.List^[Index])
  else
    Result := nil;
end;
{ @end $7712F0 }

{ @routine $771310 TXProgressControl_ProgressGUI }
procedure TXProgressControl.ProgressGUI;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then Exit;
  {$ENDIF}{$ENDIF}
  if FControl = nil then Exit;
  try
    FControl.DoProgressGUI;
    FControl.FProgressDeltaTime := System.Frac(FControl.FProgressDeltaTime);
  except
    on E: Exception do
    begin
      {$IFNDEF UTILITY}eLog('OnException: ProgressGUI (%s: %s)', [E.ClassName, E.Message]){$ENDIF};
      if FControl.Scene <> nil then FControl.Scene.UnlockUpdating;
    end;
  end;
end;
{ @end $771310 }

{ @routine $7713DC TXProgressControl_ProgressKey }
procedure TXProgressControl.ProgressKey;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then Exit;
  {$ENDIF}{$ENDIF}
  if FControl = nil then Exit;
  try
    if TOSWKeyboard.UpdateKeysUpState then FControl.ProgressShortcuts;
  except
    on E: Exception do
    begin
      {$IFNDEF UTILITY}eLog('OnException: ProgressKey (%s: %s)', [E.ClassName, E.Message]){$ENDIF};
      if FControl.Scene <> nil then FControl.Scene.UnlockUpdating;
    end;
  end;
end;
{ @end $7713DC }

{ @routine $7714A0 TXProgressControl_Execute }
procedure TXProgressControl.Execute;
begin
  while not Terminated do
    if (FControl <> nil) and (FControl.FProject <> nil) and
       (TXProject(FControl.FProject).FProjectMode = pmRun) then
    begin
      Synchronize(ProgressKey);
      if (not Terminated) and (FControl <> nil) and
         FControl.FProgressEnabled and (FControl.FProgressInterval > 0) and
         FControl.FVisible and (FControl.FProgressDeltaTime > 1) then
        Synchronize(ProgressGUI);
      Sleep(10);
    end
    else Sleep(100);
end;
{ @end $7714A0 }

{ @routine $771524 TXProgressControl_Create }
constructor TXProgressControl.Create(Control: TXBaseControl);
begin
  FControl := Control;
  FreeOnTerminate := False;
  inherited Create(False);
  Priority := tpHigher;
end;
{ @end $771524 }

{ @routine $77156C TXProgressControl_Destroy }
destructor TXProgressControl.Destroy;
begin
  FControl := nil;
  inherited Destroy;
end;
{ @end $77156C }

// @unit-initialization $7715E0
// @unit-finalization $771598
initialization
  RegisterGuiClass(TXGUICameraControl);
end.

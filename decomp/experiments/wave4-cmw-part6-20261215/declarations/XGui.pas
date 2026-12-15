unit XGui;

interface

uses Classes, Types, Controls, OSWParents;

type
  TXShortCutPressInfo = (spiNone, spiDown, spiUp, spiDownRepeat);

  TXShortCutInfo = class(TObject)
  public
    KeyCode: Byte;
    KeyName: AnsiString;
    Shift: TShiftState;
    State: AnsiString;
    Tag: Integer;
    PressKind: TXShortCutPressInfo;
    Name: AnsiString;
    KeyState: Byte;
    AllowWhileTyping: Boolean;
    ExcludedShift: TShiftState;
    FUnknown28: Int64;
  end;

  TXBaseControl = class(TXGuiLayer)
  public
    FShortcuts: TObject;
    FLastKey: Word;
    FLastKeyShift: TShiftState;
    FKeyRepeatDelay: Single;
    FKeyDoubleDelay: Single;
    FHintWaitDelay: Single;
    FKeyRepeatTimer: Single;
    FKeyDoubleTimer: Single;
    FHintTimer: Single;
    FLastPress: TObject;
    FPressCount: Integer;
    FHintControl: TObject;
    FCameraControl: TObject;
    FBottomLayer: TXGuiLayer;
    FInputLayer: TXGuiLayer;
    FTopLayer: TXGuiLayer;
    FMiniMap: TObject;
    FStateMachine: TObject;
    FStateOnCreateGUI: AnsiString;
    FStateOnDestroyGUI: AnsiString;
    FStateOnUpdateGUI: AnsiString;
    FStateOnPressGUI: AnsiString;
    FStateOnUnPressGUI: AnsiString;
    FStateOnClickGUI: AnsiString;
    FStateOnProgressGUI: AnsiString;
    FStateOnPressMiniMap: AnsiString;
    FStateOnResizeGUI: AnsiString;
    FStateOnMouseEnterGUI: AnsiString;
    FStateOnMouseLeaveGUI: AnsiString;
    FStateOnMouseMove: AnsiString;
    FStateOnMouseDown: AnsiString;
    FStateOnMouseUp: AnsiString;
    FStateOnHintGUI: AnsiString;
    FStateOnClearSelection: AnsiString;
    FStateOnProcessSelection: AnsiString;
    FStateOnBeginSelection: AnsiString;
    FStateOnEndSelection: AnsiString;
    FStateOnCameraRotate: AnsiString;
    FStateOnCameraDistance: AnsiString;
    FStateOnCmdExecute: AnsiString;
    FStateOnBeforeCmdExecute: AnsiString;
    FStateOnBeforeSWallProcess: AnsiString;
    FStateOnKeyDown: AnsiString;
    FStateOnChange: AnsiString;
    FStateOnLanChange: AnsiString;
    FStateOnGUIHookEvent: AnsiString;
    FStateOnBeforeLoadMap: AnsiString;
    FStateOnAfterLoadMap: AnsiString;
    FStateOnAfterFullLoadMap: AnsiString;
    FStateOnBeforeSaveMap: AnsiString;
    FStateOnAfterSaveMap: AnsiString;
    FProgressInterval: Integer;
    FProgressDeltaTime: Double;
    FProgressEnabled: Boolean;
    FStatePending: Boolean;
    FProject: TObject;
    FPreviousMouseX: Integer;
    FPreviousMouseY: Integer;
    FMouseX: Integer;
    FMouseY: Integer;
    FMouseButton: TMouseButton;
    FFileName: AnsiString;
    FMouseDownPosition: TPoint;
    FRestartPending: Boolean;
    FRemovedControls: TObject;
    FDelayedStates: TStringList;
    FDeferredChanges: TObject;
    FEventKind: TOSWGuiEvent;
    FEventControls: TObject;
    FSender: Integer;
    FTimedStates: TObject;
    FStateOnMouseWheel: AnsiString;
    FMouseWheelDelta: Integer;
    FProgressThread: TObject;
  end;

implementation

end.

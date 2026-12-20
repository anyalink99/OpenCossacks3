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
    Member1109: TXShortCutPressInfo;
    Name: AnsiString;
    KeyState: Byte;
    Member0007: Boolean;
    Member0089: TShiftState;
    FUnknown28: Int64;
  end;

  TXBaseControl = class(TXGuiLayer)
  public
    FShortcuts: TObject;
    FLastKey: Word;
    FField0412: TShiftState;
    FKeyRepeatDelay: Single;
    FKeyDoubleDelay: Single;
    FHintWaitDelay: Single;
    FField0401: Single;
    FField0400: Single;
    FHintTimer: Single;
    FField0416: TObject;
    FField0616: Integer;
    FHintControl: TObject;
    FCameraControl: TObject;
    FField0136: TXGuiLayer;
    FField0392: TXGuiLayer;
    FField0942: TXGuiLayer;
    FMiniMap: TObject;
    FStateMachine: TObject;
    FField0802: AnsiString;
    FField0803: AnsiString;
    FField0806: AnsiString;
    FStateOnPressGUI: AnsiString;
    FStateOnUnPressGUI: AnsiString;
    FStateOnClickGUI: AnsiString;
    FField0804: AnsiString;
    FStateOnPressMiniMap: AnsiString;
    FField0805: AnsiString;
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
    FField0807: Boolean;
    FProject: TObject;
    FField0629: Integer;
    FField0630: Integer;
    FMouseX: Integer;
    FMouseY: Integer;
    FMouseButton: TMouseButton;
    FFileName: AnsiString;
    FField0481: TPoint;
    FField0703: Boolean;
    FField0690: TObject;
    FField0215: TStringList;
    FField0209: TObject;
    FEventKind: TOSWGuiEvent;
    FField0257: TObject;
    FSender: Integer;
    FField0858: TObject;
    FStateOnMouseWheel: AnsiString;
    FField0492: Integer;
    FField0654: TObject;
  end;

implementation

end.

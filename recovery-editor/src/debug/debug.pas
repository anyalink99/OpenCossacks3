unit debug;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, XStateMachine, OSWVectorTypes;

type
  TfrmDebug = class;
  PMsgStyle = ^TMsgStyle;
  TMsgStyle = record
    FontColor: TColor;
    BackColor: TColor;
    Name: string;
  end;

  { InstanceSize 852 }
  TfrmDebug = class(TForm)
  public
    log: TListBox; // +2F8
    PopupMenu: TPopupMenu; // +2FC
    MenuItemClearLog: TMenuItem; // +300
    MenuItemN1: TMenuItem; // +304
    MenuItemSaveAs: TMenuItem; // +308
    SaveDialog: TSaveDialog; // +30C
    MenuItemAddDelimiter: TMenuItem; // +310
    MenuItemN2: TMenuItem; // +314
    MenuItemDebugTurnOn: TMenuItem; // +318
    MenuItemDebugTurnOff: TMenuItem; // +31C
    MenuItemN3: TMenuItem; // +320
    MenuItemStateMachinePopUpMenu: TMenuItem; // +324
    MenuItemHighLight: TMenuItem; // +328
    MenuItemHighLightWord: TMenuItem; // +32C
    MenuItemDebugKeys: TMenuItem; // +330
    MenuItemFindnext: TMenuItem; // +334
    MenuItemN4: TMenuItem; // +338
    MenuItemFindprev: TMenuItem; // +33C
    MenuItemDebugCtrlWindow: TMenuItem; // +340
    MenuItemShowProfiler: TMenuItem; // +344
    MenuItemCopyLogToClipboard: TMenuItem; // +348
    MenuItemScriptExecution: TMenuItem; // +34C
    FStateMachine: TXStateMachine; // +350
    constructor Create(AOwner: TComponent); override; // @00A2360C
    destructor Destroy; override; // @00A23718
    procedure AddMessage(const S: string; Style: PMsgStyle); // @00A22FCC
    procedure FormClose(AObject: TObject; var AValue: TCloseAction); // @00A23098
    procedure MenuItemClearLogClick(AObject: TObject); // @00A230A4
    procedure logDrawItem(Control: TWinControl; Index: Integer; const ARect: TRect; State: TOwnerDrawState); // @00A230B8
    procedure FormCreate(AObject: TObject); // @00A23208
    procedure MenuItemSaveAsClick(Sender: TObject); // @00A2357C
    procedure MenuItemAddDelimiterClick(AObject: TObject); // @00A23604
    procedure MenuItemDebugTurnOnClick(Sender: TObject); // @00A23740
    procedure MenuItemDebugTurnOffClick(Sender: TObject); // @00A237EC
    procedure ExecuteState(const S: string); // @00A23898
    procedure PopupMenuPopup(Sender: TObject); // @00A238AC
    procedure ExecuteStatePopUpMenuClick(Sender: TObject); // @00A23B40
    procedure EditStateMachinePopUpMenuClick(Sender: TObject); // @00A23B4C
    procedure EditStateMachineModalPopUpMenuClick(Sender: TObject); // @00A23B88
    procedure MenuItemHighLightClick(Sender: TObject); // @00A23BC0
    procedure MenuItemHighLightWordClick(Sender: TObject); // @00A23C50
    procedure OnClickDebugKeyItem(Sender: TObject); // @00A23D60
    procedure MenuItemFindnextClick(Sender: TObject); // @00A23E0C
    procedure MenuItemFindprevClick(Sender: TObject); // @00A23F18
    procedure MenuItemDebugCtrlWindowClick(AObject: TObject); // @00A24004
    procedure MenuItemShowProfilerClick(AObject: TObject); // @00A24010
    procedure FormDestroy(AObject: TObject); // @00A2401C
    procedure MenuItemCopyLogToClipboardClick(Sender: TObject); // @00A24030
    procedure MenuItemScriptExecutionClick(AObject: TObject); // @00A2408C
    property StateMachine: TXStateMachine read FStateMachine write FStateMachine; // ?
  end;

var
  cMsgStyleAssert: TMsgStyle; // @00A2FB60
  LogFileEnabled: Boolean; // @00A3B950
  frmDebug: TfrmDebug; // @00A3B964
  DisabledAssertion: Boolean; // @00A3B984

function FormDebug: TfrmDebug; // @00A221BC
function _Assert(S: string): Integer; // @00A221C4
procedure Assert(AObject: TObject; Index: Integer; S: string); overload;
procedure Assert(Condition: Boolean; Msg: string); overload;
procedure DisabledLog(Value: Boolean); // @00A226AC
procedure DisabledLogGlobal(Value: Boolean); // @00A226B4
function IsDisabledLogGlobal: Boolean; // @00A226EC
procedure DisabledLoadStateMachine(Value: Boolean); // @00A226F4
procedure ResetTLog; // @00A226FC
procedure ClearLog; // @00A22724
function TLog(const S: string): string; // @00A2274C
procedure OLog(const S: string); // @00A228A0
procedure CLog; // @00A22980
procedure ResetLogLevel; // @00A229E4
procedure InitLogWnd(AOwner: TComponent); // @00A229EC
procedure ReleaseLogWnd; // @00A22A2C
procedure LogDelimiter; // @00A22A48
function Info(const S: string): string; overload; // @00A22B84
function Info(const S1: string; S2: string): string; overload; // @00A22BEC ?
function LogEx(const S: string): string; // @00A22C58
function ScriptErrLog(const S: string): string; // @00A22CD8
function ScriptTimeLog(const S: string): string; // @00A22D40
function Log(const S: string): string; // @00A22EA0
function ELog(const S: string): string; // @00A22F64
procedure DebugState(AObject: TObject; Index: Integer); // @00A23218
procedure DebugHere(Condition: Boolean); // @00A23368
function DebugIsTurnOn(S: string): Boolean; // @00A23370
procedure DebugTurnOn(S: string); // @00A233F8
procedure DebugTurnOff(S: string); // @00A234B4
procedure DebugTurnAllReset; // @00A23570
procedure LogFileAssign; // @00A240B0
procedure LogFileAdd(S, S2: string); // @00A24298
procedure LogFileClose; // @00A24404

implementation


function FormDebug: TfrmDebug; {@00A221BC}
begin
end;

function _Assert(S: string): Integer;
begin
  Result := 0;
  S := 'ASSERT'#10#13'-----------------------'#10#13 + S + #10#13'-----------------------'#10#13'Debug It?';
  if DisabledAssertion then
  begin
    if frmDebug <> nil then
    begin
      frmDebug.AddMessage(S, @cMsgStyleAssert);
      with frmDebug.log do
        ItemIndex := Items.Count - 1;
    end;
    if LogFileEnabled then
      LogFileAdd(S, cMsgStyleAssert.Name);
  end
  else
  begin
    Result := MessageDlg(S + #10#13 + 'Cancel to disable assertion', mtError, [mbYes, mbCancel, mbIgnore], 0);
    if Result = mrCancel then
      DisabledAssertion := True;
  end;
end;

procedure Assert(AObject: TObject; Index: Integer; S: string);
begin
  S := 'ASSERT'#10#13'-----------------------'#10#13 + S + #10#13'-----------------------'#10#13'Debug It?';
  if DisabledAssertion then
  begin
    if frmDebug <> nil then
    begin
      frmDebug.AddMessage(S, @cMsgStyleAssert);
      with frmDebug.log do
        ItemIndex := Items.Count - 1;
    end;
    if LogFileEnabled then
      LogFileAdd(S, cMsgStyleAssert.Name);
  end
  else
    case MessageDlg(S + #10#13 + 'Cancel to disable assertion', mtError, [mbYes, mbCancel, mbIgnore], 0) of
      mrYes: DebugState(AObject, Index);
      mrCancel: DisabledAssertion := True;
    end;
end;

procedure Assert(Condition: Boolean; Msg: string);
begin
end;

procedure DisabledLog(Value: Boolean); {@00A226AC}
begin
end;

procedure DisabledLogGlobal(Value: Boolean); {@00A226B4}
begin
end;

function IsDisabledLogGlobal: Boolean; {@00A226EC}
begin
end;

procedure DisabledLoadStateMachine(Value: Boolean); {@00A226F4}
begin
end;

procedure ResetTLog; {@00A226FC}
begin
end;

procedure ClearLog; {@00A22724}
begin
end;

function TLog(const S: string): string; {@00A2274C}
begin
end;

procedure OLog(const S: string); {@00A228A0}
begin
end;

procedure CLog; {@00A22980}
begin
end;

procedure ResetLogLevel; {@00A229E4}
begin
end;

procedure InitLogWnd(AOwner: TComponent); {@00A229EC}
begin
end;

procedure ReleaseLogWnd; {@00A22A2C}
begin
end;

procedure LogDelimiter; {@00A22A48}
begin
end;

function Info(const S: string): string; {@00A22B84}
begin
end;

function Info(const S1: string; S2: string): string; {@00A22BEC}
begin
end;

function LogEx(const S: string): string; {@00A22C58}
begin
end;

function ScriptErrLog(const S: string): string; {@00A22CD8}
begin
end;

function ScriptTimeLog(const S: string): string; {@00A22D40}
begin
end;

function Log(const S: string): string; {@00A22EA0}
begin
end;

function ELog(const S: string): string; {@00A22F64}
begin
end;

procedure TfrmDebug.AddMessage(const S: string; Style: PMsgStyle); {@00A22FCC}
begin
end;

procedure TfrmDebug.FormClose(AObject: TObject; var AValue: TCloseAction); {@00A23098}
begin
end;

procedure TfrmDebug.MenuItemClearLogClick(AObject: TObject); {@00A230A4}
begin
end;

procedure TfrmDebug.logDrawItem(Control: TWinControl; Index: Integer; const ARect: TRect; State: TOwnerDrawState); {@00A230B8}
begin
end;

procedure TfrmDebug.FormCreate(AObject: TObject); {@00A23208}
begin
end;

procedure DebugState(AObject: TObject; Index: Integer);
var
  WasDebugger: Boolean;
  Breakpoints: TXBreakpoints;
begin
  if AObject <> nil then
    if TXStateMachine(AObject).GetStates(Index) <> nil then
    begin
      WasDebugger := TXDWSState(TXStateMachine(AObject).GetStates(Index)).GetDebugger;
      TXDWSState(TXStateMachine(AObject).GetStates(Index)).SetDebugger(True);
      if TXDWSState(TXStateMachine(AObject).GetStates(Index)).FBreakpoints = nil then
      begin
        SetLength(Breakpoints, 1);
        Breakpoints[High(Breakpoints)] := 0;
        TXDWSState(TXStateMachine(AObject).GetStates(Index)).FBreakpoints := Breakpoints;
      end
      else
        Breakpoints := nil;
      try
        TXStateMachine(AObject).ExecuteStateByIndex(Index);
      except
      end;
      TXDWSState(TXStateMachine(AObject).GetStates(Index)).SetDebugger(WasDebugger);
      if Breakpoints <> nil then
        TXDWSState(TXStateMachine(AObject).GetStates(Index)).FBreakpoints := nil;
    end;
end;

procedure DebugHere(Condition: Boolean); {@00A23368}
begin
end;

function DebugIsTurnOn(S: string): Boolean; {@00A23370}
begin
end;

procedure DebugTurnOn(S: string); {@00A233F8}
begin
end;

procedure DebugTurnOff(S: string); {@00A234B4}
begin
end;

procedure DebugTurnAllReset; {@00A23570}
begin
end;

procedure TfrmDebug.MenuItemSaveAsClick(Sender: TObject); {@00A2357C}
begin
end;

procedure TfrmDebug.MenuItemAddDelimiterClick(AObject: TObject); {@00A23604}
begin
end;

constructor TfrmDebug.Create(AOwner: TComponent); {@00A2360C}
begin
end;

destructor TfrmDebug.Destroy; {@00A23718}
begin
end;

procedure TfrmDebug.MenuItemDebugTurnOnClick(Sender: TObject); {@00A23740}
begin
end;

procedure TfrmDebug.MenuItemDebugTurnOffClick(Sender: TObject); {@00A237EC}
begin
end;

procedure TfrmDebug.ExecuteState(const S: string); {@00A23898}
begin
end;

procedure TfrmDebug.PopupMenuPopup(Sender: TObject); {@00A238AC}
begin
end;

procedure TfrmDebug.ExecuteStatePopUpMenuClick(Sender: TObject); {@00A23B40}
begin
end;

procedure TfrmDebug.EditStateMachinePopUpMenuClick(Sender: TObject); {@00A23B4C}
begin
end;

procedure TfrmDebug.EditStateMachineModalPopUpMenuClick(Sender: TObject); {@00A23B88}
begin
end;

procedure TfrmDebug.MenuItemHighLightClick(Sender: TObject); {@00A23BC0}
begin
end;

procedure TfrmDebug.MenuItemHighLightWordClick(Sender: TObject); {@00A23C50}
begin
end;

procedure TfrmDebug.OnClickDebugKeyItem(Sender: TObject); {@00A23D60}
begin
end;

procedure TfrmDebug.MenuItemFindnextClick(Sender: TObject); {@00A23E0C}
begin
end;

procedure TfrmDebug.MenuItemFindprevClick(Sender: TObject); {@00A23F18}
begin
end;

procedure TfrmDebug.MenuItemDebugCtrlWindowClick(AObject: TObject); {@00A24004}
begin
end;

procedure TfrmDebug.MenuItemShowProfilerClick(AObject: TObject); {@00A24010}
begin
end;

procedure TfrmDebug.FormDestroy(AObject: TObject); {@00A2401C}
begin
end;

procedure TfrmDebug.MenuItemCopyLogToClipboardClick(Sender: TObject); {@00A24030}
begin
end;

procedure TfrmDebug.MenuItemScriptExecutionClick(AObject: TObject); {@00A2408C}
begin
end;

procedure LogFileAssign; {@00A240B0}
begin
end;

procedure LogFileAdd(S, S2: string); {@00A24298}
begin
end;

procedure LogFileClose; {@00A24404}
begin
end;

end.

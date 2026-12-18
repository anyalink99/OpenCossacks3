unit debug;

interface

uses Classes, Forms, StdCtrls, Menus, Dialogs, Variants, XStateMachine, {$IFDEF LINUX}LCLType, LMessages, LCLIntf{$ELSE}Windows, Messages{$ENDIF}, Controls, Types, Graphics;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

type
  TMsgStyle = record // @size $0C
    TextColor: Integer; // @offset $00
    BackColor: Integer; // @offset $04
    Name: AnsiString; // @offset $08
  end;
  PMsgStyle = ^TMsgStyle;

  TfrmDebug = class(TForm) // @size $354
  published
    log: TListBox; // @offset $2F8
    PopupMenu: TPopupMenu; // @offset $2FC
    MenuItemClearLog: TMenuItem; // @offset $300
    MenuItemN1: TMenuItem; // @offset $304
    MenuItemSaveAs: TMenuItem; // @offset $308
    SaveDialog: TSaveDialog; // @offset $30C
    MenuItemAddDelimiter: TMenuItem; // @offset $310
    MenuItemN2: TMenuItem; // @offset $314
    MenuItemDebugTurnOn: TMenuItem; // @offset $318
    MenuItemDebugTurnOff: TMenuItem; // @offset $31C
    MenuItemN3: TMenuItem; // @offset $320
    MenuItemStateMachinePopUpMenu: TMenuItem; // @offset $324
    MenuItemHighLight: TMenuItem; // @offset $328
    MenuItemHighLightWord: TMenuItem; // @offset $32C
    MenuItemDebugKeys: TMenuItem; // @offset $330
    MenuItemFindnext: TMenuItem; // @offset $334
    MenuItemN4: TMenuItem; // @offset $338
    MenuItemFindprev: TMenuItem; // @offset $33C
    MenuItemDebugCtrlWindow: TMenuItem; // @offset $340
    MenuItemShowProfiler: TMenuItem; // @offset $344
    MenuItemCopyLogToClipboard: TMenuItem; // @offset $348
    MenuItemScriptExecution: TMenuItem; // @offset $34C
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $8CEDE4
    procedure MenuItemClearLogClick(Sender: TObject); // @addr $8CEDF0
    procedure logDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); // @addr $8CEE04
    procedure FormCreate(Sender: TObject); // @addr $8CEF54
    procedure MenuItemSaveAsClick(Sender: TObject); // @addr $8CF178
    procedure MenuItemAddDelimiterClick(Sender: TObject); // @addr $8CF200
    procedure MenuItemDebugTurnOnClick(Sender: TObject); // @addr $8CF33C
    procedure MenuItemDebugTurnOffClick(Sender: TObject); // @addr $8CF3E8
    procedure PopupMenuPopup(Sender: TObject); // @addr $8CF4A8
    procedure ExecuteStatePopUpMenuClick(Sender: TObject); // @addr $8CF73C
    procedure EditStateMachinePopUpMenuClick(Sender: TObject); // @addr $8CF748
    procedure EditStateMachineModalPopUpMenuClick(Sender: TObject); // @addr $8CF784
    procedure MenuItemHighLightClick(Sender: TObject); // @addr $8CF7BC
    procedure MenuItemHighLightWordClick(Sender: TObject); // @addr $8CF84C
    procedure OnClickDebugKeyItem(Sender: TObject); // @addr $8CF95C
    procedure MenuItemFindnextClick(Sender: TObject); // @addr $8CFA08
    procedure MenuItemFindprevClick(Sender: TObject); // @addr $8CFB14
    procedure MenuItemDebugCtrlWindowClick(Sender: TObject); // @addr $8CFC00
    procedure MenuItemShowProfilerClick(Sender: TObject); // @addr $8CFC0C
    procedure FormDestroy(Sender: TObject); // @addr $8CFC18
    procedure MenuItemCopyLogToClipboardClick(Sender: TObject); // @addr $8CFC2C
    procedure MenuItemScriptExecutionClick(Sender: TObject); // @addr $8CFC88
  public
    StateMachine: TXStateMachine; // @offset $350
    constructor Create(AOwner: TComponent); override; // @addr $8CF208 @slot $2C
    destructor Destroy; override; // @addr $8CF314
    {$IFDEF LINUX}
    procedure WMNCLBDblClick(var Message: TLMessage); message LM_NCLBUTTONDBLCLK;
    {$ELSE}
    procedure WMNCLBDblClick(var Message: TMessage); message WM_NCLBUTTONDBLCLK; // @addr $8CEF20 @dmt $A3
    {$ENDIF}
    procedure AddMessage(const Message: AnsiString; MsgStyle: PMsgStyle); // @addr $8CED18
    procedure ExecuteState(const State: AnsiString); // @addr $8CF494
  end;

var
  gDbgInt0: Integer; // @addr $9059DC
  gDbgInt1: Integer; // @addr $9059E0
  gDbgInt2: Integer; // @addr $9059E4
  gDbgInt3: Integer; // @addr $9059E8
  gDbgInt4: Integer; // @addr $9059EC
  gDbgInt5: Integer; // @unbound
  gDbgInt6: Integer; // @unbound
  gDbgInt7: Integer; // @unbound
  gDbgFloat0: Single; // @addr $9059F0 @indirect $8FC258
  gDbgFloat1: Single; // @addr $9059F4 @indirect $8FBC44
  gDbgFloat2: Single; // @addr $9059F8 @indirect $8FBCE8
  gDbgFloat3: Single; // @addr $9059FC @indirect $8FCA48
  gDbgFloat4: Single; // @addr $905A00 @indirect $8FC548
  gDbgFloat5: Single; // @addr $905A04 @indirect $8FCE10
  gDbgFloat6: Single; // @addr $905A08 @indirect $8FCC64
  gDbgFloat7: Single; // @addr $905A0C @indirect $8FC224
  gDbgBool0: Boolean; // @addr $905A10 @indirect $8FCD88
  gDbgBool1: Boolean; // @addr $905A11 @indirect $8FC714
  gDbgBool2: Boolean; // @addr $905A12 @indirect $8FC7CC
  gDbgBool3: Boolean; // @addr $905A13 @indirect $8FC0D8
  gDbgBool4: Boolean; // @addr $905A14 @indirect $8FBC18
  gDbgBool5: Boolean; // @addr $905A15 @indirect $8FC4B0
  gDbgBool6: Boolean; // @addr $905A16 @indirect $8FC294
  gDbgBool7: Boolean; // @addr $905A17 @indirect $8FCD68
  gDbgString0: AnsiString; // @addr $905A18
  gDbgString1: AnsiString; // @addr $905A1C
  gDbgString2: AnsiString; // @addr $905A20
  gDbgString3: AnsiString; // @addr $905A24
  gDbgString4: AnsiString; // @addr $905A28
  gDbgString5: AnsiString; // @addr $905A2C
  gDbgString6: AnsiString; // @addr $905A30
  gDbgString7: AnsiString; // @addr $905A34
  gDbgObject0: TObject; // @unbound
  gDbgObject1: TObject; // @unbound
  gDbgObject2: TObject; // @unbound
  gDbgObject3: TObject; // @unbound
  gDbgObject4: TObject; // @unbound
  gDbgObject5: TObject; // @unbound
  gDbgObject6: TObject; // @unbound
  gLogFileHandle: TextFile; // @addr $905A38
  gLogFileEnabled: Boolean; // @addr $905C04 @indirect $8FCA6C

  gLogFileAssigned: Boolean; // @addr $905C05
  gLogFileCount: Integer; // @addr $905C08
  gLogFileRoot: Boolean; // @addr $905C0C @indirect $8FBFDC
  gLogFileName: AnsiString; // @addr $905C10 @indirect $8FBFD8

function Log(const Message: AnsiString): AnsiString; overload; // @addr $8CEBEC
function Info(const Message: AnsiString): AnsiString; overload; // @addr $8CE8D0
function ScriptLog(const Message: AnsiString): AnsiString; // @addr $8CE9BC
function LogEx(const Message: AnsiString): AnsiString; overload; // @addr $8CE9A4
function eLog(const Fmt: AnsiString; const Args: array of const): AnsiString; overload; // @addr $8CEC54 @identity eLogFormat
function eLog(const Message: AnsiString): AnsiString; overload; // @addr $8CECB0
function ScriptErrLog(const Message: AnsiString): AnsiString; // @addr $8CEA24
function TLog(const Message: AnsiString): AnsiString; overload; // @addr $8CE498
function ScriptTimeLog(const Message: AnsiString): AnsiString; // @addr $8CEA8C
procedure oLog(const Message: AnsiString); overload; // @addr $8CE5EC
procedure cLog; // @addr $8CE6CC
procedure ResetTLog; // @addr $8CE448
procedure ClearLog; // @addr $8CE470
procedure ReleaseLogWnd; // @addr $8CE778
procedure DisabledLogGlobal(Value: Boolean); // @addr $8CE400
procedure DisabledLog(Value: Boolean); // @addr $8CE3F8
function IsDisabledLog: Boolean; // @addr $8CE438
function IsDisabledLogGlobal: Boolean; // @addr $8CE440

procedure Assert(Condition: Boolean; MessageText: AnsiString); overload; // @addr $8CE250

function DebugIsTurnOn(Key: AnsiString): Boolean; // @addr $8CEF6C
procedure DebugTurnOn(Keys: AnsiString); // @addr $8CEFF4
procedure DebugTurnOff(Keys: AnsiString); // @addr $8CF0B0
function FormDebug: TfrmDebug; // @addr $8CE248
procedure ResetLogLevel; // @addr $8CE730
procedure InitLogWnd(Owner: TComponent); // @addr $8CE738
procedure LogDelimiter; // @addr $8CE794
function Info(const Message: AnsiString; Value: AnsiString): AnsiString; overload; // @addr $8CE938 @identity InfoText
procedure DebugHere(Condition: Boolean); // @addr $8CEF64
procedure DebugTurnAllReset; // @addr $8CF16C
procedure LogFileAssign; // @addr $8CFCAC
procedure LogFileAdd(Message, Category: AnsiString); // @addr $8CFE94
procedure LogFileClose; // @addr $8D0000

function TLog(const Fmt: AnsiString; const Args: array of const): AnsiString; overload; // @unbound
function TLog(const Message: AnsiString; Value: AnsiString): AnsiString; overload; // @unbound
function TLog(const Message: AnsiString; Value: Boolean): AnsiString; overload; // @unbound
function TLog(const Message: AnsiString; Value: Int64): AnsiString; overload; // @unbound
function TLog(const Message: AnsiString; Value: Single): AnsiString; overload; // @unbound
function TLogEx(const Message: AnsiString): AnsiString; overload; // @unbound
function TLogEx(const Fmt: AnsiString; const Args: array of const): AnsiString; overload; // @unbound
function TLogEx(const Message: AnsiString; const Value: AnsiString): AnsiString; overload; // @unbound
function TLogEx(const Message: AnsiString; Value: Boolean): AnsiString; overload; // @unbound
function TLogEx(const Message: AnsiString; Value: Int64): AnsiString; overload; // @unbound
function TLogEx(const Message: AnsiString; Value: Single): AnsiString; overload; // @unbound
function Info(const Fmt: AnsiString; const Args: array of const): AnsiString; overload; // @unbound
function Info(const Message: AnsiString; Value: Boolean): AnsiString; overload; // @unbound
function Info(const Message: AnsiString; Value: Int64): AnsiString; overload; // @unbound
function Info(const Message: AnsiString; Value: Single): AnsiString; overload; // @unbound
function Log(const Fmt: AnsiString; const Args: array of const): AnsiString; overload; // @unbound
function Log(const Message: AnsiString; Value: AnsiString): AnsiString; overload; // @unbound
function Log(const Message: AnsiString; Value: Boolean): AnsiString; overload; // @unbound
function Log(const Message: AnsiString; Value: Int64): AnsiString; overload; // @unbound
function Log(const Message: AnsiString; Value: Single): AnsiString; overload; // @unbound
function eLog(const Message: AnsiString; Value: AnsiString): AnsiString; overload; // @unbound
function eLog(const Message: AnsiString; Value: Boolean): AnsiString; overload; // @unbound
function eLog(const Message: AnsiString; Value: Int64): AnsiString; overload; // @unbound
function eLog(const Message: AnsiString; Value: Single): AnsiString; overload; // @unbound
function LogFormat(const Fmt: AnsiString; const Args: array of const): AnsiString; // @unbound
function LogEx(const Fmt: AnsiString; const Args: array of const): AnsiString; overload; // @unbound
function AddLogEx(const Fmt: AnsiString; const Args: array of const): AnsiString; // @unbound
procedure oLog(const Fmt: AnsiString; const Args: array of const); overload; // @unbound
procedure DisabledAssertion(Value: Boolean); // @unbound
procedure DisabledLoadStateMachine(Value: Boolean); // @unbound
function DebugIsKeyPressed(Key: Integer): Boolean; // @unbound
procedure DebugHereIfKeyPressd(Key: Integer); // @unbound
procedure DebugHereIfTurnOn(Key: AnsiString); // @unbound
procedure DebugState(Machine: TObject; Index: Integer); // @unbound
function _Assert(MessageText: AnsiString): Integer; // @unbound
procedure Assert(Machine: TObject; Index: Integer; MessageText: AnsiString); overload; // @unbound
function eLog(Condition: Boolean; const Fmt: AnsiString; const Args: array of const): AnsiString; overload; // @unbound
function eLog1(const Fmt: AnsiString; const Args: array of const): AnsiString; // @unbound
procedure CatchDolbaniyOptimizator(var Value); // @unbound

implementation

uses SysUtils, StrUtils, Clipbrd, OSWApplicationFileIO, OSWCrossPlatform, OSWMisc,
  frmDMScriptEvaluate, frmAIXEditor, XProfiler, dbgctrl{$IFDEF FPC}{$IFNDEF LINUX}, XErrorReport{$ENDIF}{$ENDIF};

const
  LogIndents: array[0..14] of AnsiString = ('', '  ', '    ', '      ', '        ', '          ', '            ', '              ', '                ', '                  ', '                    ', '                      ', '                        ', '                          ', '                            '); // @addr $8FB800
  NormalStyle: TMsgStyle = (TextColor: 0; BackColor: clWindow; Name: 'NORMAL'); // @addr $8FB83C
  ErrorStyle: TMsgStyle = (TextColor: $FFFFFF; BackColor: $80; Name: 'ERROR'); // @addr $8FB848
  InfoStyle: TMsgStyle = (TextColor: clGrayText; BackColor: clWindow; Name: 'INFO'); // @addr $8FB854
  AssertStyle: TMsgStyle = (TextColor: $FFFFFF; BackColor: $FF; Name: 'ASSERT'); // @addr $8FB860
  TimerStyle: TMsgStyle = (TextColor: 0; BackColor: $C0DCC0; Name: 'TIMER'); // @addr $8FB86C
  BlockStyle: TMsgStyle = (TextColor: 0; BackColor: clInfoBk; Name: 'BLOCK'); // @addr $8FB878
  ScriptStyle: TMsgStyle = (TextColor: $FFFFFF; BackColor: $800000; Name: 'LOG'); // @addr $8FB884
  ScriptErrorStyle: TMsgStyle = (TextColor: $FF; BackColor: $800000; Name: 'ERR'); // @addr $8FB890
  ScriptTimeStyle: TMsgStyle = (TextColor: $C0DCC0; BackColor: $800000; Name: 'TIM'); // @addr $8FB89C

{$IFDEF LINUX}
{$R *.lfm}
{$ELSE}
{$R *.dfm}
{$ENDIF}

var
  DebugWindow: TfrmDebug; // @addr $905C18
  LogStartTime: TDateTime; // @addr $905C1C
  LogPreviousTime: TDateTime; // @addr $905C24
  LogLevel: Integer; // @addr $905C2C
  LogDisabled: Boolean; // @addr $905C30
  LogGlobalDisabled: Boolean; // @addr $905C31
  DisableLoadStateMachine: Boolean; // @addr $905C32
  DebugKeys: TStringList; // @addr $905C34
  AssertionDisabled: Boolean; // @addr $905C38

{ @routine $8CE248 FormDebug }
function FormDebug: TfrmDebug;
begin
  Result := DebugWindow;
end;
{ @end $8CE248 }

function _Assert(MessageText: AnsiString): Integer;
begin
  Result := 0;
  {$IFDEF FPC}{$IFNDEF LINUX}
  { Win64: no modal dialog; the in-game error panel shows it and it is logged }
  ErrReportAssert(MessageText);
  if gLogFileEnabled then LogFileAdd('ASSERT: ' + MessageText, AssertStyle.Name);
  Result := mrIgnore;
  Exit;
  {$ENDIF}{$ENDIF}
  MessageText := 'ASSERT'#10#13'-----------------------'#10#13 + MessageText +
    #10#13'-----------------------'#10#13'Debug It?';
  if AssertionDisabled then
  begin
    if Assigned(DebugWindow) then
    begin
      DebugWindow.AddMessage(MessageText, @AssertStyle);
      DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
    end;
    if gLogFileEnabled then LogFileAdd(MessageText, AssertStyle.Name);
  end
  else
  begin
    Result := MessageDlg(MessageText + #10#13 + 'Cancel to disable assertion', mtError,
      [mbYes, mbCancel, mbIgnore], 0);
    if Result = mrCancel then AssertionDisabled := True;
  end;
end;

procedure Assert(Machine: TObject; Index: Integer; MessageText: AnsiString);
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  ErrReportAssert(MessageText);
  if gLogFileEnabled then LogFileAdd('ASSERT: ' + MessageText, AssertStyle.Name);
  Exit;
  {$ENDIF}{$ENDIF}
  MessageText := 'ASSERT'#10#13'-----------------------'#10#13 + MessageText +
    #10#13'-----------------------'#10#13'Debug It?';
  if AssertionDisabled then
  begin
    if Assigned(DebugWindow) then
    begin
      DebugWindow.AddMessage(MessageText, @AssertStyle);
      DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
    end;
    if gLogFileEnabled then LogFileAdd(MessageText, AssertStyle.Name);
  end
  else
    case MessageDlg(MessageText + #10#13 + 'Cancel to disable assertion', mtError, [mbYes, mbCancel, mbIgnore], 0) of
      mrYes: DebugState(Machine, Index);
      mrCancel: AssertionDisabled := True;
    end;
end;

{ @routine $8CE250 Assert }
procedure Assert(Condition: Boolean; MessageText: AnsiString);
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  if not Condition then
  begin
    ErrReportAssert(MessageText);
    if gLogFileEnabled then LogFileAdd('ASSERT: ' + MessageText, AssertStyle.Name);
  end;
  Exit;
  {$ENDIF}{$ENDIF}
  if not Condition then
  begin
    MessageText := 'ASSERT'#10#13'-----------------------'#10#13 + MessageText +
      #10#13'-----------------------'#10#13'Debug It?';
    if AssertionDisabled then
    begin
      if Assigned(DebugWindow) then
      begin
        DebugWindow.AddMessage(MessageText, @AssertStyle);
        DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
      end;
      if gLogFileEnabled then LogFileAdd(MessageText, AssertStyle.Name);
    end
    else
      case MessageDlg(MessageText + #10#13 + 'Cancel to disable assertion', mtError, [mbYes, mbCancel, mbIgnore], 0) of
        mrYes: DebugHere(True);
        mrCancel: AssertionDisabled := True;
      end;
  end;
end;
{ @end $8CE250 }

procedure DisabledAssertion(Value: Boolean);
begin
  AssertionDisabled := Value;
end;

{ @routine $8CE3F8 DisabledLog }
procedure DisabledLog(Value: Boolean);
begin
  LogDisabled := Value;
end;
{ @end $8CE3F8 }

{ @routine $8CE400 DisabledLogGlobal }
procedure DisabledLogGlobal(Value: Boolean);
begin
  LogGlobalDisabled := Value;
  AssertionDisabled := False;
  if Assigned(DebugWindow) then
    if LogGlobalDisabled then DebugWindow.Hide else DebugWindow.Show;
end;
{ @end $8CE400 }

{ @routine $8CE438 IsDisabledLog }
function IsDisabledLog: Boolean;
begin
  Result := LogDisabled;
end;
{ @end $8CE438 }

{ @routine $8CE440 IsDisabledLogGlobal }
function IsDisabledLogGlobal: Boolean;
begin
  Result := LogGlobalDisabled;
end;
{ @end $8CE440 }

procedure DisabledLoadStateMachine(Value: Boolean);
begin
  DisableLoadStateMachine := Value;
end;

{ @routine $8CE448 ResetTLog }
procedure ResetTLog;
begin
  LogStartTime := SysUtils.Time;
  LogPreviousTime := LogStartTime;
end;
{ @end $8CE448 }

function TLog(const Fmt: AnsiString; const Args: array of const): AnsiString;
begin
  Result := TLog(Format(Fmt, Args));
end;

function TLog(const Message: AnsiString; Value: AnsiString): AnsiString;
begin
  Result := TLog(Message + Value);
end;

function TLog(const Message: AnsiString; Value: Boolean): AnsiString;
begin
  if Value then Result := TLog(Message + 'true')
  else Result := TLog(Message + 'false');
end;

function TLog(const Message: AnsiString; Value: Int64): AnsiString;
begin
  Result := TLog('%s%d', [Message, Value]);
end;

function TLog(const Message: AnsiString; Value: Single): AnsiString;
begin
  Result := TLog('%s%0.4f', [Message, Value]);
end;

function TLogEx(const Fmt: AnsiString; const Args: array of const): AnsiString;
begin
  Result := TLogEx(Format(Fmt, Args));
end;

function TLogEx(const Message: AnsiString; const Value: AnsiString): AnsiString;
begin
  Result := TLogEx(Message + Value);
end;

function TLogEx(const Message: AnsiString; Value: Boolean): AnsiString;
begin
  if Value then Result := TLogEx(Message + 'true')
  else Result := TLogEx(Message + 'false');
end;

function TLogEx(const Message: AnsiString; Value: Int64): AnsiString;
begin
  Result := TLogEx('%s%d', [Message, Value]);
end;

function TLogEx(const Message: AnsiString; Value: Single): AnsiString;
begin
  Result := TLogEx('%s%0.4f', [Message, Value]);
end;

{ @routine $8CE470 ClearLog }
procedure ClearLog;
begin
  if Assigned(DebugWindow) then
  begin
    ResetLogLevel;
    DebugWindow.Log.Items.Clear;
  end;
end;
{ @end $8CE470 }

{ @routine $8CE498 TLog }
function TLog(const Message: AnsiString): AnsiString;
var
  CurrentTime: TDateTime;
begin
  CurrentTime := SysUtils.Time;
  Result := '[' + FormatDateTime('nn:ss:zzz', CurrentTime - LogPreviousTime) + '] TOTAL[' +
    FormatDateTime('nn:ss:zzz', CurrentTime - LogStartTime) + '] ' + Message;
  LogPreviousTime := CurrentTime;
  if Assigned(DebugWindow) then
  begin
    DebugWindow.AddMessage(Result, @TimerStyle);
    DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
  end;
  if gLogFileEnabled then LogFileAdd(Result, TimerStyle.Name);
end;
{ @end $8CE498 }

function TLogEx(const Message: AnsiString): AnsiString;
var
  CurrentTime: TDateTime;
begin
  CurrentTime := SysUtils.Time;
  Result := '[' + FormatDateTime('nn:ss:zzz', CurrentTime - LogPreviousTime) + '] TOTAL[' +
    FormatDateTime('nn:ss:zzz', CurrentTime - LogStartTime) + '] ' + Message;
  LogPreviousTime := CurrentTime;
  LogEx(Result);
end;

procedure oLog(const Fmt: AnsiString; const Args: array of const);
begin
  oLog(Format(Fmt, Args));
end;

{ @routine $8CE5EC oLog }
procedure oLog(const Message: AnsiString);
begin
  if Assigned(DebugWindow) then
  begin
    DebugWindow.AddMessage('{    ' + Message, @BlockStyle);
    DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
  end;
  if gLogFileEnabled then LogFileAdd('{    ' + Message, BlockStyle.Name);
  Inc(LogLevel);
  if LogLevel > 14 then LogLevel := 14;
end;
{ @end $8CE5EC }

{ @routine $8CE6CC cLog }
procedure cLog;
begin
  Dec(LogLevel);
  if LogLevel < 0 then LogLevel := 0;
  Log('}');
end;
{ @end $8CE6CC }

{ @routine $8CE730 ResetLogLevel }
procedure ResetLogLevel;
begin
  LogLevel := 0;
end;
{ @end $8CE730 }

{ @routine $8CE738 InitLogWnd }
procedure InitLogWnd(Owner: TComponent);
begin
  if not Assigned(DebugWindow) then
  begin
    DebugWindow := TfrmDebug.Create(Owner);
    if LogGlobalDisabled then DebugWindow.Hide else DebugWindow.Show;
  end;
end;
{ @end $8CE738 }

{ @routine $8CE778 ReleaseLogWnd }
procedure ReleaseLogWnd;
begin
  if Assigned(DebugWindow) then
  begin
    DebugWindow.Free;
    DebugWindow := nil;
  end;
end;
{ @end $8CE778 }

{ @routine $8CE794 LogDelimiter }
procedure LogDelimiter;
begin
  DebugWindow.AddMessage('----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------', @TimerStyle);
  DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
  if gLogFileEnabled then LogFileAdd('----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------', TimerStyle.Name);
end;
{ @end $8CE794 }

{ @routine $8CE8D0 Info }
function Info(const Message: AnsiString): AnsiString;
begin
  if Assigned(DebugWindow) then
  begin
    DebugWindow.AddMessage(Message, @InfoStyle);
    DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
  end;
  if gLogFileEnabled then LogFileAdd(Message, InfoStyle.Name);
  Result := Message;
end;
{ @end $8CE8D0 }

function Info(const Fmt: AnsiString; const Args: array of const): AnsiString;
begin
  Result := Info(Format(Fmt, Args));
end;

{ @routine $8CE938 InfoText }
function Info(const Message: AnsiString; Value: AnsiString): AnsiString; // @identity InfoText
begin
  Result := Info(Message + Value);
end;
{ @end $8CE938 }

function Info(const Message: AnsiString; Value: Boolean): AnsiString;
begin
  if Value then Result := Info(Message + 'true')
  else Result := Info(Message + 'false');
end;

function Info(const Message: AnsiString; Value: Int64): AnsiString;
begin
  Result := Info('%s%d', [Message, Value]);
end;

function Info(const Message: AnsiString; Value: Single): AnsiString;
begin
  Result := Info('%s%0.4f', [Message, Value]);
end;

function LogEx(const Fmt: AnsiString; const Args: array of const): AnsiString;
begin
  Result := LogEx(Format(Fmt, Args));
end;

{ @routine $8CE9A4 LogEx }
function LogEx(const Message: AnsiString): AnsiString;
begin
  if Assigned(DebugWindow) then DebugWindow.Caption := Message;
end;
{ @end $8CE9A4 }

function AddLogEx(const Fmt: AnsiString; const Args: array of const): AnsiString;
begin
  if Assigned(DebugWindow) then Result := LogEx(DebugWindow.Caption + Format(Fmt, Args));
end;

function Log(const Fmt: AnsiString; const Args: array of const): AnsiString;
begin
  Result := Log(LogFormat(Fmt, Args));
end;

function LogFormat(const Fmt: AnsiString; const Args: array of const): AnsiString;
begin
  Result := Format(Fmt, Args);
end;

{ @routine $8CE9BC ScriptLog }
function ScriptLog(const Message: AnsiString): AnsiString;
begin
  if Assigned(DebugWindow) then
  begin
    DebugWindow.AddMessage(Message, @ScriptStyle);
    DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
  end;
  if gLogFileEnabled then LogFileAdd(Message, ScriptStyle.Name);
  Result := Message;
end;
{ @end $8CE9BC }

{ @routine $8CEA24 ScriptErrLog }
function ScriptErrLog(const Message: AnsiString): AnsiString;
begin
  if Assigned(DebugWindow) then
  begin
    DebugWindow.AddMessage(Message, @ScriptErrorStyle);
    DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
  end;
  if gLogFileEnabled then LogFileAdd(Message, ScriptErrorStyle.Name);
  Result := Message;
end;
{ @end $8CEA24 }

{ @routine $8CEA8C ScriptTimeLog }
function ScriptTimeLog(const Message: AnsiString): AnsiString;
var
  CurrentTime: TDateTime;
begin
  CurrentTime := SysUtils.Time;
  Result := '[' + FormatDateTime('nn:ss:zzz', CurrentTime - LogPreviousTime) + '] TOTAL[' +
    FormatDateTime('nn:ss:zzz', CurrentTime - LogStartTime) + '] ' + Message;
  LogPreviousTime := CurrentTime;
  if Assigned(DebugWindow) then
  begin
    DebugWindow.AddMessage(Result, @ScriptTimeStyle);
    DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
  end;
  if gLogFileEnabled then LogFileAdd(Result, ScriptTimeStyle.Name);
  Result := Message;
end;
{ @end $8CEA8C }

{ @routine $8CEBEC Log }
function Log(const Message: AnsiString): AnsiString;
begin
  if Assigned(DebugWindow) then
  begin
    DebugWindow.AddMessage(Message, @NormalStyle);
    DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
  end;
  if gLogFileEnabled then LogFileAdd(Message, NormalStyle.Name);
  Result := Message;
end;
{ @end $8CEBEC }

function Log(const Message: AnsiString; Value: Int64): AnsiString;
begin
  Result := Log(Format('%s%d', [Message, Value]));
end;

function Log(const Message: AnsiString; Value: AnsiString): AnsiString;
begin
  Result := Log(Format('%s%s', [Message, Value]));
end;

function Log(const Message: AnsiString; Value: Single): AnsiString;
begin
  Result := Log(Format('%s%.3f', [Message, Value]));
end;

function Log(const Message: AnsiString; Value: Boolean): AnsiString;
begin
  if Value then Result := Log(Message + 'true')
  else Result := Log(Message + 'false');
end;

function eLog(Condition: Boolean; const Fmt: AnsiString; const Args: array of const): AnsiString;
const
  Heading = '================= C O N D I T I O N eLog ===================';
  Divider = '============================================================';
begin
  Result := '';
  if Condition then Exit;
  if gLogFileEnabled then
  begin
    LogFileAdd(Heading, AssertStyle.Name);
    LogFileAdd('   ' + Fmt, AssertStyle.Name);
    LogFileAdd(Divider, AssertStyle.Name);
  end;
  if Assigned(DebugWindow) then
  begin
    DebugWindow.AddMessage(Heading, @AssertStyle);
    DebugWindow.AddMessage('   ' + Fmt, @AssertStyle);
    DebugWindow.AddMessage(Divider, @AssertStyle);
    DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
    Result := Format(Fmt, Args);
  end;
end;

{ @routine $8CEC54 eLogFormat }
function eLog(const Fmt: AnsiString; const Args: array of const): AnsiString; // @identity eLogFormat
begin
  Result := eLog(Format(Fmt, Args));
end;
{ @end $8CEC54 }

function eLog1(const Fmt: AnsiString; const Args: array of const): AnsiString;
begin
  Result := Format(Fmt, Args);
  if Assigned(DebugWindow) then
  begin
    DebugWindow.AddMessage(Result, @AssertStyle);
    DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
  end;
  if gLogFileEnabled then LogFileAdd(Result, AssertStyle.Name);
end;

{ @routine $8CECB0 eLog }
function eLog(const Message: AnsiString): AnsiString;
begin
  if Assigned(DebugWindow) then
  begin
    DebugWindow.AddMessage(Message, @ErrorStyle);
    DebugWindow.Log.ItemIndex := DebugWindow.Log.Items.Count - 1;
  end;
  if gLogFileEnabled then LogFileAdd(Message, ErrorStyle.Name);
  {$IFDEF FPC}{$IFNDEF LINUX}
  { Every engine handler that swallows an exception logs 'OnException...'
    from inside its except block: report it to the in-game error panel. }
  if Copy(Message, 1, 11) = 'OnException' then
    ErrReportCurrentException(Message);
  {$ENDIF}{$ENDIF}
  Result := Message;
end;
{ @end $8CECB0 }

function eLog(const Message: AnsiString; Value: Int64): AnsiString;
begin
  Result := eLog(Format('%s%d', [Message, Value]));
end;

function eLog(const Message: AnsiString; Value: AnsiString): AnsiString;
begin
  Result := eLog(Format('%s%s', [Message, Value]));
end;

function eLog(const Message: AnsiString; Value: Single): AnsiString;
begin
  Result := eLog(Format('%s%.3f', [Message, Value]));
end;

function eLog(const Message: AnsiString; Value: Boolean): AnsiString;
begin
  if Value then Result := eLog(Message + 'true')
  else Result := eLog(Message + 'false');
end;

{ @routine $8CED18 TfrmDebug_AddMessage }
procedure TfrmDebug.AddMessage(const Message: AnsiString; MsgStyle: PMsgStyle);
begin
  if not LogDisabled then
    if not LogGlobalDisabled then
      Log.Items.AddObject(Format('%3d ', [Log.Count]) + LogIndents[LogLevel] + Message, Pointer(MsgStyle));
end;
{ @end $8CED18 }

{ @routine $8CEDE4 TfrmDebug_FormClose }
procedure TfrmDebug.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caHide;
  LogGlobalDisabled := True;
end;
{ @end $8CEDE4 }

{ @routine $8CEDF0 TfrmDebug_MenuItemClearLogClick }
procedure TfrmDebug.MenuItemClearLogClick(Sender: TObject);
begin
  Log.Items.Clear;
end;
{ @end $8CEDF0 }

{ @routine $8CEE04 TfrmDebug_logDrawItem }
procedure TfrmDebug.logDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  Style: PMsgStyle;
begin
  if Index < Log.Count then
  begin
    Style := PMsgStyle(Log.Items.Objects[Index]);
    if (Style <> nil) and (Log.Canvas <> nil) and (Log.Canvas.Brush <> nil) then
    begin
      Log.Canvas.Brush.Color := Style.BackColor;
      Log.Canvas.Font.Color := Style.TextColor;
      Log.Canvas.FillRect(Rect);
      Log.Canvas.TextOut(Rect.Left, Rect.Top, Log.Items[Index]);
    end;
  end;
end;
{ @end $8CEE04 }

{ @routine $8CEF20 TfrmDebug_WMNCLBDblClick }
procedure TfrmDebug.WMNCLBDblClick(var Message: {$IFDEF LINUX}TLMessage{$ELSE}TMessage{$ENDIF});
begin
  if ClientHeight < 30 then ClientHeight := Tag
  else
  begin
    Tag := ClientHeight;
    ClientHeight := 20;
  end;
end;
{ @end $8CEF20 }

{ @routine $8CEF54 TfrmDebug_FormCreate }
procedure TfrmDebug.FormCreate(Sender: TObject);
begin
  Tag := ClientHeight;
end;
{ @end $8CEF54 }

procedure DebugState(Machine: TObject; Index: Integer);
var
  OriginalDebugger: Boolean;
  Breakpoints: TXBreakpoints;
begin
  if Machine = nil then Exit;
  if TXStateMachine(Machine).GetStates(Index) = nil then Exit;
  OriginalDebugger := TXDWSState(TXStateMachine(Machine).GetStates(Index)).GetDebugger;
  TXDWSState(TXStateMachine(Machine).GetStates(Index)).SetDebugger(True);
  if TXDWSState(TXStateMachine(Machine).GetStates(Index)).FBreakpoints = nil then
  begin
    SetLength(Breakpoints, 1);
    Breakpoints[High(Breakpoints)] := 0;
    TXDWSState(TXStateMachine(Machine).GetStates(Index)).FBreakpoints := Breakpoints;
  end
  else Breakpoints := nil;
  try
    TXStateMachine(Machine).ExecuteStateByIndex(Index);
  except
    // An error in the state being inspected returns control to the debugger.
  end;
  TXDWSState(TXStateMachine(Machine).GetStates(Index)).SetDebugger(OriginalDebugger);
  if Breakpoints <> nil then
    TXDWSState(TXStateMachine(Machine).GetStates(Index)).FBreakpoints := nil;
end;

procedure CatchDolbaniyOptimizator(var Value);
begin
  // The release declares an untyped variable parameter and immediately returns.
end;

{ @routine $8CEF64 DebugHere }
procedure DebugHere(Condition: Boolean);
begin
  if Condition then
  {$IFDEF CPUX86_64}
    {$IFNDEF LINUX}DebugBreak;{$ENDIF}
  {$ELSE}
    asm
      int 3
    end;
  {$ENDIF}
end;
{ @end $8CEF64 }

procedure DebugHereIfKeyPressd(Key: Integer);
begin
  if DebugIsKeyPressed(Key) then
  {$IFDEF CPUX86_64}
    {$IFNDEF LINUX}DebugBreak;{$ENDIF}
  {$ELSE}
    asm
      int 3
    end;
  {$ENDIF}
end;

procedure DebugHereIfTurnOn(Key: AnsiString);
begin
  if DebugIsTurnOn(Key) then
  {$IFDEF CPUX86_64}
    {$IFNDEF LINUX}DebugBreak;{$ENDIF}
  {$ELSE}
    asm
      int 3
    end;
  {$ENDIF}
end;

function DebugIsKeyPressed(Key: Integer): Boolean;
begin
  Result := GetKeyState(Key) <> 0;
end;

{ @routine $8CEF6C DebugIsTurnOn }
function DebugIsTurnOn(Key: AnsiString): Boolean;
begin
  Result := (Key <> '') and (DebugKeys.Values[Key] = '1');
end;
{ @end $8CEF6C }

{ @routine $8CEFF4 DebugTurnOn }
procedure DebugTurnOn(Keys: AnsiString);
var
  First, Separator, Last: Integer;
begin
  First := 1;
  Last := Length(Keys);
  repeat
    Separator := PosEx(';', Keys, First);
    if Separator = 0 then Separator := Last + 1;
    DebugKeys.Values[Copy(Keys, First, Separator - First)] := '1';
    First := Separator + 1;
  until First >= Last;
end;
{ @end $8CEFF4 }

{ @routine $8CF0B0 DebugTurnOff }
procedure DebugTurnOff(Keys: AnsiString);
var
  First, Separator, Last: Integer;
begin
  First := 1;
  Last := Length(Keys);
  repeat
    Separator := PosEx(';', Keys, First);
    if Separator = 0 then Separator := Last + 1;
    DebugKeys.Values[Copy(Keys, First, Separator - First)] := '0';
    First := Separator + 1;
  until First >= Last;
end;
{ @end $8CF0B0 }

{ @routine $8CF16C DebugTurnAllReset }
procedure DebugTurnAllReset;
begin
  DebugKeys.Clear;
end;
{ @end $8CF16C }

{ @routine $8CF178 TfrmDebug_MenuItemSaveAsClick }
procedure TfrmDebug.MenuItemSaveAsClick(Sender: TObject);
var
  Lines: TStringList;
begin
  Lines := TStringList.Create;
  Lines.Assign(Log.Items);
  if SaveDialog.Execute then Lines.SaveToFile(SaveDialog.FileName);
  Lines.Free;
end;
{ @end $8CF178 }

{ @routine $8CF200 TfrmDebug_MenuItemAddDelimiterClick }
procedure TfrmDebug.MenuItemAddDelimiterClick(Sender: TObject);
begin
  LogDelimiter;
end;
{ @end $8CF200 }

{ @routine $8CF208 TfrmDebug_Create }
constructor TfrmDebug.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  StateMachine := TXStateMachine.Create;
  if not DisableLoadStateMachine then
    StateMachine.LoadFromTextFile(ExtractFilePath(Application.ExeName) + PathDelim + 'scripts' + PathDelim + 'editor.aix');
end;
{ @end $8CF208 }

{ @routine $8CF314 TfrmDebug_Destroy }
destructor TfrmDebug.Destroy;
begin
  inherited Destroy;
end;
{ @end $8CF314 }

{ @routine $8CF33C TfrmDebug_MenuItemDebugTurnOnClick }
procedure TfrmDebug.MenuItemDebugTurnOnClick(Sender: TObject);
var
  Key: AnsiString;
begin
  if InputQuery('Debug Turn On', 'Key name', Key) then
  begin
    DebugTurnOn(Key);
    Info('Turn on: ', Key);
  end;
end;
{ @end $8CF33C }

{ @routine $8CF3E8 TfrmDebug_MenuItemDebugTurnOffClick }
procedure TfrmDebug.MenuItemDebugTurnOffClick(Sender: TObject);
var
  Key: AnsiString;
begin
  if InputQuery('Debug Turn Off', 'Key name', Key) then
  begin
    DebugTurnOff(Key);
    Info('Turn off: ', Key);
  end;
end;
{ @end $8CF3E8 }

{ @routine $8CF494 TfrmDebug_ExecuteState }
procedure TfrmDebug.ExecuteState(const State: AnsiString);
begin
  StateMachine.FTagObjectByStateMachine := PtrInt(Self);
  StateMachine.ExecuteState(State);
end;
{ @end $8CF494 }

{ @routine $8CF4A8 TfrmDebug_PopupMenuPopup }
procedure TfrmDebug.PopupMenuPopup(Sender: TObject);
var
  Item, ParentItem: TMenuItem;
  I: Integer;
begin
  MenuItemStateMachinePopUpMenu.Clear;
  Item := TMenuItem.Create(nil);
  Item.Default := True;
  Item.Caption := 'Edit(modal)...';
  Item.OnClick := EditStateMachineModalPopUpMenuClick;
  MenuItemStateMachinePopUpMenu.Add(Item);
  Item := TMenuItem.Create(nil);
  Item.Default := False;
  Item.Caption := 'Edit...';
  Item.OnClick := EditStateMachinePopUpMenuClick;
  MenuItemStateMachinePopUpMenu.Add(Item);
  Item := TMenuItem.Create(nil);
  Item.Caption := '-';
  Item.OnClick := nil;
  MenuItemStateMachinePopUpMenu.Add(Item);
  ParentItem := MenuItemStateMachinePopUpMenu;
  for I := 0 to StateMachine.StateCount - 1 do
  begin
    Item := TMenuItem.Create(nil);
    Item.Caption := StateMachine.GetStates(I).FName;
    if (Length(Item.Caption) = 0) or (Item.Caption[1] = '-') then Item.Enabled := False;
    Item.OnClick := ExecuteStatePopUpMenuClick;
    if (Length(Item.Caption) > 0) and (Item.Caption[1] = '>') then
    begin
      MenuItemStateMachinePopUpMenu.Add(Item);
      ParentItem := Item;
    end
    else ParentItem.Add(Item);
  end;
  MenuItemDebugKeys.Clear;
  for I := 0 to DebugKeys.Count - 1 do
  begin
    Item := TMenuItem.Create(nil);
    Item.Caption := DebugKeys.Names[I];
    Item.OnClick := OnClickDebugKeyItem;
    Item.Checked := DebugKeys.ValueFromIndex[I] = '1';
    MenuItemDebugKeys.Add(Item);
  end;
end;
{ @end $8CF4A8 }

{ @routine $8CF73C TfrmDebug_ExecuteStatePopUpMenuClick }
procedure TfrmDebug.ExecuteStatePopUpMenuClick(Sender: TObject);
begin
  ExecuteState(TMenuItem(Sender).Caption);
end;
{ @end $8CF73C }

{ @routine $8CF748 TfrmDebug_EditStateMachinePopUpMenuClick }
procedure TfrmDebug.EditStateMachinePopUpMenuClick(Sender: TObject);
begin
  AIXEditor.SetStateMachine(StateMachine);
  AIXEditor.SetOnEnter(nil);
  AIXEditor.SetOnExit(nil);
  AIXEditor.Show;
end;
{ @end $8CF748 }

{ @routine $8CF784 TfrmDebug_EditStateMachineModalPopUpMenuClick }
procedure TfrmDebug.EditStateMachineModalPopUpMenuClick(Sender: TObject);
begin
  AIXEditor.SetStateMachine(StateMachine);
  AIXEditor.SetOnEnter(nil);
  AIXEditor.SetOnExit(nil);
  AIXEditorShowModal;
end;
{ @end $8CF784 }

{ @routine $8CF7BC TfrmDebug_MenuItemHighLightClick }
procedure TfrmDebug.MenuItemHighLightClick(Sender: TObject);
begin
  if Log.ItemIndex > 0 then
  begin
    if Log.Items.Objects[Log.ItemIndex] = TObject(@AssertStyle) then
      Log.Items.Objects[Log.ItemIndex] := TObject(@NormalStyle)
    else Log.Items.Objects[Log.ItemIndex] := TObject(@AssertStyle);
    Log.Invalidate;
  end;
end;
{ @end $8CF7BC }

{ @routine $8CF84C TfrmDebug_MenuItemHighLightWordClick }
procedure TfrmDebug.MenuItemHighLightWordClick(Sender: TObject);
var
  I: Integer;
  Substring: AnsiString;
begin
  if InputQuery('HighLight', 'substr', Substring) then
  begin
    for I := 0 to Log.Count - 1 do
      if Pos(LowerCase(Substring), LowerCase(Log.Items[I])) > 0 then
        Log.Items.Objects[I] := TObject(@AssertStyle);
    Log.Invalidate;
  end;
end;
{ @end $8CF84C }

{ @routine $8CF95C TfrmDebug_OnClickDebugKeyItem }
procedure TfrmDebug.OnClickDebugKeyItem(Sender: TObject);
begin
  if DebugIsTurnOn(TMenuItem(Sender).Caption) then
  begin
    DebugTurnOff(TMenuItem(Sender).Caption);
    Info('Turn off: ', TMenuItem(Sender).Caption);
  end
  else
  begin
    DebugTurnOn(TMenuItem(Sender).Caption);
    Info('Turn on: ', TMenuItem(Sender).Caption);
  end;
end;
{ @end $8CF95C }

{ @routine $8CFA08 TfrmDebug_MenuItemFindnextClick }
procedure TfrmDebug.MenuItemFindnextClick(Sender: TObject);
var
  I: Integer;
  Substring: AnsiString;
begin
  if InputQuery('Find next', 'substr', Substring) then
    for I := Log.ItemIndex + 1 to Log.Count - 1 do
      if Pos(LowerCase(Substring), LowerCase(Log.Items[I])) > 0 then
      begin
        Log.ItemIndex := I;
        Break;
      end;
end;
{ @end $8CFA08 }

{ @routine $8CFB14 TfrmDebug_MenuItemFindprevClick }
procedure TfrmDebug.MenuItemFindprevClick(Sender: TObject);
var
  I: Integer;
  Substring: AnsiString;
begin
  if InputQuery('Find next', 'substr', Substring) then
    for I := Log.ItemIndex - 1 downto 0 do
      if Pos(LowerCase(Substring), LowerCase(Log.Items[I])) > 0 then
      begin
        Log.ItemIndex := I;
        Break;
      end;
end;
{ @end $8CFB14 }

{ @routine $8CFC00 TfrmDebug_MenuItemDebugCtrlWindowClick }
procedure TfrmDebug.MenuItemDebugCtrlWindowClick(Sender: TObject);
begin
  FormDbgCtrl.Show;
end;
{ @end $8CFC00 }

{ @routine $8CFC0C TfrmDebug_MenuItemShowProfilerClick }
procedure TfrmDebug.MenuItemShowProfilerClick(Sender: TObject);
begin
  ProfilerManager.ShowReport;
end;
{ @end $8CFC0C }

{ @routine $8CFC18 TfrmDebug_FormDestroy }
procedure TfrmDebug.FormDestroy(Sender: TObject);
begin
  if StateMachine <> nil then OSWCrossPlatform.FreeAndNil(StateMachine);
end;
{ @end $8CFC18 }

{ @routine $8CFC2C TfrmDebug_MenuItemCopyLogToClipboardClick }
procedure TfrmDebug.MenuItemCopyLogToClipboardClick(Sender: TObject);
begin
  Clipboard.AsText := Log.Items.Text;
end;
{ @end $8CFC2C }

{ @routine $8CFC88 TfrmDebug_MenuItemScriptExecutionClick }
procedure TfrmDebug.MenuItemScriptExecutionClick(Sender: TObject);
begin
  FormScriptEvaluate.Show;
  FormScriptEvaluate.BringToFront;
  FormScriptEvaluate.SetFocus;
end;
{ @end $8CFC88 }

{ @routine $8CFCAC LogFileAssign }
procedure LogFileAssign;
var
  Path, FullFileName, FileName: AnsiString;
begin
  if not gLogFileAssigned then
  begin
    if gLogFileRoot then Path := ExcludeTrailingPathDelimiter(ExtractFilePath(Application.ExeName)) + PathDelim + 'log' + PathDelim
    else Path := OSWGetAppSaveDirectoryPath + 'log' + PathDelim;
    CreateDirectories(Path);
    if gLogFileName = '' then FileName := FormatDateTime('yy.mm.dd.hh.nn.ss', Now) + '.log'
    else FileName := gLogFileName + '_' + FormatDateTime('yymmdd_hhnnss', Now) + '.log';
    FullFileName := Path + FileName;
    AssignFile(gLogFileHandle, {$IFDEF FPC}{$IFNDEF LINUX}OSWPathToSystemEncoding{$ENDIF}{$ENDIF}(FullFileName));
    {$I-}
    Append(gLogFileHandle);
    if IOResult <> 0 then Rewrite(gLogFileHandle);
    {$I+}
    gLogFileAssigned := True;
    gLogFileCount := 0;
  end;
end;
{ @end $8CFCAC }

{ @routine $8CFE94 LogFileAdd }
procedure LogFileAdd(Message, Category: AnsiString);
begin
  if gLogFileEnabled then
  begin
    if not gLogFileAssigned then LogFileAssign;
    {$I-}
    if Category = '' then WriteLn(gLogFileHandle, Format('%3d ', [gLogFileCount]) + '|' + LogIndents[LogLevel] + Message)
    else WriteLn(gLogFileHandle, Category + '|' + Format('%3d ', [gLogFileCount]) + '|' + LogIndents[LogLevel] + Message);
    Flush(gLogFileHandle);
    {$I+}
    Inc(gLogFileCount);
  end;
end;
{ @end $8CFE94 }

{ @routine $8D0000 LogFileClose }
procedure LogFileClose;
begin
  if gLogFileAssigned then
  begin
    Flush(gLogFileHandle);
    CloseFile(gLogFileHandle);
    gLogFileAssigned := False;
  end;
end;
{ @end $8D0000 }

// @unit-initialization $8D0180
// @unit-finalization $8D0030
initialization
  LogDisabled := False;
  LogGlobalDisabled := False;
  DebugKeys := TStringList.Create;
  DebugKeys.CaseSensitive := False;
  DebugKeys.Duplicates := dupAccept;
  AssertionDisabled := False;
  gLogFileEnabled := False;
  gLogFileAssigned := False;
  gLogFileCount := 0;
  gLogFileRoot := True;
  gLogFileName := '';
  ResetTLog;
  ResetLogLevel;
  DebugTurnAllReset;
finalization
  ReleaseLogWnd;
  DebugKeys.Free;
  DebugKeys := nil;
  LogFileClose;
end.

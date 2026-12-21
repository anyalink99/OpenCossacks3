unit debug;

{$I oc3.inc}

{ debug: the log window (TfrmDebug), the log file and the debug keys of the game.
  Ported from the recovered routine bodies of the unit (bundle debug: 61 routines, 0x8CE248..0x8D0180) and the
  disassembly of the game executable. Routines are exported as Sub_<VA>; the real role (names of the game's Linux
  build of the same unit) is given next to each declaration. Form layout: debug.lfm (from the game's DFM). }

interface

uses
  Windows, Messages, Classes, SysUtils, StrUtils, Graphics, Controls, Forms, StdCtrls, Menus, Dialogs,
  XStateMachine;

type
  { A message style: list colors and the tag written to the log file (9 typed constants 0x8FB83C..0x8FB89C). }
  TMsgStyle = record
    FontColor: TColor;                           { 00 }
    BackColor: TColor;                           { 04 }
    Name: AnsiString;                            { 08 }
  end;
  PMsgStyle = ^TMsgStyle;

  TfrmDebug = class(TForm)
    log: TListBox;                               { 2F8 }
    PopupMenu: TPopupMenu;                       { 2FC }
    MenuItemClearLog: TMenuItem;                 { 300 }
    MenuItemN1: TMenuItem;                       { 304 }
    MenuItemSaveAs: TMenuItem;                   { 308 }
    SaveDialog: TSaveDialog;                     { 30C }
    MenuItemAddDelimiter: TMenuItem;             { 310 }
    MenuItemN2: TMenuItem;                       { 314 }
    MenuItemDebugTurnOn: TMenuItem;              { 318 }
    MenuItemDebugTurnOff: TMenuItem;             { 31C }
    MenuItemN3: TMenuItem;                       { 320 }
    MenuItemStateMachinePopUpMenu: TMenuItem;    { 324 }
    MenuItemHighLight: TMenuItem;                { 328 }
    MenuItemHighLightWord: TMenuItem;            { 32C }
    MenuItemDebugKeys: TMenuItem;                { 330 }
    MenuItemFindnext: TMenuItem;                 { 334 }
    MenuItemN4: TMenuItem;                       { 338 }
    MenuItemFindprev: TMenuItem;                 { 33C }
    MenuItemDebugCtrlWindow: TMenuItem;          { 340 }
    MenuItemShowProfiler: TMenuItem;             { 344 }
    MenuItemCopyLogToClipboard: TMenuItem;       { 348 }
    MenuItemScriptExecution: TMenuItem;          { 34C }
    procedure FormClose(Sender: TObject; var Action: TCloseAction);                          { 0x8CEDE4 }
    procedure MenuItemClearLogClick(Sender: TObject);                                        { 0x8CEDF0 }
    procedure logDrawItem(Control: TWinControl; Index: Integer; ARect: TRect;
      State: TOwnerDrawState);                                                               { 0x8CEE04 }
    procedure FormCreate(Sender: TObject);                                                   { 0x8CEF54 }
    procedure MenuItemSaveAsClick(Sender: TObject);                                          { 0x8CF178 }
    procedure MenuItemAddDelimiterClick(Sender: TObject);                                    { 0x8CF200 }
    procedure MenuItemDebugTurnOnClick(Sender: TObject);                                     { 0x8CF33C }
    procedure MenuItemDebugTurnOffClick(Sender: TObject);                                    { 0x8CF3E8 }
    procedure PopupMenuPopup(Sender: TObject);                                               { 0x8CF4A8 }
    procedure MenuItemHighLightClick(Sender: TObject);                                       { 0x8CF7BC }
    procedure MenuItemHighLightWordClick(Sender: TObject);                                   { 0x8CF84C }
    procedure MenuItemFindnextClick(Sender: TObject);                                        { 0x8CFA08 }
    procedure MenuItemFindprevClick(Sender: TObject);                                        { 0x8CFB14 }
    procedure MenuItemDebugCtrlWindowClick(Sender: TObject);                                 { 0x8CFC00 }
    procedure MenuItemShowProfilerClick(Sender: TObject);                                    { 0x8CFC0C }
    procedure FormDestroy(Sender: TObject);                                                  { 0x8CFC18 }
    procedure MenuItemCopyLogToClipboardClick(Sender: TObject);                              { 0x8CFC2C }
    procedure MenuItemScriptExecutionClick(Sender: TObject);                                 { 0x8CFC88 }
  private
    FStateMachine: TXStateMachine;               { 350 }
    // PORT: the LCL may not dispatch non-client messages to the form; the handler is kept as in the game.
    procedure WMNCLButtonDblClk(var Msg: TMessage); message WM_NCLBUTTONDBLCLK;              { 0x8CEF20 }
    procedure ExecuteStatePopUpMenuClick(Sender: TObject);                                   { 0x8CF73C }
    procedure EditStateMachinePopUpMenuClick(Sender: TObject);                               { 0x8CF748 }
    procedure EditStateMachineModalPopUpMenuClick(Sender: TObject);                          { 0x8CF784 }
    procedure OnClickDebugKeyItem(Sender: TObject);                                          { 0x8CF95C }
  public
    constructor Create(AOwner: TComponent); override;                                        { 0x8CF208 }
    destructor Destroy; override;                                                            { 0x8CF314 }
    procedure Sub_008CED18(const S: AnsiString; Style: PMsgStyle);                           { AddMessage }
    procedure Sub_008CF494(const S: AnsiString);                                             { ExecuteState }
  end;

function Sub_008CE248: TfrmDebug;                                                  { the log window }
procedure Sub_008CE250(Condition: Boolean; Msg: AnsiString);                       { Assert }
procedure Sub_008CE3F8(Value: Boolean);                                            { DisabledLog }
procedure Sub_008CE400(Value: Boolean);                                            { DisabledLogGlobal }
function Sub_008CE438: Boolean;                                                    { IsDisabledLog }
function Sub_008CE440: Boolean;                                                    { IsDisabledLogGlobal }
procedure Sub_008CE448;                                                            { ResetTLog }
procedure Sub_008CE470;                                                            { ClearLog }
function Sub_008CE498(const S: AnsiString): AnsiString;                            { TLog }
procedure Sub_008CE5EC(const S: AnsiString);                                       { OLog (open a block) }
procedure Sub_008CE6CC;                                                            { CLog (close a block) }
procedure Sub_008CE730;                                                            { ResetLogLevel }
procedure Sub_008CE738(AOwner: TComponent);                                        { InitLogWnd }
procedure Sub_008CE778;                                                            { ReleaseLogWnd }
procedure Sub_008CE794;                                                            { LogDelimiter }
function Sub_008CE8D0(const S: AnsiString): AnsiString;                            { Info }
function Sub_008CE938(const S1: AnsiString; S2: AnsiString): AnsiString;           { Info(S1, S2) }
procedure Sub_008CE9A4(const S: AnsiString);                                       { log window caption }
function Sub_008CE9BC(const S: AnsiString): AnsiString;                            { ScriptLog }
function Sub_008CEA24(const S: AnsiString): AnsiString;                            { ScriptErrLog }
function Sub_008CEA8C(const S: AnsiString): AnsiString;                            { ScriptTimeLog }
function Sub_008CEBEC(const S: AnsiString): AnsiString;                            { Log }
function Sub_008CEC54(const Fmt: AnsiString; const Args: array of const): AnsiString;   { ELog(Fmt, Args) }
function Sub_008CECB0(const S: AnsiString): AnsiString;                            { ELog }
procedure Sub_008CEF64(Condition: Boolean);                                        { DebugHere }
function Sub_008CEF6C(S: AnsiString): Boolean;                                     { DebugIsTurnOn }
procedure Sub_008CEFF4(S: AnsiString);                                             { DebugTurnOn }
procedure Sub_008CF0B0(S: AnsiString);                                             { DebugTurnOff }
procedure Sub_008CF16C;                                                            { DebugTurnAllReset }
procedure Sub_008CFCAC;                                                            { LogFileAssign }
procedure Sub_008CFE94(A, B: AnsiString);                                          { LogFileAdd }
procedure Sub_008D0000;                                                            { LogFileClose }

const
  { 0x8FB800: the indent of each log level }
  cLogIndent: array[0..14] of AnsiString = ('', '  ', '    ', '      ', '        ', '          ',
    '            ', '              ', '                ', '                  ', '                    ',
    '                      ', '                        ', '                          ',
    '                            ');
  cMsgStyleNormal: TMsgStyle = (FontColor: TColor(0); BackColor: TColor($FF000005); Name: 'NORMAL');       { 0x8FB83C }
  cMsgStyleError: TMsgStyle = (FontColor: TColor($FFFFFF); BackColor: TColor($80); Name: 'ERROR');         { 0x8FB848 }
  cMsgStyleInfo: TMsgStyle = (FontColor: TColor($FF000011); BackColor: TColor($FF000005); Name: 'INFO');   { 0x8FB854 }
  cMsgStyleAssert: TMsgStyle = (FontColor: TColor($FFFFFF); BackColor: TColor($FF); Name: 'ASSERT');       { 0x8FB860 }
  cMsgStyleTimer: TMsgStyle = (FontColor: TColor(0); BackColor: TColor($C0DCC0); Name: 'TIMER');           { 0x8FB86C }
  cMsgStyleBlock: TMsgStyle = (FontColor: TColor(0); BackColor: TColor($FF000018); Name: 'BLOCK');         { 0x8FB878 }
  cMsgStyleLog: TMsgStyle = (FontColor: TColor($FFFFFF); BackColor: TColor($800000); Name: 'LOG');         { 0x8FB884 }
  cMsgStyleErr: TMsgStyle = (FontColor: TColor($FF); BackColor: TColor($800000); Name: 'ERR');             { 0x8FB890 }
  cMsgStyleTime: TMsgStyle = (FontColor: TColor($C0DCC0); BackColor: TColor($800000); Name: 'TIM');        { 0x8FB89C }

var
  gDbgInt0, gDbgInt1, gDbgInt2, gDbgInt3, gDbgInt4: Integer;          { 0x9059DC..0x9059EC (script debug cells) }
  gDbgFloat0, gDbgFloat1, gDbgFloat2, gDbgFloat3, gDbgFloat4: Single;  { 0x9059F0..0x905A00 }
  gDbgFloat5, gDbgFloat6, gDbgFloat7: Single;                           { 0x905A04..0x905A0C (s9b: used by dbgctrl) }
  gDbgBool0, gDbgBool1, gDbgBool2, gDbgBool3, gDbgBool4: Boolean;      { 0x905A10..0x905A14 }
  gDbgBool5, gDbgBool6, gDbgBool7: Boolean;                             { 0x905A15..0x905A17 (s9b: used by dbgctrl) }
  gDbgString0, gDbgString1, gDbgString2, gDbgString3,
  gDbgString4, gDbgString5, gDbgString6, gDbgString7: AnsiString;   { 0x905A18..0x905A34 }
  gLogFileHandle: TextFile;                       { 0x905A38 }
  LogFileEnabled: Boolean;                        { 0x905C04 gLogFileEnabled }
  gLogFileAssigned: Boolean;                      { 0x905C05 }
  gLogFileCount: Integer;                         { 0x905C08 }
  LogFileRoot: Boolean;                           { 0x905C0C gLogFileRoot }
  LogFileName: AnsiString;                        { 0x905C10 gLogFileName }
  frmDebug: TfrmDebug;                            { 0x905C18 }
  gLogStartTime: TDateTime;                       { 0x905C1C }
  gLogLastTime: TDateTime;                        { 0x905C24 }
  gLogLevel: Integer;                             { 0x905C2C }
  gDisabledLog: Boolean;                          { 0x905C30 }
  gDisabledLogGlobal: Boolean;                    { 0x905C31 }
  gDisabledLoadStateMachine: Boolean;             { 0x905C32 }
  gDebugKeys: TStringList;                        { 0x905C34 }
  gDisabledAssertion: Boolean;                    { 0x905C38 }

implementation

{$R *.lfm}

uses
  Clipbrd, OSWCrossPlatform, OSWApplicationFileIO, frmAIXEditor, dbgctrl, XProfiler, frmDMScriptEvaluate, OC3Diag;

{ the list shows the new line: ItemIndex := Items.Count - 1 }
procedure ShowLastLine;
begin
  frmDebug.log.ItemIndex := frmDebug.log.Items.Count - 1;
end;

{ 0x8CE248 }
function Sub_008CE248: TfrmDebug;
begin
  Result := frmDebug;
end;

{ 0x8CE250 Assert }
procedure Sub_008CE250(Condition: Boolean; Msg: AnsiString);
begin
  if not Condition then
  begin
    Msg := 'ASSERT'#10#13'-----------------------'#10#13 + Msg + #10#13'-----------------------'#10#13'Debug It?';
    if gDisabledAssertion then
    begin
      if frmDebug <> nil then
      begin
        frmDebug.Sub_008CED18(Msg, @cMsgStyleAssert);
        ShowLastLine;
      end;
      if LogFileEnabled then
        Sub_008CFE94(Msg, cMsgStyleAssert.Name);
    end
    else
      case MessageDlg(Msg + #10#13 + 'Cancel to disable assertion', mtError, [mbYes, mbCancel, mbIgnore], 0) of
        mrCancel: gDisabledAssertion := True;
        mrYes: Sub_008CEF64(True);
      end;
  end;
end;

{ 0x8CE3F8 DisabledLog }
procedure Sub_008CE3F8(Value: Boolean);
begin
  gDisabledLog := Value;
end;

{ 0x8CE400 DisabledLogGlobal (also re-enables the assertion dialog) }
procedure Sub_008CE400(Value: Boolean);
begin
  gDisabledLogGlobal := Value;
  gDisabledAssertion := False;
  if frmDebug <> nil then
    if gDisabledLogGlobal then
      frmDebug.Hide
    else
      frmDebug.Show;
end;

{ 0x8CE438 }
function Sub_008CE438: Boolean;
begin
  Result := gDisabledLog;
end;

{ 0x8CE440 }
function Sub_008CE440: Boolean;
begin
  Result := gDisabledLogGlobal;
end;

{ 0x8CE448 ResetTLog }
procedure Sub_008CE448;
begin
  gLogStartTime := Time;
  gLogLastTime := gLogStartTime;
end;

{ 0x8CE470 ClearLog }
procedure Sub_008CE470;
begin
  if frmDebug = nil then
    Exit;
  Sub_008CE730;
  frmDebug.log.Items.Clear;
end;

{ the time prefix of TLog / ScriptTimeLog }
function TimedLine(const S: AnsiString): AnsiString;
var
  T: TDateTime;
begin
  T := Time;
  Result := '[' + FormatDateTime('nn:ss:zzz', T - gLogLastTime) + '] TOTAL[' +
    FormatDateTime('nn:ss:zzz', T - gLogStartTime) + '] ' + S;
  gLogLastTime := T;
end;

{ 0x8CE498 TLog }
function Sub_008CE498(const S: AnsiString): AnsiString;
begin
  Result := TimedLine(S);
  if frmDebug <> nil then
  begin
    frmDebug.Sub_008CED18(Result, @cMsgStyleTimer);
    ShowLastLine;
  end;
  if LogFileEnabled then
    Sub_008CFE94(Result, cMsgStyleTimer.Name);
end;

{ 0x8CE5EC OLog }
procedure Sub_008CE5EC(const S: AnsiString);
begin
  if frmDebug <> nil then
  begin
    frmDebug.Sub_008CED18('{    ' + S, @cMsgStyleBlock);
    ShowLastLine;
  end;
  if LogFileEnabled then
    Sub_008CFE94('{    ' + S, cMsgStyleBlock.Name);
  Inc(gLogLevel);
  if gLogLevel > 14 then
    gLogLevel := 14;
end;

{ 0x8CE6CC CLog }
procedure Sub_008CE6CC;
begin
  Dec(gLogLevel);
  if gLogLevel < 0 then
    gLogLevel := 0;
  Sub_008CEBEC('}');
end;

{ 0x8CE730 ResetLogLevel }
procedure Sub_008CE730;
begin
  gLogLevel := 0;
end;

{ 0x8CE738 InitLogWnd }
procedure Sub_008CE738(AOwner: TComponent);
begin
  if frmDebug <> nil then
    Exit;
  frmDebug := TfrmDebug.Create(AOwner);
  if gDisabledLogGlobal then
    frmDebug.Hide
  else
    frmDebug.Show;
end;

{ 0x8CE778 ReleaseLogWnd }
procedure Sub_008CE778;
begin
  if frmDebug <> nil then
  begin
    frmDebug.Free;
    frmDebug := nil;
  end;
end;

const
  cDelimiter: AnsiString = '----------------------------------------------------------------------------------------' +
    '------------------------------------------------------------------------------------------------------------' +
    '------------------------';                 { 220 dashes }

{ 0x8CE794 LogDelimiter. The game does not test the window for nil here. }
procedure Sub_008CE794;
begin
  frmDebug.Sub_008CED18(cDelimiter, @cMsgStyleTimer);
  ShowLastLine;
  if LogFileEnabled then
    Sub_008CFE94(cDelimiter, cMsgStyleTimer.Name);
end;

{ one styled line to the window and the file }
function StyledLine(const S: AnsiString; const Style: TMsgStyle): AnsiString;
begin
  if frmDebug <> nil then
  begin
    frmDebug.Sub_008CED18(S, @Style);
    ShowLastLine;
  end;
  if LogFileEnabled then
    Sub_008CFE94(S, Style.Name);
  Result := S;
end;

{ 0x8CE8D0 Info }
function Sub_008CE8D0(const S: AnsiString): AnsiString;
begin
  Result := StyledLine(S, cMsgStyleInfo);
end;

{ 0x8CE938 Info(S1, S2) }
function Sub_008CE938(const S1: AnsiString; S2: AnsiString): AnsiString;
begin
  Result := Sub_008CE8D0(S1 + S2);
end;

{ 0x8CE9A4 }
procedure Sub_008CE9A4(const S: AnsiString);
begin
  if frmDebug = nil then
    Exit;
  frmDebug.Caption := S;
end;

{ 0x8CE9BC ScriptLog }
function Sub_008CE9BC(const S: AnsiString): AnsiString;
begin
  Result := StyledLine(S, cMsgStyleLog);
end;

{ 0x8CEA24 ScriptErrLog }
function Sub_008CEA24(const S: AnsiString): AnsiString;
begin
  Result := StyledLine(S, cMsgStyleErr);
end;

{ 0x8CEA8C ScriptTimeLog: logs the timed line, returns S }
function Sub_008CEA8C(const S: AnsiString): AnsiString;
var
  Line: AnsiString;
begin
  Line := TimedLine(S);
  if frmDebug <> nil then
  begin
    frmDebug.Sub_008CED18(Line, @cMsgStyleTime);
    ShowLastLine;
  end;
  if LogFileEnabled then
    Sub_008CFE94(Line, cMsgStyleTime.Name);
  Result := S;
end;

{ 0x8CEBEC Log }
function Sub_008CEBEC(const S: AnsiString): AnsiString;
begin
  Result := StyledLine(S, cMsgStyleNormal);
end;

{ 0x8CEC54 ELog(Fmt, Args) }
function Sub_008CEC54(const Fmt: AnsiString; const Args: array of const): AnsiString;
begin
  Result := Sub_008CECB0(Format(Fmt, Args));
end;

{ 0x8CECB0 ELog }
function Sub_008CECB0(const S: AnsiString): AnsiString;
begin
  Result := StyledLine(S, cMsgStyleError);
end;

{ ------------------------------------------------------------------ TfrmDebug }

{ 0x8CED18 AddMessage }
procedure TfrmDebug.Sub_008CED18(const S: AnsiString; Style: PMsgStyle);
begin
  if not gDisabledLog and not gDisabledLogGlobal then
    log.Items.AddObject(Format('%3d ', [log.Count]) + cLogIndent[gLogLevel] + S, TObject(Style));
end;

{ 0x8CEDE4 }
procedure TfrmDebug.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caHide;
  gDisabledLogGlobal := True;
end;

{ 0x8CEDF0 }
procedure TfrmDebug.MenuItemClearLogClick(Sender: TObject);
begin
  log.Items.Clear;
end;

{ 0x8CEE04 }
procedure TfrmDebug.logDrawItem(Control: TWinControl; Index: Integer; ARect: TRect; State: TOwnerDrawState);
var
  P: PMsgStyle;
begin
  if Index < log.Count then
  begin
    P := PMsgStyle(log.Items.Objects[Index]);
    if (P <> nil) and (log.Canvas <> nil) and (log.Canvas.Brush <> nil) then
    begin
      log.Canvas.Brush.Color := P^.BackColor;
      log.Canvas.Font.Color := P^.FontColor;
      log.Canvas.FillRect(ARect);
      log.Canvas.TextOut(ARect.Left, ARect.Top, log.Items[Index]);
    end;
  end;
end;

{ 0x8CEF20: a double click on the caption folds the window to 20 pixels and back (the height is kept in Tag) }
procedure TfrmDebug.WMNCLButtonDblClk(var Msg: TMessage);
begin
  if ClientHeight < 30 then
  begin
    ClientHeight := Tag;
    Exit;
  end;
  Tag := ClientHeight;
  ClientHeight := 20;
end;

{ 0x8CEF54 }
procedure TfrmDebug.FormCreate(Sender: TObject);
begin
  Tag := ClientHeight;
end;

{ 0x8CEF64 DebugHere: breaks into the debugger }
procedure Sub_008CEF64(Condition: Boolean);
begin
  if Condition then
    asm
      int 3
    end;
end;

{ 0x8CEF6C DebugIsTurnOn }
function Sub_008CEF6C(S: AnsiString): Boolean;
begin
  Result := (S <> '') and (gDebugKeys.Values[S] = '1');
end;

{ 0x8CEFF4 DebugTurnOn: S is a ';'-separated key list }
procedure Sub_008CEFF4(S: AnsiString);
var
  I, P, L: Integer;
begin
  I := 1;
  L := Length(S);
  repeat
    P := PosEx(';', S, I);
    if P = 0 then
      P := L + 1;
    gDebugKeys.Values[Copy(S, I, P - I)] := '1';
    I := P + 1;
  until I >= L;
end;

{ 0x8CF0B0 DebugTurnOff }
procedure Sub_008CF0B0(S: AnsiString);
var
  I, P, L: Integer;
begin
  I := 1;
  L := Length(S);
  repeat
    P := PosEx(';', S, I);
    if P = 0 then
      P := L + 1;
    gDebugKeys.Values[Copy(S, I, P - I)] := '0';
    I := P + 1;
  until I >= L;
end;

{ 0x8CF16C DebugTurnAllReset }
procedure Sub_008CF16C;
begin
  gDebugKeys.Clear;
end;

{ 0x8CF178 }
procedure TfrmDebug.MenuItemSaveAsClick(Sender: TObject);
var
  L: TStringList;
begin
  L := TStringList.Create;
  L.Assign(log.Items);
  if SaveDialog.Execute then
    L.SaveToFile(SaveDialog.FileName);
  L.Free;
end;

{ 0x8CF200 }
procedure TfrmDebug.MenuItemAddDelimiterClick(Sender: TObject);
begin
  Sub_008CE794;
end;

{ 0x8CF208 }
constructor TfrmDebug.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FStateMachine := TXStateMachine.Create;
  if not gDisabledLoadStateMachine then
    FStateMachine.Sub_00862854(ExtractFilePath(Application.ExeName) + '\' + 'scripts' + '\' + 'editor.aix');
end;

{ 0x8CF314 }
destructor TfrmDebug.Destroy;
begin
  inherited Destroy;
end;

{ 0x8CF33C }
procedure TfrmDebug.MenuItemDebugTurnOnClick(Sender: TObject);
var
  S: AnsiString;
begin
  if InputQuery('Debug Turn On', 'Key name', S) then
  begin
    Sub_008CEFF4(S);
    Sub_008CE938('Turn on: ', S);
  end;
end;

{ 0x8CF3E8 }
procedure TfrmDebug.MenuItemDebugTurnOffClick(Sender: TObject);
var
  S: AnsiString;
begin
  if InputQuery('Debug Turn Off', 'Key name', S) then
  begin
    Sub_008CF0B0(S);
    Sub_008CE938('Turn off: ', S);
  end;
end;

{ 0x8CF494 ExecuteState }
procedure TfrmDebug.Sub_008CF494(const S: AnsiString);
begin
  FStateMachine.FField0842 := Self;               { native field +$10 of TXStateMachine (owner) receives the form }
  FStateMachine.Sub_008638E0(S);
end;

{ 0x8CF4A8 }
procedure TfrmDebug.PopupMenuPopup(Sender: TObject);
var
  Parent, Item: TMenuItem;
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
  Parent := MenuItemStateMachinePopUpMenu;
  for I := 0 to FStateMachine.Sub_00863B54 - 1 do
  begin
    Item := TMenuItem.Create(nil);
    Item.Caption := FStateMachine.Sub_00863AA0(I).FName;
    if (Length(Item.Caption) = 0) or (Item.Caption[1] = '-') then
      Item.Enabled := False;
    Item.OnClick := ExecuteStatePopUpMenuClick;
    if (Length(Item.Caption) > 0) and (Item.Caption[1] = '>') then
    begin
      MenuItemStateMachinePopUpMenu.Add(Item);
      Parent := Item;
    end
    else
      Parent.Add(Item);
  end;
  MenuItemDebugKeys.Clear;
  for I := 0 to gDebugKeys.Count - 1 do
  begin
    Item := TMenuItem.Create(nil);
    Item.Caption := gDebugKeys.Names[I];
    Item.OnClick := OnClickDebugKeyItem;
    Item.Checked := gDebugKeys.ValueFromIndex[I] = '1';
    MenuItemDebugKeys.Add(Item);
  end;
end;

{ 0x8CF73C }
procedure TfrmDebug.ExecuteStatePopUpMenuClick(Sender: TObject);
begin
  Sub_008CF494(TMenuItem(Sender).Caption);
end;

{ 0x8CF748 }
procedure TfrmDebug.EditStateMachinePopUpMenuClick(Sender: TObject);
begin
  frmAIXEditor.Sub_008C39D0.Sub_008C3F78(FStateMachine);
  frmAIXEditor.Sub_008C39D0.Sub_008C8A78(0);
  frmAIXEditor.Sub_008C39D0.Sub_008C8AB8(0);
  frmAIXEditor.Sub_008C39D0.Show;
end;

{ 0x8CF784 }
procedure TfrmDebug.EditStateMachineModalPopUpMenuClick(Sender: TObject);
begin
  frmAIXEditor.Sub_008C39D0.Sub_008C3F78(FStateMachine);
  frmAIXEditor.Sub_008C39D0.Sub_008C8A78(0);
  frmAIXEditor.Sub_008C39D0.Sub_008C8AB8(0);
  frmAIXEditor.Sub_008C3990;
end;

{ 0x8CF7BC }
procedure TfrmDebug.MenuItemHighLightClick(Sender: TObject);
begin
  if log.ItemIndex > 0 then
  begin
    if log.Items.Objects[log.ItemIndex] = TObject(@cMsgStyleAssert) then
      log.Items.Objects[log.ItemIndex] := TObject(@cMsgStyleNormal)
    else
      log.Items.Objects[log.ItemIndex] := TObject(@cMsgStyleAssert);
    log.Invalidate;
  end;
end;

{ 0x8CF84C }
procedure TfrmDebug.MenuItemHighLightWordClick(Sender: TObject);
var
  S: AnsiString;
  I: Integer;
begin
  if InputQuery('HighLight', 'substr', S) then
  begin
    for I := 0 to log.Count - 1 do
      if Pos(LowerCase(S), LowerCase(log.Items[I])) > 0 then
        log.Items.Objects[I] := TObject(@cMsgStyleAssert);
    log.Invalidate;
  end;
end;

{ 0x8CF95C }
procedure TfrmDebug.OnClickDebugKeyItem(Sender: TObject);
begin
  if Sub_008CEF6C(TMenuItem(Sender).Caption) then
  begin
    Sub_008CF0B0(TMenuItem(Sender).Caption);
    Sub_008CE938('Turn off: ', TMenuItem(Sender).Caption);
  end
  else
  begin
    Sub_008CEFF4(TMenuItem(Sender).Caption);
    Sub_008CE938('Turn on: ', TMenuItem(Sender).Caption);
  end;
end;

{ 0x8CFA08 }
procedure TfrmDebug.MenuItemFindnextClick(Sender: TObject);
var
  S: AnsiString;
  I: Integer;
begin
  if InputQuery('Find next', 'substr', S) then
    for I := log.ItemIndex + 1 to log.Count - 1 do
      if Pos(LowerCase(S), LowerCase(log.Items[I])) > 0 then
      begin
        log.ItemIndex := I;
        Break;
      end;
end;

{ 0x8CFB14: the game's search backwards also asks 'Find next' }
procedure TfrmDebug.MenuItemFindprevClick(Sender: TObject);
var
  S: AnsiString;
  I: Integer;
begin
  if InputQuery('Find next', 'substr', S) then
    for I := log.ItemIndex - 1 downto 0 do
      if Pos(LowerCase(S), LowerCase(log.Items[I])) > 0 then
      begin
        log.ItemIndex := I;
        Break;
      end;
end;

{ 0x8CFC00 }
procedure TfrmDebug.MenuItemDebugCtrlWindowClick(Sender: TObject);
begin
  dbgctrl.Sub_008CD0F4.Show;
end;

{ 0x8CFC0C }
procedure TfrmDebug.MenuItemShowProfilerClick(Sender: TObject);
begin
  XProfiler.Sub_005F0DA0(XProfiler.Sub_005F0A7C);
end;

{ 0x8CFC18 }
procedure TfrmDebug.FormDestroy(Sender: TObject);
begin
  if FStateMachine = nil then
    Exit;
  Sub_0089151C(FStateMachine);                   { FreeAndNil }
end;

{ 0x8CFC2C }
procedure TfrmDebug.MenuItemCopyLogToClipboardClick(Sender: TObject);
begin
  Clipboard.AsText := log.Items.Text;
end;

{ 0x8CFC88 }
procedure TfrmDebug.MenuItemScriptExecutionClick(Sender: TObject);
begin
  frmDMScriptEvaluate.Sub_008C9798.Show;
  frmDMScriptEvaluate.Sub_008C9798.BringToFront;
  frmDMScriptEvaluate.Sub_008C9798.SetFocus;
end;

{ ------------------------------------------------------------------ log file }

{ 0x8CFCAC LogFileAssign }
procedure Sub_008CFCAC;
var
  Dir, Name: AnsiString;
begin
  if not gLogFileAssigned then
  begin
    if LogFileRoot then
      Dir := ExcludeTrailingBackslash(ExtractFilePath(Application.ExeName)) + '\' + 'log' + '\'   { sysutils 0x411B58 }
    else
      Dir := Sub_00891EE0 + 'log' + '\';
    Sub_004C322C(Dir);                            { ForceDirectories }
    if LogFileName = '' then
      Name := FormatDateTime('yy.mm.dd.hh.nn.ss', Now) + '.log'
    else
      Name := LogFileName + '_' + FormatDateTime('yymmdd_hhnnss', Now) + '.log';
    AssignFile(gLogFileHandle, Dir + Name);
    OC3Diag.DiagGameLogFile := Dir + Name;        { PORT: the error reports quote the end of this log }
    {$I-}
    Append(gLogFileHandle);
    if IOResult <> 0 then
      Rewrite(gLogFileHandle);
    {$I+}
    gLogFileAssigned := True;
    gLogFileCount := 0;
  end;
end;

{ 0x8CFE94 LogFileAdd: "count |indent line" or "STYLE|count |indent line" }
procedure Sub_008CFE94(A, B: AnsiString);
begin
  if LogFileEnabled then
  begin
    if not gLogFileAssigned then
      Sub_008CFCAC;
    if B = '' then
      Writeln(gLogFileHandle, Format('%3d ', [gLogFileCount]) + '|' + cLogIndent[gLogLevel] + A)
    else
      Writeln(gLogFileHandle, B + '|' + Format('%3d ', [gLogFileCount]) + '|' + cLogIndent[gLogLevel] + A);
    Flush(gLogFileHandle);
    Inc(gLogFileCount);
  end;
end;

{ 0x8D0000 LogFileClose }
procedure Sub_008D0000;
begin
  if gLogFileAssigned then
  begin
    Flush(gLogFileHandle);
    CloseFile(gLogFileHandle);
    gLogFileAssigned := False;
  end;
end;

{ 0x8D0180 Initialization; 0x8D0030 Finalization }
initialization
  gDisabledLog := False;
  gDisabledLogGlobal := False;
  gDebugKeys := TStringList.Create;
  gDebugKeys.CaseSensitive := False;
  gDebugKeys.Duplicates := dupAccept;            { the game writes the field directly }
  gDisabledAssertion := False;
  LogFileEnabled := False;
  gLogFileAssigned := False;
  gLogFileCount := 0;
  LogFileRoot := True;
  LogFileName := '';
  Sub_008CE448;
  Sub_008CE730;
  Sub_008CF16C;

finalization
  Sub_008CE778;
  gDebugKeys.Free;
  gDebugKeys := nil;
  Sub_008D0000;

end.

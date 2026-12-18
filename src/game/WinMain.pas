unit WinMain;

interface

uses {$IFNDEF LINUX}AppEvnts,{$ENDIF} Classes, Controls, Dialogs, ExtCtrls, Forms, SysUtils,
  {$IFNDEF LINUX}Messages,{$ENDIF}{$IFDEF FPC} LCLType, LMessages,{$ENDIF}
  Types, XLocaleTable, XProject{$IFNDEF LINUX}, XVideoPlayer{$ENDIF}, XTypes
  {$IFDEF FPC}{$IFNDEF LINUX}, XLiveModSwitcher{$ENDIF}{$ENDIF};

{$IFDEF FPC}
{$IFNDEF LINUX}
const
  WM_START_ENGINE = WM_APP + 100;
{$ENDIF}
{$ENDIF}

type
  TFileNameChar = Char;
{$IFDEF FPC}
{$IFNDEF LINUX}
  TWMHotKey = record
    Msg: Cardinal;
    {$IFDEF CPU64}
    UnusedMsg: Cardinal;
    {$ENDIF}
    HotKey: WPARAM;
    Unused: LPARAM;
    Result: LRESULT;
  end;
{$ENDIF}
{$ENDIF}

  TMainForm = class(TForm) // @size $320
  published
{$IFDEF LINUX}
    ApplicationEvents: TApplicationProperties;
{$ELSE}
    ApplicationEvents: TApplicationEvents; // @offset $2F8
{$ENDIF}
    procedure FormResize(Sender: TObject); // @addr $8EED3C
    procedure FormDestroy(Sender: TObject); // @addr $8EEE1C
    procedure FormCreate(Sender: TObject); // @addr $8EEE74
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $8EFFF0
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $8F001C
    procedure MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $8F0068
    procedure MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $8F00B0
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @addr $8F00FC
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @addr $8F0150
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @addr $8F0188
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $8F01C0
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $8F01E0
    procedure KeyPress(Sender: TObject; var Key: Char); // @addr $8F0200
    procedure FormPaint(Sender: TObject); // @addr $8F0214
    procedure ApplicationEventsActivate(Sender: TObject); // @addr $8F0884
    procedure ApplicationEventsDeactivate(Sender: TObject); // @addr $8F0918
  protected
    procedure CreateParams(var Params: TCreateParams); override; // @addr $8EFFD4 @slot $98
{$IFDEF FPC}
{$IFNDEF LINUX}
    procedure CreateWnd; override;
{$ENDIF}
    procedure WMSysCommand(var Message: TLMSysCommand); message LM_SYSCOMMAND;
{$IFNDEF LINUX}
    procedure WMHotKey(var Message: TWMHotKey); message WM_HOTKEY;
    procedure WMStartEngine(var Message: TLMessage); message WM_START_ENGINE;
    procedure WMOc3ReloadMods(var Message: TLMessage); message WM_OC3_RELOAD_MODS;
{$ENDIF}
    procedure CNKeyDown(var Message: TLMKey); message CN_KEYDOWN;
    procedure CNKeyUp(var Message: TLMKey); message CN_KEYUP;
    procedure CNChar(var Message: TLMKey); message CN_CHAR;
    procedure CNSysChar(var Message: TLMKey); message CN_SYSCHAR;
    procedure CNSysKeyDown(var Message: TLMKey); message CN_SYSKEYDOWN;
    procedure CNSysKeyUp(var Message: TLMKey); message CN_SYSKEYUP;
{$ELSE}
    procedure WMSysCommand(var Message: TWMSysCommand); message WM_SYSCOMMAND; // @addr $8F0548 @dmt $112
    procedure WMHotKey(var Message: TWMHotKey); message WM_HOTKEY; // @addr $8F05B0 @dmt $312
    procedure CNKeyDown(var Message: TWMKeyDown); message CN_KEYDOWN; // @addr $8F0658 @dmt $BD00
    procedure CNKeyUp(var Message: TWMKeyUp); message CN_KEYUP; // @addr $8F069C @dmt $BD01
    procedure CNChar(var Message: TWMChar); message CN_CHAR; // @addr $8F0630 @dmt $BD02
    procedure CNSysChar(var Message: TWMSysChar); message CN_SYSCHAR; // @addr $8F06E0 @dmt $BD06
    procedure CNSysKeyDown(var Message: TWMSysKeyDown); message CN_SYSKEYDOWN; // @addr $8F0708 @dmt $BD04
    procedure CNSysKeyUp(var Message: TWMSysKeyUp); message CN_BASE + WM_SYSKEYUP; // @addr $8F0758 @dmt $BD05
{$ENDIF}
  public
    constructor Create(AOwner: TComponent); override; // @addr $8F0808 @slot $2C
  public
    Project: TXProject; // @offset $2FC
    FullScreenModeIndex: Integer; // @offset $300
{$IFDEF LINUX}
    Timer: TTimer;
{$ENDIF}
    ChangingActivation: Boolean; // @offset $304
    FHideHelloScreen: Boolean; // @offset $305
{$IFNDEF LINUX}
    Timer: TTimer; // @offset $308
    VideoForm: TForm; // @offset $30C
    VideoTimer: TTimer; // @offset $310
    VideoPlayList: TXVideoPlayList; // @offset $314
    FVideoRunMarker: Integer; // @offset $318
    FVideoStatusFile: AnsiString; // @offset $31C
{$IFDEF FPC}
    FBorderlessFullscreen: Boolean;
    FStartedRunMode: Boolean;
    FLastResizeWidth: Integer;
    FLastResizeHeight: Integer;
    FLastResizeBorderStyle: TFormBorderStyle;
    FLastResizeViewerHandle: HWND;
    procedure FormShow(Sender: TObject);
    procedure ApplyProjectWindowTitle;
    procedure ConfigureProjectViewer(UseFullScreen: Boolean);
    procedure PaintReloadSplash(const StatusText: AnsiString);
{$ENDIF}
    procedure VideoFinished(Sender: TObject); // @addr $8F0A08
    procedure VideoTimerTick(Sender: TObject); // @addr $8F0A1C
    procedure VideoKeyPress(Sender: TObject; var Key: Char); // @addr $8F0A50
    procedure VideoClick(Sender: TObject); // @addr $8F0A64
{$ENDIF}
{$IFDEF FPC}
    function IsShortCut(var Message: TLMKey): Boolean; override;
{$ELSE}
    function IsShortCut(var Message: TWMKey): Boolean; override; // @addr $8F07A8 @dmt -85
{$ENDIF}
    function Text(const ID, Name: AnsiString; Table: TXLocaleTable; Tables: TXLocaleTableList): AnsiString; // @addr $8EE3A0
    function EngineMessageDlg(const Msg, Caption, YesText, NoText, OKText, CancelText: AnsiString; Kind: TMsgDlgType; Buttons: TMsgDlgButtons): Integer; // @addr $8EE490
    procedure InitEngine(DisplayMode: TXDisplayMode); // @addr $8EE5B8
    procedure OnFrameTimer(Sender: TObject); // @addr $8F0A78
    procedure ApplicationEventsException(Sender: TObject; E: Exception);
    procedure RegisterHotKeys; // @addr $8F07B0
    procedure UnregisterHotKeys; // @addr $8F07E4
    destructor Destroy; override; // @addr $8F0858
  end;

{$IFDEF LINUX}
function DefaultSaveLocation: AnsiString;
function DefaultOpenLocation: AnsiString;
{$ENDIF}

var
  MainForm: TMainForm; // @addr $906068

implementation

uses XLan, OSWFullScreenViewer, OSWScreen, OSWTexture, OSWCrossPlatform, XViewer, OSWMisc, OSWCadencer, StdCtrls,
  {$IFDEF LINUX}LCLIntf,{$ELSE}Windows, XMonitorApi,{$ENDIF}
  OSWSerializer, OSWUtils, XRenderer, XProgressBar, frmHelloScreen, XDMScript,
  OSWApplicationFileIO, OSWMod, OSWGeometry, OSWScene, {$IFNDEF LINUX}XWideTable,{$ENDIF}
  Graphics, {$IFNDEF LINUX}ShellAPI,{$ENDIF} XHardwareInfo, {$IFNDEF LINUX}XInternet, XDScriptMisc,{$ENDIF}
  IniFiles, {$IFDEF FPC}{$IFNDEF LINUX}OSWGui, OSWKeyboard, XGuiComboBox, XDisplayModern, XPortSettings, XNativeSettingsInjector, XDScriptSteamAPP, {$ENDIF}{$IFDEF CPUX86_64}XScriptHandleTable, {$ENDIF}{$ENDIF}frmConfig, debug;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

{$IFDEF LINUX}
{$R *.lfm}
{$ELSE}
{$R *.dfm}
{$ENDIF}

const
  ProjectFileName = {$IFDEF LINUX}'data/projects/project.main.prj'{$ELSE}'data\projects\project.main.prj'{$ENDIF};

procedure LogCadencerException(const Context, ExcClass, ExcMsg: AnsiString);
begin
  eLog('OnException [%s]: %s: %s', [Context, ExcClass, ExcMsg]);
end;

function ParseIniBool(const Value: AnsiString; Default: Boolean): Boolean;
var
  S: AnsiString;
begin
  S := LowerCase(Trim(Value));
  if (S = '1') or (S = 'true') or (S = 'yes') or (S = 'on') then
    Result := True
  else if (S = '0') or (S = 'false') or (S = 'no') or (S = 'off') then
    Result := False
  else
    Result := Default;
end;

function ReadCossacksIniBool(const Section, Key: AnsiString; Default: Boolean): Boolean;
var
  Ini: TMemIniFile;
  Raw: AnsiString;
begin
  Result := Default;
{$IFDEF FPC}
{$IFNDEF LINUX}
  if SysUtils.FileExists('cossacks64.ini') then
  begin
    Ini := TMemIniFile.Create('cossacks64.ini');
    try
      Raw := Ini.ReadString(Section, Key, '');
      if Raw <> '' then
      begin
        Result := ParseIniBool(Raw, Default);
        Exit;
      end;
    finally
      Ini.Free;
    end;
  end;
{$ENDIF}
{$ENDIF}
  if SysUtils.FileExists('cossacks.ini') then
  begin
    Ini := TMemIniFile.Create('cossacks.ini');
    try
      Raw := Ini.ReadString(Section, Key, '');
      if Raw <> '' then
      begin
        Result := ParseIniBool(Raw, Default);
        Exit;
      end;
    finally
      Ini.Free;
    end;
  end;
end;

{$IFDEF LINUX}
resourcestring
  SDefaultSaveLocation = 'data/maps';
  SDefaultOpenLocation = 'data/maps';

function DefaultSaveLocation: AnsiString;
begin
  Result := ExtractFilePath(Application.ExeName) + SDefaultSaveLocation;
end;

function DefaultOpenLocation: AnsiString;
begin
  Result := ExtractFilePath(Application.ExeName) + SDefaultOpenLocation;
end;
{$ENDIF}

{ @routine $8EE3A0 TMainForm_Text }
function TMainForm.Text(const ID, Name: AnsiString; Table: TXLocaleTable; Tables: TXLocaleTableList): AnsiString;
begin
  if ID = '' then
    Result := Table.GetValueByKey(Name)
  else
    Result := Tables.GetValues(ID, Name, Tables.FExpandIncludes);
  if Result = '' then
    Result := Name;
  Result := StringReplace(Result, #13#10, ' ', [rfReplaceAll, rfIgnoreCase]);
  Result := StringReplace(Result, #10#13, ' ', [rfReplaceAll, rfIgnoreCase]);
end;
{ @end $8EE3A0 }

{ @routine $8EE490 TMainForm_EngineMessageDlg }
function TMainForm.EngineMessageDlg(const Msg, Caption, YesText, NoText, OKText, CancelText: AnsiString; Kind: TMsgDlgType; Buttons: TMsgDlgButtons): Integer;
var
  Dialog: TForm;
  I: Integer;
begin
  Dialog := CreateMessageDialog(Msg, Kind, Buttons);
  Dialog.HelpContext := 0;
  Dialog.HelpFile := '';
  Dialog.Position := poScreenCenter;
  Dialog.Caption := Caption;
  for I := 0 to Dialog.ComponentCount - 1 do
    if Dialog.Components[I] is TButton then
    begin
      if TButton(Dialog.Components[I]).ModalResult = mrYes then
        TButton(Dialog.Components[I]).Caption := YesText
      else if TButton(Dialog.Components[I]).ModalResult = mrNo then
        TButton(Dialog.Components[I]).Caption := NoText
      else if TButton(Dialog.Components[I]).ModalResult = mrOk then
        TButton(Dialog.Components[I]).Caption := OKText
      else if TButton(Dialog.Components[I]).ModalResult = mrCancel then
        TButton(Dialog.Components[I]).Caption := CancelText;
    end;
  Result := Dialog.ShowModal;
  Dialog.Free;
end;
{ @end $8EE490 }

{ @routine $8EE5B8 TMainForm_InitEngine }
procedure TMainForm.InitEngine(DisplayMode: TXDisplayMode);
var
  Mode: TXViewerMode;
{$IFDEF FPC}
{$IFNDEF LINUX}
  WideTitle: WideString;
{$ENDIF}
{$ENDIF}
begin
  if DisplayMode = dmWindow then
  begin
    Mode := vmWindow;
    Top := 0;
    Left := 0;
    Width := ClampValue(1280, 0, Screen.Width);
    Height := ClampValue(768, 0, Screen.Height);
    {$IFNDEF LINUX}OnPaint := FormPaint;{$ENDIF}
    BorderStyle := bsSizeable;
    BorderIcons := [biSystemMenu, biMinimize, biMaximize];
    {$IFDEF LINUX}WindowState := wsMaximized;{$ENDIF}
  end
  else {$IFNDEF LINUX}if DisplayMode = dmWindowFullScreen then{$ENDIF}
  begin
    Mode := vmWindow;
    Top := 0;
    Left := 0;
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    if FBorderlessFullscreen or GetPortSettings^.BorderlessFullscreen then
    begin
      FBorderlessFullscreen := True;
      Width := GetSystemMetrics(SM_CXSCREEN);
      Height := GetSystemMetrics(SM_CYSCREEN);
      if Width <= 0 then Width := Screen.Width;
      if Height <= 0 then Height := Screen.Height;
    end
    else
    begin
      Width := Screen.Width;
      Height := Screen.Height;
    end;
    {$ELSE}
    Width := Screen.Width;
    Height := Screen.Height;
    {$ENDIF}
    {$ELSE}
    Width := Screen.Width;
    Height := Screen.Height;
    {$ENDIF}
    {$IFNDEF LINUX}OnPaint := FormPaint;{$ENDIF}
    BorderStyle := bsNone;
    BorderIcons := [];
    {$IFDEF LINUX}WindowState := wsFullScreen;{$ENDIF}
  end
{$IFNDEF LINUX}
  else
  begin
    Mode := vmNone;
    Top := 0;
    Left := 0;
    Width := ClampValue(Width, 0, Screen.Width);
    Height := ClampValue(Height, 0, Screen.Height);
    OnPaint := nil;
    BorderStyle := bsNone;
    BorderIcons := [];
  end
{$ENDIF};
  if not FHideHelloScreen then
  begin
    FormHelloScreen.Show;
    Application.ProcessMessages;
  end;
{$IFDEF FPC}
{$IFNDEF LINUX}
  if HandleAllocated then
    LiveModRegisterMainWindow(Handle);
{$ENDIF}
{$ENDIF}
  Randomize;
  Project := TXProject.CreateInitialized(MainForm, ProjectFileName,
    Mode, MainForm.Handle, Self);
  Project.FCadencer.SetEnabled(False);
  if DMScript.HasErrors and Assigned(vApplicationFileIO) and (vApplicationFileIO.FMods.FFileCount > 0) then
    ShowMessage('Warning. Error compiling scripts. Try to disable some mods via Mod Manager or verify steam cache.')
  else if DMScript.HasErrors then
    ShowMessage('Warning. Error compiling scripts. Try to verify steam cache.');
  Application.Title := Project.Resources.FLocaleTable.GetValueByKey('CORE.APP.TITLE');
  if Application.Title = '' then
  begin
    Application.Title := Application.ExeName;
{$IFNDEF LINUX}
    if Project.Resources.FWideTable.GetValueByKey('CORE.APP.TITLE') <> '' then
      SetWindowTextW({$IFDEF FPC}Handle{$ELSE}Application.Handle{$ENDIF}, PWideChar(Project.Resources.FWideTable.GetValueByKey('CORE.APP.TITLE')));
{$ENDIF}
  end;
{$IFDEF FPC}
{$IFNDEF LINUX}
  WideTitle := Project.Resources.FWideTable.GetValueByKey('CORE.APP.TITLE');
  if WideTitle <> '' then
  begin
    Caption := UTF8Encode(WideTitle);
    Application.Title := Caption;
    if HandleAllocated then
      SetWindowTextW(Handle, PWideChar(WideTitle));
  end
  else if (Application.Title <> '') and (Application.Title <> Application.ExeName) then
  begin
    Caption := Application.Title;
    if HandleAllocated then
      SetWindowTextW(Handle, PWideChar(WideString(Application.Title)));
  end
  else
  begin
    Caption := 'Cossacks 3';
    Application.Title := 'Cossacks 3';
    if HandleAllocated then
      SetWindowTextW(Handle, PWideChar(WideString('Cossacks 3')));
  end;
{$ENDIF}
{$ENDIF}
{$IFNDEF LINUX}
  if VideoPlayList <> nil then
  begin
    VideoPlayList.LoadFromFile(Project.Resources.FPreviewVideoLibraryFileName);
    VideoPlayList.Play;
    if VideoTimer <> nil then VideoTimer.Enabled := True;
  end;
{$ENDIF}
  ReleaseFormHelloScreen;
{$IFNDEF LINUX}
  if VideoForm <> nil then
  begin
    VideoForm.Cursor := crNone;
    VideoForm.ShowModal;
  end;
{$ENDIF}
  Visible := True;
{$IFDEF FPC}
{$IFNDEF LINUX}
  if FBorderlessFullscreen or (DisplayMode = dmWindowFullScreen) then
  begin
    if not XDisplayModern.ApplyBorderlessFullscreen(Handle, -1) then
      SetBounds(0, 0, GetSystemMetrics(SM_CXSCREEN), GetSystemMetrics(SM_CYSCREEN));
  end;
  if HandleAllocated then
  begin
    LiveModRegisterMainWindow(Handle);
    if not IsIconic(Handle) then
    begin
      ShowWindow(Handle, SW_SHOW);
      SetWindowPos(Handle, HWND_TOP, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE or SWP_SHOWWINDOW);
      Windows.SetForegroundWindow(Handle);
    end;
  end;
{$ENDIF}
{$ENDIF}
  SetFocus;
  BringToFront;
{$IFNDEF LINUX}
{$IFNDEF FPC}
  ShowWindow(Application.Handle, SW_HIDE);
  {$IFDEF CPUX86_64}
  SetWindowLongPtr(Application.Handle, GWL_EXSTYLE,
    (GetWindowLongPtr(Application.Handle, GWL_EXSTYLE) and not WS_EX_APPWINDOW) or WS_EX_TOOLWINDOW);
  {$ELSE}
  SetWindowLong(Application.Handle, GWL_EXSTYLE,
    (GetWindowLong(Application.Handle, GWL_EXSTYLE) and not WS_EX_APPWINDOW) or WS_EX_TOOLWINDOW);
  {$ENDIF}
  ShowWindow(Application.Handle, SW_SHOW);
{$ENDIF}
{$ENDIF}
  ChangingActivation := False;
  ApplicationEvents.OnActivate := ApplicationEventsActivate;
  ApplicationEvents.OnDeactivate := ApplicationEventsDeactivate;
  if Mode = vmWindow then
  begin
    Project.FViewer.SetViewerMode(vmWindow);
    FullScreenModeIndex := Project.FViewer.FFullScreenViewer.FVideoModeIndex;
  end
  else
  begin
    Project.FViewer.SetViewerMode(vmFullScreen);
    FullScreenModeIndex := Project.FViewer.FFullScreenViewer.FVideoModeIndex;
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    if GetPortSettings^.RefreshRateHz > 0 then
    begin
      ReadVideoModes;
      if (FullScreenModeIndex >= 0) and (FullScreenModeIndex < vNumberVideoModes) then
        FullScreenModeIndex := GetIndexFromResolution(
          vVideoModes[FullScreenModeIndex].Width,
          vVideoModes[FullScreenModeIndex].Height,
          32,
          GetPortSettings^.RefreshRateHz)
      else
        FullScreenModeIndex := GetIndexFromResolution(
          Screen.Width, Screen.Height, 32, GetPortSettings^.RefreshRateHz);
    end;
    {$ENDIF}
    {$ENDIF}
    Project.FViewer.FFullScreenViewer.SetScreenMode(FullScreenModeIndex);
  end;
  Project.FViewer.BeginUpdate;
  with Project.FViewer do
  begin
    {$IFNDEF LINUX}FFullScreenViewer.FOnPaint := FormPaint;{$ENDIF}
    SetLeft(0);
  end;
  Project.FViewer.SetTop(0);
  Project.FViewer.GetBuffer.FogEnvironment.SetFogStart(25);
  Project.FViewer.GetBuffer.FogEnvironment.SetFogEnd(50);
  Project.FViewer.GetBuffer.FogEnvironment.SetFogDistance(fdEyeRadial);
  Project.FViewer.GetBuffer.SetBackgroundColor(0);
  Project.FViewer.GetBuffer.AmbientColor.SetColorVector(clrWhite);
  Project.FViewer.GetBuffer.SetFogEnable(True);
  Project.FViewer.GetBuffer.SetShadeModel(smSmooth);
  if Project.FViewer.GetViewerMode = vmWindow then
    Project.FViewer.SetRefreshRate(0);
  if not (roTwoSideLighting in Project.FViewer.GetBuffer.ContextOptions) then
    Project.FViewer.GetBuffer.SetContextOptions(Project.FViewer.GetBuffer.ContextOptions + [roTwoSideLighting]);
  if Project.FViewer.GetViewerMode = vmWindow then
  begin
    Project.FViewer.SetAlign(alClient);
    Project.FViewer.SetSize(ClientWidth, ClientHeight);
  end;
  Project.FViewer.SetOnMouseUp(MouseUp);
  Project.FViewer.SetOnMouseDown(MouseDown);
  Project.FViewer.SetOnMouseMove(MouseMove);
  Project.FViewer.SetOnMouseWheel(MouseWheel);
{$IFDEF LINUX}
  OnKeyUp := nil;
  OnKeyDown := nil;
  OnKeyPress := nil;
  OnMouseUp := nil;
  OnMouseDown := nil;
  OnMouseMove := nil;
  OnMouseWheel := nil;
  OnMouseWheelUp := nil;
  OnMouseWheelDown := nil;
  Project.FViewer.SetOnKeyUp(KeyUp);
  Project.FViewer.SetOnKeyDown(KeyDown);
  Project.FViewer.SetOnKeyPress(KeyPress);
  Project.FViewer.SetOnMouseWheelUp(MouseWheelUp);
  Project.FViewer.SetOnMouseWheelDown(MouseWheelDown);
{$ENDIF}
  Project.FViewer.FFullScreenViewer.SetScreenDepth(sd32bits);
  Project.FViewer.EndUpdate;
{$IFDEF FPC}
{$IFNDEF LINUX}
  if (Project.FViewer.GetViewerMode = vmWindow) and (ClientWidth > 0) and (ClientHeight > 0) and
     Assigned(Project.FViewer.FWindow) and Project.FViewer.FWindow.HandleAllocated then
  begin
    FLastResizeWidth := ClientWidth;
    FLastResizeHeight := ClientHeight;
    FLastResizeBorderStyle := BorderStyle;
    FLastResizeViewerHandle := Project.FViewer.FWindow.Handle;
  end;
{$ENDIF}
{$ENDIF}
  Project.FCadencer.SetEnabled(True);
end;
{ @end $8EE5B8 }

{ @routine $8EED3C TMainForm_FormResize }
procedure TMainForm.FormResize(Sender: TObject);
begin
{$IFDEF FPC}
{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then
    Exit;
{$ENDIF}
{$ENDIF}
  if Assigned(Project) then
  begin
{$IFDEF FPC}
{$IFNDEF LINUX}
    if (HandleAllocated and Windows.IsIconic(Handle)) or (ClientWidth <= 0) or (ClientHeight <= 0) then
      Exit;
{$ENDIF}
{$ENDIF}
    if Assigned(Project.FViewer) and (Project.FViewer.GetViewerMode = vmWindow) then
    begin
{$IFDEF FPC}
{$IFNDEF LINUX}
      if (ClientWidth = FLastResizeWidth) and (ClientHeight = FLastResizeHeight) and
         (BorderStyle = FLastResizeBorderStyle) and
         (Project.FViewer.GetWidth = ClientWidth) and (Project.FViewer.GetHeight = ClientHeight) and
         Assigned(Project.FViewer.FWindow) and Project.FViewer.FWindow.HandleAllocated and
         (Project.FViewer.FWindow.Handle = FLastResizeViewerHandle) and
         Project.FViewer.FWindow.GetIsRenderingContextAvailable then
        Exit;
{$ENDIF}
{$ENDIF}
      Project.FViewer.BeginUpdate;
      Project.FViewer.SetSize(ClientWidth, ClientHeight);
      Project.FViewer.EndUpdate;
{$IFDEF FPC}
{$IFNDEF LINUX}
      FLastResizeWidth := ClientWidth;
      FLastResizeHeight := ClientHeight;
      FLastResizeBorderStyle := BorderStyle;
      if Assigned(Project.FViewer.FWindow) and Project.FViewer.FWindow.HandleAllocated then
        FLastResizeViewerHandle := Project.FViewer.FWindow.Handle
      else
        FLastResizeViewerHandle := 0;
{$ENDIF}
{$ENDIF}
      Project.Resize(Sender);
    end;
{$IFNDEF LINUX}
    UnregisterHotKey(Handle, 101);
    UnregisterHotKey(Handle, 102);
    UnregisterHotKey(Handle, 103);
    RegisterHotKey(Handle, 101, 0, VK_SNAPSHOT);
    RegisterHotKey(Handle, 102, MOD_ALT, VK_SNAPSHOT);
    RegisterHotKey(Handle, 103, MOD_ALT, VK_F4);
{$ENDIF}
  end;
end;
{ @end $8EED3C }

{ @routine $8EEE1C TMainForm_FormDestroy }
procedure TMainForm.FormDestroy(Sender: TObject);
begin
  if @OSWCadencer.vOnCadencerException = @LogCadencerException then
    OSWCadencer.vOnCadencerException := nil;
  if Assigned(Application) and (TMethod(Application.OnException).Data = Pointer(Self)) then
    Application.OnException := nil;
  if Assigned(ApplicationEvents) then
    ApplicationEvents.OnException := nil;
  if Assigned(Project) then
  begin
{$IFDEF FPC}
{$IFNDEF LINUX}
    try
      if Assigned(Project.FCadencer) then
        Project.FCadencer.SetEnabled(False);
    except
    end;
{$ENDIF}
{$ENDIF}
    if Assigned(Timer) then
    begin
{$IFDEF FPC}
{$IFNDEF LINUX}
      try
        Timer.Enabled := False;
        Timer.OnTimer := nil;
        Timer.Free;
      except
      end;
      Timer := nil;
{$ELSE}
      Timer.Enabled := False;
      Timer.OnTimer := nil;
      Timer.Free;
      Timer := nil;
{$ENDIF}
{$ELSE}
      Timer.Enabled := False;
      Timer.OnTimer := nil;
      Timer.Free;
      Timer := nil;
{$ENDIF}
    end;
{$IFDEF FPC}
{$IFNDEF LINUX}
    try
      Project.Destroy;
    except
      on E: Exception do
        eLog('OnException: FormDestroy: %s: %s', [E.ClassName, E.Message]);
    end;
    Project := nil;
{$ELSE}
    Project.Destroy;
    Project := nil;
{$ENDIF}
{$ELSE}
    Project.Destroy;
    Project := nil;
{$ENDIF}
  end;
end;
{ @end $8EEE1C }

{ @routine $8EEE74 TMainForm_FormCreate }
procedure TMainForm.FormCreate(Sender: TObject);
const
  HardwareFileName = 'hardware.info';
  VideoFileName = 'video.info';
var
  HardwareInfoFile, AvailableVersion, VersionResponse, ResourcesFile: AnsiString;
  SaveToGameRoot: Boolean;
  BuildVersion, SocketDataFile, HttpDataFile: AnsiString;
  VersionURL, UpdateURL, UpdateSocket, VersionPrefix: AnsiString;
  HttpTimeout, MaxResponseSize: Integer;
  CheckUpdatesDisabled: Boolean;
  DefaultLocale: TXLocaleTable;
  MessageID, MessageKey, CaptionID, CaptionKey: AnsiString;
  YesID, YesKey, NoID, NoKey, OKID, OKKey, CancelID, CancelKey: AnsiString;
  VersionLoaded, ShowConfig, SelectProfile, FastBoot: Boolean;
{$IFDEF FPC}
{$IFNDEF LINUX}
  NeedConfigModal, CliBorderless: Boolean;
  CheckMode: Byte;
{$ENDIF}
{$ENDIF}
  Parser: TOSWParserEx;
  ConfigResult: Integer;
  Mode: Byte;
  Hardware: TXHardwareInfo;
  Locales: TXLocaleTableList;
begin
{$IFNDEF LINUX}
  VideoForm := nil;
  VideoTimer := nil;
  VideoPlayList := nil;
  Timer := nil;
{$IFDEF FPC}
  FBorderlessFullscreen := False;
  CliBorderless := False;
  FStartedRunMode := False;
  FLastResizeWidth := 0;
  FLastResizeHeight := 0;
  FLastResizeBorderStyle := BorderStyle;
  FLastResizeViewerHandle := 0;
  OnShow := FormShow;
  Caption := 'Cossacks 3';
{$ENDIF}
{$ENDIF}
  Project := nil;
  ConfigResult := mrOk;
  FastBoot := False;

  Parser := TOSWParserEx.Create;
  if Parser.LoadFromFile('cossacks.ini') and (Parser.GetCount > 0) then
  begin
    gLogFileEnabled := Parser.GetSection(0).ReadAsBoolean('LogFileEnabled', gLogFileEnabled);
    gLogFileRoot := Parser.GetSection(0).ReadAsBoolean('LogFileRoot', gLogFileRoot);
    gLogFileName := Parser.GetSection(0).ReadAsString('LogFileName', gLogFileName);
    FHideHelloScreen := Parser.GetSection(0).ReadAsBoolean('HideHelloScreen', False);
    FastBoot := Parser.GetSection(0).ReadAsBoolean('FastBoot.SkipHelloScreen',
      Parser.GetSection(0).ReadAsBoolean('SkipHelloScreen', False));
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    FBorderlessFullscreen := Parser.GetSection(0).ReadAsBoolean('ModernDisplay.BorderlessFullscreen',
      Parser.GetSection(0).ReadAsBoolean('BorderlessFullscreen', False));
    {$ENDIF}
    {$ENDIF}
  end;
  Parser.Free;
  FastBoot := ReadCossacksIniBool('FastBoot', 'SkipHelloScreen', FastBoot);
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  FastBoot := ReadCossacksIniBool('FastBoot', 'Enabled', FastBoot);
  FastBoot := ReadCossacksIniBool('Win64Port', 'SkipHelloScreen', FastBoot);
  FastBoot := ReadCossacksIniBool('Win64Port', 'FastBoot', FastBoot);
  FBorderlessFullscreen := ReadCossacksIniBool('ModernDisplay', 'BorderlessFullscreen', FBorderlessFullscreen);
  FBorderlessFullscreen := ReadCossacksIniBool('Display', 'BorderlessFullscreen', FBorderlessFullscreen);
  FBorderlessFullscreen := ReadCossacksIniBool('Win64Port', 'BorderlessFullscreen', FBorderlessFullscreen);
  if GetPortSettings^.BorderlessFullscreen then
    FBorderlessFullscreen := True;
  {$ENDIF}
  {$ENDIF}
  if GetAppParamExist then
  begin
    gLogFileEnabled := GetAppParamDef('logfileenabled', gLogFileEnabled);
    gLogFileRoot := GetAppParamDef('logfileroot', gLogFileRoot);
    gLogFileName := GetAppParamDef('logfilename', gLogFileName);
    FHideHelloScreen := GetAppParamDef('hidehello', FHideHelloScreen);
    if (GetAppParamCom('fastboot', 1) > 0) or (GetAppParamCom('nosplash', 1) > 0) then
      FastBoot := True;
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    if GetAppParamCom('borderless', 1) > 0 then
    begin
      CliBorderless := True;
      FBorderlessFullscreen := True;
    end;
    {$ENDIF}
    {$ENDIF}
  end;
  {$IFDEF LINUX}FHideHelloScreen := False;{$ENDIF}
  if FastBoot then
    FHideHelloScreen := True;

  OSWCadencer.vOnCadencerException := LogCadencerException;
  Application.OnException := ApplicationEventsException;
  if Assigned(ApplicationEvents) then
    ApplicationEvents.OnException := ApplicationEventsException;

  Parser := TOSWParserEx.Create;
  Parser.LoadFromFile(ProjectFileName);
  if Parser.GetCount = 0 then Parser.AddSection(nil, '', '', '');
  ResourcesFile := Parser.GetSection(0).ReadAsString('Resource.LoadFromFile', '');
  SaveToGameRoot := Parser.GetSection(0).ReadAsBoolean('SaveToGameRoot', False);
  BuildVersion := Trim(Parser.GetSection(0).ReadAsString('BuildVersion', ''));
  SocketDataFile := Trim(Parser.GetSection(0).ReadAsString('SockDataFile', ''));
  HttpDataFile := Trim(Parser.GetSection(0).ReadAsString('HttpDataFile', ''));
  Parser.Free;

  if SaveToGameRoot then HardwareInfoFile := HardwareFileName
  else HardwareInfoFile := OSWGetAppSaveDirectoryPath + HardwareFileName;
  Hardware := TXHardwareInfo.Create;
{$IFNDEF LINUX}
  if not Hardware.OpenGLAvailable then
    ShowMessage('Your video card does not support hardware acceleration. Try to update your video card drivers.');
{$ENDIF}
  VersionLoaded := Hardware.CompareFromFile(HardwareInfoFile);
  ShowConfig := (GetAppParamCom('showconfig', 1) > 0)
    {$IFDEF FPC}{$IFNDEF LINUX}or (GetAppParamCom('config', 1) > 0){$ENDIF}{$ENDIF};
  SelectProfile := (GetAppParamCom('res', 1) > 0) or
    (GetAppParamCom('eng', 1) > 0) or (GetAppParamCom('var', 1) > 0);
{$IFDEF FPC}
{$IFNDEF LINUX}
  NeedConfigModal := ShowConfig;
  if not NeedConfigModal then
  begin
    Parser := TOSWParserEx.Create;
    try
      if not SaveToGameRoot and FileStreamExists(OSWGetAppSaveDirectoryPath + ExtractFileName(ResourcesFile)) then
        Parser.LoadFromFile(OSWGetAppSaveDirectoryPath + ExtractFileName(ResourcesFile))
      else
        Parser.LoadFromFile(ResourcesFile);
      if Parser.GetCount > 0 then
        CheckMode := GetEnumByName(cTXDisplayMode, Parser.GetSection(0).ReadAsString('DisplayMode', ''), Ord(dmFullScreen))
      else
        CheckMode := Ord(dmFullScreen);
      if (not FBorderlessFullscreen) and (TXDisplayMode(CheckMode) = dmUndef) then
        NeedConfigModal := True;
    finally
      Parser.Free;
    end;
  end;
  if NeedConfigModal or SelectProfile then
  begin
    CreateFormConfig;
    if NeedConfigModal and not SelectProfile then
      ConfigResult := FormConfig.ShowModal
    else
    begin
      FormConfig.InitConfigPage;
      FormConfig.SaveChanges;
      ConfigResult := mrOk;
    end;
    ReleaseFormConfig;
    FBorderlessFullscreen := CliBorderless or GetPortSettings^.BorderlessFullscreen;
  end
  else if not VersionLoaded then
  begin
    try
      Hardware.SaveToFile(HardwareInfoFile);
    except
    end;
  end;
{$ELSE}
  if not VersionLoaded or ShowConfig or SelectProfile then
  begin
    CreateFormConfig;
    if not SelectProfile then ConfigResult := FormConfig.ShowModal
    else
    begin
      FormConfig.InitConfigPage;
      FormConfig.SaveChanges;
      ConfigResult := mrOk;
    end;
  end;
{$ENDIF}
{$ELSE}
  if not VersionLoaded or ShowConfig or SelectProfile then
  begin
    CreateFormConfig;
    if not SelectProfile then ConfigResult := FormConfig.ShowModal
    else
    begin
      FormConfig.InitConfigPage;
      FormConfig.SaveChanges;
      ConfigResult := mrOk;
    end;
  end;
{$ENDIF}
  Hardware.Destroy;
  if ConfigResult <> mrOk then
  begin
    ReleaseFormConfig;
    Exit;
  end;

{$IFNDEF LINUX}
  if SysUtils.FileExists('update.bin') then
  begin
    MoveFileEx('update.bin', 'update.exe', MOVEFILE_REPLACE_EXISTING or MOVEFILE_COPY_ALLOWED);
    if not FastBoot then
      OSWCrossPlatform.Sleep(100);
  end;
  if SysUtils.FileExists('update.exe') then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(HttpDataFile);
    if Parser.GetCount > 0 then
    begin
      VersionURL := Trim(Parser.GetSection(0).ReadAsString('verh', ''));
      UpdateURL := Trim(Parser.GetSection(0).ReadAsString('updh', ''));
      UpdateSocket := Trim(Parser.GetSection(0).ReadAsString('sock', ''));
      VersionPrefix := Trim(Parser.GetSection(0).ReadAsString('keyh', VersionPrefix));
      HttpTimeout := Parser.GetSection(0).ReadAsInteger('outh', HttpTimeout);
      MaxResponseSize := Parser.GetSection(0).ReadAsInteger('maxh', MaxResponseSize);
      CheckUpdatesDisabled := Parser.GetSection(0).ReadAsBoolean('dish', CheckUpdatesDisabled);
      if not CheckUpdatesDisabled and (VersionURL <> '') and (BuildVersion <> '') then
      begin
        VersionResponse := WinHTTPGet(VersionURL, HttpTimeout, HttpTimeout, HttpTimeout, MaxResponseSize);
        if (VersionResponse <> '') and ((VersionPrefix = '') or (Pos(VersionPrefix, VersionResponse) = 1)) then
        begin
          if VersionPrefix = '' then AvailableVersion := VersionResponse
          else if Pos(VersionPrefix, VersionResponse) = 1 then
            AvailableVersion := Copy(VersionResponse, Length(VersionPrefix) + 1, Length(VersionResponse));
          if AvailableVersion <> BuildVersion then
          begin
            MessageID := Parser.GetSection(0).ReadAsString('msgid', '');
            MessageKey := Parser.GetSection(0).ReadAsString('msgkey', '');
            CaptionID := Parser.GetSection(0).ReadAsString('capid', '');
            CaptionKey := Parser.GetSection(0).ReadAsString('capkey', '');
            YesID := Parser.GetSection(0).ReadAsString('yesid', '');
            YesKey := Parser.GetSection(0).ReadAsString('yeskey', '');
            NoID := Parser.GetSection(0).ReadAsString('noid', '');
            NoKey := Parser.GetSection(0).ReadAsString('nokey', '');
            OKID := Parser.GetSection(0).ReadAsString('okid', '');
            OKKey := Parser.GetSection(0).ReadAsString('okkey', '');
            CancelID := Parser.GetSection(0).ReadAsString('cancelid', '');
            CancelKey := Parser.GetSection(0).ReadAsString('cancelkey', '');
            DefaultLocale := TXLocaleTable.Create;
            Locales := TXLocaleTableList.Create;
            Locales.FDefaultTable := DefaultLocale;
            Locales.FExpandIncludes := True;
            Parser.Clear;
            if not SaveToGameRoot and FileStreamExists(OSWGetAppSaveDirectoryPath + ExtractFileName(ResourcesFile)) then
              Parser.LoadFromFile(OSWGetAppSaveDirectoryPath + ExtractFileName(ResourcesFile))
            else
              Parser.LoadFromFile(ResourcesFile);
            if Parser.GetCount > 0 then
            begin
              {$IFDEF CPUX86_64}{$IFDEF FPC}
              gIntRegister0 := ScriptObjToHandle(Parser.GetSection(0));
              {$ELSE}
              gIntRegister0 := PtrInt(Parser.GetSection(0));
              {$ENDIF}{$ELSE}
              gIntRegister0 := PtrInt(Parser.GetSection(0));
              {$ENDIF}
              DMScript.EvaluateFile(Parser.GetSection(0).ReadAsString('OnLoadScriptFileName', ''));
              gIntRegister0 := 0;
              DefaultLocale.LoadFromFile(Parser.GetSection(0).ReadAsString('LocaleTableFileName', ''));
              Locales.LoadFromTextFile(Parser.GetSection(0).ReadAsString('LocaleTableListFileName', ''));
            end;
            if EngineMessageDlg(Text(MessageID, MessageKey, DefaultLocale, Locales),
              Text(CaptionID, CaptionKey, DefaultLocale, Locales),
              Text(YesID, YesKey, DefaultLocale, Locales),
              Text(NoID, NoKey, DefaultLocale, Locales),
              Text(OKID, OKKey, DefaultLocale, Locales),
              Text(CancelID, CancelKey, DefaultLocale, Locales), mtConfirmation, [mbYes, mbNo]) = mrYes then
            begin
              Parser.Free;
              DefaultLocale.Free;
              Locales.Free;
              ShellExecute(0, 'open', 'update.exe', nil, nil, SW_SHOWNORMAL);
              Exit;
            end;
            DefaultLocale.Free;
            Locales.Free;
          end;
        end;
      end;
    end;
    Parser.Free;
  end;

  if FastBoot then
    FVideoRunMarker := 1
  else
  begin
    if SaveToGameRoot then FVideoStatusFile := VideoFileName
    else FVideoStatusFile := OSWGetAppSaveDirectoryPath + VideoFileName;
    Parser := TOSWParserEx.Create;
    if SysUtils.FileExists({$IFDEF FPC}{$IFNDEF LINUX}OSWPathToSystemEncoding{$ENDIF}{$ENDIF}(FVideoStatusFile)) then Parser.LoadFromFile(FVideoStatusFile);
    if Parser.GetCount = 0 then Parser.AddSection(nil, '', '', '');
    FVideoRunMarker := Parser.GetSection(0).ReadAsInteger('Run', 0);
    if GetAppParamExist then
      FVideoRunMarker := GetAppParamDef('videorunned', FVideoRunMarker);
    Parser.GetSection(0).WriteAsInteger('Run', 1);
    Parser.SaveToFile(FVideoStatusFile);
    Parser.Free;
  end;
{$ENDIF}
  Color := clBlack;

{$IFNDEF LINUX}
  if FVideoRunMarker = 0 then
  begin
    VideoForm := TForm.Create(Self);
    VideoForm.Visible := False;
    VideoForm.BorderStyle := bsNone;
    VideoForm.FormStyle := fsStayOnTop;
    VideoForm.Width := Screen.Width;
    VideoForm.Height := Screen.Height;
    VideoForm.OnKeyPress := VideoKeyPress;
    VideoForm.OnClick := VideoClick;
    VideoForm.Color := clBlack;
    VideoTimer := TTimer.Create(VideoForm);
    VideoTimer.Interval := 55;
    VideoTimer.OnTimer := VideoTimerTick;
    VideoTimer.Enabled := False;
    VideoPlayList := TXVideoPlayList.Create;
    VideoPlayList.Player.SetOwnerWindow(VideoForm.Handle);
    VideoPlayList.Player.SetSize(VideoForm.ClientWidth, VideoForm.ClientHeight);
    VideoPlayList.OnFinished := VideoFinished;
  end
  else
  begin
    VideoForm := nil;
    VideoTimer := nil;
    VideoPlayList := nil;
  end;
{$ENDIF}

  Parser := TOSWParserEx.Create;
  if not SaveToGameRoot and FileStreamExists(OSWGetAppSaveDirectoryPath + ExtractFileName(ResourcesFile)) then
    Parser.LoadFromFile(OSWGetAppSaveDirectoryPath + ExtractFileName(ResourcesFile))
  else
    Parser.LoadFromFile(ResourcesFile);
  if Parser.GetCount > 0 then Mode := GetEnumByName(cTXDisplayMode, Parser.GetSection(0).ReadAsString('DisplayMode', ''), 3)
  else Mode := 3;
{$IFDEF FPC}
{$IFNDEF LINUX}
  if FBorderlessFullscreen or GetPortSettings^.BorderlessFullscreen then
  begin
    FBorderlessFullscreen := True;
    Mode := Ord(dmWindowFullScreen);
  end;
{$ENDIF}
{$ENDIF}
  InitEngine(TXDisplayMode(Mode));
  Parser.Free;

{$IFDEF LINUX}
  if Assigned(Project) and (Project.FProjectMode <> pmRun) then
    FormPaint(Self);
{$ELSE}
  if VideoPlayList <> nil then
  begin
    VideoPlayList.Free;
    VideoPlayList := nil;
  end;
  if VideoTimer <> nil then
  begin
    VideoTimer.Free;
    VideoTimer := nil;
  end;
  if VideoForm <> nil then
  begin
    VideoForm.Free;
    VideoForm := nil;
  end;
  ReleaseFormConfig;
{$ENDIF}
end;
{ @end $8EEE74 }

{ @routine $8EFFD4 TMainForm_CreateParams }
procedure TMainForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.ExStyle := (Params.ExStyle and not WS_EX_TOOLWINDOW) or WS_EX_APPWINDOW;
end;
{ @end $8EFFD4 }

{$IFDEF FPC}
{$IFNDEF LINUX}
{ The LCL creates the form owned by its hidden application window and drops
  the WS_EX_APPWINDOW that CreateParams asks for. An owned window without
  WS_EX_APPWINDOW has no taskbar button of its own, so minimizing it left a
  small title bar above the taskbar instead of going to the taskbar. Make the
  main window an unowned application window every time its handle is made. }
procedure TMainForm.CreateWnd;
begin
  inherited CreateWnd;
  SetWindowLongPtr(Handle, GWL_HWNDPARENT, 0);
  SetWindowLongPtr(Handle, GWL_EXSTYLE,
    (GetWindowLongPtr(Handle, GWL_EXSTYLE) and not WS_EX_TOOLWINDOW) or WS_EX_APPWINDOW);
end;
{$ENDIF}
{$ENDIF}

{ @routine $8EFFF0 TMainForm_FormCloseQuery }
procedure TMainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Assigned(Timer) then
  begin
    Timer.Enabled := False;
    Timer.OnTimer := nil;
  end;
{$IFDEF FPC}
{$IFNDEF LINUX}
  if Assigned(Project) then
  begin
    try
      if Assigned(Project.FCadencer) then
        Project.FCadencer.SetEnabled(False);
    except
    end;
  end;
{$ENDIF}
{$ENDIF}
  CanClose := True;
end;
{ @end $8EFFF0 }

{ @routine $8F001C TMainForm_MouseDown }
procedure TMainForm.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(Project) and Assigned(Project.GetScene.CurrentBuffer) then
    Project.MouseDown(Sender, Button, Shift, X, Y);
end;
{ @end $8F001C }

{ @routine $8F0068 TMainForm_MouseMove }
procedure TMainForm.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(Project) and Assigned(Project.GetScene.CurrentBuffer) then
    Project.MouseMove(Sender, Shift, X, Y);
end;
{ @end $8F0068 }

{ @routine $8F00B0 TMainForm_MouseUp }
procedure TMainForm.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(Project) and Assigned(Project.GetScene.CurrentBuffer) then
    Project.MouseUp(Sender, Button, Shift, X, Y);
end;
{ @end $8F00B0 }

{ @routine $8F00FC TMainForm_MouseWheel }
procedure TMainForm.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  if Assigned(Project) and Assigned(Project.GetScene.CurrentBuffer) then
    Project.MouseWheel(Sender, Shift, WheelDelta, MousePos, Handled);
end;
{ @end $8F00FC }

{ @routine $8F0150 TMainForm_MouseWheelUp }
procedure TMainForm.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if Assigned(Project) then
    Project.MouseWheelUp(Sender, Shift, MousePos, Handled);
end;
{ @end $8F0150 }

{ @routine $8F0188 TMainForm_MouseWheelDown }
procedure TMainForm.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if Assigned(Project) then
    Project.MouseWheelDown(Sender, Shift, MousePos, Handled);
end;
{ @end $8F0188 }

{ @routine $8F01C0 TMainForm_KeyDown }
procedure TMainForm.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Assigned(Project) then
    Project.KeyDown(Sender, Key, Shift);
end;
{ @end $8F01C0 }

{ @routine $8F01E0 TMainForm_KeyUp }
procedure TMainForm.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Assigned(Project) then
    Project.KeyUp(Sender, Key, Shift);
end;
{ @end $8F01E0 }

{ @routine $8F0200 TMainForm_KeyPress }
procedure TMainForm.KeyPress(Sender: TObject; var Key: Char);
begin
  if Assigned(Project) then
    Project.KeyPress(Sender, Key);
end;
{ @end $8F0200 }

{ @routine $8F0214 TMainForm_FormPaint }
procedure TMainForm.FormPaint(Sender: TObject);
const
  StartScriptOption = 'startscript';
  StartThreadOption = 'startthread';
var
  Settings: TOSWParserEx;
begin
  if Assigned(Project) and Assigned(Project.FViewer) and (Project.GetRender <> nil) and
    (Project.GetScene <> nil) and
    {$IFDEF FPC}
      {$IFDEF LINUX}(Project.FProjectMode <> pmRun)
      {$ELSE}(not FStartedRunMode) and Showing and (Project.FProjectMode <> pmRun)
      {$ENDIF}
    {$ELSE}(Project.GetScene.CurrentBuffer = nil)
    {$ENDIF} then
  begin
    {$IFDEF FPC}{$IFNDEF LINUX}FStartedRunMode := True;{$ENDIF}{$ENDIF}
    if Project.FViewer.GetViewerMode = vmWindow then OnPaint := nil;
    Project.FViewer.FFullScreenViewer.FOnPaint := nil;
    Project.FViewer.FFullScreenViewer.FSuppressRendering := False;
    try
      Project.FViewer.Render(Project.RenderTree.FProgressBar);
      {$IFDEF FPC}
      if GetAppParamExist then
        Project.FStartMapFile := GetAppParamDef('startmapfile', Project.FStartMapFile);
      // Apply any startup NewMap() queued by init.script while still in pmNone
      // so Project.SetMode(pmRun) runs DoCreate + InitMap once instead of twice.
      if Project.FResetMapNeeded and
         ((Project.FStartMapFile = '') or (not FileStreamExists(Project.FStartMapFile))) and
         (not Project.FRegenerateMapNeeded) then
        Project.NewGameMap(Project.FResetMapWidth, Project.FResetMapHeight,
          Byte(Project.FResetMapSurface), 0);
      Project.SetMode(pmRun);
      {$ELSE}
      Project.SetMode(pmRun);
      if GetAppParamExist then
        Project.FStartMapFile := GetAppParamDef('startmapfile', Project.FStartMapFile);
      {$ENDIF}
      if (Project.FStartMapFile <> '') and FileStreamExists(Project.FStartMapFile) then
        Project.LoadFromFileGameMap(Project.FStartMapFile, '', False)
      else if Project.FRegenerateMapNeeded then
        Project.GenerateGameMap(False);
      if GetAppParamExist then
      begin
        if GetAppParamCom(StartScriptOption, 1) > 0 then
          Project.EvaluateScript(GetAppParamDef(StartScriptOption, ''));
        if GetAppParamCom(StartThreadOption, 1) > 0 then
          Project.EvaluateThread(GetAppParamDef(StartThreadOption, ''));
      end;
{$IFNDEF LINUX}
      if FVideoRunMarker = 0 then
      begin
        Settings := TOSWParserEx.Create;
        if FileExists({$IFDEF FPC}{$IFNDEF LINUX}OSWPathToSystemEncoding{$ENDIF}{$ENDIF}(FVideoStatusFile)) then Settings.LoadFromFile(FVideoStatusFile);
        if Settings.GetCount = 0 then Settings.AddSection(nil, '', '', '');
        Settings.GetSection(0).WriteAsInteger('Run', 0);
        Settings.SaveToFile(FVideoStatusFile);
        Settings.Free;
      end;
{$ENDIF}
      if Timer = nil then
      begin
        Timer := TTimer.Create(Self);
        Timer.Interval := 1000;
        Timer.OnTimer := OnFrameTimer;
        Timer.Enabled := True;
      end;
      if Project.FViewer.GetViewerMode = vmFullScreen then
      begin
        ShowWindow(Project.FViewer.FFullScreenViewer.GetHandle, SW_RESTORE);
        ShowWindow(Project.FViewer.FFullScreenViewer.GetHandle, SW_MAXIMIZE);
      end;
    except
      on E: Exception do
      begin
        eLog('OnException: FormPaint: %s: %s', [E.ClassName, E.Message]);
        if Assigned(Project) then
          Project.UnlockUpdating;
      end;
    end;
  end;
end;
{ @end $8F0214 }

{ @routine $8F0548 TMainForm_WMSysCommand }
{$IFDEF FPC}
procedure TMainForm.WMSysCommand(var Message: TLMSysCommand);
begin
  case Message.CmdType and $FFF0 of
    SC_SCREENSAVE, SC_MONITORPOWER:
      Message.Result := 0;
  else
    // Let LCL win32callback.inc + DefWindowProc handle SC_MINIMIZE / SC_RESTORE
    // once; calling ShowWindow(SW_RESTORE) here in addition to DefWindowProc
    // double-restored maximized windows down to 1280x768.
    DefaultHandler(Message);
  end;
end;
{$ELSE}
procedure TMainForm.WMSysCommand(var Message: TWMSysCommand);
begin
  case Message.CmdType and $FFF0 of
    SC_SCREENSAVE, SC_MONITORPOWER:
      Message.Result := 0;
    SC_MINIMIZE:
      begin
        ShowWindow(Handle, SW_MINIMIZE);
        Message.Result := 0;
      end;
    SC_RESTORE:
      begin
        ShowWindow(Handle, SW_RESTORE);
        Message.Result := 0;
      end;
  else
    inherited;
  end;
end;
{$ENDIF}
{ @end $8F0548 }

{$IFNDEF LINUX}
{ @routine $8F05B0 TMainForm_WMHotKey }
procedure TMainForm.WMHotKey(var Message: TWMHotKey);
var
  Key: Word;
begin
  Message.Result := 0;
  if Assigned(Project) and (Project.FProjectMode = pmRun) and Project.FCadencer.Enabled then
  begin
    if (Message.HotKey >= 101) and (Message.HotKey <= 102) then
    begin
      Key := VK_SNAPSHOT;
      Project.KeyDown(Self, Key, KeyboardStateToShiftState);
    end
    else if Message.HotKey = 103 then
    begin
      Key := VK_F4;
      Project.KeyDown(Self, Key, KeyboardStateToShiftState);
    end;
  end
  else
    DefaultHandler(Message);
end;
{ @end $8F05B0 }
{$ENDIF}

{ @routine $8F0630 TMainForm_CNChar }
{$IFDEF FPC}
procedure TMainForm.CNChar(var Message: TLMKey);
{$ELSE}
procedure TMainForm.CNChar(var Message: TWMChar);
{$ENDIF}
begin
  if Assigned(Project) and (Project.FProjectMode = pmRun) and Project.FCadencer.Enabled then
    Message.Result := 1
  else
    inherited;
end;
{ @end $8F0630 }

{ @routine $8F0658 TMainForm_CNKeyDown }
{$IFDEF FPC}
procedure TMainForm.CNKeyDown(var Message: TLMKey);
{$ELSE}
procedure TMainForm.CNKeyDown(var Message: TWMKeyDown);
{$ENDIF}
begin
  if Assigned(Project) and (Project.FProjectMode = pmRun) and Project.FCadencer.Enabled then
  begin
    {$IFDEF FPC}{$IFNDEF LINUX}
    Message.Result := 1;
    {$ENDIF}{$ENDIF}
    Project.KeyDown(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData));
  end
  else
    inherited;
end;
{ @end $8F0658 }

{ @routine $8F069C TMainForm_CNKeyUp }
{$IFDEF FPC}
procedure TMainForm.CNKeyUp(var Message: TLMKey);
{$ELSE}
procedure TMainForm.CNKeyUp(var Message: TWMKeyUp);
{$ENDIF}
begin
  if Assigned(Project) and (Project.FProjectMode = pmRun) and Project.FCadencer.Enabled then
  begin
    {$IFDEF FPC}{$IFNDEF LINUX}
    Message.Result := 1;
    {$ENDIF}{$ENDIF}
    Project.KeyUp(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData));
  end
  else
    inherited;
end;
{ @end $8F069C }

{ @routine $8F06E0 TMainForm_CNSysChar }
{$IFDEF FPC}
procedure TMainForm.CNSysChar(var Message: TLMKey);
{$ELSE}
procedure TMainForm.CNSysChar(var Message: TWMSysChar);
{$ENDIF}
begin
  if Assigned(Project) and (Project.FProjectMode = pmRun) and Project.FCadencer.Enabled then
    Message.Result := 1
  else
    {$IFDEF FPC}DefaultHandler(Message);{$ELSE}inherited;{$ENDIF}
end;
{ @end $8F06E0 }

{ @routine $8F0708 TMainForm_CNSysKeyDown }
{$IFDEF FPC}
procedure TMainForm.CNSysKeyDown(var Message: TLMKey);
{$ELSE}
procedure TMainForm.CNSysKeyDown(var Message: TWMSysKeyDown);
{$ENDIF}
begin
  if Assigned(Project) and (Project.FProjectMode = pmRun) and Project.FCadencer.Enabled then
  begin
    Message.Result := 1;
    Project.KeyDown(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData));
    Exit;
  end;
  inherited;
end;
{ @end $8F0708 }

{ @routine $8F0758 TMainForm_CNSysKeyUp }
{$IFDEF FPC}
procedure TMainForm.CNSysKeyUp(var Message: TLMKey);
{$ELSE}
procedure TMainForm.CNSysKeyUp(var Message: TWMSysKeyUp);
{$ENDIF}
begin
  if Assigned(Project) and (Project.FProjectMode = pmRun) and Project.FCadencer.Enabled then
  begin
    Message.Result := 1;
    Project.KeyUp(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData));
    Exit;
  end;
  {$IFDEF FPC}inherited;{$ELSE}DefaultHandler(Message);{$ENDIF}
end;
{ @end $8F0758 }

{ @routine $8F07A8 TMainForm_IsShortCut }
{$IFDEF FPC}
function TMainForm.IsShortCut(var Message: TLMKey): Boolean;
{$ELSE}
function TMainForm.IsShortCut(var Message: TWMKey): Boolean;
{$ENDIF}
begin
  Result := inherited IsShortCut(Message);
end;
{ @end $8F07A8 }

{ @routine $8F07B0 TMainForm_RegisterHotKeys }
procedure TMainForm.RegisterHotKeys;
begin
  UnregisterHotKeys;
{$IFNDEF LINUX}
  RegisterHotKey(Handle, 101, 0, VK_SNAPSHOT);
  RegisterHotKey(Handle, 102, MOD_ALT, VK_SNAPSHOT);
{$ENDIF}
end;
{ @end $8F07B0 }

{ @routine $8F07E4 TMainForm_UnregisterHotKeys }
procedure TMainForm.UnregisterHotKeys;
begin
{$IFNDEF LINUX}
  {$IFDEF FPC}
  if not HandleAllocated then
    Exit;
  {$ENDIF}
  UnregisterHotKey(Handle, 101);
  UnregisterHotKey(Handle, 102);
  {$IFDEF FPC}
  UnregisterHotKey(Handle, 103);
  {$ENDIF}
{$ENDIF}
end;
{ @end $8F07E4 }

{ @routine $8F0808 TMainForm_Create }
constructor TMainForm.Create(AOwner: TComponent);
begin
{$IFNDEF LINUX}
  if GetAppParamCom('nodpi', 1) <= 0 then
  begin
    IsPerMonitorDpiAware(True);
    IsSystemDpiAware(True);
  end;
{$ENDIF}
  inherited Create(AOwner);
  RegisterHotKeys;
end;
{ @end $8F0808 }

{ @routine $8F0858 TMainForm_Destroy }
destructor TMainForm.Destroy;
begin
{$IFDEF FPC}
{$IFNDEF LINUX}
  try
    UnregisterHotKeys;
  except
  end;
  try
    inherited Destroy;
  except
    on E: Exception do
      eLog('OnException: TMainForm.Destroy: %s: %s', [E.ClassName, E.Message]);
  end;
{$ELSE}
  inherited Destroy;
{$ENDIF}
{$ELSE}
  {$IFNDEF LINUX}UnregisterHotKeys;{$ENDIF}
  inherited Destroy;
{$ENDIF}
end;
{ @end $8F0858 }

{$IFDEF FPC}
{$IFNDEF LINUX}
{ LCL queues Application OnActivate/OnDeactivate (QueueAsyncCall from
  WM_ACTIVATEAPP), so they may run after the activation state has already
  flipped back. Acting on such a stale Deactivate in fullscreen minimizes the
  window and restores the desktop mode, which re-triggers activation and makes
  the window flash on and off when switching window -> fullscreen. }
function AppOwnsForegroundWindow: Boolean;
var
  Wnd: HWND;
  Pid: DWORD;
begin
  Wnd := GetForegroundWindow;
  Pid := 0;
  if Wnd <> 0 then
    GetWindowThreadProcessId(Wnd, @Pid);
  Result := (Wnd <> 0) and (Pid = GetCurrentProcessId);
end;
{$ENDIF}
{$ENDIF}

{ @routine $8F0884 TMainForm_ApplicationEventsActivate }
procedure TMainForm.ApplicationEventsActivate(Sender: TObject);
begin
{$IFDEF FPC}
{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then
    Exit;
  if not AppOwnsForegroundWindow then
    Exit;
{$ENDIF}
{$ENDIF}
  if Assigned(Project) and Assigned(Project.FViewer) and (Project.FProjectMode = pmRun)
    {$IFNDEF LINUX}and (VideoForm = nil){$ENDIF} and not ChangingActivation then
  begin
    ChangingActivation := True;
    if Project.FViewer.GetViewerMode = vmFullScreen then
      Project.FViewer.FFullScreenViewer.SetScreenMode(FullScreenModeIndex);
    if Project.FCadencer.Enabled then Project.DoClipCursor(Project.FClipCursor);
    Project.DoOnActivate;
    ChangingActivation := False;
    RegisterHotKeys;
  end;
end;
{ @end $8F0884 }

{ @routine $8F0918 TMainForm_ApplicationEventsDeactivate }
procedure TMainForm.ApplicationEventsDeactivate(Sender: TObject);
begin
{$IFDEF FPC}
{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then
    Exit;
  if AppOwnsForegroundWindow then
    Exit;
{$ENDIF}
{$ENDIF}
  if Assigned(Project) and Assigned(Project.FViewer) and (Project.FProjectMode = pmRun)
    {$IFNDEF LINUX}and (VideoForm = nil){$ENDIF} and not ChangingActivation then
  begin
    ChangingActivation := True;
    if (Project.FRecordManager.FMode = lmNone) and not Project.FRecordManager.GetPublicSrvMode then
      Project.DoOnDeactivate
    else
      Project.DoClipCursor(False);
    if Project.FViewer.GetViewerMode = vmFullScreen then
    begin
      FullScreenModeIndex := Project.FViewer.FFullScreenViewer.FVideoModeIndex;
      if Project.FViewer.FFullScreenViewer.FDisplayModeChanged then
        Project.FViewer.FFullScreenViewer.RestoreDefaultScreenMode;
      ShowWindow(Handle, SW_MINIMIZE);
      Width := 0;
      Height := 0;
    end;
    ChangingActivation := False;
    {$IFNDEF LINUX}UnregisterHotKeys;{$ENDIF}
  end;
end;
{ @end $8F0918 }

{$IFNDEF LINUX}
{ @routine $8F0A08 TMainForm_VideoFinished }
procedure TMainForm.VideoFinished(Sender: TObject);
begin
  if Assigned(VideoForm) then VideoForm.Close;
end;
{ @end $8F0A08 }

{ @routine $8F0A1C TMainForm_VideoTimerTick }
procedure TMainForm.VideoTimerTick(Sender: TObject);
var
  Times: TProgressTimes;
begin
  if Assigned(VideoPlayList) then
  begin
    Times.DeltaTime := 55;
    Times.NewTime := 0;
    VideoPlayList.DoProgress(Times);
  end;
end;
{ @end $8F0A1C }

{ @routine $8F0A50 TMainForm_VideoKeyPress }
procedure TMainForm.VideoKeyPress(Sender: TObject; var Key: Char);
begin
  if Assigned(VideoPlayList) then VideoPlayList.Skip;
end;
{ @end $8F0A50 }

{ @routine $8F0A64 TMainForm_VideoClick }
procedure TMainForm.VideoClick(Sender: TObject);
begin
  if Assigned(VideoPlayList) then VideoPlayList.Skip;
end;
{ @end $8F0A64 }
{$ENDIF}

{ @routine $8F0A78 TMainForm_OnFrameTimer }
procedure TMainForm.OnFrameTimer(Sender: TObject);
begin
{$IFDEF FPC}
{$IFNDEF LINUX}
  if IsLiveModReloadInProgress then
    Exit;
{$ENDIF}
{$ENDIF}
  if Assigned(Project) then
  begin
    Project.CalcPerformanceLAN;
    Project.FViewer.ResetPerformanceMonitor;
  end;
end;
{ @end $8F0A78 }

procedure TMainForm.ApplicationEventsException(Sender: TObject; E: Exception);
var
  SenderName: AnsiString;
begin
  if Assigned(Sender) then
    SenderName := Sender.ClassName
  else
    SenderName := 'Application';
  if Assigned(E) then
    eLog('OnException [%s]: %s: %s', [SenderName, E.ClassName, E.Message])
  else
    eLog('OnException [%s]: <nil exception>', [SenderName]);
  if Assigned(Project) then
    Project.UnlockUpdating;
end;

{$IFDEF FPC}
{$IFNDEF LINUX}
procedure TMainForm.FormShow(Sender: TObject);
begin
  if HandleAllocated then
  begin
    LiveModRegisterMainWindow(Handle);
    if not IsIconic(Handle) then
    begin
      ShowWindow(Handle, SW_SHOW);
      SetWindowPos(Handle, HWND_TOP, 0, 0, 0, 0, SWP_NOMOVE or SWP_NOSIZE or SWP_SHOWWINDOW);
      Windows.SetForegroundWindow(Handle);
    end;
  end;
  if (not FStartedRunMode) and Assigned(Project) and (Project.FProjectMode <> pmRun) and HandleAllocated then
    PostMessage(Handle, WM_START_ENGINE, 0, 0);
end;

procedure TMainForm.WMStartEngine(var Message: TLMessage);
begin
  Message.Result := 0;
  if IsLiveModReloadInProgress then
    Exit;
  if (not FStartedRunMode) and Assigned(Project) and (Project.FProjectMode <> pmRun) then
    FormPaint(Self);
end;

procedure TMainForm.ApplyProjectWindowTitle;
var
  WideTitle: WideString;
begin
  if (Project = nil) or (Project.Resources = nil) then
    Exit;

  Application.Title := Project.Resources.FLocaleTable.GetValueByKey('CORE.APP.TITLE');
  if Application.Title = '' then
  begin
    Application.Title := Application.ExeName;
    if Project.Resources.FWideTable.GetValueByKey('CORE.APP.TITLE') <> '' then
      SetWindowTextW(Handle, PWideChar(Project.Resources.FWideTable.GetValueByKey('CORE.APP.TITLE')));
  end;

  WideTitle := Project.Resources.FWideTable.GetValueByKey('CORE.APP.TITLE');
  if WideTitle <> '' then
  begin
    Caption := UTF8Encode(WideTitle);
    Application.Title := Caption;
    if HandleAllocated then
      SetWindowTextW(Handle, PWideChar(WideTitle));
  end
  else if (Application.Title <> '') and (Application.Title <> Application.ExeName) then
  begin
    Caption := Application.Title;
    if HandleAllocated then
      SetWindowTextW(Handle, PWideChar(WideString(Application.Title)));
  end
  else
  begin
    Caption := 'Cossacks 3';
    Application.Title := 'Cossacks 3';
    if HandleAllocated then
      SetWindowTextW(Handle, PWideChar(WideString('Cossacks 3')));
  end;
end;

procedure TMainForm.ConfigureProjectViewer(UseFullScreen: Boolean);
begin
  if (Project = nil) or (Project.FViewer = nil) then
    Exit;

  if not UseFullScreen then
  begin
    Project.FViewer.SetViewerMode(vmWindow);
    FullScreenModeIndex := Project.FViewer.FFullScreenViewer.FVideoModeIndex;
  end
  else
  begin
    Project.FViewer.SetViewerMode(vmFullScreen);
    FullScreenModeIndex := Project.FViewer.FFullScreenViewer.FVideoModeIndex;
    if GetPortSettings^.RefreshRateHz > 0 then
    begin
      ReadVideoModes;
      if (FullScreenModeIndex >= 0) and (FullScreenModeIndex < vNumberVideoModes) then
        FullScreenModeIndex := GetIndexFromResolution(
          vVideoModes[FullScreenModeIndex].Width,
          vVideoModes[FullScreenModeIndex].Height,
          32,
          GetPortSettings^.RefreshRateHz)
      else
        FullScreenModeIndex := GetIndexFromResolution(
          Screen.Width, Screen.Height, 32, GetPortSettings^.RefreshRateHz);
    end;
    Project.FViewer.FFullScreenViewer.SetScreenMode(FullScreenModeIndex);
  end;

  Project.FViewer.BeginUpdate;
  with Project.FViewer do
  begin
    FFullScreenViewer.FOnPaint := FormPaint;
    SetLeft(0);
  end;
  Project.FViewer.SetTop(0);
  Project.FViewer.GetBuffer.FogEnvironment.SetFogStart(25);
  Project.FViewer.GetBuffer.FogEnvironment.SetFogEnd(50);
  Project.FViewer.GetBuffer.FogEnvironment.SetFogDistance(fdEyeRadial);
  Project.FViewer.GetBuffer.SetBackgroundColor(0);
  Project.FViewer.GetBuffer.AmbientColor.SetColorVector(clrWhite);
  Project.FViewer.GetBuffer.SetFogEnable(True);
  Project.FViewer.GetBuffer.SetShadeModel(smSmooth);
  if Project.FViewer.GetViewerMode = vmWindow then
    Project.FViewer.SetRefreshRate(0);
  if not (roTwoSideLighting in Project.FViewer.GetBuffer.ContextOptions) then
    Project.FViewer.GetBuffer.SetContextOptions(Project.FViewer.GetBuffer.ContextOptions + [roTwoSideLighting]);
  if Project.FViewer.GetViewerMode = vmWindow then
  begin
    Project.FViewer.SetAlign(alClient);
    Project.FViewer.SetSize(ClientWidth, ClientHeight);
  end;
  Project.FViewer.SetOnMouseUp(MouseUp);
  Project.FViewer.SetOnMouseDown(MouseDown);
  Project.FViewer.SetOnMouseMove(MouseMove);
  Project.FViewer.SetOnMouseWheel(MouseWheel);
  Project.FViewer.FFullScreenViewer.SetScreenDepth(sd32bits);
  Project.FViewer.EndUpdate;

  if (Project.FViewer.GetViewerMode = vmWindow) and (ClientWidth > 0) and (ClientHeight > 0) and
     Assigned(Project.FViewer.FWindow) and Project.FViewer.FWindow.HandleAllocated then
  begin
    FLastResizeWidth := ClientWidth;
    FLastResizeHeight := ClientHeight;
    FLastResizeBorderStyle := BorderStyle;
    FLastResizeViewerHandle := Project.FViewer.FWindow.Handle;
  end;
end;

procedure TMainForm.PaintReloadSplash(const StatusText: AnsiString);
var
  DC: HDC;
  R: TRect;
  BgBrush: HBRUSH;
  OldBkMode: Integer;
  OldColor: COLORREF;
  WideMsg: WideString;
begin
  if (not HandleAllocated) or (ClientWidth <= 0) or (ClientHeight <= 0) then
    Exit;

  DC := GetDC(Handle);
  if DC = 0 then
    Exit;
  try
    R.Left := 0;
    R.Top := 0;
    R.Right := ClientWidth;
    R.Bottom := ClientHeight;
    BgBrush := CreateSolidBrush(RGB(20, 16, 12));
    try
      FillRect(DC, R, BgBrush);
    finally
      DeleteObject(BgBrush);
    end;
    OldBkMode := SetBkMode(DC, TRANSPARENT);
    OldColor := SetTextColor(DC, RGB(229, 206, 158));
    try
      WideMsg := UTF8Decode(StatusText);
      DrawTextW(DC, PWideChar(WideMsg), Length(WideMsg), R,
        DT_CENTER or DT_VCENTER or DT_SINGLELINE or DT_NOPREFIX);
    finally
      SetTextColor(DC, OldColor);
      SetBkMode(DC, OldBkMode);
    end;
  finally
    ReleaseDC(Handle, DC);
  end;
end;

procedure ResetScriptMiscRegistersForReload;
var
  I: Integer;
begin
  gIntRegister0 := 0;
  gIntRegister1 := 0;
  gIntRegister2 := 0;
  gIntRegister3 := 0;
  gIntRegister4 := 0;
  gIntRegister5 := 0;
  gIntRegister6 := 0;
  gIntRegister7 := 0;
  gBoolRegister0 := False;
  gBoolRegister1 := False;
  gBoolRegister2 := False;
  gBoolRegister3 := False;
  gBoolRegister4 := False;
  gBoolRegister5 := False;
  gBoolRegister6 := False;
  gBoolRegister7 := False;
  gFloatRegister0 := 0;
  gFloatRegister1 := 0;
  gFloatRegister2 := 0;
  gFloatRegister3 := 0;
  gFloatRegister4 := 0;
  gFloatRegister5 := 0;
  gFloatRegister6 := 0;
  gFloatRegister7 := 0;
  gStringRegister0 := '';
  gStringRegister1 := '';
  gStringRegister2 := '';
  gStringRegister3 := '';
  gStringRegister4 := '';
  gStringRegister5 := '';
  gStringRegister6 := '';
  gStringRegister7 := '';
  gIntStateMachineResult := 0;
  for I := Low(gWideStrings) to High(gWideStrings) do
    gWideStrings[I] := '';
  MiscBmpCacheClear;
end;

procedure TMainForm.WMOc3ReloadMods(var Message: TLMessage);
var
  WasFullScreen: Boolean;
  CreateMode: TXViewerMode;
  LastStage: AnsiString;
  procedure SetReloadStage(const StageMsg: AnsiString);
  begin
    LastStage := StageMsg;
    OutputDebugStringA(PAnsiChar('OC3_RELOAD: ' + StageMsg));
    Caption := 'Cossacks 3 - ' + StageMsg;
    if HandleAllocated then
      SetWindowTextW(Handle, PWideChar(WideString('Cossacks 3 - ' + StageMsg)));
    PaintReloadSplash(StageMsg);
    Application.ProcessMessages;
  end;
begin
  Message.Result := 0;
  LastStage := '[0/7]';
  LiveModCancelReloadRequest;

  if IsLiveModReloadInProgress then
    Exit;
  if not LiveModCanReloadNow then
    Exit;

  LiveModSetReloadInProgress(True);
  try
    try
      if GetPortSettings^.BorderlessFullscreen then
        FBorderlessFullscreen := True;
      WasFullScreen := (not FBorderlessFullscreen) and Assigned(Project) and
        Assigned(Project.FViewer) and (Project.FViewer.GetViewerMode = vmFullScreen);

      if Assigned(Timer) then
        Timer.Enabled := False;
      OnPaint := nil;

      SetReloadStage('Reloading mods [1/7]: stopping engine...');
      if ActiveDropDownComboBox <> nil then
        ActiveDropDownComboBox.CloseUp;
      if Assigned(Project) then
      begin
        if Assigned(Project.FCadencer) then
          Project.FCadencer.SetEnabled(False);
        if Assigned(Project.FSoundManager) and Assigned(Project.FSoundManager.GetActiveManager) then
          Project.FSoundManager.GetActiveManager.StopAllSources;
        Project.WaitForPathDataThread;
      end;

      SetNativeSettingsManualOpen(False);
      UpdateNativeSettingsInjector(nil);

      SteamCallbacksResetForReload;

      SetReloadStage('Reloading mods [2/7]: freeing old project...');
      { Cleanly destroy old TXProject (frees GL context, FViewer, FRenderer, FMap,
        Resources, FSoundManager, etc. and clears gProject) }
      FreeAndNil(Project);
      gProject := nil;

      { Reset all unit-level GUI singletons, hitmask cache, instance pools,
        keyboard state, and resize dedup trackers so no stale state survives }
      ResetGuiGlobalStateForReload;
      TOSWKeyboard.ClearKeys;
      vLastKeyPress := #0;
      vLastWheelDelta := 0;
      FLastResizeWidth := 0;
      FLastResizeHeight := 0;
      FLastResizeViewerHandle := 0;

      SetReloadStage('Reloading mods [3/7]: resetting scripts...');
      { Cleanly release the global DMScript singleton (TXDMScript.Destroy already
        handles CleanFramework(False), FFramework, FParserRoot, and global tables
        in the exact safe order without double-freeing symbols). }
      if IsDMScriptInitialized then
        ReleaseDMScript;
      ResetScriptMiscRegistersForReload;

      SetReloadStage('Reloading mods [4/7]: reloading VFS & mods.ini...');
      { Apply pending mod states, save mods.ini, flush RAM/GPU/JIT/handle/hook caches,
        reload VFS, and reconcile Steam Workshop entries }
      LiveModApplyPendingAndReloadVFS;

      SetReloadStage('Reloading mods [5/7]: loading project & scripts...');
      { Recreate TXProject using the exact cold-boot sequence (while IsLiveModReloadInProgress
        is True, XDMScript pumps Application.ProcessMessages every 35-40 ms) }
      if WasFullScreen then
        CreateMode := vmNone
      else
        CreateMode := vmWindow;
      Project := TXProject.CreateInitialized(MainForm, ProjectFileName,
        CreateMode, MainForm.Handle, Self);
      Project.FCadencer.SetEnabled(False);

      SetReloadStage('Reloading mods [6/7]: configuring viewer...');
      { Re-verify mod states after LoadFromFileProject / resource.script in case
        SteamPrepareWorkshop touched FMods }
      LiveModReconcileAfterProjectLoad;

      ApplyProjectWindowTitle;

      { Restore window visibility, borderless geometry, activation callbacks, and
        viewer bindings matching cold-boot InitEngine before entering pmRun }
      Visible := True;
      if (not WasFullScreen) and
         (FBorderlessFullscreen or (Project.Resources.FDisplayMode = dmWindowFullScreen)) then
      begin
        if not XDisplayModern.ApplyBorderlessFullscreen(Handle, -1) then
          SetBounds(0, 0, GetSystemMetrics(SM_CXSCREEN), GetSystemMetrics(SM_CYSCREEN));
      end;

      ChangingActivation := False;
      if Assigned(ApplicationEvents) then
      begin
        ApplicationEvents.OnActivate := ApplicationEventsActivate;
        ApplicationEvents.OnDeactivate := ApplicationEventsDeactivate;
      end;

      ConfigureProjectViewer(WasFullScreen);
      OnCloseQuery := FormCloseQuery;
      OnResize := FormResize;
      if HandleAllocated then
        LiveModRegisterMainWindow(Handle);
      RegisterHotKeys;

      { Clear any key/modifier transitions missed during the reload }
      TOSWKeyboard.ClearKeys;
      vLastKeyPress := #0;
      vLastWheelDelta := 0;

      { Leave reload mode BEFORE FormPaint -> Project.SetMode(pmRun) so DoCreate,
        DoInitialize, OnResize, and _gui_InvokeMouseMove execute identically to cold boot }
      LiveModSetReloadInProgress(False);

      OutputDebugStringA('OC3_RELOAD: [7/7] starting pmRun via FormPaint');
      FStartedRunMode := False;
      if not WasFullScreen then
        OnPaint := FormPaint;
      FormPaint(Self);

      if Assigned(Project) and (Project.FProjectMode <> pmRun) and HandleAllocated then
      begin
        OnPaint := FormPaint;
        PostMessage(Handle, WM_START_ENGINE, 0, 0);
      end;

      if Assigned(Project) and Assigned(Project.FCadencer) then
        Project.FCadencer.SetEnabled(True);
      if Assigned(Timer) then
        Timer.Enabled := True;

      if (not WasFullScreen) and Visible and HandleAllocated and (not Windows.IsIconic(Handle)) then
      begin
        BringToFront;
        SetFocus;
      end
      else if WasFullScreen and Assigned(Project) and Assigned(Project.FViewer) and
              (Project.FViewer.GetViewerMode = vmFullScreen) and
              (Project.FViewer.FFullScreenViewer.GetHandle <> 0) then
      begin
        Windows.SetForegroundWindow(Project.FViewer.FFullScreenViewer.GetHandle);
        Windows.SetFocus(Project.FViewer.FFullScreenViewer.GetHandle);
      end;

      TOSWKeyboard.ClearKeys;
      vLastKeyPress := #0;
      vLastWheelDelta := 0;

      LiveModFinalizeReloadStatus;
      if Assigned(Project) then
      begin
        Project.InvokeMouseMove := True;
        if Assigned(Project.FViewer) then
          Project.FViewer.Invalidate;
      end;
      OutputDebugStringA('OC3_RELOAD: DONE');
    except
      on E: Exception do
      begin
        OutputDebugStringA(PAnsiChar('OC3_RELOAD_ERROR at ' + LastStage + ' @' +
          IntToHex(PtrUInt(ExceptAddr), 16) + ': ' + E.ClassName + ': ' + E.Message));
        eLog('OnException: WMOc3ReloadMods at %s @%p: %s: %s', [LastStage, ExceptAddr, E.ClassName, E.Message]);
        LiveModSetLastStatus(E.ClassName + ': ' + E.Message);
        SetReloadStage('Reload failed at ' + LastStage + ' @' + IntToHex(PtrUInt(ExceptAddr), 16) + ': ' + E.ClassName);
        if Assigned(Project) then
        begin
          try
            Project.UnlockUpdating;
            if Assigned(Project.FCadencer) then
              Project.FCadencer.SetEnabled(True);
          except
          end;
        end;
        if Assigned(Timer) then
          Timer.Enabled := True;
      end;
    end;
  finally
    LiveModSetReloadInProgress(False);
  end;
end;
{$ENDIF}
{$ENDIF}

// @unit-initialization $8F0ACC
// @unit-finalization $8F0A9C
initialization
end.

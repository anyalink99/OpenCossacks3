unit frmConfig;

interface

uses Classes, Controls, Dialogs, Forms, ExtCtrls,
  {$IFDEF LINUX}Buttons, ComCtrls, StdCtrls{$ELSE}TntButtons, TntComCtrls, TntStdCtrls{$IFDEF FPC}, StdCtrls, ComCtrls{$ENDIF}{$ENDIF},
  XConfig, XHardwareInfo, XLocaleTable, OSWSerializer;

type
  {$IFDEF LINUX}
  TTntButton = TButton;
  TTntComboBox = TComboBox;
  TTntEdit = TEdit;
  TTntLabel = TLabel;
  TTntListBox = TListBox;
  TTntPageControl = TPageControl;
  TTntSpeedButton = TSpeedButton;
  TTntTabSheet = TTabSheet;
  {$ENDIF}

  TNotifyProgress = procedure(Sender: TObject; Value: Single) of object;

  TFormConfig = class(TForm) // @size $38C
  published
    ImageBanner: TImage; // @offset $2F8
    PanelControl: TPanel; // @offset $2FC
    BevelApplyRun: TBevel; // @offset $300
    BevelBanner: TBevel; // @offset $304
    PanelSelectProfile: TPanel; // @offset $308
    BevelSelectProfile: TBevel; // @offset $30C
    PageControlSetupStep: TTntPageControl; // @offset $310
    TabSheetSelectProfile: TTntTabSheet; // @offset $314
    TabSheetSetupConfig: TTntTabSheet; // @offset $318
    SpeedButtonHigh: TTntSpeedButton; // @offset $31C
    SpeedButtonMedium: TTntSpeedButton; // @offset $320
    SpeedButtonLow: TTntSpeedButton; // @offset $324
    SpeedButtonAutoDetect: TTntSpeedButton; // @offset $328
    ButtonApplyAndRun: TTntButton; // @offset $32C
    PageControl: TTntPageControl; // @offset $330
    TabSheetVideo: TTntTabSheet; // @offset $334
    TabSheetEffects: TTntTabSheet; // @offset $338
    TabSheetControl: TTntTabSheet; // @offset $33C
    TabSheetSound: TTntTabSheet; // @offset $340
    TabSheetInterface: TTntTabSheet; // @offset $344
    ButtonSelectProfile: TTntButton; // @offset $348
    LabelProfilesList: TTntLabel; // @offset $34C
    LabelActiveProfile: TTntLabel; // @offset $350
    EditActiveProfile: TTntEdit; // @offset $354
    ListBoxProfiles: TTntListBox; // @offset $358
    SpeedButtonUltra: TTntSpeedButton; // @offset $35C
    procedure SpeedButtonHighClick(Sender: TObject); // @addr $8EAD0C
    procedure SpeedButtonMediumClick(Sender: TObject); // @addr $8EAD14
    procedure SpeedButtonLowClick(Sender: TObject); // @addr $8EAD1C
    procedure SpeedButtonAutoDetectClick(Sender: TObject); // @addr $8EAD24
    procedure ButtonApplyAndRunClick(Sender: TObject); // @addr $8EAD2C
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $8EAFB0
    procedure ItemChange(Sender: TObject); // @addr $8EB1E8
    procedure ButtonSelectProfileClick(Sender: TObject); // @addr $8EDC94
    procedure ListBoxProfilesClick(Sender: TObject); // @addr $8EDC9C
    procedure EditActiveProfileKeyPress(Sender: TObject; var Key: Char); // @addr $8EDD0C
    procedure ListBoxProfilesDblClick(Sender: TObject); // @addr $8EDD3C
    procedure SpeedButtonUltraClick(Sender: TObject); // @addr $8EDF7C
  public
    Locale: TXLocaleTable; // @offset $360
    Locales: TXLocaleTableList; // @offset $364
    Config: TXConfig; // @offset $368
    Hardware: TXHardwareInfo; // @offset $36C
    Modified: Boolean; // @offset $370
    HardwareInfoLoaded: Boolean; // @offset $371
    CPUScore: Integer; // @offset $374
    RAMScore: Integer; // @offset $378
    VideoPreset: Integer; // @offset $37C
    VideoScore: Integer; // @offset $380
    VideoShaderScore: Integer; // @offset $384
    function Text(const Name: AnsiString): {$IFDEF LINUX}AnsiString{$ELSE}WideString{$ENDIF}; // @addr $8EA368
    function ConfigMessageDlg(const Msg, Caption: AnsiString; Kind: TMsgDlgType; Buttons: TMsgDlgButtons): Integer; // @addr $8EAD44
    procedure SaveChanges; // @addr $8EB0B8
    procedure ApplyPage(Container: TWinControl); // @addr $8EC080
  public
    ShowScores: Boolean; // @offset $388
    function DetectLevel: Integer; // @addr $8ECE08
    function GetBenchmarkPoints(Progress: TNotifyProgress; UseShaders: Boolean): Integer; // @addr $8EC7A8
    procedure NotifyProgress(Sender: TObject; Value: Single); // @addr $8ECDE8
    procedure ShowDetectInfo; // @addr $8EDE4C
    constructor Create(AOwner: TComponent); override; // @addr $8E998C
    destructor Destroy; override; // @addr $8EA2F0
    procedure SetAuto; // @addr $8EA5E8
    procedure SetParserToForm(Preset: TOSWParserStruct); // @addr $8EA7C0
    function GetWinControlByName(const ControlName: AnsiString): TWinControl; // @addr $8EDD50
    procedure DoHardwareCompatible; // @addr $8EA4C0
    procedure SetHigh; // @addr $8EAB7C
    procedure SetUltra; // @addr $8EABC8
    procedure SetupShadow(Level: Integer); // @unbound
    procedure SetLow; // @addr $8EAC18
    procedure SetMedium; // @addr $8EAC64
    procedure ApplyAndRun; // @addr $8EACB4
    procedure InitConfigPage; // @addr $8ED038
    function GetComponentByName(const ControlName: AnsiString): TComponent; // @addr $8EDE08
    procedure InitSelectProfilePage; // @addr $8ED914
    function GetTabByName(const Name: AnsiString; Default: TTntTabSheet): TTntTabSheet; // @addr $8ECF44
    procedure SpeedButtonClick(Sender: TObject); // @addr $8EDF84
    procedure InitItemComponent(Option: TOSWParserStruct; Page: TWinControl; Current, Defaults, Localized: TOSWParserStruct); // @addr $8EB1F0
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  private
    FTabSheetWin64Port: TTntTabSheet;
    FWin64PortBox: TScrollBox;
    FWin64PortReady: Boolean;
    FWin64PortUpdating: Boolean;
    FChkScriptJIT64: TCheckBox;
    FChkFastBoot: TCheckBox;
    FChkShowFpsOverlay: TCheckBox;
    FCmbFpsLimit: TComboBox;
    FCmbVSyncMode: TComboBox;
    FChkBorderlessFullscreen: TCheckBox;
    FCmbRefreshRateHz: TComboBox;
    FChkAudioDisableHRTF: TCheckBox;
    FChkAudioOutputLimiter: TCheckBox;
    FCmbAudioMaxVoices: TComboBox;
    FChkExtendedCameraZoom: TCheckBox;
    FTrkCameraZoomSpeed: TTrackBar;
    FLblCameraZoomSpeedVal: TLabel;
    FChkReplayScrubberEnabled: TCheckBox;
    FCmbReplaySnapshotInterval: TComboBox;
    FCmbReplayMaxSnapshots: TComboBox;
    FChkShowReplayHud: TCheckBox;
    procedure InitWin64PortTab;
    procedure LoadWin64PortControls;
    procedure SaveWin64PortControls;
    procedure Win64PortControlChange(Sender: TObject);
    procedure Win64PortZoomSpeedChange(Sender: TObject);
    procedure Win64PortResetDefaultsClick(Sender: TObject);
  {$ENDIF}
  {$ENDIF}
  end;

var
  FormConfig: TFormConfig; // @addr $906060

function ExtructWordFromPos(Renderer: AnsiString; Index: Integer): AnsiString; // @addr $8EC5FC
procedure ParseVendorString(Renderer: AnsiString; var Vendor, Model: AnsiString); // @addr $8EC688
function IsNumber(Key: Char): Boolean; // @addr $8EC5F0
procedure CreateFormConfig; // @addr $8E9950
procedure ReleaseFormConfig; // @addr $8E9970

implementation

uses OSWCrossPlatform, XMisc, {$IFNDEF LINUX}Windows, {$ENDIF}XDScriptParser, XDScriptProject,
  {$IFNDEF LINUX}XMonitorApi, {$ENDIF}OSWGraphicsFormats, XDScriptMisc, XDMScript{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF},
  OSWUtils, OSWScreen, SysUtils, {$IFNDEF LINUX}{$IFNDEF FPC}StdCtrls, {$ENDIF}{$ENDIF}OSWMisc,
  frmProgress, {$IFDEF LINUX}LConvEncoding, Process, {$ELSE}ShellAPI, {$ENDIF}Math, {$IFNDEF LINUX}{$IFNDEF FPC}ComCtrls, {$ENDIF}{$ENDIF}
  OSWGeometry, OSWContext, OSWOpenGL, OSWApplicationFileIO{$IFDEF FPC}{$IFNDEF LINUX}, Graphics, XPortSettings{$ENDIF}{$ENDIF};

{$IFDEF LINUX}
{$R *.lfm}
{$ELSE}
{$R *.dfm}
{$ENDIF}

var
  BenchmarkTrianglePairs: Integer = 1000; // @addr $8FB9BC
  BenchmarkDuration: Single = 5; // @addr $8FB9C0

const
{$IFDEF LINUX}
  HeaderBitmapPath = 'data/images/header.bmp';
  ConfigResourcePath = 'data/resources/config.res';
  MainProjectPath = 'data/projects/project.main.prj';
  GameProfilesPath = 'data/profiles/';
{$ELSE}
  HeaderBitmapPath = '.\data\images\header.bmp';
  ConfigResourcePath = '.\data\resources\config.res';
  MainProjectPath = '.\data\projects\project.main.prj';
  GameProfilesPath = '.\data\profiles\';
  BenchmarkColorBits: array[0..5] of Integer = (24, 8, 16, 24, 64, 128); // @addr $8FB9C4
  BenchmarkDepthBits: array[0..3] of Integer = (24, 16, 24, 32); // @addr $8FB9DC
{$ENDIF}

{ @routine $8E9950 CreateFormConfig }
procedure CreateFormConfig;
begin
  if FormConfig = nil then FormConfig := TFormConfig.Create(nil);
end;
{ @end $8E9950 }

{ @routine $8E9970 ReleaseFormConfig }
procedure ReleaseFormConfig;
begin
  if Assigned(FormConfig) then
  begin
    FormConfig.Free;
    FormConfig := nil;
  end;
end;
{ @end $8E9970 }

{ @routine $8E998C TFormConfig_Create }
constructor TFormConfig.Create(AOwner: TComponent);
const
  HardwareInfoFileName = 'hardware.info';
var
  Parser: TOSWParserEx;
  FileName: AnsiString;
  I: Integer;
  ControlName: AnsiString;
  Visible: Boolean;
  Control: TComponent;
begin
{$IFNDEF LINUX}
  IsPerMonitorDpiAware(True);
  IsSystemDpiAware(True);
{$ENDIF}
  inherited Create(AOwner);
  if FileStreamExists(HeaderBitmapPath) then
    TOSWGraphicFormats.LoadPictureFromFileStream(HeaderBitmapPath, ImageBanner.Picture, nil);
  if GetAppParamCom('showdetectinfo', 1) > 0 then
    ShowScores := True
  else
    ShowScores := False;
  Locale := TXLocaleTable.Create;
  Locales := TXLocaleTableList.Create;
  Locales.FDefaultTable := Locale;
  Locales.FExpandIncludes := True;
  Config := TXConfig.Create;
  Config.LoadConfig(ConfigResourcePath);
  EditActiveProfile.Text := 'player0';
  Parser := TOSWParserEx.Create;
  Parser.LoadFromFile(MainProjectPath);
  if Parser.GetCount = 0 then Parser.AddSection(nil, '', '', '');
  Config.UseGameDirectory := Parser.GetSection(0).ReadAsBoolean('SaveToGameRoot', False);
  Hardware := TXHardwareInfo.Create;
  if Config.UseGameDirectory then
    FileName := HardwareInfoFileName
  else
    FileName := OSWGetAppSaveDirectoryPath + HardwareInfoFileName;
  HardwareInfoLoaded := Hardware.CompareFromFile(FileName);
  if SameText(Hardware.Version, '2.0') then
  begin
    FileName := Parser.GetSection(0).ReadAsString('Resource.LoadFromFile', '');
    if not Config.UseGameDirectory and FileExists(Config.ResourceFileName) then
      FileName := Config.ResourceFileName;
    Parser.LoadFromFile(FileName);
  end
  else
  begin
    Parser.Clear;
    Parser.AddSection(nil, '', '', '');
    Parser.GetSection(0).Assign(Config.GetResourceStatic, True);
  end;
  if Parser.GetCount = 0 then Parser.AddSection(nil, '', '', '');
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  gIntRegister0 := ScriptObjToHandle(Parser.GetSection(0));
  {$ELSE}
  gIntRegister0 := PtrInt(Parser.GetSection(0));
  {$ENDIF}{$ENDIF}
  DMScript.EvaluateFile(Parser.GetSection(0).ReadAsString('OnLoadScriptFileName', ''));
  gIntRegister0 := 0;
  EditActiveProfile.Text := Parser.GetSection(0).ReadAsString('ProfileName', EditActiveProfile.Text);
  Locale.LoadFromFile(Parser.GetSection(0).ReadAsString('LocaleTableFileName', ''));
  Locales.LoadFromTextFile(Parser.GetSection(0).ReadAsString('LocaleTableListFileName', ''));
  Parser.Free;
  Caption := Text('CFG.TITLE');
  LabelProfilesList.Caption := Text('CFG.PROFILES.LIST.TITLE');
  LabelActiveProfile.Caption := Text('CFG.PROFILES.ACTIVE.TITLE');
  ButtonSelectProfile.Caption := Text('CFG.PROFILES.SELECT');
  TabSheetVideo.Caption := Text('GUI.OPTIONS.TAB.VIDEO');
  TabSheetEffects.Caption := Text('GUI.OPTIONS.TAB.EFFECTS');
  TabSheetControl.Caption := Text('GUI.OPTIONS.TAB.CONTROL');
  TabSheetSound.Caption := Text('GUI.OPTIONS.TAB.AUDIO');
  TabSheetInterface.Caption := Text('GUI.OPTIONS.TAB.INTERFACE');
  SpeedButtonUltra.Caption := Text('GUI.SET.ULTRA');
  SpeedButtonHigh.Caption := Text('GUI.SET.HIGH');
  SpeedButtonMedium.Caption := Text('GUI.SET.MEDIUM');
  SpeedButtonLow.Caption := Text('GUI.SET.LOW');
  SpeedButtonAutoDetect.Caption := Text('GUI.SET.AUTODETECT');
  ButtonApplyAndRun.Caption := Text('GUI.APPLY.AND.RUN');
  for I := 0 to Config.GetFormVisibleCount - 1 do
  begin
    ControlName := Config.GetFormVisibleStructByIndex(I).Name;
    Visible := Config.GetFormVisibleStructByIndex(I).GetAsBoolean;
    Control := GetComponentByName(ControlName);
    if Assigned(Control) then
      if Control is TTntTabSheet then
        TTntTabSheet(Control).TabVisible := Visible
      else if Control is TTntSpeedButton then
        TTntSpeedButton(Control).Visible := Visible
      else if Control is TBevel then
        TBevel(Control).Visible := Visible;
  end;
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  InitWin64PortTab;
  {$ENDIF}
  {$ENDIF}
  InitSelectProfilePage;
end;
{ @end $8E998C }

{ @routine $8EA2F0 TFormConfig_Destroy }
destructor TFormConfig.Destroy;
begin
  if Assigned(Locale) then OSWCrossPlatform.FreeAndNil(Locale);
  if Assigned(Locales) then OSWCrossPlatform.FreeAndNil(Locales);
  if Assigned(Config) then OSWCrossPlatform.FreeAndNil(Config);
  if Assigned(Hardware) then OSWCrossPlatform.FreeAndNil(Hardware);
  inherited Destroy;
end;
{ @end $8EA2F0 }

{ @routine $8EA368 TFormConfig_Text }
function TFormConfig.Text(const Name: AnsiString): {$IFDEF LINUX}AnsiString{$ELSE}WideString{$ENDIF};
begin
  if Config.FormLocale = '' then
    Result := Locale.GetValueByKey(Name)
  else
    Result := Locales.GetValues(Config.FormLocale, Name, Locales.FExpandIncludes);
  {$IFDEF LINUX}Result := CP1251ToUTF8(Result);{$ENDIF}
  if Result = '' then
    Result := Name;
  Result := StringReplace(Result, #13#10, ' ', [rfReplaceAll, rfIgnoreCase]);
  Result := StringReplace(Result, #10#13, ' ', [rfReplaceAll, rfIgnoreCase]);
end;
{ @end $8EA368 }

{ @routine $8EA4C0 TFormConfig_DoHardwareCompatible }
procedure TFormConfig.DoHardwareCompatible;
var
  Control: TWinControl;
begin
  if not (Hardware.GetGLFBOSupport and Hardware.GetGLSLSupport) then
  begin
    Control := GetWinControlByName('HDRType');
    if Control is TTntComboBox then TTntComboBox(Control).ItemIndex := 0;
    Control := GetWinControlByName('ShaderType');
    if Control is TTntComboBox then TTntComboBox(Control).ItemIndex := 0;
    Control := GetWinControlByName('ShadowMapEnabled');
    if Control is TTntComboBox then TTntComboBox(Control).ItemIndex := 0;
    Control := GetWinControlByName('WaterReflection');
    if Control is TTntComboBox then TTntComboBox(Control).ItemIndex := 0;
  end;
end;
{ @end $8EA4C0 }

{ @routine $8EA5E8 TFormConfig_SetAuto }
procedure TFormConfig.SetAuto;
var
  Level: Integer;
begin
  Level := DetectLevel;
  ProgressForm.Show;
  ProgressForm.Caption := Text('CFG.PROGRESS.CAPTION');
  VideoScore := GetBenchmarkPoints(NotifyProgress, False);
  VideoShaderScore := GetBenchmarkPoints(NotifyProgress, True);
  ProgressForm.Hide;
  if (Level > Config.GetUltraMinLevel) and (Config.GetUltraMinVideoPoint < VideoScore)
    and (Config.GetUltraMinVideoPointSM20 < VideoShaderScore) then
  begin
    VideoPreset := 3;
    SetUltra;
  end
  else if (Level > Config.GetHighMinLevel) and (Config.GetHighMinVideoPoint < VideoScore)
    and (Config.GetHighMinVideoPointSM20 < VideoShaderScore) then
  begin
    VideoPreset := 2;
    SetHigh;
  end
  else if (Level > Config.GetMediumMinLevel) and (Config.GetMediumMinVideoPoint < VideoScore)
    and (Config.GetMediumMinVideoPointSM20 < VideoShaderScore) then
  begin
    VideoPreset := 1;
    SetMedium;
  end
  else
  begin
    VideoPreset := 0;
    SetLow;
  end;
  DoHardwareCompatible;
  if ShowScores then ShowDetectInfo;
end;
{ @end $8EA5E8 }

{ @routine $8EA7C0 TFormConfig_SetParserToForm }
procedure TFormConfig.SetParserToForm(Preset: TOSWParserStruct);
var
  Key, Value: AnsiString;
  I, J, Found: Integer;
  Maximum, Minimum, NumericValue: Single;
  Node, Values, Entry: TOSWParserStruct;
  Control: TWinControl;
begin
  if Assigned(Preset) then
    for I := 0 to Preset.GetCount - 1 do
    begin
      Node := Preset.GetChildByIndex(I);
      Key := Node.Name;
      Value := Node.Value;
      Control := GetWinControlByName(Key);
      if Assigned(Control) and (Control.Tag <> 0) and (TObject(Control.Tag) is TOSWParserStruct) then
      begin
        if Control is TTntEdit then
        begin
          TTntEdit(Control).Text := Text(Value);
          Modified := True;
        end
        else if Control is TTntComboBox then
        begin
          Found := -1;
          Values := TOSWParserStruct(Control.Tag).GetChild('Values');
          if Assigned(Values) then
            for J := 0 to Values.GetCount - 1 do
            begin
              Entry := Values.GetChildByIndex(J);
              if SameText(Value, Entry.ReadAsString('value', '')) then
              begin
                Found := J;
                Break;
              end;
            end;
          if (Found >= 0) and (Found < TTntComboBox(Control).Items.Count) then
          begin
            TTntComboBox(Control).ItemIndex := Found;
            Modified := True;
          end;
        end
        else if Control is TTrackBar then
        begin
          Minimum := TOSWParserStruct(Control.Tag).ReadAsSingle('values.min', 0);
          Maximum := TOSWParserStruct(Control.Tag).ReadAsSingle('values.max', 100);
          NumericValue := OSWUtils.StrToFloatDef(Value, 0);
          TTrackBar(Control).Position := OSWGeometry.Round(100 * NumericValue / (Maximum - Minimum));
          Modified := True;
        end;
      end
      else if Assigned(Config.GetResourceStatic.GetChild(Key)) and (Config.GetResourceStatic.GetChild(Key).GetCount = 0) then
      begin
        Config.GetResourceStatic.GetChild(Key).Value := Value;
        Modified := True;
      end
      else if Assigned(Config.GetEngineStatic.GetChild(Key)) and (Config.GetEngineStatic.GetChild(Key).GetCount = 0) then
      begin
        Config.GetEngineStatic.GetChild(Key).Value := Value;
        Modified := True;
      end
      else if Assigned(Config.GetGameStatic.GetChild(Key)) and (Config.GetGameStatic.GetChild(Key).GetCount = 0) then
      begin
        Config.GetGameStatic.GetChild(Key).Value := Value;
        Modified := True;
      end;
    end;
end;
{ @end $8EA7C0 }

{ @routine $8EAB7C TFormConfig_SetHigh }
procedure TFormConfig.SetHigh;
begin
  SetParserToForm(Config.GetFormClick.GetChild('SpeedButtonHigh'));
  DoHardwareCompatible;
  Modified := True;
end;
{ @end $8EAB7C }

{ @routine $8EABC8 TFormConfig_SetUltra }
procedure TFormConfig.SetUltra;
begin
  SetParserToForm(Config.GetFormClick.GetChild('SpeedButtonUltra'));
  DoHardwareCompatible;
  Modified := True;
end;
{ @end $8EABC8 }

{ @routine $8EAC18 TFormConfig_SetLow }
procedure TFormConfig.SetLow;
begin
  SetParserToForm(Config.GetFormClick.GetChild('SpeedButtonLow'));
  DoHardwareCompatible;
  Modified := True;
end;
{ @end $8EAC18 }

{ @routine $8EAC64 TFormConfig_SetMedium }
procedure TFormConfig.SetMedium;
begin
  SetParserToForm(Config.GetFormClick.GetChild('SpeedButtonMedium'));
  DoHardwareCompatible;
  Modified := True;
end;
{ @end $8EAC64 }

{ @routine $8EACB4 TFormConfig_ApplyAndRun }
procedure TFormConfig.ApplyAndRun;
{$IFDEF LINUX}
var
  I: Integer;
  Child: TProcess;
{$ENDIF}
begin
  SaveChanges;
  if Self = Application.MainForm then
  begin
    {$IFDEF LINUX}
    Child := TProcess.Create(nil);
    try
      Child.InheritHandles := False;
      Child.Options := [];
      Child.ShowWindow := swoShow;
      for I := 1 to GetEnvironmentVariableCount do
        Child.Environment.Add(GetEnvironmentString(I));
      Child.Executable := 'cossacks';
      Child.Execute;
      OSWCrossPlatform.Sleep(1000);
    finally
      Child.Free;
    end;
    {$ELSE}
    ShellExecute(0, 'open', {$IFDEF FPC}'cossacks64.exe'{$ELSE}'cossacks.exe'{$ENDIF}, nil, nil, 1);
    OSWCrossPlatform.Sleep(1000);
    {$ENDIF}
  end;
  Close;
end;
{ @end $8EACB4 }

{ @routine $8EAD0C TFormConfig_SpeedButtonHighClick }
procedure TFormConfig.SpeedButtonHighClick(Sender: TObject);
begin
  SetHigh;
end;
{ @end $8EAD0C }

{ @routine $8EAD14 TFormConfig_SpeedButtonMediumClick }
procedure TFormConfig.SpeedButtonMediumClick(Sender: TObject);
begin
  SetMedium;
end;
{ @end $8EAD14 }

{ @routine $8EAD1C TFormConfig_SpeedButtonLowClick }
procedure TFormConfig.SpeedButtonLowClick(Sender: TObject);
begin
  SetLow;
end;
{ @end $8EAD1C }

{ @routine $8EAD24 TFormConfig_SpeedButtonAutoDetectClick }
procedure TFormConfig.SpeedButtonAutoDetectClick(Sender: TObject);
begin
  SetAuto;
end;
{ @end $8EAD24 }

{ @routine $8EAD2C TFormConfig_ButtonApplyAndRunClick }
procedure TFormConfig.ButtonApplyAndRunClick(Sender: TObject);
begin
  ApplyAndRun;
  ModalResult := 1;
end;
{ @end $8EAD2C }

{ @routine $8EAD44 TFormConfig_ConfigMessageDlg }
function TFormConfig.ConfigMessageDlg(const Msg, Caption: AnsiString; Kind: TMsgDlgType; Buttons: TMsgDlgButtons): Integer;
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
        TButton(Dialog.Components[I]).Caption := Text('CFG.BTN.YES')
      else if TButton(Dialog.Components[I]).ModalResult = mrNo then
        TButton(Dialog.Components[I]).Caption := Text('CFG.BTN.NO')
      else if TButton(Dialog.Components[I]).ModalResult = mrOk then
        TButton(Dialog.Components[I]).Caption := Text('CFG.BTN.OK')
      else if TButton(Dialog.Components[I]).ModalResult = mrCancel then
        TButton(Dialog.Components[I]).Caption := Text('CFG.BTN.CANCEL');
    end;
  Result := Dialog.ShowModal;
  Dialog.Free;
end;
{ @end $8EAD44 }

{ @routine $8EAFB0 TFormConfig_FormCloseQuery }
procedure TFormConfig.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Modified then
    case ConfigMessageDlg(Text('CFG.APPLY.CHANGES'), Text('CFG.APPLY.CHANGES.TITLE'),
      mtConfirmation, [mbYes, mbNo, mbCancel]) of
      mrYes: SaveChanges;
      mrCancel: CanClose := False;
    end;
end;
{ @end $8EAFB0 }

{ @routine $8EB0B8 TFormConfig_SaveChanges }
procedure TFormConfig.SaveChanges;
var
  FileName: AnsiString;
  I: Integer;
  Container: TWinControl;
begin
  if Config.UseGameDirectory then
    FileName := 'hardware.info'
  else
    FileName := OSWGetAppSaveDirectoryPath + 'hardware.info';
  Hardware.SaveToFile(FileName);
  for I := PageControl.PageCount - 1 downto 0 do
  begin
    if (PageControl.Pages[I].Tag <> 0) and (TObject(PageControl.Pages[I].Tag) is TWinControl) then
      Container := TWinControl(PageControl.Pages[I].Tag)
    else
      Container := PageControl.Pages[I];
    ApplyPage(Container);
  end;
  Config.GenerateResourceFile('');
  Config.GenerateEngineFile('', '');
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  SaveWin64PortControls;
  {$ENDIF}
  {$ENDIF}
  Modified := False;
end;
{ @end $8EB0B8 }

{ @routine $8EB1E8 TFormConfig_ItemChange }
procedure TFormConfig.ItemChange(Sender: TObject);
begin
  Modified := True;
end;
{ @end $8EB1E8 }

{ @routine $8EB1F0 TFormConfig_InitItemComponent }
procedure TFormConfig.InitItemComponent(Option: TOSWParserStruct; Page: TWinControl;
  Current, Defaults, Localized: TOSWParserStruct);
const
  DefaultFontName = {$IFDEF LINUX}'MS Sans Serif'{$ELSE}'Tahoma'{$ENDIF};
var
  I, Mode: Integer;
  Gui: TOSWParserStruct;
  Parser: Integer;
  ControlName, Value, Kind: AnsiString;
  Selected: Integer;
  Box: TScrollBox;
  CaptionLabel: TTntLabel;
  Component: TComponent;
begin
  if (Page.Tag <> 0) and (TObject(Page.Tag) is TScrollBox) then
    Box := TScrollBox(Page.Tag)
  else
  begin
    Box := TScrollBox.Create(Page);
    Box.Parent := Page;
    Box.ParentWindow := Page.Handle;
    Box.Name := 'ScrollBox';
    Box.Align := alClient;
{$IFNDEF LINUX}
{$IFNDEF FPC}
    Box.BevelEdges := [];
    Box.BevelInner := bvNone;
    Box.BevelKind := bkNone;
    Box.BevelOuter := bvNone;
{$ENDIF}
{$ENDIF}
    Box.HorzScrollBar.Smooth := True;
    Box.VertScrollBar.Smooth := True;
    Box.HorzScrollBar.Tracking := True;
    Box.VertScrollBar.Tracking := True;
    Page.Tag := PtrInt(Box);
  end;
  ControlName := StringReplace(Option.ReadAsString('Name', ''), '.', '_', [rfReplaceAll, rfIgnoreCase]);
  Gui := Option.GetChild('Gui');
  Component := Box.FindComponent(ControlName);
  if (Component = nil) and Assigned(Gui) then
  begin
    Kind := Gui.ReadAsString('Class', '');
    if SameText(Kind, 'label') then
    begin
      Component := TTntLabel.Create(Box);
      TTntLabel(Component).Font.Name := DefaultFontName;
      {$IFDEF LINUX}TTntLabel(Component).Font.Height := -11;{$ENDIF}
      TTntLabel(Component).AutoSize := True;
    end
    else if SameText(Kind, 'bevelbox') then
    begin
      Component := TBevel.Create(Box);
      TBevel(Component).Shape := bsBox;
    end
    else if SameText(Kind, 'bevelline') then
    begin
      Component := TBevel.Create(Box);
      TBevel(Component).Shape := bsTopLine;
    end
    else if SameText(Kind, 'button') then
    begin
      Component := TTntSpeedButton.Create(Box);
      TTntSpeedButton(Component).Font.Name := DefaultFontName;
      {$IFDEF LINUX}TTntSpeedButton(Component).Font.Height := -11;{$ENDIF}
    end
    else if SameText(Kind, 'edit') then
    begin
      Component := TTntEdit.Create(Box);
      TTntEdit(Component).Font.Name := DefaultFontName;
      {$IFDEF LINUX}TTntEdit(Component).Font.Height := -11;{$ENDIF}
    end
    else if SameText(Kind, 'list') then
    begin
      Component := TTntComboBox.Create(Box);
      TTntComboBox(Component).Font.Name := DefaultFontName;
      {$IFDEF LINUX}TTntComboBox(Component).Font.Height := -11;{$ENDIF}
    end
    else if SameText(Kind, 'slider') then
      Component := TTrackBar.Create(Box)
    else if SameText(Kind, 'screenres') then
    begin
      Component := TTntComboBox.Create(Box);
      TTntComboBox(Component).Font.Name := DefaultFontName;
      {$IFDEF LINUX}TTntComboBox(Component).Font.Height := -11;{$ENDIF}
    end;
    if Component is TControl then
    begin
      TControl(Component).Parent := Box;
      TControl(Component).Name := ControlName;
      TControl(Component).Height := Gui.ReadAsInteger('Height', 21);
      TControl(Component).Width := Gui.ReadAsInteger('Width', TControl(Component).Width);
      TControl(Component).Left := Gui.ReadAsInteger('Left', 210);
      TControl(Component).Top := Gui.ReadAsInteger('Top', TControl(Component).Top);
      TControl(Component).Tag := PtrInt(Option);
      TControl(Component).Hint := Kind;
      TControl(Component).ShowHint := False;
      if Component is TTntLabel then
        TTntLabel(Component).Caption := Self.Text(Gui.ReadAsString('LabelCaption', ''))
      else if Component is TTntSpeedButton then
      begin
        TTntSpeedButton(Component).Caption := Self.Text(Gui.ReadAsString('ButtonCaption', ''));
        TTntSpeedButton(Component).OnClick := SpeedButtonClick;
      end
      else if Component is TTntEdit then
        TTntEdit(Component).Text := ''
      else if Component is TTntComboBox then
      begin
        TTntComboBox(Component).Style := csDropDownList;
        TTntComboBox(Component).Top := TTntComboBox(Component).Top - 2;
      end
      else if Component is TTrackBar then
      begin
        {$IFNDEF LINUX}{$IFNDEF FPC}TTrackBar(Component).ThumbLength := 10;{$ENDIF}{$ENDIF}
        TTrackBar(Component).Max := OSWGeometry.Round(Option.ReadAsSingle('values.max', 0) * 100);
        TTrackBar(Component).Min := OSWGeometry.Round(Option.ReadAsSingle('values.min', 0) * 100);
        TTrackBar(Component).Frequency := 10;
      end;
      if Gui.ReadAsString('Caption', '') <> '' then
      begin
        CaptionLabel := TTntLabel.Create(Box);
        CaptionLabel.Font.Name := DefaultFontName;
        {$IFDEF LINUX}CaptionLabel.Font.Height := -11;{$ENDIF}
        CaptionLabel.Parent := Box;
        CaptionLabel.Caption := Self.Text(Gui.ReadAsString('caption', ''));
        CaptionLabel.AutoSize := False;
        CaptionLabel.Width := TControl(Component).Left - 15;
        CaptionLabel.Alignment := taRightJustify;
        CaptionLabel.Left := 0;
        CaptionLabel.Top := Gui.ReadAsInteger('Top', TControl(Component).Top);
      end;
      if SameText(Kind, 'screenres') then
      begin
        Parser := DScriptParserCreate('_scrres');
        DScriptGetAvailableResolutionsToActiveParser(False, 1024, 768);
        Selected := 0;
        if Assigned(Current) then Current := Current.GetChild(Option.ReadAsString('Name', ''));
        if (Current = nil) or (Current.ReadAsInteger('Width', 0) = 0) or
           (Current.ReadAsInteger('Height', 0) = 0) then
          {$IFDEF LINUX}
          Mode := GetIndexFromResolution(vVideoModes[0]^.hdisplay, vVideoModes[0]^.vdisplay, 32, 0)
          {$ELSE}
          Mode := GetIndexFromResolution(vVideoModes[0].Width, vVideoModes[0].Height, 32, vVideoModes[0].MaxFrequency)
          {$ENDIF}
        else
          Mode := GetIndexFromResolution(Current.ReadAsInteger('Width', 0), Current.ReadAsInteger('Height', 0),
            32, Current.ReadAsInteger('Frequency', 0));
        for I := 0 to DScriptParserGetCountByHandle(Parser) - 1 do
        begin
          DScriptParserSelectByHandleByIndex(Parser, I);
          TTntComboBox(Component).AddItem(DScriptParserGetValueByKey('Width') + ' x ' +
            DScriptParserGetValueByKey('Height') + ' ' + DScriptParserGetValueByKey('MaxFrequency') + 'HZ',
            TObject(PtrInt(DScriptParserGetIntValueByKey('Index'))));
          if DScriptParserGetIntValueByKey('Index') = Mode then Selected := TTntComboBox(Component).Items.Count - 1;
        end;
        DScriptParserSelectByHandle(Parser);
        DScriptGetAvailableResolutionsToActiveParser(True, 1024, 768);
        for I := 0 to DScriptParserGetCountByHandle(Parser) - 1 do
        begin
          DScriptParserSelectByHandleByIndex(Parser, I);
          TTntComboBox(Component).AddItem('WS ' + DScriptParserGetValueByKey('Width') + ' x ' +
            DScriptParserGetValueByKey('Height') + ' ' + DScriptParserGetValueByKey('MaxFrequency') + 'HZ',
            TObject(PtrInt(DScriptParserGetIntValueByKey('Index'))));
          if DScriptParserGetIntValueByKey('Index') = Mode then Selected := TTntComboBox(Component).Items.Count - 1;
        end;
        DScriptParserFreeByHandle(Parser);
        TTntComboBox(Component).ItemIndex := Min(TTntComboBox(Component).Items.Count - 1, Selected);
        TTntComboBox(Component).OnChange := ItemChange;
      end
      else
      begin
        Gui := Option.GetChild('Values');
        if Assigned(Gui) then
        begin
          Value := '';
          if Assigned(Current) and (Current.GetCount > 0) then
            Value := Current.ReadAsString(Option.ReadAsString('Name', ''), '')
          else if Assigned(Localized) and (Localized.GetIndexByValue(Option.ReadAsString('Name', '')) <> -1) then
            Value := Text(Defaults.ReadAsString(Option.ReadAsString('Name', ''), ''))
          else
            Value := Defaults.ReadAsString(Option.ReadAsString('Name', ''), '');
          if Component is TTntComboBox then
          begin
            Mode := -1;
            for I := 0 to Gui.GetCount - 1 do
            begin
              TTntComboBox(Component).Items.Add(Text(Gui.GetChildByIndex(I).ReadAsString('key', '')));
              if SameText(Gui.GetChildByIndex(I).ReadAsString('value', ''), Value) then Mode := I;
            end;
            TTntComboBox(Component).ItemIndex := Min(TTntComboBox(Component).Items.Count - 1, Max(0, Mode));
            TTntComboBox(Component).OnChange := ItemChange;
          end
          else if Component is TTrackBar then
          begin
            TTrackBar(Component).Position := Round(OSWUtils.StrToFloatDef(Value, 0) * 100 /
              (Option.ReadAsSingle('values.max', 100) - Option.ReadAsSingle('values.min', 0)));
            TTrackBar(Component).OnChange := ItemChange;
          end
          else if Component is TTntEdit then
          begin
            TTntEdit(Component).Text := Value;
            TTntEdit(Component).OnChange := ItemChange;
          end;
        end;
      end;
    end;
  end;
end;
{ @end $8EB1F0 }

{ @routine $8EC080 TFormConfig_ApplyPage }
procedure TFormConfig.ApplyPage(Container: TWinControl);
var
  I, J: Integer;
  {$IFNDEF LINUX}
  ModeIdx: Integer;
  {$ENDIF}
  Control: TWinControl;
  Name, Value, Kind, Selected: AnsiString;
  Entry, Settings, Setting: TOSWParserStruct;
begin
  for I := 0 to Container.ComponentCount - 1 do
    if Container.Components[I] is TWinControl then
    begin
      Control := TWinControl(Container.Components[I]);
      if (Control.Tag <> 0) and (TObject(Control.Tag) is TOSWParserStruct) then
        if SameText(Control.Hint, 'screenres') then
        begin
          with TTntComboBox(Control) do
            if ItemIndex >= 0 then
            begin
              {$IFDEF LINUX}
              Config.ApplyEngineProperty(TOSWParserStruct(Control.Tag).ReadAsString('Name', ''),
                IntToStr(vVideoModes[PtrInt(Items.Objects[ItemIndex])]^.hdisplay), '.Width');
              Config.ApplyEngineProperty(TOSWParserStruct(Control.Tag).ReadAsString('Name', ''),
                IntToStr(vVideoModes[PtrInt(Items.Objects[ItemIndex])]^.vdisplay), '.Height');
              {$ELSE}
              ModeIdx := Integer(PtrInt(Items.Objects[ItemIndex]));
              if (ModeIdx >= 0) and (ModeIdx < vNumberVideoModes) then
              begin
                Config.ApplyEngineProperty(TOSWParserStruct(Control.Tag).ReadAsString('Name', ''),
                  IntToStr(vVideoModes[ModeIdx].Width), '.Width');
                Config.ApplyEngineProperty(TOSWParserStruct(Control.Tag).ReadAsString('Name', ''),
                  IntToStr(vVideoModes[ModeIdx].Height), '.Height');
                Config.ApplyEngineProperty(TOSWParserStruct(Control.Tag).ReadAsString('Name', ''),
                  IntToStr(vVideoModes[ModeIdx].MaxFrequency), '.Frequency');
              end;
              {$ENDIF}
            end;
        end
        else
        begin
          Selected := '';
          if Control is TTntComboBox then
          begin
            Entry := TOSWParserStruct(Control.Tag).GetChild('Values');
            if Assigned(Entry) then
              Entry := Entry.GetChildByIndex(TTntComboBox(Control).ItemIndex);
            if Entry = nil then
              Selected := TTntComboBox(Control).Text
            else
            begin
              Selected := Entry.ReadAsString('key', '');
              Settings := Entry.GetChild('Setting');
              if Assigned(Settings) then
                for J := 0 to Settings.GetCount - 1 do
                begin
                  Setting := Settings.GetChildByIndex(J);
                  Name := Setting.ReadAsString('Name', '');
                  Value := Setting.ReadAsString('Value', '');
                  Kind := Setting.ReadAsString('Type', '');
                  if Name <> '' then
                    if SameText(Kind, 'engine') then
                      Config.GetEngineStatic.WriteAsString(Name, Value)
                    else if SameText(Kind, 'game') then
                      Config.GetGameStatic.WriteAsString(Name, Value)
                    else if SameText(Kind, 'resource') then
                      Config.GetResourceStatic.WriteAsString(Name, Value);
                end;
            end;
          end
          else if Control is TTrackBar then
            with TTrackBar(Control) do
              Selected := FloatToStrDot((TOSWParserStruct(Control.Tag).ReadAsSingle('values.max', 100) -
                TOSWParserStruct(Control.Tag).ReadAsSingle('values.min', 0)) * (Position / (Max - Min)))
          else if Control is TTntEdit then
            Selected := TTntEdit(Control).Text;
          Config.ApplyProperty(TOSWParserStruct(Control.Tag).ReadAsString('Name', ''), Selected);
        end;
    end;
end;
{ @end $8EC080 }

procedure TFormConfig.SetupShadow(Level: Integer);
var
  Control: TWinControl;
begin
  Control := GetWinControlByName('ShadowMap');
  if Control is TTntComboBox then
    if Hardware.GetGLFBOSupport then
      case Level of
        0: TTntComboBox(Control).ItemIndex := TTntComboBox(Control).Items.Count div 2;
        1: TTntComboBox(Control).ItemIndex := TTntComboBox(Control).Items.Count - 1;
        2: TTntComboBox(Control).ItemIndex := TTntComboBox(Control).Items.Count - 1;
      end
    else
      case Level of
        0: TTntComboBox(Control).ItemIndex := 0;
        1: TTntComboBox(Control).ItemIndex := TTntComboBox(Control).Items.Count div 2;
        2: TTntComboBox(Control).ItemIndex := TTntComboBox(Control).Items.Count div 2;
      end;
  Control := GetWinControlByName('ShadowMapEnabled');
  if Control is TTntComboBox then
    if Level = 0 then
      TTntComboBox(Control).ItemIndex := 0
    else if Hardware.GetGLShadowSupport and Hardware.GetGLShadowAmbientSupport and Hardware.GetGLFBOSupport then
      TTntComboBox(Control).ItemIndex := TTntComboBox(Control).Items.Count - 1
    else if Hardware.GetGLShadowSupport and not Hardware.GetGLShadowAmbientSupport and
      Hardware.GetGLFBOSupport and (Level > 1) then
      TTntComboBox(Control).ItemIndex := TTntComboBox(Control).Items.Count - 1
    else
      TTntComboBox(Control).ItemIndex := 0;
  Modified := True;
end;

{ @routine $8EC5F0 IsNumber }
function IsNumber(Key: Char): Boolean;
begin
  case Key of
    '0'..'9': Result := True;
  else
    Result := False;
  end;
end;
{ @end $8EC5F0 }

{ @routine $8EC5FC ExtructWordFromPos }
function ExtructWordFromPos(Renderer: AnsiString; Index: Integer): AnsiString;
begin
  Result := '';
  while (Index <= Length(Renderer)) and (Renderer[Index] <> ' ') do
  begin
    Result := Result + Renderer[Index];
    Inc(Index);
  end;
end;
{ @end $8EC5FC }

{ @routine $8EC688 ParseVendorString }
procedure ParseVendorString(Renderer: AnsiString; var Vendor, Model: AnsiString);
var
  I: Integer;
begin
  Vendor := '';
  Model := '';
  I := 2;
  Vendor := ExtructWordFromPos(Renderer, 1);
  while (I <= Length(Renderer)) and (Renderer[I] <> ' ') do Inc(I);
  while (I <= Length(Renderer)) and not IsNumber(Renderer[I]) do Inc(I);
  if I <= Length(Renderer) then
  begin
    if Renderer[I - 1] <> ' ' then
      Model := Model + Renderer[I - 1];
    while (I <= Length(Renderer)) and IsNumber(Renderer[I]) do
    begin
      Model := Model + Renderer[I];
      Inc(I);
    end;
  end;
end;
{ @end $8EC688 }

function SeriesToNumber(Value: AnsiString): Integer; // @unbound
begin
  if Length(Value) <= 4 then
    Value := StringReplace(LowerCase(Value), 'x', '10', [rfReplaceAll])
  else
    Value := StringReplace(LowerCase(Value), 'x', '1', [rfReplaceAll]);
  Result := StrToIntDef(Value, 0);
end;

{ @routine $8EC7A8 TFormConfig_GetBenchmarkPoints }
function TFormConfig.GetBenchmarkPoints(Progress: TNotifyProgress; UseShaders: Boolean): Integer;
{$IFDEF LINUX}
begin
  Result := 0;
{$ELSE}
var
  ProgramHandle: TOSWProgramHandle;
  VertexSource, FragmentSource: AnsiString;
  Started, Finished, Frequency: Int64;
  FrameCount: Integer;
  BenchmarkForm: TForm;
  DC: HDC;
  Context: TOSWContext;
  Options: TOSWRCOptions;
  StencilBits, AlphaBits, ColorBits: Integer;
  Paint: TPaintStruct;
  Index: Integer;
begin
  Result := 0;
  if (not UseShaders or (GL_ARB_shader_objects and GL_ARB_fragment_shader and
    GL_ARB_vertex_shader and GL_ARB_depth_texture and GL_ARB_shadow)) and
    WGL_ARB_pbuffer and WGL_ARB_pixel_format then
  begin
    BenchmarkForm := TForm.Create(nil);
    BenchmarkForm.Width := 1024;
    BenchmarkForm.Height := 768;
    BeginPaint(BenchmarkForm.Handle, Paint);
    try
      DC := GetDC(BenchmarkForm.Handle);
      Context := OSWContextManager.CreateContext;
      Options := [];
      Options := Options + [rcoDoubleBuffered];
      ColorBits := BenchmarkColorBits[0];
      StencilBits := 0;
      AlphaBits := 0;
      Context.SetOptions(Options);
      Context.SetColorBits(ColorBits);
      Context.SetDepthBits(BenchmarkDepthBits[0]);
      Context.SetStencilBits(StencilBits);
      Context.SetAlphaBits(AlphaBits);
      Context.SetAccumBits(0);
      Context.SetAuxBuffers(0);
      Context.SetAntiAliasing(aaDefault);
      Context.CreateContext(DC);
      Context.Activate;
      wglSwapIntervalEXT(0);
      glViewport(0, 0, BenchmarkForm.Width, BenchmarkForm.Height);
      glMatrixMode($1701);
      glLoadIdentity;
      gluPerspective(45.0, BenchmarkForm.Width / BenchmarkForm.Height, 1.0, 50.0);
      glMatrixMode($1700);
      glLoadIdentity;
      glClearColor(0, 0, 0, 1);
      glClearDepth(1);
      glDepthFunc($0203);
      glBlendFunc($0302, 1);
      glShadeModel($1D01);
      if UseShaders then
      begin
        ProgramHandle := TOSWProgramHandle.Create;
        VertexSource := LoadStringFromFile('.\data\shaders\obj\test.config.vert');
        FragmentSource := LoadStringFromFile('.\data\shaders\obj\test.config.frag');
        ParseVendorGLSLProgram(VertexSource);
        ParseVendorGLSLProgram(FragmentSource);
        ProgramHandle.AllocateHandleDirect;
        ProgramHandle.AddShaderDirect(TOSWVertexShaderHandle, VertexSource, False);
        ProgramHandle.AddShaderDirect(TOSWFragmentShaderHandle, FragmentSource, False);
        ProgramHandle.LinkProgram;
      end;
      OSWCrossPlatform.QueryPerformanceCounter(Started);
      OSWCrossPlatform.QueryPerformanceFrequency(Frequency);
      FrameCount := 0;
      repeat
        glClear($4100);
        glMatrixMode($1700);
        glLoadIdentity;
        glTranslated(0, 0, -2);
        if UseShaders then
          ProgramHandle.UseProgramObject;
        for Index := 1 to BenchmarkTrianglePairs do
        begin
          glBegin(4);
          glNormal3f(0, 0, -1);
          glVertex3f(-1, -1, -Index / 100000);
          glNormal3f(0, 0, -1);
          glVertex3f(1, -1, -Index / 100000);
          glNormal3f(0, 0, -1);
          glVertex3f(1, 1, -Index / 100000);
          glEnd;
          glBegin(4);
          glNormal3f(0, 0, -1);
          glVertex3f(-1, -1, -Index / 100000);
          glNormal3f(0, 0, -1);
          glVertex3f(-1, 1, -Index / 100000);
          glNormal3f(0, 0, -1);
          glVertex3f(1, 1, -Index / 100000);
          glEnd;
        end;
        if UseShaders then
          ProgramHandle.EndUseProgramObject;
        SwapBuffers(DC);
        Inc(FrameCount);
        OSWCrossPlatform.QueryPerformanceCounter(Finished);
        if Assigned(Progress) then
          Progress(Self, (Finished - Started) / Frequency / BenchmarkDuration);
      until (Finished - Started) / Frequency >= BenchmarkDuration;
      if UseShaders then
      begin
        ProgramHandle.DestroyHandleDirect;
        ProgramHandle.Free;
      end;
      Context.Deactivate;
      Context.Destroy;
    except
    end;
    EndPaint(BenchmarkForm.Handle, Paint);
    BenchmarkForm.Free;
    Result := OSWGeometry.Round((BenchmarkTrianglePairs * FrameCount * 2) / ((Finished - Started) / Frequency));
  end;
{$ENDIF}
end;
{ @end $8EC7A8 }

{ @routine $8ECDE8 TFormConfig_NotifyProgress }
procedure TFormConfig.NotifyProgress(Sender: TObject; Value: Single);
begin
  ProgressForm.SetProgress(Value);
  Application.ProcessMessages;
end;
{ @end $8ECDE8 }

{ @routine $8ECE08 TFormConfig_DetectLevel }
function TFormConfig.DetectLevel: Integer;
var
  Vendor, Model: AnsiString;

  function ExtructVendor(const Renderer: AnsiString): AnsiString;
  begin
    if (Pos('ati', LowerCase(Renderer)) > 0) or (Pos('radeon', LowerCase(Renderer)) > 0) then
      Result := 'Radeon'
    else if (Pos('nvidia', LowerCase(Renderer)) > 0) or (Pos('geforce', LowerCase(Renderer)) > 0) then
      Result := 'GeForce';
  end;
begin
  {$IFDEF LINUX}
  RAMScore := 2;
  {$ELSE}
  if Hardware.TotalPhysicalMemory / 1024 / 1024 < 640 then
    RAMScore := 0
  else if Hardware.TotalPhysicalMemory / 1024 / 1024 > 1000 then
    RAMScore := 2
  else
    RAMScore := 1;
  {$ENDIF}
  if (Hardware.MaxMhz < 2000) and (Hardware.NumCores <= 1) and (Hardware.NumLogicalProc <= 1) then
    CPUScore := 0
  else if (Hardware.MaxMhz < 2500) and (Hardware.NumCores <= 1) and (Hardware.NumLogicalProc <= 1) then
    CPUScore := 1
  else
    CPUScore := 2;
  Vendor := '';
  Model := '';
  ParseVendorString(Hardware.GLRenderer, Vendor, Model);
  Result := Min(CPUScore, RAMScore);
end;
{ @end $8ECE08 }

{ @routine $8ECF44 TFormConfig_GetTabByName }
function TFormConfig.GetTabByName(const Name: AnsiString; Default: TTntTabSheet): TTntTabSheet;
var
  I: Integer;
begin
  for I := PageControl.PageCount - 1 downto 0 do
    if SameText(PageControl.Pages[I].Name, Name) then
    begin
      Result := TTntTabSheet(PageControl.Pages[I]);
      Exit;
    end;
  Result := Default;
end;
{ @end $8ECF44 }

{ @routine $8ED038 TFormConfig_InitConfigPage }
procedure TFormConfig.InitConfigPage;
var
  FileName: AnsiString;
  Parser: TOSWParserEx;
  I, Order, Earlier: Integer;
  Option: TOSWParserStruct;
  Page: TTabSheet;
  Control, Other: TControl;
  Container: TComponent;
  J, K: Integer;

  // @nested $8ECF98 InitConfigFromParams
  procedure InitConfigFromParams(Name: AnsiString; Settings: TOSWParserStruct); // @addr $8ECF98
  var
    Index: Integer;
    Key, Value: AnsiString;
  begin
    Index := 0;
    repeat
      Index := GetAppParamCom(Name, Index + 1);
      if Index > 0 then
      begin
        Key := GetAppParamVal(Index, 1);
        Value := GetAppParamVal(Index, 2);
        Settings.WriteAsString(Key, Value);
        Modified := True;
      end;
    until Index = -1;
  end;
begin
  EditActiveProfile.Text := Trim(EditActiveProfile.Text);
  if EditActiveProfile.Text = '' then
  begin
    ConfigMessageDlg(Text('CFG.INVALID.PROFILE.NAME'), Text('CFG.INVALID.PROFILE.NAME.TITLE'),
      mtCustom, [mbOK]);
    Exit;
  end;
  {$IFDEF LINUX}
  TabSheetSetupConfig.TabVisible := True;
  TabSheetSelectProfile.TabVisible := False;
  {$ENDIF}
  PageControlSetupStep.ActivePage := TabSheetSetupConfig;
  Config.ProfileName := EditActiveProfile.Text;
  Config.LoadConfig(ConfigResourcePath);
  if Config.FormWidth > 0 then ClientWidth := Config.FormWidth;
  if Config.FormHeight > 0 then ClientHeight := Config.FormHeight;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromFile(MainProjectPath);
  if Parser.GetCount = 0 then Parser.AddSection(nil, '', '', '');
  FileName := Parser.GetSection(0).ReadAsString('Resource.LoadFromFile', '');
  if not Config.UseGameDirectory and FileExists(Config.ResourceFileName) then
    FileName := Config.ResourceFileName;
  Parser.LoadFromFile(FileName);
  if Parser.GetCount = 0 then
  begin
    Parser.AddSection(nil, '', '', '');
    Modified := True;
  end;
  if GetAppParamExist then InitConfigFromParams('res', Parser.GetSection(0));
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  gIntRegister0 := ScriptObjToHandle(Parser.GetSection(0));
  {$ELSE}
  gIntRegister0 := PtrInt(Parser.GetSection(0));
  {$ENDIF}{$ENDIF}
  DMScript.EvaluateFile(Parser.GetSection(0).ReadAsString('OnLoadScriptFileName', ''));
  gIntRegister0 := 0;
  for I := 0 to Config.GetResourceCount - 1 do
  begin
    Option := Config.GetResourceStructByIndex(I);
    InitItemComponent(Option, GetTabByName(Option.ReadAsString('Tab', ''), TabSheetVideo),
      Parser.GetSection(0), Config.GetResourceStatic, nil);
  end;
  Parser.LoadFromFile(Config.EngineFileName);
  if Parser.GetCount = 0 then
  begin
    Parser.AddSection(nil, '', '', '');
    Modified := True;
  end;
  if GetAppParamExist and (GetAppParamCom('eng', 1) > 0) then
  begin
    if Parser.GetSection(0).GetChild('Engine') = nil then Parser.GetSection(0).AddChild('Engine');
    InitConfigFromParams('eng', Parser.GetSection(0).GetChild('Engine'));
  end;
  for I := 0 to Config.GetEngineCount - 1 do
  begin
    Option := Config.GetEngineStructByIndex(I);
    InitItemComponent(Option, GetTabByName(Option.ReadAsString('Tab', ''), TabSheetVideo),
      Parser.GetSection(0).GetChild('Engine'), Config.GetEngineStatic, nil);
  end;
  Parser.LoadFromFile(Config.DataFileName);
  if Parser.GetCount = 0 then
  begin
    Parser.AddSection(nil, '', '', '');
    Modified := True;
  end;
  if GetAppParamExist and (GetAppParamCom('var', 1) > 0) then
  begin
    if Parser.GetSection(0).GetChild('Variables') = nil then Parser.GetSection(0).AddChild('Variables');
    InitConfigFromParams('var', Parser.GetSection(0).GetChild('Variables'));
    Parser.SaveToFile(Config.DataFileName);
  end;
  for I := 0 to Config.GetGameCount - 1 do
  begin
    Option := Config.GetGameStructByIndex(I);
    InitItemComponent(Option, GetTabByName(Option.ReadAsString('Tab', ''), TabSheetVideo),
      Parser.GetSection(0).GetChild('Variables'), Config.GetGameStatic, Config.GetGameLocale);
  end;
  for I := PageControl.PageCount - 1 downto 0 do
  begin
    Page := PageControl.Pages[I];
    if (Page.Tag <> 0) and (TObject(Page.Tag) is TControl) then
      Container := TControl(Page.Tag)
    else
      Container := Page;
    for Order := 0 to Container.ComponentCount - 1 do
      for J := 0 to Container.ComponentCount - 1 do
      begin
        if not (Container.Components[J] is TControl) then Continue;
        Earlier := 0;
        Control := TControl(Container.Components[J]);
        if (Control.Tag = 0) or not (TObject(Control.Tag) is TOSWParserStruct) then Continue;
        for K := 0 to Container.ComponentCount - 1 do
          if K <> J then
            if Container.Components[K] is TControl then
            begin
              Other := TControl(Container.Components[K]);
              if (Other.Tag <> 0) and (TObject(Other.Tag) is TOSWParserStruct) and
                (Other.Top < Control.Top) then Inc(Earlier);
            end;
        if (Earlier = Order) and (Control is TWinControl) then
          TWinControl(Control).TabOrder := Order;
      end;
  end;
  Parser.Free;
end;
{ @end $8ED038 }

{ @routine $8ED914 TFormConfig_InitSelectProfilePage }
procedure TFormConfig.InitSelectProfilePage;
var
  Search: TSearchRec;
  I: Integer;
  Directory: AnsiString;
begin
  {$IFDEF LINUX}
  TabSheetSetupConfig.TabVisible := False;
  TabSheetSelectProfile.TabVisible := True;
  {$ENDIF}
  PageControlSetupStep.ActivePage := TabSheetSelectProfile;
  ListBoxProfiles.Clear;
  if Config.UseGameDirectory then
    Directory := GameProfilesPath
  else
    Directory := OSWGetAppSaveDirectoryPath + 'profiles' + PathDelim;
  if FindFirst(Directory + '*', faDirectory, Search) = 0 then
  begin
    repeat
      if ((Search.Attr and faDirectory) = faDirectory) and (Search.Name <> '.') and
         (Search.Name <> '..') and
         (FileStreamExists(Directory + Search.Name + PathDelim + 'profile.cfg') or
          FileStreamExists(Directory + Search.Name + PathDelim + 'profile.dat')) then
        ListBoxProfiles.Items.Add(Search.Name);
    until FindNext(Search) <> 0;
    FindClose(Search);
  end;
  for I := ListBoxProfiles.Count - 1 downto 0 do
    if SameText(ListBoxProfiles.Items[I], EditActiveProfile.Text) then
    begin
      ListBoxProfiles.ItemIndex := I;
      Break;
    end;
  Modified := False;
end;
{ @end $8ED914 }

{ @routine $8EDC94 TFormConfig_ButtonSelectProfileClick }
procedure TFormConfig.ButtonSelectProfileClick(Sender: TObject);
begin
  InitConfigPage;
end;
{ @end $8EDC94 }

{ @routine $8EDC9C TFormConfig_ListBoxProfilesClick }
procedure TFormConfig.ListBoxProfilesClick(Sender: TObject);
begin
  EditActiveProfile.Text := ListBoxProfiles.Items[ListBoxProfiles.ItemIndex];
  Modified := True;
end;
{ @end $8EDC9C }

{ @routine $8EDD0C TFormConfig_EditActiveProfileKeyPress }
procedure TFormConfig.EditActiveProfileKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in ['"', '*', '.', '/', ':', '<', '>', '?', '\', '|'] then
    Key := #0
  else
    Modified := True;
end;
{ @end $8EDD0C }

{ @routine $8EDD3C TFormConfig_ListBoxProfilesDblClick }
procedure TFormConfig.ListBoxProfilesDblClick(Sender: TObject);
begin
  ButtonSelectProfile.Click;
end;
{ @end $8EDD3C }

{ @routine $8EDD50 TFormConfig_GetWinControlByName }
function TFormConfig.GetWinControlByName(const ControlName: AnsiString): TWinControl;
var
  I, J: Integer;
  Page, Container: TWinControl;
begin
  for I := PageControl.PageCount - 1 downto 0 do
  begin
    Page := PageControl.Pages[I];
    if (Page.Tag <> 0) and (TObject(Page.Tag) is TWinControl) then
      Container := TWinControl(Page.Tag)
    else
      Container := Page;
    for J := Container.ComponentCount - 1 downto 0 do
      if (Container.Components[J] is TWinControl) and SameText(Container.Components[J].Name, ControlName) then
      begin
        Result := TWinControl(Container.Components[J]);
        Exit;
      end;
  end;
  Result := nil;
end;
{ @end $8EDD50 }

{ @routine $8EDE08 TFormConfig_GetComponentByName }
function TFormConfig.GetComponentByName(const ControlName: AnsiString): TComponent;
var
  I: Integer;
begin
  for I := ComponentCount - 1 downto 0 do
    if SameText(Components[I].Name, ControlName) then
    begin
      Result := Components[I];
      Exit;
    end;
  Result := nil;
end;
{ @end $8EDE08 }

{ @routine $8EDE4C TFormConfig_ShowDetectInfo }
procedure TFormConfig.ShowDetectInfo;
begin
  ShowMessage(' CPU: ' + IntToStr(CPUScore) + ' RAM: ' + IntToStr(RAMScore)
    + ' VideoInd: ' + IntToStr(VideoPreset) + ' VideoPoint: ' + IntToStr(VideoScore)
    + ' dVideoPointSM20: ' + IntToStr(VideoShaderScore));
end;
{ @end $8EDE4C }

{ @routine $8EDF7C TFormConfig_SpeedButtonUltraClick }
procedure TFormConfig.SpeedButtonUltraClick(Sender: TObject);
begin
  SetUltra;
end;
{ @end $8EDF7C }

{ @routine $8EDF84 TFormConfig_SpeedButtonClick }
procedure TFormConfig.SpeedButtonClick(Sender: TObject);
var
  Button: TTntSpeedButton;
begin
  if not (Sender is TTntSpeedButton) then Exit;
  Button := TTntSpeedButton(Sender);
  if (Button.Tag <> 0) and (TObject(Button.Tag) is TOSWParserStruct) then
  begin
    SetParserToForm(TOSWParserStruct(Button.Tag).GetChild('Gui.OnClick'));
    if TOSWParserStruct(Button.Tag).ReadAsBoolean('Gui.OnClickDoAutoDetect', False) then
      SetAuto;
    if TOSWParserStruct(Button.Tag).ReadAsBoolean('Gui.OnClickDoHardwareCompatible', False) then
      DoHardwareCompatible;
  end;
end;
{ @end $8EDF84 }

{$IFDEF FPC}
{$IFNDEF LINUX}
procedure TFormConfig.InitWin64PortTab;
const
  cLeftLabel = 16;
  cLeftCtrl = 215;
  cCtrlWidth = 230;
var
  Y: Integer;
  BtnReset: TButton;

  procedure AddSectionHeader(const Title: AnsiString);
  var
    Lbl: TLabel;
    Line: TBevel;
  begin
    if Y > 12 then
      Inc(Y, 8);
    Lbl := TLabel.Create(FWin64PortBox);
    Lbl.Parent := FWin64PortBox;
    Lbl.Left := cLeftLabel;
    Lbl.Top := Y;
    Lbl.Caption := Title;
    Lbl.Font.Name := 'Tahoma';
    Lbl.Font.Style := [fsBold];
    Lbl.Tag := 0;
    Inc(Y, 18);

    Line := TBevel.Create(FWin64PortBox);
    Line.Parent := FWin64PortBox;
    Line.Left := cLeftLabel;
    Line.Top := Y;
    Line.Width := 440;
    Line.Height := 2;
    Line.Shape := bsTopLine;
    Line.Tag := 0;
    Inc(Y, 8);
  end;

  function AddCheck(const AName, ACaption: AnsiString): TCheckBox;
  begin
    Result := TCheckBox.Create(FWin64PortBox);
    Result.Parent := FWin64PortBox;
    Result.Name := AName;
    Result.Left := cLeftLabel + 8;
    Result.Top := Y;
    Result.Width := 430;
    Result.Height := 20;
    Result.Caption := ACaption;
    Result.Font.Name := 'Tahoma';
    Result.Tag := 0;
    Result.OnClick := Win64PortControlChange;
    Inc(Y, 24);
  end;

  function AddCombo(const AName, ACaption: AnsiString; const Items: array of AnsiString): TComboBox;
  var
    Lbl: TLabel;
    I: Integer;
  begin
    Lbl := TLabel.Create(FWin64PortBox);
    Lbl.Parent := FWin64PortBox;
    Lbl.Left := cLeftLabel + 8;
    Lbl.Top := Y + 3;
    Lbl.Caption := ACaption;
    Lbl.Font.Name := 'Tahoma';
    Lbl.Tag := 0;

    Result := TComboBox.Create(FWin64PortBox);
    Result.Parent := FWin64PortBox;
    Result.Name := AName;
    Result.Left := cLeftCtrl;
    Result.Top := Y;
    Result.Width := cCtrlWidth;
    Result.Style := csDropDownList;
    Result.Font.Name := 'Tahoma';
    Result.Tag := 0;
    for I := Low(Items) to High(Items) do
      Result.Items.Add(Items[I]);
    Result.OnChange := Win64PortControlChange;
    Inc(Y, 28);
  end;

var
  LblZoom: TLabel;
begin
  if FWin64PortReady or (PageControl = nil) then
    Exit;

  FTabSheetWin64Port := TTntTabSheet.Create(Self);
  FTabSheetWin64Port.Name := 'TabSheetWin64Port';
  FTabSheetWin64Port.PageControl := PageControl;
  FTabSheetWin64Port.Caption := 'Win64 Port';
  FTabSheetWin64Port.Tag := 0;

  FWin64PortBox := TScrollBox.Create(FTabSheetWin64Port);
  FWin64PortBox.Name := 'Win64Port_ScrollBox';
  FWin64PortBox.Parent := FTabSheetWin64Port;
  FWin64PortBox.Align := alClient;
  FWin64PortBox.BorderStyle := bsNone;
  FWin64PortBox.HorzScrollBar.Smooth := True;
  FWin64PortBox.VertScrollBar.Smooth := True;
  FWin64PortBox.HorzScrollBar.Tracking := True;
  FWin64PortBox.VertScrollBar.Tracking := True;
  FWin64PortBox.Tag := 0;

  Y := 12;

  AddSectionHeader('Performance & Display');
  FChkScriptJIT64 := AddCheck('Win64Port_ScriptJIT64', 'Enable x64 Script JIT Compiler (ScriptJIT64)');
  FChkFastBoot := AddCheck('Win64Port_FastBoot', 'Enable FastBoot & Skip Intro Splash (FastBoot)');
  FChkShowFpsOverlay := AddCheck('Win64Port_ShowFpsOverlay', 'Show FPS / Frame-Time Overlay');
  FChkBorderlessFullscreen := AddCheck('Win64Port_BorderlessFullscreen', 'Borderless Fullscreen Window (Native Desktop Hz)');
  FCmbRefreshRateHz := AddCombo('Win64Port_RefreshRateHz', 'Refresh Rate (Fullscreen):',
    ['Auto (Highest)', '60 Hz', '75 Hz', '100 Hz', '120 Hz', '144 Hz', '165 Hz', '240 Hz', '360 Hz']);
  FCmbFpsLimit := AddCombo('Win64Port_FpsLimit', 'FPS Limit:',
    ['Unlimited (0)', '60 FPS', '120 FPS', '144 FPS', '240 FPS']);
  FCmbVSyncMode := AddCombo('Win64Port_VSyncMode', 'VSync Mode:',
    ['Off', 'On', 'Adaptive']);

  AddSectionHeader('Audio (OpenAL Soft)');
  FChkAudioDisableHRTF := AddCheck('Win64Port_AudioDisableHRTF', 'Disable HRTF (Stereo Speakers / Panpot)');
  FChkAudioOutputLimiter := AddCheck('Win64Port_AudioOutputLimiter', 'Enable Audio Output Limiter (Anti-Clipping)');
  FCmbAudioMaxVoices := AddCombo('Win64Port_AudioMaxVoices', 'Max Audio Voices:',
    ['64', '128', '256']);

  AddSectionHeader('Camera');
  FChkExtendedCameraZoom := AddCheck('Win64Port_ExtendedCameraZoom', 'Extended Camera Zoom Range');

  LblZoom := TLabel.Create(FWin64PortBox);
  LblZoom.Parent := FWin64PortBox;
  LblZoom.Left := cLeftLabel + 8;
  LblZoom.Top := Y + 5;
  LblZoom.Caption := 'Camera Zoom Speed:';
  LblZoom.Font.Name := 'Tahoma';
  LblZoom.Tag := 0;

  FTrkCameraZoomSpeed := TTrackBar.Create(FWin64PortBox);
  FTrkCameraZoomSpeed.Parent := FWin64PortBox;
  FTrkCameraZoomSpeed.Name := 'Win64Port_CameraZoomSpeed';
  FTrkCameraZoomSpeed.Left := cLeftCtrl;
  FTrkCameraZoomSpeed.Top := Y;
  FTrkCameraZoomSpeed.Width := 180;
  FTrkCameraZoomSpeed.Height := 26;
  FTrkCameraZoomSpeed.Min := 50;
  FTrkCameraZoomSpeed.Max := 300;
  FTrkCameraZoomSpeed.Frequency := 25;
  FTrkCameraZoomSpeed.Tag := 0;
  FTrkCameraZoomSpeed.OnChange := Win64PortZoomSpeedChange;

  FLblCameraZoomSpeedVal := TLabel.Create(FWin64PortBox);
  FLblCameraZoomSpeedVal.Parent := FWin64PortBox;
  FLblCameraZoomSpeedVal.Left := cLeftCtrl + 188;
  FLblCameraZoomSpeedVal.Top := Y + 5;
  FLblCameraZoomSpeedVal.Caption := '1.20x';
  FLblCameraZoomSpeedVal.Font.Name := 'Tahoma';
  FLblCameraZoomSpeedVal.Tag := 0;
  Inc(Y, 32);

  AddSectionHeader('Replay Scrubber & HUD');
  FChkReplayScrubberEnabled := AddCheck('Win64Port_ReplayScrubberEnabled', 'Enable Replay Timeline Scrubber');
  FChkShowReplayHud := AddCheck('Win64Port_ShowReplayHud', 'Show Replay HUD Overlay');
  FCmbReplaySnapshotInterval := AddCombo('Win64Port_ReplaySnapshotInterval', 'Snapshot Interval:',
    ['10 sec', '15 sec', '30 sec', '60 sec']);
  FCmbReplayMaxSnapshots := AddCombo('Win64Port_ReplayMaxSnapshots', 'Max Snapshots:',
    ['16', '32', '48', '64', '120']);

  Inc(Y, 6);
  BtnReset := TButton.Create(FWin64PortBox);
  BtnReset.Parent := FWin64PortBox;
  BtnReset.Name := 'Win64Port_BtnResetDefaults';
  BtnReset.Left := cLeftLabel + 8;
  BtnReset.Top := Y;
  BtnReset.Width := 150;
  BtnReset.Height := 25;
  BtnReset.Caption := 'Reset Win64 Defaults';
  BtnReset.Font.Name := 'Tahoma';
  BtnReset.Tag := 0;
  BtnReset.OnClick := Win64PortResetDefaultsClick;

  FWin64PortReady := True;
  LoadWin64PortControls;
end;

procedure TFormConfig.LoadWin64PortControls;
var
  S: PPortSettings;
  ZoomPos: Integer;
begin
  if not FWin64PortReady then
    Exit;
  S := GetPortSettings;
  FWin64PortUpdating := True;
  try
    FChkScriptJIT64.Checked := S^.ScriptJIT64;
    FChkFastBoot.Checked := S^.FastBoot;
    FChkShowFpsOverlay.Checked := S^.ShowFpsOverlay;
    FChkBorderlessFullscreen.Checked := S^.BorderlessFullscreen;

    case S^.RefreshRateHz of
      60:  FCmbRefreshRateHz.ItemIndex := 1;
      75:  FCmbRefreshRateHz.ItemIndex := 2;
      100: FCmbRefreshRateHz.ItemIndex := 3;
      120: FCmbRefreshRateHz.ItemIndex := 4;
      144: FCmbRefreshRateHz.ItemIndex := 5;
      165: FCmbRefreshRateHz.ItemIndex := 6;
      240: FCmbRefreshRateHz.ItemIndex := 7;
      360: FCmbRefreshRateHz.ItemIndex := 8;
    else
      FCmbRefreshRateHz.ItemIndex := 0;
    end;

    case S^.FpsLimit of
      60:  FCmbFpsLimit.ItemIndex := 1;
      120: FCmbFpsLimit.ItemIndex := 2;
      144: FCmbFpsLimit.ItemIndex := 3;
      240: FCmbFpsLimit.ItemIndex := 4;
    else
      FCmbFpsLimit.ItemIndex := 0;
    end;

    case S^.VSyncMode of
      cVSyncOn:       FCmbVSyncMode.ItemIndex := 1;
      cVSyncAdaptive: FCmbVSyncMode.ItemIndex := 2;
    else
      FCmbVSyncMode.ItemIndex := 0;
    end;

    FChkAudioDisableHRTF.Checked := S^.AudioDisableHRTF;
    FChkAudioOutputLimiter.Checked := S^.AudioOutputLimiter;
    case S^.AudioMaxVoices of
      64:  FCmbAudioMaxVoices.ItemIndex := 0;
      128: FCmbAudioMaxVoices.ItemIndex := 1;
    else
      FCmbAudioMaxVoices.ItemIndex := 2;
    end;

    FChkExtendedCameraZoom.Checked := S^.ExtendedCameraZoom;
    ZoomPos := System.Round(S^.CameraZoomSpeed * 100.0);
    if ZoomPos < 50 then ZoomPos := 50;
    if ZoomPos > 300 then ZoomPos := 300;
    FTrkCameraZoomSpeed.Position := ZoomPos;
    FLblCameraZoomSpeedVal.Caption := Format('%.2fx', [ZoomPos / 100.0]);

    FChkReplayScrubberEnabled.Checked := S^.ReplayScrubberEnabled;
    FChkShowReplayHud.Checked := S^.ShowReplayHud;
    case S^.ReplaySnapshotIntervalSec of
      10: FCmbReplaySnapshotInterval.ItemIndex := 0;
      15: FCmbReplaySnapshotInterval.ItemIndex := 1;
      30: FCmbReplaySnapshotInterval.ItemIndex := 2;
      60: FCmbReplaySnapshotInterval.ItemIndex := 3;
    else
      FCmbReplaySnapshotInterval.ItemIndex := 1;
    end;

    case S^.ReplayMaxSnapshots of
      16:  FCmbReplayMaxSnapshots.ItemIndex := 0;
      32:  FCmbReplayMaxSnapshots.ItemIndex := 1;
      48:  FCmbReplayMaxSnapshots.ItemIndex := 2;
      64:  FCmbReplayMaxSnapshots.ItemIndex := 3;
      120: FCmbReplayMaxSnapshots.ItemIndex := 4;
    else
      FCmbReplayMaxSnapshots.ItemIndex := 2;
    end;
  finally
    FWin64PortUpdating := False;
  end;
end;

procedure TFormConfig.SaveWin64PortControls;
var
  S: PPortSettings;
begin
  if not FWin64PortReady then
    Exit;
  S := GetPortSettings;
  S^.ScriptJIT64 := FChkScriptJIT64.Checked;
  S^.FastBoot := FChkFastBoot.Checked;
  S^.ShowFpsOverlay := FChkShowFpsOverlay.Checked;
  S^.BorderlessFullscreen := FChkBorderlessFullscreen.Checked;

  case FCmbRefreshRateHz.ItemIndex of
    1: S^.RefreshRateHz := 60;
    2: S^.RefreshRateHz := 75;
    3: S^.RefreshRateHz := 100;
    4: S^.RefreshRateHz := 120;
    5: S^.RefreshRateHz := 144;
    6: S^.RefreshRateHz := 165;
    7: S^.RefreshRateHz := 240;
    8: S^.RefreshRateHz := 360;
  else
    S^.RefreshRateHz := 0;
  end;

  case FCmbFpsLimit.ItemIndex of
    1: S^.FpsLimit := 60;
    2: S^.FpsLimit := 120;
    3: S^.FpsLimit := 144;
    4: S^.FpsLimit := 240;
  else
    S^.FpsLimit := 0;
  end;

  case FCmbVSyncMode.ItemIndex of
    1: S^.VSyncMode := cVSyncOn;
    2: S^.VSyncMode := cVSyncAdaptive;
  else
    S^.VSyncMode := cVSyncOff;
  end;

  S^.AudioDisableHRTF := FChkAudioDisableHRTF.Checked;
  S^.AudioOutputLimiter := FChkAudioOutputLimiter.Checked;
  case FCmbAudioMaxVoices.ItemIndex of
    0: S^.AudioMaxVoices := 64;
    1: S^.AudioMaxVoices := 128;
  else
    S^.AudioMaxVoices := 256;
  end;

  S^.ExtendedCameraZoom := FChkExtendedCameraZoom.Checked;
  S^.CameraZoomSpeed := FTrkCameraZoomSpeed.Position / 100.0;

  S^.ReplayScrubberEnabled := FChkReplayScrubberEnabled.Checked;
  S^.ShowReplayHud := FChkShowReplayHud.Checked;
  case FCmbReplaySnapshotInterval.ItemIndex of
    0: S^.ReplaySnapshotIntervalSec := 10;
    1: S^.ReplaySnapshotIntervalSec := 15;
    2: S^.ReplaySnapshotIntervalSec := 30;
    3: S^.ReplaySnapshotIntervalSec := 60;
  else
    S^.ReplaySnapshotIntervalSec := 15;
  end;

  case FCmbReplayMaxSnapshots.ItemIndex of
    0: S^.ReplayMaxSnapshots := 16;
    1: S^.ReplayMaxSnapshots := 32;
    2: S^.ReplayMaxSnapshots := 48;
    3: S^.ReplayMaxSnapshots := 64;
    4: S^.ReplayMaxSnapshots := 120;
  else
    S^.ReplayMaxSnapshots := 48;
  end;

  NormalizePortSettings(S^);
  SavePortSettings(cPortSettingsIniFile);
end;

procedure TFormConfig.Win64PortControlChange(Sender: TObject);
begin
  if not FWin64PortUpdating then
    Modified := True;
end;

procedure TFormConfig.Win64PortZoomSpeedChange(Sender: TObject);
begin
  if Assigned(FLblCameraZoomSpeedVal) and Assigned(FTrkCameraZoomSpeed) then
    FLblCameraZoomSpeedVal.Caption := Format('%.2fx', [FTrkCameraZoomSpeed.Position / 100.0]);
  if not FWin64PortUpdating then
    Modified := True;
end;

procedure TFormConfig.Win64PortResetDefaultsClick(Sender: TObject);
begin
  GetPortSettings^ := DefaultPortSettings;
  LoadWin64PortControls;
  Modified := True;
end;
{$ENDIF}
{$ENDIF}

// @unit-initialization $8EE08C
// @unit-finalization $8EE05C
initialization
end.

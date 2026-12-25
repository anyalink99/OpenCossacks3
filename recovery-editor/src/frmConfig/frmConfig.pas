unit frmConfig;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Buttons,
  TntStdCtrls, TntComCtrls, TntButtons, OSWSerializer, XLocaleTable, XConfig, XHardwareInfo;

type
  // Progress is 0..1
  TTestProgressEvent = procedure(Sender: TObject; Progress: Single) of object;

  TFormConfig = class(TForm)
    ImageBanner: TImage;
    PanelControl: TPanel;
    BevelApplyRun: TBevel;
    BevelBanner: TBevel;
    PanelSelectProfile: TPanel;
    BevelSelectProfile: TBevel;
    PageControlSetupStep: TTntPageControl;
    TabSheetSelectProfile: TTntTabSheet;
    TabSheetSetupConfig: TTntTabSheet;
    SpeedButtonHigh: TTntSpeedButton;
    SpeedButtonMedium: TTntSpeedButton;
    SpeedButtonLow: TTntSpeedButton;
    SpeedButtonAutoDetect: TTntSpeedButton;
    ButtonApplyAndRun: TTntButton;
    PageControl: TTntPageControl;
    TabSheetVideo: TTntTabSheet;
    TabSheetEffects: TTntTabSheet;
    TabSheetControl: TTntTabSheet;
    TabSheetSound: TTntTabSheet;
    TabSheetInterface: TTntTabSheet;
    ButtonSelectProfile: TTntButton;
    LabelProfilesList: TTntLabel;
    LabelActiveProfile: TTntLabel;
    EditActiveProfile: TTntEdit;
    ListBoxProfiles: TTntListBox;
    SpeedButtonUltra: TTntSpeedButton;
    procedure SpeedButtonHighClick(Sender: TObject);
    procedure SpeedButtonMediumClick(Sender: TObject);
    procedure SpeedButtonLowClick(Sender: TObject);
    procedure SpeedButtonAutoDetectClick(Sender: TObject);
    procedure ButtonApplyAndRunClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ItemChange(Sender: TObject);
    procedure ButtonSelectProfileClick(Sender: TObject);
    procedure ListBoxProfilesClick(Sender: TObject);
    procedure EditActiveProfileKeyPress(Sender: TObject; var Key: Char);
    procedure ListBoxProfilesDblClick(Sender: TObject);
    procedure SpeedButtonUltraClick(Sender: TObject);
  private
    FLocaleTable: TXLocaleTable;
    FLocaleTableList: TXLocaleTableList;
    FConfig: TXConfig;
    FHardwareInfo: TXHardwareInfo;
    FChanged: Boolean;
    FHardwareInfoLoaded: Boolean;
    FCPULevel: Integer;
    FRAMLevel: Integer;
    FVideoIndex: Integer;
    FVideoPoint: Integer;
    FVideoPointSM20: Integer;
    FShowDetectInfo: Boolean;
    function Translate(const Key: string): WideString;
    procedure SetHardwareCompatible;
    procedure AutoDetect;
    procedure ApplyPreset(Preset: TOSWParserStruct);
    procedure SetHigh;
    procedure SetUltra;
    procedure SetLow;
    procedure SetMedium;
    procedure ApplyAndRun;
    function ShowMessageDialog(const Msg, Title: string; DlgType: TMsgDlgType; Buttons: TMsgDlgButtons): Integer;
    procedure SaveProfile;
    procedure AddSetting(Setting: TOSWParserStruct; Parent: TWinControl; Values, Defaults, Keys: TOSWParserStruct);
    procedure StoreSettings(Owner: TComponent);
    procedure DoTestProgress(Sender: TObject; Progress: Single);
    function DetectSystemLevel: Integer;
    function FindTabSheet(const Name: string; Default: TTabSheet): TTabSheet;
    procedure LoadProfile;
    procedure ListProfiles;
    function FindSettingControl(const Name: string): TWinControl;
    function FindFormComponent(const Name: string): TComponent;
    procedure ShowDetectInfo;
    procedure SettingButtonClick(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

var
  ConfigForm: TFormConfig;

procedure CreateConfigForm;
procedure ReleaseConfigForm;

implementation

uses
  Math, ShellAPI, OSWGeometry, OSWUtils, OSWCrossPlatform, OSWApplicationFileIO, OSWGraphicsFormats, OSWScreen,
  OSWOpenGL, OSWContext, TntClasses, DPIAwareness, XMisc, XDMScript, XDScriptMisc, XDScriptProject, XDScriptParser,
  frmProgress;

{$R *.dfm}

type
  TColorDepth = (cdDefault, cd8bits, cd16bits, cd24bits, cdFloat64bits, cdFloat128bits);
  TDepthPrecision = (dpDefault, dp16bits, dp24bits, dp32bits);

const
  cTestTriangles: Integer = 1000;
  cTestSeconds: Single = 5;
  cColorDepthToColorBits: array[TColorDepth] of Integer = (24, 8, 16, 24, 64, 128);
  cDepthPrecisionToDepthBits: array[TDepthPrecision] of Integer = (24, 16, 24, 32);

  cConfigFile = '.\data\resources\config.res';
  cProjectFile = '.\data\projects\project.main.prj';
  cHeaderFile = '.\data\images\header.bmp';
  cHardwareInfoFile = 'hardware.info';
  cFontName = 'Tahoma';

procedure CreateConfigForm;
begin
  if ConfigForm = nil then
    ConfigForm := TFormConfig.Create(nil);
end;

procedure ReleaseConfigForm;
begin
  if ConfigForm <> nil then
  begin
    ConfigForm.Free;
    ConfigForm := nil;
  end;
end;

constructor TFormConfig.Create(AOwner: TComponent);
var
  FileName, Name: string;
  Value: Boolean;
  Parser: TOSWParserEx;
  Component: TComponent;
  I: Integer;
begin
  SetDPIAware(True);
  SetPerMonitorDPIAware(True);
  inherited Create(AOwner);
  if FileStreamExists(cHeaderFile) then
    TOSWGraphicFormats.LoadPictureFromFileStream(cHeaderFile, ImageBanner.Picture);
  if GetAppParamCom('showdetectinfo', 1) > 0 then
    FShowDetectInfo := True
  else
    FShowDetectInfo := False;
  FLocaleTable := TXLocaleTable.Create;
  FLocaleTableList := TXLocaleTableList.Create;
  FLocaleTableList.LocaleTable := FLocaleTable;
  FLocaleTableList.Field10 := True;
  FConfig := TXConfig.Create;
  FConfig.LoadFromFile(cConfigFile);
  EditActiveProfile.Text := 'player0';
  Parser := TOSWParserEx.Create;
  Parser.LoadFromFile(cProjectFile);
  if Parser.GetCount = 0 then
    Parser.AddSection(nil, '', '', '');
  FConfig.LocalProfiles := Parser.GetSection(0).ReadAsBoolean('SaveToGameRoot', False);
  FHardwareInfo := TXHardwareInfo.Create;
  if FConfig.LocalProfiles then
    FileName := cHardwareInfoFile
  else
    FileName := OSWGetAppSaveDirectoryPath + cHardwareInfoFile;
  FHardwareInfoLoaded := FHardwareInfo.LoadFromFile(FileName);
  if SameText(FHardwareInfo.Version, '2.0') then
  begin
    FileName := Parser.GetSection(0).ReadAsString('Resource.LoadFromFile', '');
    if not FConfig.LocalProfiles and FileExists(FConfig.ResourceFileName) then
      FileName := FConfig.ResourceFileName;
    Parser.LoadFromFile(FileName);
  end
  else
  begin
    Parser.Clear;
    Parser.AddSection(nil, '', '', '');
    Parser.GetSection(0).Assign(FConfig.ResourceStatic, True);
  end;
  if Parser.GetCount = 0 then
    Parser.AddSection(nil, '', '', '');
  IntRegister0 := Parser.GetSection(0);
  DMScript.EvaluateFile(Parser.GetSection(0).ReadAsString('OnLoadScriptFileName', ''));
  IntRegister0 := nil;
  EditActiveProfile.Text := Parser.GetSection(0).ReadAsString('ProfileName', EditActiveProfile.Text);
  FLocaleTable.LoadFromFile(Parser.GetSection(0).ReadAsString('LocaleTableFileName', ''));
  FLocaleTableList.LoadFromTextFile(Parser.GetSection(0).ReadAsString('LocaleTableListFileName', ''));
  Parser.Free;
  Caption := Translate('CFG.TITLE');
  LabelProfilesList.Caption := Translate('CFG.PROFILES.LIST.TITLE');
  LabelActiveProfile.Caption := Translate('CFG.PROFILES.ACTIVE.TITLE');
  ButtonSelectProfile.Caption := Translate('CFG.PROFILES.SELECT');
  TabSheetVideo.Caption := Translate('GUI.OPTIONS.TAB.VIDEO');
  TabSheetEffects.Caption := Translate('GUI.OPTIONS.TAB.EFFECTS');
  TabSheetControl.Caption := Translate('GUI.OPTIONS.TAB.CONTROL');
  TabSheetSound.Caption := Translate('GUI.OPTIONS.TAB.AUDIO');
  TabSheetInterface.Caption := Translate('GUI.OPTIONS.TAB.INTERFACE');
  SpeedButtonUltra.Caption := Translate('GUI.SET.ULTRA');
  SpeedButtonHigh.Caption := Translate('GUI.SET.HIGH');
  SpeedButtonMedium.Caption := Translate('GUI.SET.MEDIUM');
  SpeedButtonLow.Caption := Translate('GUI.SET.LOW');
  SpeedButtonAutoDetect.Caption := Translate('GUI.SET.AUTODETECT');
  ButtonApplyAndRun.Caption := Translate('GUI.APPLY.AND.RUN');
  for I := 0 to FConfig.FormVisibleCount - 1 do
  begin
    Name := FConfig.FormVisible(I).Name;
    Value := FConfig.FormVisible(I).AsBoolean;
    Component := FindFormComponent(Name);
    if Component <> nil then
      if Component is TTntTabSheet then
        TTntTabSheet(Component).TabVisible := Value
      else if Component is TTntSpeedButton then
        TTntSpeedButton(Component).Visible := Value
      else if Component is TBevel then
        TBevel(Component).Visible := Value;
  end;
  ListProfiles;
end;

destructor TFormConfig.Destroy;
begin
  if FLocaleTable <> nil then
    FreeAndNil(FLocaleTable);
  if FLocaleTableList <> nil then
    FreeAndNil(FLocaleTableList);
  if FConfig <> nil then
    FreeAndNil(FConfig);
  if FHardwareInfo <> nil then
    FreeAndNil(FHardwareInfo);
  inherited Destroy;
end;

function TFormConfig.Translate(const Key: string): WideString;
begin
  if FConfig.FormLocale = '' then
    Result := FLocaleTable.ValueByKey[Key]
  else
    Result := FLocaleTableList.GetValues(FConfig.FormLocale, Key, FLocaleTableList.Field10);
  if Result = '' then
    Result := Key;
  Result := StringReplace(Result, #13#10, ' ', [rfReplaceAll, rfIgnoreCase]);
  Result := StringReplace(Result, #10#13, ' ', [rfReplaceAll, rfIgnoreCase]);
end;

procedure TFormConfig.SetHardwareCompatible;
var
  Control: TWinControl;
begin
  if FHardwareInfo.FBOSupported and FHardwareInfo.GLSLSupported then
    Exit;
  Control := FindSettingControl('HDRType');
  if Control is TTntComboBox then
    TTntComboBox(Control).ItemIndex := 0;
  Control := FindSettingControl('ShaderType');
  if Control is TTntComboBox then
    TTntComboBox(Control).ItemIndex := 0;
  Control := FindSettingControl('ShadowMapEnabled');
  if Control is TTntComboBox then
    TTntComboBox(Control).ItemIndex := 0;
  Control := FindSettingControl('WaterReflection');
  if Control is TTntComboBox then
    TTntComboBox(Control).ItemIndex := 0;
end;

function TestRendering(Sender: TObject; UseShaders: Boolean; OnProgress: TTestProgressEvent): Integer; forward;

procedure TFormConfig.AutoDetect;
var
  Level: Integer;
begin
  Level := DetectSystemLevel;
  ProgressForm.Show;
  ProgressForm.Caption := Translate('CFG.PROGRESS.CAPTION');
  FVideoPoint := TestRendering(Self, False, DoTestProgress);
  FVideoPointSM20 := TestRendering(Self, True, DoTestProgress);
  ProgressForm.Hide;
  if (Level > FConfig.UltraSystemLevel) and (FConfig.UltraVideoPoint < FVideoPoint) and
    (FConfig.UltraVideoPointSM20 < FVideoPointSM20) then
  begin
    FVideoIndex := 3;
    SetUltra;
  end
  else if (Level > FConfig.HighSystemLevel) and (FConfig.HighVideoPoint < FVideoPoint) and
    (FConfig.HighVideoPointSM20 < FVideoPointSM20) then
  begin
    FVideoIndex := 2;
    SetHigh;
  end
  else if (Level > FConfig.MediumSystemLevel) and (FConfig.MediumVideoPoint < FVideoPoint) and
    (FConfig.MediumVideoPointSM20 < FVideoPointSM20) then
  begin
    FVideoIndex := 1;
    SetMedium;
  end
  else
  begin
    FVideoIndex := 0;
    SetLow;
  end;
  SetHardwareCompatible;
  if FShowDetectInfo then
    ShowDetectInfo;
end;

procedure TFormConfig.ApplyPreset(Preset: TOSWParserStruct);
var
  Name, Value: string;
  I, J, Index: Integer;
  MaxValue, MinValue, NewValue: Single;
  Item, Items, SubItem: TOSWParserStruct;
  Control: TWinControl;
begin
  if Preset <> nil then
    for I := 0 to Preset.GetCount - 1 do
    begin
      Item := Preset.GetChildByIndex(I);
      Name := Item.Name;
      Value := Item.Value;
      Control := FindSettingControl(Name);
      if (Control <> nil) and (Control.Tag <> 0) and (TObject(Control.Tag) is TOSWParserStruct) then
      begin
        if Control is TTntEdit then
        begin
          TTntEdit(Control).Text := Translate(Value);
          FChanged := True;
        end
        else if Control is TTntComboBox then
        begin
          Index := -1;
          Items := TOSWParserStruct(Control.Tag).GetChild('Values');
          if Items <> nil then
            for J := 0 to Items.GetCount - 1 do
            begin
              SubItem := Items.GetChildByIndex(J);
              if SameText(Value, SubItem.ReadAsString('value', '')) then
              begin
                Index := J;
                Break;
              end;
            end;
          if (Index >= 0) and (TTntComboBox(Control).Items.Count > Index) then
          begin
            TTntComboBox(Control).ItemIndex := Index;
            FChanged := True;
          end;
        end
        else if Control is TTrackBar then
        begin
          MinValue := TOSWParserStruct(Control.Tag).ReadAsSingle('values.min', 0);
          MaxValue := TOSWParserStruct(Control.Tag).ReadAsSingle('values.max', 100);
          NewValue := StrToFloatDef(Value, 0);
          TTrackBar(Control).Position := OSWGeometry.Round(100 * NewValue / (MaxValue - MinValue));
          FChanged := True;
        end;
      end
      else if (FConfig.ResourceStatic.GetChild(Name) <> nil) and
        (FConfig.ResourceStatic.GetChild(Name).GetCount = 0) then
      begin
        FConfig.ResourceStatic.GetChild(Name).Value := Value;
        FChanged := True;
      end
      else if (FConfig.EngineStatic.GetChild(Name) <> nil) and
        (FConfig.EngineStatic.GetChild(Name).GetCount = 0) then
      begin
        FConfig.EngineStatic.GetChild(Name).Value := Value;
        FChanged := True;
      end
      else if (FConfig.GameStatic.GetChild(Name) <> nil) and
        (FConfig.GameStatic.GetChild(Name).GetCount = 0) then
      begin
        FConfig.GameStatic.GetChild(Name).Value := Value;
        FChanged := True;
      end;
    end;
end;

procedure TFormConfig.SetHigh;
begin
  ApplyPreset(FConfig.FormClick.GetChild('SpeedButtonHigh'));
  SetHardwareCompatible;
  FChanged := True;
end;

procedure TFormConfig.SetUltra;
begin
  ApplyPreset(FConfig.FormClick.GetChild('SpeedButtonUltra'));
  SetHardwareCompatible;
  FChanged := True;
end;

procedure TFormConfig.SetLow;
begin
  ApplyPreset(FConfig.FormClick.GetChild('SpeedButtonLow'));
  SetHardwareCompatible;
  FChanged := True;
end;

procedure TFormConfig.SetMedium;
begin
  ApplyPreset(FConfig.FormClick.GetChild('SpeedButtonMedium'));
  SetHardwareCompatible;
  FChanged := True;
end;

procedure TFormConfig.ApplyAndRun;
begin
  SaveProfile;
  if Self = Application.MainForm then
  begin
    ShellExecute(0, 'open', 'cossacks.exe', nil, nil, SW_SHOWNORMAL);
    OSWCrossPlatform.Sleep(1000);
  end;
  Close;
end;

procedure TFormConfig.SpeedButtonHighClick(Sender: TObject);
begin
  SetHigh;
end;

procedure TFormConfig.SpeedButtonMediumClick(Sender: TObject);
begin
  SetMedium;
end;

procedure TFormConfig.SpeedButtonLowClick(Sender: TObject);
begin
  SetLow;
end;

procedure TFormConfig.SpeedButtonAutoDetectClick(Sender: TObject);
begin
  AutoDetect;
end;

procedure TFormConfig.ButtonApplyAndRunClick(Sender: TObject);
begin
  ApplyAndRun;
  ModalResult := mrOk;
end;

function TFormConfig.ShowMessageDialog(const Msg, Title: string; DlgType: TMsgDlgType;
  Buttons: TMsgDlgButtons): Integer;
var
  Form: TForm;
  I: Integer;
begin
  Form := CreateMessageDialog(Msg, DlgType, Buttons);
  Form.HelpContext := 0;
  Form.HelpFile := '';
  Form.Position := poScreenCenter;
  Form.Caption := Title;
  for I := 0 to Form.ComponentCount - 1 do
    if Form.Components[I] is TButton then
    begin
      if TButton(Form.Components[I]).ModalResult = mrYes then
        TButton(Form.Components[I]).Caption := Translate('CFG.BTN.YES')
      else if TButton(Form.Components[I]).ModalResult = mrNo then
        TButton(Form.Components[I]).Caption := Translate('CFG.BTN.NO')
      else if TButton(Form.Components[I]).ModalResult = mrOk then
        TButton(Form.Components[I]).Caption := Translate('CFG.BTN.OK')
      else if TButton(Form.Components[I]).ModalResult = mrCancel then
        TButton(Form.Components[I]).Caption := Translate('CFG.BTN.CANCEL');
    end;
  Result := Form.ShowModal;
  Form.Free;
end;

procedure TFormConfig.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FChanged then
    case ShowMessageDialog(Translate('CFG.APPLY.CHANGES'), Translate('CFG.APPLY.CHANGES.TITLE'), mtConfirmation,
      [mbYes, mbNo, mbCancel]) of
      mrYes: SaveProfile;
      mrCancel: CanClose := False;
    end;
end;

procedure TFormConfig.SaveProfile;
var
  FileName: string;
  I: Integer;
  Container: TComponent;
begin
  if FConfig.LocalProfiles then
    FileName := cHardwareInfoFile
  else
    FileName := OSWGetAppSaveDirectoryPath + cHardwareInfoFile;
  FHardwareInfo.SaveToFile(FileName);
  for I := PageControl.PageCount - 1 downto 0 do
  begin
    if (PageControl.Pages[I].Tag <> 0) and (TObject(PageControl.Pages[I].Tag) is TWinControl) then
      Container := TComponent(PageControl.Pages[I].Tag)
    else
      Container := PageControl.Pages[I];
    StoreSettings(Container);
  end;
  FConfig.SaveResource('');
  FConfig.SaveProfile('', '');
  FChanged := False;
end;

procedure TFormConfig.ItemChange(Sender: TObject);
begin
  FChanged := True;
end;

// Setting is one entry of config.res. Values holds the values of the profile, Defaults those of config.res and Keys
// the names of the values whose default is a key of the locale table.
procedure TFormConfig.AddSetting(Setting: TOSWParserStruct; Parent: TWinControl;
  Values, Defaults, Keys: TOSWParserStruct);
var
  I, Mode: Integer;
  Gui: TOSWParserStruct;
  Handle: Integer;
  ControlName, Value, ClassText: string;
  Selected: Integer;
  ScrollBox: TScrollBox;
  Control: TComponent;
  CaptionLabel: TTntLabel;
begin
  if (Parent.Tag <> 0) and (TObject(Parent.Tag) is TScrollBox) then
    ScrollBox := TScrollBox(Parent.Tag)
  else
  begin
    ScrollBox := TScrollBox.Create(Parent);
    ScrollBox.Parent := Parent;
    ScrollBox.ParentWindow := Parent.Handle;
    ScrollBox.Name := 'ScrollBox';
    ScrollBox.Align := alClient;
    ScrollBox.BevelEdges := [];
    ScrollBox.BevelInner := bvNone;
    ScrollBox.BevelKind := bkNone;
    ScrollBox.BevelOuter := bvNone;
    ScrollBox.HorzScrollBar.Smooth := True;
    ScrollBox.VertScrollBar.Smooth := True;
    ScrollBox.HorzScrollBar.Tracking := True;
    ScrollBox.VertScrollBar.Tracking := True;
    Parent.Tag := Integer(ScrollBox);
  end;
  ControlName := StringReplace(Setting.ReadAsString('Name', ''), '.', '_', [rfReplaceAll, rfIgnoreCase]);
  Gui := Setting.GetChild('Gui');
  Control := ScrollBox.FindComponent(ControlName);
  if (Control <> nil) or (Gui = nil) then
    Exit;
  ClassText := Gui.ReadAsString('Class', '');
  if SameText(ClassText, 'label') then
  begin
    Control := TTntLabel.Create(ScrollBox);
    with TTntLabel(Control) do
    begin
      Font.Name := cFontName;
      AutoSize := True;
    end;
  end
  else if SameText(ClassText, 'bevelbox') then
  begin
    Control := TBevel.Create(ScrollBox);
    TBevel(Control).Shape := bsBox;
  end
  else if SameText(ClassText, 'bevelline') then
  begin
    Control := TBevel.Create(ScrollBox);
    TBevel(Control).Shape := bsTopLine;
  end
  else if SameText(ClassText, 'button') then
  begin
    Control := TTntSpeedButton.Create(ScrollBox);
    TTntSpeedButton(Control).Font.Name := cFontName;
  end
  else if SameText(ClassText, 'edit') then
  begin
    Control := TTntEdit.Create(ScrollBox);
    TTntEdit(Control).Font.Name := cFontName;
  end
  else if SameText(ClassText, 'list') then
  begin
    Control := TTntComboBox.Create(ScrollBox);
    TTntComboBox(Control).Font.Name := cFontName;
  end
  else if SameText(ClassText, 'slider') then
    Control := TTrackBar.Create(ScrollBox)
  else if SameText(ClassText, 'screenres') then
  begin
    Control := TTntComboBox.Create(ScrollBox);
    TTntComboBox(Control).Font.Name := cFontName;
  end;
  if Control is TControl then
  begin
    with TControl(Control) do
    begin
      Parent := ScrollBox;
      Name := ControlName;
      Height := Gui.ReadAsInteger('Height', 21);
      Width := Gui.ReadAsInteger('Width', Width);
      Left := Gui.ReadAsInteger('Left', 210);
      Top := Gui.ReadAsInteger('Top', Top);
      Tag := Integer(Setting);
      Hint := ClassText;
      ShowHint := False;
      if Control is TTntLabel then
        TTntLabel(Control).Caption := Translate(Gui.ReadAsString('LabelCaption', ''))
      else if Control is TTntSpeedButton then
      begin
        TTntSpeedButton(Control).Caption := Translate(Gui.ReadAsString('ButtonCaption', ''));
        TTntSpeedButton(Control).OnClick := SettingButtonClick;
      end
      else if Control is TTntEdit then
        TTntEdit(Control).Text := ''
      else if Control is TTntComboBox then
      begin
        TTntComboBox(Control).Style := csDropDownList;
        Top := Top - 2;
      end
      else if Control is TTrackBar then
      begin
        TTrackBar(Control).ThumbLength := 10;
        TTrackBar(Control).Max := OSWGeometry.Round(Setting.ReadAsSingle('values.max', 0) * 100);
        TTrackBar(Control).Min := OSWGeometry.Round(Setting.ReadAsSingle('values.min', 0) * 100);
        TTrackBar(Control).Frequency := 10;
      end;
    end;
    if Gui.ReadAsString('Caption', '') <> '' then
    begin
      CaptionLabel := TTntLabel.Create(ScrollBox);
      CaptionLabel.Font.Name := cFontName;
      CaptionLabel.Parent := ScrollBox;
      CaptionLabel.Caption := Translate(Gui.ReadAsString('caption', ''));
      CaptionLabel.AutoSize := False;
      with TControl(Control) do
      begin
        CaptionLabel.Width := Left - 15;
        CaptionLabel.Alignment := taRightJustify;
        CaptionLabel.Left := 0;
        CaptionLabel.Top := Gui.ReadAsInteger('Top', Top);
      end;
    end;
    if SameText(ClassText, 'screenres') then
    begin
      Handle := DScriptParserCreate('_scrres');
      DScriptGetAvailableResolutionsToActiveParser(False, 1024, 768);
      Selected := 0;
      if Values <> nil then
        Values := Values.GetChild(Setting.ReadAsString('Name', ''));
      if (Values = nil) or (Values.ReadAsInteger('Width', 0) = 0) or (Values.ReadAsInteger('Height', 0) = 0) or
        (Values.ReadAsInteger('Frequency', 0) = 0) then
        Mode := GetIndexFromResolution(vVideoModes[0].Width, vVideoModes[0].Height, 32, vVideoModes[0].MaxFrequency)
      else
        Mode := GetIndexFromResolution(Values.ReadAsInteger('Width', 0), Values.ReadAsInteger('Height', 0), 32,
          Values.ReadAsInteger('Frequency', 0));
      for I := 0 to DScriptParserGetCountByHandle(Handle) - 1 do
      begin
        DScriptParserSelectByHandleByIndex(Handle, I);
        TTntComboBox(Control).AddItem(DScriptParserGetValueByKey('Width') + ' x ' +
          DScriptParserGetValueByKey('Height') + ' ' + DScriptParserGetValueByKey('MaxFrequency') + 'HZ',
          TObject(DScriptParserGetIntValueByKey('Index')));
        if DScriptParserGetIntValueByKey('Index') = Mode then
          Selected := TTntComboBox(Control).Items.Count - 1;
      end;
      DScriptParserSelectByHandle(Handle);
      DScriptGetAvailableResolutionsToActiveParser(True, 1024, 768);
      for I := 0 to DScriptParserGetCountByHandle(Handle) - 1 do
      begin
        DScriptParserSelectByHandleByIndex(Handle, I);
        TTntComboBox(Control).AddItem('WS ' + DScriptParserGetValueByKey('Width') + ' x ' +
          DScriptParserGetValueByKey('Height') + ' ' + DScriptParserGetValueByKey('MaxFrequency') + 'HZ',
          TObject(DScriptParserGetIntValueByKey('Index')));
        if DScriptParserGetIntValueByKey('Index') = Mode then
          Selected := TTntComboBox(Control).Items.Count - 1;
      end;
      DScriptParserFreeByHandle(Handle);
      with TTntComboBox(Control) do
      begin
        ItemIndex := Min(Items.Count - 1, Selected);
        OnChange := ItemChange;
      end;
    end
    else
    begin
      Gui := Setting.GetChild('Values');
      if Gui = nil then
        Exit;
      Value := '';
      if (Values <> nil) and (Values.GetCount > 0) then
        Value := Values.ReadAsString(Setting.ReadAsString('Name', ''), '')
      else if (Keys <> nil) and (Keys.GetIndexByValue(Setting.ReadAsString('Name', '')) <> -1) then
        Value := Translate(Defaults.ReadAsString(Setting.ReadAsString('Name', ''), ''))
      else
        Value := Defaults.ReadAsString(Setting.ReadAsString('Name', ''), '');
      if Control is TTntComboBox then
      begin
        Mode := -1;
        for I := 0 to Gui.GetCount - 1 do
        begin
          TTntComboBox(Control).Items.Add(Translate(Gui.GetChildByIndex(I).ReadAsString('key', '')));
          if SameText(Gui.GetChildByIndex(I).ReadAsString('value', ''), Value) then
            Mode := I;
        end;
        with TTntComboBox(Control) do
        begin
          ItemIndex := Min(Items.Count - 1, Max(0, Mode));
          OnChange := ItemChange;
        end;
      end
      else if Control is TTrackBar then
        with TTrackBar(Control) do
        begin
          Position := OSWGeometry.Round(StrToFloatDef(Value, 0) * 100 /
            (Setting.ReadAsSingle('values.max', 100) - Setting.ReadAsSingle('values.min', 0)));
          OnChange := ItemChange;
        end
      else if Control is TTntEdit then
        with TTntEdit(Control) do
        begin
          Text := Value;
          OnChange := ItemChange;
        end;
    end;
  end;
end;

procedure TFormConfig.StoreSettings(Owner: TComponent);
var
  J: Integer;
  Key, NewValue, TypeText, Value: string;
  Item, SubItems, SubItem: TOSWParserStruct;
  I: Integer;
  Control: TWinControl;
begin
  for I := 0 to Owner.ComponentCount - 1 do
    if Owner.Components[I] is TWinControl then
    begin
      Control := TWinControl(Owner.Components[I]);
      if (Control.Tag <> 0) and (TObject(Control.Tag) is TOSWParserStruct) then
      begin
        if SameText(Control.Hint, 'screenres') then
        begin
          if TTntComboBox(Control).ItemIndex >= 0 then
          begin
            FConfig.SetSubValue(TOSWParserStruct(Control.Tag).ReadAsString('Name', ''),
              IntToStr(vVideoModes[Integer(
              TTntComboBox(Control).Items.Objects[TTntComboBox(Control).ItemIndex])].Width),
              '.Width');
            FConfig.SetSubValue(TOSWParserStruct(Control.Tag).ReadAsString('Name', ''),
              IntToStr(vVideoModes[Integer(
              TTntComboBox(Control).Items.Objects[TTntComboBox(Control).ItemIndex])].Height),
              '.Height');
            FConfig.SetSubValue(TOSWParserStruct(Control.Tag).ReadAsString('Name', ''),
              IntToStr(vVideoModes[Integer(
              TTntComboBox(Control).Items.Objects[TTntComboBox(Control).ItemIndex])].MaxFrequency),
              '.Frequency');
          end;
        end
        else
        begin
          Value := '';
          if Control is TTntComboBox then
          begin
            Item := TOSWParserStruct(Control.Tag).GetChild('Values');
            if Item <> nil then
              Item := Item.GetChildByIndex(TTntComboBox(Control).ItemIndex);
            if Item = nil then
              Value := TTntComboBox(Control).Text
            else
            begin
              Value := Item.ReadAsString('key', '');
              SubItems := Item.GetChild('Setting');
              if SubItems <> nil then
                for J := 0 to SubItems.GetCount - 1 do
                begin
                  SubItem := SubItems.GetChildByIndex(J);
                  Key := SubItem.ReadAsString('Name', '');
                  NewValue := SubItem.ReadAsString('Value', '');
                  TypeText := SubItem.ReadAsString('Type', '');
                  if Key <> '' then
                    if SameText(TypeText, 'engine') then
                      FConfig.EngineStatic.WriteAsString(Key, NewValue)
                    else if SameText(TypeText, 'game') then
                      FConfig.GameStatic.WriteAsString(Key, NewValue)
                    else if SameText(TypeText, 'resource') then
                      FConfig.ResourceStatic.WriteAsString(Key, NewValue);
                end;
            end;
          end
          else if Control is TTrackBar then
            Value := FloatToStrDot((TOSWParserStruct(Control.Tag).ReadAsSingle('values.max', 100) -
              TOSWParserStruct(Control.Tag).ReadAsSingle('values.min', 0)) *
              (TTrackBar(Control).Position / (TTrackBar(Control).Max - TTrackBar(Control).Min)))
          else if Control is TTntEdit then
            Value := TTntEdit(Control).Text;
          FConfig.SetValue(TOSWParserStruct(Control.Tag).ReadAsString('Name', ''), Value);
        end;
      end;
    end;
end;

function IsDigit(C: Char): Boolean;
begin
  if C in ['0'..'9'] then
    Result := True
  else
    Result := False;
end;

// The word of S that starts at Index
function GetWord(S: string; Index: Integer): string;
begin
  Result := '';
  while (Index <= Length(S)) and (S[Index] <> ' ') do
  begin
    Result := Result + S[Index];
    Inc(Index);
  end;
end;

// Splits the name of a video card in the vendor and the first number of the model
procedure ParseRenderer(S: string; var Vendor, Model: string);
var
  I: Integer;
begin
  Vendor := '';
  Model := '';
  I := 2;
  Vendor := GetWord(S, 1);
  while (I <= Length(S)) and (S[I] <> ' ') do
    Inc(I);
  while (I <= Length(S)) and not IsDigit(S[I]) do
    Inc(I);
  if I <= Length(S) then
  begin
    if S[I - 1] <> ' ' then
      Model := Model + S[I - 1];
    while (I <= Length(S)) and IsDigit(S[I]) do
    begin
      Model := Model + S[I];
      Inc(I);
    end;
  end;
end;

// Triangles per second in a 1024 x 768 window
function TestRendering(Sender: TObject; UseShaders: Boolean; OnProgress: TTestProgressEvent): Integer;
var
  ShaderProgram: TOSWProgramHandle;
  VertexSource, FragmentSource: string;
  StartTime, CurrentTime, Frequency: Int64;
  Frames: Integer;
  Form: TForm;
  DC: HDC;
  RenderingContext: TOSWContext;
  Options: TOSWRCOptions;
  StencilBits, AlphaBits, ColorBits: Integer;
  PaintStruct: TPaintStruct;
  I: Integer;
begin
  Result := 0;
  if UseShaders and not (GL_ARB_shader_objects and GL_ARB_fragment_shader and GL_ARB_vertex_shader and
    GL_ARB_depth_texture and GL_ARB_shadow) then
    Exit;
  if not (WGL_ARB_pbuffer and WGL_ARB_pixel_format) then
    Exit;
  Form := TForm.Create(nil);
  Form.Width := 1024;
  Form.Height := 768;
  BeginPaint(Form.Handle, PaintStruct);
  try
    DC := GetDC(Form.Handle);
    RenderingContext := OSWContextManager.CreateContext;
    Options := [];
    Options := Options + [rcoDoubleBuffered];
    ColorBits := cColorDepthToColorBits[cdDefault];
    StencilBits := 0;
    AlphaBits := 0;
    RenderingContext.Options := Options;
    RenderingContext.ColorBits := ColorBits;
    RenderingContext.DepthBits := cDepthPrecisionToDepthBits[dpDefault];
    RenderingContext.StencilBits := StencilBits;
    RenderingContext.AlphaBits := AlphaBits;
    RenderingContext.AccumBits := 0;
    RenderingContext.AuxBuffers := 0;
    RenderingContext.AntiAliasing := aaDefault;
    RenderingContext.CreateContext(DC);
    RenderingContext.Activate;
    wglSwapIntervalEXT(0);
    glViewport(0, 0, Form.Width, Form.Height);
    glMatrixMode(GL_PROJECTION);
    glLoadIdentity;
    gluPerspective(45, Form.Width / Form.Height, 1, 50);
    glMatrixMode(GL_MODELVIEW);
    glLoadIdentity;
    glClearColor(0, 0, 0, 1);
    glClearDepth(1);
    glDepthFunc(GL_LEQUAL);
    glBlendFunc(GL_SRC_ALPHA, GL_ONE);
    glShadeModel(GL_SMOOTH);
    if UseShaders then
    begin
      ShaderProgram := TOSWProgramHandle.Create;
      VertexSource := LoadStringFromFile('.\data\shaders\obj\test.config.vert');
      FragmentSource := LoadStringFromFile('.\data\shaders\obj\test.config.frag');
      ParseVendorGlslProgram(VertexSource);
      ParseVendorGlslProgram(FragmentSource);
      ShaderProgram.AllocateHandleDirect;
      ShaderProgram.AddShaderDirect(TOSWVertexShaderHandle, VertexSource);
      ShaderProgram.AddShaderDirect(TOSWFragmentShaderHandle, FragmentSource);
      ShaderProgram.LinkProgram;
    end;
    OSWCrossPlatform.QueryPerformanceCounter(StartTime);
    OSWCrossPlatform.QueryPerformanceFrequency(Frequency);
    Frames := 0;
    repeat
      glClear(GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT);
      glMatrixMode(GL_MODELVIEW);
      glLoadIdentity;
      glTranslated(0, 0, -2);
      if UseShaders then
        ShaderProgram.UseProgramObject;
      for I := 1 to cTestTriangles do
      begin
        glBegin(GL_TRIANGLES);
        glNormal3f(0, 0, -1);
        glVertex3f(-1, -1, -I / 100000);
        glNormal3f(0, 0, -1);
        glVertex3f(1, -1, -I / 100000);
        glNormal3f(0, 0, -1);
        glVertex3f(1, 1, -I / 100000);
        glEnd;
        glBegin(GL_TRIANGLES);
        glNormal3f(0, 0, -1);
        glVertex3f(-1, -1, -I / 100000);
        glNormal3f(0, 0, -1);
        glVertex3f(-1, 1, -I / 100000);
        glNormal3f(0, 0, -1);
        glVertex3f(1, 1, -I / 100000);
        glEnd;
      end;
      if UseShaders then
        ShaderProgram.EndUseProgramObject;
      SwapBuffers(DC);
      Inc(Frames);
      OSWCrossPlatform.QueryPerformanceCounter(CurrentTime);
      if Assigned(OnProgress) then
        OnProgress(Sender, (CurrentTime - StartTime) / Frequency / cTestSeconds);
    until (CurrentTime - StartTime) / Frequency >= cTestSeconds;
    if UseShaders then
    begin
      ShaderProgram.DestroyHandleDirect;
      ShaderProgram.Free;
    end;
    RenderingContext.Deactivate;
    RenderingContext.Destroy;
  except
  end;
  EndPaint(Form.Handle, PaintStruct);
  Form.Free;
  Result := OSWGeometry.Round(cTestTriangles * Frames * 2 / ((CurrentTime - StartTime) / Frequency));
end;

procedure TFormConfig.DoTestProgress(Sender: TObject; Progress: Single);
begin
  ProgressForm.SetProgress(Progress);
  Application.ProcessMessages;
end;

function TFormConfig.DetectSystemLevel: Integer;
var
  Vendor, Model: string;
begin
  if FHardwareInfo.TotalPhys / 1024 / 1024 < 640 then
    FRAMLevel := 0
  else if FHardwareInfo.TotalPhys / 1024 / 1024 > 1000 then
    FRAMLevel := 2
  else
    FRAMLevel := 1;
  if (FHardwareInfo.MaxMhz < 2000) and (FHardwareInfo.NumCores <= 1) and (FHardwareInfo.NumLogicalProc <= 1) then
    FCPULevel := 0
  else if (FHardwareInfo.MaxMhz < 2500) and (FHardwareInfo.NumCores <= 1) and
    (FHardwareInfo.NumLogicalProc <= 1) then
    FCPULevel := 1
  else
    FCPULevel := 2;
  Vendor := '';
  Model := '';
  ParseRenderer(FHardwareInfo.GLRenderer, Vendor, Model);
  Result := Min(FCPULevel, FRAMLevel);
end;

function TFormConfig.FindTabSheet(const Name: string; Default: TTabSheet): TTabSheet;
var
  I: Integer;
begin
  for I := PageControl.PageCount - 1 downto 0 do
    if SameText(PageControl.Pages[I].Name, Name) then
    begin
      Result := PageControl.Pages[I];
      Exit;
    end;
  Result := Default;
end;

procedure TFormConfig.LoadProfile;
var
  FileName: string;
  Parser: TOSWParserEx;
  I, J, Order: Integer;
  Control, Other: TControl;
  Container: TComponent;

  // Takes the values of the command line parameters "<Option> <name> <value>"
  procedure ApplyCommandLine(Option: string; Values: TOSWParserStruct);
  var
    I: Integer;
    Name, Value: string;
  begin
    I := 0;
    repeat
      I := GetAppParamCom(Option, I + 1);
      if I > 0 then
      begin
        Name := GetAppParamVal(I, 1);
        Value := GetAppParamVal(I, 2);
        Values.WriteAsString(Name, Value);
        FChanged := True;
      end;
    until I = -1;
  end;

var
  K, M: Integer;
  Setting: TOSWParserStruct;
  Page: TTabSheet;
begin
  EditActiveProfile.Text := Trim(EditActiveProfile.Text);
  if EditActiveProfile.Text = '' then
  begin
    ShowMessageDialog(Translate('CFG.INVALID.PROFILE.NAME'), Translate('CFG.INVALID.PROFILE.NAME.TITLE'), mtCustom,
      [mbOK]);
    Exit;
  end;
  PageControlSetupStep.ActivePage := TabSheetSetupConfig;
  FConfig.ProfileName := EditActiveProfile.Text;
  FConfig.LoadFromFile(cConfigFile);
  if FConfig.FormWidth > 0 then
    ClientWidth := FConfig.FormWidth;
  if FConfig.FormHeight > 0 then
    ClientHeight := FConfig.FormHeight;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromFile(cProjectFile);
  if Parser.GetCount = 0 then
    Parser.AddSection(nil, '', '', '');
  FileName := Parser.GetSection(0).ReadAsString('Resource.LoadFromFile', '');
  if not FConfig.LocalProfiles and FileExists(FConfig.ResourceFileName) then
    FileName := FConfig.ResourceFileName;
  Parser.LoadFromFile(FileName);
  if Parser.GetCount = 0 then
  begin
    Parser.AddSection(nil, '', '', '');
    FChanged := True;
  end;
  if GetAppParamExist then
    ApplyCommandLine('res', Parser.GetSection(0));
  IntRegister0 := Parser.GetSection(0);
  DMScript.EvaluateFile(Parser.GetSection(0).ReadAsString('OnLoadScriptFileName', ''));
  IntRegister0 := nil;
  for I := 0 to FConfig.ResourceConfigCount - 1 do
  begin
    Setting := FConfig.ResourceConfig(I);
    AddSetting(Setting, FindTabSheet(Setting.ReadAsString('Tab', ''), TabSheetVideo), Parser.GetSection(0),
      FConfig.ResourceStatic, nil);
  end;
  Parser.LoadFromFile(FConfig.EngineFileName);
  if Parser.GetCount = 0 then
  begin
    Parser.AddSection(nil, '', '', '');
    FChanged := True;
  end;
  if GetAppParamExist and (GetAppParamCom('eng', 1) > 0) then
  begin
    if Parser.GetSection(0).GetChild('Engine') = nil then
      Parser.GetSection(0).AddChild('Engine');
    ApplyCommandLine('eng', Parser.GetSection(0).GetChild('Engine'));
  end;
  for I := 0 to FConfig.EngineConfigCount - 1 do
  begin
    Setting := FConfig.EngineConfig(I);
    AddSetting(Setting, FindTabSheet(Setting.ReadAsString('Tab', ''), TabSheetVideo),
      Parser.GetSection(0).GetChild('Engine'), FConfig.EngineStatic, nil);
  end;
  Parser.LoadFromFile(FConfig.GameFileName);
  if Parser.GetCount = 0 then
  begin
    Parser.AddSection(nil, '', '', '');
    FChanged := True;
  end;
  if GetAppParamExist and (GetAppParamCom('var', 1) > 0) then
  begin
    if Parser.GetSection(0).GetChild('Variables') = nil then
      Parser.GetSection(0).AddChild('Variables');
    ApplyCommandLine('var', Parser.GetSection(0).GetChild('Variables'));
    Parser.SaveToFile(FConfig.GameFileName);
  end;
  for I := 0 to FConfig.GameConfigCount - 1 do
  begin
    Setting := FConfig.GameConfig(I);
    AddSetting(Setting, FindTabSheet(Setting.ReadAsString('Tab', ''), TabSheetVideo),
      Parser.GetSection(0).GetChild('Variables'), FConfig.GameStatic, FConfig.GameLocale);
  end;
  // The tab order follows the vertical position
  for I := PageControl.PageCount - 1 downto 0 do
  begin
    Page := PageControl.Pages[I];
    if (Page.Tag <> 0) and (TObject(Page.Tag) is TControl) then
      Container := TComponent(Page.Tag)
    else
      Container := Page;
    for J := 0 to Container.ComponentCount - 1 do
      for K := 0 to Container.ComponentCount - 1 do
      begin
        if not (Container.Components[K] is TControl) then
          Continue;
        Order := 0;
        Control := TControl(Container.Components[K]);
        if (Control.Tag <> 0) and (TObject(Control.Tag) is TOSWParserStruct) then
        begin
          for M := 0 to Container.ComponentCount - 1 do
            if M <> K then
              if Container.Components[M] is TControl then
              begin
                Other := TControl(Container.Components[M]);
                if (Other.Tag <> 0) and (TObject(Other.Tag) is TOSWParserStruct) and (Other.Top < Control.Top) then
                  Inc(Order);
              end;
          if (Order = J) and (Control is TWinControl) then
            TWinControl(Control).TabOrder := J;
        end;
      end;
  end;
  Parser.Free;
end;

procedure TFormConfig.ListProfiles;
var
  Directory: string;
  SearchRec: TSearchRec;
  I: Integer;
begin
  PageControlSetupStep.ActivePage := TabSheetSelectProfile;
  ListBoxProfiles.Clear;
  if FConfig.LocalProfiles then
    Directory := '.\data\profiles\'
  else
    Directory := OSWGetAppSaveDirectoryPath + 'profiles' + '\';
  if FindFirst(Directory + '*', faDirectory, SearchRec) = 0 then
  begin
    repeat
      if ((SearchRec.Attr and faDirectory) = faDirectory) and (SearchRec.Name <> '.') and
        (SearchRec.Name <> '..') then
        if FileStreamExists(Directory + SearchRec.Name + '\' + 'profile.cfg') or
          FileStreamExists(Directory + SearchRec.Name + '\' + 'profile.dat') then
          ListBoxProfiles.Items.Add(SearchRec.Name);
    until FindNext(SearchRec) <> 0;
    SysUtils.FindClose(SearchRec);
  end;
  for I := ListBoxProfiles.Count - 1 downto 0 do
    if SameText(ListBoxProfiles.Items[I], EditActiveProfile.Text) then
    begin
      ListBoxProfiles.ItemIndex := I;
      Break;
    end;
  FChanged := False;
end;

procedure TFormConfig.ButtonSelectProfileClick(Sender: TObject);
begin
  LoadProfile;
end;

procedure TFormConfig.ListBoxProfilesClick(Sender: TObject);
begin
  EditActiveProfile.Text := ListBoxProfiles.Items[ListBoxProfiles.ItemIndex];
  FChanged := True;
end;

procedure TFormConfig.EditActiveProfileKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in ['"', '*', '.', '/', ':', '<', '>', '?', '\', '|'] then
    Key := #0
  else
    FChanged := True;
end;

procedure TFormConfig.ListBoxProfilesDblClick(Sender: TObject);
begin
  ButtonSelectProfile.Click;
end;

function TFormConfig.FindSettingControl(const Name: string): TWinControl;
var
  I, J: Integer;
  Page: TTabSheet;
  Container: TComponent;
begin
  for I := PageControl.PageCount - 1 downto 0 do
  begin
    Page := PageControl.Pages[I];
    if (Page.Tag <> 0) and (TObject(Page.Tag) is TWinControl) then
      Container := TComponent(Page.Tag)
    else
      Container := Page;
    for J := Container.ComponentCount - 1 downto 0 do
      if (Container.Components[J] is TWinControl) and SameText(Container.Components[J].Name, Name) then
      begin
        Result := TWinControl(Container.Components[J]);
        Exit;
      end;
  end;
  Result := nil;
end;

function TFormConfig.FindFormComponent(const Name: string): TComponent;
var
  I: Integer;
begin
  for I := ComponentCount - 1 downto 0 do
    if SameText(Components[I].Name, Name) then
    begin
      Result := Components[I];
      Exit;
    end;
  Result := nil;
end;

procedure TFormConfig.ShowDetectInfo;
begin
  ShowMessage(' CPU: ' + IntToStr(FCPULevel) + ' RAM: ' + IntToStr(FRAMLevel) + ' VideoInd: ' +
    IntToStr(FVideoIndex) + ' VideoPoint: ' + IntToStr(FVideoPoint) + ' dVideoPointSM20: ' +
    IntToStr(FVideoPointSM20));
end;

procedure TFormConfig.SpeedButtonUltraClick(Sender: TObject);
begin
  SetUltra;
end;

procedure TFormConfig.SettingButtonClick(Sender: TObject);
var
  Button: TTntSpeedButton;
begin
  if Sender is TTntSpeedButton then
  begin
    Button := TTntSpeedButton(Sender);
    if (Button.Tag <> 0) and (TObject(Button.Tag) is TOSWParserStruct) then
    begin
      ApplyPreset(TOSWParserStruct(Button.Tag).GetChild('Gui.OnClick'));
      if TOSWParserStruct(Button.Tag).ReadAsBoolean('Gui.OnClickDoAutoDetect', False) then
        AutoDetect;
      if TOSWParserStruct(Button.Tag).ReadAsBoolean('Gui.OnClickDoHardwareCompatible', False) then
        SetHardwareCompatible;
    end;
  end;
end;

end.

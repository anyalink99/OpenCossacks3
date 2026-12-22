unit frmConfig;
{$I oc3.inc}

{ The configuration dialog shown at start (native unit frmConfig, code 0x8E9950..0x8EE094; form resource TFORMCONFIG,
  VMT 0x8E9458, InstanceSize $38C). The layout is the original form resource (frmConfig.lfm); the setting controls
  of the tab sheets are built at run time from data\resources\config.res. Ported from the disassembly of
  decomp/game-g/cossacks.exe (this repository's decomp/ recovery as hints).

  Strings: the original keeps the locale data, profile names and setting values as AnsiString (system code page)
  and the Tnt control texts as WideString. The LCL controls hold UTF-8, so every place where the original converted
  between AnsiString and WideString converts with the system code page (A2W/W2A) and the control texts are
  converted between WideString and UTF-8 (W2U/U2W); the profile files therefore get the same bytes as before. }

interface

uses
  Windows, Messages, Classes, SysUtils, Math, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Buttons,
  Graphics, TntStdCtrls, TntComCtrls, TntButtons, OSWSerializer, XLocaleTable, XConfig, XHardwareInfo;

type
  { the progress event of the video benchmark (Sender = the form, Progress 0..1) }
  TConfigProgressEvent = procedure(Sender: TObject; Progress: Single) of object;

  TFormConfig = class(TForm)
    ImageBanner: TImage;                         { 2F8 }
    PanelControl: TPanel;                        { 2FC }
    BevelApplyRun: TBevel;                       { 300 }
    BevelBanner: TBevel;                         { 304 }
    PanelSelectProfile: TPanel;                  { 308 }
    BevelSelectProfile: TBevel;                  { 30C }
    PageControlSetupStep: TTntPageControl;       { 310 }
    TabSheetSelectProfile: TTntTabSheet;         { 314 }
    TabSheetSetupConfig: TTntTabSheet;           { 318 }
    SpeedButtonHigh: TTntSpeedButton;            { 31C }
    SpeedButtonMedium: TTntSpeedButton;          { 320 }
    SpeedButtonLow: TTntSpeedButton;             { 324 }
    SpeedButtonAutoDetect: TTntSpeedButton;      { 328 }
    ButtonApplyAndRun: TTntButton;               { 32C }
    PageControl: TTntPageControl;                { 330 }
    TabSheetVideo: TTntTabSheet;                 { 334 }
    TabSheetEffects: TTntTabSheet;               { 338 }
    TabSheetControl: TTntTabSheet;               { 33C }
    TabSheetSound: TTntTabSheet;                 { 340 }
    TabSheetInterface: TTntTabSheet;             { 344 }
    ButtonSelectProfile: TTntButton;             { 348 }
    LabelProfilesList: TTntLabel;                { 34C }
    LabelActiveProfile: TTntLabel;               { 350 }
    EditActiveProfile: TTntEdit;                 { 354 }
    ListBoxProfiles: TTntListBox;                { 358 }
    SpeedButtonUltra: TTntSpeedButton;           { 35C }
    procedure SpeedButtonHighClick(Sender: TObject);                         { 0x8EAD0C }
    procedure SpeedButtonMediumClick(Sender: TObject);                       { 0x8EAD14 }
    procedure SpeedButtonLowClick(Sender: TObject);                          { 0x8EAD1C }
    procedure SpeedButtonAutoDetectClick(Sender: TObject);                   { 0x8EAD24 }
    procedure ButtonApplyAndRunClick(Sender: TObject);                       { 0x8EAD2C }
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);        { 0x8EAFB0 }
    procedure ItemChange(Sender: TObject);                                   { 0x8EB1E8 }
    procedure ButtonSelectProfileClick(Sender: TObject);                     { 0x8EDC94 }
    procedure ListBoxProfilesClick(Sender: TObject);                         { 0x8EDC9C }
    procedure EditActiveProfileKeyPress(Sender: TObject; var Key: Char);     { 0x8EDD0C }
    procedure ListBoxProfilesDblClick(Sender: TObject);                      { 0x8EDD3C }
    procedure SpeedButtonUltraClick(Sender: TObject);                        { 0x8EDF7C }
  public
    FLocaleTable: TXLocaleTable;                 { 360 }
    FLocaleTableList: TXLocaleTableList;         { 364 }
    FConfig: TXConfig;                           { 368 }
    FHardwareInfo: TXHardwareInfo;               { 36C }
    FChanged: Boolean;                           { 370 }
    FHardwareInfoLoaded: Boolean;                { 371 }
    FCPULevel: Integer;                          { 374 }
    FRAMLevel: Integer;                          { 378 }
    FVideoIndex: Integer;                        { 37C }
    FVideoPoint: Integer;                        { 380 }
    FVideoPointSM20: Integer;                    { 384 }
    FShowDetectInfo: Boolean;                    { 388 }
    constructor Create(AOwner: TComponent); override;                        { 0x8E998C }
    destructor Destroy; override;                                            { 0x8EA2F0 }
    function Sub_008EA368(const Key: AnsiString): WideString;                { translate a key }
    procedure Sub_008EA4C0;                                                  { hardware compatible settings }
    procedure Sub_008EA5E8;                                                  { auto detect }
    procedure Sub_008EA7C0(Node: TOSWParserStruct);                          { apply a preset }
    procedure Sub_008EAB7C;                                                  { preset high }
    procedure Sub_008EABC8;                                                  { preset ultra }
    procedure Sub_008EAC18;                                                  { preset low }
    procedure Sub_008EAC64;                                                  { preset medium }
    procedure Sub_008EACB4;                                                  { apply and run }
    function Sub_008EAD44(const Msg, Caption: AnsiString; DlgType: TMsgDlgType;
      Buttons: TMsgDlgButtons): Integer;                                     { message dialog }
    procedure Sub_008EB0B8;                                                  { save the profile }
    procedure Sub_008EB1F0(Node: TOSWParserStruct; Parent: TWinControl; Cur, Defaults,
      Keys: TOSWParserStruct);                                               { add a setting control }
    procedure Sub_008EC080(Owner: TComponent);                               { store the control values }
    function Sub_008EC7A8(SM20: Boolean; Callback: TConfigProgressEvent): Integer;  { video benchmark }
    procedure Sub_008ECDE8(Sender: TObject; Progress: Single);              { benchmark progress }
    function Sub_008ECE08: Integer;                                          { CPU/RAM level }
    function Sub_008ECF44(const Name: AnsiString; Default: TTabSheet): TTabSheet;  { page by name }
    procedure Sub_008ED038;                                                  { select the profile }
    procedure Sub_008ED914;                                                  { list the profiles }
    function Sub_008EDD50(const Name: AnsiString): TWinControl;              { setting control by name }
    function Sub_008EDE08(const Name: AnsiString): TComponent;               { component by name }
    procedure Sub_008EDE4C;                                                  { show the detect info }
    procedure Sub_008EDF84(Sender: TObject);                                 { setting button click }
  end;

var
  ConfigForm: TFormConfig = nil;                 { 0x906060 }

const
  { 0x8FB9BC.. }
  cBenchTriangles: Integer = 1000;
  cBenchSeconds: Single = 5;
  cBenchColorBits: Integer = 24;
  cBenchDepthBits: Integer = 24;

procedure Sub_008E9950;                          { create the configuration form }
procedure Sub_008E9970;                          { free it }
function Sub_008EC5F0(C: AnsiChar): Boolean;     { digit }
procedure Sub_008EC5FC(const S: AnsiString; I: Integer; var R: AnsiString);   { word from I }
procedure Sub_008EC688(const S: AnsiString; var A, B: AnsiString);           { first word and first number }

implementation

{$R *.lfm}

uses
  D7Compare, ShellAPI, OSWGeometry, OSWUtils, OSWCrossPlatform, OSWApplicationFileIO, OSWGraphicsFormats, OSWScreen, OSWOpenGL,
  OSWContext, ValueReader, DPIAwareness, XDMScript, XDScriptMisc, XDScriptProject, XDScriptParser, frmProgress;

{ ---- string conversions (see the unit comment) ---- }

function A2W(const S: AnsiString): WideString;
var
  N: Integer;
begin
  Result := '';
  if S = '' then Exit;
  N := MultiByteToWideChar(CP_ACP, 0, PAnsiChar(S), Length(S), nil, 0);
  SetLength(Result, N);
  if N > 0 then MultiByteToWideChar(CP_ACP, 0, PAnsiChar(S), Length(S), PWideChar(Result), N);
end;

function W2A(const W: WideString): AnsiString;
var
  N: Integer;
begin
  Result := '';
  if W = '' then Exit;
  N := WideCharToMultiByte(CP_ACP, 0, PWideChar(W), Length(W), nil, 0, nil, nil);
  SetLength(Result, N);
  if N > 0 then WideCharToMultiByte(CP_ACP, 0, PWideChar(W), Length(W), PAnsiChar(Result), N, nil, nil);
end;

function W2U(const W: WideString): String;
begin
  Result := UTF8Encode(W);
end;

function U2W(const S: String): WideString;
begin
  Result := UTF8Decode(S);
end;

{ an AnsiString (system code page) shown in a LCL control }
function A2U(const S: AnsiString): String;
begin
  Result := UTF8Encode(A2W(S));
end;

{ 0x8E9950 }
procedure Sub_008E9950;
begin
  if ConfigForm <> nil then Exit;
  ConfigForm := TFormConfig.Create(nil);
end;

{ 0x8E9970 }
procedure Sub_008E9970;
begin
  if ConfigForm = nil then Exit;
  ConfigForm.Free;
  ConfigForm := nil;
end;

{ 0x8E998C }
constructor TFormConfig.Create(AOwner: TComponent);
var
  S, Name: AnsiString;
  B: Boolean;
  Ini: TOSWParserEx;
  O: TComponent;
  I: Integer;
begin
  Sub_00607E30(True);
  Sub_00607E5C(True);
  inherited Create(AOwner);
  if Sub_004C3618('.\data\images\header.bmp') then
    TOSWGraphicFormats.Sub_004E659C('.\data\images\header.bmp', ImageBanner.Picture, 0);
  if Sub_0089B520('showdetectinfo', 1) > 0 then FShowDetectInfo := True else FShowDetectInfo := False;
  FLocaleTable := TXLocaleTable.Create;
  FLocaleTableList := TXLocaleTableList.Create;
  FLocaleTableList.FLocaleTable := FLocaleTable;
  FLocaleTableList.FField10 := True;
  FConfig := TXConfig.Create;
  FConfig.Sub_008E8104('.\data\resources\config.res');
  EditActiveProfile.Text := W2U('player0');
  Ini := TOSWParserEx.Create;
  Ini.Sub_008990CC('.\data\projects\project.main.prj');
  if Ini.Sub_0089909C = 0 then Ini.Sub_00899DBC(nil, '', '', '');
  FConfig.LocalProfiles := Ini.Sub_008990A4(0).Sub_008967B4('SaveToGameRoot', False);
  FHardwareInfo := TXHardwareInfo.Create;
  if FConfig.LocalProfiles then
    S := 'hardware.info'
  else
    S := Sub_00891EE0 + 'hardware.info';
  FHardwareInfoLoaded := FHardwareInfo.Sub_008D2F14(S);
  if SameText(FHardwareInfo.FVersion, '2.0') then
  begin
    S := Ini.Sub_008990A4(0).Sub_00896BAC('Resource.LoadFromFile', '');
    if (not FConfig.LocalProfiles) and FileExists(FConfig.Sub_008E8580) then
      S := FConfig.Sub_008E8580;
    Ini.Sub_008990CC(S);
  end
  else
  begin
    Ini.Sub_00898698;
    Ini.Sub_00899DBC(nil, '', '', '');
    Ini.Sub_008990A4(0).Sub_00898270(FConfig.Sub_008E913C, True);
  end;
  if Ini.Sub_0089909C = 0 then Ini.Sub_00899DBC(nil, '', '', '');
  G00904464 := Ini.Sub_008990A4(0);
  S := Ini.Sub_008990A4(0).Sub_00896BAC('OnLoadScriptFileName', '');
  Sub_00705944.Sub_0070ACA0(S);
  G00904464 := nil;
  EditActiveProfile.Text := W2U(A2W(Ini.Sub_008990A4(0).Sub_00896BAC('ProfileName',
    W2A(U2W(EditActiveProfile.Text)))));
  FLocaleTable.Sub_005DDA5C(Ini.Sub_008990A4(0).Sub_00896BAC('LocaleTableFileName', ''));
  FLocaleTableList.Sub_005DE590(Ini.Sub_008990A4(0).Sub_00896BAC('LocaleTableListFileName', ''));
  Ini.Free;
  Caption := A2U(W2A(Sub_008EA368('CFG.TITLE')));
  LabelProfilesList.Caption := W2U(Sub_008EA368('CFG.PROFILES.LIST.TITLE'));
  LabelActiveProfile.Caption := W2U(Sub_008EA368('CFG.PROFILES.ACTIVE.TITLE'));
  ButtonSelectProfile.Caption := W2U(Sub_008EA368('CFG.PROFILES.SELECT'));
  TabSheetVideo.Caption := W2U(Sub_008EA368('GUI.OPTIONS.TAB.VIDEO'));
  TabSheetEffects.Caption := W2U(Sub_008EA368('GUI.OPTIONS.TAB.EFFECTS'));
  TabSheetControl.Caption := W2U(Sub_008EA368('GUI.OPTIONS.TAB.CONTROL'));
  TabSheetSound.Caption := W2U(Sub_008EA368('GUI.OPTIONS.TAB.AUDIO'));
  TabSheetInterface.Caption := W2U(Sub_008EA368('GUI.OPTIONS.TAB.INTERFACE'));
  SpeedButtonUltra.Caption := W2U(Sub_008EA368('GUI.SET.ULTRA'));
  SpeedButtonHigh.Caption := W2U(Sub_008EA368('GUI.SET.HIGH'));
  SpeedButtonMedium.Caption := W2U(Sub_008EA368('GUI.SET.MEDIUM'));
  SpeedButtonLow.Caption := W2U(Sub_008EA368('GUI.SET.LOW'));
  SpeedButtonAutoDetect.Caption := W2U(Sub_008EA368('GUI.SET.AUTODETECT'));
  ButtonApplyAndRun.Caption := W2U(Sub_008EA368('GUI.APPLY.AND.RUN'));
  for I := 0 to FConfig.Sub_008E815C - 1 do
  begin
    Name := FConfig.Sub_008E8254(I).FName;
    B := FConfig.Sub_008E8254(I).Sub_0089554C;
    O := Sub_008EDE08(Name);
    if O <> nil then
      if O is TTntTabSheet then
        TTntTabSheet(O).TabVisible := B
      else if O is TTntSpeedButton then
        TTntSpeedButton(O).Visible := B
      else if O is TBevel then
        TBevel(O).Visible := B;
  end;
  Sub_008ED914;
end;

{ 0x8EA2F0 }
destructor TFormConfig.Destroy;
begin
  if FLocaleTable <> nil then Sub_0089151C(FLocaleTable);
  if FLocaleTableList <> nil then Sub_0089151C(FLocaleTableList);
  if FConfig <> nil then Sub_0089151C(FConfig);
  if FHardwareInfo <> nil then Sub_0089151C(FHardwareInfo);
  inherited Destroy;
end;

{ 0x8EA368: the text of a key (locale table, or the table list with the form locale of config.res); line breaks
  become blanks (through AnsiString as the original) }
function TFormConfig.Sub_008EA368(const Key: AnsiString): WideString;
var
  UseTags: Boolean;
begin
  if FConfig.Sub_008E86A4 = '' then
    Result := A2W(FLocaleTable.Sub_005DDBE8(Key))
  else
  begin
    UseTags := FLocaleTableList.FField10;
    Result := A2W(FLocaleTableList.Sub_005DE22C(FConfig.Sub_008E86A4, Key, UseTags));
  end;
  if Result = '' then Result := A2W(Key);
  Result := A2W(StringReplace(W2A(Result), #13#10, ' ', [rfReplaceAll, rfIgnoreCase]));
  Result := A2W(StringReplace(W2A(Result), #10#13, ' ', [rfReplaceAll, rfIgnoreCase]));
end;

{ 0x8EA4C0: without FBO and GLSL the shader settings go to their first value }
procedure TFormConfig.Sub_008EA4C0;
var
  C: TWinControl;
begin
  if FHardwareInfo.Sub_008D2758 and FHardwareInfo.Sub_008D2760 then Exit;
  C := Sub_008EDD50('HDRType');
  if C is TTntComboBox then TTntComboBox(C).ItemIndex := 0;
  C := Sub_008EDD50('ShaderType');
  if C is TTntComboBox then TTntComboBox(C).ItemIndex := 0;
  C := Sub_008EDD50('ShadowMapEnabled');
  if C is TTntComboBox then TTntComboBox(C).ItemIndex := 0;
  C := Sub_008EDD50('WaterReflection');
  if C is TTntComboBox then TTntComboBox(C).ItemIndex := 0;
end;

{ 0x8EA5E8 }
procedure TFormConfig.Sub_008EA5E8;
var
  N: Integer;
begin
  N := Sub_008ECE08;
  Sub_008E9374.Show;
  Sub_008E9374.Caption := A2U(W2A(Sub_008EA368('CFG.PROGRESS.CAPTION')));
  FVideoPoint := Sub_008EC7A8(False, Sub_008ECDE8);
  FVideoPointSM20 := Sub_008EC7A8(True, Sub_008ECDE8);
  Sub_008E9374.Hide;
  if (N > FConfig.Sub_008E86E4) and (FConfig.Sub_008E8730 < FVideoPoint) and (FConfig.Sub_008E8780 < FVideoPointSM20) then
  begin
    FVideoIndex := 3;
    Sub_008EABC8;
  end
  else if (N > FConfig.Sub_008E87D4) and (FConfig.Sub_008E8820 < FVideoPoint) and (FConfig.Sub_008E8870 < FVideoPointSM20) then
  begin
    FVideoIndex := 2;
    Sub_008EAB7C;
  end
  else if (N > FConfig.Sub_008E88C4) and (FConfig.Sub_008E8910 < FVideoPoint) and (FConfig.Sub_008E8960 < FVideoPointSM20) then
  begin
    FVideoIndex := 1;
    Sub_008EAC64;
  end
  else
  begin
    FVideoIndex := 0;
    Sub_008EAC18;
  end;
  Sub_008EA4C0;
  if FShowDetectInfo then Sub_008EDE4C;
end;

{ 0x8EA7C0: Node lists Name = Value pairs: a setting control takes the value, else a static value of the
  resource/engine/game sections (leaf nodes only) }
procedure TFormConfig.Sub_008EA7C0(Node: TOSWParserStruct);
var
  I, J, Idx: Integer;
  Item, L: TOSWParserStruct;
  Name, Value: AnsiString;
  C: TWinControl;
  VMin, VMax, V: Single;
begin
  if Node = nil then Exit;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    Item := Node.Sub_00895D5C(I);
    Name := Item.FName;
    Value := Item.FValue;
    C := Sub_008EDD50(Name);
    if (C <> nil) and (C.Tag <> 0) and (TObject(PtrUInt(C.Tag)) is TOSWParserStruct) then
    begin
      if C is TTntEdit then
      begin
        TTntEdit(C).Text := W2U(Sub_008EA368(Value));
        FChanged := True;
      end
      else if C is TTntComboBox then
      begin
        Idx := -1;
        L := TOSWParserStruct(PtrUInt(C.Tag)).Sub_008959F8('Values');
        if L <> nil then
          for J := 0 to L.Sub_008959B0 - 1 do
            if SameText(Value, L.Sub_00895D5C(J).Sub_00896BAC('value', '')) then
            begin
              Idx := J;
              Break;
            end;
        if (Idx >= 0) and (TTntComboBox(C).Items.Count > Idx) then
        begin
          TTntComboBox(C).ItemIndex := Idx;
          FChanged := True;
        end;
      end
      else if C is TTrackBar then
      begin
        VMin := TOSWParserStruct(PtrUInt(C.Tag)).Sub_00896B1C('values.min', 0);
        VMax := TOSWParserStruct(PtrUInt(C.Tag)).Sub_00896B1C('values.max', 100);
        V := Sub_0089A5D4(Value, 0);
        TTrackBar(C).Position := Sub_004A6A5C((100 * V) / (VMax - VMin));
        FChanged := True;
      end;
    end
    else if (FConfig.Sub_008E913C.Sub_008959F8(Name) <> nil) and
      (FConfig.Sub_008E913C.Sub_008959F8(Name).Sub_008959B0 = 0) then
    begin
      FConfig.Sub_008E913C.Sub_008959F8(Name).FValue := Value;
      FChanged := True;
    end
    else if (FConfig.Sub_008E906C.Sub_008959F8(Name) <> nil) and
      (FConfig.Sub_008E906C.Sub_008959F8(Name).Sub_008959B0 = 0) then
    begin
      FConfig.Sub_008E906C.Sub_008959F8(Name).FValue := Value;
      FChanged := True;
    end
    else if (FConfig.Sub_008E90B4.Sub_008959F8(Name) <> nil) and
      (FConfig.Sub_008E90B4.Sub_008959F8(Name).Sub_008959B0 = 0) then
    begin
      FConfig.Sub_008E90B4.Sub_008959F8(Name).FValue := Value;
      FChanged := True;
    end;
  end;
end;

{ 0x8EAB7C }
procedure TFormConfig.Sub_008EAB7C;
begin
  Sub_008EA7C0(FConfig.Sub_008E9020.Sub_008959F8('SpeedButtonHigh'));
  Sub_008EA4C0;
  FChanged := True;
end;

{ 0x8EABC8 }
procedure TFormConfig.Sub_008EABC8;
begin
  Sub_008EA7C0(FConfig.Sub_008E9020.Sub_008959F8('SpeedButtonUltra'));
  Sub_008EA4C0;
  FChanged := True;
end;

{ 0x8EAC18 }
procedure TFormConfig.Sub_008EAC18;
begin
  Sub_008EA7C0(FConfig.Sub_008E9020.Sub_008959F8('SpeedButtonLow'));
  Sub_008EA4C0;
  FChanged := True;
end;

{ 0x8EAC64 }
procedure TFormConfig.Sub_008EAC64;
begin
  Sub_008EA7C0(FConfig.Sub_008E9020.Sub_008959F8('SpeedButtonMedium'));
  Sub_008EA4C0;
  FChanged := True;
end;

{ 0x8EACB4: when the dialog is the main form (configuration started alone) the game is started }
procedure TFormConfig.Sub_008EACB4;
begin
  Sub_008EB0B8;
  if Self = Application.MainForm then
  begin
    { PORT: the port's own executable (the original starts 'cossacks.exe') }
    ShellExecuteA(0, 'open', PAnsiChar(AnsiString(ExtractFileName(Application.ExeName))), nil, nil, 1);
    Sub_00891628(1000);
  end;
  Close;
end;

procedure TFormConfig.SpeedButtonHighClick(Sender: TObject);
begin
  Sub_008EAB7C;
end;

procedure TFormConfig.SpeedButtonMediumClick(Sender: TObject);
begin
  Sub_008EAC64;
end;

procedure TFormConfig.SpeedButtonLowClick(Sender: TObject);
begin
  Sub_008EAC18;
end;

procedure TFormConfig.SpeedButtonAutoDetectClick(Sender: TObject);
begin
  Sub_008EA5E8;
end;

procedure TFormConfig.ButtonApplyAndRunClick(Sender: TObject);
begin
  Sub_008EACB4;
  ModalResult := 1;
end;

{ 0x8EAD44: a message dialog with translated button captions. PORT: the LCL dialog buttons are TBitBtn, so the
  check is TCustomButton (the original: TButton) }
function TFormConfig.Sub_008EAD44(const Msg, Caption: AnsiString; DlgType: TMsgDlgType;
  Buttons: TMsgDlgButtons): Integer;
var
  F: TForm;
  I: Integer;
  B: TCustomButton;
begin
  F := CreateMessageDialog(A2U(Msg), DlgType, Buttons);
  F.HelpContext := 0;
  F.HelpFile := '';
  F.Position := poScreenCenter;
  F.Caption := A2U(Caption);
  for I := 0 to F.ComponentCount - 1 do
    if F.Components[I] is TCustomButton then
    begin
      B := TCustomButton(F.Components[I]);
      if B.ModalResult = 6 then
        B.Caption := A2U(W2A(Sub_008EA368('CFG.BTN.YES')))
      else if B.ModalResult = 7 then
        B.Caption := A2U(W2A(Sub_008EA368('CFG.BTN.NO')))
      else if B.ModalResult = 1 then
        B.Caption := A2U(W2A(Sub_008EA368('CFG.BTN.OK')))
      else if B.ModalResult = 2 then
        B.Caption := A2U(W2A(Sub_008EA368('CFG.BTN.CANCEL')));
    end;
  Result := F.ShowModal;
  F.Free;
end;

{ 0x8EAFB0 }
procedure TFormConfig.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  T, M: AnsiString;
begin
  if FChanged then
  begin
    T := W2A(Sub_008EA368('CFG.APPLY.CHANGES.TITLE'));
    M := W2A(Sub_008EA368('CFG.APPLY.CHANGES'));
    case Sub_008EAD44(M, T, mtConfirmation, [mbYes, mbNo, mbCancel]) of
      2: CanClose := False;
      6: Sub_008EB0B8;
    end;
  end;
end;

{ 0x8EB0B8: hardware.info, the control values, config.res and the profile files }
procedure TFormConfig.Sub_008EB0B8;
var
  S: AnsiString;
  I: Integer;
  P: TTabSheet;
begin
  if FConfig.LocalProfiles then
    S := 'hardware.info'
  else
    S := Sub_00891EE0 + 'hardware.info';
  FHardwareInfo.Sub_008D280C(S);
  for I := PageControl.PageCount - 1 downto 0 do
  begin
    P := PageControl.Pages[I];
    if (P.Tag <> 0) and (TObject(PtrUInt(P.Tag)) is TWinControl) then
      Sub_008EC080(TComponent(PtrUInt(P.Tag)))
    else
      Sub_008EC080(P);
  end;
  FConfig.Sub_008E8034('');
  FConfig.Sub_008E7EE0('', '');
  FChanged := False;
end;

{ 0x8EB1E8 }
procedure TFormConfig.ItemChange(Sender: TObject);
begin
  FChanged := True;
end;

{ 0x8EB1F0: one setting control (Node of config.res) in the scroll box of Parent; Cur = the profile values,
  Defaults = the static values, Keys = the locale keys whose defaults are translated }
procedure TFormConfig.Sub_008EB1F0(Node: TOSWParserStruct; Parent: TWinControl; Cur, Defaults,
  Keys: TOSWParserStruct);
var
  SB: TScrollBox;
  CtlName, Cls, Value, S: AnsiString;
  Gui: TOSWParserStruct;
  C: TComponent;
  Ctl: TControl;
  L: TTntLabel;
  H, I, Mode, Sel: Integer;
begin
  if (Parent.Tag <> 0) and (TObject(PtrUInt(Parent.Tag)) is TScrollBox) then
    SB := TScrollBox(PtrUInt(Parent.Tag))
  else
  begin
    SB := TScrollBox.Create(Parent);
    SB.Parent := Parent;
    { PORT: the original also sets ParentWindow := Parent.Handle (no effect while Parent is set) and
      BevelEdges [], BevelInner/BevelOuter bvNone, BevelKind bkNone (the VCL defaults; no LCL properties) }
    Parent.HandleNeeded;
    SB.Name := 'ScrollBox';
    SB.Align := alClient;
    SB.HorzScrollBar.Smooth := True;
    SB.VertScrollBar.Smooth := True;
    SB.HorzScrollBar.Tracking := True;
    SB.VertScrollBar.Tracking := True;
    Parent.Tag := PtrInt(SB);
  end;
  CtlName := StringReplace(Node.Sub_00896BAC('Name', ''), '.', '_', [rfReplaceAll, rfIgnoreCase]);
  Gui := Node.Sub_008959F8('Gui');
  C := SB.FindComponent(CtlName);
  if (C <> nil) or (Gui = nil) then Exit;
  Cls := Gui.Sub_00896BAC('Class', '');
  C := nil;
  if SameText(Cls, 'label') then
  begin
    C := TTntLabel.Create(SB);
    TTntLabel(C).Font.Name := 'Tahoma';
    TTntLabel(C).AutoSize := True;
  end
  else if SameText(Cls, 'bevelbox') then
  begin
    C := TBevel.Create(SB);
    TBevel(C).Shape := bsBox;
  end
  else if SameText(Cls, 'bevelline') then
  begin
    C := TBevel.Create(SB);
    TBevel(C).Shape := bsTopLine;
  end
  else if SameText(Cls, 'button') then
  begin
    C := TTntSpeedButton.Create(SB);
    TTntSpeedButton(C).Font.Name := 'Tahoma';
  end
  else if SameText(Cls, 'edit') then
  begin
    C := TTntEdit.Create(SB);
    TTntEdit(C).Font.Name := 'Tahoma';
  end
  else if SameText(Cls, 'list') then
  begin
    C := TTntComboBox.Create(SB);
    TTntComboBox(C).Font.Name := 'Tahoma';
  end
  else if SameText(Cls, 'slider') then
    C := TTrackBar.Create(SB)
  else if SameText(Cls, 'screenres') then
  begin
    C := TTntComboBox.Create(SB);
    TTntComboBox(C).Font.Name := 'Tahoma';
  end;
  if not (C is TControl) then Exit;
  Ctl := TControl(C);
  Ctl.Parent := SB;
  Ctl.Name := CtlName;
  Ctl.Height := Gui.Sub_00896A8C('Height', 21);
  Ctl.Width := Gui.Sub_00896A8C('Width', Ctl.Width);
  Ctl.Left := Gui.Sub_00896A8C('Left', 210);
  Ctl.Top := Gui.Sub_00896A8C('Top', Ctl.Top);
  Ctl.Tag := PtrInt(Node);
  Ctl.Hint := Cls;
  Ctl.ShowHint := False;
  if C is TTntLabel then
    TTntLabel(C).Caption := W2U(Sub_008EA368(Gui.Sub_00896BAC('LabelCaption', '')))
  else if C is TTntSpeedButton then
  begin
    TTntSpeedButton(C).Caption := W2U(Sub_008EA368(Gui.Sub_00896BAC('ButtonCaption', '')));
    TTntSpeedButton(C).OnClick := Sub_008EDF84;
  end
  else if C is TTntEdit then
    TTntEdit(C).Text := ''
  else if C is TTntComboBox then
  begin
    TTntComboBox(C).Style := csDropDownList;
    Ctl.Top := Ctl.Top - 2;
  end
  else if C is TTrackBar then
  begin
    { PORT: ThumbLength := 10 (no LCL property) }
    TTrackBar(C).Max := Sub_004A6A5C(Node.Sub_00896B1C('values.max', 0) * 100);
    TTrackBar(C).Min := Sub_004A6A5C(Node.Sub_00896B1C('values.min', 0) * 100);
    TTrackBar(C).Frequency := 10;
  end;
  if Gui.Sub_00896BAC('Caption', '') <> '' then
  begin
    L := TTntLabel.Create(SB);
    L.Font.Name := 'Tahoma';
    L.Parent := SB;
    L.Caption := W2U(Sub_008EA368(Gui.Sub_00896BAC('caption', '')));
    L.AutoSize := False;
    L.Width := Ctl.Left - 15;
    L.Alignment := taRightJustify;
    L.Left := 0;
    L.Top := Gui.Sub_00896A8C('Top', Ctl.Top);
  end;
  if SameText(Cls, 'screenres') then
  begin
    H := DScriptParserCreate('_scrres');
    DScriptGetAvailableResolutionsToActiveParser(False, 1024, 768);
    Sel := 0;
    if Cur <> nil then
      Cur := Cur.Sub_008959F8(Node.Sub_00896BAC('Name', ''));
    if (Cur = nil) or (Cur.Sub_00896A8C('Width', 0) = 0) or (Cur.Sub_00896A8C('Height', 0) = 0) or
      (Cur.Sub_00896A8C('Frequency', 0) = 0) then
      Mode := Sub_0057A4BC(vVideoModes[0].Width, vVideoModes[0].Height, 32, vVideoModes[0].MaxFrequency)
    else
      Mode := Sub_0057A4BC(Cur.Sub_00896A8C('Width', 0), Cur.Sub_00896A8C('Height', 0), 32,
        Cur.Sub_00896A8C('Frequency', 0));
    for I := 0 to DScriptParserGetCountByHandle(H) - 1 do
    begin
      DScriptParserSelectByHandleByIndex(H, I);
      S := DScriptParserGetValueByKey('Width') + ' x ' + DScriptParserGetValueByKey('Height') + ' ' + DScriptParserGetValueByKey('MaxFrequency') + 'HZ';
      TTntComboBox(C).AddItem(A2U(S), TObject(PtrInt(DScriptParserGetIntValueByKey('Index'))));
      if DScriptParserGetIntValueByKey('Index') = Mode then
        Sel := TTntComboBox(C).Items.Count - 1;
    end;
    DScriptParserSelectByHandle(H);
    DScriptGetAvailableResolutionsToActiveParser(True, 1024, 768);
    for I := 0 to DScriptParserGetCountByHandle(H) - 1 do
    begin
      DScriptParserSelectByHandleByIndex(H, I);
      S := 'WS ' + DScriptParserGetValueByKey('Width') + ' x ' + DScriptParserGetValueByKey('Height') + ' ' + DScriptParserGetValueByKey('MaxFrequency') + 'HZ';
      TTntComboBox(C).AddItem(A2U(S), TObject(PtrInt(DScriptParserGetIntValueByKey('Index'))));
      if DScriptParserGetIntValueByKey('Index') = Mode then
        Sel := TTntComboBox(C).Items.Count - 1;
    end;
    DScriptParserFreeByHandle(H);
    TTntComboBox(C).ItemIndex := Min(TTntComboBox(C).Items.Count - 1, Sel);
    TTntComboBox(C).OnChange := ItemChange;
  end
  else
  begin
    Gui := Node.Sub_008959F8('Values');
    if Gui = nil then Exit;
    Value := '';
    if (Cur <> nil) and (Cur.Sub_008959B0 > 0) then
      Value := Cur.Sub_00896BAC(Node.Sub_00896BAC('Name', ''), '')
    else if (Keys <> nil) and (Keys.Sub_008984F0(Node.Sub_00896BAC('Name', ''), 0) <> -1) then
      Value := W2A(Sub_008EA368(Defaults.Sub_00896BAC(Node.Sub_00896BAC('Name', ''), '')))
    else
      Value := Defaults.Sub_00896BAC(Node.Sub_00896BAC('Name', ''), '');
    if C is TTntComboBox then
    begin
      Mode := -1;
      for I := 0 to Gui.Sub_008959B0 - 1 do
      begin
        TTntComboBox(C).Items.Add(W2U(Sub_008EA368(Gui.Sub_00895D5C(I).Sub_00896BAC('key', ''))));
        if SameText(Gui.Sub_00895D5C(I).Sub_00896BAC('value', ''), Value) then
          Mode := I;
      end;
      TTntComboBox(C).ItemIndex := Min(TTntComboBox(C).Items.Count - 1, Max(0, Mode));
      TTntComboBox(C).OnChange := ItemChange;
    end
    else if C is TTrackBar then
    begin
      TTrackBar(C).Position := Sub_004A6A5C((Sub_0089A5D4(Value, 0) * 100) /
        (Node.Sub_00896B1C('values.max', 100) - Node.Sub_00896B1C('values.min', 0)));
      TTrackBar(C).OnChange := ItemChange;
    end
    else if C is TTntEdit then
    begin
      TTntEdit(C).Text := W2U(A2W(Value));
      TTntEdit(C).OnChange := ItemChange;
    end;
  end;
end;

{ 0x8EC080: the values of the setting controls of Owner into the config sections. A list stores the 'key' of
  the chosen value (as the original) and its Setting children; a slider stores (max - min) * position ratio. }
procedure TFormConfig.Sub_008EC080(Owner: TComponent);
var
  I, J, Idx: Integer;
  C: TWinControl;
  N, Lst, Item: TOSWParserStruct;
  S, Key, Val, Typ: AnsiString;
  Ex: Extended;
begin
  for I := 0 to Owner.ComponentCount - 1 do
    if Owner.Components[I] is TWinControl then
    begin
      C := TWinControl(Owner.Components[I]);
      if (C.Tag = 0) or not (TObject(PtrUInt(C.Tag)) is TOSWParserStruct) then Continue;
      N := TOSWParserStruct(PtrUInt(C.Tag));
      if SameText(C.Hint, 'screenres') then
      begin
        if TTntComboBox(C).ItemIndex < 0 then Continue;
        Idx := PtrInt(TTntComboBox(C).Items.Objects[TTntComboBox(C).ItemIndex]);
        FConfig.Sub_008E89E4(N.Sub_00896BAC('Name', ''), IntToStr(vVideoModes[Idx].Width), '.Width');
        Idx := PtrInt(TTntComboBox(C).Items.Objects[TTntComboBox(C).ItemIndex]);
        FConfig.Sub_008E89E4(N.Sub_00896BAC('Name', ''), IntToStr(vVideoModes[Idx].Height), '.Height');
        Idx := PtrInt(TTntComboBox(C).Items.Objects[TTntComboBox(C).ItemIndex]);
        FConfig.Sub_008E89E4(N.Sub_00896BAC('Name', ''), IntToStr(vVideoModes[Idx].MaxFrequency), '.Frequency');
      end
      else
      begin
        S := '';
        if C is TTntComboBox then
        begin
          Lst := N.Sub_008959F8('Values');
          if Lst <> nil then Lst := Lst.Sub_00895D5C(TTntComboBox(C).ItemIndex);
          if Lst = nil then
            S := W2A(U2W(TTntComboBox(C).Text))
          else
          begin
            S := Lst.Sub_00896BAC('key', '');
            Lst := Lst.Sub_008959F8('Setting');
            if Lst <> nil then
              for J := 0 to Lst.Sub_008959B0 - 1 do
              begin
                Item := Lst.Sub_00895D5C(J);
                Key := Item.Sub_00896BAC('Name', '');
                Val := Item.Sub_00896BAC('Value', '');
                Typ := Item.Sub_00896BAC('Type', '');
                if Key <> '' then
                  if SameText(Typ, 'engine') then
                    FConfig.Sub_008E906C.Sub_008971C4(Key, Val)
                  else if SameText(Typ, 'game') then
                    FConfig.Sub_008E90B4.Sub_008971C4(Key, Val)
                  else if SameText(Typ, 'resource') then
                    FConfig.Sub_008E913C.Sub_008971C4(Key, Val);
              end;
          end;
        end
        else if C is TTrackBar then
        begin
          Ex := (N.Sub_00896B1C('values.max', 100) - N.Sub_00896B1C('values.min', 0)) *
            (TTrackBar(C).Position / (TTrackBar(C).Max - TTrackBar(C).Min));
          S := Sub_0089A60C(Ex);
        end
        else if C is TTntEdit then
          S := W2A(U2W(TTntEdit(C).Text));
        FConfig.Sub_008E89B4(N.Sub_00896BAC('Name', ''), S);
      end;
    end;
end;

{ 0x8EC5F0 }
function Sub_008EC5F0(C: AnsiChar): Boolean;
begin
  Result := Byte(Ord(C) - $30) < 10;
end;

{ 0x8EC5FC }
procedure Sub_008EC5FC(const S: AnsiString; I: Integer; var R: AnsiString);
begin
  R := '';
  while (I <= Length(S)) and (S[I] <> ' ') do
  begin
    R := R + S[I];
    Inc(I);
  end;
end;

{ 0x8EC688 }
procedure Sub_008EC688(const S: AnsiString; var A, B: AnsiString);
var
  I: Integer;
  T: AnsiString;
begin
  A := '';
  B := '';
  I := 2;
  Sub_008EC5FC(S, 1, T);
  A := T;
  while (I <= Length(S)) and (S[I] <> ' ') do Inc(I);
  while (I <= Length(S)) and not Sub_008EC5F0(S[I]) do Inc(I);
  if I <= Length(S) then
  begin
    if S[I - 1] <> ' ' then B := B + S[I - 1];
    while (I <= Length(S)) and Sub_008EC5F0(S[I]) do
    begin
      B := B + S[I];
      Inc(I);
    end;
  end;
end;

{ 0x8EC7A8: triangles per second of a 1024x768 window for cBenchSeconds (SM20: with the test shader program);
  0 without the needed extensions. All exceptions of the measurement are swallowed (as the original). }
function TFormConfig.Sub_008EC7A8(SM20: Boolean; Callback: TConfigProgressEvent): Integer;
var
  F: TForm;
  PS: TPaintStruct;
  DC: HDC;
  Ctx: TOSWContext;
  Prog: TOSWProgramHandle;
  VS, FS: AnsiString;
  T0, T1, Freq: Int64;
  Frames, I: Integer;
  Z: Single;
begin
  Result := 0;
  if SM20 then
    if (not GL_ARB_shader_objects) or (not GL_ARB_fragment_shader) or (not GL_ARB_vertex_shader) or
      (not GL_ARB_depth_texture) or (not GL_ARB_shadow) then Exit;
  if (not WGL_ARB_pbuffer) or (not WGL_ARB_pixel_format) then Exit;
  Prog := nil;
  Frames := 0;
  T0 := 0;
  T1 := 0;
  Freq := 1;
  { PORT: TForm.Create(nil) in the original; the LCL needs CreateNew for a form without resource }
  F := TForm.CreateNew(nil);
  F.Width := 1024;
  F.Height := 768;
  BeginPaint(F.Handle, PS);
  try
    DC := GetDC(F.Handle);
    Ctx := OSWContextManager.Sub_004C1C18;
    Ctx.Sub_004BFFF8([rcoDoubleBuffered]);
    Ctx.Sub_004BFD70(cBenchColorBits);
    Ctx.Sub_004BFE48(cBenchDepthBits);
    Ctx.Sub_004BFEB4(0);
    Ctx.Sub_004BFDDC(0);
    Ctx.Sub_004BFF20(0);
    Ctx.Sub_004BFF8C(0);
    Ctx.Sub_004C0070(aaDefault);
    Ctx.Sub_004C0110(DC);
    Ctx.Sub_004C0464;
    wglSwapIntervalEXT(0);
    glViewport(0, 0, F.Width, F.Height);
    glMatrixMode($1701);
    glLoadIdentity;
    gluPerspective(45, F.Width / F.Height, 1, 50);
    glMatrixMode($1700);
    glLoadIdentity;
    glClearColor(0, 0, 0, 1);
    glClearDepth(1);
    glDepthFunc($203);
    glBlendFunc($302, 1);
    glShadeModel($1D01);
    if SM20 then
    begin
      Prog := TOSWProgramHandle.Create;
      VS := Sub_0089A764('.\data\shaders\obj\test.config.vert');
      FS := Sub_0089A764('.\data\shaders\obj\test.config.frag');
      Sub_00848410(VS);
      Sub_00848410(FS);
      Prog.Sub_004C0694;
      Prog.Sub_004C0A8C(TOSWVertexShaderHandle, VS, False);
      Prog.Sub_004C0A8C(TOSWFragmentShaderHandle, FS, False);
      Prog.Sub_004C0EB4;
    end;
    Sub_00891630(T0);
    Sub_00891638(Freq);
    Frames := 0;
    repeat
      glClear($4100);
      glMatrixMode($1700);
      glLoadIdentity;
      glTranslated(0, 0, -2);
      if SM20 then Prog.Sub_004C0F5C;
      for I := 1 to cBenchTriangles do
      begin
        glBegin(4);
        glNormal3f(0, 0, -1);
        Z := -I / 100000;
        glVertex3f(-1, -1, Z);
        glNormal3f(0, 0, -1);
        Z := -I / 100000;
        glVertex3f(1, -1, Z);
        glNormal3f(0, 0, -1);
        Z := -I / 100000;
        glVertex3f(1, 1, Z);
        glEnd;
        glBegin(4);
        glNormal3f(0, 0, -1);
        Z := -I / 100000;
        glVertex3f(-1, -1, Z);
        glNormal3f(0, 0, -1);
        Z := -I / 100000;
        glVertex3f(-1, 1, Z);
        glNormal3f(0, 0, -1);
        Z := -I / 100000;
        glVertex3f(1, 1, Z);
        glEnd;
      end;
      if SM20 then Prog.Sub_004C0F6C;
      Windows.SwapBuffers(DC);
      Inc(Frames);
      Sub_00891630(T1);
      if Assigned(Callback) then Callback(Self, ((T1 - T0) / Freq) / cBenchSeconds);
    until NotTrue(((T1 - T0) / Freq) < cBenchSeconds);
    if SM20 then
    begin
      Prog.Sub_004C06A4;
      Prog.Free;
    end;
    Ctx.Sub_004C04C8;
    Ctx.Destroy;
  except
  end;
  EndPaint(F.Handle, PS);
  F.Free;
  Result := Sub_004A6A5C((cBenchTriangles * Frames * 2) / ((T1 - T0) / Freq));
end;

{ 0x8ECDE8 }
procedure TFormConfig.Sub_008ECDE8(Sender: TObject; Progress: Single);
begin
  Sub_008E9374.Sub_008E9398(Progress);
  Application.ProcessMessages;
end;

{ 0x8ECE08 }
function TFormConfig.Sub_008ECE08: Integer;
var
  S1, S2: AnsiString;
begin
  if FHardwareInfo.FTotalPhys / 1024.0 / 1024.0 < 640 then
    FRAMLevel := 0
  else if FHardwareInfo.FTotalPhys / 1024.0 / 1024.0 > 1000 then
    FRAMLevel := 2
  else
    FRAMLevel := 1;
  if (FHardwareInfo.FMaxMhz < 2000) and (Cardinal(FHardwareInfo.FNumCores) <= 1) and
    (Cardinal(FHardwareInfo.FNumLogicalProc) <= 1) then
    FCPULevel := 0
  else if (FHardwareInfo.FMaxMhz < 2500) and (Cardinal(FHardwareInfo.FNumCores) <= 1) and
    (Cardinal(FHardwareInfo.FNumLogicalProc) <= 1) then
    FCPULevel := 1
  else
    FCPULevel := 2;
  S1 := '';
  S2 := '';
  Sub_008EC688(FHardwareInfo.FGLRenderer, S1, S2);
  Result := Min(FCPULevel, FRAMLevel);
end;

{ 0x8ECF44 }
function TFormConfig.Sub_008ECF44(const Name: AnsiString; Default: TTabSheet): TTabSheet;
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

{ 0x8ECF98: the command line values "<Prefix> name value" into X (nested routine of 0x8ED038) }
procedure ApplyCommandLine(Form: TFormConfig; const Prefix: AnsiString; X: TOSWParserStruct);
var
  I: Integer;
  A, B: AnsiString;
begin
  I := 0;
  repeat
    I := Sub_0089B520(Prefix, I + 1);
    if I > 0 then
    begin
      A := Sub_0089B5E4(I, 1);
      B := Sub_0089B5E4(I, 2);
      X.Sub_008971C4(A, B);
      Form.FChanged := True;
    end;
  until I = -1;
end;

{ 0x8ED038: the profile named in the edit: config.res, the resource file, the engine (profile.cfg) and game
  (profile.dat) values and the setting controls; then the tab order by top position }
procedure TFormConfig.Sub_008ED038;
var
  S: AnsiString;
  P: TOSWParserEx;
  I, J, K, M, N: Integer;
  Item: TOSWParserStruct;
  Page: TTabSheet;
  Container: TComponent;
  C1, C2: TControl;
begin
  EditActiveProfile.Text := W2U(Trim(U2W(EditActiveProfile.Text)));
  if U2W(EditActiveProfile.Text) = '' then
  begin
    Sub_008EAD44(W2A(Sub_008EA368('CFG.INVALID.PROFILE.NAME')), W2A(Sub_008EA368('CFG.INVALID.PROFILE.NAME.TITLE')),
      mtCustom, [mbOK]);
    Exit;
  end;
  PageControlSetupStep.ActivePage := TabSheetSetupConfig;
  FConfig.ProfileName := W2A(U2W(EditActiveProfile.Text));
  FConfig.Sub_008E8104('.\data\resources\config.res');
  if FConfig.Sub_008E8630 > 0 then ClientWidth := FConfig.Sub_008E8630;
  if FConfig.Sub_008E8668 > 0 then ClientHeight := FConfig.Sub_008E8668;
  P := TOSWParserEx.Create;
  P.Sub_008990CC('.\data\projects\project.main.prj');
  if P.Sub_0089909C = 0 then P.Sub_00899DBC(nil, '', '', '');
  S := P.Sub_008990A4(0).Sub_00896BAC('Resource.LoadFromFile', '');
  if (not FConfig.LocalProfiles) and FileExists(FConfig.Sub_008E8580) then
    S := FConfig.Sub_008E8580;
  P.Sub_008990CC(S);
  if P.Sub_0089909C = 0 then
  begin
    P.Sub_00899DBC(nil, '', '', '');
    FChanged := True;
  end;
  if Sub_0089B514 then ApplyCommandLine(Self, 'res', P.Sub_008990A4(0));
  G00904464 := P.Sub_008990A4(0);
  S := P.Sub_008990A4(0).Sub_00896BAC('OnLoadScriptFileName', '');
  Sub_00705944.Sub_0070ACA0(S);
  G00904464 := nil;
  for I := 0 to FConfig.Sub_008E8204 - 1 do
  begin
    Item := FConfig.Sub_008E836C(I);
    Sub_008EB1F0(Item, Sub_008ECF44(Item.Sub_00896BAC('Tab', ''), TabSheetVideo), P.Sub_008990A4(0),
      FConfig.Sub_008E913C, nil);
  end;

  P.Sub_008990CC(FConfig.Sub_008E84A4);
  if P.Sub_0089909C = 0 then
  begin
    P.Sub_00899DBC(nil, '', '', '');
    FChanged := True;
  end;
  if Sub_0089B514 and (Sub_0089B520('eng', 1) > 0) then
  begin
    if P.Sub_008990A4(0).Sub_008959F8('Engine') = nil then
      P.Sub_008990A4(0).Sub_00895430('Engine');
    ApplyCommandLine(Self, 'eng', P.Sub_008990A4(0).Sub_008959F8('Engine'));
  end;
  for I := 0 to FConfig.Sub_008E81B4 - 1 do
  begin
    Item := FConfig.Sub_008E82B8(I);
    Sub_008EB1F0(Item, Sub_008ECF44(Item.Sub_00896BAC('Tab', ''), TabSheetVideo),
      P.Sub_008990A4(0).Sub_008959F8('Engine'), FConfig.Sub_008E906C, nil);
  end;

  P.Sub_008990CC(FConfig.Sub_008E83C8);
  if P.Sub_0089909C = 0 then
  begin
    P.Sub_00899DBC(nil, '', '', '');
    FChanged := True;
  end;
  if Sub_0089B514 and (Sub_0089B520('var', 1) > 0) then
  begin
    if P.Sub_008990A4(0).Sub_008959F8('Variables') = nil then
      P.Sub_008990A4(0).Sub_00895430('Variables');
    ApplyCommandLine(Self, 'var', P.Sub_008990A4(0).Sub_008959F8('Variables'));
    P.Sub_0089940C(FConfig.Sub_008E83C8);
  end;
  for I := 0 to FConfig.Sub_008E8110 - 1 do
  begin
    Item := FConfig.Sub_008E8314(I);
    Sub_008EB1F0(Item, Sub_008ECF44(Item.Sub_00896BAC('Tab', ''), TabSheetVideo),
      P.Sub_008990A4(0).Sub_008959F8('Variables'), FConfig.Sub_008E90B4, FConfig.Sub_008E90F8);
  end;

  for I := PageControl.PageCount - 1 downto 0 do
  begin
    Page := PageControl.Pages[I];
    if (Page.Tag <> 0) and (TObject(PtrUInt(Page.Tag)) is TControl) then
      Container := TComponent(PtrUInt(Page.Tag))
    else
      Container := Page;
    for J := 0 to Container.ComponentCount - 1 do
      for K := 0 to Container.ComponentCount - 1 do
        if Container.Components[K] is TControl then
        begin
          N := 0;
          C1 := TControl(Container.Components[K]);
          if (C1.Tag <> 0) and (TObject(PtrUInt(C1.Tag)) is TOSWParserStruct) then
          begin
            for M := 0 to Container.ComponentCount - 1 do
              if (K <> M) and (Container.Components[M] is TControl) then
              begin
                C2 := TControl(Container.Components[M]);
                if (C2.Tag <> 0) and (TObject(PtrUInt(C2.Tag)) is TOSWParserStruct) and (C2.Top < C1.Top) then
                  Inc(N);
              end;
            if (N = J) and (C1 is TWinControl) then
              TWinControl(C1).TabOrder := J;
          end;
        end;
  end;
  P.Free;
end;

{ 0x8ED914: the profile directories (with profile.cfg or profile.dat) }
procedure TFormConfig.Sub_008ED914;
var
  Dir: AnsiString;
  SR: TSearchRec;
  I: Integer;
begin
  PageControlSetupStep.ActivePage := TabSheetSelectProfile;
  ListBoxProfiles.Clear;
  if FConfig.LocalProfiles then
    Dir := '.\data\profiles\'
  else
    Dir := Sub_00891EE0 + 'profiles' + '\';
  if FindFirst(Dir + '*', faDirectory, SR) = 0 then
  begin
    repeat
      if ((SR.Attr and faDirectory) = faDirectory) and (SR.Name <> '.') and (SR.Name <> '..') then
        if Sub_004C3618(Dir + SR.Name + '\' + 'profile.cfg') or Sub_004C3618(Dir + SR.Name + '\' + 'profile.dat') then
          ListBoxProfiles.Items.Add(W2U(A2W(SR.Name)));
    until FindNext(SR) <> 0;
    FindClose(SR);
  end;
  for I := ListBoxProfiles.Count - 1 downto 0 do
    if SameText(W2A(U2W(ListBoxProfiles.Items[I])), W2A(U2W(EditActiveProfile.Text))) then
    begin
      ListBoxProfiles.ItemIndex := I;
      Break;
    end;
  FChanged := False;
end;

procedure TFormConfig.ButtonSelectProfileClick(Sender: TObject);
begin
  Sub_008ED038;
end;

{ 0x8EDC9C }
procedure TFormConfig.ListBoxProfilesClick(Sender: TObject);
begin
  EditActiveProfile.Text := ListBoxProfiles.Items[ListBoxProfiles.ItemIndex];
  FChanged := True;
end;

{ 0x8EDD0C: characters not allowed in a directory name are dropped }
procedure TFormConfig.EditActiveProfileKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in ['"', '*', '.', '/', ':', '<', '>', '?', '\', '|'] then
    Key := #0
  else
    FChanged := True;
end;

{ 0x8EDD3C: the dynamic Click of the select button }
procedure TFormConfig.ListBoxProfilesDblClick(Sender: TObject);
begin
  ButtonSelectProfile.Click;
end;

{ 0x8EDD50 }
function TFormConfig.Sub_008EDD50(const Name: AnsiString): TWinControl;
var
  I, J: Integer;
  P: TTabSheet;
  C: TComponent;
begin
  for I := PageControl.PageCount - 1 downto 0 do
  begin
    P := PageControl.Pages[I];
    if (P.Tag <> 0) and (TObject(PtrUInt(P.Tag)) is TWinControl) then
      C := TComponent(PtrUInt(P.Tag))
    else
      C := P;
    for J := C.ComponentCount - 1 downto 0 do
      if (C.Components[J] is TWinControl) and SameText(C.Components[J].Name, Name) then
      begin
        Result := TWinControl(C.Components[J]);
        Exit;
      end;
  end;
  Result := nil;
end;

{ 0x8EDE08 }
function TFormConfig.Sub_008EDE08(const Name: AnsiString): TComponent;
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

{ 0x8EDE4C }
procedure TFormConfig.Sub_008EDE4C;
begin
  ShowMessage(' CPU: ' + IntToStr(FCPULevel) + ' RAM: ' + IntToStr(FRAMLevel) + ' VideoInd: ' + IntToStr(FVideoIndex) +
    ' VideoPoint: ' + IntToStr(FVideoPoint) + ' dVideoPointSM20: ' + IntToStr(FVideoPointSM20));
end;

procedure TFormConfig.SpeedButtonUltraClick(Sender: TObject);
begin
  Sub_008EABC8;
end;

{ 0x8EDF84: a setting button applies its Gui.OnClick preset }
procedure TFormConfig.Sub_008EDF84(Sender: TObject);
var
  N: TOSWParserStruct;
begin
  if (Sender is TTntSpeedButton) and (TTntSpeedButton(Sender).Tag <> 0) and
    (TObject(PtrUInt(TTntSpeedButton(Sender).Tag)) is TOSWParserStruct) then
  begin
    N := TOSWParserStruct(PtrUInt(TTntSpeedButton(Sender).Tag));
    Sub_008EA7C0(N.Sub_008959F8('Gui.OnClick'));
    if N.Sub_008967B4('Gui.OnClickDoAutoDetect', False) then Sub_008EA5E8;
    if N.Sub_008967B4('Gui.OnClickDoHardwareCompatible', False) then Sub_008EA4C0;
  end;
end;

end.

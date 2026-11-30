unit GB008ED038_O4;
interface
{$G+}
uses GC008ED038_O4, Windows, Classes, Controls, Forms, ExtCtrls, ComCtrls, StdCtrls, Buttons, Dialogs, SysUtils;
type
  { _Unit93 parser node TOSWParserStruct (VMT 0x894E08, size $1C), named by its vmtSelfPtr slot (TC00894DBC) for the
    checked VMT binding of the class reference }
  TC00894DBC = class(TObject)
  public
    function dep_00895430(Name: string): TC00894DBC;
    function dep_008959F8(Name: string): TC00894DBC;
    function dep_00896BAC(Name: string; const Default: string): string;
    procedure dep_008971C4(const Name, Value: string);
  end;
  TOSWParserStruct = TC00894DBC;
  { _Unit93 parser TOSWParserEx (VMT 0x894EB4, size $10), named by its vmtSelfPtr slot (TC00894E68) }
  TC00894E68 = class(TObject)
  public
    constructor Create;
    function dep_0089909C: Integer;
    function dep_008990A4(Index: Integer): TOSWParserStruct;
    procedure dep_008990CC(FileName: string);
    procedure dep_0089940C(FileName: string);
    function dep_00899DBC(Parent: TOSWParserStruct; Name, Value, Comment: string): TOSWParserStruct;
  end;
  TOSWParserEx = TC00894E68;
  { _Unit467 configuration profile (VMT 0x8E7E54, size $10) }
  TXConfig = class(TObject)
  private
    FParser: TOSWParserEx;
    FProfileName: string;
    FLocked: Boolean;
  public
    procedure dep_008E8104(const FileName: string);
    function dep_008E8110: Integer;
    function dep_008E81B4: Integer;
    function dep_008E8204: Integer;
    function dep_008E82B8(Index: Integer): TOSWParserStruct;
    function dep_008E8314(Index: Integer): TOSWParserStruct;
    function dep_008E836C(Index: Integer): TOSWParserStruct;
    function dep_008E83C8: string;
    function dep_008E84A4: string;
    function dep_008E8580: string;
    function dep_008E8630: Integer;
    function dep_008E8668: Integer;
    function dep_008E906C: Integer;
    function dep_008E90B4: Integer;
    function dep_008E90F8: Integer;
    function dep_008E913C: Integer;
  end;
  { XDMScript manager }
  TXDMScriptManager = class(TObject)
  public
    procedure dep_0070ACA0(const FileName: string);
  end;
  TTntCustomEdit = class(TCustomEdit)
  private
    function GetText: WideString;
    procedure SetText(const Value: WideString);
  public
    property Text: WideString read GetText write SetText;
  end;
  TTntEdit = class(TTntCustomEdit)
  end;
  TC008D2758 = class(TObject)
  end;
  TFormConfig = class(TForm)
    ImageBanner: TImage;
    PanelControl: TPanel;
    BevelApplyRun: TBevel;
    BevelBanner: TBevel;
    PanelSelectProfile: TPanel;
    BevelSelectProfile: TBevel;
    PageControlSetupStep: TPageControl;
    TabSheetSelectProfile: TTabSheet;
    TabSheetSetupConfig: TTabSheet;
    SpeedButtonHigh: TSpeedButton;
    SpeedButtonMedium: TSpeedButton;
    SpeedButtonLow: TSpeedButton;
    SpeedButtonAutoDetect: TSpeedButton;
    ButtonApplyAndRun: TButton;
    PageControl: TPageControl;
    TabSheetVideo: TTabSheet;
    TabSheetEffects: TTabSheet;
    TabSheetControl: TTabSheet;
    TabSheetSound: TTabSheet;
    TabSheetInterface: TTabSheet;
    ButtonSelectProfile: TButton;
    LabelProfilesList: TLabel;
    LabelActiveProfile: TLabel;
    EditActiveProfile: TTntEdit;
    ListBoxProfiles: TListBox;
    SpeedButtonUltra: TSpeedButton;
  private
    F360: Integer;
    F364: Integer;
    FConfig: TXConfig;
    FSettings: TC008D2758;
    FModified: Boolean;
    function Translate(const Key: string): WideString;
    procedure ShowMessageDialog(const Msg, Caption: string; DlgType: TMsgDlgType; Buttons: TMsgDlgButtons);
    procedure AddSettings(Item: TOSWParserStruct; Page: TTabSheet; Root: TOSWParserStruct; A, B: Integer);
    function FindPage(const Name: string; Default: TTabSheet): TTabSheet;
  public
    procedure LoadProfile;
  end;
function dep_0089B514: Boolean;
function dep_0089B520(const S: AnsiString; I: Integer): Integer;
function dep_0089B5E4(I, N: Integer): AnsiString;
function dep_00705944: TXDMScriptManager;
implementation
function TC00894DBC.dep_00895430(Name: string): TC00894DBC; begin Result := nil; end;
function TC00894DBC.dep_008959F8(Name: string): TC00894DBC; begin Result := nil; end;
function TC00894DBC.dep_00896BAC(Name: string; const Default: string): string; begin Result := ''; end;
procedure TC00894DBC.dep_008971C4(const Name, Value: string); begin end;
constructor TC00894E68.Create; begin end;
function TC00894E68.dep_0089909C: Integer; begin Result := 0; end;
function TC00894E68.dep_008990A4(Index: Integer): TOSWParserStruct; begin Result := nil; end;
procedure TC00894E68.dep_008990CC(FileName: string); begin end;
procedure TC00894E68.dep_0089940C(FileName: string); begin end;
function TC00894E68.dep_00899DBC(Parent: TOSWParserStruct; Name, Value, Comment: string): TOSWParserStruct; begin Result := nil; end;
procedure TXConfig.dep_008E8104(const FileName: string); begin end;
function TXConfig.dep_008E8110: Integer; begin Result := 0; end;
function TXConfig.dep_008E81B4: Integer; begin Result := 0; end;
function TXConfig.dep_008E8204: Integer; begin Result := 0; end;
function TXConfig.dep_008E82B8(Index: Integer): TOSWParserStruct; begin Result := nil; end;
function TXConfig.dep_008E8314(Index: Integer): TOSWParserStruct; begin Result := nil; end;
function TXConfig.dep_008E836C(Index: Integer): TOSWParserStruct; begin Result := nil; end;
function TXConfig.dep_008E83C8: string; begin Result := ''; end;
function TXConfig.dep_008E84A4: string; begin Result := ''; end;
function TXConfig.dep_008E8580: string; begin Result := ''; end;
function TXConfig.dep_008E8630: Integer; begin Result := 0; end;
function TXConfig.dep_008E8668: Integer; begin Result := 0; end;
function TXConfig.dep_008E906C: Integer; begin Result := 0; end;
function TXConfig.dep_008E90B4: Integer; begin Result := 0; end;
function TXConfig.dep_008E90F8: Integer; begin Result := 0; end;
function TXConfig.dep_008E913C: Integer; begin Result := 0; end;
procedure TXDMScriptManager.dep_0070ACA0(const FileName: string); begin end;
function TTntCustomEdit.GetText: WideString; begin Result := ''; end;
procedure TTntCustomEdit.SetText(const Value: WideString); begin end;
function dep_0089B514: Boolean; begin Result := False; end;
function dep_0089B520(const S: AnsiString; I: Integer): Integer; begin Result := 0; end;
function dep_0089B5E4(I, N: Integer): AnsiString; begin Result := ''; end;
function dep_00705944: TXDMScriptManager; begin Result := nil; end;
function TFormConfig.Translate(const Key: string): WideString; begin Result := ''; end;
procedure TFormConfig.ShowMessageDialog(const Msg, Caption: string; DlgType: TMsgDlgType; Buttons: TMsgDlgButtons); begin end;
procedure TFormConfig.AddSettings(Item: TOSWParserStruct; Page: TTabSheet; Root: TOSWParserStruct; A, B: Integer); begin end;
function TFormConfig.FindPage(const Name: string; Default: TTabSheet): TTabSheet; begin Result := nil; end;

procedure TFormConfig.LoadProfile;

var
  S: string;
  Parser: TOSWParserEx;
  I, J, N: Integer;
  C1, C2: TControl;
  Container: TComponent;

  procedure ApplyCommandLine(S: AnsiString; X: TOSWParserStruct);
  var
    I: Integer;
    A, B: AnsiString;
  begin
    I := 0;
    repeat
      I := dep_0089B520(S, I + 1);
      if I > 0 then
      begin
        A := dep_0089B5E4(I, 1);
        B := dep_0089B5E4(I, 2);
        X.dep_008971C4(A, B);
        FModified := True;
      end;
    until I = -1;
  end;

var
  K, M: Integer;
  Item: TOSWParserStruct;
  Page: TTabSheet;
begin
  EditActiveProfile.Text := Trim(EditActiveProfile.Text);
  if EditActiveProfile.Text = '' then
  begin
    ShowMessageDialog(Translate('CFG.INVALID.PROFILE.NAME'), Translate('CFG.INVALID.PROFILE.NAME.TITLE'),
      mtCustom, [mbOK]);
    Exit;
  end;
  PageControlSetupStep.ActivePage := TabSheetSetupConfig;
  FConfig.FProfileName := EditActiveProfile.Text;
  FConfig.dep_008E8104('.\data\resources\config.res');
  if FConfig.dep_008E8630 > 0 then
    ClientWidth := FConfig.dep_008E8630;
  if FConfig.dep_008E8668 > 0 then
    ClientHeight := FConfig.dep_008E8668;

  Parser := TOSWParserEx.Create;
  Parser.dep_008990CC('.\data\projects\project.main.prj');
  if Parser.dep_0089909C = 0 then
    Parser.dep_00899DBC(nil, '', '', '');
  S := Parser.dep_008990A4(0).dep_00896BAC('Resource.LoadFromFile', '');
  if not FConfig.FLocked and FileExists(FConfig.dep_008E8580) then
    S := FConfig.dep_008E8580;
  Parser.dep_008990CC(S);
  if Parser.dep_0089909C = 0 then
  begin
    Parser.dep_00899DBC(nil, '', '', '');
    FModified := True;
  end;
  if dep_0089B514 then
    ApplyCommandLine('res', Parser.dep_008990A4(0));
  dep_00904464 := Parser.dep_008990A4(0);
  dep_00705944.dep_0070ACA0(Parser.dep_008990A4(0).dep_00896BAC('OnLoadScriptFileName', ''));
  dep_00904464 := nil;
  for I := 0 to FConfig.dep_008E8204 - 1 do
  begin
    Item := FConfig.dep_008E836C(I);
    AddSettings(Item, FindPage(Item.dep_00896BAC('Tab', ''), TabSheetVideo), Parser.dep_008990A4(0),
      FConfig.dep_008E913C, 0);
  end;

  Parser.dep_008990CC(FConfig.dep_008E84A4);
  if Parser.dep_0089909C = 0 then
  begin
    Parser.dep_00899DBC(nil, '', '', '');
    FModified := True;
  end;
  if dep_0089B514 and (dep_0089B520('eng', 1) > 0) then
  begin
    if Parser.dep_008990A4(0).dep_008959F8('Engine') = nil then
      Parser.dep_008990A4(0).dep_00895430('Engine');
    ApplyCommandLine('eng', Parser.dep_008990A4(0).dep_008959F8('Engine'));
  end;
  for I := 0 to FConfig.dep_008E81B4 - 1 do
  begin
    Item := FConfig.dep_008E82B8(I);
    AddSettings(Item, FindPage(Item.dep_00896BAC('Tab', ''), TabSheetVideo),
      Parser.dep_008990A4(0).dep_008959F8('Engine'), FConfig.dep_008E906C, 0);
  end;

  Parser.dep_008990CC(FConfig.dep_008E83C8);
  if Parser.dep_0089909C = 0 then
  begin
    Parser.dep_00899DBC(nil, '', '', '');
    FModified := True;
  end;
  if dep_0089B514 and (dep_0089B520('var', 1) > 0) then
  begin
    if Parser.dep_008990A4(0).dep_008959F8('Variables') = nil then
      Parser.dep_008990A4(0).dep_00895430('Variables');
    ApplyCommandLine('var', Parser.dep_008990A4(0).dep_008959F8('Variables'));
    Parser.dep_0089940C(FConfig.dep_008E83C8);
  end;
  for I := 0 to FConfig.dep_008E8110 - 1 do
  begin
    Item := FConfig.dep_008E8314(I);
    AddSettings(Item, FindPage(Item.dep_00896BAC('Tab', ''), TabSheetVideo),
      Parser.dep_008990A4(0).dep_008959F8('Variables'), FConfig.dep_008E90B4, FConfig.dep_008E90F8);
  end;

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
          N := 0;
          C1 := TControl(Container.Components[K]);
          if (C1.Tag <> 0) and (TObject(C1.Tag) is TOSWParserStruct) then
          begin
            for M := 0 to Container.ComponentCount - 1 do
              if M <> K then
                if Container.Components[M] is TControl then
                begin
                  C2 := TControl(Container.Components[M]);
                  if (C2.Tag <> 0) and (TObject(C2.Tag) is TOSWParserStruct) and (C2.Top < C1.Top) then
                    Inc(N);
                end;
            if (N = J) and (C1 is TWinControl) then
              TWinControl(C1).TabOrder := J;
          end;
        end;
  end;
  Parser.Free;
end;

end.

unit GB008EA4C0_O1;
interface
uses Windows, Classes, Controls, Forms, ExtCtrls, ComCtrls, StdCtrls, Buttons;
type
  { TntStdCtrls.TTntComboBox (VMT 0x8DA834), named by its class reference slot 0x8DA7E8 (TC<slot>) }
  TC008DA7E8 = class(TCustomComboBox)
  end;
  { _Unit443 settings object: two Boolean queries }
  TC008D2758 = class(TObject)
  public
    function dep_008D2758: Boolean;
    function dep_008D2760: Boolean;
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
    EditActiveProfile: TEdit;
    ListBoxProfiles: TListBox;
    SpeedButtonUltra: TSpeedButton;
  private
    F360: Integer;
    F364: Integer;
    F368: Integer;
    FSettings: TC008D2758;
    function FindSetting(const Name: string): TComponent;   // 0x8EDD50
  public
    procedure sub_008EA4C0;
  end;
implementation
function TC008D2758.dep_008D2758: Boolean; begin Result := False; end;
function TC008D2758.dep_008D2760: Boolean; begin Result := False; end;
function TFormConfig.FindSetting(const Name: string): TComponent; begin Result := nil; end;
procedure TFormConfig.sub_008EA4C0;
var
  C: TComponent;
begin
  if FSettings.dep_008D2758 and FSettings.dep_008D2760 then
    Exit;
  C := FindSetting('HDRType');
  if C is TC008DA7E8 then
    TC008DA7E8(C).ItemIndex := 0;
  C := FindSetting('ShaderType');
  if C is TC008DA7E8 then
    TC008DA7E8(C).ItemIndex := 0;
  C := FindSetting('ShadowMapEnabled');
  if C is TC008DA7E8 then
    TC008DA7E8(C).ItemIndex := 0;
  C := FindSetting('WaterReflection');
  if C is TC008DA7E8 then
    TC008DA7E8(C).ItemIndex := 0;
end;
end.

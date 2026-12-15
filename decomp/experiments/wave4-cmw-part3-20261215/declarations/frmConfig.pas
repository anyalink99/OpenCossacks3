unit frmConfig;

interface

uses
  Classes, Controls, Forms, ExtCtrls, StdCtrls, ComCtrls, Buttons,
  XHardwareInfo;

type
  TTntPageControl = class(TPageControl);
  TTntTabSheet = class(TTabSheet);
  TTntSpeedButton = class(TSpeedButton);
  TTntButton = class(TButton);
  TTntLabel = class(TLabel);
  TTntEdit = class(TEdit);
  TTntListBox = class(TListBox);

  TFormConfig = class(TForm)
  published
    ImageBanner: TImage;                         { $2F8 }
    PanelControl: TPanel;                        { $2FC }
    BevelApplyRun: TBevel;                       { $300 }
    BevelBanner: TBevel;                         { $304 }
    PanelSelectProfile: TPanel;                  { $308 }
    BevelSelectProfile: TBevel;                  { $30C }
    PageControlSetupStep: TTntPageControl;       { $310 }
    TabSheetSelectProfile: TTntTabSheet;         { $314 }
    TabSheetSetupConfig: TTntTabSheet;           { $318 }
    SpeedButtonHigh: TTntSpeedButton;            { $31C }
    SpeedButtonMedium: TTntSpeedButton;          { $320 }
    SpeedButtonLow: TTntSpeedButton;             { $324 }
    SpeedButtonAutoDetect: TTntSpeedButton;      { $328 }
    ButtonApplyAndRun: TTntButton;               { $32C }
    PageControl: TTntPageControl;                { $330 }
    TabSheetVideo: TTntTabSheet;                 { $334 }
    TabSheetEffects: TTntTabSheet;               { $338 }
    TabSheetControl: TTntTabSheet;               { $33C }
    TabSheetSound: TTntTabSheet;                 { $340 }
    TabSheetInterface: TTntTabSheet;             { $344 }
    ButtonSelectProfile: TTntButton;             { $348 }
    LabelProfilesList: TTntLabel;                { $34C }
    LabelActiveProfile: TTntLabel;               { $350 }
    EditActiveProfile: TTntEdit;                 { $354 }
    ListBoxProfiles: TTntListBox;                { $358 }
    SpeedButtonUltra: TTntSpeedButton;           { $35C }
  public
    Locale: TObject;                             { $360 TXLocaleTable }
    Locales: TObject;                            { $364 TXLocaleTableList }
    Config: TObject;                             { $368 TXConfig }
    Hardware: TXHardwareInfo;                    { $36C }
    Modified: Boolean;                           { $370 }
    HardwareInfoLoaded: Boolean;                 { $371 }
    CPUScore: Integer;                           { $374 }
    RAMScore: Integer;                           { $378 }
    VideoPreset: Integer;                        { $37C }
    VideoScore: Integer;                         { $380 }
    VideoShaderScore: Integer;                   { $384 }
    ShowScores: Boolean;                         { $388 }
  end;

implementation

end.

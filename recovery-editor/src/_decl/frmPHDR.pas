unit frmPHDR;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, XPHDR;

type
  TPHDRForm = class(TForm)
    CheckBoxEnabled: TCheckBox;
    LabelBlurNumPasses: TLabel;
    TrackBarBlurNumPasses: TTrackBar;
    EditBlurNumPasses: TEdit;
    LabelHDRNumPasses: TLabel;
    TrackBarHDRNumPasses: TTrackBar;
    EditHDRNumPasses: TEdit;
    LabelBlurOpacity: TLabel;
    TrackBarBlurOpacity: TTrackBar;
    EditBlurOpacity: TEdit;
    LabelHDRIntencity: TLabel;
    TrackBarHDRIntencity: TTrackBar;
    EditHDRIntencity: TEdit;
    LabelFilterColorR: TLabel;
    LabelFilterColorG: TLabel;
    LabelFilterColorB: TLabel;
    LabelFilterColor: TLabel;
    EditFilterColorR: TEdit;
    EditFilterColorG: TEdit;
    EditFilterColorB: TEdit;
    UpDownFilterColorR: TUpDown;
    UpDownFilterColorG: TUpDown;
    UpDownFilterColorB: TUpDown;
    ButtonFilterColorCustom: TButton;
    PanelFilterColorView: TPanel;
    ColorDialogAll: TColorDialog;
    LabelMulColorR: TLabel;
    LabelMulColorG: TLabel;
    LabelMulColorB: TLabel;
    LabelMulColor: TLabel;
    EditMulColorR: TEdit;
    EditMulColorG: TEdit;
    EditMulColorB: TEdit;
    UpDownMulColorR: TUpDown;
    UpDownMulColorG: TUpDown;
    UpDownMulColorB: TUpDown;
    ButtonMulColorCustom: TButton;
    PanelMulColorView: TPanel;
    LabelHDRs: TLabel;
    LabelCurrentHDR: TLabel;
    ListBoxHDRs: TListBox;
    ComboBoxCurrentHDR: TComboBox;
    ButtonAddHDR: TButton;
    ButtonRemoveHDR: TButton;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    LabelBlurOffset: TLabel;
    TrackBarBlurOffset: TTrackBar;
    EditBlurOffset: TEdit;
    LabelContrastSaturate: TLabel;
    LabelContrastBright: TLabel;
    LabelBrightMax: TLabel;
    EditBrightMax: TEdit;
    LabelFilterStart: TLabel;
    EditFilterStart: TEdit;
    LabelFilterEnd: TLabel;
    EditFilterEnd: TEdit;
    LabelSmoothStart: TLabel;
    EditSmoothStart: TEdit;
    LabelSmoothEnd: TLabel;
    EditSmoothEnd: TEdit;
    CheckBoxContrastEnabled: TCheckBox;
    CheckBoxTwoSideHDREnabled: TCheckBox;
    LabelSecondHDRIndex: TLabel;
    EditSecondHDRIndex: TEdit;
    ButtonDOFSettings: TButton;
    LabelContrastContrast: TLabel;
    LabelContrastAvgLumR: TLabel;
    LabelContrastAvgLumG: TLabel;
    LabelContrastAvgLumB: TLabel;
    EditContrastBright: TEdit;
    EditContrastSaturate: TEdit;
    EditContrastContrast: TEdit;
    EditContrastAvgLumR: TEdit;
    EditContrastAvgLumG: TEdit;
    EditContrastAvgLumB: TEdit;
    ButtonGammaCorrection: TButton;
    ButtonReloadShaderLib: TButton;
    LabelContrastAfterBlur: TLabel;
    EditContrastAfterBlur: TEdit;
    LabelContrastVignetteInner: TLabel;
    EditContrastVignetteInner: TEdit;
    LabelContrastVignetteOuter: TLabel;
    EditContrastVignetteOuter: TEdit;
    LabelContrastVignetteAdjust: TLabel;
    EditContrastVignetteAdjust: TEdit;
    procedure CheckBoxEnabledClick(Sender: TObject);
    procedure TrackBarBlurNumPassesChange(Sender: TObject);
    procedure TrackBarHDRNumPassesChange(Sender: TObject);
    procedure TrackBarBlurOpacityChange(Sender: TObject);
    procedure TrackBarHDRIntencityChange(Sender: TObject);
    procedure EditFilterColorRChange(Sender: TObject);
    procedure ButtonFilterColorCustomClick(Sender: TObject);
    procedure EditMulColorRChange(Sender: TObject);
    procedure ButtonMulColorCustomClick(Sender: TObject);
    procedure ButtonAddHDRClick(Sender: TObject);
    procedure ButtonRemoveHDRClick(Sender: TObject);
    procedure TrackBarBlurOffsetChange(Sender: TObject);
    procedure ListBoxHDRsClick(Sender: TObject);
    procedure ComboBoxCurrentHDRChange(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure EditBlurOpacityChange(Sender: TObject);
    procedure EditBlurOffsetChange(Sender: TObject);
    procedure EditBlurNumPassesChange(Sender: TObject);
    procedure EditHDRIntencityChange(Sender: TObject);
    procedure EditHDRNumPassesChange(Sender: TObject);
    procedure EditFilterStartChange(Sender: TObject);
    procedure EditSmoothStartChange(Sender: TObject);
    procedure EditFilterEndChange(Sender: TObject);
    procedure EditSmoothEndChange(Sender: TObject);
    procedure EditBrightMaxChange(Sender: TObject);
    procedure CheckBoxContrastEnabledClick(Sender: TObject);
    procedure CheckBoxTwoSideHDREnabledClick(Sender: TObject);
    procedure EditSecondHDRIndexChange(Sender: TObject);
    procedure ButtonDOFSettingsClick(Sender: TObject);
    procedure EditContrastBrightChange(Sender: TObject);
    procedure EditContrastSaturateChange(Sender: TObject);
    procedure EditContrastContrastChange(Sender: TObject);
    procedure EditContrastAvgLumRChange(Sender: TObject);
    procedure EditContrastAvgLumGChange(Sender: TObject);
    procedure EditContrastAvgLumBChange(Sender: TObject);
    procedure ButtonGammaCorrectionClick(Sender: TObject);
    procedure ButtonReloadShaderLibClick(Sender: TObject);
    procedure EditContrastAfterBlurChange(Sender: TObject);
    procedure EditContrastVignetteInnerChange(Sender: TObject);
    procedure EditContrastVignetteOuterChange(Sender: TObject);
    procedure EditContrastVignetteAdjustChange(Sender: TObject);
  private
    FPHDRCollection: TXPHDRCollection;
    FEditingPHDRItem: TXPHDRItem;
    FActivePHDRItem: TXPHDRItem;
    procedure SetPHDRCollection(Value: TXPHDRCollection);
    procedure UpdateList;
    procedure UpdateData;
    procedure SetEnabledData(Value: Boolean);
  public
    property PHDRCollection: TXPHDRCollection read FPHDRCollection write SetPHDRCollection;
    property EnabledData: Boolean write SetEnabledData;
  end;

var
  vPHDRForm: TPHDRForm;

function PHDRForm: TPHDRForm;
procedure ReleasePHDRForm;

implementation

procedure TPHDRForm.CheckBoxEnabledClick(Sender: TObject); {@0072D56C}
begin
end;

procedure TPHDRForm.TrackBarBlurNumPassesChange(Sender: TObject); {@0072D6EC}
begin
end;

procedure TPHDRForm.TrackBarHDRNumPassesChange(Sender: TObject); {@0072D80C}
begin
end;

procedure TPHDRForm.TrackBarBlurOpacityChange(Sender: TObject); {@0072D5A8}
begin
end;

procedure TPHDRForm.TrackBarHDRIntencityChange(Sender: TObject); {@0072D770}
begin
end;

procedure TPHDRForm.EditFilterColorRChange(Sender: TObject); {@0072D890}
begin
end;

procedure TPHDRForm.ButtonFilterColorCustomClick(Sender: TObject); {@0072D974}
begin
end;

procedure TPHDRForm.EditMulColorRChange(Sender: TObject); {@0072DA10}
begin
end;

procedure TPHDRForm.ButtonMulColorCustomClick(Sender: TObject); {@0072DAF4}
begin
end;

procedure TPHDRForm.ButtonAddHDRClick(Sender: TObject); {@0072DB90}
begin
end;

procedure TPHDRForm.ButtonRemoveHDRClick(Sender: TObject); {@0072DC60}
begin
end;

procedure TPHDRForm.TrackBarBlurOffsetChange(Sender: TObject); {@0072D648}
begin
end;

procedure TPHDRForm.ListBoxHDRsClick(Sender: TObject); {@0072DCD4}
begin
end;

procedure TPHDRForm.ComboBoxCurrentHDRChange(Sender: TObject); {@0072DD04}
begin
end;

procedure TPHDRForm.ButtonSaveClick(Sender: TObject); {@0072DD44}
begin
end;

procedure TPHDRForm.ButtonOpenClick(Sender: TObject); {@0072DDB0}
begin
end;

procedure TPHDRForm.EditBlurOpacityChange(Sender: TObject); {@0072DE28}
begin
end;

procedure TPHDRForm.EditBlurOffsetChange(Sender: TObject); {@0072DED0}
begin
end;

procedure TPHDRForm.EditBlurNumPassesChange(Sender: TObject); {@0072DF88}
begin
end;

procedure TPHDRForm.EditHDRIntencityChange(Sender: TObject); {@0072E030}
begin
end;

procedure TPHDRForm.EditHDRNumPassesChange(Sender: TObject); {@0072E0E0}
begin
end;

procedure TPHDRForm.EditFilterStartChange(Sender: TObject); {@0072E188}
begin
end;

procedure TPHDRForm.EditSmoothStartChange(Sender: TObject); {@0072E204}
begin
end;

procedure TPHDRForm.EditFilterEndChange(Sender: TObject); {@0072E288}
begin
end;

procedure TPHDRForm.EditSmoothEndChange(Sender: TObject); {@0072E30C}
begin
end;

procedure TPHDRForm.EditBrightMaxChange(Sender: TObject); {@0072E390}
begin
end;

procedure TPHDRForm.CheckBoxContrastEnabledClick(Sender: TObject); {@0072E414}
begin
end;

procedure TPHDRForm.CheckBoxTwoSideHDREnabledClick(Sender: TObject); {@0072E454}
begin
end;

procedure TPHDRForm.EditSecondHDRIndexChange(Sender: TObject); {@0072E494}
begin
end;

procedure TPHDRForm.ButtonDOFSettingsClick(Sender: TObject); {@0072E510}
begin
end;

procedure TPHDRForm.EditContrastBrightChange(Sender: TObject); {@0072E55C}
begin
end;

procedure TPHDRForm.EditContrastSaturateChange(Sender: TObject); {@0072E5E0}
begin
end;

procedure TPHDRForm.EditContrastContrastChange(Sender: TObject); {@0072E664}
begin
end;

procedure TPHDRForm.EditContrastAvgLumRChange(Sender: TObject); {@0072E6E8}
begin
end;

procedure TPHDRForm.EditContrastAvgLumGChange(Sender: TObject); {@0072E76C}
begin
end;

procedure TPHDRForm.EditContrastAvgLumBChange(Sender: TObject); {@0072E7F0}
begin
end;

procedure TPHDRForm.ButtonGammaCorrectionClick(Sender: TObject); {@0072EA7C}
begin
end;

procedure TPHDRForm.ButtonReloadShaderLibClick(Sender: TObject); {@0072EAC8}
begin
end;

procedure TPHDRForm.EditContrastAfterBlurChange(Sender: TObject); {@0072E874}
begin
end;

procedure TPHDRForm.EditContrastVignetteInnerChange(Sender: TObject); {@0072E8F0}
begin
end;

procedure TPHDRForm.EditContrastVignetteOuterChange(Sender: TObject); {@0072E974}
begin
end;

procedure TPHDRForm.EditContrastVignetteAdjustChange(Sender: TObject); {@0072E9F8}
begin
end;

procedure TPHDRForm.SetPHDRCollection(Value: TXPHDRCollection); {@0072CA24}
begin
end;

procedure TPHDRForm.UpdateList; {@0072CA44}
begin
end;

procedure TPHDRForm.UpdateData; {@0072CB14}
begin
end;

procedure TPHDRForm.SetEnabledData(Value: Boolean); {@0072D3C0}
begin
end;

function PHDRForm: TPHDRForm; {@0072CA00}
begin
end;

procedure ReleasePHDRForm; {@0072C9E4}
begin
end;

end.

unit frmPHDR;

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

uses
  frmDOFShader, frmGammaShader, OSWVectorTypes;

{$R *.dfm}

procedure ReleasePHDRForm;
begin
  if Assigned(vPHDRForm) then
  begin
    vPHDRForm.Free;
    vPHDRForm := nil;
  end;
end;

function PHDRForm: TPHDRForm;
begin
  if not Assigned(vPHDRForm) then
    vPHDRForm := TPHDRForm.Create(nil);
  Result := vPHDRForm;
end;

procedure TPHDRForm.SetPHDRCollection(Value: TXPHDRCollection);
begin
  if Assigned(Value) then
  begin
    FPHDRCollection := Value;
    UpdateList;
    UpdateData;
  end;
end;

procedure TPHDRForm.UpdateList;
var
  I: Integer;
begin
  if Assigned(FPHDRCollection) then
  begin
    ListBoxHDRs.Clear;
    ComboBoxCurrentHDR.Clear;
    ComboBoxCurrentHDR.Items.Add('');
    for I := 0 to FPHDRCollection.Count - 1 do
    begin
      ListBoxHDRs.Items.Add(FPHDRCollection.Indexed[I].Name);
      ComboBoxCurrentHDR.Items.Add(FPHDRCollection.Indexed[I].Name);
    end;
    ComboBoxCurrentHDR.ItemIndex := FPHDRCollection.CurrentHDRIndex + 1;
    FActivePHDRItem := FPHDRCollection.Get(FPHDRCollection.CurrentHDRIndex);
  end;
end;

procedure TPHDRForm.UpdateData;
begin
  if Assigned(FEditingPHDRItem) then
  begin
    CheckBoxEnabled.Checked := FEditingPHDRItem.Enabled;
    CheckBoxContrastEnabled.Checked := FEditingPHDRItem.ContrastEnabled;
    CheckBoxTwoSideHDREnabled.Checked := FEditingPHDRItem.TwoSideHDREnabled;
    EditSecondHDRIndex.Text := IntToStr(FEditingPHDRItem.SecondHDRIndex);
    TrackBarBlurOpacity.Position := Round((FEditingPHDRItem.TMBlurOpacity * 256));
    TrackBarBlurOffset.Position := Round(((FEditingPHDRItem.BlurOffset * 2) * 255));
    TrackBarBlurNumPasses.Position := FEditingPHDRItem.BlurNumPasses;
    TrackBarHDRIntencity.Position := Round((FEditingPHDRItem.TMHDRIntencity * 10));
    TrackBarHDRNumPasses.Position := FEditingPHDRItem.HDRNumPasses;
    EditFilterColorR.OnChange := nil;
    EditFilterColorG.OnChange := nil;
    EditFilterColorB.OnChange := nil;
    UpDownFilterColorR.Position := Round((FEditingPHDRItem.HDRFilterColor[0] * 255));
    UpDownFilterColorG.Position := Round((FEditingPHDRItem.HDRFilterColor[1] * 255));
    UpDownFilterColorB.Position := Round((FEditingPHDRItem.HDRFilterColor[2] * 255));
    PanelFilterColorView.Color := RGB(UpDownFilterColorR.Position, UpDownFilterColorG.Position, UpDownFilterColorB.Position);
    EditFilterColorR.OnChange := EditFilterColorRChange;
    EditFilterColorG.OnChange := EditFilterColorRChange;
    EditFilterColorB.OnChange := EditFilterColorRChange;
    EditMulColorR.OnChange := nil;
    EditMulColorG.OnChange := nil;
    EditMulColorB.OnChange := nil;
    UpDownMulColorR.Position := Round((FEditingPHDRItem.TMMulColor[0] * 255));
    UpDownMulColorG.Position := Round((FEditingPHDRItem.TMMulColor[1] * 255));
    UpDownMulColorB.Position := Round((FEditingPHDRItem.TMMulColor[2] * 255));
    PanelMulColorView.Color := RGB(UpDownMulColorR.Position, UpDownMulColorG.Position, UpDownMulColorB.Position);
    EditMulColorR.OnChange := EditMulColorRChange;
    EditMulColorG.OnChange := EditMulColorRChange;
    EditMulColorB.OnChange := EditMulColorRChange;
    EditBrightMax.OnChange := nil;
    EditFilterStart.OnChange := nil;
    EditFilterEnd.OnChange := nil;
    EditSmoothStart.OnChange := nil;
    EditSmoothEnd.OnChange := nil;
    EditBrightMax.Text := FloatToStr(FEditingPHDRItem.TMBrightMax);
    EditFilterStart.Text := FloatToStr(FEditingPHDRItem.HDRFilterStart);
    EditFilterEnd.Text := FloatToStr(FEditingPHDRItem.HDRFilterEnd);
    EditSmoothStart.Text := FloatToStr(FEditingPHDRItem.HDRSmoothStart);
    EditSmoothEnd.Text := FloatToStr(FEditingPHDRItem.HDRSmoothEnd);
    EditBrightMax.OnChange := EditBrightMaxChange;
    EditFilterStart.OnChange := EditFilterStartChange;
    EditFilterEnd.OnChange := EditFilterEndChange;
    EditSmoothStart.OnChange := EditSmoothStartChange;
    EditSmoothEnd.OnChange := EditSmoothEndChange;
    DOFShaderForm.PHDR := FPHDRCollection;
    DOFShaderForm.EditingPHDRItem := FEditingPHDRItem;
    DOFShaderForm.ActivePHDRItem := FActivePHDRItem;
    GammaShaderForm.PHDR := FPHDRCollection;
    GammaShaderForm.EditingPHDRItem := FEditingPHDRItem;
    GammaShaderForm.ActivePHDRItem := FActivePHDRItem;
    EditContrastBright.OnChange := nil;
    EditContrastSaturate.OnChange := nil;
    EditContrastContrast.OnChange := nil;
    EditContrastAvgLumR.OnChange := nil;
    EditContrastAvgLumG.OnChange := nil;
    EditContrastAvgLumB.OnChange := nil;
    EditContrastAfterBlur.OnChange := nil;
    EditContrastVignetteInner.OnChange := nil;
    EditContrastVignetteOuter.OnChange := nil;
    EditContrastVignetteAdjust.OnChange := nil;
    EditContrastBright.Text := FloatToStr(FEditingPHDRItem.ContrastBright);
    EditContrastSaturate.Text := FloatToStr(FEditingPHDRItem.ContrastSaturate);
    EditContrastContrast.Text := FloatToStr(FEditingPHDRItem.ContrastContrast);
    EditContrastAvgLumR.Text := FloatToStr(FEditingPHDRItem.ContrastAvgLumR);
    EditContrastAvgLumG.Text := FloatToStr(FEditingPHDRItem.ContrastAvgLumG);
    EditContrastAvgLumB.Text := FloatToStr(FEditingPHDRItem.ContrastAvgLumB);
    EditContrastAfterBlur.Text := FloatToStr(FEditingPHDRItem.ContrastAfterBlur);
    EditContrastVignetteInner.Text := FloatToStr(FEditingPHDRItem.ContrastVignetteInner);
    EditContrastVignetteOuter.Text := FloatToStr(FEditingPHDRItem.ContrastVignetteOuter);
    EditContrastVignetteAdjust.Text := FloatToStr(FEditingPHDRItem.ContrastVignetteAdjust);
    EditContrastBright.OnChange := EditContrastBrightChange;
    EditContrastSaturate.OnChange := EditContrastSaturateChange;
    EditContrastContrast.OnChange := EditContrastContrastChange;
    EditContrastAvgLumR.OnChange := EditContrastAvgLumRChange;
    EditContrastAvgLumG.OnChange := EditContrastAvgLumGChange;
    EditContrastAvgLumB.OnChange := EditContrastAvgLumBChange;
    EditContrastAfterBlur.OnChange := EditContrastAfterBlurChange;
    EditContrastVignetteInner.OnChange := EditContrastVignetteInnerChange;
    EditContrastVignetteOuter.OnChange := EditContrastVignetteOuterChange;
    EditContrastVignetteAdjust.OnChange := EditContrastVignetteAdjustChange;
  end;
end;

procedure TPHDRForm.SetEnabledData(Value: Boolean);
begin
  CheckBoxEnabled.Enabled := Value;
  CheckBoxContrastEnabled.Enabled := Value;
  CheckBoxTwoSideHDREnabled.Enabled := Value;
  EditSecondHDRIndex.Enabled := Value;
  TrackBarBlurOpacity.Enabled := Value;
  TrackBarBlurOffset.Enabled := Value;
  TrackBarBlurNumPasses.Enabled := Value;
  TrackBarHDRIntencity.Enabled := Value;
  TrackBarHDRNumPasses.Enabled := Value;
  UpDownFilterColorR.Enabled := Value;
  UpDownFilterColorG.Enabled := Value;
  UpDownFilterColorB.Enabled := Value;
  PanelFilterColorView.Enabled := Value;
  UpDownMulColorR.Enabled := Value;
  UpDownMulColorG.Enabled := Value;
  UpDownMulColorB.Enabled := Value;
  PanelMulColorView.Enabled := Value;
  EditBrightMax.Enabled := Value;
  EditFilterStart.Enabled := Value;
  EditFilterEnd.Enabled := Value;
  EditSmoothStart.Enabled := Value;
  EditSmoothEnd.Enabled := Value;
  EditContrastBright.Enabled := Value;
  EditContrastSaturate.Enabled := Value;
  EditContrastContrast.Enabled := Value;
  EditContrastAvgLumR.Enabled := Value;
  EditContrastAvgLumG.Enabled := Value;
  EditContrastAvgLumB.Enabled := Value;
  EditContrastAfterBlur.Enabled := Value;
  EditContrastVignetteInner.Enabled := Value;
  EditContrastVignetteOuter.Enabled := Value;
  EditContrastVignetteAdjust.Enabled := Value;
end;

procedure TPHDRForm.CheckBoxEnabledClick(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.Enabled := CheckBoxEnabled.Checked;
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.TrackBarBlurOpacityChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.TMBlurOpacity := (TrackBarBlurOpacity.Position / 255);
    EditBlurOpacity.Text := FloatToStr(TrackBarBlurOpacity.Position);
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.TrackBarBlurOffsetChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.BlurOffset := ((TrackBarBlurOffset.Position / 2) / 255);
    EditBlurOffset.Text := FloatToStr(FEditingPHDRItem.BlurOffset);
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.TrackBarBlurNumPassesChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.BlurNumPasses := TrackBarBlurNumPasses.Position;
    EditBlurNumPasses.Text := IntToStr(FEditingPHDRItem.BlurNumPasses);
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.TrackBarHDRIntencityChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.TMHDRIntencity := (TrackBarHDRIntencity.Position / 10);
    EditHDRIntencity.Text := FloatToStr(FEditingPHDRItem.TMHDRIntencity);
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.TrackBarHDRNumPassesChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.HDRNumPasses := TrackBarHDRNumPasses.Position;
    EditHDRNumPasses.Text := IntToStr(FEditingPHDRItem.HDRNumPasses);
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditFilterColorRChange(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(FEditingPHDRItem) then
  begin
    Color[0] := UpDownFilterColorR.Position / 255;
    Color[1] := UpDownFilterColorG.Position / 255;
    Color[2] := UpDownFilterColorB.Position / 255;
    Color[3] := 1;
    FEditingPHDRItem.HDRFilterColor := Color;
    PanelFilterColorView.Color := RGB(UpDownFilterColorR.Position, UpDownFilterColorG.Position, UpDownFilterColorB.Position);
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.ButtonFilterColorCustomClick(Sender: TObject);
begin
  ColorDialogAll.Color := RGB(UpDownFilterColorR.Position, UpDownFilterColorG.Position, UpDownFilterColorB.Position);
  if ColorDialogAll.Execute then
  begin
    UpDownFilterColorR.Position := GetRValue(ColorDialogAll.Color);
    UpDownFilterColorG.Position := GetGValue(ColorDialogAll.Color);
    UpDownFilterColorB.Position := GetBValue(ColorDialogAll.Color);
  end;
end;

procedure TPHDRForm.EditMulColorRChange(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(FEditingPHDRItem) then
  begin
    Color[0] := UpDownMulColorR.Position / 255;
    Color[1] := UpDownMulColorG.Position / 255;
    Color[2] := UpDownMulColorB.Position / 255;
    Color[3] := 1;
    FEditingPHDRItem.TMMulColor := Color;
    PanelMulColorView.Color := RGB(UpDownMulColorR.Position, UpDownMulColorG.Position, UpDownMulColorB.Position);
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.ButtonMulColorCustomClick(Sender: TObject);
begin
  ColorDialogAll.Color := RGB(UpDownMulColorR.Position, UpDownMulColorG.Position, UpDownMulColorB.Position);
  if ColorDialogAll.Execute then
  begin
    UpDownMulColorR.Position := GetRValue(ColorDialogAll.Color);
    UpDownMulColorG.Position := GetGValue(ColorDialogAll.Color);
    UpDownMulColorB.Position := GetBValue(ColorDialogAll.Color);
  end;
end;

procedure TPHDRForm.ButtonAddHDRClick(Sender: TObject);
var
  PHDRItem: TXPHDRItem;
  S: string;
begin
  if Assigned(FPHDRCollection) then
  begin
    S := 'HDR' + IntToStr(FPHDRCollection.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      PHDRItem := FPHDRCollection.Add;
      PHDRItem.Name := S;
      UpdateList;
    end;
  end;
end;

procedure TPHDRForm.ButtonRemoveHDRClick(Sender: TObject);
var
  Index: Integer;
begin
  if Assigned(FPHDRCollection) then
  begin
    if ListBoxHDRs.ItemIndex >= 0 then
    begin
      Index := ListBoxHDRs.ItemIndex;
      if Index < ListBoxHDRs.Items.Count then
      begin
        FPHDRCollection.Delete(ListBoxHDRs.ItemIndex);
        EnabledData := False;
        UpdateList;
      end;
    end;
  end;
end;

procedure TPHDRForm.ListBoxHDRsClick(Sender: TObject);
begin
  FEditingPHDRItem := FPHDRCollection.Indexed[ListBoxHDRs.ItemIndex];
  UpdateData;
end;

procedure TPHDRForm.ComboBoxCurrentHDRChange(Sender: TObject);
begin
  if Assigned(FPHDRCollection) then
  begin
    FPHDRCollection.CurrentHDRIndex := ComboBoxCurrentHDR.ItemIndex - 1;
    FActivePHDRItem := FPHDRCollection.Get(FPHDRCollection.CurrentHDRIndex);
  end;
end;

procedure TPHDRForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FPHDRCollection) then
  begin
    if SaveDialog.Execute then
      FPHDRCollection.SaveToFile(SaveDialog.FileName);
  end;
end;

procedure TPHDRForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FPHDRCollection) then
  begin
    if OpenDialog.Execute then
    begin
      FPHDRCollection.LoadFromFile(OpenDialog.FileName);
      PHDRCollection := FPHDRCollection;
    end;
  end;
end;

procedure TPHDRForm.EditBlurOpacityChange(Sender: TObject);
begin
  if Assigned(FPHDRCollection) then
  begin
    if EditBlurOpacity.Text <> '' then
      TrackBarBlurOpacity.Position := Round(StrToIntDef(EditBlurOpacity.Text, 0));
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditBlurOffsetChange(Sender: TObject);
begin
  if Assigned(FPHDRCollection) then
  begin
    if EditBlurOffset.Text <> '' then
      TrackBarBlurOffset.Position := Round(((StrToFloatDef(EditBlurOffset.Text, 0) * 2) * 256));
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditBlurNumPassesChange(Sender: TObject);
begin
  if Assigned(FPHDRCollection) then
  begin
    if EditBlurNumPasses.Text <> '' then
      TrackBarBlurNumPasses.Position := Round(StrToIntDef(EditBlurNumPasses.Text, 0));
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditHDRIntencityChange(Sender: TObject);
begin
  if Assigned(FPHDRCollection) then
  begin
    if EditHDRIntencity.Text <> '' then
      TrackBarHDRIntencity.Position := Round((StrToFloatDef(EditHDRIntencity.Text, 0) * 10));
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditHDRNumPassesChange(Sender: TObject);
begin
  if Assigned(FPHDRCollection) then
  begin
    if EditHDRNumPasses.Text <> '' then
      TrackBarHDRNumPasses.Position := Round(StrToIntDef(EditHDRNumPasses.Text, 0));
    if FActivePHDRItem = FEditingPHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditFilterStartChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.HDRFilterStart := StrToFloatDef(EditFilterStart.Text, 0);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditSmoothStartChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.HDRSmoothStart := StrToFloatDef(EditSmoothStart.Text, 0.5);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditFilterEndChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.HDRFilterEnd := StrToFloatDef(EditFilterEnd.Text, 1);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditSmoothEndChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.HDRSmoothEnd := StrToFloatDef(EditSmoothEnd.Text, 1);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditBrightMaxChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.TMBrightMax := StrToFloatDef(EditBrightMax.Text, 0.7);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.CheckBoxContrastEnabledClick(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastEnabled := CheckBoxContrastEnabled.Checked;
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.CheckBoxTwoSideHDREnabledClick(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.TwoSideHDREnabled := CheckBoxTwoSideHDREnabled.Checked;
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditSecondHDRIndexChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.SecondHDRIndex := StrToIntDef(EditSecondHDRIndex.Text, -1);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.ButtonDOFSettingsClick(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    DOFShaderForm.PHDR := FPHDRCollection;
    DOFShaderForm.EditingPHDRItem := FEditingPHDRItem;
    DOFShaderForm.ActivePHDRItem := FActivePHDRItem;
    DOFShaderForm.Show;
  end;
end;

procedure TPHDRForm.EditContrastBrightChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastBright := StrToFloatDef(EditContrastBright.Text, 1);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastSaturateChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastSaturate := StrToFloatDef(EditContrastSaturate.Text, 1);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastContrastChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastContrast := StrToFloatDef(EditContrastContrast.Text, 1);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastAvgLumRChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastAvgLumR := StrToFloatDef(EditContrastAvgLumR.Text, 0.5);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastAvgLumGChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastAvgLumG := StrToFloatDef(EditContrastAvgLumG.Text, 0.5);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastAvgLumBChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastAvgLumB := StrToFloatDef(EditContrastAvgLumB.Text, 0.5);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastAfterBlurChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastAfterBlur := StrToFloatDef(EditContrastAfterBlur.Text, 0);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastVignetteInnerChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastVignetteInner := StrToFloatDef(EditContrastVignetteInner.Text, 2);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastVignetteOuterChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastVignetteOuter := StrToFloatDef(EditContrastVignetteOuter.Text, 2);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastVignetteAdjustChange(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    FEditingPHDRItem.ContrastVignetteAdjust := StrToFloatDef(EditContrastVignetteAdjust.Text, 1);
    if FEditingPHDRItem = FActivePHDRItem then
      FPHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.ButtonGammaCorrectionClick(Sender: TObject);
begin
  if Assigned(FEditingPHDRItem) then
  begin
    GammaShaderForm.PHDR := FPHDRCollection;
    GammaShaderForm.EditingPHDRItem := FEditingPHDRItem;
    GammaShaderForm.ActivePHDRItem := FActivePHDRItem;
    GammaShaderForm.Show;
  end;
end;

procedure TPHDRForm.ButtonReloadShaderLibClick(Sender: TObject);
begin
  FPHDRCollection.HDR.ReloadShaderLib;
end;

initialization

finalization
  ReleasePHDRForm;

end.

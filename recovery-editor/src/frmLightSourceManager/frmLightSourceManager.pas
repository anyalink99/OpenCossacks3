unit frmLightSourceManager;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XLightSourceManager;

type
  TLightSourceManagerForm = class(TForm)
    OpenDialog: TOpenDialog;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    SaveDialog: TSaveDialog;
    LabelLightStyle: TLabel;
    LabelConstAttenuation: TLabel;
    LabelQuadraticAttenuation: TLabel;
    LabelSpotCutOff: TLabel;
    LabelSpotExponent: TLabel;
    ListBoxLights: TListBox;
    ComboBoxLightStyle: TComboBox;
    GroupBoxAmbient: TGroupBox;
    LabelRAmbient: TLabel;
    LabelGAmbient: TLabel;
    LabelBAmbient: TLabel;
    LabelAAmbient: TLabel;
    EditRAmbient: TEdit;
    UpDownRAmbient: TUpDown;
    EditGAmbient: TEdit;
    UpDownGAmbient: TUpDown;
    EditBAmbient: TEdit;
    UpDownBAmbient: TUpDown;
    EditAAmbient: TEdit;
    UpDownAAmbient: TUpDown;
    GroupBoxDiffuse: TGroupBox;
    LabelRDiffuse: TLabel;
    LabelGDiffuse: TLabel;
    LabelBDiffuse: TLabel;
    LabelADiffuse: TLabel;
    EditRDiffuse: TEdit;
    UpDownRDiffuse: TUpDown;
    EditGDiffuse: TEdit;
    UpDownGDiffuse: TUpDown;
    EditBDiffuse: TEdit;
    UpDownBDiffuse: TUpDown;
    EditADiffuse: TEdit;
    UpDownADiffuse: TUpDown;
    GroupBoxSpecular: TGroupBox;
    LabelRSpecular: TLabel;
    LabelGSpecular: TLabel;
    LabelBSpecular: TLabel;
    LabelASpecular: TLabel;
    EditRSpecular: TEdit;
    UpDownRSpecular: TUpDown;
    EditGSpecular: TEdit;
    UpDownGSpecular: TUpDown;
    EditBSpecular: TEdit;
    UpDownBSpecular: TUpDown;
    EditASpecular: TEdit;
    UpDownASpecular: TUpDown;
    CheckBoxShining: TCheckBox;
    GroupBoxPosition: TGroupBox;
    LabelPositionX: TLabel;
    LabelPositionY: TLabel;
    LabelPositionZ: TLabel;
    LabelPositionW: TLabel;
    EditPositionX: TEdit;
    EditPositionY: TEdit;
    EditPositionZ: TEdit;
    EditPositionW: TEdit;
    GroupBoxDirection: TGroupBox;
    LabelSpotDirectionX: TLabel;
    LabelSpotDirectionY: TLabel;
    LabelSpotDirectionZ: TLabel;
    LabelSpotDirectionW: TLabel;
    EditSpotDirectionX: TEdit;
    EditSpotDirectionY: TEdit;
    EditSpotDirectionZ: TEdit;
    EditSpotDirectionW: TEdit;
    EditConstAttenuation: TEdit;
    EditQuadraticAttenuation: TEdit;
    EditSpotCutOff: TEdit;
    EditSpotExponent: TEdit;
    ButtonAdd: TButton;
    ButtonDelete: TButton;
    CheckBoxAttached: TCheckBox;
    CheckBoxMainLight: TCheckBox;
    CheckBoxShadowLight: TCheckBox;
    CheckBoxLensFlareLight: TCheckBox;
    CheckBoxMoonLight: TCheckBox;
    ButtonPositionCamera: TButton;
    ButtonPositionShadow: TButton;
    ButtonPostionLensFlare: TButton;
    ButtonPositionMoon: TButton;
    ButtonSpotDirectionCamera: TButton;
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ListBoxLightsClick(Sender: TObject);
    procedure EditRAmbientChange(Sender: TObject);
    procedure EditGAmbientChange(Sender: TObject);
    procedure EditBAmbientChange(Sender: TObject);
    procedure EditAAmbientChange(Sender: TObject);
    procedure EditRDiffuseChange(Sender: TObject);
    procedure EditGDiffuseChange(Sender: TObject);
    procedure EditBDiffuseChange(Sender: TObject);
    procedure EditADiffuseChange(Sender: TObject);
    procedure EditRSpecularChange(Sender: TObject);
    procedure EditGSpecularChange(Sender: TObject);
    procedure EditBSpecularChange(Sender: TObject);
    procedure EditASpecularChange(Sender: TObject);
    procedure EditPositionXChange(Sender: TObject);
    procedure EditPositionYChange(Sender: TObject);
    procedure EditPositionZChange(Sender: TObject);
    procedure EditPositionWChange(Sender: TObject);
    procedure EditSpotDirectionXChange(Sender: TObject);
    procedure EditSpotDirectionYChange(Sender: TObject);
    procedure EditSpotDirectionZChange(Sender: TObject);
    procedure EditSpotDirectionWChange(Sender: TObject);
    procedure CheckBoxShiningClick(Sender: TObject);
    procedure EditConstAttenuationChange(Sender: TObject);
    procedure EditQuadraticAttenuationChange(Sender: TObject);
    procedure EditSpotCutOffChange(Sender: TObject);
    procedure EditSpotExponentChange(Sender: TObject);
    procedure ComboBoxLightStyleChange(Sender: TObject);
    procedure CheckBoxAttachedClick(Sender: TObject);
    procedure CheckBoxMainLightClick(Sender: TObject);
    procedure CheckBoxShadowLightClick(Sender: TObject);
    procedure CheckBoxLensFlareLightClick(Sender: TObject);
    procedure CheckBoxMoonLightClick(Sender: TObject);
    procedure ButtonPositionCameraClick(Sender: TObject);
    procedure ButtonPositionShadowClick(Sender: TObject);
    procedure ButtonPostionLensFlareClick(Sender: TObject);
    procedure ButtonPositionMoonClick(Sender: TObject);
    procedure ButtonSpotDirectionCameraClick(Sender: TObject);
  private
    FLightSourceManager: TXLightSourceManager;
    procedure SetLightSourceManager(Value: TXLightSourceManager);
  public
    procedure UpdateData;
    procedure UpdateList;
    property LightSourceManager: TXLightSourceManager read FLightSourceManager write SetLightSourceManager;
  end;

function LightSourceManagerForm: TLightSourceManagerForm;
procedure ReleaseLightSourceManagerForm;

implementation

uses
  OSWScene, OSWUtils, XProject;

{$R *.dfm}

var
  vLightSourceManagerForm: TLightSourceManagerForm;

procedure ReleaseLightSourceManagerForm;
begin
  if vLightSourceManagerForm <> nil then
  begin
    vLightSourceManagerForm.Free;
    vLightSourceManagerForm := nil;
  end;
end;

function LightSourceManagerForm: TLightSourceManagerForm;
begin
  if vLightSourceManagerForm = nil then
    vLightSourceManagerForm := TLightSourceManagerForm.Create(nil);
  Result := vLightSourceManagerForm;
end;

procedure TLightSourceManagerForm.SetLightSourceManager(Value: TXLightSourceManager);
begin
  FLightSourceManager := Value;
  UpdateList;
end;

procedure TLightSourceManagerForm.UpdateData;
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    ComboBoxLightStyle.OnChange := nil;
    case LightSourceManager[ListBoxLights.ItemIndex].LightStyle of
      lsSpot: ComboBoxLightStyle.ItemIndex := 0;
      lsOmni: ComboBoxLightStyle.ItemIndex := 1;
      lsParallel: ComboBoxLightStyle.ItemIndex := 2;
    end;
    ComboBoxLightStyle.OnChange := ComboBoxLightStyleChange;
    ComboBoxLightStyle.Enabled := True;
    EditRAmbient.OnChange := nil;
    UpDownRAmbient.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Ambient.Red * 255);
    EditRAmbient.OnChange := EditRAmbientChange;
    EditRAmbient.Enabled := True;
    UpDownRAmbient.Enabled := True;
    EditGAmbient.OnChange := nil;
    UpDownGAmbient.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Ambient.Green * 255);
    EditGAmbient.OnChange := EditGAmbientChange;
    EditGAmbient.Enabled := True;
    UpDownGAmbient.Enabled := True;
    EditBAmbient.OnChange := nil;
    UpDownBAmbient.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Ambient.Blue * 255);
    EditBAmbient.OnChange := EditBAmbientChange;
    EditBAmbient.Enabled := True;
    UpDownBAmbient.Enabled := True;
    EditAAmbient.OnChange := nil;
    UpDownAAmbient.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Ambient.Alpha * 255);
    EditAAmbient.OnChange := EditAAmbientChange;
    EditAAmbient.Enabled := True;
    UpDownAAmbient.Enabled := True;
    EditRDiffuse.OnChange := nil;
    UpDownRDiffuse.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Diffuse.Red * 255);
    EditRDiffuse.OnChange := EditRDiffuseChange;
    EditRDiffuse.Enabled := True;
    UpDownRDiffuse.Enabled := True;
    EditGDiffuse.OnChange := nil;
    UpDownGDiffuse.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Diffuse.Green * 255);
    EditGDiffuse.OnChange := EditGDiffuseChange;
    EditGDiffuse.Enabled := True;
    UpDownGDiffuse.Enabled := True;
    EditBDiffuse.OnChange := nil;
    UpDownBDiffuse.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Diffuse.Blue * 255);
    EditBDiffuse.OnChange := EditBDiffuseChange;
    EditBDiffuse.Enabled := True;
    UpDownBDiffuse.Enabled := True;
    EditADiffuse.OnChange := nil;
    UpDownADiffuse.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Diffuse.Alpha * 255);
    EditADiffuse.OnChange := EditADiffuseChange;
    EditADiffuse.Enabled := True;
    UpDownADiffuse.Enabled := True;
    EditRSpecular.OnChange := nil;
    UpDownRSpecular.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Specular.Red * 255);
    EditRSpecular.OnChange := EditRSpecularChange;
    EditRSpecular.Enabled := True;
    UpDownRSpecular.Enabled := True;
    EditGSpecular.OnChange := nil;
    UpDownGSpecular.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Specular.Green * 255);
    EditGSpecular.OnChange := EditGSpecularChange;
    EditGSpecular.Enabled := True;
    UpDownGSpecular.Enabled := True;
    EditBSpecular.OnChange := nil;
    UpDownBSpecular.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Specular.Blue * 255);
    EditBSpecular.OnChange := EditBSpecularChange;
    EditBSpecular.Enabled := True;
    UpDownBSpecular.Enabled := True;
    EditASpecular.OnChange := nil;
    UpDownASpecular.Position := Round(LightSourceManager[ListBoxLights.ItemIndex].Specular.Alpha * 255);
    EditASpecular.OnChange := EditASpecularChange;
    EditASpecular.Enabled := True;
    UpDownASpecular.Enabled := True;
    EditPositionX.OnChange := nil;
    EditPositionX.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].Position.X);
    EditPositionX.OnChange := EditPositionXChange;
    EditPositionX.Enabled := True;
    EditPositionY.OnChange := nil;
    EditPositionY.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].Position.Y);
    EditPositionY.OnChange := EditPositionYChange;
    EditPositionY.Enabled := True;
    EditPositionZ.OnChange := nil;
    EditPositionZ.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].Position.Z);
    EditPositionZ.OnChange := EditPositionZChange;
    EditPositionZ.Enabled := True;
    EditPositionW.OnChange := nil;
    EditPositionW.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].Position.W);
    EditPositionW.OnChange := EditPositionWChange;
    EditPositionW.Enabled := True;
    EditSpotDirectionX.OnChange := nil;
    EditSpotDirectionX.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].SpotDirection.X);
    EditSpotDirectionX.OnChange := EditSpotDirectionXChange;
    EditSpotDirectionX.Enabled := True;
    EditSpotDirectionY.OnChange := nil;
    EditSpotDirectionY.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].SpotDirection.Y);
    EditSpotDirectionY.OnChange := EditSpotDirectionYChange;
    EditSpotDirectionY.Enabled := True;
    EditSpotDirectionZ.OnChange := nil;
    EditSpotDirectionZ.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].SpotDirection.Z);
    EditSpotDirectionZ.OnChange := EditSpotDirectionZChange;
    EditSpotDirectionZ.Enabled := True;
    EditSpotDirectionW.OnChange := nil;
    EditSpotDirectionW.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].SpotDirection.W);
    EditSpotDirectionW.OnChange := EditSpotDirectionWChange;
    EditSpotDirectionW.Enabled := True;
    EditConstAttenuation.OnChange := nil;
    EditConstAttenuation.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].ConstAttenuation);
    EditConstAttenuation.OnChange := EditConstAttenuationChange;
    EditConstAttenuation.Enabled := True;
    EditQuadraticAttenuation.OnChange := nil;
    EditQuadraticAttenuation.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].QuadraticAttenuation);
    EditQuadraticAttenuation.OnChange := EditQuadraticAttenuationChange;
    EditQuadraticAttenuation.Enabled := True;
    EditSpotCutOff.OnChange := nil;
    EditSpotCutOff.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].SpotCutOff);
    EditSpotCutOff.OnChange := EditSpotCutOffChange;
    EditSpotCutOff.Enabled := True;
    EditSpotExponent.OnChange := nil;
    EditSpotExponent.Text := FloatToStrDot(LightSourceManager[ListBoxLights.ItemIndex].SpotExponent);
    EditSpotExponent.OnChange := EditSpotExponentChange;
    EditSpotExponent.Enabled := True;
    CheckBoxShining.OnClick := nil;
    CheckBoxShining.Checked := LightSourceManager[ListBoxLights.ItemIndex].Shining;
    CheckBoxShining.OnClick := CheckBoxShiningClick;
    CheckBoxShining.Enabled := True;
    CheckBoxMainLight.OnClick := nil;
    CheckBoxMainLight.Checked := ListBoxLights.ItemIndex = LightSourceManager.MainIndex;
    CheckBoxMainLight.OnClick := CheckBoxMainLightClick;
    CheckBoxMainLight.Enabled := True;
    CheckBoxShadowLight.OnClick := nil;
    CheckBoxShadowLight.Checked := ListBoxLights.ItemIndex = LightSourceManager.ShadowIndex;
    CheckBoxShadowLight.OnClick := CheckBoxShadowLightClick;
    CheckBoxShadowLight.Enabled := True;
    CheckBoxLensFlareLight.OnClick := nil;
    CheckBoxLensFlareLight.Checked := ListBoxLights.ItemIndex = LightSourceManager.LensFlareIndex;
    CheckBoxLensFlareLight.OnClick := CheckBoxLensFlareLightClick;
    CheckBoxLensFlareLight.Enabled := True;
    CheckBoxMoonLight.OnClick := nil;
    CheckBoxMoonLight.Checked := ListBoxLights.ItemIndex = LightSourceManager.MoonIndex;
    CheckBoxMoonLight.OnClick := CheckBoxMoonLightClick;
    CheckBoxMoonLight.Enabled := True;
    CheckBoxAttached.OnClick := nil;
    CheckBoxAttached.Checked := LightSourceManager.Attached;
    CheckBoxAttached.OnClick := CheckBoxAttachedClick;
    CheckBoxAttached.Enabled := True;
  end
  else
  begin
    EditRAmbient.OnChange := nil;
    UpDownRAmbient.Position := 0;
    EditRAmbient.Enabled := False;
    UpDownRAmbient.Enabled := False;
    EditGAmbient.OnChange := nil;
    UpDownGAmbient.Position := 0;
    EditGAmbient.Enabled := False;
    UpDownGAmbient.Enabled := False;
    EditBAmbient.OnChange := nil;
    UpDownBAmbient.Position := 0;
    EditBAmbient.Enabled := False;
    UpDownBAmbient.Enabled := False;
    EditAAmbient.OnChange := nil;
    UpDownAAmbient.Position := 0;
    EditAAmbient.Enabled := False;
    UpDownAAmbient.Enabled := False;
    EditRDiffuse.OnChange := nil;
    UpDownRDiffuse.Position := 0;
    EditRDiffuse.Enabled := False;
    UpDownRDiffuse.Enabled := False;
    EditGDiffuse.OnChange := nil;
    UpDownGDiffuse.Position := 0;
    EditGDiffuse.Enabled := False;
    UpDownGDiffuse.Enabled := False;
    EditBDiffuse.OnChange := nil;
    UpDownBDiffuse.Position := 0;
    EditBDiffuse.Enabled := False;
    UpDownBDiffuse.Enabled := False;
    EditADiffuse.OnChange := nil;
    UpDownADiffuse.Position := 0;
    EditADiffuse.Enabled := False;
    UpDownADiffuse.Enabled := False;
    EditRSpecular.OnChange := nil;
    UpDownRSpecular.Position := 0;
    EditRSpecular.Enabled := False;
    UpDownRSpecular.Enabled := False;
    EditGSpecular.OnChange := nil;
    UpDownGSpecular.Position := 0;
    EditGSpecular.Enabled := False;
    UpDownGSpecular.Enabled := False;
    EditBSpecular.OnChange := nil;
    UpDownBSpecular.Position := 0;
    EditBSpecular.Enabled := False;
    UpDownBSpecular.Enabled := False;
    EditASpecular.OnChange := nil;
    UpDownASpecular.Position := 0;
    EditASpecular.Enabled := False;
    UpDownASpecular.Enabled := False;
    EditPositionX.OnChange := nil;
    EditPositionX.Text := '';
    EditPositionX.Enabled := False;
    EditPositionY.OnChange := nil;
    EditPositionY.Text := '';
    EditPositionY.Enabled := False;
    EditPositionZ.OnChange := nil;
    EditPositionZ.Text := '';
    EditPositionZ.Enabled := False;
    EditPositionW.OnChange := nil;
    EditPositionW.Text := '';
    EditPositionW.Enabled := False;
    EditSpotDirectionX.OnChange := nil;
    EditSpotDirectionX.Text := '';
    EditSpotDirectionX.Enabled := False;
    EditSpotDirectionY.OnChange := nil;
    EditSpotDirectionY.Text := '';
    EditSpotDirectionY.Enabled := False;
    EditSpotDirectionZ.OnChange := nil;
    EditSpotDirectionZ.Text := '';
    EditSpotDirectionZ.Enabled := False;
    EditSpotDirectionW.OnChange := nil;
    EditSpotDirectionW.Text := '';
    EditSpotDirectionW.Enabled := False;
    EditConstAttenuation.OnChange := nil;
    EditConstAttenuation.Text := '';
    EditConstAttenuation.Enabled := False;
    EditQuadraticAttenuation.OnChange := nil;
    EditQuadraticAttenuation.Text := '';
    EditQuadraticAttenuation.Enabled := False;
    EditSpotCutOff.OnChange := nil;
    EditSpotCutOff.Text := '';
    EditSpotCutOff.Enabled := False;
    EditSpotExponent.OnChange := nil;
    EditSpotExponent.Text := '';
    EditSpotExponent.Enabled := False;
    CheckBoxShining.OnClick := nil;
    CheckBoxShining.Checked := False;
    CheckBoxShining.Enabled := False;
    ComboBoxLightStyle.OnChange := nil;
    ComboBoxLightStyle.ItemIndex := 0;
    ComboBoxLightStyle.Enabled := False;
    CheckBoxMainLight.OnClick := nil;
    CheckBoxMainLight.Checked := False;
    CheckBoxMainLight.Enabled := False;
    CheckBoxShadowLight.OnClick := nil;
    CheckBoxShadowLight.Checked := False;
    CheckBoxShadowLight.Enabled := False;
    CheckBoxLensFlareLight.OnClick := nil;
    CheckBoxLensFlareLight.Checked := False;
    CheckBoxLensFlareLight.Enabled := False;
    CheckBoxMoonLight.OnClick := nil;
    CheckBoxMoonLight.Checked := False;
    CheckBoxMoonLight.Enabled := False;
    CheckBoxAttached.OnClick := nil;
    CheckBoxAttached.Checked := False;
    CheckBoxAttached.Enabled := False;
  end;
end;

procedure TLightSourceManagerForm.UpdateList;
var
  I: Integer;
begin
  if LightSourceManager <> nil then
  begin
    LightSourceManager.Defragmentation;
    ListBoxLights.Clear;
    for I := 0 to LightSourceManager.Count - 1 do
      ListBoxLights.Items.Add(IntToStr(I));
  end;
  UpdateData;
end;

procedure TLightSourceManagerForm.ButtonOpenClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and OpenDialog.Execute then
  begin
    LightSourceManager.LoadFromFile(OpenDialog.FileName);
    UpdateList;
  end;
end;

procedure TLightSourceManagerForm.ButtonSaveClick(Sender: TObject);
begin
  if LightSourceManager <> nil then
    LightSourceManager.SaveToFile(LightSourceManager.FileName);
end;

procedure TLightSourceManagerForm.ButtonSaveAsClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and SaveDialog.Execute then
    LightSourceManager.SaveToFile(SaveDialog.FileName);
end;

procedure TLightSourceManagerForm.ButtonAddClick(Sender: TObject);
begin
  if LightSourceManager <> nil then
  begin
    LightSourceManager.Add;
    UpdateList;
  end;
end;

procedure TLightSourceManagerForm.ButtonDeleteClick(Sender: TObject);
begin
  if LightSourceManager <> nil then
  begin
    LightSourceManager.Delete(ListBoxLights.ItemIndex);
    UpdateList;
  end;
end;

procedure TLightSourceManagerForm.ListBoxLightsClick(Sender: TObject);
begin
  UpdateData;
end;

procedure TLightSourceManagerForm.EditRAmbientChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Ambient.Red := UpDownRAmbient.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditGAmbientChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Ambient.Green := UpDownAAmbient.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditBAmbientChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Ambient.Blue := UpDownBAmbient.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditAAmbientChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Ambient.Alpha := UpDownAAmbient.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditRDiffuseChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Diffuse.Red := UpDownRDiffuse.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditGDiffuseChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Diffuse.Green := UpDownGDiffuse.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditBDiffuseChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Diffuse.Blue := UpDownBDiffuse.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditADiffuseChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Diffuse.Alpha := UpDownADiffuse.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditRSpecularChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Specular.Red := UpDownRSpecular.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditGSpecularChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Specular.Green := UpDownGSpecular.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditBSpecularChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Specular.Blue := UpDownBSpecular.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditASpecularChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].Specular.Alpha := UpDownASpecular.Position / 255;
  end;
end;

procedure TLightSourceManagerForm.EditPositionXChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].Position.X := StrToFloatDef(EditPositionX.Text, 0);
end;

procedure TLightSourceManagerForm.EditPositionYChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].Position.Y := StrToFloatDef(EditPositionY.Text, 0);
end;

procedure TLightSourceManagerForm.EditPositionZChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].Position.Z := StrToFloatDef(EditPositionZ.Text, 0);
end;

procedure TLightSourceManagerForm.EditPositionWChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].Position.W := StrToFloatDef(EditPositionW.Text, 1);
end;

procedure TLightSourceManagerForm.EditSpotDirectionXChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].SpotDirection.X := StrToFloatDef(EditSpotDirectionX.Text, 0);
end;

procedure TLightSourceManagerForm.EditSpotDirectionYChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].SpotDirection.Y := StrToFloatDef(EditSpotDirectionY.Text, 0);
end;

procedure TLightSourceManagerForm.EditSpotDirectionZChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].SpotDirection.Z := StrToFloatDef(EditSpotDirectionZ.Text, 0);
end;

procedure TLightSourceManagerForm.EditSpotDirectionWChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].SpotDirection.W := StrToFloatDef(EditSpotDirectionW.Text, 0);
end;

procedure TLightSourceManagerForm.CheckBoxShiningClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].Shining := CheckBoxShining.Checked;
end;

procedure TLightSourceManagerForm.EditConstAttenuationChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].ConstAttenuation := StrToFloatDef(EditConstAttenuation.Text, 0);
end;

procedure TLightSourceManagerForm.EditQuadraticAttenuationChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].QuadraticAttenuation := StrToFloatDef(EditQuadraticAttenuation.Text,
      0);
end;

procedure TLightSourceManagerForm.EditSpotCutOffChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].SpotCutOff := StrToFloatDef(EditSpotCutOff.Text, 0);
end;

procedure TLightSourceManagerForm.EditSpotExponentChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager[ListBoxLights.ItemIndex].SpotExponent := StrToFloatDef(EditSpotExponent.Text, 0);
end;

procedure TLightSourceManagerForm.ComboBoxLightStyleChange(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    case ComboBoxLightStyle.ItemIndex of
      0: LightSourceManager[ListBoxLights.ItemIndex].LightStyle := lsSpot;
      1: LightSourceManager[ListBoxLights.ItemIndex].LightStyle := lsOmni;
      2: LightSourceManager[ListBoxLights.ItemIndex].LightStyle := lsParallel;
    end;
end;

procedure TLightSourceManagerForm.CheckBoxAttachedClick(Sender: TObject);
begin
  if LightSourceManager <> nil then
  begin
    LightSourceManager.Attached := not LightSourceManager.Attached;
    CheckBoxAttached.Checked := LightSourceManager.Attached;
  end;
end;

procedure TLightSourceManagerForm.CheckBoxMainLightClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager.MainIndex := ListBoxLights.ItemIndex;
    CheckBoxMainLight.Checked := LightSourceManager.MainIndex = ListBoxLights.ItemIndex;
  end;
end;

procedure TLightSourceManagerForm.CheckBoxShadowLightClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager.ShadowIndex := ListBoxLights.ItemIndex;
    CheckBoxShadowLight.Checked := LightSourceManager.ShadowIndex = ListBoxLights.ItemIndex;
  end;
end;

procedure TLightSourceManagerForm.CheckBoxLensFlareLightClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    if LightSourceManager.LensFlareIndex = ListBoxLights.ItemIndex then
    begin
      LightSourceManager.LensFlareIndex := -1;
      CheckBoxLensFlareLight.Checked := False;
    end
    else
    begin
      LightSourceManager.LensFlareIndex := ListBoxLights.ItemIndex;
      CheckBoxLensFlareLight.Checked := True;
    end;
  end;
end;

procedure TLightSourceManagerForm.CheckBoxMoonLightClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    if LightSourceManager.MoonIndex = ListBoxLights.ItemIndex then
    begin
      LightSourceManager.MoonIndex := -1;
      CheckBoxMoonLight.Checked := False;
    end
    else
    begin
      LightSourceManager.MoonIndex := ListBoxLights.ItemIndex;
      CheckBoxMoonLight.Checked := True;
    end;
  end;
end;

procedure TLightSourceManagerForm.ButtonPositionCameraClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (gProject <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].AbsolutePosition := gProject.Camera.AbsolutePosition;
    UpdateData;
  end;
end;

procedure TLightSourceManagerForm.ButtonPositionShadowClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (gProject <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].AbsolutePosition := LightSourceManager.ShadowLight.AbsolutePosition;
    UpdateData;
  end;
end;

procedure TLightSourceManagerForm.ButtonPostionLensFlareClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (gProject <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].AbsolutePosition := gProject.Environment.LensFlare.AbsolutePosition;
    UpdateData;
  end;
end;

procedure TLightSourceManagerForm.ButtonPositionMoonClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (gProject <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].AbsolutePosition := gProject.Environment.Moon.AbsolutePosition;
    UpdateData;
  end;
end;

procedure TLightSourceManagerForm.ButtonSpotDirectionCameraClick(Sender: TObject);
begin
  if (LightSourceManager <> nil) and (gProject <> nil) and (ListBoxLights.ItemIndex >= 0) and
    (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager[ListBoxLights.ItemIndex].SpotDirection.AsVector := gProject.Camera.AbsolutePosition;
    UpdateData;
  end;
end;

initialization

finalization
  ReleaseLightSourceManagerForm;

end.

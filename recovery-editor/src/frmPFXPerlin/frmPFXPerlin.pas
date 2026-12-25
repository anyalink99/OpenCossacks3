unit frmPFXPerlin;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, OSWPerlinPFX,
  OSWParticleFX;

type
  TFormPFXPerlin = class(TForm)
    LabelTexMapSize: TLabel;
    EditTexMapSize: TEdit;
    LabelSmoothness: TLabel;
    EditSmoothness: TEdit;
    LabelBrightness: TLabel;
    EditBrightness: TEdit;
    LabelGamma: TLabel;
    EditGamma: TEdit;
    LabelNoiseSeed: TLabel;
    EditNoiseSeed: TEdit;
    LabelNoiseScale: TLabel;
    EditNoiseScale: TEdit;
    LabelNoiseAmplitude: TLabel;
    EditNoiseAmplitude: TEdit;
    LabelColorMode: TLabel;
    ComboBoxColorMode: TComboBox;
    LabelSpritesPerTexture: TLabel;
    ComboBoxSpritesPerTexture: TComboBox;
    LabelParticleSize: TLabel;
    EditParticleSize: TEdit;
    LabelColorInner: TLabel;
    EditColorInner: TEdit;
    ButtonColorInner: TButton;
    LabelColorOuter: TLabel;
    EditColorOuter: TEdit;
    ButtonColorOuter: TButton;
    LabelAspectRatio: TLabel;
    EditAspectRatio: TEdit;
    LabelRotation: TLabel;
    EditRotation: TEdit;
    LabelBlendingMode: TLabel;
    ComboBoxBlendingMode: TComboBox;
    LabelAcceleration: TLabel;
    EditAcceleration: TEdit;
    ButtonAcceleration: TButton;
    LabelFriction: TLabel;
    EditFriction: TEdit;
    Panel: TPanel;
    ButtonLifeColorsAdd: TButton;
    ButtonLifeColorsRemove: TButton;
    EditLifeColorsSizeScale: TEdit;
    LabelLifeColorsSizeScale: TLabel;
    EditLifeColorsLifeTime: TEdit;
    LabelLifeColorsLifeTime: TLabel;
    EditLifeColorsColorOuter: TEdit;
    ButtonLifeColorsColorOuter: TButton;
    LabelLifeColorsColorOuter: TLabel;
    EditLifeColorsColorInner: TEdit;
    ButtonLifeColorsColorInner: TButton;
    LabelLifeColorsColorInner: TLabel;
    ListBoxLifeColors: TListBox;
    LabelLifeColors: TLabel;
    LabelLifeColorsRotateAngle: TLabel;
    EditLifeColorsRotateAngle: TEdit;
    LabelShareLibMaterialName: TLabel;
    EditShareLibMaterialName: TEdit;
    CheckBoxMixLSDiff0: TCheckBox;
    EditMixLSDiff0Factor: TEdit;
    CheckBoxZTest: TCheckBox;
    CheckBoxZSort: TCheckBox;
    CheckBoxPointLightImage: TCheckBox;
    CheckBoxNoFog: TCheckBox;
    procedure EditTexMapSizeChange(Sender: TObject);
    procedure EditSmoothnessChange(Sender: TObject);
    procedure EditBrightnessChange(Sender: TObject);
    procedure EditGammaChange(Sender: TObject);
    procedure EditNoiseSeedChange(Sender: TObject);
    procedure EditNoiseScaleChange(Sender: TObject);
    procedure EditNoiseAmplitudeChange(Sender: TObject);
    procedure ComboBoxColorModeChange(Sender: TObject);
    procedure ComboBoxSpritesPerTextureChange(Sender: TObject);
    procedure EditParticleSizeChange(Sender: TObject);
    procedure ButtonColorInnerClick(Sender: TObject);
    procedure ButtonColorOuterClick(Sender: TObject);
    procedure ListBoxLifeColorsClick(Sender: TObject);
    procedure ButtonLifeColorsColorInnerClick(Sender: TObject);
    procedure ButtonLifeColorsColorOuterClick(Sender: TObject);
    procedure EditLifeColorsLifeTimeChange(Sender: TObject);
    procedure EditLifeColorsSizeScaleChange(Sender: TObject);
    procedure ButtonLifeColorsAddClick(Sender: TObject);
    procedure ButtonLifeColorsRemoveClick(Sender: TObject);
    procedure EditAspectRatioChange(Sender: TObject);
    procedure EditRotationChange(Sender: TObject);
    procedure ComboBoxBlendingModeChange(Sender: TObject);
    procedure ButtonAccelerationClick(Sender: TObject);
    procedure EditFrictionChange(Sender: TObject);
    procedure EditLifeColorsRotateAngleChange(Sender: TObject);
    procedure EditShareLibMaterialNameChange(Sender: TObject);
    procedure CheckBoxMixLSDiff0Click(Sender: TObject);
    procedure EditMixLSDiff0FactorChange(Sender: TObject);
    procedure CheckBoxZTestClick(Sender: TObject);
    procedure CheckBoxZSortClick(Sender: TObject);
    procedure CheckBoxPointLightImageClick(Sender: TObject);
    procedure CheckBoxNoFogClick(Sender: TObject);
  private
    FPerlinPFXManager: TOSWPerlinPFXManager;
    procedure SetPerlinPFXManager(Value: TOSWPerlinPFXManager);
    function GetSelectedLifeColor: TPFXLifeColor;
  published
    property PerlinPFXManager: TOSWPerlinPFXManager read FPerlinPFXManager write SetPerlinPFXManager;
    property SelectedLifeColor: TPFXLifeColor read GetSelectedLifeColor;
  end;

var
  vFormPFXPerlin: TFormPFXPerlin;

function FormPFXPerlin: TFormPFXPerlin;
procedure ReleaseFormPFXPerlin;

implementation

uses
  OSWVectorTypes, OSWGeometry, frmColorEditor, OSWTexture, FVectorEditor;

{$R *.dfm}

function FormPFXPerlin: TFormPFXPerlin;
begin
  if not Assigned(vFormPFXPerlin) then
    vFormPFXPerlin := TFormPFXPerlin.Create(nil);
  Result := vFormPFXPerlin;
end;

procedure ReleaseFormPFXPerlin;
begin
  if Assigned(vFormPFXPerlin) then
  begin
    vFormPFXPerlin.Free;
    vFormPFXPerlin := nil;
  end;
end;

procedure TFormPFXPerlin.SetPerlinPFXManager(Value: TOSWPerlinPFXManager);
var
  N: Integer;
  I: Integer;
begin
  FPerlinPFXManager := Value;
  EditTexMapSize.Enabled := False;
  EditSmoothness.Enabled := False;
  EditBrightness.Enabled := False;
  EditGamma.Enabled := False;
  EditNoiseSeed.Enabled := False;
  EditNoiseScale.Enabled := False;
  EditNoiseAmplitude.Enabled := False;
  ComboBoxColorMode.Enabled := False;
  ComboBoxSpritesPerTexture.Enabled := False;
  EditParticleSize.Enabled := False;
  EditColorInner.Enabled := False;
  ButtonColorInner.Enabled := False;
  EditColorOuter.Enabled := False;
  ButtonColorOuter.Enabled := False;
  EditAspectRatio.Enabled := False;
  EditRotation.Enabled := False;
  ComboBoxBlendingMode.Enabled := False;
  EditAcceleration.Enabled := False;
  ButtonAcceleration.Enabled := False;
  EditFriction.Enabled := False;
  ButtonLifeColorsAdd.Enabled := False;
  ButtonLifeColorsRemove.Enabled := False;
  EditLifeColorsSizeScale.Enabled := False;
  EditLifeColorsLifeTime.Enabled := False;
  EditLifeColorsRotateAngle.Enabled := False;
  EditLifeColorsColorOuter.Enabled := False;
  ButtonLifeColorsColorOuter.Enabled := False;
  EditLifeColorsColorInner.Enabled := False;
  ButtonLifeColorsColorInner.Enabled := False;
  ListBoxLifeColors.Clear;
  ListBoxLifeColors.Enabled := False;
  EditShareLibMaterialName.Enabled := False;
  CheckBoxMixLSDiff0.Enabled := False;
  EditMixLSDiff0Factor.Enabled := False;
  CheckBoxZTest.Enabled := False;
  CheckBoxZSort.Enabled := False;
  CheckBoxPointLightImage.Enabled := False;
  CheckBoxNoFog.Enabled := False;
  if Assigned(FPerlinPFXManager) then
  begin
    EditTexMapSize.Text := IntToStr(FPerlinPFXManager.TexMapSize);
    EditSmoothness.Text := FloatToStr(FPerlinPFXManager.Smoothness);
    EditBrightness.Text := FloatToStr(FPerlinPFXManager.Brightness);
    EditGamma.Text := FloatToStr(FPerlinPFXManager.Gamma);
    EditNoiseSeed.Text := IntToStr(FPerlinPFXManager.NoiseSeed);
    EditNoiseScale.Text := IntToStr(FPerlinPFXManager.NoiseScale);
    EditNoiseAmplitude.Text := IntToStr(FPerlinPFXManager.NoiseAmplitude);
    ComboBoxColorMode.ItemIndex := Integer(FPerlinPFXManager.ColorMode);
    ComboBoxSpritesPerTexture.ItemIndex := Integer(FPerlinPFXManager.SpritesPerTexture);
    EditParticleSize.Text := FloatToStr(FPerlinPFXManager.ParticleSize);
    EditColorInner.Text := FPerlinPFXManager.ColorInner.AsString;
    EditColorOuter.Text := FPerlinPFXManager.ColorOuter.AsString;
    EditAspectRatio.Text := FloatToStr(FPerlinPFXManager.AspectRatio);
    EditRotation.Text := FloatToStr(FPerlinPFXManager.Rotation);
    ComboBoxBlendingMode.ItemIndex := Integer(FPerlinPFXManager.BlendingMode);
    EditAcceleration.Text := FPerlinPFXManager.Acceleration.AsString;
    EditFriction.Text := FloatToStr(FPerlinPFXManager.Friction);
    EditShareLibMaterialName.Text := FPerlinPFXManager.ShareLibMaterialName;
    CheckBoxMixLSDiff0.Checked := FPerlinPFXManager.UseLightColor;
    EditMixLSDiff0Factor.Text := FloatToStr(FPerlinPFXManager.LightColorRatio);
    CheckBoxZTest.Checked := FPerlinPFXManager.ZTest;
    CheckBoxZSort.Checked := FPerlinPFXManager.ZSort;
    CheckBoxPointLightImage.Checked := FPerlinPFXManager.PointLightImage;
    CheckBoxNoFog.Checked := FPerlinPFXManager.NoFog;
    N := FPerlinPFXManager.LifeColors.Count;
    for I := 0 to N - 1 do
    begin
      ListBoxLifeColors.Items.Add(IntToStr(I));
    end;
    EditTexMapSize.Enabled := True;
    EditSmoothness.Enabled := True;
    EditBrightness.Enabled := True;
    EditGamma.Enabled := True;
    EditNoiseSeed.Enabled := True;
    EditNoiseScale.Enabled := True;
    EditNoiseAmplitude.Enabled := True;
    ComboBoxColorMode.Enabled := True;
    ComboBoxSpritesPerTexture.Enabled := True;
    EditParticleSize.Enabled := True;
    EditColorInner.Enabled := True;
    ButtonColorInner.Enabled := True;
    EditColorOuter.Enabled := True;
    ButtonColorOuter.Enabled := True;
    EditAspectRatio.Enabled := True;
    EditRotation.Enabled := True;
    ComboBoxBlendingMode.Enabled := True;
    EditAcceleration.Enabled := True;
    ButtonAcceleration.Enabled := True;
    EditFriction.Enabled := True;
    ButtonLifeColorsAdd.Enabled := True;
    ListBoxLifeColors.Enabled := True;
    EditShareLibMaterialName.Enabled := True;
    CheckBoxMixLSDiff0.Enabled := True;
    EditMixLSDiff0Factor.Enabled := True;
    CheckBoxZTest.Enabled := True;
    CheckBoxZSort.Enabled := True;
    CheckBoxPointLightImage.Enabled := True;
    CheckBoxNoFog.Enabled := True;
  end;
end;

function TFormPFXPerlin.GetSelectedLifeColor: TPFXLifeColor;
begin
  Result := nil;
  if Assigned(FPerlinPFXManager) then
    if (ListBoxLifeColors.ItemIndex >= 0) and (ListBoxLifeColors.ItemIndex < FPerlinPFXManager.LifeColors.Count) then
      Result := FPerlinPFXManager.LifeColors[ListBoxLifeColors.ItemIndex];
end;

procedure TFormPFXPerlin.EditTexMapSizeChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.TexMapSize := StrToIntDef(EditTexMapSize.Text, 6);
end;

procedure TFormPFXPerlin.EditSmoothnessChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.Smoothness := StrToFloatDef(EditSmoothness.Text, 1);
end;

procedure TFormPFXPerlin.EditBrightnessChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.Brightness := StrToFloatDef(EditBrightness.Text, 1);
end;

procedure TFormPFXPerlin.EditGammaChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.Gamma := StrToFloatDef(EditGamma.Text, 1);
end;

procedure TFormPFXPerlin.EditNoiseSeedChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.NoiseSeed := StrToIntDef(EditNoiseSeed.Text, 0);
end;

procedure TFormPFXPerlin.EditNoiseScaleChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.NoiseScale := StrToIntDef(EditNoiseScale.Text, 100);
end;

procedure TFormPFXPerlin.EditNoiseAmplitudeChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.NoiseAmplitude := StrToIntDef(EditNoiseAmplitude.Text, 50);
end;

procedure TFormPFXPerlin.ComboBoxColorModeChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.ColorMode := TSpriteColorMode(ComboBoxColorMode.ItemIndex);
end;

procedure TFormPFXPerlin.ComboBoxSpritesPerTextureChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.SpritesPerTexture := TSpritesPerTexture(ComboBoxSpritesPerTexture.ItemIndex);
end;

procedure TFormPFXPerlin.EditParticleSizeChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.ParticleSize := StrToFloatDef(EditParticleSize.Text, 1);
end;

procedure TFormPFXPerlin.ButtonColorInnerClick(Sender: TObject);
var
  Color: TVector4f;
begin
  if Assigned(FPerlinPFXManager) then
  begin
    SetVector(Color, FPerlinPFXManager.ColorInner.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      FPerlinPFXManager.ColorInner.Color := Color;
      EditColorInner.Text := FPerlinPFXManager.ColorInner.AsString;
    end;
  end;
end;

procedure TFormPFXPerlin.ButtonColorOuterClick(Sender: TObject);
var
  Color: TVector4f;
begin
  if Assigned(FPerlinPFXManager) then
  begin
    SetVector(Color, FPerlinPFXManager.ColorOuter.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      FPerlinPFXManager.ColorOuter.Color := Color;
      EditColorOuter.Text := FPerlinPFXManager.ColorOuter.AsString;
    end;
  end;
end;

procedure TFormPFXPerlin.ListBoxLifeColorsClick(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
  begin
    if Assigned(SelectedLifeColor) then
    begin
      ButtonLifeColorsAdd.Enabled := True;
      ButtonLifeColorsRemove.Enabled := True;
      EditLifeColorsSizeScale.Text := FloatToStr(SelectedLifeColor.SizeScale);
      EditLifeColorsSizeScale.Enabled := True;
      EditLifeColorsLifeTime.Text := FloatToStr(SelectedLifeColor.LifeTime);
      EditLifeColorsLifeTime.Enabled := True;
      EditLifeColorsRotateAngle.Text := FloatToStr(SelectedLifeColor.RotateAngle);
      EditLifeColorsRotateAngle.Enabled := True;
      EditLifeColorsColorOuter.Text := SelectedLifeColor.ColorOuter.AsString;
      EditLifeColorsColorOuter.Enabled := True;
      ButtonLifeColorsColorOuter.Enabled := True;
      EditLifeColorsColorInner.Text := SelectedLifeColor.ColorInner.AsString;
      EditLifeColorsColorInner.Enabled := True;
      ButtonLifeColorsColorInner.Enabled := True;
    end
    else
    begin
      ButtonLifeColorsAdd.Enabled := True;
      ButtonLifeColorsRemove.Enabled := False;
      EditLifeColorsSizeScale.Enabled := False;
      EditLifeColorsLifeTime.Enabled := False;
      EditLifeColorsRotateAngle.Enabled := False;
      EditLifeColorsColorOuter.Enabled := False;
      ButtonLifeColorsColorOuter.Enabled := False;
      EditLifeColorsColorInner.Enabled := False;
      ButtonLifeColorsColorInner.Enabled := False;
      EditLifeColorsSizeScale.Text := '';
      EditLifeColorsLifeTime.Text := '';
      EditLifeColorsColorOuter.Text := '';
      EditLifeColorsColorInner.Text := '';
      EditLifeColorsRotateAngle.Text := '';
    end;
  end;
end;

procedure TFormPFXPerlin.ButtonLifeColorsColorInnerClick(Sender: TObject);
var
  Color: TVector4f;
begin
  if Assigned(SelectedLifeColor) then
  begin
    SetVector(Color, SelectedLifeColor.ColorInner.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      SelectedLifeColor.ColorInner.Color := Color;
      EditLifeColorsColorInner.Text := SelectedLifeColor.ColorInner.AsString;
    end;
  end;
end;

procedure TFormPFXPerlin.ButtonLifeColorsColorOuterClick(Sender: TObject);
var
  Color: TVector4f;
begin
  if Assigned(SelectedLifeColor) then
  begin
    SetVector(Color, SelectedLifeColor.ColorOuter.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      SelectedLifeColor.ColorOuter.Color := Color;
      EditLifeColorsColorOuter.Text := SelectedLifeColor.ColorOuter.AsString;
    end;
  end;
end;

procedure TFormPFXPerlin.EditLifeColorsLifeTimeChange(Sender: TObject);
begin
  if Assigned(SelectedLifeColor) then
    SelectedLifeColor.LifeTime := StrToFloatDef(EditLifeColorsLifeTime.Text, 1);
end;

procedure TFormPFXPerlin.EditLifeColorsSizeScaleChange(Sender: TObject);
begin
  if Assigned(SelectedLifeColor) then
    SelectedLifeColor.SizeScale := StrToFloatDef(EditLifeColorsSizeScale.Text, 1);
end;

procedure TFormPFXPerlin.ButtonLifeColorsAddClick(Sender: TObject);
var
  N: Integer;
  I: Integer;
begin
  if Assigned(FPerlinPFXManager) then
  begin
    FPerlinPFXManager.LifeColors.Add;
    ListBoxLifeColors.Clear;
    N := FPerlinPFXManager.LifeColors.Count;
    for I := 0 to N - 1 do
    begin
      ListBoxLifeColors.Items.Add(IntToStr(I));
    end;
  end;
end;

procedure TFormPFXPerlin.ButtonLifeColorsRemoveClick(Sender: TObject);
var
  N: Integer;
  I: Integer;
begin
  if Assigned(SelectedLifeColor) then
  begin
    FPerlinPFXManager.LifeColors.Delete(SelectedLifeColor.Index);
    ListBoxLifeColors.Clear;
    N := FPerlinPFXManager.LifeColors.Count;
    for I := 0 to N - 1 do
    begin
      ListBoxLifeColors.Items.Add(IntToStr(I));
    end;
    ButtonLifeColorsAdd.Enabled := True;
    ButtonLifeColorsRemove.Enabled := False;
    EditLifeColorsSizeScale.Enabled := False;
    EditLifeColorsLifeTime.Enabled := False;
    EditLifeColorsRotateAngle.Enabled := False;
    EditLifeColorsColorOuter.Enabled := False;
    ButtonLifeColorsColorOuter.Enabled := False;
    EditLifeColorsColorInner.Enabled := False;
    ButtonLifeColorsColorInner.Enabled := False;
    EditLifeColorsSizeScale.Text := '';
    EditLifeColorsLifeTime.Text := '';
    EditLifeColorsColorOuter.Text := '';
    EditLifeColorsColorInner.Text := '';
    EditLifeColorsRotateAngle.Text := '';
  end;
end;

procedure TFormPFXPerlin.EditAspectRatioChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.AspectRatio := StrToFloatDef(EditAspectRatio.Text, 1);
end;

procedure TFormPFXPerlin.EditRotationChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.Rotation := StrToFloatDef(EditRotation.Text, 0);
end;

procedure TFormPFXPerlin.ComboBoxBlendingModeChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.BlendingMode := TBlendingMode(ComboBoxBlendingMode.ItemIndex);
end;

procedure TFormPFXPerlin.ButtonAccelerationClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Assigned(FPerlinPFXManager) then
  begin
    X := FPerlinPFXManager.Acceleration.X;
    Y := FPerlinPFXManager.Acceleration.Y;
    Z := FPerlinPFXManager.Acceleration.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FPerlinPFXManager.Acceleration.X := X;
      FPerlinPFXManager.Acceleration.Y := Y;
      FPerlinPFXManager.Acceleration.Z := Z;
      EditAcceleration.Text := FPerlinPFXManager.Acceleration.AsString;
    end;
  end;
end;

procedure TFormPFXPerlin.EditFrictionChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.Friction := StrToFloatDef(EditFriction.Text, 1);
end;

procedure TFormPFXPerlin.EditLifeColorsRotateAngleChange(Sender: TObject);
begin
  if Assigned(SelectedLifeColor) then
    SelectedLifeColor.RotateAngle := StrToFloatDef(EditLifeColorsRotateAngle.Text, 0);
end;

procedure TFormPFXPerlin.EditShareLibMaterialNameChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.ShareLibMaterialName := EditShareLibMaterialName.Text;
end;

procedure TFormPFXPerlin.CheckBoxMixLSDiff0Click(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.UseLightColor := CheckBoxMixLSDiff0.Checked;
end;

procedure TFormPFXPerlin.EditMixLSDiff0FactorChange(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.LightColorRatio := StrToFloatDef(EditMixLSDiff0Factor.Text, 0.25);
end;

procedure TFormPFXPerlin.CheckBoxZTestClick(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.ZTest := CheckBoxZTest.Checked;
end;

procedure TFormPFXPerlin.CheckBoxZSortClick(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.ZSort := CheckBoxZSort.Checked;
end;

procedure TFormPFXPerlin.CheckBoxPointLightImageClick(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.PointLightImage := CheckBoxPointLightImage.Checked;
end;

procedure TFormPFXPerlin.CheckBoxNoFogClick(Sender: TObject);
begin
  if Assigned(FPerlinPFXManager) then
    FPerlinPFXManager.NoFog := CheckBoxNoFog.Checked;
end;

initialization

finalization
  ReleaseFormPFXPerlin;

end.

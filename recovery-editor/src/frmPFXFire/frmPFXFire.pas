unit frmPFXFire;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWFireFX;

type
  TFormPFXFire = class(TForm)
    LabelFireDir: TLabel;
    EditFireDir: TEdit;
    ButtonFireDir: TButton;
    LabelInitialDir: TLabel;
    EditInitialDir: TEdit;
    ButtonInitialDir: TButton;
    LabelMaxParticles: TLabel;
    EditMaxParticles: TEdit;
    LabelParticleSize: TLabel;
    EditParticleSize: TEdit;
    LabelInnerColor: TLabel;
    EditInnerColor: TEdit;
    ButtonInnerColor: TButton;
    LabelOuterColor: TLabel;
    EditOuterColor: TEdit;
    ButtonOuterColor: TButton;
    LabelFireDensity: TLabel;
    EditFireDensity: TEdit;
    LabelFireEvaporation: TLabel;
    EditFireEvaporation: TEdit;
    LabelFireCrown: TLabel;
    EditFireCrown: TEdit;
    LabelParticleLife: TLabel;
    EditParticleLife: TEdit;
    LabelFireBurst: TLabel;
    EditFireBurst: TEdit;
    LabelFireRadius: TLabel;
    EditFireRadius: TEdit;
    CheckBoxDisabled: TCheckBox;
    CheckBoxPaused: TCheckBox;
    LabelParticleInterval: TLabel;
    EditParticleInterval: TEdit;
    CheckBoxUseInterval: TCheckBox;
    CheckBoxNoZWrite: TCheckBox;
    procedure ButtonFireDirClick(Sender: TObject);
    procedure ButtonInitialDirClick(Sender: TObject);
    procedure EditMaxParticlesChange(Sender: TObject);
    procedure EditParticleSizeChange(Sender: TObject);
    procedure ButtonInnerColorClick(Sender: TObject);
    procedure ButtonOuterColorClick(Sender: TObject);
    procedure EditFireDensityChange(Sender: TObject);
    procedure CheckBoxUseIntervalClick(Sender: TObject);
    procedure EditFireEvaporationChange(Sender: TObject);
    procedure EditFireCrownChange(Sender: TObject);
    procedure EditParticleLifeChange(Sender: TObject);
    procedure EditFireBurstChange(Sender: TObject);
    procedure EditFireRadiusChange(Sender: TObject);
    procedure CheckBoxDisabledClick(Sender: TObject);
    procedure CheckBoxPausedClick(Sender: TObject);
    procedure EditParticleIntervalChange(Sender: TObject);
    procedure CheckBoxNoZWriteClick(Sender: TObject);
  private
    FFireFXManager: TOSWFireFXManager; // FF000380
    procedure SetFireFXManager(Value: TOSWFireFXManager);
  published
    property FireFXManager: TOSWFireFXManager read FFireFXManager write SetFireFXManager;
  end;

var
  vFormPFXFire: TFormPFXFire;

function FormPFXFire: TFormPFXFire;
procedure ReleaseFormPFXFire;

implementation

uses
  OSWVectorTypes, OSWGeometry, FVectorEditor, frmColorEditor;

{$R *.dfm}

function FormPFXFire: TFormPFXFire;
begin
  if not Assigned(vFormPFXFire) then
    vFormPFXFire := TFormPFXFire.Create(nil);
  Result := vFormPFXFire;
end;

procedure ReleaseFormPFXFire;
begin
  if Assigned(vFormPFXFire) then
  begin
    vFormPFXFire.Free;
    vFormPFXFire := nil;
  end;
end;

procedure TFormPFXFire.SetFireFXManager(Value: TOSWFireFXManager);
begin
  FFireFXManager := Value;
  EditFireDir.Enabled := False;
  ButtonFireDir.Enabled := False;
  EditInitialDir.Enabled := False;
  ButtonInitialDir.Enabled := False;
  EditMaxParticles.Enabled := False;
  EditParticleSize.Enabled := False;
  EditInnerColor.Enabled := False;
  ButtonInnerColor.Enabled := False;
  EditOuterColor.Enabled := False;
  ButtonOuterColor.Enabled := False;
  EditFireDensity.Enabled := False;
  EditFireEvaporation.Enabled := False;
  EditFireCrown.Enabled := False;
  EditParticleLife.Enabled := False;
  EditFireBurst.Enabled := False;
  EditFireRadius.Enabled := False;
  CheckBoxDisabled.Enabled := False;
  CheckBoxPaused.Enabled := False;
  EditParticleInterval.Enabled := False;
  CheckBoxUseInterval.Enabled := False;
  CheckBoxNoZWrite.Enabled := False;
  if Assigned(FireFXManager) then
  begin
    EditFireDir.Text := FireFXManager.FireDir.AsString;
    EditInitialDir.Text := FireFXManager.InitialDir.AsString;
    EditMaxParticles.Text := IntToStr(FireFXManager.MaxParticles);
    EditParticleSize.Text := FloatToStr(FireFXManager.ParticleSize);
    EditInnerColor.Text := FireFXManager.InnerColor.AsString;
    EditOuterColor.Text := FireFXManager.OuterColor.AsString;
    EditFireDensity.Text := FloatToStr(FireFXManager.FireDensity);
    EditFireEvaporation.Text := FloatToStr(FireFXManager.FireEvaporation);
    EditFireCrown.Text := FloatToStr(FireFXManager.FireCrown);
    EditParticleLife.Text := IntToStr(FireFXManager.ParticleLife);
    EditFireBurst.Text := FloatToStr(FireFXManager.FireBurst);
    EditFireRadius.Text := FloatToStr(FireFXManager.FireRadius);
    CheckBoxDisabled.Checked := FireFXManager.Disabled;
    CheckBoxPaused.Checked := FireFXManager.Paused;
    EditParticleInterval.Text := FloatToStr(FireFXManager.ParticleInterval);
    CheckBoxUseInterval.Checked := FireFXManager.UseInterval;
    CheckBoxNoZWrite.Checked := FireFXManager.NoZWrite;
    EditFireDir.Enabled := True;
    ButtonFireDir.Enabled := True;
    EditInitialDir.Enabled := True;
    ButtonInitialDir.Enabled := True;
    EditMaxParticles.Enabled := True;
    EditParticleSize.Enabled := True;
    EditInnerColor.Enabled := True;
    ButtonInnerColor.Enabled := True;
    EditOuterColor.Enabled := True;
    ButtonOuterColor.Enabled := True;
    EditFireDensity.Enabled := True;
    EditFireEvaporation.Enabled := True;
    EditFireCrown.Enabled := True;
    EditParticleLife.Enabled := True;
    EditFireBurst.Enabled := True;
    EditFireRadius.Enabled := True;
    CheckBoxDisabled.Enabled := True;
    CheckBoxPaused.Enabled := True;
    EditParticleInterval.Enabled := True;
    CheckBoxUseInterval.Enabled := True;
    CheckBoxNoZWrite.Enabled := True;
  end;
end;

procedure TFormPFXFire.ButtonFireDirClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Assigned(FireFXManager) then
  begin
    X := FireFXManager.FireDir.X;
    Y := FireFXManager.FireDir.Y;
    Z := FireFXManager.FireDir.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FireFXManager.FireDir.X := X;
      FireFXManager.FireDir.Y := Y;
      FireFXManager.FireDir.Z := Z;
      EditFireDir.Text := FireFXManager.FireDir.AsString;
    end;
  end;
end;

procedure TFormPFXFire.ButtonInitialDirClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Assigned(FireFXManager) then
  begin
    X := FireFXManager.InitialDir.X;
    Y := FireFXManager.InitialDir.Y;
    Z := FireFXManager.InitialDir.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FireFXManager.InitialDir.X := X;
      FireFXManager.InitialDir.Y := Y;
      FireFXManager.InitialDir.Z := Z;
      EditInitialDir.Text := FireFXManager.InitialDir.AsString;
    end;
  end;
end;

procedure TFormPFXFire.EditMaxParticlesChange(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.MaxParticles := StrToIntDef(EditMaxParticles.Text, 256);
end;

procedure TFormPFXFire.EditParticleSizeChange(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.ParticleSize := StrToFloatDef(EditParticleSize.Text, 1);
end;

procedure TFormPFXFire.ButtonInnerColorClick(Sender: TObject);
var
  Color: TVector4f;
begin
  if Assigned(FireFXManager) then
  begin
    SetVector(Color, FireFXManager.InnerColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      FireFXManager.InnerColor.Color := Color;
      EditInnerColor.Text := FireFXManager.InnerColor.AsString;
    end;
  end;
end;

procedure TFormPFXFire.ButtonOuterColorClick(Sender: TObject);
var
  Color: TVector4f;
begin
  if Assigned(FireFXManager) then
  begin
    SetVector(Color, FireFXManager.OuterColor.Color);
    if ColorEditorForm.Execute(Color) then
    begin
      FireFXManager.OuterColor.Color := Color;
      EditOuterColor.Text := FireFXManager.OuterColor.AsString;
    end;
  end;
end;

procedure TFormPFXFire.EditFireDensityChange(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.FireDensity := StrToFloatDef(EditFireDensity.Text, 1);
end;

procedure TFormPFXFire.CheckBoxUseIntervalClick(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.UseInterval := CheckBoxUseInterval.Checked;
end;

procedure TFormPFXFire.EditFireEvaporationChange(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.FireEvaporation := StrToFloatDef(EditFireEvaporation.Text, 0.86);
end;

procedure TFormPFXFire.EditFireCrownChange(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.FireCrown := StrToFloatDef(EditFireCrown.Text, 0);
end;

procedure TFormPFXFire.EditParticleLifeChange(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.ParticleLife := StrToIntDef(EditParticleLife.Text, 3);
end;

procedure TFormPFXFire.EditFireBurstChange(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.FireBurst := StrToFloatDef(EditFireBurst.Text, 0);
end;

procedure TFormPFXFire.EditFireRadiusChange(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.FireRadius := StrToFloatDef(EditFireRadius.Text, 1);
end;

procedure TFormPFXFire.CheckBoxDisabledClick(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.Disabled := CheckBoxDisabled.Checked;
end;

procedure TFormPFXFire.CheckBoxPausedClick(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.Paused := CheckBoxPaused.Checked;
end;

procedure TFormPFXFire.EditParticleIntervalChange(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.ParticleInterval := StrToFloatDef(EditParticleInterval.Text, 0.1);
end;

procedure TFormPFXFire.CheckBoxNoZWriteClick(Sender: TObject);
begin
  if Assigned(FireFXManager) then
    FireFXManager.NoZWrite := CheckBoxNoZWrite.Checked;
end;

initialization

finalization
  ReleaseFormPFXFire;

end.

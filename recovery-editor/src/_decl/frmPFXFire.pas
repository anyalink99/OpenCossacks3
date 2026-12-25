unit frmPFXFire;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormPFXFire.ButtonFireDirClick(Sender: TObject); {@0065EA18}
begin
end;

procedure TFormPFXFire.ButtonInitialDirClick(Sender: TObject); {@0065EB04}
begin
end;

procedure TFormPFXFire.EditMaxParticlesChange(Sender: TObject); {@0065EBF0}
begin
end;

procedure TFormPFXFire.EditParticleSizeChange(Sender: TObject); {@0065EC58}
begin
end;

procedure TFormPFXFire.ButtonInnerColorClick(Sender: TObject); {@0065ECC4}
begin
end;

procedure TFormPFXFire.ButtonOuterColorClick(Sender: TObject); {@0065ED5C}
begin
end;

procedure TFormPFXFire.EditFireDensityChange(Sender: TObject); {@0065EDF4}
begin
end;

procedure TFormPFXFire.CheckBoxUseIntervalClick(Sender: TObject); {@0065EE60}
begin
end;

procedure TFormPFXFire.EditFireEvaporationChange(Sender: TObject); {@0065EE88}
begin
end;

procedure TFormPFXFire.EditFireCrownChange(Sender: TObject); {@0065EEF8}
begin
end;

procedure TFormPFXFire.EditParticleLifeChange(Sender: TObject); {@0065EF60}
begin
end;

procedure TFormPFXFire.EditFireBurstChange(Sender: TObject); {@0065EFC4}
begin
end;

procedure TFormPFXFire.EditFireRadiusChange(Sender: TObject); {@0065F02C}
begin
end;

procedure TFormPFXFire.CheckBoxDisabledClick(Sender: TObject); {@0065F098}
begin
end;

procedure TFormPFXFire.CheckBoxPausedClick(Sender: TObject); {@0065F0C0}
begin
end;

procedure TFormPFXFire.EditParticleIntervalChange(Sender: TObject); {@0065F0E8}
begin
end;

procedure TFormPFXFire.CheckBoxNoZWriteClick(Sender: TObject); {@0065F158}
begin
end;

procedure TFormPFXFire.SetFireFXManager(Value: TOSWFireFXManager); {@0065E57C}
begin
end;

function FormPFXFire: TFormPFXFire; {@0065E53C}
begin
end;

procedure ReleaseFormPFXFire; {@0065E560}
begin
end;

end.

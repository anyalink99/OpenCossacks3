unit frmPFXPerlin;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormPFXPerlin.EditTexMapSizeChange(Sender: TObject); {@00660538}
begin
end;

procedure TFormPFXPerlin.EditSmoothnessChange(Sender: TObject); {@006605A0}
begin
end;

procedure TFormPFXPerlin.EditBrightnessChange(Sender: TObject); {@00660614}
begin
end;

procedure TFormPFXPerlin.EditGammaChange(Sender: TObject); {@00660688}
begin
end;

procedure TFormPFXPerlin.EditNoiseSeedChange(Sender: TObject); {@006606FC}
begin
end;

procedure TFormPFXPerlin.EditNoiseScaleChange(Sender: TObject); {@00660760}
begin
end;

procedure TFormPFXPerlin.EditNoiseAmplitudeChange(Sender: TObject); {@006607C8}
begin
end;

procedure TFormPFXPerlin.ComboBoxColorModeChange(Sender: TObject); {@00660830}
begin
end;

procedure TFormPFXPerlin.ComboBoxSpritesPerTextureChange(Sender: TObject); {@00660858}
begin
end;

procedure TFormPFXPerlin.EditParticleSizeChange(Sender: TObject); {@00660880}
begin
end;

procedure TFormPFXPerlin.ButtonColorInnerClick(Sender: TObject); {@006608F0}
begin
end;

procedure TFormPFXPerlin.ButtonColorOuterClick(Sender: TObject); {@00660990}
begin
end;

procedure TFormPFXPerlin.ListBoxLifeColorsClick(Sender: TObject); {@00660A30}
begin
end;

procedure TFormPFXPerlin.ButtonLifeColorsColorInnerClick(Sender: TObject); {@00660C74}
begin
end;

procedure TFormPFXPerlin.ButtonLifeColorsColorOuterClick(Sender: TObject); {@00660D18}
begin
end;

procedure TFormPFXPerlin.EditLifeColorsLifeTimeChange(Sender: TObject); {@00660DBC}
begin
end;

procedure TFormPFXPerlin.EditLifeColorsSizeScaleChange(Sender: TObject); {@00660E34}
begin
end;

procedure TFormPFXPerlin.ButtonLifeColorsAddClick(Sender: TObject); {@00660EAC}
begin
end;

procedure TFormPFXPerlin.ButtonLifeColorsRemoveClick(Sender: TObject); {@00660F48}
begin
end;

procedure TFormPFXPerlin.EditAspectRatioChange(Sender: TObject); {@006610B4}
begin
end;

procedure TFormPFXPerlin.EditRotationChange(Sender: TObject); {@00661128}
begin
end;

procedure TFormPFXPerlin.ComboBoxBlendingModeChange(Sender: TObject); {@00661198}
begin
end;

procedure TFormPFXPerlin.ButtonAccelerationClick(Sender: TObject); {@006611C0}
begin
end;

procedure TFormPFXPerlin.EditFrictionChange(Sender: TObject); {@006612AC}
begin
end;

procedure TFormPFXPerlin.EditLifeColorsRotateAngleChange(Sender: TObject); {@00661318}
begin
end;

procedure TFormPFXPerlin.EditShareLibMaterialNameChange(Sender: TObject); {@0066138C}
begin
end;

procedure TFormPFXPerlin.CheckBoxMixLSDiff0Click(Sender: TObject); {@006613E8}
begin
end;

procedure TFormPFXPerlin.EditMixLSDiff0FactorChange(Sender: TObject); {@00661410}
begin
end;

procedure TFormPFXPerlin.CheckBoxZTestClick(Sender: TObject); {@00661480}
begin
end;

procedure TFormPFXPerlin.CheckBoxZSortClick(Sender: TObject); {@006614A8}
begin
end;

procedure TFormPFXPerlin.CheckBoxPointLightImageClick(Sender: TObject); {@006614D0}
begin
end;

procedure TFormPFXPerlin.CheckBoxNoFogClick(Sender: TObject); {@006614F8}
begin
end;

procedure TFormPFXPerlin.SetPerlinPFXManager(Value: TOSWPerlinPFXManager); {@0065FDB8}
begin
end;

function TFormPFXPerlin.GetSelectedLifeColor: TPFXLifeColor; {@006604C8}
begin
end;

function FormPFXPerlin: TFormPFXPerlin; {@0065FD78}
begin
end;

procedure ReleaseFormPFXPerlin; {@0065FD9C}
begin
end;

end.

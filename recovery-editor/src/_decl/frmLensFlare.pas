unit frmLensFlare;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, ExtCtrls,
  OSWLensFlare, XEnvironment;

type
  TLensFlareForm = class(TForm)
    LabelSize: TLabel;
    LabelSeed: TLabel;
    Squeeze: TLabel;
    LabelNumStreaks: TLabel;
    LabelStreakWidth: TLabel;
    LabelNumSecs: TLabel;
    LabelResolution: TLabel;
    EditSize: TEdit;
    UpDownSize: TUpDown;
    EditSeed: TEdit;
    UpDownSeed: TUpDown;
    EditSqueeze: TEdit;
    EditNumStreaks: TEdit;
    UpDownNumStreaks: TUpDown;
    EditStreakWidth: TEdit;
    EditNumSecs: TEdit;
    UpDownNumSecs: TUpDown;
    EditResolution: TEdit;
    UpDownResolution: TUpDown;
    GroupBoxFlareElement: TGroupBox;
    CheckBoxfeGlow: TCheckBox;
    CheckBoxfeRing: TCheckBox;
    CheckBoxfeStreaks: TCheckBox;
    CheckBoxfeRays: TCheckBox;
    CheckBoxfeSecondaries: TCheckBox;
    GroupBoxLensFlareTime: TGroupBox;
    LabelSunriseHour: TLabel;
    LabelDawnHour: TLabel;
    EditSunriseHour: TEdit;
    UpDownSunriseHour: TUpDown;
    UpDownDawnHour: TUpDown;
    EditDawnHour: TEdit;
    ButtonOpen: TButton;
    OpenDialog1: TOpenDialog;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    SaveDialog1: TSaveDialog;
    CheckBoxVisible: TCheckBox;
    CheckBoxDynamic: TCheckBox;
    LabelGlowGradient: TLabel;
    LabelRingGradient: TLabel;
    LabelRaysGradient: TLabel;
    LabelSecondariesGradient: TLabel;
    EditGlowGradientStart: TEdit;
    EditRingGradientStart: TEdit;
    ButtonGlowGradientStart: TButton;
    ButtonRingGradientStart: TButton;
    EditGlowGradientEnd: TEdit;
    EditRingGradientEnd: TEdit;
    ButtonGlowGradientEnd: TButton;
    ButtonRingGradientEnd: TButton;
    EditRaysGradientStart: TEdit;
    EditSecondariesGradientStart: TEdit;
    ButtonRaysGradientStart: TButton;
    ButtonSecondariesGradientStart: TButton;
    EditRaysGradientEnd: TEdit;
    EditSecondariesGradientEnd: TEdit;
    ButtonRaysGradientEnd: TButton;
    ButtonSecondariesGradientEnd: TButton;
    LabelStreaksGradient: TLabel;
    EditStreaksGradientStart: TEdit;
    ButtonStreaksGradientStart: TButton;
    EditStreaksGradientEnd: TEdit;
    ButtonStreaksGradientEnd: TButton;
    EditZOffset: TEdit;
    LabelZOffset: TLabel;
    EditAngle: TEdit;
    LabelAngle: TLabel;
    UpDownAngle: TUpDown;
    CheckBoxTextured: TCheckBox;
    LabelImgGlow: TLabel;
    LabelImgRays: TLabel;
    LabelImgRing: TLabel;
    LabelImgSecondaries: TLabel;
    ButtonImgRing: TButton;
    ButtonImgSecondaries: TButton;
    ButtonImgGlow: TButton;
    ButtonImgRays: TButton;
    LabelSizeTex: TLabel;
    LabelSeedTex: TLabel;
    LabelNumSecTex: TLabel;
    EditSizeTex: TEdit;
    UpDownSizeTex: TUpDown;
    EditSeedTex: TEdit;
    UpDownSeedTex: TUpDown;
    UpDownNumSecTex: TUpDown;
    EditNumSecTex: TEdit;
    CheckBoxAutoZTest: TCheckBox;
    CheckBoxVisibleTexture: TCheckBox;
    Panel1: TPanel;
    LabelImgSec0: TLabel;
    ButtonImgSec0: TButton;
    LabelImgGlowSec: TLabel;
    ButtonImgGlowSec: TButton;
    LabelImgSec1: TLabel;
    ButtonImgSec1: TButton;
    LabelImgSec2: TLabel;
    ButtonImgSec2: TButton;
    LabelImgSec3: TLabel;
    ButtonImgSec3: TButton;
    LabelImgSec4: TLabel;
    ButtonImgSec4: TButton;
    LabelImgSec5: TLabel;
    ButtonImgSec5: TButton;
    LabelGlowScaleX: TLabel;
    EditGlowScaleX: TEdit;
    LabelGlowScaleY: TLabel;
    EditGlowScaleY: TEdit;
    LabelGlowSecScaleX: TLabel;
    EditGlowSecScaleX: TEdit;
    LabelGlowSecScaleY: TLabel;
    EditGlowSecScaleY: TEdit;
    LabelRaysScaleX: TLabel;
    EditRaysScaleX: TEdit;
    LabelRaysScaleY: TLabel;
    EditRaysScaleY: TEdit;
    LabelRingScaleX: TLabel;
    EditRingScaleX: TEdit;
    LabelRingScaleY: TLabel;
    EditRingScaleY: TEdit;
    LabelRingMulX: TLabel;
    EditRingMulX: TEdit;
    LabelRingMulY: TLabel;
    EditRingMulY: TEdit;
    LabelSecondariesScaleX: TLabel;
    EditSecondariesScaleX: TEdit;
    LabelSecondariesScaleY: TLabel;
    EditSecondariesScaleY: TEdit;
    LabelSec0ScaleX: TLabel;
    EditSec0ScaleX: TEdit;
    LabelSec0ScaleY: TLabel;
    EditSec0ScaleY: TEdit;
    LabelSec0MulX: TLabel;
    EditSec0MulX: TEdit;
    LabelSec0MulY: TLabel;
    EditSec0MulY: TEdit;
    LabelSec1ScaleX: TLabel;
    EditSec1ScaleX: TEdit;
    LabelSec1ScaleY: TLabel;
    EditSec1ScaleY: TEdit;
    LabelSec1MulX: TLabel;
    EditSec1MulX: TEdit;
    LabelSec1MulY: TLabel;
    EditSec1MulY: TEdit;
    LabelSec2ScaleX: TLabel;
    EditSec2ScaleX: TEdit;
    LabelSec2ScaleY: TLabel;
    EditSec2ScaleY: TEdit;
    LabelSec2MulX: TLabel;
    EditSec2MulX: TEdit;
    LabelSec2MulY: TLabel;
    EditSec2MulY: TEdit;
    LabelSec3ScaleX: TLabel;
    EditSec3ScaleX: TEdit;
    LabelSec3ScaleY: TLabel;
    EditSec3ScaleY: TEdit;
    LabelSec3MulX: TLabel;
    EditSec3MulX: TEdit;
    LabelSec3MulY: TLabel;
    EditSec3MulY: TEdit;
    LabelSec4ScaleX: TLabel;
    EditSec4ScaleX: TEdit;
    LabelSec4ScaleY: TLabel;
    EditSec4ScaleY: TEdit;
    LabelSec4MulX: TLabel;
    EditSec4MulX: TEdit;
    LabelSec4MulY: TLabel;
    EditSec4MulY: TEdit;
    LabelSec5ScaleX: TLabel;
    EditSec5ScaleX: TEdit;
    LabelSec5ScaleY: TLabel;
    EditSec5ScaleY: TEdit;
    LabelSec5MulX: TLabel;
    EditSec5MulX: TEdit;
    LabelSec5MulY: TLabel;
    EditSec5MulY: TEdit;
    LabelInterpolationTime: TLabel;
    EditInterpolationTime: TEdit;
    LabelLensFlareFileName: TLabel;
    LabelOffsetX: TLabel;
    LabelOffsetY: TLabel;
    EditOffsetX: TEdit;
    EditOffsetY: TEdit;
    CheckBoxAutoZTestNoTex: TCheckBox;
    procedure EditSizeChange(Sender: TObject);
    procedure EditSeedChange(Sender: TObject);
    procedure EditSqueezeChange(Sender: TObject);
    procedure EditNumSecsChange(Sender: TObject);
    procedure EditNumStreaksChange(Sender: TObject);
    procedure EditResolutionChange(Sender: TObject);
    procedure EditStreakWidthChange(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxDynamicClick(Sender: TObject);
    procedure CheckBoxfeGlowClick(Sender: TObject);
    procedure CheckBoxfeRingClick(Sender: TObject);
    procedure CheckBoxfeStreaksClick(Sender: TObject);
    procedure CheckBoxfeRaysClick(Sender: TObject);
    procedure CheckBoxfeSecondariesClick(Sender: TObject);
    procedure EditSunriseHourChange(Sender: TObject);
    procedure EditDawnHourChange(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonGlowGradientStartClick(Sender: TObject);
    procedure ButtonGlowGradientEndClick(Sender: TObject);
    procedure ButtonRingGradientStartClick(Sender: TObject);
    procedure ButtonRingGradientEndClick(Sender: TObject);
    procedure ButtonStreaksGradientStartClick(Sender: TObject);
    procedure ButtonStreaksGradientEndClick(Sender: TObject);
    procedure ButtonRaysGradientStartClick(Sender: TObject);
    procedure ButtonRaysGradientEndClick(Sender: TObject);
    procedure ButtonSecondariesGradientStartClick(Sender: TObject);
    procedure ButtonSecondariesGradientEndClick(Sender: TObject);
    procedure EditZOffsetChange(Sender: TObject);
    procedure EditAngleChange(Sender: TObject);
    procedure CheckBoxTexturedClick(Sender: TObject);
    procedure ButtonImgGlowClick(Sender: TObject);
    procedure ButtonImgRaysClick(Sender: TObject);
    procedure ButtonImgRingClick(Sender: TObject);
    procedure ButtonImgSecondariesClick(Sender: TObject);
    procedure CheckBoxAutoZTestClick(Sender: TObject);
    procedure CheckBoxVisibleTextureClick(Sender: TObject);
    procedure EditSizeTexChange(Sender: TObject);
    procedure EditSeedTexChange(Sender: TObject);
    procedure EditNumSecTexChange(Sender: TObject);
    procedure ButtonImgGlowSecClick(Sender: TObject);
    procedure ButtonImgSec0Click(Sender: TObject);
    procedure ButtonImgSec1Click(Sender: TObject);
    procedure ButtonImgSec2Click(Sender: TObject);
    procedure ButtonImgSec3Click(Sender: TObject);
    procedure ButtonImgSec4Click(Sender: TObject);
    procedure ButtonImgSec5Click(Sender: TObject);
    procedure EditGlowScaleXChange(Sender: TObject);
    procedure EditGlowScaleYChange(Sender: TObject);
    procedure EditGlowSecScaleXChange(Sender: TObject);
    procedure EditGlowSecScaleYChange(Sender: TObject);
    procedure EditRaysScaleXChange(Sender: TObject);
    procedure EditRaysScaleYChange(Sender: TObject);
    procedure EditRingScaleXChange(Sender: TObject);
    procedure EditRingScaleYChange(Sender: TObject);
    procedure EditRingMulXChange(Sender: TObject);
    procedure EditRingMulYChange(Sender: TObject);
    procedure EditSecondariesScaleXChange(Sender: TObject);
    procedure EditSecondariesScaleYChange(Sender: TObject);
    procedure EditSec0ScaleXChange(Sender: TObject);
    procedure EditSec0ScaleYChange(Sender: TObject);
    procedure EditSec0MulXChange(Sender: TObject);
    procedure EditSec0MulYChange(Sender: TObject);
    procedure EditSec1ScaleXChange(Sender: TObject);
    procedure EditSec1ScaleYChange(Sender: TObject);
    procedure EditSec1MulXChange(Sender: TObject);
    procedure EditSec1MulYChange(Sender: TObject);
    procedure EditSec2ScaleXChange(Sender: TObject);
    procedure EditSec2ScaleYChange(Sender: TObject);
    procedure EditSec2MulXChange(Sender: TObject);
    procedure EditSec2MulYChange(Sender: TObject);
    procedure EditSec3ScaleXChange(Sender: TObject);
    procedure EditSec3ScaleYChange(Sender: TObject);
    procedure EditSec3MulXChange(Sender: TObject);
    procedure EditSec3MulYChange(Sender: TObject);
    procedure EditSec4ScaleXChange(Sender: TObject);
    procedure EditSec4ScaleYChange(Sender: TObject);
    procedure EditSec4MulXChange(Sender: TObject);
    procedure EditSec4MulYChange(Sender: TObject);
    procedure EditSec5ScaleXChange(Sender: TObject);
    procedure EditSec5ScaleYChange(Sender: TObject);
    procedure EditSec5MulXChange(Sender: TObject);
    procedure EditSec5MulYChange(Sender: TObject);
    procedure EditInterpolationTimeChange(Sender: TObject);
    procedure EditOffsetXChange(Sender: TObject);
    procedure EditOffsetYChange(Sender: TObject);
    procedure CheckBoxAutoZTestNoTexClick(Sender: TObject);
  private
    FLensFlare: TOSWLensFlare;
    FTextureLensFlare: TOSWTextureLensFlare;
    FEnvironment: TXEnvironment;
    procedure SetLensFlare(Value: TOSWLensFlare);
    procedure SetTextureLensFlare(Value: TOSWTextureLensFlare);
    procedure SetEnvironment(Value: TXEnvironment);
  public
    procedure UpdateData;
    property LensFlare: TOSWLensFlare read FLensFlare write SetLensFlare;
    property TextureLensFlare: TOSWTextureLensFlare read FTextureLensFlare write SetTextureLensFlare;
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
  end;

function LensFlareForm: TLensFlareForm;
procedure ReleaseLensFlareForm;

implementation

procedure TLensFlareForm.EditSizeChange(Sender: TObject); {@006F1C60}
begin
end;

procedure TLensFlareForm.EditSeedChange(Sender: TObject); {@006F1C88}
begin
end;

procedure TLensFlareForm.EditSqueezeChange(Sender: TObject); {@006F1CB0}
begin
end;

procedure TLensFlareForm.EditNumSecsChange(Sender: TObject); {@006F1D24}
begin
end;

procedure TLensFlareForm.EditNumStreaksChange(Sender: TObject); {@006F1D4C}
begin
end;

procedure TLensFlareForm.EditResolutionChange(Sender: TObject); {@006F1D74}
begin
end;

procedure TLensFlareForm.EditStreakWidthChange(Sender: TObject); {@006F1D9C}
begin
end;

procedure TLensFlareForm.CheckBoxVisibleClick(Sender: TObject); {@006F1E10}
begin
end;

procedure TLensFlareForm.CheckBoxDynamicClick(Sender: TObject); {@006F1E38}
begin
end;

procedure TLensFlareForm.CheckBoxfeGlowClick(Sender: TObject); {@006F1E60}
begin
end;

procedure TLensFlareForm.CheckBoxfeRingClick(Sender: TObject); {@006F1EBC}
begin
end;

procedure TLensFlareForm.CheckBoxfeStreaksClick(Sender: TObject); {@006F1F18}
begin
end;

procedure TLensFlareForm.CheckBoxfeRaysClick(Sender: TObject); {@006F1F74}
begin
end;

procedure TLensFlareForm.CheckBoxfeSecondariesClick(Sender: TObject); {@006F1FD0}
begin
end;

procedure TLensFlareForm.EditSunriseHourChange(Sender: TObject); {@006F202C}
begin
end;

procedure TLensFlareForm.EditDawnHourChange(Sender: TObject); {@006F2054}
begin
end;

procedure TLensFlareForm.ButtonOpenClick(Sender: TObject); {@006F207C}
begin
end;

procedure TLensFlareForm.ButtonSaveClick(Sender: TObject); {@006F2104}
begin
end;

procedure TLensFlareForm.ButtonSaveAsClick(Sender: TObject); {@006F2120}
begin
end;

procedure TLensFlareForm.ButtonGlowGradientStartClick(Sender: TObject); {@006F218C}
begin
end;

procedure TLensFlareForm.ButtonGlowGradientEndClick(Sender: TObject); {@006F2250}
begin
end;

procedure TLensFlareForm.ButtonRingGradientStartClick(Sender: TObject); {@006F2314}
begin
end;

procedure TLensFlareForm.ButtonRingGradientEndClick(Sender: TObject); {@006F23D8}
begin
end;

procedure TLensFlareForm.ButtonStreaksGradientStartClick(Sender: TObject); {@006F249C}
begin
end;

procedure TLensFlareForm.ButtonStreaksGradientEndClick(Sender: TObject); {@006F2560}
begin
end;

procedure TLensFlareForm.ButtonRaysGradientStartClick(Sender: TObject); {@006F2624}
begin
end;

procedure TLensFlareForm.ButtonRaysGradientEndClick(Sender: TObject); {@006F26E8}
begin
end;

procedure TLensFlareForm.ButtonSecondariesGradientStartClick(Sender: TObject); {@006F27AC}
begin
end;

procedure TLensFlareForm.ButtonSecondariesGradientEndClick(Sender: TObject); {@006F2870}
begin
end;

procedure TLensFlareForm.EditZOffsetChange(Sender: TObject); {@006F2934}
begin
end;

procedure TLensFlareForm.EditAngleChange(Sender: TObject); {@006F29A0}
begin
end;

procedure TLensFlareForm.CheckBoxTexturedClick(Sender: TObject); {@006F29D0}
begin
end;

procedure TLensFlareForm.ButtonImgGlowClick(Sender: TObject); {@006F2A00}
begin
end;

procedure TLensFlareForm.ButtonImgRaysClick(Sender: TObject); {@006F2A30}
begin
end;

procedure TLensFlareForm.ButtonImgRingClick(Sender: TObject); {@006F2A60}
begin
end;

procedure TLensFlareForm.ButtonImgSecondariesClick(Sender: TObject); {@006F2A90}
begin
end;

procedure TLensFlareForm.CheckBoxAutoZTestClick(Sender: TObject); {@006F2AC0}
begin
end;

procedure TLensFlareForm.CheckBoxVisibleTextureClick(Sender: TObject); {@006F2AE8}
begin
end;

procedure TLensFlareForm.EditSizeTexChange(Sender: TObject); {@006F2B10}
begin
end;

procedure TLensFlareForm.EditSeedTexChange(Sender: TObject); {@006F2B38}
begin
end;

procedure TLensFlareForm.EditNumSecTexChange(Sender: TObject); {@006F2B60}
begin
end;

procedure TLensFlareForm.ButtonImgGlowSecClick(Sender: TObject); {@006F2B88}
begin
end;

procedure TLensFlareForm.ButtonImgSec0Click(Sender: TObject); {@006F2BB8}
begin
end;

procedure TLensFlareForm.ButtonImgSec1Click(Sender: TObject); {@006F2BE8}
begin
end;

procedure TLensFlareForm.ButtonImgSec2Click(Sender: TObject); {@006F2C18}
begin
end;

procedure TLensFlareForm.ButtonImgSec3Click(Sender: TObject); {@006F2C48}
begin
end;

procedure TLensFlareForm.ButtonImgSec4Click(Sender: TObject); {@006F2C78}
begin
end;

procedure TLensFlareForm.ButtonImgSec5Click(Sender: TObject); {@006F2CA8}
begin
end;

procedure TLensFlareForm.EditGlowScaleXChange(Sender: TObject); {@006F2CD8}
begin
end;

procedure TLensFlareForm.EditGlowScaleYChange(Sender: TObject); {@006F2D48}
begin
end;

procedure TLensFlareForm.EditGlowSecScaleXChange(Sender: TObject); {@006F2DB8}
begin
end;

procedure TLensFlareForm.EditGlowSecScaleYChange(Sender: TObject); {@006F2E28}
begin
end;

procedure TLensFlareForm.EditRaysScaleXChange(Sender: TObject); {@006F2E98}
begin
end;

procedure TLensFlareForm.EditRaysScaleYChange(Sender: TObject); {@006F2F08}
begin
end;

procedure TLensFlareForm.EditRingScaleXChange(Sender: TObject); {@006F2F78}
begin
end;

procedure TLensFlareForm.EditRingScaleYChange(Sender: TObject); {@006F2FE8}
begin
end;

procedure TLensFlareForm.EditRingMulXChange(Sender: TObject); {@006F3058}
begin
end;

procedure TLensFlareForm.EditRingMulYChange(Sender: TObject); {@006F30CC}
begin
end;

procedure TLensFlareForm.EditSecondariesScaleXChange(Sender: TObject); {@006F3140}
begin
end;

procedure TLensFlareForm.EditSecondariesScaleYChange(Sender: TObject); {@006F31B0}
begin
end;

procedure TLensFlareForm.EditSec0ScaleXChange(Sender: TObject); {@006F3220}
begin
end;

procedure TLensFlareForm.EditSec0ScaleYChange(Sender: TObject); {@006F3290}
begin
end;

procedure TLensFlareForm.EditSec0MulXChange(Sender: TObject); {@006F3300}
begin
end;

procedure TLensFlareForm.EditSec0MulYChange(Sender: TObject); {@006F3374}
begin
end;

procedure TLensFlareForm.EditSec1ScaleXChange(Sender: TObject); {@006F33E8}
begin
end;

procedure TLensFlareForm.EditSec1ScaleYChange(Sender: TObject); {@006F3458}
begin
end;

procedure TLensFlareForm.EditSec1MulXChange(Sender: TObject); {@006F34C8}
begin
end;

procedure TLensFlareForm.EditSec1MulYChange(Sender: TObject); {@006F353C}
begin
end;

procedure TLensFlareForm.EditSec2ScaleXChange(Sender: TObject); {@006F35B0}
begin
end;

procedure TLensFlareForm.EditSec2ScaleYChange(Sender: TObject); {@006F3620}
begin
end;

procedure TLensFlareForm.EditSec2MulXChange(Sender: TObject); {@006F3690}
begin
end;

procedure TLensFlareForm.EditSec2MulYChange(Sender: TObject); {@006F3700}
begin
end;

procedure TLensFlareForm.EditSec3ScaleXChange(Sender: TObject); {@006F3770}
begin
end;

procedure TLensFlareForm.EditSec3ScaleYChange(Sender: TObject); {@006F37E0}
begin
end;

procedure TLensFlareForm.EditSec3MulXChange(Sender: TObject); {@006F3850}
begin
end;

procedure TLensFlareForm.EditSec3MulYChange(Sender: TObject); {@006F38C4}
begin
end;

procedure TLensFlareForm.EditSec4ScaleXChange(Sender: TObject); {@006F3938}
begin
end;

procedure TLensFlareForm.EditSec4ScaleYChange(Sender: TObject); {@006F39A8}
begin
end;

procedure TLensFlareForm.EditSec4MulXChange(Sender: TObject); {@006F3A18}
begin
end;

procedure TLensFlareForm.EditSec4MulYChange(Sender: TObject); {@006F3A8C}
begin
end;

procedure TLensFlareForm.EditSec5ScaleXChange(Sender: TObject); {@006F3B00}
begin
end;

procedure TLensFlareForm.EditSec5ScaleYChange(Sender: TObject); {@006F3B70}
begin
end;

procedure TLensFlareForm.EditSec5MulXChange(Sender: TObject); {@006F3BE0}
begin
end;

procedure TLensFlareForm.EditSec5MulYChange(Sender: TObject); {@006F3C54}
begin
end;

procedure TLensFlareForm.EditInterpolationTimeChange(Sender: TObject); {@006F3CC8}
begin
end;

procedure TLensFlareForm.EditOffsetXChange(Sender: TObject); {@006F3D38}
begin
end;

procedure TLensFlareForm.EditOffsetYChange(Sender: TObject); {@006F3DA4}
begin
end;

procedure TLensFlareForm.CheckBoxAutoZTestNoTexClick(Sender: TObject); {@006F3E10}
begin
end;

procedure TLensFlareForm.SetLensFlare(Value: TOSWLensFlare); {@006F105C}
begin
end;

procedure TLensFlareForm.SetTextureLensFlare(Value: TOSWTextureLensFlare); {@006F1068}
begin
end;

procedure TLensFlareForm.SetEnvironment(Value: TXEnvironment); {@006F1070}
begin
end;

procedure TLensFlareForm.UpdateData; {@006F107C}
begin
end;

function LensFlareForm: TLensFlareForm; {@006F1038}
begin
end;

procedure ReleaseLensFlareForm; {@006F101C}
begin
end;

end.

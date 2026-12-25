unit frmLensFlare;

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

uses
  OSWVectorTypes, OSWGeometry, OSWTexture, XMisc, frmColorEditor;

{$R *.dfm}

var
  vLensFlareForm: TLensFlareForm;

procedure ReleaseLensFlareForm;
begin
  if vLensFlareForm <> nil then
  begin
    vLensFlareForm.Free;
    vLensFlareForm := nil;
  end;
end;

function LensFlareForm: TLensFlareForm;
begin
  if vLensFlareForm = nil then
    vLensFlareForm := TLensFlareForm.Create(nil);
  Result := vLensFlareForm;
end;

procedure TLensFlareForm.SetLensFlare(Value: TOSWLensFlare);
begin
  FLensFlare := Value;
  UpdateData;
end;

procedure TLensFlareForm.SetTextureLensFlare(Value: TOSWTextureLensFlare);
begin
  FTextureLensFlare := Value;
end;

procedure TLensFlareForm.SetEnvironment(Value: TXEnvironment);
begin
  FEnvironment := Value;
  UpdateData;
end;

procedure TLensFlareForm.UpdateData;
var
  I: Integer;
begin
  if LensFlare <> nil then
  begin
    UpDownSize.Position := LensFlare.Size;
    UpDownSeed.Position := LensFlare.Seed;
    UpDownNumSecs.Position := LensFlare.NumSecs;
    UpDownNumStreaks.Position := LensFlare.NumStreaks;
    UpDownResolution.Position := LensFlare.Resolution;
    EditSqueeze.Text := FloatToStr(LensFlare.Squeeze);
    EditStreakWidth.Text := FloatToStr(LensFlare.StreakWidth);
    CheckBoxVisible.Checked := LensFlare.Visible;
    CheckBoxDynamic.Checked := LensFlare.Dynamic;
    CheckBoxAutoZTestNoTex.Checked := LensFlare.AutoZTest;
    EditGlowGradientStart.Text := LensFlare.GlowGradient.FromColor.AsString;
    EditGlowGradientEnd.Text := LensFlare.GlowGradient.ToColor.AsString;
    EditRingGradientStart.Text := LensFlare.RingGradient.FromColor.AsString;
    EditRingGradientEnd.Text := LensFlare.RingGradient.ToColor.AsString;
    EditStreaksGradientStart.Text := LensFlare.StreaksGradient.FromColor.AsString;
    EditStreaksGradientEnd.Text := LensFlare.StreaksGradient.ToColor.AsString;
    EditRaysGradientStart.Text := LensFlare.RaysGradient.FromColor.AsString;
    EditRaysGradientEnd.Text := LensFlare.RaysGradient.ToColor.AsString;
    EditSecondariesGradientStart.Text := LensFlare.SecondariesGradient.FromColor.AsString;
    EditSecondariesGradientEnd.Text := LensFlare.SecondariesGradient.ToColor.AsString;
    if feGlow in LensFlare.Elements then
      CheckBoxfeGlow.Checked := True
    else
      CheckBoxfeGlow.Checked := False;
    if feRing in LensFlare.Elements then
      CheckBoxfeRing.Checked := True
    else
      CheckBoxfeRing.Checked := False;
    if feStreaks in LensFlare.Elements then
      CheckBoxfeStreaks.Checked := True
    else
      CheckBoxfeStreaks.Checked := False;
    if feRays in LensFlare.Elements then
      CheckBoxfeRays.Checked := True
    else
      CheckBoxfeRays.Checked := False;
    if feSecondaries in LensFlare.Elements then
      CheckBoxfeSecondaries.Checked := True
    else
      CheckBoxfeSecondaries.Checked := False;
    CheckBoxVisible.Checked := LensFlare.Visible;
    CheckBoxDynamic.Checked := LensFlare.Dynamic;
  end;
  if TextureLensFlare <> nil then
  begin
    UpDownSizeTex.Position := TextureLensFlare.Size;
    UpDownSeedTex.Position := TextureLensFlare.Seed;
    UpDownNumSecs.Position := TextureLensFlare.NumSecs;
    CheckBoxVisibleTexture.Checked := TextureLensFlare.Visible;
    CheckBoxAutoZTest.Checked := TextureLensFlare.AutoZTest;
    EditGlowScaleX.Text := FloatToStr(TextureLensFlare.GlowScaleX);
    EditGlowScaleY.Text := FloatToStr(TextureLensFlare.GlowScaleY);
    EditGlowSecScaleX.Text := FloatToStr(TextureLensFlare.GlowSecScaleX);
    EditGlowSecScaleY.Text := FloatToStr(TextureLensFlare.GlowSecScaleY);
    EditRaysScaleX.Text := FloatToStr(TextureLensFlare.RaysScaleX);
    EditRaysScaleY.Text := FloatToStr(TextureLensFlare.RaysScaleY);
    EditRingScaleX.Text := FloatToStr(TextureLensFlare.RingScaleX);
    EditRingScaleY.Text := FloatToStr(TextureLensFlare.RingScaleY);
    EditRingMulX.Text := FloatToStr(TextureLensFlare.RingMulX);
    EditRingMulY.Text := FloatToStr(TextureLensFlare.RingMulY);
    EditSecondariesScaleX.Text := FloatToStr(TextureLensFlare.SecondariesScaleX);
    EditSecondariesScaleY.Text := FloatToStr(TextureLensFlare.SecondariesScaleY);
    EditSec0ScaleX.Text := FloatToStr(TextureLensFlare.Sec0ScaleX);
    EditSec0ScaleY.Text := FloatToStr(TextureLensFlare.Sec0ScaleY);
    EditSec0MulX.Text := FloatToStr(TextureLensFlare.Sec0MulX);
    EditSec0MulY.Text := FloatToStr(TextureLensFlare.Sec0MulY);
    EditSec1ScaleX.Text := FloatToStr(TextureLensFlare.Sec1ScaleX);
    EditSec1ScaleY.Text := FloatToStr(TextureLensFlare.Sec1ScaleY);
    EditSec1MulX.Text := FloatToStr(TextureLensFlare.Sec1MulX);
    EditSec1MulY.Text := FloatToStr(TextureLensFlare.Sec1MulY);
    EditSec2ScaleX.Text := FloatToStr(TextureLensFlare.Sec2ScaleX);
    EditSec2ScaleY.Text := FloatToStr(TextureLensFlare.Sec2ScaleY);
    EditSec2MulX.Text := FloatToStr(TextureLensFlare.Sec2MulX);
    EditSec2MulY.Text := FloatToStr(TextureLensFlare.Sec2MulY);
    EditSec3ScaleX.Text := FloatToStr(TextureLensFlare.Sec3ScaleX);
    EditSec3ScaleY.Text := FloatToStr(TextureLensFlare.Sec3ScaleY);
    EditSec3MulX.Text := FloatToStr(TextureLensFlare.Sec3MulX);
    EditSec3MulY.Text := FloatToStr(TextureLensFlare.Sec3MulY);
    EditSec4ScaleX.Text := FloatToStr(TextureLensFlare.Sec4ScaleX);
    EditSec4ScaleY.Text := FloatToStr(TextureLensFlare.Sec4ScaleY);
    EditSec4MulX.Text := FloatToStr(TextureLensFlare.Sec4MulX);
    EditSec4MulY.Text := FloatToStr(TextureLensFlare.Sec4MulY);
    EditSec5ScaleX.Text := FloatToStr(TextureLensFlare.Sec5ScaleX);
    EditSec5ScaleY.Text := FloatToStr(TextureLensFlare.Sec5ScaleY);
    EditSec5MulX.Text := FloatToStr(TextureLensFlare.Sec5MulX);
    EditSec5MulY.Text := FloatToStr(TextureLensFlare.Sec5MulY);
    EditOffsetX.Text := FloatToStr(TextureLensFlare.OffsetX);
    EditOffsetY.Text := FloatToStr(TextureLensFlare.OffsetY);
    EditInterpolationTime.Text := IntToStr(TextureLensFlare.InterpTime);
  end;
  if Environment <> nil then
  begin
    UpDownSunriseHour.Position := Environment.LensFlareSunriseHour;
    UpDownDawnHour.Position := Environment.LensFlareDawnHour;
    EditZOffset.Text := FloatToStr(Environment.LensFlareZOffset);
    UpDownAngle.Position := Round(Environment.LensFlareAngle);
    CheckBoxTextured.Checked := Environment.LensFlareTextured;
    LabelLensFlareFileName.Caption := Environment.LensFlareFileName;
  end;
end;

procedure TLensFlareForm.EditSizeChange(Sender: TObject);
begin
  if LensFlare <> nil then
    LensFlare.Size := UpDownSize.Position;
end;

procedure TLensFlareForm.EditSeedChange(Sender: TObject);
begin
  if LensFlare <> nil then
    LensFlare.Seed := UpDownSeed.Position;
end;

procedure TLensFlareForm.EditSqueezeChange(Sender: TObject);
begin
  if LensFlare <> nil then
    LensFlare.Squeeze := StrToFloatDef(EditSqueeze.Text, 1);
end;

procedure TLensFlareForm.EditNumSecsChange(Sender: TObject);
begin
  if LensFlare <> nil then
    LensFlare.NumSecs := UpDownNumSecs.Position;
end;

procedure TLensFlareForm.EditNumStreaksChange(Sender: TObject);
begin
  if LensFlare <> nil then
    LensFlare.NumStreaks := UpDownNumStreaks.Position;
end;

procedure TLensFlareForm.EditResolutionChange(Sender: TObject);
begin
  if LensFlare <> nil then
    LensFlare.Resolution := UpDownResolution.Position;
end;

procedure TLensFlareForm.EditStreakWidthChange(Sender: TObject);
begin
  if LensFlare <> nil then
    LensFlare.StreakWidth := StrToFloatDef(EditStreakWidth.Text, 10);
end;

procedure TLensFlareForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if LensFlare <> nil then
    LensFlare.Visible := CheckBoxVisible.Checked;
end;

procedure TLensFlareForm.CheckBoxDynamicClick(Sender: TObject);
begin
  if LensFlare <> nil then
    LensFlare.Dynamic := CheckBoxDynamic.Checked;
end;

procedure TLensFlareForm.CheckBoxfeGlowClick(Sender: TObject);
begin
  if LensFlare <> nil then
  begin
    if CheckBoxfeGlow.Checked then
      LensFlare.Elements := LensFlare.Elements + [feGlow]
    else
      LensFlare.Elements := LensFlare.Elements - [feGlow];
  end;
end;

procedure TLensFlareForm.CheckBoxfeRingClick(Sender: TObject);
begin
  if LensFlare <> nil then
  begin
    if CheckBoxfeRing.Checked then
      LensFlare.Elements := LensFlare.Elements + [feRing]
    else
      LensFlare.Elements := LensFlare.Elements - [feRing];
  end;
end;

procedure TLensFlareForm.CheckBoxfeStreaksClick(Sender: TObject);
begin
  if LensFlare <> nil then
  begin
    if CheckBoxfeStreaks.Checked then
      LensFlare.Elements := LensFlare.Elements + [feStreaks]
    else
      LensFlare.Elements := LensFlare.Elements - [feStreaks];
  end;
end;

procedure TLensFlareForm.CheckBoxfeRaysClick(Sender: TObject);
begin
  if LensFlare <> nil then
  begin
    if CheckBoxfeRays.Checked then
      LensFlare.Elements := LensFlare.Elements + [feRays]
    else
      LensFlare.Elements := LensFlare.Elements - [feRays];
  end;
end;

procedure TLensFlareForm.CheckBoxfeSecondariesClick(Sender: TObject);
begin
  if LensFlare <> nil then
  begin
    if CheckBoxfeSecondaries.Checked then
      LensFlare.Elements := LensFlare.Elements + [feSecondaries]
    else
      LensFlare.Elements := LensFlare.Elements - [feSecondaries];
  end;
end;

procedure TLensFlareForm.EditSunriseHourChange(Sender: TObject);
begin
  if Environment <> nil then
    Environment.LensFlareSunriseHour := UpDownSunriseHour.Position;
end;

procedure TLensFlareForm.EditDawnHourChange(Sender: TObject);
begin
  if Environment <> nil then
    Environment.LensFlareDawnHour := UpDownDawnHour.Position;
end;

procedure TLensFlareForm.ButtonOpenClick(Sender: TObject);
begin
  if (Environment <> nil) and OpenDialog1.Execute then
  begin
    Environment.LFLoadFromFile(ApplicationRelFilePath(OpenDialog1.FileName));
    UpdateData;
  end;
end;

procedure TLensFlareForm.ButtonSaveClick(Sender: TObject);
begin
  if Environment <> nil then
    Environment.LFSaveToFile(Environment.LensFlareFileName);
end;

procedure TLensFlareForm.ButtonSaveAsClick(Sender: TObject);
begin
  if (Environment <> nil) and SaveDialog1.Execute then
    Environment.LFSaveToFile(SaveDialog1.FileName);
end;

procedure TLensFlareForm.ButtonGlowGradientStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if LensFlare <> nil then
  begin
    Color[0] := LensFlare.GlowGradient.FromColor.Red;
    Color[1] := LensFlare.GlowGradient.FromColor.Green;
    Color[2] := LensFlare.GlowGradient.FromColor.Blue;
    Color[3] := LensFlare.GlowGradient.FromColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.GlowGradient.FromColor.Red := Color[0];
      LensFlare.GlowGradient.FromColor.Green := Color[1];
      LensFlare.GlowGradient.FromColor.Blue := Color[2];
      LensFlare.GlowGradient.FromColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonGlowGradientEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if LensFlare <> nil then
  begin
    Color[0] := LensFlare.GlowGradient.ToColor.Red;
    Color[1] := LensFlare.GlowGradient.ToColor.Green;
    Color[2] := LensFlare.GlowGradient.ToColor.Blue;
    Color[3] := LensFlare.GlowGradient.ToColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.GlowGradient.ToColor.Red := Color[0];
      LensFlare.GlowGradient.ToColor.Green := Color[1];
      LensFlare.GlowGradient.ToColor.Blue := Color[2];
      LensFlare.GlowGradient.ToColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonRingGradientStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if LensFlare <> nil then
  begin
    Color[0] := LensFlare.RingGradient.FromColor.Red;
    Color[1] := LensFlare.RingGradient.FromColor.Green;
    Color[2] := LensFlare.RingGradient.FromColor.Blue;
    Color[3] := LensFlare.RingGradient.FromColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.RingGradient.FromColor.Red := Color[0];
      LensFlare.RingGradient.FromColor.Green := Color[1];
      LensFlare.RingGradient.FromColor.Blue := Color[2];
      LensFlare.RingGradient.FromColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonRingGradientEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if LensFlare <> nil then
  begin
    Color[0] := LensFlare.RingGradient.ToColor.Red;
    Color[1] := LensFlare.RingGradient.ToColor.Green;
    Color[2] := LensFlare.RingGradient.ToColor.Blue;
    Color[3] := LensFlare.RingGradient.ToColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.RingGradient.ToColor.Red := Color[0];
      LensFlare.RingGradient.ToColor.Green := Color[1];
      LensFlare.RingGradient.ToColor.Blue := Color[2];
      LensFlare.RingGradient.ToColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonStreaksGradientStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if LensFlare <> nil then
  begin
    Color[0] := LensFlare.StreaksGradient.FromColor.Red;
    Color[1] := LensFlare.StreaksGradient.FromColor.Green;
    Color[2] := LensFlare.StreaksGradient.FromColor.Blue;
    Color[3] := LensFlare.StreaksGradient.FromColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.StreaksGradient.FromColor.Red := Color[0];
      LensFlare.StreaksGradient.FromColor.Green := Color[1];
      LensFlare.StreaksGradient.FromColor.Blue := Color[2];
      LensFlare.StreaksGradient.FromColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonStreaksGradientEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if LensFlare <> nil then
  begin
    Color[0] := LensFlare.StreaksGradient.ToColor.Red;
    Color[1] := LensFlare.StreaksGradient.ToColor.Green;
    Color[2] := LensFlare.StreaksGradient.ToColor.Blue;
    Color[3] := LensFlare.StreaksGradient.ToColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.StreaksGradient.ToColor.Red := Color[0];
      LensFlare.StreaksGradient.ToColor.Green := Color[1];
      LensFlare.StreaksGradient.ToColor.Blue := Color[2];
      LensFlare.StreaksGradient.ToColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonRaysGradientStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if LensFlare <> nil then
  begin
    Color[0] := LensFlare.RaysGradient.FromColor.Red;
    Color[1] := LensFlare.RaysGradient.FromColor.Green;
    Color[2] := LensFlare.RaysGradient.FromColor.Blue;
    Color[3] := LensFlare.RaysGradient.FromColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.RaysGradient.FromColor.Red := Color[0];
      LensFlare.RaysGradient.FromColor.Green := Color[1];
      LensFlare.RaysGradient.FromColor.Blue := Color[2];
      LensFlare.RaysGradient.FromColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonRaysGradientEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if LensFlare <> nil then
  begin
    Color[0] := LensFlare.RaysGradient.ToColor.Red;
    Color[1] := LensFlare.RaysGradient.ToColor.Green;
    Color[2] := LensFlare.RaysGradient.ToColor.Blue;
    Color[3] := LensFlare.RaysGradient.ToColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.RaysGradient.ToColor.Red := Color[0];
      LensFlare.RaysGradient.ToColor.Green := Color[1];
      LensFlare.RaysGradient.ToColor.Blue := Color[2];
      LensFlare.RaysGradient.ToColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonSecondariesGradientStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if LensFlare <> nil then
  begin
    Color[0] := LensFlare.SecondariesGradient.FromColor.Red;
    Color[1] := LensFlare.SecondariesGradient.FromColor.Green;
    Color[2] := LensFlare.SecondariesGradient.FromColor.Blue;
    Color[3] := LensFlare.SecondariesGradient.FromColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.SecondariesGradient.FromColor.Red := Color[0];
      LensFlare.SecondariesGradient.FromColor.Green := Color[1];
      LensFlare.SecondariesGradient.FromColor.Blue := Color[2];
      LensFlare.SecondariesGradient.FromColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonSecondariesGradientEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if LensFlare <> nil then
  begin
    Color[0] := LensFlare.SecondariesGradient.ToColor.Red;
    Color[1] := LensFlare.SecondariesGradient.ToColor.Green;
    Color[2] := LensFlare.SecondariesGradient.ToColor.Blue;
    Color[3] := LensFlare.SecondariesGradient.ToColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.SecondariesGradient.ToColor.Red := Color[0];
      LensFlare.SecondariesGradient.ToColor.Green := Color[1];
      LensFlare.SecondariesGradient.ToColor.Blue := Color[2];
      LensFlare.SecondariesGradient.ToColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.EditZOffsetChange(Sender: TObject);
begin
  if Environment <> nil then
    Environment.LensFlareZOffset := StrToFloatDef(EditZOffset.Text, 0);
end;

procedure TLensFlareForm.EditAngleChange(Sender: TObject);
begin
  if Environment <> nil then
    Environment.LensFlareAngle := UpDownAngle.Position;
end;

procedure TLensFlareForm.CheckBoxTexturedClick(Sender: TObject);
begin
  if Environment <> nil then
  begin
    Environment.LensFlareTextured := CheckBoxTextured.Checked;
    UpdateData;
  end;
end;

procedure TLensFlareForm.ButtonImgGlowClick(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgGlow.Image.Edit;
    TextureLensFlare.ImgGlow.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgRaysClick(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgRays.Image.Edit;
    TextureLensFlare.ImgRays.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgRingClick(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgRing.Image.Edit;
    TextureLensFlare.ImgRing.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSecondariesClick(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgSecondaries.Image.Edit;
    TextureLensFlare.ImgSecondaries.Disabled := False;
  end;
end;

procedure TLensFlareForm.CheckBoxAutoZTestClick(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.AutoZTest := CheckBoxAutoZTest.Checked;
end;

procedure TLensFlareForm.CheckBoxVisibleTextureClick(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Visible := CheckBoxVisibleTexture.Checked;
end;

procedure TLensFlareForm.EditSizeTexChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Size := UpDownSizeTex.Position;
end;

procedure TLensFlareForm.EditSeedTexChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Seed := UpDownSeedTex.Position;
end;

procedure TLensFlareForm.EditNumSecTexChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.NumSecs := UpDownNumSecs.Position;
end;

procedure TLensFlareForm.ButtonImgGlowSecClick(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgGlowSec.Image.Edit;
    TextureLensFlare.ImgGlowSec.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec0Click(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgSec0.Image.Edit;
    TextureLensFlare.ImgSec0.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec1Click(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgSec1.Image.Edit;
    TextureLensFlare.ImgSec1.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec2Click(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgSec2.Image.Edit;
    TextureLensFlare.ImgSec2.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec3Click(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgSec3.Image.Edit;
    TextureLensFlare.ImgSec3.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec4Click(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgSec4.Image.Edit;
    TextureLensFlare.ImgSec4.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec5Click(Sender: TObject);
begin
  if TextureLensFlare <> nil then
  begin
    TextureLensFlare.ImgSec5.Image.Edit;
    TextureLensFlare.ImgSec5.Disabled := False;
  end;
end;

procedure TLensFlareForm.EditGlowScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.GlowScaleX := StrToFloatDef(EditGlowScaleX.Text, 1);
end;

procedure TLensFlareForm.EditGlowScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.GlowScaleY := StrToFloatDef(EditGlowScaleY.Text, 1);
end;

procedure TLensFlareForm.EditGlowSecScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.GlowSecScaleX := StrToFloatDef(EditGlowSecScaleX.Text, 1);
end;

procedure TLensFlareForm.EditGlowSecScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.GlowSecScaleY := StrToFloatDef(EditGlowSecScaleY.Text, 1);
end;

procedure TLensFlareForm.EditRaysScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.RaysScaleX := StrToFloatDef(EditRaysScaleX.Text, 1);
end;

procedure TLensFlareForm.EditRaysScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.RaysScaleY := StrToFloatDef(EditRaysScaleY.Text, 1);
end;

procedure TLensFlareForm.EditRingScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.RingScaleX := StrToFloatDef(EditRingScaleX.Text, 1);
end;

procedure TLensFlareForm.EditRingScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.RingScaleY := StrToFloatDef(EditRingScaleY.Text, 1);
end;

procedure TLensFlareForm.EditRingMulXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.RingMulX := StrToFloatDef(EditRingMulX.Text, 1.1);
end;

procedure TLensFlareForm.EditRingMulYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.RingMulY := StrToFloatDef(EditRingMulY.Text, 1.1);
end;

procedure TLensFlareForm.EditSecondariesScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.SecondariesScaleX := StrToFloatDef(EditSecondariesScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSecondariesScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.SecondariesScaleY := StrToFloatDef(EditSecondariesScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec0ScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec0ScaleX := StrToFloatDef(EditSec0ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec0ScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec0ScaleY := StrToFloatDef(EditSec0ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec0MulXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec0MulX := StrToFloatDef(EditSec0MulX.Text, 1.15);
end;

procedure TLensFlareForm.EditSec0MulYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec0MulY := StrToFloatDef(EditSec0MulY.Text, 1.15);
end;

procedure TLensFlareForm.EditSec1ScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec1ScaleX := StrToFloatDef(EditSec1ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec1ScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec1ScaleY := StrToFloatDef(EditSec1ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec1MulXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec1MulX := StrToFloatDef(EditSec1MulX.Text, 1.2);
end;

procedure TLensFlareForm.EditSec1MulYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec1MulY := StrToFloatDef(EditSec1MulY.Text, 1.2);
end;

procedure TLensFlareForm.EditSec2ScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec2ScaleX := StrToFloatDef(EditSec2ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec2ScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec2ScaleY := StrToFloatDef(EditSec2ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec2MulXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec2MulX := StrToFloatDef(EditSec2MulX.Text, 1.25);
end;

procedure TLensFlareForm.EditSec2MulYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec2MulY := StrToFloatDef(EditSec2MulY.Text, 1.25);
end;

procedure TLensFlareForm.EditSec3ScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec3ScaleX := StrToFloatDef(EditSec3ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec3ScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec3ScaleY := StrToFloatDef(EditSec3ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec3MulXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec3MulX := StrToFloatDef(EditSec3MulX.Text, 1.3);
end;

procedure TLensFlareForm.EditSec3MulYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec3MulY := StrToFloatDef(EditSec3MulY.Text, 1.3);
end;

procedure TLensFlareForm.EditSec4ScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec4ScaleX := StrToFloatDef(EditSec4ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec4ScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec4ScaleY := StrToFloatDef(EditSec4ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec4MulXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec4MulX := StrToFloatDef(EditSec4MulX.Text, 1.35);
end;

procedure TLensFlareForm.EditSec4MulYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec4MulY := StrToFloatDef(EditSec4MulY.Text, 1.35);
end;

procedure TLensFlareForm.EditSec5ScaleXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec5ScaleX := StrToFloatDef(EditSec5ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec5ScaleYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec5ScaleY := StrToFloatDef(EditSec5ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec5MulXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec5MulX := StrToFloatDef(EditSec5MulX.Text, 1.4);
end;

procedure TLensFlareForm.EditSec5MulYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.Sec5MulY := StrToFloatDef(EditSec5MulY.Text, 1.4);
end;

procedure TLensFlareForm.EditInterpolationTimeChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.InterpTime := StrToIntDef(EditInterpolationTime.Text, TextureLensFlare.InterpTime);
end;

procedure TLensFlareForm.EditOffsetXChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.OffsetX := StrToFloatDef(EditOffsetX.Text, 0);
end;

procedure TLensFlareForm.EditOffsetYChange(Sender: TObject);
begin
  if TextureLensFlare <> nil then
    TextureLensFlare.OffsetY := StrToFloatDef(EditOffsetY.Text, 0);
end;

procedure TLensFlareForm.CheckBoxAutoZTestNoTexClick(Sender: TObject);
begin
  if LensFlare <> nil then
    LensFlare.AutoZTest := CheckBoxAutoZTestNoTex.Checked;
end;

initialization

finalization
  ReleaseLensFlareForm;

end.

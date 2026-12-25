unit frmPattern;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XPattern;

type
  TPatternForm = class(TForm)
    CheckBoxGameObjectsStand: TCheckBox;
    CheckBoxTilesStand: TCheckBox;
    CheckBoxHeightFieldStand: TCheckBox;
    CheckBoxHeightFieldReplace: TCheckBox;
    CheckBoxPatternMaskStand: TCheckBox;
    CheckBoxHeightFieldSmooth: TCheckBox;
    TrackBarHeightFieldSmoothRadius: TTrackBar;
    TrackBarHeightFieldSmoothFactor: TTrackBar;
    LabelSmoothRadius: TLabel;
    LabelSmoothFacktor: TLabel;
    LabelHeightFieldMin: TLabel;
    LabelHeightFieldMax: TLabel;
    LabelHeightFieldOffset: TLabel;
    LabelHeightFieldMaxValue: TLabel;
    LabelHeightFieldMinValue: TLabel;
    EditHeightFieldOffset: TEdit;
    CheckBoxPatternMaskReverceStand: TCheckBox;
    CheckBoxHeightFieldUseRndScale: TCheckBox;
    LabelHeightFieldMinScale: TLabel;
    EditHeightFieldMinScale: TEdit;
    LabelHeightFieldMaxScale: TLabel;
    EditHeightFieldMaxScale: TEdit;
    LabelHeightFieldScale: TLabel;
    EditHeightFieldScale: TEdit;
    CheckBoxCollisionStand: TCheckBox;
    ComboBoxNativeSeason: TComboBox;
    LabelNativeSeason: TLabel;
    CheckBoxSummer: TCheckBox;
    CheckBoxAutumn: TCheckBox;
    CheckBoxWinter: TCheckBox;
    CheckBoxSpring: TCheckBox;
    CheckBoxHeightFieldReplaceForWater: TCheckBox;
    CheckBoxChangeSeason: TCheckBox;
    LabelTerrainScale: TLabel;
    EditTerrainScale: TEdit;
    LabelObjectsScale: TLabel;
    EditObjectsScale: TEdit;
    LabelRotationAngle: TLabel;
    EditRotationAngle: TEdit;
    LabelOffsetX: TLabel;
    LabelOffsetZ: TLabel;
    EditOffsetX: TEdit;
    EditOffsetZ: TEdit;
    CheckBoxObjectsOffset: TCheckBox;
    CheckBoxIgnoreMatrix: TCheckBox;
    EditHeightFieldSmoothOffset: TEdit;
    LabelHeightFieldSmoothOffset: TLabel;
    CheckBoxDecalsStand: TCheckBox;
    CheckBoxObjectsHeightOffset: TCheckBox;
    CheckBoxObjectsAutoOffset: TCheckBox;
    procedure CheckBoxGameObjectsStandClick(Sender: TObject);
    procedure CheckBoxDecalsStandClick(Sender: TObject);
    procedure CheckBoxTilesStandClick(Sender: TObject);
    procedure CheckBoxHeightFieldStandClick(Sender: TObject);
    procedure CheckBoxHeightFieldReplaceClick(Sender: TObject);
    procedure CheckBoxPatternMaskStandClick(Sender: TObject);
    procedure TrackBarHeightFieldSmoothRadiusChange(Sender: TObject);
    procedure TrackBarHeightFieldSmoothFactorChange(Sender: TObject);
    procedure CheckBoxHeightFieldSmoothClick(Sender: TObject);
    procedure EditHeightFieldOffsetChange(Sender: TObject);
    procedure CheckBoxPatternMaskReverceStandClick(Sender: TObject);
    procedure CheckBoxHeightFieldUseRndScaleClick(Sender: TObject);
    procedure EditHeightFieldMaxScaleChange(Sender: TObject);
    procedure EditHeightFieldMinScaleChange(Sender: TObject);
    procedure EditHeightFieldScaleChange(Sender: TObject);
    procedure CheckBoxCollisionStandClick(Sender: TObject);
    procedure ComboBoxNativeSeasonChange(Sender: TObject);
    procedure CheckBoxSummerClick(Sender: TObject);
    procedure CheckBoxAutumnClick(Sender: TObject);
    procedure CheckBoxWinterClick(Sender: TObject);
    procedure CheckBoxSpringClick(Sender: TObject);
    procedure CheckBoxHeightFieldReplaceForWaterClick(Sender: TObject);
    procedure CheckBoxChangeSeasonClick(Sender: TObject);
    procedure EditTerrainScaleChange(Sender: TObject);
    procedure EditObjectsScaleChange(Sender: TObject);
    procedure EditRotationAngleChange(Sender: TObject);
    procedure EditOffsetXChange(Sender: TObject);
    procedure EditOffsetZChange(Sender: TObject);
    procedure CheckBoxObjectsOffsetClick(Sender: TObject);
    procedure CheckBoxIgnoreMatrixClick(Sender: TObject);
    procedure EditHeightFieldSmoothOffsetChange(Sender: TObject);
    procedure CheckBoxObjectsHeightOffsetClick(Sender: TObject);
    procedure CheckBoxObjectsAutoOffsetClick(Sender: TObject);
  private
    FPattern: TXPattern;
    procedure SetPattern(Value: TXPattern);
    procedure UpdateData;
  public
    property Pattern: TXPattern read FPattern write SetPattern;
  end;

var
  vPatternForm: TPatternForm;

function PatternForm: TPatternForm;
procedure ReleasePatternForm;

implementation

uses
  XSeasonType;

{$R *.dfm}

function PatternForm: TPatternForm;
begin
  if not Assigned(vPatternForm) then
    vPatternForm := TPatternForm.Create(nil);
  Result := vPatternForm;
end;

procedure ReleasePatternForm;
begin
  if Assigned(vPatternForm) then
  begin
    vPatternForm.Free;
    vPatternForm := nil;
  end;
end;

procedure TPatternForm.SetPattern(Value: TXPattern);
begin
  FPattern := Value;
  UpdateData;
end;

procedure TPatternForm.UpdateData;
begin
  if Assigned(FPattern) then
  begin
    CheckBoxGameObjectsStand.Checked := FPattern.GameObjectsStand;
    CheckBoxDecalsStand.Checked := FPattern.DecalsStand;
    CheckBoxTilesStand.Checked := FPattern.TilesStand;
    CheckBoxHeightFieldStand.Checked := FPattern.HeightFieldStand;
    CheckBoxHeightFieldReplace.Checked := FPattern.HeightFieldReplace;
    CheckBoxHeightFieldReplaceForWater.Checked := FPattern.HeightFieldReplaceForWater;
    CheckBoxHeightFieldSmooth.Checked := FPattern.HeightFieldSmooth;
    TrackBarHeightFieldSmoothRadius.Position := FPattern.HeightFieldSmoothRadius;
    TrackBarHeightFieldSmoothFactor.Position := FPattern.HeightFieldSmoothFactor;
    EditHeightFieldSmoothOffset.Text := IntToStr(FPattern.HeightFieldSmoothOffset);
    LabelHeightFieldMinValue.Caption := Format('%0.3f', [FPattern.HeightFieldMin]);
    LabelHeightFieldMaxValue.Caption := Format('%0.3f', [FPattern.HeightFieldMax]);
    EditHeightFieldOffset.Text := Format('%0.3f', [FPattern.HeightFieldOffset]);
    CheckBoxHeightFieldUseRndScale.Checked := FPattern.HeightFieldUseRndScale;
    EditHeightFieldMinScale.Text := FloatToStr(FPattern.HeightFieldMinScale);
    EditHeightFieldMaxScale.Text := FloatToStr(FPattern.HeightFieldMaxScale);
    EditHeightFieldScale.Text := FloatToStr(FPattern.HeightFieldScale);
    EditTerrainScale.Text := FloatToStr(FPattern.TerrainScale);
    EditObjectsScale.Text := FloatToStr(FPattern.ObjectsScale);
    EditRotationAngle.Text := FloatToStr(FPattern.RotationAngle);
    EditOffsetX.Text := FloatToStr(FPattern.OffsetX);
    EditOffsetZ.Text := FloatToStr(FPattern.OffsetZ);
    CheckBoxObjectsOffset.Checked := FPattern.ObjectsOffset;
    CheckBoxObjectsHeightOffset.Checked := FPattern.ObjectsHeightOffset;
    CheckBoxIgnoreMatrix.Checked := FPattern.IgnoreMatrix;
    CheckBoxObjectsAutoOffset.Checked := FPattern.ObjAutoOffset;
    CheckBoxPatternMaskStand.Checked := FPattern.PatternMaskStand;
    CheckBoxPatternMaskReverceStand.Checked := FPattern.PatternMaskReverceStand;
    CheckBoxChangeSeason.Checked := FPattern.SeasonStand;
    ComboBoxNativeSeason.ItemIndex := Integer(FPattern.NativeSeason);
    CheckBoxSummer.Checked := FPattern.Summer;
    CheckBoxAutumn.Checked := FPattern.Autumn;
    CheckBoxWinter.Checked := FPattern.Winter;
    CheckBoxSpring.Checked := FPattern.Spring;
  end;
end;

procedure TPatternForm.CheckBoxGameObjectsStandClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.GameObjectsStand := CheckBoxGameObjectsStand.Checked;
end;

procedure TPatternForm.CheckBoxDecalsStandClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.DecalsStand := CheckBoxDecalsStand.Checked;
end;

procedure TPatternForm.CheckBoxTilesStandClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.TilesStand := CheckBoxTilesStand.Checked;
end;

procedure TPatternForm.CheckBoxHeightFieldStandClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldStand := CheckBoxHeightFieldStand.Checked;
end;

procedure TPatternForm.CheckBoxHeightFieldReplaceClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldReplace := CheckBoxHeightFieldReplace.Checked;
end;

procedure TPatternForm.CheckBoxPatternMaskStandClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.PatternMaskStand := CheckBoxPatternMaskStand.Checked;
end;

procedure TPatternForm.TrackBarHeightFieldSmoothRadiusChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldSmoothRadius := TrackBarHeightFieldSmoothRadius.Position;
end;

procedure TPatternForm.TrackBarHeightFieldSmoothFactorChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldSmoothFactor := TrackBarHeightFieldSmoothFactor.Position;
end;

procedure TPatternForm.CheckBoxHeightFieldSmoothClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldSmooth := CheckBoxHeightFieldSmooth.Checked;
end;

procedure TPatternForm.EditHeightFieldOffsetChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldOffset := StrToFloatDef(EditHeightFieldOffset.Text, 0);
end;

procedure TPatternForm.CheckBoxPatternMaskReverceStandClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.PatternMaskReverceStand := CheckBoxPatternMaskReverceStand.Checked;
end;

procedure TPatternForm.CheckBoxHeightFieldUseRndScaleClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldUseRndScale := CheckBoxHeightFieldUseRndScale.Checked;
end;

procedure TPatternForm.EditHeightFieldMaxScaleChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldMaxScale := StrToFloatDef(EditHeightFieldMaxScale.Text, 1);
end;

procedure TPatternForm.EditHeightFieldMinScaleChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldMinScale := StrToFloatDef(EditHeightFieldMinScale.Text, 1);
end;

procedure TPatternForm.EditHeightFieldScaleChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldScale := StrToFloatDef(EditHeightFieldScale.Text, 1);
end;

procedure TPatternForm.CheckBoxCollisionStandClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.CollisionStand := CheckBoxCollisionStand.Checked;
end;

procedure TPatternForm.ComboBoxNativeSeasonChange(Sender: TObject);
begin
  if Assigned(FPattern) then
  begin
    case ComboBoxNativeSeason.ItemIndex of
      0: FPattern.NativeSeason := stSummer;
      1: FPattern.NativeSeason := stAutumn;
      2: FPattern.NativeSeason := stWinter;
      3: FPattern.NativeSeason := stSpring;
    end;
  end;
end;

procedure TPatternForm.CheckBoxSummerClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.Summer := CheckBoxSummer.Checked;
end;

procedure TPatternForm.CheckBoxAutumnClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.Autumn := CheckBoxAutumn.Checked;
end;

procedure TPatternForm.CheckBoxWinterClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.Winter := CheckBoxWinter.Checked;
end;

procedure TPatternForm.CheckBoxSpringClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.Spring := CheckBoxSpring.Checked;
end;

procedure TPatternForm.CheckBoxHeightFieldReplaceForWaterClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldReplaceForWater := CheckBoxHeightFieldReplaceForWater.Checked;
end;

procedure TPatternForm.CheckBoxChangeSeasonClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.SeasonStand := CheckBoxChangeSeason.Checked;
end;

procedure TPatternForm.EditTerrainScaleChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.TerrainScale := StrToFloatDef(EditTerrainScale.Text, 1);
end;

procedure TPatternForm.EditObjectsScaleChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.ObjectsScale := StrToFloatDef(EditObjectsScale.Text, 1);
end;

procedure TPatternForm.EditRotationAngleChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.RotationAngle := StrToFloatDef(EditRotationAngle.Text, 0);
end;

procedure TPatternForm.EditOffsetXChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.OffsetX := StrToFloatDef(EditOffsetX.Text, 0);
end;

procedure TPatternForm.EditOffsetZChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.OffsetZ := StrToFloatDef(EditOffsetZ.Text, 0);
end;

procedure TPatternForm.CheckBoxObjectsOffsetClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.ObjectsOffset := CheckBoxObjectsOffset.Checked;
end;

procedure TPatternForm.CheckBoxIgnoreMatrixClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.IgnoreMatrix := CheckBoxIgnoreMatrix.Checked;
end;

procedure TPatternForm.EditHeightFieldSmoothOffsetChange(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.HeightFieldSmoothOffset := StrToIntDef(EditHeightFieldSmoothOffset.Text, 2);
end;

procedure TPatternForm.CheckBoxObjectsHeightOffsetClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.ObjectsHeightOffset := CheckBoxObjectsHeightOffset.Checked;
end;

procedure TPatternForm.CheckBoxObjectsAutoOffsetClick(Sender: TObject);
begin
  if Assigned(FPattern) then
    FPattern.ObjAutoOffset := CheckBoxObjectsAutoOffset.Checked;
end;

initialization

finalization
  ReleasePatternForm;

end.

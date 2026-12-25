unit frmCameraEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, OSWVectorTypes,
  XCamera;

type
  TCameraEditForm = class(TForm)
    ButtonOK: TButton;
    BevelCameraRestrict: TBevel;
    BevelButtonsPanel: TBevel;
    LabelRestrictLeftX: TLabel;
    EditRestrictLeftX: TEdit;
    LabelRestrictRightX: TLabel;
    LabelRestrictTopY: TLabel;
    LabelRestrictBottomY: TLabel;
    LabelRestrictTargetHeightMin: TLabel;
    LabelElasticMaxVelocity: TLabel;
    LabelElasticTargetOffset: TLabel;
    LabelElasticCameraOffset: TLabel;
    LabelElasticAccelStep: TLabel;
    EditRestrictRightX: TEdit;
    EditRestrictTopY: TEdit;
    EditRestrictBottomY: TEdit;
    EditRestrictTargetHeightMin: TEdit;
    EditElasticMoveVelocity: TEdit;
    EditElasticTargetOffset: TEdit;
    EditElasticCameraOffset: TEdit;
    EditElasticAccelStep: TEdit;
    LabelElasticDecelStep: TLabel;
    LabelElasticInterpolationStep: TLabel;
    LabelElasticTOffsStep: TLabel;
    LabelElasticCOffsStep: TLabel;
    LabelElasticDistanceStep: TLabel;
    EditElasticDecelStep: TEdit;
    EditElasticInterpolationStep: TEdit;
    EditElasticTOffsStep: TEdit;
    EditElasticCOffsStep: TEdit;
    EditElasticDistanceStep: TEdit;
    LabelRestrictHint: TLabel;
    LabelElasticHint: TLabel;
    ButtonRefresh: TButton;
    LabelRestrictSphereHeight: TLabel;
    EditRestrictSphereHeight: TEdit;
    LabelRestrictSphereHeightMin: TLabel;
    EditRestrictSphereHeightMin: TEdit;
    LabelRestrictSphereLengthMin: TLabel;
    EditRestrictSphereLengthMin: TEdit;
    LabelRestrictSphereLength: TLabel;
    EditRestrictSphereLength: TEdit;
    CheckBoxElasticEnableTargetRaycast: TCheckBox;
    CheckBoxElasticEnableCameraRaycast: TCheckBox;
    CheckBoxElasticEnableCameraRestrict: TCheckBox;
    LabelLabelRestrictTargetHeight: TLabel;
    EditRestrictTargetHeight: TEdit;
    LabelElasticInterval: TLabel;
    EditElasticIntervalTime: TEdit;
    BevelCameraElastic: TBevel;
    LabelElasticRotationStep: TLabel;
    EditElasticRotationStep: TEdit;
    LabelElasticMoveStep: TLabel;
    EditElasticMoveStep: TEdit;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonSaveToFile: TButton;
    ButtonLoadFromFile: TButton;
    EditElasticRotationVelocity: TEdit;
    LabelElasticRotationVelocity: TLabel;
    EditElasticHeightVelocityFactor: TEdit;
    LabelElasticHeightVelocityFactor: TLabel;
    Bevel1: TBevel;
    CheckBoxBounded: TCheckBox;
    EditDistToGroups: TEdit;
    LabelRestrictDistance: TLabel;
    CheckBoxElasticEnableFreeRotation: TCheckBox;
    LabelFreeRotation: TLabel;
    EditMinHeightMinAngle: TEdit;
    LabelMinHeightMinAngle: TLabel;
    EditMinHeightMaxAngle: TEdit;
    LabelMinHeightMaxAngle: TLabel;
    EditMaxHeightMinAngle: TEdit;
    EditMaxHeightMaxAngle: TEdit;
    LabelMaxHeightMinAngle: TLabel;
    LabelMaxHeightMaxAngle: TLabel;
    EditMinDistToTargetObject: TEdit;
    LabelMinDistToTargetObject: TLabel;
    EditMaxDistToTargetObject: TEdit;
    LabelMaxDistToTargetObject: TLabel;
    EditMinFocalLength: TEdit;
    LabelMinFocalLength: TLabel;
    EditMaxFocalLength: TEdit;
    LabelMaxFocalLength: TLabel;
    EditFocalLengthPower: TEdit;
    LabelFocalLengthPower: TLabel;
    EditAngleLerpPower: TEdit;
    LabelAngleLerpPower: TLabel;
    EditMaxHeightLerpFactor: TEdit;
    LabelMaxHeightLerpFactor: TLabel;
    LabelPowerDOF: TLabel;
    LabelMinLengthDOF: TLabel;
    LabelMaxLengthDOF: TLabel;
    LabelMinNearDOF: TLabel;
    LabelMaxNearDOF: TLabel;
    LabelMinFarDOF: TLabel;
    LabelMaxFarDOF: TLabel;
    EditPowerDOF: TEdit;
    EditMinLengthDOF: TEdit;
    EditMaxLengthDOF: TEdit;
    EditMinNearDOF: TEdit;
    EditMaxNearDOF: TEdit;
    EditMinFarDOF: TEdit;
    EditMaxFarDOF: TEdit;
    procedure ButtonOKClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
    procedure EditIntegerKeyPress(Sender: TObject; var Key: Char);
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure ButtonRefreshClick(Sender: TObject);
    procedure EditRestrictLeftXChange(Sender: TObject);
    procedure ButtonSaveToFileClick(Sender: TObject);
    procedure ButtonLoadFromFileClick(Sender: TObject);
  private
    FTargetPosition: TAffineVector;
    FPosition: TAffineVector;
    FTrackingOffset: TAffineVector;
    FCamera: TXCamera;
  public
    procedure SetCamera(Value: TXCamera);
    procedure RefreshCamera;
    procedure ApplyData;
  end;

procedure ReleaseCameraEditForm;
function CameraEditForm: TCameraEditForm;

implementation

{$R *.dfm}

var
  vCameraEditForm: TCameraEditForm;

procedure ReleaseCameraEditForm;
begin
  if vCameraEditForm <> nil then
  begin
    vCameraEditForm.Free;
    vCameraEditForm := nil;
  end;
end;

function CameraEditForm: TCameraEditForm;
begin
  if vCameraEditForm = nil then
    vCameraEditForm := TCameraEditForm.Create(nil);
  Result := vCameraEditForm;
end;

procedure TCameraEditForm.SetCamera(Value: TXCamera);
begin
  FCamera := Value;
  RefreshCamera;
end;

procedure TCameraEditForm.RefreshCamera;
var
  I: Integer;
begin
  Enabled := FCamera <> nil;
  if FCamera <> nil then
  begin
    EditRestrictLeftX.Text := Format('%0.7f', [FCamera.RestrictInfo.MinX]);
    EditRestrictRightX.Text := Format('%0.7f', [FCamera.RestrictInfo.MaxX]);
    EditRestrictTopY.Text := Format('%0.7f', [FCamera.RestrictInfo.MinZ]);
    EditRestrictBottomY.Text := Format('%0.7f', [FCamera.RestrictInfo.MaxZ]);
    EditRestrictTargetHeightMin.Text := Format('%0.7f', [FCamera.RestrictInfo.MinTargetHeight]);
    EditRestrictTargetHeight.Text := Format('%0.7f', [FCamera.HeightTarget]);
    EditRestrictSphereHeight.Text := Format('%0.7f', [FCamera.RestrictInfo.SphereHeight]);
    EditRestrictSphereHeightMin.Text := Format('%0.7f', [FCamera.RestrictInfo.SphereHeightMin]);
    EditRestrictSphereLength.Text := Format('%0.7f', [FCamera.RestrictInfo.SphereLength]);
    EditRestrictSphereLengthMin.Text := Format('%0.7f', [FCamera.RestrictInfo.SphereLengthMin]);
    EditElasticMoveVelocity.Text := Format('%0.7f', [FCamera.ElasticInfo.MoveVelocity]);
    EditElasticHeightVelocityFactor.Text := Format('%0.7f', [FCamera.ElasticInfo.HeightVelocityFactor]);
    EditElasticRotationVelocity.Text := Format('%0.7f', [FCamera.ElasticInfo.RotationVelocity]);
    EditElasticTargetOffset.Text := Format('%0.7f', [FCamera.ElasticInfo.TargetOffset]);
    EditElasticCameraOffset.Text := Format('%0.7f', [FCamera.ElasticInfo.CameraOffset]);
    EditElasticIntervalTime.Text := IntToStr(FCamera.ElasticInfo.IntervalTime);
    EditElasticMoveStep.Text := Format('%0.7f', [FCamera.ElasticInfo.StepTimeMove]);
    EditElasticInterpolationStep.Text := Format('%0.7f', [FCamera.ElasticInfo.StepTimeMoveDirection]);
    EditElasticAccelStep.Text := Format('%0.7f', [FCamera.ElasticInfo.StepTimeMoveAccel]);
    EditElasticDecelStep.Text := Format('%0.7f', [FCamera.ElasticInfo.StepTimeMoveDecel]);
    EditElasticRotationStep.Text := Format('%0.7f', [FCamera.ElasticInfo.StepTimeRotation]);
    EditElasticTOffsStep.Text := Format('%0.7f', [FCamera.ElasticInfo.StepTimeTargetRaycast]);
    EditElasticCOffsStep.Text := Format('%0.7f', [FCamera.ElasticInfo.StepTimeCameraRaycast]);
    EditElasticDistanceStep.Text := Format('%0.7f', [FCamera.ElasticInfo.StepTimeCameraDistance]);
    EditMinHeightMinAngle.Text := Format('%0.7f', [FCamera.FreeRotationInfo.MinHeightMinAngle]);
    EditMinHeightMaxAngle.Text := Format('%0.7f', [FCamera.FreeRotationInfo.MinHeightMaxAngle]);
    EditMaxHeightMinAngle.Text := Format('%0.7f', [FCamera.FreeRotationInfo.MaxHeightMinAngle]);
    EditMaxHeightMaxAngle.Text := Format('%0.7f', [FCamera.FreeRotationInfo.MaxHeightMaxAngle]);
    EditAngleLerpPower.Text := Format('%0.7f', [FCamera.FreeRotationInfo.AngleLerpPower]);
    EditMinDistToTargetObject.Text := Format('%0.7f', [FCamera.FreeRotationInfo.MinDistToTargetObject]);
    EditMaxDistToTargetObject.Text := Format('%0.7f', [FCamera.FreeRotationInfo.MaxDistToTargetObject]);
    EditMaxHeightLerpFactor.Text := Format('%0.7f', [FCamera.FreeRotationInfo.MaxHeightLerpFactor]);
    CheckBoxElasticEnableTargetRaycast.Checked := FCamera.ElasticTargetRaycastMode;
    CheckBoxElasticEnableCameraRaycast.Checked := FCamera.ElasticCameraRaycastMode;
    CheckBoxElasticEnableCameraRestrict.Checked := FCamera.ElasticCameraraStrictMode;
    CheckBoxElasticEnableFreeRotation.Checked := FCamera.FreeRotationMode;
    CheckBoxBounded.Checked := FCamera.Bounded;
    EditDistToGroups.Text := Format('%0.7f', [FCamera.DistToGroups]);
    EditMinFocalLength.Text := Format('%0.7f', [FCamera.MinFocalLength]);
    EditMaxFocalLength.Text := Format('%0.7f', [FCamera.MaxFocalLength]);
    EditFocalLengthPower.Text := Format('%0.7f', [FCamera.FocalLengthPower]);
    EditPowerDOF.Text := Format('%0.7f', [FCamera.PowerDOF]);
    EditMinLengthDOF.Text := Format('%0.7f', [FCamera.MinLengthDOF]);
    EditMaxLengthDOF.Text := Format('%0.7f', [FCamera.MaxLengthDOF]);
    EditMinNearDOF.Text := Format('%0.7f', [FCamera.MinNearDOF]);
    EditMaxNearDOF.Text := Format('%0.7f', [FCamera.MaxNearDOF]);
    EditMinFarDOF.Text := Format('%0.7f', [FCamera.MinFarDOF]);
    EditMaxFarDOF.Text := Format('%0.7f', [FCamera.MaxFarDOF]);
    for I := 0 to ComponentCount - 1 do
      if Components[I] is TEdit then
        TEdit(Components[I]).Color := clWindow;
  end;
end;

procedure TCameraEditForm.ApplyData;
var
  RestrictInfo: TXCameraRestrictInfo;
  ElasticInfo: TXCameraElasticInfo;
  FreeRotationInfo: TXCameraFreeRotationInfo;
begin
  if FCamera <> nil then
  begin
    RestrictInfo := FCamera.RestrictInfo;
    FreeRotationInfo := FCamera.FreeRotationInfo;
    RestrictInfo.MinX := StrToFloat(EditRestrictLeftX.Text);
    RestrictInfo.MaxX := StrToFloat(EditRestrictRightX.Text);
    RestrictInfo.MinZ := StrToFloat(EditRestrictTopY.Text);
    RestrictInfo.MaxZ := StrToFloat(EditRestrictBottomY.Text);
    RestrictInfo.MinTargetHeight := StrToFloat(EditRestrictTargetHeightMin.Text);
    FCamera.HeightTarget := StrToFloat(EditRestrictTargetHeight.Text);
    RestrictInfo.SphereHeight := StrToFloat(EditRestrictSphereHeight.Text);
    RestrictInfo.SphereHeightMin := StrToFloat(EditRestrictSphereHeightMin.Text);
    RestrictInfo.SphereLength := StrToFloat(EditRestrictSphereLength.Text);
    RestrictInfo.SphereLengthMin := StrToFloat(EditRestrictSphereLengthMin.Text);
    FCamera.RestrictInfo := RestrictInfo;
    ElasticInfo := FCamera.ElasticInfo;
    ElasticInfo.MoveVelocity := StrToFloat(EditElasticMoveVelocity.Text);
    ElasticInfo.HeightVelocityFactor := StrToFloat(EditElasticHeightVelocityFactor.Text);
    ElasticInfo.RotationVelocity := StrToFloat(EditElasticRotationVelocity.Text);
    ElasticInfo.TargetOffset := StrToFloat(EditElasticTargetOffset.Text);
    ElasticInfo.CameraOffset := StrToFloat(EditElasticCameraOffset.Text);
    ElasticInfo.IntervalTime := StrToInt(EditElasticIntervalTime.Text);
    ElasticInfo.IntervalTime := StrToInt(EditElasticIntervalTime.Text);
    ElasticInfo.StepTimeMove := StrToFloat(EditElasticMoveStep.Text);
    ElasticInfo.StepTimeMoveDirection := StrToFloat(EditElasticInterpolationStep.Text);
    ElasticInfo.StepTimeMoveAccel := StrToFloat(EditElasticAccelStep.Text);
    ElasticInfo.StepTimeMoveDecel := StrToFloat(EditElasticDecelStep.Text);
    ElasticInfo.StepTimeRotation := StrToFloat(EditElasticRotationStep.Text);
    ElasticInfo.StepTimeTargetRaycast := StrToFloat(EditElasticTOffsStep.Text);
    ElasticInfo.StepTimeCameraRaycast := StrToFloat(EditElasticCOffsStep.Text);
    ElasticInfo.StepTimeCameraDistance := StrToFloat(EditElasticDistanceStep.Text);
    FreeRotationInfo.MinHeightMinAngle := StrToFloat(EditMinHeightMinAngle.Text);
    FreeRotationInfo.MinHeightMaxAngle := StrToFloat(EditMinHeightMaxAngle.Text);
    FreeRotationInfo.MaxHeightMinAngle := StrToFloat(EditMaxHeightMinAngle.Text);
    FreeRotationInfo.MaxHeightMaxAngle := StrToFloat(EditMaxHeightMaxAngle.Text);
    FreeRotationInfo.AngleLerpPower := StrToFloat(EditAngleLerpPower.Text);
    FreeRotationInfo.MinDistToTargetObject := StrToFloat(EditMinDistToTargetObject.Text);
    FreeRotationInfo.MaxDistToTargetObject := StrToFloat(EditMaxDistToTargetObject.Text);
    FreeRotationInfo.MaxHeightLerpFactor := StrToFloat(EditMaxHeightLerpFactor.Text);
    FCamera.ElasticTargetRaycastMode := CheckBoxElasticEnableTargetRaycast.Checked;
    FCamera.ElasticCameraRaycastMode := CheckBoxElasticEnableCameraRaycast.Checked;
    FCamera.ElasticCameraraStrictMode := CheckBoxElasticEnableCameraRestrict.Checked;
    FCamera.Bounded := CheckBoxBounded.Checked;
    TXCameraList(FCamera.Owner).DistToGroups := StrToFloat(EditDistToGroups.Text);
    FCamera.MinFocalLength := StrToFloat(EditMinFocalLength.Text);
    FCamera.MaxFocalLength := StrToFloat(EditMaxFocalLength.Text);
    FCamera.FocalLengthPower := StrToFloat(EditFocalLengthPower.Text);
    FCamera.ElasticInfo := ElasticInfo;
    FCamera.FreeRotationInfo := FreeRotationInfo;
    FCamera.FreeRotationMode := CheckBoxElasticEnableFreeRotation.Checked;
    FCamera.PowerDOF := StrToFloat(EditPowerDOF.Text);
    FCamera.MinLengthDOF := StrToFloat(EditMinLengthDOF.Text);
    FCamera.MaxLengthDOF := StrToFloat(EditMaxLengthDOF.Text);
    FCamera.MinNearDOF := StrToFloat(EditMinNearDOF.Text);
    FCamera.MaxNearDOF := StrToFloat(EditMaxNearDOF.Text);
    FCamera.MinFarDOF := StrToFloat(EditMinFarDOF.Text);
    FCamera.MaxFarDOF := StrToFloat(EditMaxFarDOF.Text);
  end;
end;

procedure TCameraEditForm.ButtonOKClick(Sender: TObject);
begin
  ApplyData;
  RefreshCamera;
end;

procedure TCameraEditForm.ButtonCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TCameraEditForm.EditIntegerKeyPress(Sender: TObject; var Key: Char);
begin
  case Key of
    '.', ',', 'A'..'Z', 'a'..'z': Key := #0;
  end;
end;

procedure TCameraEditForm.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in ['.', ','] then
    Key := DecimalSeparator
  else if Key in ['A'..'Z', 'a'..'z'] then
    Key := #0;
end;

procedure TCameraEditForm.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
var
  IntValue: Integer;
  FloatValue: Single;
begin
  if (ActiveControl <> nil) and (ActiveControl is TEdit) then
  begin
    if (ActiveControl.Tag = 100) and TryStrToInt(TEdit(ActiveControl).Text, IntValue) then
    begin
      if WheelDelta > 0 then
        Inc(IntValue, 10)
      else
        Dec(IntValue, 10);
      TEdit(ActiveControl).Text := IntToStr(IntValue);
    end
    else if (ActiveControl.Tag = 200) and TryStrToFloat(TEdit(ActiveControl).Text, FloatValue) then
    begin
      if WheelDelta > 0 then
        FloatValue := FloatValue + 0.1
      else
        FloatValue := FloatValue - 0.1;
      TEdit(ActiveControl).Text := Format('%0.7f', [FloatValue]);
    end;
  end;
end;

procedure TCameraEditForm.ButtonRefreshClick(Sender: TObject);
begin
  RefreshCamera;
end;

procedure TCameraEditForm.EditRestrictLeftXChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure TCameraEditForm.ButtonSaveToFileClick(Sender: TObject);
begin
  if SaveDialog.Execute then
    FCamera.SaveToFile(SaveDialog.FileName);
end;

procedure TCameraEditForm.ButtonLoadFromFileClick(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    FCamera.LoadFromFile(OpenDialog.FileName);
    RefreshCamera;
  end;
end;

initialization

finalization
  ReleaseCameraEditForm;

end.

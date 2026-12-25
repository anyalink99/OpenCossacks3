unit frmCameraTrackPointEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, OSWScene, XTypes,
  XCameraTrack;

type
  TCameraTrackPointEdit = class(TForm)
    LabelRotationMode: TLabel;
    ComboBoxRotationMode: TComboBox;
    GroupBoxMove: TGroupBox;
    ComboBoxAccelerationModeMove: TComboBox;
    LabelAccelerationModeMove: TLabel;
    LabelTargetCoord: TLabel;
    EditTargetCoord: TEdit;
    SpeedButtonTargetCoord: TSpeedButton;
    ButtonGetCurrentTargetCoord: TButton;
    GroupBoxLocalMove: TGroupBox;
    LabelAccelerationModeLocalMove: TLabel;
    LabelLocalEyeCoord: TLabel;
    SpeedButtonLocalEyeCoord: TSpeedButton;
    ComboBoxAccelerationModeLocalMove: TComboBox;
    EditLocalEyeCoord: TEdit;
    ButtonGetCurrentLocalEyeCoord: TButton;
    EditMoveStepInterval: TEdit;
    LabelMoveStepInterval: TLabel;
    LabelMoveStep: TLabel;
    EditMoveStep: TEdit;
    LabelLocalMoveStepInterval: TLabel;
    EditLocalMoveStepInterval: TEdit;
    LabelLocalMoveStep: TLabel;
    EditLocalMoveStep: TEdit;
    LabelLerpModeLocalMove: TLabel;
    ComboBoxLerpModeLocalMove: TComboBox;
    LabelLerpModeMove: TLabel;
    ComboBoxLerpModeMove: TComboBox;
    procedure ComboBoxRotationModeChange(Sender: TObject);
    procedure ComboBoxAccelerationModeMoveChange(Sender: TObject);
    procedure SpeedButtonTargetCoordClick(Sender: TObject);
    procedure ButtonGetCurrentTargetCoordClick(Sender: TObject);
    procedure EditMoveStepIntervalChange(Sender: TObject);
    procedure EditMoveStepChange(Sender: TObject);
    procedure ComboBoxAccelerationModeLocalMoveChange(Sender: TObject);
    procedure SpeedButtonLocalEyeCoordClick(Sender: TObject);
    procedure ButtonGetCurrentLocalEyeCoordClick(Sender: TObject);
    procedure EditLocalMoveStepIntervalChange(Sender: TObject);
    procedure EditLocalMoveStepChange(Sender: TObject);
    procedure ComboBoxLerpModeLocalMoveChange(Sender: TObject);
    procedure ComboBoxLerpModeMoveChange(Sender: TObject);
  private
    FCameraTrackPoint: TXCameraTrackPoint;
    FCurrentCamera: TOSWCamera;
    procedure SetCameraTrackPoint(Value: TXCameraTrackPoint);
    procedure SetCurrentCamera(Value: TOSWCamera);
  public
    procedure UpdateData;
  published
    property CameraTrackPoint: TXCameraTrackPoint read FCameraTrackPoint write SetCameraTrackPoint;
    property CurrentCamera: TOSWCamera read FCurrentCamera write SetCurrentCamera;
  end;

procedure ReleaseCameraTrackPointEdit;
function CameraTrackPointEdit: TCameraTrackPointEdit;

implementation

uses
  FVectorEditor;

{$R *.dfm}

var
  vCameraTrackPointEdit: TCameraTrackPointEdit;

procedure ReleaseCameraTrackPointEdit;
begin
  if vCameraTrackPointEdit <> nil then
  begin
    vCameraTrackPointEdit.Free;
    vCameraTrackPointEdit := nil;
  end;
end;

function CameraTrackPointEdit: TCameraTrackPointEdit;
begin
  if vCameraTrackPointEdit = nil then
    vCameraTrackPointEdit := TCameraTrackPointEdit.Create(nil);
  Result := vCameraTrackPointEdit;
end;

procedure TCameraTrackPointEdit.UpdateData;
begin
  if FCameraTrackPoint <> nil then
  begin
    case FCameraTrackPoint.RotationMode of
      rmNone: ComboBoxRotationMode.ItemIndex := 0;
      rmBeforeMove: ComboBoxRotationMode.ItemIndex := 1;
      rmAfterMove: ComboBoxRotationMode.ItemIndex := 2;
      rmSameTimeMove: ComboBoxRotationMode.ItemIndex := 3;
    end;
    case FCameraTrackPoint.LerpModeMove of
      lmLerp: ComboBoxLerpModeMove.ItemIndex := 0;
      lmSpline: ComboBoxLerpModeMove.ItemIndex := 1;
    end;
    case FCameraTrackPoint.LerpModeLocalMove of
      lmLerp: ComboBoxLerpModeLocalMove.ItemIndex := 0;
      lmSpline: ComboBoxLerpModeLocalMove.ItemIndex := 1;
    end;
    case FCameraTrackPoint.AccelerationModeMove of
      amLinear: ComboBoxAccelerationModeMove.ItemIndex := 0;
      amSin: ComboBoxAccelerationModeMove.ItemIndex := 1;
      amSqr: ComboBoxAccelerationModeMove.ItemIndex := 2;
      amSqrt: ComboBoxAccelerationModeMove.ItemIndex := 3;
    end;
    EditTargetCoord.Text := FCameraTrackPoint.Target.AsString;
    EditMoveStepInterval.Text := IntToStr(FCameraTrackPoint.MoveTime);
    EditMoveStep.Text := FloatToStr(FCameraTrackPoint.MoveSpeed);
    case FCameraTrackPoint.AccelerationModeLocalMove of
      amLinear: ComboBoxAccelerationModeLocalMove.ItemIndex := 0;
      amSin: ComboBoxAccelerationModeLocalMove.ItemIndex := 1;
      amSqr: ComboBoxAccelerationModeLocalMove.ItemIndex := 2;
      amSqrt: ComboBoxAccelerationModeLocalMove.ItemIndex := 3;
    end;
    EditLocalEyeCoord.Text := FCameraTrackPoint.Eye.AsString;
    EditLocalMoveStepInterval.Text := IntToStr(FCameraTrackPoint.LocalMoveTime);
    EditLocalMoveStep.Text := FloatToStr(FCameraTrackPoint.LocalMoveSpeed);
  end;
end;

procedure TCameraTrackPointEdit.SetCameraTrackPoint(Value: TXCameraTrackPoint);
begin
  FCameraTrackPoint := Value;
  UpdateData;
end;

procedure TCameraTrackPointEdit.SetCurrentCamera(Value: TOSWCamera);
begin
  FCurrentCamera := Value;
end;

procedure TCameraTrackPointEdit.ComboBoxRotationModeChange(Sender: TObject);
begin
  if FCameraTrackPoint <> nil then
    case ComboBoxRotationMode.ItemIndex of
      0: FCameraTrackPoint.RotationMode := rmNone;
      1: FCameraTrackPoint.RotationMode := rmBeforeMove;
      2: FCameraTrackPoint.RotationMode := rmAfterMove;
      3: FCameraTrackPoint.RotationMode := rmSameTimeMove;
    end;
end;

procedure TCameraTrackPointEdit.ComboBoxAccelerationModeMoveChange(Sender: TObject);
begin
  if FCameraTrackPoint <> nil then
    case ComboBoxAccelerationModeMove.ItemIndex of
      0: FCameraTrackPoint.AccelerationModeMove := amLinear;
      1: FCameraTrackPoint.AccelerationModeMove := amSin;
      2: FCameraTrackPoint.AccelerationModeMove := amSqr;
      3: FCameraTrackPoint.AccelerationModeMove := amSqrt;
    end;
end;

procedure TCameraTrackPointEdit.SpeedButtonTargetCoordClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FCameraTrackPoint <> nil then
  begin
    X := FCameraTrackPoint.Target.X;
    Y := FCameraTrackPoint.Target.Y;
    Z := FCameraTrackPoint.Target.Z;
    if VectorEditorForm.Execute(X, Y, Z) then;
    FCameraTrackPoint.Target.X := X;
    FCameraTrackPoint.Target.Y := Y;
    FCameraTrackPoint.Target.Z := Z;
    EditTargetCoord.Text := FCameraTrackPoint.Target.AsString;
  end;
end;

procedure TCameraTrackPointEdit.ButtonGetCurrentTargetCoordClick(Sender: TObject);
begin
  if (FCameraTrackPoint <> nil) and (FCurrentCamera <> nil) then
    if FCurrentCamera.TargetObject <> nil then
    begin
      FCameraTrackPoint.Target.AsAffineVector := FCurrentCamera.TargetObject.Position.AsAffineVector;
      EditTargetCoord.Text := FCameraTrackPoint.Target.AsString;
    end;
end;

procedure TCameraTrackPointEdit.EditMoveStepIntervalChange(Sender: TObject);
begin
  if FCameraTrackPoint <> nil then
    FCameraTrackPoint.MoveTime := StrToIntDef(EditMoveStepInterval.Text, 100);
end;

procedure TCameraTrackPointEdit.EditMoveStepChange(Sender: TObject);
begin
  if FCameraTrackPoint <> nil then
    FCameraTrackPoint.MoveSpeed := StrToFloatDef(EditMoveStep.Text, 1);
end;

procedure TCameraTrackPointEdit.ComboBoxAccelerationModeLocalMoveChange(Sender: TObject);
begin
  if FCameraTrackPoint <> nil then
    case ComboBoxAccelerationModeLocalMove.ItemIndex of
      0: FCameraTrackPoint.AccelerationModeLocalMove := amLinear;
      1: FCameraTrackPoint.AccelerationModeLocalMove := amSin;
      2: FCameraTrackPoint.AccelerationModeLocalMove := amSqr;
      3: FCameraTrackPoint.AccelerationModeLocalMove := amSqrt;
    end;
end;

procedure TCameraTrackPointEdit.SpeedButtonLocalEyeCoordClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FCameraTrackPoint <> nil then
  begin
    X := FCameraTrackPoint.Eye.X;
    Y := FCameraTrackPoint.Eye.Y;
    Z := FCameraTrackPoint.Eye.Z;
    if VectorEditorForm.Execute(X, Y, Z) then;
    FCameraTrackPoint.Eye.X := X;
    FCameraTrackPoint.Eye.Y := Y;
    FCameraTrackPoint.Eye.Z := Z;
    EditLocalEyeCoord.Text := FCameraTrackPoint.Eye.AsString;
  end;
end;

procedure TCameraTrackPointEdit.ButtonGetCurrentLocalEyeCoordClick(Sender: TObject);
begin
  if (FCameraTrackPoint <> nil) and (FCurrentCamera <> nil) then
  begin
    FCameraTrackPoint.Eye.AsAffineVector := FCurrentCamera.Position.AsAffineVector;
    EditLocalEyeCoord.Text := FCameraTrackPoint.Eye.AsString;
  end;
end;

procedure TCameraTrackPointEdit.EditLocalMoveStepIntervalChange(Sender: TObject);
begin
  if FCameraTrackPoint <> nil then
    FCameraTrackPoint.LocalMoveTime := StrToIntDef(EditLocalMoveStepInterval.Text, 100);
end;

procedure TCameraTrackPointEdit.EditLocalMoveStepChange(Sender: TObject);
begin
  if FCameraTrackPoint <> nil then
    FCameraTrackPoint.LocalMoveSpeed := StrToFloatDef(EditLocalMoveStep.Text, 1);
end;

procedure TCameraTrackPointEdit.ComboBoxLerpModeLocalMoveChange(Sender: TObject);
begin
  if FCameraTrackPoint <> nil then
    case ComboBoxLerpModeLocalMove.ItemIndex of
      0: FCameraTrackPoint.LerpModeLocalMove := lmLerp;
      1: FCameraTrackPoint.LerpModeLocalMove := lmSpline;
    end;
end;

procedure TCameraTrackPointEdit.ComboBoxLerpModeMoveChange(Sender: TObject);
begin
  if FCameraTrackPoint <> nil then
    case ComboBoxLerpModeMove.ItemIndex of
      0: FCameraTrackPoint.LerpModeMove := lmLerp;
      1: FCameraTrackPoint.LerpModeMove := lmSpline;
    end;
end;

initialization

finalization
  ReleaseCameraTrackPointEdit;

end.

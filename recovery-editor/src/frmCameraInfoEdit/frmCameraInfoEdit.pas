unit frmCameraInfoEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, Buttons, ExtCtrls,
  OSWVectorTypes, XCamera;

type
  TCameraInfoEditForm = class(TForm)
    EditCameraName: TEdit;
    LabelCameraName: TLabel;
    LabelFocalLength: TLabel;
    LabelDepthOfView: TLabel;
    EditFocalLength: TEdit;
    EditDepthOfView: TEdit;
    UpDownFocalLength: TUpDown;
    UpDownDepthOfView: TUpDown;
    ButtonOK: TButton;
    ButtonCancel: TButton;
    ButtonSet: TButton;
    ButtonGet: TButton;
    LabelMarkObject: TLabel;
    LabelPlayer: TLabel;
    ComboBoxMarkObject: TComboBox;
    ComboBoxPlayer: TComboBox;
    CheckBoxMoveToMarkObject: TCheckBox;
    CheckBoxTurnToMarkObject: TCheckBox;
    ComboBoxRelativeMarkQuarter: TComboBox;
    CheckBoxAutoRayCast: TCheckBox;
    LabelRelativeMarkQuarter: TLabel;
    LabelMoveSpeedToMark: TLabel;
    LabelTurnSpeedToMark: TLabel;
    LabelRadPerSec: TLabel;
    LabelMetersPerSec: TLabel;
    EditMoveSpeedToMark: TEdit;
    EditTurnSpeedToMark: TEdit;
    CheckBoxTracking: TCheckBox;
    EditTrackingDistance: TEdit;
    Label1: TLabel;
    SpeedButtonTargetPosition: TSpeedButton;
    EditTargetPosition: TEdit;
    LabelTargetPosition: TLabel;
    SpeedButtonPosition: TSpeedButton;
    EditPosition: TEdit;
    Position: TLabel;
    SpeedButtonTrackingOffset: TSpeedButton;
    EditTrackingOffset: TEdit;
    LabelTrackingOffset: TLabel;
    BevelCameraInfo: TBevel;
    BevelButtonsPanel: TBevel;
    procedure ButtonOKClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
    procedure ButtonSetClick(Sender: TObject);
    procedure ButtonGetClick(Sender: TObject);
    procedure ComboBoxPlayerChange(Sender: TObject);
    procedure SpeedButtonTargetPositionClick(Sender: TObject);
    procedure SpeedButtonPositionClick(Sender: TObject);
    procedure SpeedButtonTrackingOffsetClick(Sender: TObject);
    procedure EditRestrictLeftXKeyPress(Sender: TObject; var Key: Char);
    procedure EditElasticAccelTimeKeyPress(Sender: TObject; var Key: Char);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
  private
    FTargetPosition: TAffineVector;
    FPosition: TAffineVector;
    FTrackingOffset: TAffineVector;
    FCameraInfo: PXCameraInfo;
  public
    procedure SetPCameraInfo(Value: PXCameraInfo);
    procedure UpdateData;
    procedure LoadData;
  end;

procedure ReleaseCameraInfoEditForm;
function CameraInfoEditForm: TCameraInfoEditForm;

implementation

uses
  OSWGeometry, FVectorEditor, XTypes, XMisc, XProject;

{$R *.dfm}

var
  vCameraInfoEditForm: TCameraInfoEditForm;

procedure ReleaseCameraInfoEditForm;
begin
  if vCameraInfoEditForm <> nil then
  begin
    vCameraInfoEditForm.Free;
    vCameraInfoEditForm := nil;
  end;
end;

function CameraInfoEditForm: TCameraInfoEditForm;
begin
  if vCameraInfoEditForm = nil then
    vCameraInfoEditForm := TCameraInfoEditForm.Create(nil);
  Result := vCameraInfoEditForm;
end;

procedure TCameraInfoEditForm.SetPCameraInfo(Value: PXCameraInfo);
begin
  FCameraInfo := Value;
  UpdateData;
end;

procedure TCameraInfoEditForm.UpdateData;
var
  I: Integer;
begin
  if FCameraInfo <> nil then
  begin
    EditCameraName.Text := FCameraInfo.Name;
    SetVector(FTargetPosition, FCameraInfo.TargetX, FCameraInfo.TargetY, FCameraInfo.TargetZ);
    EditTargetPosition.Text := VectorAsString(FTargetPosition);
    SetVector(FPosition, FCameraInfo.PosX, FCameraInfo.PosY, FCameraInfo.PosZ);
    EditPosition.Text := VectorAsString(FPosition);
    UpDownFocalLength.Position := Round(FCameraInfo.FocalLength);
    UpDownDepthOfView.Position := Round(FCameraInfo.DepthOfView);
    ComboBoxPlayer.Clear;
    ComboBoxMarkObject.Clear;
    if gProject.Players.Count >= 0 then
    begin
      for I := 0 to gProject.Players.Count - 1 do
        ComboBoxPlayer.Items.Add(gProject.Players.GetPlayer(I).Name);
      ComboBoxPlayer.ItemIndex := ComboBoxPlayer.Items.IndexOf(FCameraInfo.MarkObjectPlayerName);
    end;
    if ComboBoxPlayer.ItemIndex >= 0 then
    begin
      for I := 0 to gProject.Players.GetPlayer(ComboBoxPlayer.ItemIndex).CountOfGameObject - 1 do
        ComboBoxMarkObject.Items.Add(gProject.Players.GetPlayer(ComboBoxPlayer.ItemIndex).GetGameObject(I).CustomName);
      ComboBoxMarkObject.ItemIndex := ComboBoxMarkObject.Items.IndexOf(FCameraInfo.MarkObjectName);
    end;
    EditMoveSpeedToMark.Text := FloatToStr(FCameraInfo.MoveSpeedToMark);
    EditTurnSpeedToMark.Text := FloatToStr(FCameraInfo.TurnSpeedToMark);
    CheckBoxMoveToMarkObject.Checked := FCameraInfo.MoveToMarkObject;
    CheckBoxTurnToMarkObject.Checked := FCameraInfo.TurnToMarkObject;
    CheckBoxAutoRayCast.Checked := FCameraInfo.AutoRayCast;
    CheckBoxTracking.Checked := FCameraInfo.Tracking;
    EditTrackingDistance.Text := FloatToStr(FCameraInfo.TrackingDistance);
    SetVector(FTrackingOffset, FCameraInfo.TrackingOffsetX, FCameraInfo.TrackingOffsetY, FCameraInfo.TrackingOffsetZ);
    EditTrackingOffset.Text := VectorAsString(FTrackingOffset);
    case FCameraInfo.RelativeMarkQuarter of
      rqBack: ComboBoxRelativeMarkQuarter.ItemIndex := 0;
      rqLeft: ComboBoxRelativeMarkQuarter.ItemIndex := 1;
      rqFront: ComboBoxRelativeMarkQuarter.ItemIndex := 2;
      rqRight: ComboBoxRelativeMarkQuarter.ItemIndex := 3;
    end;
  end;
end;

procedure TCameraInfoEditForm.LoadData;
begin
  if FCameraInfo <> nil then
  begin
    FCameraInfo.Name := EditCameraName.Text;
    FCameraInfo.TargetX := FTargetPosition[0];
    FCameraInfo.TargetY := FTargetPosition[1];
    FCameraInfo.TargetZ := FTargetPosition[2];
    FCameraInfo.PosX := FPosition[0];
    FCameraInfo.PosY := FPosition[1];
    FCameraInfo.PosZ := FPosition[2];
    FCameraInfo.FocalLength := UpDownFocalLength.Position;
    FCameraInfo.DepthOfView := UpDownDepthOfView.Position;
    if ComboBoxPlayer.ItemIndex >= 0 then
      FCameraInfo.MarkObjectPlayerName := ComboBoxPlayer.Items[ComboBoxPlayer.ItemIndex];
    if ComboBoxMarkObject.ItemIndex >= 0 then
      FCameraInfo.MarkObjectName := ComboBoxMarkObject.Items[ComboBoxMarkObject.ItemIndex];
    FCameraInfo.MoveSpeedToMark := StrToFloat(EditMoveSpeedToMark.Text);
    FCameraInfo.TurnSpeedToMark := StrToFloat(EditTurnSpeedToMark.Text);
    FCameraInfo.MoveToMarkObject := CheckBoxMoveToMarkObject.Checked;
    FCameraInfo.TurnToMarkObject := CheckBoxTurnToMarkObject.Checked;
    FCameraInfo.AutoRayCast := CheckBoxAutoRayCast.Checked;
    FCameraInfo.Tracking := CheckBoxTracking.Checked;
    FCameraInfo.TrackingDistance := StrToFloat(EditTrackingDistance.Text);
    FCameraInfo.TrackingOffsetX := FTrackingOffset[0];
    FCameraInfo.TrackingOffsetY := FTrackingOffset[1];
    FCameraInfo.TrackingOffsetZ := FTrackingOffset[2];
    case ComboBoxRelativeMarkQuarter.ItemIndex of
      0: FCameraInfo.RelativeMarkQuarter := rqBack;
      1: FCameraInfo.RelativeMarkQuarter := rqLeft;
      2: FCameraInfo.RelativeMarkQuarter := rqFront;
      3: FCameraInfo.RelativeMarkQuarter := rqRight;
    end;
  end;
end;

procedure TCameraInfoEditForm.ButtonOKClick(Sender: TObject);
begin
  LoadData;
  Close;
end;

procedure TCameraInfoEditForm.ButtonCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TCameraInfoEditForm.ButtonSetClick(Sender: TObject);
begin
  LoadData;
  gProject.CameraList.SetCurrentCamera(FCameraInfo);
end;

procedure TCameraInfoEditForm.ButtonGetClick(Sender: TObject);
begin
  gProject.Camera.SetPropertiesToInfo(FCameraInfo);
  UpdateData;
  LoadData;
  gProject.Camera.SetPropertiesFromInfo(FCameraInfo);
end;

procedure TCameraInfoEditForm.ComboBoxPlayerChange(Sender: TObject);
var
  I: Integer;
begin
  if ComboBoxPlayer.ItemIndex >= 0 then
  begin
    ComboBoxMarkObject.Clear;
    for I := 0 to gProject.Players.GetPlayer(ComboBoxPlayer.ItemIndex).CountOfGameObject - 1 do
      ComboBoxMarkObject.Items.Add(gProject.Players.GetPlayer(ComboBoxPlayer.ItemIndex).GetGameObject(I).CustomName);
    ComboBoxMarkObject.ItemIndex := ComboBoxMarkObject.Items.IndexOf(FCameraInfo.MarkObjectName);
  end;
end;

procedure TCameraInfoEditForm.SpeedButtonTargetPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  X := FTargetPosition[0];
  Y := FTargetPosition[1];
  Z := FTargetPosition[2];
  if VectorEditorForm.Execute(X, Y, Z) then
    SetVector(FTargetPosition, X, Y, Z);
  EditTargetPosition.Text := VectorAsString(FTargetPosition);
end;

procedure TCameraInfoEditForm.SpeedButtonPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  X := FPosition[0];
  Y := FPosition[1];
  Z := FPosition[2];
  if VectorEditorForm.Execute(X, Y, Z) then
    SetVector(FPosition, X, Y, Z);
  EditPosition.Text := VectorAsString(FPosition);
end;

procedure TCameraInfoEditForm.SpeedButtonTrackingOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  X := FTrackingOffset[0];
  Y := FTrackingOffset[1];
  Z := FTrackingOffset[2];
  if VectorEditorForm.Execute(X, Y, Z) then
    SetVector(FTrackingOffset, X, Y, Z);
  EditTrackingOffset.Text := VectorAsString(FTrackingOffset);
end;

procedure TCameraInfoEditForm.EditRestrictLeftXKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in ['.', ','] then
    Key := DecimalSeparator
  else if Key in ['A'..'Z', 'a'..'z'] then
    Key := #0;
end;

procedure TCameraInfoEditForm.EditElasticAccelTimeKeyPress(Sender: TObject; var Key: Char);
begin
  case Key of
    '.', ',', 'A'..'Z', 'a'..'z': Key := #0;
  end;
end;

procedure TCameraInfoEditForm.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
var
  IntValue: Integer;
  FloatValue: Single;
begin
  if (ActiveControl <> nil) and (ActiveControl is TEdit) and (ActiveControl.Tag = 100) then
    if TryStrToInt(TEdit(ActiveControl).Text, IntValue) then
    begin
      if WheelDelta > 0 then
        Inc(IntValue, 10)
      else
        Dec(IntValue, 10);
      TEdit(ActiveControl).Text := IntToStr(IntValue);
    end
    else if TryStrToFloat(TEdit(ActiveControl).Text, FloatValue) then
    begin
      if WheelDelta > 0 then
        FloatValue := FloatValue + 0.1
      else
        FloatValue := FloatValue - 0.1;
      TEdit(ActiveControl).Text := FloatToStr(FloatValue);
    end;
end;

initialization

finalization
  ReleaseCameraInfoEditForm;

end.

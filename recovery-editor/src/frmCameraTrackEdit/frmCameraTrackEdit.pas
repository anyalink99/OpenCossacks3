unit frmCameraTrackEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XTypes, XCameraTrack;

type
  TCameraTrackEditForm = class(TForm)
    ListBoxCameraTrackPoints: TListBox;
    ButtonAdd: TButton;
    ButtonDelete: TButton;
    ButtonIncert: TButton;
    ButtonClear: TButton;
    LabelMovementMode: TLabel;
    ComboBoxMovementMode: TComboBox;
    ButtonEdit: TButton;
    ButtonView: TButton;
    LabelName: TLabel;
    EditName: TEdit;
    EditAccelerationFactor: TEdit;
    LabelAccelerationFactor: TLabel;
    LabelSmoothMoveStepInterval: TLabel;
    EditSmoothMoveStepInterval: TEdit;
    LabelSmoothMoveStep: TLabel;
    EditSmoothMoveStep: TEdit;
    LabelSmoothLocalMoveStepInterval: TLabel;
    EditSmoothLocalMoveStepInterval: TEdit;
    LabelSmoothLocalMoveStep: TLabel;
    EditSmoothLocalMoveStep: TEdit;
    CheckBoxSmooth: TCheckBox;
    EditSmoothStartPoint: TEdit;
    EditSmoothEndPoint: TEdit;
    LabelSmoothEndPoint: TLabel;
    LabelSmoothStartPoint: TLabel;
    UpDownSmoothStartPoint: TUpDown;
    UpDownSmoothEndPoint: TUpDown;
    EditSmoothMoveTime: TEdit;
    LabelSmoothMoveTime: TLabel;
    EditSmoothLocalMoveTime: TEdit;
    Label1: TLabel;
    procedure ComboBoxMovementModeChange(Sender: TObject);
    procedure EditNameChange(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ButtonIncertClick(Sender: TObject);
    procedure ButtonClearClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ListBoxCameraTrackPointsClick(Sender: TObject);
    procedure ButtonViewClick(Sender: TObject);
    procedure ListBoxCameraTrackPointsDblClick(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure EditAccelerationFactorChange(Sender: TObject);
    procedure EditSmoothMoveStepIntervalChange(Sender: TObject);
    procedure EditSmoothMoveStepChange(Sender: TObject);
    procedure EditSmoothLocalMoveStepIntervalChange(Sender: TObject);
    procedure EditSmoothLocalMoveStepChange(Sender: TObject);
    procedure CheckBoxSmoothClick(Sender: TObject);
    procedure EditSmoothStartPointChange(Sender: TObject);
    procedure EditSmoothEndPointChange(Sender: TObject);
    procedure EditSmoothMoveTimeChange(Sender: TObject);
    procedure EditSmoothLocalMoveTimeChange(Sender: TObject);
  private
    FCameraTrack: TXCameraTrack;
    procedure SetCameraTrack(Value: TXCameraTrack);
  public
    procedure UpdateData;
  published
    property CameraTrack: TXCameraTrack read FCameraTrack write SetCameraTrack;
  end;

procedure ReleaseCameraTrackEditForm;
function CameraTrackEditForm: TCameraTrackEditForm;

implementation

uses
  frmCameraTrackPointEdit;

{$R *.dfm}

var
  vCameraTrackEditForm: TCameraTrackEditForm;

procedure ReleaseCameraTrackEditForm;
begin
  if vCameraTrackEditForm <> nil then
  begin
    vCameraTrackEditForm.Free;
    vCameraTrackEditForm := nil;
  end;
end;

function CameraTrackEditForm: TCameraTrackEditForm;
begin
  if vCameraTrackEditForm = nil then
    vCameraTrackEditForm := TCameraTrackEditForm.Create(nil);
  Result := vCameraTrackEditForm;
end;

procedure TCameraTrackEditForm.SetCameraTrack(Value: TXCameraTrack);
begin
  FCameraTrack := Value;
  UpdateData;
end;

procedure TCameraTrackEditForm.UpdateData;
var
  I: Integer;
begin
  if FCameraTrack <> nil then
  begin
    ListBoxCameraTrackPoints.Clear;
    for I := 0 to FCameraTrack.Count - 1 do
      ListBoxCameraTrackPoints.Items.Add(IntToStr(I));
    case FCameraTrack.GetMovementMode of
      mmNone: ComboBoxMovementMode.ItemIndex := 0;
      mmDoTrackOnce: ComboBoxMovementMode.ItemIndex := 1;
      mmDoTrackListLoop: ComboBoxMovementMode.ItemIndex := 2;
      mmDoTrackListBounceForward: ComboBoxMovementMode.ItemIndex := 3;
      mmDoTrackListBounceBackward: ComboBoxMovementMode.ItemIndex := 4;
    end;
    EditName.Text := FCameraTrack.Name;
    EditSmoothMoveStepInterval.Text := IntToStr(FCameraTrack.SmoothMoveStepInterval);
    EditSmoothMoveStep.Text := FloatToStr(FCameraTrack.SmoothMoveStep);
    EditSmoothLocalMoveStepInterval.Text := IntToStr(FCameraTrack.SmoothLocalMoveStepInterval);
    EditSmoothLocalMoveStep.Text := FloatToStr(FCameraTrack.SmoothLocalMoveStep);
    CheckBoxSmooth.Checked := FCameraTrack.Smooth;
    UpDownSmoothStartPoint.Position := FCameraTrack.SmoothStartPoint;
    UpDownSmoothStartPoint.Min := 0;
    UpDownSmoothStartPoint.Max := FCameraTrack.Count - 1;
    UpDownSmoothEndPoint.Position := FCameraTrack.SmoothEndPoint;
    UpDownSmoothEndPoint.Min := 0;
    UpDownSmoothEndPoint.Max := FCameraTrack.Count - 1;
    EditAccelerationFactor.Text := FloatToStr(FCameraTrack.AccelerationFactor);
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.ComboBoxMovementModeChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
    case ComboBoxMovementMode.ItemIndex of
      0: FCameraTrack.SetMovementMode(mmNone);
      1: FCameraTrack.SetMovementMode(mmDoTrackOnce);
      2: FCameraTrack.SetMovementMode(mmDoTrackListLoop);
      3: FCameraTrack.SetMovementMode(mmDoTrackListBounceForward);
      4: FCameraTrack.SetMovementMode(mmDoTrackListBounceBackward);
    end;
end;

procedure TCameraTrackEditForm.EditNameChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
    FCameraTrack.Name := EditName.Text;
end;

procedure TCameraTrackEditForm.ButtonAddClick(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    CameraTrackPointEdit.CameraTrackPoint := FCameraTrack.Add;
    UpdateData;
    if FCameraTrack.Owner <> nil then
      CameraTrackPointEdit.CurrentCamera := FCameraTrack.Owner.Camera;
    CameraTrackPointEdit.Show;
  end;
end;

procedure TCameraTrackEditForm.ButtonDeleteClick(Sender: TObject);
begin
  if (FCameraTrack <> nil) and (ListBoxCameraTrackPoints.ItemIndex >= 0) then
  begin
    FCameraTrack.Delete(ListBoxCameraTrackPoints.ItemIndex);
    ListBoxCameraTrackPoints.DeleteSelected;
    UpdateData;
  end;
end;

procedure TCameraTrackEditForm.ButtonIncertClick(Sender: TObject);
begin
  if (FCameraTrack <> nil) and (ListBoxCameraTrackPoints.ItemIndex >= 0) then
  begin
    CameraTrackPointEdit.CameraTrackPoint := FCameraTrack.Insert(ListBoxCameraTrackPoints.ItemIndex);
    UpdateData;
    if FCameraTrack.Owner <> nil then
      CameraTrackPointEdit.CurrentCamera := FCameraTrack.Owner.Camera;
    CameraTrackPointEdit.Show;
  end;
end;

procedure TCameraTrackEditForm.ButtonClearClick(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    FCameraTrack.Clear;
    UpdateData;
  end;
end;

procedure TCameraTrackEditForm.ButtonEditClick(Sender: TObject);
begin
  if (FCameraTrack <> nil) and (ListBoxCameraTrackPoints.ItemIndex >= 0) then
  begin
    CameraTrackPointEdit.CameraTrackPoint := FCameraTrack.GetTrackPoint(ListBoxCameraTrackPoints.ItemIndex);
    if FCameraTrack.Owner <> nil then
      CameraTrackPointEdit.CurrentCamera := FCameraTrack.Owner.Camera;
    CameraTrackPointEdit.Show;
  end;
end;

procedure TCameraTrackEditForm.ListBoxCameraTrackPointsClick(Sender: TObject);
begin
  ButtonViewClick(Sender);
end;

procedure TCameraTrackEditForm.ButtonViewClick(Sender: TObject);
begin
  if (FCameraTrack <> nil) and (ListBoxCameraTrackPoints.ItemIndex >= 0) then
  begin
    FCameraTrack.JumpCameraToTrackPoint(ListBoxCameraTrackPoints.ItemIndex);
    FCameraTrack.CurrentTrackPointIndex := ListBoxCameraTrackPoints.ItemIndex;
  end;
end;

procedure TCameraTrackEditForm.ListBoxCameraTrackPointsDblClick(Sender: TObject);
begin
  ButtonEditClick(Sender);
end;

procedure TCameraTrackEditForm.FormHide(Sender: TObject);
begin
  CameraTrackPointEdit.Hide;
end;

procedure TCameraTrackEditForm.EditAccelerationFactorChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    FCameraTrack.AccelerationFactor := StrToFloatDef(EditAccelerationFactor.Text, 0.5);
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothMoveStepIntervalChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    FCameraTrack.SmoothMoveStepInterval := StrToIntDef(EditSmoothMoveStepInterval.Text, 100);
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothMoveStepChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    FCameraTrack.SmoothMoveStep := StrToFloatDef(EditSmoothMoveStep.Text, 1);
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothLocalMoveStepIntervalChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    FCameraTrack.SmoothLocalMoveStepInterval := StrToIntDef(EditSmoothLocalMoveStepInterval.Text, 100);
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothLocalMoveStepChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    FCameraTrack.SmoothLocalMoveStep := StrToFloatDef(EditSmoothLocalMoveStep.Text, 1);
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.CheckBoxSmoothClick(Sender: TObject);
begin
  if FCameraTrack <> nil then
    FCameraTrack.Smooth := CheckBoxSmooth.Checked;
end;

procedure TCameraTrackEditForm.EditSmoothStartPointChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    FCameraTrack.FirstIndex := UpDownSmoothStartPoint.Position;
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothEndPointChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    FCameraTrack.LastIndex := UpDownSmoothEndPoint.Position;
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FCameraTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothMoveTimeChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    FCameraTrack.SmoothMoveTime := StrToFloatDef(EditSmoothMoveTime.Text, 1);
    EditSmoothMoveStep.OnChange := nil;
    EditSmoothMoveStep.Text := FloatToStr(Round(FCameraTrack.SmoothMoveStep * 1000) / 1000);
    EditSmoothMoveStep.OnChange := EditSmoothMoveStepChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothLocalMoveTimeChange(Sender: TObject);
begin
  if FCameraTrack <> nil then
  begin
    FCameraTrack.SmoothLocalMoveTime := StrToFloatDef(EditSmoothLocalMoveTime.Text, 1);
    EditSmoothLocalMoveStep.OnChange := nil;
    EditSmoothLocalMoveStep.Text := FloatToStr(Round(FCameraTrack.SmoothLocalMoveStep * 1000) / 1000);
    EditSmoothLocalMoveStep.OnChange := EditSmoothLocalMoveStepChange;
  end;
end;

initialization

finalization
  ReleaseCameraTrackEditForm;

end.

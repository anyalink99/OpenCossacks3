unit frmTrackPointEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XTrackPoint;

type
  TTrackPointEditForm = class(TForm)
    LabelMoveStepInterval: TLabel;
    EditMoveStepInterval: TEdit;
    LabelMoveStep: TLabel;
    EditMoveStep: TEdit;
    LabelTurnStepInterval: TLabel;
    EditTurnStepInterval: TEdit;
    LabelTurnStep: TLabel;
    EditTurnStep: TEdit;
    LabelAnimationNameMove: TLabel;
    EditAnimationNameMove: TEdit;
    LabelAnimationNameStand: TLabel;
    EditAnimationNameStand: TEdit;
    CheckBoxUseAnimationCycles: TCheckBox;
    LabelCurrentAnimation: TLabel;
    EditCurrentAnimation: TEdit;
    ComboBoxMovementMode: TComboBox;
    LabelCurrentPointIndex: TLabel;
    EditCurrentPointIndex: TEdit;
    EditEpsilonDistance: TEdit;
    LabelEpsilonDistance: TLabel;
    EditEpsilonAngle: TEdit;
    LabelEpsilonAngle: TLabel;
    ListBoxPoints: TListBox;
    ButtonAdd: TButton;
    ButtonInsert: TButton;
    ButtonDelete: TButton;
    ButtonClear: TButton;
    LabelMovementMode: TLabel;
    CheckBoxVisible: TCheckBox;
    EditExtPoint: TEdit;
    CheckBoxUseExtPoint: TCheckBox;
    ButtonAddCurr: TButton;
    ButtonInsCurr: TButton;
    procedure EditMoveStepIntervalChange(Sender: TObject);
    procedure EditMoveStepChange(Sender: TObject);
    procedure EditTurnStepIntervalChange(Sender: TObject);
    procedure EditTurnStepChange(Sender: TObject);
    procedure EditAnimationNameMoveChange(Sender: TObject);
    procedure EditAnimationNameStandChange(Sender: TObject);
    procedure CheckBoxUseAnimationCyclesClick(Sender: TObject);
    procedure ComboBoxMovementModeChange(Sender: TObject);
    procedure EditCurrentPointIndexChange(Sender: TObject);
    procedure EditEpsilonDistanceChange(Sender: TObject);
    procedure EditEpsilonAngleChange(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonInsertClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ButtonClearClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure EditExtPointChange(Sender: TObject);
    procedure CheckBoxUseExtPointClick(Sender: TObject);
    procedure ButtonAddCurrClick(Sender: TObject);
    procedure ButtonInsCurrClick(Sender: TObject);
  private
    FTrackPoint: TXTrackPoint;
    FUpdating: Boolean;
    procedure SetTrackPoint(Value: TXTrackPoint);
    procedure UpdateData;
  public
    property TrackPoint: TXTrackPoint read FTrackPoint write SetTrackPoint;
  end;

var
  vTrackPointEditForm: TTrackPointEditForm;

function TrackPointEditForm: TTrackPointEditForm;
procedure ReleaseTrackPointEditForm;

implementation

uses
  XTypes, XMisc, OSWVectorTypes, OSWGeometry, FVectorEditor, OSWScene;

{$R *.dfm}

procedure ReleaseTrackPointEditForm;
begin
  if Assigned(vTrackPointEditForm) then
  begin
    vTrackPointEditForm.Free;
    vTrackPointEditForm := nil;
  end;
end;

function TrackPointEditForm: TTrackPointEditForm;
begin
  if not Assigned(vTrackPointEditForm) then
    vTrackPointEditForm := TTrackPointEditForm.Create(nil);
  Result := vTrackPointEditForm;
end;

procedure TTrackPointEditForm.SetTrackPoint(Value: TXTrackPoint);
var
  Mode: TXMovementMode;
begin
  ComboBoxMovementMode.Clear;
  for Mode := Low(TXMovementMode) to High(TXMovementMode) do
    ComboBoxMovementMode.AddItem(cMovementMode[Mode], nil);
  FTrackPoint := Value;
  UpdateData;
end;

procedure TTrackPointEditForm.UpdateData;
var
  I: Integer;
begin
  FUpdating := True;
  if Assigned(FTrackPoint) then
  begin
    EditMoveStepInterval.Text := IntToStr(FTrackPoint.MoveStepInterval);
    EditMoveStep.Text := FloatToStr(FTrackPoint.MoveStep);
    EditTurnStepInterval.Text := IntToStr(FTrackPoint.TurnStepInterval);
    EditTurnStep.Text := FloatToStr(FTrackPoint.TurnStep);
    EditAnimationNameMove.Text := FTrackPoint.AnimationNameMove;
    EditAnimationNameStand.Text := FTrackPoint.AnimationNameStand;
    CheckBoxUseAnimationCycles.Checked := tpoUseAnimationCycles in FTrackPoint.Options;
    ComboBoxMovementMode.ItemIndex := Ord(FTrackPoint.MovementMode);
    EditCurrentAnimation.Text := FTrackPoint.CurrentAnimation;
    EditCurrentPointIndex.Text := IntToStr(FTrackPoint.CurrentPointIndex);
    EditEpsilonDistance.Text := FloatToStr(FTrackPoint.EpsilonDistance);
    EditEpsilonAngle.Text := FloatToStr(FTrackPoint.EpsilonAngle);
    ListBoxPoints.Items.Clear;
    for I := 0 to FTrackPoint.PointCount - 1 do
      ListBoxPoints.Items.Add(VectorAsString(FTrackPoint.PointsInfo[I].Position));
    CheckBoxVisible.Checked := FTrackPoint.Visible;
    CheckBoxUseExtPoint.Checked := FTrackPoint.EXTPointEnabled;
    EditExtPoint.Text := VectorAsString(FTrackPoint.EXTPoint);
  end;
  FUpdating := False;
end;

procedure TTrackPointEditForm.EditMoveStepIntervalChange(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
    FTrackPoint.MoveStepInterval := StrToIntDef(EditMoveStepInterval.Text, 1000);
end;

procedure TTrackPointEditForm.EditMoveStepChange(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
    FTrackPoint.MoveStep := StrToFloatDef(EditMoveStep.Text, 1);
end;

procedure TTrackPointEditForm.EditTurnStepIntervalChange(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
    FTrackPoint.TurnStepInterval := StrToIntDef(EditTurnStepInterval.Text, 1000);
end;

procedure TTrackPointEditForm.EditTurnStepChange(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
    FTrackPoint.TurnStep := StrToFloatDef(EditTurnStep.Text, 10);
end;

procedure TTrackPointEditForm.EditAnimationNameMoveChange(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
    FTrackPoint.AnimationNameMove := EditAnimationNameMove.Text;
end;

procedure TTrackPointEditForm.EditAnimationNameStandChange(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
  begin
    FTrackPoint.AnimationNameStand := EditAnimationNameStand.Text;
    UpdateData;
  end;
end;

procedure TTrackPointEditForm.CheckBoxUseAnimationCyclesClick(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
    if CheckBoxUseAnimationCycles.Checked then
      FTrackPoint.Options := FTrackPoint.Options + [tpoUseAnimationCycles]
    else
      FTrackPoint.Options := FTrackPoint.Options - [tpoUseAnimationCycles];
end;

procedure TTrackPointEditForm.ComboBoxMovementModeChange(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
  begin
    FTrackPoint.MovementMode := TXMovementMode(ComboBoxMovementMode.ItemIndex);
    UpdateData;
  end;
end;

procedure TTrackPointEditForm.EditCurrentPointIndexChange(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
    FTrackPoint.CurrentPointIndex := StrToInt(EditCurrentPointIndex.Text);
end;

procedure TTrackPointEditForm.EditEpsilonDistanceChange(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
    FTrackPoint.EpsilonDistance := StrToFloat(EditEpsilonDistance.Text);
end;

procedure TTrackPointEditForm.EditEpsilonAngleChange(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
    FTrackPoint.EpsilonAngle := StrToFloat(EditEpsilonAngle.Text);
end;

procedure TTrackPointEditForm.ButtonAddClick(Sender: TObject);
var
  Position: TAffineVector;
begin
  if Assigned(FTrackPoint) then
  begin
    Position := NullVector;
    if VectorEditorForm.Execute(Position[0], Position[1], Position[2]) then
    begin
      FTrackPoint.AddPoint(Position);
      UpdateData;
    end;
  end;
end;

procedure TTrackPointEditForm.ButtonAddCurrClick(Sender: TObject);
var
  Position: TAffineVector;
begin
  if Assigned(FTrackPoint) then
  begin
    Position := TOSWBaseSceneObject(FTrackPoint.F8).LocalToAbsolute(NullVector);
    Position[1] := 0;
    FTrackPoint.AddPoint(Position);
    UpdateData;
  end;
end;

procedure TTrackPointEditForm.ButtonInsertClick(Sender: TObject);
var
  Position: TAffineVector;
begin
  if Assigned(FTrackPoint) and (ListBoxPoints.ItemIndex >= 0) then
  begin
    Position := NullVector;
    if VectorEditorForm.Execute(Position[0], Position[1], Position[2]) then
    begin
      FTrackPoint.InsertPoint(ListBoxPoints.ItemIndex, Position);
      UpdateData;
    end;
  end;
end;

procedure TTrackPointEditForm.ButtonInsCurrClick(Sender: TObject);
var
  Position: TAffineVector;
begin
  if Assigned(FTrackPoint) and (ListBoxPoints.ItemIndex >= 0) then
  begin
    Position := TOSWBaseSceneObject(FTrackPoint.F8).LocalToAbsolute(NullVector);
    Position[1] := 0;
    FTrackPoint.InsertPoint(ListBoxPoints.ItemIndex, Position);
    UpdateData;
  end;
end;

procedure TTrackPointEditForm.ButtonDeleteClick(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
  begin
    if ListBoxPoints.ItemIndex >= 0 then
    begin
      FTrackPoint.DeletePoint(ListBoxPoints.ItemIndex);
      UpdateData;
    end;
  end;
end;

procedure TTrackPointEditForm.ButtonClearClick(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
  begin
    FTrackPoint.ClearPoints;
    UpdateData;
  end;
end;

procedure TTrackPointEditForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
  begin
    if not FUpdating then
    begin
      FTrackPoint.Visible := CheckBoxVisible.Checked;
      UpdateData;
    end;
  end;
end;

procedure TTrackPointEditForm.EditExtPointChange(Sender: TObject);
var
  Position: TAffineVector;
begin
  if Assigned(FTrackPoint) and not FUpdating then
  begin
    Position := FTrackPoint.EXTPoint;
    if VectorEditorForm.Execute(Position[0], Position[1], Position[2]) then
    begin
      FTrackPoint.EXTPoint := Position;
      UpdateData;
    end;
  end;
end;

procedure TTrackPointEditForm.CheckBoxUseExtPointClick(Sender: TObject);
begin
  if Assigned(FTrackPoint) then
  begin
    if not FUpdating then
      FTrackPoint.EXTPointEnabled := CheckBoxUseExtPoint.Checked;
  end;
end;

initialization

finalization
  ReleaseTrackPointEditForm;

end.

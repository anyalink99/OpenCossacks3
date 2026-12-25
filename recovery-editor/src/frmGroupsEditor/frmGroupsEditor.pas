unit frmGroupsEditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Buttons,
    Menus,
  XPlayer, XGroup;

type
  TFormGroups = class(TForm)
    LabelPlayer: TLabel;
    ComboBoxPlayers: TComboBox;
    LabelGroups: TLabel;
    ListBoxGroups: TListBox;
    ButtonAddGroup: TButton;
    ButtonRemoveGroup: TButton;
    LabelGameObjectOfGroup: TLabel;
    ListBoxGameObjectsOfGroup: TListBox;
    ButtonSelectObjectsOfGroup: TButton;
    ButtonShowObjectsOfGroup: TButton;
    LabelGameObjectsOfPlayer: TLabel;
    ListBoxGameObjectsOfPlayer: TListBox;
    ButtonExclude: TButton;
    ButtonInclude: TButton;
    LabelName: TLabel;
    EditName: TEdit;
    ButtonStateMachine: TButton;
    LabelPriority: TLabel;
    EditPriority: TEdit;
    DeltaTime: TLabel;
    EditDeltaTime: TEdit;
    CheckBoxEnabled: TCheckBox;
    EditStateTargetObject: TEdit;
    LabelStateTargetObject: TLabel;
    SpeedButtonStateTargetObject: TSpeedButton;
    LabelStateTargetPosition: TLabel;
    EditStateTargetPosition: TEdit;
    SpeedButtonStateTargetPosition: TSpeedButton;
    CheckBoxStateTemporary: TCheckBox;
    SelectObjectsOfPlayer: TButton;
    ButtonShowObjectsOfPlayer: TButton;
    ComboBoxCurrentState: TComboBox;
    LabelInterval: TLabel;
    EditInterval: TEdit;
    EditOffsetX: TEdit;
    EditOffsetY: TEdit;
    EditAngle: TEdit;
    LabelMinX: TLabel;
    LabelMinY: TLabel;
    LabelOffsetX: TLabel;
    LabelOffsetY: TLabel;
    LabelAngle: TLabel;
    EditMinX: TEdit;
    EditMinY: TEdit;
    ButtonApply: TButton;
    CheckBoxDesignTime: TCheckBox;
    LabelObjectsDirection: TLabel;
    EditObjectsDirection: TEdit;
    ButtonObjectsDirection: TButton;
    LabelPosition: TLabel;
    EditPosition: TEdit;
    ButtonPosition: TButton;
    LabelDirection: TLabel;
    EditDirection: TEdit;
    ButtonDirection: TButton;
    CheckBoxRandomOffset: TCheckBox;
    ComboBoxMovementMode: TComboBox;
    GameObjectsGrid: TButton;
    CheckBoxNearestPoint: TCheckBox;
    CheckBoxPermitWidthReflection: TCheckBox;
    CheckBoxPermitHeightReflection: TCheckBox;
    CheckBoxNeedDefragmentation: TCheckBox;
    EditCollisionPriority: TEdit;
    UpDownCollisionPriority: TUpDown;
    Label1: TLabel;
    CheckBoxUseArrowAngle: TCheckBox;
    CheckBoxMakeCollectingPoints: TCheckBox;
    CheckBoxSmoothPointsStart: TCheckBox;
    CheckBoxSmoothPointsEnd: TCheckBox;
    EditStretchFactor: TEdit;
    LabelStretchFactor: TLabel;
    LabelGroupTag: TLabel;
    EditGroupTag: TEdit;
    CheckBoxCircular: TCheckBox;
    LabelGroupStringTag: TLabel;
    EditGroupStringTag: TEdit;
    ButtonStateRun: TButton;
    CheckBoxGroupShowTrackPoint: TCheckBox;
    LabelTagControl: TLabel;
    EditTagControl: TEdit;
    ButtonCollisionMask: TButton;
    procedure ButtonExcludeClick(Sender: TObject);
    procedure ComboBoxPlayersChange(Sender: TObject);
    procedure ListBoxGroupsClick(Sender: TObject);
    procedure ButtonAddGroupClick(Sender: TObject);
    procedure ButtonRemoveGroupClick(Sender: TObject);
    procedure ButtonSelectObjectsOfGroupClick(Sender: TObject);
    procedure ButtonShowObjectsOfGroupClick(Sender: TObject);
    procedure ButtonIncludeClick(Sender: TObject);
    procedure SelectObjectsOfPlayerClick(Sender: TObject);
    procedure ButtonShowObjectsOfPlayerClick(Sender: TObject);
    procedure EditNameChange(Sender: TObject);
    procedure ButtonStateMachineClick(Sender: TObject);
    procedure CheckBoxEnabledClick(Sender: TObject);
    procedure EditPriorityChange(Sender: TObject);
    procedure EditDeltaTimeChange(Sender: TObject);
    procedure SpeedButtonStateTargetObjectClick(Sender: TObject);
    procedure SpeedButtonStateTargetPositionClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ComboBoxCurrentStateChange(Sender: TObject);
    procedure EditIntervalChange(Sender: TObject);
    procedure EditAngleChange(Sender: TObject);
    procedure EditMinXChange(Sender: TObject);
    procedure EditMinYChange(Sender: TObject);
    procedure EditOffsetXChange(Sender: TObject);
    procedure EditOffsetYChange(Sender: TObject);
    procedure ButtonApplyClick(Sender: TObject);
    procedure CheckBoxDesignTimeClick(Sender: TObject);
    procedure ButtonObjectsDirectionClick(Sender: TObject);
    procedure ButtonPositionClick(Sender: TObject);
    procedure ButtonDirectionClick(Sender: TObject);
    procedure CheckBoxRandomOffsetClick(Sender: TObject);
    procedure ComboBoxMovementModeChange(Sender: TObject);
    procedure GameObjectsGridClick(Sender: TObject);
    procedure CheckBoxNearestPointClick(Sender: TObject);
    procedure CheckBoxPermitWidthReflectionClick(Sender: TObject);
    procedure CheckBoxPermitHeightReflectionClick(Sender: TObject);
    procedure CheckBoxNeedDefragmentationClick(Sender: TObject);
    procedure EditCollisionPriorityChange(Sender: TObject);
    procedure CheckBoxSmoothPointsStartClick(Sender: TObject);
    procedure CheckBoxUseArrowAngleClick(Sender: TObject);
    procedure CheckBoxMakeCollectingPointsClick(Sender: TObject);
    procedure CheckBoxSmoothPointsEndClick(Sender: TObject);
    procedure EditStretchFactorChange(Sender: TObject);
    procedure EditGroupTagChange(Sender: TObject);
    procedure CheckBoxCircularClick(Sender: TObject);
    procedure EditGroupStringTagChange(Sender: TObject);
    procedure ButtonStateRunClick(Sender: TObject);
    procedure ButtonStateMachineMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure CheckBoxGroupShowTrackPointClick(Sender: TObject);
    procedure EditTagControlChange(Sender: TObject);
    procedure ButtonCollisionMaskClick(Sender: TObject);
  private
    FPlayers: TXPlayers;
    FSelectedObjectsOfGroup: TList;
    FSelectedObjectsOfPlayer: TList;
    FObjectsOfPlayer: TList;
    procedure SetPlayers(Value: TXPlayers);
    function GetSelectedPlayer: TXPlayer;
    function GetSelectedGroup: TXGroup;
    procedure SetSelectedGroup(Value: TXGroup);
    function GetSelectedObjectsOfGroup: TList;
    function GetSelectedObjectsOfPlayer: TList;
    procedure PlayerDisable;
    procedure PlayerEnable;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Players: TXPlayers read FPlayers write SetPlayers;
    property SelectedPlayer: TXPlayer read GetSelectedPlayer;
    property SelectedGroup: TXGroup read GetSelectedGroup write SetSelectedGroup;
    property SelectedObjectsOfGroup: TList read GetSelectedObjectsOfGroup;
    property SelectedObjectsOfPlayer: TList read GetSelectedObjectsOfPlayer;
  end;

procedure ReleaseFormGroups;
function FormGroups: TFormGroups;

implementation

uses
  OSWVectorTypes, OSWMisc, OSWScene, XTypes, XMisc, XProject, XManager, XPicked, XViewer, XCamera, XGameObject,
    XTrackPoint,
  XStateMachine, frmTools, frmAIXEditor, frmAIXVarsEditor, frmObjectManagerEdit, FVectorEditor, frmGameObjectsGrid,
  frmCollisionMask;

{$R *.dfm}

var
  vFormGroups: TFormGroups = nil;

procedure ReleaseFormGroups;
begin
  if vFormGroups <> nil then
  begin
    vFormGroups.Free;
    vFormGroups := nil;
  end;
end;

function FormGroups: TFormGroups;
begin
  if vFormGroups = nil then
    vFormGroups := TFormGroups.Create(nil);
  Result := vFormGroups;
end;

procedure TFormGroups.SetPlayers(Value: TXPlayers);
begin
  PlayerDisable;
  FPlayers := Value;
  FSelectedObjectsOfGroup.Clear;
  FSelectedObjectsOfPlayer.Clear;
  FObjectsOfPlayer.Clear;
  ComboBoxPlayers.Clear;
  ComboBoxPlayers.Enabled := False;
  ListBoxGroups.Clear;
  ListBoxGroups.Enabled := False;
  ButtonAddGroup.Enabled := False;
  ButtonRemoveGroup.Enabled := False;
  ListBoxGameObjectsOfGroup.Clear;
  ListBoxGameObjectsOfGroup.Enabled := False;
  ButtonSelectObjectsOfGroup.Enabled := False;
  ButtonShowObjectsOfGroup.Enabled := False;
  ButtonInclude.Enabled := False;
  ButtonExclude.Enabled := False;
  ListBoxGameObjectsOfPlayer.Clear;
  ListBoxGameObjectsOfPlayer.Enabled := False;
  SelectObjectsOfPlayer.Enabled := False;
  ButtonShowObjectsOfPlayer.Enabled := False;
  EditName.Enabled := False;
  ButtonStateMachine.Enabled := False;
  ButtonStateRun.Enabled := False;
  ComboBoxCurrentState.Clear;
  ComboBoxCurrentState.Enabled := False;
  CheckBoxEnabled.Enabled := False;
  EditPriority.Enabled := False;
  EditInterval.Enabled := False;
  EditDeltaTime.Enabled := False;
  EditStateTargetObject.Enabled := False;
  SpeedButtonStateTargetObject.Enabled := False;
  EditStateTargetPosition.Enabled := False;
  SpeedButtonStateTargetPosition.Enabled := False;
  CheckBoxStateTemporary.Enabled := False;
  EditGroupTag.Enabled := False;
  EditGroupStringTag.Enabled := False;
  EditCollisionPriority.Enabled := False;
  UpDownCollisionPriority.Enabled := False;
  CheckBoxMakeCollectingPoints.Enabled := False;
  CheckBoxSmoothPointsEnd.Enabled := False;
  CheckBoxSmoothPointsStart.Enabled := False;
  CheckBoxUseArrowAngle.Enabled := False;
  EditStretchFactor.Enabled := False;
  CheckBoxCircular.Enabled := False;
  if FPlayers <> nil then
  begin
    FPlayers.SetPlayerSTOStrings(ComboBoxPlayers.Items);
    ComboBoxPlayers.Enabled := True;
  end;
end;

function TFormGroups.GetSelectedPlayer: TXPlayer;
begin
  Result := FPlayers.GetPlayer(ComboBoxPlayers.ItemIndex);
end;

function TFormGroups.GetSelectedGroup: TXGroup;
begin
  Result := nil;
  if (SelectedPlayer <> nil) and (ListBoxGroups.ItemIndex >= 0) and
    (ListBoxGroups.ItemIndex < SelectedPlayer.Groups.Count) then
    Result := SelectedPlayer.Groups.Items[ListBoxGroups.ItemIndex];
end;

procedure TFormGroups.SetSelectedGroup(Value: TXGroup);
begin
  if Value <> nil then
  begin
    ComboBoxPlayers.ItemIndex := TXPlayer(Value.Player).PlayerIndex;
    ComboBoxPlayersChange(Self);
    ListBoxGroups.ItemIndex := Value.Index;
    ListBoxGroupsClick(Self);
  end;
end;

function TFormGroups.GetSelectedObjectsOfGroup: TList;
var
  I: Integer;
begin
  FSelectedObjectsOfGroup.Clear;
  if SelectedGroup <> nil then
    for I := 0 to ListBoxGameObjectsOfGroup.Count - 1 do
      if ListBoxGameObjectsOfGroup.Selected[I] then
        FSelectedObjectsOfGroup.Add(SelectedGroup.GetGameObject(I));
  Result := FSelectedObjectsOfGroup;
end;

function TFormGroups.GetSelectedObjectsOfPlayer: TList;
var
  I: Integer;
begin
  FSelectedObjectsOfPlayer.Clear;
  if (SelectedPlayer <> nil) and (SelectedGroup <> nil) then
    for I := 0 to ListBoxGameObjectsOfPlayer.Count - 1 do
      if ListBoxGameObjectsOfPlayer.Selected[I] then
        FSelectedObjectsOfPlayer.Add(FObjectsOfPlayer[I]);
  Result := FSelectedObjectsOfGroup;
end;

procedure TFormGroups.ButtonExcludeClick(Sender: TObject);
var
  I: Integer;
begin
  if SelectedGroup <> nil then
  begin
    GetSelectedObjectsOfGroup;
    for I := 0 to FSelectedObjectsOfGroup.Count - 1 do
      SelectedGroup.RemoveGameObject(FSelectedObjectsOfGroup.Items[I]);
    FSelectedObjectsOfGroup.Clear;
    ListBoxGameObjectsOfGroup.DeleteSelected;
    ListBoxGameObjectsOfPlayer.Clear;
    for I := 0 to SelectedPlayer.CountOfGameObject - 1 do
      if SelectedPlayer.GameObject[I].Group <> SelectedGroup then
      begin
        ListBoxGameObjectsOfPlayer.Items.Add(SelectedPlayer.GameObject[I].CustomName);
        FObjectsOfPlayer.Add(SelectedPlayer.GameObject[I]);
      end;
  end;
end;

procedure TFormGroups.ComboBoxPlayersChange(Sender: TObject);
var
  I: Integer;
begin
  if SelectedPlayer <> nil then
  begin
    FSelectedObjectsOfGroup.Clear;
    FSelectedObjectsOfPlayer.Clear;
    FObjectsOfPlayer.Clear;
    ComboBoxPlayers.Enabled := True;
    ListBoxGroups.Clear;
    ListBoxGroups.Enabled := True;
    ButtonAddGroup.Enabled := True;
    ButtonRemoveGroup.Enabled := True;
    ListBoxGameObjectsOfGroup.Clear;
    ListBoxGameObjectsOfGroup.Enabled := False;
    ButtonSelectObjectsOfGroup.Enabled := False;
    ButtonShowObjectsOfGroup.Enabled := False;
    ButtonInclude.Enabled := False;
    ButtonExclude.Enabled := False;
    ListBoxGameObjectsOfPlayer.Clear;
    ListBoxGameObjectsOfPlayer.Enabled := False;
    SelectObjectsOfPlayer.Enabled := False;
    ButtonShowObjectsOfPlayer.Enabled := False;
    EditName.Enabled := False;
    ButtonStateMachine.Enabled := False;
    ButtonStateRun.Enabled := False;
    ComboBoxCurrentState.Clear;
    ComboBoxCurrentState.Enabled := False;
    CheckBoxEnabled.Enabled := False;
    EditPriority.Enabled := False;
    EditInterval.Enabled := False;
    EditDeltaTime.Enabled := False;
    EditStateTargetObject.Enabled := False;
    SpeedButtonStateTargetObject.Enabled := False;
    EditStateTargetPosition.Enabled := False;
    SpeedButtonStateTargetPosition.Enabled := False;
    CheckBoxStateTemporary.Enabled := False;
    EditGroupTag.Enabled := False;
    EditGroupStringTag.Enabled := False;
    EditCollisionPriority.Enabled := False;
    UpDownCollisionPriority.Enabled := False;
    CheckBoxMakeCollectingPoints.Enabled := False;
    CheckBoxSmoothPointsEnd.Enabled := False;
    CheckBoxSmoothPointsStart.Enabled := False;
    CheckBoxUseArrowAngle.Enabled := False;
    EditStretchFactor.Enabled := False;
    CheckBoxCircular.Enabled := False;
    for I := 0 to SelectedPlayer.Groups.Count - 1 do
      ListBoxGroups.Items.Add(SelectedPlayer.Groups.Items[I].Name);
  end;
end;

procedure TFormGroups.PlayerDisable;
begin
  LabelAngle.Enabled := False;
  EditAngle.OnChange := nil;
  EditAngle.Text := '';
  EditAngle.OnChange := EditAngleChange;
  EditAngle.Enabled := False;
  LabelMinX.Enabled := False;
  EditMinX.OnChange := nil;
  EditMinX.Text := '';
  EditMinX.OnChange := EditMinXChange;
  EditMinX.Enabled := False;
  LabelMinY.Enabled := False;
  EditMinY.OnChange := nil;
  EditMinY.Text := '';
  EditMinY.OnChange := EditMinYChange;
  EditMinY.Enabled := False;
  LabelOffsetX.Enabled := False;
  EditOffsetX.OnChange := nil;
  EditOffsetX.Text := '';
  EditOffsetX.OnChange := EditOffsetXChange;
  EditOffsetX.Enabled := False;
  LabelOffsetY.Enabled := False;
  EditOffsetY.OnChange := nil;
  EditOffsetY.Text := '';
  EditOffsetY.OnChange := EditOffsetYChange;
  EditOffsetY.Enabled := False;
  LabelTagControl.Enabled := False;
  EditTagControl.OnChange := nil;
  EditTagControl.Text := '';
  EditTagControl.OnChange := EditTagControlChange;
  EditTagControl.Enabled := False;
  CheckBoxDesignTime.OnClick := nil;
  CheckBoxDesignTime.Enabled := False;
  CheckBoxDesignTime.OnClick := CheckBoxDesignTimeClick;
  CheckBoxRandomOffset.OnClick := nil;
  CheckBoxRandomOffset.Enabled := False;
  CheckBoxRandomOffset.OnClick := CheckBoxRandomOffsetClick;
  CheckBoxNearestPoint.OnClick := nil;
  CheckBoxNearestPoint.Enabled := False;
  CheckBoxNearestPoint.OnClick := CheckBoxNearestPointClick;
  CheckBoxPermitWidthReflection.OnClick := nil;
  CheckBoxPermitWidthReflection.Enabled := False;
  CheckBoxPermitWidthReflection.OnClick := CheckBoxPermitWidthReflectionClick;
  CheckBoxPermitHeightReflection.OnClick := nil;
  CheckBoxPermitHeightReflection.Enabled := False;
  CheckBoxPermitHeightReflection.OnClick := CheckBoxPermitHeightReflectionClick;
  CheckBoxNeedDefragmentation.OnClick := nil;
  CheckBoxNeedDefragmentation.Enabled := False;
  CheckBoxNeedDefragmentation.OnClick := CheckBoxNeedDefragmentationClick;
  CheckBoxGroupShowTrackPoint.OnClick := nil;
  CheckBoxGroupShowTrackPoint.Enabled := False;
  CheckBoxGroupShowTrackPoint.OnClick := CheckBoxGroupShowTrackPointClick;
  EditCollisionPriority.OnChange := nil;
  EditCollisionPriority.Enabled := False;
  EditCollisionPriority.OnChange := EditCollisionPriorityChange;
  EditGroupTag.Enabled := False;
  EditGroupStringTag.Enabled := False;
  UpDownCollisionPriority.Enabled := False;
  CheckBoxMakeCollectingPoints.Enabled := False;
  CheckBoxSmoothPointsEnd.Enabled := False;
  CheckBoxSmoothPointsStart.Enabled := False;
  CheckBoxUseArrowAngle.Enabled := False;
  EditStretchFactor.Enabled := False;
  CheckBoxCircular.Enabled := False;
  ButtonApply.Enabled := False;
  ComboBoxMovementMode.OnChange := nil;
  ComboBoxMovementMode.ItemIndex := -1;
  ComboBoxMovementMode.Enabled := False;
  ComboBoxMovementMode.OnChange := ComboBoxMovementModeChange;
  EditPosition.Text := '';
  EditPosition.Enabled := False;
  EditDirection.Text := '';
  EditDirection.Enabled := False;
  EditObjectsDirection.Text := '';
  EditObjectsDirection.Enabled := False;
  EditCollisionPriority.Enabled := False;
  EditCollisionPriority.OnChange := nil;
  EditCollisionPriority.Text := '0';
  EditCollisionPriority.OnChange := EditCollisionPriorityChange;
end;

procedure TFormGroups.PlayerEnable;
var
  I: Integer;
begin
  LabelAngle.Enabled := True;
  EditAngle.Enabled := True;
  TXFrmTools.SetValue(EditAngle, SelectedGroup.Angle, '%0.4f');
  LabelMinX.Enabled := True;
  EditMinX.Enabled := True;
  TXFrmTools.SetValue(EditMinX, SelectedGroup.MinX, '%0.4f');
  LabelMinY.Enabled := True;
  EditMinY.Enabled := True;
  TXFrmTools.SetValue(EditMinY, SelectedGroup.MinY, '%0.4f');
  LabelOffsetX.Enabled := True;
  EditOffsetX.Enabled := True;
  TXFrmTools.SetValue(EditOffsetX, SelectedGroup.OffsetX, '%0.4f');
  LabelOffsetY.Enabled := True;
  EditOffsetY.Enabled := True;
  TXFrmTools.SetValue(EditOffsetY, SelectedGroup.OffsetY, '%0.4f');
  LabelTagControl.Enabled := True;
  EditTagControl.Enabled := True;
  TXFrmTools.SetValue(EditTagControl, SelectedGroup.TagControl);
  CheckBoxDesignTime.Enabled := True;
  TXFrmTools.SetValue(CheckBoxDesignTime, SelectedGroup.DesignTime);
  CheckBoxRandomOffset.Enabled := True;
  TXFrmTools.SetValue(CheckBoxRandomOffset, SelectedGroup.RandomOffset);
  CheckBoxNearestPoint.Enabled := True;
  TXFrmTools.SetValue(CheckBoxNearestPoint, SelectedGroup.NearestPoint);
  CheckBoxPermitWidthReflection.Enabled := True;
  TXFrmTools.SetValue(CheckBoxPermitWidthReflection, SelectedGroup.PermitWidthReflection);
  CheckBoxPermitHeightReflection.Enabled := True;
  TXFrmTools.SetValue(CheckBoxPermitHeightReflection, SelectedGroup.PermitHeightReflection);
  CheckBoxNeedDefragmentation.Enabled := True;
  TXFrmTools.SetValue(CheckBoxNeedDefragmentation, SelectedGroup.GameObjectsGrid.FField0529);
  CheckBoxGroupShowTrackPoint.Enabled := True;
  CheckBoxGroupShowTrackPoint.OnClick := nil;
  CheckBoxGroupShowTrackPoint.Checked := False;
  for I := SelectedGroup.CountGameObjects - 1 downto 0 do
    if TXTrackPoint(SelectedGroup.GameObject[I].TrackPoint).F4 then
    begin
      CheckBoxGroupShowTrackPoint.Checked := True;
      Break;
    end;
  CheckBoxGroupShowTrackPoint.OnClick := CheckBoxGroupShowTrackPointClick;
  CheckBoxMakeCollectingPoints.Enabled := True;
  ComboBoxMovementMode.Enabled := True;
  ComboBoxMovementMode.ItemIndex := Ord(SelectedGroup.MovementMode);
  EditPosition.Enabled := True;
  TXFrmTools.SetValue(EditPosition, VectorAsString(SelectedGroup.TargetPosition));
  EditDirection.Enabled := True;
  TXFrmTools.SetValue(EditDirection, VectorAsString(SelectedGroup.TargetDirection));
  EditObjectsDirection.Enabled := True;
  TXFrmTools.SetValue(EditObjectsDirection, VectorAsString(SelectedGroup.GetObjectsDirection));
  EditCollisionPriority.Enabled := True;
  EditCollisionPriority.OnChange := nil;
  UpDownCollisionPriority.Position := SelectedGroup.CollisionInterface.Priority;
  EditCollisionPriority.OnChange := EditCollisionPriorityChange;
  EditGroupTag.Enabled := True;
  TXFrmTools.SetValue(EditGroupTag, SelectedGroup.Tag);
  EditGroupStringTag.Enabled := True;
  TXFrmTools.SetValue(EditGroupStringTag, SelectedGroup.TagString);
  UpDownCollisionPriority.Enabled := True;
  CheckBoxMakeCollectingPoints.Enabled := True;
  CheckBoxSmoothPointsEnd.Enabled := True;
  CheckBoxSmoothPointsStart.Enabled := True;
  CheckBoxUseArrowAngle.Enabled := True;
  EditStretchFactor.Enabled := True;
  CheckBoxCircular.Enabled := True;
  ButtonApply.Enabled := True;
end;

procedure TFormGroups.ListBoxGroupsClick(Sender: TObject);
var
  I: Integer;
begin
  if SelectedGroup <> nil then
  begin
    PlayerEnable;
    ComboBoxCurrentState.OnChange := nil;
    ListBoxGameObjectsOfGroup.Clear;
    ListBoxGameObjectsOfGroup.Enabled := True;
    ButtonSelectObjectsOfGroup.Enabled := True;
    ButtonShowObjectsOfGroup.Enabled := True;
    ButtonInclude.Enabled := True;
    ButtonExclude.Enabled := True;
    ListBoxGameObjectsOfPlayer.Clear;
    ListBoxGameObjectsOfPlayer.Enabled := True;
    SelectObjectsOfPlayer.Enabled := True;
    ButtonShowObjectsOfPlayer.Enabled := True;
    EditName.Enabled := True;
    ButtonStateMachine.Enabled := True;
    ButtonStateRun.Enabled := True;
    ComboBoxCurrentState.Clear;
    ComboBoxCurrentState.Enabled := True;
    CheckBoxEnabled.Enabled := True;
    EditPriority.Enabled := True;
    EditInterval.Enabled := True;
    EditDeltaTime.Enabled := True;
    EditStateTargetObject.Enabled := True;
    SpeedButtonStateTargetObject.Enabled := True;
    EditStateTargetPosition.Enabled := True;
    SpeedButtonStateTargetPosition.Enabled := True;
    CheckBoxStateTemporary.Enabled := True;
    EditGroupTag.Enabled := True;
    EditGroupStringTag.Enabled := True;
    TXFrmTools.SetValue(EditGroupTag, SelectedGroup.Tag);
    TXFrmTools.SetValue(EditGroupStringTag, SelectedGroup.TagString);
    TXFrmTools.SetValue(EditName, SelectedGroup.Name);
    TXFrmTools.SetValue(CheckBoxEnabled, SelectedGroup.Enabled);
    TXFrmTools.SetValue(EditPriority, SelectedGroup.Fpriority);
    TXFrmTools.SetValue(EditInterval, SelectedGroup.Interval);
    TXFrmTools.SetValue(EditDeltaTime, SelectedGroup.DeltaTime, '%0.4f');
    if SelectedGroup.StateTargetObject is TXGameObject then
      TXFrmTools.SetValue(EditStateTargetObject, TXGameObject(SelectedGroup.StateTargetObject).CustomName);
    TXFrmTools.SetValue(EditStateTargetPosition, SelectedGroup.StateTargetPosition.AsString);
    TXFrmTools.SetValue(CheckBoxMakeCollectingPoints, SelectedGroup.MakeCollectingPoints);
    TXFrmTools.SetValue(CheckBoxSmoothPointsEnd, SelectedGroup.SmoothPointsEnd);
    TXFrmTools.SetValue(CheckBoxSmoothPointsStart, SelectedGroup.SmoothPointsStart);
    TXFrmTools.SetValue(CheckBoxUseArrowAngle, SelectedGroup.UseArrowAngle);
    TXFrmTools.SetValue(EditStretchFactor, SelectedGroup.StretchFactor, '%0.4f');
    TXFrmTools.SetValue(CheckBoxCircular, SelectedGroup.Circular);
    FSelectedObjectsOfGroup.Clear;
    FSelectedObjectsOfPlayer.Clear;
    FObjectsOfPlayer.Clear;
    for I := 0 to SelectedGroup.CountGameObjects - 1 do
      ListBoxGameObjectsOfGroup.Items.Add(SelectedGroup.GameObject[I].CustomName);
    for I := 0 to SelectedPlayer.CountOfGameObject - 1 do
      if SelectedPlayer.GameObject[I].Group <> SelectedGroup then
      begin
        ListBoxGameObjectsOfPlayer.Items.Add(SelectedPlayer.GameObject[I].CustomName);
        FObjectsOfPlayer.Add(SelectedPlayer.GameObject[I]);
      end;
    ComboBoxCurrentState.Items.Add(' ');
    for I := 0 to SelectedGroup.StateMachine.StateCount - 1 do
      ComboBoxCurrentState.Items.Add(SelectedGroup.StateMachine.States[I].Name);
    if SelectedGroup.StateMachine.CurrentIndex >= 0 then
      ComboBoxCurrentState.ItemIndex := SelectedGroup.StateMachine.CurrentIndex + 1;
    ComboBoxCurrentState.OnChange := ComboBoxCurrentStateChange;
    EditCollisionPriority.Enabled := True;
    UpDownCollisionPriority.Enabled := True;
    TXFrmTools.SetValue(EditCollisionPriority, SelectedGroup.CollisionInterface.Priority);
  end;
end;

procedure TFormGroups.ButtonAddGroupClick(Sender: TObject);
var
  S: string;
  Group: TXGroup;
begin
  if SelectedPlayer <> nil then
  begin
    S := 'group' + IntToStr(SelectedPlayer.Groups.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      Group := SelectedPlayer.AddNewGroup;
      Group.Name := S;
      ListBoxGroups.Items.Add(Group.Name);
    end;
  end;
end;

procedure TFormGroups.ButtonRemoveGroupClick(Sender: TObject);
var
  I: Integer;
begin
  if SelectedGroup <> nil then
  begin
    for I := ListBoxGroups.Count - 1 downto 0 do
      if ListBoxGroups.Selected[I] then
        SelectedPlayer.Groups.Delete(I);
    ComboBoxPlayersChange(Sender);
    PlayerDisable;
  end;
end;

procedure TFormGroups.ButtonSelectObjectsOfGroupClick(Sender: TObject);
var
  I: Integer;
begin
  GetSelectedObjectsOfGroup;
  TXProject(FPlayers.Project).EditManager.Field164.ClearPickedObjects;
  for I := 0 to FSelectedObjectsOfGroup.Count - 1 do
    TXProject(FPlayers.Project).EditManager.Field164.PickObject(FSelectedObjectsOfGroup.Items[I]);
  TXProject(FPlayers.Project).Viewer.Invalidate;
end;

procedure TFormGroups.ButtonShowObjectsOfGroupClick(Sender: TObject);
var
  GameObject: TXGameObject;
begin
  GetSelectedObjectsOfGroup;
  if FSelectedObjectsOfGroup.Count > 0 then
  begin
    GameObject := FSelectedObjectsOfGroup[0];
    if GameObject <> nil then
    begin
      TXProject(FPlayers.Project).Camera.TargetObject.Position.AsVector := GameObject.Position.AsVector;
      TXProject(FPlayers.Project).Viewer.Invalidate;
    end;
  end;
end;

procedure TFormGroups.ButtonIncludeClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
  begin
    GetSelectedObjectsOfPlayer;
    SelectedGroup.AddGameObjects(FSelectedObjectsOfPlayer);
    ListBoxGroupsClick(Sender);
  end;
end;

procedure TFormGroups.SelectObjectsOfPlayerClick(Sender: TObject);
var
  I: Integer;
begin
  GetSelectedObjectsOfPlayer;
  TXProject(FPlayers.Project).EditManager.Field164.ClearPickedObjects;
  for I := 0 to FSelectedObjectsOfPlayer.Count - 1 do
    TXProject(FPlayers.Project).EditManager.Field164.PickObject(FSelectedObjectsOfPlayer.Items[I]);
  TXProject(FPlayers.Project).Viewer.Invalidate;
end;

procedure TFormGroups.ButtonShowObjectsOfPlayerClick(Sender: TObject);
var
  GameObject: TXGameObject;
begin
  GetSelectedObjectsOfPlayer;
  if FSelectedObjectsOfPlayer.Count > 0 then
  begin
    GameObject := FSelectedObjectsOfPlayer[0];
    if GameObject <> nil then
    begin
      TXProject(FPlayers.Project).Camera.TargetObject.Position.AsVector := GameObject.Position.AsVector;
      TXProject(FPlayers.Project).Viewer.Invalidate;
    end;
  end;
end;

procedure TFormGroups.EditNameChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
  begin
    ListBoxGroups.Items.Strings[ListBoxGroups.ItemIndex] := EditName.Text;
    SelectedGroup.Name := EditName.Text;
  end;
end;

procedure TFormGroups.ButtonStateMachineClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
  begin
    AIXEditor.StateMachine := SelectedGroup.StateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
    AIXEditor.StateMachine := nil;
  end;
end;

procedure TFormGroups.CheckBoxEnabledClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.Enabled := CheckBoxEnabled.Checked;
end;

procedure TFormGroups.EditPriorityChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.Fpriority := StrToIntDef(EditPriority.Text, 0);
end;

procedure TFormGroups.EditIntervalChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.Interval := StrToIntDef(EditInterval.Text, 0);
end;

procedure TFormGroups.EditDeltaTimeChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.DeltaTime := StrToFloatDef(EditDeltaTime.Text, 1);
end;

procedure TFormGroups.SpeedButtonStateTargetObjectClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
  begin
    FrmObjectManager.Players := FPlayers;
    FrmObjectManager.ShowModal;
    if FrmObjectManager.SelectedFirstGameObject <> nil then
    begin
      EditStateTargetObject.Text := FrmObjectManager.SelectedFirstGameObject.CustomName;
      SelectedGroup.StateTargetObject := FrmObjectManager.SelectedFirstGameObject;
    end;
    FrmObjectManager.Players := nil;
  end;
end;

procedure TFormGroups.SpeedButtonStateTargetPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if SelectedGroup <> nil then
  begin
    X := SelectedGroup.StateTargetPosition.X;
    Y := SelectedGroup.StateTargetPosition.Y;
    Z := SelectedGroup.StateTargetPosition.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SelectedGroup.StateTargetPosition.X := X;
      SelectedGroup.StateTargetPosition.Y := Y;
      SelectedGroup.StateTargetPosition.Z := Z;
      EditStateTargetPosition.Text := SelectedGroup.StateTargetPosition.GetAsString;
    end;
  end;
end;

procedure TFormGroups.FormCreate(Sender: TObject);
begin
  if FSelectedObjectsOfGroup = nil then
    FSelectedObjectsOfGroup := TList.Create;
  if FSelectedObjectsOfPlayer = nil then
    FSelectedObjectsOfPlayer := TList.Create;
  if FObjectsOfPlayer = nil then
    FObjectsOfPlayer := TList.Create;
end;

procedure TFormGroups.FormDestroy(Sender: TObject);
begin
  FSelectedObjectsOfGroup.Free;
  FSelectedObjectsOfPlayer.Free;
  FObjectsOfPlayer.Free;
end;

procedure TFormGroups.ComboBoxCurrentStateChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.SwitchToState(ComboBoxCurrentState.Text);
end;

procedure TFormGroups.EditAngleChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.Angle := StrToFloatDef(EditAngle.Text, 0);
end;

procedure TFormGroups.EditMinXChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.MinX := StrToFloatDef(EditMinX.Text, 1);
end;

procedure TFormGroups.EditMinYChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.MinY := StrToFloatDef(EditMinY.Text, 1);
end;

procedure TFormGroups.EditOffsetXChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.OffsetX := StrToFloatDef(EditOffsetX.Text, 0.5);
end;

procedure TFormGroups.EditOffsetYChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.OffsetY := StrToFloatDef(EditOffsetY.Text, 0.5);
end;

procedure TFormGroups.EditTagControlChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.TagControl := StrToIntDef(EditTagControl.Text, 0);
end;

procedure TFormGroups.ButtonApplyClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.Apply;
end;

procedure TFormGroups.CheckBoxDesignTimeClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.DesignTime := CheckBoxDesignTime.Checked;
end;

procedure TFormGroups.ButtonObjectsDirectionClick(Sender: TObject);
var
  V: TAffineVector;
begin
  if SelectedGroup <> nil then
  begin
    V := SelectedGroup.GetObjectsDirection;
    if VectorEditorForm.Execute(V[0], V[1], V[2]) then
    begin
      SelectedGroup.SetObjectsDirection(V);
      EditObjectsDirection.Text := VectorAsString(V);
    end;
  end;
end;

procedure TFormGroups.ButtonPositionClick(Sender: TObject);
var
  V: TAffineVector;
begin
  if SelectedGroup <> nil then
  begin
    V := SelectedGroup.TargetPosition;
    if VectorEditorForm.Execute(V[0], V[1], V[2]) then
    begin
      SelectedGroup.Position := V;
      EditPosition.Text := VectorAsString(V);
    end;
  end;
end;

procedure TFormGroups.ButtonDirectionClick(Sender: TObject);
var
  V: TAffineVector;
begin
  if SelectedGroup <> nil then
  begin
    V := SelectedGroup.TargetDirection;
    if VectorEditorForm.Execute(V[0], V[1], V[2]) then
    begin
      SelectedGroup.TargetDirection := V;
      EditDirection.Text := VectorAsString(V);
    end;
  end;
end;

procedure TFormGroups.CheckBoxRandomOffsetClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.RandomOffset := CheckBoxRandomOffset.Checked;
end;

procedure TFormGroups.ComboBoxMovementModeChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.MovementMode := TXMovementMode(ComboBoxMovementMode.ItemIndex);
end;

procedure TFormGroups.GameObjectsGridClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
  begin
    GameObjectsGridForm.SetGameObjectsGrid(SelectedGroup.GameObjectsGrid);
    GameObjectsGridForm.Show;
  end;
end;

procedure TFormGroups.CheckBoxNearestPointClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.NearestPoint := CheckBoxNearestPoint.Checked;
end;

procedure TFormGroups.CheckBoxPermitWidthReflectionClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.PermitWidthReflection := CheckBoxPermitWidthReflection.Checked;
end;

procedure TFormGroups.CheckBoxPermitHeightReflectionClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.PermitHeightReflection := CheckBoxPermitHeightReflection.Checked;
end;

procedure TFormGroups.CheckBoxNeedDefragmentationClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.GameObjectsGrid.FField0529 := CheckBoxNeedDefragmentation.Checked;
end;

procedure TFormGroups.EditCollisionPriorityChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.CollisionInterface.Priority := UpDownCollisionPriority.Position;
end;

procedure TFormGroups.CheckBoxSmoothPointsStartClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.SmoothPointsStart := CheckBoxSmoothPointsStart.Checked;
end;

procedure TFormGroups.CheckBoxUseArrowAngleClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.UseArrowAngle := CheckBoxUseArrowAngle.Checked;
end;

procedure TFormGroups.CheckBoxMakeCollectingPointsClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.MakeCollectingPoints := CheckBoxMakeCollectingPoints.Checked;
end;

procedure TFormGroups.CheckBoxSmoothPointsEndClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.SmoothPointsEnd := CheckBoxSmoothPointsEnd.Checked;
end;

procedure TFormGroups.EditStretchFactorChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.StretchFactor := StrToFloatDef(EditStretchFactor.Text, 0.8);
end;

procedure TFormGroups.EditGroupTagChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.Tag := StrToIntDef(EditGroupTag.Text, 0);
end;

procedure TFormGroups.CheckBoxCircularClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.Circular := CheckBoxEnabled.Checked;
end;

procedure TFormGroups.EditGroupStringTagChange(Sender: TObject);
begin
  if SelectedGroup <> nil then
    SelectedGroup.TagString := EditGroupStringTag.Text;
end;

procedure TFormGroups.ButtonStateRunClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
  begin
    SelectedGroup.ExecuteState(ComboBoxCurrentState.Text);
    ComboBoxCurrentState.OnChange := nil;
    ComboBoxCurrentState.ItemIndex := SelectedGroup.StateMachine.CurrentIndex + 1;
    ComboBoxCurrentState.OnChange := ComboBoxCurrentStateChange;
  end;
end;

procedure TFormGroups.ButtonStateMachineMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
begin
  if (Button = mbRight) and (SelectedGroup <> nil) then
  begin
    ReleaseAIXVarsEditor;
    AIXVarsEditor.Variables := SelectedGroup.StateMachine.Stack;
    AIXVarsEditor.Caption := AIXVarsEditor.Caption + ' [' + SelectedGroup.Name + ']';
    AIXVarsEditor.Show;
  end;
end;

procedure TFormGroups.CheckBoxGroupShowTrackPointClick(Sender: TObject);
var
  I: Integer;
begin
  if SelectedGroup <> nil then
    for I := 0 to SelectedGroup.CountGameObjects - 1 do
      TXTrackPoint(SelectedGroup.GameObject[I].TrackPoint).F4 := CheckBoxGroupShowTrackPoint.Checked;
end;

constructor TFormGroups.Create(AOwner: TComponent);
var
  Mode: TXMovementMode;
begin
  inherited Create(AOwner);
  ComboBoxMovementMode.Clear;
  for Mode := Low(TXMovementMode) to High(TXMovementMode) do
    ComboBoxMovementMode.AddItem(cMovementMode[Mode], nil);
end;

procedure TFormGroups.ButtonCollisionMaskClick(Sender: TObject);
begin
  if SelectedGroup <> nil then
  begin
    FormCollisionMask.ClassCollisionMask := SelectedGroup.CollisionInterface.Mask;
    FormCollisionMask.ShowModal;
  end;
end;

initialization

finalization
  ReleaseFormGroups;

end.

unit frmScenario;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XScenario;

type
  TFormScenario = class(TForm)
    ListBoxActions: TListBox;
    ButtonAddActionCamera: TButton;
    ButtonRemoveAction: TButton;
    ButtonAddActionCameraTrack: TButton;
    ButtonAddActionGroup: TButton;
    ButtonInsertActionCameraTrack: TButton;
    ButtonInsertActionGroup: TButton;
    ButtonInsertActionCamera: TButton;
    ButtonClearActions: TButton;
    LabelOffsetFrom: TLabel;
    EditOffsetFrom: TEdit;
    LabelOffsetTo: TLabel;
    EditOffsetTo: TEdit;
    LabelOffsetDeltaTime: TLabel;
    EditOffsetDeltaTime: TEdit;
    ButtonOffsetDeltaTime: TButton;
    LabelDeltaTime: TLabel;
    EditDeltaTime: TEdit;
    LabelScenarioStateName: TLabel;
    EditScenarioStateName: TEdit;
    GroupBoxCamera: TGroupBox;
    LabelCameraName: TLabel;
    EditCameraName: TEdit;
    GroupBoxCameraTrack: TGroupBox;
    LabelCameraTrackName: TLabel;
    EditCameraTrackName: TEdit;
    GroupBoxGroup: TGroupBox;
    LabelGroupName: TLabel;
    EditGroupName: TEdit;
    LabelPlayerName: TLabel;
    EditPlayerName: TEdit;
    LabelStateName: TLabel;
    EditSMStateName: TEdit;
    CheckBoxGREnabled: TCheckBox;
    LabelGRStateTargetObjectPlayerName: TLabel;
    EditGRStateTargetObjectPlayerName: TEdit;
    LabelGRStateTargetObjectGroupName: TLabel;
    EditGRStateTargetObjectGroupName: TEdit;
    LabelGRStateTargetObjectCustomName: TLabel;
    EditGRStateTargetObjectCustomName: TEdit;
    MemoSMVariables: TMemo;
    LabelSMVariables: TLabel;
    LabelGRStateTargetPosition: TLabel;
    EditGRStateTargetPosition: TEdit;
    ButtonGRStateTargetPosition: TButton;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonMerge: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonAddAction: TButton;
    CheckBoxCanPlayImmediately: TCheckBox;
    procedure ListBoxActionsClick(Sender: TObject);
    procedure ButtonAddActionCameraClick(Sender: TObject);
    procedure ButtonAddActionCameraTrackClick(Sender: TObject);
    procedure ButtonAddActionGroupClick(Sender: TObject);
    procedure ButtonInsertActionCameraClick(Sender: TObject);
    procedure ButtonInsertActionCameraTrackClick(Sender: TObject);
    procedure ButtonInsertActionGroupClick(Sender: TObject);
    procedure ButtonRemoveActionClick(Sender: TObject);
    procedure ButtonClearActionsClick(Sender: TObject);
    procedure ButtonOffsetDeltaTimeClick(Sender: TObject);
    procedure EditDeltaTimeChange(Sender: TObject);
    procedure EditScenarioStateNameChange(Sender: TObject);
    procedure EditCameraNameChange(Sender: TObject);
    procedure EditCameraTrackNameChange(Sender: TObject);
    procedure EditGroupNameChange(Sender: TObject);
    procedure EditPlayerNameChange(Sender: TObject);
    procedure EditSMStateNameChange(Sender: TObject);
    procedure MemoSMVariablesChange(Sender: TObject);
    procedure EditGRStateTargetObjectPlayerNameChange(Sender: TObject);
    procedure EditGRStateTargetObjectGroupNameChange(Sender: TObject);
    procedure EditGRStateTargetObjectCustomNameChange(Sender: TObject);
    procedure ButtonGRStateTargetPositionClick(Sender: TObject);
    procedure CheckBoxGREnabledClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonMergeClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonAddActionClick(Sender: TObject);
    procedure CheckBoxCanPlayImmediatelyClick(Sender: TObject);
  private
    FScenario: TXScenario;
    procedure ListBoxActionsEnable;
    procedure ListBoxActionsDisable;
    procedure ListBoxActionsRefresh;
    procedure ListBoxActionStringRefresh;
    procedure SetScenario(Value: TXScenario);
    function GetAction: TXAction;
    procedure SetAction(Value: TXAction);
    function GetIsGroupAction: Boolean;
    function GetIsCameraAction: Boolean;
    function GetIsAction: Boolean;
    function GetIsCameraTrackAction: Boolean;
  published
    property Scenario: TXScenario read FScenario write SetScenario;
    property Action: TXAction read GetAction write SetAction;
    property IsGroupAction: Boolean read GetIsGroupAction;
    property IsCameraAction: Boolean read GetIsCameraAction;
    property IsCameraTrackAction: Boolean read GetIsCameraTrackAction;
    property IsAction: Boolean read GetIsAction;
  end;

function FormScenario: TFormScenario;

implementation

uses
  OSWMisc, OSWVectorTypes, FVectorEditor, frmTools;

{$R *.dfm}

var
  vFormScenario: TFormScenario;

function FormScenario: TFormScenario;
begin
  if vFormScenario = nil then
    vFormScenario := TFormScenario.Create(nil);
  Result := vFormScenario;
end;

procedure TFormScenario.ListBoxActionsEnable;
begin
  ListBoxActions.Clear;
  ListBoxActions.Enabled := True;
  ButtonAddActionCamera.Enabled := True;
  ButtonRemoveAction.Enabled := False;
  ButtonAddActionCameraTrack.Enabled := True;
  ButtonAddActionGroup.Enabled := True;
  ButtonInsertActionCameraTrack.Enabled := False;
  ButtonInsertActionGroup.Enabled := False;
  ButtonInsertActionCamera.Enabled := False;
  ButtonClearActions.Enabled := True;
  EditOffsetFrom.Text := '0';
  EditOffsetFrom.Enabled := True;
  EditOffsetTo.Text := '0';
  EditOffsetTo.Enabled := True;
  EditOffsetDeltaTime.Text := '0';
  EditOffsetDeltaTime.Enabled := True;
  ButtonOffsetDeltaTime.Enabled := True;
  EditDeltaTime.Text := '0';
  EditDeltaTime.Enabled := False;
  EditScenarioStateName.Text := '';
  EditScenarioStateName.Enabled := False;
  TXFrmTools.SetValue(CheckBoxCanPlayImmediately, False);
  CheckBoxCanPlayImmediately.Enabled := False;
  GroupBoxCamera.Enabled := False;
  EditCameraName.Text := '';
  GroupBoxCameraTrack.Enabled := False;
  EditCameraTrackName.Text := '';
  GroupBoxGroup.Enabled := False;
  EditGroupName.Text := '';
  EditPlayerName.Text := '';
  EditSMStateName.Text := '';
  CheckBoxGREnabled.Checked := False;
  EditGRStateTargetObjectPlayerName.Text := '';
  EditGRStateTargetObjectGroupName.Text := '';
  EditGRStateTargetObjectCustomName.Text := '';
  MemoSMVariables.Text := '';
  EditGRStateTargetPosition.Text := '';
  ButtonOpen.Enabled := True;
  ButtonSave.Enabled := True;
  ButtonMerge.Enabled := True;
end;

procedure TFormScenario.ListBoxActionsDisable;
begin
  ListBoxActions.Clear;
  ListBoxActions.Enabled := False;
  ButtonAddActionCamera.Enabled := False;
  ButtonRemoveAction.Enabled := False;
  ButtonAddActionCameraTrack.Enabled := False;
  ButtonAddActionGroup.Enabled := False;
  ButtonInsertActionCameraTrack.Enabled := False;
  ButtonInsertActionGroup.Enabled := False;
  ButtonInsertActionCamera.Enabled := False;
  ButtonClearActions.Enabled := False;
  EditOffsetFrom.Text := '0';
  EditOffsetFrom.Enabled := False;
  EditOffsetTo.Text := '0';
  EditOffsetTo.Enabled := False;
  EditOffsetDeltaTime.Text := '0';
  EditOffsetDeltaTime.Enabled := False;
  ButtonOffsetDeltaTime.Enabled := False;
  EditDeltaTime.Text := '0';
  EditDeltaTime.Enabled := False;
  EditScenarioStateName.Text := '';
  EditScenarioStateName.Enabled := False;
  GroupBoxCamera.Enabled := False;
  EditCameraName.Text := '';
  TXFrmTools.SetValue(CheckBoxCanPlayImmediately, False);
  CheckBoxCanPlayImmediately.Enabled := False;
  GroupBoxCameraTrack.Enabled := False;
  EditCameraTrackName.Text := '';
  GroupBoxGroup.Enabled := False;
  EditGroupName.Text := '';
  EditPlayerName.Text := '';
  EditSMStateName.Text := '';
  CheckBoxGREnabled.Checked := False;
  EditGRStateTargetObjectPlayerName.Text := '';
  EditGRStateTargetObjectGroupName.Text := '';
  EditGRStateTargetObjectCustomName.Text := '';
  MemoSMVariables.Text := '';
  EditGRStateTargetPosition.Text := '';
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
  ButtonMerge.Enabled := False;
end;

procedure TFormScenario.ListBoxActionsRefresh;
var
  I: Integer;
begin
  if FScenario <> nil then
  begin
    Action := nil;
    ListBoxActionsEnable;
    for I := 0 to FScenario.CountActions - 1 do
      if FScenario.GetAction(I) is TXActionCamera then
        ListBoxActions.Items.Add(Format('%.2f;%s;%s;%s', [FScenario.GetAction(I).DeltaTime, 'Camera',
          TXActionCamera(FScenario.GetAction(I)).CameraName, FScenario.GetAction(I).ScenarioStateName]))
      else if FScenario.GetAction(I) is TXActionCameraTrack then
        ListBoxActions.Items.Add(Format('%.2f;%s;%s;%s', [FScenario.GetAction(I).DeltaTime, 'CameraTrack',
          TXActionCameraTrack(FScenario.GetAction(I)).CameraTrackName, FScenario.GetAction(I).ScenarioStateName]))
      else if FScenario.GetAction(I) is TXActionGroup then
        ListBoxActions.Items.Add(Format('%.2f;%s;%s;%s;%s;%s', [FScenario.GetAction(I).DeltaTime, 'Group',
          TXActionGroup(FScenario.GetAction(I)).GroupName, TXActionGroup(FScenario.GetAction(I)).PlayerName, TXActionGroup(FScenario.GetAction(I)).SMStateName, FScenario.GetAction(I).ScenarioStateName]))
      else
        ListBoxActions.Items.Add(Format('%.2f;%s;%s', [FScenario.GetAction(I).DeltaTime, 'Action',
          FScenario.GetAction(I).ScenarioStateName]));
  end
  else
    ListBoxActionsDisable;
end;

procedure TFormScenario.ListBoxActionStringRefresh;
var
  S: string;
begin
  if Action <> nil then
  begin
    if Action is TXActionCamera then
      S := Format('%.2f;%s;%s;%s', [Action.DeltaTime, 'Camera', TXActionCamera(Action).CameraName,
        Action.ScenarioStateName])
    else if Action is TXActionCameraTrack then
      S := Format('%.2f;%s;%s;%s', [Action.DeltaTime, 'CameraTrack', TXActionCameraTrack(Action).CameraTrackName,
        Action.ScenarioStateName])
    else if Action is TXActionGroup then
      S := Format('%.2f;%s;%s;%s;%s;%s', [Action.DeltaTime, 'Group', TXActionGroup(Action).GroupName,
        TXActionGroup(Action).PlayerName, TXActionGroup(Action).SMStateName, Action.ScenarioStateName])
    else
      S := Format('%.2f;%s;%s', [Action.DeltaTime, 'Action', Action.ScenarioStateName]);
    ListBoxActions.Items[ListBoxActions.ItemIndex] := S;
  end;
end;

procedure TFormScenario.SetScenario(Value: TXScenario);
begin
  FScenario := Value;
  if FScenario <> nil then
  begin
    ListBoxActionsEnable;
    ListBoxActionsRefresh;
  end
  else
    ListBoxActionsDisable;
end;

function TFormScenario.GetAction: TXAction;
begin
  if (FScenario <> nil) and (ListBoxActions.ItemIndex >= 0) and (ListBoxActions.ItemIndex < FScenario.CountActions) then
    Result := FScenario.GetAction(ListBoxActions.ItemIndex)
  else
    Result := nil;
end;

procedure TFormScenario.SetAction(Value: TXAction);
var
  Index: Integer;
begin
  if FScenario <> nil then
  begin
    Index := FScenario.IndexOf(Value);
    if Index >= 0 then
    begin
      ListBoxActions.ItemIndex := Index;
      ListBoxActionsClick(Self);
    end
    else
      ListBoxActionsEnable;
  end;
end;

function TFormScenario.GetIsGroupAction: Boolean;
begin
  if Action <> nil then
    Result := Action is TXActionGroup
  else
    Result := False;
end;

function TFormScenario.GetIsCameraAction: Boolean;
begin
  if Action <> nil then
    Result := Action is TXActionCamera
  else
    Result := False;
end;

function TFormScenario.GetIsAction: Boolean;
begin
  if Action <> nil then
    Result := Action <> nil
  else
    Result := False;
end;

function TFormScenario.GetIsCameraTrackAction: Boolean;
begin
  if Action <> nil then
    Result := Action is TXActionCameraTrack
  else
    Result := False;
end;

procedure TFormScenario.ListBoxActionsClick(Sender: TObject);
begin
  if Action <> nil then
  begin
    ButtonRemoveAction.Enabled := True;
    ButtonInsertActionCameraTrack.Enabled := True;
    ButtonInsertActionGroup.Enabled := True;
    ButtonInsertActionCamera.Enabled := True;
    EditDeltaTime.Enabled := True;
    EditDeltaTime.OnChange := nil;
    EditDeltaTime.Text := FloatToStr(Action.DeltaTime);
    EditDeltaTime.OnChange := EditDeltaTimeChange;
    EditScenarioStateName.Enabled := True;
    EditScenarioStateName.OnChange := nil;
    EditScenarioStateName.Text := Action.ScenarioStateName;
    EditScenarioStateName.OnChange := EditScenarioStateNameChange;
    TXFrmTools.SetValue(CheckBoxCanPlayImmediately, Action.CanPlayImmediately);
    CheckBoxCanPlayImmediately.Enabled := True;
    GroupBoxCamera.Enabled := False;
    EditCameraName.OnChange := nil;
    EditCameraName.Text := '';
    EditCameraName.OnChange := EditCameraNameChange;
    GroupBoxCameraTrack.Enabled := False;
    EditCameraTrackName.OnChange := nil;
    EditCameraTrackName.Text := '';
    EditCameraTrackName.OnChange := EditCameraTrackNameChange;
    GroupBoxGroup.Enabled := False;
    EditGroupName.OnChange := nil;
    EditPlayerName.OnChange := nil;
    EditSMStateName.OnChange := nil;
    CheckBoxGREnabled.OnClick := nil;
    EditGRStateTargetObjectPlayerName.OnChange := nil;
    EditGRStateTargetObjectGroupName.OnChange := nil;
    EditGRStateTargetObjectCustomName.OnChange := nil;
    MemoSMVariables.OnChange := nil;
    EditGroupName.Text := '';
    EditPlayerName.Text := '';
    EditSMStateName.Text := '';
    CheckBoxGREnabled.Checked := False;
    EditGRStateTargetObjectPlayerName.Text := '';
    EditGRStateTargetObjectGroupName.Text := '';
    EditGRStateTargetObjectCustomName.Text := '';
    MemoSMVariables.Text := '';
    EditGRStateTargetPosition.Text := '';
    EditGroupName.OnChange := EditGroupNameChange;
    EditPlayerName.OnChange := EditPlayerNameChange;
    EditSMStateName.OnChange := EditSMStateNameChange;
    CheckBoxGREnabled.OnClick := CheckBoxGREnabledClick;
    EditGRStateTargetObjectPlayerName.OnChange := EditGRStateTargetObjectPlayerNameChange;
    EditGRStateTargetObjectGroupName.OnChange := EditGRStateTargetObjectGroupNameChange;
    EditGRStateTargetObjectCustomName.OnChange := EditGRStateTargetObjectCustomNameChange;
    MemoSMVariables.OnChange := MemoSMVariablesChange;
    if IsCameraAction then
    begin
      GroupBoxCamera.Enabled := True;
      EditCameraName.OnChange := nil;
      EditCameraName.Text := TXActionCamera(Action).CameraName;
      EditCameraName.OnChange := EditCameraNameChange;
    end
    else if IsCameraTrackAction then
    begin
      GroupBoxCameraTrack.Enabled := True;
      EditCameraTrackName.OnChange := nil;
      EditCameraTrackName.Text := TXActionCameraTrack(Action).CameraTrackName;
      EditCameraTrackName.OnChange := EditCameraTrackNameChange;
    end
    else if IsGroupAction then
    begin
      GroupBoxGroup.Enabled := True;
      EditGroupName.OnChange := nil;
      EditPlayerName.OnChange := nil;
      EditSMStateName.OnChange := nil;
      CheckBoxGREnabled.OnClick := nil;
      EditGRStateTargetObjectPlayerName.OnChange := nil;
      EditGRStateTargetObjectGroupName.OnChange := nil;
      EditGRStateTargetObjectCustomName.OnChange := nil;
      MemoSMVariables.OnChange := nil;
      EditGroupName.Text := TXActionGroup(Action).GroupName;
      EditPlayerName.Text := TXActionGroup(Action).PlayerName;
      EditSMStateName.Text := TXActionGroup(Action).SMStateName;
      CheckBoxGREnabled.Checked := TXActionGroup(Action).GREnabled;
      EditGRStateTargetObjectPlayerName.Text := TXActionGroup(Action).GRStateTargetObjectPlayerName;
      EditGRStateTargetObjectGroupName.Text := TXActionGroup(Action).GRStateTargetObjectGroupName;
      EditGRStateTargetObjectCustomName.Text := TXActionGroup(Action).GRStateTargetObjectCustomName;
      MemoSMVariables.Text := TXActionGroup(Action).SMVariables.Text;
      EditGRStateTargetPosition.Text := TXActionGroup(Action).GRStateTargetPosition.AsString;
      EditGroupName.OnChange := EditGroupNameChange;
      EditPlayerName.OnChange := EditPlayerNameChange;
      EditSMStateName.OnChange := EditSMStateNameChange;
      CheckBoxGREnabled.OnClick := CheckBoxGREnabledClick;
      EditGRStateTargetObjectPlayerName.OnChange := EditGRStateTargetObjectPlayerNameChange;
      EditGRStateTargetObjectGroupName.OnChange := EditGRStateTargetObjectGroupNameChange;
      EditGRStateTargetObjectCustomName.OnChange := EditGRStateTargetObjectCustomNameChange;
      MemoSMVariables.OnChange := MemoSMVariablesChange;
    end;
  end;
end;

procedure TFormScenario.ButtonAddActionCameraClick(Sender: TObject);
begin
  if FScenario <> nil then
  begin
    FScenario.AddAction(TXActionCamera);
    ListBoxActionsRefresh;
  end;
end;

procedure TFormScenario.ButtonAddActionCameraTrackClick(Sender: TObject);
begin
  if FScenario <> nil then
  begin
    FScenario.AddAction(TXActionCameraTrack);
    ListBoxActionsRefresh;
  end;
end;

procedure TFormScenario.ButtonAddActionGroupClick(Sender: TObject);
begin
  if FScenario <> nil then
  begin
    FScenario.AddAction(TXActionGroup);
    ListBoxActionsRefresh;
  end;
end;

procedure TFormScenario.ButtonInsertActionCameraClick(Sender: TObject);
begin
  if Action <> nil then
  begin
    FScenario.InsertAction(ListBoxActions.ItemIndex, TXActionCamera);
    ListBoxActionsRefresh;
  end;
end;

procedure TFormScenario.ButtonInsertActionCameraTrackClick(Sender: TObject);
begin
  if Action <> nil then
  begin
    FScenario.InsertAction(ListBoxActions.ItemIndex, TXActionCameraTrack);
    ListBoxActionsRefresh;
  end;
end;

procedure TFormScenario.ButtonInsertActionGroupClick(Sender: TObject);
begin
  if Action <> nil then
  begin
    FScenario.InsertAction(ListBoxActions.ItemIndex, TXActionGroup);
    ListBoxActionsRefresh;
  end;
end;

procedure TFormScenario.ButtonRemoveActionClick(Sender: TObject);
begin
  if Action <> nil then
  begin
    FScenario.DeleteAction(ListBoxActions.ItemIndex);
    ListBoxActionsRefresh;
  end;
end;

procedure TFormScenario.ButtonClearActionsClick(Sender: TObject);
begin
  if FScenario <> nil then
  begin
    FScenario.ClearActions;
    ListBoxActionsRefresh;
  end;
end;

procedure TFormScenario.ButtonOffsetDeltaTimeClick(Sender: TObject);
var
  First, Last: Integer;
  Delta: Double;
begin
  if FScenario <> nil then
  begin
    First := StrToIntDef(EditOffsetFrom.Text, 0);
    Last := StrToIntDef(EditOffsetTo.Text, FScenario.CountActions - 1);
    Delta := StrToFloatDef(EditOffsetDeltaTime.Text, 0);
    FScenario.DoOffsetDeltaTime(First, Last, Delta);
    ListBoxActionsRefresh;
  end;
end;

procedure TFormScenario.EditDeltaTimeChange(Sender: TObject);
begin
  if Action <> nil then
  begin
    Action.DeltaTime := StrToFloatDef(EditDeltaTime.Text, 0);
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.EditScenarioStateNameChange(Sender: TObject);
begin
  if Action <> nil then
  begin
    Action.ScenarioStateName := EditScenarioStateName.Text;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.EditCameraNameChange(Sender: TObject);
begin
  if Action is TXActionCamera then
  begin
    TXActionCamera(Action).CameraName := EditCameraName.Text;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.EditCameraTrackNameChange(Sender: TObject);
begin
  if Action is TXActionCameraTrack then
  begin
    TXActionCameraTrack(Action).CameraTrackName := EditCameraTrackName.Text;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.EditGroupNameChange(Sender: TObject);
begin
  if Action is TXActionGroup then
  begin
    TXActionGroup(Action).GroupName := EditGroupName.Text;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.EditPlayerNameChange(Sender: TObject);
begin
  if Action is TXActionGroup then
  begin
    TXActionGroup(Action).PlayerName := EditPlayerName.Text;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.EditSMStateNameChange(Sender: TObject);
begin
  if Action is TXActionGroup then
  begin
    TXActionGroup(Action).SMStateName := EditSMStateName.Text;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.MemoSMVariablesChange(Sender: TObject);
begin
  if Action is TXActionGroup then
  begin
    TXActionGroup(Action).SMVariables.Text := MemoSMVariables.Text;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.EditGRStateTargetObjectPlayerNameChange(Sender: TObject);
begin
  if Action is TXActionGroup then
  begin
    TXActionGroup(Action).GRStateTargetObjectPlayerName := EditGRStateTargetObjectPlayerName.Text;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.EditGRStateTargetObjectGroupNameChange(Sender: TObject);
begin
  if Action is TXActionGroup then
  begin
    TXActionGroup(Action).GRStateTargetObjectGroupName := EditGRStateTargetObjectGroupName.Text;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.EditGRStateTargetObjectCustomNameChange(Sender: TObject);
begin
  if Action is TXActionGroup then
  begin
    TXActionGroup(Action).GRStateTargetObjectCustomName := EditGRStateTargetObjectCustomName.Text;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.ButtonGRStateTargetPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Action is TXActionGroup then
  begin
    X := TXActionGroup(Action).GRStateTargetPosition.X;
    Y := TXActionGroup(Action).GRStateTargetPosition.Y;
    Z := TXActionGroup(Action).GRStateTargetPosition.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TXActionGroup(Action).GRStateTargetPosition.X := X;
      TXActionGroup(Action).GRStateTargetPosition.Y := Y;
      TXActionGroup(Action).GRStateTargetPosition.Z := Z;
      EditGRStateTargetPosition.Text := TXActionGroup(Action).GRStateTargetPosition.AsString;
      ListBoxActionStringRefresh;
    end;
  end;
end;

procedure TFormScenario.CheckBoxGREnabledClick(Sender: TObject);
begin
  if Action is TXActionGroup then
  begin
    TXActionGroup(Action).GREnabled := CheckBoxGREnabled.Checked;
    ListBoxActionStringRefresh;
  end;
end;

procedure TFormScenario.ButtonOpenClick(Sender: TObject);
begin
  if (FScenario <> nil) and OpenDialog.Execute then
  begin
    FScenario.LoadFromTextFile(OpenDialog.FileName, False);
    Scenario := FScenario;
  end;
end;

procedure TFormScenario.ButtonMergeClick(Sender: TObject);
begin
  if (FScenario <> nil) and OpenDialog.Execute then
  begin
    FScenario.LoadFromTextFile(OpenDialog.FileName, True);
    Scenario := FScenario;
  end;
end;

procedure TFormScenario.ButtonSaveClick(Sender: TObject);
begin
  if (FScenario <> nil) and SaveDialog.Execute then
    FScenario.SaveToTextFile(SaveDialog.FileName);
end;

procedure TFormScenario.ButtonAddActionClick(Sender: TObject);
begin
  if FScenario <> nil then
  begin
    FScenario.AddAction(TXAction);
    ListBoxActionsRefresh;
  end;
end;

procedure TFormScenario.CheckBoxCanPlayImmediatelyClick(Sender: TObject);
begin
  if Action <> nil then
  begin
    Action.CanPlayImmediately := CheckBoxCanPlayImmediately.Checked;
    ListBoxActionStringRefresh;
  end;
end;

end.

unit frmPlayers;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XPlayer;

type
  TFormPlayers = class(TForm)
    ListBoxPlayers: TListBox;
    LabelPlayers: TLabel;
    CheckBoxPlayersEnabled: TCheckBox;
    ButtonPlayersAdd: TButton;
    ButtonPlayersRemove: TButton;
    EditPlayersName: TEdit;
    LabelPlayersName: TLabel;
    ComboBoxPlayersRace: TComboBox;
    LabelPlayersRace: TLabel;
    ComboBoxPlayersControlMode: TComboBox;
    LabelPlayersControlMode: TLabel;
    EditPlayersPriority: TEdit;
    LabelPlayersPriority: TLabel;
    CheckBoxPlayersGlobalStateMachineEnabled: TCheckBox;
    ButtonPlayersGlobalStateMachine: TButton;
    ButtonPlayersGroupsStateMachine: TButton;
    CheckBoxPlayersGroupsStateMachineEnabled: TCheckBox;
    EditGlobalStateMachineInterval: TEdit;
    EditPlayersGroupsStateMachineInterval: TEdit;
    LabelPlayersGlobalStateMachineInterval: TLabel;
    LabelPlayersGroupsStateMachineInterval: TLabel;
    ListBoxPlayersFriends: TListBox;
    ListBoxPlayersNeutral: TListBox;
    ListBoxPlayersEnemys: TListBox;
    LabelPlayersFriends: TLabel;
    LabelPlayersNeutralPlayers: TLabel;
    LabelPlayersEnemy: TLabel;
    ButtonPlayersIncludeFriendPlayer: TButton;
    ButtonPlayersExcludeFriendPlayer: TButton;
    ButtonPlayersIncludeEnemyPlayer: TButton;
    ButtonPlayersExcludeEnemyPlayer: TButton;
    LabelGlobalAfterLoadStateName: TLabel;
    EditGlobalAfterLoadStateName: TEdit;
    LabelGlobalBeforeSaveStateName: TLabel;
    EditGlobalBeforeSaveStateName: TEdit;
    LabelGroupsAfterLoadStateName: TLabel;
    EditGroupsAfterLoadStateName: TEdit;
    LabelGroupsBeforeSaveStateName: TLabel;
    EditGroupsBeforeSaveStateName: TEdit;
    ButtonPlayersArmies: TButton;
    ButtonImport: TButton;
    ButtonExport: TButton;
    SaveDialog: TSaveDialog;
    OpenDialog: TOpenDialog;
    LabelDefaultPlayer: TLabel;
    ComboBoxGUIPlayer: TComboBox;
    ButtonMoveToPlayer: TButton;
    cbStaticPlayer: TCheckBox;
    procedure EditPlayersPriorityChange(Sender: TObject);
    procedure EditPlayersNameChange(Sender: TObject);
    procedure ComboBoxPlayersRaceChange(Sender: TObject);
    procedure ComboBoxPlayersControlModeChange(Sender: TObject);
    procedure CheckBoxPlayersEnabledClick(Sender: TObject);
    procedure EditGlobalStateMachineIntervalChange(Sender: TObject);
    procedure CheckBoxPlayersGroupsStateMachineEnabledClick(Sender: TObject);
    procedure EditPlayersGroupsStateMachineIntervalChange(Sender: TObject);
    procedure CheckBoxPlayersGlobalStateMachineEnabledClick(Sender: TObject);
    procedure ListBoxPlayersClick(Sender: TObject);
    procedure ButtonPlayersGlobalStateMachineClick(Sender: TObject);
    procedure ButtonPlayersGroupsStateMachineClick(Sender: TObject);
    procedure ButtonPlayersAddClick(Sender: TObject);
    procedure ButtonPlayersRemoveClick(Sender: TObject);
    procedure ListBoxPlayersFriendsClick(Sender: TObject);
    procedure ListBoxPlayersNeutralClick(Sender: TObject);
    procedure ListBoxPlayersEnemysClick(Sender: TObject);
    procedure ButtonPlayersIncludeFriendPlayerClick(Sender: TObject);
    procedure ButtonPlayersExcludeFriendPlayerClick(Sender: TObject);
    procedure ButtonPlayersIncludeEnemyPlayerClick(Sender: TObject);
    procedure ButtonPlayersExcludeEnemyPlayerClick(Sender: TObject);
    procedure EditGlobalAfterLoadStateNameChange(Sender: TObject);
    procedure EditGlobalBeforeSaveStateNameChange(Sender: TObject);
    procedure EditGroupsAfterLoadStateNameChange(Sender: TObject);
    procedure EditGroupsBeforeSaveStateNameChange(Sender: TObject);
    procedure ButtonPlayersArmiesClick(Sender: TObject);
    procedure ButtonExportClick(Sender: TObject);
    procedure ButtonImportClick(Sender: TObject);
    procedure ComboBoxGUIPlayerChange(Sender: TObject);
    procedure ButtonMoveToPlayerClick(Sender: TObject);
    procedure cbStaticPlayerClick(Sender: TObject);
  private
    FPlayers: TXPlayers;
    procedure ButtonsEnabled;
    procedure RefreshList;
    procedure PlayerDisable;
    procedure PlayerEnable;
    procedure DisplayValues;
    procedure ButtonsDisabled;
    procedure RefreshNeutrals;
    procedure RefreshEnemys;
    procedure RefreshFriends;
    procedure SetPlayers(Value: TXPlayers);
  public
    property Players: TXPlayers read FPlayers write SetPlayers;
  end;

var
  vFormPlayers: TFormPlayers;

function FormPlayers: TFormPlayers;
procedure ReleaseFormPlayers;

implementation

uses
  Math, XTypes, XProject, frmTools, frmAIXEditor, frmArmy;

{$R *.dfm}

function FormPlayers: TFormPlayers;
begin
  if not Assigned(vFormPlayers) then
    vFormPlayers := TFormPlayers.Create(nil);
  Result := vFormPlayers;
end;

procedure ReleaseFormPlayers;
begin
  if Assigned(vFormPlayers) then
  begin
    vFormPlayers.Free;
    vFormPlayers := nil;
  end;
end;

procedure TFormPlayers.RefreshList;
var
  I, Index: Integer;
begin
  Index := ListBoxPlayers.ItemIndex;
  if Index = -1 then
    Index := 0;
  ComboBoxGUIPlayer.Clear;
  ListBoxPlayers.Clear;
  for I := 0 to FPlayers.Count - 1 do
  begin
    ListBoxPlayers.Items.Add(FPlayers.Player[I].Name);
    if FPlayers.Player[I].ControlMode = cmPlayer then
      ComboBoxGUIPlayer.AddItem(FPlayers.Player[I].Name, nil);
  end;
  if Assigned(TXProject(FPlayers.Project).GameManager.Player) and
    (ComboBoxGUIPlayer.Items.IndexOf(TXProject(FPlayers.Project).GameManager.Player.Name) < 0) then
    ComboBoxGUIPlayer.AddItem(TXProject(FPlayers.Project).GameManager.Player.Name, nil);
  if Assigned(TXProject(FPlayers.Project).GameManager.Player) then
    ComboBoxGUIPlayer.ItemIndex := ComboBoxGUIPlayer.Items.IndexOf(TXProject(FPlayers.Project).GameManager.Player.Name);
  ListBoxPlayers.ItemIndex := Min(Index, ListBoxPlayers.Count - 1);
  if ListBoxPlayers.ItemIndex = -1 then
    PlayerDisable
  else
    ListBoxPlayersClick(ListBoxPlayers);
end;

procedure TFormPlayers.PlayerDisable;
begin
  ButtonPlayersRemove.Enabled := False;
  CheckBoxPlayersEnabled.OnClick := nil;
  CheckBoxPlayersEnabled.Checked := False;
  CheckBoxPlayersEnabled.Enabled := False;
  CheckBoxPlayersEnabled.OnClick := CheckBoxPlayersEnabledClick;
  LabelPlayersName.Enabled := False;
  EditPlayersName.OnChange := nil;
  EditPlayersName.Text := '';
  EditPlayersName.Enabled := False;
  EditPlayersName.OnChange := EditPlayersNameChange;
  LabelPlayersPriority.Enabled := False;
  EditPlayersPriority.OnChange := nil;
  EditPlayersPriority.Text := '';
  EditPlayersPriority.OnChange := EditPlayersPriorityChange;
  EditPlayersPriority.Enabled := False;
  LabelPlayersRace.Enabled := False;
  ComboBoxPlayersRace.OnChange := nil;
  ComboBoxPlayersRace.ItemIndex := -1;
  ComboBoxPlayersRace.Enabled := False;
  ComboBoxPlayersRace.OnChange := ComboBoxPlayersRaceChange;
  LabelPlayersControlMode.Enabled := False;
  ComboBoxPlayersControlMode.OnChange := nil;
  ComboBoxPlayersControlMode.ItemIndex := -1;
  ComboBoxPlayersControlMode.Enabled := False;
  ComboBoxPlayersControlMode.OnChange := ComboBoxPlayersControlModeChange;
  CheckBoxPlayersGlobalStateMachineEnabled.OnClick := nil;
  CheckBoxPlayersGlobalStateMachineEnabled.Checked := False;
  CheckBoxPlayersGlobalStateMachineEnabled.Enabled := False;
  CheckBoxPlayersGlobalStateMachineEnabled.OnClick := CheckBoxPlayersGlobalStateMachineEnabledClick;
  ButtonPlayersGlobalStateMachine.Enabled := False;
  LabelPlayersGlobalStateMachineInterval.Enabled := False;
  EditGlobalStateMachineInterval.OnChange := nil;
  EditGlobalStateMachineInterval.Text := '';
  EditGlobalStateMachineInterval.Enabled := False;
  EditGlobalStateMachineInterval.OnChange := EditGlobalStateMachineIntervalChange;
  CheckBoxPlayersGroupsStateMachineEnabled.OnClick := nil;
  CheckBoxPlayersGroupsStateMachineEnabled.Checked := False;
  CheckBoxPlayersGroupsStateMachineEnabled.Enabled := False;
  CheckBoxPlayersGroupsStateMachineEnabled.OnClick := CheckBoxPlayersGroupsStateMachineEnabledClick;
  ButtonPlayersGroupsStateMachine.Enabled := False;
  LabelPlayersGroupsStateMachineInterval.Enabled := False;
  EditPlayersGroupsStateMachineInterval.OnChange := nil;
  EditPlayersGroupsStateMachineInterval.Text := '';
  EditPlayersGroupsStateMachineInterval.Enabled := False;
  EditPlayersGroupsStateMachineInterval.OnChange := EditPlayersGroupsStateMachineIntervalChange;
  LabelGlobalAfterLoadStateName.Enabled := False;
  EditGlobalAfterLoadStateName.Enabled := False;
  LabelGlobalBeforeSaveStateName.Enabled := False;
  EditGlobalBeforeSaveStateName.Enabled := False;
  LabelGroupsAfterLoadStateName.Enabled := False;
  EditGroupsAfterLoadStateName.Enabled := False;
  LabelGroupsBeforeSaveStateName.Enabled := False;
  EditGroupsBeforeSaveStateName.Enabled := False;
  ButtonImport.Enabled := False;
  ButtonExport.Enabled := False;
  LabelPlayersFriends.Enabled := False;
  ListBoxPlayersFriends.Clear;
  ListBoxPlayersFriends.Enabled := False;
  LabelPlayersNeutralPlayers.Enabled := False;
  ListBoxPlayersNeutral.Clear;
  ListBoxPlayersNeutral.Enabled := False;
  ListBoxPlayersEnemys.Clear;
  LabelPlayersEnemy.Enabled := False;
  ListBoxPlayersEnemys.Enabled := False;
end;

procedure TFormPlayers.PlayerEnable;
begin
  ButtonPlayersRemove.Enabled := True;
  CheckBoxPlayersEnabled.Enabled := True;
  LabelPlayersName.Enabled := True;
  EditPlayersName.Enabled := True;
  LabelPlayersPriority.Enabled := True;
  EditPlayersPriority.Enabled := True;
  LabelPlayersRace.Enabled := True;
  ComboBoxPlayersRace.Enabled := True;
  LabelPlayersControlMode.Enabled := True;
  ComboBoxPlayersControlMode.Enabled := True;
  CheckBoxPlayersGlobalStateMachineEnabled.Enabled := True;
  LabelPlayersGlobalStateMachineInterval.Enabled := True;
  ButtonPlayersGlobalStateMachine.Enabled := True;
  EditGlobalStateMachineInterval.Enabled := True;
  CheckBoxPlayersGroupsStateMachineEnabled.Enabled := True;
  LabelPlayersGroupsStateMachineInterval.Enabled := True;
  ButtonPlayersGroupsStateMachine.Enabled := True;
  EditPlayersGroupsStateMachineInterval.Enabled := True;
  LabelGlobalAfterLoadStateName.Enabled := True;
  EditGlobalAfterLoadStateName.Enabled := True;
  LabelGlobalBeforeSaveStateName.Enabled := True;
  EditGlobalBeforeSaveStateName.Enabled := True;
  LabelGroupsAfterLoadStateName.Enabled := True;
  EditGroupsAfterLoadStateName.Enabled := True;
  LabelGroupsBeforeSaveStateName.Enabled := True;
  EditGroupsBeforeSaveStateName.Enabled := True;
  ButtonImport.Enabled := True;
  ButtonExport.Enabled := True;
  LabelPlayersFriends.Enabled := True;
  ListBoxPlayersFriends.Enabled := True;
  LabelPlayersNeutralPlayers.Enabled := True;
  ListBoxPlayersNeutral.Enabled := True;
  LabelPlayersEnemy.Enabled := True;
  ListBoxPlayersEnemys.Enabled := True;
end;

procedure TFormPlayers.DisplayValues;
var
  Index: Integer;
begin
  CheckBoxPlayersEnabled.OnClick := nil;
  CheckBoxPlayersEnabled.Checked := FPlayers.Player[ListBoxPlayers.ItemIndex].Enabled;
  CheckBoxPlayersEnabled.OnClick := CheckBoxPlayersEnabledClick;
  EditPlayersName.OnChange := nil;
  EditPlayersName.Text := FPlayers.Player[ListBoxPlayers.ItemIndex].Name;
  EditPlayersName.OnChange := EditPlayersNameChange;
  EditPlayersPriority.OnChange := nil;
  EditPlayersPriority.Text := IntToStr(FPlayers.Player[ListBoxPlayers.ItemIndex].Priority);
  EditPlayersPriority.OnChange := EditPlayersPriorityChange;
  TXFrmTools.SetValue(EditGlobalAfterLoadStateName, FPlayers.Player[ListBoxPlayers.ItemIndex].GlobalAfterLoadState);
  TXFrmTools.SetValue(EditGlobalBeforeSaveStateName, FPlayers.Player[ListBoxPlayers.ItemIndex].GlobalBeforeSaveState);
  TXFrmTools.SetValue(EditGroupsAfterLoadStateName, FPlayers.Player[ListBoxPlayers.ItemIndex].GroupsAfterLoadState);
  TXFrmTools.SetValue(EditGroupsBeforeSaveStateName, FPlayers.Player[ListBoxPlayers.ItemIndex].GroupsBeforeSaveState);
  Index := ComboBoxPlayersRace.Items.IndexOf(FPlayers.Player[ListBoxPlayers.ItemIndex].Race.Name);
  if Index >= 0 then
    ComboBoxPlayersRace.ItemIndex := Index
  else
    ComboBoxPlayersRace.ItemIndex := -1;
  ComboBoxPlayersControlMode.ItemIndex := Ord(FPlayers.Player[ListBoxPlayers.ItemIndex].ControlMode);
  CheckBoxPlayersGlobalStateMachineEnabled.Checked :=
    FPlayers.Player[ListBoxPlayers.ItemIndex].GlobalStateMachineEnabled;
  EditGlobalStateMachineInterval.Text := IntToStr(FPlayers.Player[ListBoxPlayers.ItemIndex].GlobalStateMachineInterval);
  CheckBoxPlayersGroupsStateMachineEnabled.Checked :=
    FPlayers.Player[ListBoxPlayers.ItemIndex].GroupsStateMachineEnabled;
  EditPlayersGroupsStateMachineInterval.Text :=
    IntToStr(FPlayers.Player[ListBoxPlayers.ItemIndex].GroupsStateMachineInterval);
end;

procedure TFormPlayers.ButtonsDisabled;
begin
  ButtonPlayersIncludeFriendPlayer.Enabled := False;
  ButtonPlayersExcludeFriendPlayer.Enabled := False;
  ButtonPlayersIncludeEnemyPlayer.Enabled := False;
  ButtonPlayersExcludeEnemyPlayer.Enabled := False;
end;

procedure TFormPlayers.ButtonsEnabled;
begin
  ButtonPlayersIncludeFriendPlayer.Enabled := True;
  ButtonPlayersExcludeFriendPlayer.Enabled := True;
  ButtonPlayersIncludeEnemyPlayer.Enabled := True;
  ButtonPlayersExcludeEnemyPlayer.Enabled := True;
end;

procedure TFormPlayers.RefreshNeutrals;
var
  I: Integer;
begin
  ListBoxPlayersNeutral.Clear;
  for I := 0 to FPlayers.Count - 1 do
    if (I <> ListBoxPlayers.ItemIndex) and
      not FPlayers.Player[ListBoxPlayers.ItemIndex].IsEnemyPlayer(FPlayers.Player[I]) and
        not FPlayers.Player[ListBoxPlayers.ItemIndex].IsFriendPlayer(FPlayers.Player[I]) then
      ListBoxPlayersNeutral.Items.Add(FPlayers.Player[I].Name);
end;

procedure TFormPlayers.RefreshEnemys;
var
  I: Integer;
begin
  ListBoxPlayersEnemys.Clear;
  for I := 0 to FPlayers.Player[ListBoxPlayers.ItemIndex].CountOfEnemyPlayers - 1 do
    ListBoxPlayersEnemys.Items.Add(FPlayers.Player[ListBoxPlayers.ItemIndex].EnemyPlayer[I].Name);
end;

procedure TFormPlayers.RefreshFriends;
var
  I: Integer;
begin
  ListBoxPlayersFriends.Clear;
  for I := 0 to FPlayers.Player[ListBoxPlayers.ItemIndex].CountOfFriendPlayers - 1 do
    ListBoxPlayersFriends.Items.Add(FPlayers.Player[ListBoxPlayers.ItemIndex].FriendPlayer[I].Name);
end;

procedure TFormPlayers.SetPlayers(Value: TXPlayers);
var
  I: Integer;
begin
  FPlayers := Value;
  if Assigned(FPlayers) then
  begin
    ComboBoxPlayersRace.Clear;
    for I := 0 to FPlayers.Races.Count - 1 do
      ComboBoxPlayersRace.Items.Add(FPlayers.Races.RaceByIndex[I].Name);
    PlayerDisable;
    ButtonsDisabled;
    RefreshList;
  end;
end;

procedure TFormPlayers.EditPlayersPriorityChange(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].Priority := StrToIntDef(EditPlayersPriority.Text, 100);
end;

procedure TFormPlayers.EditPlayersNameChange(Sender: TObject);
begin
  if Assigned(FPlayers) then
  begin
    FPlayers.Player[ListBoxPlayers.ItemIndex].Name := EditPlayersName.Text;
    ListBoxPlayers.Items[ListBoxPlayers.ItemIndex] := FPlayers.Player[ListBoxPlayers.ItemIndex].Name;
  end;
end;

procedure TFormPlayers.ComboBoxPlayersRaceChange(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].PlayerRace :=
      FPlayers.Races.RaceByName[ComboBoxPlayersRace.Items[ComboBoxPlayersRace.ItemIndex]];
end;

procedure TFormPlayers.ComboBoxPlayersControlModeChange(Sender: TObject);
begin
  if Assigned(FPlayers) then
  begin
    case ComboBoxPlayersControlMode.ItemIndex of
      0: FPlayers.Player[ListBoxPlayers.ItemIndex].ControlMode := cmNone;
      1: FPlayers.Player[ListBoxPlayers.ItemIndex].ControlMode := cmPC;
      2: FPlayers.Player[ListBoxPlayers.ItemIndex].ControlMode := cmPlayer;
    end;
  end;
  RefreshList;
end;

procedure TFormPlayers.CheckBoxPlayersEnabledClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].Enabled := CheckBoxPlayersEnabled.Checked;
end;

procedure TFormPlayers.EditGlobalStateMachineIntervalChange(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].GlobalStateMachineInterval :=
      StrToIntDef(EditGlobalStateMachineInterval.Text, 500);
end;

procedure TFormPlayers.CheckBoxPlayersGroupsStateMachineEnabledClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].GroupsStateMachineEnabled :=
      CheckBoxPlayersGroupsStateMachineEnabled.Checked;
end;

procedure TFormPlayers.EditPlayersGroupsStateMachineIntervalChange(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].GroupsStateMachineInterval :=
      StrToIntDef(EditPlayersGroupsStateMachineInterval.Text, 500);
end;

procedure TFormPlayers.CheckBoxPlayersGlobalStateMachineEnabledClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].GlobalStateMachineEnabled :=
      CheckBoxPlayersGlobalStateMachineEnabled.Checked;
end;

procedure TFormPlayers.ListBoxPlayersClick(Sender: TObject);
begin
  if Assigned(FPlayers) and (ListBoxPlayers.ItemIndex >= 0) and (ListBoxPlayers.ItemIndex < ListBoxPlayers.Count) then
    PlayerEnable;
  DisplayValues;
  RefreshNeutrals;
  RefreshEnemys;
  RefreshFriends;
end;

procedure TFormPlayers.ButtonPlayersGlobalStateMachineClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
  begin
    AIXEditor.StateMachine := FPlayers.Player[ListBoxPlayers.ItemIndex].StateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
  end;
end;

procedure TFormPlayers.ButtonPlayersGroupsStateMachineClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
  begin
    AIXEditor.StateMachine := FPlayers.Player[ListBoxPlayers.ItemIndex].GroupStateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
  end;
end;

procedure TFormPlayers.ButtonPlayersAddClick(Sender: TObject);
var
  S: string;
begin
  if Assigned(FPlayers) then
  begin
    S := 'Player' + IntToStr(FPlayers.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FPlayers.Add;
      FPlayers.Player[FPlayers.Count - 1].Name := S;
      RefreshList;
      ListBoxPlayers.ItemIndex := FPlayers.Count - 1;
      ListBoxPlayersClick(ListBoxPlayers);
    end;
  end;
end;

procedure TFormPlayers.ButtonPlayersRemoveClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
  begin
    FPlayers.Delete(ListBoxPlayers.ItemIndex);
    RefreshList;
    PlayerDisable;
    ButtonsDisabled;
  end;
end;

procedure TFormPlayers.ListBoxPlayersFriendsClick(Sender: TObject);
begin
  if Assigned(FPlayers) and (ListBoxPlayersFriends.ItemIndex >= 0) and
    (ListBoxPlayersFriends.ItemIndex < ListBoxPlayersFriends.Count) then
    ButtonPlayersExcludeFriendPlayer.Enabled := True;
end;

procedure TFormPlayers.ListBoxPlayersNeutralClick(Sender: TObject);
begin
  if Assigned(FPlayers) and (ListBoxPlayersNeutral.ItemIndex >= 0) and
    (ListBoxPlayersNeutral.ItemIndex < ListBoxPlayersNeutral.Count) then
    ButtonPlayersIncludeFriendPlayer.Enabled := True;
  ButtonPlayersIncludeEnemyPlayer.Enabled := True;
  if ListBoxPlayersFriends.ItemIndex < 0 then
    ButtonPlayersExcludeFriendPlayer.Enabled := False;
  if ListBoxPlayersEnemys.ItemIndex < 0 then
    ButtonPlayersExcludeEnemyPlayer.Enabled := False;
end;

procedure TFormPlayers.ListBoxPlayersEnemysClick(Sender: TObject);
begin
  if Assigned(FPlayers) and (ListBoxPlayersEnemys.ItemIndex >= 0) and
    (ListBoxPlayersEnemys.ItemIndex < ListBoxPlayersEnemys.Count) then
    ButtonPlayersExcludeEnemyPlayer.Enabled := True;
end;

procedure TFormPlayers.ButtonPlayersIncludeFriendPlayerClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
  begin
    FPlayers.Player[ListBoxPlayers.ItemIndex].IncludeFriendPlayer(
      FPlayers.PlayerByName[ListBoxPlayersNeutral.Items[ListBoxPlayersNeutral.ItemIndex]]);
    RefreshFriends;
    RefreshNeutrals;
    ButtonsDisabled;
  end;
end;

procedure TFormPlayers.ButtonPlayersExcludeFriendPlayerClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
  begin
    FPlayers.Player[ListBoxPlayers.ItemIndex].ExcludeFriendPlayer(
      FPlayers.PlayerByName[ListBoxPlayersFriends.Items[ListBoxPlayersFriends.ItemIndex]]);
    RefreshFriends;
    RefreshNeutrals;
    ButtonsDisabled;
  end;
end;

procedure TFormPlayers.ButtonPlayersIncludeEnemyPlayerClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
  begin
    FPlayers.Player[ListBoxPlayers.ItemIndex].IncludeEnemyPlayer(
      FPlayers.PlayerByName[ListBoxPlayersNeutral.Items[ListBoxPlayersNeutral.ItemIndex]]);
    RefreshEnemys;
    RefreshNeutrals;
    ButtonsDisabled;
  end;
end;

procedure TFormPlayers.ButtonPlayersExcludeEnemyPlayerClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
  begin
    FPlayers.Player[ListBoxPlayers.ItemIndex].ExcludeEnemyPlayer(
      FPlayers.PlayerByName[ListBoxPlayersEnemys.Items[ListBoxPlayersEnemys.ItemIndex]]);
    RefreshEnemys;
    RefreshNeutrals;
    ButtonsDisabled;
  end;
end;

procedure TFormPlayers.EditGlobalAfterLoadStateNameChange(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].GlobalAfterLoadState := EditGlobalAfterLoadStateName.Text;
end;

procedure TFormPlayers.EditGlobalBeforeSaveStateNameChange(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].GlobalBeforeSaveState := EditGlobalBeforeSaveStateName.Text;
end;

procedure TFormPlayers.EditGroupsAfterLoadStateNameChange(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].GroupsAfterLoadState := EditGroupsAfterLoadStateName.Text;
end;

procedure TFormPlayers.EditGroupsBeforeSaveStateNameChange(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].GroupsBeforeSaveState := EditGroupsBeforeSaveStateName.Text;
end;

procedure TFormPlayers.ButtonPlayersArmiesClick(Sender: TObject);
begin
  if Assigned(FPlayers) and (FPlayers.Player[ListBoxPlayers.ItemIndex] <> nil) then
  begin
    FormArmy.Armies := FPlayers.Player[ListBoxPlayers.ItemIndex].Armies;
    FormArmy.ShowModal;
  end;
end;

procedure TFormPlayers.ButtonExportClick(Sender: TObject);
begin
  if Assigned(FPlayers) and SaveDialog.Execute then
    FPlayers.Player[ListBoxPlayers.ItemIndex].SaveToBinFile(SaveDialog.FileName);
end;

procedure TFormPlayers.ButtonImportClick(Sender: TObject);
begin
  if Assigned(FPlayers) and OpenDialog.Execute then
    FPlayers.Player[ListBoxPlayers.ItemIndex].LoadFromBinFile(OpenDialog.FileName);
end;

procedure TFormPlayers.ComboBoxGUIPlayerChange(Sender: TObject);
begin
  if Assigned(FPlayers) and (ComboBoxGUIPlayer.ItemIndex >= 0) then
    TXProject(FPlayers.Project).GameManager.Player := FPlayers.PlayerByName[ComboBoxGUIPlayer.Text];
end;

procedure TFormPlayers.ButtonMoveToPlayerClick(Sender: TObject);
var
  Player: TXPlayer;
  S: string;
begin
  if Assigned(FPlayers) and (ListBoxPlayers.ItemIndex >= 0) and (ListBoxPlayers.ItemIndex < FPlayers.Count) then
  begin
    S := 'type player name ...';
    if InputQuery('Move Selected Player to', 'Prompt', S) then
    begin
      Player := FPlayers.PlayerByName[S];
      if Assigned(Player) then
        FPlayers.Player[ListBoxPlayers.ItemIndex].MoveToPlayer(Player);
    end;
  end;
end;

procedure TFormPlayers.cbStaticPlayerClick(Sender: TObject);
begin
  if Assigned(FPlayers) then
    FPlayers.Player[ListBoxPlayers.ItemIndex].Static := cbStaticPlayer.Checked;
end;

initialization

finalization
  ReleaseFormPlayers;

end.

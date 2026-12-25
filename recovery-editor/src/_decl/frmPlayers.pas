unit frmPlayers;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormPlayers.EditPlayersPriorityChange(Sender: TObject); {@00711570}
begin
end;

procedure TFormPlayers.EditPlayersNameChange(Sender: TObject); {@007115F0}
begin
end;

procedure TFormPlayers.ComboBoxPlayersRaceChange(Sender: TObject); {@007116A8}
begin
end;

procedure TFormPlayers.ComboBoxPlayersControlModeChange(Sender: TObject); {@00711744}
begin
end;

procedure TFormPlayers.CheckBoxPlayersEnabledClick(Sender: TObject); {@007117E4}
begin
end;

procedure TFormPlayers.EditGlobalStateMachineIntervalChange(Sender: TObject); {@00711820}
begin
end;

procedure TFormPlayers.CheckBoxPlayersGroupsStateMachineEnabledClick(Sender: TObject); {@0071189C}
begin
end;

procedure TFormPlayers.EditPlayersGroupsStateMachineIntervalChange(Sender: TObject); {@007118D8}
begin
end;

procedure TFormPlayers.CheckBoxPlayersGlobalStateMachineEnabledClick(Sender: TObject); {@00711954}
begin
end;

procedure TFormPlayers.ListBoxPlayersClick(Sender: TObject); {@00711990}
begin
end;

procedure TFormPlayers.ButtonPlayersGlobalStateMachineClick(Sender: TObject); {@007119F8}
begin
end;

procedure TFormPlayers.ButtonPlayersGroupsStateMachineClick(Sender: TObject); {@00711A54}
begin
end;

procedure TFormPlayers.ButtonPlayersAddClick(Sender: TObject); {@00711AB0}
begin
end;

procedure TFormPlayers.ButtonPlayersRemoveClick(Sender: TObject); {@00711BC8}
begin
end;

procedure TFormPlayers.ListBoxPlayersFriendsClick(Sender: TObject); {@00711C08}
begin
end;

procedure TFormPlayers.ListBoxPlayersNeutralClick(Sender: TObject); {@00711C5C}
begin
end;

procedure TFormPlayers.ListBoxPlayersEnemysClick(Sender: TObject); {@00711CF8}
begin
end;

procedure TFormPlayers.ButtonPlayersIncludeFriendPlayerClick(Sender: TObject); {@00711D4C}
begin
end;

procedure TFormPlayers.ButtonPlayersExcludeFriendPlayerClick(Sender: TObject); {@00711DF8}
begin
end;

procedure TFormPlayers.ButtonPlayersIncludeEnemyPlayerClick(Sender: TObject); {@00711EA4}
begin
end;

procedure TFormPlayers.ButtonPlayersExcludeEnemyPlayerClick(Sender: TObject); {@00711F50}
begin
end;

procedure TFormPlayers.EditGlobalAfterLoadStateNameChange(Sender: TObject); {@00711FFC}
begin
end;

procedure TFormPlayers.EditGlobalBeforeSaveStateNameChange(Sender: TObject); {@00712074}
begin
end;

procedure TFormPlayers.EditGroupsAfterLoadStateNameChange(Sender: TObject); {@007120EC}
begin
end;

procedure TFormPlayers.EditGroupsBeforeSaveStateNameChange(Sender: TObject); {@00712164}
begin
end;

procedure TFormPlayers.ButtonPlayersArmiesClick(Sender: TObject); {@007121DC}
begin
end;

procedure TFormPlayers.ButtonExportClick(Sender: TObject); {@00712240}
begin
end;

procedure TFormPlayers.ButtonImportClick(Sender: TObject); {@007122C4}
begin
end;

procedure TFormPlayers.ComboBoxGUIPlayerChange(Sender: TObject); {@00712348}
begin
end;

procedure TFormPlayers.ButtonMoveToPlayerClick(Sender: TObject); {@007123C8}
begin
end;

procedure TFormPlayers.cbStaticPlayerClick(Sender: TObject); {@007124E8}
begin
end;

procedure TFormPlayers.ButtonsEnabled; {@-8DC4D90}
begin
end;

procedure TFormPlayers.RefreshList; {@007108A4}
begin
end;

procedure TFormPlayers.PlayerDisable; {@00710A30}
begin
end;

procedure TFormPlayers.PlayerEnable; {@00710DE4}
begin
end;

procedure TFormPlayers.DisplayValues; {@00710FA4}
begin
end;

procedure TFormPlayers.ButtonsDisabled; {@007112E8}
begin
end;

procedure TFormPlayers.RefreshNeutrals; {@00711324}
begin
end;

procedure TFormPlayers.RefreshEnemys; {@007113FC}
begin
end;

procedure TFormPlayers.RefreshFriends; {@00711478}
begin
end;

procedure TFormPlayers.SetPlayers(Value: TXPlayers); {@007114F4}
begin
end;

function FormPlayers: TFormPlayers; {@00710864}
begin
end;

procedure ReleaseFormPlayers; {@00710888}
begin
end;

end.

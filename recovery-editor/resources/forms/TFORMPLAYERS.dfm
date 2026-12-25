object FormPlayers: TFormPlayers
  Left = 353
  Top = 153
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'Form Players'
  ClientHeight = 478
  ClientWidth = 497
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelPlayers: TLabel
    Left = 0
    Top = 0
    Width = 34
    Height = 13
    Caption = 'Players'
  end
  object LabelPlayersName: TLabel
    Left = 277
    Top = 13
    Width = 60
    Height = 13
    Caption = 'Player Name'
  end
  object LabelPlayersRace: TLabel
    Left = 277
    Top = 58
    Width = 58
    Height = 13
    Caption = 'Player Race'
  end
  object LabelPlayersControlMode: TLabel
    Left = 277
    Top = 79
    Width = 63
    Height = 13
    Caption = 'Control Mode'
  end
  object LabelPlayersPriority: TLabel
    Left = 277
    Top = 36
    Width = 63
    Height = 13
    Caption = 'Player Priority'
  end
  object LabelPlayersGlobalStateMachineInterval: TLabel
    Left = 179
    Top = 157
    Width = 140
    Height = 13
    Caption = 'Global State Machine Interval'
  end
  object LabelPlayersGroupsStateMachineInterval: TLabel
    Left = 179
    Top = 259
    Width = 144
    Height = 13
    Caption = 'Groups State Machine Interval'
  end
  object LabelPlayersFriends: TLabel
    Left = 6
    Top = 362
    Width = 66
    Height = 13
    Caption = 'Friend Players'
  end
  object LabelPlayersNeutralPlayers: TLabel
    Left = 188
    Top = 362
    Width = 71
    Height = 13
    Caption = 'Neutral Players'
  end
  object LabelPlayersEnemy: TLabel
    Left = 368
    Top = 362
    Width = 69
    Height = 13
    Caption = 'Enemy Players'
  end
  object LabelGlobalAfterLoadStateName: TLabel
    Left = 179
    Top = 180
    Width = 138
    Height = 13
    Caption = 'Global After Load StateName'
  end
  object LabelGlobalBeforeSaveStateName: TLabel
    Left = 179
    Top = 204
    Width = 148
    Height = 13
    Caption = 'Global Before Save StateName'
  end
  object LabelGroupsAfterLoadStateName: TLabel
    Left = 179
    Top = 284
    Width = 142
    Height = 13
    Caption = 'Groups After Load StateName'
  end
  object LabelGroupsBeforeSaveStateName: TLabel
    Left = 179
    Top = 308
    Width = 152
    Height = 13
    Caption = 'Groups Before Save StateName'
  end
  object LabelDefaultPlayer: TLabel
    Left = 7
    Top = 320
    Width = 88
    Height = 13
    Caption = 'Default GUI Player'
  end
  object ListBoxPlayers: TListBox
    Left = 0
    Top = 16
    Width = 169
    Height = 299
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxPlayersClick
  end
  object CheckBoxPlayersEnabled: TCheckBox
    Left = 179
    Top = 72
    Width = 65
    Height = 17
    Caption = 'Enabled'
    TabOrder = 1
    OnClick = CheckBoxPlayersEnabledClick
  end
  object ButtonPlayersAdd: TButton
    Left = 179
    Top = 24
    Width = 57
    Height = 17
    Caption = 'Add'
    TabOrder = 2
    OnClick = ButtonPlayersAddClick
  end
  object ButtonPlayersRemove: TButton
    Left = 179
    Top = 48
    Width = 57
    Height = 17
    Caption = 'Remove'
    TabOrder = 3
    OnClick = ButtonPlayersRemoveClick
  end
  object EditPlayersName: TEdit
    Left = 344
    Top = 9
    Width = 151
    Height = 21
    TabOrder = 4
    OnChange = EditPlayersNameChange
  end
  object ComboBoxPlayersRace: TComboBox
    Left = 344
    Top = 55
    Width = 151
    Height = 19
    Style = csOwnerDrawFixed
    ItemHeight = 13
    TabOrder = 5
    OnChange = ComboBoxPlayersRaceChange
  end
  object ComboBoxPlayersControlMode: TComboBox
    Left = 344
    Top = 76
    Width = 151
    Height = 19
    Style = csOwnerDrawFixed
    ItemHeight = 13
    TabOrder = 6
    OnChange = ComboBoxPlayersControlModeChange
    Items.Strings = (
      'cmNone'
      'cmPC'
      'cmPlayer'
      'cmLanPC')
  end
  object EditPlayersPriority: TEdit
    Left = 344
    Top = 32
    Width = 151
    Height = 21
    TabOrder = 7
    OnChange = EditPlayersPriorityChange
  end
  object CheckBoxPlayersGlobalStateMachineEnabled: TCheckBox
    Left = 177
    Top = 114
    Width = 169
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Global State Machine Enabled'
    TabOrder = 8
    OnClick = CheckBoxPlayersGlobalStateMachineEnabledClick
  end
  object ButtonPlayersGlobalStateMachine: TButton
    Left = 353
    Top = 107
    Width = 142
    Height = 21
    Caption = 'Global Machine'
    TabOrder = 9
    OnClick = ButtonPlayersGlobalStateMachineClick
  end
  object ButtonPlayersGroupsStateMachine: TButton
    Left = 353
    Top = 229
    Width = 142
    Height = 21
    Caption = 'Groups Machine'
    TabOrder = 10
    OnClick = ButtonPlayersGroupsStateMachineClick
  end
  object CheckBoxPlayersGroupsStateMachineEnabled: TCheckBox
    Left = 177
    Top = 231
    Width = 169
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Groups State Machine Enabled'
    TabOrder = 11
    OnClick = CheckBoxPlayersGroupsStateMachineEnabledClick
  end
  object EditGlobalStateMachineInterval: TEdit
    Left = 344
    Top = 153
    Width = 151
    Height = 21
    TabOrder = 12
    OnChange = EditGlobalStateMachineIntervalChange
  end
  object EditPlayersGroupsStateMachineInterval: TEdit
    Left = 344
    Top = 256
    Width = 151
    Height = 21
    TabOrder = 13
    OnChange = EditPlayersGroupsStateMachineIntervalChange
  end
  object ListBoxPlayersFriends: TListBox
    Left = 1
    Top = 379
    Width = 136
    Height = 97
    ItemHeight = 13
    TabOrder = 14
    OnClick = ListBoxPlayersFriendsClick
  end
  object ListBoxPlayersNeutral: TListBox
    Left = 181
    Top = 379
    Width = 136
    Height = 97
    ItemHeight = 13
    TabOrder = 15
    OnClick = ListBoxPlayersNeutralClick
  end
  object ListBoxPlayersEnemys: TListBox
    Left = 359
    Top = 379
    Width = 136
    Height = 97
    ItemHeight = 13
    TabOrder = 16
    OnClick = ListBoxPlayersEnemysClick
  end
  object ButtonPlayersIncludeFriendPlayer: TButton
    Left = 141
    Top = 402
    Width = 38
    Height = 17
    Caption = '<----'
    TabOrder = 17
    OnClick = ButtonPlayersIncludeFriendPlayerClick
  end
  object ButtonPlayersExcludeFriendPlayer: TButton
    Left = 141
    Top = 434
    Width = 38
    Height = 17
    Caption = '--->'
    TabOrder = 18
    OnClick = ButtonPlayersExcludeFriendPlayerClick
  end
  object ButtonPlayersIncludeEnemyPlayer: TButton
    Left = 322
    Top = 403
    Width = 35
    Height = 17
    Caption = '--->'
    TabOrder = 19
    OnClick = ButtonPlayersIncludeEnemyPlayerClick
  end
  object ButtonPlayersExcludeEnemyPlayer: TButton
    Left = 322
    Top = 433
    Width = 35
    Height = 16
    Caption = '<---'
    TabOrder = 20
    OnClick = ButtonPlayersExcludeEnemyPlayerClick
  end
  object EditGlobalAfterLoadStateName: TEdit
    Left = 344
    Top = 176
    Width = 151
    Height = 21
    TabOrder = 21
    OnChange = EditGlobalAfterLoadStateNameChange
  end
  object EditGlobalBeforeSaveStateName: TEdit
    Left = 344
    Top = 200
    Width = 151
    Height = 21
    TabOrder = 22
    OnChange = EditGlobalBeforeSaveStateNameChange
  end
  object EditGroupsAfterLoadStateName: TEdit
    Left = 344
    Top = 280
    Width = 151
    Height = 21
    TabOrder = 23
    OnChange = EditGroupsAfterLoadStateNameChange
  end
  object EditGroupsBeforeSaveStateName: TEdit
    Left = 344
    Top = 304
    Width = 151
    Height = 21
    TabOrder = 24
    OnChange = EditGroupsBeforeSaveStateNameChange
  end
  object ButtonPlayersArmies: TButton
    Left = 353
    Top = 127
    Width = 142
    Height = 21
    Caption = 'Armies ...'
    TabOrder = 25
    OnClick = ButtonPlayersArmiesClick
  end
  object ButtonExport: TButton
    Left = 261
    Top = 337
    Width = 117
    Height = 19
    Caption = 'Export Selected Player'
    TabOrder = 27
    OnClick = ButtonExportClick
  end
  object ButtonImport: TButton
    Left = 377
    Top = 337
    Width = 117
    Height = 19
    Caption = 'Import Selected Player'
    TabOrder = 26
    OnClick = ButtonImportClick
  end
  object ComboBoxGUIPlayer: TComboBox
    Left = 3
    Top = 336
    Width = 166
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 28
    OnChange = ComboBoxGUIPlayerChange
    Items.Strings = (
      'cmNone'
      'cmPC'
      'cmPlayer')
  end
  object ButtonMoveToPlayer: TButton
    Left = 185
    Top = 337
    Width = 75
    Height = 19
    Caption = 'Move2Player...'
    TabOrder = 29
    OnClick = ButtonMoveToPlayerClick
  end
  object cbStaticPlayer: TCheckBox
    Left = 179
    Top = 90
    Width = 88
    Height = 17
    Caption = 'Static player'
    TabOrder = 30
    OnClick = cbStaticPlayerClick
  end
  object SaveDialog: TSaveDialog
    Filter = 'All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 40
    Top = 32
  end
  object OpenDialog: TOpenDialog
    Filter = 'All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 8
    Top = 32
  end
end

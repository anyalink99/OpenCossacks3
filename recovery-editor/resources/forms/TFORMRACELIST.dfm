object FormRaceList: TFormRaceList
  Left = 367
  Top = 180
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Race List'
  ClientHeight = 343
  ClientWidth = 463
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuRaceList
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object LabelRaceName: TLabel
    Left = 2
    Top = 2
    Width = 57
    Height = 13
    Caption = 'Race Name'
  end
  object LabelRaceListDescription: TLabel
    Left = 301
    Top = 17
    Width = 53
    Height = 13
    Caption = 'Description'
  end
  object LabelRaceListPriority: TLabel
    Left = 253
    Top = 112
    Width = 31
    Height = 13
    Caption = 'Priority'
  end
  object LabelRaceListGlobalStateMachine: TLabel
    Left = 144
    Top = 194
    Width = 102
    Height = 13
    Caption = 'Global State Machine'
  end
  object LabelRaceListGroupsStateMachine: TLabel
    Left = 144
    Top = 271
    Width = 106
    Height = 13
    Caption = 'Groups State Machine'
  end
  object LabelRaceListGlobalStateMachineInterval: TLabel
    Left = 144
    Top = 218
    Width = 140
    Height = 13
    Caption = 'Global State Machine Interval'
  end
  object LabelRaceListGroupsStateMachineInterval: TLabel
    Left = 144
    Top = 295
    Width = 144
    Height = 13
    Caption = 'Groups State Machine Interval'
  end
  object LabelRaceListObjectCollection: TLabel
    Left = 147
    Top = 139
    Width = 80
    Height = 13
    Caption = 'Object Collection'
  end
  object LabelTag: TLabel
    Left = 144
    Top = 325
    Width = 19
    Height = 13
    Caption = 'Tag'
  end
  object ListBoxRaceList: TListBox
    Left = 2
    Top = 18
    Width = 135
    Height = 295
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ItemHeight = 13
    ParentFont = False
    TabOrder = 0
    OnClick = ListBoxRaceListClick
  end
  object ButtonRaceAdd: TButton
    Left = 145
    Top = 36
    Width = 63
    Height = 20
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonRaceAddClick
  end
  object ButtonRaceNameEdit: TButton
    Left = 145
    Top = 57
    Width = 63
    Height = 20
    Caption = 'Edit Name'
    TabOrder = 2
    OnClick = ButtonRaceNameEditClick
  end
  object ButtonRaceRemove: TButton
    Left = 145
    Top = 80
    Width = 63
    Height = 20
    Caption = 'Remove'
    TabOrder = 3
    OnClick = ButtonRaceRemoveClick
  end
  object MemoRaceListDescription: TMemo
    Left = 232
    Top = 35
    Width = 189
    Height = 70
    TabOrder = 4
    OnChange = MemoRaceListDescriptionChange
  end
  object EditRaceListPriority: TEdit
    Left = 292
    Top = 110
    Width = 55
    Height = 21
    TabOrder = 5
    OnChange = EditRaceListPriorityChange
  end
  object CheckBoxRaceEnabled: TCheckBox
    Left = 145
    Top = 16
    Width = 97
    Height = 17
    Caption = 'Race Enabled'
    TabOrder = 6
    OnClick = CheckBoxRaceEnabledClick
  end
  object CheckBoxRaceListGlobalStateMachineEnabled: TCheckBox
    Left = 295
    Top = 171
    Width = 169
    Height = 17
    Caption = 'Global State Machine Enabled'
    TabOrder = 7
    OnClick = CheckBoxRaceListGlobalStateMachineEnabledClick
  end
  object CheckBoxRaceListGroupsStateMachineEnabled: TCheckBox
    Left = 295
    Top = 249
    Width = 169
    Height = 17
    Caption = 'Groups State Machine Enabled'
    TabOrder = 8
    OnClick = CheckBoxRaceListGroupsStateMachineEnabledClick
  end
  object EditRaceListGlobalStateMachine: TEdit
    Left = 295
    Top = 190
    Width = 130
    Height = 21
    TabOrder = 9
    OnChange = EditRaceListGlobalStateMachineChange
  end
  object EditRaceListGroupsStateMachine: TEdit
    Left = 295
    Top = 267
    Width = 130
    Height = 21
    TabOrder = 10
    OnChange = EditRaceListGroupsStateMachineChange
  end
  object EditRaceListGlobalStateMachineInterval: TEdit
    Left = 295
    Top = 214
    Width = 57
    Height = 21
    TabOrder = 11
    OnChange = EditRaceListGlobalStateMachineIntervalChange
  end
  object EditRaceListGroupsStateMachineInterval: TEdit
    Left = 295
    Top = 291
    Width = 57
    Height = 21
    TabOrder = 12
    OnChange = EditRaceListGroupsStateMachineIntervalChange
  end
  object ButtonRaceListGlobalStateMachineEdit: TButton
    Left = 363
    Top = 216
    Width = 63
    Height = 20
    Caption = 'Edit'
    TabOrder = 13
    OnClick = ButtonRaceListGlobalStateMachineEditClick
  end
  object ButtonRaceListGroupsStateMachineEdit: TButton
    Left = 363
    Top = 293
    Width = 63
    Height = 20
    Caption = 'Edit'
    TabOrder = 14
    OnClick = ButtonRaceListGroupsStateMachineEditClick
  end
  object EditRaceListObjectCollection: TEdit
    Left = 293
    Top = 136
    Width = 130
    Height = 21
    TabOrder = 15
    OnChange = EditRaceListObjectCollectionChange
  end
  object ButtonRaceListObjectCollectionEdit: TButton
    Left = 359
    Top = 111
    Width = 63
    Height = 20
    Caption = 'Edit'
    TabOrder = 16
    OnClick = ButtonRaceListObjectCollectionEditClick
  end
  object EditTag: TEdit
    Left = 296
    Top = 320
    Width = 57
    Height = 21
    TabOrder = 17
    OnChange = EditTagChange
  end
  object MainMenuRaceList: TMainMenu
    Left = 9
    Top = 280
    object RaceListFile: TMenuItem
      Caption = 'File'
      object RaceListOpen: TMenuItem
        Caption = 'Open'
        OnClick = RaceListOpenClick
      end
      object RaceListSaveAs: TMenuItem
        Caption = 'Save as...'
        OnClick = RaceListSaveAsClick
      end
    end
  end
  object OpenDialogRaceList: TOpenDialog
    Filter = 'Plain text files (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 41
    Top = 280
  end
  object SaveDialogRaceList: TSaveDialog
    DefaultExt = 'cfg'
    Filter = 'CFG (*.cfg)|*.cfg'
    Options = [ofNoChangeDir, ofEnableSizing]
    Left = 73
    Top = 280
  end
end

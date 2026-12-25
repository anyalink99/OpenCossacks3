object FormScenario: TFormScenario
  Left = 399
  Top = 319
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'Scenario'
  ClientHeight = 465
  ClientWidth = 525
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelOffsetFrom: TLabel
    Left = 8
    Top = 381
    Width = 105
    Height = 13
    Caption = 'Offset DeltaTime From'
  end
  object LabelOffsetTo: TLabel
    Left = 136
    Top = 381
    Width = 95
    Height = 13
    Caption = 'Offset DeltaTime To'
  end
  object LabelOffsetDeltaTime: TLabel
    Left = 8
    Top = 421
    Width = 79
    Height = 13
    Caption = 'Offset DeltaTime'
  end
  object LabelDeltaTime: TLabel
    Left = 272
    Top = 21
    Width = 48
    Height = 13
    Caption = 'DeltaTime'
  end
  object LabelScenarioStateName: TLabel
    Left = 400
    Top = 21
    Width = 95
    Height = 13
    Caption = 'ScenarioStateName'
  end
  object ListBoxActions: TListBox
    Left = 0
    Top = 0
    Width = 257
    Height = 304
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxActionsClick
  end
  object ButtonAddActionCamera: TButton
    Left = 0
    Top = 309
    Width = 75
    Height = 17
    Caption = 'Add Camera'
    TabOrder = 1
    OnClick = ButtonAddActionCameraClick
  end
  object ButtonRemoveAction: TButton
    Left = 0
    Top = 357
    Width = 75
    Height = 17
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonRemoveActionClick
  end
  object ButtonAddActionCameraTrack: TButton
    Left = 80
    Top = 309
    Width = 97
    Height = 17
    Caption = 'Add CameraTrack'
    TabOrder = 3
    OnClick = ButtonAddActionCameraTrackClick
  end
  object ButtonAddActionGroup: TButton
    Left = 184
    Top = 309
    Width = 75
    Height = 17
    Caption = 'Add Group'
    TabOrder = 4
    OnClick = ButtonAddActionGroupClick
  end
  object ButtonInsertActionCameraTrack: TButton
    Left = 80
    Top = 333
    Width = 97
    Height = 17
    Caption = 'Ins CameraTrack'
    TabOrder = 5
    OnClick = ButtonInsertActionCameraTrackClick
  end
  object ButtonInsertActionGroup: TButton
    Left = 184
    Top = 333
    Width = 75
    Height = 17
    Caption = 'Ins Group'
    TabOrder = 6
    OnClick = ButtonInsertActionGroupClick
  end
  object ButtonInsertActionCamera: TButton
    Left = 0
    Top = 333
    Width = 75
    Height = 17
    Caption = 'Ins Camera'
    TabOrder = 7
    OnClick = ButtonInsertActionCameraClick
  end
  object ButtonClearActions: TButton
    Left = 80
    Top = 357
    Width = 97
    Height = 17
    Caption = 'Clear'
    TabOrder = 8
    OnClick = ButtonClearActionsClick
  end
  object EditOffsetFrom: TEdit
    Left = 8
    Top = 397
    Width = 121
    Height = 21
    TabOrder = 9
  end
  object EditOffsetTo: TEdit
    Left = 136
    Top = 397
    Width = 121
    Height = 21
    TabOrder = 10
  end
  object EditOffsetDeltaTime: TEdit
    Left = 8
    Top = 437
    Width = 121
    Height = 21
    TabOrder = 11
  end
  object ButtonOffsetDeltaTime: TButton
    Left = 136
    Top = 437
    Width = 121
    Height = 25
    Caption = 'Do Offset DeltaTime'
    TabOrder = 12
    OnClick = ButtonOffsetDeltaTimeClick
  end
  object EditDeltaTime: TEdit
    Left = 272
    Top = 37
    Width = 121
    Height = 21
    TabOrder = 13
    OnChange = EditDeltaTimeChange
  end
  object EditScenarioStateName: TEdit
    Left = 400
    Top = 37
    Width = 121
    Height = 21
    TabOrder = 14
    OnChange = EditScenarioStateNameChange
  end
  object GroupBoxCamera: TGroupBox
    Left = 272
    Top = 61
    Width = 249
    Height = 65
    Caption = 'Camera'
    TabOrder = 15
    object LabelCameraName: TLabel
      Left = 8
      Top = 16
      Width = 28
      Height = 13
      Caption = 'Name'
    end
    object EditCameraName: TEdit
      Left = 8
      Top = 32
      Width = 113
      Height = 21
      TabOrder = 0
      OnChange = EditCameraNameChange
    end
  end
  object GroupBoxCameraTrack: TGroupBox
    Left = 272
    Top = 133
    Width = 249
    Height = 65
    Caption = 'CameraTrack'
    TabOrder = 16
    object LabelCameraTrackName: TLabel
      Left = 8
      Top = 16
      Width = 28
      Height = 13
      Caption = 'Name'
    end
    object EditCameraTrackName: TEdit
      Left = 8
      Top = 32
      Width = 113
      Height = 21
      TabOrder = 0
      OnChange = EditCameraTrackNameChange
    end
  end
  object GroupBoxGroup: TGroupBox
    Left = 272
    Top = 205
    Width = 249
    Height = 225
    Caption = 'Group'
    TabOrder = 17
    object LabelGroupName: TLabel
      Left = 8
      Top = 16
      Width = 57
      Height = 13
      Caption = 'GroupName'
    end
    object LabelPlayerName: TLabel
      Left = 128
      Top = 16
      Width = 57
      Height = 13
      Caption = 'PlayerName'
    end
    object LabelStateName: TLabel
      Left = 8
      Top = 56
      Width = 53
      Height = 13
      Caption = 'StateName'
    end
    object LabelGRStateTargetObjectPlayerName: TLabel
      Left = 8
      Top = 96
      Width = 88
      Height = 13
      Caption = 'TargetPlayerName'
    end
    object LabelGRStateTargetObjectGroupName: TLabel
      Left = 8
      Top = 136
      Width = 88
      Height = 13
      Caption = 'TargetGroupName'
    end
    object LabelGRStateTargetObjectCustomName: TLabel
      Left = 8
      Top = 176
      Width = 94
      Height = 13
      Caption = 'TargetCustomName'
    end
    object LabelSMVariables: TLabel
      Left = 128
      Top = 56
      Width = 43
      Height = 13
      Caption = 'Variables'
    end
    object LabelGRStateTargetPosition: TLabel
      Left = 128
      Top = 136
      Width = 68
      Height = 13
      Caption = 'TargetPosition'
    end
    object EditGroupName: TEdit
      Left = 8
      Top = 32
      Width = 113
      Height = 21
      TabOrder = 0
      OnChange = EditGroupNameChange
    end
    object EditPlayerName: TEdit
      Left = 128
      Top = 32
      Width = 113
      Height = 21
      TabOrder = 1
      OnChange = EditPlayerNameChange
    end
    object EditSMStateName: TEdit
      Left = 8
      Top = 72
      Width = 113
      Height = 21
      TabOrder = 2
      OnChange = EditSMStateNameChange
    end
    object CheckBoxGREnabled: TCheckBox
      Left = 128
      Top = 192
      Width = 113
      Height = 17
      Caption = 'Enabled'
      TabOrder = 3
      OnClick = CheckBoxGREnabledClick
    end
    object EditGRStateTargetObjectPlayerName: TEdit
      Left = 8
      Top = 112
      Width = 113
      Height = 21
      TabOrder = 4
      OnChange = EditGRStateTargetObjectPlayerNameChange
    end
    object EditGRStateTargetObjectGroupName: TEdit
      Left = 8
      Top = 152
      Width = 113
      Height = 21
      TabOrder = 5
      OnChange = EditGRStateTargetObjectGroupNameChange
    end
    object EditGRStateTargetObjectCustomName: TEdit
      Left = 8
      Top = 192
      Width = 113
      Height = 21
      TabOrder = 6
      OnChange = EditGRStateTargetObjectCustomNameChange
    end
    object MemoSMVariables: TMemo
      Left = 128
      Top = 72
      Width = 113
      Height = 61
      ScrollBars = ssBoth
      TabOrder = 7
      WordWrap = False
      OnChange = MemoSMVariablesChange
    end
    object EditGRStateTargetPosition: TEdit
      Left = 128
      Top = 152
      Width = 105
      Height = 21
      ReadOnly = True
      TabOrder = 8
    end
    object ButtonGRStateTargetPosition: TButton
      Left = 232
      Top = 152
      Width = 11
      Height = 22
      Caption = '...'
      TabOrder = 9
      OnClick = ButtonGRStateTargetPositionClick
    end
  end
  object ButtonOpen: TButton
    Left = 272
    Top = 437
    Width = 75
    Height = 25
    Caption = 'Open ...'
    TabOrder = 18
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 445
    Top = 437
    Width = 75
    Height = 25
    Caption = 'Save ...'
    TabOrder = 19
    OnClick = ButtonSaveClick
  end
  object ButtonMerge: TButton
    Left = 359
    Top = 437
    Width = 75
    Height = 25
    Caption = 'Merge ...'
    TabOrder = 20
    OnClick = ButtonMergeClick
  end
  object ButtonAddAction: TButton
    Left = 184
    Top = 357
    Width = 75
    Height = 17
    Caption = 'Add Action'
    TabOrder = 21
    OnClick = ButtonAddActionClick
  end
  object CheckBoxCanPlayImmediately: TCheckBox
    Left = 272
    Top = 2
    Width = 249
    Height = 17
    Caption = 'Can Play Immediately'
    TabOrder = 22
    OnClick = CheckBoxCanPlayImmediatelyClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 160
    Top = 8
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 192
    Top = 8
  end
end

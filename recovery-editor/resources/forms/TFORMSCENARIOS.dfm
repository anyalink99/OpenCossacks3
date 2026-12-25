object FormScenarios: TFormScenarios
  Left = 269
  Top = 163
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Scenarios'
  ClientHeight = 144
  ClientWidth = 383
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnHide = FormHide
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object LabelScenarioList: TLabel
    Left = 8
    Top = 8
    Width = 47
    Height = 13
    Caption = 'Scenarios'
  end
  object LabelCurrentScenario: TLabel
    Left = 200
    Top = 8
    Width = 77
    Height = 13
    Caption = 'Current scenario'
  end
  object SpeedButtonStayOnTop: TSpeedButton
    Left = 364
    Top = 0
    Width = 17
    Height = 17
    Hint = 'Stay on top'
    AllowAllUp = True
    GroupIndex = 1
    Caption = '#'
    ParentShowHint = False
    ShowHint = True
    OnClick = SpeedButtonStayOnTopClick
  end
  object ListBoxScenarioList: TListBox
    Left = 8
    Top = 24
    Width = 177
    Height = 89
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxScenarioListClick
  end
  object ButtonAdd: TButton
    Left = 8
    Top = 120
    Width = 49
    Height = 17
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 72
    Top = 120
    Width = 49
    Height = 17
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonRemoveClick
  end
  object ButtonEdit: TButton
    Left = 136
    Top = 120
    Width = 49
    Height = 17
    Caption = 'Edit ...'
    TabOrder = 3
    OnClick = ButtonEditClick
  end
  object ButtonStateMachine: TButton
    Left = 200
    Top = 120
    Width = 73
    Height = 17
    Caption = 'StateMachine'
    TabOrder = 4
    OnClick = ButtonStateMachineClick
  end
  object ButtonLoad: TButton
    Left = 272
    Top = 120
    Width = 33
    Height = 17
    Caption = 'Open'
    TabOrder = 5
    OnClick = ButtonLoadClick
  end
  object ComboBoxCurrentScenario: TComboBox
    Left = 200
    Top = 24
    Width = 177
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 7
    OnChange = ComboBoxCurrentScenarioChange
  end
  object ProgressBar: TProgressBar
    Left = 200
    Top = 56
    Width = 177
    Height = 16
    TabOrder = 8
  end
  object ButtonPlay: TButton
    Left = 200
    Top = 80
    Width = 49
    Height = 25
    Caption = 'Play'
    TabOrder = 9
    OnClick = ButtonPlayClick
  end
  object ButtonStop: TButton
    Left = 248
    Top = 80
    Width = 41
    Height = 25
    Caption = 'Stop'
    TabOrder = 10
    OnClick = ButtonStopClick
  end
  object ButtonPause: TButton
    Left = 288
    Top = 80
    Width = 41
    Height = 25
    Caption = 'Pause'
    TabOrder = 11
    OnClick = ButtonPauseClick
  end
  object ButtonRecord: TButton
    Left = 328
    Top = 80
    Width = 49
    Height = 25
    Caption = 'Record'
    TabOrder = 12
    OnClick = ButtonRecordClick
  end
  object ButtonMerge: TButton
    Left = 304
    Top = 120
    Width = 41
    Height = 17
    Caption = 'Merge'
    TabOrder = 13
    OnClick = ButtonMergeClick
  end
  object ButtonSave: TButton
    Left = 344
    Top = 120
    Width = 33
    Height = 17
    Caption = 'Save'
    TabOrder = 6
    OnClick = ButtonSaveClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 112
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 144
  end
end

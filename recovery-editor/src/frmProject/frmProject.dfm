object FormProject: TFormProject
  Left = 616
  Top = 361
  BorderStyle = bsToolWindow
  Caption = 'Project'
  ClientHeight = 191
  ClientWidth = 159
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object LabelProjectName: TLabel
    Left = 7
    Top = 8
    Width = 64
    Height = 13
    Caption = 'Project Name'
  end
  object LabelResource: TLabel
    Left = 7
    Top = 56
    Width = 46
    Height = 13
    Caption = 'Resource'
  end
  object LabelProfile: TLabel
    Left = 7
    Top = 104
    Width = 29
    Height = 13
    Caption = 'Profile'
  end
  object LabelProjectFileName: TLabel
    Left = 8
    Top = 152
    Width = 3
    Height = 13
  end
  object SpeedButtonCreateProfile: TSpeedButton
    Left = 7
    Top = 144
    Width = 73
    Height = 22
    Caption = 'New profile'
    OnClick = SpeedButtonCreateProfileClick
  end
  object SpeedButtonDeleteProfile: TSpeedButton
    Left = 79
    Top = 144
    Width = 73
    Height = 22
    Caption = 'Delete profile'
    OnClick = SpeedButtonDeleteProfileClick
  end
  object EditProjectName: TEdit
    Left = 7
    Top = 24
    Width = 145
    Height = 21
    TabOrder = 0
    OnChange = EditProjectNameChange
  end
  object EditResource: TEdit
    Left = 7
    Top = 72
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 1
  end
  object ButtonResource: TButton
    Left = 129
    Top = 74
    Width = 23
    Height = 20
    Caption = '...'
    TabOrder = 2
    OnClick = ButtonResourceClick
  end
  object ComboBoxProfile: TComboBox
    Left = 7
    Top = 120
    Width = 145
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 3
    OnChange = ComboBoxProfileChange
  end
  object ButtonStateMachine: TButton
    Left = 7
    Top = 165
    Width = 145
    Height = 22
    Caption = 'User StateMachine'
    TabOrder = 4
    OnClick = ButtonStateMachineClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 15
    Top = 48
  end
  object SaveDialog: TSaveDialog
    Left = 47
    Top = 48
  end
end

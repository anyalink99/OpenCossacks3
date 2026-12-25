object ReplaceUnitsDlg: TReplaceUnitsDlg
  Left = 232
  Top = 123
  Width = 288
  Height = 253
  BorderIcons = []
  Caption = 'Replace Units'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelOldUnitType: TLabel
    Left = 8
    Top = 8
    Width = 68
    Height = 13
    Caption = 'Old Unit Type:'
  end
  object LabelNewUnitType: TLabel
    Left = 152
    Top = 8
    Width = 74
    Height = 13
    Caption = 'New Unit Type:'
  end
  object LabelRaceNameOld: TLabel
    Left = 8
    Top = 24
    Width = 54
    Height = 13
    Caption = 'RaceName'
  end
  object LabelPlayerNameOld: TLabel
    Left = 8
    Top = 64
    Width = 57
    Height = 13
    Caption = 'PlayerName'
  end
  object LabelBaseNameOld: TLabel
    Left = 8
    Top = 104
    Width = 52
    Height = 13
    Caption = 'BaseName'
  end
  object LabelRaceNameNew: TLabel
    Left = 152
    Top = 24
    Width = 54
    Height = 13
    Caption = 'RaceName'
  end
  object LabelBaseNameNew: TLabel
    Left = 152
    Top = 64
    Width = 52
    Height = 13
    Caption = 'BaseName'
  end
  object LabelCustomNameOld: TLabel
    Left = 8
    Top = 144
    Width = 63
    Height = 13
    Caption = 'CustomName'
  end
  object ButtonOK: TButton
    Left = 128
    Top = 200
    Width = 73
    Height = 20
    Caption = 'OK'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = ButtonOKClick
  end
  object ButtonCancel: TButton
    Left = 208
    Top = 200
    Width = 65
    Height = 20
    Caption = 'Cancel'
    TabOrder = 1
    OnClick = ButtonCancelClick
  end
  object EditRaceNameOld: TEdit
    Left = 8
    Top = 40
    Width = 121
    Height = 21
    TabOrder = 2
  end
  object EditPlayerNameOld: TEdit
    Left = 8
    Top = 80
    Width = 121
    Height = 21
    TabOrder = 3
  end
  object EditBaseNameOld: TEdit
    Left = 8
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 4
  end
  object EditRaceNameNew: TEdit
    Left = 152
    Top = 40
    Width = 121
    Height = 21
    TabOrder = 5
  end
  object EditBaseNameNew: TEdit
    Left = 152
    Top = 80
    Width = 121
    Height = 21
    TabOrder = 6
  end
  object EditCustomNameOld: TEdit
    Left = 8
    Top = 160
    Width = 121
    Height = 21
    TabOrder = 7
  end
  object CheckBoxStoreDirUp: TCheckBox
    Left = 152
    Top = 112
    Width = 121
    Height = 17
    Caption = 'Store Dir/Up'
    TabOrder = 8
  end
  object CheckBoxStoreScale: TCheckBox
    Left = 152
    Top = 136
    Width = 121
    Height = 17
    Caption = 'Store Scale'
    TabOrder = 9
  end
end

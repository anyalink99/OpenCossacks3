object LocalParamsItemForm: TLocalParamsItemForm
  Left = 1032
  Top = 165
  BorderStyle = bsToolWindow
  Caption = 'Local Params'
  ClientHeight = 150
  ClientWidth = 216
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnDeactivate = FormDeactivate
  PixelsPerInch = 96
  TextHeight = 13
  object LabelLocalParamsItem: TLabel
    Left = 3
    Top = 11
    Width = 87
    Height = 13
    Caption = 'Local Params Item'
  end
  object LabelMapFrequency: TLabel
    Left = 16
    Top = 35
    Width = 74
    Height = 13
    Caption = 'Map Frequency'
  end
  object LabelBorderFrequency: TLabel
    Left = 0
    Top = 58
    Width = 90
    Height = 13
    Caption = 'Border Frequeency'
  end
  object ComboBoxLocalParamsItem: TComboBox
    Left = 96
    Top = 8
    Width = 113
    Height = 21
    ItemHeight = 13
    TabOrder = 0
    OnChange = ComboBoxLocalParamsItemChange
  end
  object EditMapFrequency: TEdit
    Left = 96
    Top = 32
    Width = 113
    Height = 21
    TabOrder = 1
    OnChange = EditMapFrequencyChange
  end
  object ButtonApply: TButton
    Left = 80
    Top = 128
    Width = 57
    Height = 17
    Caption = 'Apply'
    TabOrder = 2
    OnClick = ButtonApplyClick
  end
  object CheckBoxOnMap: TCheckBox
    Left = 24
    Top = 88
    Width = 97
    Height = 17
    Caption = 'On Map'
    TabOrder = 3
  end
  object CheckBoxOnBorder: TCheckBox
    Left = 24
    Top = 104
    Width = 97
    Height = 17
    Caption = 'On Border'
    TabOrder = 4
  end
  object EditBorderFrequency: TEdit
    Left = 96
    Top = 56
    Width = 113
    Height = 21
    TabOrder = 5
    OnChange = EditBorderFrequencyChange
  end
end

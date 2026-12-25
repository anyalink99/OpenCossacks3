object LightPatternItemForm: TLightPatternItemForm
  Left = 1038
  Top = 172
  BorderStyle = bsToolWindow
  Caption = 'Light Pattern Item'
  ClientHeight = 89
  ClientWidth = 195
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
  object LabelLightPatternID: TLabel
    Left = 48
    Top = 11
    Width = 11
    Height = 13
    Caption = 'ID'
  end
  object LabelLightPatternFrequency: TLabel
    Left = 8
    Top = 35
    Width = 50
    Height = 13
    Caption = 'Frequency'
  end
  object EditLightPatternFrequency: TEdit
    Left = 64
    Top = 32
    Width = 121
    Height = 21
    TabOrder = 0
    OnChange = EditLightPatternFrequencyChange
  end
  object ButtonApply: TButton
    Left = 72
    Top = 64
    Width = 49
    Height = 17
    Caption = 'Apply'
    TabOrder = 1
    OnClick = ButtonApplyClick
  end
  object ComboBoxLightPatternID: TComboBox
    Left = 64
    Top = 8
    Width = 121
    Height = 21
    ItemHeight = 13
    TabOrder = 2
  end
end

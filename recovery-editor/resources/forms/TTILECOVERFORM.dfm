object TileCoverForm: TTileCoverForm
  Left = 1000
  Top = 151
  BorderStyle = bsToolWindow
  Caption = 'Tile Cover'
  ClientHeight = 185
  ClientWidth = 242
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
  object LabelFrequency: TLabel
    Left = 48
    Top = 27
    Width = 50
    Height = 13
    Caption = 'Frequency'
  end
  object LabelSummerTileName: TLabel
    Left = 8
    Top = 59
    Width = 89
    Height = 13
    Caption = 'Summer Tile Name'
  end
  object LabelAutumnTileName: TLabel
    Left = 8
    Top = 83
    Width = 87
    Height = 13
    Caption = 'Autumn Tile Name'
  end
  object LabelWinterTileName: TLabel
    Left = 16
    Top = 107
    Width = 82
    Height = 13
    Caption = 'Winter Tile Name'
  end
  object LabelSpringTileName: TLabel
    Left = 16
    Top = 131
    Width = 81
    Height = 13
    Caption = 'Spring Tile Name'
  end
  object EditFrequency: TEdit
    Left = 104
    Top = 24
    Width = 65
    Height = 21
    TabOrder = 0
    OnChange = EditFrequencyChange
  end
  object ComboBoxSummerTileName: TComboBox
    Left = 104
    Top = 56
    Width = 129
    Height = 21
    ItemHeight = 13
    TabOrder = 1
    OnChange = ComboBoxChange
  end
  object ComboBoxAutumnTileName: TComboBox
    Left = 104
    Top = 80
    Width = 129
    Height = 21
    ItemHeight = 13
    TabOrder = 2
    OnChange = ComboBoxChange
  end
  object ComboBoxWinterTileName: TComboBox
    Left = 104
    Top = 104
    Width = 129
    Height = 21
    ItemHeight = 13
    TabOrder = 3
    OnChange = ComboBoxChange
  end
  object ComboBoxSpringTileName: TComboBox
    Left = 104
    Top = 128
    Width = 129
    Height = 21
    ItemHeight = 13
    TabOrder = 4
    OnChange = ComboBoxChange
  end
  object ButtonApply: TButton
    Left = 96
    Top = 160
    Width = 57
    Height = 17
    Caption = 'Apply'
    TabOrder = 5
    OnClick = ButtonApplyClick
  end
end

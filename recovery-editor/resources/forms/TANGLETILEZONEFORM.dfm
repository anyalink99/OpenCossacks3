object AngleTileZoneForm: TAngleTileZoneForm
  Left = 997
  Top = 169
  BorderStyle = bsToolWindow
  Caption = 'Angle Tile Zone'
  ClientHeight = 222
  ClientWidth = 243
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
  object LabelSummerTileName: TLabel
    Left = 8
    Top = 99
    Width = 89
    Height = 13
    Caption = 'Summer Tile Name'
  end
  object LabelAutumnTileName: TLabel
    Left = 8
    Top = 123
    Width = 87
    Height = 13
    Caption = 'Autumn Tile Name'
  end
  object LabelWinterTileName: TLabel
    Left = 16
    Top = 147
    Width = 82
    Height = 13
    Caption = 'Winter Tile Name'
  end
  object LabelSpringTileName: TLabel
    Left = 16
    Top = 171
    Width = 81
    Height = 13
    Caption = 'Spring Tile Name'
  end
  object LabelMinAngle: TLabel
    Left = 48
    Top = 11
    Width = 47
    Height = 13
    Caption = 'Min Angle'
  end
  object LabelMaxAngle: TLabel
    Left = 44
    Top = 35
    Width = 50
    Height = 13
    Caption = 'Max Angle'
  end
  object LabelProbability: TLabel
    Left = 10
    Top = 59
    Width = 84
    Height = 13
    Caption = 'Tile Change [0..1]'
  end
  object ComboBoxSummerTileName: TComboBox
    Left = 104
    Top = 96
    Width = 129
    Height = 21
    ItemHeight = 13
    TabOrder = 0
    OnChange = ComboBoxChange
  end
  object ComboBoxAutumnTileName: TComboBox
    Left = 104
    Top = 120
    Width = 129
    Height = 21
    ItemHeight = 13
    TabOrder = 1
    OnChange = ComboBoxChange
  end
  object ComboBoxWinterTileName: TComboBox
    Left = 104
    Top = 144
    Width = 129
    Height = 21
    ItemHeight = 13
    TabOrder = 2
    OnChange = ComboBoxChange
  end
  object ComboBoxSpringTileName: TComboBox
    Left = 104
    Top = 168
    Width = 129
    Height = 21
    ItemHeight = 13
    TabOrder = 3
    OnChange = ComboBoxChange
  end
  object ButtonApply: TButton
    Left = 96
    Top = 200
    Width = 57
    Height = 17
    Caption = 'Apply'
    TabOrder = 4
    OnClick = ButtonApplyClick
  end
  object EditMinAngle: TEdit
    Left = 104
    Top = 8
    Width = 49
    Height = 21
    TabOrder = 5
    OnChange = EditChange
  end
  object EditMaxAngle: TEdit
    Left = 104
    Top = 32
    Width = 49
    Height = 21
    TabOrder = 6
    OnChange = EditChange
  end
  object EditProbability: TEdit
    Left = 104
    Top = 56
    Width = 121
    Height = 21
    TabOrder = 7
    OnChange = EditChange
  end
end

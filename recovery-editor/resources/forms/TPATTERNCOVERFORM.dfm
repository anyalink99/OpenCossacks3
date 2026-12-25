object PatternCoverForm: TPatternCoverForm
  Left = 911
  Top = 155
  BorderStyle = bsToolWindow
  Caption = 'Pattern Cover'
  ClientHeight = 446
  ClientWidth = 354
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
  object LabelPatternName: TLabel
    Left = 8
    Top = 11
    Width = 65
    Height = 13
    Caption = 'Pattern Name'
  end
  object LabelMinHeight: TLabel
    Left = 20
    Top = 35
    Width = 51
    Height = 13
    Caption = 'Min Height'
  end
  object LabelMaxHeight: TLabel
    Left = 17
    Top = 59
    Width = 54
    Height = 13
    Caption = 'Max Height'
  end
  object LabelFrequency: TLabel
    Left = 21
    Top = 83
    Width = 50
    Height = 13
    Caption = 'Frequency'
  end
  object LabelMaxMapCount: TLabel
    Left = 20
    Top = 107
    Width = 52
    Height = 13
    Caption = 'Map Count'
  end
  object LabelMaxAngle: TLabel
    Left = 22
    Top = 179
    Width = 50
    Height = 13
    Caption = 'Max Angle'
  end
  object LabelMaxBorderCount: TLabel
    Left = 11
    Top = 131
    Width = 62
    Height = 13
    Caption = 'Border Count'
  end
  object LabelMinDeltaHeight: TLabel
    Left = 27
    Top = 203
    Width = 45
    Height = 13
    Caption = 'Min Delta'
  end
  object LabelMaxObjectAngle: TLabel
    Left = 3
    Top = 275
    Width = 69
    Height = 13
    Caption = 'Max Obj Angle'
  end
  object LabelMaxDeltaHeight: TLabel
    Left = 24
    Top = 227
    Width = 48
    Height = 13
    Caption = 'Max Delta'
  end
  object LabelMinObjectAngle: TLabel
    Left = 6
    Top = 250
    Width = 66
    Height = 13
    Caption = 'Min Obj Angle'
  end
  object LabelMinAngle: TLabel
    Left = 24
    Top = 154
    Width = 47
    Height = 13
    Caption = 'Min Angle'
  end
  object EditMinHeight: TEdit
    Left = 80
    Top = 32
    Width = 97
    Height = 21
    TabOrder = 0
    OnChange = EditChange
  end
  object EditMaxHeight: TEdit
    Left = 80
    Top = 56
    Width = 97
    Height = 21
    TabOrder = 1
    OnChange = EditChange
  end
  object EditFrequency: TEdit
    Left = 80
    Top = 80
    Width = 97
    Height = 21
    TabOrder = 2
    OnChange = EditChange
  end
  object EditMaxMapCount: TEdit
    Left = 80
    Top = 104
    Width = 97
    Height = 21
    TabOrder = 3
    OnChange = EditChange
  end
  object EditMaxAngle: TEdit
    Left = 80
    Top = 176
    Width = 97
    Height = 21
    TabOrder = 4
    OnChange = EditChange
  end
  object CheckBoxOnMap: TCheckBox
    Left = 16
    Top = 304
    Width = 129
    Height = 17
    Caption = 'On Map'
    TabOrder = 5
  end
  object CheckBoxOnBorder: TCheckBox
    Left = 16
    Top = 320
    Width = 129
    Height = 17
    Caption = 'On Border'
    TabOrder = 6
  end
  object ButtonApply: TButton
    Left = 184
    Top = 256
    Width = 65
    Height = 25
    Caption = 'Apply'
    TabOrder = 7
    OnClick = ButtonApplyClick
  end
  object ComboBoxPatternName: TComboBox
    Left = 80
    Top = 8
    Width = 209
    Height = 21
    ItemHeight = 13
    TabOrder = 8
    OnChange = ComboBoxPatternNameChange
  end
  object CheckBoxNoIntersect: TCheckBox
    Left = 16
    Top = 336
    Width = 129
    Height = 17
    Caption = 'No Intersect'
    TabOrder = 9
  end
  object GroupBoxLocalZones: TGroupBox
    Left = 184
    Top = 32
    Width = 161
    Height = 217
    Caption = 'Local Zones'
    TabOrder = 10
    object LabelLocalZones: TLabel
      Left = 14
      Top = 16
      Width = 78
      Height = 13
      Caption = 'Local Zones List'
    end
    object LabelLocalZoneFrequency: TLabel
      Left = 15
      Top = 139
      Width = 50
      Height = 13
      Caption = 'Frequency'
    end
    object ListBoxLocalZones: TListBox
      Left = 16
      Top = 32
      Width = 137
      Height = 97
      ItemHeight = 13
      TabOrder = 0
      OnClick = ListBoxLocalZonesClick
    end
    object EditLocalZoneFrequency: TEdit
      Left = 72
      Top = 136
      Width = 81
      Height = 21
      TabOrder = 1
      OnChange = EditChange
    end
    object ComboBoxLocalZones: TComboBox
      Left = 8
      Top = 164
      Width = 145
      Height = 21
      ItemHeight = 13
      TabOrder = 2
      OnChange = ComboBoxLocalZonesChange
    end
    object ButtonAddLocalZone: TButton
      Left = 8
      Top = 192
      Width = 49
      Height = 17
      Caption = 'Add'
      TabOrder = 3
      OnClick = ButtonAddLocalZoneClick
    end
    object ButtonDeleteLocalZone: TButton
      Left = 64
      Top = 192
      Width = 49
      Height = 17
      Caption = 'Delete'
      TabOrder = 4
      OnClick = ButtonDeleteLocalZoneClick
    end
  end
  object CheckBoxNoObjectsOnBorder: TCheckBox
    Left = 16
    Top = 352
    Width = 129
    Height = 17
    Caption = 'No Objects On Border'
    TabOrder = 11
  end
  object EditMaxBorderCount: TEdit
    Left = 80
    Top = 128
    Width = 97
    Height = 21
    TabOrder = 12
    OnChange = EditChange
  end
  object EditMinDeltaHeight: TEdit
    Left = 80
    Top = 200
    Width = 97
    Height = 21
    TabOrder = 13
    OnChange = EditChange
  end
  object CheckBoxBorderIntersect: TCheckBox
    Left = 16
    Top = 368
    Width = 129
    Height = 17
    Caption = 'Border Intersect'
    TabOrder = 14
  end
  object CheckBoxObjectAngleEnabled: TCheckBox
    Left = 16
    Top = 384
    Width = 129
    Height = 17
    Caption = 'Object Angle'
    TabOrder = 15
  end
  object EditMaxObjectAngle: TEdit
    Left = 80
    Top = 272
    Width = 97
    Height = 21
    TabOrder = 16
    OnChange = EditChange
  end
  object EditMaxDeltaHeight: TEdit
    Left = 80
    Top = 224
    Width = 97
    Height = 21
    TabOrder = 17
    OnChange = EditChange
  end
  object CheckBoxLastStand: TCheckBox
    Left = 16
    Top = 400
    Width = 129
    Height = 17
    Caption = 'Last Stand'
    TabOrder = 18
  end
  object EditMinObjectAngle: TEdit
    Left = 80
    Top = 248
    Width = 97
    Height = 21
    TabOrder = 19
    OnChange = EditChange
  end
  object EditMinAngle: TEdit
    Left = 80
    Top = 152
    Width = 97
    Height = 21
    TabOrder = 20
    OnChange = EditChange
  end
  object CheckBoxRandomAngle: TCheckBox
    Left = 16
    Top = 416
    Width = 129
    Height = 17
    Caption = 'Random Angle'
    TabOrder = 21
  end
end

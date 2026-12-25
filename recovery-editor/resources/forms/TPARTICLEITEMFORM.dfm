object ParticleItemForm: TParticleItemForm
  Left = 705
  Top = 193
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'ParticleItem'
  ClientHeight = 597
  ClientWidth = 204
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelName: TLabel
    Left = 8
    Top = 8
    Width = 28
    Height = 13
    Caption = 'Name'
  end
  object LabelWidth: TLabel
    Left = 8
    Top = 56
    Width = 28
    Height = 13
    Caption = 'Width'
  end
  object LabelHeight: TLabel
    Left = 8
    Top = 80
    Width = 31
    Height = 13
    Caption = 'Height'
  end
  object LabelAlphaChannel: TLabel
    Left = 8
    Top = 104
    Width = 66
    Height = 13
    Caption = 'AlphaChannel'
  end
  object LabelRotation: TLabel
    Left = 8
    Top = 216
    Width = 40
    Height = 13
    Caption = 'Rotation'
  end
  object LabelRotationSpeed: TLabel
    Left = 8
    Top = 240
    Width = 71
    Height = 13
    Caption = 'RotationSpeed'
  end
  object LabelSpiralRotatingRadius: TLabel
    Left = 8
    Top = 264
    Width = 99
    Height = 13
    Caption = 'SpiralRotatingRadius'
  end
  object LabelSpiralRotatingSpeed: TLabel
    Left = 8
    Top = 288
    Width = 97
    Height = 13
    Caption = 'SpiralRotatingSpeed'
  end
  object LabelWeatherStart: TLabel
    Left = 8
    Top = 336
    Width = 63
    Height = 13
    Caption = 'WeatherStart'
  end
  object LabelWeatherEnd: TLabel
    Left = 8
    Top = 360
    Width = 60
    Height = 13
    Caption = 'WeatherEnd'
  end
  object LabelMonthStart: TLabel
    Left = 8
    Top = 384
    Width = 52
    Height = 13
    Caption = 'MonthStart'
  end
  object LabelMonthEnd: TLabel
    Left = 8
    Top = 408
    Width = 49
    Height = 13
    Caption = 'MonthEnd'
  end
  object LabelSpeed: TLabel
    Left = 8
    Top = 432
    Width = 31
    Height = 13
    Caption = 'Speed'
  end
  object LabelCount: TLabel
    Left = 8
    Top = 456
    Width = 28
    Height = 13
    Caption = 'Count'
  end
  object LabelCreatingCubeStart: TLabel
    Left = 8
    Top = 480
    Width = 86
    Height = 13
    Caption = 'CreatingCubeStart'
  end
  object LabelCreatingCubeEnd: TLabel
    Left = 8
    Top = 504
    Width = 83
    Height = 13
    Caption = 'CreatingCubeEnd'
  end
  object LabelMoveDirection: TLabel
    Left = 8
    Top = 528
    Width = 69
    Height = 13
    Caption = 'MoveDirection'
  end
  object LabelCurrentDirection: TLabel
    Left = 8
    Top = 552
    Width = 76
    Height = 13
    Caption = 'CurrentDirection'
  end
  object LabelLibMaterialName: TLabel
    Left = 8
    Top = 32
    Width = 79
    Height = 13
    Caption = 'LibMaterialName'
  end
  object LabelBillboardType: TLabel
    Left = 8
    Top = 312
    Width = 64
    Height = 13
    Caption = 'BillboardType'
  end
  object LabelCameraSpeedFactor: TLabel
    Left = 9
    Top = 574
    Width = 97
    Height = 13
    Caption = 'CameraSpeedFactor'
  end
  object EditName: TEdit
    Left = 112
    Top = 8
    Width = 89
    Height = 21
    TabOrder = 0
    Text = 'Name'
    OnChange = EditNameChange
  end
  object EditWidth: TEdit
    Left = 112
    Top = 56
    Width = 89
    Height = 21
    TabOrder = 1
    Text = 'Width'
    OnChange = EditWidthChange
  end
  object EditHeight: TEdit
    Left = 112
    Top = 80
    Width = 89
    Height = 21
    TabOrder = 2
    Text = 'Height'
    OnChange = EditHeightChange
  end
  object EditAlphaChannel: TEdit
    Left = 112
    Top = 104
    Width = 89
    Height = 21
    TabOrder = 3
    Text = 'AlphaChannel'
    OnChange = EditAlphaChannelChange
  end
  object CheckBoxNoZWrite: TCheckBox
    Left = 8
    Top = 128
    Width = 193
    Height = 17
    Alignment = taLeftJustify
    Caption = 'NoZWrite'
    TabOrder = 4
    OnClick = CheckBoxNoZWriteClick
  end
  object CheckBoxMirrorU: TCheckBox
    Left = 8
    Top = 144
    Width = 193
    Height = 17
    Alignment = taLeftJustify
    Caption = 'MirrorU'
    TabOrder = 5
    OnClick = CheckBoxMirrorUClick
  end
  object CheckBoxMirrorV: TCheckBox
    Left = 8
    Top = 160
    Width = 193
    Height = 17
    Alignment = taLeftJustify
    Caption = 'MirrorV'
    TabOrder = 6
    OnClick = CheckBoxMirrorVClick
  end
  object CheckBoxWindInteraction: TCheckBox
    Left = 8
    Top = 176
    Width = 193
    Height = 17
    Alignment = taLeftJustify
    Caption = 'WindInteraction'
    TabOrder = 7
    OnClick = CheckBoxWindInteractionClick
  end
  object CheckBoxWeatherInteraction: TCheckBox
    Left = 8
    Top = 192
    Width = 193
    Height = 17
    Alignment = taLeftJustify
    Caption = 'WeatherInteraction'
    TabOrder = 8
    OnClick = CheckBoxWeatherInteractionClick
  end
  object EditRotation: TEdit
    Left = 112
    Top = 216
    Width = 89
    Height = 21
    TabOrder = 9
    Text = 'Rotation'
    OnChange = EditRotationChange
  end
  object EditRotationSpeed: TEdit
    Left = 112
    Top = 240
    Width = 89
    Height = 21
    TabOrder = 10
    Text = 'RotationSpeed'
    OnChange = EditRotationSpeedChange
  end
  object EditSpiralRotatingRadius: TEdit
    Left = 112
    Top = 264
    Width = 89
    Height = 21
    TabOrder = 11
    Text = 'SpiralRotatingRadius'
    OnChange = EditSpiralRotatingRadiusChange
  end
  object EditSpiralRotatingSpeed: TEdit
    Left = 112
    Top = 288
    Width = 89
    Height = 21
    TabOrder = 12
    Text = 'SpiralRotatingSpeed'
    OnChange = EditSpiralRotatingSpeedChange
  end
  object EditWeatherStart: TEdit
    Left = 112
    Top = 336
    Width = 73
    Height = 21
    TabOrder = 13
    Text = '0'
    OnChange = EditWeatherStartChange
  end
  object UpDownWeatherStart: TUpDown
    Left = 185
    Top = 336
    Width = 15
    Height = 21
    Associate = EditWeatherStart
    TabOrder = 14
  end
  object EditWeatherEnd: TEdit
    Left = 112
    Top = 360
    Width = 73
    Height = 21
    TabOrder = 15
    Text = '0'
    OnChange = EditWeatherEndChange
  end
  object UpDownWeatherEnd: TUpDown
    Left = 185
    Top = 360
    Width = 15
    Height = 21
    Associate = EditWeatherEnd
    TabOrder = 16
  end
  object EditMonthStart: TEdit
    Left = 112
    Top = 384
    Width = 73
    Height = 21
    TabOrder = 17
    Text = '1'
    OnChange = EditMonthStartChange
  end
  object UpDownMonthStart: TUpDown
    Left = 185
    Top = 384
    Width = 15
    Height = 21
    Associate = EditMonthStart
    Min = 1
    Max = 12
    Position = 1
    TabOrder = 18
  end
  object EditMonthEnd: TEdit
    Left = 112
    Top = 408
    Width = 73
    Height = 21
    TabOrder = 19
    Text = '1'
    OnChange = EditMonthEndChange
  end
  object UpDownMonthEnd: TUpDown
    Left = 185
    Top = 408
    Width = 15
    Height = 21
    Associate = EditMonthEnd
    Min = 1
    Max = 12
    Position = 1
    TabOrder = 20
  end
  object EditSpeed: TEdit
    Left = 112
    Top = 432
    Width = 89
    Height = 21
    TabOrder = 21
    Text = 'Speed'
    OnChange = EditSpeedChange
  end
  object EditCount: TEdit
    Left = 112
    Top = 456
    Width = 73
    Height = 21
    TabOrder = 22
    Text = '0'
    OnChange = EditCountChange
  end
  object UpDownCount: TUpDown
    Left = 185
    Top = 456
    Width = 15
    Height = 21
    Associate = EditCount
    Max = 32000
    Increment = 100
    TabOrder = 23
  end
  object EditCreatingCubeStart: TEdit
    Left = 112
    Top = 480
    Width = 73
    Height = 21
    ReadOnly = True
    TabOrder = 24
    Text = 'CreatingCubeStart'
  end
  object ButtonCreatingCubeStart: TButton
    Left = 185
    Top = 481
    Width = 17
    Height = 20
    Caption = '...'
    TabOrder = 25
    OnClick = ButtonCreatingCubeStartClick
  end
  object EditCreatingCubeEnd: TEdit
    Left = 112
    Top = 504
    Width = 73
    Height = 21
    ReadOnly = True
    TabOrder = 26
    Text = 'CreatingCubeEnd'
  end
  object ButtonCreatingCubeEnd: TButton
    Left = 185
    Top = 505
    Width = 17
    Height = 20
    Caption = '...'
    TabOrder = 27
    OnClick = ButtonCreatingCubeEndClick
  end
  object EditMoveDirection: TEdit
    Left = 112
    Top = 528
    Width = 73
    Height = 21
    ReadOnly = True
    TabOrder = 28
    Text = 'MoveDirection'
  end
  object ButtonMoveDirection: TButton
    Left = 185
    Top = 529
    Width = 17
    Height = 20
    Caption = '...'
    TabOrder = 29
    OnClick = ButtonMoveDirectionClick
  end
  object EditCurrentDirection: TEdit
    Left = 112
    Top = 552
    Width = 73
    Height = 21
    ReadOnly = True
    TabOrder = 30
    Text = 'CurrentDirection'
  end
  object ButtonCurrentDirection: TButton
    Left = 185
    Top = 553
    Width = 17
    Height = 20
    Caption = '...'
    TabOrder = 31
    OnClick = ButtonCurrentDirectionClick
  end
  object ComboBoxLibMaterialName: TComboBox
    Left = 112
    Top = 32
    Width = 89
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 32
    OnChange = ComboBoxLibMaterialNameChange
  end
  object ComboBoxBillboardType: TComboBox
    Left = 112
    Top = 312
    Width = 89
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 33
    OnChange = ComboBoxBillboardTypeChange
    Items.Strings = (
      'btNone'
      'btBillboard'
      'btYOnly')
  end
  object EditCameraSpeedFactor: TEdit
    Left = 112
    Top = 574
    Width = 89
    Height = 21
    TabOrder = 34
    OnChange = EditCameraSpeedFactorChange
  end
end

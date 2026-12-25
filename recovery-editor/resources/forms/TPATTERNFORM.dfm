object PatternForm: TPatternForm
  Left = 945
  Top = 128
  BorderStyle = bsToolWindow
  Caption = 'Pattern'
  ClientHeight = 710
  ClientWidth = 206
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelSmoothRadius: TLabel
    Left = 30
    Top = 122
    Width = 33
    Height = 13
    Caption = 'Radius'
  end
  object LabelSmoothFacktor: TLabel
    Left = 30
    Top = 146
    Width = 30
    Height = 13
    Caption = 'Factor'
  end
  object LabelHeightFieldMin: TLabel
    Left = 16
    Top = 208
    Width = 73
    Height = 13
    Caption = 'HeightFieldMin:'
  end
  object LabelHeightFieldMax: TLabel
    Left = 16
    Top = 192
    Width = 76
    Height = 13
    Caption = 'HeightFieldMax:'
  end
  object LabelHeightFieldOffset: TLabel
    Left = 16
    Top = 228
    Width = 84
    Height = 13
    Caption = 'HeightFieldOffset:'
  end
  object LabelHeightFieldMaxValue: TLabel
    Left = 112
    Top = 192
    Width = 126
    Height = 13
    Caption = 'LabelHeightFieldMaxValue'
  end
  object LabelHeightFieldMinValue: TLabel
    Left = 112
    Top = 208
    Width = 123
    Height = 13
    Caption = 'LabelHeightFieldMinValue'
  end
  object LabelHeightFieldMinScale: TLabel
    Left = 32
    Top = 296
    Width = 44
    Height = 13
    Caption = 'MinScale'
  end
  object LabelHeightFieldMaxScale: TLabel
    Left = 32
    Top = 272
    Width = 47
    Height = 13
    Caption = 'MaxScale'
  end
  object LabelHeightFieldScale: TLabel
    Left = 16
    Top = 320
    Width = 27
    Height = 13
    Caption = 'Scale'
  end
  object LabelNativeSeason: TLabel
    Left = 0
    Top = 619
    Width = 67
    Height = 13
    Caption = 'NativeSeason'
  end
  object LabelTerrainScale: TLabel
    Left = 16
    Top = 344
    Width = 63
    Height = 13
    Caption = 'Terrain Scale'
  end
  object LabelObjectsScale: TLabel
    Left = 16
    Top = 368
    Width = 66
    Height = 13
    Caption = 'Objects Scale'
  end
  object LabelRotationAngle: TLabel
    Left = 16
    Top = 392
    Width = 70
    Height = 13
    Caption = 'Rotation Angle'
  end
  object LabelOffsetX: TLabel
    Left = 16
    Top = 416
    Width = 35
    Height = 13
    Caption = 'OffsetX'
  end
  object LabelOffsetZ: TLabel
    Left = 16
    Top = 440
    Width = 35
    Height = 13
    Caption = 'OffsetZ'
  end
  object LabelHeightFieldSmoothOffset: TLabel
    Left = 32
    Top = 170
    Width = 67
    Height = 13
    Caption = 'Smooth Offset'
  end
  object CheckBoxGameObjectsStand: TCheckBox
    Left = 0
    Top = 0
    Width = 201
    Height = 17
    Caption = 'GameObjectsStand'
    TabOrder = 0
    OnClick = CheckBoxGameObjectsStandClick
  end
  object CheckBoxTilesStand: TCheckBox
    Left = 0
    Top = 32
    Width = 201
    Height = 17
    Caption = 'TilesStand'
    TabOrder = 1
    OnClick = CheckBoxTilesStandClick
  end
  object CheckBoxHeightFieldStand: TCheckBox
    Left = 0
    Top = 48
    Width = 201
    Height = 17
    Caption = 'HeightFieldStand'
    TabOrder = 2
    OnClick = CheckBoxHeightFieldStandClick
  end
  object CheckBoxHeightFieldReplace: TCheckBox
    Left = 15
    Top = 64
    Width = 194
    Height = 17
    Caption = 'HeightFieldReplace'
    TabOrder = 3
    OnClick = CheckBoxHeightFieldReplaceClick
  end
  object CheckBoxPatternMaskStand: TCheckBox
    Left = -1
    Top = 536
    Width = 201
    Height = 17
    Caption = 'PatternMaskStand'
    TabOrder = 4
    OnClick = CheckBoxPatternMaskStandClick
  end
  object CheckBoxHeightFieldSmooth: TCheckBox
    Left = 15
    Top = 103
    Width = 193
    Height = 17
    Caption = 'HeightFieldSmooth'
    TabOrder = 5
    OnClick = CheckBoxHeightFieldSmoothClick
  end
  object TrackBarHeightFieldSmoothRadius: TTrackBar
    Left = 64
    Top = 120
    Width = 142
    Height = 17
    Max = 20
    Min = 1
    Position = 1
    TabOrder = 6
    ThumbLength = 10
    OnChange = TrackBarHeightFieldSmoothRadiusChange
  end
  object TrackBarHeightFieldSmoothFactor: TTrackBar
    Left = 64
    Top = 144
    Width = 142
    Height = 17
    Max = 20
    Min = 1
    Position = 1
    TabOrder = 7
    ThumbLength = 10
    OnChange = TrackBarHeightFieldSmoothFactorChange
  end
  object EditHeightFieldOffset: TEdit
    Left = 112
    Top = 224
    Width = 73
    Height = 21
    TabOrder = 8
    Text = 'EditHeightFieldOffset'
    OnChange = EditHeightFieldOffsetChange
  end
  object CheckBoxPatternMaskReverceStand: TCheckBox
    Left = 0
    Top = 552
    Width = 193
    Height = 17
    Caption = 'PatternMaskReverceStand'
    TabOrder = 9
    OnClick = CheckBoxPatternMaskReverceStandClick
  end
  object CheckBoxHeightFieldUseRndScale: TCheckBox
    Left = 16
    Top = 248
    Width = 89
    Height = 17
    Caption = 'UseRndScale'
    TabOrder = 10
    OnClick = CheckBoxHeightFieldUseRndScaleClick
  end
  object EditHeightFieldMinScale: TEdit
    Left = 88
    Top = 296
    Width = 73
    Height = 21
    TabOrder = 11
    Text = 'EditHeightFieldMinScale'
    OnChange = EditHeightFieldMinScaleChange
  end
  object EditHeightFieldMaxScale: TEdit
    Left = 88
    Top = 272
    Width = 73
    Height = 21
    TabOrder = 12
    Text = 'EditHeightFieldMaxScale'
    OnChange = EditHeightFieldMaxScaleChange
  end
  object EditHeightFieldScale: TEdit
    Left = 48
    Top = 320
    Width = 73
    Height = 21
    TabOrder = 13
    Text = 'EditHeightFieldScale'
    OnChange = EditHeightFieldScaleChange
  end
  object CheckBoxCollisionStand: TCheckBox
    Left = 0
    Top = 568
    Width = 97
    Height = 17
    Caption = 'CollisionStand'
    TabOrder = 14
    OnClick = CheckBoxCollisionStandClick
  end
  object ComboBoxNativeSeason: TComboBox
    Left = 72
    Top = 616
    Width = 129
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    ItemIndex = 0
    TabOrder = 15
    Text = 'Summer '
    OnChange = ComboBoxNativeSeasonChange
    Items.Strings = (
      'Summer '
      'Autumn '
      'Winter '
      'Spring ')
  end
  object CheckBoxSummer: TCheckBox
    Left = 0
    Top = 640
    Width = 97
    Height = 17
    Caption = 'Summer'
    TabOrder = 16
    OnClick = CheckBoxSummerClick
  end
  object CheckBoxAutumn: TCheckBox
    Left = 0
    Top = 656
    Width = 97
    Height = 17
    Caption = 'Autumn'
    TabOrder = 17
    OnClick = CheckBoxAutumnClick
  end
  object CheckBoxWinter: TCheckBox
    Left = 0
    Top = 672
    Width = 97
    Height = 17
    Caption = 'Winter'
    TabOrder = 18
    OnClick = CheckBoxWinterClick
  end
  object CheckBoxSpring: TCheckBox
    Left = 0
    Top = 688
    Width = 97
    Height = 17
    Caption = 'Spring'
    TabOrder = 19
    OnClick = CheckBoxSpringClick
  end
  object CheckBoxHeightFieldReplaceForWater: TCheckBox
    Left = 15
    Top = 83
    Width = 186
    Height = 17
    Caption = 'HeightFieldReplaceForWater'
    TabOrder = 20
    OnClick = CheckBoxHeightFieldReplaceForWaterClick
  end
  object CheckBoxChangeSeason: TCheckBox
    Left = 0
    Top = 592
    Width = 97
    Height = 17
    Caption = 'ChangeSeason'
    TabOrder = 21
    OnClick = CheckBoxChangeSeasonClick
  end
  object EditTerrainScale: TEdit
    Left = 88
    Top = 344
    Width = 73
    Height = 21
    TabOrder = 22
    Text = 'EditHeightFieldScale'
    OnChange = EditTerrainScaleChange
  end
  object EditObjectsScale: TEdit
    Left = 88
    Top = 368
    Width = 73
    Height = 21
    TabOrder = 23
    Text = 'EditObjectsScale'
    OnChange = EditObjectsScaleChange
  end
  object EditRotationAngle: TEdit
    Left = 88
    Top = 392
    Width = 73
    Height = 21
    TabOrder = 24
    Text = 'EditRotationAngle'
    OnChange = EditRotationAngleChange
  end
  object EditOffsetX: TEdit
    Left = 56
    Top = 416
    Width = 73
    Height = 21
    TabOrder = 25
    Text = 'EditOffsetX'
    OnChange = EditOffsetXChange
  end
  object EditOffsetZ: TEdit
    Left = 56
    Top = 440
    Width = 73
    Height = 21
    TabOrder = 26
    Text = 'EditOffsetZ'
    OnChange = EditOffsetZChange
  end
  object CheckBoxObjectsOffset: TCheckBox
    Left = 0
    Top = 464
    Width = 201
    Height = 17
    Caption = 'ObjectsOffset'
    TabOrder = 27
    OnClick = CheckBoxObjectsOffsetClick
  end
  object CheckBoxIgnoreMatrix: TCheckBox
    Left = 0
    Top = 496
    Width = 201
    Height = 17
    Caption = 'IgnoreMatrix'
    TabOrder = 28
    OnClick = CheckBoxIgnoreMatrixClick
  end
  object EditHeightFieldSmoothOffset: TEdit
    Left = 112
    Top = 168
    Width = 73
    Height = 21
    TabOrder = 29
    Text = 'EditHeightFieldSmoothOffset'
    OnChange = EditHeightFieldSmoothOffsetChange
  end
  object CheckBoxDecalsStand: TCheckBox
    Left = 0
    Top = 16
    Width = 201
    Height = 17
    Caption = 'DecalsStand'
    TabOrder = 30
    OnClick = CheckBoxDecalsStandClick
  end
  object CheckBoxObjectsHeightOffset: TCheckBox
    Left = 0
    Top = 480
    Width = 201
    Height = 17
    Caption = 'ObjectsHeightOffset'
    TabOrder = 31
    OnClick = CheckBoxObjectsHeightOffsetClick
  end
  object CheckBoxObjectsAutoOffset: TCheckBox
    Left = 0
    Top = 512
    Width = 201
    Height = 17
    Caption = 'ObjectsAutoOffset'
    TabOrder = 32
    OnClick = CheckBoxObjectsAutoOffsetClick
  end
end

object FormClimaticZones: TFormClimaticZones
  Left = 311
  Top = 111
  AutoScroll = False
  Caption = 'ClimaticZones'
  ClientHeight = 676
  ClientWidth = 885
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuSettings
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object LabelPlayerName: TLabel
    Left = 648
    Top = 128
    Width = 58
    Height = 13
    Caption = 'Player name'
  end
  object LabelPlayerRace: TLabel
    Left = 648
    Top = 152
    Width = 53
    Height = 13
    Caption = 'Player race'
  end
  object LabelEnabledObjects: TLabel
    Left = 552
    Top = 192
    Width = 76
    Height = 13
    Caption = 'Enabled objects'
  end
  object LabelDisabledObjects: TLabel
    Left = 760
    Top = 192
    Width = 78
    Height = 13
    Caption = 'Disabled objects'
  end
  object LabelMask: TLabel
    Left = 344
    Top = 16
    Width = 121
    Height = 13
    Caption = 'Flora and animals settings'
  end
  object LabelWorld: TLabel
    Left = 88
    Top = 24
    Width = 60
    Height = 13
    Caption = 'Map settings'
  end
  object StringGridMask: TStringGrid
    Left = 296
    Top = 40
    Width = 209
    Height = 209
    TabStop = False
    DefaultColWidth = 40
    DefaultRowHeight = 40
    FixedCols = 0
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
    TabOrder = 7
    OnSelectCell = StringGridMaskSelectCell
  end
  object ButtonSetClimaticZones: TButton
    Left = 664
    Top = 552
    Width = 145
    Height = 81
    Caption = 'Set climatic zone'
    TabOrder = 8
    OnClick = ButtonSetClimaticZonesClick
  end
  object ComboBoxPlayerName: TComboBox
    Left = 720
    Top = 128
    Width = 121
    Height = 19
    Style = csOwnerDrawFixed
    ItemHeight = 13
    TabOrder = 0
    OnChange = ComboBoxPlayerNameChange
  end
  object ListBoxEnabledObjects: TListBox
    Left = 536
    Top = 216
    Width = 121
    Height = 153
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 2
    OnClick = ListBoxEnabledObjectsClick
  end
  object ListBoxDisabledObjects: TListBox
    Left = 744
    Top = 216
    Width = 121
    Height = 153
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 3
    OnClick = ListBoxDisabledObjectsClick
  end
  object EditPlayerRace: TEdit
    Left = 720
    Top = 152
    Width = 121
    Height = 21
    TabOrder = 1
    OnChange = EditPlayerRaceChange
  end
  object ButtonExcludeObject: TButton
    Left = 680
    Top = 240
    Width = 49
    Height = 17
    Caption = '-->'
    TabOrder = 9
    OnClick = ButtonExcludeObjectClick
  end
  object ButtonIncludeObject: TButton
    Left = 680
    Top = 272
    Width = 49
    Height = 17
    Caption = '<--'
    TabOrder = 10
    OnClick = ButtonIncludeObjectClick
  end
  object ButtonExcludeAllObjects: TButton
    Left = 680
    Top = 304
    Width = 49
    Height = 17
    Caption = '-->>'
    TabOrder = 11
    OnClick = ButtonExcludeAllObjectsClick
  end
  object ButtonIncludeAllObjects: TButton
    Left = 680
    Top = 336
    Width = 49
    Height = 17
    Caption = '<<--'
    TabOrder = 12
    OnClick = ButtonIncludeAllObjectsClick
  end
  object GroupBoxFloraSettings: TGroupBox
    Left = 288
    Top = 384
    Width = 585
    Height = 121
    Caption = 'Flora settings'
    TabOrder = 5
    TabStop = True
    object LabelForestFrequency: TLabel
      Left = 8
      Top = 32
      Width = 88
      Height = 13
      Caption = 'Frequency on map'
    end
    object LabelLocalDensity: TLabel
      Left = 8
      Top = 56
      Width = 109
      Height = 13
      Caption = 'Density of units in zone'
    end
    object LabelUnitZoneSize: TLabel
      Left = 8
      Top = 80
      Width = 66
      Height = 13
      Caption = 'Unit zone size'
    end
    object LabelGroveFrequency: TLabel
      Left = 208
      Top = 32
      Width = 117
      Height = 13
      Caption = 'Grove frequency on map'
    end
    object LabelGroveLocalDensity: TLabel
      Left = 208
      Top = 56
      Width = 113
      Height = 13
      Caption = 'Density of units in grove'
    end
    object LabelGroveUnitZoneSize: TLabel
      Left = 208
      Top = 80
      Width = 50
      Height = 13
      Caption = 'Grove size'
    end
    object LabelMaxSingleNumber: TLabel
      Left = 416
      Top = 48
      Width = 45
      Height = 13
      Caption = 'Max units'
    end
    object LabelMinSingleNumber: TLabel
      Left = 416
      Top = 72
      Width = 42
      Height = 13
      Caption = 'Min units'
    end
    object LabelSingleFrequency: TLabel
      Left = 416
      Top = 24
      Width = 88
      Height = 13
      Caption = 'Frequency on map'
    end
    object LabelSingleLocalDensity: TLabel
      Left = 416
      Top = 96
      Width = 67
      Height = 13
      Caption = 'Units distance'
    end
    object EditForestFrequency: TEdit
      Left = 144
      Top = 24
      Width = 33
      Height = 21
      TabOrder = 0
      OnExit = EditForestFrequencyExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownForestFrequency: TUpDown
      Left = 176
      Top = 24
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 10
      OnChangingEx = UpDownForestFrequencyChangingEx
    end
    object EditLocalDensity: TEdit
      Left = 144
      Top = 48
      Width = 33
      Height = 21
      TabOrder = 1
      OnExit = EditLocalDensityExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownLocalDensity: TUpDown
      Left = 176
      Top = 48
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 11
      OnChangingEx = UpDownLocalDensityChangingEx
    end
    object EditUnitZoneSize: TEdit
      Left = 144
      Top = 72
      Width = 33
      Height = 21
      TabOrder = 2
      OnExit = EditUnitZoneSizeExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownUnitZoneSize: TUpDown
      Left = 176
      Top = 72
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 12
      OnChangingEx = UpDownUnitZoneSizeChangingEx
    end
    object EditGroveFrequency: TEdit
      Left = 352
      Top = 24
      Width = 33
      Height = 21
      TabOrder = 3
      OnExit = EditGroveFrequencyExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownGroveFrequency: TUpDown
      Left = 384
      Top = 24
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 13
      OnChangingEx = UpDownGroveFrequencyChangingEx
    end
    object UpDownGroveLocalDensity: TUpDown
      Left = 384
      Top = 48
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 14
      OnChangingEx = UpDownGroveLocalDensityChangingEx
    end
    object UpDownGroveUnitZoneSize: TUpDown
      Left = 384
      Top = 72
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 15
      OnChangingEx = UpDownGroveUnitZoneSizeChangingEx
    end
    object EditGroveLocalDensity: TEdit
      Left = 352
      Top = 48
      Width = 33
      Height = 21
      TabOrder = 4
      OnExit = EditGroveLocalDensityExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object EditGroveUnitZoneSize: TEdit
      Left = 352
      Top = 72
      Width = 33
      Height = 21
      TabOrder = 5
      OnExit = EditGroveUnitZoneSizeExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object EditMinSingleNumber: TEdit
      Left = 512
      Top = 64
      Width = 41
      Height = 21
      TabOrder = 8
      OnExit = EditMinSingleNumberExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object EditMaxSingleNumber: TEdit
      Left = 512
      Top = 40
      Width = 41
      Height = 21
      TabOrder = 7
      OnExit = EditMaxSingleNumberExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownMinSingleNumber: TUpDown
      Left = 552
      Top = 64
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 16
      OnChangingEx = UpDownMinSingleNumberChangingEx
    end
    object UpDownMaxSingleNumber: TUpDown
      Left = 552
      Top = 40
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 17
      OnChangingEx = UpDownMaxSingleNumberChangingEx
    end
    object EditSingleFrequency: TEdit
      Left = 512
      Top = 16
      Width = 41
      Height = 21
      TabOrder = 6
      OnExit = EditSingleFrequencyExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownSingleFrequency: TUpDown
      Left = 552
      Top = 16
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 18
      OnChangingEx = UpDownSingleFrequencyChangingEx
    end
    object EditSingleLocalDensity: TEdit
      Left = 512
      Top = 88
      Width = 41
      Height = 21
      TabOrder = 9
      OnExit = EditSingleLocalDensityExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownSingleLocalDensity: TUpDown
      Left = 552
      Top = 88
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 19
      OnChangingEx = UpDownSingleLocalDensityChangingEx
    end
  end
  object GroupBoxSelectFloraZones: TGroupBox
    Left = 376
    Top = 280
    Width = 129
    Height = 81
    Caption = 'Select flora zones'
    TabOrder = 4
    object CheckBoxForestZone: TCheckBox
      Left = 8
      Top = 24
      Width = 57
      Height = 17
      Caption = 'Forest'
      Color = clBtnFace
      ParentColor = False
      TabOrder = 0
      OnClick = CheckBoxForestZoneClick
    end
    object CheckBoxGroveZone: TCheckBox
      Left = 8
      Top = 48
      Width = 57
      Height = 17
      Caption = 'Grove'
      TabOrder = 1
      OnClick = CheckBoxGroveZoneClick
    end
    object CheckBoxShrubsZone: TCheckBox
      Left = 64
      Top = 24
      Width = 57
      Height = 17
      Caption = 'Shrubs'
      TabOrder = 2
      OnClick = CheckBoxShrubsZoneClick
    end
    object CheckBoxSingleZone: TCheckBox
      Left = 64
      Top = 48
      Width = 57
      Height = 17
      Caption = 'Single'
      TabOrder = 3
      OnClick = CheckBoxSingleZoneClick
    end
  end
  object GroupBoxFaunaSettings: TGroupBox
    Left = 288
    Top = 520
    Width = 345
    Height = 145
    Caption = 'Fauna Settings'
    TabOrder = 6
    TabStop = True
    object LabelFaunaFrequency: TLabel
      Left = 8
      Top = 26
      Width = 88
      Height = 13
      Caption = 'Frequency on map'
    end
    object LabelFaunaLocalDensity: TLabel
      Left = 8
      Top = 50
      Width = 67
      Height = 13
      Caption = 'Units distance'
    end
    object LabelFaunaMaxNumberOfChildren: TLabel
      Left = 232
      Top = 24
      Width = 3
      Height = 13
    end
    object LabelFaunaMaxChildren: TLabel
      Left = 176
      Top = 26
      Width = 60
      Height = 13
      Caption = 'Max children'
    end
    object LabelFaunaMinChildren: TLabel
      Left = 176
      Top = 50
      Width = 60
      Height = 13
      Caption = 'Min  children'
    end
    object LabelFaunaMaxGroup: TLabel
      Left = 8
      Top = 90
      Width = 86
      Height = 13
      Caption = 'Max units in group'
    end
    object LabelFaunaMinGroup: TLabel
      Left = 8
      Top = 114
      Width = 83
      Height = 13
      Caption = 'Min units in group'
    end
    object LabelFaunaMaxYoung: TLabel
      Left = 176
      Top = 90
      Width = 92
      Height = 13
      Caption = 'Max youngs in herd'
    end
    object LabelFaunaMinYoung: TLabel
      Left = 176
      Top = 114
      Width = 89
      Height = 13
      Caption = 'Min youngs in herd'
    end
    object EditFaunaFrequency: TEdit
      Left = 104
      Top = 24
      Width = 41
      Height = 21
      TabOrder = 0
      OnExit = EditFaunaFrequencyExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object EditFaunaLocalDensity: TEdit
      Left = 104
      Top = 48
      Width = 41
      Height = 21
      TabOrder = 1
      OnExit = EditFaunaLocalDensityExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownFaunaFrequency: TUpDown
      Left = 145
      Top = 24
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 8
      OnChangingEx = UpDownFaunaFrequencyChangingEx
    end
    object UpDownFaunaLocalDensity: TUpDown
      Left = 145
      Top = 48
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 9
      OnChangingEx = UpDownFaunaLocalDensityChangingEx
    end
    object EditFaunaMinChildren: TEdit
      Left = 272
      Top = 48
      Width = 41
      Height = 21
      TabOrder = 5
      OnExit = EditFaunaMinChildrenExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object EditFaunaMaxChildren: TEdit
      Left = 272
      Top = 24
      Width = 41
      Height = 21
      TabOrder = 4
      OnExit = EditFaunaMaxChildrenExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownFaunaMinChildren: TUpDown
      Left = 312
      Top = 48
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 10
      OnChangingEx = UpDownFaunaMinChildrenChangingEx
    end
    object UpDownFaunaMaxChildren: TUpDown
      Left = 312
      Top = 24
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 11
      OnChangingEx = UpDownFaunaMaxChildrenChangingEx
    end
    object EditFaunaMinGroup: TEdit
      Left = 104
      Top = 112
      Width = 41
      Height = 21
      TabOrder = 3
      OnExit = EditFaunaMinGroupExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object EditFaunaMaxGroup: TEdit
      Left = 104
      Top = 88
      Width = 41
      Height = 21
      TabOrder = 2
      OnExit = EditFaunaMaxGroupExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownFaunaMinGroup: TUpDown
      Left = 144
      Top = 112
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 12
      OnChangingEx = UpDownFaunaMinGroupChangingEx
    end
    object UpDownFaunaMaxGroup: TUpDown
      Left = 144
      Top = 88
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 13
      OnChangingEx = UpDownFaunaMaxGroupChangingEx
    end
    object EditFaunaMaxYoung: TEdit
      Left = 272
      Top = 88
      Width = 41
      Height = 21
      TabOrder = 6
      OnExit = EditFaunaMaxYoungExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object EditFaunaMinYoung: TEdit
      Left = 272
      Top = 112
      Width = 41
      Height = 21
      TabOrder = 7
      OnExit = EditFaunaMinYoungExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownFaunaMaxYoung: TUpDown
      Left = 312
      Top = 88
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 14
      OnChangingEx = UpDownFaunaMaxYoungChangingEx
    end
    object UpDownFaunaMinYoung: TUpDown
      Left = 312
      Top = 112
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 15
      OnChangingEx = UpDownFaunaMinYoungChangingEx
    end
  end
  object ListBoxMapBrush: TListBox
    Left = 296
    Top = 264
    Width = 65
    Height = 97
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 13
    OnClick = ListBoxMapBrushClick
  end
  object GroupBox1: TGroupBox
    Left = 16
    Top = 16
    Width = 249
    Height = 473
    Caption = 'Map settings'
    TabOrder = 14
    object StringGridWorld: TStringGrid
      Left = 16
      Top = 24
      Width = 209
      Height = 209
      DefaultColWidth = 40
      DefaultRowHeight = 40
      FixedCols = 0
      FixedRows = 0
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
      TabOrder = 0
      OnSelectCell = StringGridWorldSelectCell
    end
    object GroupBoxResolution: TGroupBox
      Left = 18
      Top = 248
      Width = 127
      Height = 81
      Caption = 'Resolution'
      TabOrder = 1
      object LabelWidth: TLabel
        Left = 12
        Top = 32
        Width = 28
        Height = 13
        Caption = 'Width'
      end
      object LabelHeight: TLabel
        Left = 12
        Top = 52
        Width = 31
        Height = 13
        Caption = 'Height'
      end
      object EditWidth: TEdit
        Left = 64
        Top = 24
        Width = 25
        Height = 21
        TabOrder = 0
        Text = '5'
        OnChange = EditWidthChange
        OnKeyPress = EditEnvironmentFrequencyKeyPress
      end
      object UpDownWidth: TUpDown
        Left = 89
        Top = 24
        Width = 16
        Height = 21
        Associate = EditWidth
        Min = 1
        Max = 30
        Position = 5
        TabOrder = 1
      end
      object UpDownHeight: TUpDown
        Left = 89
        Top = 48
        Width = 16
        Height = 21
        Associate = EditHeight
        Min = 1
        Max = 30
        Position = 5
        TabOrder = 2
      end
      object EditHeight: TEdit
        Left = 64
        Top = 48
        Width = 25
        Height = 21
        TabOrder = 3
        Text = '5'
        OnChange = EditHeightChange
        OnKeyPress = EditEnvironmentFrequencyKeyPress
      end
    end
    object GroupBoxMountains: TGroupBox
      Left = 16
      Top = 344
      Width = 129
      Height = 113
      Caption = 'Mountains'
      TabOrder = 2
      object RadioButtonFlat: TRadioButton
        Left = 8
        Top = 32
        Width = 49
        Height = 17
        Caption = 'Flat'
        Checked = True
        TabOrder = 0
        TabStop = True
      end
      object RadioButtonMounds: TRadioButton
        Left = 8
        Top = 56
        Width = 57
        Height = 17
        Caption = 'Mounds'
        TabOrder = 1
      end
      object RadioButtonHills: TRadioButton
        Left = 8
        Top = 80
        Width = 41
        Height = 17
        Caption = 'Hills'
        TabOrder = 2
      end
      object RadioButtonM1: TRadioButton
        Left = 80
        Top = 32
        Width = 33
        Height = 17
        Caption = 'M1'
        TabOrder = 3
      end
      object RadioButtonM2: TRadioButton
        Left = 80
        Top = 56
        Width = 41
        Height = 17
        Caption = 'M2'
        TabOrder = 4
      end
      object RadioButtonM3: TRadioButton
        Left = 80
        Top = 80
        Width = 41
        Height = 17
        Caption = 'M3'
        TabOrder = 5
      end
    end
    object GroupBoxZones: TGroupBox
      Left = 160
      Top = 250
      Width = 73
      Height = 129
      Caption = 'Zones'
      TabOrder = 3
      object RadioButtonNone: TRadioButton
        Left = 8
        Top = 24
        Width = 57
        Height = 17
        Caption = 'None'
        Checked = True
        TabOrder = 0
        TabStop = True
        OnMouseUp = RadioButtonNoneMouseUp
      end
      object RadioButtonSlope: TRadioButton
        Left = 8
        Top = 40
        Width = 57
        Height = 17
        Caption = 'Slope'
        TabOrder = 1
        OnMouseUp = RadioButtonSlopeMouseUp
      end
      object RadioButtonPlateau: TRadioButton
        Left = 8
        Top = 56
        Width = 57
        Height = 17
        Caption = 'Plateau'
        TabOrder = 2
        OnMouseUp = RadioButtonPlateauMouseUp
      end
      object RadioButtonForest: TRadioButton
        Left = 8
        Top = 72
        Width = 57
        Height = 17
        Caption = 'Forest'
        TabOrder = 3
        OnMouseUp = RadioButtonForestMouseUp
      end
      object RadioButtonGrove: TRadioButton
        Left = 8
        Top = 88
        Width = 57
        Height = 17
        Caption = 'Grove'
        TabOrder = 4
        OnMouseUp = RadioButtonGroveMouseUp
      end
      object RadioButtonShrubs: TRadioButton
        Left = 8
        Top = 104
        Width = 57
        Height = 17
        Caption = 'Shrubs'
        TabOrder = 5
        OnMouseUp = RadioButtonShrubsMouseUp
      end
    end
  end
  object GroupBoxClimaticZones: TGroupBox
    Left = 540
    Top = 40
    Width = 105
    Height = 145
    Caption = 'Climatic zones'
    TabOrder = 15
    object RadioButtonBoreal: TRadioButton
      Left = 8
      Top = 24
      Width = 89
      Height = 17
      Caption = 'Boreal'
      Checked = True
      TabOrder = 0
      TabStop = True
      OnClick = RadioButtonBorealClick
    end
    object RadioButtonMixed: TRadioButton
      Left = 8
      Top = 40
      Width = 89
      Height = 17
      Caption = 'Mixed'
      TabOrder = 1
      OnClick = RadioButtonMixedClick
    end
    object RadioButtonDeciduous: TRadioButton
      Left = 8
      Top = 56
      Width = 89
      Height = 17
      Caption = 'Deciduous'
      TabOrder = 2
      OnClick = RadioButtonDeciduousClick
    end
    object RadioButtonWet: TRadioButton
      Left = 8
      Top = 72
      Width = 89
      Height = 17
      Caption = 'Wet'
      TabOrder = 3
      OnClick = RadioButtonWetClick
    end
    object RadioButtonForestSteppe: TRadioButton
      Left = 8
      Top = 88
      Width = 89
      Height = 17
      Caption = 'ForestSteppe'
      TabOrder = 4
      OnClick = RadioButtonForestSteppeClick
    end
    object RadioButtonSteppe: TRadioButton
      Left = 8
      Top = 104
      Width = 89
      Height = 17
      Caption = 'Steppe'
      TabOrder = 5
      OnClick = RadioButtonSteppeClick
    end
    object RadioButtonMediterrain: TRadioButton
      Left = 8
      Top = 120
      Width = 89
      Height = 17
      Caption = 'Mediterrain'
      TabOrder = 6
      OnClick = RadioButtonMediterrainClick
    end
  end
  object GroupBoxEnvironmentSettings: TGroupBox
    Left = 72
    Top = 520
    Width = 185
    Height = 145
    Caption = 'Environment settings'
    TabOrder = 16
    object LabelEnvironmentLocalDensity: TLabel
      Left = 16
      Top = 50
      Width = 67
      Height = 13
      Caption = 'Units distance'
    end
    object LabelEnvironmentFrequency: TLabel
      Left = 16
      Top = 26
      Width = 88
      Height = 13
      Caption = 'Frequency on map'
    end
    object LabelEnvironmentMaxSingle: TLabel
      Left = 16
      Top = 90
      Width = 45
      Height = 13
      Caption = 'Max units'
    end
    object LabelEnvironmentMinSingle: TLabel
      Left = 16
      Top = 114
      Width = 42
      Height = 13
      Caption = 'Min units'
    end
    object EditEnvironmentFrequency: TEdit
      Left = 112
      Top = 24
      Width = 41
      Height = 21
      TabOrder = 0
      OnExit = EditEnvironmentFrequencyExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object EditEnvironmentLocalDensity: TEdit
      Left = 112
      Top = 48
      Width = 41
      Height = 21
      TabOrder = 1
      OnExit = EditEnvironmentLocalDensityExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object EditEnvironmentMaxSingle: TEdit
      Left = 112
      Top = 88
      Width = 41
      Height = 21
      TabOrder = 2
      OnExit = EditEnvironmentMaxSingleExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object EditEnvironmentMinSingle: TEdit
      Left = 112
      Top = 112
      Width = 41
      Height = 21
      TabOrder = 3
      OnExit = EditEnvironmentMinSingleExit
      OnKeyPress = EditEnvironmentFrequencyKeyPress
    end
    object UpDownEnvironmentMaxSingle: TUpDown
      Left = 152
      Top = 88
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 4
      OnChangingEx = UpDownEnvironmentMaxSingleChangingEx
    end
    object UpDownEnvironmentMinSingle: TUpDown
      Left = 152
      Top = 112
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 5
      OnChangingEx = UpDownEnvironmentMinSingleChangingEx
    end
    object UpDownEnvironmentLocalDensity: TUpDown
      Left = 153
      Top = 48
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 6
      OnChangingEx = UpDownEnvironmentLocalDensityChangingEx
    end
    object UpDownEnvironmentFrequency: TUpDown
      Left = 153
      Top = 24
      Width = 17
      Height = 25
      Min = -1
      Max = 1
      TabOrder = 7
      OnChangingEx = UpDownEnvironmentFrequencyChangingEx
    end
  end
  object MainMenuSettings: TMainMenu
    Left = 544
    Top = 8
    object FrmClimaticZonesFile: TMenuItem
      Caption = 'File'
      object FrmClimaticZonesLoadTemplate: TMenuItem
        Caption = 'Load template'
        OnClick = FrmClimaticZonesLoadTemplateClick
      end
      object FrmClimaticZonesSaveTemplate: TMenuItem
        Caption = 'Save template'
        OnClick = FrmClimaticZonesSaveTemplateClick
      end
    end
  end
  object OpenDialogFrmClimaticZones: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 576
    Top = 8
  end
  object SaveDialogFrmClimaticZones: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 608
    Top = 8
  end
end

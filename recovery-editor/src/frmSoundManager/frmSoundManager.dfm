object FormSoundManager: TFormSoundManager
  Left = 778
  Top = 212
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'FormSoundManager'
  ClientHeight = 457
  ClientWidth = 209
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelSoundInterface: TLabel
    Left = 16
    Top = 24
    Width = 76
    Height = 13
    Caption = 'Sound Interface'
  end
  object LabelMaxChannels: TLabel
    Left = 16
    Top = 147
    Width = 67
    Height = 13
    Caption = 'Max Channels'
  end
  object LabelMasterVolume: TLabel
    Left = 16
    Top = 170
    Width = 70
    Height = 13
    Caption = 'Master Volume'
  end
  object LabelEnvironment: TLabel
    Left = 16
    Top = 56
    Width = 59
    Height = 13
    Caption = 'Environment'
  end
  object LabelOutputFrequency: TLabel
    Left = 16
    Top = 198
    Width = 85
    Height = 13
    Caption = 'Output Frequency'
  end
  object LabelUpdateFrequency: TLabel
    Left = 16
    Top = 221
    Width = 88
    Height = 13
    Caption = 'Update Frequency'
  end
  object LabelDistanceFactor: TLabel
    Left = 16
    Top = 253
    Width = 75
    Height = 13
    Caption = 'Distance Factor'
  end
  object LabelRollOffFactor: TLabel
    Left = 16
    Top = 275
    Width = 68
    Height = 13
    Caption = 'Roll Off Factor'
  end
  object LabelDopplerFactor: TLabel
    Left = 16
    Top = 296
    Width = 70
    Height = 13
    Caption = 'Doppler Factor'
  end
  object LabelSFXVolume: TLabel
    Left = 16
    Top = 384
    Width = 58
    Height = 13
    Caption = 'SFX Volume'
  end
  object Label1: TLabel
    Left = 16
    Top = 400
    Width = 66
    Height = 13
    Caption = 'Music Volume'
  end
  object Label2: TLabel
    Left = 16
    Top = 416
    Width = 76
    Height = 13
    Caption = 'Ambient Volume'
  end
  object Label3: TLabel
    Left = 16
    Top = 432
    Width = 80
    Height = 13
    Caption = 'Interface Volume'
  end
  object LabelHeightFactor: TLabel
    Left = 16
    Top = 334
    Width = 64
    Height = 13
    Caption = 'Height Factor'
  end
  object LabelScaleFactor: TLabel
    Left = 16
    Top = 358
    Width = 60
    Height = 13
    Caption = 'Scale Factor'
  end
  object ComboBoxSoundInterface: TComboBox
    Left = 120
    Top = 24
    Width = 73
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    TabOrder = 0
    OnChange = ComboBoxSoundInterfaceChange
    Items.Strings = (
      'smiNone'
      'smiFMOD'
      'smiBASS'
      'smiOPENAL')
  end
  object CheckBoxActive: TCheckBox
    Left = 16
    Top = 79
    Width = 121
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Active'
    TabOrder = 1
    OnClick = CheckBoxActiveClick
  end
  object EditMaxChannels: TEdit
    Left = 120
    Top = 140
    Width = 73
    Height = 21
    TabOrder = 2
    OnChange = EditMaxChannelsChange
  end
  object EditMasterVolume: TEdit
    Left = 120
    Top = 167
    Width = 73
    Height = 21
    TabOrder = 3
    OnChange = EditMasterVolumeChange
  end
  object ComboBoxEnvironment: TComboBox
    Left = 120
    Top = 52
    Width = 73
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    TabOrder = 4
    OnChange = ComboBoxEnvironmentChange
    Items.Strings = (
      'seDefault'
      'sePaddedCell'
      'seRoom'
      'seBathroom'
      'seLivingRoom'
      'seStoneroom'
      'seAuditorium'
      'seConcertHall'
      'seCave'
      'seArena'
      'seHangar'
      'seCarpetedHallway'
      'seHallway'
      'seStoneCorridor'
      'seAlley'
      'seForest'
      'seCity'
      'seMountains'
      'seQuarry'
      'sePlain'
      'seParkingLot'
      'seSewerPipe'
      'seUnderWater'
      'seDrugged'
      'seDizzy'
      'sePsychotic')
  end
  object EditOutputFrequency: TEdit
    Left = 120
    Top = 194
    Width = 73
    Height = 21
    TabOrder = 5
    OnChange = EditOutputFrequencyChange
  end
  object EditUpdateFrequency: TEdit
    Left = 120
    Top = 216
    Width = 73
    Height = 21
    TabOrder = 6
    OnChange = EditUpdateFrequencyChange
  end
  object EditDistanceFactor: TEdit
    Left = 120
    Top = 247
    Width = 73
    Height = 21
    TabOrder = 7
    OnChange = EditDistanceFactorChange
  end
  object EditRollOffFactor: TEdit
    Left = 120
    Top = 270
    Width = 73
    Height = 21
    TabOrder = 8
    OnChange = EditRollOffFactorChange
  end
  object EditDopplerFactor: TEdit
    Left = 120
    Top = 293
    Width = 73
    Height = 21
    TabOrder = 9
    OnChange = EditDopplerFactorChange
  end
  object TrackBarSFXVolume: TTrackBar
    Left = 112
    Top = 384
    Width = 89
    Height = 13
    Max = 100
    TabOrder = 10
    ThumbLength = 10
    OnChange = TrackBarSFXVolumeChange
  end
  object TrackBarMusicVolume: TTrackBar
    Left = 112
    Top = 400
    Width = 89
    Height = 13
    Max = 100
    TabOrder = 11
    ThumbLength = 10
    OnChange = TrackBarMusicVolumeChange
  end
  object TrackBarAmbientVolume: TTrackBar
    Left = 112
    Top = 416
    Width = 89
    Height = 13
    Max = 100
    TabOrder = 12
    ThumbLength = 10
    OnChange = TrackBarAmbientVolumeChange
  end
  object TrackBarInterfaceVolume: TTrackBar
    Left = 112
    Top = 432
    Width = 89
    Height = 13
    Max = 100
    TabOrder = 13
    ThumbLength = 10
    OnChange = TrackBarInterfaceVolumeChange
  end
  object EditHeightFactor: TEdit
    Left = 120
    Top = 331
    Width = 73
    Height = 21
    TabOrder = 14
    OnChange = EditHeightFactorChange
  end
  object EditScaleFactor: TEdit
    Left = 120
    Top = 355
    Width = 73
    Height = 21
    TabOrder = 15
    OnChange = EditScaleFactorChange
  end
end

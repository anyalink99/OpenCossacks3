object FormSoundVolumes: TFormSoundVolumes
  Left = 665
  Top = 201
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'FormSoundVolumes'
  ClientHeight = 528
  ClientWidth = 433
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelSoundVolumes: TLabel
    Left = 8
    Top = 4
    Width = 74
    Height = 13
    Caption = 'Sound Volumes'
  end
  object LabelSoundVolumesName: TLabel
    Left = 192
    Top = 46
    Width = 65
    Height = 13
    Caption = 'Sound  Name'
  end
  object LabelSoundVolumesPriority: TLabel
    Left = 192
    Top = 165
    Width = 69
    Height = 13
    Caption = 'Volume Priority'
  end
  object LabelSoundVolumesVolume: TLabel
    Left = 192
    Top = 189
    Width = 35
    Height = 13
    Caption = 'Volume'
  end
  object LabelSoundVolumesMinDistance: TLabel
    Left = 192
    Top = 303
    Width = 62
    Height = 13
    Caption = 'Min Distance'
  end
  object LabelSoundVolumesMaxDistance: TLabel
    Left = 192
    Top = 324
    Width = 65
    Height = 13
    Caption = 'Max Distance'
  end
  object LabelSoundVolumesInsideConeAngle: TLabel
    Left = 192
    Top = 354
    Width = 83
    Height = 13
    Caption = 'Inside ConeAngle'
  end
  object LabelSoundVolumesOutsideConeAngle: TLabel
    Left = 192
    Top = 376
    Width = 91
    Height = 13
    Caption = 'Outside ConeAngle'
  end
  object LabelSoundVolumesConeOutsideVolume: TLabel
    Left = 192
    Top = 398
    Width = 102
    Height = 13
    Caption = 'Cone Outside Volume'
  end
  object LabelSoundVolumesNbLoops: TLabel
    Left = 192
    Top = 429
    Width = 43
    Height = 13
    Caption = 'NbLoops'
  end
  object LabelSoundVolumesFrequency: TLabel
    Left = 192
    Top = 460
    Width = 50
    Height = 13
    Caption = 'Frequency'
  end
  object LabelSoundVolumesVolumeName: TLabel
    Left = 192
    Top = 21
    Width = 66
    Height = 13
    Caption = 'Volume Name'
  end
  object LabelSoundVolumesPosition: TLabel
    Left = 192
    Top = 490
    Width = 37
    Height = 13
    Caption = 'Position'
  end
  object LabelSoundVolumesVolumeValue: TLabel
    Left = 263
    Top = 189
    Width = 26
    Height = 13
    Caption = '100%'
  end
  object LabelSoundVolumesRadius: TLabel
    Left = 192
    Top = 252
    Width = 71
    Height = 13
    Caption = 'Volume Radius'
  end
  object LabelSoundMaxVolumesRadius: TLabel
    Left = 192
    Top = 273
    Width = 94
    Height = 13
    Caption = 'Max Volume Radius'
  end
  object SpeedButtonGetAreaFromTerrain: TSpeedButton
    Left = 184
    Top = 507
    Width = 121
    Height = 18
    Caption = 'Get Area From Terran'
    OnClick = SpeedButtonGetAreaFromTerrainClick
  end
  object LabelVolumeRandomOffset: TLabel
    Left = 192
    Top = 222
    Width = 106
    Height = 13
    Caption = 'Volume RandomOffset'
  end
  object EditSoundVolumesVolume: TTrackBar
    Left = 296
    Top = 186
    Width = 137
    Height = 25
    Max = 100
    TabOrder = 16
    ThumbLength = 15
    TickStyle = tsManual
    OnChange = EditSoundVolumesVolumeChange
  end
  object ListBoxSoundVolumes: TListBox
    Left = 8
    Top = 20
    Width = 161
    Height = 477
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxSoundVolumesClick
  end
  object ButtonSoundVolumeAdd: TButton
    Left = 8
    Top = 504
    Width = 76
    Height = 22
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonSoundVolumeAddClick
  end
  object ButtonSoundVolumeRemove: TButton
    Left = 92
    Top = 504
    Width = 76
    Height = 22
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonSoundVolumeRemoveClick
  end
  object ButtonSoundLibraryEdit: TButton
    Left = 304
    Top = 67
    Width = 121
    Height = 17
    Caption = 'Edit Library'
    TabOrder = 3
    OnClick = ButtonSoundLibraryEditClick
  end
  object CheckBoxSoundVolumesPlaying: TCheckBox
    Left = 192
    Top = 92
    Width = 114
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Volume Playing'
    TabOrder = 4
    OnClick = CheckBoxSoundVolumesPlayingClick
  end
  object CheckBoxSoundVolumesPause: TCheckBox
    Left = 192
    Top = 113
    Width = 114
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Pause'
    TabOrder = 5
    OnClick = CheckBoxSoundVolumesPauseClick
  end
  object CheckBoxSoundVolumesMute: TCheckBox
    Left = 192
    Top = 135
    Width = 114
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Mute'
    TabOrder = 6
    OnClick = CheckBoxSoundVolumesMuteClick
  end
  object EditSoundVolumesMinDistance: TEdit
    Left = 304
    Top = 299
    Width = 121
    Height = 21
    TabOrder = 7
    OnChange = EditSoundVolumesMinDistanceChange
  end
  object EditSoundVolumesMaxDistance: TEdit
    Left = 304
    Top = 320
    Width = 121
    Height = 21
    TabOrder = 8
    OnChange = EditSoundVolumesMaxDistanceChange
  end
  object EditSoundVolumesInsideConeAngle: TEdit
    Left = 304
    Top = 350
    Width = 121
    Height = 21
    TabOrder = 9
    OnChange = EditSoundVolumesInsideConeAngleChange
  end
  object EditSoundVolumesOutsideConeAngle: TEdit
    Left = 304
    Top = 372
    Width = 121
    Height = 21
    TabOrder = 10
    OnChange = EditSoundVolumesOutsideConeAngleChange
  end
  object EditSoundVolumesConeOutsideVolume: TEdit
    Left = 304
    Top = 394
    Width = 121
    Height = 21
    TabOrder = 11
    OnChange = EditSoundVolumesConeOutsideVolumeChange
  end
  object ComboBoxSoundVolumesName: TComboBox
    Left = 304
    Top = 46
    Width = 121
    Height = 19
    Style = csOwnerDrawFixed
    ItemHeight = 13
    TabOrder = 12
    OnChange = ComboBoxSoundVolumesNameChange
  end
  object EditSoundVolumesVolumeName: TEdit
    Left = 304
    Top = 17
    Width = 121
    Height = 21
    TabOrder = 13
    OnChange = EditSoundVolumesVolumeNameChange
  end
  object ButtontSoundVolumesPositionEdit: TButton
    Left = 304
    Top = 507
    Width = 121
    Height = 18
    Caption = 'Edit Position'
    TabOrder = 14
    OnClick = ButtontSoundVolumesPositionEditClick
  end
  object EditSoundVolumesPriority: TSpinEdit
    Left = 304
    Top = 163
    Width = 121
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 15
    Value = 0
    OnChange = EditSoundVolumesPriorityChange
  end
  object EditSoundVolumesNbLoops: TSpinEdit
    Left = 304
    Top = 424
    Width = 121
    Height = 22
    MaxLength = 4
    MaxValue = 9999
    MinValue = 1
    TabOrder = 17
    Value = 1
    OnChange = EditSoundVolumesNbLoopsChange
  end
  object EditSoundVolumesFrequency: TSpinEdit
    Left = 304
    Top = 455
    Width = 121
    Height = 22
    MaxLength = 5
    MaxValue = 99999
    MinValue = -1
    TabOrder = 18
    Value = 1
    OnChange = EditSoundVolumesFrequencyChange
  end
  object EditSoundVolumesPosition: TStaticText
    Left = 304
    Top = 487
    Width = 121
    Height = 18
    Alignment = taCenter
    AutoSize = False
    Caption = '0 0 0'
    TabOrder = 19
    OnDblClick = EditSoundVolumesPositionDblClick
  end
  object EditSoundVolumesRadius: TEdit
    Left = 304
    Top = 248
    Width = 121
    Height = 21
    TabOrder = 20
    OnChange = EditSoundVolumesRadiusChange
  end
  object CheckBoxSoundVolumesKillSndOutOfRad: TCheckBox
    Left = 312
    Top = 117
    Width = 114
    Height = 17
    Alignment = taLeftJustify
    Caption = 'KillSndOutOfRad'
    TabOrder = 21
    OnClick = CheckBoxSoundVolumesKillSndOutOfRadClick
  end
  object EditSoundMaxVolumesRadius: TEdit
    Left = 304
    Top = 269
    Width = 121
    Height = 21
    TabOrder = 22
    OnChange = EditSoundMaxVolumesRadiusChange
  end
  object EditVolumeRandomOffset: TEdit
    Left = 304
    Top = 218
    Width = 121
    Height = 21
    TabOrder = 23
    OnChange = EditVolumeRandomOffsetChange
  end
end

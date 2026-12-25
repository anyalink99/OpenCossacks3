object FormPFXFire: TFormPFXFire
  Left = 344
  Top = 139
  BorderStyle = bsSingle
  Caption = 'PFX Fire'
  ClientHeight = 369
  ClientWidth = 323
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
  object LabelFireDir: TLabel
    Left = 8
    Top = 8
    Width = 30
    Height = 13
    Caption = 'FireDir'
  end
  object LabelInitialDir: TLabel
    Left = 8
    Top = 56
    Width = 40
    Height = 13
    Caption = 'Initial Dir'
  end
  object LabelMaxParticles: TLabel
    Left = 8
    Top = 104
    Width = 63
    Height = 13
    Caption = 'Max Particles'
  end
  object LabelParticleSize: TLabel
    Left = 8
    Top = 152
    Width = 58
    Height = 13
    Caption = 'Particle Size'
  end
  object LabelInnerColor: TLabel
    Left = 8
    Top = 200
    Width = 51
    Height = 13
    Caption = 'Inner Color'
  end
  object LabelOuterColor: TLabel
    Left = 8
    Top = 248
    Width = 53
    Height = 13
    Caption = 'Outer Color'
  end
  object LabelFireDensity: TLabel
    Left = 8
    Top = 296
    Width = 55
    Height = 13
    Caption = 'Fire Density'
  end
  object LabelFireEvaporation: TLabel
    Left = 192
    Top = 8
    Width = 77
    Height = 13
    Caption = 'Fire Evaporation'
  end
  object LabelFireCrown: TLabel
    Left = 192
    Top = 56
    Width = 50
    Height = 13
    Caption = 'Fire Crown'
  end
  object LabelParticleLife: TLabel
    Left = 192
    Top = 104
    Width = 55
    Height = 13
    Caption = 'Particle Life'
  end
  object LabelFireBurst: TLabel
    Left = 192
    Top = 152
    Width = 44
    Height = 13
    Caption = 'Fire Burst'
  end
  object LabelFireRadius: TLabel
    Left = 192
    Top = 200
    Width = 53
    Height = 13
    Caption = 'Fire Radius'
  end
  object LabelParticleInterval: TLabel
    Left = 192
    Top = 304
    Width = 73
    Height = 13
    Caption = 'Particle Interval'
  end
  object EditFireDir: TEdit
    Left = 8
    Top = 24
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 0
  end
  object ButtonFireDir: TButton
    Left = 136
    Top = 24
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 1
    OnClick = ButtonFireDirClick
  end
  object EditInitialDir: TEdit
    Left = 8
    Top = 72
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 2
  end
  object ButtonInitialDir: TButton
    Left = 136
    Top = 72
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 3
    OnClick = ButtonInitialDirClick
  end
  object EditMaxParticles: TEdit
    Left = 8
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 4
    OnChange = EditMaxParticlesChange
  end
  object EditParticleSize: TEdit
    Left = 8
    Top = 168
    Width = 121
    Height = 21
    TabOrder = 5
    OnChange = EditParticleSizeChange
  end
  object EditInnerColor: TEdit
    Left = 8
    Top = 216
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 6
  end
  object ButtonInnerColor: TButton
    Left = 136
    Top = 216
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 7
    OnClick = ButtonInnerColorClick
  end
  object EditOuterColor: TEdit
    Left = 8
    Top = 264
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 8
  end
  object ButtonOuterColor: TButton
    Left = 136
    Top = 264
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 9
    OnClick = ButtonOuterColorClick
  end
  object EditFireDensity: TEdit
    Left = 8
    Top = 312
    Width = 121
    Height = 21
    TabOrder = 10
    OnChange = EditFireDensityChange
  end
  object EditFireEvaporation: TEdit
    Left = 192
    Top = 24
    Width = 121
    Height = 21
    TabOrder = 11
    OnChange = EditFireEvaporationChange
  end
  object EditFireCrown: TEdit
    Left = 192
    Top = 72
    Width = 121
    Height = 21
    TabOrder = 12
    OnChange = EditFireCrownChange
  end
  object EditParticleLife: TEdit
    Left = 192
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 13
    OnChange = EditParticleLifeChange
  end
  object EditFireBurst: TEdit
    Left = 192
    Top = 168
    Width = 121
    Height = 21
    TabOrder = 14
    OnChange = EditFireBurstChange
  end
  object EditFireRadius: TEdit
    Left = 192
    Top = 216
    Width = 121
    Height = 21
    TabOrder = 15
    OnChange = EditFireRadiusChange
  end
  object CheckBoxDisabled: TCheckBox
    Left = 192
    Top = 248
    Width = 121
    Height = 17
    Caption = 'Disabled'
    TabOrder = 16
    OnClick = CheckBoxDisabledClick
  end
  object CheckBoxPaused: TCheckBox
    Left = 192
    Top = 272
    Width = 121
    Height = 17
    Caption = 'Paused'
    TabOrder = 17
    OnClick = CheckBoxPausedClick
  end
  object EditParticleInterval: TEdit
    Left = 192
    Top = 320
    Width = 121
    Height = 21
    TabOrder = 18
    OnChange = EditParticleIntervalChange
  end
  object CheckBoxUseInterval: TCheckBox
    Left = 8
    Top = 344
    Width = 97
    Height = 17
    Caption = 'Use Interval'
    TabOrder = 19
    OnClick = CheckBoxUseIntervalClick
  end
  object CheckBoxNoZWrite: TCheckBox
    Left = 192
    Top = 344
    Width = 97
    Height = 17
    Caption = 'NoZWrite'
    TabOrder = 20
    OnClick = CheckBoxNoZWriteClick
  end
end

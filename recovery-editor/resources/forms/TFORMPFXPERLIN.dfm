object FormPFXPerlin: TFormPFXPerlin
  Left = 292
  Top = 115
  BorderStyle = bsSingle
  Caption = 'PFX Perlin'
  ClientHeight = 621
  ClientWidth = 361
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
  object LabelTexMapSize: TLabel
    Left = 8
    Top = 8
    Width = 59
    Height = 13
    Caption = 'TexMapSize'
  end
  object LabelSmoothness: TLabel
    Left = 8
    Top = 56
    Width = 58
    Height = 13
    Caption = 'Smoothness'
  end
  object LabelBrightness: TLabel
    Left = 8
    Top = 104
    Width = 49
    Height = 13
    Caption = 'Brightness'
  end
  object LabelGamma: TLabel
    Left = 8
    Top = 152
    Width = 36
    Height = 13
    Caption = 'Gamma'
  end
  object LabelNoiseSeed: TLabel
    Left = 8
    Top = 200
    Width = 52
    Height = 13
    Caption = 'NoiseSeed'
  end
  object LabelNoiseScale: TLabel
    Left = 8
    Top = 248
    Width = 54
    Height = 13
    Caption = 'NoiseScale'
  end
  object LabelNoiseAmplitude: TLabel
    Left = 8
    Top = 296
    Width = 73
    Height = 13
    Caption = 'NoiseAmplitude'
  end
  object LabelColorMode: TLabel
    Left = 8
    Top = 344
    Width = 51
    Height = 13
    Caption = 'ColorMode'
  end
  object LabelSpritesPerTexture: TLabel
    Left = 8
    Top = 392
    Width = 84
    Height = 13
    Caption = 'SpritesPerTexture'
  end
  object LabelParticleSize: TLabel
    Left = 8
    Top = 432
    Width = 55
    Height = 13
    Caption = 'ParticleSize'
  end
  object LabelColorInner: TLabel
    Left = 8
    Top = 472
    Width = 48
    Height = 13
    Caption = 'ColorInner'
  end
  object LabelColorOuter: TLabel
    Left = 8
    Top = 512
    Width = 50
    Height = 13
    Caption = 'ColorOuter'
  end
  object LabelAspectRatio: TLabel
    Left = 200
    Top = 344
    Width = 58
    Height = 13
    Caption = 'AspectRatio'
  end
  object LabelRotation: TLabel
    Left = 200
    Top = 392
    Width = 40
    Height = 13
    Caption = 'Rotation'
  end
  object LabelBlendingMode: TLabel
    Left = 200
    Top = 440
    Width = 68
    Height = 13
    Caption = 'BlendingMode'
  end
  object LabelAcceleration: TLabel
    Left = 200
    Top = 480
    Width = 59
    Height = 13
    Caption = 'Acceleration'
  end
  object LabelFriction: TLabel
    Left = 200
    Top = 520
    Width = 34
    Height = 13
    Caption = 'Friction'
  end
  object LabelShareLibMaterialName: TLabel
    Left = 8
    Top = 552
    Width = 107
    Height = 13
    Caption = 'ShareLibMaterialName'
  end
  object EditTexMapSize: TEdit
    Left = 8
    Top = 24
    Width = 121
    Height = 21
    TabOrder = 0
    OnChange = EditTexMapSizeChange
  end
  object EditSmoothness: TEdit
    Left = 8
    Top = 72
    Width = 121
    Height = 21
    TabOrder = 1
    OnChange = EditSmoothnessChange
  end
  object EditBrightness: TEdit
    Left = 8
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 2
    OnChange = EditBrightnessChange
  end
  object EditGamma: TEdit
    Left = 8
    Top = 168
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditGammaChange
  end
  object EditNoiseSeed: TEdit
    Left = 8
    Top = 216
    Width = 121
    Height = 21
    TabOrder = 4
    OnChange = EditNoiseSeedChange
  end
  object EditNoiseScale: TEdit
    Left = 8
    Top = 264
    Width = 121
    Height = 21
    TabOrder = 5
    OnChange = EditNoiseScaleChange
  end
  object EditNoiseAmplitude: TEdit
    Left = 8
    Top = 312
    Width = 121
    Height = 21
    TabOrder = 6
    OnChange = EditNoiseAmplitudeChange
  end
  object ComboBoxColorMode: TComboBox
    Left = 8
    Top = 360
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 7
    OnChange = ComboBoxColorModeChange
    Items.Strings = (
      'scmFade'
      'scmInner'
      'scmOuter'
      'scmNone')
  end
  object ComboBoxSpritesPerTexture: TComboBox
    Left = 8
    Top = 408
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 8
    OnChange = ComboBoxSpritesPerTextureChange
    Items.Strings = (
      'sptOne'
      'sptFour')
  end
  object EditParticleSize: TEdit
    Left = 8
    Top = 448
    Width = 121
    Height = 21
    TabOrder = 9
    OnChange = EditParticleSizeChange
  end
  object EditColorInner: TEdit
    Left = 8
    Top = 488
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 10
  end
  object ButtonColorInner: TButton
    Left = 136
    Top = 488
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 11
    OnClick = ButtonColorInnerClick
  end
  object EditColorOuter: TEdit
    Left = 8
    Top = 528
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 12
  end
  object ButtonColorOuter: TButton
    Left = 136
    Top = 525
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 13
    OnClick = ButtonColorOuterClick
  end
  object EditAspectRatio: TEdit
    Left = 200
    Top = 360
    Width = 121
    Height = 21
    TabOrder = 14
    OnChange = EditAspectRatioChange
  end
  object EditRotation: TEdit
    Left = 200
    Top = 408
    Width = 121
    Height = 21
    TabOrder = 15
    OnChange = EditRotationChange
  end
  object ComboBoxBlendingMode: TComboBox
    Left = 200
    Top = 456
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 16
    OnChange = ComboBoxBlendingModeChange
    Items.Strings = (
      'bmOpaque'
      'bmTransparency'
      'bmAdditive'
      'bmAlphaTest50'
      'bmAlphaTest100'
      'bmModulate')
  end
  object EditAcceleration: TEdit
    Left = 200
    Top = 496
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 17
  end
  object ButtonAcceleration: TButton
    Left = 328
    Top = 496
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 18
    OnClick = ButtonAccelerationClick
  end
  object EditFriction: TEdit
    Left = 200
    Top = 536
    Width = 121
    Height = 21
    TabOrder = 19
    OnChange = EditFrictionChange
  end
  object Panel: TPanel
    Left = 200
    Top = 8
    Width = 153
    Height = 329
    TabOrder = 20
    object LabelLifeColorsSizeScale: TLabel
      Left = 10
      Top = 208
      Width = 47
      Height = 13
      Caption = 'SizeScale'
    end
    object LabelLifeColorsLifeTime: TLabel
      Left = 9
      Top = 168
      Width = 40
      Height = 13
      Caption = 'LifeTime'
    end
    object LabelLifeColorsColorOuter: TLabel
      Left = 7
      Top = 128
      Width = 50
      Height = 13
      Caption = 'ColorOuter'
    end
    object LabelLifeColorsColorInner: TLabel
      Left = 9
      Top = 88
      Width = 48
      Height = 13
      Caption = 'ColorInner'
    end
    object LabelLifeColors: TLabel
      Left = 11
      Top = 8
      Width = 46
      Height = 13
      Caption = 'LifeColors'
    end
    object LabelLifeColorsRotateAngle: TLabel
      Left = 8
      Top = 248
      Width = 59
      Height = 13
      Caption = 'RotateAngle'
    end
    object ButtonLifeColorsAdd: TButton
      Left = 8
      Top = 296
      Width = 49
      Height = 17
      Caption = 'Add'
      TabOrder = 0
      OnClick = ButtonLifeColorsAddClick
    end
    object ButtonLifeColorsRemove: TButton
      Left = 88
      Top = 296
      Width = 49
      Height = 17
      Caption = 'Remove'
      TabOrder = 1
      OnClick = ButtonLifeColorsRemoveClick
    end
    object EditLifeColorsSizeScale: TEdit
      Left = 8
      Top = 224
      Width = 121
      Height = 21
      TabOrder = 2
      OnChange = EditLifeColorsSizeScaleChange
    end
    object EditLifeColorsLifeTime: TEdit
      Left = 8
      Top = 184
      Width = 121
      Height = 21
      TabOrder = 3
      OnChange = EditLifeColorsLifeTimeChange
    end
    object EditLifeColorsColorOuter: TEdit
      Left = 8
      Top = 144
      Width = 121
      Height = 21
      ReadOnly = True
      TabOrder = 4
    end
    object ButtonLifeColorsColorOuter: TButton
      Left = 126
      Top = 144
      Width = 27
      Height = 25
      Caption = '...'
      TabOrder = 5
      OnClick = ButtonLifeColorsColorOuterClick
    end
    object EditLifeColorsColorInner: TEdit
      Left = 8
      Top = 104
      Width = 121
      Height = 21
      ReadOnly = True
      TabOrder = 6
    end
    object ButtonLifeColorsColorInner: TButton
      Left = 128
      Top = 104
      Width = 25
      Height = 25
      Caption = '...'
      TabOrder = 7
      OnClick = ButtonLifeColorsColorInnerClick
    end
    object ListBoxLifeColors: TListBox
      Left = 8
      Top = 24
      Width = 121
      Height = 57
      ItemHeight = 13
      TabOrder = 8
      OnClick = ListBoxLifeColorsClick
    end
    object EditLifeColorsRotateAngle: TEdit
      Left = 8
      Top = 264
      Width = 121
      Height = 21
      TabOrder = 9
      OnChange = EditLifeColorsRotateAngleChange
    end
  end
  object EditShareLibMaterialName: TEdit
    Left = 8
    Top = 568
    Width = 121
    Height = 21
    TabOrder = 21
    OnChange = EditShareLibMaterialNameChange
  end
  object CheckBoxMixLSDiff0: TCheckBox
    Left = 120
    Top = 592
    Width = 73
    Height = 17
    Caption = 'MixLSDiff0'
    TabOrder = 22
    OnClick = CheckBoxMixLSDiff0Click
  end
  object EditMixLSDiff0Factor: TEdit
    Left = 200
    Top = 568
    Width = 121
    Height = 21
    TabOrder = 23
    OnChange = EditMixLSDiff0FactorChange
  end
  object CheckBoxZTest: TCheckBox
    Left = 8
    Top = 592
    Width = 49
    Height = 17
    Caption = 'ZTest'
    TabOrder = 24
    OnClick = CheckBoxZTestClick
  end
  object CheckBoxZSort: TCheckBox
    Left = 64
    Top = 592
    Width = 49
    Height = 17
    Caption = 'ZSort'
    TabOrder = 25
    OnClick = CheckBoxZSortClick
  end
  object CheckBoxPointLightImage: TCheckBox
    Left = 200
    Top = 592
    Width = 105
    Height = 17
    Caption = 'PointLightImage'
    TabOrder = 26
    OnClick = CheckBoxPointLightImageClick
  end
  object CheckBoxNoFog: TCheckBox
    Left = 136
    Top = 568
    Width = 57
    Height = 17
    Caption = 'NoFog'
    TabOrder = 27
    OnClick = CheckBoxNoFogClick
  end
end

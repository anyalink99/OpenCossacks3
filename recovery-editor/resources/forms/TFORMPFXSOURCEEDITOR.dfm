object FormPFXSourceEditor: TFormPFXSourceEditor
  Left = 420
  Top = 145
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  BorderStyle = bsToolWindow
  Caption = 'PFX Source Editor'
  ClientHeight = 849
  ClientWidth = 1260
  Color = clBtnFace
  Constraints.MinHeight = 370
  Constraints.MinWidth = 395
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBoxSourcePFXEffect: TGroupBox
    Left = 184
    Top = 80
    Width = 240
    Height = 405
    Align = alCustom
    Caption = 'SourcePFXEffect'
    TabOrder = 0
    object LabelSrcInitialVelocity: TLabel
      Left = 8
      Top = 56
      Width = 61
      Height = 13
      Caption = 'InitialVelocity'
    end
    object LabelSrcVelocityDispersion: TLabel
      Left = 8
      Top = 96
      Width = 86
      Height = 13
      Caption = 'VelocityDispersion'
    end
    object LabelSrcInitialPosition: TLabel
      Left = 8
      Top = 136
      Width = 61
      Height = 13
      Caption = 'InitialPosition'
    end
    object LabelSrcPositionDispersion: TLabel
      Left = 8
      Top = 176
      Width = 86
      Height = 13
      Caption = 'PositionDispersion'
    end
    object LabelSrcPositionDispersionRange: TLabel
      Left = 8
      Top = 216
      Width = 77
      Height = 13
      Caption = 'Pos.Disp.Range'
    end
    object LabelSrcParticleInterval: TLabel
      Left = 8
      Top = 16
      Width = 70
      Height = 13
      Caption = 'ParticleInterval'
    end
    object LabelSrcVelocityMode: TLabel
      Left = 120
      Top = 16
      Width = 64
      Height = 13
      Caption = 'VelocityMode'
    end
    object LabelSrcDispersionMode: TLabel
      Left = 120
      Top = 56
      Width = 76
      Height = 13
      Caption = 'DispersionMode'
    end
    object LabelSrcRotationDispersion: TLabel
      Left = 120
      Top = 136
      Width = 89
      Height = 13
      Caption = 'RotationDispersion'
    end
    object LabelSrcEffectScale: TLabel
      Left = 120
      Top = 176
      Width = 55
      Height = 13
      Caption = 'EffectScale'
    end
    object LabelSrcLifeTime: TLabel
      Left = 120
      Top = 216
      Width = 40
      Height = 13
      Caption = 'LifeTime'
    end
    object LabelSrcProgressMode: TLabel
      Left = 8
      Top = 256
      Width = 68
      Height = 13
      Caption = 'ProgressMode'
    end
    object LabelSrcExpNumbParticles: TLabel
      Left = 8
      Top = 296
      Width = 86
      Height = 13
      Caption = 'ExpNumbParticles'
    end
    object LabelSrcMinExpInitSpeed: TLabel
      Left = 120
      Top = 256
      Width = 80
      Height = 13
      Caption = 'MinExpInitSpeed'
    end
    object LabelSrcMaxExpInitSpeed: TLabel
      Left = 120
      Top = 296
      Width = 83
      Height = 13
      Caption = 'MaxExpInitSpeed'
    end
    object LabelSrcSleepTime: TLabel
      Left = 120
      Top = 336
      Width = 50
      Height = 13
      Caption = 'SleepTime'
    end
    object LabelSrcPositionMode: TLabel
      Left = 8
      Top = 336
      Width = 64
      Height = 13
      Caption = 'PositionMode'
    end
    object EditSrcInitialVelocity: TEdit
      Left = 8
      Top = 72
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object ButtonSrcInitialVelocity: TButton
      Left = 80
      Top = 72
      Width = 17
      Height = 25
      Caption = '...'
      TabOrder = 1
      OnClick = ButtonSrcInitialVelocityClick
    end
    object EditSrcVelocityDispersion: TEdit
      Left = 8
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 2
      OnChange = EditSrcVelocityDispersionChange
    end
    object EditSrcInitialPosition: TEdit
      Left = 8
      Top = 152
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 3
    end
    object ButtonSrcInitialPosition: TButton
      Left = 80
      Top = 152
      Width = 17
      Height = 25
      Caption = '...'
      TabOrder = 4
      OnClick = ButtonSrcInitialPositionClick
    end
    object EditSrcPositionDispersion: TEdit
      Left = 8
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 5
      OnChange = EditSrcPositionDispersionChange
    end
    object EditSrcPositionDispersionRange: TEdit
      Left = 8
      Top = 232
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 6
    end
    object ButtonSrcPositionDispersionRange: TButton
      Left = 80
      Top = 232
      Width = 17
      Height = 25
      Caption = '...'
      TabOrder = 7
      OnClick = ButtonSrcPositionDispersionRangeClick
    end
    object EditSrcParticleInterval: TEdit
      Left = 8
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 8
      OnChange = EditSrcParticleIntervalChange
    end
    object ComboBoxSrcVelocityMode: TComboBox
      Left = 120
      Top = 32
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 9
      OnChange = ComboBoxSrcVelocityModeChange
      Items.Strings = (
        'svmAbsolute'
        'svmRelative')
    end
    object ComboBoxSrcDispersionMode: TComboBox
      Left = 120
      Top = 72
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 10
      OnChange = ComboBoxSrcDispersionModeChange
      Items.Strings = (
        'sdmFast'
        'sdmIsotropic')
    end
    object EditSrcRotationDispersion: TEdit
      Left = 120
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 11
      OnChange = EditSrcRotationDispersionChange
    end
    object CheckBoxSrcEnabled: TCheckBox
      Left = 120
      Top = 136
      Width = 89
      Height = 17
      Caption = 'Enabled'
      TabOrder = 12
      OnClick = CheckBoxSrcEnabledClick
    end
    object CheckBoxSrcDisabledIfOwnerInvisible: TCheckBox
      Left = 120
      Top = 152
      Width = 89
      Height = 17
      Caption = 'DisabledIfOwnerInvisible'
      TabOrder = 13
      OnClick = CheckBoxSrcDisabledIfOwnerInvisibleClick
    end
    object EditSrcEffectScale: TEdit
      Left = 120
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 14
      OnChange = EditSrcEffectScaleChange
    end
    object EditSrcLifeTime: TEdit
      Left = 120
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 15
      OnChange = EditSrcLifeTimeChange
    end
    object ComboBoxSrcProgressMode: TComboBox
      Left = 8
      Top = 272
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 16
      OnChange = ComboBoxSrcProgressModeChange
      Items.Strings = (
        'spmBurst'
        'spmRingExp'
        'spmIsoExp')
    end
    object EditSrcExpNumbParticles: TEdit
      Left = 8
      Top = 312
      Width = 89
      Height = 21
      TabOrder = 17
      OnChange = EditSrcExpNumbParticlesChange
    end
    object EditSrcMinExpInitSpeed: TEdit
      Left = 120
      Top = 272
      Width = 89
      Height = 21
      TabOrder = 18
      OnChange = EditSrcMinExpInitSpeedChange
    end
    object EditSrcMaxExpInitSpeed: TEdit
      Left = 120
      Top = 312
      Width = 89
      Height = 21
      TabOrder = 19
      OnChange = EditSrcMaxExpInitSpeedChange
    end
    object EditSrcSleepTime: TEdit
      Left = 120
      Top = 352
      Width = 89
      Height = 21
      TabOrder = 20
      OnChange = EditSrcSleepTimeChange
    end
    object ComboBoxSrcPositionMode: TComboBox
      Left = 8
      Top = 352
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 21
      OnChange = ComboBoxSrcPositionModeChange
      Items.Strings = (
        'spmAbsoluteOffset'
        'spmRelative')
    end
  end
  object PanelTop: TPanel
    Left = 184
    Top = 5
    Width = 240
    Height = 77
    Align = alCustom
    BevelInner = bvSpace
    BevelOuter = bvLowered
    TabOrder = 1
    object LabelLibManager: TLabel
      Left = 24
      Top = 55
      Width = 56
      Height = 13
      Caption = 'LibManager'
    end
    object LabelLibSourceID: TLabel
      Left = 24
      Top = 7
      Width = 59
      Height = 13
      Caption = 'LibSourceID'
    end
    object LabelLibSourceName: TLabel
      Left = 8
      Top = 31
      Width = 76
      Height = 13
      Caption = 'LibSourceName'
    end
    object ComboBoxLibManager: TComboBox
      Left = 88
      Top = 52
      Width = 121
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
      OnChange = ComboBoxLibManagerChange
    end
    object ButtonLibManager: TButton
      Left = 210
      Top = 53
      Width = 17
      Height = 19
      Caption = '...'
      TabOrder = 1
      OnClick = ButtonLibManagerClick
    end
    object EditLibSourceID: TEdit
      Left = 88
      Top = 4
      Width = 121
      Height = 21
      TabOrder = 2
      OnChange = EditLibSourceIDChange
    end
    object EditLibSourceName: TEdit
      Left = 88
      Top = 28
      Width = 121
      Height = 21
      TabOrder = 3
      OnChange = EditLibSourceNameChange
    end
  end
  object GroupBoxBThorFX: TGroupBox
    Left = 424
    Top = 0
    Width = 113
    Height = 485
    Align = alCustom
    Caption = 'BThorFX'
    TabOrder = 2
    object LabelBThorFXTarget: TLabel
      Left = 8
      Top = 16
      Width = 31
      Height = 13
      Caption = 'Target'
    end
    object LabelBThorFXOffset: TLabel
      Left = 8
      Top = 56
      Width = 28
      Height = 13
      Caption = 'Offset'
    end
    object LabelBThorFXGlowSize: TLabel
      Left = 8
      Top = 96
      Width = 44
      Height = 13
      Caption = 'GlowSize'
    end
    object LabelBThorFXVibrate: TLabel
      Left = 8
      Top = 136
      Width = 33
      Height = 13
      Caption = 'Vibrate'
    end
    object LabelBThorFXInnerColor: TLabel
      Left = 8
      Top = 176
      Width = 48
      Height = 13
      Caption = 'InnerColor'
    end
    object LabelBThorFXOuterColor: TLabel
      Left = 8
      Top = 216
      Width = 50
      Height = 13
      Caption = 'OuterColor'
    end
    object LabelBThorFXCoreColor: TLabel
      Left = 8
      Top = 256
      Width = 46
      Height = 13
      Caption = 'CoreColor'
    end
    object LabelBThorFXWildness: TLabel
      Left = 8
      Top = 328
      Width = 43
      Height = 13
      Caption = 'Wildness'
    end
    object LabelBThorFXOnCalcPointState: TLabel
      Left = 8
      Top = 362
      Width = 84
      Height = 13
      Caption = 'OnCalcPointState'
    end
    object LabelBThorFXCoreBlendingMode: TLabel
      Left = 8
      Top = 400
      Width = 90
      Height = 13
      Caption = 'CoreBlendingMode'
    end
    object LabelBThorFXGlowBlendingMode: TLabel
      Left = 8
      Top = 440
      Width = 92
      Height = 13
      Caption = 'GlowBlendingMode'
    end
    object LabelBThorFXCoreSize: TLabel
      Left = 56
      Top = 96
      Width = 42
      Height = 13
      Caption = 'CoreSize'
    end
    object EditBThorFXTarget: TEdit
      Left = 8
      Top = 32
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 0
    end
    object ButtonBThorFXTarget: TButton
      Left = 80
      Top = 32
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 1
      OnClick = ButtonBThorFXTargetClick
    end
    object EditBThorFXOffset: TEdit
      Left = 8
      Top = 72
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 2
    end
    object ButtonBThorFXOffset: TButton
      Left = 80
      Top = 72
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 3
      OnClick = ButtonBThorFXOffsetClick
    end
    object EditBThorFXGlowSize: TEdit
      Left = 8
      Top = 112
      Width = 41
      Height = 21
      TabOrder = 4
      OnChange = EditBThorFXGlowSizeChange
    end
    object EditBThorFXVibrate: TEdit
      Left = 8
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 5
      OnChange = EditBThorFXVibrateChange
    end
    object EditBThorFXInnerColor: TEdit
      Left = 8
      Top = 192
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 6
    end
    object ButtonBThorFXInnerColor: TButton
      Left = 80
      Top = 192
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 7
      OnClick = ButtonBThorFXInnerColorClick
    end
    object EditBThorFXOuterColor: TEdit
      Left = 8
      Top = 232
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 8
    end
    object ButtonBThorFXOuterColor: TButton
      Left = 80
      Top = 232
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 9
      OnClick = ButtonBThorFXOuterColorClick
    end
    object EditBThorFXCoreColor: TEdit
      Left = 8
      Top = 272
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 10
    end
    object ButtonBThorFXCoreColor: TButton
      Left = 80
      Top = 272
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 11
      OnClick = ButtonBThorFXCoreColorClick
    end
    object CheckBoxBThorFXCore: TCheckBox
      Left = 56
      Top = 296
      Width = 41
      Height = 17
      Caption = 'Core'
      TabOrder = 12
      OnClick = CheckBoxBThorFXCoreClick
    end
    object CheckBoxBThorFXGlow: TCheckBox
      Left = 8
      Top = 296
      Width = 49
      Height = 17
      Caption = 'Glow'
      TabOrder = 13
      OnClick = CheckBoxBThorFXGlowClick
    end
    object EditBThorFXWildness: TEdit
      Left = 8
      Top = 341
      Width = 89
      Height = 21
      TabOrder = 14
      OnChange = EditBThorFXWildnessChange
    end
    object CheckBoxBThorFXZWrite: TCheckBox
      Left = 8
      Top = 312
      Width = 57
      Height = 17
      Caption = 'ZWrite'
      TabOrder = 15
      OnClick = CheckBoxBThorFXZWriteClick
    end
    object CheckBoxBThorFXZTest: TCheckBox
      Left = 56
      Top = 312
      Width = 49
      Height = 17
      Caption = 'ZTest'
      TabOrder = 16
      OnClick = CheckBoxBThorFXZTestClick
    end
    object EditBThorFXOnCalcPointState: TEdit
      Left = 8
      Top = 376
      Width = 89
      Height = 21
      TabOrder = 17
      OnChange = EditBThorFXOnCalcPointStateChange
    end
    object ComboBoxBThorFXCoreBlendingMode: TComboBox
      Left = 8
      Top = 416
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 18
      OnChange = ComboBoxBThorFXCoreBlendingModeChange
      Items.Strings = (
        'svmAbsolute'
        'svmRelative')
    end
    object ComboBoxBThorFXGlowBlendingMode: TComboBox
      Left = 8
      Top = 456
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 19
      OnChange = ComboBoxBThorFXGlowBlendingModeChange
      Items.Strings = (
        'svmAbsolute'
        'svmRelative')
    end
    object EditBThorFXCoreSize: TEdit
      Left = 56
      Top = 112
      Width = 41
      Height = 21
      TabOrder = 20
      OnChange = EditBThorFXCoreSizeChange
    end
  end
  object PanelLeft: TPanel
    Left = 0
    Top = 0
    Width = 185
    Height = 849
    Align = alLeft
    TabOrder = 3
    object LabelSourceLibrary: TLabel
      Left = 8
      Top = 24
      Width = 70
      Height = 13
      Caption = 'Source library :'
    end
    object LabelEffects: TLabel
      Left = 8
      Top = 288
      Width = 39
      Height = 13
      Caption = 'Effects :'
    end
    object ListBoxPFXSourceLibrary: TListBox
      Left = 8
      Top = 40
      Width = 169
      Height = 201
      Color = clSilver
      ItemHeight = 13
      TabOrder = 0
      OnClick = ListBoxPFXSourceLibraryClick
    end
    object ButtonRemovePFXLibSource: TButton
      Left = 85
      Top = 243
      Width = 76
      Height = 17
      Caption = 'Remove'
      TabOrder = 1
      OnClick = ButtonRemovePFXLibSourceClick
    end
    object ButtonSaveAs: TButton
      Left = 64
      Top = 5
      Width = 52
      Height = 17
      Caption = 'SaveAs ...'
      TabOrder = 2
      OnClick = ButtonSaveAsClick
    end
    object ButtonSingleParser: TButton
      Left = 8
      Top = 438
      Width = 76
      Height = 17
      Caption = 'Single Parser ...'
      TabOrder = 3
      OnClick = ButtonSingleParserClick
    end
    object ButtonFullParser: TButton
      Left = 85
      Top = 438
      Width = 76
      Height = 17
      Caption = 'Full Parser ...'
      TabOrder = 4
      OnClick = ButtonFullParserClick
    end
    object ButtonOpen: TButton
      Left = 9
      Top = 5
      Width = 52
      Height = 17
      Caption = 'Open ...'
      TabOrder = 5
      OnClick = ButtonOpenClick
    end
    object ButtonDeleteEffect: TButton
      Left = 8
      Top = 420
      Width = 76
      Height = 17
      Caption = 'Delete'
      TabOrder = 6
      OnClick = ButtonDeleteEffectClick
    end
    object ButtonCreateEffect: TButton
      Left = 9
      Top = 268
      Width = 76
      Height = 17
      Caption = 'Create effect'
      TabOrder = 7
      OnClick = ButtonCreateEffectClick
    end
    object ButtonAssignToSource: TButton
      Left = 85
      Top = 420
      Width = 76
      Height = 17
      Caption = 'Assign to src.'
      TabOrder = 8
      OnClick = ButtonAssignToSourceClick
    end
    object ButtonAssignToEffect: TButton
      Left = 85
      Top = 268
      Width = 76
      Height = 17
      Caption = 'Assign to eff.'
      TabOrder = 9
      OnClick = ButtonAssignToEffectClick
    end
    object ButtonAddPFXLibSource: TButton
      Left = 9
      Top = 243
      Width = 76
      Height = 17
      Caption = 'Add'
      TabOrder = 10
      OnClick = ButtonAddPFXLibSourceClick
    end
    object ListBoxEffects: TListBox
      Left = 8
      Top = 304
      Width = 169
      Height = 113
      Color = clSilver
      ItemHeight = 13
      TabOrder = 11
      OnClick = ListBoxEffectsClick
    end
    object ComboBoxAbstractEffects: TComboBox
      Left = 8
      Top = 456
      Width = 105
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 12
    end
    object ButtonCreateAbstractEffect: TButton
      Left = 112
      Top = 456
      Width = 49
      Height = 21
      Caption = 'Create ..'
      TabOrder = 13
      OnClick = ButtonCreateAbstractEffectClick
    end
    object ButtonReload: TButton
      Left = 118
      Top = 5
      Width = 58
      Height = 17
      Caption = 'Reload'
      TabOrder = 14
      OnClick = ButtonReloadClick
    end
  end
  object GroupBoxBFountainFX: TGroupBox
    Left = 537
    Top = 0
    Width = 313
    Height = 485
    Caption = 'BFountainFX'
    TabOrder = 4
    object LabelBFountainFXMaxParticles: TLabel
      Left = 8
      Top = 32
      Width = 60
      Height = 13
      Caption = 'MaxParticles'
    end
    object LabelBFountainFXAddPerTime: TLabel
      Left = 8
      Top = 72
      Width = 58
      Height = 13
      Caption = 'AddPerTime'
    end
    object LabelBFountainFXDelPerTime: TLabel
      Left = 8
      Top = 112
      Width = 55
      Height = 13
      Caption = 'DelPerTime'
    end
    object LabelBFountainFXVelocityMax: TLabel
      Left = 8
      Top = 152
      Width = 57
      Height = 13
      Caption = 'VelocityMax'
    end
    object LabelBFountainFXVelocityMin: TLabel
      Left = 8
      Top = 192
      Width = 54
      Height = 13
      Caption = 'VelocityMin'
    end
    object LabelBFountainFXAngleStartMax: TLabel
      Left = 8
      Top = 232
      Width = 69
      Height = 13
      Caption = 'AngleStartMax'
    end
    object LabelBFountainFXAngleStartMin: TLabel
      Left = 8
      Top = 272
      Width = 66
      Height = 13
      Caption = 'AngleStartMin'
    end
    object LabelBFountainFXFloor: TLabel
      Left = 8
      Top = 312
      Width = 23
      Height = 13
      Caption = 'Floor'
    end
    object LabelBFountainFXPositionDispersion: TLabel
      Left = 8
      Top = 348
      Width = 86
      Height = 13
      Caption = 'PositionDispersion'
    end
    object LabelBFountainFXPositionDispersionRange: TLabel
      Left = 8
      Top = 380
      Width = 77
      Height = 13
      Caption = 'Pos.Disp.Range'
    end
    object LabelBFountainFXOffset: TLabel
      Left = 8
      Top = 412
      Width = 28
      Height = 13
      Caption = 'Offset'
    end
    object LabelBFountainFXScaleFactor: TLabel
      Left = 112
      Top = 32
      Width = 57
      Height = 13
      Caption = 'ScaleFactor'
    end
    object LabelBFountainFXFountainSizeMin: TLabel
      Left = 112
      Top = 72
      Width = 78
      Height = 13
      Caption = 'FountainSizeMin'
    end
    object LabelBFountainFXFountainSizeMax: TLabel
      Left = 112
      Top = 112
      Width = 81
      Height = 13
      Caption = 'FountainSizeMax'
    end
    object LabelBFountainFXParticlesSizeMax: TLabel
      Left = 112
      Top = 152
      Width = 80
      Height = 13
      Caption = 'ParticlesSizeMax'
    end
    object LabelBFountainFXParticlesSizeMin: TLabel
      Left = 112
      Top = 192
      Width = 77
      Height = 13
      Caption = 'ParticlesSizeMin'
    end
    object LabelBFountainFXBoundingFactorMax: TLabel
      Left = 112
      Top = 232
      Width = 95
      Height = 13
      Caption = 'BoundingFactorMax'
    end
    object LabelBFountainFXBoundingFactorMin: TLabel
      Left = 112
      Top = 272
      Width = 92
      Height = 13
      Caption = 'BoundingFactorMin'
    end
    object LabelBFountainFXParticleMassMin: TLabel
      Left = 112
      Top = 312
      Width = 77
      Height = 13
      Caption = 'ParticleMassMin'
    end
    object LabelBFountainFXParticleMassMax: TLabel
      Left = 112
      Top = 348
      Width = 80
      Height = 13
      Caption = 'ParticleMassMax'
    end
    object LabelBFountainFXTimesFactorMin: TLabel
      Left = 112
      Top = 380
      Width = 75
      Height = 13
      Caption = 'TimesFactorMin'
    end
    object LabelBFountainFXTimesFactorMax: TLabel
      Left = 112
      Top = 412
      Width = 78
      Height = 13
      Caption = 'TimesFactorMax'
    end
    object LabelBFountainFXLifeFactorMin: TLabel
      Left = 240
      Top = 16
      Width = 64
      Height = 13
      Caption = 'LifeFactorMin'
    end
    object LabelBFountainFXLifeFactorMax: TLabel
      Left = 216
      Top = 52
      Width = 67
      Height = 13
      Caption = 'LifeFactorMax'
    end
    object LabelBFountainFXColorStart: TLabel
      Left = 216
      Top = 92
      Width = 46
      Height = 13
      Caption = 'ColorStart'
    end
    object LabelBFountainFXColorEnd: TLabel
      Left = 216
      Top = 132
      Width = 43
      Height = 13
      Caption = 'ColorEnd'
    end
    object LabelBFountainFXBlendingMode: TLabel
      Left = 216
      Top = 172
      Width = 68
      Height = 13
      Caption = 'BlendingMode'
    end
    object LabelBFountainFXSpritesPerTexture: TLabel
      Left = 216
      Top = 212
      Width = 84
      Height = 13
      Caption = 'SpritesPerTexture'
    end
    object LabelBFountainFXLibMaterialName: TLabel
      Left = 216
      Top = 252
      Width = 79
      Height = 13
      Caption = 'LibMaterialName'
    end
    object LabelBFountainFXGravity: TLabel
      Left = 216
      Top = 292
      Width = 33
      Height = 13
      Caption = 'Gravity'
    end
    object LabelBFountainFXStartScale: TLabel
      Left = 216
      Top = 332
      Width = 49
      Height = 13
      Caption = 'StartScale'
    end
    object LabelBFountainFXStopScale: TLabel
      Left = 216
      Top = 368
      Width = 49
      Height = 13
      Caption = 'StopScale'
    end
    object LabelBFountainFXPowerScale: TLabel
      Left = 216
      Top = 403
      Width = 57
      Height = 13
      Caption = 'PowerScale'
    end
    object LabelBFountainFXPowerColor: TLabel
      Left = 216
      Top = 436
      Width = 54
      Height = 13
      Caption = 'PowerColor'
    end
    object LabelBFountainFXDirection: TLabel
      Left = 8
      Top = 444
      Width = 42
      Height = 13
      Caption = 'Direction'
    end
    object LabelBFountainFXUp: TLabel
      Left = 112
      Top = 444
      Width = 14
      Height = 13
      Caption = 'Up'
    end
    object CheckBoxBFountainFXActived: TCheckBox
      Left = 8
      Top = 16
      Width = 57
      Height = 17
      Caption = 'Actived'
      TabOrder = 2
      OnClick = CheckBoxBFountainFXActivedClick
    end
    object EditBFountainFXMaxParticles: TEdit
      Left = 8
      Top = 48
      Width = 89
      Height = 21
      TabOrder = 3
      OnChange = EditBFountainFXMaxParticlesChange
    end
    object EditBFountainFXAddPerTime: TEdit
      Left = 8
      Top = 88
      Width = 89
      Height = 21
      TabOrder = 4
      OnChange = EditBFountainFXAddPerTimeChange
    end
    object EditBFountainFXDelPerTime: TEdit
      Left = 8
      Top = 128
      Width = 89
      Height = 21
      TabOrder = 5
      OnChange = EditBFountainFXDelPerTimeChange
    end
    object EditBFountainFXVelocityMax: TEdit
      Left = 8
      Top = 168
      Width = 89
      Height = 21
      TabOrder = 6
      OnChange = EditBFountainFXVelocityMaxChange
    end
    object EditBFountainFXVelocityMin: TEdit
      Left = 8
      Top = 208
      Width = 89
      Height = 21
      TabOrder = 7
      OnChange = EditBFountainFXVelocityMinChange
    end
    object EditBFountainFXAngleStartMax: TEdit
      Left = 8
      Top = 248
      Width = 89
      Height = 21
      TabOrder = 8
      OnChange = EditBFountainFXAngleStartMaxChange
    end
    object EditBFountainFXAngleStartMin: TEdit
      Left = 8
      Top = 288
      Width = 89
      Height = 21
      TabOrder = 9
      OnChange = EditBFountainFXAngleStartMinChange
    end
    object EditBFountainFXFloor: TEdit
      Left = 8
      Top = 328
      Width = 89
      Height = 21
      TabOrder = 10
      OnChange = EditBFountainFXFloorChange
    end
    object EditBFountainFXPositionDispersion: TEdit
      Left = 8
      Top = 360
      Width = 89
      Height = 21
      TabOrder = 11
      OnChange = EditBFountainFXPositionDispersionChange
    end
    object EditBFountainFXPositionDispersionRange: TEdit
      Left = 8
      Top = 393
      Width = 73
      Height = 21
      TabOrder = 12
    end
    object EditBFountainFXOffset: TEdit
      Left = 8
      Top = 424
      Width = 73
      Height = 21
      TabOrder = 13
    end
    object EditBFountainFXScaleFactor: TEdit
      Left = 112
      Top = 48
      Width = 73
      Height = 21
      TabOrder = 14
    end
    object EditBFountainFXFountainSizeMin: TEdit
      Left = 112
      Top = 88
      Width = 89
      Height = 21
      TabOrder = 15
      OnChange = EditBFountainFXFountainSizeMinChange
    end
    object EditBFountainFXFountainSizeMax: TEdit
      Left = 112
      Top = 128
      Width = 89
      Height = 21
      TabOrder = 16
      OnChange = EditBFountainFXFountainSizeMaxChange
    end
    object EditBFountainFXParticlesSizeMax: TEdit
      Left = 112
      Top = 168
      Width = 89
      Height = 21
      TabOrder = 17
      OnChange = EditBFountainFXParticlesSizeMaxChange
    end
    object EditBFountainFXParticlesSizeMin: TEdit
      Left = 112
      Top = 208
      Width = 89
      Height = 21
      TabOrder = 18
      OnChange = EditBFountainFXParticlesSizeMinChange
    end
    object EditBFountainFXBoundingFactorMax: TEdit
      Left = 112
      Top = 248
      Width = 89
      Height = 21
      TabOrder = 19
      OnChange = EditBFountainFXBoundingFactorMaxChange
    end
    object EditBFountainFXBoundingFactorMin: TEdit
      Left = 112
      Top = 288
      Width = 89
      Height = 21
      TabOrder = 20
      OnChange = EditBFountainFXBoundingFactorMinChange
    end
    object EditBFountainFXParticleMassMin: TEdit
      Left = 112
      Top = 328
      Width = 89
      Height = 21
      TabOrder = 21
      OnChange = EditBFountainFXParticleMassMinChange
    end
    object EditBFountainFXParticleMassMax: TEdit
      Left = 112
      Top = 360
      Width = 89
      Height = 21
      TabOrder = 22
      OnChange = EditBFountainFXParticleMassMaxChange
    end
    object EditBFountainFXTimesFactorMin: TEdit
      Left = 112
      Top = 393
      Width = 89
      Height = 21
      TabOrder = 23
      OnChange = EditBFountainFXTimesFactorMinChange
    end
    object EditBFountainFXTimesFactorMax: TEdit
      Left = 112
      Top = 424
      Width = 89
      Height = 21
      TabOrder = 24
      OnChange = EditBFountainFXTimesFactorMaxChange
    end
    object EditBFountainFXLifeFactorMin: TEdit
      Left = 216
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 25
      OnChange = EditBFountainFXLifeFactorMinChange
    end
    object EditBFountainFXLifeFactorMax: TEdit
      Left = 216
      Top = 68
      Width = 89
      Height = 21
      TabOrder = 26
      OnChange = EditBFountainFXLifeFactorMaxChange
    end
    object CheckBoxBFountainFXBounding: TCheckBox
      Left = 64
      Top = 16
      Width = 57
      Height = 17
      Caption = 'Bound.'
      TabOrder = 27
      OnClick = CheckBoxBFountainFXBoundingClick
    end
    object EditBFountainFXColorStart: TEdit
      Left = 216
      Top = 108
      Width = 73
      Height = 21
      TabOrder = 28
    end
    object EditBFountainFXColorEnd: TEdit
      Left = 216
      Top = 148
      Width = 73
      Height = 21
      TabOrder = 1
    end
    object CheckBoxBFountainFXZWrite: TCheckBox
      Left = 120
      Top = 16
      Width = 50
      Height = 17
      Caption = 'ZWrite'
      TabOrder = 29
      OnClick = CheckBoxBFountainFXZWriteClick
    end
    object CheckBoxBFountainFXZTest: TCheckBox
      Left = 172
      Top = 16
      Width = 49
      Height = 17
      Caption = 'ZTest'
      TabOrder = 30
      OnClick = CheckBoxBFountainFXZTestClick
    end
    object ComboBoxBFountainFXBlendingMode: TComboBox
      Left = 216
      Top = 188
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 31
      OnChange = ComboBoxBFountainFXBlendingModeChange
      Items.Strings = (
        'bmOpaque'
        'bmTransparency'
        'bmAdditive'
        'bmAlphaTest50'
        'bmAlphaTest100'
        'bmModulate')
    end
    object ComboBoxBFountainFXSpritesPerTexture: TComboBox
      Left = 216
      Top = 228
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 32
      OnChange = ComboBoxBFountainFXSpritesPerTextureChange
      Items.Strings = (
        'sptOne'
        'sptFour')
    end
    object EditBFountainFXLibMaterialName: TEdit
      Left = 216
      Top = 268
      Width = 89
      Height = 21
      TabOrder = 33
      OnChange = EditBFountainFXLibMaterialNameChange
    end
    object EditBFountainFXGravity: TEdit
      Left = 216
      Top = 308
      Width = 89
      Height = 21
      TabOrder = 34
      OnChange = EditBFountainFXGravityChange
    end
    object EditBFountainFXStartScale: TEdit
      Left = 216
      Top = 348
      Width = 89
      Height = 21
      TabOrder = 35
      OnChange = EditBFountainFXStartScaleChange
    end
    object EditBFountainFXStopScale: TEdit
      Left = 216
      Top = 381
      Width = 89
      Height = 21
      TabOrder = 36
      OnChange = EditBFountainFXStopScaleChange
    end
    object EditBFountainFXPowerScale: TEdit
      Left = 216
      Top = 416
      Width = 89
      Height = 21
      TabOrder = 37
      OnChange = EditBFountainFXPowerScaleChange
    end
    object EditBFountainFXPowerColor: TEdit
      Left = 216
      Top = 448
      Width = 89
      Height = 21
      TabOrder = 0
      OnChange = EditBFountainFXPowerColorChange
    end
    object ButtonBFountainFXPositionDispersionRange: TButton
      Left = 80
      Top = 393
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 38
      OnClick = ButtonBFountainFXPositionDispersionRangeClick
    end
    object ButtonBFountainFXOffset: TButton
      Left = 80
      Top = 424
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 39
      OnClick = ButtonBFountainFXOffsetClick
    end
    object ButtonBFountainFXScaleFactor: TButton
      Left = 184
      Top = 48
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 40
      OnClick = ButtonBFountainFXScaleFactorClick
    end
    object ButtonBFountainFXColorStart: TButton
      Left = 288
      Top = 107
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 41
      OnClick = ButtonBFountainFXColorStartClick
    end
    object ButtonBFountainFXColorEnd: TButton
      Left = 288
      Top = 147
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 42
      OnClick = ButtonBFountainFXColorEndClick
    end
    object EditBFountainFXDirection: TEdit
      Left = 8
      Top = 456
      Width = 73
      Height = 21
      TabOrder = 43
    end
    object ButtonBFountainFXDirection: TButton
      Left = 80
      Top = 456
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 44
      OnClick = ButtonBFountainFXDirectionClick
    end
    object EditBFountainFXUp: TEdit
      Left = 112
      Top = 456
      Width = 73
      Height = 21
      TabOrder = 45
    end
    object ButtonBFountainFXUp: TButton
      Left = 184
      Top = 456
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 46
      OnClick = ButtonBFountainFXUpClick
    end
  end
  object GroupBoxBTrailFX: TGroupBox
    Left = 850
    Top = 0
    Width = 110
    Height = 485
    Caption = 'BTrailFX'
    TabOrder = 5
    object LabelBTrailFXVertLimit: TLabel
      Left = 8
      Top = 16
      Width = 40
      Height = 13
      Caption = 'VertLimit'
    end
    object LabelBTrailFXTimeLimit: TLabel
      Left = 8
      Top = 49
      Width = 44
      Height = 13
      Caption = 'TimeLimit'
    end
    object LabelBTrailFXMinDistance: TLabel
      Left = 8
      Top = 89
      Width = 59
      Height = 13
      Caption = 'MinDistance'
    end
    object LabelBTrailFXAlpha: TLabel
      Left = 8
      Top = 126
      Width = 27
      Height = 13
      Caption = 'Alpha'
    end
    object LabelBTrailFXUVScale: TLabel
      Left = 8
      Top = 180
      Width = 42
      Height = 13
      Caption = 'UVScale'
    end
    object LabelBTrailFXMarkStyle: TLabel
      Left = 8
      Top = 220
      Width = 47
      Height = 13
      Caption = 'MarkStyle'
    end
    object LabelBTrailFXMarkWidth: TLabel
      Left = 8
      Top = 260
      Width = 52
      Height = 13
      Caption = 'MarkWidth'
    end
    object LabelBTrailFXLibMaterialName: TLabel
      Left = 8
      Top = 334
      Width = 79
      Height = 13
      Caption = 'LibMaterialName'
    end
    object LabelBTrailFXPosition: TLabel
      Left = 8
      Top = 374
      Width = 37
      Height = 13
      Caption = 'Position'
    end
    object LabelBTrailFXDirection: TLabel
      Left = 8
      Top = 410
      Width = 42
      Height = 13
      Caption = 'Direction'
    end
    object LabelBTrailFXUp: TLabel
      Left = 8
      Top = 444
      Width = 14
      Height = 13
      Caption = 'Up'
    end
    object EditBTrailFXVertLimit: TEdit
      Left = 8
      Top = 28
      Width = 89
      Height = 21
      TabOrder = 0
      OnChange = EditBTrailFXVertLimitChange
    end
    object EditBTrailFXTimeLimit: TEdit
      Left = 8
      Top = 65
      Width = 89
      Height = 21
      TabOrder = 2
      OnChange = EditBTrailFXTimeLimitChange
    end
    object EditBTrailFXMinDistance: TEdit
      Left = 8
      Top = 105
      Width = 89
      Height = 21
      TabOrder = 3
      OnChange = EditBTrailFXMinDistanceChange
    end
    object EditBTrailFXAlpha: TEdit
      Left = 8
      Top = 140
      Width = 89
      Height = 21
      TabOrder = 4
      OnChange = EditBTrailFXAlphaChange
    end
    object CheckBoxBTrailFXAlphaFade: TCheckBox
      Left = 8
      Top = 161
      Width = 89
      Height = 21
      Caption = 'AlphaFade'
      TabOrder = 5
      OnClick = CheckBoxBTrailFXAlphaFadeClick
    end
    object EditBTrailFXUVScale: TEdit
      Left = 8
      Top = 196
      Width = 89
      Height = 21
      TabOrder = 6
      OnChange = EditBTrailFXUVScaleChange
    end
    object ComboBoxBTrailFXMarkStyle: TComboBox
      Left = 8
      Top = 236
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 7
      OnChange = ComboBoxBTrailFXMarkStyleChange
      Items.Strings = (
        'msUp'
        'msDirection'
        'msFaceCamera')
    end
    object EditBTrailFXMarkWidth: TEdit
      Left = 8
      Top = 276
      Width = 89
      Height = 21
      TabOrder = 8
      OnChange = EditBTrailFXMarkWidthChange
    end
    object CheckBoxBTrailFXEnabled: TCheckBox
      Left = 8
      Top = 299
      Width = 49
      Height = 17
      Caption = 'Enabled'
      TabOrder = 9
      OnClick = CheckBoxBTrailFXEnabledClick
    end
    object CheckBoxBTrailFXZWrite: TCheckBox
      Left = 8
      Top = 315
      Width = 51
      Height = 17
      Caption = 'ZWrite'
      TabOrder = 10
      OnClick = CheckBoxBTrailFXZWriteClick
    end
    object CheckBoxBTrailFXZTest: TCheckBox
      Left = 60
      Top = 299
      Width = 47
      Height = 17
      Caption = 'ZTest'
      TabOrder = 11
      OnClick = CheckBoxBTrailFXZTestClick
    end
    object EditBTrailFXLibMaterialName: TEdit
      Left = 8
      Top = 350
      Width = 89
      Height = 21
      TabOrder = 12
      OnChange = EditBTrailFXLibMaterialNameChange
    end
    object EditBTrailFXPosition: TEdit
      Left = 8
      Top = 390
      Width = 73
      Height = 21
      TabOrder = 13
    end
    object EditBTrailFXDirection: TEdit
      Left = 8
      Top = 423
      Width = 73
      Height = 21
      TabOrder = 14
    end
    object EditBTrailFXUp: TEdit
      Left = 8
      Top = 457
      Width = 73
      Height = 21
      TabOrder = 1
    end
    object ButtonBTrailFXPosition: TButton
      Left = 80
      Top = 389
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 15
      OnClick = ButtonBTrailFXPositionClick
    end
    object ButtonBTrailFXDirection: TButton
      Left = 80
      Top = 422
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 16
      OnClick = ButtonBTrailFXDirectionClick
    end
    object ButtonBTrailFXUp: TButton
      Left = 80
      Top = 456
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 17
      OnClick = ButtonBTrailFXUpClick
    end
    object CheckBoxBTrailFXUVRepeat: TCheckBox
      Left = 60
      Top = 315
      Width = 49
      Height = 17
      Caption = 'UVRepeat'
      TabOrder = 18
      OnClick = CheckBoxBTrailFXUVRepeatClick
    end
  end
  object GroupBoxBAtmosphereFX: TGroupBox
    Left = 960
    Top = 0
    Width = 297
    Height = 485
    Caption = 'BAtmosphereFX'
    TabOrder = 6
    object LabelBAtmosphereFXSlices: TLabel
      Left = 8
      Top = 16
      Width = 28
      Height = 13
      Caption = 'Slices'
    end
    object LabelBAtmosphereFXOpacity: TLabel
      Left = 8
      Top = 56
      Width = 36
      Height = 13
      Caption = 'Opacity'
    end
    object LabelBAtmosphereFXAtmosphereRadius: TLabel
      Left = 8
      Top = 96
      Width = 89
      Height = 13
      Caption = 'AtmosphereRadius'
    end
    object LabelBAtmosphereFXPlanetRadius: TLabel
      Left = 8
      Top = 136
      Width = 63
      Height = 13
      Caption = 'PlanetRadius'
    end
    object LabelBAtmosphereFXLowAtmColor: TLabel
      Left = 8
      Top = 176
      Width = 62
      Height = 13
      Caption = 'LowAtmColor'
    end
    object LabelBAtmosphereFXHighAtmColor: TLabel
      Left = 8
      Top = 216
      Width = 64
      Height = 13
      Caption = 'HighAtmColor'
    end
    object LabelBAtmosphereFXBlendingMode: TLabel
      Left = 8
      Top = 256
      Width = 68
      Height = 13
      Caption = 'BlendingMode'
    end
    object LabelBAtmosphereFXPosition: TLabel
      Left = 8
      Top = 296
      Width = 37
      Height = 13
      Caption = 'Position'
    end
    object EditBAtmosphereFXSlices: TEdit
      Left = 8
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 0
      OnChange = EditBAtmosphereFXSlicesChange
    end
    object EditBAtmosphereFXOpacity: TEdit
      Left = 8
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 2
      OnChange = EditBAtmosphereFXOpacityChange
    end
    object EditBAtmosphereFXAtmosphereRadius: TEdit
      Left = 8
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 3
      OnChange = EditBAtmosphereFXAtmosphereRadiusChange
    end
    object EditBAtmosphereFXPlanetRadius: TEdit
      Left = 8
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 4
      OnChange = EditBAtmosphereFXPlanetRadiusChange
    end
    object EditBAtmosphereFXLowAtmColor: TEdit
      Left = 8
      Top = 192
      Width = 73
      Height = 21
      TabOrder = 5
    end
    object EditBAtmosphereFXHighAtmColor: TEdit
      Left = 8
      Top = 232
      Width = 73
      Height = 21
      TabOrder = 6
    end
    object ComboBoxBAtmosphereFXBlendingMode: TComboBox
      Left = 8
      Top = 272
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 7
      OnChange = ComboBoxBAtmosphereFXBlendingModeChange
      Items.Strings = (
        'abmOneMinusDstColor'
        'abmOneMinusSrcAlpha')
    end
    object EditBAtmosphereFXPosition: TEdit
      Left = 8
      Top = 312
      Width = 73
      Height = 21
      TabOrder = 1
    end
    object CheckBoxBAtmosphereFXVisible: TCheckBox
      Left = 8
      Top = 336
      Width = 65
      Height = 21
      Caption = 'Visible'
      TabOrder = 8
      OnClick = CheckBoxBAtmosphereFXVisibleClick
    end
    object ButtonBAtmosphereFXLowAtmColor: TButton
      Left = 80
      Top = 191
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 9
      OnClick = ButtonBAtmosphereFXLowAtmColorClick
    end
    object ButtonBAtmosphereFXHighAtmColor: TButton
      Left = 80
      Top = 231
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 10
      OnClick = ButtonBAtmosphereFXHighAtmColorClick
    end
    object ButtonBAtmosphereFXPosition: TButton
      Left = 80
      Top = 311
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 11
      OnClick = ButtonBAtmosphereFXPositionClick
    end
  end
  object GroupBoxBSpriteFX: TGroupBox
    Left = 0
    Top = 480
    Width = 489
    Height = 369
    Caption = 'BSpriteFX'
    TabOrder = 7
    object LabelBSpriteFXWidth: TLabel
      Left = 8
      Top = 16
      Width = 28
      Height = 13
      Caption = 'Width'
    end
    object LabelBSpriteFXHeight: TLabel
      Left = 8
      Top = 56
      Width = 31
      Height = 13
      Caption = 'Height'
    end
    object LabelBSpriteFXRotation: TLabel
      Left = 8
      Top = 96
      Width = 40
      Height = 13
      Caption = 'Rotation'
    end
    object LabelBSpriteFXAlphaChannel: TLabel
      Left = 8
      Top = 136
      Width = 66
      Height = 13
      Caption = 'AlphaChannel'
    end
    object LabelBSpriteFXStartColor: TLabel
      Left = 8
      Top = 176
      Width = 46
      Height = 13
      Caption = 'StartColor'
    end
    object LabelBSpriteFXLifeColor: TLabel
      Left = 8
      Top = 216
      Width = 41
      Height = 13
      Caption = 'LifeColor'
    end
    object LabelBSpriteFXEndColor: TLabel
      Left = 104
      Top = 16
      Width = 43
      Height = 13
      Caption = 'EndColor'
    end
    object LabelBSpriteFXLibMaterialName: TLabel
      Left = 104
      Top = 56
      Width = 79
      Height = 13
      Caption = 'LibMaterialName'
    end
    object LabelBSpriteFXStartTime: TLabel
      Left = 104
      Top = 96
      Width = 45
      Height = 13
      Caption = 'StartTime'
    end
    object LabelBSpriteFXLifeTime: TLabel
      Left = 104
      Top = 136
      Width = 40
      Height = 13
      Caption = 'LifeTime'
    end
    object LabelBSpriteFXEndTime: TLabel
      Left = 104
      Top = 176
      Width = 42
      Height = 13
      Caption = 'EndTime'
    end
    object LabelBSpriteFXOnEndTimeState: TLabel
      Left = 104
      Top = 216
      Width = 81
      Height = 13
      Caption = 'OnEndTimeState'
    end
    object LabelBSpriteFXPosition: TLabel
      Left = 200
      Top = 16
      Width = 37
      Height = 13
      Caption = 'Position'
    end
    object LabelBSpriteFXScale: TLabel
      Left = 200
      Top = 56
      Width = 27
      Height = 13
      Caption = 'Scale'
    end
    object LabelBSpriteFXDirection: TLabel
      Left = 200
      Top = 96
      Width = 42
      Height = 13
      Caption = 'Direction'
    end
    object LabelBSpriteFXUp: TLabel
      Left = 200
      Top = 136
      Width = 14
      Height = 13
      Caption = 'Up'
    end
    object LabelBSpriteFXStartPower: TLabel
      Left = 8
      Top = 280
      Width = 52
      Height = 13
      Caption = 'StartPower'
    end
    object LabelBSpriteFXEndPower: TLabel
      Left = 72
      Top = 280
      Width = 49
      Height = 13
      Caption = 'EndPower'
    end
    object LabelBSpriteFXTurn: TLabel
      Left = 136
      Top = 280
      Width = 22
      Height = 13
      Caption = 'Turn'
    end
    object LabelBSpriteFXStartScale: TLabel
      Left = 200
      Top = 280
      Width = 49
      Height = 13
      Caption = 'StartScale'
    end
    object LabelBSpriteFXEndScale: TLabel
      Left = 200
      Top = 320
      Width = 46
      Height = 13
      Caption = 'EndScale'
    end
    object LabelBSpriteFXStartRotation: TLabel
      Left = 8
      Top = 320
      Width = 42
      Height = 13
      Caption = 'StartRot.'
    end
    object LabelBSpriteFXEndRotation: TLabel
      Left = 72
      Top = 320
      Width = 39
      Height = 13
      Caption = 'EndRot.'
    end
    object LabelBSpriteFXSleepTime: TLabel
      Left = 136
      Top = 320
      Width = 50
      Height = 13
      Caption = 'SleepTime'
    end
    object LabelBSpriteFXBirthTime: TLabel
      Left = 296
      Top = 16
      Width = 44
      Height = 13
      Caption = 'BirthTime'
    end
    object LabelBSpriteFXTexScale: TLabel
      Left = 296
      Top = 136
      Width = 45
      Height = 13
      Caption = 'TexScale'
    end
    object LabelBSpriteFXTexScroll: TLabel
      Left = 296
      Top = 176
      Width = 44
      Height = 13
      Caption = 'TexScroll'
    end
    object LabelBSpriteFXTexOffset: TLabel
      Left = 296
      Top = 216
      Width = 46
      Height = 13
      Caption = 'TexOffset'
    end
    object LabelBSpriteFXTurnTime: TLabel
      Left = 264
      Top = 256
      Width = 45
      Height = 13
      Caption = 'TurnTime'
    end
    object LabelBSpriteFXScrollTime: TLabel
      Left = 328
      Top = 256
      Width = 49
      Height = 13
      Caption = 'ScrollTime'
    end
    object LabelBSpriteFXAlphaStartFactor: TLabel
      Left = 392
      Top = 16
      Width = 79
      Height = 13
      Caption = 'AlphaStartFactor'
    end
    object LabelBSpriteFXAlphaEndFactor: TLabel
      Left = 392
      Top = 56
      Width = 76
      Height = 13
      Caption = 'AlphaEndFactor'
    end
    object LabelBSpriteFXAlphaTime: TLabel
      Left = 392
      Top = 96
      Width = 50
      Height = 13
      Caption = 'AlphaTime'
    end
    object LabelBSpriteFXAlphaDelta: TLabel
      Left = 392
      Top = 136
      Width = 52
      Height = 13
      Caption = 'AlphaDelta'
    end
    object LabelBSpriteFXAlphaPower: TLabel
      Left = 392
      Top = 176
      Width = 57
      Height = 13
      Caption = 'AlphaPower'
    end
    object EditBSpriteFXWidth: TEdit
      Left = 8
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 0
      OnChange = EditBSpriteFXWidthChange
    end
    object EditBSpriteFXHeight: TEdit
      Left = 8
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 2
      OnChange = EditBSpriteFXHeightChange
    end
    object EditBSpriteFXRotation: TEdit
      Left = 8
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 3
      OnChange = EditBSpriteFXRotationChange
    end
    object EditBSpriteFXAlphaChannel: TEdit
      Left = 8
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 4
      OnChange = EditBSpriteFXAlphaChannelChange
    end
    object CheckBoxBSpriteFXNoZWrite: TCheckBox
      Left = 11
      Top = 256
      Width = 66
      Height = 21
      Caption = 'NoZWrite'
      TabOrder = 5
      OnClick = CheckBoxBSpriteFXNoZWriteClick
    end
    object CheckBoxBSpriteFXNoZTest: TCheckBox
      Left = 78
      Top = 256
      Width = 62
      Height = 21
      Caption = 'NoZTest'
      TabOrder = 6
      OnClick = CheckBoxBSpriteFXNoZTestClick
    end
    object CheckBoxBSpriteFXMirrorU: TCheckBox
      Left = 148
      Top = 257
      Width = 53
      Height = 21
      Caption = 'MirrorU'
      TabOrder = 7
      OnClick = CheckBoxBSpriteFXMirrorUClick
    end
    object CheckBoxBSpriteFXMirrorV: TCheckBox
      Left = 202
      Top = 257
      Width = 55
      Height = 21
      Caption = 'MirrorV'
      TabOrder = 9
      OnClick = CheckBoxBSpriteFXMirrorVClick
    end
    object EditBSpriteFXStartColor: TEdit
      Left = 8
      Top = 192
      Width = 73
      Height = 21
      TabOrder = 10
    end
    object EditBSpriteFXLifeColor: TEdit
      Left = 8
      Top = 232
      Width = 73
      Height = 21
      TabOrder = 11
    end
    object EditBSpriteFXEndColor: TEdit
      Left = 104
      Top = 32
      Width = 73
      Height = 21
      TabOrder = 12
    end
    object CheckBoxBSpriteFXUseLifeColor: TCheckBox
      Left = 200
      Top = 224
      Width = 89
      Height = 21
      Caption = 'UseLifeColor'
      TabOrder = 13
      OnClick = CheckBoxBSpriteFXUseLifeColorClick
    end
    object EditBSpriteFXLibMaterialName: TEdit
      Left = 104
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 14
      OnChange = EditBSpriteFXLibMaterialNameChange
    end
    object EditBSpriteFXStartTime: TEdit
      Left = 104
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 15
      OnChange = EditBSpriteFXStartTimeChange
    end
    object EditBSpriteFXLifeTime: TEdit
      Left = 104
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 16
      OnChange = EditBSpriteFXLifeTimeChange
    end
    object EditBSpriteFXEndTime: TEdit
      Left = 104
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 17
      OnChange = EditBSpriteFXEndTimeChange
    end
    object EditBSpriteFXOnEndTimeState: TEdit
      Left = 104
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 18
      OnChange = EditBSpriteFXOnEndTimeStateChange
    end
    object CheckBoxBSpriteFXOnEndTimeFree: TCheckBox
      Left = 200
      Top = 208
      Width = 89
      Height = 21
      Caption = 'OnEndTimeFree'
      TabOrder = 19
      OnClick = CheckBoxBSpriteFXOnEndTimeFreeClick
    end
    object EditBSpriteFXPosition: TEdit
      Left = 200
      Top = 32
      Width = 73
      Height = 21
      TabOrder = 20
    end
    object EditBSpriteFXScale: TEdit
      Left = 200
      Top = 72
      Width = 73
      Height = 21
      TabOrder = 21
    end
    object EditBSpriteFXDirection: TEdit
      Left = 200
      Top = 112
      Width = 73
      Height = 21
      TabOrder = 22
    end
    object EditBSpriteFXUp: TEdit
      Left = 200
      Top = 152
      Width = 73
      Height = 21
      TabOrder = 1
    end
    object CheckBoxBSpriteFXVisible: TCheckBox
      Left = 200
      Top = 240
      Width = 57
      Height = 21
      Caption = 'Visible'
      TabOrder = 8
      OnClick = CheckBoxBSpriteFXVisibleClick
    end
    object CheckBoxBSpriteFXTimeLoop: TCheckBox
      Left = 200
      Top = 176
      Width = 73
      Height = 17
      Caption = 'TimeLoop'
      TabOrder = 23
      OnClick = CheckBoxBSpriteFXTimeLoopClick
    end
    object ButtonBSpriteFXStartColor: TButton
      Left = 80
      Top = 191
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 24
      OnClick = ButtonBSpriteFXStartColorClick
    end
    object ButtonBSpriteFXLifeColor: TButton
      Left = 80
      Top = 231
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 25
      OnClick = ButtonBSpriteFXLifeColorClick
    end
    object ButtonBSpriteFXEndColor: TButton
      Left = 176
      Top = 31
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 26
      OnClick = ButtonBSpriteFXEndColorClick
    end
    object ButtonBSpriteFXPosition: TButton
      Left = 272
      Top = 31
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 27
      OnClick = ButtonBSpriteFXPositionClick
    end
    object ButtonBSpriteFXScale: TButton
      Left = 272
      Top = 71
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 28
      OnClick = ButtonBSpriteFXScaleClick
    end
    object ButtonBSpriteFXDirection: TButton
      Left = 272
      Top = 111
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 29
      OnClick = ButtonBSpriteFXDirectionClick
    end
    object ButtonBSpriteFXUp: TButton
      Left = 272
      Top = 151
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 30
      OnClick = ButtonBSpriteFXUpClick
    end
    object EditBSpriteFXStartPower: TEdit
      Left = 8
      Top = 296
      Width = 57
      Height = 21
      TabOrder = 31
      OnChange = EditBSpriteFXStartPowerChange
    end
    object EditBSpriteFXEndPower: TEdit
      Left = 72
      Top = 296
      Width = 57
      Height = 21
      TabOrder = 32
      OnChange = EditBSpriteFXEndPowerChange
    end
    object EditBSpriteFXTurn: TEdit
      Left = 136
      Top = 296
      Width = 57
      Height = 21
      TabOrder = 33
      OnChange = EditBSpriteFXTurnChange
    end
    object EditBSpriteFXStartScale: TEdit
      Left = 200
      Top = 296
      Width = 57
      Height = 21
      TabOrder = 34
      OnChange = EditBSpriteFXStartScaleChange
    end
    object EditBSpriteFXEndScale: TEdit
      Left = 200
      Top = 336
      Width = 57
      Height = 21
      TabOrder = 35
      OnChange = EditBSpriteFXEndScaleChange
    end
    object EditBSpriteFXStartRotation: TEdit
      Left = 8
      Top = 336
      Width = 57
      Height = 21
      TabOrder = 36
      OnChange = EditBSpriteFXStartRotationChange
    end
    object EditBSpriteFXEndRotation: TEdit
      Left = 72
      Top = 336
      Width = 57
      Height = 21
      TabOrder = 37
      OnChange = EditBSpriteFXEndRotationChange
    end
    object EditBSpriteFXSleepTime: TEdit
      Left = 136
      Top = 336
      Width = 57
      Height = 21
      TabOrder = 38
      OnChange = EditBSpriteFXSleepTimeChange
    end
    object EditBSpriteFXBirthTime: TEdit
      Left = 296
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 39
      OnChange = EditBSpriteFXBirthTimeChange
    end
    object CheckBoxBSpriteFXLerpScale: TCheckBox
      Left = 264
      Top = 310
      Width = 73
      Height = 17
      Caption = 'LerpScale'
      TabOrder = 40
      OnClick = CheckBoxBSpriteFXLerpScaleClick
    end
    object CheckBoxBSpriteFXLerpRotation: TCheckBox
      Left = 264
      Top = 326
      Width = 73
      Height = 17
      Caption = 'LerpRotate'
      TabOrder = 41
      OnClick = CheckBoxBSpriteFXLerpRotationClick
    end
    object CheckBoxBSpriteFXLerpPosition: TCheckBox
      Left = 296
      Top = 54
      Width = 57
      Height = 17
      Caption = 'LerpPos'
      TabOrder = 42
      OnClick = CheckBoxBSpriteFXLerpPositionClick
    end
    object EditBSpriteFXStartPosition: TEdit
      Left = 296
      Top = 88
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 43
    end
    object ButtonBSpriteFXStartPosition: TButton
      Left = 368
      Top = 87
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 44
      OnClick = ButtonBSpriteFXStartPositionClick
    end
    object EditBSpriteFXEndPosition: TEdit
      Left = 296
      Top = 112
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 45
    end
    object ButtonBSpriteFXEndPosition: TButton
      Left = 368
      Top = 111
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 46
      OnClick = ButtonBSpriteFXEndPositionClick
    end
    object CheckBoxBSpriteFXLerpAround: TCheckBox
      Left = 296
      Top = 70
      Width = 61
      Height = 17
      Caption = 'L.Around'
      TabOrder = 47
      OnClick = CheckBoxBSpriteFXLerpAroundClick
    end
    object CheckBoxBSpriteFXTimeLoopBackward: TCheckBox
      Left = 200
      Top = 192
      Width = 97
      Height = 17
      Caption = 'TimeLoopBack'
      TabOrder = 48
      OnClick = CheckBoxBSpriteFXTimeLoopBackwardClick
    end
    object CheckBoxBSpriteFXTimeBounceBackward: TCheckBox
      Left = 264
      Top = 342
      Width = 105
      Height = 17
      Caption = 'TimeBounceBack'
      TabOrder = 49
      OnClick = CheckBoxBSpriteFXTimeBounceBackwardClick
    end
    object EditBSpriteFXTexScale: TEdit
      Left = 296
      Top = 152
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 50
    end
    object ButtonBSpriteFXTexScale: TButton
      Left = 368
      Top = 151
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 51
      OnClick = ButtonBSpriteFXTexScaleClick
    end
    object EditBSpriteFXTexScroll: TEdit
      Left = 296
      Top = 192
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 52
    end
    object ButtonBSpriteFXTexScroll: TButton
      Left = 368
      Top = 191
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 53
      OnClick = ButtonBSpriteFXTexScrollClick
    end
    object EditBSpriteFXTexOffset: TEdit
      Left = 296
      Top = 232
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 54
    end
    object ButtonBSpriteFXTexOffset: TButton
      Left = 368
      Top = 231
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 55
      OnClick = ButtonBSpriteFXTexOffsetClick
    end
    object EditBSpriteFXTurnTime: TEdit
      Left = 264
      Top = 272
      Width = 57
      Height = 21
      TabOrder = 56
      OnChange = EditBSpriteFXTurnTimeChange
    end
    object EditBSpriteFXScrollTime: TEdit
      Left = 328
      Top = 272
      Width = 57
      Height = 21
      TabOrder = 57
      OnChange = EditBSpriteFXScrollTimeChange
    end
    object EditBSpriteFXAlphaStartFactor: TEdit
      Left = 392
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 58
      OnChange = EditBSpriteFXAlphaStartFactorChange
    end
    object EditBSpriteFXAlphaEndFactor: TEdit
      Left = 392
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 59
      OnChange = EditBSpriteFXAlphaEndFactorChange
    end
    object EditBSpriteFXAlphaTime: TEdit
      Left = 392
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 60
      OnChange = EditBSpriteFXAlphaTimeChange
    end
    object EditBSpriteFXAlphaDelta: TEdit
      Left = 392
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 61
      OnChange = EditBSpriteFXAlphaDeltaChange
    end
    object EditBSpriteFXAlphaPower: TEdit
      Left = 392
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 62
      OnChange = EditBSpriteFXAlphaPowerChange
    end
    object CheckBoxBSpriteFXAlphaReset: TCheckBox
      Left = 392
      Top = 216
      Width = 89
      Height = 17
      Caption = 'AlphaReset'
      TabOrder = 65
      OnClick = CheckBoxBSpriteFXAlphaResetClick
    end
    object CheckBoxBSpriteFXAlphaDisabled: TCheckBox
      Left = 392
      Top = 232
      Width = 81
      Height = 17
      Caption = 'AlphaDisabled'
      TabOrder = 66
      OnClick = CheckBoxBSpriteFXAlphaDisabledClick
    end
    object CheckBoxBSpriteFXAlphaInvisible: TCheckBox
      Left = 392
      Top = 248
      Width = 89
      Height = 17
      Caption = 'AlphaInvisible'
      TabOrder = 63
      OnClick = CheckBoxBSpriteFXAlphaInvisibleClick
    end
    object CheckBoxBSpriteFXEnabled: TCheckBox
      Left = 392
      Top = 264
      Width = 81
      Height = 17
      Caption = 'Enabled'
      TabOrder = 64
      OnClick = CheckBoxBSpriteFXEnabledClick
    end
  end
  object GroupBoxBAnimatedSpriteFX: TGroupBox
    Left = 485
    Top = 480
    Width = 773
    Height = 369
    Caption = 'BAnimatedSpriteFX'
    TabOrder = 8
    object LabelBAnimatedSpriteFXAnimationsCurrentFrame: TLabel
      Left = 8
      Top = 136
      Width = 63
      Height = 13
      Caption = 'CurrentFrame'
    end
    object LabelBAnimatedSpriteFXAnimationsStartFrame: TLabel
      Left = 8
      Top = 176
      Width = 51
      Height = 13
      Caption = 'StartFrame'
    end
    object LabelBAnimatedSpriteFXAnimationsEndFrame: TLabel
      Left = 8
      Top = 216
      Width = 48
      Height = 13
      Caption = 'EndFrame'
    end
    object LabelBAnimatedSpriteFXAnimationsFrameWidth: TLabel
      Left = 104
      Top = 16
      Width = 57
      Height = 13
      Caption = 'FrameWidth'
    end
    object LabelBAnimatedSpriteFXAnimationsFrameHeight: TLabel
      Left = 104
      Top = 56
      Width = 60
      Height = 13
      Caption = 'FrameHeight'
    end
    object LabelBAnimatedSpriteFXAnimationsLibMaterialName: TLabel
      Left = 104
      Top = 96
      Width = 79
      Height = 13
      Caption = 'LibMaterialName'
    end
    object LabelBAnimatedSpriteFXAnimationsFramesOffsetX: TLabel
      Left = 200
      Top = 96
      Width = 69
      Height = 13
      Caption = 'FramesOffsetX'
    end
    object LabelBAnimatedSpriteFXAnimationsFramesOffsetY: TLabel
      Left = 200
      Top = 136
      Width = 69
      Height = 13
      Caption = 'FramesOffsetY'
    end
    object LabelBAnimatedSpriteFXAnimationsFramesWidth: TLabel
      Left = 200
      Top = 176
      Width = 62
      Height = 13
      Caption = 'FramesWidth'
    end
    object LabelBAnimatedSpriteFXAnimationsFramesHeight: TLabel
      Left = 200
      Top = 216
      Width = 65
      Height = 13
      Caption = 'FramesHeight'
    end
    object LabelBAnimatedSpriteFXAnimationsDimensions: TLabel
      Left = 104
      Top = 136
      Width = 54
      Height = 13
      Caption = 'Dimensions'
    end
    object LabelBAnimatedSpriteFXAnimationsInterval: TLabel
      Left = 104
      Top = 176
      Width = 35
      Height = 13
      Caption = 'Interval'
    end
    object LabelBAnimatedSpriteFXAnimationsFrameRate: TLabel
      Left = 104
      Top = 216
      Width = 52
      Height = 13
      Caption = 'FrameRate'
    end
    object LabelBAnimatedSpriteFXAnimationsMarginsLeft: TLabel
      Left = 296
      Top = 16
      Width = 55
      Height = 13
      Caption = 'MarginsLeft'
    end
    object LabelBAnimatedSpriteFXAnimationsMarginsTop: TLabel
      Left = 296
      Top = 56
      Width = 56
      Height = 13
      Caption = 'MarginsTop'
    end
    object LabelBAnimatedSpriteFXAnimationsMarginsRight: TLabel
      Left = 296
      Top = 96
      Width = 62
      Height = 13
      Caption = 'MarginsRight'
    end
    object LabelBAnimatedSpriteFXAnimationsMarginsBottom: TLabel
      Left = 296
      Top = 136
      Width = 70
      Height = 13
      Caption = 'MarginsBottom'
    end
    object LabelBAnimatedSpriteFXAnimationsImageWidth: TLabel
      Left = 296
      Top = 176
      Width = 57
      Height = 13
      Caption = 'ImageWidth'
    end
    object LabelBAnimatedSpriteFXAnimationsImageHeight: TLabel
      Left = 296
      Top = 216
      Width = 60
      Height = 13
      Caption = 'ImageHeight'
    end
    object LabelBAnimatedSpriteFXInterval: TLabel
      Left = 392
      Top = 56
      Width = 35
      Height = 13
      Caption = 'Interval'
    end
    object LabelBAnimatedSpriteFXAnimationIndex: TLabel
      Left = 392
      Top = 96
      Width = 72
      Height = 13
      Caption = 'AnimationIndex'
    end
    object LabelBAnimatedSpriteFXAnimationMode: TLabel
      Left = 392
      Top = 136
      Width = 73
      Height = 13
      Caption = 'AnimationMode'
    end
    object LabelBAnimatedSpriteFXPixelRatio: TLabel
      Left = 392
      Top = 176
      Width = 47
      Height = 13
      Caption = 'PixelRatio'
    end
    object LabelBAnimatedSpriteFXRotation: TLabel
      Left = 392
      Top = 216
      Width = 40
      Height = 13
      Caption = 'Rotation'
    end
    object LabelBAnimatedSpriteFXFrameRate: TLabel
      Left = 488
      Top = 16
      Width = 52
      Height = 13
      Caption = 'FrameRate'
    end
    object LabelBAnimatedSpriteFXPosition: TLabel
      Left = 488
      Top = 56
      Width = 37
      Height = 13
      Caption = 'Position'
    end
    object LabelBAnimatedSpriteFXScale: TLabel
      Left = 488
      Top = 96
      Width = 27
      Height = 13
      Caption = 'Scale'
    end
    object LabelBAnimatedSpriteFXDirection: TLabel
      Left = 488
      Top = 136
      Width = 42
      Height = 13
      Caption = 'Direction'
    end
    object LabelBAnimatedSpriteFXUp: TLabel
      Left = 488
      Top = 176
      Width = 14
      Height = 13
      Caption = 'Up'
    end
    object LabelBAnimatedSpriteFXOnFrameState: TLabel
      Left = 488
      Top = 216
      Width = 68
      Height = 13
      Caption = 'OnFrameState'
    end
    object LabelBAnimatedSpriteFXOnEndFrameState: TLabel
      Left = 584
      Top = 16
      Width = 87
      Height = 13
      Caption = 'OnEndFrameState'
    end
    object LabelBAnimatedSpriteFXOnStartFrameState: TLabel
      Left = 584
      Top = 56
      Width = 90
      Height = 13
      Caption = 'OnStartFrameState'
    end
    object LabelBAnimatedSpriteFXStartColor: TLabel
      Left = 584
      Top = 96
      Width = 46
      Height = 13
      Caption = 'StartColor'
    end
    object LabelBAnimatedSpriteFXStartTime: TLabel
      Left = 680
      Top = 16
      Width = 45
      Height = 13
      Caption = 'StartTime'
    end
    object LabelBAnimatedSpriteFXLifeColor: TLabel
      Left = 680
      Top = 56
      Width = 41
      Height = 13
      Caption = 'LifeColor'
    end
    object LabelBAnimatedSpriteFXLifeTime: TLabel
      Left = 680
      Top = 96
      Width = 40
      Height = 13
      Caption = 'LifeTime'
    end
    object LabelBAnimatedSpriteFXEndColor: TLabel
      Left = 680
      Top = 136
      Width = 43
      Height = 13
      Caption = 'EndColor'
    end
    object LabelBAnimatedSpriteFXEndTime: TLabel
      Left = 680
      Top = 176
      Width = 42
      Height = 13
      Caption = 'EndTime'
    end
    object LabelBAnimatedSpriteFXOnEndTimeState: TLabel
      Left = 680
      Top = 216
      Width = 81
      Height = 13
      Caption = 'OnEndTimeState'
    end
    object BevelBAnimatedSpriteFXAnimations: TBevel
      Left = 3
      Top = 12
      Width = 387
      Height = 251
      ParentShowHint = False
      Shape = bsFrame
      ShowHint = False
    end
    object LabelBAnimatedSpriteFXAnimations: TLabel
      Left = 8
      Top = 16
      Width = 51
      Height = 13
      Caption = 'Animations'
    end
    object LabelBAnimatedSpriteFXAnimationsFrames: TLabel
      Left = 200
      Top = 16
      Width = 34
      Height = 13
      Caption = 'Frames'
    end
    object BevelBAnimatedSpriteFXAnimationsFrames: TBevel
      Left = 196
      Top = 16
      Width = 97
      Height = 241
    end
    object LabelBAnimatedSpriteFXStartPower: TLabel
      Left = 8
      Top = 264
      Width = 52
      Height = 13
      Caption = 'StartPower'
    end
    object LabelBAnimatedSpriteFXEndPower: TLabel
      Left = 72
      Top = 264
      Width = 49
      Height = 13
      Caption = 'EndPower'
    end
    object LabelBAnimatedSpriteFXTurn: TLabel
      Left = 136
      Top = 264
      Width = 22
      Height = 13
      Caption = 'Turn'
    end
    object LabelBAnimatedSpriteFXStartScale: TLabel
      Left = 200
      Top = 264
      Width = 49
      Height = 13
      Caption = 'StartScale'
    end
    object LabelBAnimatedSpriteFXEndScale: TLabel
      Left = 200
      Top = 304
      Width = 46
      Height = 13
      Caption = 'EndScale'
    end
    object LabelBAnimatedSpriteFXStartRotation: TLabel
      Left = 8
      Top = 304
      Width = 42
      Height = 13
      Caption = 'StartRot.'
    end
    object LabelBAnimatedSpriteFXEndRotation: TLabel
      Left = 72
      Top = 304
      Width = 39
      Height = 13
      Caption = 'EndRot.'
    end
    object LabelBAnimatedSpriteFXSleepTime: TLabel
      Left = 136
      Top = 304
      Width = 50
      Height = 13
      Caption = 'SleepTime'
    end
    object LabelBAnimatedSpriteFXBirthTime: TLabel
      Left = 424
      Top = 256
      Width = 44
      Height = 13
      Caption = 'BirthTime'
    end
    object LabelBAnimatedSpriteFXTurnTime: TLabel
      Left = 424
      Top = 296
      Width = 45
      Height = 13
      Caption = 'TurnTime'
    end
    object LabelBAnimatedSpriteFXAlphaStartFactor: TLabel
      Left = 488
      Top = 256
      Width = 79
      Height = 13
      Caption = 'AlphaStartFactor'
    end
    object LabelBAnimatedSpriteFXAlphaEndFactor: TLabel
      Left = 488
      Top = 296
      Width = 76
      Height = 13
      Caption = 'AlphaEndFactor'
    end
    object LabelBAnimatedSpriteFXAlphaTime: TLabel
      Left = 584
      Top = 256
      Width = 50
      Height = 13
      Caption = 'AlphaTime'
    end
    object LabelBAnimatedSpriteFXAlphaDelta: TLabel
      Left = 584
      Top = 296
      Width = 52
      Height = 13
      Caption = 'AlphaDelta'
    end
    object LabelBAnimatedSpriteFXAlphaPower: TLabel
      Left = 680
      Top = 296
      Width = 57
      Height = 13
      Caption = 'AlphaPower'
    end
    object LabelBAnimatedSpriteFXAxisAlignedX: TLabel
      Left = 506
      Top = 332
      Width = 34
      Height = 13
      Caption = 'Ax.Al.X'
    end
    object LabelBAnimatedSpriteFXAxisAlignedY: TLabel
      Left = 548
      Top = 332
      Width = 34
      Height = 13
      Caption = 'Ax.Al.Y'
    end
    object LabelBAnimatedSpriteFXAxisAlignedToCamDir: TLabel
      Left = 586
      Top = 332
      Width = 54
      Height = 13
      Caption = 'AA2CamDir'
    end
    object LabelBAnimatedSpriteFXAxisAlignedToCamRot: TLabel
      Left = 645
      Top = 332
      Width = 105
      Height = 13
      Caption = 'AxisAlignedToCamRot'
    end
    object EditBAnimatedSpriteFXAnimationsCurrentFrame: TEdit
      Left = 8
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 1
      OnChange = EditBAnimatedSpriteFXAnimationsCurrentFrameChange
    end
    object EditBAnimatedSpriteFXAnimationsStartFrame: TEdit
      Left = 8
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 2
      OnChange = EditBAnimatedSpriteFXAnimationsStartFrameChange
    end
    object EditBAnimatedSpriteFXAnimationsEndFrame: TEdit
      Left = 8
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 3
      OnChange = EditBAnimatedSpriteFXAnimationsEndFrameChange
    end
    object EditBAnimatedSpriteFXAnimationsFrameWidth: TEdit
      Left = 104
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 4
      OnChange = EditBAnimatedSpriteFXAnimationsFrameWidthChange
    end
    object EditBAnimatedSpriteFXAnimationsFrameHeight: TEdit
      Left = 104
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 5
      OnChange = EditBAnimatedSpriteFXAnimationsFrameHeightChange
    end
    object EditBAnimatedSpriteFXAnimationsLibMaterialName: TEdit
      Left = 104
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 6
      OnChange = EditBAnimatedSpriteFXAnimationsLibMaterialNameChange
    end
    object EditBAnimatedSpriteFXAnimationsFramesOffsetX: TEdit
      Left = 200
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 9
      OnChange = EditBAnimatedSpriteFXAnimationsFramesOffsetXChange
    end
    object EditBAnimatedSpriteFXAnimationsFramesOffsetY: TEdit
      Left = 200
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 10
      OnChange = EditBAnimatedSpriteFXAnimationsFramesOffsetYChange
    end
    object EditBAnimatedSpriteFXAnimationsFramesWidth: TEdit
      Left = 200
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 11
      OnChange = EditBAnimatedSpriteFXAnimationsFramesWidthChange
    end
    object EditBAnimatedSpriteFXAnimationsFramesHeight: TEdit
      Left = 200
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 12
      OnChange = EditBAnimatedSpriteFXAnimationsFramesHeightChange
    end
    object ComboBoxBAnimatedSpriteFXAnimationsDimensions: TComboBox
      Left = 104
      Top = 152
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 13
      OnChange = ComboBoxBAnimatedSpriteFXAnimationsDimensionsChange
      Items.Strings = (
        'sfdAuto'
        'sfdManual')
    end
    object EditBAnimatedSpriteFXAnimationsInterval: TEdit
      Left = 104
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 14
      OnChange = EditBAnimatedSpriteFXAnimationsIntervalChange
    end
    object EditBAnimatedSpriteFXAnimationsFrameRate: TEdit
      Left = 104
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 15
      OnChange = EditBAnimatedSpriteFXAnimationsFrameRateChange
    end
    object EditBAnimatedSpriteFXAnimationsMarginsLeft: TEdit
      Left = 296
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 16
      OnChange = EditBAnimatedSpriteFXAnimationsMarginsLeftChange
    end
    object EditBAnimatedSpriteFXAnimationsMarginsTop: TEdit
      Left = 296
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 17
      OnChange = EditBAnimatedSpriteFXAnimationsMarginsTopChange
    end
    object EditBAnimatedSpriteFXAnimationsMarginsRight: TEdit
      Left = 296
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 18
      OnChange = EditBAnimatedSpriteFXAnimationsMarginsRightChange
    end
    object EditBAnimatedSpriteFXAnimationsMarginsBottom: TEdit
      Left = 296
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 19
      OnChange = EditBAnimatedSpriteFXAnimationsMarginsBottomChange
    end
    object EditBAnimatedSpriteFXAnimationsImageWidth: TEdit
      Left = 296
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 20
      OnChange = EditBAnimatedSpriteFXAnimationsImageWidthChange
    end
    object EditBAnimatedSpriteFXAnimationsImageHeight: TEdit
      Left = 296
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 21
      OnChange = EditBAnimatedSpriteFXAnimationsImageHeightChange
    end
    object EditBAnimatedSpriteFXInterval: TEdit
      Left = 392
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 22
      OnChange = EditBAnimatedSpriteFXIntervalChange
    end
    object EditBAnimatedSpriteFXAnimationIndex: TEdit
      Left = 392
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 23
      OnChange = EditBAnimatedSpriteFXAnimationIndexChange
    end
    object ComboBoxBAnimatedSpriteFXAnimationMode: TComboBox
      Left = 392
      Top = 152
      Width = 89
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 7
      OnChange = ComboBoxBAnimatedSpriteFXAnimationModeChange
      Items.Strings = (
        'samNone'
        'samPlayOnce'
        'samLoop'
        'samBounceForward'
        'samBounceBackward'
        'samLoopBackward')
    end
    object EditBAnimatedSpriteFXPixelRatio: TEdit
      Left = 392
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 24
      OnChange = EditBAnimatedSpriteFXPixelRatioChange
    end
    object EditBAnimatedSpriteFXRotation: TEdit
      Left = 392
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 25
      OnChange = EditBAnimatedSpriteFXRotationChange
    end
    object CheckBoxBAnimatedSpriteFXMirrorU: TCheckBox
      Left = 584
      Top = 182
      Width = 65
      Height = 21
      Caption = 'MirrorU'
      TabOrder = 26
      OnClick = CheckBoxBAnimatedSpriteFXMirrorUClick
    end
    object CheckBoxBAnimatedSpriteFXMirrorV: TCheckBox
      Left = 584
      Top = 199
      Width = 65
      Height = 21
      Caption = 'MirrorV'
      TabOrder = 27
      OnClick = CheckBoxBAnimatedSpriteFXMirrorVClick
    end
    object EditBAnimatedSpriteFXFrameRate: TEdit
      Left = 488
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 28
      OnChange = EditBAnimatedSpriteFXFrameRateChange
    end
    object EditBAnimatedSpriteFXPosition: TEdit
      Left = 488
      Top = 72
      Width = 73
      Height = 21
      TabOrder = 29
    end
    object EditBAnimatedSpriteFXScale: TEdit
      Left = 488
      Top = 112
      Width = 73
      Height = 21
      TabOrder = 30
    end
    object EditBAnimatedSpriteFXDirection: TEdit
      Left = 488
      Top = 152
      Width = 73
      Height = 21
      TabOrder = 81
    end
    object EditBAnimatedSpriteFXUp: TEdit
      Left = 488
      Top = 192
      Width = 73
      Height = 21
      TabOrder = 82
    end
    object CheckBoxBAnimatedSpriteFXVisible: TCheckBox
      Left = 584
      Top = 216
      Width = 65
      Height = 21
      Caption = 'Visible'
      TabOrder = 83
      OnClick = CheckBoxBAnimatedSpriteFXVisibleClick
    end
    object EditBAnimatedSpriteFXOnFrameState: TEdit
      Left = 488
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 84
      OnChange = EditBAnimatedSpriteFXOnFrameStateChange
    end
    object EditBAnimatedSpriteFXOnEndFrameState: TEdit
      Left = 584
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 85
      OnChange = EditBAnimatedSpriteFXOnEndFrameStateChange
    end
    object EditBAnimatedSpriteFXOnStartFrameState: TEdit
      Left = 584
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 65
      OnChange = EditBAnimatedSpriteFXOnStartFrameStateChange
    end
    object CheckBoxBAnimatedSpriteFXNoZWrite: TCheckBox
      Left = 584
      Top = 131
      Width = 65
      Height = 21
      Caption = 'NoZWrite'
      TabOrder = 66
      OnClick = CheckBoxBAnimatedSpriteFXNoZWriteClick
    end
    object CheckBoxBAnimatedSpriteFXNoZTest: TCheckBox
      Left = 584
      Top = 148
      Width = 65
      Height = 21
      Caption = 'NoZTest'
      TabOrder = 67
      OnClick = CheckBoxBAnimatedSpriteFXNoZTestClick
    end
    object CheckBoxBAnimatedSpriteFXUseLifeColor: TCheckBox
      Left = 584
      Top = 165
      Width = 89
      Height = 21
      Caption = 'UseLifeColor'
      TabOrder = 68
      OnClick = CheckBoxBAnimatedSpriteFXUseLifeColorClick
    end
    object EditBAnimatedSpriteFXStartColor: TEdit
      Left = 584
      Top = 112
      Width = 73
      Height = 21
      TabOrder = 69
    end
    object EditBAnimatedSpriteFXStartTime: TEdit
      Left = 680
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 70
      OnChange = EditBAnimatedSpriteFXStartTimeChange
    end
    object EditBAnimatedSpriteFXLifeColor: TEdit
      Left = 680
      Top = 72
      Width = 73
      Height = 21
      TabOrder = 42
    end
    object EditBAnimatedSpriteFXLifeTime: TEdit
      Left = 680
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 43
      OnChange = EditBAnimatedSpriteFXLifeTimeChange
    end
    object EditBAnimatedSpriteFXEndColor: TEdit
      Left = 680
      Top = 152
      Width = 73
      Height = 21
      TabOrder = 44
    end
    object EditBAnimatedSpriteFXEndTime: TEdit
      Left = 680
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 45
      OnChange = EditBAnimatedSpriteFXEndTimeChange
    end
    object EditBAnimatedSpriteFXOnEndTimeState: TEdit
      Left = 680
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 0
      OnChange = EditBAnimatedSpriteFXOnEndTimeStateChange
    end
    object CheckBoxBAnimatedSpriteFXTimeLoop: TCheckBox
      Left = 584
      Top = 233
      Width = 65
      Height = 21
      Caption = 'TimeLoop'
      TabOrder = 46
      OnClick = CheckBoxBAnimatedSpriteFXTimeLoopClick
    end
    object CheckBoxBAnimatedSpriteFXOnEndTimeFree: TCheckBox
      Left = 264
      Top = 342
      Width = 97
      Height = 21
      Caption = 'OnEndTimeFree'
      TabOrder = 8
      OnClick = CheckBoxBAnimatedSpriteFXOnEndTimeFreeClick
    end
    object ListBoxBAnimatedSpriteFXAnimations: TListBox
      Left = 8
      Top = 32
      Width = 89
      Height = 81
      ItemHeight = 13
      TabOrder = 47
      OnClick = ListBoxBAnimatedSpriteFXAnimationsClick
    end
    object ButtonBAnimatedSpriteFXAnimationsAdd: TButton
      Left = 8
      Top = 114
      Width = 42
      Height = 17
      Caption = 'add'
      TabOrder = 48
      OnClick = ButtonBAnimatedSpriteFXAnimationsAddClick
    end
    object ButtonBAnimatedSpriteFXAnimationsDelete: TButton
      Left = 56
      Top = 114
      Width = 42
      Height = 17
      Caption = 'Delete'
      TabOrder = 49
      OnClick = ButtonBAnimatedSpriteFXAnimationsDeleteClick
    end
    object ListBoxBAnimatedSpriteFXAnimationsFrames: TListBox
      Left = 200
      Top = 32
      Width = 89
      Height = 49
      ItemHeight = 13
      TabOrder = 50
      OnClick = ListBoxBAnimatedSpriteFXAnimationsFramesClick
    end
    object ButtonBAnimatedSpriteFXAnimationsFramesAdd: TButton
      Left = 200
      Top = 80
      Width = 41
      Height = 17
      Caption = 'add'
      TabOrder = 51
      OnClick = ButtonBAnimatedSpriteFXAnimationsFramesAddClick
    end
    object ButtonBAnimatedSpriteFXAnimationsFramesDelete: TButton
      Left = 248
      Top = 80
      Width = 41
      Height = 17
      Caption = 'Delete'
      TabOrder = 52
      OnClick = ButtonBAnimatedSpriteFXAnimationsFramesDeleteClick
    end
    object ButtonBAnimatedSpriteFXPosition: TButton
      Left = 560
      Top = 71
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 53
      OnClick = ButtonBAnimatedSpriteFXPositionClick
    end
    object ButtonBAnimatedSpriteFXScale: TButton
      Left = 560
      Top = 111
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 54
      OnClick = ButtonBAnimatedSpriteFXScaleClick
    end
    object ButtonBAnimatedSpriteFXDirection: TButton
      Left = 560
      Top = 151
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 55
      OnClick = ButtonBAnimatedSpriteFXDirectionClick
    end
    object ButtonBAnimatedSpriteFXUp: TButton
      Left = 560
      Top = 191
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 56
      OnClick = ButtonBAnimatedSpriteFXUpClick
    end
    object ButtonBAnimatedSpriteFXStartColor: TButton
      Left = 656
      Top = 111
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 57
      OnClick = ButtonBAnimatedSpriteFXStartColorClick
    end
    object ButtonBAnimatedSpriteFXLifeColor: TButton
      Left = 752
      Top = 71
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 58
      OnClick = ButtonBAnimatedSpriteFXLifeColorClick
    end
    object ButtonBAnimatedSpriteFXEndColor: TButton
      Left = 752
      Top = 151
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 86
      OnClick = ButtonBAnimatedSpriteFXEndColorClick
    end
    object EditBAnimatedSpriteFXStartPower: TEdit
      Left = 8
      Top = 280
      Width = 57
      Height = 21
      TabOrder = 31
      OnChange = EditBAnimatedSpriteFXStartPowerChange
    end
    object EditBAnimatedSpriteFXEndPower: TEdit
      Left = 72
      Top = 280
      Width = 57
      Height = 21
      TabOrder = 32
      OnChange = EditBAnimatedSpriteFXEndPowerChange
    end
    object EditBAnimatedSpriteFXTurn: TEdit
      Left = 136
      Top = 280
      Width = 57
      Height = 21
      TabOrder = 33
      OnChange = EditBAnimatedSpriteFXTurnChange
    end
    object EditBAnimatedSpriteFXStartScale: TEdit
      Left = 200
      Top = 280
      Width = 57
      Height = 21
      TabOrder = 34
      OnChange = EditBAnimatedSpriteFXStartScaleChange
    end
    object EditBAnimatedSpriteFXEndScale: TEdit
      Left = 200
      Top = 320
      Width = 57
      Height = 21
      TabOrder = 35
      OnChange = EditBAnimatedSpriteFXEndScaleChange
    end
    object EditBAnimatedSpriteFXStartRotation: TEdit
      Left = 8
      Top = 320
      Width = 57
      Height = 21
      TabOrder = 36
      OnChange = EditBAnimatedSpriteFXStartRotationChange
    end
    object EditBAnimatedSpriteFXEndRotation: TEdit
      Left = 72
      Top = 320
      Width = 57
      Height = 21
      TabOrder = 37
      OnChange = EditBAnimatedSpriteFXEndRotationChange
    end
    object EditBAnimatedSpriteFXSleepTime: TEdit
      Left = 136
      Top = 320
      Width = 57
      Height = 21
      TabOrder = 38
      OnChange = EditBAnimatedSpriteFXSleepTimeChange
    end
    object EditBAnimatedSpriteFXBirthTime: TEdit
      Left = 424
      Top = 272
      Width = 57
      Height = 21
      TabOrder = 39
      OnChange = EditBAnimatedSpriteFXBirthTimeChange
    end
    object CheckBoxBAnimatedSpriteFXLerpScale: TCheckBox
      Left = 264
      Top = 320
      Width = 73
      Height = 17
      Caption = 'LerpScale'
      TabOrder = 40
      OnClick = CheckBoxBAnimatedSpriteFXLerpScaleClick
    end
    object CheckBoxBAnimatedSpriteFXLerpRotation: TCheckBox
      Left = 336
      Top = 320
      Width = 81
      Height = 17
      Caption = 'LerpRotation'
      TabOrder = 41
      OnClick = CheckBoxBAnimatedSpriteFXLerpRotationClick
    end
    object CheckBoxBAnimatedSpriteFXLerpPosition: TCheckBox
      Left = 264
      Top = 272
      Width = 57
      Height = 17
      Caption = 'LerpPos'
      TabOrder = 71
      OnClick = CheckBoxBAnimatedSpriteFXLerpPositionClick
    end
    object EditBAnimatedSpriteFXStartPosition: TEdit
      Left = 328
      Top = 272
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 72
    end
    object ButtonBAnimatedSpriteFXStartPosition: TButton
      Left = 400
      Top = 271
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 73
      OnClick = ButtonBAnimatedSpriteFXStartPositionClick
    end
    object EditBAnimatedSpriteFXEndPosition: TEdit
      Left = 328
      Top = 296
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 74
    end
    object ButtonBAnimatedSpriteFXEndPosition: TButton
      Left = 400
      Top = 295
      Width = 17
      Height = 23
      Caption = '...'
      TabOrder = 75
      OnClick = ButtonBAnimatedSpriteFXEndPositionClick
    end
    object CheckBoxBAnimatedSpriteFXLerpAround: TCheckBox
      Left = 264
      Top = 296
      Width = 65
      Height = 17
      Caption = 'L.Around'
      TabOrder = 76
      OnClick = CheckBoxBAnimatedSpriteFXLerpAroundClick
    end
    object CheckBoxBAnimatedSpriteFXTimeLoopBackward: TCheckBox
      Left = 8
      Top = 344
      Width = 121
      Height = 17
      Caption = 'TimeLoopBackward'
      TabOrder = 77
      OnClick = CheckBoxBAnimatedSpriteFXTimeLoopBackwardClick
    end
    object CheckBoxBAnimatedSpriteFXTimeBounceBackward: TCheckBox
      Left = 128
      Top = 344
      Width = 129
      Height = 17
      Caption = 'TimeBounceBackward'
      TabOrder = 78
      OnClick = CheckBoxBAnimatedSpriteFXTimeBounceBackwardClick
    end
    object EditBAnimatedSpriteFXTurnTime: TEdit
      Left = 424
      Top = 312
      Width = 57
      Height = 21
      TabOrder = 79
      OnChange = EditBAnimatedSpriteFXTurnTimeChange
    end
    object EditBAnimatedSpriteFXAlphaStartFactor: TEdit
      Left = 488
      Top = 272
      Width = 89
      Height = 21
      TabOrder = 80
      OnChange = EditBAnimatedSpriteFXAlphaStartFactorChange
    end
    object EditBAnimatedSpriteFXAlphaEndFactor: TEdit
      Left = 488
      Top = 312
      Width = 89
      Height = 21
      TabOrder = 59
      OnChange = EditBAnimatedSpriteFXAlphaEndFactorChange
    end
    object EditBAnimatedSpriteFXAlphaTime: TEdit
      Left = 584
      Top = 272
      Width = 89
      Height = 21
      TabOrder = 60
      OnChange = EditBAnimatedSpriteFXAlphaTimeChange
    end
    object EditBAnimatedSpriteFXAlphaDelta: TEdit
      Left = 584
      Top = 312
      Width = 89
      Height = 21
      TabOrder = 61
      OnChange = EditBAnimatedSpriteFXAlphaDeltaChange
    end
    object EditBAnimatedSpriteFXAlphaPower: TEdit
      Left = 680
      Top = 312
      Width = 89
      Height = 21
      TabOrder = 62
      OnChange = EditBAnimatedSpriteFXAlphaPowerChange
    end
    object CheckBoxBAnimatedSpriteFXAlphaReset: TCheckBox
      Left = 680
      Top = 248
      Width = 89
      Height = 17
      Caption = 'AlphaReset'
      TabOrder = 87
      OnClick = CheckBoxBAnimatedSpriteFXAlphaResetClick
    end
    object CheckBoxBAnimatedSpriteFXAlphaDisabled: TCheckBox
      Left = 680
      Top = 264
      Width = 89
      Height = 17
      Caption = 'AlphaDisabled'
      TabOrder = 88
      OnClick = CheckBoxBAnimatedSpriteFXAlphaDisabledClick
    end
    object CheckBoxBAnimatedSpriteFXAlphaInvisible: TCheckBox
      Left = 680
      Top = 280
      Width = 89
      Height = 17
      Caption = 'AlphaInvisible'
      TabOrder = 63
      OnClick = CheckBoxBAnimatedSpriteFXAlphaInvisibleClick
    end
    object CheckBoxBAnimatedSpriteFXEnabled: TCheckBox
      Left = 368
      Top = 344
      Width = 65
      Height = 17
      Caption = 'Enabled'
      TabOrder = 64
      OnClick = CheckBoxBAnimatedSpriteFXEnabledClick
    end
    object CheckBoxBAnimatedSpriteFXAxisAligned: TCheckBox
      Left = 429
      Top = 333
      Width = 73
      Height = 17
      Caption = 'AxisAligned'
      TabOrder = 89
      OnClick = CheckBoxBAnimatedSpriteFXAxisAlignedClick
    end
    object EditBAnimatedSpriteFXAxisAlignedX: TEdit
      Left = 507
      Top = 344
      Width = 38
      Height = 21
      TabOrder = 90
      OnChange = EditBAnimatedSpriteFXAxisAlignedXChange
    end
    object EditBAnimatedSpriteFXAxisAlignedY: TEdit
      Left = 544
      Top = 344
      Width = 38
      Height = 21
      TabOrder = 91
      OnChange = EditBAnimatedSpriteFXAxisAlignedYChange
    end
    object CheckBoxBAnimatedSpriteFXAxisAlignedToCamera: TCheckBox
      Left = 429
      Top = 349
      Width = 76
      Height = 17
      Caption = 'Ax.Al.2Cam'
      TabOrder = 92
      OnClick = CheckBoxBAnimatedSpriteFXAxisAlignedToCameraClick
    end
    object EditBAnimatedSpriteFXAxisAlignedToCamDir: TEdit
      Left = 602
      Top = 344
      Width = 38
      Height = 21
      TabOrder = 93
      OnChange = EditBAnimatedSpriteFXAxisAlignedToCamDirChange
    end
    object EditBAnimatedSpriteFXAxisAlignedToCamRot: TEdit
      Left = 644
      Top = 344
      Width = 73
      Height = 21
      TabOrder = 94
    end
    object ButtonBAnimatedSpriteFXAxisAlignedToCamRot: TButton
      Left = 716
      Top = 344
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 95
      OnClick = ButtonBAnimatedSpriteFXAxisAlignedToCamRotClick
    end
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 16
    Top = 80
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 56
    Top = 80
  end
end

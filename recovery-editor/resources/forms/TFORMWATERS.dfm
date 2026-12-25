object FormWaters: TFormWaters
  Left = 502
  Top = 609
  BorderStyle = bsSingle
  Caption = 'Waters'
  ClientHeight = 294
  ClientWidth = 668
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object LabelWaters: TLabel
    Left = 8
    Top = 0
    Width = 34
    Height = 13
    Caption = 'Waters'
  end
  object LabelCurrentWater: TLabel
    Left = 8
    Top = 150
    Width = 63
    Height = 13
    Caption = 'Current water'
  end
  object LabelMaterialLibraryFileName: TLabel
    Left = 8
    Top = 190
    Width = 112
    Height = 13
    Caption = 'MaterialLibraryFileName'
  end
  object SpeedButtonStayOnTop: TSpeedButton
    Left = 152
    Top = 0
    Width = 17
    Height = 17
    Hint = 'Stay on top'
    AllowAllUp = True
    GroupIndex = 1
    Caption = '#'
    ParentShowHint = False
    ShowHint = True
    OnClick = SpeedButtonStayOnTopClick
  end
  object ListBoxWaters: TListBox
    Left = 8
    Top = 16
    Width = 161
    Height = 119
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxWatersClick
  end
  object ComboBoxCurrentWater: TComboBox
    Left = 8
    Top = 166
    Width = 161
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 1
    OnChange = ComboBoxCurrentWaterChange
  end
  object ButtonAddWater: TButton
    Left = 80
    Top = 134
    Width = 41
    Height = 17
    Caption = 'Add'
    TabOrder = 2
    OnClick = ButtonAddWaterClick
  end
  object ButtonRemoveWater: TButton
    Left = 120
    Top = 134
    Width = 49
    Height = 17
    Caption = 'Remove'
    TabOrder = 3
    OnClick = ButtonRemoveWaterClick
  end
  object GroupBoxWater: TGroupBox
    Left = 176
    Top = 0
    Width = 489
    Height = 289
    Caption = 'Water'
    TabOrder = 4
    object LabelReflectionAmount: TLabel
      Left = 8
      Top = 56
      Width = 86
      Height = 13
      Caption = 'Reflection amount'
    end
    object LabelWaterAmount: TLabel
      Left = 8
      Top = 96
      Width = 67
      Height = 13
      Caption = 'Water amount'
    end
    object LabelFresnelPower: TLabel
      Left = 8
      Top = 136
      Width = 66
      Height = 13
      Caption = 'Fresnel power'
    end
    object LabelFresnelBias: TLabel
      Left = 8
      Top = 176
      Width = 56
      Height = 13
      Caption = 'Fresnel bias'
    end
    object LabelhdrMultiplier: TLabel
      Left = 8
      Top = 216
      Width = 67
      Height = 13
      Caption = 'HDR multiplier'
    end
    object LabelWaveFreq: TLabel
      Left = 104
      Top = 16
      Width = 50
      Height = 13
      Caption = 'Wave freq'
    end
    object LabelWaveAmp: TLabel
      Left = 104
      Top = 56
      Width = 52
      Height = 13
      Caption = 'Wave amp'
    end
    object LabeldistFactor: TLabel
      Left = 104
      Top = 96
      Width = 46
      Height = 13
      Caption = 'distFactor'
    end
    object LabelbumpFactor: TLabel
      Left = 104
      Top = 136
      Width = 57
      Height = 13
      Caption = 'Bump factor'
    end
    object LabeltexScaleS: TLabel
      Left = 104
      Top = 176
      Width = 48
      Height = 13
      Caption = 'texScaleS'
    end
    object LabeltexScaleT: TLabel
      Left = 104
      Top = 216
      Width = 48
      Height = 13
      Caption = 'texScaleT'
    end
    object LabelWaveDir0_X: TLabel
      Left = 200
      Top = 96
      Width = 40
      Height = 13
      Caption = 'wDir0_X'
    end
    object LabelWaveDir0_Y: TLabel
      Left = 200
      Top = 136
      Width = 40
      Height = 13
      Caption = 'wDir0_Y'
    end
    object LabelWaveDir1_X: TLabel
      Left = 200
      Top = 177
      Width = 40
      Height = 13
      Caption = 'wDir1_X'
    end
    object LabelWaveDir1_Y: TLabel
      Left = 200
      Top = 217
      Width = 40
      Height = 13
      Caption = 'wDir1_Y'
    end
    object LabelSpeed: TLabel
      Left = 296
      Top = 16
      Width = 31
      Height = 13
      Caption = 'Speed'
    end
    object LabelName: TLabel
      Left = 8
      Top = 16
      Width = 28
      Height = 13
      Caption = 'Name'
    end
    object LabelMaxDepth: TLabel
      Left = 296
      Top = 56
      Width = 50
      Height = 13
      Caption = 'Max depth'
    end
    object LabelMinDepth: TLabel
      Left = 296
      Top = 96
      Width = 47
      Height = 13
      Caption = 'Min depth'
    end
    object LabelMaxAlpha: TLabel
      Left = 296
      Top = 136
      Width = 49
      Height = 13
      Caption = 'Max alpha'
    end
    object LabelMinAlpha: TLabel
      Left = 296
      Top = 176
      Width = 46
      Height = 13
      Caption = 'Min alpha'
    end
    object LabelDeepColor: TLabel
      Left = 200
      Top = 16
      Width = 52
      Height = 13
      Caption = 'Deep color'
    end
    object LabelShallowColor: TLabel
      Left = 200
      Top = 56
      Width = 63
      Height = 13
      Caption = 'Shallow color'
    end
    object LabelNormalMapLibMaterialName: TLabel
      Left = 392
      Top = 16
      Width = 56
      Height = 13
      Caption = 'Normal map'
    end
    object LabelDiffuseMapLibMaterialName: TLabel
      Left = 392
      Top = 56
      Width = 56
      Height = 13
      Caption = 'Diffuse map'
    end
    object LabelWidth: TLabel
      Left = 392
      Top = 96
      Width = 28
      Height = 13
      Caption = 'Width'
    end
    object LabelHeight: TLabel
      Left = 392
      Top = 136
      Width = 31
      Height = 13
      Caption = 'Height'
    end
    object LabelOffset: TLabel
      Left = 392
      Top = 176
      Width = 28
      Height = 13
      Caption = 'Offset'
    end
    object LabelLayerCount: TLabel
      Left = 296
      Top = 216
      Width = 56
      Height = 13
      Caption = 'Layer count'
    end
    object LabelClipPlane: TLabel
      Left = 392
      Top = 216
      Width = 46
      Height = 13
      Caption = 'Clip plane'
    end
    object EditReflectionAmount: TEdit
      Left = 8
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 0
      OnChange = EditReflectionAmountChange
    end
    object EditWaterAmount: TEdit
      Left = 8
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 1
      OnChange = EditWaterAmountChange
    end
    object EditFresnelPower: TEdit
      Left = 8
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 2
      OnChange = EditFresnelPowerChange
    end
    object EditFresnelBias: TEdit
      Left = 8
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 3
      OnChange = EditFresnelBiasChange
    end
    object EdithdrMultiplier: TEdit
      Left = 8
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 4
      OnChange = EdithdrMultiplierChange
    end
    object EditWaveFreq: TEdit
      Left = 104
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 5
      OnChange = EditWaveFreqChange
    end
    object EditWaveAmp: TEdit
      Left = 104
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 6
      OnChange = EditWaveAmpChange
    end
    object EditdistFactor: TEdit
      Left = 104
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 7
      OnChange = EditdistFactorChange
    end
    object EditBumpFactor: TEdit
      Left = 104
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 8
      OnChange = EditBumpFactorChange
    end
    object EditTexScaleS: TEdit
      Left = 104
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 9
      OnChange = EditTexScaleSChange
    end
    object EditTexScaleT: TEdit
      Left = 104
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 10
      OnChange = EditTexScaleTChange
    end
    object EditWaveDir0_X: TEdit
      Left = 200
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 11
      OnChange = EditWaveDir0_XChange
    end
    object EditWaveDir0_Y: TEdit
      Left = 200
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 12
      OnChange = EditWaveDir0_YChange
    end
    object EditWaveDir1_X: TEdit
      Left = 200
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 13
      OnChange = EditWaveDir1_XChange
    end
    object EditWaveDir1_Y: TEdit
      Left = 200
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 14
      OnChange = EditWaveDir1_YChange
    end
    object EditSpeed: TEdit
      Left = 296
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 15
      OnChange = EditSpeedChange
    end
    object EditName: TEdit
      Left = 8
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 16
      OnChange = EditNameChange
    end
    object EditMaxDepth: TEdit
      Left = 296
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 17
      OnChange = EditMaxDepthChange
    end
    object EditMinDepth: TEdit
      Left = 296
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 18
      OnChange = EditMinDepthChange
    end
    object EditMaxAlpha: TEdit
      Left = 296
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 19
      OnChange = EditMaxAlphaChange
    end
    object EditMinAlpha: TEdit
      Left = 296
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 20
      OnChange = EditMinAlphaChange
    end
    object EditDeepColor: TEdit
      Left = 200
      Top = 32
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 21
    end
    object ButtonDeepColor: TButton
      Left = 272
      Top = 32
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 22
      OnClick = ButtonDeepColorClick
    end
    object EditShallowColor: TEdit
      Left = 200
      Top = 72
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 23
    end
    object ButtonShallowColor: TButton
      Left = 272
      Top = 72
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 24
      OnClick = ButtonShallowColorClick
    end
    object EditNormalMapLibMaterialName: TEdit
      Left = 392
      Top = 32
      Width = 89
      Height = 21
      TabOrder = 25
      OnChange = EditNormalMapLibMaterialNameChange
    end
    object EditDiffuseMapLibMaterialName: TEdit
      Left = 392
      Top = 72
      Width = 89
      Height = 21
      TabOrder = 26
      OnChange = EditDiffuseMapLibMaterialNameChange
    end
    object EditWidth: TEdit
      Left = 392
      Top = 112
      Width = 89
      Height = 21
      TabOrder = 27
      OnChange = EditWidthChange
    end
    object EditHeight: TEdit
      Left = 392
      Top = 152
      Width = 89
      Height = 21
      TabOrder = 28
      OnChange = EditHeightChange
    end
    object EditOffset: TEdit
      Left = 392
      Top = 192
      Width = 89
      Height = 21
      TabOrder = 29
      OnChange = EditOffsetChange
    end
    object EditLayerCount: TEdit
      Left = 296
      Top = 232
      Width = 89
      Height = 21
      TabOrder = 30
      OnChange = EditLayerCountChange
    end
    object EditClipPlane: TEdit
      Left = 392
      Top = 232
      Width = 73
      Height = 21
      ReadOnly = True
      TabOrder = 31
    end
    object ButtonClipPlane: TButton
      Left = 464
      Top = 232
      Width = 17
      Height = 22
      Caption = '...'
      TabOrder = 32
      OnClick = ButtonClipPlaneClick
    end
    object CheckBoxClipPlaneEnable: TCheckBox
      Left = 392
      Top = 264
      Width = 89
      Height = 17
      Caption = 'ClipPEnable'
      TabOrder = 33
      OnClick = CheckBoxClipPlaneEnableClick
    end
  end
  object EditMaterialLibraryFileName: TEdit
    Left = 8
    Top = 206
    Width = 145
    Height = 21
    TabOrder = 5
    OnChange = EditMaterialLibraryFileNameChange
  end
  object ButtonMaterialLibrary: TButton
    Left = 152
    Top = 206
    Width = 17
    Height = 22
    Caption = '...'
    TabOrder = 6
    OnClick = ButtonMaterialLibraryClick
  end
  object ButtonOpen: TButton
    Left = 8
    Top = 230
    Width = 57
    Height = 17
    Caption = 'Open ...'
    TabOrder = 7
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 64
    Top = 230
    Width = 57
    Height = 17
    Caption = 'Save As ...'
    TabOrder = 8
    OnClick = ButtonSaveClick
  end
  object ButtonVP: TButton
    Left = 8
    Top = 271
    Width = 81
    Height = 17
    Caption = 'VP ...'
    TabOrder = 9
    OnClick = ButtonVPClick
  end
  object ButtonFP: TButton
    Left = 88
    Top = 271
    Width = 83
    Height = 17
    Caption = 'FP ...'
    TabOrder = 10
    OnClick = ButtonFPClick
  end
  object ButtonSerialize: TButton
    Left = 8
    Top = 134
    Width = 65
    Height = 17
    Caption = 'Serialize ...'
    TabOrder = 11
    OnClick = ButtonSerializeClick
  end
  object ButtonCode: TButton
    Left = 8
    Top = 254
    Width = 81
    Height = 17
    Caption = 'Code...'
    TabOrder = 12
    OnClick = ButtonCodeClick
  end
  object ButtonReloadShader: TButton
    Left = 88
    Top = 254
    Width = 83
    Height = 17
    Caption = 'Reload Code'
    TabOrder = 13
    OnClick = ButtonReloadShaderClick
  end
  object ButtonReloadLib: TButton
    Left = 120
    Top = 230
    Width = 49
    Height = 17
    Caption = 'Reload'
    TabOrder = 14
    OnClick = ButtonReloadLibClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 208
    Top = 8
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 240
    Top = 8
  end
end

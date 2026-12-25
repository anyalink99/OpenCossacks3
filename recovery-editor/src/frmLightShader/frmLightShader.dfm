object LightShaderForm: TLightShaderForm
  Left = 788
  Top = 276
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'LightShader'
  ClientHeight = 419
  ClientWidth = 184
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
  object ButtonHFShader20: TButton
    Left = 0
    Top = 0
    Width = 185
    Height = 25
    Caption = 'HFShader20'
    TabOrder = 0
    OnClick = ButtonHFShader20Click
  end
  object ButtonDefShader20: TButton
    Left = 0
    Top = 24
    Width = 185
    Height = 25
    Caption = 'DefShader20'
    TabOrder = 1
    OnClick = ButtonDefShader20Click
  end
  object ButtonCustomShaderLib20: TButton
    Left = 0
    Top = 144
    Width = 185
    Height = 25
    Caption = 'CustomShaderLib20'
    TabOrder = 2
    OnClick = ButtonCustomShaderLib20Click
  end
  object ButtonHFShader30: TButton
    Left = 0
    Top = 184
    Width = 185
    Height = 25
    Caption = 'HFShader30'
    TabOrder = 3
    OnClick = ButtonHFShader30Click
  end
  object ButtonDefShader30: TButton
    Left = 0
    Top = 208
    Width = 185
    Height = 25
    Caption = 'DefShader30'
    TabOrder = 4
    OnClick = ButtonDefShader30Click
  end
  object ButtonCustomShaderLib30: TButton
    Left = 0
    Top = 328
    Width = 185
    Height = 25
    Caption = 'CustomShaderLib30'
    TabOrder = 5
    OnClick = ButtonCustomShaderLib30Click
  end
  object ButtonSave: TButton
    Left = 0
    Top = 368
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 6
    OnClick = ButtonSaveClick
  end
  object ComboBoxLightShaderType: TComboBox
    Left = 91
    Top = 368
    Width = 81
    Height = 21
    ItemHeight = 13
    TabOrder = 7
    OnChange = ComboBoxLightShaderTypeChange
    Items.Strings = (
      'stNone'
      'stSM20'
      'stSM30')
  end
  object ButtonGrassShader20: TButton
    Left = 0
    Top = 48
    Width = 185
    Height = 25
    Caption = 'GrassShader20'
    TabOrder = 8
    OnClick = ButtonGrassShader20Click
  end
  object ButtonGrassShader30: TButton
    Left = 0
    Top = 232
    Width = 185
    Height = 25
    Caption = 'GrassShader30'
    TabOrder = 9
    OnClick = ButtonGrassShader30Click
  end
  object ButtonDecalShader20: TButton
    Left = 0
    Top = 72
    Width = 185
    Height = 25
    Caption = 'DecalShader20'
    TabOrder = 10
    OnClick = ButtonDecalShader20Click
  end
  object ButtonDecalCubeMapShader20: TButton
    Left = 0
    Top = 96
    Width = 185
    Height = 25
    Caption = 'DecalCubeMapShader20'
    TabOrder = 11
    OnClick = ButtonDecalCubeMapShader20Click
  end
  object ButtonDecalShader30: TButton
    Left = 0
    Top = 256
    Width = 185
    Height = 25
    Caption = 'DecalShader30'
    TabOrder = 12
    OnClick = ButtonDecalShader30Click
  end
  object ButtonDecalCubeMapShader30: TButton
    Left = 0
    Top = 280
    Width = 185
    Height = 25
    Caption = 'DecalCubeMapShader30'
    TabOrder = 13
    OnClick = ButtonDecalCubeMapShader30Click
  end
  object ButtonCompile: TButton
    Left = 0
    Top = 392
    Width = 75
    Height = 25
    Caption = 'Compile'
    TabOrder = 14
    OnClick = ButtonCompileClick
  end
  object ButtonNoneShader20: TButton
    Left = 0
    Top = 120
    Width = 185
    Height = 25
    Caption = 'NoneShader20'
    TabOrder = 15
    OnClick = ButtonNoneShader20Click
  end
  object ButtonNoneShader30: TButton
    Left = 0
    Top = 304
    Width = 185
    Height = 25
    Caption = 'NoneShader30'
    TabOrder = 16
    OnClick = ButtonNoneShader30Click
  end
end

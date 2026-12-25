object GammaShaderForm: TGammaShaderForm
  Left = 416
  Top = 255
  BorderStyle = bsToolWindow
  Caption = 'GammaShader'
  ClientHeight = 93
  ClientWidth = 121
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
  object LabelGammaFade: TLabel
    Left = 8
    Top = 8
    Width = 24
    Height = 13
    Caption = 'Fade'
  end
  object LabelGammaTexture: TLabel
    Left = 8
    Top = 32
    Width = 36
    Height = 13
    Caption = 'Texture'
  end
  object CheckBoxGammaEnabled: TCheckBox
    Left = 8
    Top = 64
    Width = 97
    Height = 17
    Caption = 'GammaEnabled'
    TabOrder = 0
    OnClick = CheckBoxGammaEnabledClick
  end
  object EditGammaFade: TEdit
    Left = 48
    Top = 8
    Width = 65
    Height = 21
    TabOrder = 1
    OnChange = EditGammaFadeChange
  end
  object EditGammaTexture: TEdit
    Left = 48
    Top = 32
    Width = 65
    Height = 21
    TabOrder = 2
    OnChange = EditGammaTextureChange
  end
end

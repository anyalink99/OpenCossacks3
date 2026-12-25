object EnvironmentForm: TEnvironmentForm
  Left = 608
  Top = 163
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'Environment'
  ClientHeight = 293
  ClientWidth = 146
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
  object ButtonDateTimeManager: TButton
    Left = 0
    Top = 0
    Width = 145
    Height = 25
    Caption = 'DateTimeManager'
    TabOrder = 0
    OnClick = ButtonDateTimeManagerClick
  end
  object ButtonColorTableInterface: TButton
    Left = 0
    Top = 24
    Width = 145
    Height = 25
    Caption = 'ColorTableInterface'
    TabOrder = 1
    OnClick = ButtonColorTableInterfaceClick
  end
  object ButtonSkyDome: TButton
    Left = 0
    Top = 48
    Width = 145
    Height = 25
    Caption = 'SkyDome'
    TabOrder = 2
    OnClick = ButtonSkyDomeClick
  end
  object ButtonAir: TButton
    Left = 0
    Top = 72
    Width = 145
    Height = 25
    Caption = 'Air'
    TabOrder = 3
    OnClick = ButtonAirClick
  end
  object ButtonCloudsBlock: TButton
    Left = 0
    Top = 96
    Width = 145
    Height = 25
    Caption = 'CloudsBlock'
    TabOrder = 4
    OnClick = ButtonCloudsBlockClick
  end
  object ButtonLightSourceManager: TButton
    Left = 0
    Top = 120
    Width = 145
    Height = 25
    Caption = 'LightSourceManager'
    TabOrder = 5
    OnClick = ButtonLightSourceManagerClick
  end
  object CheckBoxVisible: TCheckBox
    Left = 8
    Top = 232
    Width = 57
    Height = 17
    Caption = 'Visible'
    TabOrder = 6
    OnClick = CheckBoxVisibleClick
  end
  object CheckBoxActive: TCheckBox
    Left = 80
    Top = 232
    Width = 57
    Height = 17
    Caption = 'Active'
    TabOrder = 7
    OnClick = CheckBoxActiveClick
  end
  object ButtonLensFlare: TButton
    Left = 0
    Top = 144
    Width = 145
    Height = 25
    Caption = 'LensFlare'
    TabOrder = 8
    OnClick = ButtonLensFlareClick
  end
  object ButtonSaveAs: TButton
    Left = 76
    Top = 251
    Width = 70
    Height = 19
    Caption = 'SaveAs'
    TabOrder = 9
    OnClick = ButtonSaveAsClick
  end
  object ButtonSave: TButton
    Left = 4
    Top = 251
    Width = 70
    Height = 19
    Caption = 'Save'
    TabOrder = 10
    OnClick = ButtonSaveClick
  end
  object ButtonOpen: TButton
    Left = 35
    Top = 272
    Width = 75
    Height = 18
    Caption = 'Open'
    TabOrder = 11
    OnClick = ButtonOpenClick
  end
  object ButtonMoon: TButton
    Left = 1
    Top = 168
    Width = 144
    Height = 25
    Caption = 'Moon'
    TabOrder = 12
    OnClick = ButtonMoonClick
  end
  object ButtonParticleCubeManager: TButton
    Left = 0
    Top = 192
    Width = 145
    Height = 25
    Caption = 'ParticleCubeManager'
    TabOrder = 13
    OnClick = ButtonParticleCubeManagerClick
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 88
    Top = 200
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 40
    Top = 200
  end
end

object AirForm: TAirForm
  Left = 676
  Top = 376
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'AirManager'
  ClientHeight = 194
  ClientWidth = 435
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object CheckBoxActive: TCheckBox
    Left = 80
    Top = 0
    Width = 57
    Height = 17
    Caption = 'Active'
    TabOrder = 0
    OnClick = CheckBoxActiveClick
  end
  object GroupBoxWeather: TGroupBox
    Left = 80
    Top = 16
    Width = 153
    Height = 169
    Caption = 'Weather'
    TabOrder = 1
    object LabelWeather: TLabel
      Left = 40
      Top = 16
      Width = 41
      Height = 13
      Caption = 'Weather'
    end
    object LabelWeatherTarget: TLabel
      Left = 8
      Top = 40
      Width = 72
      Height = 13
      Caption = 'WeatherTarget'
    end
    object LabelWeatherIntervalTarget: TLabel
      Left = 16
      Top = 64
      Width = 66
      Height = 13
      Caption = 'IntervalTarget'
    end
    object LabelRandomStart: TLabel
      Left = 8
      Top = 112
      Width = 62
      Height = 13
      Caption = 'RandomStart'
    end
    object LabelRandomEnd: TLabel
      Left = 8
      Top = 136
      Width = 59
      Height = 13
      Caption = 'RandomEnd'
    end
    object UpDownWeather: TUpDown
      Left = 129
      Top = 16
      Width = 15
      Height = 21
      Associate = EditWeather
      Max = 99
      TabOrder = 0
    end
    object EditWeather: TEdit
      Left = 88
      Top = 16
      Width = 41
      Height = 21
      TabOrder = 1
      Text = '0'
      OnChange = EditWeatherChange
    end
    object CheckBoxWeatherRandom: TCheckBox
      Left = 24
      Top = 88
      Width = 105
      Height = 17
      Caption = 'Random Weather'
      TabOrder = 2
      OnClick = CheckBoxWeatherRandomClick
    end
    object EditWeatherTarget: TEdit
      Left = 88
      Top = 40
      Width = 41
      Height = 21
      TabOrder = 3
      Text = '0'
      OnChange = EditWeatherTargetChange
    end
    object UpDownWeatherTarget: TUpDown
      Left = 129
      Top = 40
      Width = 15
      Height = 21
      Associate = EditWeatherTarget
      Max = 99
      TabOrder = 4
    end
    object EditWeatherIntervalTarget: TEdit
      Left = 88
      Top = 64
      Width = 41
      Height = 21
      TabOrder = 5
      Text = '0'
      OnChange = EditWeatherIntervalTargetChange
    end
    object UpDownWeatherIntervalTarget: TUpDown
      Left = 129
      Top = 64
      Width = 15
      Height = 21
      Associate = EditWeatherIntervalTarget
      Max = 10000
      Increment = 100
      TabOrder = 6
    end
    object EditRandomStart: TEdit
      Left = 88
      Top = 112
      Width = 41
      Height = 21
      TabOrder = 7
      Text = '0'
      OnChange = EditRandomStartChange
    end
    object UpDownRandomStart: TUpDown
      Left = 129
      Top = 112
      Width = 17
      Height = 21
      Associate = EditRandomStart
      Max = 99
      TabOrder = 8
    end
    object UpDownRandomEnd: TUpDown
      Left = 129
      Top = 136
      Width = 16
      Height = 21
      Associate = EditRandomEnd
      Max = 99
      TabOrder = 9
    end
    object EditRandomEnd: TEdit
      Left = 88
      Top = 136
      Width = 41
      Height = 21
      TabOrder = 10
      Text = '0'
      OnChange = EditRandomEndChange
    end
  end
  object GroupBoxWind: TGroupBox
    Left = 240
    Top = 16
    Width = 193
    Height = 169
    Caption = 'Wind'
    TabOrder = 2
    object Label1: TLabel
      Left = 32
      Top = 16
      Width = 56
      Height = 13
      Caption = 'WindVector'
    end
    object LabelWindVectorTarget: TLabel
      Left = 8
      Top = 40
      Width = 87
      Height = 13
      Caption = 'WindVectorTarget'
    end
    object LabelWindIntervalTarget: TLabel
      Left = 24
      Top = 64
      Width = 66
      Height = 13
      Caption = 'IntervalTarget'
    end
    object EditWindVector: TEdit
      Left = 98
      Top = 16
      Width = 62
      Height = 21
      ReadOnly = True
      TabOrder = 0
      Text = '0'
    end
    object ButtonWindVector: TButton
      Left = 162
      Top = 16
      Width = 25
      Height = 22
      Caption = '...'
      TabOrder = 1
      OnClick = ButtonWindVectorClick
    end
    object EditWindVectorTarget: TEdit
      Left = 98
      Top = 40
      Width = 62
      Height = 21
      ReadOnly = True
      TabOrder = 2
      Text = '0'
    end
    object ButtonWindVectorTarget: TButton
      Left = 162
      Top = 40
      Width = 25
      Height = 22
      Caption = '...'
      TabOrder = 3
      OnClick = ButtonWindVectorTargetClick
    end
    object UpDownWindIntervalTarget: TUpDown
      Left = 160
      Top = 64
      Width = 15
      Height = 21
      Associate = EditWindIntervalTarget
      Max = 10000
      Increment = 100
      TabOrder = 4
    end
    object EditWindIntervalTarget: TEdit
      Left = 98
      Top = 64
      Width = 62
      Height = 21
      TabOrder = 5
      Text = '0'
      OnChange = EditWindIntervalTargetChange
    end
    object CheckBoxWindRandom: TCheckBox
      Left = 48
      Top = 88
      Width = 89
      Height = 17
      Caption = 'Random Wind'
      TabOrder = 6
      OnClick = CheckBoxWindRandomClick
    end
  end
  object ButtonOpen: TButton
    Left = 0
    Top = 40
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 3
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 0
    Top = 64
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 4
    OnClick = ButtonSaveClick
  end
  object ButtonSaveAs: TButton
    Left = 0
    Top = 88
    Width = 75
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 5
    OnClick = ButtonSaveAsClick
  end
  object TimerActive: TTimer
    Interval = 99
    OnTimer = TimerActiveTimer
    Left = 160
    Top = 65528
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 40
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 88
  end
end

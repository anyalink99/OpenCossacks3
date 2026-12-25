object DateTimeManagerForm: TDateTimeManagerForm
  Left = 651
  Top = 304
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'DateTimeManager'
  ClientHeight = 72
  ClientWidth = 438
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
  object LabelYear: TLabel
    Left = 88
    Top = 0
    Width = 22
    Height = 13
    Caption = 'Year'
  end
  object LabelMonth: TLabel
    Left = 80
    Top = 24
    Width = 30
    Height = 13
    Caption = 'Month'
  end
  object LabelDay: TLabel
    Left = 88
    Top = 48
    Width = 19
    Height = 13
    Caption = 'Day'
  end
  object Hour: TLabel
    Left = 184
    Top = 0
    Width = 23
    Height = 13
    Caption = 'Hour'
  end
  object Minute: TLabel
    Left = 179
    Top = 24
    Width = 32
    Height = 13
    Caption = 'Minute'
  end
  object Second: TLabel
    Left = 176
    Top = 48
    Width = 37
    Height = 13
    Caption = 'Second'
  end
  object LabelSpeedFactor: TLabel
    Left = 315
    Top = 1
    Width = 61
    Height = 13
    Caption = 'SpeedFactor'
  end
  object LabelNormalSpeedFactor: TLabel
    Left = 280
    Top = 24
    Width = 94
    Height = 13
    Caption = 'NormalSpeedFactor'
  end
  object EditYear: TEdit
    Left = 112
    Top = 0
    Width = 41
    Height = 21
    TabOrder = 0
    Text = '0'
    OnChange = EditYearChange
  end
  object EditMonth: TEdit
    Left = 112
    Top = 24
    Width = 41
    Height = 21
    TabOrder = 1
    Text = '0'
    OnChange = EditMonthChange
  end
  object EditDay: TEdit
    Left = 112
    Top = 48
    Width = 41
    Height = 21
    TabOrder = 2
    Text = '0'
    OnChange = EditDayChange
  end
  object UpDownYear: TUpDown
    Left = 153
    Top = 0
    Width = 15
    Height = 21
    Associate = EditYear
    Max = 9999
    TabOrder = 3
    OnClick = UpDownYearClick
  end
  object UpDownMonth: TUpDown
    Left = 153
    Top = 24
    Width = 15
    Height = 21
    Associate = EditMonth
    TabOrder = 4
    OnClick = UpDownMonthClick
  end
  object UpDownDay: TUpDown
    Left = 153
    Top = 48
    Width = 15
    Height = 21
    Associate = EditDay
    TabOrder = 5
    OnClick = UpDownDayClick
  end
  object EditHour: TEdit
    Left = 216
    Top = 0
    Width = 41
    Height = 21
    TabOrder = 6
    Text = '0'
    OnChange = EditHourChange
  end
  object EditMinute: TEdit
    Left = 216
    Top = 24
    Width = 41
    Height = 21
    TabOrder = 7
    Text = '0'
    OnChange = EditMinuteChange
  end
  object EditSecond: TEdit
    Left = 216
    Top = 48
    Width = 41
    Height = 21
    TabOrder = 8
    Text = '0'
    OnChange = EditSecondChange
  end
  object UpDownHour: TUpDown
    Left = 257
    Top = 0
    Width = 15
    Height = 21
    Associate = EditHour
    TabOrder = 9
    OnClick = UpDownHourClick
  end
  object UpDownMinute: TUpDown
    Left = 257
    Top = 24
    Width = 15
    Height = 21
    Associate = EditMinute
    TabOrder = 10
    OnClick = UpDownMinuteClick
  end
  object UpDownSecond: TUpDown
    Left = 257
    Top = 48
    Width = 15
    Height = 21
    Associate = EditSecond
    TabOrder = 11
    OnClick = UpDownSecondClick
  end
  object EditSpeedFactor: TEdit
    Left = 380
    Top = 0
    Width = 41
    Height = 21
    TabOrder = 12
    Text = '0'
    OnChange = EditSpeedFactorChange
  end
  object UpDownSpeedFactor: TUpDown
    Left = 421
    Top = 0
    Width = 15
    Height = 21
    Associate = EditSpeedFactor
    Max = 10000
    Increment = 10
    TabOrder = 13
    OnClick = UpDownSpeedFactorClick
  end
  object EditNormalSpeedFactor: TEdit
    Left = 380
    Top = 24
    Width = 41
    Height = 21
    TabOrder = 14
    Text = '0'
    OnChange = EditNormalSpeedFactorChange
  end
  object UpDownNormalSpeedFactor: TUpDown
    Left = 421
    Top = 24
    Width = 15
    Height = 21
    Associate = EditNormalSpeedFactor
    Max = 10000
    Increment = 10
    TabOrder = 15
    OnClick = UpDownNormalSpeedFactorClick
  end
  object CheckBoxEnable: TCheckBox
    Left = 376
    Top = 48
    Width = 57
    Height = 17
    Caption = 'Enable'
    Checked = True
    State = cbChecked
    TabOrder = 16
    OnClick = CheckBoxEnableClick
  end
  object ButtonOpen: TButton
    Left = 0
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 17
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 0
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 18
    OnClick = ButtonSaveClick
  end
  object ButtonSaveAs: TButton
    Left = 0
    Top = 48
    Width = 75
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 19
    OnClick = ButtonSaveAsClick
  end
  object TimerDateTimeManagerForm: TTimer
    Interval = 500
    OnTimer = TimerDateTimeManagerFormTimer
    Left = 304
    Top = 40
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 48
  end
end

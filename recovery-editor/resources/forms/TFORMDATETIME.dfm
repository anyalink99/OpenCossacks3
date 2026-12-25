object FormDateTime: TFormDateTime
  Left = 513
  Top = 355
  BorderStyle = bsSingle
  Caption = 'Date Time'
  ClientHeight = 196
  ClientWidth = 267
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelYear: TLabel
    Left = 0
    Top = 0
    Width = 22
    Height = 13
    Caption = 'Year'
  end
  object LabelMonth: TLabel
    Left = 0
    Top = 40
    Width = 30
    Height = 13
    Caption = 'Month'
  end
  object LabelDay: TLabel
    Left = 0
    Top = 80
    Width = 19
    Height = 13
    Caption = 'Day'
  end
  object LabelHour: TLabel
    Left = 136
    Top = 0
    Width = 23
    Height = 13
    Caption = 'Hour'
  end
  object LabelMinute: TLabel
    Left = 136
    Top = 40
    Width = 32
    Height = 13
    Caption = 'Minute'
  end
  object LabelSecond: TLabel
    Left = 136
    Top = 80
    Width = 37
    Height = 13
    Caption = 'Second'
  end
  object LabelMillisecond: TLabel
    Left = 136
    Top = 120
    Width = 52
    Height = 13
    Caption = 'Millisecond'
  end
  object EditYear: TEdit
    Left = 0
    Top = 16
    Width = 121
    Height = 21
    TabOrder = 0
    OnChange = EditYearChange
  end
  object EditMonth: TEdit
    Left = 0
    Top = 56
    Width = 121
    Height = 21
    TabOrder = 1
    OnChange = EditMonthChange
  end
  object EditDay: TEdit
    Left = 0
    Top = 96
    Width = 121
    Height = 21
    TabOrder = 2
    OnChange = EditDayChange
  end
  object EditHour: TEdit
    Left = 136
    Top = 16
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditHourChange
  end
  object EditMinute: TEdit
    Left = 136
    Top = 56
    Width = 121
    Height = 21
    TabOrder = 4
    OnChange = EditMinuteChange
  end
  object EditSecond: TEdit
    Left = 136
    Top = 96
    Width = 121
    Height = 21
    TabOrder = 5
    OnChange = EditSecondChange
  end
  object EditMillisecond: TEdit
    Left = 136
    Top = 136
    Width = 121
    Height = 21
    TabOrder = 6
    OnChange = EditMillisecondChange
  end
  object ButtonOk: TButton
    Left = 8
    Top = 168
    Width = 75
    Height = 25
    Caption = 'Ok'
    ModalResult = 1
    TabOrder = 7
  end
  object ButtonCancel: TButton
    Left = 96
    Top = 168
    Width = 75
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 8
  end
  object ButtonGetCurrentDateTime: TButton
    Left = 184
    Top = 168
    Width = 75
    Height = 25
    Caption = 'Get Current'
    TabOrder = 9
    OnClick = ButtonGetCurrentDateTimeClick
  end
end

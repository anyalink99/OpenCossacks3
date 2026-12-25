object StarsForm: TStarsForm
  Left = 492
  Top = 394
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Stars'
  ClientHeight = 72
  ClientWidth = 361
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelRadius: TLabel
    Left = 160
    Top = 16
    Width = 33
    Height = 13
    Caption = 'Radius'
  end
  object LabelMaxStars: TLabel
    Left = 152
    Top = 40
    Width = 44
    Height = 13
    Caption = 'MaxStars'
  end
  object LabelStartHour: TLabel
    Left = 264
    Top = 16
    Width = 45
    Height = 13
    Caption = 'StartHour'
  end
  object LabelEndHour: TLabel
    Left = 264
    Top = 40
    Width = 42
    Height = 13
    Caption = 'EndHour'
  end
  object CheckBoxVisible: TCheckBox
    Left = 80
    Top = 0
    Width = 57
    Height = 17
    Caption = 'Visible'
    TabOrder = 0
    OnClick = CheckBoxVisibleClick
  end
  object CheckBoxActive: TCheckBox
    Left = 80
    Top = 16
    Width = 57
    Height = 17
    Caption = 'Active'
    TabOrder = 1
    OnClick = CheckBoxActiveClick
  end
  object ButtonOpen: TButton
    Left = 0
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 2
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 0
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 3
    OnClick = ButtonSaveClick
  end
  object ButtonSaveAs: TButton
    Left = 0
    Top = 48
    Width = 75
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 4
    OnClick = ButtonSaveAsClick
  end
  object CheckBoxTwinkle: TCheckBox
    Left = 80
    Top = 48
    Width = 57
    Height = 17
    Caption = 'Twinkle'
    TabOrder = 5
    OnClick = CheckBoxTwinkleClick
  end
  object EditRadius: TEdit
    Left = 200
    Top = 16
    Width = 41
    Height = 21
    TabOrder = 6
    Text = '0'
    OnChange = EditRadiusChange
  end
  object UpDownRadius: TUpDown
    Left = 241
    Top = 16
    Width = 15
    Height = 21
    Associate = EditRadius
    Min = 1
    Position = 1
    TabOrder = 7
  end
  object EditMaxStarsCount: TEdit
    Left = 200
    Top = 40
    Width = 41
    Height = 21
    TabOrder = 8
    Text = '1'
    OnChange = EditMaxStarsCountChange
  end
  object UpDownMaxStarsCount: TUpDown
    Left = 241
    Top = 40
    Width = 15
    Height = 21
    Associate = EditMaxStarsCount
    Min = 1
    Max = 10000
    Increment = 10
    Position = 1
    TabOrder = 9
  end
  object EditStartHour: TEdit
    Left = 312
    Top = 16
    Width = 33
    Height = 21
    TabOrder = 10
    Text = '1'
    OnChange = EditStartHourChange
  end
  object UpDownStartHour: TUpDown
    Left = 345
    Top = 16
    Width = 15
    Height = 21
    Associate = EditStartHour
    Max = 23
    Position = 1
    TabOrder = 11
  end
  object EditEndHour: TEdit
    Left = 312
    Top = 40
    Width = 33
    Height = 21
    TabOrder = 12
    Text = '1'
    OnChange = EditEndHourChange
  end
  object UpDownEndHour: TUpDown
    Left = 345
    Top = 40
    Width = 15
    Height = 21
    Associate = EditEndHour
    Max = 23
    Position = 1
    TabOrder = 13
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

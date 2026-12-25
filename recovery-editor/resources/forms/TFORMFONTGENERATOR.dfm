object FormFontGenerator: TFormFontGenerator
  Left = 289
  Top = 168
  Width = 576
  Height = 484
  BorderStyle = bsSizeToolWin
  Caption = 'FormFontGenerator'
  Color = clBtnFace
  Constraints.MinHeight = 434
  Constraints.MinWidth = 576
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  DesignSize = (
    568
    457)
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 0
    Top = 0
    Width = 568
    Height = 33
    Align = alTop
    Shape = bsFrame
  end
  object LabelMaxChar: TLabel
    Left = 8
    Top = 11
    Width = 42
    Height = 13
    Caption = 'MaxChar'
  end
  object LabelCharsList: TLabel
    Left = 8
    Top = 67
    Width = 43
    Height = 13
    Caption = 'CharsList'
  end
  object LabelFixWidth: TLabel
    Left = 8
    Top = 93
    Width = 41
    Height = 13
    Caption = 'FixWidth'
  end
  object LabelFixHeight: TLabel
    Left = 120
    Top = 93
    Width = 44
    Height = 13
    Caption = 'FixHeight'
  end
  object SpeedButtonGenCharsAlpha: TSpeedButton
    Left = 81
    Top = 39
    Width = 65
    Height = 18
    Caption = 'Gen Chars'
    OnClick = SpeedButtonGenCharsAlphaClick
  end
  object SpeedButtonFont: TSpeedButton
    Left = 9
    Top = 40
    Width = 65
    Height = 17
    Caption = 'Font'
    OnClick = SpeedButtonFontClick
  end
  object SpeedButtonGenCharsDigit: TSpeedButton
    Left = 225
    Top = 39
    Width = 65
    Height = 18
    Caption = 'Gen Chars'
    OnClick = SpeedButtonGenCharsDigitClick
  end
  object LabelOffsetX: TLabel
    Left = 232
    Top = 93
    Width = 29
    Height = 13
    Caption = 'CharX'
  end
  object LabelCharY: TLabel
    Left = 312
    Top = 93
    Width = 29
    Height = 13
    Caption = 'CharY'
  end
  object SpinEditMaxChar: TSpinEdit
    Left = 56
    Top = 6
    Width = 121
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 0
    Value = 128
  end
  object EditCharsList: TEdit
    Left = 56
    Top = 63
    Width = 503
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Text = 
      'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789 _' +
      ' .!+-<>:;,/?()[]{}'#39'"*&^%$#@'
  end
  object SpinEditFixWidth: TSpinEdit
    Left = 56
    Top = 88
    Width = 57
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 3
    Value = 0
  end
  object SpinEditFixHeight: TSpinEdit
    Left = 168
    Top = 88
    Width = 57
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 4
    Value = 0
  end
  object ButtonReset: TButton
    Left = 183
    Top = 6
    Width = 53
    Height = 22
    Caption = 'Reset'
    TabOrder = 5
    OnClick = ButtonResetClick
  end
  object EditFromChar: TEdit
    Left = 161
    Top = 39
    Width = 25
    Height = 18
    BevelInner = bvNone
    BevelKind = bkFlat
    BevelOuter = bvRaised
    BorderStyle = bsNone
    MaxLength = 1
    TabOrder = 6
    Text = 'A'
  end
  object EditToChar: TEdit
    Left = 187
    Top = 39
    Width = 25
    Height = 18
    BevelInner = bvNone
    BevelKind = bkFlat
    BevelOuter = bvRaised
    BorderStyle = bsNone
    MaxLength = 1
    TabOrder = 7
    Text = 'Z'
  end
  object ButtonAddGenerate: TButton
    Left = 472
    Top = 6
    Width = 89
    Height = 22
    Anchors = [akTop, akRight]
    Caption = 'Add Generate'
    TabOrder = 2
    OnClick = ButtonAddGenerateClick
  end
  object ButtonDone: TButton
    Left = 486
    Top = 89
    Width = 75
    Height = 20
    Anchors = [akTop, akRight]
    Caption = 'Done'
    TabOrder = 8
    OnClick = ButtonDoneClick
  end
  object ButtonCancel: TButton
    Left = 406
    Top = 89
    Width = 75
    Height = 20
    Anchors = [akTop, akRight]
    Caption = 'Cancel'
    TabOrder = 9
    OnClick = ButtonCancelClick
  end
  object Panel1: TPanel
    Left = 0
    Top = 117
    Width = 568
    Height = 340
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 10
    object ImageBitmapFont: TImage
      Left = 2
      Top = 2
      Width = 564
      Height = 336
      Align = alClient
      Center = True
      Proportional = True
    end
  end
  object SpinEditFromChar: TSpinEdit
    Left = 296
    Top = 37
    Width = 65
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 11
    Value = 32
  end
  object SpinEditToChar: TSpinEdit
    Left = 376
    Top = 37
    Width = 65
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 12
    Value = 255
  end
  object EditCharX: TEdit
    Left = 264
    Top = 88
    Width = 41
    Height = 21
    TabOrder = 13
    Text = '0'
  end
  object EditCharY: TEdit
    Left = 344
    Top = 88
    Width = 41
    Height = 21
    TabOrder = 14
    Text = '0'
  end
  object FontDialog: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Left = 280
    Top = 8
  end
end

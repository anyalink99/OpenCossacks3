object FormAnimationPreview: TFormAnimationPreview
  Left = 408
  Top = 183
  Width = 493
  Height = 323
  BorderStyle = bsSizeToolWin
  Caption = 'FormAnimationPreview'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnClose = FormClose
  DesignSize = (
    477
    285)
  PixelsPerInch = 96
  TextHeight = 13
  object SpeedButtonBackward: TSpeedButton
    Left = 398
    Top = 221
    Width = 40
    Height = 22
    AllowAllUp = True
    Anchors = [akRight, akBottom]
    GroupIndex = 1
    Caption = '<<'
  end
  object SpeedButtonPrevFrame: TSpeedButton
    Left = 398
    Top = 242
    Width = 40
    Height = 22
    Anchors = [akRight, akBottom]
    Caption = '<'
    OnClick = SpeedButtonPrevFrameClick
  end
  object SpeedButtonForward: TSpeedButton
    Left = 437
    Top = 221
    Width = 40
    Height = 22
    AllowAllUp = True
    Anchors = [akRight, akBottom]
    GroupIndex = 1
    Caption = '>>'
  end
  object SpeedButtonNextFrame: TSpeedButton
    Left = 437
    Top = 242
    Width = 40
    Height = 22
    Anchors = [akRight, akBottom]
    Caption = '>'
    OnClick = SpeedButtonNextFrameClick
  end
  object LabelFPS: TLabel
    Left = 399
    Top = 172
    Width = 20
    Height = 13
    Anchors = [akRight, akBottom]
    Caption = 'FPS'
  end
  object SpeedButtonAddToList: TSpeedButton
    Left = 398
    Top = 54
    Width = 80
    Height = 22
    Anchors = [akTop, akRight]
    Caption = 'Add'
    OnClick = SpeedButtonAddToListClick
  end
  object SpeedButtonDelete: TSpeedButton
    Left = 397
    Top = 110
    Width = 80
    Height = 22
    Anchors = [akTop, akRight]
    Caption = 'Delete'
    OnClick = SpeedButtonDeleteClick
  end
  object SpeedButtonUp: TSpeedButton
    Left = 416
    Top = 86
    Width = 41
    Height = 22
    Anchors = [akTop, akRight]
    Caption = 'Up'
    Enabled = False
  end
  object SpeedButtonDown: TSpeedButton
    Left = 416
    Top = 134
    Width = 41
    Height = 22
    Anchors = [akTop, akRight]
    Caption = 'Down'
    Enabled = False
  end
  object TrackBarAnimationFrame: TTrackBar
    Left = 0
    Top = 256
    Width = 477
    Height = 29
    Align = alBottom
    Max = 100
    TabOrder = 0
    ThumbLength = 16
    TickMarks = tmTopLeft
    OnChange = TrackBarAnimationFrameChange
  end
  object ListBoxFramesList: TListBox
    Left = 8
    Top = 32
    Width = 383
    Height = 232
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 1
  end
  object ComboBoxACL_or_AAF: TComboBox
    Left = 8
    Top = 8
    Width = 383
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    ItemHeight = 13
    TabOrder = 2
    OnKeyPress = ComboBoxACL_or_AAFKeyPress
  end
  object SpinEditFPS: TSpinEdit
    Left = 398
    Top = 191
    Width = 65
    Height = 22
    Anchors = [akRight, akBottom]
    MaxValue = 0
    MinValue = 0
    TabOrder = 3
    Value = 30
  end
  object EditRangeFrom: TEdit
    Left = 398
    Top = 8
    Width = 80
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 4
    Text = '0'
  end
  object EditRangeTo: TEdit
    Left = 398
    Top = 30
    Width = 80
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 5
    Text = '0'
  end
end

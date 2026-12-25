object ResetHeightFieldDlg: TResetHeightFieldDlg
  Left = 596
  Top = 231
  BorderStyle = bsSingle
  Caption = 'Reset Height Field'
  ClientHeight = 342
  ClientWidth = 138
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object LabelHeight: TLabel
    Left = 8
    Top = 96
    Width = 31
    Height = 13
    Caption = 'Height'
  end
  object LabelMin: TLabel
    Left = 8
    Top = 168
    Width = 17
    Height = 13
    Caption = 'Min'
  end
  object LabelMax: TLabel
    Left = 8
    Top = 208
    Width = 20
    Height = 13
    Caption = 'Max'
  end
  object CheckBoxRandom: TCheckBox
    Left = 8
    Top = 8
    Width = 121
    Height = 17
    Caption = 'Random'
    TabOrder = 0
  end
  object ButtonFill: TButton
    Left = 8
    Top = 141
    Width = 121
    Height = 20
    Caption = 'Fill'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = ButtonFillClick
  end
  object EditHeight: TEdit
    Left = 8
    Top = 112
    Width = 121
    Height = 21
    TabOrder = 2
  end
  object ButtonImportHeightMap: TButton
    Left = 8
    Top = 272
    Width = 121
    Height = 17
    Caption = 'Import height map ...'
    TabOrder = 3
    OnClick = ButtonImportHeightMapClick
  end
  object ButtonExportHeightMap: TButton
    Left = 8
    Top = 296
    Width = 121
    Height = 17
    Caption = 'Export height map ...'
    TabOrder = 4
    OnClick = ButtonExportHeightMapClick
  end
  object EditMin: TEdit
    Left = 8
    Top = 184
    Width = 121
    Height = 21
    TabOrder = 5
  end
  object EditMax: TEdit
    Left = 8
    Top = 224
    Width = 121
    Height = 21
    TabOrder = 6
  end
  object ButtonApplyMinMaxHeightMap: TButton
    Left = 8
    Top = 248
    Width = 121
    Height = 17
    Caption = 'Apply Min Max'
    TabOrder = 7
    OnClick = ButtonApplyMinMaxHeightMapClick
  end
  object ButtonMoveHMToLeft: TButton
    Left = 8
    Top = 48
    Width = 25
    Height = 25
    Caption = '<'
    TabOrder = 8
    OnClick = ButtonMoveHMToLeftClick
  end
  object ButtonMoveHMToUp: TButton
    Left = 32
    Top = 24
    Width = 25
    Height = 25
    Caption = '^'
    TabOrder = 9
    OnClick = ButtonMoveHMToUpClick
  end
  object EditMoveOffset: TEdit
    Left = 32
    Top = 48
    Width = 25
    Height = 21
    TabOrder = 10
    Text = '1'
  end
  object ButtonMoveHMToRight: TButton
    Left = 56
    Top = 48
    Width = 25
    Height = 25
    Caption = '>'
    TabOrder = 11
    OnClick = ButtonMoveHMToRightClick
  end
  object ButtonMoveHMToDown: TButton
    Left = 32
    Top = 69
    Width = 25
    Height = 25
    Caption = '!'
    TabOrder = 12
    OnClick = ButtonMoveHMToDownClick
  end
  object CheckBoxRoundUpToPowerOf2: TCheckBox
    Left = 8
    Top = 320
    Width = 129
    Height = 17
    Caption = 'RoundUpToPowerOf2'
    TabOrder = 13
  end
end

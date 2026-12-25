object CustomShaderLibForm: TCustomShaderLibForm
  Left = 736
  Top = 398
  BorderIcons = [biSystemMenu]
  BorderStyle = bsToolWindow
  Caption = 'CustomShaderLib'
  ClientHeight = 113
  ClientWidth = 154
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object ListBoxCustomShaders: TListBox
    Left = 0
    Top = 0
    Width = 81
    Height = 113
    ItemHeight = 13
    TabOrder = 0
    OnDblClick = ButtonEditClick
  end
  object ButtonAdd: TButton
    Left = 80
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonAddClick
  end
  object ButtonDelete: TButton
    Left = 80
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Delete'
    TabOrder = 2
    OnClick = ButtonDeleteClick
  end
  object ButtonEdit: TButton
    Left = 80
    Top = 88
    Width = 75
    Height = 25
    Caption = 'Edit'
    TabOrder = 3
    OnClick = ButtonEditClick
  end
  object MainMenu1: TMainMenu
    Left = 56
    Top = 56
    object Save1: TMenuItem
      Caption = 'Save'
      ShortCut = 16467
      OnClick = Save1Click
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'GLSL files|*.glsl'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 88
    Top = 56
  end
end

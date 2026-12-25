object ReplaceTilesDlg: TReplaceTilesDlg
  Left = 350
  Top = 253
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Replace Tiles'
  ClientHeight = 98
  ClientWidth = 296
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelOldTile: TLabel
    Left = 8
    Top = 16
    Width = 39
    Height = 13
    Caption = 'Old Tile:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object LabelNewTile: TLabel
    Left = 8
    Top = 40
    Width = 45
    Height = 13
    Caption = 'New Tile:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object ComboBoxOldTile: TComboBox
    Left = 56
    Top = 8
    Width = 169
    Height = 21
    ItemHeight = 13
    TabOrder = 0
    OnChange = ComboBoxOldTileChange
  end
  object ComboBoxNewTile: TComboBox
    Left = 56
    Top = 32
    Width = 169
    Height = 21
    ItemHeight = 13
    TabOrder = 1
    OnChange = ComboBoxNewTileChange
  end
  object CheckBoxSwapBothTiles: TCheckBox
    Left = 56
    Top = 56
    Width = 153
    Height = 17
    Caption = 'Swap Both Tiles'
    TabOrder = 2
  end
  object ButtonOk: TButton
    Left = 145
    Top = 78
    Width = 72
    Height = 20
    Caption = 'OK'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = ButtonOkClick
  end
  object ButtonCancel: TButton
    Left = 225
    Top = 78
    Width = 65
    Height = 20
    Caption = 'Cancel'
    TabOrder = 4
    OnClick = ButtonCancelClick
  end
  object EditOldTileIndex: TEdit
    Left = 232
    Top = 8
    Width = 57
    Height = 21
    TabOrder = 5
  end
  object EditNewTileIndex: TEdit
    Left = 232
    Top = 32
    Width = 57
    Height = 21
    TabOrder = 6
  end
end

object TileCollisionTagCollectionForm: TTileCollisionTagCollectionForm
  Left = 428
  Top = 398
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'TileCollisionTagCollection'
  ClientHeight = 274
  ClientWidth = 305
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelTag: TLabel
    Left = 208
    Top = 248
    Width = 19
    Height = 13
    Caption = 'Tag'
  end
  object ListBoxTileBlockLibrary: TListBox
    Left = 0
    Top = 0
    Width = 121
    Height = 273
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 0
  end
  object ButtonAdd: TButton
    Left = 128
    Top = 8
    Width = 49
    Height = 17
    Caption = '>>>>'
    TabOrder = 1
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 128
    Top = 32
    Width = 49
    Height = 17
    Caption = '<<<<'
    TabOrder = 2
    OnClick = ButtonRemoveClick
  end
  object ListBoxTileCollisionTagCollection: TListBox
    Left = 184
    Top = 0
    Width = 121
    Height = 241
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 3
    OnClick = ListBoxTileCollisionTagCollectionClick
  end
  object EditTag: TEdit
    Left = 232
    Top = 248
    Width = 33
    Height = 21
    TabOrder = 4
    Text = '0'
    OnChange = EditTagChange
  end
  object UpDownTag: TUpDown
    Left = 265
    Top = 248
    Width = 15
    Height = 21
    Associate = EditTag
    Max = 255
    TabOrder = 5
  end
  object ButtonSave: TButton
    Left = 128
    Top = 80
    Width = 49
    Height = 25
    Caption = 'Save'
    TabOrder = 6
    OnClick = ButtonSaveClick
  end
  object ButtonSaveAs: TButton
    Left = 128
    Top = 104
    Width = 49
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 7
    OnClick = ButtonSaveAsClick
  end
  object ButtonLoad: TButton
    Left = 128
    Top = 129
    Width = 49
    Height = 25
    Caption = 'Load'
    TabOrder = 8
    OnClick = ButtonLoadClick
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 176
    Top = 104
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 176
    Top = 128
  end
end

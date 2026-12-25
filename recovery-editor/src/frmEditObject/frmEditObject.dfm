object FormEditObject: TFormEditObject
  Left = 421
  Top = 181
  BorderStyle = bsToolWindow
  Caption = 'Edit Object'
  ClientHeight = 205
  ClientWidth = 486
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnActivate = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object LabelVariations: TLabel
    Left = 112
    Top = 8
    Width = 46
    Height = 13
    Caption = 'Variations'
  end
  object LabelVariationObjects: TLabel
    Left = 344
    Top = 8
    Width = 78
    Height = 13
    Caption = 'Variation objects'
  end
  object LabelRotateObject: TLabel
    Left = 312
    Top = 128
    Width = 61
    Height = 13
    Caption = 'Rotate angle'
  end
  object LabelOffsetWall: TLabel
    Left = 410
    Top = 128
    Width = 49
    Height = 13
    Caption = 'Offset wall'
  end
  object ButtonUpdateSelected: TButton
    Left = 40
    Top = 128
    Width = 89
    Height = 25
    Caption = 'Update selected'
    TabOrder = 0
    OnClick = ButtonUpdateSelectedClick
  end
  object ListBoxObjectVariations: TListBox
    Left = 8
    Top = 24
    Width = 265
    Height = 97
    ItemHeight = 13
    TabOrder = 1
    OnClick = ListBoxObjectVariationsClick
  end
  object ListBoxSelectedVariation: TListBox
    Left = 288
    Top = 24
    Width = 193
    Height = 97
    ExtendedSelect = False
    ItemHeight = 13
    TabOrder = 2
  end
  object ButtonUpdateAll: TButton
    Left = 40
    Top = 160
    Width = 89
    Height = 25
    Caption = 'Update all'
    TabOrder = 3
    OnClick = ButtonUpdateAllClick
  end
  object ButtonFlipWall: TButton
    Left = 144
    Top = 160
    Width = 89
    Height = 25
    Caption = 'Flip wall'
    TabOrder = 4
    OnClick = ButtonFlipWallClick
  end
  object ButtonUpdateWall: TButton
    Left = 144
    Top = 128
    Width = 89
    Height = 25
    Caption = 'Update wall'
    TabOrder = 5
    OnClick = ButtonUpdateWallClick
  end
  object EditRotateObject: TEdit
    Left = 312
    Top = 146
    Width = 57
    Height = 21
    TabOrder = 6
    OnChange = EditRotateObjectChange
  end
  object ButtonRotateObject: TButton
    Left = 296
    Top = 176
    Width = 89
    Height = 25
    Caption = 'Rotate object'
    TabOrder = 7
    OnClick = ButtonRotateObjectClick
  end
  object EditOffsetWall: TEdit
    Left = 408
    Top = 146
    Width = 57
    Height = 21
    TabOrder = 8
    OnChange = EditOffsetWallChange
  end
  object ButtonOffsetWall: TButton
    Left = 400
    Top = 176
    Width = 75
    Height = 25
    Caption = 'Offset wall'
    TabOrder = 9
    OnClick = ButtonOffsetWallClick
  end
end

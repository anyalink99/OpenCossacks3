object FormArmy: TFormArmy
  Left = 333
  Top = 299
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Armies'
  ClientHeight = 262
  ClientWidth = 759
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
  object LabelArmyList: TLabel
    Left = 0
    Top = 0
    Width = 42
    Height = 13
    Caption = 'Army List'
  end
  object LabelArmyName: TLabel
    Left = 137
    Top = 16
    Width = 54
    Height = 13
    Caption = 'Army Name'
  end
  object LabelInArmy: TLabel
    Left = 264
    Top = 16
    Width = 35
    Height = 13
    Caption = 'In Army'
  end
  object LabelOutArmy: TLabel
    Left = 488
    Top = 16
    Width = 43
    Height = 13
    Caption = 'Out Army'
  end
  object LabelArmyDirection: TLabel
    Left = 136
    Top = 88
    Width = 42
    Height = 13
    Caption = 'Direction'
  end
  object LabelArmyRectangle: TLabel
    Left = 136
    Top = 128
    Width = 49
    Height = 13
    Caption = 'Rectangle'
  end
  object ListBoxArmiesList: TListBox
    Left = 0
    Top = 16
    Width = 129
    Height = 225
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxArmiesListClick
    OnDblClick = ListBoxArmiesListDblClick
  end
  object ButtonArmyAdd: TButton
    Left = 136
    Top = 241
    Width = 57
    Height = 17
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonArmyAddClick
  end
  object ButtonArmyRemove: TButton
    Left = 200
    Top = 241
    Width = 57
    Height = 17
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonArmyRemoveClick
  end
  object EditArmyName: TEdit
    Left = 136
    Top = 34
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditArmyNameChange
  end
  object ButtonStackEdit: TButton
    Left = 136
    Top = 56
    Width = 121
    Height = 25
    Caption = 'Stack Edit'
    TabOrder = 4
    OnClick = ButtonStackEditClick
  end
  object ListBoxInArmy: TListBox
    Left = 264
    Top = 32
    Width = 225
    Height = 225
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 5
  end
  object ListBoxOutArmy: TListBox
    Left = 528
    Top = 32
    Width = 225
    Height = 225
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 6
  end
  object ButtonInArmy: TButton
    Left = 496
    Top = 32
    Width = 25
    Height = 25
    Caption = '<=='
    TabOrder = 7
    OnClick = ButtonInArmyClick
  end
  object ButtonOutArmy: TButton
    Left = 496
    Top = 64
    Width = 25
    Height = 25
    Caption = '==>'
    TabOrder = 8
    OnClick = ButtonOutArmyClick
  end
  object EditArmyDirection: TEdit
    Left = 136
    Top = 104
    Width = 105
    Height = 21
    ReadOnly = True
    TabOrder = 9
  end
  object ButtonArmyDirection: TButton
    Left = 240
    Top = 104
    Width = 20
    Height = 20
    Caption = '...'
    TabOrder = 10
    OnClick = ButtonArmyDirectionClick
  end
  object EditArmyRectangleA: TEdit
    Left = 136
    Top = 144
    Width = 105
    Height = 21
    ReadOnly = True
    TabOrder = 11
  end
  object ButtonArmyRectangleA: TButton
    Left = 240
    Top = 144
    Width = 20
    Height = 20
    Caption = '...'
    TabOrder = 12
    OnClick = ButtonArmyRectangleAClick
  end
  object EditArmyRectangleB: TEdit
    Left = 136
    Top = 168
    Width = 105
    Height = 21
    ReadOnly = True
    TabOrder = 13
  end
  object ButtonArmyRectangleB: TButton
    Left = 240
    Top = 168
    Width = 20
    Height = 20
    Caption = '...'
    TabOrder = 14
    OnClick = ButtonArmyRectangleBClick
  end
  object EditArmyRectangleC: TEdit
    Left = 136
    Top = 192
    Width = 105
    Height = 21
    ReadOnly = True
    TabOrder = 15
  end
  object ButtonArmyRectangleC: TButton
    Left = 240
    Top = 192
    Width = 20
    Height = 20
    Caption = '...'
    TabOrder = 16
    OnClick = ButtonArmyRectangleCClick
  end
  object EditArmyRectangleD: TEdit
    Left = 136
    Top = 216
    Width = 105
    Height = 21
    ReadOnly = True
    TabOrder = 17
  end
  object ButtonArmyRectangleD: TButton
    Left = 240
    Top = 216
    Width = 20
    Height = 20
    Caption = '...'
    TabOrder = 18
    OnClick = ButtonArmyRectangleDClick
  end
  object ButtonExport: TButton
    Left = 0
    Top = 240
    Width = 65
    Height = 17
    Caption = 'Export...'
    TabOrder = 19
    OnClick = ButtonExportClick
  end
  object ButtonImport: TButton
    Left = 64
    Top = 240
    Width = 65
    Height = 17
    Caption = 'Import...'
    TabOrder = 20
    OnClick = ButtonImportClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 728
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 696
  end
end

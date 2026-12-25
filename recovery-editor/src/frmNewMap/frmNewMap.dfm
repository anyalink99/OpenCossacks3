object NewMapDlg: TNewMapDlg
  Left = 535
  Top = 212
  BorderIcons = []
  BorderStyle = bsToolWindow
  Caption = 'Create New Map'
  ClientHeight = 270
  ClientWidth = 327
  Color = clBtnFace
  ParentFont = True
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnHide = FormHide
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel: TBevel
    Left = 8
    Top = 8
    Width = 313
    Height = 201
    Shape = bsFrame
  end
  object LabelTiles: TLabel
    Left = 24
    Top = 59
    Width = 56
    Height = 13
    Caption = 'Season Lib:'
  end
  object LabelInitialSeason: TLabel
    Left = 24
    Top = 91
    Width = 66
    Height = 13
    Caption = 'Initial Season:'
  end
  object LabelWidth: TLabel
    Left = 16
    Top = 20
    Width = 28
    Height = 13
    Caption = 'Width'
  end
  object LabelHeight: TLabel
    Left = 160
    Top = 20
    Width = 31
    Height = 13
    Caption = 'Height'
  end
  object LabelInitialTerrainSet: TLabel
    Left = 24
    Top = 123
    Width = 82
    Height = 13
    Caption = 'Initial Terrain Set:'
  end
  object LabelInitialTerrainBlock: TLabel
    Left = 24
    Top = 155
    Width = 93
    Height = 13
    Caption = 'Initial Terrain Block:'
  end
  object Bevel1: TBevel
    Left = 9
    Top = 43
    Width = 311
    Height = 9
    Shape = bsTopLine
  end
  object OKBtn: TButton
    Left = 167
    Top = 228
    Width = 75
    Height = 25
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 0
  end
  object CancelBtn: TButton
    Left = 247
    Top = 228
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 1
  end
  object ComboBoxSeasonLib: TComboBox
    Left = 136
    Top = 55
    Width = 177
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 2
    OnSelect = ComboBoxSeasonLibSelect
  end
  object ComboBoxInitialSeason: TComboBox
    Left = 136
    Top = 87
    Width = 177
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 3
    OnSelect = ComboBoxInitialSeasonSelect
  end
  object CheckBoxRandomHeightField: TCheckBox
    Left = 16
    Top = 179
    Width = 121
    Height = 17
    Caption = 'Random height field'
    TabOrder = 4
    OnClick = CheckBoxRandomHeightFieldClick
  end
  object ComboBoxMapWidth: TComboBox
    Left = 56
    Top = 16
    Width = 89
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 5
    OnSelect = ComboBoxMapWidthSelect
  end
  object ComboBoxMapHeight: TComboBox
    Left = 200
    Top = 16
    Width = 97
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 6
    OnSelect = ComboBoxMapHeightSelect
  end
  object ComboBoxInitialTerrainSet: TComboBox
    Left = 136
    Top = 119
    Width = 177
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 7
    OnSelect = ComboBoxInitialTerrainSetSelect
  end
  object ComboBoxInitialTerrainBlock: TComboBox
    Left = 136
    Top = 151
    Width = 177
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 8
    OnSelect = ComboBoxInitialTerrainBlockSelect
  end
  object CheckBoxChooseTerrainBlock: TCheckBox
    Left = 176
    Top = 179
    Width = 129
    Height = 17
    Caption = 'Choose Terrain Block'
    TabOrder = 9
    OnClick = CheckBoxChooseTerrainBlockClick
  end
  object ButtonExport: TButton
    Left = 8
    Top = 219
    Width = 89
    Height = 25
    Caption = 'Export map'
    TabOrder = 10
    OnClick = ButtonExportClick
  end
  object ButtonImport: TButton
    Left = 8
    Top = 243
    Width = 89
    Height = 25
    Caption = 'Import map'
    TabOrder = 11
    OnClick = ButtonImportClick
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'dat'
    Filter = 'All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 120
    Top = 80
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'dat'
    Filter = 'All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 152
    Top = 80
  end
end

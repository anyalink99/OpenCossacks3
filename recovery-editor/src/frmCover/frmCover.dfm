object FormCover: TFormCover
  Left = 619
  Top = 277
  BorderStyle = bsSingle
  Caption = 'Cover'
  ClientHeight = 319
  ClientWidth = 376
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelTile: TLabel
    Left = 8
    Top = 40
    Width = 17
    Height = 13
    Caption = 'Tile'
  end
  object ButtonOpenCoverLibrary: TButton
    Left = 8
    Top = 288
    Width = 81
    Height = 25
    Caption = 'Cover Library ...'
    TabOrder = 0
    OnClick = ButtonOpenCoverLibraryClick
  end
  object ButtonOpenMeshLibrary: TButton
    Left = 96
    Top = 288
    Width = 81
    Height = 25
    Caption = 'Mesh Library ...'
    TabOrder = 1
    OnClick = ButtonOpenMeshLibraryClick
  end
  object ButtonOpenMaterialLibrary: TButton
    Left = 184
    Top = 288
    Width = 89
    Height = 25
    Caption = 'Material Library ...'
    TabOrder = 2
    OnClick = ButtonOpenMaterialLibraryClick
  end
  object ButtonOpenCoverManager: TButton
    Left = 280
    Top = 288
    Width = 89
    Height = 25
    Caption = 'Cover Manager ...'
    TabOrder = 3
    OnClick = ButtonOpenCoverManagerClick
  end
  object ButtonEditMaterialLibrary: TButton
    Left = 256
    Top = 8
    Width = 113
    Height = 25
    Caption = 'Edit MaterialLibrary ...'
    TabOrder = 4
    OnClick = ButtonEditMaterialLibraryClick
  end
  object EditTile: TEdit
    Left = 8
    Top = 56
    Width = 233
    Height = 21
    TabOrder = 5
  end
  object MemoTileInfo: TMemo
    Left = 8
    Top = 80
    Width = 361
    Height = 177
    ScrollBars = ssBoth
    TabOrder = 6
  end
  object ButtonGetTileInfo: TButton
    Left = 240
    Top = 56
    Width = 65
    Height = 25
    Caption = 'Tile info ...'
    TabOrder = 7
    OnClick = ButtonGetTileInfoClick
  end
  object ButtonGetFullInfo: TButton
    Left = 304
    Top = 56
    Width = 65
    Height = 25
    Caption = 'Full info ...'
    TabOrder = 8
    OnClick = ButtonGetFullInfoClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 8
  end
end

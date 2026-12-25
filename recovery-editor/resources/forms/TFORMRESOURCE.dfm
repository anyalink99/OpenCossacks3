object FormResource: TFormResource
  Left = 369
  Top = 108
  BorderStyle = bsDialog
  Caption = 'Resource'
  ClientHeight = 491
  ClientWidth = 643
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object LabelName: TLabel
    Left = 8
    Top = 8
    Width = 28
    Height = 13
    Caption = 'Name'
  end
  object LabelRacesFileName: TLabel
    Left = 8
    Top = 56
    Width = 75
    Height = 13
    Caption = 'RacesFileName'
  end
  object LabelEnvironmentFileName: TLabel
    Left = 8
    Top = 104
    Width = 103
    Height = 13
    Caption = 'EnvironmentFileName'
  end
  object LabelDecalCollectionFileName: TLabel
    Left = 8
    Top = 152
    Width = 118
    Height = 13
    Caption = 'DecalCollectionFileName'
  end
  object LabelDecalCollectionMaterialFileName: TLabel
    Left = 8
    Top = 200
    Width = 155
    Height = 13
    Caption = 'DecalCollectionMaterialFileName'
  end
  object LabelButtonCollectionFileName: TLabel
    Left = 8
    Top = 248
    Width = 121
    Height = 13
    Caption = 'ButtonCollectionFileName'
  end
  object LabelButtonCollectionMaterialFileName: TLabel
    Left = 8
    Top = 296
    Width = 158
    Height = 13
    Caption = 'ButtonCollectionMaterialFileName'
  end
  object LabelTileBlockLibraryFileName: TLabel
    Left = 224
    Top = 8
    Width = 119
    Height = 13
    Caption = 'TileBlockLibraryFileName'
  end
  object LabelCliffBlockSetLibraryFileName: TLabel
    Left = 224
    Top = 56
    Width = 135
    Height = 13
    Caption = 'CliffBlockSetLibraryFileName'
  end
  object LabelCliffBlockSetLibraryMaterialsFileName: TLabel
    Left = 224
    Top = 104
    Width = 177
    Height = 13
    Caption = 'CliffBlockSetLibraryMaterialsFileName'
  end
  object LabelTerrainSetlibraryFileName: TLabel
    Left = 224
    Top = 152
    Width = 120
    Height = 13
    Caption = 'TerrainSetlibraryFileName'
  end
  object LabelSeasonSetLibraryFileName: TLabel
    Left = 224
    Top = 248
    Width = 127
    Height = 13
    Caption = 'SeasonSetLibraryFileName'
  end
  object LabelSoundLibraryCollectionFileName: TLabel
    Left = 224
    Top = 296
    Width = 152
    Height = 13
    Caption = 'SoundLibraryCollectionFileName'
  end
  object LabelSoundLibraryAmbientName: TLabel
    Left = 224
    Top = 344
    Width = 128
    Height = 13
    Caption = 'SoundLibraryAmbientName'
  end
  object LabelSoundLibraryVolumesName: TLabel
    Left = 440
    Top = 8
    Width = 130
    Height = 13
    Caption = 'SoundLibraryVolumesName'
  end
  object LabelPFXCollectionFileName: TLabel
    Left = 440
    Top = 56
    Width = 110
    Height = 13
    Caption = 'PFXCollectionFileName'
  end
  object LabelMaterialLibraryInterfaceCollectionFileName: TLabel
    Left = 440
    Top = 104
    Width = 200
    Height = 13
    Caption = 'MaterialLibraryInterfaceCollectionFileName'
  end
  object LabelLODActorLibraryFileName: TLabel
    Left = 440
    Top = 152
    Width = 122
    Height = 13
    Caption = 'LODActorLibraryFileName'
  end
  object LabelFileName: TLabel
    Left = 8
    Top = 456
    Width = 56
    Height = 13
    Caption = 'File Name : '
  end
  object LabelDirPath: TLabel
    Left = 8
    Top = 472
    Width = 38
    Height = 13
    Caption = 'Dir Path'
  end
  object LabelCursorCollectionFileName: TLabel
    Left = 8
    Top = 345
    Width = 120
    Height = 13
    Caption = 'CursorCollectionFileName'
  end
  object LabelFontCollectionFileName: TLabel
    Left = 224
    Top = 202
    Width = 111
    Height = 13
    Caption = 'FontCollectionFileName'
  end
  object LabelProgressBarCollectionFileName: TLabel
    Left = 440
    Top = 202
    Width = 156
    Height = 13
    Caption = 'ProgressBar Collection File Name'
  end
  object LabelSelectionBrushFileName: TLabel
    Left = 8
    Top = 393
    Width = 115
    Height = 13
    Caption = 'SelectionBrushFileName'
  end
  object LabelStretchBrushFileName: TLabel
    Left = 224
    Top = 393
    Width = 105
    Height = 13
    Caption = 'StretchBrushFileName'
  end
  object LabelArrowBrushFileName: TLabel
    Left = 440
    Top = 249
    Width = 98
    Height = 13
    Caption = 'ArrowBrushFileName'
  end
  object LabelWaterLibraryFileName: TLabel
    Left = 440
    Top = 296
    Width = 104
    Height = 13
    Caption = 'WaterLibraryFileName'
  end
  object ButtonReloadTileBlockLibraryFileName: TSpeedButton
    Left = 368
    Top = 24
    Width = 23
    Height = 22
    Caption = '*'
    OnClick = ButtonReloadTileBlockLibraryFileNameClick
  end
  object EditName: TEdit
    Left = 8
    Top = 24
    Width = 169
    Height = 21
    TabOrder = 0
    OnChange = EditNameChange
  end
  object EditRacesFileName: TEdit
    Left = 8
    Top = 72
    Width = 169
    Height = 21
    TabOrder = 1
    OnChange = EditRacesFileNameChange
  end
  object EditEnvironmentFileName: TEdit
    Left = 8
    Top = 120
    Width = 169
    Height = 21
    TabOrder = 2
    OnChange = EditEnvironmentFileNameChange
  end
  object EditDecalCollectionFileName: TEdit
    Left = 8
    Top = 168
    Width = 169
    Height = 21
    TabOrder = 3
    OnChange = EditDecalCollectionFileNameChange
  end
  object EditDecalCollectionMaterialFileName: TEdit
    Left = 8
    Top = 216
    Width = 169
    Height = 21
    TabOrder = 4
    OnChange = EditDecalCollectionMaterialFileNameChange
  end
  object EditButtonCollectionFileName: TEdit
    Left = 8
    Top = 264
    Width = 169
    Height = 21
    TabOrder = 5
    OnChange = EditButtonCollectionFileNameChange
  end
  object EditButtonCollectionMaterialFileName: TEdit
    Left = 8
    Top = 312
    Width = 169
    Height = 21
    TabOrder = 6
    OnChange = EditButtonCollectionMaterialFileNameChange
  end
  object EditTileBlockLibraryFileName: TEdit
    Left = 224
    Top = 24
    Width = 137
    Height = 21
    TabOrder = 7
    OnChange = EditTileBlockLibraryFileNameChange
  end
  object EditCliffBlockSetLibraryFileName: TEdit
    Left = 224
    Top = 72
    Width = 169
    Height = 21
    TabOrder = 8
    OnChange = EditCliffBlockSetLibraryFileNameChange
  end
  object EditCliffBlockSetLibraryMaterialsFileName: TEdit
    Left = 224
    Top = 120
    Width = 169
    Height = 21
    TabOrder = 9
    OnChange = EditCliffBlockSetLibraryMaterialsFileNameChange
  end
  object EditTerrainSetlibraryFileName: TEdit
    Left = 224
    Top = 168
    Width = 169
    Height = 21
    TabOrder = 10
    OnChange = EditTerrainSetlibraryFileNameChange
  end
  object EditSeasonSetLibraryFileName: TEdit
    Left = 224
    Top = 264
    Width = 169
    Height = 21
    TabOrder = 11
    OnChange = EditSeasonSetLibraryFileNameChange
  end
  object EditSoundLibraryCollectionFileName: TEdit
    Left = 224
    Top = 312
    Width = 169
    Height = 21
    TabOrder = 12
    OnChange = EditSoundLibraryCollectionFileNameChange
  end
  object EditSoundLibraryAmbientName: TEdit
    Left = 224
    Top = 360
    Width = 169
    Height = 21
    TabOrder = 13
    OnChange = EditSoundLibraryAmbientNameChange
  end
  object EditSoundLibraryVolumesName: TEdit
    Left = 440
    Top = 24
    Width = 169
    Height = 21
    TabOrder = 14
    OnChange = EditSoundLibraryVolumesNameChange
  end
  object EditPFXCollectionFileName: TEdit
    Left = 440
    Top = 72
    Width = 169
    Height = 21
    TabOrder = 15
    OnChange = EditPFXCollectionFileNameChange
  end
  object EditMaterialLibraryInterfaceCollectionFileName: TEdit
    Left = 440
    Top = 120
    Width = 169
    Height = 21
    TabOrder = 16
    OnChange = EditMaterialLibraryInterfaceCollectionFileNameChange
  end
  object EditLODActorLibraryFileName: TEdit
    Left = 440
    Top = 168
    Width = 169
    Height = 21
    TabOrder = 17
    OnChange = EditLODActorLibraryFileNameChange
  end
  object ButtonRacesFileName: TButton
    Left = 180
    Top = 71
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 18
    OnClick = ButtonRacesFileNameClick
  end
  object ButtonEnvironmentFileName: TButton
    Left = 180
    Top = 119
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 19
    OnClick = ButtonEnvironmentFileNameClick
  end
  object ButtonDecalCollectionFileName: TButton
    Left = 180
    Top = 167
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 20
    OnClick = ButtonDecalCollectionFileNameClick
  end
  object ButtonDecalCollectionMaterialFileName: TButton
    Left = 180
    Top = 215
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 21
    OnClick = ButtonDecalCollectionMaterialFileNameClick
  end
  object ButtonButtonCollectionFileName: TButton
    Left = 180
    Top = 263
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 22
    OnClick = ButtonButtonCollectionFileNameClick
  end
  object ButtonButtonCollectionMaterialFileName: TButton
    Left = 180
    Top = 311
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 23
    OnClick = ButtonButtonCollectionMaterialFileNameClick
  end
  object ButtonTileBlockLibraryFileName: TButton
    Left = 396
    Top = 23
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 24
    OnClick = ButtonTileBlockLibraryFileNameClick
  end
  object ButtonCliffBlockSetLibraryFileName: TButton
    Left = 396
    Top = 71
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 25
    OnClick = ButtonCliffBlockSetLibraryFileNameClick
  end
  object ButtonCliffBlockSetLibraryMaterialsFileName: TButton
    Left = 396
    Top = 119
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 26
    OnClick = ButtonCliffBlockSetLibraryMaterialsFileNameClick
  end
  object ButtonTerrainSetlibraryFileName: TButton
    Left = 396
    Top = 167
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 27
    OnClick = ButtonTerrainSetlibraryFileNameClick
  end
  object ButtonSeasonSetLibraryFileName: TButton
    Left = 396
    Top = 263
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 28
    OnClick = ButtonSeasonSetLibraryFileNameClick
  end
  object ButtonSoundLibraryCollectionFileName: TButton
    Left = 396
    Top = 311
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 29
    OnClick = ButtonSoundLibraryCollectionFileNameClick
  end
  object ButtonPFXCollectionFileName: TButton
    Left = 612
    Top = 71
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 30
    OnClick = ButtonPFXCollectionFileNameClick
  end
  object ButtonMaterialLibraryInterfaceCollectionFileName: TButton
    Left = 612
    Top = 119
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 31
    OnClick = ButtonMaterialLibraryInterfaceCollectionFileNameClick
  end
  object ButtonLODActorLibraryFileName: TButton
    Left = 612
    Top = 167
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 32
    OnClick = ButtonLODActorLibraryFileNameClick
  end
  object ButtonOpen: TButton
    Left = 480
    Top = 456
    Width = 75
    Height = 25
    Caption = 'Open...'
    TabOrder = 33
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 560
    Top = 456
    Width = 75
    Height = 25
    Caption = 'Save...'
    TabOrder = 34
    OnClick = ButtonSaveClick
  end
  object EditCursorCollectionFileName: TEdit
    Left = 8
    Top = 361
    Width = 169
    Height = 21
    TabOrder = 35
    OnChange = EditCursorCollectionFileNameChange
  end
  object EditFontCollectionFileName: TEdit
    Left = 224
    Top = 218
    Width = 169
    Height = 21
    TabOrder = 36
    OnChange = EditFontCollectionFileNameChange
  end
  object ButtonEditFontCollectionFileName: TButton
    Left = 396
    Top = 215
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 37
    OnClick = ButtonEditFontCollectionFileNameClick
  end
  object ButtonEditCursorsCollectionFileName: TButton
    Left = 180
    Top = 359
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 38
    OnClick = ButtonEditCursorsCollectionFileNameClick
  end
  object EditProgressBarCollectionFileName: TEdit
    Left = 440
    Top = 218
    Width = 169
    Height = 21
    TabOrder = 39
    OnChange = EditProgressBarCollectionFileNameChange
  end
  object ButtonProgressBarCollectionFileName: TButton
    Left = 612
    Top = 215
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 40
    OnClick = ButtonProgressBarCollectionFileNameClick
  end
  object EditSelectionBrushFileName: TEdit
    Left = 8
    Top = 409
    Width = 169
    Height = 21
    TabOrder = 41
    OnChange = EditSelectionBrushFileNameChange
  end
  object EditStretchBrushFileName: TEdit
    Left = 224
    Top = 409
    Width = 169
    Height = 21
    TabOrder = 42
    OnChange = EditStretchBrushFileNameChange
  end
  object EditArrowBrushFileName: TEdit
    Left = 440
    Top = 265
    Width = 169
    Height = 21
    TabOrder = 43
    OnChange = EditArrowBrushFileNameChange
  end
  object EditWaterLibraryFileName: TEdit
    Left = 440
    Top = 312
    Width = 169
    Height = 21
    TabOrder = 44
    OnChange = EditWaterLibraryFileNameChange
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 56
    Top = 8
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 88
    Top = 8
  end
end

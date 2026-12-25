object FormMapGen: TFormMapGen
  Left = 240
  Top = 140
  BorderStyle = bsToolWindow
  Caption = 'Terrain Generator'
  ClientHeight = 546
  ClientWidth = 949
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object LabelPatternCount: TLabel
    Left = 608
    Top = 424
    Width = 65
    Height = 13
    Caption = 'Pattern Count'
  end
  object ButtonGenerate: TButton
    Left = 472
    Top = 440
    Width = 81
    Height = 49
    Caption = 'Generate'
    TabOrder = 0
    OnClick = ButtonGenerateClick
  end
  object GroupBoxGlobalTerrainParams: TGroupBox
    Left = 8
    Top = 8
    Width = 257
    Height = 337
    Caption = 'Global Terrain Params'
    TabOrder = 1
    object LabelSharpness: TLabel
      Left = 32
      Top = 19
      Width = 77
      Height = 13
      Caption = 'Sharpness [0..1]'
    end
    object LabelRandomKey: TLabel
      Left = 27
      Top = 43
      Width = 82
      Height = 13
      Caption = 'Random Key [0..]'
    end
    object LabelCellsResolution: TLabel
      Left = 13
      Top = 91
      Width = 96
      Height = 13
      Caption = 'Cells Resolution [1..]'
    end
    object LabelTileChangeFactor: TLabel
      Left = 25
      Top = 67
      Width = 84
      Height = 13
      Caption = 'Tile Change [0..1]'
    end
    object LabelFrequencyFactor: TLabel
      Left = 34
      Top = 116
      Width = 75
      Height = 13
      Caption = 'Freq Factor [0..]'
    end
    object LabelFailStandCount: TLabel
      Left = 10
      Top = 139
      Width = 99
      Height = 13
      Caption = 'Fail Stand Count [0..]'
    end
    object LabelDefaultMapSize: TLabel
      Left = 28
      Top = 163
      Width = 81
      Height = 13
      Caption = 'Default Map Size'
    end
    object LabelTileSmoothPasses: TLabel
      Left = 16
      Top = 187
      Width = 93
      Height = 13
      Caption = 'Tile Smooth Passes'
    end
    object LabelTileSmoothListFileName: TLabel
      Left = 15
      Top = 211
      Width = 75
      Height = 13
      Caption = 'Tile Smooth File'
    end
    object LabelCastlePlateauFactor: TLabel
      Left = 8
      Top = 234
      Width = 101
      Height = 13
      Caption = 'Castle Plateau Factor'
    end
    object LabelCastleTypeName: TLabel
      Left = 53
      Top = 258
      Width = 56
      Height = 13
      Caption = 'Castle Type'
    end
    object EditSharpness: TEdit
      Left = 120
      Top = 16
      Width = 121
      Height = 21
      TabOrder = 0
      OnChange = EditTextChange
    end
    object EditRandomKey: TEdit
      Left = 120
      Top = 40
      Width = 121
      Height = 21
      TabOrder = 1
      OnChange = EditTextChange
    end
    object ButtonLoadGlobalParams: TButton
      Left = 16
      Top = 304
      Width = 75
      Height = 25
      Caption = 'Load'
      TabOrder = 2
      OnClick = ButtonLoadGlobalParamsClick
    end
    object ButtonSaveGlobalParams: TButton
      Left = 96
      Top = 304
      Width = 75
      Height = 25
      Caption = 'Save'
      TabOrder = 3
      OnClick = ButtonSaveGlobalParamsClick
    end
    object ButtonApplyGlobalParams: TButton
      Left = 174
      Top = 304
      Width = 75
      Height = 25
      Caption = 'Apply'
      TabOrder = 4
      OnClick = ButtonApplyGlobalParamsClick
    end
    object EditCellsResolution: TEdit
      Left = 120
      Top = 88
      Width = 121
      Height = 21
      TabOrder = 5
      OnChange = EditTextChange
    end
    object EditTileChangeFactor: TEdit
      Left = 120
      Top = 64
      Width = 121
      Height = 21
      TabOrder = 6
      OnChange = EditTextChange
    end
    object EditFrequencyFactor: TEdit
      Left = 120
      Top = 112
      Width = 121
      Height = 21
      TabOrder = 7
      OnChange = EditTextChange
    end
    object EditFailStandCount: TEdit
      Left = 120
      Top = 136
      Width = 121
      Height = 21
      TabOrder = 8
      OnChange = EditTextChange
    end
    object EditDefaultMapSize: TEdit
      Left = 120
      Top = 160
      Width = 121
      Height = 21
      TabOrder = 9
      OnChange = EditTextChange
    end
    object EditTileSmoothPasses: TEdit
      Left = 120
      Top = 184
      Width = 121
      Height = 21
      TabOrder = 10
      OnChange = EditTextChange
    end
    object EditTileSmoothListFileName: TEdit
      Left = 120
      Top = 208
      Width = 121
      Height = 21
      TabOrder = 11
      OnChange = EditTextChange
    end
    object ButtonTileSmoothListFileName: TButton
      Left = 96
      Top = 210
      Width = 19
      Height = 17
      Caption = '...'
      TabOrder = 12
      OnClick = ButtonTileSmoothListFileNameClick
    end
    object CheckBoxIsAddCastles: TCheckBox
      Left = 120
      Top = 280
      Width = 97
      Height = 17
      Caption = 'Add Castles'
      TabOrder = 13
    end
    object EditCastlePlateauFactor: TEdit
      Left = 120
      Top = 232
      Width = 121
      Height = 21
      TabOrder = 14
      OnChange = EditTextChange
    end
    object EditCastleTypeName: TEdit
      Left = 120
      Top = 256
      Width = 121
      Height = 21
      TabOrder = 15
      OnChange = EditTextChange
    end
  end
  object GroupBoxLocalTerrainParams: TGroupBox
    Left = 272
    Top = 8
    Width = 329
    Height = 401
    Caption = 'Local Terrain Params Collection'
    TabOrder = 2
    object LabelHillPointsDensity: TLabel
      Left = 104
      Top = 43
      Width = 84
      Height = 13
      Caption = 'Hill Points Density'
    end
    object LabelMaxHillsHeight: TLabel
      Left = 112
      Top = 67
      Width = 76
      Height = 13
      Caption = 'Max Hills Height'
    end
    object LabelHillsHeightFactor: TLabel
      Left = 102
      Top = 91
      Width = 86
      Height = 13
      Caption = 'Hills Height Factor'
    end
    object LabelLocalMixFactor: TLabel
      Left = 90
      Top = 115
      Width = 99
      Height = 13
      Caption = 'Local Mix Factor [0..]'
    end
    object LabelGlobalMixFactor: TLabel
      Left = 86
      Top = 139
      Width = 103
      Height = 13
      Caption = 'Global Mix Factor [0..]'
    end
    object LabelOffsetRadius: TLabel
      Left = 104
      Top = 163
      Width = 85
      Height = 13
      Caption = 'Offset Radius [0..]'
    end
    object LabelSmoothLevel: TLabel
      Left = 103
      Top = 211
      Width = 86
      Height = 13
      Caption = 'Smooth Level [0..]'
    end
    object LabelLocalParamsItemName: TLabel
      Left = 160
      Top = 19
      Width = 28
      Height = 13
      Caption = 'Name'
    end
    object LabelMinHeight: TLabel
      Left = 138
      Top = 259
      Width = 51
      Height = 13
      Caption = 'Min Height'
    end
    object LabelMaxHeight: TLabel
      Left = 135
      Top = 283
      Width = 54
      Height = 13
      Caption = 'Max Height'
    end
    object LabelSmoothPasses: TLabel
      Left = 95
      Top = 186
      Width = 94
      Height = 13
      Caption = 'Smooth Passes [0..]'
    end
    object LabelSmoothFactor: TLabel
      Left = 93
      Top = 235
      Width = 96
      Height = 13
      Caption = 'Smooth Factor [0..1]'
    end
    object LabelCriticalPointsDist: TLabel
      Left = 104
      Top = 307
      Width = 84
      Height = 13
      Caption = 'Critical Points Dist'
    end
    object ListBoxParamsCollection: TListBox
      Left = 8
      Top = 24
      Width = 73
      Height = 305
      ItemHeight = 13
      TabOrder = 0
      OnClick = ListBoxParamsCollectionClick
    end
    object ButtonApplyLocalParams: TButton
      Left = 248
      Top = 336
      Width = 75
      Height = 25
      Caption = 'Apply'
      TabOrder = 1
      OnClick = ButtonApplyLocalParamsClick
    end
    object ButtonAddLocalParamsItem: TButton
      Left = 8
      Top = 336
      Width = 75
      Height = 25
      Caption = 'Add'
      TabOrder = 2
      OnClick = ButtonAddLocalParamsItemClick
    end
    object ButtonDeleteLocalParamsItem: TButton
      Left = 8
      Top = 368
      Width = 75
      Height = 25
      Caption = 'Delete'
      TabOrder = 3
      OnClick = ButtonDeleteLocalParamsItemClick
    end
    object ButtonSaveLocalParams: TButton
      Left = 168
      Top = 336
      Width = 75
      Height = 25
      Caption = 'Save'
      TabOrder = 4
      OnClick = ButtonSaveLocalParamsClick
    end
    object EditHillsHeightFactor: TEdit
      Left = 200
      Top = 88
      Width = 121
      Height = 21
      TabOrder = 5
      OnChange = EditTextChange
    end
    object EditMaxHillsHeight: TEdit
      Left = 200
      Top = 64
      Width = 121
      Height = 21
      TabOrder = 6
      OnChange = EditTextChange
    end
    object EditHillPointsDensity: TEdit
      Left = 200
      Top = 40
      Width = 121
      Height = 21
      TabOrder = 7
      OnChange = EditTextChange
    end
    object ButtonLoadLocalParams: TButton
      Left = 88
      Top = 336
      Width = 75
      Height = 25
      Caption = 'Load'
      TabOrder = 8
      OnClick = ButtonLoadLocalParamsClick
    end
    object EditLocalMixFactor: TEdit
      Left = 200
      Top = 112
      Width = 121
      Height = 21
      TabOrder = 9
      OnChange = EditTextChange
    end
    object EditGlobalMixFactor: TEdit
      Left = 200
      Top = 136
      Width = 121
      Height = 21
      TabOrder = 10
      OnChange = EditTextChange
    end
    object EditOffsetRadius: TEdit
      Left = 200
      Top = 160
      Width = 121
      Height = 21
      TabOrder = 11
      OnChange = EditTextChange
    end
    object EditSmoothLevel: TEdit
      Left = 200
      Top = 208
      Width = 121
      Height = 21
      TabOrder = 12
      OnChange = EditTextChange
    end
    object EditLocalParamsItemName: TEdit
      Left = 200
      Top = 16
      Width = 121
      Height = 21
      TabOrder = 13
      OnChange = EditTextChange
    end
    object EditMinHeight: TEdit
      Left = 200
      Top = 256
      Width = 121
      Height = 21
      TabOrder = 14
      OnChange = EditTextChange
    end
    object EditMaxHeight: TEdit
      Left = 200
      Top = 280
      Width = 121
      Height = 21
      TabOrder = 15
      OnChange = EditTextChange
    end
    object EditSmoothPasses: TEdit
      Left = 200
      Top = 184
      Width = 121
      Height = 21
      TabOrder = 16
      OnChange = EditTextChange
    end
    object EditSmoothFactor: TEdit
      Left = 200
      Top = 232
      Width = 121
      Height = 21
      TabOrder = 17
      OnChange = EditTextChange
    end
    object EditCriticalPointsDist: TEdit
      Left = 200
      Top = 304
      Width = 121
      Height = 21
      TabOrder = 18
      OnChange = EditTextChange
    end
  end
  object GroupBoxMapCovers: TGroupBox
    Left = 608
    Top = 8
    Width = 337
    Height = 409
    Caption = 'Map Covers'
    TabOrder = 3
    object LabelClimaticZones: TLabel
      Left = 16
      Top = 96
      Width = 69
      Height = 13
      Caption = 'Climatic Zones'
    end
    object LabelClimaticZoneName: TLabel
      Left = 24
      Top = 328
      Width = 95
      Height = 13
      Caption = 'Climatic Zone Name'
    end
    object LabelCurrentClimaticZone: TLabel
      Left = 120
      Top = 8
      Width = 101
      Height = 13
      Caption = 'Current Climatic Zone'
    end
    object LabelTerrainLocalPresetName: TLabel
      Left = 160
      Top = 328
      Width = 90
      Height = 13
      Caption = 'Local Preset Name'
    end
    object LabelCurrentTerrainLocalPreset: TLabel
      Left = 120
      Top = 48
      Width = 103
      Height = 13
      Caption = 'Current Terrain Preset'
    end
    object ButtonLoadTileCoversParameters: TButton
      Left = 176
      Top = 376
      Width = 75
      Height = 25
      Caption = 'Load'
      TabOrder = 0
      OnClick = ButtonLoadTileCoversParametersClick
    end
    object ButtonSaveTileCoversParameters: TButton
      Left = 256
      Top = 376
      Width = 75
      Height = 25
      Caption = 'Save'
      TabOrder = 1
      OnClick = ButtonSaveTileCoversParametersClick
    end
    object TreeViewClimaticZones: TTreeView
      Left = 16
      Top = 112
      Width = 313
      Height = 209
      HideSelection = False
      Indent = 19
      ReadOnly = True
      TabOrder = 2
      OnClick = TreeViewClimaticZonesClick
      OnDblClick = TreeViewClimaticZonesDblClick
      Items.Data = {
        010000001F0000000000000000000000FFFFFFFFFFFFFFFF0000000005000000
        06416672696B612A0000000000000000000000FFFFFFFFFFFFFFFF0000000003
        000000114865696768742074696C65207A6F6E65731A00000000000000000000
        00FFFFFFFFFFFFFFFF000000000200000001301A0000000000000000000000FF
        FFFFFFFFFFFFFF000000000000000001301A0000000000000000000000FFFFFF
        FFFFFFFFFF000000000000000001311A0000000000000000000000FFFFFFFFFF
        FFFFFF000000000300000001311A0000000000000000000000FFFFFFFFFFFFFF
        FF000000000000000001301A0000000000000000000000FFFFFFFFFFFFFFFF00
        0000000000000001311A0000000000000000000000FFFFFFFFFFFFFFFF000000
        000000000001321A0000000000000000000000FFFFFFFFFFFFFFFF0000000000
        0000000132290000000000000000000000FFFFFFFFFFFFFFFF00000000040000
        0010416E676C652074696C65207A6F6E65731A0000000000000000000000FFFF
        FFFFFFFFFFFF000000000000000001301A0000000000000000000000FFFFFFFF
        FFFFFFFF000000000000000001311A0000000000000000000000FFFFFFFFFFFF
        FFFF000000000000000001321A0000000000000000000000FFFFFFFFFFFFFFFF
        00000000000000000133270000000000000000000000FFFFFFFFFFFFFFFF0000
        0000040000000E5061747465726E20436F766572731A00000000000000000000
        00FFFFFFFFFFFFFFFF000000000000000001301A0000000000000000000000FF
        FFFFFFFFFFFFFF000000000000000001311A0000000000000000000000FFFFFF
        FFFFFFFFFF000000000000000001321A0000000000000000000000FFFFFFFFFF
        FFFFFF00000000000000000133260000000000000000000000FFFFFFFFFFFFFF
        FF00000000030000000D4C6F63616C20507265736574731A0000000000000000
        000000FFFFFFFFFFFFFFFF000000000000000001301A00000000000000000000
        00FFFFFFFFFFFFFFFF000000000000000001311A0000000000000000000000FF
        FFFFFFFFFFFFFF00000000000000000132270000000000000000000000FFFFFF
        FFFFFFFFFF00000000030000000E4C69676874205061747465726E731A000000
        0000000000000000FFFFFFFFFFFFFFFF000000000000000001301A0000000000
        000000000000FFFFFFFFFFFFFFFF000000000000000001311A00000000000000
        00000000FFFFFFFFFFFFFFFF00000000000000000132}
    end
    object ButtonAddMapCover: TButton
      Left = 16
      Top = 376
      Width = 75
      Height = 25
      Caption = 'Add'
      TabOrder = 3
      OnClick = ButtonAddMapCoverClick
    end
    object ButtonDeleteMapCover: TButton
      Left = 96
      Top = 376
      Width = 75
      Height = 25
      Caption = 'Delete'
      TabOrder = 4
      OnClick = ButtonDeleteMapCoverClick
    end
    object EditClimaticZoneName: TEdit
      Left = 24
      Top = 344
      Width = 121
      Height = 21
      TabOrder = 5
      OnChange = EditClimaticZoneNameChange
    end
    object ButtonSetClimaticZone: TButton
      Left = 16
      Top = 24
      Width = 97
      Height = 17
      Caption = 'Set Climatic Zone'
      TabOrder = 6
      OnClick = ButtonSetClimaticZoneClick
    end
    object EditCurrentClimaticZone: TEdit
      Left = 120
      Top = 24
      Width = 121
      Height = 21
      ReadOnly = True
      TabOrder = 7
    end
    object EditTerrainLocalPresetName: TEdit
      Left = 160
      Top = 344
      Width = 121
      Height = 21
      TabOrder = 8
      OnChange = EditTerrainLocalPresetNameChange
    end
    object EditCurrentTerrainLocalPreset: TEdit
      Left = 120
      Top = 64
      Width = 121
      Height = 21
      ReadOnly = True
      TabOrder = 9
    end
    object ButtonSetTerrainLocalPreset: TButton
      Left = 16
      Top = 64
      Width = 97
      Height = 17
      Caption = 'Set Terrain Preset'
      TabOrder = 10
      OnClick = ButtonSetTerrainLocalPresetClick
    end
  end
  object GroupBoxMapCells: TGroupBox
    Left = 8
    Top = 352
    Width = 257
    Height = 193
    Caption = 'Map Cells'
    TabOrder = 4
    object LabelPartOfMap: TLabel
      Left = 32
      Top = 24
      Width = 57
      Height = 13
      Caption = 'Part Of Map'
    end
    object SpeedButtonLT: TSpeedButton
      Left = 8
      Top = 48
      Width = 23
      Height = 22
      GroupIndex = 1
      Caption = 'LT'
      OnClick = SpeedButtonLTClick
    end
    object SpeedButtonMT: TSpeedButton
      Left = 32
      Top = 48
      Width = 57
      Height = 22
      GroupIndex = 1
      Caption = 'MT'
      OnClick = SpeedButtonMTClick
    end
    object SpeedButtonRT: TSpeedButton
      Left = 90
      Top = 48
      Width = 23
      Height = 22
      GroupIndex = 1
      Caption = 'RT'
      OnClick = SpeedButtonRTClick
    end
    object SpeedButtonLM: TSpeedButton
      Left = 8
      Top = 71
      Width = 23
      Height = 57
      GroupIndex = 1
      Caption = 'LM'
      OnClick = SpeedButtonLMClick
    end
    object SpeedButtonRM: TSpeedButton
      Left = 90
      Top = 71
      Width = 23
      Height = 57
      GroupIndex = 1
      Caption = 'RM'
      OnClick = SpeedButtonRMClick
    end
    object SpeedButtonLB: TSpeedButton
      Left = 8
      Top = 129
      Width = 23
      Height = 22
      GroupIndex = 1
      Caption = 'LB'
      OnClick = SpeedButtonLBClick
    end
    object SpeedButtonMB: TSpeedButton
      Left = 32
      Top = 129
      Width = 57
      Height = 22
      GroupIndex = 1
      Caption = 'MB'
      OnClick = SpeedButtonMBClick
    end
    object SpeedButtonRB: TSpeedButton
      Left = 90
      Top = 129
      Width = 23
      Height = 22
      GroupIndex = 1
      Caption = 'RB'
      OnClick = SpeedButtonRBClick
    end
    object SpeedButtonMap: TSpeedButton
      Left = 32
      Top = 71
      Width = 57
      Height = 57
      GroupIndex = 1
      Down = True
      Caption = 'Map'
      OnClick = SpeedButtonMapClick
    end
    object LabelMapCellsInfo: TLabel
      Left = 144
      Top = 24
      Width = 67
      Height = 13
      Caption = 'Map Cells Info'
    end
    object StringGridParams: TStringGrid
      Left = 120
      Top = 48
      Width = 129
      Height = 129
      DefaultColWidth = 24
      FixedCols = 0
      FixedRows = 0
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
      TabOrder = 0
      OnSelectCell = StringGridParamsSelectCell
    end
    object ButtonGenerateCellsInfo: TButton
      Left = 24
      Top = 160
      Width = 75
      Height = 25
      Caption = 'Generate Info'
      TabOrder = 1
      OnClick = ButtonGenerateCellsInfoClick
    end
  end
  object ButtonSaveAll: TButton
    Left = 384
    Top = 440
    Width = 81
    Height = 49
    Caption = 'Save All'
    TabOrder = 5
    OnClick = ButtonSaveAllClick
  end
  object ButtonLoadAll: TButton
    Left = 296
    Top = 440
    Width = 81
    Height = 49
    Caption = 'Load All'
    TabOrder = 6
    OnClick = ButtonLoadAllClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 880
    Top = 424
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 912
    Top = 424
  end
end

object CloudsCollectionForm: TCloudsCollectionForm
  Left = 252
  Top = 458
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'CloudsCollection'
  ClientHeight = 161
  ClientWidth = 762
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object LabelMaterials: TLabel
    Left = 368
    Top = 32
    Width = 42
    Height = 13
    Caption = 'Materials'
  end
  object LabelName: TLabel
    Left = 376
    Top = 8
    Width = 28
    Height = 13
    Caption = 'Name'
  end
  object LabelAlphaDistance: TLabel
    Left = 384
    Top = 88
    Width = 69
    Height = 13
    Caption = 'AlphaDistance'
  end
  object LabelPriority: TLabel
    Left = 408
    Top = 112
    Width = 31
    Height = 13
    Caption = 'Priority'
  end
  object LabelBillBoardFactor: TLabel
    Left = 368
    Top = 136
    Width = 71
    Height = 13
    Caption = 'BillBoardFactor'
  end
  object LabelMaxWeather: TLabel
    Left = 520
    Top = 16
    Width = 61
    Height = 13
    Caption = 'MaxWeather'
  end
  object LabelMinWeather: TLabel
    Left = 520
    Top = 40
    Width = 58
    Height = 13
    Caption = 'MinWeather'
  end
  object LabelMaxUpHeight: TLabel
    Left = 520
    Top = 88
    Width = 65
    Height = 13
    Caption = 'MaxUpHeight'
  end
  object LabelMinUpHeight: TLabel
    Left = 520
    Top = 112
    Width = 62
    Height = 13
    Caption = 'MinUpHeight'
  end
  object PanelCloudView: TPanel
    Left = 80
    Top = 0
    Width = 161
    Height = 161
    TabOrder = 0
    OnResize = PanelCloudViewResize
  end
  object ComboBoxMaterials: TComboBox
    Left = 416
    Top = 32
    Width = 97
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    TabOrder = 1
    OnChange = ComboBoxMaterialsChange
  end
  object ListBoxClouds: TListBox
    Left = 248
    Top = 0
    Width = 113
    Height = 129
    ItemHeight = 13
    TabOrder = 2
    OnClick = ListBoxCloudsClick
  end
  object ButtonAddCloud: TButton
    Left = 248
    Top = 136
    Width = 50
    Height = 25
    Caption = 'Add'
    TabOrder = 3
    OnClick = ButtonAddCloudClick
  end
  object ButtonRemoveCloud: TButton
    Left = 304
    Top = 136
    Width = 50
    Height = 25
    Caption = 'Remove'
    TabOrder = 4
    OnClick = ButtonRemoveCloudClick
  end
  object EditName: TEdit
    Left = 416
    Top = 8
    Width = 97
    Height = 21
    TabOrder = 5
    OnChange = EditNameChange
  end
  object EditAlphaDistance: TEdit
    Left = 456
    Top = 88
    Width = 41
    Height = 21
    TabOrder = 6
    Text = '0'
    OnChange = EditAlphaDistanceChange
  end
  object UpDownAlphaDistance: TUpDown
    Left = 497
    Top = 88
    Width = 15
    Height = 21
    Associate = EditAlphaDistance
    Max = 10000
    Increment = 100
    TabOrder = 7
  end
  object UpDownPriority: TUpDown
    Left = 497
    Top = 112
    Width = 15
    Height = 21
    Associate = EditPriority
    TabOrder = 8
  end
  object EditPriority: TEdit
    Left = 440
    Top = 112
    Width = 57
    Height = 21
    TabOrder = 9
    Text = '0'
    OnChange = EditPriorityChange
  end
  object EditBillBoardFactor: TEdit
    Left = 440
    Top = 136
    Width = 57
    Height = 21
    TabOrder = 10
    Text = '0'
    OnChange = EditBillBoardFactorChange
  end
  object UpDownBillBoardFactor: TUpDown
    Left = 497
    Top = 136
    Width = 15
    Height = 21
    Associate = EditBillBoardFactor
    Max = 30000
    Increment = 100
    TabOrder = 11
  end
  object EditMaxWeather: TEdit
    Left = 584
    Top = 16
    Width = 33
    Height = 21
    TabOrder = 12
    Text = '0'
    OnChange = EditMaxWeatherChange
  end
  object EditMinWeather: TEdit
    Left = 584
    Top = 40
    Width = 33
    Height = 21
    TabOrder = 13
    Text = '0'
    OnChange = EditMinWeatherChange
  end
  object EditMaxUpHeight: TEdit
    Left = 584
    Top = 88
    Width = 33
    Height = 21
    TabOrder = 14
    Text = '0'
    OnChange = EditMaxUpHeightChange
  end
  object EditMinUpHeight: TEdit
    Left = 584
    Top = 112
    Width = 33
    Height = 21
    TabOrder = 15
    Text = '0'
    OnChange = EditMinUpHeightChange
  end
  object UpDownMaxWeather: TUpDown
    Left = 617
    Top = 16
    Width = 15
    Height = 21
    Associate = EditMaxWeather
    Max = 99
    TabOrder = 16
  end
  object UpDownMinWeather: TUpDown
    Left = 617
    Top = 40
    Width = 15
    Height = 21
    Associate = EditMinWeather
    Max = 99
    TabOrder = 17
  end
  object UpDownMaxUpHeight: TUpDown
    Left = 617
    Top = 88
    Width = 15
    Height = 21
    Associate = EditMaxUpHeight
    Max = 3000
    Increment = 10
    TabOrder = 18
  end
  object UpDownMinUpHeight: TUpDown
    Left = 617
    Top = 112
    Width = 15
    Height = 21
    Associate = EditMinUpHeight
    Min = -300
    Max = 3000
    Increment = 10
    TabOrder = 19
  end
  object GroupBox3: TGroupBox
    Left = 639
    Top = 16
    Width = 124
    Height = 113
    Caption = 'Cloud Size'
    TabOrder = 20
    object LabelMaxHeight: TLabel
      Left = 8
      Top = 16
      Width = 51
      Height = 13
      Caption = 'MaxHeight'
    end
    object LabelMinHeight: TLabel
      Left = 8
      Top = 40
      Width = 48
      Height = 13
      Caption = 'MinHeight'
    end
    object LabelMaxWidth: TLabel
      Left = 8
      Top = 64
      Width = 48
      Height = 13
      Caption = 'MaxWidth'
    end
    object LabelMinWidth: TLabel
      Left = 8
      Top = 88
      Width = 45
      Height = 13
      Caption = 'MinWidth'
    end
    object EditMaxHeight: TEdit
      Left = 64
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 0
      Text = '0'
      OnChange = EditMaxHeightChange
    end
    object EditMinHeight: TEdit
      Left = 64
      Top = 40
      Width = 33
      Height = 21
      TabOrder = 1
      Text = '0'
      OnChange = EditMinHeightChange
    end
    object EditMaxWidth: TEdit
      Left = 64
      Top = 64
      Width = 33
      Height = 21
      TabOrder = 2
      Text = '0'
      OnChange = EditMaxWidthChange
    end
    object EditMinWidth: TEdit
      Left = 64
      Top = 88
      Width = 33
      Height = 21
      TabOrder = 3
      Text = '0'
      OnChange = EditMinWidthChange
    end
    object UpDownMaxHeight: TUpDown
      Left = 97
      Top = 16
      Width = 15
      Height = 21
      Associate = EditMaxHeight
      Max = 5000
      Increment = 10
      TabOrder = 4
    end
    object UpDownMinHeight: TUpDown
      Left = 97
      Top = 40
      Width = 15
      Height = 21
      Associate = EditMinHeight
      Max = 5000
      Increment = 10
      TabOrder = 5
    end
    object UpDownMaxWidth: TUpDown
      Left = 97
      Top = 64
      Width = 15
      Height = 21
      Associate = EditMaxWidth
      Max = 5000
      Increment = 10
      TabOrder = 6
    end
    object UpDownMinWidth: TUpDown
      Left = 97
      Top = 88
      Width = 15
      Height = 21
      Associate = EditMinWidth
      Max = 5000
      Increment = 10
      TabOrder = 7
    end
  end
  object ComboBoxSeason: TComboBox
    Left = 368
    Top = 56
    Width = 145
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    ItemIndex = 0
    TabOrder = 21
    Text = 'Winter'
    OnChange = ComboBoxSeasonChange
    Items.Strings = (
      'Winter'
      'Spring'
      'Summer'
      'Autumn')
  end
  object ButtonOpen: TButton
    Left = 0
    Top = 40
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 22
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 0
    Top = 64
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 23
    OnClick = ButtonSaveClick
  end
  object ButtonSaveAs: TButton
    Left = 0
    Top = 88
    Width = 75
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 24
    OnClick = ButtonSaveAsClick
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 88
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 40
  end
end

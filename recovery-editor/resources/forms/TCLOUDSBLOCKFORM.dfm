object CloudsBlockForm: TCloudsBlockForm
  Left = 307
  Top = 408
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'CloudsBlock'
  ClientHeight = 138
  ClientWidth = 739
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
  object LabelHorizon: TLabel
    Left = 103
    Top = 24
    Width = 39
    Height = 13
    Caption = 'Horizon:'
  end
  object LabelHeight: TLabel
    Left = 109
    Top = 48
    Width = 34
    Height = 13
    Caption = 'Height:'
  end
  object LabelSpeedFactor: TLabel
    Left = 75
    Top = 72
    Width = 67
    Height = 13
    Caption = 'Speed Factor:'
  end
  object LabelFogDensity: TLabel
    Left = 8
    Top = 96
    Width = 59
    Height = 13
    Caption = 'Fog Density:'
  end
  object GroupBox1: TGroupBox
    Left = 202
    Top = 0
    Width = 223
    Height = 137
    Caption = 'Clouds Delta TIme Create'
    TabOrder = 0
    object LabelWeather09: TLabel
      Left = 6
      Top = 18
      Width = 30
      Height = 13
      Caption = '00..09'
    end
    object LabelWeather19: TLabel
      Left = 6
      Top = 40
      Width = 30
      Height = 13
      Caption = '10..19'
    end
    object LabelWeather29: TLabel
      Left = 7
      Top = 64
      Width = 30
      Height = 13
      Caption = '20..29'
    end
    object LabelWeather39: TLabel
      Left = 7
      Top = 88
      Width = 30
      Height = 13
      Caption = '30..39'
    end
    object LabelWeather49: TLabel
      Left = 6
      Top = 112
      Width = 30
      Height = 13
      Caption = '40..49'
    end
    object LabelWeather59: TLabel
      Left = 117
      Top = 16
      Width = 30
      Height = 13
      Caption = '50..59'
    end
    object LabelWeather69: TLabel
      Left = 117
      Top = 40
      Width = 30
      Height = 13
      Caption = '60..69'
    end
    object LabelWeather79: TLabel
      Left = 117
      Top = 64
      Width = 30
      Height = 13
      Caption = '70..79'
    end
    object LabelWeather89: TLabel
      Left = 117
      Top = 88
      Width = 30
      Height = 13
      Caption = '80..89'
    end
    object LabelWeather99: TLabel
      Left = 117
      Top = 112
      Width = 30
      Height = 13
      Caption = '90..99'
    end
    object EditWeather09: TEdit
      Left = 38
      Top = 16
      Width = 51
      Height = 21
      TabOrder = 0
      Text = '0'
      OnChange = EditWeather09Change
    end
    object UpDownWeather09: TUpDown
      Left = 89
      Top = 16
      Width = 15
      Height = 21
      Associate = EditWeather09
      Max = 1000
      TabOrder = 1
    end
    object EditWeather19: TEdit
      Left = 38
      Top = 40
      Width = 51
      Height = 21
      TabOrder = 2
      Text = '0'
      OnChange = EditWeather19Change
    end
    object EditWeather29: TEdit
      Left = 38
      Top = 64
      Width = 51
      Height = 21
      TabOrder = 3
      Text = '0'
      OnChange = EditWeather29Change
    end
    object EditWeather39: TEdit
      Left = 38
      Top = 88
      Width = 51
      Height = 21
      TabOrder = 4
      Text = '0'
      OnChange = EditWeather39Change
    end
    object UpDownWeather19: TUpDown
      Left = 89
      Top = 40
      Width = 15
      Height = 21
      Associate = EditWeather19
      Max = 1000
      TabOrder = 5
    end
    object UpDownWeather29: TUpDown
      Left = 89
      Top = 64
      Width = 15
      Height = 21
      Associate = EditWeather29
      Max = 1000
      TabOrder = 6
    end
    object UpDownWeather39: TUpDown
      Left = 89
      Top = 88
      Width = 15
      Height = 21
      Associate = EditWeather39
      Max = 1000
      TabOrder = 7
    end
    object EditWeather49: TEdit
      Left = 38
      Top = 112
      Width = 51
      Height = 21
      TabOrder = 8
      Text = '0'
      OnChange = EditWeather49Change
    end
    object EditWeather59: TEdit
      Left = 149
      Top = 16
      Width = 52
      Height = 21
      TabOrder = 9
      Text = '0'
      OnChange = EditWeather59Change
    end
    object EditWeather69: TEdit
      Left = 149
      Top = 40
      Width = 52
      Height = 21
      TabOrder = 10
      Text = '0'
      OnChange = EditWeather69Change
    end
    object EditWeather79: TEdit
      Left = 149
      Top = 64
      Width = 52
      Height = 21
      TabOrder = 11
      Text = '0'
      OnChange = EditWeather79Change
    end
    object UpDownWeather49: TUpDown
      Left = 89
      Top = 112
      Width = 15
      Height = 21
      Associate = EditWeather49
      Max = 1000
      TabOrder = 12
    end
    object UpDownWeather59: TUpDown
      Left = 201
      Top = 16
      Width = 15
      Height = 21
      Associate = EditWeather59
      Max = 1000
      TabOrder = 13
    end
    object UpDownWeather69: TUpDown
      Left = 201
      Top = 40
      Width = 15
      Height = 21
      Associate = EditWeather69
      Max = 1000
      TabOrder = 14
    end
    object UpDownWeather79: TUpDown
      Left = 201
      Top = 64
      Width = 15
      Height = 21
      Associate = EditWeather79
      Max = 1000
      TabOrder = 15
    end
    object EditWeather89: TEdit
      Left = 149
      Top = 88
      Width = 52
      Height = 21
      TabOrder = 16
      Text = '0'
      OnChange = EditWeather89Change
    end
    object EditWeather99: TEdit
      Left = 149
      Top = 112
      Width = 52
      Height = 21
      TabOrder = 17
      Text = '0'
      OnChange = EditWeather99Change
    end
    object UpDownWeather89: TUpDown
      Left = 201
      Top = 88
      Width = 15
      Height = 21
      Associate = EditWeather89
      Max = 1000
      TabOrder = 18
    end
    object UpDownWeather99: TUpDown
      Left = 201
      Top = 112
      Width = 15
      Height = 21
      Associate = EditWeather99
      Max = 1000
      TabOrder = 19
    end
  end
  object GroupBox2: TGroupBox
    Left = 432
    Top = 0
    Width = 185
    Height = 137
    Caption = 'Clouds Count Weather'
    TabOrder = 1
    object LabelCount09: TLabel
      Left = 6
      Top = 18
      Width = 30
      Height = 13
      Caption = '00..09'
    end
    object LabelCount59: TLabel
      Left = 93
      Top = 16
      Width = 30
      Height = 13
      Caption = '50..59'
    end
    object LabelCount69: TLabel
      Left = 93
      Top = 40
      Width = 30
      Height = 13
      Caption = '60..69'
    end
    object LabelCount19: TLabel
      Left = 6
      Top = 40
      Width = 30
      Height = 13
      Caption = '10..19'
    end
    object LabelCount29: TLabel
      Left = 7
      Top = 64
      Width = 30
      Height = 13
      Caption = '20..29'
    end
    object LabelCount79: TLabel
      Left = 93
      Top = 64
      Width = 30
      Height = 13
      Caption = '70..79'
    end
    object LabelCount89: TLabel
      Left = 93
      Top = 88
      Width = 30
      Height = 13
      Caption = '80..89'
    end
    object LabelCount99: TLabel
      Left = 93
      Top = 112
      Width = 30
      Height = 13
      Caption = '90..99'
    end
    object LabelCount39: TLabel
      Left = 7
      Top = 88
      Width = 30
      Height = 13
      Caption = '30..39'
    end
    object LabelCount49: TLabel
      Left = 6
      Top = 112
      Width = 30
      Height = 13
      Caption = '40..49'
    end
    object EditCount09: TEdit
      Left = 38
      Top = 16
      Width = 35
      Height = 21
      TabOrder = 0
      Text = '0'
      OnChange = EditCount09Change
    end
    object UpDownCount09: TUpDown
      Left = 73
      Top = 16
      Width = 15
      Height = 21
      Associate = EditCount09
      Max = 5000
      TabOrder = 1
    end
    object EditCount59: TEdit
      Left = 125
      Top = 16
      Width = 36
      Height = 21
      TabOrder = 2
      Text = '0'
      OnChange = EditCount59Change
    end
    object UpDownCount59: TUpDown
      Left = 161
      Top = 16
      Width = 15
      Height = 21
      Associate = EditCount59
      Max = 5000
      TabOrder = 3
    end
    object UpDownCount69: TUpDown
      Left = 161
      Top = 40
      Width = 15
      Height = 21
      Associate = EditCount69
      Max = 5000
      TabOrder = 4
    end
    object EditCount69: TEdit
      Left = 125
      Top = 40
      Width = 36
      Height = 21
      TabOrder = 5
      Text = '0'
      OnChange = EditCount69Change
    end
    object EditCount19: TEdit
      Left = 38
      Top = 40
      Width = 35
      Height = 21
      TabOrder = 6
      Text = '0'
      OnChange = EditCount19Change
    end
    object UpDownCount19: TUpDown
      Left = 73
      Top = 40
      Width = 15
      Height = 21
      Associate = EditCount19
      Max = 5000
      TabOrder = 7
    end
    object UpDownCount29: TUpDown
      Left = 73
      Top = 64
      Width = 15
      Height = 21
      Associate = EditCount29
      Max = 5000
      TabOrder = 8
    end
    object EditCount79: TEdit
      Left = 125
      Top = 64
      Width = 36
      Height = 21
      TabOrder = 9
      Text = '0'
      OnChange = EditCount79Change
    end
    object UpDownCount79: TUpDown
      Left = 161
      Top = 64
      Width = 15
      Height = 21
      Associate = EditCount79
      Max = 5000
      TabOrder = 10
    end
    object UpDownCount89: TUpDown
      Left = 161
      Top = 88
      Width = 15
      Height = 21
      Associate = EditCount89
      Max = 5000
      TabOrder = 11
    end
    object UpDownCount99: TUpDown
      Left = 161
      Top = 112
      Width = 15
      Height = 21
      Associate = EditCount99
      Max = 5000
      TabOrder = 12
    end
    object EditCount89: TEdit
      Left = 125
      Top = 88
      Width = 36
      Height = 21
      TabOrder = 13
      Text = '0'
      OnChange = EditCount89Change
    end
    object EditCount99: TEdit
      Left = 125
      Top = 112
      Width = 36
      Height = 21
      TabOrder = 14
      Text = '0'
      OnChange = EditCount99Change
    end
    object EditCount29: TEdit
      Left = 38
      Top = 64
      Width = 35
      Height = 21
      TabOrder = 15
      Text = '0'
      OnChange = EditCount29Change
    end
    object UpDownCount39: TUpDown
      Left = 73
      Top = 88
      Width = 15
      Height = 21
      Associate = EditCount39
      Max = 5000
      TabOrder = 16
    end
    object UpDownCount49: TUpDown
      Left = 73
      Top = 112
      Width = 15
      Height = 21
      Associate = EditCount49
      Max = 5000
      TabOrder = 17
    end
    object EditCount49: TEdit
      Left = 38
      Top = 112
      Width = 35
      Height = 21
      TabOrder = 18
      Text = '0'
      OnChange = EditCount49Change
    end
    object EditCount39: TEdit
      Left = 38
      Top = 88
      Width = 35
      Height = 21
      TabOrder = 19
      Text = '0'
      OnChange = EditCount39Change
    end
  end
  object EditHorizon: TEdit
    Left = 144
    Top = 24
    Width = 41
    Height = 21
    TabOrder = 2
    Text = '1'#160'000'
    OnChange = EditHorizonChange
  end
  object UpDownHorizon: TUpDown
    Left = 185
    Top = 24
    Width = 15
    Height = 21
    Associate = EditHorizon
    Max = 10000
    Increment = 10
    Position = 1000
    TabOrder = 3
  end
  object UpDownHeight: TUpDown
    Left = 185
    Top = 48
    Width = 15
    Height = 21
    Associate = EditHeight
    Min = -1000
    Max = 1000
    Position = 400
    TabOrder = 4
  end
  object UpDownSpeedFactor: TUpDown
    Left = 185
    Top = 72
    Width = 15
    Height = 21
    Associate = EditSpeedFactor
    Max = 1000
    Position = 500
    TabOrder = 5
  end
  object EditHeight: TEdit
    Left = 144
    Top = 48
    Width = 41
    Height = 21
    TabOrder = 6
    Text = '400'
    OnChange = EditHeightChange
  end
  object EditSpeedFactor: TEdit
    Left = 144
    Top = 72
    Width = 41
    Height = 21
    TabOrder = 7
    Text = '500'
    OnChange = EditSpeedFactorChange
  end
  object TrackBarFogDensity: TTrackBar
    Left = 72
    Top = 96
    Width = 129
    Height = 17
    Max = 100
    ParentShowHint = False
    ShowHint = True
    TabOrder = 8
    ThumbLength = 10
    TickStyle = tsNone
    OnChange = TrackBarFogDensityChange
  end
  object CheckBoxVisible: TCheckBox
    Left = 24
    Top = 120
    Width = 57
    Height = 17
    Caption = 'Visible'
    TabOrder = 9
    OnClick = CheckBoxVisibleClick
  end
  object CheckBoxActive: TCheckBox
    Left = 104
    Top = 120
    Width = 57
    Height = 17
    Caption = 'Active'
    TabOrder = 10
    OnClick = CheckBoxActiveClick
  end
  object ButtonSave: TButton
    Left = 0
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 11
    OnClick = ButtonSaveClick
  end
  object ButtonOpen: TButton
    Left = 0
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 12
    OnClick = ButtonOpenClick
  end
  object ButtonSaveAs: TButton
    Left = 0
    Top = 48
    Width = 75
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 13
    OnClick = ButtonSaveAsClick
  end
  object ButtonCloudsCollectionEdit: TButton
    Left = 624
    Top = 2
    Width = 113
    Height = 65
    Caption = 'CloudsCollectionEdit'
    TabOrder = 14
    OnClick = ButtonCloudsCollectionEditClick
  end
  object ButtonMaterialLibraryEditor: TButton
    Left = 624
    Top = 72
    Width = 113
    Height = 65
    Caption = 'MaterialLibraryEditor'
    TabOrder = 15
    OnClick = ButtonMaterialLibraryEditorClick
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 48
  end
end

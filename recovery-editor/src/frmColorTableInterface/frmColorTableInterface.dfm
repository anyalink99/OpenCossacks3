object ColorTableInterfaceForm: TColorTableInterfaceForm
  Left = 380
  Top = 259
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'ColorTableInterface'
  ClientHeight = 347
  ClientWidth = 394
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object R: TLabel
    Left = 12
    Top = 56
    Width = 8
    Height = 13
    Caption = 'R'
  end
  object G: TLabel
    Left = 12
    Top = 80
    Width = 8
    Height = 13
    Caption = 'G'
  end
  object B: TLabel
    Left = 12
    Top = 104
    Width = 7
    Height = 13
    Caption = 'B'
  end
  object LabelA: TLabel
    Left = 12
    Top = 128
    Width = 7
    Height = 13
    Caption = 'A'
  end
  object LabelFogStart: TLabel
    Left = 0
    Top = 152
    Width = 40
    Height = 13
    Caption = 'FogStart'
  end
  object LabelFogEnd: TLabel
    Left = 0
    Top = 176
    Width = 37
    Height = 13
    Caption = 'FogEnd'
  end
  object SpeedButtonStayOnTop: TSpeedButton
    Left = 371
    Top = 0
    Width = 17
    Height = 17
    Hint = 'Stay on top'
    AllowAllUp = True
    GroupIndex = 1
    Caption = '#'
    ParentShowHint = False
    ShowHint = True
    OnClick = SpeedButtonStayOnTopClick
  end
  object LabelFogMode: TLabel
    Left = 0
    Top = 200
    Width = 45
    Height = 13
    Caption = 'FogMode'
  end
  object LabelHFogStart: TLabel
    Left = 0
    Top = 224
    Width = 48
    Height = 13
    Caption = 'HFogStart'
  end
  object LabelHFogMode: TLabel
    Left = 0
    Top = 248
    Width = 53
    Height = 13
    Caption = 'HFogMode'
  end
  object LabelFogDepthFactor: TLabel
    Left = 51
    Top = 267
    Width = 77
    Height = 13
    Caption = 'FogDepthFactor'
  end
  object LabelCurrentTable: TLabel
    Left = 128
    Top = 288
    Width = 87
    Height = 13
    Caption = 'LabelCurrentTable'
  end
  object LabelFogExpDepthFactor: TLabel
    Left = 16
    Top = 304
    Width = 36
    Height = 13
    Caption = 'FogExp'
  end
  object ButtonGlobalTime: TButton
    Left = 264
    Top = 0
    Width = 105
    Height = 17
    Caption = 'GlobalTime'
    TabOrder = 0
    OnClick = ButtonGlobalTimeClick
  end
  object EditR: TEdit
    Left = 28
    Top = 56
    Width = 49
    Height = 21
    ReadOnly = True
    TabOrder = 1
    Text = '0'
    OnChange = EditRChange
  end
  object EditG: TEdit
    Left = 28
    Top = 80
    Width = 49
    Height = 21
    ReadOnly = True
    TabOrder = 2
    Text = '0'
    OnChange = EditRChange
  end
  object EditB: TEdit
    Left = 28
    Top = 104
    Width = 49
    Height = 21
    ReadOnly = True
    TabOrder = 3
    Text = '0'
    OnChange = EditRChange
  end
  object UpDownR: TUpDown
    Left = 77
    Top = 56
    Width = 15
    Height = 21
    Associate = EditR
    Max = 255
    TabOrder = 4
  end
  object UpDownG: TUpDown
    Left = 77
    Top = 80
    Width = 15
    Height = 21
    Associate = EditG
    Max = 255
    TabOrder = 5
  end
  object UpDownB: TUpDown
    Left = 77
    Top = 104
    Width = 15
    Height = 21
    Associate = EditB
    Max = 255
    TabOrder = 6
  end
  object ButtonSaveCurrent: TButton
    Left = 8
    Top = 5
    Width = 121
    Height = 20
    Caption = 'Save Selected Months'
    TabOrder = 7
    OnClick = ButtonSaveCurrentClick
  end
  object ButtonSaveAll: TButton
    Left = 8
    Top = 30
    Width = 121
    Height = 19
    Caption = 'Save All Months'
    TabOrder = 8
    OnClick = ButtonSaveAllClick
  end
  object ButtonColorCustom: TButton
    Left = 96
    Top = 80
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 9
    OnClick = ButtonColorCustomClick
  end
  object ListBoxMonth: TListBox
    Left = 128
    Top = 8
    Width = 73
    Height = 177
    ItemHeight = 13
    Items.Strings = (
      'January '
      'February '
      'March '
      'April '
      'May '
      'June '
      'July '
      'August '
      'September '
      'October '
      'November '
      'December')
    MultiSelect = True
    TabOrder = 10
    OnClick = ListBoxMonthClick
  end
  object ListBoxHour: TListBox
    Left = 208
    Top = 8
    Width = 49
    Height = 281
    ItemHeight = 13
    Items.Strings = (
      '0'
      '1'
      '2'
      '3'
      '4'
      '5'
      '6'
      '7'
      '8'
      '9'
      '10'
      '11'
      '12'
      '13'
      '14'
      '15'
      '16'
      '17'
      '18'
      '19'
      '20'
      '21'
      '22'
      '23')
    MultiSelect = True
    TabOrder = 11
    OnClick = ListBoxHourClick
  end
  object ListBoxType: TListBox
    Left = 264
    Top = 24
    Width = 121
    Height = 225
    ItemHeight = 13
    Items.Strings = (
      'SkyDomeHorizon'
      'SkyDomeTop'
      'Fog'
      'Ambient'
      'CloudFogColor'
      'CloudColor'
      'LSAmbient'
      'LSDiffuse'
      'LSSpecular'
      'MoonAmbient'
      'MoonDiffuse'
      'MoonSpecular'
      'ShadowBlendingDiffuse'
      'FogBack'
      'CloudFogBackColor')
    MultiSelect = True
    TabOrder = 12
    OnClick = ListBoxTypeClick
  end
  object ButtonApply: TButton
    Left = 264
    Top = 272
    Width = 121
    Height = 17
    Caption = 'Apply'
    TabOrder = 13
    OnClick = ButtonApplyClick
  end
  object EditA: TEdit
    Left = 28
    Top = 128
    Width = 48
    Height = 21
    TabOrder = 14
    Text = '0'
    OnChange = EditRChange
  end
  object UpDownA: TUpDown
    Left = 76
    Top = 128
    Width = 15
    Height = 21
    Associate = EditA
    Max = 255
    TabOrder = 15
  end
  object EditFogStart: TEdit
    Left = 53
    Top = 152
    Width = 53
    Height = 21
    ReadOnly = True
    TabOrder = 16
    Text = '0'
    OnChange = EditRChange
  end
  object UpDownFogStart: TUpDown
    Left = 106
    Top = 152
    Width = 15
    Height = 21
    Associate = EditFogStart
    Max = 500
    TabOrder = 17
  end
  object EditFogEnd: TEdit
    Left = 53
    Top = 176
    Width = 53
    Height = 21
    ReadOnly = True
    TabOrder = 18
    Text = '0'
    OnChange = EditRChange
  end
  object UpDownFogEnd: TUpDown
    Left = 106
    Top = 176
    Width = 15
    Height = 21
    Associate = EditFogEnd
    Max = 500
    TabOrder = 19
  end
  object CheckBoxAutoUpdate: TCheckBox
    Left = 8
    Top = 328
    Width = 81
    Height = 17
    Caption = 'AutoUpdate'
    TabOrder = 20
  end
  object ComboBoxFogMode: TComboBox
    Left = 53
    Top = 200
    Width = 72
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 21
    Text = 'fmLinear'
    OnChange = EditRChange
    Items.Strings = (
      'fmLinear'
      'fmExp'
      'fmExp2')
  end
  object EditHFogStart: TEdit
    Left = 53
    Top = 224
    Width = 53
    Height = 21
    ReadOnly = True
    TabOrder = 22
    Text = '0'
    OnChange = EditRChange
  end
  object UpDownHFogStart: TUpDown
    Left = 106
    Top = 224
    Width = 15
    Height = 21
    Associate = EditHFogStart
    Max = 500
    TabOrder = 23
  end
  object ComboBoxHFogMode: TComboBox
    Left = 53
    Top = 248
    Width = 71
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 24
    Text = 'fmLinear'
    OnChange = EditRChange
    Items.Strings = (
      'fmLinear'
      'fmExp'
      'fmExp2')
  end
  object ButtonViewTable: TButton
    Left = 264
    Top = 248
    Width = 121
    Height = 17
    Caption = 'Table ...'
    TabOrder = 25
    OnClick = ButtonViewTableClick
  end
  object ComboBoxCopyFromMonth: TComboBox
    Left = 128
    Top = 186
    Width = 73
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 26
    Text = 'January '
    Items.Strings = (
      'January '
      'February '
      'March '
      'April '
      'May '
      'June '
      'July '
      'August '
      'September '
      'October '
      'November '
      'December')
  end
  object ButtonCopyFromMonth: TButton
    Left = 128
    Top = 208
    Width = 75
    Height = 81
    Caption = 'Copy selected  items and hours to selected months/table from :'
    TabOrder = 27
    WordWrap = True
    OnClick = ButtonCopyFromMonthClick
  end
  object ComboBoxTables: TComboBox
    Left = 128
    Top = 304
    Width = 97
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 28
    OnChange = ComboBoxTablesChange
  end
  object EditFogDepthFactor: TEdit
    Left = 54
    Top = 280
    Width = 67
    Height = 21
    TabOrder = 29
    OnChange = EditRChange
  end
  object ButtonAddTable: TButton
    Left = 232
    Top = 296
    Width = 41
    Height = 17
    Caption = 'Add'
    TabOrder = 30
    OnClick = ButtonAddTableClick
  end
  object ButtonDeleteTable: TButton
    Left = 232
    Top = 312
    Width = 41
    Height = 17
    Caption = 'Delete'
    TabOrder = 31
    OnClick = ButtonDeleteTableClick
  end
  object ButtonEditTable: TButton
    Left = 232
    Top = 328
    Width = 41
    Height = 17
    Caption = 'Edit'
    TabOrder = 32
    OnClick = ButtonEditTableClick
  end
  object ButtonSaveFull: TButton
    Left = 288
    Top = 328
    Width = 97
    Height = 17
    Caption = 'Save All Data'
    TabOrder = 33
    OnClick = ButtonSaveFullClick
  end
  object ButtonSaveCurrentTable: TButton
    Left = 288
    Top = 311
    Width = 97
    Height = 17
    Caption = 'Save Current Table'
    TabOrder = 34
    OnClick = ButtonSaveCurrentTableClick
  end
  object ButtonCurrentLightToTable: TButton
    Left = 128
    Top = 328
    Width = 97
    Height = 17
    Caption = 'Curr. light to table ...'
    TabOrder = 35
    OnClick = ButtonCurrentLightToTableClick
  end
  object ButtonGetSkyAmbToFog: TButton
    Left = 288
    Top = 294
    Width = 97
    Height = 17
    Caption = 'Sky amb. to fog'
    TabOrder = 36
    OnClick = ButtonGetSkyAmbToFogClick
  end
  object EditFogExpDepthFactor: TEdit
    Left = 54
    Top = 304
    Width = 67
    Height = 21
    TabOrder = 37
    OnChange = EditRChange
  end
  object ColorDialogAll: TColorDialog
    Left = 96
    Top = 56
  end
end

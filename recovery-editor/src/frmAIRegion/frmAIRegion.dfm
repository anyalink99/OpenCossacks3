object FormAIRegion: TFormAIRegion
  Left = 369
  Top = 317
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'FormAIRegion'
  ClientHeight = 296
  ClientWidth = 450
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelAIRegionList: TLabel
    Left = 8
    Top = 8
    Width = 66
    Height = 13
    Caption = 'AI Region List'
  end
  object LabelAIRegionName: TLabel
    Left = 145
    Top = 32
    Width = 65
    Height = 13
    Caption = 'Region Name'
  end
  object LabelAIRegionMinX: TLabel
    Left = 280
    Top = 50
    Width = 27
    Height = 13
    Caption = 'Min X'
  end
  object LabelAIRegionMinY: TLabel
    Left = 280
    Top = 76
    Width = 27
    Height = 13
    Caption = 'Min Y'
  end
  object LabelAIRegionMaxX: TLabel
    Left = 280
    Top = 101
    Width = 30
    Height = 13
    Caption = 'Max X'
  end
  object LabelAIRegionOnProgress: TLabel
    Left = 144
    Top = 105
    Width = 55
    Height = 13
    Caption = 'OnProgress'
  end
  object LabelAIRegionInterval: TLabel
    Left = 280
    Top = 149
    Width = 35
    Height = 13
    Caption = 'Interval'
  end
  object LabelAIRegionDeltaTime: TLabel
    Left = 280
    Top = 172
    Width = 51
    Height = 13
    Caption = 'Delta Time'
  end
  object LabelAIRegionMaxY: TLabel
    Left = 280
    Top = 126
    Width = 30
    Height = 13
    Caption = 'Max Y'
  end
  object LabelAIRegionScanPlayerName: TLabel
    Left = 280
    Top = 196
    Width = 54
    Height = 13
    Caption = 'ScanPlayer'
  end
  object LabelAIRegionScanMode: TLabel
    Left = 280
    Top = 220
    Width = 52
    Height = 13
    Caption = 'ScanMode'
  end
  object LabelOnInclude: TLabel
    Left = 144
    Top = 144
    Width = 49
    Height = 13
    Caption = 'OnInclude'
  end
  object LabelOnDeclude: TLabel
    Left = 144
    Top = 184
    Width = 54
    Height = 13
    Caption = 'OnDeclude'
  end
  object SpeedButtonGetAreaFromTerrain: TSpeedButton
    Left = 284
    Top = 269
    Width = 161
    Height = 22
    Caption = 'Get Area From Terran'
    OnClick = SpeedButtonGetAreaFromTerrainClick
  end
  object LabelOnNotify: TLabel
    Left = 144
    Top = 229
    Width = 41
    Height = 13
    Caption = 'OnNotify'
  end
  object ListBoxAIRegionList: TListBox
    Left = 8
    Top = 24
    Width = 129
    Height = 241
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxAIRegionListClick
  end
  object EditAIRegionName: TEdit
    Left = 144
    Top = 50
    Width = 121
    Height = 21
    TabOrder = 1
    OnChange = EditAIRegionNameChange
  end
  object CheckBoxAIRegionEnabled: TCheckBox
    Left = 278
    Top = 8
    Width = 97
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Region Enabled'
    TabOrder = 2
    OnClick = CheckBoxAIRegionEnabledClick
  end
  object EditAIRegionMinX: TEdit
    Left = 344
    Top = 48
    Width = 97
    Height = 21
    TabOrder = 3
    OnChange = EditAIRegionMinXChange
  end
  object EditAIRegionMinY: TEdit
    Left = 344
    Top = 72
    Width = 97
    Height = 21
    TabOrder = 4
    OnChange = EditAIRegionMinYChange
  end
  object EditAIRegionMaxX: TEdit
    Left = 344
    Top = 96
    Width = 97
    Height = 21
    TabOrder = 5
    OnChange = EditAIRegionMaxXChange
  end
  object CheckBoxAIRegionScanObjects: TCheckBox
    Left = 278
    Top = 26
    Width = 97
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Scan Objects'
    TabOrder = 6
    OnClick = CheckBoxAIRegionScanObjectsClick
  end
  object EditAIRegionInterval: TEdit
    Left = 344
    Top = 145
    Width = 97
    Height = 21
    TabOrder = 7
    OnChange = EditAIRegionIntervalChange
  end
  object EditAIRegionDeltaTime: TEdit
    Left = 344
    Top = 169
    Width = 97
    Height = 21
    TabOrder = 8
    OnChange = EditAIRegionDeltaTimeChange
  end
  object EditAIRegionMaxY: TEdit
    Left = 344
    Top = 120
    Width = 97
    Height = 21
    TabOrder = 9
    OnChange = EditAIRegionMaxYChange
  end
  object ButtonAIRegionStateMachine: TButton
    Left = 144
    Top = 74
    Width = 121
    Height = 25
    Caption = 'State Machine'
    TabOrder = 10
    OnClick = ButtonAIRegionStateMachineClick
  end
  object ComboBoxAIRegionStateOnProgress: TComboBox
    Left = 144
    Top = 121
    Width = 121
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    TabOrder = 11
    OnChange = ComboBoxAIRegionStateOnProgressChange
  end
  object ButtonAIRegionAdd: TButton
    Left = 8
    Top = 272
    Width = 57
    Height = 22
    Caption = 'Add'
    TabOrder = 12
    OnClick = ButtonAIRegionAddClick
  end
  object ButtonAIRegionRemove: TButton
    Left = 80
    Top = 272
    Width = 57
    Height = 22
    Caption = 'Remove'
    TabOrder = 13
    OnClick = ButtonAIRegionRemoveClick
  end
  object CheckBoxAIRegionManagerEnable: TCheckBox
    Left = 144
    Top = 8
    Width = 97
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Manager Enable'
    TabOrder = 14
    OnClick = CheckBoxAIRegionManagerEnableClick
  end
  object EditAIRegionScanPlayerName: TEdit
    Left = 344
    Top = 192
    Width = 97
    Height = 21
    TabOrder = 15
    OnChange = EditAIRegionScanPlayerNameChange
  end
  object ComboBoxAIRegionScanMode: TComboBox
    Left = 344
    Top = 216
    Width = 97
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 16
    OnChange = ComboBoxAIRegionScanModeChange
    Items.Strings = (
      'airsmGameObjects'
      'airsmGroups')
  end
  object ComboBoxAIRegionStateOnInclude: TComboBox
    Left = 144
    Top = 161
    Width = 121
    Height = 21
    ItemHeight = 13
    TabOrder = 17
    OnChange = ComboBoxAIRegionStateOnIncludeChange
  end
  object ComboBoxAIRegionStateOnDeclude: TComboBox
    Left = 144
    Top = 201
    Width = 121
    Height = 21
    ItemHeight = 13
    TabOrder = 18
    OnChange = ComboBoxAIRegionStateOnDecludeChange
  end
  object EditOnNotify: TEdit
    Left = 144
    Top = 245
    Width = 121
    Height = 21
    TabOrder = 19
    OnChange = EditOnNotifyChange
  end
  object ButtonSave: TButton
    Left = 144
    Top = 272
    Width = 57
    Height = 17
    Caption = 'Save...'
    TabOrder = 20
    OnClick = ButtonSaveClick
  end
  object ButtonLoad: TButton
    Left = 208
    Top = 272
    Width = 57
    Height = 17
    Caption = 'Load ...'
    TabOrder = 21
    OnClick = ButtonLoadClick
  end
  object CheckBoxAIRegionExecuteAsFunc: TCheckBox
    Left = 278
    Top = 248
    Width = 97
    Height = 17
    Alignment = taLeftJustify
    Caption = 'ExecuteAsFunc'
    TabOrder = 22
    OnClick = CheckBoxAIRegionExecuteAsFuncClick
  end
end

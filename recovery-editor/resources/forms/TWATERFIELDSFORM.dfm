object WaterFieldsForm: TWaterFieldsForm
  Left = 607
  Top = 338
  BorderStyle = bsToolWindow
  Caption = 'WaterFieldsForm'
  ClientHeight = 297
  ClientWidth = 312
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
  object LabelWaterFieldList: TLabel
    Left = 8
    Top = 8
    Width = 73
    Height = 13
    Caption = 'Water Field List'
  end
  object LabelWaterFieldHeight: TLabel
    Left = 144
    Top = 50
    Width = 31
    Height = 13
    Caption = 'Height'
  end
  object LabelWaterFieldWidth: TLabel
    Left = 144
    Top = 76
    Width = 28
    Height = 13
    Caption = 'Width'
  end
  object SpeedButtonGetAreaFromTerrain: TSpeedButton
    Left = 148
    Top = 272
    Width = 161
    Height = 22
    Caption = 'Get Area From Terran'
    OnClick = SpeedButtonGetAreaFromTerrainClick
  end
  object LabelWaterFieldName: TLabel
    Left = 144
    Top = 26
    Width = 28
    Height = 13
    Caption = 'Name'
  end
  object LabelWaterFieldPosition: TLabel
    Left = 144
    Top = 128
    Width = 37
    Height = 13
    Caption = 'Position'
  end
  object LabelOffsetY: TLabel
    Left = 144
    Top = 100
    Width = 35
    Height = 13
    Caption = 'OffsetY'
  end
  object ListBoxWaterFieldList: TListBox
    Left = 8
    Top = 24
    Width = 129
    Height = 241
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxWaterFieldListClick
  end
  object EditWaterFieldHeight: TEdit
    Left = 208
    Top = 48
    Width = 97
    Height = 21
    TabOrder = 1
    OnChange = EditWaterFieldHeightChange
  end
  object EditWaterFieldWidth: TEdit
    Left = 208
    Top = 72
    Width = 97
    Height = 21
    TabOrder = 2
    OnChange = EditWaterFieldWidthChange
  end
  object ButtonWaterFieldAdd: TButton
    Left = 8
    Top = 272
    Width = 57
    Height = 22
    Caption = 'Add'
    TabOrder = 3
    OnClick = ButtonWaterFieldAddClick
  end
  object ButtonWaterFieldRemove: TButton
    Left = 80
    Top = 272
    Width = 57
    Height = 22
    Caption = 'Remove'
    TabOrder = 4
    OnClick = ButtonWaterFieldRemoveClick
  end
  object EditWaterFieldName: TEdit
    Left = 207
    Top = 24
    Width = 97
    Height = 21
    TabOrder = 5
    OnChange = EditWaterFieldNameChange
  end
  object ButtonWaterFieldPosition: TButton
    Left = 288
    Top = 144
    Width = 17
    Height = 20
    Caption = '...'
    TabOrder = 6
    OnClick = ButtonWaterFieldPositionClick
  end
  object EditWaterFieldPosition: TEdit
    Left = 144
    Top = 144
    Width = 145
    Height = 21
    ReadOnly = True
    TabOrder = 7
    Text = '0'
  end
  object EditOffsetY: TEdit
    Left = 207
    Top = 96
    Width = 97
    Height = 21
    TabOrder = 8
    OnChange = EditOffsetYChange
  end
end

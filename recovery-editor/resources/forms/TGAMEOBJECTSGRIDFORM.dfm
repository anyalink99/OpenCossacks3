object GameObjectsGridForm: TGameObjectsGridForm
  Left = 206
  Top = 180
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GameObjectsGrid'
  ClientHeight = 356
  ClientWidth = 939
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
  object Width: TLabel
    Left = 808
    Top = 40
    Width = 28
    Height = 13
    Caption = 'Width'
  end
  object LabelHeight: TLabel
    Left = 880
    Top = 40
    Width = 31
    Height = 13
    Caption = 'Height'
  end
  object LabelPhisicalWidth: TLabel
    Left = 792
    Top = 88
    Width = 64
    Height = 13
    Caption = 'PhisicalWidth'
  end
  object LabelPhisicalHeight: TLabel
    Left = 864
    Top = 88
    Width = 67
    Height = 13
    Caption = 'PhisicalHeight'
  end
  object LabelUsedTopRowIndex: TLabel
    Left = 784
    Top = 232
    Width = 92
    Height = 13
    Caption = 'UsedTopRowIndex'
  end
  object LabelUsedBottomRowIndex: TLabel
    Left = 784
    Top = 248
    Width = 106
    Height = 13
    Caption = 'UsedBottomRowIndex'
  end
  object LabelUsedLeftColIndex: TLabel
    Left = 784
    Top = 264
    Width = 84
    Height = 13
    Caption = 'UsedLeftColIndex'
  end
  object LabelUsedRightColIndex: TLabel
    Left = 784
    Top = 280
    Width = 117
    Height = 13
    Caption = 'LabelUsedRightColIndex'
  end
  object LabelUsedTopRowIndexRes: TLabel
    Left = 912
    Top = 232
    Width = 137
    Height = 13
    Caption = 'LabelUsedTopRowIndexRes'
  end
  object LabelUsedBottomRowIndexRes: TLabel
    Left = 912
    Top = 248
    Width = 151
    Height = 13
    Caption = 'LabelUsedBottomRowIndexRes'
  end
  object LabelUsedLeftColIndexRes: TLabel
    Left = 912
    Top = 264
    Width = 129
    Height = 13
    Caption = 'LabelUsedLeftColIndexRes'
  end
  object LabelUsedRightColIndexRes: TLabel
    Left = 912
    Top = 280
    Width = 136
    Height = 13
    Caption = 'LabelUsedRightColIndexRes'
  end
  object StringGridGameObjects: TStringGrid
    Left = 0
    Top = 0
    Width = 777
    Height = 353
    DefaultColWidth = 50
    DefaultRowHeight = 15
    FixedCols = 0
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
    TabOrder = 0
  end
  object ButtonRebuild: TButton
    Left = 816
    Top = 136
    Width = 89
    Height = 25
    Caption = 'Rebuild'
    TabOrder = 1
    OnClick = ButtonRebuildClick
  end
  object ComboBoxGameObjectsGrid: TComboBox
    Left = 824
    Top = 8
    Width = 73
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    TabOrder = 2
    OnChange = ComboBoxGameObjectsGridChange
    Items.Strings = (
      'gfNone'
      'gfWedge'
      'gfLine'
      'gfChess'
      'gfStatic')
  end
  object EditWidth: TEdit
    Left = 800
    Top = 56
    Width = 33
    Height = 21
    TabOrder = 3
    Text = '1'
  end
  object UpDownWidth: TUpDown
    Left = 833
    Top = 56
    Width = 15
    Height = 21
    Associate = EditWidth
    Min = 1
    Position = 1
    TabOrder = 4
    OnClick = UpDownWidthClick
  end
  object EditHeight: TEdit
    Left = 872
    Top = 56
    Width = 33
    Height = 21
    TabOrder = 5
    Text = '1'
  end
  object UpDownHeight: TUpDown
    Left = 905
    Top = 56
    Width = 15
    Height = 21
    Associate = EditHeight
    Min = 1
    Position = 1
    TabOrder = 6
    OnClick = UpDownHeightClick
  end
  object EditPhisicalWidth: TEdit
    Left = 800
    Top = 104
    Width = 33
    Height = 21
    TabOrder = 7
    Text = '1'
  end
  object UpDownPhisicalWidth: TUpDown
    Left = 833
    Top = 104
    Width = 15
    Height = 21
    Associate = EditPhisicalWidth
    Min = 1
    Position = 1
    TabOrder = 8
    OnClick = UpDownPhisicalWidthClick
  end
  object EditPhisicalHeight: TEdit
    Left = 872
    Top = 104
    Width = 33
    Height = 21
    TabOrder = 9
    Text = '1'
  end
  object UpDownPhisicalHeight: TUpDown
    Left = 905
    Top = 104
    Width = 15
    Height = 21
    Associate = EditPhisicalHeight
    Min = 1
    Position = 1
    TabOrder = 10
    OnClick = UpDownPhisicalHeightClick
  end
  object ButtonTrim: TButton
    Left = 816
    Top = 168
    Width = 89
    Height = 25
    Caption = 'Trim'
    TabOrder = 11
    OnClick = ButtonTrimClick
  end
  object ButtonHeightReflect: TButton
    Left = 832
    Top = 296
    Width = 75
    Height = 25
    Caption = 'HeightReflect'
    TabOrder = 12
    OnClick = ButtonHeightReflectClick
  end
  object ButtonWidthReflect: TButton
    Left = 832
    Top = 328
    Width = 75
    Height = 25
    Caption = 'WidthReflect'
    TabOrder = 13
    OnClick = ButtonWidthReflectClick
  end
  object ButtonDefragmantation: TButton
    Left = 816
    Top = 200
    Width = 89
    Height = 25
    Caption = 'Defragmantation'
    TabOrder = 14
    OnClick = ButtonDefragmantationClick
  end
end

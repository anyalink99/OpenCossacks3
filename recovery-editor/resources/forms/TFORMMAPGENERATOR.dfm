object FormMapGenerator: TFormMapGenerator
  Left = 126
  Top = 53
  Width = 504
  Height = 338
  Caption = 'FormMapGenerator'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ButtonGenerateHeights: TButton
    Left = 88
    Top = 240
    Width = 113
    Height = 33
    Caption = 'Generate Heights'
    TabOrder = 0
    OnClick = ButtonGenerateHeightsClick
  end
  object StringGridWorld: TStringGrid
    Left = 40
    Top = 16
    Width = 209
    Height = 209
    DefaultColWidth = 40
    DefaultRowHeight = 40
    FixedCols = 0
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
    TabOrder = 1
    OnSelectCell = StringGridWorldSelectCell
  end
  object GroupBoxZones: TGroupBox
    Left = 408
    Top = 24
    Width = 73
    Height = 129
    Caption = 'Zones'
    TabOrder = 2
    object RadioButtonNone: TRadioButton
      Left = 8
      Top = 24
      Width = 57
      Height = 17
      Caption = 'None'
      Checked = True
      TabOrder = 0
      TabStop = True
      OnMouseUp = RadioButtonNoneMouseUp
    end
    object RadioButtonSlope: TRadioButton
      Left = 8
      Top = 40
      Width = 57
      Height = 17
      Caption = 'Slope'
      TabOrder = 1
      OnMouseUp = RadioButtonSlopeMouseUp
    end
    object RadioButtonPlateau: TRadioButton
      Left = 8
      Top = 56
      Width = 57
      Height = 17
      Caption = 'Plateau'
      TabOrder = 2
      OnMouseUp = RadioButtonPlateauMouseUp
    end
    object RadioButtonForest: TRadioButton
      Left = 8
      Top = 72
      Width = 57
      Height = 17
      Caption = 'Forest'
      TabOrder = 3
      OnMouseUp = RadioButtonForestMouseUp
    end
    object RadioButtonGrove: TRadioButton
      Left = 8
      Top = 88
      Width = 57
      Height = 17
      Caption = 'Grove'
      TabOrder = 4
      OnMouseUp = RadioButtonGroveMouseUp
    end
    object RadioButtonShrubs: TRadioButton
      Left = 8
      Top = 104
      Width = 57
      Height = 17
      Caption = 'Shrubs'
      TabOrder = 5
      OnMouseUp = RadioButtonShrubsMouseUp
    end
  end
  object GroupBoxResolution: TGroupBox
    Left = 264
    Top = 24
    Width = 121
    Height = 81
    Caption = 'Resolution'
    TabOrder = 3
    object LabelWidth: TLabel
      Left = 12
      Top = 32
      Width = 28
      Height = 13
      Caption = 'Width'
    end
    object LabelHeight: TLabel
      Left = 12
      Top = 52
      Width = 31
      Height = 13
      Caption = 'Height'
    end
    object EditWidth: TEdit
      Left = 64
      Top = 24
      Width = 25
      Height = 21
      TabOrder = 0
      Text = '5'
      OnChange = EditWidthChange
    end
    object UpDownWidth: TUpDown
      Left = 89
      Top = 24
      Width = 16
      Height = 21
      Associate = EditWidth
      Min = 1
      Max = 30
      Position = 5
      TabOrder = 1
    end
    object UpDownHeight: TUpDown
      Left = 89
      Top = 48
      Width = 17
      Height = 21
      Associate = EditHeight
      Min = 1
      Max = 30
      Position = 5
      TabOrder = 2
    end
    object EditHeight: TEdit
      Left = 64
      Top = 48
      Width = 25
      Height = 21
      TabOrder = 3
      Text = '5'
      OnChange = EditHeightChange
    end
  end
  object GroupBoxMountains: TGroupBox
    Left = 264
    Top = 128
    Width = 129
    Height = 113
    Caption = 'Mountains'
    TabOrder = 4
    object RadioButtonFlat: TRadioButton
      Left = 8
      Top = 32
      Width = 49
      Height = 17
      Caption = 'Flat'
      Checked = True
      TabOrder = 0
      TabStop = True
    end
    object RadioButtonMounds: TRadioButton
      Left = 8
      Top = 56
      Width = 57
      Height = 17
      Caption = 'Mounds'
      TabOrder = 1
    end
    object RadioButtonHills: TRadioButton
      Left = 8
      Top = 80
      Width = 41
      Height = 17
      Caption = 'Hills'
      TabOrder = 2
    end
    object RadioButtonM1: TRadioButton
      Left = 80
      Top = 32
      Width = 33
      Height = 17
      Caption = 'M1'
      TabOrder = 3
    end
    object RadioButtonM2: TRadioButton
      Left = 80
      Top = 56
      Width = 41
      Height = 17
      Caption = 'M2'
      TabOrder = 4
    end
    object RadioButtonM3: TRadioButton
      Left = 80
      Top = 80
      Width = 41
      Height = 17
      Caption = 'M3'
      TabOrder = 5
    end
  end
end

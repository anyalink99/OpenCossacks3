object FormTerrainBorders: TFormTerrainBorders
  Left = 458
  Top = 222
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsToolWindow
  Caption = 'TerrainBorders'
  ClientHeight = 156
  ClientWidth = 320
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
  object LabelWidth: TLabel
    Left = 144
    Top = 8
    Width = 28
    Height = 13
    Caption = 'Width'
  end
  object LabelStep: TLabel
    Left = 144
    Top = 32
    Width = 22
    Height = 13
    Caption = 'Step'
  end
  object LabelMin: TLabel
    Left = 144
    Top = 64
    Width = 17
    Height = 13
    Caption = 'Min'
  end
  object LabelMax: TLabel
    Left = 144
    Top = 88
    Width = 20
    Height = 13
    Caption = 'Max'
  end
  object ButtonMT: TButton
    Left = 34
    Top = 10
    Width = 75
    Height = 25
    Caption = 'MT'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    OnClick = ButtonMTClick
    OnMouseMove = ButtonMTMouseMove
  end
  object ButtonMB: TButton
    Left = 34
    Top = 109
    Width = 75
    Height = 25
    Caption = 'MB'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    OnClick = ButtonMBClick
    OnMouseMove = ButtonMTMouseMove
  end
  object ButtonLM: TButton
    Left = 10
    Top = 34
    Width = 25
    Height = 75
    Caption = 'LM'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    OnClick = ButtonLMClick
    OnMouseMove = ButtonMTMouseMove
  end
  object ButtonRM: TButton
    Left = 109
    Top = 34
    Width = 25
    Height = 75
    Caption = 'RM'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnClick = ButtonRMClick
    OnMouseMove = ButtonMTMouseMove
  end
  object ButtonRB: TButton
    Left = 109
    Top = 109
    Width = 25
    Height = 25
    Caption = 'RB'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 4
    OnClick = ButtonRBClick
    OnMouseMove = ButtonMTMouseMove
  end
  object ButtonLT: TButton
    Left = 10
    Top = 10
    Width = 25
    Height = 25
    Caption = 'LT'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 5
    OnClick = ButtonLTClick
    OnMouseMove = ButtonMTMouseMove
  end
  object ButtonRT: TButton
    Left = 109
    Top = 10
    Width = 25
    Height = 25
    Caption = 'RT'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 6
    OnClick = ButtonRTClick
    OnMouseMove = ButtonMTMouseMove
  end
  object ButtonLB: TButton
    Left = 10
    Top = 109
    Width = 25
    Height = 25
    Caption = 'LB'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 7
    OnClick = ButtonLBClick
    OnMouseMove = ButtonMTMouseMove
  end
  object EditWidth: TEdit
    Left = 192
    Top = 8
    Width = 121
    Height = 21
    TabOrder = 8
    OnEnter = EditWidthEnter
  end
  object EditStep: TEdit
    Left = 192
    Top = 32
    Width = 121
    Height = 21
    TabOrder = 9
    OnEnter = EditStepEnter
  end
  object ButtonApply: TButton
    Left = 272
    Top = 112
    Width = 43
    Height = 17
    Caption = 'Apply'
    TabOrder = 10
    OnClick = ButtonApplyClick
  end
  object ButtonSmooth: TButton
    Left = 224
    Top = 112
    Width = 43
    Height = 17
    Caption = 'Smooth'
    TabOrder = 11
    OnClick = ButtonSmoothClick
  end
  object EditMin: TEdit
    Left = 192
    Top = 64
    Width = 57
    Height = 21
    TabOrder = 12
    Text = '-2'
  end
  object EditMax: TEdit
    Left = 192
    Top = 88
    Width = 57
    Height = 21
    TabOrder = 13
    Text = '2'
  end
  object CheckBoxDL: TCheckBox
    Left = 8
    Top = 136
    Width = 81
    Height = 17
    Caption = 'DL Enabled'
    TabOrder = 14
    OnClick = CheckBoxDLClick
  end
  object EditPX: TEdit
    Left = 256
    Top = 64
    Width = 57
    Height = 21
    TabOrder = 15
    OnChange = EditPXChange
  end
  object EditPY: TEdit
    Left = 256
    Top = 88
    Width = 57
    Height = 21
    TabOrder = 16
    OnChange = EditPYChange
  end
  object CheckBoxEnabled: TCheckBox
    Left = 88
    Top = 136
    Width = 65
    Height = 17
    Caption = 'Enabled'
    TabOrder = 17
    OnClick = CheckBoxEnabledClick
  end
  object CheckBoxVisible: TCheckBox
    Left = 160
    Top = 136
    Width = 57
    Height = 17
    Caption = 'Visible'
    TabOrder = 18
    OnClick = CheckBoxVisibleClick
  end
  object CheckBoxExport: TCheckBox
    Left = 48
    Top = 48
    Width = 49
    Height = 17
    Caption = 'Export'
    TabOrder = 19
  end
  object CheckBoxTiles: TCheckBox
    Left = 48
    Top = 72
    Width = 49
    Height = 17
    Caption = 'Tiles'
    TabOrder = 20
  end
  object ButtonNormalizeHeightData: TButton
    Left = 224
    Top = 136
    Width = 89
    Height = 17
    Caption = 'Normalize Height'
    TabOrder = 21
    OnClick = ButtonNormalizeHeightDataClick
  end
  object ButtonScaleHMToMinMax: TButton
    Left = 136
    Top = 112
    Width = 81
    Height = 17
    Caption = 'ScaleToMinMax'
    TabOrder = 22
    OnClick = ButtonScaleHMToMinMaxClick
  end
end

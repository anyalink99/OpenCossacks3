object MoonForm: TMoonForm
  Left = 447
  Top = 129
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Moon'
  ClientHeight = 133
  ClientWidth = 345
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
  object LabelSize: TLabel
    Left = 104
    Top = 8
    Width = 20
    Height = 13
    Caption = 'Size'
  end
  object LabelSeed: TLabel
    Left = 104
    Top = 32
    Width = 25
    Height = 13
    Caption = 'Seed'
  end
  object LabelNumSecs: TLabel
    Left = 80
    Top = 56
    Width = 46
    Height = 13
    Caption = 'NumSecs'
  end
  object LabelImgGlow: TLabel
    Left = 88
    Top = 88
    Width = 41
    Height = 13
    Caption = 'ImgGlow'
  end
  object LabelImgRays: TLabel
    Left = 88
    Top = 112
    Width = 41
    Height = 13
    Caption = 'ImgRays'
  end
  object LabelImgRing: TLabel
    Left = 192
    Top = 89
    Width = 39
    Height = 13
    Caption = 'ImgRing'
  end
  object LabelImgSecondaries: TLabel
    Left = 160
    Top = 113
    Width = 76
    Height = 13
    Caption = 'ImgSecondaries'
  end
  object LabelZOffset: TLabel
    Left = 263
    Top = 87
    Width = 35
    Height = 13
    Caption = 'ZOffset'
  end
  object LabelAngle: TLabel
    Left = 263
    Top = 111
    Width = 27
    Height = 13
    Caption = 'Angle'
  end
  object ButtonOpen: TButton
    Left = 0
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 0
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 0
    Top = 32
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 1
    OnClick = ButtonSaveClick
  end
  object ButtonSaveAs: TButton
    Left = 0
    Top = 56
    Width = 75
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 2
    OnClick = ButtonSaveAsClick
  end
  object EditSize: TEdit
    Left = 136
    Top = 8
    Width = 41
    Height = 21
    TabOrder = 3
    Text = '0'
    OnChange = EditSizeChange
  end
  object UpDownSize: TUpDown
    Left = 177
    Top = 8
    Width = 15
    Height = 21
    Associate = EditSize
    Max = 1000
    TabOrder = 4
  end
  object EditSeed: TEdit
    Left = 136
    Top = 32
    Width = 41
    Height = 21
    TabOrder = 5
    Text = '0'
    OnChange = EditSeedChange
  end
  object UpDownSeed: TUpDown
    Left = 177
    Top = 32
    Width = 15
    Height = 21
    Associate = EditSeed
    Max = 400
    TabOrder = 6
  end
  object UpDownNumSecs: TUpDown
    Left = 177
    Top = 56
    Width = 15
    Height = 21
    Associate = EditNumSecs
    TabOrder = 7
  end
  object EditNumSecs: TEdit
    Left = 136
    Top = 56
    Width = 41
    Height = 21
    TabOrder = 8
    Text = '0'
    OnChange = EditNumSecsChange
  end
  object CheckBoxAutoZTest: TCheckBox
    Left = 0
    Top = 88
    Width = 73
    Height = 17
    Caption = 'AutoZTest'
    TabOrder = 9
    OnClick = CheckBoxAutoZTestClick
  end
  object CheckBoxVisible: TCheckBox
    Left = 0
    Top = 104
    Width = 73
    Height = 17
    Caption = 'Visible'
    TabOrder = 10
    OnClick = CheckBoxVisibleClick
  end
  object CheckBox1: TCheckBox
    Left = 272
    Top = 16
    Width = 73
    Height = 17
    Caption = 'AutoZTest'
    TabOrder = 11
  end
  object CheckBoxActive: TCheckBox
    Left = 272
    Top = 64
    Width = 73
    Height = 17
    Caption = 'Active'
    TabOrder = 12
  end
  object GroupBoxMoonTime: TGroupBox
    Left = 208
    Top = 0
    Width = 137
    Height = 81
    Caption = 'MoonTime'
    TabOrder = 13
    object LabelSunriseHour: TLabel
      Left = 8
      Top = 24
      Width = 58
      Height = 13
      Caption = 'SunriseHour'
    end
    object LabelDawnHour: TLabel
      Left = 16
      Top = 48
      Width = 51
      Height = 13
      Caption = 'DawnHour'
    end
    object EditSunriseHour: TEdit
      Left = 72
      Top = 24
      Width = 41
      Height = 21
      TabOrder = 0
      Text = '0'
      OnChange = EditSunriseHourChange
    end
    object UpDownSunriseHour: TUpDown
      Left = 113
      Top = 24
      Width = 15
      Height = 21
      Associate = EditSunriseHour
      Max = 23
      TabOrder = 1
    end
    object UpDownDawnHour: TUpDown
      Left = 113
      Top = 48
      Width = 15
      Height = 21
      Associate = EditDawnHour
      Max = 23
      TabOrder = 2
    end
    object EditDawnHour: TEdit
      Left = 72
      Top = 48
      Width = 41
      Height = 21
      TabOrder = 3
      Text = '0'
      OnChange = EditDawnHourChange
    end
  end
  object ButtonImgRing: TButton
    Left = 240
    Top = 89
    Width = 17
    Height = 19
    Caption = '...'
    TabOrder = 14
    OnClick = ButtonImgRingClick
  end
  object ButtonImgSecondaries: TButton
    Left = 240
    Top = 115
    Width = 17
    Height = 17
    Caption = '...'
    TabOrder = 15
    OnClick = ButtonImgSecondariesClick
  end
  object ButtonImgGlow: TButton
    Left = 136
    Top = 90
    Width = 17
    Height = 17
    Caption = '...'
    TabOrder = 16
    OnClick = ButtonImgGlowClick
  end
  object ButtonImgRays: TButton
    Left = 136
    Top = 114
    Width = 17
    Height = 17
    Caption = '...'
    TabOrder = 17
    OnClick = ButtonImgRaysClick
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 136
    Width = 321
    Height = 22
    ActivePage = TabSheetImgGlow
    Style = tsButtons
    TabOrder = 18
    OnChanging = PageControl1Changing
    object TabSheetImgGlow: TTabSheet
      Caption = 'ImgGlow'
    end
    object TabSheetImgRays: TTabSheet
      Caption = 'ImgRays'
      ImageIndex = 1
    end
    object TabSheetImgRing: TTabSheet
      Caption = 'ImgRing'
      ImageIndex = 2
    end
    object TabSheetImgSecondaries: TTabSheet
      Caption = 'TabSheetImgSecondaries'
      ImageIndex = 3
    end
  end
  object EditZOffset: TEdit
    Left = 302
    Top = 87
    Width = 41
    Height = 21
    TabOrder = 19
    OnChange = EditZOffsetChange
  end
  object EditAngle: TEdit
    Left = 303
    Top = 111
    Width = 27
    Height = 21
    TabOrder = 20
    Text = '0'
    OnChange = EditAngleChange
  end
  object UpDownAngle: TUpDown
    Left = 330
    Top = 111
    Width = 15
    Height = 21
    Associate = EditAngle
    Max = 89
    TabOrder = 21
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 8
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 56
  end
end

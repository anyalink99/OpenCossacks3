object SkyDomeForm: TSkyDomeForm
  Left = 486
  Top = 542
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'SkyDomeForm'
  ClientHeight = 173
  ClientWidth = 419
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
  object CheckBoxVisible: TCheckBox
    Left = 8
    Top = 80
    Width = 57
    Height = 17
    Caption = 'Visible'
    TabOrder = 0
    OnClick = CheckBoxVisibleClick
  end
  object CheckBoxActive: TCheckBox
    Left = 8
    Top = 96
    Width = 57
    Height = 17
    Caption = 'Active'
    TabOrder = 1
    OnClick = CheckBoxActiveClick
  end
  object ButtonOpen: TButton
    Left = 0
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 2
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 0
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 3
    OnClick = ButtonSaveClick
  end
  object ButtonSaveAs: TButton
    Left = 0
    Top = 48
    Width = 75
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 4
    OnClick = ButtonSaveAsClick
  end
  object GroupBoxUpSkyDomeBand: TGroupBox
    Left = 80
    Top = 2
    Width = 129
    Height = 167
    Caption = 'UpSkyDomeBand'
    TabOrder = 5
    object LabelStartAngleUp: TLabel
      Left = 16
      Top = 16
      Width = 49
      Height = 13
      Caption = 'StartAngle'
    end
    object LabelStopAngleUp: TLabel
      Left = 16
      Top = 40
      Width = 49
      Height = 13
      Caption = 'StopAngle'
    end
    object LabelSlicesUp: TLabel
      Left = 40
      Top = 64
      Width = 28
      Height = 13
      Caption = 'Slices'
    end
    object LabelStacksUp: TLabel
      Left = 32
      Top = 88
      Width = 33
      Height = 13
      Caption = 'Stacks'
    end
    object LabelStartAngleUVUp: TLabel
      Left = 8
      Top = 112
      Width = 64
      Height = 13
      Caption = 'StartAngleUV'
    end
    object LabelStopAngleUVUp: TLabel
      Left = 8
      Top = 136
      Width = 64
      Height = 13
      Caption = 'StopAngleUV'
    end
    object EditStartAngleUp: TEdit
      Left = 72
      Top = 16
      Width = 49
      Height = 21
      TabOrder = 0
      OnChange = EditStartAngleUpChange
    end
    object EditStopAngleUp: TEdit
      Left = 72
      Top = 40
      Width = 49
      Height = 21
      TabOrder = 1
      OnChange = EditStopAngleUpChange
    end
    object EditSlicesUp: TEdit
      Left = 72
      Top = 64
      Width = 49
      Height = 21
      TabOrder = 2
      OnChange = EditSlicesUpChange
    end
    object EditStacksUp: TEdit
      Left = 72
      Top = 88
      Width = 49
      Height = 21
      TabOrder = 3
      OnChange = EditStacksUpChange
    end
    object EditStartAngleUVUp: TEdit
      Left = 72
      Top = 112
      Width = 49
      Height = 21
      TabOrder = 4
      OnChange = EditStartAngleUVUpChange
    end
    object EditStopAngleUVUp: TEdit
      Left = 72
      Top = 136
      Width = 49
      Height = 21
      TabOrder = 5
      OnChange = EditStopAngleUVUpChange
    end
  end
  object GroupBoxDownSkyDomeBand: TGroupBox
    Left = 216
    Top = 2
    Width = 129
    Height = 167
    Caption = 'DownSkyDomeBand'
    TabOrder = 6
    object LabelStartAngleDown: TLabel
      Left = 16
      Top = 16
      Width = 49
      Height = 13
      Caption = 'StartAngle'
    end
    object LabelStopAngleDown: TLabel
      Left = 16
      Top = 40
      Width = 49
      Height = 13
      Caption = 'StopAngle'
    end
    object LabelSlicesDown: TLabel
      Left = 40
      Top = 64
      Width = 28
      Height = 13
      Caption = 'Slices'
    end
    object LabelStacksDown: TLabel
      Left = 32
      Top = 88
      Width = 33
      Height = 13
      Caption = 'Stacks'
    end
    object LabelStartAngleUVDown: TLabel
      Left = 8
      Top = 112
      Width = 64
      Height = 13
      Caption = 'StartAngleUV'
    end
    object LabelStopAngleUVDown: TLabel
      Left = 8
      Top = 136
      Width = 64
      Height = 13
      Caption = 'StopAngleUV'
    end
    object EditStartAngleDown: TEdit
      Left = 72
      Top = 16
      Width = 49
      Height = 21
      TabOrder = 0
      OnChange = EditStartAngleDownChange
    end
    object EditStopAngleDown: TEdit
      Left = 72
      Top = 40
      Width = 49
      Height = 21
      TabOrder = 1
      OnChange = EditStopAngleDownChange
    end
    object EditSlicesDown: TEdit
      Left = 72
      Top = 64
      Width = 49
      Height = 21
      TabOrder = 2
      OnChange = EditSlicesDownChange
    end
    object EditStacksDown: TEdit
      Left = 72
      Top = 88
      Width = 49
      Height = 21
      TabOrder = 3
      OnChange = EditStacksDownChange
    end
    object EditStartAngleUVDown: TEdit
      Left = 72
      Top = 112
      Width = 49
      Height = 21
      TabOrder = 4
      OnChange = EditStartAngleUVDownChange
    end
    object EditStopAngleUVDown: TEdit
      Left = 72
      Top = 136
      Width = 49
      Height = 21
      TabOrder = 5
      OnChange = EditStopAngleUVDownChange
    end
  end
  object ButtonStars: TButton
    Left = 352
    Top = 8
    Width = 65
    Height = 25
    Caption = 'Stars'
    TabOrder = 7
    OnClick = ButtonStarsClick
  end
  object ButtonMaterialLibrary: TButton
    Left = 352
    Top = 40
    Width = 67
    Height = 25
    Caption = 'MatLib'
    TabOrder = 8
    OnClick = ButtonMaterialLibraryClick
  end
  object ComboBoxLibMaterial: TComboBox
    Left = 352
    Top = 72
    Width = 65
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 9
    OnChange = ComboBoxLibMaterialChange
  end
  object EditScaleFactor: TEdit
    Left = 352
    Top = 96
    Width = 65
    Height = 21
    ReadOnly = True
    TabOrder = 10
    OnDblClick = EditScaleFactorDblClick
  end
  object ComboBoxCamInvarianceMode: TComboBox
    Left = 352
    Top = 120
    Width = 65
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 11
    OnChange = ComboBoxCamInvarianceModeChange
    Items.Strings = (
      'cimNone'
      'cimPosition'
      'cimOrientation')
  end
  object EditFocalLength: TEdit
    Left = 352
    Top = 144
    Width = 65
    Height = 21
    TabOrder = 12
    OnChange = EditFocalLengthChange
  end
  object EditSceneScaleX: TEdit
    Left = 8
    Top = 120
    Width = 65
    Height = 21
    TabOrder = 13
    OnChange = EditSceneScaleXChange
  end
  object EditSceneScaleY: TEdit
    Left = 8
    Top = 144
    Width = 65
    Height = 21
    TabOrder = 14
    OnChange = EditSceneScaleYChange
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

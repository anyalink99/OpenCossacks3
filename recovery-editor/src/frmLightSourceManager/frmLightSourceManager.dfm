object LightSourceManagerForm: TLightSourceManagerForm
  Left = 524
  Top = 344
  Width = 646
  Height = 310
  Caption = 'LightSourceManager'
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
  object LabelLightStyle: TLabel
    Left = 408
    Top = 0
    Width = 46
    Height = 13
    Caption = 'LightStyle'
  end
  object LabelConstAttenuation: TLabel
    Left = 408
    Top = 40
    Width = 81
    Height = 13
    Caption = 'ConstAttenuation'
  end
  object LabelQuadraticAttenuation: TLabel
    Left = 408
    Top = 80
    Width = 100
    Height = 13
    Caption = 'QuadraticAttenuation'
  end
  object LabelSpotCutOff: TLabel
    Left = 408
    Top = 120
    Width = 52
    Height = 13
    Caption = 'SpotCutOff'
  end
  object LabelSpotExponent: TLabel
    Left = 408
    Top = 160
    Width = 67
    Height = 13
    Caption = 'SpotExponent'
  end
  object ButtonOpen: TButton
    Left = 8
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 0
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 8
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 1
    OnClick = ButtonSaveClick
  end
  object ButtonSaveAs: TButton
    Left = 8
    Top = 48
    Width = 75
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 2
    OnClick = ButtonSaveAsClick
  end
  object ListBoxLights: TListBox
    Left = 0
    Top = 144
    Width = 89
    Height = 113
    ItemHeight = 13
    Items.Strings = (
      '0'
      '1'
      '2'
      '3'
      '4'
      '5'
      '6'
      '7')
    TabOrder = 3
    OnClick = ListBoxLightsClick
  end
  object ComboBoxLightStyle: TComboBox
    Left = 408
    Top = 16
    Width = 105
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    TabOrder = 4
    OnChange = ComboBoxLightStyleChange
    Items.Strings = (
      'lsSpot'
      'lsOmni'
      'lsParallel')
  end
  object GroupBoxAmbient: TGroupBox
    Left = 96
    Top = 0
    Width = 305
    Height = 49
    Caption = 'Ambient'
    TabOrder = 5
    object LabelRAmbient: TLabel
      Left = 8
      Top = 16
      Width = 8
      Height = 13
      Caption = 'R'
    end
    object LabelGAmbient: TLabel
      Left = 80
      Top = 16
      Width = 8
      Height = 13
      Caption = 'G'
    end
    object LabelBAmbient: TLabel
      Left = 160
      Top = 16
      Width = 7
      Height = 13
      Caption = 'B'
    end
    object LabelAAmbient: TLabel
      Left = 240
      Top = 16
      Width = 7
      Height = 13
      Caption = 'A'
    end
    object EditRAmbient: TEdit
      Left = 16
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 0
      Text = '0'
      OnChange = EditRAmbientChange
    end
    object UpDownRAmbient: TUpDown
      Left = 49
      Top = 16
      Width = 15
      Height = 21
      Associate = EditRAmbient
      Max = 255
      TabOrder = 1
    end
    object EditGAmbient: TEdit
      Left = 88
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 2
      Text = '0'
      OnChange = EditGAmbientChange
    end
    object UpDownGAmbient: TUpDown
      Left = 121
      Top = 16
      Width = 15
      Height = 21
      Associate = EditGAmbient
      Max = 255
      TabOrder = 3
    end
    object EditBAmbient: TEdit
      Left = 168
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 4
      Text = '0'
      OnChange = EditBAmbientChange
    end
    object UpDownBAmbient: TUpDown
      Left = 201
      Top = 16
      Width = 15
      Height = 21
      Associate = EditBAmbient
      Max = 255
      TabOrder = 5
    end
    object EditAAmbient: TEdit
      Left = 248
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 6
      Text = '0'
      OnChange = EditAAmbientChange
    end
    object UpDownAAmbient: TUpDown
      Left = 281
      Top = 16
      Width = 15
      Height = 21
      Associate = EditAAmbient
      Max = 255
      TabOrder = 7
    end
  end
  object GroupBoxDiffuse: TGroupBox
    Left = 96
    Top = 52
    Width = 305
    Height = 49
    Caption = 'Diffuse'
    TabOrder = 6
    object LabelRDiffuse: TLabel
      Left = 8
      Top = 16
      Width = 8
      Height = 13
      Caption = 'R'
    end
    object LabelGDiffuse: TLabel
      Left = 80
      Top = 16
      Width = 8
      Height = 13
      Caption = 'G'
    end
    object LabelBDiffuse: TLabel
      Left = 160
      Top = 16
      Width = 7
      Height = 13
      Caption = 'B'
    end
    object LabelADiffuse: TLabel
      Left = 240
      Top = 16
      Width = 7
      Height = 13
      Caption = 'A'
    end
    object EditRDiffuse: TEdit
      Left = 16
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 0
      Text = '0'
      OnChange = EditRDiffuseChange
    end
    object UpDownRDiffuse: TUpDown
      Left = 49
      Top = 16
      Width = 15
      Height = 21
      Associate = EditRDiffuse
      Max = 255
      TabOrder = 1
    end
    object EditGDiffuse: TEdit
      Left = 88
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 2
      Text = '0'
      OnChange = EditGDiffuseChange
    end
    object UpDownGDiffuse: TUpDown
      Left = 121
      Top = 16
      Width = 15
      Height = 21
      Associate = EditGDiffuse
      Max = 255
      TabOrder = 3
    end
    object EditBDiffuse: TEdit
      Left = 168
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 4
      Text = '0'
      OnChange = EditBDiffuseChange
    end
    object UpDownBDiffuse: TUpDown
      Left = 201
      Top = 16
      Width = 15
      Height = 21
      Associate = EditBDiffuse
      Max = 255
      TabOrder = 5
    end
    object EditADiffuse: TEdit
      Left = 248
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 6
      Text = '0'
      OnChange = EditADiffuseChange
    end
    object UpDownADiffuse: TUpDown
      Left = 281
      Top = 16
      Width = 15
      Height = 21
      Associate = EditADiffuse
      Max = 255
      TabOrder = 7
    end
  end
  object GroupBoxSpecular: TGroupBox
    Left = 96
    Top = 104
    Width = 305
    Height = 49
    Caption = 'Specular'
    TabOrder = 7
    object LabelRSpecular: TLabel
      Left = 8
      Top = 16
      Width = 8
      Height = 13
      Caption = 'R'
    end
    object LabelGSpecular: TLabel
      Left = 80
      Top = 16
      Width = 8
      Height = 13
      Caption = 'G'
    end
    object LabelBSpecular: TLabel
      Left = 160
      Top = 16
      Width = 7
      Height = 13
      Caption = 'B'
    end
    object LabelASpecular: TLabel
      Left = 240
      Top = 16
      Width = 7
      Height = 13
      Caption = 'A'
    end
    object EditRSpecular: TEdit
      Left = 16
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 0
      Text = '0'
      OnChange = EditRSpecularChange
    end
    object UpDownRSpecular: TUpDown
      Left = 49
      Top = 16
      Width = 15
      Height = 21
      Associate = EditRSpecular
      Max = 255
      TabOrder = 1
    end
    object EditGSpecular: TEdit
      Left = 88
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 2
      Text = '0'
      OnChange = EditGSpecularChange
    end
    object UpDownGSpecular: TUpDown
      Left = 121
      Top = 16
      Width = 15
      Height = 21
      Associate = EditGSpecular
      Max = 255
      TabOrder = 3
    end
    object EditBSpecular: TEdit
      Left = 168
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 4
      Text = '0'
      OnChange = EditBSpecularChange
    end
    object UpDownBSpecular: TUpDown
      Left = 201
      Top = 16
      Width = 15
      Height = 21
      Associate = EditBSpecular
      Max = 255
      TabOrder = 5
    end
    object EditASpecular: TEdit
      Left = 248
      Top = 16
      Width = 33
      Height = 21
      TabOrder = 6
      Text = '0'
      OnChange = EditASpecularChange
    end
    object UpDownASpecular: TUpDown
      Left = 281
      Top = 16
      Width = 15
      Height = 21
      Associate = EditASpecular
      Max = 255
      TabOrder = 7
    end
  end
  object CheckBoxShining: TCheckBox
    Left = 408
    Top = 200
    Width = 65
    Height = 17
    Caption = 'Shining'
    TabOrder = 8
    OnClick = CheckBoxShiningClick
  end
  object GroupBoxPosition: TGroupBox
    Left = 96
    Top = 168
    Width = 305
    Height = 49
    Caption = 'Position'
    TabOrder = 9
    object LabelPositionX: TLabel
      Left = 6
      Top = 16
      Width = 7
      Height = 13
      Caption = 'X'
    end
    object LabelPositionY: TLabel
      Left = 78
      Top = 16
      Width = 7
      Height = 13
      Caption = 'Y'
    end
    object LabelPositionZ: TLabel
      Left = 151
      Top = 16
      Width = 7
      Height = 13
      Caption = 'Z'
    end
    object LabelPositionW: TLabel
      Left = 227
      Top = 16
      Width = 11
      Height = 13
      Caption = 'W'
    end
    object EditPositionX: TEdit
      Left = 14
      Top = 16
      Width = 57
      Height = 21
      TabOrder = 0
      OnChange = EditPositionXChange
    end
    object EditPositionY: TEdit
      Left = 86
      Top = 16
      Width = 57
      Height = 21
      TabOrder = 1
      OnChange = EditPositionYChange
    end
    object EditPositionZ: TEdit
      Left = 162
      Top = 16
      Width = 57
      Height = 21
      TabOrder = 2
      OnChange = EditPositionZChange
    end
    object EditPositionW: TEdit
      Left = 241
      Top = 16
      Width = 59
      Height = 21
      TabOrder = 3
      OnChange = EditPositionWChange
    end
  end
  object GroupBoxDirection: TGroupBox
    Left = 96
    Top = 224
    Width = 305
    Height = 49
    Caption = 'SpotDirection'
    TabOrder = 10
    object LabelSpotDirectionX: TLabel
      Left = 6
      Top = 16
      Width = 7
      Height = 13
      Caption = 'X'
    end
    object LabelSpotDirectionY: TLabel
      Left = 78
      Top = 16
      Width = 7
      Height = 13
      Caption = 'Y'
    end
    object LabelSpotDirectionZ: TLabel
      Left = 151
      Top = 16
      Width = 7
      Height = 13
      Caption = 'Z'
    end
    object LabelSpotDirectionW: TLabel
      Left = 227
      Top = 16
      Width = 11
      Height = 13
      Caption = 'W'
    end
    object EditSpotDirectionX: TEdit
      Left = 14
      Top = 16
      Width = 57
      Height = 21
      TabOrder = 0
      OnChange = EditSpotDirectionXChange
    end
    object EditSpotDirectionY: TEdit
      Left = 86
      Top = 16
      Width = 57
      Height = 21
      TabOrder = 1
      OnChange = EditSpotDirectionYChange
    end
    object EditSpotDirectionZ: TEdit
      Left = 162
      Top = 16
      Width = 57
      Height = 21
      TabOrder = 2
      OnChange = EditSpotDirectionZChange
    end
    object EditSpotDirectionW: TEdit
      Left = 241
      Top = 16
      Width = 59
      Height = 21
      TabOrder = 3
      OnChange = EditSpotDirectionWChange
    end
  end
  object EditConstAttenuation: TEdit
    Left = 408
    Top = 56
    Width = 105
    Height = 21
    TabOrder = 11
    OnChange = EditConstAttenuationChange
  end
  object EditQuadraticAttenuation: TEdit
    Left = 408
    Top = 96
    Width = 105
    Height = 21
    TabOrder = 12
    OnChange = EditQuadraticAttenuationChange
  end
  object EditSpotCutOff: TEdit
    Left = 408
    Top = 136
    Width = 105
    Height = 21
    TabOrder = 13
    OnChange = EditSpotCutOffChange
  end
  object EditSpotExponent: TEdit
    Left = 408
    Top = 176
    Width = 105
    Height = 21
    TabOrder = 14
    OnChange = EditSpotExponentChange
  end
  object ButtonAdd: TButton
    Left = 8
    Top = 88
    Width = 75
    Height = 25
    Caption = 'Add'
    TabOrder = 15
    OnClick = ButtonAddClick
  end
  object ButtonDelete: TButton
    Left = 8
    Top = 112
    Width = 75
    Height = 25
    Caption = 'Delete'
    TabOrder = 16
    OnClick = ButtonDeleteClick
  end
  object CheckBoxAttached: TCheckBox
    Left = 8
    Top = 264
    Width = 81
    Height = 17
    Caption = 'Attached'
    TabOrder = 17
    OnClick = CheckBoxAttachedClick
  end
  object CheckBoxMainLight: TCheckBox
    Left = 408
    Top = 216
    Width = 73
    Height = 17
    Caption = 'MainLight'
    TabOrder = 18
    OnClick = CheckBoxMainLightClick
  end
  object CheckBoxShadowLight: TCheckBox
    Left = 408
    Top = 232
    Width = 97
    Height = 17
    Caption = 'ShadowLight'
    TabOrder = 19
    OnClick = CheckBoxShadowLightClick
  end
  object CheckBoxLensFlareLight: TCheckBox
    Left = 408
    Top = 248
    Width = 97
    Height = 17
    Caption = 'LensFlareLight'
    TabOrder = 20
    OnClick = CheckBoxLensFlareLightClick
  end
  object CheckBoxMoonLight: TCheckBox
    Left = 408
    Top = 264
    Width = 73
    Height = 17
    Caption = 'MoonLight'
    TabOrder = 21
    OnClick = CheckBoxMoonLightClick
  end
  object ButtonPositionCamera: TButton
    Left = 520
    Top = 32
    Width = 113
    Height = 25
    Caption = 'Position from camera'
    TabOrder = 22
    OnClick = ButtonPositionCameraClick
  end
  object ButtonPositionShadow: TButton
    Left = 520
    Top = 0
    Width = 113
    Height = 25
    Caption = 'Position from shadow'
    TabOrder = 23
    OnClick = ButtonPositionShadowClick
  end
  object ButtonPostionLensFlare: TButton
    Left = 520
    Top = 88
    Width = 113
    Height = 25
    Caption = 'Postion from lensflare'
    TabOrder = 24
    OnClick = ButtonPostionLensFlareClick
  end
  object ButtonPositionMoon: TButton
    Left = 520
    Top = 112
    Width = 113
    Height = 25
    Caption = 'Position from moon'
    TabOrder = 25
    OnClick = ButtonPositionMoonClick
  end
  object ButtonSpotDirectionCamera: TButton
    Left = 520
    Top = 56
    Width = 113
    Height = 25
    Caption = 'Spot dir. from camera'
    TabOrder = 26
    OnClick = ButtonSpotDirectionCameraClick
  end
  object OpenDialog: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
  end
  object SaveDialog: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 48
  end
end

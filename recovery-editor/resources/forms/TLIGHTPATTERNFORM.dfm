object LightPatternForm: TLightPatternForm
  Left = 233
  Top = 110
  BorderStyle = bsToolWindow
  Caption = 'Light Pattern'
  ClientHeight = 108
  ClientWidth = 230
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object LabelLightPattern: TLabel
    Left = 3
    Top = 11
    Width = 57
    Height = 13
    Caption = 'LightPattern'
  end
  object ComboBoxLightPattern: TComboBox
    Left = 64
    Top = 8
    Width = 161
    Height = 21
    ItemHeight = 13
    TabOrder = 0
    OnChange = ComboBoxLightPatternChange
  end
  object ButtonLoad: TButton
    Left = 64
    Top = 88
    Width = 49
    Height = 17
    Caption = 'Reload'
    TabOrder = 1
    OnClick = ButtonLoadClick
  end
  object ButtonAdd: TButton
    Left = 176
    Top = 88
    Width = 50
    Height = 17
    Caption = 'Add ...'
    TabOrder = 2
    OnClick = ButtonAddClick
  end
  object ButtonSetCurrToPattern: TButton
    Left = 64
    Top = 32
    Width = 161
    Height = 17
    Caption = 'Set current light to pattern ...'
    TabOrder = 3
    OnClick = ButtonSetCurrToPatternClick
  end
  object ButtonSave: TButton
    Left = 120
    Top = 88
    Width = 49
    Height = 17
    Caption = 'Save'
    TabOrder = 4
    OnClick = ButtonSaveClick
  end
  object CheckBoxBlend: TCheckBox
    Left = 64
    Top = 56
    Width = 57
    Height = 17
    Caption = 'Blend'
    TabOrder = 5
  end
  object EditBlendInterval: TEdit
    Left = 120
    Top = 56
    Width = 105
    Height = 21
    TabOrder = 6
  end
end

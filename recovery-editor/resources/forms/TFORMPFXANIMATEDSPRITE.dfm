object FormPFXAnimatedSprite: TFormPFXAnimatedSprite
  Left = 344
  Top = 139
  BorderStyle = bsSingle
  Caption = 'PFX AnimatedSprite'
  ClientHeight = 91
  ClientWidth = 143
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
  object LabelManagerName: TLabel
    Left = 0
    Top = 8
    Width = 79
    Height = 13
    Caption = 'ManagerName : '
  end
  object LabelSorting: TLabel
    Left = 8
    Top = 26
    Width = 36
    Height = 13
    Caption = 'Sorting:'
  end
  object LabelShaderID: TLabel
    Left = 8
    Top = 48
    Width = 37
    Height = 13
    Caption = 'Shader:'
  end
  object ButtonMaterialLibrary: TButton
    Left = 8
    Top = 72
    Width = 129
    Height = 17
    Caption = 'MaterialLibrary ...'
    TabOrder = 0
    OnClick = ButtonMaterialLibraryClick
  end
  object ComboBoxSorting: TComboBox
    Left = 48
    Top = 24
    Width = 89
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 1
    OnChange = ComboBoxSortingChange
    Items.Strings = (
      'assBackward'
      'assForward'
      'assMaterial')
  end
  object EditShaderID: TEdit
    Left = 48
    Top = 48
    Width = 89
    Height = 21
    TabOrder = 2
    OnChange = EditShaderIDChange
  end
end

object FormPFXSprite: TFormPFXSprite
  Left = 344
  Top = 139
  BorderStyle = bsSingle
  Caption = 'PFX Sprite'
  ClientHeight = 76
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
    Left = 8
    Top = 8
    Width = 79
    Height = 13
    Caption = 'ManagerName : '
  end
  object ButtonMaterialLibrary: TButton
    Left = 8
    Top = 56
    Width = 129
    Height = 17
    Caption = 'MaterialLibrary ...'
    TabOrder = 0
    OnClick = ButtonMaterialLibraryClick
  end
  object ComboBoxSorting: TComboBox
    Left = 8
    Top = 24
    Width = 129
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 1
    OnChange = ComboBoxSortingChange
    Items.Strings = (
      'ssBackward'
      'ssForward')
  end
end

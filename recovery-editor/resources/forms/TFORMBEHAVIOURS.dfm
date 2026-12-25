object FormBehaviours: TFormBehaviours
  Left = 344
  Top = 139
  BorderStyle = bsToolWindow
  Caption = 'Behaviours'
  ClientHeight = 204
  ClientWidth = 241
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
  object ListBoxBehaviours: TListBox
    Left = 8
    Top = 8
    Width = 225
    Height = 129
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxBehavioursClick
  end
  object ComboBoxBehaviours: TComboBox
    Left = 8
    Top = 176
    Width = 153
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 1
  end
  object ButtonEdit: TButton
    Left = 8
    Top = 144
    Width = 105
    Height = 25
    Caption = 'Edit...'
    TabOrder = 2
    OnClick = ButtonEditClick
  end
  object ButtonDelete: TButton
    Left = 128
    Top = 144
    Width = 105
    Height = 25
    Caption = 'Delete'
    TabOrder = 3
    OnClick = ButtonDeleteClick
  end
  object ButtonCreate: TButton
    Left = 160
    Top = 176
    Width = 73
    Height = 22
    Caption = 'Create...'
    TabOrder = 4
    OnClick = ButtonCreateClick
  end
end

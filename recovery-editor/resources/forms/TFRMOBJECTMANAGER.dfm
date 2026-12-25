object frmObjectManager: TfrmObjectManager
  Left = 737
  Top = 639
  BorderStyle = bsSingle
  Caption = 'frmObjectManager'
  ClientHeight = 299
  ClientWidth = 219
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelPlayers: TLabel
    Left = 0
    Top = 0
    Width = 34
    Height = 13
    Caption = 'Players'
  end
  object ComboBoxPlayers: TComboBox
    Left = 0
    Top = 16
    Width = 217
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 0
    OnChange = ComboBoxPlayersChange
  end
  object ListBoxGameObjects: TListBox
    Left = 0
    Top = 64
    Width = 217
    Height = 169
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 1
    OnClick = ListBoxGameObjectsClick
    OnDblClick = ListBoxGameObjectsDblClick
  end
  object ButtonRemove: TButton
    Left = 0
    Top = 272
    Width = 49
    Height = 25
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonRemoveClick
  end
  object ButtonProperty: TButton
    Left = 56
    Top = 240
    Width = 49
    Height = 25
    Caption = 'Property'
    TabOrder = 3
    OnClick = ButtonPropertyClick
  end
  object ButtonSelect: TButton
    Left = 0
    Top = 240
    Width = 49
    Height = 25
    Caption = 'Select'
    TabOrder = 4
    OnClick = ButtonSelectClick
  end
  object ButtonClear: TButton
    Left = 168
    Top = 272
    Width = 49
    Height = 25
    Caption = 'Clear'
    TabOrder = 5
    OnClick = ButtonClearClick
  end
  object ButtonActor: TButton
    Left = 112
    Top = 240
    Width = 49
    Height = 25
    Caption = 'Actor'
    TabOrder = 6
    OnClick = ButtonActorClick
  end
  object ButtonMaterial: TButton
    Left = 168
    Top = 240
    Width = 49
    Height = 25
    Caption = 'Material'
    TabOrder = 7
    OnClick = ButtonMaterialClick
  end
  object ButtonChildren: TButton
    Left = 56
    Top = 272
    Width = 49
    Height = 25
    Caption = 'Children'
    TabOrder = 8
    OnClick = ButtonChildrenClick
  end
  object ButtonShow: TButton
    Left = 112
    Top = 272
    Width = 49
    Height = 25
    Caption = 'Show'
    TabOrder = 9
    OnClick = ButtonShowClick
  end
  object ButtonMoveToPlayer: TButton
    Left = 0
    Top = 40
    Width = 57
    Height = 25
    Caption = 'Move to :'
    TabOrder = 10
    OnClick = ButtonMoveToPlayerClick
  end
  object ComboBoxToPlayer: TComboBox
    Left = 56
    Top = 40
    Width = 161
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 11
  end
end

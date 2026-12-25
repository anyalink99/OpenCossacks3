object FormMaterialLibraryInterfaceCollection: TFormMaterialLibraryInterfaceCollection
  Left = 483
  Top = 341
  BorderStyle = bsDialog
  Caption = 'MaterialLibraryInterfaceCollection'
  ClientHeight = 218
  ClientWidth = 339
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object LabelName: TLabel
    Left = 216
    Top = 8
    Width = 28
    Height = 13
    Caption = 'Name'
  end
  object LabelFileName: TLabel
    Left = 216
    Top = 56
    Width = 44
    Height = 13
    Caption = 'FileName'
  end
  object ListBoxMaterialLibraryInterface: TListBox
    Left = 0
    Top = 8
    Width = 209
    Height = 209
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxMaterialLibraryInterfaceClick
  end
  object ButtonOpen: TButton
    Left = 216
    Top = 200
    Width = 57
    Height = 17
    Caption = 'Open ...'
    TabOrder = 1
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 280
    Top = 200
    Width = 59
    Height = 17
    Caption = 'Save...'
    TabOrder = 2
    OnClick = ButtonSaveClick
  end
  object EditName: TEdit
    Left = 216
    Top = 24
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditNameChange
  end
  object EditFileName: TEdit
    Left = 216
    Top = 72
    Width = 121
    Height = 21
    TabOrder = 4
    OnChange = EditFileNameChange
  end
  object CheckBoxLoaded: TCheckBox
    Left = 216
    Top = 104
    Width = 97
    Height = 17
    Caption = 'Loaded'
    Enabled = False
    TabOrder = 5
  end
  object ButtonMaterialLibrary: TButton
    Left = 216
    Top = 128
    Width = 121
    Height = 25
    Caption = 'MaterialLibrary...'
    TabOrder = 6
    OnClick = ButtonMaterialLibraryClick
  end
  object ButtonAdd: TButton
    Left = 216
    Top = 160
    Width = 57
    Height = 17
    Caption = 'Add...'
    TabOrder = 7
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 280
    Top = 160
    Width = 57
    Height = 17
    Caption = 'Remove'
    TabOrder = 8
    OnClick = ButtonRemoveClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 8
    Top = 16
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 40
    Top = 16
  end
end

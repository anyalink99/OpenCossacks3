object FormDecalCollection: TFormDecalCollection
  Left = 660
  Top = 195
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Decal'
  ClientHeight = 160
  ClientWidth = 223
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuDecalCollection
  OldCreateOrder = False
  Visible = True
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object LabelDecalCollectionItems: TLabel
    Left = 18
    Top = 14
    Width = 105
    Height = 13
    Caption = 'Decal Collection Items'
  end
  object LabelDecalCollcetionMaterialLibraryInterface: TLabel
    Left = 8
    Top = 122
    Width = 116
    Height = 13
    Caption = 'Material Library Interface'
  end
  object ButtonDecalEdit: TButton
    Left = 150
    Top = 97
    Width = 60
    Height = 19
    Caption = 'Edit'
    TabOrder = 0
    OnClick = ButtonDecalEditClick
  end
  object ButtonDecalAdd: TButton
    Left = 150
    Top = 55
    Width = 59
    Height = 19
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonDecalAddClick
  end
  object ButtonDecalRemove: TButton
    Left = 150
    Top = 76
    Width = 59
    Height = 19
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonDecalRemoveClick
  end
  object ListBoxDecalCollection: TListBox
    Left = 8
    Top = 30
    Width = 137
    Height = 89
    ItemHeight = 13
    TabOrder = 3
    OnClick = ListBoxDecalCollectionClick
  end
  object ButtonDecalNameEdit: TButton
    Left = 150
    Top = 33
    Width = 59
    Height = 21
    Caption = 'Edit Name'
    TabOrder = 4
    OnClick = ButtonDecalNameEditClick
  end
  object ButtonDecalMaterialLibraryInterfaceEdit: TButton
    Left = 152
    Top = 137
    Width = 65
    Height = 19
    Caption = 'Edit Material'
    TabOrder = 5
    OnClick = ButtonDecalMaterialLibraryInterfaceEditClick
  end
  object EditDecalCollectionMaterialLibraryInterface: TEdit
    Left = 8
    Top = 136
    Width = 136
    Height = 21
    ReadOnly = True
    TabOrder = 6
    OnChange = EditDecalCollectionMaterialLibraryInterfaceChange
  end
  object MainMenuDecalCollection: TMainMenu
    Left = 104
    object DecalCollectionFile: TMenuItem
      Caption = 'File'
      object DecalCollectionOpen: TMenuItem
        Caption = 'Open'
        OnClick = DecalCollectionOpenClick
      end
      object DecalCollectionLoadMaterial: TMenuItem
        Caption = 'Load Material'
        OnClick = DecalCollectionLoadMaterialClick
      end
      object DecalCollectionSaveAs: TMenuItem
        Caption = 'Save as...'
        OnClick = DecalCollectionSaveAsClick
      end
    end
  end
  object OpenDialogDecalCollection: TOpenDialog
    Filter = 'Plain text files (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 128
  end
  object SaveDialogDecalCollection: TSaveDialog
    DefaultExt = 'cfg'
    Filter = 'CFG (*.cfg)|*.cfg'
    Options = [ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 192
  end
  object OpenDialogDecalCollectionLoadMaterial: TOpenDialog
    Filter = 'Plain text files (*.mat)|*.mat'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 160
  end
end

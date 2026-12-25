object FormOSWMaterialLibrary: TFormOSWMaterialLibrary
  Left = 376
  Top = 212
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'FormOSWMaterialLibrary'
  ClientHeight = 158
  ClientWidth = 429
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuFrmOSWMaterialLibrary
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object LabelFrmOSWMaterialLibraryMaterialName: TLabel
    Left = 184
    Top = 5
    Width = 68
    Height = 13
    Caption = 'Material Name'
  end
  object LabelFrmOSWMaterialLibraryMaterialShader: TLabel
    Left = 184
    Top = 32
    Width = 74
    Height = 13
    Caption = 'Material Shader'
  end
  object LabelFrmOSWMaterialLibraryMaterialTextureOffset: TLabel
    Left = 184
    Top = 56
    Width = 67
    Height = 13
    Caption = 'Texture Offset'
  end
  object LabelFrmOSWMaterialLibraryMaterialTextureScale: TLabel
    Left = 184
    Top = 80
    Width = 66
    Height = 13
    Caption = 'Texture Scale'
  end
  object LabelFrmOSWMaterialLibrarySecondaryTexture: TLabel
    Left = 184
    Top = 104
    Width = 87
    Height = 13
    Caption = 'SecondaryTexture'
  end
  object LabelFrmOSWMaterialLibraryMaterials: TLabel
    Left = 2
    Top = 0
    Width = 42
    Height = 13
    Caption = 'Materials'
  end
  object SpeedButtonFrmOSWMaterialLibraryTextureScale: TSpeedButton
    Left = 404
    Top = 72
    Width = 23
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonFrmOSWMaterialLibraryTextureScaleClick
  end
  object SpeedButtonFrmOSWMaterialLibraryTextureOffset: TSpeedButton
    Left = 404
    Top = 47
    Width = 23
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonFrmOSWMaterialLibraryTextureOffsetClick
  end
  object ButtonFrmOSWMaterialLibraryAdd: TButton
    Left = 128
    Top = 18
    Width = 49
    Height = 17
    Caption = 'Add'
    TabOrder = 0
    OnClick = ButtonFrmOSWMaterialLibraryAddClick
  end
  object ButtonFrmOSWMaterialLibraryRemove: TButton
    Left = 128
    Top = 42
    Width = 49
    Height = 17
    Caption = 'Remove'
    TabOrder = 1
    OnClick = ButtonFrmOSWMaterialLibraryRemoveClick
  end
  object ButtonFrmOSWMaterialLibraryEdit: TButton
    Left = 128
    Top = 66
    Width = 49
    Height = 17
    Caption = 'Edit'
    TabOrder = 2
    OnClick = ButtonFrmOSWMaterialLibraryEditClick
  end
  object ListBoxFrmOSWMaterialLibraryMaterials: TListBox
    Left = 0
    Top = 16
    Width = 121
    Height = 100
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 3
    OnClick = ListBoxFrmOSWMaterialLibraryMaterialsClick
  end
  object EditFrmOSWMaterialLibraryMaterialName: TEdit
    Left = 278
    Top = 2
    Width = 121
    Height = 21
    TabOrder = 4
    OnChange = EditFrmOSWMaterialLibraryMaterialNameChange
  end
  object EditFrmOSWMaterialLibraryMaterialShader: TEdit
    Left = 278
    Top = 26
    Width = 121
    Height = 21
    TabOrder = 5
    OnChange = EditFrmOSWMaterialLibraryMaterialShaderChange
  end
  object ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture: TComboBox
    Left = 277
    Top = 97
    Width = 124
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    TabOrder = 6
    OnChange = ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTextureChange
  end
  object EditFrmOSWMaterialLibraryMaterialTextureOffset: TEdit
    Left = 278
    Top = 50
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 7
    OnChange = EditFrmOSWMaterialLibraryMaterialTextureOffsetChange
  end
  object EditFrmOSWMaterialLibraryMaterialScale: TEdit
    Left = 277
    Top = 73
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 8
    OnChange = EditFrmOSWMaterialLibraryMaterialScaleChange
  end
  object ButtonReload: TButton
    Left = 128
    Top = 88
    Width = 49
    Height = 17
    Caption = 'Reload'
    TabOrder = 9
    OnClick = ButtonReloadClick
  end
  object ButtonAssign: TButton
    Left = 0
    Top = 112
    Width = 121
    Height = 25
    Caption = 'Ass. face prop. from'
    TabOrder = 10
    OnClick = ButtonAssignClick
  end
  object ComboBoxAssign: TComboBox
    Left = 0
    Top = 136
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 11
  end
  object ButtonReloadLib: TButton
    Left = 128
    Top = 128
    Width = 49
    Height = 25
    Caption = 'Rel. Lib'
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 12
    OnClick = ButtonReloadLibClick
  end
  object MainMenuFrmOSWMaterialLibrary: TMainMenu
    Top = 64
    object FrmOSWMaterialLibraryFile: TMenuItem
      Caption = 'File'
      object FrmOSWMaterialLibraryFileOpen: TMenuItem
        Caption = 'Open'
        OnClick = FrmOSWMaterialLibraryFileOpenClick
      end
      object FrmOSWMaterialLibraryFileSave: TMenuItem
        Caption = 'Save'
        OnClick = FrmOSWMaterialLibraryFileSaveClick
      end
      object FrmOSWMaterialLibraryFileSaveAs: TMenuItem
        Caption = 'Save as...'
        OnClick = FrmOSWMaterialLibraryFileSaveAsClick
      end
    end
    object FrmOSWMaterialLibrarySearch: TMenuItem
      Caption = 'Search'
      object FrmOSWMaterialLibrarySearchByMaterialName: TMenuItem
        Caption = 'Search by Name'
        OnClick = FrmOSWMaterialLibrarySearchByMaterialNameClick
      end
    end
    object TMenuItem
    end
  end
  object OpenDialogFrmOSWMaterialLibrary: TOpenDialog
    DefaultExt = 'mat'
    Filter = 'Plain text files (*.mat)|*.mat'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 24
    Top = 64
  end
  object SaveDialogFrmOSWMaterialLibrary: TSaveDialog
    DefaultExt = 'mat'
    Filter = 'Plain text files (*.mat)|*.mat'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 64
  end
end

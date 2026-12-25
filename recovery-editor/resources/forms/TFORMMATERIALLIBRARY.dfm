object FormMaterialLibrary: TFormMaterialLibrary
  Left = 411
  Top = 91
  Width = 465
  Height = 494
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSizeToolWin
  Caption = 'FormMaterialLibrary'
  Color = clBtnFace
  Constraints.MinHeight = 487
  Constraints.MinWidth = 444
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuFrmMaterialLibrary
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  DesignSize = (
    457
    448)
  PixelsPerInch = 96
  TextHeight = 13
  object LabelFrmMaterialLibraryMaterialName: TLabel
    Left = 213
    Top = 5
    Width = 68
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Material Name'
  end
  object LabelFrmMaterialLibraryMaterialShader: TLabel
    Left = 213
    Top = 32
    Width = 74
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Material Shader'
  end
  object LabelFrmMaterialLibraryMaterialTextureOffset: TLabel
    Left = 213
    Top = 120
    Width = 67
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Texture Offset'
  end
  object LabelFrmMaterialLibraryMaterialTextureScale: TLabel
    Left = 213
    Top = 144
    Width = 66
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Texture Scale'
  end
  object LabelFrmMaterialLibrarySecondaryTexture: TLabel
    Left = 213
    Top = 56
    Width = 87
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'SecondaryTexture'
  end
  object SpeedButtonFrmMaterialLibraryTextureScale: TSpeedButton
    Left = 433
    Top = 136
    Width = 23
    Height = 22
    Anchors = [akTop, akRight]
    Caption = '...'
    OnClick = SpeedButtonFrmMaterialLibraryTextureScaleClick
  end
  object SpeedButtonFrmMaterialLibraryTextureOffset: TSpeedButton
    Left = 433
    Top = 111
    Width = 23
    Height = 22
    Anchors = [akTop, akRight]
    Caption = '...'
    OnClick = SpeedButtonFrmMaterialLibraryTextureOffsetClick
  end
  object LabelTextureCalcWidth: TLabel
    Left = 213
    Top = 176
    Width = 85
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'TextureCalcWidth'
  end
  object LabelTextureCalcHeight: TLabel
    Left = 213
    Top = 199
    Width = 88
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'TextureCalcHeight'
  end
  object LabelTextureCalcX: TLabel
    Left = 213
    Top = 232
    Width = 67
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'TextureCalc X'
  end
  object LabelTextureCalcY: TLabel
    Left = 213
    Top = 255
    Width = 67
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'TextureCalc Y'
  end
  object LabelTextureCalcW: TLabel
    Left = 213
    Top = 288
    Width = 71
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'TextureCalc W'
  end
  object LabelTextureCalcH: TLabel
    Left = 213
    Top = 311
    Width = 68
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'TextureCalc H'
  end
  object LabelMaterialTextureLibName: TLabel
    Left = 213
    Top = 80
    Width = 53
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Lib Texture'
  end
  object ButtonFrmMaterialLibraryAdd: TButton
    Left = 213
    Top = 346
    Width = 87
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'Add'
    TabOrder = 0
    OnClick = ButtonFrmMaterialLibraryAddClick
  end
  object ButtonFrmMaterialLibraryRemove: TButton
    Left = 213
    Top = 370
    Width = 87
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'Remove'
    TabOrder = 1
    OnClick = ButtonFrmMaterialLibraryRemoveClick
  end
  object ButtonFrmMaterialLibraryEdit: TButton
    Left = 213
    Top = 394
    Width = 87
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'Edit'
    TabOrder = 2
    OnClick = ButtonFrmMaterialLibraryEditClick
  end
  object ListBoxFrmMaterialLibraryMaterials: TListBox
    Left = 2
    Top = 0
    Width = 201
    Height = 396
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 3
    OnClick = ListBoxFrmMaterialLibraryMaterialsClick
  end
  object EditFrmMaterialLibraryMaterialName: TEdit
    Left = 307
    Top = 2
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 4
    OnChange = EditFrmMaterialLibraryMaterialNameChange
  end
  object EditFrmMaterialLibraryMaterialShader: TEdit
    Left = 307
    Top = 26
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 5
    OnChange = EditFrmMaterialLibraryMaterialShaderChange
  end
  object ComboBoxFrmMaterialLibraryMaterialSecondaryTexture: TComboBox
    Left = 307
    Top = 49
    Width = 124
    Height = 22
    Style = csOwnerDrawFixed
    Anchors = [akTop, akRight]
    ItemHeight = 16
    TabOrder = 6
    OnChange = ComboBoxFrmMaterialLibraryMaterialSecondaryTextureChange
  end
  object EditFrmMaterialLibraryMaterialTextureOffset: TEdit
    Left = 307
    Top = 114
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    ReadOnly = True
    TabOrder = 7
    OnChange = EditFrmMaterialLibraryMaterialTextureOffsetChange
  end
  object EditFrmMaterialLibraryMaterialScale: TEdit
    Left = 307
    Top = 137
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    ReadOnly = True
    TabOrder = 8
    OnChange = EditFrmMaterialLibraryMaterialScaleChange
  end
  object ButtonReload: TButton
    Left = 213
    Top = 419
    Width = 87
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'Reload Library'
    TabOrder = 9
    OnClick = ButtonReloadClick
  end
  object ComboBoxAssign: TComboBox
    Left = 2
    Top = 422
    Width = 201
    Height = 21
    Style = csDropDownList
    Anchors = [akLeft, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 10
  end
  object ButtonAssign: TButton
    Left = 2
    Top = 399
    Width = 201
    Height = 21
    Anchors = [akLeft, akRight, akBottom]
    Caption = 'Assign face properties from'
    TabOrder = 11
    OnClick = ButtonAssignClick
  end
  object ButtonTextureLibrary: TButton
    Left = 349
    Top = 370
    Width = 102
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'TextureLibrary'
    TabOrder = 12
    OnClick = ButtonTextureLibraryClick
  end
  object EditTextureCalcWidth: TEdit
    Left = 307
    Top = 172
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 13
    Text = '256'
    OnChange = EditTextureCalcWidthChange
    OnKeyPress = EditTextureCalcWidthKeyPress
  end
  object EditTextureCalcHeight: TEdit
    Left = 307
    Top = 195
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 14
    Text = '256'
    OnChange = EditTextureCalcWidthChange
    OnKeyPress = EditTextureCalcWidthKeyPress
  end
  object EditTextureCalcX: TEdit
    Left = 307
    Top = 228
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 15
    Text = '0'
    OnChange = EditTextureCalcXChange
    OnKeyPress = EditTextureCalcWidthKeyPress
  end
  object EditTextureCalcY: TEdit
    Left = 307
    Top = 251
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 16
    Text = '0'
    OnChange = EditTextureCalcYChange
    OnKeyPress = EditTextureCalcWidthKeyPress
  end
  object EditTextureCalcW: TEdit
    Left = 307
    Top = 284
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 17
    Text = '256'
    OnChange = EditTextureCalcWChange
    OnKeyPress = EditTextureCalcWidthKeyPress
  end
  object EditTextureCalcH: TEdit
    Left = 307
    Top = 307
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 18
    Text = '256'
    OnChange = EditTextureCalcHChange
    OnKeyPress = EditTextureCalcWidthKeyPress
  end
  object EditMaterialLibTexture: TEdit
    Left = 307
    Top = 74
    Width = 121
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 19
    OnChange = EditMaterialLibTextureChange
  end
  object ButtonTextureCalc: TButton
    Left = 349
    Top = 346
    Width = 102
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'Interactive Calc'
    TabOrder = 20
    OnClick = ButtonTextureCalcClick
  end
  object ButtonFindOnMapIncChildren: TButton
    Left = 349
    Top = 394
    Width = 102
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'Find (inc.child)'
    TabOrder = 21
    OnClick = ButtonFindOnMapIncChildrenClick
  end
  object ButtonFindOnMap: TButton
    Left = 349
    Top = 419
    Width = 102
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'Find on map'
    TabOrder = 22
    OnClick = ButtonFindOnMapClick
  end
  object MainMenuFrmMaterialLibrary: TMainMenu
    Left = 8
    Top = 8
    object FrmMaterialLibraryFile: TMenuItem
      Caption = 'File'
      object FrmMaterialLibraryFileOpen: TMenuItem
        Caption = 'Open'
        OnClick = FrmMaterialLibraryFileOpenClick
      end
      object FrmMaterialLibraryFileSave: TMenuItem
        Caption = 'Save'
        OnClick = FrmMaterialLibraryFileSaveClick
      end
      object FrmMaterialLibraryFileSaveAs: TMenuItem
        Caption = 'Save as...'
        OnClick = FrmMaterialLibraryFileSaveAsClick
      end
    end
    object FrmMaterialLibrarySearch: TMenuItem
      Caption = 'Search'
      object FrmMaterialLibrarySearchByMaterialName: TMenuItem
        Caption = 'Search by Name'
        OnClick = FrmMaterialLibrarySearchByMaterialNameClick
      end
    end
    object TMenuItem
    end
  end
  object OpenDialogFrmMaterialLibrary: TOpenDialog
    DefaultExt = 'mat'
    Filter = 'Plain text files (*.mat)|*.mat'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 40
    Top = 8
  end
  object SaveDialogFrmMaterialLibrary: TSaveDialog
    DefaultExt = 'mat'
    Filter = 'Plain text files (*.mat)|*.mat'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 72
    Top = 8
  end
end

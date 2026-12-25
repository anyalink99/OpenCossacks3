object FormTexturesLibrary: TFormTexturesLibrary
  Left = 282
  Top = 124
  BorderStyle = bsToolWindow
  Caption = 'FormTexturesLibrary'
  ClientHeight = 285
  ClientWidth = 509
  Color = clBtnFace
  Constraints.MinHeight = 312
  Constraints.MinWidth = 517
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  DesignSize = (
    509
    285)
  PixelsPerInch = 96
  TextHeight = 13
  object LabelTextureName: TLabel
    Left = 190
    Top = 16
    Width = 64
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'TextureName'
  end
  object ListBoxTextures: TListBox
    Left = 8
    Top = 16
    Width = 169
    Height = 236
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxTexturesClick
  end
  inline RTextureEdit: TRTextureEdit
    Left = 190
    Top = 88
    Width = 313
    Height = 162
    Anchors = [akTop, akRight]
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
  end
  object EditTextureName: TEdit
    Left = 190
    Top = 32
    Width = 300
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 2
    Text = 'EditTextureName'
    OnChange = EditTextureNameChange
  end
  object ButtonAdd: TButton
    Left = 8
    Top = 259
    Width = 83
    Height = 21
    Anchors = [akLeft, akBottom]
    Caption = 'Add'
    TabOrder = 3
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 93
    Top = 259
    Width = 83
    Height = 21
    Anchors = [akLeft, akBottom]
    Caption = 'Remove'
    TabOrder = 4
    OnClick = ButtonRemoveClick
  end
  object ButtonSave: TButton
    Left = 429
    Top = 259
    Width = 75
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'Save'
    TabOrder = 5
    OnClick = ButtonSaveClick
  end
  object ButtonReload: TButton
    Left = 345
    Top = 259
    Width = 75
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'Reload'
    TabOrder = 6
    OnClick = ButtonReloadClick
  end
  object ButtonApply: TButton
    Left = 218
    Top = 259
    Width = 75
    Height = 21
    Anchors = [akRight, akBottom]
    Caption = 'Apply'
    TabOrder = 7
    OnClick = ButtonApplyClick
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 344
    Top = 56
  end
end

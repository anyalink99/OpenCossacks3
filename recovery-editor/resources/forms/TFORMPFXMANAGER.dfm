object FormPFXManager: TFormPFXManager
  Left = 492
  Top = 137
  Width = 310
  Height = 272
  BorderStyle = bsSizeToolWin
  Caption = 'PFX Manager'
  Color = clBtnFace
  Constraints.MinHeight = 216
  Constraints.MinWidth = 310
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnCreate = FormCreate
  DesignSize = (
    302
    245)
  PixelsPerInch = 96
  TextHeight = 13
  object LabelPFXManagerList: TLabel
    Left = 8
    Top = 8
    Width = 84
    Height = 13
    Caption = 'PFX Manager List'
  end
  object LabelPFXName: TLabel
    Left = 193
    Top = 8
    Width = 51
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'PFX Name'
  end
  object LabelPFXType: TLabel
    Left = 193
    Top = 48
    Width = 47
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'PFX Type'
  end
  object ListBoxPFXManager: TListBox
    Left = 9
    Top = 22
    Width = 177
    Height = 169
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxPFXManagerClick
    OnDblClick = ListBoxPFXManagerDblClick
  end
  object ButtonAddPFX: TButton
    Left = 8
    Top = 191
    Width = 89
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonAddPFXClick
  end
  object ButtonRemovePFX: TButton
    Left = 96
    Top = 191
    Width = 89
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonRemovePFXClick
  end
  object EditPFXName: TEdit
    Left = 195
    Top = 24
    Width = 103
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 3
    OnChange = EditPFXNameChange
  end
  object ComboBoxPFXType: TComboBox
    Left = 195
    Top = 64
    Width = 103
    Height = 21
    Style = csDropDownList
    Anchors = [akTop, akRight]
    ItemHeight = 13
    TabOrder = 4
    OnChange = ComboBoxPFXTypeChange
  end
  object ButtonEditPFX: TButton
    Left = 195
    Top = 88
    Width = 103
    Height = 17
    Anchors = [akTop, akRight]
    Caption = 'Edit PFX Manager ...'
    TabOrder = 5
    OnClick = ButtonEditPFXClick
  end
  object ButtonOpen: TButton
    Left = 192
    Top = 223
    Width = 54
    Height = 17
    Anchors = [akRight, akBottom]
    Caption = 'Open ...'
    TabOrder = 6
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 248
    Top = 223
    Width = 49
    Height = 17
    Anchors = [akRight, akBottom]
    Caption = 'Save ...'
    TabOrder = 7
    OnClick = ButtonSaveClick
  end
  object CheckBoxEnabled: TCheckBox
    Left = 194
    Top = 113
    Width = 84
    Height = 17
    Anchors = [akTop, akRight]
    Caption = 'Enabled PFX'
    TabOrder = 8
    OnClick = CheckBoxEnabledClick
  end
  object ButtonMaterialLibrary: TButton
    Left = 195
    Top = 129
    Width = 104
    Height = 17
    Anchors = [akRight, akBottom]
    Caption = 'MaterialLibrary'
    TabOrder = 9
    OnClick = ButtonMaterialLibraryClick
  end
  object ComboBoxAssignFrom: TComboBox
    Left = 8
    Top = 224
    Width = 177
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 10
    OnChange = ComboBoxAssignFromChange
  end
  object ButtonAssignFrom: TButton
    Left = 9
    Top = 207
    Width = 176
    Height = 17
    Anchors = [akRight, akBottom]
    Caption = 'Assign from :'
    TabOrder = 11
    OnClick = ButtonAssignFromClick
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'pfx'
    Filter = 'Particle FX (*.pfx)|*.pfx|All files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'pfx'
    Filter = 'Particle FX (*.pfx)|*.pfx|All files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 32
  end
end

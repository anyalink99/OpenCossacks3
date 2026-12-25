object FormLODActorLibrary: TFormLODActorLibrary
  Left = 774
  Top = 204
  BorderStyle = bsDialog
  Caption = 'LODActorLibrary'
  ClientHeight = 351
  ClientWidth = 315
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
  object LabelLODActorName: TLabel
    Left = 192
    Top = 8
    Width = 75
    Height = 13
    Caption = 'LODActorName'
  end
  object LabelLODActorFileName: TLabel
    Left = 192
    Top = 48
    Width = 91
    Height = 13
    Caption = 'LODActorFileName'
  end
  object LabelMaterialLibraryInterfaceName: TLabel
    Left = 192
    Top = 88
    Width = 102
    Height = 13
    Caption = 'MatLibInterfaceName'
  end
  object ListBoxLODActorLibrary: TListBox
    Left = 0
    Top = 8
    Width = 185
    Height = 265
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxLODActorLibraryClick
  end
  object EditLODActorName: TEdit
    Left = 192
    Top = 24
    Width = 121
    Height = 21
    TabOrder = 1
    OnChange = EditLODActorNameChange
  end
  object EditLODActorFileName: TEdit
    Left = 192
    Top = 64
    Width = 121
    Height = 21
    TabOrder = 2
    OnChange = EditLODActorFileNameChange
  end
  object EditMaterialLibraryInterfaceName: TEdit
    Left = 192
    Top = 104
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditMaterialLibraryInterfaceNameChange
  end
  object ButtonLODActor: TButton
    Left = 192
    Top = 152
    Width = 121
    Height = 17
    Caption = 'LODActor'
    TabOrder = 4
    OnClick = ButtonLODActorClick
  end
  object ButtonMaterialLibraryInterface: TButton
    Left = 192
    Top = 176
    Width = 121
    Height = 17
    Caption = 'MaterialLibraryInterface'
    TabOrder = 5
    OnClick = ButtonMaterialLibraryInterfaceClick
  end
  object CheckBoxLODActorLoaded: TCheckBox
    Left = 192
    Top = 128
    Width = 121
    Height = 17
    Caption = 'LODActorLoaded'
    TabOrder = 6
  end
  object ButtonAdd: TButton
    Left = 192
    Top = 216
    Width = 57
    Height = 25
    Caption = 'Add'
    TabOrder = 7
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 256
    Top = 216
    Width = 57
    Height = 25
    Caption = 'Remove'
    TabOrder = 8
    OnClick = ButtonRemoveClick
  end
  object ButtonOpen: TButton
    Left = 192
    Top = 248
    Width = 57
    Height = 25
    Caption = 'Open...'
    TabOrder = 9
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 256
    Top = 248
    Width = 57
    Height = 25
    Caption = 'Save...'
    TabOrder = 10
    OnClick = ButtonSaveClick
  end
  object ButtonReload: TButton
    Left = 192
    Top = 192
    Width = 121
    Height = 17
    Caption = 'Reload'
    TabOrder = 11
    OnClick = ButtonReloadClick
  end
  object CheckBoxImpFBO: TCheckBox
    Left = 8
    Top = 280
    Width = 65
    Height = 17
    Caption = 'Imp.FBO'
    Checked = True
    State = cbChecked
    TabOrder = 12
    OnClick = CheckBoxImpFBOClick
  end
  object CheckBoxImpPerpCorr: TCheckBox
    Left = 8
    Top = 304
    Width = 89
    Height = 17
    Caption = 'Imp.Persp.Cor.'
    Checked = True
    State = cbChecked
    TabOrder = 13
    OnClick = CheckBoxImpPerpCorrClick
  end
  object CheckBoxImpMipMap: TCheckBox
    Left = 88
    Top = 280
    Width = 97
    Height = 17
    Caption = 'Imp.MipMap'
    Checked = True
    State = cbChecked
    TabOrder = 14
    OnClick = CheckBoxImpMipMapClick
  end
  object CheckBoxImpMoreCoronas: TCheckBox
    Left = 104
    Top = 304
    Width = 113
    Height = 17
    Caption = 'Imp.more.Coronas'
    TabOrder = 15
    OnClick = CheckBoxImpMoreCoronasClick
  end
  object ButtonFullReload: TButton
    Left = 192
    Top = 280
    Width = 121
    Height = 17
    Caption = 'Full Reload'
    TabOrder = 16
    OnClick = ButtonFullReloadClick
  end
  object CheckBoxImpRotated: TCheckBox
    Left = 8
    Top = 328
    Width = 89
    Height = 17
    Caption = 'Imp.Rotated'
    Checked = True
    State = cbChecked
    TabOrder = 17
    OnClick = CheckBoxImpRotatedClick
  end
  object CheckBoxImpLocalLighting: TCheckBox
    Left = 104
    Top = 328
    Width = 105
    Height = 17
    Caption = 'Imp.LocalLighting'
    Checked = True
    State = cbChecked
    TabOrder = 18
    OnClick = CheckBoxImpLocalLightingClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 32
  end
end

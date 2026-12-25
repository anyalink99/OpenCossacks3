object ParticleCubeManagerForm: TParticleCubeManagerForm
  Left = 531
  Top = 333
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'ParticleCubeManager'
  ClientHeight = 193
  ClientWidth = 198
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
  object ListBoxParticleCubes: TListBox
    Left = 0
    Top = 0
    Width = 121
    Height = 193
    ItemHeight = 13
    TabOrder = 0
    OnDblClick = ListBoxParticleCubesDblClick
  end
  object ButtonAdd: TButton
    Left = 122
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 122
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonRemoveClick
  end
  object ButtonEdit: TButton
    Left = 122
    Top = 56
    Width = 75
    Height = 25
    Caption = 'Edit'
    TabOrder = 3
    OnClick = ButtonEditClick
  end
  object ButtonSave: TButton
    Left = 122
    Top = 88
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 4
    OnClick = ButtonSaveClick
  end
  object ButtonSaveAs: TButton
    Left = 122
    Top = 112
    Width = 75
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 5
    OnClick = ButtonSaveAsClick
  end
  object ButtonOpen: TButton
    Left = 122
    Top = 136
    Width = 75
    Height = 25
    Caption = 'Open'
    TabOrder = 6
    OnClick = ButtonOpenClick
  end
  object ButtonMatLib: TButton
    Left = 122
    Top = 168
    Width = 75
    Height = 25
    Caption = 'MatLib'
    TabOrder = 7
    OnClick = ButtonMatLibClick
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 168
    Top = 136
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 168
    Top = 112
  end
end

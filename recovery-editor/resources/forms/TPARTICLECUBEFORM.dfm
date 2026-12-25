object ParticleCubeForm: TParticleCubeForm
  Left = 492
  Top = 305
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'ParticleCube'
  ClientHeight = 191
  ClientWidth = 338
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
  object LabelName: TLabel
    Left = 8
    Top = 8
    Width = 28
    Height = 13
    Caption = 'Name'
  end
  object LabelWidth: TLabel
    Left = 8
    Top = 72
    Width = 28
    Height = 13
    Caption = 'Width'
  end
  object LabelHeight: TLabel
    Left = 8
    Top = 96
    Width = 31
    Height = 13
    Caption = 'Height'
  end
  object LabelDepth: TLabel
    Left = 8
    Top = 120
    Width = 29
    Height = 13
    Caption = 'Depth'
  end
  object LabelPosition: TLabel
    Left = 8
    Top = 168
    Width = 37
    Height = 13
    Caption = 'Position'
  end
  object CheckBoxVisible: TCheckBox
    Left = 8
    Top = 32
    Width = 137
    Height = 17
    Alignment = taLeftJustify
    BiDiMode = bdLeftToRight
    Caption = 'Visible'
    ParentBiDiMode = False
    TabOrder = 0
    OnClick = CheckBoxVisibleClick
  end
  object EditName: TEdit
    Left = 80
    Top = 8
    Width = 65
    Height = 21
    TabOrder = 1
    Text = 'Name'
    OnChange = EditNameChange
  end
  object CheckBoxActive: TCheckBox
    Left = 8
    Top = 48
    Width = 137
    Height = 17
    Alignment = taLeftJustify
    BiDiMode = bdLeftToRight
    Caption = 'Active'
    ParentBiDiMode = False
    TabOrder = 2
    OnClick = CheckBoxActiveClick
  end
  object EditWidth: TEdit
    Left = 80
    Top = 72
    Width = 65
    Height = 21
    TabOrder = 3
    Text = 'Width'
    OnChange = EditWidthChange
  end
  object EditHeight: TEdit
    Left = 80
    Top = 96
    Width = 65
    Height = 21
    TabOrder = 4
    Text = 'Height'
    OnChange = EditHeightChange
  end
  object EditDepth: TEdit
    Left = 80
    Top = 120
    Width = 65
    Height = 21
    TabOrder = 5
    Text = 'Depth'
    OnChange = EditDepthChange
  end
  object CheckBoxAutoOffsetFromCamera: TCheckBox
    Left = 8
    Top = 144
    Width = 137
    Height = 17
    Alignment = taLeftJustify
    BiDiMode = bdLeftToRight
    Caption = 'AutoOffsetFromCamera'
    ParentBiDiMode = False
    TabOrder = 6
    OnClick = CheckBoxAutoOffsetFromCameraClick
  end
  object ButtonPosition: TButton
    Left = 128
    Top = 169
    Width = 17
    Height = 20
    Caption = '...'
    TabOrder = 7
    OnClick = ButtonPositionClick
  end
  object EditPosition: TEdit
    Left = 80
    Top = 168
    Width = 48
    Height = 21
    ReadOnly = True
    TabOrder = 8
    Text = '0'
  end
  object GroupBoxParticleCollection: TGroupBox
    Left = 152
    Top = 0
    Width = 185
    Height = 191
    Caption = 'ParticleCollection'
    TabOrder = 9
    object ListBoxParticles: TListBox
      Left = 8
      Top = 12
      Width = 89
      Height = 173
      ItemHeight = 13
      TabOrder = 0
      OnDblClick = ListBoxParticlesDblClick
    end
    object ButtonAdd: TButton
      Left = 102
      Top = 16
      Width = 75
      Height = 25
      Caption = 'Add'
      TabOrder = 1
      OnClick = ButtonAddClick
    end
    object ButtonRemove: TButton
      Left = 102
      Top = 40
      Width = 75
      Height = 25
      Caption = 'Remove'
      TabOrder = 2
      OnClick = ButtonRemoveClick
    end
    object ButtonEdit: TButton
      Left = 102
      Top = 72
      Width = 75
      Height = 25
      Caption = 'Edit'
      TabOrder = 3
      OnClick = ButtonEditClick
    end
    object ButtonSave: TButton
      Left = 102
      Top = 104
      Width = 75
      Height = 25
      Caption = 'Save'
      TabOrder = 4
      OnClick = ButtonSaveClick
    end
    object ButtonSaveAs: TButton
      Left = 102
      Top = 128
      Width = 75
      Height = 25
      Caption = 'SaveAs'
      TabOrder = 5
      OnClick = ButtonSaveAsClick
    end
    object ButtonOpen: TButton
      Left = 102
      Top = 152
      Width = 75
      Height = 25
      Caption = 'Open'
      TabOrder = 6
      OnClick = ButtonOpenClick
    end
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 304
    Top = 136
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 304
    Top = 112
  end
end

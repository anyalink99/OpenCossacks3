object frmChildrenEditor: TfrmChildrenEditor
  Left = 343
  Top = 337
  Width = 469
  Height = 198
  BorderStyle = bsSizeToolWin
  Caption = 'Children Editor'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  DesignSize = (
    461
    171)
  PixelsPerInch = 96
  TextHeight = 13
  object LabelRaceName: TLabel
    Left = 290
    Top = 0
    Width = 31
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Races'
  end
  object LabelBaseName: TLabel
    Left = 290
    Top = 40
    Width = 33
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Names'
  end
  object SpeedButtonCatchChild: TSpeedButton
    Left = 376
    Top = 111
    Width = 81
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Catch child'
    OnClick = SpeedButtonCatchChildClick
  end
  object SpeedButtonStateMachine: TSpeedButton
    Left = 376
    Top = 82
    Width = 81
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'StateMachine'
    OnClick = SpeedButtonStateMachineClick
  end
  object ListBoxChildren: TListBox
    Left = 0
    Top = 0
    Width = 284
    Height = 136
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxChildrenClick
    OnDblClick = ButtonChildrenEditorClick
  end
  object ButtonEditActor: TButton
    Left = 64
    Top = 143
    Width = 57
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Actor ...'
    TabOrder = 1
    OnClick = ButtonEditActorClick
  end
  object ButtonEditProperty: TButton
    Left = 128
    Top = 143
    Width = 57
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Property ...'
    TabOrder = 2
    OnClick = ButtonEditPropertyClick
  end
  object ButtonRemove: TButton
    Left = 290
    Top = 113
    Width = 57
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Remove'
    TabOrder = 3
    OnClick = ButtonRemoveClick
  end
  object ComboBoxRaceName: TComboBox
    Left = 290
    Top = 16
    Width = 169
    Height = 21
    Style = csDropDownList
    Anchors = [akTop, akRight]
    ItemHeight = 13
    TabOrder = 4
    OnChange = ComboBoxRaceNameChange
  end
  object ComboBoxBaseName: TComboBox
    Left = 290
    Top = 56
    Width = 169
    Height = 21
    Style = csDropDownList
    Anchors = [akTop, akRight]
    ItemHeight = 13
    TabOrder = 5
  end
  object ButtonChildrenEditor: TButton
    Left = 400
    Top = 143
    Width = 57
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Children ...'
    TabOrder = 6
    OnClick = ButtonChildrenEditorClick
  end
  object ButtonAddGameObject: TButton
    Left = 290
    Top = 82
    Width = 57
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Add'
    TabOrder = 7
    OnClick = ButtonAddGameObjectClick
  end
  object ButtonEditMaterial: TButton
    Left = 192
    Top = 143
    Width = 57
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Material...'
    TabOrder = 8
    OnClick = ButtonEditMaterialClick
  end
  object ButtonSelect: TButton
    Left = 0
    Top = 143
    Width = 57
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Select'
    TabOrder = 9
    OnClick = ButtonSelectClick
  end
  object ButtonPFXSource: TButton
    Left = 256
    Top = 143
    Width = 57
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'PFX...'
    TabOrder = 10
    OnClick = ButtonPFXSourceClick
  end
  object ButtonBehaviours: TButton
    Left = 320
    Top = 143
    Width = 57
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Behav...'
    TabOrder = 11
    OnClick = ButtonBehavioursClick
  end
end

object FrmAnimations: TFrmAnimations
  Left = 365
  Top = 265
  Width = 471
  Height = 375
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSizeToolWin
  Caption = 'Animations'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuAnimations
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  DesignSize = (
    463
    329)
  PixelsPerInch = 96
  TextHeight = 13
  object LabelAnimations: TLabel
    Left = 17
    Top = 4
    Width = 51
    Height = 13
    Caption = 'Animations'
  end
  object LabelAnimationsName: TLabel
    Left = 274
    Top = 24
    Width = 28
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Name'
  end
  object LabelStartFrameAnimations: TLabel
    Left = 274
    Top = 90
    Width = 54
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Start Frame'
  end
  object LabelEndFrameAnimations: TLabel
    Left = 370
    Top = 90
    Width = 51
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'End Frame'
  end
  object LabelAddAnimations: TLabel
    Left = 337
    Top = 277
    Width = 73
    Height = 13
    Anchors = [akRight, akBottom]
    Caption = 'Add Animations'
  end
  object LabelRemoveAnimations: TLabel
    Left = 337
    Top = 309
    Width = 94
    Height = 13
    Anchors = [akRight, akBottom]
    Caption = 'Remove Animations'
  end
  object LabelAAGroup: TLabel
    Left = 274
    Top = 152
    Width = 106
    Height = 13
    Anchors = [akTop, akRight]
    Caption = 'Actor Animation Group'
  end
  object EditAnimationsName: TEdit
    Left = 274
    Top = 42
    Width = 185
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 0
    OnChange = EditAnimationsNameChange
  end
  object ListBoxAnimations: TListBox
    Left = 2
    Top = 22
    Width = 265
    Height = 303
    Anchors = [akLeft, akTop, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 1
    OnClick = ListBoxAnimationsClick
  end
  object EditStartFrameAnimations: TEdit
    Left = 272
    Top = 106
    Width = 90
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 2
    OnChange = EditRangeFrameAnimationsChange
  end
  object EditEndFrameAnimations: TEdit
    Left = 370
    Top = 106
    Width = 90
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 3
    OnChange = EditRangeFrameAnimationsChange
  end
  object ButtonAddAnimations: TButton
    Left = 273
    Top = 277
    Width = 57
    Height = 17
    Anchors = [akRight, akBottom]
    Caption = 'Add'
    TabOrder = 4
    OnClick = ButtonAddAnimationsClick
  end
  object ButtonRemoveAnimations: TButton
    Left = 273
    Top = 309
    Width = 57
    Height = 17
    Anchors = [akRight, akBottom]
    Caption = 'Remove'
    TabOrder = 5
    OnClick = ButtonRemoveAnimationsClick
  end
  object EditAAGroup: TEdit
    Left = 274
    Top = 168
    Width = 185
    Height = 21
    Anchors = [akTop, akRight]
    TabOrder = 6
    OnChange = EditAAGroupChange
  end
  object MainMenuAnimations: TMainMenu
    Left = 264
    object AnimationsFile: TMenuItem
      Caption = 'File'
      object OpenAnimations: TMenuItem
        Caption = 'Open'
        OnClick = AnimationsOpenClick
      end
      object AnimationsSaveAs: TMenuItem
        Caption = 'Save as...'
        OnClick = AnimationsSaveAsClick
      end
    end
  end
  object OpenDialogAnimations: TOpenDialog
    Filter = 'Plain text files (*.aaf)|*.aaf'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 296
  end
  object SaveDialogAnimations: TSaveDialog
    DefaultExt = 'aaf'
    Filter = 'AAF (*.aaf)|*.aaf'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 320
  end
end

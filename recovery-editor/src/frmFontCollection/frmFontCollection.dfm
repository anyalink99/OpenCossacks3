object FormFontCollection: TFormFontCollection
  Left = 304
  Top = 170
  AutoScroll = False
  BorderStyle = bsSizeToolWin
  Caption = 'Font Collection'
  ClientHeight = 510
  ClientWidth = 637
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuFontCollection
  OldCreateOrder = False
  DesignSize = (
    637
    510)
  PixelsPerInch = 96
  TextHeight = 13
  object LabelFontName: TLabel
    Left = 139
    Top = 8
    Width = 52
    Height = 13
    Caption = 'Font Name'
  end
  object LabelFontBitmapFile: TLabel
    Left = 139
    Top = 56
    Width = 203
    Height = 13
    Caption = 'Font Bitmap File  (double click to select file)'
  end
  object LabelHSpace: TLabel
    Left = 154
    Top = 489
    Width = 39
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'HSpace'
  end
  object LabelVSpace: TLabel
    Left = 306
    Top = 489
    Width = 38
    Height = 13
    Anchors = [akLeft, akBottom]
    Caption = 'VSpace'
  end
  object SpeedButtonSetWidth: TSpeedButton
    Left = 439
    Top = 483
    Width = 117
    Height = 22
    Anchors = [akRight, akBottom]
    Caption = 'Set width for selected'
    OnClick = SpeedButtonSetWidthClick
  end
  object ListBoxFontList: TListBox
    Left = 4
    Top = 2
    Width = 129
    Height = 483
    Anchors = [akLeft, akTop, akBottom]
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxFontListClick
  end
  object EditFontName: TEdit
    Left = 139
    Top = 24
    Width = 494
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    TabOrder = 1
    OnKeyPress = OnKeyPress_DoApply
  end
  object BtnAddNewFont: TButton
    Left = 4
    Top = 487
    Width = 64
    Height = 20
    Anchors = [akLeft, akBottom]
    Caption = 'Add Font'
    TabOrder = 2
    OnClick = BtnAddNewFontClick
  end
  object BtnDeleteFont: TButton
    Left = 67
    Top = 487
    Width = 65
    Height = 20
    Anchors = [akLeft, akBottom]
    Caption = 'Delete Font'
    TabOrder = 3
    OnClick = BtnDeleteFontClick
  end
  object TextFontBitmapFile: TStaticText
    Left = 139
    Top = 72
    Width = 231
    Height = 17
    AutoSize = False
    BorderStyle = sbsSingle
    TabOrder = 4
    OnDblClick = MainMenuSelectFontClick
  end
  object Panel1: TPanel
    Left = 139
    Top = 96
    Width = 292
    Height = 382
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 5
    object ImageBitmapFont: TImage
      Left = 2
      Top = 2
      Width = 288
      Height = 378
      Align = alClient
      Center = True
      Proportional = True
    end
  end
  object SpinEditHSpace: TSpinEdit
    Left = 210
    Top = 484
    Width = 70
    Height = 22
    Anchors = [akLeft, akBottom]
    MaxValue = 255
    MinValue = 0
    TabOrder = 6
    Value = 0
    OnChange = SpinEditHSpaceChange
  end
  object SpinEditVSpace: TSpinEdit
    Left = 362
    Top = 484
    Width = 70
    Height = 22
    Anchors = [akLeft, akBottom]
    MaxValue = 255
    MinValue = 0
    TabOrder = 7
    Value = 0
    OnChange = SpinEditVSpaceChange
  end
  object ButtonSetupMaterial: TButton
    Left = 375
    Top = 72
    Width = 75
    Height = 17
    Caption = 'Material'
    TabOrder = 8
    OnClick = ButtonSetupMaterialClick
  end
  object CheckListBoxChars: TCheckListBox
    Left = 438
    Top = 96
    Width = 193
    Height = 382
    Anchors = [akTop, akRight, akBottom]
    ItemHeight = 13
    TabOrder = 9
  end
  object SpinEditCharsWidth: TSpinEdit
    Left = 561
    Top = 483
    Width = 70
    Height = 22
    Anchors = [akRight, akBottom]
    MaxValue = 255
    MinValue = 0
    TabOrder = 10
    Value = 0
  end
  object OpenDialogFontCollection: TOpenDialog
    DefaultExt = 'collection'
    Filter = 'Font collection|*.collection'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 48
    Top = 232
  end
  object SaveDialogFontCollection: TSaveDialog
    DefaultExt = 'collection'
    Filter = 'Font collection|*.collection'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 80
    Top = 232
  end
  object MainMenuFontCollection: TMainMenu
    Left = 16
    Top = 232
    object MainMenuFile: TMenuItem
      Caption = 'File'
      object MainMenuFileOpen: TMenuItem
        Caption = 'Open'
        OnClick = MainMenuFileOpenClick
      end
      object MainMenuSaveAs: TMenuItem
        Caption = 'Save As'
        OnClick = MainMenuSaveAsClick
      end
    end
    object MainMenuFont: TMenuItem
      Caption = 'Font'
      object MainMenuGenerateFontAndSave: TMenuItem
        Caption = 'Gen Font and Save ...'
        OnClick = MainMenuGenerateFontAndSaveClick
      end
      object MainMenuSelectFont: TMenuItem
        Caption = 'Select Font ...'
        OnClick = MainMenuSelectFontClick
      end
    end
  end
  object OpenPictureDialog: TOpenPictureDialog
    DefaultExt = 'bmp'
    Filter = 'Bitmaps (*.bmp)|*.bmp'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 80
    Top = 272
  end
  object SavePictureDialog: TSavePictureDialog
    DefaultExt = 'bmp'
    Filter = 'Bitmaps (*.bmp)|*.bmp'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 48
    Top = 272
  end
end

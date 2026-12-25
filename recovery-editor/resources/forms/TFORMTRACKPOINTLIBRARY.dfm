object FormTrackPointLibrary: TFormTrackPointLibrary
  Left = 288
  Top = 21
  BorderStyle = bsToolWindow
  Caption = 'FormTrackPointLibrary'
  ClientHeight = 450
  ClientWidth = 254
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelPresetList: TLabel
    Left = 7
    Top = 5
    Width = 99
    Height = 13
    Caption = 'TrackPoint preset list'
  end
  object ListBoxPreset: TListBox
    Left = 7
    Top = 21
    Width = 241
    Height = 372
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxPresetClick
    OnDblClick = ListBoxPresetDblClick
  end
  object EditPresetName: TEdit
    Left = 7
    Top = 397
    Width = 241
    Height = 21
    TabOrder = 1
    OnChange = OnControInfoChange
  end
  object ButtonAdd: TButton
    Left = 7
    Top = 427
    Width = 114
    Height = 21
    Caption = 'Add new'
    TabOrder = 2
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 128
    Top = 427
    Width = 114
    Height = 21
    Caption = 'Remove'
    TabOrder = 3
    OnClick = ButtonRemoveClick
  end
  object MainMenu: TMainMenu
    Left = 70
    Top = 108
    object MenuItemFile: TMenuItem
      Caption = 'File'
      object MenuItemLoad: TMenuItem
        Caption = 'Load library'
        OnClick = MenuItemLoadClick
      end
      object MenuItemSave: TMenuItem
        Caption = 'Save library'
        ShortCut = 16467
        OnClick = MenuItemSaveClick
      end
    end
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 126
    Top = 108
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 158
    Top = 108
  end
end

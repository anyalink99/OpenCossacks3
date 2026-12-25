object FormSoundCollection: TFormSoundCollection
  Left = 830
  Top = 599
  BorderStyle = bsToolWindow
  Caption = 'FormSoundCollection'
  ClientHeight = 206
  ClientWidth = 280
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuSoundCollection
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object LabelSoundLibraryName: TLabel
    Left = 152
    Top = 24
    Width = 96
    Height = 13
    Caption = 'Sound Library Name'
  end
  object LabelSoundLibraryList: TLabel
    Left = 8
    Top = 0
    Width = 114
    Height = 13
    Caption = 'Sound Library Collection'
  end
  object SpeedButtonStayOnTop: TSpeedButton
    Left = 257
    Top = 1
    Width = 17
    Height = 17
    Hint = 'Stay on top'
    AllowAllUp = True
    GroupIndex = 1
    Caption = '#'
    ParentShowHint = False
    ShowHint = True
    OnClick = SpeedButtonStayOnTopClick
  end
  object ListBoxSoundCollection: TListBox
    Left = 8
    Top = 16
    Width = 137
    Height = 177
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxSoundCollectionClick
  end
  object ButtonSoundLibraryAdd: TButton
    Left = 152
    Top = 152
    Width = 57
    Height = 17
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonSoundLibraryAddClick
  end
  object ButtonSoundLibraryRemove: TButton
    Left = 152
    Top = 176
    Width = 57
    Height = 17
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonSoundLibraryRemoveClick
  end
  object EditSoundLibraryName: TEdit
    Left = 152
    Top = 44
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditSoundLibraryNameChange
  end
  object ButtonSoundLibraryEdit: TButton
    Left = 155
    Top = 78
    Width = 57
    Height = 17
    Caption = 'Edit'
    TabOrder = 4
    OnClick = ButtonSoundLibraryEditClick
  end
  object ButtonSoundLibraryReload: TButton
    Left = 215
    Top = 78
    Width = 57
    Height = 17
    Caption = 'Reload'
    TabOrder = 5
    OnClick = ButtonSoundLibraryReloadClick
  end
  object OpenDialogSoundCollection: TOpenDialog
    DefaultExt = 'slc'
    Filter = 'Plain text files (*.slc)|*.slc'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 160
  end
  object SaveDialogSoundCollection: TSaveDialog
    DefaultExt = 'slc'
    Filter = 'Plain text files (*.slc)|*.slc'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 80
    Top = 160
  end
  object MainMenuSoundCollection: TMainMenu
    Left = 16
    Top = 160
    object MainMenuSoundCollectionFile: TMenuItem
      Caption = 'File'
      object MainMenuSoundCollectionOpen: TMenuItem
        Caption = 'Open'
        OnClick = MainMenuSoundCollectionOpenClick
      end
      object MainMenuSoundCollectionSaveAs: TMenuItem
        Caption = 'Save As'
        OnClick = MainMenuSoundCollectionSaveAsClick
      end
    end
  end
end

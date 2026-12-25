object FormSoundLibrary: TFormSoundLibrary
  Left = 689
  Top = 270
  BorderIcons = [biSystemMenu, biMinimize, biHelp]
  BorderStyle = bsToolWindow
  Caption = 'FormSoundLibrary'
  ClientHeight = 381
  ClientWidth = 400
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuSoundLibrary
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object LabelSound: TLabel
    Left = 8
    Top = 0
    Width = 34
    Height = 13
    Caption = 'Sound '
  end
  object LabelSoundPath: TLabel
    Left = 192
    Top = 18
    Width = 56
    Height = 13
    Caption = 'Sound Path'
  end
  object LabelSoundDefPriority: TLabel
    Left = 192
    Top = 128
    Width = 82
    Height = 13
    Caption = 'Sound DefPriority'
  end
  object LabelSoundDefVolume: TLabel
    Left = 193
    Top = 152
    Width = 86
    Height = 13
    Caption = 'Sound DefVolume'
  end
  object LabelSoundDefMinDistance: TLabel
    Left = 192
    Top = 176
    Width = 110
    Height = 13
    Caption = 'Sound DefMinDistance'
  end
  object LabelSoundDefMaxDistance: TLabel
    Left = 192
    Top = 201
    Width = 113
    Height = 13
    Caption = 'Sound DefMaxDistance'
  end
  object LabelSoundDefInsideConeAngle: TLabel
    Left = 192
    Top = 224
    Width = 103
    Height = 13
    Caption = 'Def Inside ConeAngle'
  end
  object LabelSoundDefOutsideConeAngle: TLabel
    Left = 192
    Top = 248
    Width = 111
    Height = 13
    Caption = 'Def Outside ConeAngle'
  end
  object LabelSoundDefConeOutsideVolume: TLabel
    Left = 192
    Top = 271
    Width = 119
    Height = 13
    Caption = 'Def ConeOutside Volume'
  end
  object LabelSoundDefNbLoops: TLabel
    Left = 192
    Top = 296
    Width = 66
    Height = 13
    Caption = 'Def Nb Loops'
  end
  object LabelSoundDefFrequency: TLabel
    Left = 192
    Top = 319
    Width = 70
    Height = 13
    Caption = 'Def Frequency'
  end
  object LabelSoundName: TLabel
    Left = 192
    Top = 41
    Width = 28
    Height = 13
    Caption = 'Name'
  end
  object LabelVolumeMode: TLabel
    Left = 192
    Top = 352
    Width = 62
    Height = 13
    Caption = 'VolumeMode'
  end
  object LabelSoundDefRandomOffset: TLabel
    Left = 192
    Top = 104
    Width = 119
    Height = 13
    Caption = 'Sound DefRandomOffset'
  end
  object ListBoxSoundLibrary: TListBox
    Left = 8
    Top = 16
    Width = 161
    Height = 329
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxSoundLibraryClick
  end
  object ButtonSoundNameAdd: TButton
    Left = 8
    Top = 352
    Width = 76
    Height = 22
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonSoundNameAddClick
  end
  object ButtonSoundNameRemove: TButton
    Left = 90
    Top = 352
    Width = 76
    Height = 22
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonSoundNameRemoveClick
  end
  object EditSoundPath: TEdit
    Left = 256
    Top = 11
    Width = 130
    Height = 21
    TabOrder = 3
    OnChange = EditSoundPathChange
  end
  object EditSoundDefPriority: TEdit
    Left = 319
    Top = 122
    Width = 66
    Height = 21
    TabOrder = 4
    OnChange = EditSoundDefPriorityChange
  end
  object EditSoundDefVolume: TEdit
    Left = 319
    Top = 146
    Width = 66
    Height = 21
    TabOrder = 5
    OnChange = EditSoundDefVolumeChange
  end
  object EditSoundDefMinDistance: TEdit
    Left = 319
    Top = 169
    Width = 66
    Height = 21
    TabOrder = 6
    OnChange = EditSoundDefMinDistanceChange
  end
  object EditSoundDefMaxDistance: TEdit
    Left = 319
    Top = 194
    Width = 66
    Height = 21
    TabOrder = 7
    OnChange = EditSoundDefMaxDistanceChange
  end
  object EditSoundDefInsideConeAngle: TEdit
    Left = 319
    Top = 218
    Width = 66
    Height = 21
    TabOrder = 8
    OnChange = EditSoundDefInsideConeAngleChange
  end
  object EditSoundDefOutsideConeAngle: TEdit
    Left = 319
    Top = 242
    Width = 66
    Height = 21
    TabOrder = 9
    OnChange = EditSoundDefOutsideConeAngleChange
  end
  object EditSoundDefConeOutsideVolume: TEdit
    Left = 319
    Top = 266
    Width = 66
    Height = 21
    TabOrder = 10
    OnChange = EditSoundDefConeOutsideVolumeChange
  end
  object EditSoundDefNbLoops: TEdit
    Left = 319
    Top = 290
    Width = 66
    Height = 21
    TabOrder = 11
    OnChange = EditSoundDefNbLoopsChange
  end
  object EditSoundDefFrequency: TEdit
    Left = 319
    Top = 314
    Width = 66
    Height = 21
    TabOrder = 12
    OnChange = EditSoundDefFrequencyChange
  end
  object EditSoundName: TEdit
    Left = 256
    Top = 39
    Width = 130
    Height = 21
    TabOrder = 13
    OnChange = EditSoundNameChange
  end
  object CheckBoxDefKillSndOutOfRad: TCheckBox
    Left = 192
    Top = 76
    Width = 128
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Def KillSndOutOfRad'
    TabOrder = 14
    OnClick = CheckBoxDefKillSndOutOfRadClick
  end
  object ComboBoxVolumeMode: TComboBox
    Left = 264
    Top = 348
    Width = 121
    Height = 21
    ItemHeight = 13
    TabOrder = 15
    Text = 'ComboBoxVolumeMode'
    OnChange = ComboBoxVolumeModeChange
  end
  object EditSoundDefRandomOffset: TEdit
    Left = 319
    Top = 98
    Width = 66
    Height = 21
    TabOrder = 16
    OnChange = EditSoundDefRandomOffsetChange
  end
  object MainMenuSoundLibrary: TMainMenu
    Left = 16
    Top = 256
    object MainMenuSoundLibraryFile: TMenuItem
      Caption = 'File'
      object MainMenuSoundLibraryOpen: TMenuItem
        Caption = 'Open'
        OnClick = MainMenuSoundLibraryOpenClick
      end
      object MainMenuSoundLibrarySaveAs: TMenuItem
        Caption = 'Save As'
        OnClick = MainMenuSoundLibrarySaveAsClick
      end
    end
  end
  object OpenDialogSoundLibrary: TOpenDialog
    DefaultExt = 'snd'
    Filter = 'Plain text files (*.snd)|*.snd'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 56
    Top = 256
  end
  object SaveDialogSoundLibrary: TSaveDialog
    DefaultExt = 'snd'
    Filter = 'Plain text files (*.snd)|*.snd'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 96
    Top = 256
  end
end

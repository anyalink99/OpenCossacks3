object FormAnimationsLibrary: TFormAnimationsLibrary
  Left = 342
  Top = 220
  BorderStyle = bsToolWindow
  Caption = 'FormAnimationsLibrary'
  ClientHeight = 376
  ClientWidth = 479
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelAnimationCyclesLists: TLabel
    Left = 5
    Top = 1
    Width = 104
    Height = 13
    Caption = 'Animation Cycles Lists'
  end
  object LabelAnimationCyclesName: TLabel
    Left = 257
    Top = 17
    Width = 111
    Height = 13
    Caption = 'Animation Cycles Name'
  end
  object LabelAnimationCyclesFileName: TLabel
    Left = 257
    Top = 97
    Width = 127
    Height = 13
    Caption = 'Animation Cycles FileName'
  end
  object ListBoxCycles: TListBox
    Left = 5
    Top = 17
    Width = 241
    Height = 353
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxCyclesClick
    OnDblClick = ButtonAnimationCyclesEditClick
  end
  object EditAnimationCyclesName: TEdit
    Left = 257
    Top = 41
    Width = 214
    Height = 21
    TabOrder = 1
    OnChange = EditAnimationCyclesNameChange
  end
  object EditAnimationCyclesFileName: TEdit
    Left = 257
    Top = 121
    Width = 214
    Height = 21
    TabOrder = 2
    OnChange = EditAnimationCyclesFileNameChange
  end
  object ButtonAdd: TButton
    Left = 400
    Top = 349
    Width = 75
    Height = 21
    Caption = 'Add'
    TabOrder = 3
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 256
    Top = 349
    Width = 75
    Height = 21
    Caption = 'Remove'
    TabOrder = 4
    OnClick = ButtonRemoveClick
  end
  object ButtonAnimationCyclesEdit: TButton
    Left = 395
    Top = 145
    Width = 75
    Height = 25
    Caption = 'Edit'
    TabOrder = 5
    OnClick = ButtonAnimationCyclesEditClick
  end
  object MainMenu1: TMainMenu
    Left = 276
    Top = 184
    object MenuItemFile: TMenuItem
      Caption = 'File'
      object MenuItemLoad: TMenuItem
        Caption = 'Load library'
        OnClick = MenuItemLoadClick
      end
      object MeniItemSave: TMenuItem
        Caption = 'Save library'
        ShortCut = 16467
        OnClick = MeniItemSaveClick
      end
    end
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'library'
    Filter = 'Library (*.library)|*.library|All files|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 332
    Top = 184
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'library'
    Filter = 'Library (*.library)|*.library|All files|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 364
    Top = 184
  end
end

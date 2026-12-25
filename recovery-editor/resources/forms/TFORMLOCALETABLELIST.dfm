object FormLocaleTableList: TFormLocaleTableList
  Left = 433
  Top = 137
  BorderStyle = bsDialog
  Caption = 'FormLocaleTableList'
  ClientHeight = 235
  ClientWidth = 391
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
  object LabelFileName: TLabel
    Left = 248
    Top = 0
    Width = 44
    Height = 13
    Caption = 'FileName'
  end
  object LabelID: TLabel
    Left = 248
    Top = 40
    Width = 11
    Height = 13
    Caption = 'ID'
  end
  object ListBoxTable: TListBox
    Left = 8
    Top = 0
    Width = 233
    Height = 209
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxTableClick
  end
  object ButtonAdd: TButton
    Left = 8
    Top = 211
    Width = 89
    Height = 17
    Caption = 'Add table ...'
    TabOrder = 1
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 104
    Top = 211
    Width = 89
    Height = 17
    Caption = 'Remove selected'
    TabOrder = 2
    OnClick = ButtonRemoveClick
  end
  object EditFileName: TEdit
    Left = 248
    Top = 16
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditFileNameChange
  end
  object EditID: TEdit
    Left = 248
    Top = 56
    Width = 121
    Height = 21
    TabOrder = 4
    OnChange = EditIDChange
  end
  object ButtonEdit: TButton
    Left = 248
    Top = 80
    Width = 121
    Height = 20
    Caption = 'Edit selected table...'
    TabOrder = 5
    OnClick = ButtonEditClick
  end
  object ButtonReloadSelected: TButton
    Left = 248
    Top = 104
    Width = 121
    Height = 20
    Caption = 'Reload selected table'
    TabOrder = 6
    OnClick = ButtonReloadSelectedClick
  end
  object ButtonMain: TButton
    Left = 248
    Top = 208
    Width = 121
    Height = 20
    Caption = 'Edit main table ...'
    TabOrder = 7
    OnClick = ButtonMainClick
  end
  object ButtonFullReload: TButton
    Left = 248
    Top = 184
    Width = 121
    Height = 20
    Caption = 'Reload full'
    TabOrder = 8
    OnClick = ButtonFullReloadClick
  end
  object ButtonOptimizeTables: TButton
    Left = 248
    Top = 160
    Width = 121
    Height = 20
    Caption = 'Optimize tables'
    TabOrder = 9
    OnClick = ButtonOptimizeTablesClick
  end
  object ButtonSaveAllAsTxt: TButton
    Left = 248
    Top = 136
    Width = 121
    Height = 20
    Caption = 'Save All (as txt)'
    TabOrder = 10
    OnClick = ButtonSaveAllAsTxtClick
  end
  object MainMenu: TMainMenu
    Left = 16
    Top = 8
    object MenuItemFile: TMenuItem
      Caption = 'File'
      object MenuItemSave: TMenuItem
        Caption = 'Save'
        OnClick = MenuItemSaveClick
      end
      object MenuItemLoad: TMenuItem
        Caption = 'Load'
        OnClick = MenuItemLoadClick
      end
    end
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'cfg'
    Filter = 'All Files (*.*)|*.*|Parser files (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 8
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'cfg'
    Filter = 'All Files (*.*)|*.*|Parser files (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 80
    Top = 8
  end
end

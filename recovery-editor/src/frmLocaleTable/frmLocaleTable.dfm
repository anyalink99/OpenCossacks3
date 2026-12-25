object FormLocaleTable: TFormLocaleTable
  Left = 403
  Top = 76
  Width = 540
  Height = 450
  BorderStyle = bsSizeToolWin
  Caption = 'FormLocaleTable'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = False
  DesignSize = (
    532
    404)
  PixelsPerInch = 96
  TextHeight = 13
  object MemoValue: TMemo
    Left = 248
    Top = 24
    Width = 278
    Height = 373
    Anchors = [akLeft, akTop, akRight, akBottom]
    Lines.Strings = (
      'MemoValue')
    TabOrder = 0
    WordWrap = False
    OnChange = MemoValueChange
  end
  object ListBoxTable: TListBox
    Left = 8
    Top = 0
    Width = 233
    Height = 337
    Anchors = [akLeft, akTop, akBottom]
    ItemHeight = 13
    TabOrder = 1
    OnClick = ListBoxTableClick
  end
  object EditKey: TEdit
    Left = 248
    Top = 1
    Width = 278
    Height = 21
    Anchors = [akLeft, akTop, akRight]
    Color = clBtnFace
    TabOrder = 2
    Text = 'EditKey'
    OnKeyPress = EditKeyKeyPress
  end
  object ButtonAdd: TButton
    Left = 8
    Top = 344
    Width = 75
    Height = 20
    Anchors = [akLeft, akBottom]
    Caption = 'Add'
    TabOrder = 3
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 166
    Top = 344
    Width = 75
    Height = 20
    Anchors = [akLeft, akBottom]
    Caption = 'Remove'
    TabOrder = 4
    OnClick = ButtonRemoveClick
  end
  object ButtonSearchKey: TButton
    Left = 8
    Top = 377
    Width = 100
    Height = 20
    Anchors = [akLeft, akBottom]
    Caption = 'Search By Key'
    TabOrder = 5
    OnClick = ButtonSearchKeyClick
  end
  object ButtonSearchByValue: TButton
    Left = 139
    Top = 377
    Width = 100
    Height = 20
    Anchors = [akLeft, akBottom]
    Caption = 'Search By Value'
    TabOrder = 6
    OnClick = ButtonSearchByValueClick
  end
  object ButtonDown: TButton
    Left = 126
    Top = 344
    Width = 23
    Height = 19
    Anchors = [akLeft, akBottom]
    Caption = '>>'
    TabOrder = 7
    OnClick = SpeedButtonDownClick
  end
  object ButtonUp: TButton
    Left = 100
    Top = 344
    Width = 23
    Height = 19
    Anchors = [akLeft, akBottom]
    Caption = '<<'
    TabOrder = 8
    OnClick = SpeedButtonUpClick
  end
  object MainMenu1: TMainMenu
    Left = 40
    Top = 8
    object MenuItemFile: TMenuItem
      Caption = 'File'
      object Save: TMenuItem
        Caption = 'Save'
        OnClick = SaveClick
      end
      object Load: TMenuItem
        Caption = 'Load'
        OnClick = LoadClick
      end
      object MergeFrom: TMenuItem
        Caption = 'Merge from'
        OnClick = MergeFromClick
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object LoadCSV: TMenuItem
        Caption = 'Load as CSV'
        OnClick = LoadCSVClick
      end
      object SaveCSV: TMenuItem
        Caption = 'Save as CSV'
        OnClick = SaveCSVClick
      end
      object AddFromCSV: TMenuItem
        Caption = 'Add from CSV'
        OnClick = AddFromCSVClick
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object SaveAsTXT: TMenuItem
        Caption = 'Save as TXT'
        OnClick = SaveAsTXTClick
      end
      object LoadAsTXT: TMenuItem
        Caption = 'Load as TXT'
        OnClick = LoadAsTXTClick
      end
      object AddFromTXT: TMenuItem
        Caption = 'Add from TXT'
        OnClick = AddFromTXTClick
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object FindCyrillic: TMenuItem
        Caption = 'Find Cyrillic'
        OnClick = FindCyrillicClick
      end
      object SaveQuoted: TMenuItem
        Caption = 'Save quoted'
        Checked = True
        OnClick = SaveQuotedClick
      end
    end
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'lng'
    Filter = 
      'All Files (*.*)|*.*|Language files (*.lng)|*.lng|Text files (*.t' +
      'xt)|*.txt|CSV files (*.csv)|*.csv'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 88
    Top = 56
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'lng'
    Filter = 
      'All Files (*.*)|*.*|Language files (*.lng)|*.lng|Text files (*.t' +
      'xt)|*.txt|CSV files (*.csv)|*.csv'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 120
    Top = 56
  end
end

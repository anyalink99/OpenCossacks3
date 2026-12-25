object FormCursorCollection: TFormCursorCollection
  Left = 500
  Top = 307
  BorderStyle = bsSingle
  Caption = 'Cursor Collection'
  ClientHeight = 466
  ClientWidth = 436
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenuCursorCollection
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelCursorName: TLabel
    Left = 176
    Top = 0
    Width = 61
    Height = 13
    Caption = 'Cursor Name'
  end
  object LabelCursorBitmapFile: TLabel
    Left = 176
    Top = 48
    Width = 201
    Height = 13
    Caption = 'Cursor Icon File  (double click to select file)'
  end
  object LabelCursorId: TLabel
    Left = 312
    Top = 0
    Width = 44
    Height = 13
    Caption = 'Cursor ID'
  end
  object Label1: TLabel
    Left = 176
    Top = 233
    Width = 216
    Height = 13
    Caption = 'Cursor Texture File  (double click to select file)'
  end
  object LabelCurTextureWidth: TLabel
    Left = 316
    Top = 305
    Width = 28
    Height = 13
    Caption = 'Width'
  end
  object LabelCurTextureHeight: TLabel
    Left = 316
    Top = 346
    Width = 31
    Height = 13
    Caption = 'Height'
  end
  object Label2: TLabel
    Left = 316
    Top = 385
    Width = 32
    Height = 13
    Caption = 'Spot X'
  end
  object Label3: TLabel
    Left = 316
    Top = 424
    Width = 32
    Height = 13
    Caption = 'Spot Y'
  end
  object ListBoxCursorList: TListBox
    Left = 4
    Top = 1
    Width = 157
    Height = 392
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxCursorListClick
  end
  object BtnAddNewCursor: TButton
    Left = 7
    Top = 416
    Width = 75
    Height = 25
    Caption = 'Add Cursor'
    TabOrder = 1
    OnClick = BtnAddNewCursorClick
  end
  object BtnDeleteCursor: TButton
    Left = 87
    Top = 416
    Width = 75
    Height = 25
    Caption = 'Delete Cursor'
    TabOrder = 2
    OnClick = BtnDeleteCursorClick
  end
  object TextCursorIconFile: TStaticText
    Left = 176
    Top = 64
    Width = 256
    Height = 17
    AutoSize = False
    BorderStyle = sbsSingle
    TabOrder = 3
    OnDblClick = MainMenuSelectCursorClick
  end
  object PanelCursorIcon: TPanel
    Left = 176
    Top = 92
    Width = 132
    Height = 132
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 4
    object ImageCursorIcon: TImage
      Left = 2
      Top = 2
      Width = 128
      Height = 128
      Align = alClient
      Center = True
      Proportional = True
    end
  end
  object SpinEditCursorId: TSpinEdit
    Left = 312
    Top = 15
    Width = 121
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 5
    Value = 0
    OnExit = OnExit_DoApply
    OnKeyPress = OnKeyPress_DoApply
  end
  object EditCursorName: TEdit
    Left = 176
    Top = 16
    Width = 121
    Height = 21
    TabOrder = 6
    Text = 'EditCursorName'
    OnExit = OnExit_DoApply
    OnKeyPress = OnKeyPress_DoApply
  end
  object TextCursorTextureFile: TStaticText
    Left = 176
    Top = 249
    Width = 256
    Height = 17
    AutoSize = False
    BorderStyle = sbsSingle
    TabOrder = 7
    OnDblClick = TextCursorTextureFileDblClick
  end
  object PanelCursorTexture: TPanel
    Left = 176
    Top = 276
    Width = 132
    Height = 132
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 8
    object ImageCursorTexture: TImage
      Left = 2
      Top = 2
      Width = 128
      Height = 128
      Align = alClient
      Center = True
      Proportional = True
    end
  end
  object CheckBoxUseIconCursors: TCheckBox
    Left = 4
    Top = 398
    Width = 157
    Height = 17
    Caption = 'Use Icon Cursors'
    TabOrder = 9
    OnClick = CheckBoxUseIconCursorsClick
  end
  object ButtonTextureMatSetup: TButton
    Left = 320
    Top = 278
    Width = 105
    Height = 19
    Caption = 'Mat. Setup'
    TabOrder = 10
    OnClick = ButtonTextureMatSetupClick
  end
  object SpinEditTextureCurWidth: TSpinEdit
    Left = 316
    Top = 321
    Width = 115
    Height = 22
    MaxValue = 512
    MinValue = 2
    TabOrder = 11
    Value = 2
    OnExit = OnExit_DoApply
    OnKeyPress = OnKeyPress_DoApply
  end
  object SpinEditTextureCurHeight: TSpinEdit
    Left = 316
    Top = 362
    Width = 115
    Height = 22
    MaxValue = 512
    MinValue = 2
    TabOrder = 12
    Value = 2
    OnExit = OnExit_DoApply
    OnKeyPress = OnKeyPress_DoApply
  end
  object SpinEditSpotX: TSpinEdit
    Left = 316
    Top = 401
    Width = 115
    Height = 22
    MaxValue = 512
    MinValue = 0
    TabOrder = 13
    Value = 0
    OnExit = OnExit_DoApply
    OnKeyPress = OnKeyPress_DoApply
  end
  object SpinEditSpotY: TSpinEdit
    Left = 316
    Top = 440
    Width = 115
    Height = 22
    MaxValue = 512
    MinValue = 0
    TabOrder = 14
    Value = 0
    OnExit = OnExit_DoApply
    OnKeyPress = OnKeyPress_DoApply
  end
  object OpenDialogCursorCollection: TOpenDialog
    DefaultExt = 'collection'
    Filter = 'Cursor collection|*.collection'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 48
    Top = 184
  end
  object SaveDialogCursorCollection: TSaveDialog
    DefaultExt = 'collection'
    Filter = 'Cursor collection|*.collection'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 80
    Top = 184
  end
  object MainMenuCursorCollection: TMainMenu
    Left = 16
    Top = 184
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
    object MainMenuCursor: TMenuItem
      Caption = 'Cursor'
      object MainMenuSelectCursor: TMenuItem
        Caption = 'Select Cursor ...'
        OnClick = MainMenuSelectCursorClick
      end
    end
  end
  object OpenDialogCurFile: TOpenDialog
    DefaultExt = 'cur'
    Filter = 
      'Cursors |*.cur;*.ani|Bitmaps (32 bits)|*.bmp|All files|*.bmp;*.c' +
      'ur;*.ani'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 48
    Top = 152
  end
  object OpenPictureDialog: TOpenPictureDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    OptionsEx = [ofExNoPlacesBar]
    Left = 48
    Top = 120
  end
end

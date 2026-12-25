object CameraTrackListEditForm: TCameraTrackListEditForm
  Left = 741
  Top = 204
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'CameraTrackListEdit'
  ClientHeight = 218
  ClientWidth = 194
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object ListBoxListBoxCameraTracks: TListBox
    Left = 0
    Top = 0
    Width = 121
    Height = 185
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxListBoxCameraTracksClick
  end
  object ButtonAdd: TButton
    Left = 120
    Top = 0
    Width = 75
    Height = 25
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonAddClick
  end
  object ButtonDelete: TButton
    Left = 120
    Top = 24
    Width = 75
    Height = 25
    Caption = 'Delete'
    TabOrder = 2
    OnClick = ButtonDeleteClick
  end
  object ButtonEdit: TButton
    Left = 120
    Top = 48
    Width = 75
    Height = 25
    Caption = 'Edit'
    TabOrder = 3
    OnClick = ButtonEditClick
  end
  object ButtonClear: TButton
    Left = 120
    Top = 72
    Width = 75
    Height = 25
    Caption = 'Clear'
    TabOrder = 4
    OnClick = ButtonClearClick
  end
  object CheckBoxEnable: TCheckBox
    Left = 128
    Top = 168
    Width = 65
    Height = 17
    Caption = 'Enable'
    TabOrder = 5
    OnClick = CheckBoxEnableClick
  end
  object ButtonSetCurrent: TButton
    Left = 120
    Top = 96
    Width = 75
    Height = 25
    Caption = 'SetCurrent'
    TabOrder = 6
    OnClick = ButtonSetCurrentClick
  end
  object ButtonLoad: TButton
    Left = 16
    Top = 192
    Width = 75
    Height = 25
    Caption = 'Load'
    TabOrder = 7
    OnClick = ButtonLoadClick
  end
  object ButtonSave: TButton
    Left = 96
    Top = 192
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 8
    OnClick = ButtonSaveClick
  end
  object OpenDialog: TOpenDialog
    Filter = 'camera|*.cam'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 128
    Top = 8
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'cam'
    Filter = 'camera|*.cam'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 128
    Top = 40
  end
end

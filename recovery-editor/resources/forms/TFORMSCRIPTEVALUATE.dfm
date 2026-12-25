object FormScriptEvaluate: TFormScriptEvaluate
  Left = 423
  Top = 159
  Width = 612
  Height = 354
  Caption = 'Script Execution'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnDeactivate = FormDeactivate
  DesignSize = (
    604
    327)
  PixelsPerInch = 96
  TextHeight = 13
  object LabelHint: TLabel
    Left = 3
    Top = 0
    Width = 62
    Height = 13
    Caption = 'hint message'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGray
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object SpeedButtonStayOnTop: TSpeedButton
    Left = 91
    Top = 306
    Width = 17
    Height = 17
    Hint = 'Stay on top'
    AllowAllUp = True
    Anchors = [akLeft, akBottom]
    GroupIndex = 1
    Caption = '#'
    ParentShowHint = False
    ShowHint = True
    OnClick = SpeedButtonStayOnTopClick
  end
  object ButtonExecute: TButton
    Left = 506
    Top = 296
    Width = 91
    Height = 25
    Action = ActionExecute
    Anchors = [akRight, akBottom]
    TabOrder = 0
  end
  object CheckBoxAutoClose: TCheckBox
    Left = 8
    Top = 301
    Width = 73
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Auto Close'
    TabOrder = 1
  end
  object ButtonLoadFile: TButton
    Left = 407
    Top = 296
    Width = 91
    Height = 25
    Action = ActionLoadFile
    Anchors = [akRight, akBottom]
    TabOrder = 2
  end
  object ButtonSave: TButton
    Left = 304
    Top = 296
    Width = 91
    Height = 25
    Action = ActionSaveFile
    Anchors = [akRight, akBottom]
    TabOrder = 3
  end
  object PanelEdit: TPanel
    Left = 1
    Top = 15
    Width = 601
    Height = 277
    Anchors = [akLeft, akTop, akRight, akBottom]
    BevelOuter = bvNone
    TabOrder = 4
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'aix'
    Filter = 
      'All files (*.*)|*.*|aix files (*.aix)|*.aix|script files (*.scr)' +
      '|*.scr'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Title = 'Load script'
    Left = 24
    Top = 64
  end
  object ActionList: TActionList
    Left = 24
    Top = 32
    object ActionLoadFile: TAction
      Caption = 'Load script'
      Hint = 'Load script'
      ShortCut = 16463
      OnExecute = ActionLoadFileExecute
    end
    object ActionExecute: TAction
      Caption = 'Execute script'
      Hint = 'Execute script'
      ShortCut = 116
      OnExecute = ActionExecuteExecute
    end
    object ActionSaveFile: TAction
      Caption = 'Save script'
      Hint = 'Save script'
      ShortCut = 16467
      OnExecute = ActionSaveFileExecute
    end
    object ActionThread: TAction
      Caption = 'Execute thread'
      Hint = 'Execute thread'
      OnExecute = ActionThreadExecute
    end
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'aix'
    Filter = 
      'All files (*.*)|*.*|aix files (*.aix)|*.aix|script files (*.scr)' +
      '|*.scr'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 24
    Top = 96
  end
  object PopupMenu: TPopupMenu
    Left = 24
    Top = 127
    object PopupStayOnTop: TMenuItem
      Caption = 'StayOnTop'
      OnClick = SpeedButtonStayOnTopClick
    end
    object PopupSave: TMenuItem
      Action = ActionSaveFile
    end
    object PopupLoad: TMenuItem
      Action = ActionLoadFile
    end
    object PopupExecute: TMenuItem
      Action = ActionExecute
    end
    object PopupExecuteThread: TMenuItem
      Action = ActionThread
    end
  end
end

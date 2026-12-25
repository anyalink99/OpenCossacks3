object frmDebug: TfrmDebug
  Left = 706
  Top = 3
  Width = 522
  Height = 72
  BorderStyle = bsSizeToolWin
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object log: TListBox
    Left = 0
    Top = 0
    Width = 514
    Height = 45
    Style = lbOwnerDrawFixed
    Align = alClient
    Font.Charset = RUSSIAN_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    ItemHeight = 14
    ParentFont = False
    PopupMenu = PopupMenu
    ScrollWidth = 800
    TabOrder = 0
    OnDrawItem = logDrawItem
  end
  object PopupMenu: TPopupMenu
    AutoHotkeys = maManual
    OnPopup = PopupMenuPopup
    Left = 160
    Top = 48
    object MenuItemClearLog: TMenuItem
      Caption = 'Clear Log'
      OnClick = MenuItemClearLogClick
    end
    object MenuItemHighLight: TMenuItem
      Caption = 'HighLight'
      OnClick = MenuItemHighLightClick
    end
    object MenuItemHighLightWord: TMenuItem
      Caption = 'HighLight ...'
      OnClick = MenuItemHighLightWordClick
    end
    object MenuItemN1: TMenuItem
      Caption = '-'
    end
    object MenuItemCopyLogToClipboard: TMenuItem
      Caption = 'Copy'
      OnClick = MenuItemCopyLogToClipboardClick
    end
    object MenuItemSaveAs: TMenuItem
      Caption = 'Save as ...'
      OnClick = MenuItemSaveAsClick
    end
    object MenuItemAddDelimiter: TMenuItem
      Caption = 'Add delimiter'
      OnClick = MenuItemAddDelimiterClick
    end
    object MenuItemN4: TMenuItem
      Caption = '-'
    end
    object MenuItemFindnext: TMenuItem
      Caption = 'Find next'
      OnClick = MenuItemFindnextClick
    end
    object MenuItemFindprev: TMenuItem
      Caption = 'Find prev'
      OnClick = MenuItemFindprevClick
    end
    object MenuItemN2: TMenuItem
      Caption = '-'
    end
    object MenuItemDebugTurnOn: TMenuItem
      Caption = 'Debug Turn On'
      OnClick = MenuItemDebugTurnOnClick
    end
    object MenuItemDebugTurnOff: TMenuItem
      Caption = 'Debug Turn Off'
      OnClick = MenuItemDebugTurnOffClick
    end
    object MenuItemDebugKeys: TMenuItem
      Caption = 'Debug Keys'
    end
    object MenuItemDebugCtrlWindow: TMenuItem
      Caption = 'Debug Ctrl Window'
      OnClick = MenuItemDebugCtrlWindowClick
    end
    object MenuItemScriptExecution: TMenuItem
      Caption = 'Script Execution ...'
      OnClick = MenuItemScriptExecutionClick
    end
    object MenuItemShowProfiler: TMenuItem
      Caption = 'Show Profiler ...'
      OnClick = MenuItemShowProfilerClick
    end
    object MenuItemN3: TMenuItem
      Caption = '-'
    end
    object MenuItemStateMachinePopUpMenu: TMenuItem
      Caption = 'StateMachine'
    end
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 104
    Top = 48
  end
end

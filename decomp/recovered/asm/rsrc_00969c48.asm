bits 32
%define vaNull 0
%define vaList 1
%define vaInt8 2
%define vaInt16 3
%define vaInt32 4
%define vaExtended 5
%define vaString 6
%define vaIdent 7
%define vaFalse 8
%define vaTrue 9
%define vaBinary 10
%define vaSet 11
%define vaLString 12
%define vaNil 13
%define vaCollection 14
%define vaSingle 15
%define vaCurrency 16
%define vaDate 17
%define vaWString 18
%define vaInt64 19
%define vaUTF8String 20
    db 'TPF0'
    db 9, `TfrmDebug` ; component class
    db 8, `frmDebug` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 706
    db 3, `Top` ; property
    db vaInt8
    db 3
    db 5, `Width` ; property
    db vaInt16
    dw 522
    db 6, `Height` ; property
    db vaInt8
    db 72
    db 11, `BorderStyle` ; property
    db vaIdent
    db 13, `bsSizeToolWin` ; Ident
    db 5, `Color` ; property
    db vaIdent
    db 9, `clBtnFace` ; Ident
    db 12, `Font.Charset` ; property
    db vaIdent
    db 15, `DEFAULT_CHARSET` ; Ident
    db 10, `Font.Color` ; property
    db vaIdent
    db 12, `clWindowText` ; Ident
    db 11, `Font.Height` ; property
    db vaInt8
    db -11
    db 9, `Font.Name` ; property
    db vaString
    db 13, `MS Sans Serif` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 9, `FormStyle` ; property
    db vaIdent
    db 11, `fsStayOnTop` ; Ident
    db 14, `OldCreateOrder` ; property
    db vaFalse
    db 7, `OnClose` ; property
    db vaIdent
    db 9, `FormClose` ; Ident
    db 8, `OnCreate` ; property
    db vaIdent
    db 10, `FormCreate` ; Ident
    db 9, `OnDestroy` ; property
    db vaIdent
    db 11, `FormDestroy` ; Ident
    db 13, `PixelsPerInch` ; property
    db vaInt8
    db 96
    db 10, `TextHeight` ; property
    db vaInt8
    db 13
    db vaNull ; end properties
    db 8, `TListBox` ; component class
    db 3, `log` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 514
    db 6, `Height` ; property
    db vaInt8
    db 45
    db 5, `Style` ; property
    db vaIdent
    db 16, `lbOwnerDrawFixed` ; Ident
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 12, `Font.Charset` ; property
    db vaIdent
    db 15, `RUSSIAN_CHARSET` ; Ident
    db 10, `Font.Color` ; property
    db vaIdent
    db 7, `clBlack` ; Ident
    db 11, `Font.Height` ; property
    db vaInt8
    db -11
    db 9, `Font.Name` ; property
    db vaString
    db 11, `Courier New` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ItemHeight` ; property
    db vaInt8
    db 14
    db 10, `ParentFont` ; property
    db vaFalse
    db 9, `PopupMenu` ; property
    db vaIdent
    db 9, `PopupMenu` ; Ident
    db 11, `ScrollWidth` ; property
    db vaInt16
    dw 800
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `OnDrawItem` ; property
    db vaIdent
    db 11, `logDrawItem` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 10, `TPopupMenu` ; component class
    db 9, `PopupMenu` ; component name
    db 11, `AutoHotkeys` ; property
    db vaIdent
    db 8, `maManual` ; Ident
    db 7, `OnPopup` ; property
    db vaIdent
    db 14, `PopupMenuPopup` ; Ident
    db 4, `Left` ; property
    db vaInt16
    dw 160
    db 3, `Top` ; property
    db vaInt8
    db 48
    db vaNull ; end properties
    db 9, `TMenuItem` ; component class
    db 16, `MenuItemClearLog` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `Clear Log` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `MenuItemClearLogClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 17, `MenuItemHighLight` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `HighLight` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 22, `MenuItemHighLightClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 21, `MenuItemHighLightWord` ; component name
    db 7, `Caption` ; property
    db vaString
    db 13, `HighLight ...` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 26, `MenuItemHighLightWordClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `MenuItemN1` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 26, `MenuItemCopyLogToClipboard` ; component name
    db 7, `Caption` ; property
    db vaString
    db 4, `Copy` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 31, `MenuItemCopyLogToClipboardClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 14, `MenuItemSaveAs` ; component name
    db 7, `Caption` ; property
    db vaString
    db 11, `Save as ...` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 19, `MenuItemSaveAsClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 20, `MenuItemAddDelimiter` ; component name
    db 7, `Caption` ; property
    db vaString
    db 13, `Add delimiter` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 25, `MenuItemAddDelimiterClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `MenuItemN4` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 16, `MenuItemFindnext` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `Find next` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `MenuItemFindnextClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 16, `MenuItemFindprev` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `Find prev` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `MenuItemFindprevClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `MenuItemN2` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 19, `MenuItemDebugTurnOn` ; component name
    db 7, `Caption` ; property
    db vaString
    db 13, `Debug Turn On` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 24, `MenuItemDebugTurnOnClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 20, `MenuItemDebugTurnOff` ; component name
    db 7, `Caption` ; property
    db vaString
    db 14, `Debug Turn Off` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 25, `MenuItemDebugTurnOffClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 17, `MenuItemDebugKeys` ; component name
    db 7, `Caption` ; property
    db vaString
    db 10, `Debug Keys` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 23, `MenuItemDebugCtrlWindow` ; component name
    db 7, `Caption` ; property
    db vaString
    db 17, `Debug Ctrl Window` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 28, `MenuItemDebugCtrlWindowClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 23, `MenuItemScriptExecution` ; component name
    db 7, `Caption` ; property
    db vaString
    db 20, `Script Execution ...` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 28, `MenuItemScriptExecutionClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 20, `MenuItemShowProfiler` ; component name
    db 7, `Caption` ; property
    db vaString
    db 17, `Show Profiler ...` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 25, `MenuItemShowProfilerClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `MenuItemN3` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 29, `MenuItemStateMachinePopUpMenu` ; component name
    db 7, `Caption` ; property
    db vaString
    db 12, `StateMachine` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 11, `TSaveDialog` ; component class
    db 10, `SaveDialog` ; component name
    db 7, `Options` ; property
    db vaSet
    db 14, `ofHideReadOnly` ; set member
    db 13, `ofNoChangeDir` ; set member
    db 14, `ofEnableSizing` ; set member
    db 0 ; end set
    db 4, `Left` ; property
    db vaInt8
    db 104
    db 3, `Top` ; property
    db vaInt8
    db 48
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children

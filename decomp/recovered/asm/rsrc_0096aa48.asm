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
    db 11, `TMemoEditor` ; component class
    db 10, `MemoEditor` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 521
    db 3, `Top` ; property
    db vaInt16
    dw 189
    db 5, `Width` ; property
    db vaInt16
    dw 350
    db 6, `Height` ; property
    db vaInt16
    dw 259
    db 11, `BorderStyle` ; property
    db vaIdent
    db 13, `bsSizeToolWin` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 11, `Memo Editor` ; String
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
    db 10, `OnActivate` ; property
    db vaIdent
    db 12, `FormActivate` ; Ident
    db 7, `OnClose` ; property
    db vaIdent
    db 9, `FormClose` ; Ident
    db 8, `OnCreate` ; property
    db vaIdent
    db 10, `FormCreate` ; Ident
    db 12, `OnDeactivate` ; property
    db vaIdent
    db 14, `FormDeactivate` ; Ident
    db 13, `PixelsPerInch` ; property
    db vaInt8
    db 96
    db 10, `TextHeight` ; property
    db vaInt8
    db 13
    db vaNull ; end properties
    db 6, `TPanel` ; component class
    db 13, `PanelControls` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt16
    dw 193
    db 5, `Width` ; property
    db vaInt16
    dw 334
    db 6, `Height` ; property
    db vaInt8
    db 28
    db 5, `Align` ; property
    db vaIdent
    db 8, `alBottom` ; Ident
    db 10, `BevelInner` ; property
    db vaIdent
    db 8, `bvRaised` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 9, `bvLowered` ; Ident
    db 9, `PopupMenu` ; property
    db vaIdent
    db 9, `PopupMenu` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `DesignSize` ; property
    db vaList
    db vaInt16
    dw 334
    db vaInt8
    db 28
    db vaNull
    db vaNull ; end properties
    db 7, `TButton` ; component class
    db 11, `ButtonApply` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 257
    db 3, `Top` ; property
    db vaInt8
    db 4
    db 5, `Width` ; property
    db vaInt8
    db 75
    db 6, `Height` ; property
    db vaInt8
    db 20
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 5, `Apply` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 7, `OnClick` ; property
    db vaIdent
    db 16, `ButtonApplyClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 10, `ButtonOpen` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 4
    db 5, `Width` ; property
    db vaInt8
    db 75
    db 6, `Height` ; property
    db vaInt8
    db 20
    db 7, `Caption` ; property
    db vaString
    db 7, `Open...` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 7, `OnClick` ; property
    db vaIdent
    db 18, `PopupOpenItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 10, `ButtonSave` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 88
    db 3, `Top` ; property
    db vaInt8
    db 4
    db 5, `Width` ; property
    db vaInt8
    db 75
    db 6, `Height` ; property
    db vaInt8
    db 20
    db 7, `Caption` ; property
    db vaString
    db 7, `Save...` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 7, `OnClick` ; property
    db vaIdent
    db 18, `PopupSaveItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 5, `TMemo` ; component class
    db 4, `Memo` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 334
    db 6, `Height` ; property
    db vaInt16
    dw 193
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 10, `ScrollBars` ; property
    db vaIdent
    db 6, `ssBoth` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 8, `WordWrap` ; property
    db vaFalse
    db vaNull ; end properties
    db 0 ; end children
    db 10, `TPopupMenu` ; component class
    db 9, `PopupMenu` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 8
    db vaNull ; end properties
    db 9, `TMenuItem` ; component class
    db 13, `PopupOpenItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 7, `Open...` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 18, `PopupOpenItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 13, `PopupSaveItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 7, `Save...` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 18, `PopupSaveItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children

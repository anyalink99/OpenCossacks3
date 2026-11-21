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
    db 9, `TMainForm` ; component class
    db 8, `MainForm` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 192
    db 3, `Top` ; property
    db vaInt8
    db 115
    db 21, `HorzScrollBar.Visible` ; property
    db vaFalse
    db 21, `VertScrollBar.Visible` ; property
    db vaFalse
    db 11, `BorderIcons` ; property
    db vaSet
    db 0 ; end set
    db 11, `BorderStyle` ; property
    db vaIdent
    db 6, `bsNone` ; Ident
    db 12, `ClientHeight` ; property
    db vaInt16
    dw 129
    db 11, `ClientWidth` ; property
    db vaInt16
    dw 228
    db 5, `Color` ; property
    db vaIdent
    db 7, `clBlack` ; Ident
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
    db 14, `OldCreateOrder` ; property
    db vaFalse
    db 11, `WindowState` ; property
    db vaIdent
    db 11, `wsMaximized` ; Ident
    db 8, `OnCreate` ; property
    db vaIdent
    db 10, `FormCreate` ; Ident
    db 9, `OnDestroy` ; property
    db vaIdent
    db 11, `FormDestroy` ; Ident
    db 12, `OnMouseWheel` ; property
    db vaIdent
    db 10, `MouseWheel` ; Ident
    db 8, `OnResize` ; property
    db vaIdent
    db 10, `FormResize` ; Ident
    db 13, `PixelsPerInch` ; property
    db vaInt8
    db 96
    db 10, `TextHeight` ; property
    db vaInt8
    db 13
    db vaNull ; end properties
    db 18, `TApplicationEvents` ; component class
    db 17, `ApplicationEvents` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 192
    db 3, `Top` ; property
    db vaInt8
    db 16
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children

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
    db 16, `TFrmScriptFields` ; component class
    db 15, `FrmScriptFields` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 300
    db 3, `Top` ; property
    db vaInt16
    dw 184
    db 5, `Width` ; property
    db vaInt16
    dw 478
    db 6, `Height` ; property
    db vaInt16
    dw 201
    db 11, `BorderIcons` ; property
    db vaSet
    db 0 ; end set
    db 11, `BorderStyle` ; property
    db vaIdent
    db 13, `bsSizeToolWin` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 15, `FrmScriptFields` ; String
    db 5, `Color` ; property
    db vaIdent
    db 9, `clBtnFace` ; Ident
    db 21, `Constraints.MinHeight` ; property
    db vaInt16
    dw 150
    db 20, `Constraints.MinWidth` ; property
    db vaInt16
    dw 300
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
    db 12, `OnDeactivate` ; property
    db vaIdent
    db 14, `FormDeactivate` ; Ident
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
    db 8, `TListBox` ; component class
    db 11, `lbAllFields` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 21
    db 5, `Width` ; property
    db vaInt16
    dw 462
    db 6, `Height` ; property
    db vaInt16
    dw 142
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 5, `Color` ; property
    db vaIdent
    db 8, `clSilver` ; Ident
    db 10, `ItemHeight` ; property
    db vaInt8
    db 13
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `OnDblClick` ; property
    db vaIdent
    db 19, `lbAllFieldsDblClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 14, `PanelEditField` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 462
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 5, `Align` ; property
    db vaIdent
    db 5, `alTop` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db vaNull ; end properties
    db 5, `TEdit` ; component class
    db 14, `EditFieldsText` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 420
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 10, `BevelInner` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 5, `Color` ; property
    db vaIdent
    db 8, `clSilver` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 4, `Text` ; property
    db vaString
    db 14, `EditFieldsText` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 20, `EditFieldsTextChange` ; Ident
    db 9, `OnKeyDown` ; property
    db vaIdent
    db 21, `EditFieldsTextKeyDown` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children

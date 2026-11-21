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
    db 16, `TformHelloScreen` ; component class
    db 15, `formHelloScreen` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt16
    dw 186
    db 15, `AlphaBlendValue` ; property
    db vaInt8
    db 50
    db 11, `BorderStyle` ; property
    db vaIdent
    db 6, `bsNone` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 15, `formHelloScreen` ; String
    db 12, `ClientHeight` ; property
    db vaInt16
    dw 193
    db 11, `ClientWidth` ; property
    db vaInt16
    dw 277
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
    db 7, `OnPaint` ; property
    db vaIdent
    db 9, `FormPaint` ; Ident
    db 13, `PixelsPerInch` ; property
    db vaInt8
    db 96
    db 10, `TextHeight` ; property
    db vaInt8
    db 13
    db vaNull ; end properties
    db 6, `TImage` ; component class
    db 5, `Image` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 277
    db 6, `Height` ; property
    db vaInt16
    dw 193
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children

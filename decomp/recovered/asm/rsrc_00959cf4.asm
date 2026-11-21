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
    db 14, `TAIXArgsEditor` ; component class
    db 13, `AIXArgsEditor` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 521
    db 3, `Top` ; property
    db vaInt16
    dw 189
    db 5, `Width` ; property
    db vaInt16
    dw 358
    db 6, `Height` ; property
    db vaInt16
    dw 258
    db 11, `BorderStyle` ; property
    db vaIdent
    db 13, `bsSizeToolWin` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 20, `AIX Arguments Editor` ; String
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
    db 13, `PixelsPerInch` ; property
    db vaInt8
    db 96
    db 10, `TextHeight` ; property
    db vaInt8
    db 13
    db vaNull ; end properties
    db 11, `TStringGrid` ; component class
    db 10, `StringGrid` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 350
    db 6, `Height` ; property
    db vaInt16
    dw 203
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 8, `ColCount` ; property
    db vaInt8
    db 4
    db 15, `DefaultColWidth` ; property
    db vaInt8
    db 23
    db 16, `DefaultRowHeight` ; property
    db vaInt8
    db 16
    db 8, `RowCount` ; property
    db vaInt8
    db 2
    db 7, `Options` ; property
    db vaSet
    db 15, `goFixedVertLine` ; set member
    db 15, `goFixedHorzLine` ; set member
    db 10, `goVertLine` ; set member
    db 10, `goHorzLine` ; set member
    db 11, `goRowSizing` ; set member
    db 11, `goColSizing` ; set member
    db 11, `goRowSelect` ; set member
    db 15, `goThumbTracking` ; set member
    db 0 ; end set
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `OnDblClick` ; property
    db vaIdent
    db 18, `StringGridDblClick` ; Ident
    db 9, `ColWidths` ; property
    db vaList
    db vaInt8
    db 23
    db vaInt8
    db 95
    db vaInt8
    db 87
    db vaInt16
    dw 130
    db vaNull
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 13, `PanelControls` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt16
    dw 203
    db 5, `Width` ; property
    db vaInt16
    dw 350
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
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db vaNull ; end properties
    db 7, `TButton` ; component class
    db 13, `ButtonRefresh` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 9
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
    db 7, `Refresh` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 7, `OnClick` ; property
    db vaIdent
    db 18, `ButtonRefreshClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 13, `ButtonWatcher` ; component name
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
    db 14, `Watch value...` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 7, `OnClick` ; property
    db vaIdent
    db 18, `StringGridDblClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children

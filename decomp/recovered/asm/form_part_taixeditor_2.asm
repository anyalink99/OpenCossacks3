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
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TSaveDialog` ; component class
    db 10, `SaveDialog` ; component name
    db 10, `DefaultExt` ; property
    db vaString
    db 3, `aix` ; String
    db 6, `Filter` ; property
    db vaString
    db 37, `AIX (*.aix)|*.aix|All Files (*.*)|*.*` ; String
    db 7, `Options` ; property
    db vaSet
    db 14, `ofHideReadOnly` ; set member
    db 13, `ofNoChangeDir` ; set member
    db 14, `ofEnableSizing` ; set member
    db 0 ; end set
    db 4, `Left` ; property
    db vaInt8
    db 48
    db 3, `Top` ; property
    db vaInt16
    dw 160
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TOpenDialog` ; component class
    db 10, `OpenDialog` ; component name
    db 10, `DefaultExt` ; property
    db vaString
    db 3, `aix` ; String
    db 6, `Filter` ; property
    db vaString
    db 37, `AIX (*.aix)|*.aix|All Files (*.*)|*.*` ; String
    db 7, `Options` ; property
    db vaSet
    db 14, `ofHideReadOnly` ; set member
    db 13, `ofNoChangeDir` ; set member
    db 14, `ofEnableSizing` ; set member
    db 0 ; end set
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 160
    db vaNull ; end properties
    db 0 ; end children
    db 10, `TPopupMenu` ; component class
    db 9, `PopupMenu` ; component name
    db 6, `Images` ; property
    db vaIdent
    db 9, `ImageList` ; Ident
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 200
    db vaNull ; end properties
    db 9, `TMenuItem` ; component class
    db 15, `MoveUpPopupMenu` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 4, `ACUp` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 17, `MoveDownPopupMenu` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 6, `ACDown` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 11, `N4PopupMenu` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 17, `AddStatePopupMenu` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 10, `ACAddState` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 17, `DelStatePopupMenu` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 10, `ACDelState` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 12, `Delete State` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 22, `CompileScriptPopupMenu` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 15, `ACCompileScript` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 11, `TFindDialog` ; component class
    db 10, `FindDialog` ; component name
    db 7, `Options` ; property
    db vaSet
    db 6, `frDown` ; set member
    db 10, `frFindNext` ; set member
    db 12, `frHideUpDown` ; set member
    db 0 ; end set
    db 6, `OnFind` ; property
    db vaIdent
    db 26, `FindDialogFindInAllScripts` ; Ident
    db 4, `Left` ; property
    db vaInt16
    dw 800
    db 3, `Top` ; property
    db vaInt8
    db 8
    db vaNull ; end properties
    db 0 ; end children
    db 14, `TReplaceDialog` ; component class
    db 13, `ReplaceDialog` ; component name
    db 9, `OnReplace` ; property
    db vaIdent
    db 20, `ReplaceDialogReplace` ; Ident
    db 4, `Left` ; property
    db vaInt16
    dw 840
    db 3, `Top` ; property
    db vaInt8
    db 8
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children

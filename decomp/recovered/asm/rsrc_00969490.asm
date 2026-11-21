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
    db 18, `TFormStateMachines` ; component class
    db 17, `FormStateMachines` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 210
    db 3, `Top` ; property
    db vaInt16
    dw 180
    db 5, `Width` ; property
    db vaInt16
    dw 300
    db 6, `Height` ; property
    db vaInt16
    dw 308
    db 11, `BorderStyle` ; property
    db vaIdent
    db 13, `bsSizeToolWin` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 17, `StateMachines ...` ; String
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
    db 8, `TListBox` ; component class
    db 20, `ListBoxStateMachines` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 17
    db 5, `Width` ; property
    db vaInt16
    dw 292
    db 6, `Height` ; property
    db vaInt16
    dw 214
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 10, `ItemHeight` ; property
    db vaInt8
    db 13
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `OnDblClick` ; property
    db vaIdent
    db 28, `ListBoxStateMachinesDblClick` ; Ident
    db 9, `OnKeyDown` ; property
    db vaIdent
    db 27, `ListBoxStateMachinesKeyDown` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TStaticText` ; component class
    db 23, `StaticTextStateMachines` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 292
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 5, `Align` ; property
    db vaIdent
    db 5, `alTop` ; Ident
    db 11, `BorderStyle` ; property
    db vaIdent
    db 9, `sbsSunken` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 18, ` StateMachines ...` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 9, `PanelEdit` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt16
    dw 231
    db 5, `Width` ; property
    db vaInt16
    dw 292
    db 6, `Height` ; property
    db vaInt8
    db 50
    db 5, `Align` ; property
    db vaIdent
    db 8, `alBottom` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 10, `DesignSize` ; property
    db vaList
    db vaInt16
    dw 292
    db vaInt8
    db 50
    db vaNull
    db vaNull ; end properties
    db 12, `TSpeedButton` ; component class
    db 20, `SpeedButtonStayOnTop` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 1
    db 3, `Top` ; property
    db vaInt8
    db 8
    db 5, `Width` ; property
    db vaInt8
    db 15
    db 6, `Height` ; property
    db vaInt8
    db 14
    db 4, `Hint` ; property
    db vaString
    db 11, `Stay on top` ; String
    db 10, `AllowAllUp` ; property
    db vaTrue
    db 10, `GroupIndex` ; property
    db vaInt8
    db 1
    db 4, `Down` ; property
    db vaTrue
    db 7, `Caption` ; property
    db vaString
    db 1, `#` ; String
    db 14, `ParentShowHint` ; property
    db vaFalse
    db 8, `ShowHint` ; property
    db vaTrue
    db 7, `OnClick` ; property
    db vaIdent
    db 25, `SpeedButtonStayOnTopClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 10, `ButtonEdit` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 246
    db 3, `Top` ; property
    db vaInt8
    db 6
    db 5, `Width` ; property
    db vaInt8
    db 43
    db 6, `Height` ; property
    db vaInt8
    db 19
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 7, `Edit...` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 7, `OnClick` ; property
    db vaIdent
    db 15, `ButtonEditClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 18, `ButtonReloadGlobal` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 16
    db 3, `Top` ; property
    db vaInt8
    db 6
    db 5, `Width` ; property
    db vaInt8
    db 40
    db 6, `Height` ; property
    db vaInt8
    db 19
    db 7, `Caption` ; property
    db vaString
    db 6, `reload` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 7, `OnClick` ; property
    db vaIdent
    db 23, `ButtonReloadGlobalClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 15, `ButtonWatchVars` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 60
    db 3, `Top` ; property
    db vaInt8
    db 6
    db 5, `Width` ; property
    db vaInt8
    db 40
    db 6, `Height` ; property
    db vaInt8
    db 19
    db 7, `Caption` ; property
    db vaString
    db 7, `vars...` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 7, `OnClick` ; property
    db vaIdent
    db 20, `ButtonWatchVarsClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 17, `ButtonWatchConsts` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 60
    db 3, `Top` ; property
    db vaInt8
    db 30
    db 5, `Width` ; property
    db vaInt8
    db 40
    db 6, `Height` ; property
    db vaInt8
    db 19
    db 7, `Caption` ; property
    db vaString
    db 8, `consts..` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db 7, `OnClick` ; property
    db vaIdent
    db 22, `ButtonWatchConstsClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 13, `CheckBoxArray` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 104
    db 3, `Top` ; property
    db vaInt8
    db 8
    db 5, `Width` ; property
    db vaInt8
    db 33
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 4, `Arr.` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 4
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 22, `CheckBoxExcludePrivate` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 104
    db 3, `Top` ; property
    db vaInt8
    db 32
    db 5, `Width` ; property
    db vaInt8
    db 49
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 6, `Ex.Pr.` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 5
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 13, `CheckBoxModal` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 160
    db 3, `Top` ; property
    db vaInt8
    db 8
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 9, `Alignment` ; property
    db vaIdent
    db 13, `taLeftJustify` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 8, `Mod.Win.` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 6
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 22, `CheckBoxSeparateWindow` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 160
    db 3, `Top` ; property
    db vaInt8
    db 32
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 9, `Alignment` ; property
    db vaIdent
    db 13, `taLeftJustify` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 8, `Sep.Win.` ; String
    db 7, `Checked` ; property
    db vaTrue
    db 5, `State` ; property
    db vaIdent
    db 9, `cbChecked` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 7
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 12, `ButtonLibsrc` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 16
    db 3, `Top` ; property
    db vaInt8
    db 30
    db 5, `Width` ; property
    db vaInt8
    db 40
    db 6, `Height` ; property
    db vaInt8
    db 19
    db 7, `Caption` ; property
    db vaString
    db 10, `lib.src...` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 8
    db 7, `OnClick` ; property
    db vaIdent
    db 17, `ButtonLibsrcClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children

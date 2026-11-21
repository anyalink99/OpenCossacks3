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
    db 19, `TFormScriptEvaluate` ; component class
    db 18, `FormScriptEvaluate` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 423
    db 3, `Top` ; property
    db vaInt16
    dw 159
    db 5, `Width` ; property
    db vaInt16
    dw 612
    db 6, `Height` ; property
    db vaInt16
    dw 354
    db 7, `Caption` ; property
    db vaString
    db 16, `Script Execution` ; String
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
    db 14, `OldCreateOrder` ; property
    db vaFalse
    db 8, `Position` ; property
    db vaIdent
    db 14, `poScreenCenter` ; Ident
    db 8, `ShowHint` ; property
    db vaTrue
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
    db 10, `DesignSize` ; property
    db vaList
    db vaInt16
    dw 604
    db vaInt16
    dw 327
    db vaNull
    db 13, `PixelsPerInch` ; property
    db vaInt8
    db 96
    db 10, `TextHeight` ; property
    db vaInt8
    db 13
    db vaNull ; end properties
    db 6, `TLabel` ; component class
    db 9, `LabelHint` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 3
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 62
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 7, `Caption` ; property
    db vaString
    db 12, `hint message` ; String
    db 12, `Font.Charset` ; property
    db vaIdent
    db 15, `DEFAULT_CHARSET` ; Ident
    db 10, `Font.Color` ; property
    db vaIdent
    db 6, `clGray` ; Ident
    db 11, `Font.Height` ; property
    db vaInt8
    db -11
    db 9, `Font.Name` ; property
    db vaString
    db 13, `MS Sans Serif` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db vaNull ; end properties
    db 0 ; end children
    db 12, `TSpeedButton` ; component class
    db 20, `SpeedButtonStayOnTop` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 91
    db 3, `Top` ; property
    db vaInt16
    dw 306
    db 5, `Width` ; property
    db vaInt8
    db 17
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 4, `Hint` ; property
    db vaString
    db 11, `Stay on top` ; String
    db 10, `AllowAllUp` ; property
    db vaTrue
    db 7, `Anchors` ; property
    db vaSet
    db 6, `akLeft` ; set member
    db 8, `akBottom` ; set member
    db 0 ; end set
    db 10, `GroupIndex` ; property
    db vaInt8
    db 1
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
    db 13, `ButtonExecute` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 506
    db 3, `Top` ; property
    db vaInt16
    dw 296
    db 5, `Width` ; property
    db vaInt8
    db 91
    db 6, `Height` ; property
    db vaInt8
    db 25
    db 6, `Action` ; property
    db vaIdent
    db 13, `ActionExecute` ; Ident
    db 7, `Anchors` ; property
    db vaSet
    db 7, `akRight` ; set member
    db 8, `akBottom` ; set member
    db 0 ; end set
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 17, `CheckBoxAutoClose` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 301
    db 5, `Width` ; property
    db vaInt8
    db 73
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Anchors` ; property
    db vaSet
    db 6, `akLeft` ; set member
    db 8, `akBottom` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 10, `Auto Close` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 14, `ButtonLoadFile` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 407
    db 3, `Top` ; property
    db vaInt16
    dw 296
    db 5, `Width` ; property
    db vaInt8
    db 91
    db 6, `Height` ; property
    db vaInt8
    db 25
    db 6, `Action` ; property
    db vaIdent
    db 14, `ActionLoadFile` ; Ident
    db 7, `Anchors` ; property
    db vaSet
    db 7, `akRight` ; set member
    db 8, `akBottom` ; set member
    db 0 ; end set
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 10, `ButtonSave` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 304
    db 3, `Top` ; property
    db vaInt16
    dw 296
    db 5, `Width` ; property
    db vaInt8
    db 91
    db 6, `Height` ; property
    db vaInt8
    db 25
    db 6, `Action` ; property
    db vaIdent
    db 14, `ActionSaveFile` ; Ident
    db 7, `Anchors` ; property
    db vaSet
    db 7, `akRight` ; set member
    db 8, `akBottom` ; set member
    db 0 ; end set
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 9, `PanelEdit` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 1
    db 3, `Top` ; property
    db vaInt8
    db 15
    db 5, `Width` ; property
    db vaInt16
    dw 601
    db 6, `Height` ; property
    db vaInt16
    dw 277
    db 7, `Anchors` ; property
    db vaSet
    db 6, `akLeft` ; set member
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 8, `akBottom` ; set member
    db 0 ; end set
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 4
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TOpenDialog` ; component class
    db 10, `OpenDialog` ; component name
    db 10, `DefaultExt` ; property
    db vaString
    db 3, `aix` ; String
    db 6, `Filter` ; property
    db vaString
    db 70, `All files (*.*)|*.*|aix files (*.aix)|*.aix|script files (*.scr)|*.scr` ; String
    db 7, `Options` ; property
    db vaSet
    db 14, `ofHideReadOnly` ; set member
    db 13, `ofNoChangeDir` ; set member
    db 14, `ofEnableSizing` ; set member
    db 0 ; end set
    db 5, `Title` ; property
    db vaString
    db 11, `Load script` ; String
    db 4, `Left` ; property
    db vaInt8
    db 24
    db 3, `Top` ; property
    db vaInt8
    db 64
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TActionList` ; component class
    db 10, `ActionList` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 24
    db 3, `Top` ; property
    db vaInt8
    db 32
    db vaNull ; end properties
    db 7, `TAction` ; component class
    db 14, `ActionLoadFile` ; component name
    db 7, `Caption` ; property
    db vaString
    db 11, `Load script` ; String
    db 4, `Hint` ; property
    db vaString
    db 11, `Load script` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16463
    db 9, `OnExecute` ; property
    db vaIdent
    db 21, `ActionLoadFileExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 13, `ActionExecute` ; component name
    db 7, `Caption` ; property
    db vaString
    db 14, `Execute script` ; String
    db 4, `Hint` ; property
    db vaString
    db 14, `Execute script` ; String
    db 8, `ShortCut` ; property
    db vaInt8
    db 116
    db 9, `OnExecute` ; property
    db vaIdent
    db 20, `ActionExecuteExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 14, `ActionSaveFile` ; component name
    db 7, `Caption` ; property
    db vaString
    db 11, `Save script` ; String
    db 4, `Hint` ; property
    db vaString
    db 11, `Save script` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16467
    db 9, `OnExecute` ; property
    db vaIdent
    db 21, `ActionSaveFileExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 12, `ActionThread` ; component name
    db 7, `Caption` ; property
    db vaString
    db 14, `Execute thread` ; String
    db 4, `Hint` ; property
    db vaString
    db 14, `Execute thread` ; String
    db 9, `OnExecute` ; property
    db vaIdent
    db 19, `ActionThreadExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 11, `TSaveDialog` ; component class
    db 10, `SaveDialog` ; component name
    db 10, `DefaultExt` ; property
    db vaString
    db 3, `aix` ; String
    db 6, `Filter` ; property
    db vaString
    db 70, `All files (*.*)|*.*|aix files (*.aix)|*.aix|script files (*.scr)|*.scr` ; String
    db 7, `Options` ; property
    db vaSet
    db 14, `ofHideReadOnly` ; set member
    db 13, `ofNoChangeDir` ; set member
    db 14, `ofEnableSizing` ; set member
    db 0 ; end set
    db 4, `Left` ; property
    db vaInt8
    db 24
    db 3, `Top` ; property
    db vaInt8
    db 96
    db vaNull ; end properties
    db 0 ; end children
    db 10, `TPopupMenu` ; component class
    db 9, `PopupMenu` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 24
    db 3, `Top` ; property
    db vaInt8
    db 127
    db vaNull ; end properties
    db 9, `TMenuItem` ; component class
    db 14, `PopupStayOnTop` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `StayOnTop` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 25, `SpeedButtonStayOnTopClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 9, `PopupSave` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 14, `ActionSaveFile` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 9, `PopupLoad` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 14, `ActionLoadFile` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 12, `PopupExecute` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 13, `ActionExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 18, `PopupExecuteThread` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 12, `ActionThread` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children

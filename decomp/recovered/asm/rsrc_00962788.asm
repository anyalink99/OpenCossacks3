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
    db 12, `TFormDbgCtrl` ; component class
    db 11, `FormDbgCtrl` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 206
    db 3, `Top` ; property
    db vaInt8
    db 115
    db 11, `BorderStyle` ; property
    db vaIdent
    db 12, `bsToolWindow` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 11, `FormDbgCtrl` ; String
    db 12, `ClientHeight` ; property
    db vaInt16
    dw 702
    db 11, `ClientWidth` ; property
    db vaInt16
    dw 315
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
    db 9, `TGroupBox` ; component class
    db 18, `GroupBoxgDbgFloat0` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 8
    db 5, `Width` ; property
    db vaInt16
    dw 301
    db 6, `Height` ; property
    db vaInt8
    db 77
    db 7, `Caption` ; property
    db vaString
    db 10, `gDbgFloat0` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db vaNull ; end properties
    db 5, `TEdit` ; component class
    db 14, `EditgDbgFloat0` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 18
    db 5, `Width` ; property
    db vaInt16
    dw 284
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 4, `Text` ; property
    db vaString
    db 3, `0.5` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 19, `EditgDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TTrackBar` ; component class
    db 17, `TrackBarDbgFloat0` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 75
    db 3, `Top` ; property
    db vaInt8
    db 41
    db 5, `Width` ; property
    db vaInt16
    dw 150
    db 6, `Height` ; property
    db vaInt8
    db 33
    db 3, `Max` ; property
    db vaInt16
    dw 1000
    db 9, `Frequency` ; property
    db vaInt8
    db 50
    db 8, `Position` ; property
    db vaInt16
    dw 500
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 11, `ThumbLength` ; property
    db vaInt8
    db 10
    db 9, `TickMarks` ; property
    db vaIdent
    db 6, `tmBoth` ; Ident
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat0Min` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 4, `Text` ; property
    db vaString
    db 3, `0.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat0Max` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 227
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db 4, `Text` ; property
    db vaString
    db 3, `1.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TGroupBox` ; component class
    db 18, `GroupBoxgDbgFloat1` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 88
    db 5, `Width` ; property
    db vaInt16
    dw 301
    db 6, `Height` ; property
    db vaInt8
    db 77
    db 7, `Caption` ; property
    db vaString
    db 10, `gDbgFloat1` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db vaNull ; end properties
    db 5, `TEdit` ; component class
    db 14, `EditgDbgFloat1` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 1
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 18
    db 5, `Width` ; property
    db vaInt16
    dw 284
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 4, `Text` ; property
    db vaString
    db 3, `0.5` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 19, `EditgDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TTrackBar` ; component class
    db 17, `TrackBarDbgFloat1` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 1
    db 4, `Left` ; property
    db vaInt8
    db 75
    db 3, `Top` ; property
    db vaInt8
    db 41
    db 5, `Width` ; property
    db vaInt16
    dw 150
    db 6, `Height` ; property
    db vaInt8
    db 33
    db 3, `Max` ; property
    db vaInt16
    dw 1000
    db 9, `Frequency` ; property
    db vaInt8
    db 50
    db 8, `Position` ; property
    db vaInt16
    dw 500
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 11, `ThumbLength` ; property
    db vaInt8
    db 10
    db 9, `TickMarks` ; property
    db vaIdent
    db 6, `tmBoth` ; Ident
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat1Min` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 1
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 4, `Text` ; property
    db vaString
    db 3, `0.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat1Max` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 1
    db 4, `Left` ; property
    db vaInt16
    dw 227
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db 4, `Text` ; property
    db vaString
    db 3, `1.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TGroupBox` ; component class
    db 18, `GroupBoxgDbgFloat2` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 168
    db 5, `Width` ; property
    db vaInt16
    dw 301
    db 6, `Height` ; property
    db vaInt8
    db 77
    db 7, `Caption` ; property
    db vaString
    db 10, `gDbgFloat2` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db vaNull ; end properties
    db 5, `TEdit` ; component class
    db 14, `EditgDbgFloat2` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 2
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 18
    db 5, `Width` ; property
    db vaInt16
    dw 284
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 4, `Text` ; property
    db vaString
    db 3, `0.5` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 19, `EditgDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TTrackBar` ; component class
    db 17, `TrackBarDbgFloat2` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 2
    db 4, `Left` ; property
    db vaInt8
    db 75
    db 3, `Top` ; property
    db vaInt8
    db 41
    db 5, `Width` ; property
    db vaInt16
    dw 150
    db 6, `Height` ; property
    db vaInt8
    db 33
    db 3, `Max` ; property
    db vaInt16
    dw 1000
    db 9, `Frequency` ; property
    db vaInt8
    db 50
    db 8, `Position` ; property
    db vaInt16
    dw 500
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 11, `ThumbLength` ; property
    db vaInt8
    db 10
    db 9, `TickMarks` ; property
    db vaIdent
    db 6, `tmBoth` ; Ident
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat2Min` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 2
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 4, `Text` ; property
    db vaString
    db 3, `0.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat2Max` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 2
    db 4, `Left` ; property
    db vaInt16
    dw 227
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db 4, `Text` ; property
    db vaString
    db 3, `1.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TGroupBox` ; component class
    db 18, `GroupBoxgDbgFloat3` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 248
    db 5, `Width` ; property
    db vaInt16
    dw 301
    db 6, `Height` ; property
    db vaInt8
    db 77
    db 7, `Caption` ; property
    db vaString
    db 10, `gDbgFloat3` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db vaNull ; end properties
    db 5, `TEdit` ; component class
    db 14, `EditgDbgFloat3` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 3
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 18
    db 5, `Width` ; property
    db vaInt16
    dw 284
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 4, `Text` ; property
    db vaString
    db 3, `0.5` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 19, `EditgDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TTrackBar` ; component class
    db 17, `TrackBarDbgFloat3` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 3
    db 4, `Left` ; property
    db vaInt8
    db 75
    db 3, `Top` ; property
    db vaInt8
    db 41
    db 5, `Width` ; property
    db vaInt16
    dw 150
    db 6, `Height` ; property
    db vaInt8
    db 33
    db 3, `Max` ; property
    db vaInt16
    dw 1000
    db 9, `Frequency` ; property
    db vaInt8
    db 50
    db 8, `Position` ; property
    db vaInt16
    dw 500
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 11, `ThumbLength` ; property
    db vaInt8
    db 10
    db 9, `TickMarks` ; property
    db vaIdent
    db 6, `tmBoth` ; Ident
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat3Min` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 3
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 4, `Text` ; property
    db vaString
    db 3, `0.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat3Max` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 3
    db 4, `Left` ; property
    db vaInt16
    dw 227
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db 4, `Text` ; property
    db vaString
    db 3, `1.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TGroupBox` ; component class
    db 18, `GroupBoxgDbgFloat4` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 328
    db 5, `Width` ; property
    db vaInt16
    dw 301
    db 6, `Height` ; property
    db vaInt8
    db 77
    db 7, `Caption` ; property
    db vaString
    db 10, `gDbgFloat4` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 4
    db vaNull ; end properties
    db 5, `TEdit` ; component class
    db 14, `EditgDbgFloat4` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 4
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 18
    db 5, `Width` ; property
    db vaInt16
    dw 284
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 4, `Text` ; property
    db vaString
    db 3, `0.5` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 19, `EditgDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TTrackBar` ; component class
    db 17, `TrackBarDbgFloat4` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 4
    db 4, `Left` ; property
    db vaInt8
    db 75
    db 3, `Top` ; property
    db vaInt8
    db 41
    db 5, `Width` ; property
    db vaInt16
    dw 150
    db 6, `Height` ; property
    db vaInt8
    db 33
    db 3, `Max` ; property
    db vaInt16
    dw 1000
    db 9, `Frequency` ; property
    db vaInt8
    db 50
    db 8, `Position` ; property
    db vaInt16
    dw 500
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 11, `ThumbLength` ; property
    db vaInt8
    db 10
    db 9, `TickMarks` ; property
    db vaIdent
    db 6, `tmBoth` ; Ident
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat4Min` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 4
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 4, `Text` ; property
    db vaString
    db 3, `0.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat4Max` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 4
    db 4, `Left` ; property
    db vaInt16
    dw 227
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db 4, `Text` ; property
    db vaString
    db 3, `1.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TGroupBox` ; component class
    db 18, `GroupBoxgDbgFloat5` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 408
    db 5, `Width` ; property
    db vaInt16
    dw 301
    db 6, `Height` ; property
    db vaInt8
    db 77
    db 7, `Caption` ; property
    db vaString
    db 10, `gDbgFloat5` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 5
    db vaNull ; end properties
    db 5, `TEdit` ; component class
    db 14, `EditgDbgFloat5` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 5
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 18
    db 5, `Width` ; property
    db vaInt16
    dw 284
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 4, `Text` ; property
    db vaString
    db 3, `0.5` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 19, `EditgDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TTrackBar` ; component class
    db 17, `TrackBarDbgFloat5` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 5
    db 4, `Left` ; property
    db vaInt8
    db 75
    db 3, `Top` ; property
    db vaInt8
    db 41
    db 5, `Width` ; property
    db vaInt16
    dw 150
    db 6, `Height` ; property
    db vaInt8
    db 33
    db 3, `Max` ; property
    db vaInt16
    dw 1000
    db 9, `Frequency` ; property
    db vaInt8
    db 50
    db 8, `Position` ; property
    db vaInt16
    dw 500
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 11, `ThumbLength` ; property
    db vaInt8
    db 10
    db 9, `TickMarks` ; property
    db vaIdent
    db 6, `tmBoth` ; Ident
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat5Min` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 5
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 4, `Text` ; property
    db vaString
    db 3, `0.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat5Max` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 5
    db 4, `Left` ; property
    db vaInt16
    dw 227
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db 4, `Text` ; property
    db vaString
    db 3, `1.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TGroupBox` ; component class
    db 18, `GroupBoxgDbgFloat6` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 488
    db 5, `Width` ; property
    db vaInt16
    dw 301
    db 6, `Height` ; property
    db vaInt8
    db 77
    db 7, `Caption` ; property
    db vaString
    db 10, `gDbgFloat6` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 6
    db vaNull ; end properties
    db 5, `TEdit` ; component class
    db 14, `EditgDbgFloat6` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 6
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 18
    db 5, `Width` ; property
    db vaInt16
    dw 284
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 4, `Text` ; property
    db vaString
    db 3, `0.5` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 19, `EditgDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TTrackBar` ; component class
    db 17, `TrackBarDbgFloat6` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 6
    db 4, `Left` ; property
    db vaInt8
    db 75
    db 3, `Top` ; property
    db vaInt8
    db 41
    db 5, `Width` ; property
    db vaInt16
    dw 150
    db 6, `Height` ; property
    db vaInt8
    db 33
    db 3, `Max` ; property
    db vaInt16
    dw 1000
    db 9, `Frequency` ; property
    db vaInt8
    db 50
    db 8, `Position` ; property
    db vaInt16
    dw 500
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 11, `ThumbLength` ; property
    db vaInt8
    db 10
    db 9, `TickMarks` ; property
    db vaIdent
    db 6, `tmBoth` ; Ident
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat6Min` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 6
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 4, `Text` ; property
    db vaString
    db 3, `0.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat6Max` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 6
    db 4, `Left` ; property
    db vaInt16
    dw 227
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db 4, `Text` ; property
    db vaString
    db 3, `1.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TGroupBox` ; component class
    db 18, `GroupBoxgDbgFloat7` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 568
    db 5, `Width` ; property
    db vaInt16
    dw 301
    db 6, `Height` ; property
    db vaInt8
    db 77
    db 7, `Caption` ; property
    db vaString
    db 10, `gDbgFloat7` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 7
    db vaNull ; end properties
    db 5, `TEdit` ; component class
    db 14, `EditgDbgFloat7` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 7
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 18
    db 5, `Width` ; property
    db vaInt16
    dw 284
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 4, `Text` ; property
    db vaString
    db 3, `0.5` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 19, `EditgDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TTrackBar` ; component class
    db 17, `TrackBarDbgFloat7` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 7
    db 4, `Left` ; property
    db vaInt8
    db 75
    db 3, `Top` ; property
    db vaInt8
    db 41
    db 5, `Width` ; property
    db vaInt16
    dw 150
    db 6, `Height` ; property
    db vaInt8
    db 33
    db 3, `Max` ; property
    db vaInt16
    dw 1000
    db 9, `Frequency` ; property
    db vaInt8
    db 50
    db 8, `Position` ; property
    db vaInt16
    dw 500
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 11, `ThumbLength` ; property
    db vaInt8
    db 10
    db 9, `TickMarks` ; property
    db vaIdent
    db 6, `tmBoth` ; Ident
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat7Min` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 7
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 4, `Text` ; property
    db vaString
    db 3, `0.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 17, `EditgDbgFloat7Max` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 7
    db 4, `Left` ; property
    db vaInt16
    dw 227
    db 3, `Top` ; property
    db vaInt8
    db 47
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db 4, `Text` ; property
    db vaString
    db 3, `1.0` ; String
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `TrackBarDbgFloatChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 17, `EditFloatKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 17, `CheckBoxgDbgBool0` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 648
    db 5, `Width` ; property
    db vaInt8
    db 81
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 9, `gDbgBool0` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 8
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `CheckBoxgDbgBoolClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 17, `CheckBoxgDbgBool1` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 1
    db 4, `Left` ; property
    db vaInt8
    db 88
    db 3, `Top` ; property
    db vaInt16
    dw 648
    db 5, `Width` ; property
    db vaInt8
    db 73
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 9, `gDbgBool1` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 9
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `CheckBoxgDbgBoolClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 17, `CheckBoxgDbgBool2` ; component name
    db 3, `Tag` ; property
    db vaInt8
    db 2
    db 4, `Left` ; property
    db vaInt16
    dw 168
    db 3, `Top` ; property
    db vaInt16
    dw 648
    db 5, `Width` ; property
    db vaInt8
    db 73
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 9, `gDbgBool2` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 10
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `CheckBoxgDbgBoolClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 17, `CheckBoxgDbgBool3` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 240
    db 3, `Top` ; property
    db vaInt16
    dw 648
    db 5, `Width` ; property
    db vaInt8
    db 73
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 9, `gDbgBool3` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 11
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `CheckBoxgDbgBoolClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 17, `CheckBoxgDbgBool4` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt16
    dw 672
    db 5, `Width` ; property
    db vaInt8
    db 73
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 9, `gDbgBool4` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 12
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `CheckBoxgDbgBoolClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 17, `CheckBoxgDbgBool5` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 88
    db 3, `Top` ; property
    db vaInt16
    dw 672
    db 5, `Width` ; property
    db vaInt8
    db 73
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 9, `gDbgBool5` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 13
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `CheckBoxgDbgBoolClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 17, `CheckBoxgDbgBool6` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 168
    db 3, `Top` ; property
    db vaInt16
    dw 672
    db 5, `Width` ; property
    db vaInt8
    db 73
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 9, `gDbgBool6` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 14
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `CheckBoxgDbgBoolClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 17, `CheckBoxgDbgBool7` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 240
    db 3, `Top` ; property
    db vaInt16
    dw 672
    db 5, `Width` ; property
    db vaInt8
    db 73
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 9, `gDbgBool7` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 15
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `CheckBoxgDbgBoolClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children

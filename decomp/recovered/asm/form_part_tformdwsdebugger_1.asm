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
    db 16, `TFormDWSDebugger` ; component class
    db 15, `FormDWSDebugger` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 384
    db 3, `Top` ; property
    db vaInt8
    db 127
    db 5, `Width` ; property
    db vaInt16
    dw 719
    db 6, `Height` ; property
    db vaInt16
    dw 546
    db 7, `Caption` ; property
    db vaString
    db 15, `FormDWSDebugger` ; String
    db 5, `Color` ; property
    db vaIdent
    db 9, `clBtnFace` ; Ident
    db 20, `Constraints.MinWidth` ; property
    db vaInt16
    dw 400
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
    db 8, `Position` ; property
    db vaIdent
    db 14, `poScreenCenter` ; Ident
    db 8, `ShowHint` ; property
    db vaTrue
    db 7, `OnClose` ; property
    db vaIdent
    db 9, `FormClose` ; Ident
    db 8, `OnCreate` ; property
    db vaIdent
    db 10, `FormCreate` ; Ident
    db 13, `PixelsPerInch` ; property
    db vaInt8
    db 96
    db 10, `TextHeight` ; property
    db vaInt8
    db 13
    db vaNull ; end properties
    db 9, `TSplitter` ; component class
    db 9, `Splitter2` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 455
    db 3, `Top` ; property
    db vaInt8
    db 26
    db 5, `Width` ; property
    db vaInt8
    db 5
    db 6, `Height` ; property
    db vaInt16
    dw 493
    db 5, `Align` ; property
    db vaIdent
    db 7, `alRight` ; Ident
    db 7, `Beveled` ; property
    db vaTrue
    db 11, `ResizeStyle` ; property
    db vaIdent
    db 8, `rsUpdate` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 9, `PanelMenu` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 711
    db 6, `Height` ; property
    db vaInt8
    db 26
    db 5, `Align` ; property
    db vaIdent
    db 5, `alTop` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db vaNull ; end properties
    db 6, `TPanel` ; component class
    db 13, `PanelToolbar2` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 444
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 267
    db 6, `Height` ; property
    db vaInt8
    db 26
    db 5, `Align` ; property
    db vaIdent
    db 7, `alRight` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db vaNull ; end properties
    db 12, `TSpeedButton` ; component class
    db 19, `SpeedButtonEvaluate` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 201
    db 3, `Top` ; property
    db vaInt8
    db 2
    db 5, `Width` ; property
    db vaInt8
    db 65
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 6, `Action` ; property
    db vaIdent
    db 20, `ActionEvaluateScript` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 15, `CheckBoxWatches` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 128
    db 3, `Top` ; property
    db vaInt8
    db 5
    db 5, `Width` ; property
    db vaInt8
    db 73
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Caption` ; property
    db vaString
    db 7, `watches` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 13, `PanelToolbar1` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 444
    db 6, `Height` ; property
    db vaInt8
    db 26
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db vaNull ; end properties
    db 8, `TToolBar` ; component class
    db 7, `ToolBar` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 444
    db 6, `Height` ; property
    db vaInt8
    db 24
    db 8, `AutoSize` ; property
    db vaTrue
    db 12, `ButtonHeight` ; property
    db vaInt8
    db 24
    db 11, `ButtonWidth` ; property
    db vaInt8
    db 27
    db 7, `Caption` ; property
    db vaString
    db 7, `ToolBar` ; String
    db 11, `EdgeBorders` ; property
    db vaSet
    db 0 ; end set
    db 4, `Flat` ; property
    db vaTrue
    db 6, `Images` ; property
    db vaIdent
    db 9, `ImageList` ; Ident
    db 14, `ParentShowHint` ; property
    db vaFalse
    db 8, `ShowHint` ; property
    db vaTrue
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db vaNull ; end properties
    db 11, `TToolButton` ; component class
    db 18, `ToolButtonStepOver` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 19, `ActionDebugStepOver` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 18, `ToolButtonStepInto` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 27
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 19, `ActionDebugStepInto` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 11, `ToolButton2` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 54
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 8
    db 7, `Caption` ; property
    db vaString
    db 11, `ToolButton2` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 2
    db 5, `Style` ; property
    db vaIdent
    db 12, `tbsSeparator` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 18, `ToolButtonDebugRun` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 62
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 14, `ActionDebugRun` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 20, `ToolButtonBreakpoint` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 89
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 24, `ActionDebugSetBreakpoint` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 11, `ToolButton1` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 116
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 8
    db 7, `Caption` ; property
    db vaString
    db 11, `ToolButton1` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 1
    db 5, `Style` ; property
    db vaIdent
    db 12, `tbsSeparator` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 30, `ToolButtonDeleteAllBreakpoints` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 124
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 4, `Hint` ; property
    db vaString
    db 22, `Delete all breakpoints` ; String
    db 7, `Caption` ; property
    db vaString
    db 30, `ToolButtonDeleteAllBreakpoints` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 4
    db 7, `OnClick` ; property
    db vaIdent
    db 35, `ToolButtonDeleteAllBreakpointsClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 18, `ToolButtonDebugger` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 151
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 4, `Hint` ; property
    db vaString
    db 25, `Disable / Enable debugger` ; String
    db 7, `Caption` ; property
    db vaString
    db 18, `ToolButtonDebugger` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 5
    db 7, `OnClick` ; property
    db vaIdent
    db 23, `ToolButtonDebuggerClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 12, `PanelWatches` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 460
    db 3, `Top` ; property
    db vaInt8
    db 26
    db 5, `Width` ; property
    db vaInt16
    dw 251
    db 6, `Height` ; property
    db vaInt16
    dw 493
    db 5, `Align` ; property
    db vaIdent
    db 7, `alRight` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db vaNull ; end properties
    db 9, `TSplitter` ; component class
    db 9, `Splitter1` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt16
    dw 209
    db 5, `Width` ; property
    db vaInt16
    dw 251
    db 6, `Height` ; property
    db vaInt8
    db 8
    db 6, `Cursor` ; property
    db vaIdent
    db 8, `crVSplit` ; Ident
    db 5, `Align` ; property
    db vaIdent
    db 8, `alBottom` ; Ident
    db 7, `Beveled` ; property
    db vaTrue
    db 7, `MinSize` ; property
    db vaInt8
    db 100
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 6, `Panel1` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 251
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 5, `Align` ; property
    db vaIdent
    db 5, `alTop` ; Ident
    db 9, `Alignment` ; property
    db vaIdent
    db 13, `taLeftJustify` ; Ident
    db 10, `BevelInner` ; property
    db vaIdent
    db 9, `bvLowered` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 17, `  Local variables` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `DesignSize` ; property
    db vaList
    db vaInt16
    dw 251
    db vaInt8
    db 17
    db vaNull
    db vaNull ; end properties
    db 12, `TSpeedButton` ; component class
    db 22, `SpeedButtonDeleteWatch` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 225
    db 3, `Top` ; property
    db vaInt8
    db 2
    db 5, `Width` ; property
    db vaInt8
    db 23
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 6, `Action` ; property
    db vaIdent
    db 17, `ActionDeleteWatch` ; Ident
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db vaNull ; end properties
    db 0 ; end children
    db 12, `TSpeedButton` ; component class
    db 19, `SpeedButtonAddWatch` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 201
    db 3, `Top` ; property
    db vaInt8
    db 2
    db 5, `Width` ; property
    db vaInt8
    db 23
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 6, `Action` ; property
    db vaIdent
    db 14, `ActionAddWatch` ; Ident
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 8, `TListBox` ; component class
    db 14, `ListBoxWatches` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 17
    db 5, `Width` ; property
    db vaInt16
    dw 251
    db 6, `Height` ; property
    db vaInt16
    dw 192
    db 5, `Style` ; property
    db vaIdent
    db 16, `lbOwnerDrawFixed` ; Ident
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 21, `Constraints.MinHeight` ; property
    db vaInt8
    db 100
    db 20, `Constraints.MinWidth` ; property
    db vaInt16
    dw 200
    db 12, `Font.Charset` ; property
    db vaIdent
    db 15, `RUSSIAN_CHARSET` ; Ident
    db 10, `Font.Color` ; property
    db vaIdent
    db 12, `clWindowText` ; Ident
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
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 10, `OnDblClick` ; property
    db vaIdent
    db 22, `ActionEditWatchExecute` ; Ident
    db 10, `OnDrawItem` ; property
    db vaIdent
    db 22, `ListBoxWatchesDrawItem` ; Ident
    db 11, `OnMouseDown` ; property
    db vaIdent
    db 23, `ListBoxWatchesMouseDown` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 15, `PanelWatchStack` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt16
    dw 217
    db 5, `Width` ; property
    db vaInt16
    dw 251
    db 6, `Height` ; property
    db vaInt16
    dw 276
    db 5, `Align` ; property
    db vaIdent
    db 8, `alBottom` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db vaNull ; end properties
    db 6, `TPanel` ; component class
    db 6, `Panel2` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 251
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 5, `Align` ; property
    db vaIdent
    db 5, `alTop` ; Ident
    db 9, `Alignment` ; property
    db vaIdent
    db 13, `taLeftJustify` ; Ident
    db 10, `BevelInner` ; property
    db vaIdent
    db 9, `bvLowered` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 17, `  Stack variables` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `DesignSize` ; property
    db vaList
    db vaInt16
    dw 251
    db vaInt8
    db 17
    db vaNull
    db vaNull ; end properties
    db 12, `TSpeedButton` ; component class
    db 27, `SpeedButtonAddStackVariable` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 201
    db 3, `Top` ; property
    db vaInt8
    db 2
    db 5, `Width` ; property
    db vaInt8
    db 23
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 6, `Action` ; property
    db vaIdent
    db 22, `ActionAddStackVariable` ; Ident
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db vaNull ; end properties
    db 0 ; end children
    db 12, `TSpeedButton` ; component class
    db 30, `SpeedButtonDeleteStackVariable` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 225
    db 3, `Top` ; property
    db vaInt8
    db 2
    db 5, `Width` ; property
    db vaInt8
    db 23
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 6, `Action` ; property
    db vaIdent
    db 25, `ActionDeleteStackVariable` ; Ident
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 8, `TListBox` ; component class
    db 12, `ListBoxStack` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 17
    db 5, `Width` ; property
    db vaInt16
    dw 251
    db 6, `Height` ; property
    db vaInt16
    dw 259
    db 5, `Style` ; property
    db vaIdent
    db 16, `lbOwnerDrawFixed` ; Ident
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 21, `Constraints.MinHeight` ; property
    db vaInt8
    db 100
    db 20, `Constraints.MinWidth` ; property
    db vaInt16
    dw 200
    db 12, `Font.Charset` ; property
    db vaIdent
    db 15, `RUSSIAN_CHARSET` ; Ident
    db 10, `Font.Color` ; property
    db vaIdent
    db 12, `clWindowText` ; Ident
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
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 10, `OnDblClick` ; property
    db vaIdent
    db 20, `ListBoxStackDblClick` ; Ident
    db 10, `OnDrawItem` ; property
    db vaIdent
    db 20, `ListBoxStackDrawItem` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 11, `PanelEditor` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 26
    db 5, `Width` ; property
    db vaInt16
    dw 455
    db 6, `Height` ; property
    db vaInt16
    dw 493
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 21, `Constraints.MinHeight` ; property
    db vaInt8
    db 30
    db 20, `Constraints.MinWidth` ; property
    db vaInt8
    db 30
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TActionList` ; component class
    db 10, `ActionList` ; component name
    db 6, `Images` ; property
    db vaIdent
    db 9, `ImageList` ; Ident
    db 4, `Left` ; property
    db vaInt8
    db 40
    db 3, `Top` ; property
    db vaInt8
    db 40
    db vaNull ; end properties
    db 7, `TAction` ; component class
    db 19, `ActionDebugStepOver` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `Step Over` ; String
    db 4, `Hint` ; property
    db vaString
    db 9, `Step Over` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 3
    db 8, `ShortCut` ; property
    db vaInt8
    db 121
    db 9, `OnExecute` ; property
    db vaIdent
    db 26, `ActionDebugStepOverExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 19, `ActionDebugStepInto` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `Step Into` ; String
    db 4, `Hint` ; property
    db vaString
    db 9, `Step Into` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 2
    db 8, `ShortCut` ; property
    db vaInt8
    db 122
    db 9, `OnExecute` ; property
    db vaIdent
    db 26, `ActionDebugStepIntoExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 24, `ActionDebugSetBreakpoint` ; component name
    db 7, `Caption` ; property
    db vaString
    db 14, `Set breakpoint` ; String
    db 4, `Hint` ; property
    db vaString
    db 14, `Set breakpoint` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 0
    db 8, `ShortCut` ; property
    db vaInt8
    db 120
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 14, `ActionDebugRun` ; component name
    db 7, `Caption` ; property
    db vaString
    db 4, `Run ` ; String
    db 4, `Hint` ; property
    db vaString
    db 4, `Run ` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 1
    db 8, `ShortCut` ; property
    db vaInt8
    db 116
    db 9, `OnExecute` ; property
    db vaIdent
    db 21, `ActionDebugRunExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 15, `ActionEditWatch` ; component name
    db 7, `Caption` ; property
    db vaString
    db 15, `ActionEditWatch` ; String
    db 8, `ShortCut` ; property
    db vaInt8
    db 13
    db 9, `OnExecute` ; property
    db vaIdent
    db 22, `ActionEditWatchExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 22, `ActionAddStackVariable` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `+` ; String
    db 4, `Hint` ; property
    db vaString
    db 18, `Add stack variable` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16429
    db 9, `OnExecute` ; property
    db vaIdent
    db 29, `ActionAddStackVariableExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 25, `ActionDeleteStackVariable` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db 4, `Hint` ; property
    db vaString
    db 35, `Remove selected variable from stack` ; String
    db 9, `OnExecute` ; property
    db vaIdent
    db 32, `ActionDeleteStackVariableExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 20, `ActionEvaluateScript` ; component name
    db 7, `Caption` ; property
    db vaString
    db 8, `Evaluate` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16504
    db 9, `OnExecute` ; property
    db vaIdent
    db 27, `ActionEvaluateScriptExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 17, `ActionDeleteWatch` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db 9, `OnExecute` ; property
    db vaIdent
    db 24, `ActionDeleteWatchExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 14, `ActionAddWatch` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `+` ; String
    db 8, `ShortCut` ; property
    db vaInt8
    db 45
    db 9, `OnExecute` ; property
    db vaIdent
    db 21, `ActionAddWatchExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 10, `TImageList` ; component class
    db 9, `ImageList` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 40
    db 6, `Bitmap` ; property

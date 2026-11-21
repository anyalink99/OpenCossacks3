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
    db 10, `TAIXEditor` ; component class
    db 9, `AIXEditor` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 200
    db 3, `Top` ; property
    db vaInt16
    dw 130
    db 5, `Width` ; property
    db vaInt16
    dw 903
    db 6, `Height` ; property
    db vaInt16
    dw 665
    db 7, `Caption` ; property
    db vaString
    db 10, `AIX Editor` ; String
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
    db 4, `Menu` ; property
    db vaIdent
    db 8, `MainMenu` ; Ident
    db 14, `OldCreateOrder` ; property
    db vaFalse
    db 10, `OnActivate` ; property
    db vaIdent
    db 12, `FormActivate` ; Ident
    db 7, `OnClose` ; property
    db vaIdent
    db 9, `FormClose` ; Ident
    db 12, `OnCloseQuery` ; property
    db vaIdent
    db 14, `FormCloseQuery` ; Ident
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
    db 6, `TLabel` ; component class
    db 10, `LabelSpace` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 30
    db 5, `Width` ; property
    db vaInt16
    dw 895
    db 6, `Height` ; property
    db vaInt8
    db 3
    db 5, `Align` ; property
    db vaIdent
    db 5, `alTop` ; Ident
    db 8, `AutoSize` ; property
    db vaFalse
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TSplitter` ; component class
    db 8, `Splitter` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 153
    db 3, `Top` ; property
    db vaInt8
    db 33
    db 5, `Width` ; property
    db vaInt8
    db 4
    db 6, `Height` ; property
    db vaInt16
    dw 586
    db vaNull ; end properties
    db 0 ; end children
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
    dw 895
    db 6, `Height` ; property
    db vaInt8
    db 30
    db 11, `BorderWidth` ; property
    db vaInt8
    db 1
    db 7, `Caption` ; property
    db vaString
    db 7, `ToolBar` ; String
    db 11, `EdgeBorders` ; property
    db vaSet
    db 6, `ebLeft` ; set member
    db 5, `ebTop` ; set member
    db 7, `ebRight` ; set member
    db 8, `ebBottom` ; set member
    db 0 ; end set
    db 4, `Flat` ; property
    db vaTrue
    db 6, `Images` ; property
    db vaIdent
    db 9, `ImageList` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db vaNull ; end properties
    db 11, `TToolButton` ; component class
    db 13, `ToolButtonNew` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 5, `ACNew` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 16, `ToolButtonSplit1` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 23
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 8
    db 7, `Caption` ; property
    db vaString
    db 16, `ToolButtonSplit1` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 2
    db 5, `Style` ; property
    db vaIdent
    db 12, `tbsSeparator` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 14, `ToolButtonOpen` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 31
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 6, `ACOpen` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 14, `ToolButtonSave` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 54
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 6, `ACSave` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 16, `ToolButtonSplit2` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 77
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 8
    db 7, `Caption` ; property
    db vaString
    db 16, `ToolButtonSplit2` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 5
    db 5, `Style` ; property
    db vaIdent
    db 12, `tbsSeparator` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 18, `ToolButtonAddState` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 85
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 10, `ACAddState` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 18, `ToolButtonDelState` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 108
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 10, `ACDelState` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 17, `ToolButtonCompile` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 131
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 15, `ACCompileScript` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 16, `ToolButtonSplit3` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 154
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 8
    db 7, `Caption` ; property
    db vaString
    db 16, `ToolButtonSplit3` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 8
    db 5, `Style` ; property
    db vaIdent
    db 12, `tbsSeparator` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 12, `ToolButtonUp` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 162
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 4, `ACUp` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 14, `ToolButtonDown` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 185
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 6, `Action` ; property
    db vaIdent
    db 6, `ACDown` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 16, `ToolButtonSplit4` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 208
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 8
    db 7, `Caption` ; property
    db vaString
    db 16, `ToolButtonSplit4` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 9
    db 5, `Style` ; property
    db vaIdent
    db 12, `tbsSeparator` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 19, `ToolButtonVariables` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 216
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 4, `Hint` ; property
    db vaString
    db 9, `Variables` ; String
    db 7, `Caption` ; property
    db vaString
    db 19, `ToolButtonVariables` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 10
    db 14, `ParentShowHint` ; property
    db vaFalse
    db 8, `ShowHint` ; property
    db vaTrue
    db 7, `OnClick` ; property
    db vaIdent
    db 24, `ToolButtonVariablesClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 19, `ToolButtonArguments` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 239
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 4, `Hint` ; property
    db vaString
    db 9, `Arguments` ; String
    db 7, `Caption` ; property
    db vaString
    db 19, `ToolButtonArguments` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 2
    db 14, `ParentShowHint` ; property
    db vaFalse
    db 8, `ShowHint` ; property
    db vaTrue
    db 7, `OnClick` ; property
    db vaIdent
    db 24, `ToolButtonArgumentsClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 16, `ToolButtonSplit5` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 262
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 7
    db 10, `ImageIndex` ; property
    db vaInt8
    db 3
    db 5, `Style` ; property
    db vaIdent
    db 12, `tbsSeparator` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 12, `TSpeedButton` ; component class
    db 14, `SpeedButtonRun` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 269
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 23
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 4, `Hint` ; property
    db vaString
    db 3, `Run` ; String
    db 7, `Caption` ; property
    db vaString
    db 2, `>>` ; String
    db 14, `ParentShowHint` ; property
    db vaFalse
    db 8, `ShowHint` ; property
    db vaTrue
    db 7, `OnClick` ; property
    db vaIdent
    db 19, `SpeedButtonRunClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TToolButton` ; component class
    db 16, `ToolButtonSplit6` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 292
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 8
    db 10, `ImageIndex` ; property
    db vaInt8
    db 3
    db 5, `Style` ; property
    db vaIdent
    db 12, `tbsSeparator` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 13, `EditFindState` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 300
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 121
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 8, `OnChange` ; property
    db vaIdent
    db 19, `EditFindStateChange` ; Ident
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 21, `EditFindStateKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 14, `ButtonFindNext` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 421
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 50
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 7, `Caption` ; property
    db vaString
    db 9, `Find next` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 7, `OnClick` ; property
    db vaIdent
    db 19, `ButtonFindNextClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TButton` ; component class
    db 14, `ButtonFindPrev` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 471
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 50
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 7, `Caption` ; property
    db vaString
    db 9, `Find prev` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 7, `OnClick` ; property
    db vaIdent
    db 19, `ButtonFindPrevClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TLabel` ; component class
    db 12, `LabelChanged` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 521
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 58
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 7, `Caption` ; property
    db vaString
    db 14, `   Modified   ` ; String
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
    db 6, `Layout` ; property
    db vaIdent
    db 8, `tlCenter` ; Ident
    db 7, `Visible` ; property
    db vaFalse
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 7, `PARight` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 157
    db 3, `Top` ; property
    db vaInt8
    db 33
    db 5, `Width` ; property
    db vaInt16
    dw 738
    db 6, `Height` ; property
    db vaInt16
    dw 586
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 25, `Select a state to edit...` ; String
    db 20, `Constraints.MinWidth` ; property
    db vaInt16
    dw 300
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db vaNull ; end properties
    db 6, `TPanel` ; component class
    db 7, `PAState` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 738
    db 6, `Height` ; property
    db vaInt16
    dw 586
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db vaNull ; end properties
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
    dw 738
    db 6, `Height` ; property
    db vaInt16
    dw 586
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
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
    dw 738
    db 6, `Height` ; property
    db vaInt8
    db 113
    db 5, `Align` ; property
    db vaIdent
    db 5, `alTop` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `DesignSize` ; property
    db vaList
    db vaInt16
    dw 738
    db vaInt8
    db 113
    db vaNull
    db vaNull ; end properties
    db 6, `TLabel` ; component class
    db 16, `LabelDescription` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 25
    db 5, `Width` ; property
    db vaInt8
    db 53
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 7, `Caption` ; property
    db vaString
    db 11, `Description` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TLabel` ; component class
    db 9, `LabelCode` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 99
    db 5, `Width` ; property
    db vaInt8
    db 25
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 7, `Caption` ; property
    db vaString
    db 4, `Code` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TLabel` ; component class
    db 9, `LabelHint` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 39
    db 3, `Top` ; property
    db vaInt8
    db 99
    db 5, `Width` ; property
    db vaInt16
    dw 690
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 7, `Anchors` ; property
    db vaSet
    db 6, `akLeft` ; set member
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 8, `AutoSize` ; property
    db vaFalse
    db 7, `Caption` ; property
    db vaString
    db 17, `hint message text` ; String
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
    db 6, `TLabel` ; component class
    db 9, `LabelName` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 4
    db 5, `Width` ; property
    db vaInt8
    db 28
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 7, `Caption` ; property
    db vaString
    db 4, `Name` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 12, `TSpeedButton` ; component class
    db 20, `SpeedButtonStayOnTop` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 717
    db 3, `Top` ; property
    db vaInt8
    db 2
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
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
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
    db 6, `TLabel` ; component class
    db 17, `LabelUsedFileName` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 76
    db 5, `Width` ; property
    db vaInt8
    db 41
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 7, `Caption` ; property
    db vaString
    db 8, `UsedFile` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TLabel` ; component class
    db 16, `LabelCodeChanged` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 616
    db 3, `Top` ; property
    db vaInt8
    db 92
    db 5, `Width` ; property
    db vaInt8
    db 41
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 8, `AutoSize` ; property
    db vaFalse
    db 7, `Caption` ; property
    db vaString
    db 8, `Modified` ; String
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
    db 5, `TMemo` ; component class
    db 13, `MEDescription` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 64
    db 3, `Top` ; property
    db vaInt8
    db 24
    db 5, `Width` ; property
    db vaInt16
    dw 526
    db 6, `Height` ; property
    db vaInt8
    db 50
    db 7, `Anchors` ; property
    db vaSet
    db 6, `akLeft` ; set member
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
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
    db 13, `MS Sans Serif` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db 10, `ScrollBars` ; property
    db vaIdent
    db 6, `ssBoth` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 8, `OnChange` ; property
    db vaIdent
    db 19, `MEDescriptionChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 6, `EDName` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 64
    db 3, `Top` ; property
    db vaInt8
    db 1
    db 5, `Width` ; property
    db vaInt16
    dw 525
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 7, `Anchors` ; property
    db vaSet
    db 6, `akLeft` ; set member
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 8, `OnChange` ; property
    db vaIdent
    db 12, `EDNameChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 22, `CheckBoxScenarioRecord` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 598
    db 3, `Top` ; property
    db vaInt8
    db 3
    db 5, `Width` ; property
    db vaInt8
    db 107
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 15, `Scenario Record` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 7, `OnClick` ; property
    db vaIdent
    db 27, `CheckBoxScenarioRecordClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 16, `CheckBoxDebugger` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 598
    db 3, `Top` ; property
    db vaInt8
    db 77
    db 5, `Width` ; property
    db vaInt16
    dw 135
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 15, `Enable debugger` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 3
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `CheckBoxDebuggerClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 23, `CheckBoxLanServerRecord` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 598
    db 3, `Top` ; property
    db vaInt8
    db 18
    db 5, `Width` ; property
    db vaInt8
    db 115
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 17, `Lan Server Record` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 4
    db 7, `OnClick` ; property
    db vaIdent
    db 28, `CheckBoxLanServerRecordClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 23, `CheckBoxLanClientRecord` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 598
    db 3, `Top` ; property
    db vaInt8
    db 33
    db 5, `Width` ; property
    db vaInt16
    dw 135
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 17, `Lan Client Record` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 5
    db 7, `OnClick` ; property
    db vaIdent
    db 28, `CheckBoxLanClientRecordClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 24, `CheckBoxLanClientExecute` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 598
    db 3, `Top` ; property
    db vaInt8
    db 48
    db 5, `Width` ; property
    db vaInt16
    dw 135
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 18, `Lan Client Execute` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 6
    db 7, `OnClick` ; property
    db vaIdent
    db 29, `CheckBoxLanClientExecuteClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 5, `TEdit` ; component class
    db 16, `EditUsedFileName` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 64
    db 3, `Top` ; property
    db vaInt8
    db 76
    db 5, `Width` ; property
    db vaInt16
    dw 465
    db 6, `Height` ; property
    db vaInt8
    db 21
    db 7, `Anchors` ; property
    db vaSet
    db 6, `akLeft` ; set member
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 8, `TabOrder` ; property
    db vaInt8
    db 7
    db 8, `OnChange` ; property
    db vaIdent
    db 22, `EditUsedFileNameChange` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 16, `CheckBoxUsedFile` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 534
    db 3, `Top` ; property
    db vaInt8
    db 75
    db 5, `Width` ; property
    db vaInt8
    db 59
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 9, `Used file` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 8
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `CheckBoxUsedFileClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TCheckBox` ; component class
    db 21, `CheckBoxRangeChecking` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 598
    db 3, `Top` ; property
    db vaInt8
    db 62
    db 5, `Width` ; property
    db vaInt8
    db 97
    db 6, `Height` ; property
    db vaInt8
    db 17
    db 7, `Anchors` ; property
    db vaSet
    db 5, `akTop` ; set member
    db 7, `akRight` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 13, `RangeChecking` ; String
    db 8, `TabOrder` ; property
    db vaInt8
    db 9
    db 7, `OnClick` ; property
    db vaIdent
    db 26, `CheckBoxRangeCheckingClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 11, `PanelEditor` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 113
    db 5, `Width` ; property
    db vaInt16
    dw 738
    db 6, `Height` ; property
    db vaInt16
    dw 473
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 11, `BorderWidth` ; property
    db vaInt8
    db 7
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db vaNull ; end properties
    db 9, `TSplitter` ; component class
    db 9, `Splitter1` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 7
    db 3, `Top` ; property
    db vaInt16
    dw 413
    db 5, `Width` ; property
    db vaInt16
    dw 724
    db 6, `Height` ; property
    db vaInt8
    db 3
    db 6, `Cursor` ; property
    db vaIdent
    db 8, `crVSplit` ; Ident
    db 5, `Align` ; property
    db vaIdent
    db 8, `alBottom` ; Ident
    db 7, `MinSize` ; property
    db vaInt8
    db 50
    db vaNull ; end properties
    db 0 ; end children
    db 8, `TListBox` ; component class
    db 8, `lbErrors` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 7
    db 3, `Top` ; property
    db vaInt16
    dw 416
    db 5, `Width` ; property
    db vaInt16
    dw 724
    db 6, `Height` ; property
    db vaInt8
    db 50
    db 5, `Style` ; property
    db vaIdent
    db 16, `lbOwnerDrawFixed` ; Ident
    db 5, `Align` ; property
    db vaIdent
    db 8, `alBottom` ; Ident
    db 9, `BevelKind` ; property
    db vaIdent
    db 6, `bkFlat` ; Ident
    db 11, `BorderStyle` ; property
    db vaIdent
    db 6, `bsNone` ; Ident
    db 21, `Constraints.MinHeight` ; property
    db vaInt8
    db 50
    db 10, `ItemHeight` ; property
    db vaInt8
    db 13
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `OnDblClick` ; property
    db vaIdent
    db 16, `lbErrorsDblClick` ; Ident
    db 10, `OnDrawItem` ; property
    db vaIdent
    db 16, `lbErrorsDrawItem` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children
    db 8, `TListBox` ; component class
    db 13, `ListBoxStates` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 33
    db 5, `Width` ; property
    db vaInt16
    dw 153
    db 6, `Height` ; property
    db vaInt16
    dw 586
    db 5, `Align` ; property
    db vaIdent
    db 6, `alLeft` ; Ident
    db 20, `Constraints.MinWidth` ; property
    db vaInt8
    db 50
    db 10, `ItemHeight` ; property
    db vaInt8
    db 13
    db 11, `MultiSelect` ; property
    db vaTrue
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 7, `OnClick` ; property
    db vaIdent
    db 18, `ListBoxStatesClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMainMenu` ; component class
    db 8, `MainMenu` ; component name
    db 6, `Images` ; property
    db vaIdent
    db 9, `ImageList` ; Ident
    db 4, `Left` ; property
    db vaInt8
    db 8
    db 3, `Top` ; property
    db vaInt8
    db 72
    db vaNull ; end properties
    db 9, `TMenuItem` ; component class
    db 12, `FileMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 4, `File` ; String
    db vaNull ; end properties
    db 9, `TMenuItem` ; component class
    db 11, `NewMenuItem` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 5, `ACNew` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `N1MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 12, `OpenMenuItem` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 6, `ACOpen` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 12, `SaveMenuItem` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 6, `ACSave` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 14, `SaveAsMenuItem` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 8, `ACSaveAs` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 11, `N4MenuIterm` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 11, `LibMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 10, `Library...` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 16, `LibMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `N2MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 12, `ExitMenuItem` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 6, `ACExit` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 16, `EditMainMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 4, `Edit` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `EditMainMenuItemClick` ; Ident
    db vaNull ; end properties
    db 9, `TMenuItem` ; component class
    db 14, `SearchMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 6, `Search` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16454
    db 7, `OnClick` ; property
    db vaIdent
    db 19, `SearchMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 23, `SearchAllStatesMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 20, `Search In All States` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 24646
    db 7, `OnClick` ; property
    db vaIdent
    db 28, `SearchAllStatesMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 16, `FindNextMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `Find Next` ; String
    db 8, `ShortCut` ; property
    db vaInt8
    db 114
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `FindNextMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `N8MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 12, `UndoMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 4, `Undo` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16474
    db 7, `OnClick` ; property
    db vaIdent
    db 17, `UndoMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 12, `RedoMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 4, `Redo` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 24666
    db 7, `OnClick` ; property
    db vaIdent
    db 17, `RedoMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `N9MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 11, `CutMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 3, `Cut` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16472
    db 7, `OnClick` ; property
    db vaIdent
    db 16, `CutMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 12, `CopyMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 4, `Copy` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16451
    db 7, `OnClick` ; property
    db vaIdent
    db 17, `CopyMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 13, `PasteMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 5, `Paste` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16470
    db 7, `OnClick` ; property
    db vaIdent
    db 18, `PasteMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 14, `DeleteMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 6, `Delete` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16430
    db 7, `OnClick` ; property
    db vaIdent
    db 19, `DeleteMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 17, `SelectAllMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 10, `Select All` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16449
    db 7, `OnClick` ; property
    db vaIdent
    db 22, `SelectAllMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `N6MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 15, `ReplaceMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 7, `Replace` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16466
    db 7, `OnClick` ; property
    db vaIdent
    db 20, `ReplaceMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 24, `ReplaceAllStatesMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 21, `Replace In All States` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 24658
    db 7, `OnClick` ; property
    db vaIdent
    db 29, `ReplaceAllStatesMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 11, `N10MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 17, `PrevStateMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 10, `Prev State` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 8309
    db 7, `OnClick` ; property
    db vaIdent
    db 22, `PrevStateMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 17, `NextStateMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 10, `Next State` ; String
    db 8, `ShortCut` ; property
    db vaInt8
    db 117
    db 7, `OnClick` ; property
    db vaIdent
    db 22, `NextStateMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `N7MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 18, `AutoFormatMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 11, `Auto Format` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16507
    db 7, `OnClick` ; property
    db vaIdent
    db 25, `ToolButtonAutoFormatClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 11, `N11MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 19, `NextMessageMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 12, `Next Message` ; String
    db 8, `ShortCut` ; property
    db vaInt8
    db 115
    db 7, `OnClick` ; property
    db vaIdent
    db 24, `NextMessageMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 19, `PrevMessageMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 12, `Prev Message` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 8307
    db 7, `OnClick` ; property
    db vaIdent
    db 24, `PrevMessageMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 14, `StatesMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 6, `States` ; String
    db vaNull ; end properties
    db 9, `TMenuItem` ; component class
    db 16, `AddStateMenuItem` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 10, `ACAddState` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 16, `DelStateMenuItem` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 10, `ACDelState` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 12, `Delete State` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `N3MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 21, `CompileScriptMenuItem` ; component name
    db 6, `Action` ; property
    db vaIdent
    db 15, `ACCompileScript` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 24, `CompileScriptAllMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 19, `Compile all scripts` ; String
    db 8, `ShortCut` ; property
    db vaInt32
    dd 49219
    db 7, `OnClick` ; property
    db vaIdent
    db 29, `CompileScriptAllMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 10, `N4MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 29, `RemoveBPSelectedStateMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 25, `Remove script breakpoints` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 34, `RemoveBPSelectedStateMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 25, `RemoveBPAllStatesMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 30, `Remove all scripts breakpoints` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 30, `RemoveBPAllStatesMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 33, `DisableDebuggingAllStatesMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 31, `Disable debugger for all states` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 38, `DisableDebuggingAllStatesMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 11, `N14MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 17, `VariablesMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 12, `Variables...` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 22, `VariablesMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 17, `ArgumentsMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 12, `Arguments...` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 22, `ArgumentsMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 11, `N13MenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 1, `-` ; String
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 11, `RunMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 3, `Run` ; String
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16505
    db 7, `OnClick` ; property
    db vaIdent
    db 16, `RunMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 21, `CompileAndRunMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 14, `Compile && Run` ; String
    db 8, `ShortCut` ; property
    db vaInt8
    db 120
    db 7, `OnClick` ; property
    db vaIdent
    db 26, `CompileAndRunMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 9, `TMenuItem` ; component class
    db 12, `HelpMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 4, `Help` ; String
    db vaNull ; end properties
    db 9, `TMenuItem` ; component class
    db 13, `AboutMenuItem` ; component name
    db 7, `Caption` ; property
    db vaString
    db 8, `About...` ; String
    db 7, `OnClick` ; property
    db vaIdent
    db 18, `AboutMenuItemClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children
    db 11, `TActionList` ; component class
    db 10, `ActionList` ; component name
    db 6, `Images` ; property
    db vaIdent
    db 9, `ImageList` ; Ident
    db 4, `Left` ; property
    db vaInt8
    db 48
    db 3, `Top` ; property
    db vaInt8
    db 72
    db vaNull ; end properties
    db 7, `TAction` ; component class
    db 5, `ACNew` ; component name
    db 8, `Category` ; property
    db vaString
    db 4, `File` ; String
    db 7, `Caption` ; property
    db vaString
    db 3, `New` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 0
    db 9, `OnExecute` ; property
    db vaIdent
    db 12, `ACNewExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 6, `ACOpen` ; component name
    db 8, `Category` ; property
    db vaString
    db 4, `File` ; String
    db 7, `Caption` ; property
    db vaString
    db 7, `Open...` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 3
    db 8, `ShortCut` ; property
    db vaInt8
    db 113
    db 9, `OnExecute` ; property
    db vaIdent
    db 13, `ACOpenExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 6, `ACSave` ; component name
    db 8, `Category` ; property
    db vaString
    db 4, `File` ; String
    db 7, `Caption` ; property
    db vaString
    db 7, `Save...` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 4
    db 8, `ShortCut` ; property
    db vaInt16
    dw 16467
    db 9, `OnExecute` ; property
    db vaIdent
    db 13, `ACSaveExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 6, `ACExit` ; component name
    db 8, `Category` ; property
    db vaString
    db 4, `File` ; String
    db 7, `Caption` ; property
    db vaString
    db 4, `Exit` ; String
    db 9, `OnExecute` ; property
    db vaIdent
    db 13, `ACExitExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 8, `ACSaveAs` ; component name
    db 8, `Category` ; property
    db vaString
    db 4, `File` ; String
    db 7, `Caption` ; property
    db vaString
    db 10, `Save as...` ; String
    db 9, `OnExecute` ; property
    db vaIdent
    db 15, `ACSaveAsExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 10, `ACAddState` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `Add State` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 6
    db 9, `OnExecute` ; property
    db vaIdent
    db 17, `ACAddStateExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 10, `ACDelState` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `Del State` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 5
    db 9, `OnExecute` ; property
    db vaIdent
    db 17, `ACDelStateExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 15, `ACCompileScript` ; component name
    db 7, `Caption` ; property
    db vaString
    db 14, `Compile script` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 7
    db 8, `ShortCut` ; property
    db vaInt32
    dd 32835
    db 9, `OnExecute` ; property
    db vaIdent
    db 22, `ACCompileScriptExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 4, `ACUp` ; component name
    db 7, `Caption` ; property
    db vaString
    db 7, `Move up` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 9
    db 9, `OnExecute` ; property
    db vaIdent
    db 11, `ACUpExecute` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 7, `TAction` ; component class
    db 6, `ACDown` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `Move down` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 8
    db 9, `OnExecute` ; property
    db vaIdent
    db 13, `ACDownExecute` ; Ident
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
    db 112
    db 6, `Bitmap` ; property

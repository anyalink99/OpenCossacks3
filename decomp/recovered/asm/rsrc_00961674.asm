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
    db 11, `TFormConfig` ; component class
    db 10, `FormConfig` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 315
    db 3, `Top` ; property
    db vaInt16
    dw 147
    db 11, `BorderStyle` ; property
    db vaIdent
    db 12, `bsToolWindow` ; Ident
    db 7, `Caption` ; property
    db vaString
    db 14, `#FormConfigRel` ; String
    db 12, `ClientHeight` ; property
    db vaInt16
    dw 529
    db 11, `ClientWidth` ; property
    db vaInt16
    dw 512
    db 5, `Color` ; property
    db vaIdent
    db 9, `clBtnFace` ; Ident
    db 20, `Constraints.MaxWidth` ; property
    db vaInt16
    dw 528
    db 20, `Constraints.MinWidth` ; property
    db vaInt16
    dw 520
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 14, `OldCreateOrder` ; property
    db vaFalse
    db 8, `Position` ; property
    db vaIdent
    db 14, `poScreenCenter` ; Ident
    db 12, `OnCloseQuery` ; property
    db vaIdent
    db 14, `FormCloseQuery` ; Ident
    db 13, `PixelsPerInch` ; property
    db vaInt8
    db 96
    db 10, `TextHeight` ; property
    db vaInt8
    db 13
    db vaNull ; end properties
    db 6, `TImage` ; component class
    db 11, `ImageBanner` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 512
    db 6, `Height` ; property
    db vaInt16
    dw 128
    db 5, `Align` ; property
    db vaIdent
    db 5, `alTop` ; Ident
    db 8, `AutoSize` ; property
    db vaTrue
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TBevel` ; component class
    db 11, `BevelBanner` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt16
    dw 128
    db 5, `Width` ; property
    db vaInt16
    dw 512
    db 6, `Height` ; property
    db vaInt8
    db 3
    db 5, `Align` ; property
    db vaIdent
    db 5, `alTop` ; Ident
    db 5, `Shape` ; property
    db vaIdent
    db 9, `bsTopLine` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 15, `TTntPageControl` ; component class
    db 20, `PageControlSetupStep` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt16
    dw 131
    db 5, `Width` ; property
    db vaInt16
    dw 512
    db 6, `Height` ; property
    db vaInt16
    dw 398
    db 10, `ActivePage` ; property
    db vaIdent
    db 19, `TabSheetSetupConfig` ; Ident
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 5, `Style` ; property
    db vaIdent
    db 13, `tsFlatButtons` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db vaNull ; end properties
    db 12, `TTntTabSheet` ; component class
    db 21, `TabSheetSelectProfile` ; component name
    db 7, `Caption` ; property
    db vaString
    db 21, `TabSheetSelectProfile` ; String
    db 10, `TabVisible` ; property
    db vaFalse
    db vaNull ; end properties
    db 9, `TTntLabel` ; component class
    db 17, `LabelProfilesList` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 141
    db 3, `Top` ; property
    db vaInt8
    db 32
    db 5, `Width` ; property
    db vaInt8
    db 59
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 7, `Caption` ; property
    db vaString
    db 14, `#Profiles list` ; String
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db vaNull ; end properties
    db 0 ; end children
    db 9, `TTntLabel` ; component class
    db 18, `LabelActiveProfile` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 141
    db 3, `Top` ; property
    db vaInt16
    dw 248
    db 5, `Width` ; property
    db vaInt8
    db 71
    db 6, `Height` ; property
    db vaInt8
    db 13
    db 7, `Caption` ; property
    db vaString
    db 15, `#Active Profile` ; String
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db vaNull ; end properties
    db 0 ; end children
    db 6, `TPanel` ; component class
    db 18, `PanelSelectProfile` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt16
    dw 347
    db 5, `Width` ; property
    db vaInt16
    dw 504
    db 6, `Height` ; property
    db vaInt8
    db 41
    db 5, `Align` ; property
    db vaIdent
    db 8, `alBottom` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `DesignSize` ; property
    db vaList
    db vaInt16
    dw 504
    db vaInt8
    db 41
    db vaNull
    db vaNull ; end properties
    db 6, `TBevel` ; component class
    db 18, `BevelSelectProfile` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 368
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 3
    db 6, `Height` ; property
    db vaInt8
    db 41
    db 5, `Shape` ; property
    db vaIdent
    db 11, `bsRightLine` ; Ident
    db 7, `Visible` ; property
    db vaFalse
    db vaNull ; end properties
    db 0 ; end children
    db 10, `TTntButton` ; component class
    db 19, `ButtonSelectProfile` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 383
    db 3, `Top` ; property
    db vaInt8
    db 9
    db 5, `Width` ; property
    db vaInt8
    db 110
    db 6, `Height` ; property
    db vaInt8
    db 25
    db 7, `Anchors` ; property
    db vaSet
    db 7, `akRight` ; set member
    db 8, `akBottom` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 9, `#Continue` ; String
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 7, `OnClick` ; property
    db vaIdent
    db 24, `ButtonSelectProfileClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 8, `TTntEdit` ; component class
    db 17, `EditActiveProfile` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 141
    db 3, `Top` ; property
    db vaInt16
    dw 264
    db 5, `Width` ; property
    db vaInt16
    dw 237
    db 6, `Height` ; property
    db vaInt8
    db 21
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db 4, `Text` ; property
    db vaString
    db 17, `EditActiveProfile` ; String
    db 10, `OnKeyPress` ; property
    db vaIdent
    db 25, `EditActiveProfileKeyPress` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 11, `TTntListBox` ; component class
    db 15, `ListBoxProfiles` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 141
    db 3, `Top` ; property
    db vaInt8
    db 50
    db 5, `Width` ; property
    db vaInt16
    dw 237
    db 6, `Height` ; property
    db vaInt16
    dw 183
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ItemHeight` ; property
    db vaInt8
    db 13
    db 10, `ParentFont` ; property
    db vaFalse
    db 8, `TabOrder` ; property
    db vaInt8
    db 2
    db 7, `OnClick` ; property
    db vaIdent
    db 20, `ListBoxProfilesClick` ; Ident
    db 10, `OnDblClick` ; property
    db vaIdent
    db 23, `ListBoxProfilesDblClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 12, `TTntTabSheet` ; component class
    db 19, `TabSheetSetupConfig` ; component name
    db 7, `Caption` ; property
    db vaString
    db 19, `TabSheetSetupConfig` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 1
    db 10, `TabVisible` ; property
    db vaFalse
    db vaNull ; end properties
    db 6, `TPanel` ; component class
    db 12, `PanelControl` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt16
    dw 347
    db 5, `Width` ; property
    db vaInt16
    dw 504
    db 6, `Height` ; property
    db vaInt8
    db 41
    db 5, `Align` ; property
    db vaIdent
    db 8, `alBottom` ; Ident
    db 10, `BevelOuter` ; property
    db vaIdent
    db 6, `bvNone` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 10, `DesignSize` ; property
    db vaList
    db vaInt16
    dw 504
    db vaInt8
    db 41
    db vaNull
    db vaNull ; end properties
    db 6, `TBevel` ; component class
    db 13, `BevelApplyRun` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 376
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt8
    db 3
    db 6, `Height` ; property
    db vaInt8
    db 41
    db 5, `Shape` ; property
    db vaIdent
    db 11, `bsRightLine` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 15, `TTntSpeedButton` ; component class
    db 15, `SpeedButtonHigh` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 77
    db 3, `Top` ; property
    db vaInt8
    db 10
    db 5, `Width` ; property
    db vaInt8
    db 70
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 7, `Caption` ; property
    db vaString
    db 5, `#High` ; String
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db 7, `OnClick` ; property
    db vaIdent
    db 20, `SpeedButtonHighClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 15, `TTntSpeedButton` ; component class
    db 17, `SpeedButtonMedium` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 148
    db 3, `Top` ; property
    db vaInt8
    db 10
    db 5, `Width` ; property
    db vaInt8
    db 70
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 7, `Caption` ; property
    db vaString
    db 7, `#Medium` ; String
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db 7, `OnClick` ; property
    db vaIdent
    db 22, `SpeedButtonMediumClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 15, `TTntSpeedButton` ; component class
    db 14, `SpeedButtonLow` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 218
    db 3, `Top` ; property
    db vaInt8
    db 10
    db 5, `Width` ; property
    db vaInt8
    db 70
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 7, `Caption` ; property
    db vaString
    db 4, `#Low` ; String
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db 7, `OnClick` ; property
    db vaIdent
    db 19, `SpeedButtonLowClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 15, `TTntSpeedButton` ; component class
    db 21, `SpeedButtonAutoDetect` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 288
    db 3, `Top` ; property
    db vaInt8
    db 10
    db 5, `Width` ; property
    db vaInt8
    db 88
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 7, `Caption` ; property
    db vaString
    db 12, `#Auto detect` ; String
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db 7, `OnClick` ; property
    db vaIdent
    db 26, `SpeedButtonAutoDetectClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 15, `TTntSpeedButton` ; component class
    db 16, `SpeedButtonUltra` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 6
    db 3, `Top` ; property
    db vaInt8
    db 10
    db 5, `Width` ; property
    db vaInt8
    db 70
    db 6, `Height` ; property
    db vaInt8
    db 22
    db 7, `Caption` ; property
    db vaString
    db 6, `#Ultra` ; String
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db 7, `OnClick` ; property
    db vaIdent
    db 21, `SpeedButtonUltraClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 10, `TTntButton` ; component class
    db 17, `ButtonApplyAndRun` ; component name
    db 4, `Left` ; property
    db vaInt16
    dw 383
    db 3, `Top` ; property
    db vaInt8
    db 9
    db 5, `Width` ; property
    db vaInt8
    db 114
    db 6, `Height` ; property
    db vaInt8
    db 25
    db 7, `Anchors` ; property
    db vaSet
    db 7, `akRight` ; set member
    db 8, `akBottom` ; set member
    db 0 ; end set
    db 7, `Caption` ; property
    db vaString
    db 10, `#Apply/run` ; String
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ParentFont` ; property
    db vaFalse
    db 8, `TabOrder` ; property
    db vaInt8
    db 0
    db 7, `OnClick` ; property
    db vaIdent
    db 22, `ButtonApplyAndRunClick` ; Ident
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 15, `TTntPageControl` ; component class
    db 11, `PageControl` ; component name
    db 4, `Left` ; property
    db vaInt8
    db 0
    db 3, `Top` ; property
    db vaInt8
    db 0
    db 5, `Width` ; property
    db vaInt16
    dw 504
    db 6, `Height` ; property
    db vaInt16
    dw 347
    db 10, `ActivePage` ; property
    db vaIdent
    db 13, `TabSheetVideo` ; Ident
    db 5, `Align` ; property
    db vaIdent
    db 8, `alClient` ; Ident
    db 8, `TabOrder` ; property
    db vaInt8
    db 1
    db vaNull ; end properties
    db 12, `TTntTabSheet` ; component class
    db 13, `TabSheetVideo` ; component name
    db 7, `Caption` ; property
    db vaString
    db 5, `Video` ; String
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
    db 6, `Tahoma` ; String
    db 10, `Font.Style` ; property
    db vaSet
    db 0 ; end set
    db 10, `ImageIndex` ; property
    db vaInt8
    db 1
    db 10, `ParentFont` ; property
    db vaFalse
    db vaNull ; end properties
    db 0 ; end children
    db 12, `TTntTabSheet` ; component class
    db 15, `TabSheetEffects` ; component name
    db 7, `Caption` ; property
    db vaString
    db 7, `Effects` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 2
    db vaNull ; end properties
    db 0 ; end children
    db 12, `TTntTabSheet` ; component class
    db 17, `TabSheetInterface` ; component name
    db 7, `Caption` ; property
    db vaString
    db 9, `Interface` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 4
    db vaNull ; end properties
    db 0 ; end children
    db 12, `TTntTabSheet` ; component class
    db 15, `TabSheetControl` ; component name
    db 7, `Caption` ; property
    db vaString
    db 7, `Control` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 3
    db vaNull ; end properties
    db 0 ; end children
    db 12, `TTntTabSheet` ; component class
    db 13, `TabSheetSound` ; component name
    db 7, `Caption` ; property
    db vaString
    db 5, `Sound` ; String
    db 10, `ImageIndex` ; property
    db vaInt8
    db 4
    db vaNull ; end properties
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children
    db 0 ; end children

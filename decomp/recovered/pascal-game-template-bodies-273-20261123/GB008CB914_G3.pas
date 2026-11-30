unit GB008CB914_G3;
{@KEY 008CB914} {@SIZE 800} {@SYM TFormDWSDebugger.ListBoxWatchesDrawItem} {@NOTE hand-written: TFormDWSDebugger.ListBoxWatchesDrawItem owner-draws the watch list (grey entries without value, selection colours, changed-value image, text, focus frame)}
interface
uses Windows, Messages, SysUtils, Classes;
type
  TColor = -$7FFFFFFF-1..$7FFFFFFF;
  TFontCharset = 0..255;
  TBrushStyle = (bsSolid, bsClear, bsHorizontal, bsVertical, bsFDiagonal, bsBDiagonal, bsCross, bsDiagCross);

  { Graphics.TFont: the setters used here }
  TFont = class(TPersistent)
  public
    procedure dep_0043184C(Value: TColor);   // SetColor
    procedure dep_00431B7C(Value: TFontCharset);   // SetCharset
    property Charset: TFontCharset write dep_00431B7C;
    property Color: TColor write dep_0043184C;
  end;

  { Graphics.TPen: the setter used here }
  TPen = class(TPersistent)
  public
    procedure dep_00431D38(Value: TColor);   // SetColor
    property Color: TColor write dep_00431D38;
  end;

  { Graphics.TBrush: the setters used here }
  TBrush = class(TPersistent)
  public
    procedure dep_00432038(Value: TColor);   // SetColor
    procedure dep_00432154(Value: TBrushStyle);   // SetStyle
    property Color: TColor write dep_00432038;
    property Style: TBrushStyle write dep_00432154;
  end;

  { Graphics.TCanvas: Delphi 7 field list up to the brush, and the drawing methods used here }
  TCanvas = class(TPersistent)
  private
    FHandle: HDC;
    State: Byte;   // TCanvasState
    FFont: TFont;
    FPen: TPen;
    FBrush: TBrush;
  public
    procedure dep_004326D0(const Rect: TRect);   // FillRect
    procedure dep_004328A4(const Rect: TRect);   // Rectangle(const Rect: TRect)
    procedure dep_00432920(X, Y: Integer; const Text: string);   // TextOut
    property Brush: TBrush read FBrush;
    property Font: TFont read FFont;
    property Pen: TPen read FPen;
  end;

  TWinControl = class;
  TAlign = (alNone, alTop, alBottom, alLeft, alRight, alClient, alCustom);
  TMouseButton = (mbLeft, mbRight, mbMiddle);
  TMouseEvent = procedure(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer) of object;
  TMouseMoveEvent = procedure(Sender: TObject; Shift: TShiftState; X, Y: Integer) of object;

  { Controls.TControl (VMT 0x487200, size 0x15C): Delphi 7 field list (Controls.pas), types reduced
    to size-equivalent ones where the VCL type is not declared here; new virtual slots 12..34 }
  TControl = class(TComponent)
  private
    FParent: TWinControl;
    FWindowProc: TNotifyEvent;   // TWndMethod
    FLeft: Integer;
    FTop: Integer;
    FWidth: Integer;
    FHeight: Integer;
    FControlStyle: LongWord;   // TControlStyle
    FControlState: Word;   // TControlState
    FDesktopFont: Boolean;
    FVisible: Boolean;
    FEnabled: Boolean;
    FParentFont: Boolean;
    FParentColor: Boolean;
    FAlign: TAlign;
    FAutoSize: Boolean;
    FDragMode: Byte;   // TDragMode
    FIsControl: Boolean;
    FBiDiMode: Byte;   // TBiDiMode
    FParentBiDiMode: Boolean;
    FAnchors: Byte;   // TAnchors
    FAnchorMove: Boolean;
    FText: PChar;
    FFont: TObject;   // TFont
    FActionLink: TObject;   // TControlActionLink
    FColor: Integer;   // TColor
    FConstraints: TObject;   // TSizeConstraints
    FCursor: Smallint;   // TCursor
    FDragCursor: Smallint;   // TCursor
    FPopupMenu: TObject;   // TPopupMenu
    FHint: string;
    FFontHeight: Integer;
    FAnchorRules: TPoint;
    FOriginalParentSize: TPoint;
    FScalingFlags: Byte;   // TScalingFlags
    FShowHint: Boolean;
    FParentShowHint: Boolean;
    FDragKind: Byte;   // TDragKind
    FDockOrientation: Byte;   // TDockOrientation
    FHostDockSite: TObject;   // TWinControl
    FWheelAccumulator: Integer;
    FUndockWidth: Integer;
    FUndockHeight: Integer;
    FLRDockWidth: Integer;
    FTBDockHeight: Integer;
    FFloatingDockSiteClass: TObject;   // TWinControlClass
    FOnCanResize: TNotifyEvent;   // TCanResizeEvent
    FOnConstrainedResize: TNotifyEvent;   // TConstrainedResizeEvent
    FOnMouseDown: TMouseEvent;
    FOnMouseMove: TMouseMoveEvent;
    FOnMouseUp: TMouseEvent;
    FOnDragDrop: TNotifyEvent;   // TDragDropEvent
    FOnDragOver: TNotifyEvent;   // TDragOverEvent
    FOnResize: TNotifyEvent;
    FOnStartDock: TNotifyEvent;   // TStartDockEvent
    FOnEndDock: TNotifyEvent;   // TEndDragEvent
    FOnStartDrag: TNotifyEvent;   // TStartDragEvent
    FOnEndDrag: TNotifyEvent;   // TEndDragEvent
    FOnClick: TNotifyEvent;
    FOnDblClick: TNotifyEvent;
    FOnContextPopup: TNotifyEvent;   // TContextPopupEvent
    FOnMouseWheel: TNotifyEvent;   // TMouseWheelEvent
    FOnMouseWheelDown: TNotifyEvent;   // TMouseWheelUpDownEvent
    FOnMouseWheelUp: TNotifyEvent;   // TMouseWheelUpDownEvent
    FHelpType: Byte;   // THelpType
    FHelpKeyword: string;   // String
    FHelpContext: Integer;   // THelpContext
  public
    procedure dep_0048CAC0; virtual;   // slot 12
    procedure dep_0048CABC; virtual;   // slot 13
    procedure dep_0048CB8C; virtual;   // slot 14
    procedure dep_0048AE50; virtual;   // slot 15
    procedure dep_0048B5BC; virtual;   // slot 16
    procedure dep_0048B520; virtual;   // slot 17
    procedure dep_0048BE48; virtual;   // slot 18
    procedure dep_0048AD98; virtual;   // slot 19
    procedure dep_0048AD9C; virtual;   // slot 20
    procedure dep_0048DDC8; virtual;   // slot 21
    procedure dep_0048DDF4; virtual;   // slot 22
    procedure dep_0048B904; virtual;   // slot 23
    procedure dep_0048AF14; virtual;   // slot 24
    procedure dep_0048BA90; virtual;   // slot 25
    procedure SetParent(AParent: TWinControl); virtual;   // slot 26 (0x48BA08)
    procedure dep_0048BD1C; virtual;   // slot 27
    procedure dep_0048BBC8; virtual;   // slot 28
    procedure dep_0048CDBC; virtual;   // slot 29
    procedure dep_0048DE78; virtual;   // slot 30
    procedure dep_0048C008; virtual;   // slot 31
    procedure dep_0048C084; virtual;   // slot 32
    procedure dep_0048B0C8; virtual;   // slot 33
    procedure dep_0048C064; virtual;   // slot 34
    procedure dep_0048BB64(const Value: string);   // TControl.SetText
    procedure dep_0048B020(Value: TAlign);   // TControl.SetAlign
    procedure dep_0048B27C(Value: Integer);   // TControl.SetLeft
    procedure dep_0048B2A0(Value: Integer);   // TControl.SetTop
    procedure dep_0048B2C8(Value: Integer);   // TControl.SetWidth
    procedure dep_0048B2EC(Value: Integer);   // TControl.SetHeight
    property Align: TAlign read FAlign write dep_0048B020;
    property Color: Integer read FColor;
    property Left: Integer read FLeft write dep_0048B27C;
    property Parent: TWinControl read FParent write SetParent;
    property OnMouseDown: TMouseEvent read FOnMouseDown write FOnMouseDown;
    property OnMouseMove: TMouseMoveEvent read FOnMouseMove write FOnMouseMove;
    property Top: Integer read FTop write dep_0048B2A0;
    property Width: Integer read FWidth write dep_0048B2C8;
    property Height: Integer read FHeight write dep_0048B2EC;
    property Caption: string write dep_0048BB64;
    property Text: string write dep_0048BB64;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
  end;

  { Controls.TWinControl (VMT 0x4878E4, size 0x204): new virtual slots 35..49 }
  TWinControl = class(TControl)
  private
    FAlignLevel: Word;
    FBevelEdges: Byte;   // TBevelEdges
    FBevelInner: Byte;   // TBevelCut
    FBevelOuter: Byte;   // TBevelCut
    FBevelKind: Byte;   // TBevelKind
    FBevelWidth: Integer;   // TBevelWidth
    FBorderWidth: Integer;   // TBorderWidth
    FBrush: TObject;   // TBrush
    FDefWndProc: Pointer;
    FDockClients: TList;
    FDockManager: IInterface;   // IDockManager
    FHandle: Integer;   // HWnd
    FImeMode: Byte;   // TImeMode
    FImeName: string;   // TImeName
    FObjectInstance: Pointer;
    FParentWindow: Integer;   // HWnd
    FTabList: TList;
    FControls: TList;
    FWinControls: TList;
    FTabOrder: Integer;
    FTabStop: Boolean;
    FCtl3D: Boolean;
    FShowing: Boolean;
    FUseDockManager: Boolean;
    FDockSite: Boolean;
    FParentCtl3D: Boolean;
    FOnDockDrop: TNotifyEvent;   // TDockDropEvent
    FOnDockOver: TNotifyEvent;   // TDockOverEvent
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
    FOnGetSiteInfo: TNotifyEvent;   // TGetSiteInfoEvent
    FOnKeyDown: TNotifyEvent;   // TKeyEvent
    FOnKeyPress: TNotifyEvent;   // TKeyPressEvent
    FOnKeyUp: TNotifyEvent;   // TKeyEvent
    FOnUnDock: TNotifyEvent;   // TUnDockEvent
    FDoubleBuffered: Boolean;
    FInImeComposition: Boolean;
    FDesignSize: TPoint;
  public
    procedure dep_0048E390; virtual;   // slot 35
    procedure dep_0048EA24; virtual;   // slot 36
    procedure dep_0048F7C4; virtual;   // slot 37
    procedure dep_0048F1B0; virtual;   // slot 38
    procedure dep_0048F4AC; virtual;   // slot 39
    procedure dep_0048F2DC; virtual;   // slot 40
    procedure dep_0048F85C; virtual;   // slot 41
    procedure dep_0048F860; virtual;   // slot 42
    procedure dep_0048F718; virtual;   // slot 43
    procedure dep_0048F6C0; virtual;   // slot 44
    procedure dep_00492338; virtual;   // slot 45
    procedure dep_00490108; virtual;   // slot 46
    procedure dep_0049352C; virtual;   // slot 47
    procedure dep_00491FB4; virtual;   // slot 48
    procedure dep_004922A4; virtual;   // slot 49
    procedure dep_0048FA58(Value: Integer);   // TWinControl.SetParentWindow
    function dep_00492324: Integer;   // TWinControl.GetHandle
    property Handle: Integer read dep_00492324;
    property ParentWindow: Integer write dep_0048FA58;
  end;

  { Controls.TCustomListControl (VMT 0x4885C8, size 0x208): new virtual slots 50..59 }
  TCustomListControl = class(TWinControl)
  protected
    function GetCount: Integer; virtual; abstract;   // slot 50
    function GetItemIndex: Integer; virtual; abstract;   // slot 51
    procedure SetItemIndex(const Value: Integer); overload; virtual; abstract;   // slot 52
  public
    procedure AddItem(Item: String; AObject: TObject); virtual; abstract;   // slot 53
    procedure Clear; virtual; abstract;   // slot 54
    procedure ClearSelection; virtual; abstract;   // slot 55
    procedure CopySelection(Destination: TCustomListControl); virtual; abstract;   // slot 56
    procedure DeleteSelected; virtual; abstract;   // slot 57
    procedure dep_0049730C(Destination: TCustomListControl); virtual;   // slot 58, MoveSelection
    procedure SelectAll; virtual; abstract;   // slot 59
    property ItemIndex: Integer read GetItemIndex write SetItemIndex;
  end;

  { Controls.TCustomMultiSelectListControl (VMT 0x488748, size 0x20C): slots 60, 61 }
  TCustomMultiSelectListControl = class(TCustomListControl)
  protected
    FMultiSelect: Boolean;
    function GetSelCount: Integer; virtual; abstract;   // slot 60
    procedure SetMultiSelect(Value: Boolean); virtual; abstract;   // slot 61
  end;

  { StdCtrls.TCustomListBox (VMT 0x4662C0, size 0x27C): Delphi 7 field list (StdCtrls.pas), types reduced
    to size-equivalent ones where the VCL type is not declared here; new virtual slots 62, 63 }
  TCustomListBox = class(TCustomMultiSelectListControl)
  private
    FAutoComplete: Boolean;
    FCount: Integer;
    FItems: TStrings;
    FFilter: String;
    FLastTime: Cardinal;
    FBorderStyle: Byte;   // TBorderStyle
    FCanvas: TCanvas;
    FColumns: Integer;
    FItemHeight: Integer;
    FOldCount: Integer;
    FStyle: Byte;   // TListBoxStyle
    FIntegralHeight: Boolean;
    FSorted: Boolean;
    FExtendedSelect: Boolean;
    FTabWidth: Integer;
    FSaveItems: TStringList;
    FSaveTopIndex: Integer;
    FSaveItemIndex: Integer;
    FOnDrawItem: TNotifyEvent;   // TDrawItemEvent
    FOnMeasureItem: TNotifyEvent;   // TMeasureItemEvent
    FOnData: TNotifyEvent;   // TLBGetDataEvent
    FOnDataFind: TNotifyEvent;   // TLBFindDataEvent
    FOnDataObject: TNotifyEvent;   // TLBGetDataObjectEvent
  protected
    FMoving: Boolean;
  public
    property Canvas: TCanvas read FCanvas;
    property Count: Integer read GetCount;
    property Items: TStrings read FItems;
  end;
  { Forms.TScrollingWinControl (VMT 0x470E70, size 0x21C): new virtual slots 50..52 }
  TScrollingWinControl = class(TWinControl)
  private
    FHorzScrollBar: TObject;   // TControlScrollBar
    FVertScrollBar: TObject;   // TControlScrollBar
    FAutoScroll: Boolean;
    FAutoRangeCount: Integer;
    FUpdatingScrollBars: Boolean;
  protected
    function dep_00474600: Boolean; virtual;   // slot 50, AutoScrollEnabled
    procedure dep_004748B0(AControl: TControl); virtual;   // slot 51, AutoScrollInView
    procedure dep_00474AE4(State: Byte); virtual;   // slot 52, Resizing
  end;

  { Forms.TCustomForm (VMT 0x471DD8, size 0x2F8): Delphi 7.1 field list (Forms.pas), types reduced
    to size-equivalent ones where the VCL type is not declared here; new virtual slots 53..60 }
  TCustomForm = class(TScrollingWinControl)
  private
    FActiveControl: TWinControl;
    FFocusedControl: TWinControl;
    FBorderIcons: Byte;   // TBorderIcons
    FBorderStyle: Byte;   // TFormBorderStyle
    FSizeChanging: Boolean;
    FWindowState: Byte;   // TWindowState
    FShowAction: Byte;   // TShowAction
    FKeyPreview: Boolean;
    FActive: Boolean;
    FFormStyle: Byte;   // TFormStyle
    FPosition: Byte;   // TPosition
    FDefaultMonitor: Byte;   // TDefaultMonitor
    FTileMode: Byte;   // TTileMode
    FDropTarget: Boolean;
    FOldCreateOrder: Boolean;
    FPrintScale: Byte;   // TPrintScale
    FCanvas: TObject;   // TControlCanvas
    FHelpFile: string;
    FIcon: TObject;   // TIcon
    FInCMParentBiDiModeChanged: Boolean;
    FMenu: TObject;   // TMainMenu
    FModalResult: Integer;   // TModalResult
    FDesigner: IInterface;   // IDesignerHook
    FClientHandle: Integer;   // HWND
    FWindowMenu: TObject;   // TMenuItem
    FPixelsPerInch: Integer;
    FObjectMenuItem: TObject;   // TMenuItem
    FOleForm: IInterface;   // IOleForm
    FClientWidth: Integer;
    FClientHeight: Integer;
    FTextHeight: Integer;
    FDefClientProc: Pointer;   // TFarProc
    FClientInstance: Pointer;   // TFarProc
    FActiveOleControl: TWinControl;
    FSavedBorderStyle: Byte;   // TFormBorderStyle
    FOnActivate: TNotifyEvent;
    FOnClose: TNotifyEvent;   // TCloseEvent
    FOnCloseQuery: TNotifyEvent;   // TCloseQueryEvent
    FOnDeactivate: TNotifyEvent;
    FOnHelp: TNotifyEvent;   // THelpEvent
    FOnHide: TNotifyEvent;
    FOnPaint: TNotifyEvent;
    FOnShortCut: TNotifyEvent;   // TShortCutEvent
    FOnShow: TNotifyEvent;
    FOnCreate: TNotifyEvent;
    FOnDestroy: TNotifyEvent;
    FAlphaBlend: Boolean;
    FAlphaBlendValue: Byte;
    FScreenSnap: Boolean;
    FSnapBuffer: Integer;
    FTransparentColor: Boolean;
    FTransparentColorValue: Integer;   // TColor
  protected
    FActionLists: TList;
    FFormState: Byte;   // TFormState
    procedure dep_00475290; virtual;   // slot 53, DoCreate
    procedure dep_0047530C; virtual;   // slot 54, DoDestroy
    procedure dep_0047956C; virtual;   // slot 55, UpdateActions
  public
    procedure dep_0047916C;   // Hide
    constructor Create(AOwner: TComponent); override;   // 0x474E04
    constructor dep_00474FC8(AOwner: TComponent; Dummy: Integer = 0); virtual;   // slot 56, CreateNew
    function dep_00479070: Boolean; virtual;   // slot 57, CloseQuery
    function dep_00477748(Control: TWinControl): Boolean; virtual;   // slot 58, SetFocusedControl
    function dep_00479224: Integer; virtual;   // slot 59, ShowModal
    function dep_00475D00(Child: TControl; var Message: TMessage): Boolean; virtual;   // slot 60, WantChildKey
  end;

  { Forms.TForm (VMT 0x4720DC, size 0x2F8) }
  TForm = class(TCustomForm)
  end;
  TOwnerDrawState = set of (odSelected, odGrayed, odDisabled, odChecked, odFocused, odDefault,
    odHotLight, odInactive, odNoAccel, odNoFocusRect, odReserved1, odReserved2, odComboBoxEdit);
  TCloseAction = (caNone, caHide, caFree, caMinimize);

  TListBox = class(TCustomListBox)
  end;

  TFontStyle = (fsBold, fsItalic, fsUnderline, fsStrikeOut);
  TFontStyles = set of TFontStyle;

  { SynEditHighlighter.TSynHighlighterAttributes: the two setters used here }
  TSynHighlighterAttributes = class(TPersistent)
  public
    procedure dep_008A223C(Value: Integer);   // SetForeground(TColor)
    procedure dep_008A224C(Value: TFontStyles);   // SetStyle
    property Foreground: Integer write dep_008A223C;
    property Style: TFontStyles write dep_008A224C;
  end;

  { SynHighlighterPas.TSynPasSyn (VMT 0x8BD2CC, size 0xEC4), named by its native VMT-76 slot for the
    checked class-reference binding; only the attribute fields used here are modelled }
  TC008BD280 = class(TComponent)
  private
    FHighlighterFields: array[$30..$E8F] of Byte;   // TSynCustomHighlighter and the scanner tables
    FAttriE90: TSynHighlighterAttributes;
    FAttriE94: TSynHighlighterAttributes;
    FAttriE98: TSynHighlighterAttributes;
    FAttriE9C: TSynHighlighterAttributes;
    FAttriEA0: TSynHighlighterAttributes;
    FAttriEA4: TSynHighlighterAttributes;
    FAttriEA8: TSynHighlighterAttributes;
    FAttriEAC: TSynHighlighterAttributes;
    FAttriEB0: TSynHighlighterAttributes;
  public
    constructor Create(AOwner: TComponent); override;   // 0x8BF208
    property StringAttri: TSynHighlighterAttributes read FAttriE90;
    property KeyAttri: TSynHighlighterAttributes read FAttriE98;
    property NumberAttri: TSynHighlighterAttributes read FAttriE9C;
    property CommentAttri: TSynHighlighterAttributes read FAttriEB0;
  end;
  TSynPasSyn = TC008BD280;

  { SynEditMiscClasses.TSynGutter: the setters used here }
  TSynGutter = class(TPersistent)
  public
    procedure dep_008A4570(Value: Boolean);   // SetShowLineNumbers
    procedure dep_008A4620(Value: Integer);   // SetLineNumberStart
    property ShowLineNumbers: Boolean write dep_008A4570;
    property LineNumberStart: Integer write dep_008A4620;
  end;

  { SynEditTextBuffer.TSynEditUndoList: the setter used here }
  TSynEditUndoList = class(TPersistent)
  public
    procedure dep_008A6C78(Value: Integer);   // SetMaxUndoActions
    property MaxUndoActions: Integer write dep_008A6C78;
  end;

  TSynEditorOption = (eoAltSetsColumnMode, eoAutoIndent, eoAutoSizeMaxScrollWidth, eoDisableScrollArrows,
    eoDragDropEditing, eoDropFiles, eoEnhanceHomeKey, eoEnhanceEndKey, eoGroupUndo, eoHalfPageScroll,
    eoHideShowScrollbars, eoKeepCaretX, eoNoCaret, eoNoSelection, eoRightMouseMovesCursor, eoScrollByOneLess,
    eoScrollHintFollows, eoScrollPastEof, eoScrollPastEol, eoShowScrollHint, eoShowSpecialChars,
    eoSmartTabDelete, eoSmartTabs, eoSpecialLineDefaultFg, eoTabIndent, eoTabsToSpaces, eoTrimTrailingSpaces);
  TSynEditorOptions = set of TSynEditorOption;
  TGutterClickEvent = procedure(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TObject) of object;
  TSpecialLineColorsEvent = procedure(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: Integer) of object;

  { Controls.TCustomControl (VMT 0x487DE0, size 0x20C) }
  TCustomControl = class(TWinControl)
  private
    FCanvas: TObject;   // TCanvas
  end;

  { SynEdit.TSynEdit (VMT 0x8AA68C, size 0x438), named by its VMT-76 slot for the checked class-reference
    binding; only the members used here are modelled }
  TC008AA640 = class(TCustomControl)
  private
    FEditorFields: array[$210..$28F] of Byte;   // TCustomSynEdit fields not used here
    FUndoList: TSynEditUndoList;
    FEditorFields2: array[$294..$2FF] of Byte;
    FGutter: TSynGutter;
    FEditorFields3: array[$304..$367] of Byte;
    FOnGutterClick: TGutterClickEvent;
    FEditorFields4: array[$370..$39F] of Byte;
    FOnSpecialLineColors: TSpecialLineColorsEvent;
  public
    constructor Create(AOwner: TComponent); override;   // TCustomSynEdit.Create 0x8ABA04
    function dep_008AC1C8: TFont;   // GetFont
    function dep_008B9210: TSynEditorOptions;   // GetOptions
    procedure dep_008B921C(Value: TSynEditorOptions);   // SetOptions
    procedure dep_008B531C(Value: TC008BD280);   // SetHighlighter
    procedure dep_008B8984(Value: Integer);   // SetTabWidth
    procedure dep_008BCF18(Value: Boolean);   // SetWantReturns
    procedure dep_008BCF20(Value: Boolean);   // SetWantTabs
    property Font: TFont read dep_008AC1C8;
    property Gutter: TSynGutter read FGutter;
    property Highlighter: TC008BD280 write dep_008B531C;
    property Options: TSynEditorOptions read dep_008B9210 write dep_008B921C;
    property TabWidth: Integer write dep_008B8984;
    property UndoList: TSynEditUndoList read FUndoList;
    property WantReturns: Boolean write dep_008BCF18;
    property WantTabs: Boolean write dep_008BCF20;
    property OnGutterClick: TGutterClickEvent read FOnGutterClick write FOnGutterClick;
    property OnSpecialLineColors: TSpecialLineColorsEvent read FOnSpecialLineColors write FOnSpecialLineColors;
  end;
  TSynEdit = TC008AA640;

  { ImgList.TCustomImageList: the drawing method used here }
  TCustomImageList = class(TComponent)
  public
    procedure dep_0047ECB0(Canvas: TCanvas; X, Y, Index: Integer; Enabled: Boolean = True);   // Draw
  end;
  { frmDWSDebugger.TFormDWSDebugger (VMT 0x8CA28C, size 0x3C0): the 39 published fields (types reduced
    to the declared VCL mirrors), its 21 published handlers in method-table order and the private fields }
  TFormDWSDebugger = class(TForm)
    ActionList: TComponent;   // TActionList
    ActionDebugStepOver: TComponent;   // TAction
    Splitter2: TControl;   // TSplitter
    ImageList: TCustomImageList;   // TImageList
    ActionDebugSetBreakpoint: TComponent;   // TAction
    ActionDebugRun: TComponent;   // TAction
    ActionEditWatch: TComponent;   // TAction
    PanelMenu: TWinControl;   // TPanel
    PanelToolbar2: TWinControl;   // TPanel
    PanelToolbar1: TWinControl;   // TPanel
    ToolBar: TWinControl;   // TToolBar
    ToolButtonStepOver: TControl;   // TToolButton
    ToolButtonDebugRun: TControl;   // TToolButton
    ToolButtonBreakpoint: TControl;   // TToolButton
    ToolButton1: TControl;   // TToolButton
    PanelWatches: TWinControl;   // TPanel
    Panel1: TWinControl;   // TPanel
    ListBoxWatches: TListBox;
    PanelWatchStack: TWinControl;   // TPanel
    Panel2: TWinControl;   // TPanel
    ListBoxStack: TListBox;
    SpeedButtonAddStackVariable: TControl;   // TSpeedButton
    SpeedButtonDeleteStackVariable: TControl;   // TSpeedButton
    SpeedButtonEvaluate: TControl;   // TSpeedButton
    Splitter1: TControl;   // TSplitter
    ToolButtonStepInto: TControl;   // TToolButton
    ActionDebugStepInto: TComponent;   // TAction
    ToolButton2: TControl;   // TToolButton
    ActionAddStackVariable: TComponent;   // TAction
    ActionDeleteStackVariable: TComponent;   // TAction
    ActionEvaluateScript: TComponent;   // TAction
    ToolButtonDeleteAllBreakpoints: TControl;   // TToolButton
    ToolButtonDebugger: TControl;   // TToolButton
    SpeedButtonDeleteWatch: TControl;   // TSpeedButton
    SpeedButtonAddWatch: TControl;   // TSpeedButton
    ActionDeleteWatch: TComponent;   // TAction
    ActionAddWatch: TComponent;   // TAction
    PanelEditor: TWinControl;   // TPanel
    CheckBoxWatches: TWinControl;   // TCheckBox
    procedure ActionDebugStepOverExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionDebugRunExecute(Sender: TObject);
    procedure ActionEditWatchExecute(Sender: TObject);
    procedure ListBoxStackDblClick(Sender: TObject);
    procedure ActionDebugStepIntoExecute(Sender: TObject);
    procedure ActionAddStackVariableExecute(Sender: TObject);
    procedure ActionDeleteStackVariableExecute(Sender: TObject);
    procedure ActionEvaluateScriptExecute(Sender: TObject);
    procedure ListBoxWatchesDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
    procedure ToolButtonDeleteAllBreakpointsClick(Sender: TObject);
    procedure ToolButtonDebuggerClick(Sender: TObject);
    procedure ListBoxStackDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
    procedure ActionDeleteWatchExecute(Sender: TObject);
    procedure ActionAddWatchExecute(Sender: TObject);
    procedure ListBoxWatchesMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormCreate(Sender: TObject);
    procedure SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TObject);
    procedure SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: Integer);
    procedure SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure SynEditMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
  private
    FSynEdit: TSynEdit;
    FHighlighter: TSynPasSyn;
    F39C: Integer;
    F3A0: Integer;
    F3A4: TStrings;
    F3A8: TStrings;
    F3AC: Integer;
    F3B0: TObject;
    F3B4: TObject;
    F3B8: Boolean;
    F3B9: Boolean;
  end;
implementation
procedure TFont.dep_0043184C(Value: TColor); begin end;
procedure TFont.dep_00431B7C(Value: TFontCharset); begin end;
procedure TPen.dep_00431D38(Value: TColor); begin end;
procedure TBrush.dep_00432038(Value: TColor); begin end;
procedure TBrush.dep_00432154(Value: TBrushStyle); begin end;
procedure TCanvas.dep_004326D0(const Rect: TRect); begin end;
procedure TCanvas.dep_004328A4(const Rect: TRect); begin end;
procedure TCanvas.dep_00432920(X, Y: Integer; const Text: string); begin end;
procedure TControl.dep_0048CAC0; begin end;
procedure TControl.dep_0048CABC; begin end;
procedure TControl.dep_0048CB8C; begin end;
procedure TControl.dep_0048AE50; begin end;
procedure TControl.dep_0048B5BC; begin end;
procedure TControl.dep_0048B520; begin end;
procedure TControl.dep_0048BE48; begin end;
procedure TControl.dep_0048AD98; begin end;
procedure TControl.dep_0048AD9C; begin end;
procedure TControl.dep_0048DDC8; begin end;
procedure TControl.dep_0048DDF4; begin end;
procedure TControl.dep_0048B904; begin end;
procedure TControl.dep_0048AF14; begin end;
procedure TControl.dep_0048BA90; begin end;
procedure TControl.SetParent(AParent: TWinControl); begin end;
procedure TControl.dep_0048BD1C; begin end;
procedure TControl.dep_0048BBC8; begin end;
procedure TControl.dep_0048CDBC; begin end;
procedure TControl.dep_0048DE78; begin end;
procedure TControl.dep_0048C008; begin end;
procedure TControl.dep_0048C084; begin end;
procedure TControl.dep_0048B0C8; begin end;
procedure TControl.dep_0048C064; begin end;
procedure TControl.dep_0048BB64(const Value: string); begin end;
procedure TWinControl.dep_0048E390; begin end;
procedure TWinControl.dep_0048EA24; begin end;
procedure TWinControl.dep_0048F7C4; begin end;
procedure TWinControl.dep_0048F1B0; begin end;
procedure TWinControl.dep_0048F4AC; begin end;
procedure TWinControl.dep_0048F2DC; begin end;
procedure TWinControl.dep_0048F85C; begin end;
procedure TWinControl.dep_0048F860; begin end;
procedure TWinControl.dep_0048F718; begin end;
procedure TWinControl.dep_0048F6C0; begin end;
procedure TWinControl.dep_00492338; begin end;
procedure TWinControl.dep_00490108; begin end;
procedure TWinControl.dep_0049352C; begin end;
procedure TWinControl.dep_00491FB4; begin end;
procedure TWinControl.dep_004922A4; begin end;
procedure TControl.dep_0048B27C(Value: Integer); begin end;
procedure TControl.dep_0048B2A0(Value: Integer); begin end;
procedure TControl.dep_0048B2C8(Value: Integer); begin end;
procedure TControl.dep_0048B2EC(Value: Integer); begin end;
procedure TControl.dep_0048B020(Value: TAlign); begin end;
procedure TWinControl.dep_0048FA58(Value: Integer); begin end;
function TWinControl.dep_00492324: Integer; begin Result := 0; end;
procedure TCustomListControl.dep_0049730C(Destination: TCustomListControl); begin end;
function TScrollingWinControl.dep_00474600: Boolean; begin Result := False; end;
procedure TScrollingWinControl.dep_004748B0(AControl: TControl); begin end;
procedure TScrollingWinControl.dep_00474AE4(State: Byte); begin end;
procedure TCustomForm.dep_00475290; begin end;
procedure TCustomForm.dep_0047530C; begin end;
procedure TCustomForm.dep_0047956C; begin end;
constructor TCustomForm.Create(AOwner: TComponent); begin end;
constructor TCustomForm.dep_00474FC8(AOwner: TComponent; Dummy: Integer); begin end;
function TCustomForm.dep_00479070: Boolean; begin Result := False; end;
function TCustomForm.dep_00477748(Control: TWinControl): Boolean; begin Result := False; end;
function TCustomForm.dep_00479224: Integer; begin Result := 0; end;
function TCustomForm.dep_00475D00(Child: TControl; var Message: TMessage): Boolean; begin Result := False; end;
procedure TCustomForm.dep_0047916C; begin end;
procedure TSynHighlighterAttributes.dep_008A223C(Value: Integer); begin end;
procedure TSynHighlighterAttributes.dep_008A224C(Value: TFontStyles); begin end;
constructor TC008BD280.Create(AOwner: TComponent); begin end;
procedure TSynGutter.dep_008A4570(Value: Boolean); begin end;
procedure TSynGutter.dep_008A4620(Value: Integer); begin end;
procedure TSynEditUndoList.dep_008A6C78(Value: Integer); begin end;
constructor TC008AA640.Create(AOwner: TComponent); begin end;
function TC008AA640.dep_008AC1C8: TFont; begin Result := nil; end;
function TC008AA640.dep_008B9210: TSynEditorOptions; begin Result := []; end;
procedure TC008AA640.dep_008B921C(Value: TSynEditorOptions); begin end;
procedure TC008AA640.dep_008B531C(Value: TC008BD280); begin end;
procedure TC008AA640.dep_008B8984(Value: Integer); begin end;
procedure TC008AA640.dep_008BCF18(Value: Boolean); begin end;
procedure TC008AA640.dep_008BCF20(Value: Boolean); begin end;
procedure TCustomImageList.dep_0047ECB0(Canvas: TCanvas; X, Y, Index: Integer; Enabled: Boolean); begin end;
procedure TFormDWSDebugger.ActionDebugStepOverExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.FormClose(Sender: TObject; var Action: TCloseAction); begin end;
procedure TFormDWSDebugger.ActionDebugRunExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionEditWatchExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ListBoxStackDblClick(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionDebugStepIntoExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionAddStackVariableExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionDeleteStackVariableExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionEvaluateScriptExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ToolButtonDeleteAllBreakpointsClick(Sender: TObject); begin end;
procedure TFormDWSDebugger.ToolButtonDebuggerClick(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionDeleteWatchExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ActionAddWatchExecute(Sender: TObject); begin end;
procedure TFormDWSDebugger.ListBoxWatchesMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); begin end;
procedure TFormDWSDebugger.FormCreate(Sender: TObject); begin end;
procedure TFormDWSDebugger.SynEditGutterClick(Sender: TObject; Button: TMouseButton; X, Y, Line: Integer; Mark: TObject); begin end;
procedure TFormDWSDebugger.SynEditSpecialLineColors(Sender: TObject; Line: Integer; var Special: Boolean; var FG, BG: Integer); begin end;
procedure TFormDWSDebugger.SynEditMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); begin end;
procedure TFormDWSDebugger.SynEditMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); begin end;
procedure TFormDWSDebugger.ListBoxStackDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); begin end;

const
  clBlack = $000000;
  clGrayText = TColor($FF000011);
  clNavy = $800000;

{ Draws one entry of the watch list: an entry without a value object is greyed, a value that differs from
  the previous stop is marked with image 0. }
procedure TFormDWSDebugger.ListBoxWatchesDrawItem(Control: TWinControl; Index: Integer; Rect: TRect;
  State: TOwnerDrawState);
var
  Changed: Boolean;
  Pos: Integer;
begin
  Changed := False;
  if (Index >= 0) and (Index < ListBoxWatches.Count) then
  begin
    if (F3A4.Count > 0) and (ListBoxWatches.Items.Objects[Index] <> nil) then
    begin
      Changed := True;
      Pos := F3A4.IndexOfObject(ListBoxWatches.Items.Objects[Index]);
      if (Pos >= 0) and (ListBoxWatches.Count > Pos) then
        Changed := F3A4[Pos] <> ListBoxWatches.Items[Pos];
    end;
    if ListBoxWatches.Items.Objects[Index] = nil then
    begin
      ListBoxWatches.Canvas.Brush.Color := ListBoxWatches.Color;
      ListBoxWatches.Canvas.Pen.Color := clGrayText;
      ListBoxWatches.Canvas.Font.Color := clGrayText;
      ListBoxWatches.Canvas.Brush.Style := bsSolid;
    end
    else if (odSelected in State) or (odFocused in State) then
    begin
      ListBoxWatches.Canvas.Brush.Color := $F0CAA6;
      ListBoxWatches.Canvas.Pen.Color := clBlack;
      ListBoxWatches.Canvas.Font.Color := clBlack;
      ListBoxWatches.Canvas.Brush.Style := bsSolid;
    end
    else
    begin
      ListBoxWatches.Canvas.Brush.Color := ListBoxWatches.Color;
      ListBoxWatches.Canvas.Pen.Color := clBlack;
      ListBoxWatches.Canvas.Font.Color := clBlack;
      ListBoxWatches.Canvas.Brush.Style := bsSolid;
    end;
    ListBoxWatches.Canvas.dep_004326D0(Rect);
    if Changed then
      ImageList.dep_0047ECB0(ListBoxWatches.Canvas, Rect.Left - 2, Rect.Top - 1, 0, True);
    ListBoxWatches.Canvas.Brush.Style := bsClear;
    ListBoxWatches.Canvas.dep_00432920(Rect.Left + 18, Rect.Top, ListBoxWatches.Items[Index]);
    if (odSelected in State) or (odFocused in State) then
    begin
      ListBoxWatches.Canvas.Pen.Color := clNavy;
      ListBoxWatches.Canvas.dep_004328A4(Rect);
    end;
  end;
end;
end.

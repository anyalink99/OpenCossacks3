unit GB008C5618_G3;
{@KEY 008C5618} {@SYM TAIXEditor.Create} {@BINDS GB008C5618_G3.TCustomForm.Create=0x474E04;GB008C5618_G3.TC008BD280.Create=0x8BF208;GB008C5618_G3.TC008C054C.Create=0x8C063C;GB008C5618_G3.TC0089D1DC.Create=0x89DD0C} {@NOTE hand-written: TAIXEditor.Create (VMT slot 11, the TComponent.Create override): creates the state list, the Pascal highlighter with its colours and the search engine; classes referenced by their VMT-76 slot names}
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

  { _Unit323: the AIX script, a list of states }
  TAIXScript = class(TObject)
  public
    function dep_00863B54: Integer;   // Count: FStates.Count
    procedure dep_00863EAC(Index1, Index2: Integer);   // Exchange: FStates.Exchange
  end;

  { SynEditSearch.TSynEditSearch (VMT 0x8C0598) }
  TC008C054C = class(TComponent)
  public
    constructor Create(AOwner: TComponent); override;   // 0x8C063C
  end;
  TSynEditSearch = TC008C054C;

  { OSWPersistentClasses.TPersistentObjectList (VMT 0x89D228, size 0x1C) }
  TC0089D1DC = class(TPersistent)
  public
    constructor Create;   // 0x89DD0C
  end;
  TPersistentObjectList = TC0089D1DC;
  { frmAIXEditor.TAIXEditor (VMT 0x8C25A8, size 0x534): the 125 published fields of the form (types
    reduced to the declared VCL mirrors), its 77 published event handlers in method-table order and
    the private fields read by its methods }
  TAIXEditor = class(TForm)
    MainMenu: TComponent;   // TMainMenu
    ActionList: TComponent;   // TActionList
    ImageList: TComponent;   // TImageList
    FileMenuItem: TComponent;   // TMenuItem
    ACNew: TComponent;   // TAction
    ACOpen: TComponent;   // TAction
    ACSave: TComponent;   // TAction
    NewMenuItem: TComponent;   // TMenuItem
    N1MenuItem: TComponent;   // TMenuItem
    OpenMenuItem: TComponent;   // TMenuItem
    SaveMenuItem: TComponent;   // TMenuItem
    ACExit: TComponent;   // TAction
    N2MenuItem: TComponent;   // TMenuItem
    ExitMenuItem: TComponent;   // TMenuItem
    Splitter: TControl;   // TSplitter
    LabelSpace: TControl;   // TLabel
    HelpMenuItem: TComponent;   // TMenuItem
    AboutMenuItem: TComponent;   // TMenuItem
    SaveAsMenuItem: TComponent;   // TMenuItem
    ACSaveAs: TComponent;   // TAction
    SaveDialog: TComponent;   // TSaveDialog
    OpenDialog: TComponent;   // TOpenDialog
    ACAddState: TComponent;   // TAction
    ACDelState: TComponent;   // TAction
    PARight: TWinControl;   // TPanel
    PAState: TWinControl;   // TPanel
    StatesMenuItem: TComponent;   // TMenuItem
    AddStateMenuItem: TComponent;   // TMenuItem
    DelStateMenuItem: TComponent;   // TMenuItem
    ACCompileScript: TComponent;   // TAction
    N3MenuItem: TComponent;   // TMenuItem
    CompileScriptMenuItem: TComponent;   // TMenuItem
    ACUp: TComponent;   // TAction
    ACDown: TComponent;   // TAction
    PopupMenu: TComponent;   // TPopupMenu
    MoveUpPopupMenu: TComponent;   // TMenuItem
    MoveDownPopupMenu: TComponent;   // TMenuItem
    DelStatePopupMenu: TComponent;   // TMenuItem
    AddStatePopupMenu: TComponent;   // TMenuItem
    N4PopupMenu: TComponent;   // TMenuItem
    CompileScriptPopupMenu: TComponent;   // TMenuItem
    Panel1: TWinControl;   // TPanel
    Panel2: TWinControl;   // TPanel
    LabelDescription: TControl;   // TLabel
    MEDescription: TWinControl;   // TMemo
    LabelCode: TControl;   // TLabel
    PanelEditor: TWinControl;   // TPanel
    lbErrors: TListBox;
    Splitter1: TControl;   // TSplitter
    LabelHint: TControl;   // TLabel
    EditMainMenuItem: TComponent;   // TMenuItem
    SearchMenuItem: TComponent;   // TMenuItem
    FindDialog: TComponent;   // TFindDialog
    ListBoxStates: TListBox;
    N6MenuItem: TComponent;   // TMenuItem
    PrevStateMenuItem: TComponent;   // TMenuItem
    NextStateMenuItem: TComponent;   // TMenuItem
    CompileScriptAllMenuItem: TComponent;   // TMenuItem
    SearchAllStatesMenuItem: TComponent;   // TMenuItem
    N7MenuItem: TComponent;   // TMenuItem
    AutoFormatMenuItem: TComponent;   // TMenuItem
    LabelName: TControl;   // TLabel
    EDName: TWinControl;   // TEdit
    CheckBoxScenarioRecord: TWinControl;   // TCheckBox
    CheckBoxDebugger: TWinControl;   // TCheckBox
    N4MenuItem: TComponent;   // TMenuItem
    RemoveBPSelectedStateMenuItem: TComponent;   // TMenuItem
    RemoveBPAllStatesMenuItem: TComponent;   // TMenuItem
    DisableDebuggingAllStatesMenuItem: TComponent;   // TMenuItem
    ReplaceDialog: TComponent;   // TReplaceDialog
    ReplaceMenuItem: TComponent;   // TMenuItem
    ReplaceAllStatesMenuItem: TComponent;   // TMenuItem
    N10MenuItem: TComponent;   // TMenuItem
    FindNextMenuItem: TComponent;   // TMenuItem
    CheckBoxLanServerRecord: TWinControl;   // TCheckBox
    CheckBoxLanClientRecord: TWinControl;   // TCheckBox
    CheckBoxLanClientExecute: TWinControl;   // TCheckBox
    N11MenuItem: TComponent;   // TMenuItem
    NextMessageMenuItem: TComponent;   // TMenuItem
    N13MenuItem: TComponent;   // TMenuItem
    CompileAndRunMenuItem: TComponent;   // TMenuItem
    PrevMessageMenuItem: TComponent;   // TMenuItem
    SpeedButtonStayOnTop: TControl;   // TSpeedButton
    ToolBar: TWinControl;   // TToolBar
    ToolButtonNew: TControl;   // TToolButton
    ToolButtonSplit1: TControl;   // TToolButton
    ToolButtonOpen: TControl;   // TToolButton
    ToolButtonSave: TControl;   // TToolButton
    ToolButtonSplit2: TControl;   // TToolButton
    ToolButtonAddState: TControl;   // TToolButton
    ToolButtonDelState: TControl;   // TToolButton
    ToolButtonCompile: TControl;   // TToolButton
    ToolButtonSplit3: TControl;   // TToolButton
    ToolButtonUp: TControl;   // TToolButton
    ToolButtonDown: TControl;   // TToolButton
    ToolButtonSplit4: TControl;   // TToolButton
    ToolButtonVariables: TControl;   // TToolButton
    ToolButtonArguments: TControl;   // TToolButton
    ToolButtonSplit5: TControl;   // TToolButton
    ToolButtonSplit6: TControl;   // TToolButton
    EditFindState: TWinControl;   // TEdit
    ButtonFindNext: TWinControl;   // TButton
    ButtonFindPrev: TWinControl;   // TButton
    EditUsedFileName: TWinControl;   // TEdit
    LabelUsedFileName: TControl;   // TLabel
    CheckBoxUsedFile: TWinControl;   // TCheckBox
    LabelCodeChanged: TControl;   // TLabel
    LabelChanged: TControl;   // TLabel
    RunMenuItem: TComponent;   // TMenuItem
    N4MenuIterm: TComponent;   // TMenuItem
    LibMenuItem: TComponent;   // TMenuItem
    N9MenuItem: TComponent;   // TMenuItem
    UndoMenuItem: TComponent;   // TMenuItem
    RedoMenuItem: TComponent;   // TMenuItem
    N8MenuItem: TComponent;   // TMenuItem
    CutMenuItem: TComponent;   // TMenuItem
    CopyMenuItem: TComponent;   // TMenuItem
    PasteMenuItem: TComponent;   // TMenuItem
    DeleteMenuItem: TComponent;   // TMenuItem
    SelectAllMenuItem: TComponent;   // TMenuItem
    SpeedButtonRun: TControl;   // TSpeedButton
    N14MenuItem: TComponent;   // TMenuItem
    VariablesMenuItem: TComponent;   // TMenuItem
    ArgumentsMenuItem: TComponent;   // TMenuItem
    CheckBoxRangeChecking: TWinControl;   // TCheckBox
    procedure AboutMenuItemClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ACNewExecute(Sender: TObject);
    procedure ACOpenExecute(Sender: TObject);
    procedure ACSaveExecute(Sender: TObject);
    procedure ACExitExecute(Sender: TObject);
    procedure ACSaveAsExecute(Sender: TObject);
    procedure ACAddStateExecute(Sender: TObject);
    procedure ACDelStateExecute(Sender: TObject);
    procedure EDNameChange(Sender: TObject);
    procedure MEDescriptionChange(Sender: TObject);
    procedure ACCompileScriptExecute(Sender: TObject);
    procedure ACUpExecute(Sender: TObject);
    procedure ACDownExecute(Sender: TObject);
    procedure ToolButtonVariablesClick(Sender: TObject);
    procedure SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SynEditKeyPress(Sender: TObject; var Key: Char);
    procedure lbErrorsDblClick(Sender: TObject);
    procedure OnSetText(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SynEditSpecialLineColors(Sender: TObject);
    procedure SynEditStatusChange(Sender: TObject);
    procedure SearchMenuItemClick(Sender: TObject);
    procedure FindDialogFind(Sender: TObject);
    procedure ToolButtonAutoFormatClick(Sender: TObject);
    procedure ListBoxStatesClick(Sender: TObject);
    procedure PrevStateMenuItemClick(Sender: TObject);
    procedure NextStateMenuItemClick(Sender: TObject);
    procedure CompileScriptAllMenuItemClick(Sender: TObject);
    procedure lbErrorsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
    procedure SearchAllStatesMenuItemClick(Sender: TObject);
    procedure FindDialogFindInAllScripts(Sender: TObject);
    procedure CheckBoxScenarioRecordClick(Sender: TObject);
    procedure CheckBoxDebuggerClick(Sender: TObject);
    procedure RemoveBPSelectedStateMenuItemClick(Sender: TObject);
    procedure DisableDebuggingAllStatesMenuItemClick(Sender: TObject);
    procedure RemoveBPAllStatesMenuItemClick(Sender: TObject);
    procedure ReplaceDialogReplaceAllStates(Sender: TObject);
    procedure ReplaceMenuItemClick(Sender: TObject);
    procedure ReplaceAllStatesMenuItemClick(Sender: TObject);
    procedure ReplaceDialogReplace(Sender: TObject);
    procedure FindNextMenuItemClick(Sender: TObject);
    procedure SynEditOnChange(Sender: TObject);
    procedure SynEditorReplaceText(Sender: TObject);
    procedure SynEditGutterClick(Sender: TObject);
    procedure CheckBoxLanServerRecordClick(Sender: TObject);
    procedure CheckBoxLanClientRecordClick(Sender: TObject);
    procedure CheckBoxLanClientExecuteClick(Sender: TObject);
    procedure NextMessageMenuItemClick(Sender: TObject);
    procedure CompileAndRunMenuItemClick(Sender: TObject);
    procedure PrevMessageMenuItemClick(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure EditFindStateChange(Sender: TObject);
    procedure ButtonFindNextClick(Sender: TObject);
    procedure ButtonFindPrevClick(Sender: TObject);
    procedure EditFindStateKeyPress(Sender: TObject; var Key: Char);
    procedure EditUsedFileNameChange(Sender: TObject);
    procedure CheckBoxUsedFileClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure RunMenuItemClick(Sender: TObject);
    procedure LibMenuItemClick(Sender: TObject);
    procedure EditMainMenuItemClick(Sender: TObject);
    procedure UndoMenuItemClick(Sender: TObject);
    procedure RedoMenuItemClick(Sender: TObject);
    procedure CutMenuItemClick(Sender: TObject);
    procedure CopyMenuItemClick(Sender: TObject);
    procedure PasteMenuItemClick(Sender: TObject);
    procedure DeleteMenuItemClick(Sender: TObject);
    procedure SelectAllMenuItemClick(Sender: TObject);
    procedure SpeedButtonRunClick(Sender: TObject);
    procedure ToolButtonArgumentsClick(Sender: TObject);
    procedure VariablesMenuItemClick(Sender: TObject);
    procedure ArgumentsMenuItemClick(Sender: TObject);
    procedure CheckBoxRangeCheckingClick(Sender: TObject);
  private
    F4EC: Boolean;
    F4F0: TNotifyEvent;
    F4F8: TNotifyEvent;
    FModified: Boolean;
    F501: Boolean;
    FScript: TAIXScript;
    F508: Integer;
    F50C: Integer;
    F510: Integer;
    F514: Integer;
    F518: Integer;
    F51C: Integer;
    F520: Integer;
    FHighlighter: TSynPasSyn;
    F528: Integer;
    FSearch: TSynEditSearch;
    F530: TPersistentObjectList;
    procedure dep_008C3EF0;   // UpdateCaption
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

{ frmScriptFieldsList: the shared script-fields window, created on first use }
function dep_0089FA2C: TObject;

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
function TAIXScript.dep_00863B54: Integer; begin Result := 0; end;
procedure TAIXScript.dep_00863EAC(Index1, Index2: Integer); begin end;
constructor TC008C054C.Create(AOwner: TComponent); begin end;
constructor TC0089D1DC.Create; begin end;
function dep_0089FA2C: TObject; begin Result := nil; end;
procedure TAIXEditor.dep_008C3EF0; begin end;
procedure TAIXEditor.AboutMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.FormCreate(Sender: TObject); begin end;
procedure TAIXEditor.FormCloseQuery(Sender: TObject; var CanClose: Boolean); begin end;
procedure TAIXEditor.ACNewExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACOpenExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACSaveExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACExitExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACSaveAsExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACAddStateExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACDelStateExecute(Sender: TObject); begin end;
procedure TAIXEditor.EDNameChange(Sender: TObject); begin end;
procedure TAIXEditor.MEDescriptionChange(Sender: TObject); begin end;
procedure TAIXEditor.ACCompileScriptExecute(Sender: TObject); begin end;
procedure TAIXEditor.ACUpExecute(Sender: TObject); begin end;
procedure TAIXEditor.ToolButtonVariablesClick(Sender: TObject); begin end;
procedure TAIXEditor.SynEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); begin end;
procedure TAIXEditor.SynEditKeyPress(Sender: TObject; var Key: Char); begin end;
procedure TAIXEditor.lbErrorsDblClick(Sender: TObject); begin end;
procedure TAIXEditor.OnSetText(Sender: TObject); begin end;
procedure TAIXEditor.FormActivate(Sender: TObject); begin end;
procedure TAIXEditor.SynEditKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); begin end;
procedure TAIXEditor.SynEditSpecialLineColors(Sender: TObject); begin end;
procedure TAIXEditor.SynEditStatusChange(Sender: TObject); begin end;
procedure TAIXEditor.SearchMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.FindDialogFind(Sender: TObject); begin end;
procedure TAIXEditor.ToolButtonAutoFormatClick(Sender: TObject); begin end;
procedure TAIXEditor.ListBoxStatesClick(Sender: TObject); begin end;
procedure TAIXEditor.PrevStateMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.NextStateMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.CompileScriptAllMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.lbErrorsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); begin end;
procedure TAIXEditor.SearchAllStatesMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.FindDialogFindInAllScripts(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxScenarioRecordClick(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxDebuggerClick(Sender: TObject); begin end;
procedure TAIXEditor.RemoveBPSelectedStateMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.DisableDebuggingAllStatesMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.RemoveBPAllStatesMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.ReplaceDialogReplaceAllStates(Sender: TObject); begin end;
procedure TAIXEditor.ReplaceMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.ReplaceAllStatesMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.ReplaceDialogReplace(Sender: TObject); begin end;
procedure TAIXEditor.FindNextMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.SynEditOnChange(Sender: TObject); begin end;
procedure TAIXEditor.SynEditorReplaceText(Sender: TObject); begin end;
procedure TAIXEditor.SynEditGutterClick(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxLanServerRecordClick(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxLanClientRecordClick(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxLanClientExecuteClick(Sender: TObject); begin end;
procedure TAIXEditor.NextMessageMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.CompileAndRunMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.PrevMessageMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.SpeedButtonStayOnTopClick(Sender: TObject); begin end;
procedure TAIXEditor.EditFindStateChange(Sender: TObject); begin end;
procedure TAIXEditor.ButtonFindNextClick(Sender: TObject); begin end;
procedure TAIXEditor.ButtonFindPrevClick(Sender: TObject); begin end;
procedure TAIXEditor.EditFindStateKeyPress(Sender: TObject; var Key: Char); begin end;
procedure TAIXEditor.EditUsedFileNameChange(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxUsedFileClick(Sender: TObject); begin end;
procedure TAIXEditor.FormDeactivate(Sender: TObject); begin end;
procedure TAIXEditor.FormClose(Sender: TObject; var Action: TCloseAction); begin end;
procedure TAIXEditor.RunMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.LibMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.EditMainMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.UndoMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.RedoMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.CutMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.CopyMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.PasteMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.DeleteMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.SelectAllMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.SpeedButtonRunClick(Sender: TObject); begin end;
procedure TAIXEditor.ToolButtonArgumentsClick(Sender: TObject); begin end;
procedure TAIXEditor.VariablesMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.ArgumentsMenuItemClick(Sender: TObject); begin end;
procedure TAIXEditor.CheckBoxRangeCheckingClick(Sender: TObject); begin end;
procedure TAIXEditor.ACDownExecute(Sender: TObject); begin end;
destructor TAIXEditor.Destroy; begin end;

const
  clMaroon = $000080;
  clGreen = $008000;
  clNavy = $800000;

constructor TAIXEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  dep_0089FA2C;
  F4EC := False;
  F530 := TPersistentObjectList.Create;
  F528 := 0;
  FHighlighter := TSynPasSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.KeyAttri.Foreground := clMaroon;
  FHighlighter.KeyAttri.Style := [fsBold];
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  FHighlighter.StringAttri.Foreground := clNavy;
  FHighlighter.StringAttri.Style := [fsBold];
  FSearch := TSynEditSearch.Create(Self);
end;

end.

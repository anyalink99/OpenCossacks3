unit GB00479ABC_V2;
interface
uses Windows, Messages, SysUtils, Classes, Graphics;
const
  CM_BASE                   = $B000;
  CM_ACTIVATE               = CM_BASE + 0;
  CM_DEACTIVATE             = CM_BASE + 1;
  CM_GOTFOCUS               = CM_BASE + 2;
  CM_LOSTFOCUS              = CM_BASE + 3;
  CM_CANCELMODE             = CM_BASE + 4;
  CM_DIALOGKEY              = CM_BASE + 5;
  CM_DIALOGCHAR             = CM_BASE + 6;
  CM_FOCUSCHANGED           = CM_BASE + 7;
  CM_PARENTFONTCHANGED      = CM_BASE + 8;
  CM_PARENTCOLORCHANGED     = CM_BASE + 9;
  CM_HITTEST                = CM_BASE + 10;
  CM_VISIBLECHANGED         = CM_BASE + 11;
  CM_ENABLEDCHANGED         = CM_BASE + 12;
  CM_COLORCHANGED           = CM_BASE + 13;
  CM_FONTCHANGED            = CM_BASE + 14;
  CM_CURSORCHANGED          = CM_BASE + 15;
  CM_CTL3DCHANGED           = CM_BASE + 16;
  CM_PARENTCTL3DCHANGED     = CM_BASE + 17;
  CM_TEXTCHANGED            = CM_BASE + 18;
  CM_MOUSEENTER             = CM_BASE + 19;
  CM_MOUSELEAVE             = CM_BASE + 20;
  CM_MENUCHANGED            = CM_BASE + 21;
  CM_APPKEYDOWN             = CM_BASE + 22;
  CM_APPSYSCOMMAND          = CM_BASE + 23;
  CM_BUTTONPRESSED          = CM_BASE + 24;
  CM_SHOWINGCHANGED         = CM_BASE + 25;
  CM_ENTER                  = CM_BASE + 26;
  CM_EXIT                   = CM_BASE + 27;
  CM_DESIGNHITTEST          = CM_BASE + 28;
  CM_ICONCHANGED            = CM_BASE + 29;
  CM_WANTSPECIALKEY         = CM_BASE + 30;
  CM_INVOKEHELP             = CM_BASE + 31;
  CM_WINDOWHOOK             = CM_BASE + 32;
  CM_RELEASE                = CM_BASE + 33;
  CM_SHOWHINTCHANGED        = CM_BASE + 34;
  CM_PARENTSHOWHINTCHANGED  = CM_BASE + 35;
  CM_SYSCOLORCHANGE         = CM_BASE + 36;
  CM_WININICHANGE           = CM_BASE + 37;
  CM_FONTCHANGE             = CM_BASE + 38;
  CM_TIMECHANGE             = CM_BASE + 39;
  CM_TABSTOPCHANGED         = CM_BASE + 40;
  CM_UIACTIVATE             = CM_BASE + 41;
  CM_UIDEACTIVATE           = CM_BASE + 42;
  CM_DOCWINDOWACTIVATE      = CM_BASE + 43;
  CM_CONTROLLISTCHANGE      = CM_BASE + 44;
  CM_GETDATALINK            = CM_BASE + 45;
  CM_CHILDKEY               = CM_BASE + 46;
  CM_DRAG                   = CM_BASE + 47;
  CM_HINTSHOW               = CM_BASE + 48;
  CM_DIALOGHANDLE           = CM_BASE + 49;
  CM_ISTOOLCONTROL          = CM_BASE + 50;
  CM_RECREATEWND            = CM_BASE + 51;
  CM_INVALIDATE             = CM_BASE + 52;
  CM_SYSFONTCHANGED         = CM_BASE + 53;
  CM_CONTROLCHANGE          = CM_BASE + 54;
  CM_CHANGED                = CM_BASE + 55;
  CM_DOCKCLIENT             = CM_BASE + 56;
  CM_UNDOCKCLIENT           = CM_BASE + 57;
  CM_FLOAT                  = CM_BASE + 58;
  CM_BORDERCHANGED          = CM_BASE + 59;
  CM_BIDIMODECHANGED        = CM_BASE + 60;
  CM_PARENTBIDIMODECHANGED  = CM_BASE + 61;
  CM_ALLCHILDRENFLIPPED     = CM_BASE + 62;
  CM_ACTIONUPDATE           = CM_BASE + 63;
  CM_ACTIONEXECUTE          = CM_BASE + 64;
  CM_HINTSHOWPAUSE          = CM_BASE + 65;
  CM_DOCKNOTIFICATION       = CM_BASE + 66;
  CM_MOUSEWHEEL             = CM_BASE + 67;
  CM_ISSHORTCUT             = CM_BASE + 68;
  CM_RAWX11EVENT            = CM_BASE + 69;
type
  TTabOrder = -1..32767;
  TControl = class;
  TWinControl = class;
  TWinControlClass = class of TWinControl;

  TCursor = -32768..32767;
  TAlign = (alNone, alTop, alBottom, alLeft, alRight, alClient, alCustom);
  TControlState = set of (csLButtonDown, csClicked, csPalette,
    csReadingState, csAlignmentNeeded, csFocusing, csCreating,
    csPaintCopy, csCustomPaint, csDestroyingHandle, csDocking);
  TControlStyle = set of (csAcceptsControls, csCaptureMouse,
    csDesignInteractive, csClickEvents, csFramed, csSetCaption, csOpaque,
    csDoubleClicks, csFixedWidth, csFixedHeight, csNoDesignVisible,
    csReplicatable, csNoStdEvents, csDisplayDragImage, csReflector,
    csActionClient, csMenuEvents, csNeedsBorderPaint, csParentBackground);
  TMouseButton = (mbLeft, mbRight, mbMiddle);
  TDragMode = (dmManual, dmAutomatic);
  TDragState = (dsDragEnter, dsDragLeave, dsDragMove);
  TDragKind = (dkDrag, dkDock);
  TScalingFlags = set of (sfLeft, sfTop, sfWidth, sfHeight, sfFont,
    sfDesignSize);
  TAnchorKind = (akLeft, akTop, akRight, akBottom);
  TAnchors = set of TAnchorKind;
  TDockOrientation = (doNoOrient, doHorizontal, doVertical);

  { classes of Controls, ActnList, ImgList and Menus that the declarations refer to }
  TDragObject = class(TObject);
  TDragDockObject = class(TDragObject);
  TControlActionLink = class(TBasicActionLink);
  TSizeConstraints = class(TPersistent);
  TPopupMenu = class(TComponent);
  TDragImageList = class(TComponent);
  IDockManager = interface(IUnknown)
  end;

  TCreateParams = record
    Caption: PChar;
    Style: DWORD;
    ExStyle: DWORD;
    X, Y: Integer;
    Width, Height: Integer;
    WndParent: HWnd;
    Param: Pointer;
    WindowClass: TWndClass;
    WinClassName: array[0..63] of Char;
  end;

  TAlignInfo = record
    AlignList: TList;
    ControlIndex: Integer;
    Align: TAlign;
    Scratch: Integer;
  end;

  TMouseEvent = procedure(Sender: TObject; Button: TMouseButton;
    Shift: TShiftState; X, Y: Integer) of object;
  TMouseMoveEvent = procedure(Sender: TObject; Shift: TShiftState;
    X, Y: Integer) of object;
  TKeyEvent = procedure(Sender: TObject; var Key: Word;
    Shift: TShiftState) of object;
  TKeyPressEvent = procedure(Sender: TObject; var Key: Char) of object;
  TDragOverEvent = procedure(Sender, Source: TObject; X, Y: Integer;
    State: TDragState; var Accept: Boolean) of object;
  TDragDropEvent = procedure(Sender, Source: TObject;
    X, Y: Integer) of object;
  TStartDragEvent = procedure(Sender: TObject;
    var DragObject: TDragObject) of object;
  TEndDragEvent = procedure(Sender, Target: TObject;
    X, Y: Integer) of object;
  TDockDropEvent = procedure(Sender: TObject; Source: TDragDockObject;
    X, Y: Integer) of object;
  TDockOverEvent = procedure(Sender: TObject; Source: TDragDockObject;
    X, Y: Integer; State: TDragState; var Accept: Boolean) of object;
  TUnDockEvent = procedure(Sender: TObject; Client: TControl;
    NewTarget: TWinControl; var Allow: Boolean) of object;
  TStartDockEvent = procedure(Sender: TObject;
    var DragObject: TDragDockObject) of object;
  TGetSiteInfoEvent = procedure(Sender: TObject; DockClient: TControl;
    var InfluenceRect: TRect; MousePos: TPoint; var CanDock: Boolean) of object;
  TCanResizeEvent = procedure(Sender: TObject; var NewWidth, NewHeight: Integer;
    var Resize: Boolean) of object;
  TConstrainedResizeEvent = procedure(Sender: TObject; var MinWidth, MinHeight,
    MaxWidth, MaxHeight: Integer) of object;
  TMouseWheelEvent = procedure(Sender: TObject; Shift: TShiftState;
    WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean) of object;
  TMouseWheelUpDownEvent = procedure(Sender: TObject; Shift: TShiftState;
    MousePos: TPoint; var Handled: Boolean) of object;
  TContextPopupEvent = procedure(Sender: TObject; MousePos: TPoint; var Handled: Boolean) of object;

  TImeMode = (imDisable, imClose, imOpen, imDontCare,
              imSAlpha, imAlpha, imHira, imSKata, imKata,
              imChinese, imSHanguel, imHanguel);
  TImeName = type string;
  TBorderWidth = 0..MaxInt;
  TBevelCut = (bvNone, bvLowered, bvRaised, bvSpace);
  TBevelEdge = (beLeft, beTop, beRight, beBottom);
  TBevelEdges = set of TBevelEdge;
  TBevelKind = (bkNone, bkTile, bkSoft, bkFlat);
  TBevelWidth = 1..MaxInt;

  { Controls.TControl: its fields in declaration order, the virtual methods it introduces
    (VMT slots 12..34) in source order and the members ActivateHint uses }
  TControl = class(TComponent)
  private
    FParent: TWinControl;
    FWindowProc: TWndMethod;
    FLeft: Integer;
    FTop: Integer;
    FWidth: Integer;
    FHeight: Integer;
    FControlStyle: TControlStyle;
    FControlState: TControlState;
    FDesktopFont: Boolean;
    FVisible: Boolean;
    FEnabled: Boolean;
    FParentFont: Boolean;
    FParentColor: Boolean;
    FAlign: TAlign;
    FAutoSize: Boolean;
    FDragMode: TDragMode;
    FIsControl: Boolean;
    FBiDiMode: TBiDiMode;
    FParentBiDiMode: Boolean;
    FAnchors: TAnchors;
    FAnchorMove: Boolean;
    FText: PChar;
    FFont: TFont;
    FActionLink: TControlActionLink;
    FColor: TColor;
    FConstraints: TSizeConstraints;
    FCursor: TCursor;
    FDragCursor: TCursor;
    FPopupMenu: TPopupMenu;
    FHint: string;
    FFontHeight: Integer;
    FAnchorRules: TPoint;
    FOriginalParentSize: TPoint;
    FScalingFlags: TScalingFlags;
    FShowHint: Boolean;
    FParentShowHint: Boolean;
    FDragKind: TDragKind;
    FDockOrientation: TDockOrientation;
    FHostDockSite: TWinControl;
    FWheelAccumulator: Integer;
    FUndockWidth: Integer;
    FUndockHeight: Integer;
    FLRDockWidth: Integer;
    FTBDockHeight: Integer;
    FFloatingDockSiteClass: TWinControlClass;
    FOnCanResize: TCanResizeEvent;
    FOnConstrainedResize: TConstrainedResizeEvent;
    FOnMouseDown: TMouseEvent;
    FOnMouseMove: TMouseMoveEvent;
    FOnMouseUp: TMouseEvent;
    FOnDragDrop: TDragDropEvent;
    FOnDragOver: TDragOverEvent;
    FOnResize: TNotifyEvent;
    FOnStartDock: TStartDockEvent;
    FOnEndDock: TEndDragEvent;
    FOnStartDrag: TStartDragEvent;
    FOnEndDrag: TEndDragEvent;
    FOnClick: TNotifyEvent;
    FOnDblClick: TNotifyEvent;
    FOnContextPopup: TContextPopupEvent;
    FOnMouseWheel: TMouseWheelEvent;
    FOnMouseWheelDown: TMouseWheelUpDownEvent;
    FOnMouseWheelUp: TMouseWheelUpDownEvent;
    FHelpType: THelpType;
    FHelpKeyword: String;
    FHelpContext: THelpContext;
    function dep_0048B538: Integer;                     { GetClientWidth }
    function dep_0048B57C: Integer;                     { GetClientHeight }
  protected
    function CanResize(var NewWidth, NewHeight: Integer): Boolean; virtual; abstract;
    function CanAutoSize(var NewWidth, NewHeight: Integer): Boolean; virtual; abstract;
    procedure ConstrainedResize(var MinWidth, MinHeight, MaxWidth, MaxHeight: Integer); virtual; abstract;
    function GetAction: TBasicAction; virtual; abstract;
    function GetClientOrigin: TPoint; virtual; abstract;
    function GetClientRect: TRect; virtual; abstract;
    function GetDeviceContext(var WindowHandle: HWnd): HDC; virtual; abstract;
    function GetDragImages: TDragImageList; virtual; abstract;
    function GetEnabled: Boolean; virtual; abstract;
    function GetFloating: Boolean; virtual; abstract;
    function GetFloatingDockSiteClass: TWinControlClass; virtual; abstract;
    procedure SetAutoSize(Value: Boolean); virtual; abstract;
    procedure SetDragMode(Value: TDragMode); virtual; abstract;
    procedure SetEnabled(Value: Boolean); virtual; abstract;
    procedure SetParent(AParent: TWinControl); virtual; abstract;
    procedure SetParentBiDiMode(Value: Boolean); virtual; abstract;
    procedure SetBiDiMode(Value: TBiDiMode); virtual; abstract;
    procedure WndProc(var Message: TMessage); virtual; abstract;
  public
    procedure InitiateAction; virtual; abstract;
    procedure Invalidate; virtual; abstract;
    procedure Repaint; virtual; abstract;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); virtual; abstract;
    procedure Update; virtual; abstract;
  protected
    procedure BeginAutoDrag; dynamic; abstract;
    procedure ChangeScale(M, D: Integer); dynamic; abstract;
    procedure DoDock(NewDockSite: TWinControl; var ARect: TRect); dynamic; abstract;
    function PaletteChanged(Foreground: Boolean): Boolean; dynamic; abstract;
    procedure RequestAlign; dynamic; abstract;
    procedure VisibleChanging; dynamic; abstract;
    property ParentFont: Boolean read FParentFont default True;
    property PopupMenu: TPopupMenu read FPopupMenu;
    property OnCanResize: TCanResizeEvent read FOnCanResize write FOnCanResize;
    property OnClick: TNotifyEvent read FOnClick write FOnClick;
    property OnDblClick: TNotifyEvent read FOnDblClick write FOnDblClick;
    property OnDragDrop: TDragDropEvent read FOnDragDrop write FOnDragDrop;
    property OnDragOver: TDragOverEvent read FOnDragOver write FOnDragOver;
    property OnMouseDown: TMouseEvent read FOnMouseDown write FOnMouseDown;
    property OnMouseMove: TMouseMoveEvent read FOnMouseMove write FOnMouseMove;
    property OnMouseUp: TMouseEvent read FOnMouseUp write FOnMouseUp;
    property OnResize: TNotifyEvent read FOnResize write FOnResize;
  public
    property ClientHeight: Integer read dep_0048B57C;
    property ClientWidth: Integer read dep_0048B538;
    property Visible: Boolean read FVisible;
  published
    property Height: Integer read FHeight;
    property Width: Integer read FWidth;
  end;

  { Controls.TWinControl: its fields in declaration order and the virtual methods it introduces (slots 35..49) }
  TWinControl = class(TControl)
  private
    FAlignLevel: Word;
    FBevelEdges: TBevelEdges;
    FBevelInner: TBevelCut;
    FBevelOuter: TBevelCut;
    FBevelKind: TBevelKind;
    FBevelWidth: TBevelWidth;
    FBorderWidth: TBorderWidth;
    FBrush: TBrush;
    FDefWndProc: Pointer;
    FDockClients: TList;
    FDockManager: IDockManager;
    FHandle: HWnd;
    FImeMode: TImeMode;
    FImeName: TImeName;
    FObjectInstance: Pointer;
    FParentWindow: HWnd;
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
    FOnDockDrop: TDockDropEvent;
    FOnDockOver: TDockOverEvent;
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
    FOnGetSiteInfo: TGetSiteInfoEvent;
    FOnKeyDown: TKeyEvent;
    FOnKeyPress: TKeyPressEvent;
    FOnKeyUp: TKeyEvent;
    FOnUnDock: TUnDockEvent;
    procedure dep_0048EB28(AControl: TControl);                     { AlignControl }
    procedure dep_004929DC(var MinWidth, MinHeight, MaxWidth,
      MaxHeight: Integer);                                          { CalcConstraints }
    function GetAlignDisabled: Boolean;
    function dep_0048F018(Index: Integer): TControl;                { GetControl }
    function dep_0048F054: Integer;                                 { GetControlCount }
    function dep_00490DC0: Integer;                                 { GetDockClientCount }
    function dep_00490DD4(Index: Integer): TControl;                { GetDockClients }
    function dep_00492324: HWnd;                                    { GetHandle }
    function dep_00493524: Boolean;                                 { GetParentBackground }
    function dep_004924C0: TTabOrder;                               { GetTabOrder }
    function dep_00490E54: Integer;                                 { GetVisibleDockClientCount }
    procedure dep_0048EE34(AControl: TControl);                     { Insert }
    procedure dep_0049222C;                                         { InvalidateFrame }
    procedure InvokeHelp;
    function dep_00492488: Boolean;                                 { IsCtl3DStored }
    function dep_0048F77C(Control: TWinControl): HWnd;              { PrecedingWindow }
    procedure dep_0048F4EC(Reader: TReader);                        { ReadDesignSize }
    procedure dep_0048EE80(AControl: TControl);                     { Remove }
    procedure dep_0048EE14(Removing: Boolean);                      { RemoveFocus }
    procedure dep_00493038(Index: Integer; const Value: TBevelCut); { SetBevelCut }
    procedure dep_0049307C(const Value: TBevelEdges);               { SetBevelEdges }
    procedure dep_004930AC(const Value: TBevelKind);                { SetBevelKind }
    procedure dep_004930CC(const Value: TBevelWidth);               { SetBevelWidth }
    procedure dep_00492444(Value: TBorderWidth);                    { SetBorderWidth }
    procedure dep_00492464(Value: Boolean);                         { SetCtl3D }
    procedure dep_00490F00(Value: Boolean);                         { SetDockSite }
  protected
    FDoubleBuffered: Boolean;
    FInImeComposition: Boolean;
    FDesignSize: TPoint;
    procedure AdjustClientRect(var Rect: TRect); virtual; abstract;
    procedure AlignControls(AControl: TControl; var Rect: TRect); virtual; abstract;
    procedure CreateHandle; virtual; abstract;
    procedure CreateParams(var Params: TCreateParams); virtual; abstract;
    procedure CreateWindowHandle(const Params: TCreateParams); virtual; abstract;
    procedure CreateWnd; virtual; abstract;
    function CustomAlignInsertBefore(C1, C2: TControl): Boolean; virtual; abstract;
    procedure CustomAlignPosition(Control: TControl; var NewLeft, NewTop, NewWidth,
      NewHeight: Integer; var AlignRect: TRect; AlignInfo: TAlignInfo); virtual; abstract;
    procedure DestroyWindowHandle; virtual; abstract;
    procedure DestroyWnd; virtual; abstract;
    function GetControlExtents: TRect; virtual; abstract;
    procedure PaintWindow(DC: HDC); virtual; abstract;
    procedure SetParentBackground(Value: Boolean); virtual; abstract;
    procedure ShowControl(AControl: TControl); virtual; abstract;
    procedure DoFlipChildren; dynamic; abstract;
    property DockSite: Boolean read FDockSite write dep_00490F00 default False;
    property Ctl3D: Boolean read FCtl3D;
    property OnKeyDown: TKeyEvent read FOnKeyDown write FOnKeyDown;
    property OnKeyPress: TKeyPressEvent read FOnKeyPress write FOnKeyPress;
    property OnKeyUp: TKeyEvent read FOnKeyUp write FOnKeyUp;
  public
    procedure SetFocus; virtual; abstract;
  end;


  TWindowState = (wsNormal, wsMinimized, wsMaximized);
  { Forms class that the TScrollingWinControl fields refer to }
  TControlScrollBar = class(TPersistent);

  { Forms.TScrollingWinControl: its fields and members in source order up to the AutoScroll property }
  TScrollingWinControl = class(TWinControl)
  private
    FHorzScrollBar: TControlScrollBar;
    FVertScrollBar: TControlScrollBar;
    FAutoScroll: Boolean;
    FAutoRangeCount: Integer;
    FUpdatingScrollBars: Boolean;
    procedure dep_00474738;                                     { CalcAutoRange }
    procedure dep_00474A1C(M, D: Integer);                      { ScaleScrollBars }
    procedure dep_0047475C(Value: Boolean);                     { SetAutoScroll }
    procedure dep_00474798(Value: TControlScrollBar);           { SetHorzScrollBar }
    procedure dep_004747A8(Value: TControlScrollBar);           { SetVertScrollBar }
    procedure dep_004747B8;                                     { UpdateScrollBars }
  protected
    function AutoScrollEnabled: Boolean; virtual; abstract;
    procedure AutoScrollInView(AControl: TControl); virtual; abstract;
    property AutoScroll: Boolean read FAutoScroll write dep_0047475C default True;
    procedure Resizing(State: TWindowState); virtual; abstract;
  published
    property HorzScrollBar: TControlScrollBar read FHorzScrollBar write dep_00474798;
    property VertScrollBar: TControlScrollBar read FVertScrollBar write dep_004747A8;
  end;

  TFormBorderStyle = (bsNone, bsSingle, bsSizeable, bsDialog, bsToolWindow,
    bsSizeToolWin);
  TFormStyle = (fsNormal, fsMDIChild, fsMDIForm, fsStayOnTop);
  TBorderIcon = (biSystemMenu, biMinimize, biMaximize, biHelp);
  TBorderIcons = set of TBorderIcon;
  TPosition = (poDesigned, poDefault, poDefaultPosOnly, poDefaultSizeOnly,
    poScreenCenter, poDesktopCenter, poMainFormCenter, poOwnerFormCenter);
  TDefaultMonitor = (dmDesktop, dmPrimary, dmMainForm, dmActiveForm);
  TPrintScale = (poNone, poProportional, poPrintToFit);
  TShowAction = (saIgnore, saRestore, saMinimize, saMaximize);
  TTileMode = (tbHorizontal, tbVertical);
  TCloseAction = (caNone, caHide, caFree, caMinimize);
  TCloseEvent = procedure(Sender: TObject; var Action: TCloseAction) of object;
  TCloseQueryEvent = procedure(Sender: TObject;
    var CanClose: Boolean) of object;
  TFormState = set of (fsCreating, fsVisible, fsShowing, fsModal,
    fsCreatedMDIChild, fsActivated);
  TShortCutEvent = procedure (var Msg: TWMKey; var Handled: Boolean) of object;
  THelpEvent = function(Command: Word; Data: Longint;
    var CallHelp: Boolean): Boolean of object;
  TModalResult = Low(Integer)..High(Integer);
  TCMActivate = TWMNoParams;
  TCMDeactivate = TWMNoParams;
  TCMDialogKey = TWMKey;
  { classes and interfaces of Controls, Menus and Forms that the declaration refers to }
  TControlCanvas = class(TCanvas);
  TMainMenu = class(TComponent);
  TMenuItem = class(TComponent);
  TMonitor = class(TObject);
  IDesignerHook = interface(IUnknown)
  end;
  IOleForm = interface
    ['{CD02E1C1-52DA-11D0-9EA6-0020AF3D82DA}']
    procedure OnDestroy;
    procedure OnResize;
  end;
  TForm = class;

  { Forms.TCustomForm: its members in source order up to CreateNew (member #238 = 46 mod 64), then BorderStyle }
  TCustomForm = class(TScrollingWinControl)
  private
    FActiveControl: TWinControl;
    FFocusedControl: TWinControl;
    FBorderIcons: TBorderIcons;
    FBorderStyle: TFormBorderStyle;
    FSizeChanging: Boolean;
    FWindowState: TWindowState;
    FShowAction: TShowAction;
    FKeyPreview: Boolean;
    FActive: Boolean;
    FFormStyle: TFormStyle;
    FPosition: TPosition;
    FDefaultMonitor: TDefaultMonitor;
    FTileMode: TTileMode;
    FDropTarget: Boolean;
    FOldCreateOrder: Boolean;
    FPrintScale: TPrintScale;
    FCanvas: TControlCanvas;
    FHelpFile: string;
    FIcon: TIcon;
    FInCMParentBiDiModeChanged: Boolean;
    FMenu: TMainMenu;
    FModalResult: TModalResult;
    FDesigner: IDesignerHook;
    FClientHandle: HWND;
    FWindowMenu: TMenuItem;
    FPixelsPerInch: Integer;
    FObjectMenuItem: TMenuItem;
    FOleForm: IOleForm;
    FClientWidth: Integer;
    FClientHeight: Integer;
    FTextHeight: Integer;
    FDefClientProc: TFarProc;
    FClientInstance: TFarProc;
    FActiveOleControl: TWinControl;
    FSavedBorderStyle: TFormBorderStyle;
    FOnActivate: TNotifyEvent;
    FOnClose: TCloseEvent;
    FOnCloseQuery: TCloseQueryEvent;
    FOnDeactivate: TNotifyEvent;
    FOnHelp: THelpEvent;
    FOnHide: TNotifyEvent;
    FOnPaint: TNotifyEvent;
    FOnShortCut: TShortCutEvent;
    FOnShow: TNotifyEvent;
    FOnCreate: TNotifyEvent;
    FOnDestroy: TNotifyEvent;
    FAlphaBlend: Boolean;
    FAlphaBlendValue: Byte;
    FScreenSnap: Boolean;
    FSnapBuffer: Integer;
    FTransparentColor: Boolean;
    FTransparentColorValue: TColor;
    procedure dep_00476954;   { RefreshMDIMenu }
    procedure dep_00476240(var Message: TMessage);   { ClientWndProc }
    procedure dep_004790D4;   { CloseModal }
    function dep_004766A8: TForm;   { GetActiveMDIChild }
    function dep_00476890: TCanvas;   { GetCanvas }
    function dep_00477C5C: HICON;   { GetIconHandle }
    function dep_004766DC: Integer;   { GetMDIChildCount }
    function dep_00476728(I: Integer): TForm;   { GetMDIChildren }
    function dep_004767A8: TMonitor;   { GetMonitor }
    function dep_00476BF0: Integer;   { GetPixelsPerInch }
    function dep_00476C54: Boolean;   { GetScaled }
    function dep_0047584C: Integer;   { GetTextHeight }
    procedure dep_004758F4(Sender: TObject);   { IconChanged }
    function dep_00475988: Boolean;   { IsAutoScrollStored }
    function dep_00475950: Boolean;   { IsClientSizeStored }
    function dep_004768A4: Boolean;   { IsForm }
    function dep_00475960: Boolean;   { IsFormSizeStored }
    function dep_004768AC: Boolean;   { IsIconStored }
    procedure dep_00477AE8(MergeState: Boolean);   { MergeMenu }
    procedure dep_004757DC(Reader: TReader);   { ReadIgnoreFontProperty }
    procedure dep_004757FC(Reader: TReader);   { ReadTextHeight }
    procedure dep_00477A34(Value: Boolean);   { SetActive }
    procedure dep_00477624(Control: TWinControl);   { SetActiveControl }
    procedure dep_004765AC(Value: TBorderIcons);   { SetBorderIcons }
    procedure dep_004765D8(Value: TFormBorderStyle);   { SetBorderStyle }
    procedure dep_00475C28(Value: Integer);   { SetClientHeight }
    procedure dep_00475BF8(Value: Integer);   { SetClientWidth }
    procedure SetDesigner(ADesigner: IDesignerHook);
    procedure dep_004768D4(Value: TFormStyle);   { SetFormStyle }
    procedure dep_00476898(Value: TIcon);   { SetIcon }
    procedure dep_00476A1C(Value: TMainMenu);   { SetMenu }
    procedure dep_00476C04(Value: Integer);   { SetPixelsPerInch }
    procedure dep_00476C38(Value: TPosition);   { SetPosition }
    procedure dep_00476C60(Value: Boolean);   { SetScaled }
    procedure dep_00475C58(Value: Boolean);   { SetVisible }
    procedure dep_004779E4;   { SetWindowFocus }
    procedure dep_004769F4(Value: TMenuItem);   { SetWindowMenu }
    procedure dep_004769D0(Value: TMenuItem);   { SetObjectMenuItem }
    procedure dep_00476D50(Value: TWindowState);   { SetWindowState }
    procedure dep_00476D90;   { SetWindowToMonitor }
    procedure dep_00475830(Writer: TWriter);   { WritePixelsPerInch }
    procedure dep_00475814(Writer: TWriter);   { WriteTextHeight }
    function dep_00476CB4: TColor;   { NormalColor }
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMIconEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ICONERASEBKGND;
    procedure WMQueryDragIcon(var Message: TWMQueryDragIcon); message WM_QUERYDRAGICON;
    procedure WMNCCreate(var Message: TWMNCCreate); message WM_NCCREATE;
    procedure WMNCLButtonDown(var Message: TWMNCLButtonDown); message WM_NCLBUTTONDOWN;
    procedure WMDestroy(var Message: TWMDestroy); message WM_DESTROY;
    procedure WMCommand(var Message: TWMCommand); message WM_COMMAND;
    procedure WMInitMenuPopup(var Message: TWMInitMenuPopup); message WM_INITMENUPOPUP;
    procedure WMMenuChar(var Message: TWMMenuChar); message WM_MENUCHAR;
    procedure WMMenuSelect(var Message: TWMMenuSelect); message WM_MENUSELECT;
    procedure WMActivate(var Message: TWMActivate); message WM_ACTIVATE;
    procedure WMClose(var Message: TWMClose); message WM_CLOSE;
    procedure WMQueryEndSession(var Message: TWMQueryEndSession); message WM_QUERYENDSESSION;
    procedure WMSysCommand(var Message: TWMSysCommand); message WM_SYSCOMMAND;
    procedure WMShowWindow(var Message: TWMShowWindow); message WM_SHOWWINDOW;
    procedure WMMDIActivate(var Message: TWMMDIActivate); message WM_MDIACTIVATE;
    procedure WMNextDlgCtl(var Message: TWMNextDlgCtl); message WM_NEXTDLGCTL;
    procedure WMEnterMenuLoop(var Message: TMessage); message WM_ENTERMENULOOP;
    procedure WMHelp(var Message: TWMHelp); message WM_HELP;
    procedure WMGetMinMaxInfo(var Message: TWMGetMinMaxInfo); message WM_GETMINMAXINFO;
    procedure WMSettingChange(var Message: TMessage); message WM_SETTINGCHANGE;
    procedure WMWindowPosChanging(var Message: TWMWindowPosChanging); message WM_WINDOWPOSCHANGING;
    procedure CMActionExecute(var Message: TMessage); message CM_ACTIONEXECUTE;
    procedure CMActionUpdate(var Message: TMessage); message CM_ACTIONUPDATE;
    procedure CMActivate(var Message: TCMActivate); message CM_ACTIVATE;
    procedure CMAppSysCommand(var Message: TMessage); message CM_APPSYSCOMMAND;
    procedure CMBiDiModeChanged(var Message: TMessage); message CM_BIDIMODECHANGED;
    procedure CMDeactivate(var Message: TCMDeactivate); message CM_DEACTIVATE;
    procedure CMDialogKey(var Message: TCMDialogKey); message CM_DIALOGKEY;
    procedure CMColorChanged(var Message: TMessage); message CM_COLORCHANGED;
    procedure CMCtl3DChanged(var Message: TMessage); message CM_CTL3DCHANGED;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure CMMenuChanged(var Message: TMessage); message CM_MENUCHANGED;
    procedure CMShowingChanged(var Message: TMessage); message CM_SHOWINGCHANGED;
    procedure CMIconChanged(var Message: TMessage); message CM_ICONCHANGED;
    procedure CMRelease(var Message: TMessage); message CM_RELEASE;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure CMUIActivate(var Message); message CM_UIACTIVATE;
    procedure CMParentBiDiModeChanged(var Message: TMessage); message CM_PARENTBIDIMODECHANGED;
    procedure CMParentFontChanged(var Message: TMessage); message CM_PARENTFONTCHANGED;
    procedure CMIsShortCut(var Message: TWMKey); message CM_ISSHORTCUT;
    procedure dep_00479968;   { SetLayeredAttribs }
    procedure dep_00479A40(const Value: Boolean);   { SetAlphaBlend }
    procedure dep_00479A54(const Value: Byte);   { SetAlphaBlendValue }
    procedure dep_00479A7C(const Value: Boolean);   { SetTransparentColor }
    procedure dep_00479A68(const Value: TColor);   { SetTransparentColorValue }
    procedure dep_00479A90(var Params: TCreateParams);   { InitAlphaBlending }
protected
    FActionLists: TList;
    FFormState: TFormState;
    procedure Activate; dynamic; abstract;
    procedure ActiveChanged; dynamic; abstract;
    procedure AlignControls(AControl: TControl; var Rect: TRect); override;
    procedure BeginAutoDrag; override;
    procedure ChangeScale(M, D: Integer); override;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure CreateWindowHandle(const Params: TCreateParams); override;
    procedure CreateWnd; override;
    procedure Deactivate; dynamic; abstract;
    procedure DefineProperties(Filer: TFiler); override;
    procedure DestroyWindowHandle; override;
    procedure DoClose(var Action: TCloseAction); dynamic; abstract;
    procedure DoCreate; virtual; abstract;
    procedure DoDestroy; virtual; abstract;
    procedure DoHide; dynamic; abstract;
    procedure DoShow; dynamic; abstract;
    function GetClientRect: TRect; override;
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
    function GetFloating: Boolean; override;
    function HandleCreateException: Boolean; dynamic; abstract;
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent;
      Operation: TOperation); override;
    procedure Paint; dynamic; abstract;
    procedure PaintWindow(DC: HDC); override;
    function PaletteChanged(Foreground: Boolean): Boolean; override;
    function QueryInterface(const IID: TGUID; out Obj): HResult; override;
    procedure ReadState(Reader: TReader); override;
    procedure RequestAlign; override;
    procedure SetChildOrder(Child: TComponent; Order: Integer); override;
    procedure SetParentBiDiMode(Value: Boolean); override;
    procedure DoDock(NewDockSite: TWinControl; var ARect: TRect); override;
    procedure SetParent(AParent: TWinControl); override;
    procedure UpdateActions; virtual; abstract;
    procedure UpdateWindowState;
    procedure ValidateRename(AComponent: TComponent;
      const CurName, NewName: string); override;
    procedure VisibleChanging; override;
    procedure WndProc(var Message: TMessage); override;
    procedure Resizing(State: TWindowState); override;
    property ActiveMDIChild: TForm read dep_004766A8;
    property AlphaBlend: Boolean read FAlphaBlend write dep_00479A40;
    property AlphaBlendValue: Byte read FAlphaBlendValue write dep_00479A54;
    property BorderIcons: TBorderIcons read FBorderIcons write dep_004765AC stored dep_004768A4
      default [biSystemMenu, biMinimize, biMaximize];
    property AutoScroll stored dep_00475988;
    property ClientHandle: HWND read FClientHandle;
    property ClientHeight write dep_00475C28 stored dep_00475950;
    property ClientWidth write dep_00475BF8 stored dep_00475950;
    property TransparentColor: Boolean read FTransparentColor write dep_00479A7C;
    property TransparentColorValue: TColor read FTransparentColorValue write dep_00479A68;
    property Ctl3D default True;
    property DefaultMonitor: TDefaultMonitor read FDefaultMonitor write FDefaultMonitor
      stored dep_004768A4 default dmActiveForm;
    property FormStyle: TFormStyle read FFormStyle write dep_004768D4
      stored dep_004768A4 default fsNormal;
    property Height stored dep_00475960;
    property HorzScrollBar stored dep_004768A4;
    property Icon: TIcon read FIcon write dep_00476898 stored dep_004768AC;
    property MDIChildCount: Integer read dep_004766DC;
    property MDIChildren[I: Integer]: TForm read dep_00476728;
    property OldCreateOrder: Boolean read FOldCreateOrder write FOldCreateOrder;
    property ObjectMenuItem: TMenuItem read FObjectMenuItem write dep_004769D0
      stored dep_004768A4;
    property PixelsPerInch: Integer read dep_00476BF0 write dep_00476C04
      stored False;
    property ParentFont default False;
    property PopupMenu stored dep_004768A4;
    property Position: TPosition read FPosition write dep_00476C38 stored dep_004768A4
      default poDesigned;
    property PrintScale: TPrintScale read FPrintScale write FPrintScale stored dep_004768A4
      default poProportional;
    property Scaled: Boolean read dep_00476C54 write dep_00476C60 stored dep_004768A4 default True;
    property TileMode: TTileMode read FTileMode write FTileMode default tbHorizontal;
    property VertScrollBar stored dep_004768A4;
    property Visible write dep_00475C58 default False;
    property Width stored dep_00475960;
    property WindowMenu: TMenuItem read FWindowMenu write dep_004769F4 stored dep_004768A4;
    property OnActivate: TNotifyEvent read FOnActivate write FOnActivate stored dep_004768A4;
    property OnCanResize stored dep_004768A4;
    property OnClick stored dep_004768A4;
    property OnClose: TCloseEvent read FOnClose write FOnClose stored dep_004768A4;
    property OnCloseQuery: TCloseQueryEvent read FOnCloseQuery write FOnCloseQuery
      stored dep_004768A4;
    property OnCreate: TNotifyEvent read FOnCreate write FOnCreate stored dep_004768A4;
    property OnDblClick stored dep_004768A4;
    property OnDestroy: TNotifyEvent read FOnDestroy write FOnDestroy stored dep_004768A4;
    property OnDeactivate: TNotifyEvent read FOnDeactivate write FOnDeactivate stored dep_004768A4;
    property OnDragDrop stored dep_004768A4;
    property OnDragOver stored dep_004768A4;
    property OnHelp: THelpEvent read FOnHelp write FOnHelp;
    property OnHide: TNotifyEvent read FOnHide write FOnHide stored dep_004768A4;
    property OnKeyDown stored dep_004768A4;
    property OnKeyPress stored dep_004768A4;
    property OnKeyUp stored dep_004768A4;
    property OnMouseDown stored dep_004768A4;
    property OnMouseMove stored dep_004768A4;
    property OnMouseUp stored dep_004768A4;
    property OnPaint: TNotifyEvent read FOnPaint write FOnPaint stored dep_004768A4;
    property OnResize stored dep_004768A4;
    property OnShortCut: TShortCutEvent read FOnShortCut write FOnShortCut;
    property OnShow: TNotifyEvent read FOnShow write FOnShow stored dep_004768A4;
  public
    constructor Create(AOwner: TComponent); override;
  public
    constructor CreateNew(AOwner: TComponent; Dummy: Integer = 0); virtual;
    property BorderStyle: TFormBorderStyle read FBorderStyle write dep_004765D8
      stored dep_004768A4 default bsSizeable;
  end;

  TForm = class(TCustomForm);

  TCustomDockForm = class(TCustomForm)
  public
    constructor Create(AOwner: TComponent); override;
  end;
implementation
function TControl.dep_0048B538: Integer; begin end;
function TControl.dep_0048B57C: Integer; begin end;
procedure TWinControl.dep_0048EB28(AControl: TControl); begin end;
procedure TWinControl.dep_004929DC(var MinWidth, MinHeight, MaxWidth,
  MaxHeight: Integer); begin end;
function TWinControl.GetAlignDisabled: Boolean;
begin
  Result := FAlignLevel > 0;
end;
function TWinControl.dep_0048F018(Index: Integer): TControl; begin end;
function TWinControl.dep_0048F054: Integer; begin end;
function TWinControl.dep_00490DC0: Integer; begin end;
function TWinControl.dep_00490DD4(Index: Integer): TControl; begin end;
function TWinControl.dep_00492324: HWnd; begin end;
function TWinControl.dep_00493524: Boolean; begin end;
function TWinControl.dep_004924C0: TTabOrder; begin end;
function TWinControl.dep_00490E54: Integer; begin end;
procedure TWinControl.dep_0048EE34(AControl: TControl); begin end;
procedure TWinControl.dep_0049222C; begin end;
procedure TWinControl.InvokeHelp; begin end;
function TWinControl.dep_00492488: Boolean; begin end;
function TWinControl.dep_0048F77C(Control: TWinControl): HWnd; begin end;
procedure TWinControl.dep_0048F4EC(Reader: TReader); begin end;
procedure TWinControl.dep_0048EE80(AControl: TControl); begin end;
procedure TWinControl.dep_0048EE14(Removing: Boolean); begin end;
procedure TWinControl.dep_00493038(Index: Integer; const Value: TBevelCut); begin end;
procedure TWinControl.dep_0049307C(const Value: TBevelEdges); begin end;
procedure TWinControl.dep_004930AC(const Value: TBevelKind); begin end;
procedure TWinControl.dep_004930CC(const Value: TBevelWidth); begin end;
procedure TWinControl.dep_00492444(Value: TBorderWidth); begin end;
procedure TWinControl.dep_00492464(Value: Boolean); begin end;
procedure TWinControl.dep_00490F00(Value: Boolean);
begin
end;
procedure TScrollingWinControl.dep_00474738; begin end;
procedure TScrollingWinControl.dep_00474A1C(M, D: Integer); begin end;
procedure TScrollingWinControl.dep_0047475C(Value: Boolean); begin end;
procedure TScrollingWinControl.dep_00474798(Value: TControlScrollBar); begin end;
procedure TScrollingWinControl.dep_004747A8(Value: TControlScrollBar); begin end;
procedure TScrollingWinControl.dep_004747B8; begin end;
procedure TCustomForm.dep_00476954; begin end;
procedure TCustomForm.dep_00476240; begin end;
procedure TCustomForm.dep_004790D4; begin end;
function TCustomForm.dep_004766A8; begin end;
function TCustomForm.dep_00476890; begin end;
function TCustomForm.dep_00477C5C; begin end;
function TCustomForm.dep_004766DC; begin end;
function TCustomForm.dep_00476728; begin end;
function TCustomForm.dep_004767A8; begin end;
function TCustomForm.dep_00476BF0; begin end;
function TCustomForm.dep_00476C54; begin end;
function TCustomForm.dep_0047584C; begin end;
procedure TCustomForm.dep_004758F4; begin end;
function TCustomForm.dep_00475988; begin end;
function TCustomForm.dep_00475950; begin end;
function TCustomForm.dep_004768A4; begin end;
function TCustomForm.dep_00475960; begin end;
function TCustomForm.dep_004768AC; begin end;
procedure TCustomForm.dep_00477AE8; begin end;
procedure TCustomForm.dep_004757DC; begin end;
procedure TCustomForm.dep_004757FC; begin end;
procedure TCustomForm.dep_00477A34; begin end;
procedure TCustomForm.dep_00477624; begin end;
procedure TCustomForm.dep_004765AC; begin end;
procedure TCustomForm.dep_004765D8; begin end;
procedure TCustomForm.dep_00475C28; begin end;
procedure TCustomForm.dep_00475BF8; begin end;
procedure TCustomForm.SetDesigner; begin end;
procedure TCustomForm.dep_004768D4; begin end;
procedure TCustomForm.dep_00476898; begin end;
procedure TCustomForm.dep_00476A1C; begin end;
procedure TCustomForm.dep_00476C04; begin end;
procedure TCustomForm.dep_00476C38; begin end;
procedure TCustomForm.dep_00476C60; begin end;
procedure TCustomForm.dep_00475C58; begin end;
procedure TCustomForm.dep_004779E4; begin end;
procedure TCustomForm.dep_004769F4; begin end;
procedure TCustomForm.dep_004769D0; begin end;
procedure TCustomForm.dep_00476D50; begin end;
procedure TCustomForm.dep_00476D90; begin end;
procedure TCustomForm.dep_00475830; begin end;
procedure TCustomForm.dep_00475814; begin end;
function TCustomForm.dep_00476CB4; begin end;
procedure TCustomForm.WMPaint; begin end;
procedure TCustomForm.WMEraseBkgnd; begin end;
procedure TCustomForm.WMIconEraseBkgnd; begin end;
procedure TCustomForm.WMQueryDragIcon; begin end;
procedure TCustomForm.WMNCCreate; begin end;
procedure TCustomForm.WMNCLButtonDown; begin end;
procedure TCustomForm.WMDestroy; begin end;
procedure TCustomForm.WMCommand; begin end;
procedure TCustomForm.WMInitMenuPopup; begin end;
procedure TCustomForm.WMMenuChar; begin end;
procedure TCustomForm.WMMenuSelect; begin end;
procedure TCustomForm.WMActivate; begin end;
procedure TCustomForm.WMClose; begin end;
procedure TCustomForm.WMQueryEndSession; begin end;
procedure TCustomForm.WMSysCommand; begin end;
procedure TCustomForm.WMShowWindow; begin end;
procedure TCustomForm.WMMDIActivate; begin end;
procedure TCustomForm.WMNextDlgCtl; begin end;
procedure TCustomForm.WMEnterMenuLoop; begin end;
procedure TCustomForm.WMHelp; begin end;
procedure TCustomForm.WMGetMinMaxInfo; begin end;
procedure TCustomForm.WMSettingChange; begin end;
procedure TCustomForm.WMWindowPosChanging; begin end;
procedure TCustomForm.CMActionExecute; begin end;
procedure TCustomForm.CMActionUpdate; begin end;
procedure TCustomForm.CMActivate; begin end;
procedure TCustomForm.CMAppSysCommand; begin end;
procedure TCustomForm.CMBiDiModeChanged; begin end;
procedure TCustomForm.CMDeactivate; begin end;
procedure TCustomForm.CMDialogKey; begin end;
procedure TCustomForm.CMColorChanged; begin end;
procedure TCustomForm.CMCtl3DChanged; begin end;
procedure TCustomForm.CMFontChanged; begin end;
procedure TCustomForm.CMMenuChanged; begin end;
procedure TCustomForm.CMShowingChanged; begin end;
procedure TCustomForm.CMIconChanged; begin end;
procedure TCustomForm.CMRelease; begin end;
procedure TCustomForm.CMTextChanged; begin end;
procedure TCustomForm.CMUIActivate; begin end;
procedure TCustomForm.CMParentBiDiModeChanged; begin end;
procedure TCustomForm.CMParentFontChanged; begin end;
procedure TCustomForm.CMIsShortCut; begin end;
procedure TCustomForm.dep_00479968; begin end;
procedure TCustomForm.dep_00479A40; begin end;
procedure TCustomForm.dep_00479A54; begin end;
procedure TCustomForm.dep_00479A7C; begin end;
procedure TCustomForm.dep_00479A68; begin end;
procedure TCustomForm.dep_00479A90; begin end;
procedure TCustomForm.AlignControls; begin end;
procedure TCustomForm.BeginAutoDrag; begin end;
procedure TCustomForm.ChangeScale; begin end;
procedure TCustomForm.CreateParams; begin end;
procedure TCustomForm.CreateWindowHandle; begin end;
procedure TCustomForm.CreateWnd; begin end;
procedure TCustomForm.DefineProperties; begin end;
procedure TCustomForm.DestroyWindowHandle; begin end;
function TCustomForm.GetClientRect; begin end;
procedure TCustomForm.GetChildren; begin end;
function TCustomForm.GetFloating; begin end;
procedure TCustomForm.Loaded; begin end;
procedure TCustomForm.Notification; begin end;
procedure TCustomForm.PaintWindow; begin end;
function TCustomForm.PaletteChanged; begin end;
function TCustomForm.QueryInterface; begin end;
procedure TCustomForm.ReadState; begin end;
procedure TCustomForm.RequestAlign; begin end;
procedure TCustomForm.SetChildOrder; begin end;
procedure TCustomForm.SetParentBiDiMode; begin end;
procedure TCustomForm.DoDock; begin end;
procedure TCustomForm.SetParent; begin end;
procedure TCustomForm.UpdateWindowState; begin end;
procedure TCustomForm.ValidateRename; begin end;
procedure TCustomForm.VisibleChanging; begin end;
procedure TCustomForm.WndProc; begin end;
procedure TCustomForm.Resizing; begin end;
constructor TCustomForm.Create; begin end;
constructor TCustomForm.CreateNew(AOwner: TComponent; Dummy: Integer);
begin
end;

constructor TCustomDockForm.Create(AOwner: TComponent);
begin
  CreateNew(AOwner);
  AutoScroll := False;
  BorderStyle := bsSizeToolWin;
  DockSite := True;
  FormStyle := fsStayOnTop;
end;
end.

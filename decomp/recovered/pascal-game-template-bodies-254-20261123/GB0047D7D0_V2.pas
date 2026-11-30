unit GB0047D7D0_V2;
interface
uses Windows, Messages, SysUtils, Classes, Graphics;
const
  CM_BASE                   = $B000;
  CM_HINTSHOW               = CM_BASE + 48;
type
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
    function dep_0048B4D4: TRect;                       { GetBoundsRect }
    procedure dep_0048BCD4(Value: TColor);              { SetColor }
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
    function dep_0048B64C(const Point: TPoint): TPoint;  { ClientToScreen }
    function dep_0048CCF0(Msg: Cardinal; WParam, LParam: Longint): Longint;   { Perform }
    function dep_0048B678(const Point: TPoint): TPoint;  { ScreenToClient }
    function UseRightToLeftAlignment: Boolean; dynamic; abstract;
    property BiDiMode: TBiDiMode read FBiDiMode write SetBiDiMode;
    property BoundsRect: TRect read dep_0048B4D4;
    property ClientOrigin: TPoint read GetClientOrigin;
    property Color: TColor read FColor write dep_0048BCD4;
    property Parent: TWinControl read FParent;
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
  public
    procedure SetFocus; virtual; abstract;
    property ParentWindow: HWnd read FParentWindow;
  end;

  { Controls.TCustomControl }
  TCustomControl = class(TWinControl)
  private
    FCanvas: TCanvas;
  protected
    procedure Paint; virtual; abstract;
  public
    property Canvas: TCanvas read FCanvas;
  end;

  { Controls.THintWindow: its fields and virtual methods in source order }
  THintWindow = class(TCustomControl)
  private
    FActivating: Boolean;
    FLastActive: Cardinal;
  protected
    procedure NCPaint(DC: HDC); virtual; abstract;
  public
    procedure ActivateHint(Rect: TRect; const AHint: string); virtual; abstract;
    procedure ActivateHintData(Rect: TRect; const AHint: string; AData: Pointer); virtual; abstract;
    function CalcHintRect(MaxWidth: Integer; const AHint: string;
      AData: Pointer): TRect; virtual; abstract;
    function IsHintMsg(var Msg: TMsg): Boolean; virtual; abstract;
  end;

  THintWindowClass = class of THintWindow;

  { Forms types }
  TForm = class(TWinControl);
  TIcon = Graphics.TIcon;
  IHelpSystem = interface(IUnknown)
  end;
  TTimerMode = (tmShow, tmHide);

  THintInfo = record
    HintControl: TControl;
    HintWindowClass: THintWindowClass;
    HintPos: TPoint;
    HintMaxWidth: Integer;
    HintColor: TColor;
    CursorRect: TRect;
    CursorPos: TPoint;
    ReshowTimeout: Integer;
    HideTimeout: Integer;
    HintStr: string;
    HintData: Pointer;
  end;

  TActionEvent = procedure (Action: TBasicAction; var Handled: Boolean) of object;
  TMessageEvent = procedure (var Msg: TMsg; var Handled: Boolean) of object;
  TExceptionEvent = procedure (Sender: TObject; E: Exception) of object;
  TIdleEvent = procedure (Sender: TObject; var Done: Boolean) of object;
  TShowHintEvent = procedure (var HintStr: string; var CanShow: Boolean;
    var HintInfo: THintInfo) of object;
  TShortCutEvent = procedure (var Msg: TWMKey; var Handled: Boolean) of object;
  THelpEvent = function(Command: Word; Data: Longint;
    var CallHelp: Boolean): Boolean of object;
  TSettingChangeEvent = procedure (Sender: TObject; Flag: Integer; const Section: string; var Result: Longint) of object;

  { Forms.TScreen: the Width accessor }
  TScreen = class(TComponent)
  private
    function dep_0047A1D0: Integer;   { GetWidth }
  public
    property Width: Integer read dep_0047A1D0;
  end;

  { Forms.TApplication: its fields in declaration order up to FOnShowHint and the members ActivateHint uses }
  TApplication = class(TComponent)
  private
    FHandle: HWnd;
    FBiDiMode: TBiDiMode;
    FBiDiKeyboard: string;
    FNonBiDiKeyboard: string;
    FObjectInstance: Pointer;
    FMainForm: TForm;
    FMouseControl: TControl;
    FHelpSystem : IHelpSystem;
    FHelpFile: string;
    FHint: string;
    FHintActive: Boolean;
    FUpdateFormatSettings: Boolean;
    FUpdateMetricSettings: Boolean;
    FShowMainForm: Boolean;
    FHintColor: TColor;
    FHintControl: TControl;
    FHintCursorRect: TRect;
    FHintHidePause: Integer;
    FHintPause: Integer;
    FHintShortCuts: Boolean;
    FHintShortPause: Integer;
    FHintWindow: THintWindow;
    FShowHint: Boolean;
    FTimerMode: TTimerMode;
    FTimerHandle: Word;
    FTitle: string;
    FTopMostList: TList;
    FTopMostLevel: Integer;
    FIcon: TIcon;
    FTerminate: Boolean;
    FActive: Boolean;
    FAllowTesting: Boolean;
    FTestLib: THandle;
    FHandleCreated: Boolean;
    FRunning: Boolean;
    FWindowHooks: TList;
    FWindowList: Pointer;
    FDialogHandle: HWnd;
    FAutoDragDocking: Boolean;
    FModalLevel: Integer;
    FOnActionExecute: TActionEvent;
    FOnActionUpdate: TActionEvent;
    FOnException: TExceptionEvent;
    FOnMessage: TMessageEvent;
    FOnModalBegin: TNotifyEvent;
    FOnModalEnd: TNotifyEvent;
    FOnHelp: THelpEvent;
    FOnHint: TNotifyEvent;
    FOnIdle: TIdleEvent;
    FOnDeactivate: TNotifyEvent;
    FOnActivate: TNotifyEvent;
    FOnMinimize: TNotifyEvent;
    FOnRestore: TNotifyEvent;
    FOnShortCut: TShortCutEvent;
    FOnShowHint: TShowHintEvent;
    procedure dep_0047D3E0(Value: Integer; TimerMode: TTimerMode);   { StartHintTimer }
  public
    procedure ActivateHint(CursorPos: TPoint);
    procedure dep_0047D5D8;                                          { CancelHint }
  end;

var
  dep_00900038: TScreen;                                  { Screen }
  dep_008F3C14: THintWindowClass = THintWindow;           { HintWindowClass }

function dep_0047366C: Boolean;                                      { ForegroundTask }
function dep_0047AF38(Control: TControl): TControl;                  { GetHintControl }
function dep_0047AF00(Control: TControl): string;                    { GetHint }
procedure dep_0047B04C;                                              { HookHintHooks }
function dep_0048A3B8(const Pos: TPoint; AllowDisabled: Boolean): TControl;   { Controls.FindDragTarget }
function dep_00488BD8(const Hint: string): string;                   { Controls.GetShortHint }
procedure dep_00433EF4(Bitmap: HBITMAP; var InfoHeaderSize: DWORD;
  var ImageSize: DWORD);                                             { Graphics.GetDIBSizes }
function dep_00433FAC(Bitmap: HBITMAP; Palette: HPALETTE; var BitmapInfo; var Bits): Boolean;   { Graphics.GetDIB }
function dep_0040BC58(Size: Cardinal): Pointer;                      { SysUtils.AllocMem }
function dep_00411A14(P: PChar): PChar;                              { SysUtils.StrNextChar }
function dep_00408B04(nIndex: Integer): Integer; stdcall;            { user32.GetSystemMetrics }
function dep_00408A24(hIcon: HICON; var piconinfo: TIconInfo): BOOL; stdcall;   { user32.GetIconInfo }
function dep_004089DC: HCURSOR; stdcall;                             { user32.GetCursor }
function dep_00408544(p1: HGDIOBJ): BOOL; stdcall;                   { gdi32.DeleteObject }
function dep_0040883C(hWnd: HWND; var lpPoint: TPoint): BOOL; stdcall;   { user32.ClientToScreen }
function dep_00408C8C(var lprc: TRect; dx, dy: Integer): BOOL; stdcall;  { user32.OffsetRect }

implementation
function TControl.dep_0048B4D4: TRect; begin end;
procedure TControl.dep_0048BCD4(Value: TColor); begin end;
function TControl.dep_0048B64C(const Point: TPoint): TPoint; begin end;
function TControl.dep_0048CCF0(Msg: Cardinal; WParam, LParam: Longint): Longint; begin end;
function TControl.dep_0048B678(const Point: TPoint): TPoint; begin end;
function TScreen.dep_0047A1D0: Integer; begin end;
procedure TApplication.dep_0047D3E0(Value: Integer; TimerMode: TTimerMode); begin end;
procedure TApplication.dep_0047D5D8; begin end;
function dep_0047366C: Boolean; begin end;
function dep_0047AF38(Control: TControl): TControl; begin end;
function dep_0047AF00(Control: TControl): string; begin end;
procedure dep_0047B04C; begin end;
function dep_0048A3B8(const Pos: TPoint; AllowDisabled: Boolean): TControl; begin end;
function dep_00488BD8(const Hint: string): string; begin end;
procedure dep_00433EF4(Bitmap: HBITMAP; var InfoHeaderSize: DWORD;
  var ImageSize: DWORD); begin end;
function dep_00433FAC(Bitmap: HBITMAP; Palette: HPALETTE; var BitmapInfo; var Bits): Boolean; begin end;
function dep_0040BC58(Size: Cardinal): Pointer; begin end;
function dep_00411A14(P: PChar): PChar; begin end;
function dep_00408B04(nIndex: Integer): Integer; stdcall; begin end;
function dep_00408A24(hIcon: HICON; var piconinfo: TIconInfo): BOOL; stdcall; begin end;
function dep_004089DC: HCURSOR; stdcall; begin end;
function dep_00408544(p1: HGDIOBJ): BOOL; stdcall; begin end;
function dep_0040883C(hWnd: HWND; var lpPoint: TPoint): BOOL; stdcall; begin end;
function dep_00408C8C(var lprc: TRect; dx, dy: Integer): BOOL; stdcall; begin end;

procedure TApplication.ActivateHint(CursorPos: TPoint);
var
  ClientOrigin, ParentOrigin: TPoint;
  HintInfo: THintInfo;
  CanShow: Boolean;
  HintWinRect: TRect;
  Delta: Integer;

  { Return number of scanlines between the scanline containing cursor hotspot
    and the last scanline included in the cursor mask. }
  function GetCursorHeightMargin: Integer;
  var
    IconInfo: TIconInfo;
    BitmapInfoSize, BitmapBitsSize, ImageSize: DWORD;
    Bitmap: PBitmapInfoHeader;
    Bits: Pointer;
    BytesPerScanline: Integer;

      function FindScanline(Source: Pointer; MaxLen: Cardinal;
        Value: Cardinal): Cardinal; assembler;
      asm
              PUSH    ECX
              MOV     ECX,EDX
              MOV     EDX,EDI
              MOV     EDI,EAX
              POP     EAX
              REPE    SCASB
              MOV     EAX,ECX
              MOV     EDI,EDX
      end;

  begin
    { Default value is entire icon height }
    Result := dep_00408B04(SM_CYCURSOR);
    if dep_00408A24(dep_004089DC, IconInfo) then
    try
      dep_00433EF4(IconInfo.hbmMask, BitmapInfoSize, BitmapBitsSize);
      Bitmap := dep_0040BC58(DWORD(BitmapInfoSize) + BitmapBitsSize);
      try
      Bits := Pointer(DWORD(Bitmap) + BitmapInfoSize);
      if dep_00433FAC(IconInfo.hbmMask, 0, Bitmap^, Bits^) and
        (Bitmap^.biBitCount = 1) then
      begin
        { Point Bits to the end of this bottom-up bitmap }
        with Bitmap^ do
        begin
          BytesPerScanline := ((biWidth * biBitCount + 31) and not 31) div 8;
          ImageSize := biWidth * BytesPerScanline;
          Bits := Pointer(DWORD(Bits) + BitmapBitsSize - ImageSize);
          { Use the width to determine the height since another mask bitmap
            may immediately follow }
          Result := FindScanline(Bits, ImageSize, $FF);
          { In case the and mask is blank, look for an empty scanline in the
            xor mask. }
          if (Result = 0) and (biHeight >= 2 * biWidth) then
            Result := FindScanline(Pointer(DWORD(Bits) - ImageSize),
            ImageSize, $00);
          Result := Result div BytesPerScanline;
        end;
        Dec(Result, IconInfo.yHotSpot);
      end;
      finally
        FreeMem(Bitmap, BitmapInfoSize + BitmapBitsSize);
      end;
    finally
      if IconInfo.hbmColor <> 0 then dep_00408544(IconInfo.hbmColor);
      if IconInfo.hbmMask <> 0 then dep_00408544(IconInfo.hbmMask);
    end;
  end;

  procedure ValidateHintWindow(HintClass: THintWindowClass);
  begin
    if HintClass = nil then HintClass := dep_008F3C14;
    if (FHintWindow = nil) or (FHintWindow.ClassType <> HintClass) then
    begin
      FHintWindow.Free;
      FHintWindow := HintClass.Create(Self);
    end;
  end;

  function MultiLineWidth(const Value: string): Integer;
  var
    W: Integer;
    P, Start: PChar;
    S: string;
  begin
    Result := 0;
    P := Pointer(Value);
    if P <> nil then
      while P^ <> #0 do
      begin
        Start := P;
        while not (P^ in [#0, #10, #13]) do
          P := dep_00411A14(P);
        SetString(S, Start, P - Start);
        W := FHintWindow.Canvas.TextWidth(S);
        if W > Result then
          Result := W;
        if P^ = #13 then Inc(P);
        if P^ = #10 then Inc(P);
      end;
  end;

begin
  FHintActive := False;
  if FShowHint and (FHintControl <> nil) and dep_0047366C and
    (FHintControl = dep_0047AF38(dep_0048A3B8(CursorPos, True))) then
  begin
    HintInfo.HintControl := FHintControl;
    HintInfo.HintPos := CursorPos;
    Inc(HintInfo.HintPos.Y, GetCursorHeightMargin);
    HintInfo.HintMaxWidth := dep_00900038.Width;
    HintInfo.HintColor := FHintColor;
    HintInfo.CursorRect := FHintControl.BoundsRect;
    ClientOrigin := FHintControl.ClientOrigin;
    ParentOrigin.X := 0;
    ParentOrigin.Y := 0;
    if FHintControl.Parent <> nil then
      ParentOrigin := FHintControl.Parent.ClientOrigin
    else if (FHintControl is TWinControl) and
      (TWinControl(FHintControl).ParentWindow <> 0) then
      dep_0040883C(TWinControl(FHintControl).ParentWindow, ParentOrigin);
    dep_00408C8C(HintInfo.CursorRect, ParentOrigin.X - ClientOrigin.X,
      ParentOrigin.Y - ClientOrigin.Y);
    HintInfo.CursorPos := FHintControl.dep_0048B678(CursorPos);
    HintInfo.HintStr := dep_00488BD8(dep_0047AF00(FHintControl));
    HintInfo.ReshowTimeout := 0;
    HintInfo.HideTimeout := FHintHidePause;
    HintInfo.HintWindowClass := dep_008F3C14;
    HintInfo.HintData := nil;
    CanShow := FHintControl.dep_0048CCF0(CM_HINTSHOW, 0, Longint(@HintInfo)) = 0;
    if CanShow and Assigned(FOnShowHint) then
      FOnShowHint(HintInfo.HintStr, CanShow, HintInfo);
    FHintActive := CanShow and (FHintControl <> nil);
    if FHintActive and (HintInfo.HintStr <> '') then
    begin
      ValidateHintWindow(HintInfo.HintWindowClass);
      { make the hint have the same BiDiMode as the activating control }
      FHintWindow.BiDiMode := FHintControl.BiDiMode;
      { calculate the width of the hint based on HintStr and MaxWidth }
      with HintInfo do
        HintWinRect := FHintWindow.CalcHintRect(HintMaxWidth, HintStr, HintData);
      dep_00408C8C(HintWinRect, HintInfo.HintPos.X, HintInfo.HintPos.Y);
      if FHintWindow.UseRightToLeftAlignment then
        with HintWinRect do
        begin
          Delta := MultiLineWidth(HintInfo.HintStr) + 5;
          Dec(Left, Delta);
          Dec(Right, Delta);
        end;

      { Convert the client's rect to screen coordinates }
      with HintInfo do
      begin
        FHintCursorRect.TopLeft := FHintControl.dep_0048B64C(CursorRect.TopLeft);
        FHintCursorRect.BottomRight := FHintControl.dep_0048B64C(CursorRect.BottomRight);
      end;

      FHintWindow.Color := HintInfo.HintColor;
      FHintWindow.ActivateHintData(HintWinRect, HintInfo.HintStr, HintInfo.HintData);
      dep_0047B04C;
      if HintInfo.ReshowTimeout > 0 then
        dep_0047D3E0(HintInfo.ReshowTimeout, tmShow)
      else dep_0047D3E0(HintInfo.HideTimeout, tmHide);
      Exit;
    end;
  end;
  if HintInfo.ReshowTimeout > 0 then
    dep_0047D3E0(HintInfo.ReshowTimeout, tmShow)
  else dep_0047D5D8;
end;

end.

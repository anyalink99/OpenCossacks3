unit GB008D34FC_G3;
{@KEY 008D34FC} {@SIZE 492} {@SYM TFormHelloScreen.Create} {@EXTRA GC008D34FC_G3} {@BINDS GB008D34FC_G3.TCustomForm.Create=0x474E04} {@NOTE hand-written: TFormHelloScreen.Create (VMT slot 11): loads the hello-screen picture, sizes and centres the form, hides it when the file is missing; VCL classes mirrored with their Delphi 7 field lists}
{$G+}
interface
uses Windows, Messages, SysUtils, Classes, GC008D34FC_G3;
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

  { Controls.TGraphicControl (VMT 0x487CC0, size 0x164) }
  TGraphicControl = class(TControl)
  private
    FCanvas: TObject;   // TCanvas
  public
    procedure dep_004936B0; virtual;   // slot 35, Paint
  end;

  TPixelFormat = (pfDevice, pf1bit, pf4bit, pf8bit, pf15bit, pf16bit, pf24bit, pf32bit, pfCustom);

  { Graphics.TBitmap: the getter used here }
  TBitmap = class(TPersistent)
  public
    function dep_004376EC: TPixelFormat;   // GetPixelFormat
    property PixelFormat: TPixelFormat read dep_004376EC;
  end;

  { Graphics.TPicture: the getters used here }
  TPicture = class(TPersistent)
  public
    function dep_00434E60: TBitmap;   // GetBitmap
    function dep_004354FC: Integer;   // GetWidth
    function dep_00435514: Integer;   // GetHeight
    property Bitmap: TBitmap read dep_00434E60;
    property Height: Integer read dep_00435514;
    property Width: Integer read dep_004354FC;
  end;

  { ExtCtrls.TImage: Delphi 7 field list }
  TImage = class(TGraphicControl)
  private
    FPicture: TPicture;
    FOnProgress: TNotifyEvent;   // TProgressEvent
    FStretch: Boolean;
    FCenter: Boolean;
    FIncrementalDisplay: Boolean;
    FTransparent: Boolean;
    FDrawing: Boolean;
    FProportional: Boolean;
  public
    property Picture: TPicture read FPicture;
  end;

  { OSWGraphicsFormats.TOSWGraphicFormats (VMT 0x4E62F4), named by its VMT-76 slot }
  TC004E62A8 = class(TCollection)
  public
    class procedure dep_004E659C(const FileName: string; Picture: TPicture; Index: Integer);   // load a picture file
  end;
  TOSWGraphicFormats = TC004E62A8;

  { frmHelloScreen.TFormHelloScreen (VMT 0x8D337C, size 0x2FC) }
  TFormHelloScreen = class(TForm)
    Image: TImage;
    procedure FormPaint(Sender: TObject);
  private
    procedure dep_008D3700(Bitmap: TBitmap);
  public
    constructor Create(AOwner: TComponent); override;
  end;

{ OSWApplicationFileIO: True when the file can be opened }
function dep_004C3618(const FileName: string): Boolean;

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
procedure TGraphicControl.dep_004936B0; begin end;
function TBitmap.dep_004376EC: TPixelFormat; begin Result := pfDevice; end;
function TPicture.dep_00434E60: TBitmap; begin Result := nil; end;
function TPicture.dep_004354FC: Integer; begin Result := 0; end;
function TPicture.dep_00435514: Integer; begin Result := 0; end;
class procedure TC004E62A8.dep_004E659C(const FileName: string; Picture: TPicture; Index: Integer); begin end;
function dep_004C3618(const FileName: string): Boolean; begin Result := False; end;
procedure TFormHelloScreen.FormPaint(Sender: TObject); begin end;
procedure TFormHelloScreen.dep_008D3700(Bitmap: TBitmap); begin end;

var
  dep_008FB918: string = '.\data\images\helloscreen.bmp';

constructor TFormHelloScreen.Create(AOwner: TComponent);
var
  Bitmap: TBitmap;
begin
  try
    inherited Create(AOwner);
    Caption := 'Cossacks III';
    if not dep_004C3618(dep_008FB918) then
      dep_0047916C
    else
      try
        Bitmap := nil;
        try
          TOSWGraphicFormats.dep_004E659C(dep_008FB918, Image.Picture, 0);
          Width := Image.Picture.Width;
          Height := Image.Picture.Height;
          Left := dep_00900038.Width div 2 - Width div 2;
          Top := dep_00900038.Height div 2 - Height div 2;
          if (Image.Picture.Bitmap <> nil) and (Image.Picture.Bitmap.PixelFormat = pf32bit) then
            dep_008D3700(Image.Picture.Bitmap);
        finally
          Bitmap.Free;
        end;
      except
      end;
  finally
  end;
end;

end.

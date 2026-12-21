unit OSWGui;
{$I oc3.inc}

{ The GUI controls of the game's scene graph (native unit OSWGui): base gui object, controls with mouse/key
  dispatch and focus, text controls (bitmap font / space text), image controls with fading, and the hit masks.
  Ported from this repository's decomp/ recovery; the bodies follow the game binary (field offsets of the native
  32-bit layout are kept in the field comments). Streamed data (Sub_008688B8 / Sub_00868D54 and their overrides)
  keeps the native byte order and sizes. }

interface

uses
  Classes, SysUtils, Types, Graphics, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWScene, OSWTexture,
  OSWSpaceText, OSWBitmapFont, OSWState, OSWOpenGL, OSWGeometry, OSWSerializer, OSWInstancePool,
  OSWApplicationFileIO;

type
  { the horizontal alignment (TypeInfo 0x866EF8, unit OSWGui) }
  TOSWHAlign = (halLeft, halRight, halMiddle, halRightWidth, halParentLeft, halParentRight, halParentMiddle, halParentRightWidth);
  { the vertical alignment (TypeInfo 0x866F88, unit OSWGui) }
  TOSWVAlign = (valTop, valBottom, valMiddle, valBottomHeight, valParentTop, valParentBottom, valParentMiddle, valParentBottomHeight);

  { D4: the blink mode (bits 0/1) and phase (bit 2); descriptive names. }
  TOSWGuiBlinkState = (gbsBlinkHide, gbsBlinkColor, gbsBlinkPhase);
  TOSWGuiBlinkStates = set of TOSWGuiBlinkState;

  { 170: the names of the reader's table 0x8FAD14 (attribute Events). }
  TOSWControlEvent = (ceMouse, ceKeyPress, ceFocuseAble, ceDrag);
  TOSWControlEvents = set of TOSWControlEvent;

  { 171: the mouse buttons (Create sets all three); descriptive names. }
  TOSWGuiMouseButton = (gmbLeft, gmbRight, gmbMiddle);
  TOSWGuiMouseButtons = set of TOSWGuiMouseButton;

  { 214 and 240: the names of the reader's table 0x8FAD24 (attribute FadeOptions). }
  TOSWFadeOption = (foIn, foOut, foFreeze);
  TOSWFadeOptions = set of TOSWFadeOption;

  TOSWGuiMouseAction = procedure(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
    X, Y: Integer) of object;
  TOSWGuiMouseMoveAction = procedure(Sender: TObject; Shift: TShiftState; X, Y: Integer) of object;
  TOSWGuiKeyAction = procedure(Sender: TObject; var Key: Word; Shift: TShiftState) of object;
  TOSWGuiKeyPressAction = procedure(Sender: TObject; var Key: Char) of object;

  TOSWBaseGuiControl = class;

  { native VMT 0x86D... , InstanceSize $14 }
  TOSWGuiHitMask = class(TObject)
  public
    FWidth: Integer;                             { 04 }
    FHeight: Integer;                            { 08 }
    FMask: array of array of Boolean;            { 0C }
    FFileName: String;                           { 10 }
    constructor Create;                                       { 0x86D4D4 }
    destructor Destroy; override;                             { 0x86D510 }
    function Sub_0086D544(X, Y: Cardinal): Boolean;           { mask bit }
    procedure Sub_0086D598(const FileName: AnsiString);       { load from a bitmap file }
  end;

  { native VMT 0x867120, InstanceSize $114 }
  TOSWBaseGui = class(TOSWBaseSceneObject)
  public { f5: protected in the native class; read by XDScriptGui }
    FWidth: Integer;                             { A0 }
  public { XGuiComboBox sets the layout of its scroll bar child }
    FHeight: Integer;                            { A4 }
    FLogicWidth: Integer;                        { A8 }
    FLogicHeight: Integer;                       { AC }
    FCursor: Integer;                            { B0 }
    FVAlign: TOSWVAlign;                         { B4 }
    FHAlign: TOSWHAlign;                         { B5 }
    FPositionX: Integer;                         { B8 }
    FPositionY: Integer;                         { BC }
    FRotation: Single;                           { C0 }
    FNoZWrite: Boolean;                          { C4 }
    FAllowScroll: Boolean;                       { C5 }
    FNoScreenRect: Boolean;                      { C6 }
  public { f5: protected in the native class; read by XDScriptGui }
    FBlinkTime: Single;                          { C8 }
    FBlinkCount: Integer;                        { CC }
    FBlinkInterval: Single;                      { D0 }
    FBlinkState: TOSWGuiBlinkStates;             { D4 }
    FAbsoluteBlend: Single;                      { D8 }
    FUserBlend: Single;                          { DC }
    FUseColor: Boolean;                          { E0 }
    FColor: TVector;                             { E4 }
    FAbsoluteScaleX: Single;                     { F4 }
    FAbsoluteScaleY: Single;                     { F8 }
    FStringTag: String;                          { FC }
    FUpdateBeforeRender: Boolean;                { 100 }
    FIgnoreParentScale: Boolean;                 { 101 }
    FScreenRect: TRect;                          { 102 }
  public
    constructor Create(AOwner: TComponent); override;                                    { 0x868038 }
    destructor Destroy; override;                                                        { 0x868104 }
    procedure Assign(Source: TPersistent); override;                                     { 0x8687D0 }
    procedure Sub_00890850(const progressTime: TProgressTimes); override;                  { slot 12, 0x869674 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; { slot 38, 0x869330 }
    procedure Sub_008687C0(Value: Integer); virtual;                                     { slot 44: logic width }
    procedure Sub_008687C8(Value: Integer); virtual;                                     { slot 45: logic height }
    procedure Sub_008691C0(var rci: TRenderContextInfo); virtual;                        { slot 46: build list }
    procedure Sub_00869258(var rci: TRenderContextInfo); virtual;                        { slot 47: pooled begin }
    procedure Sub_0086925C(var rci: TRenderContextInfo); virtual;                        { slot 48: pooled item }
    procedure Sub_00869260(var rci: TRenderContextInfo); virtual;                        { slot 49: pooled end }
    procedure Sub_00869254(var rci: TRenderContextInfo); virtual;                        { slot 50: render }
    procedure Sub_008688B8(Stream: TStream); virtual;                                    { slot 51: load from stream }
    procedure Sub_00868D54(Stream: TStream); virtual;                                    { slot 52: save to stream }
    procedure Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean); virtual;             { slot 53: load from parser }
    procedure Sub_00868E68(Data: TOSWParserStruct); virtual;                             { slot 54: save to parser }
    function Sub_00868580(Align: TOSWHAlign; AllowScroll: Boolean): Integer; virtual;    { slot 55: x of an alignment }
    function Sub_00868674(Align: TOSWVAlign; AllowScroll: Boolean): Integer; virtual;    { slot 56: y of an alignment }
    procedure Sub_00869ACC; virtual;                                                     { slot 57 }
    function Sub_00868138: Integer;                                                      { aligned x }
    function Sub_0086835C: Integer;                                                      { aligned y }
    procedure Sub_00868768(Value: TOSWGuiBlinkState);                                    { blink mode }
    function Sub_008687A4: Boolean;
    procedure Sub_008690C8(Value: Single);                                               { blink interval }
    procedure Sub_0086911C(Value: Integer);                                              { blink count }
    function Sub_0086914C: Boolean;                                                      { blinking }
    procedure Sub_00869174(Value: Single);                                               { user blend (clamped) }
    procedure Sub_00869264;                                                              { absolute blend / scale }
    function Sub_00869704(P: TObject): Boolean;                                          { has ancestor }
    procedure Sub_0086973C(var R: TRect);
    procedure Sub_00869804(var R: TRect);
    procedure Sub_008698CC;
    procedure Sub_008699DC;
    property Width: Integer read FWidth write FWidth;
    property Height: Integer read FHeight write FHeight;
    property LogicWidth: Integer read FLogicWidth write Sub_008687C0;
    property LogicHeight: Integer read FLogicHeight write Sub_008687C8;
    property PositionX: Integer read FPositionX write FPositionX;
    property PositionY: Integer read FPositionY write FPositionY;
    property HAlign: TOSWHAlign read FHAlign write FHAlign;
    property VAlign: TOSWVAlign read FVAlign write FVAlign;
    property AbsoluteBlend: Single read FAbsoluteBlend;
    property UserBlend: Single read FUserBlend write Sub_00869174;
    property UseColor: Boolean read FUseColor write FUseColor;
    property Color: TVector read FColor write FColor;
    property StringTag: String read FStringTag write FStringTag;
    property ScreenRect: TRect read FScreenRect;
  end;

  { native VMT 0x867298, InstanceSize $188 }
  TOSWBaseGuiControl = class(TOSWBaseGui)
  public   { PORT: set by XGuiScroll }
    FOnMouseDown: TOSWGuiMouseAction;            { 118 }
    FOnMouseMove: TOSWGuiMouseMoveAction;        { 120 }
  public { f5: protected in the native class; read by XDScriptGui }
    FOnMouseUp: TOSWGuiMouseAction;              { 128 }
    FOnMouseEnter: TNotifyEvent;                 { 130 }
    FOnMouseLeave: TNotifyEvent;                 { 138 }
    FOnKeyDown: TOSWGuiKeyAction;                { 140 }
    FOnKeyRepeat: TOSWGuiKeyAction;              { 148 }
    FOnKeyPress: TOSWGuiKeyPressAction;          { 150 }
    FOnKeyUp: TOSWGuiKeyAction;                  { 158 }
    FOnFocusLost: TNotifyEvent;                  { 160 }
    FOnFocusGot: TNotifyEvent;                   { 168 }
    FEvents: TOSWControlEvents;                  { 170 }
    FMouseButtons: TOSWGuiMouseButtons;          { 171 }
  public { t5d: cleared by XManager 0x741C90 }
    FGuiName: String;                            { 174 }
  public { f5: protected in the native class; read by XDScriptGui }
    FInherited: String;                          { 178 }
    FHint: String;                               { 17C }
    FTabOrder: Integer;                          { 180 }
    FHitMask: TOSWGuiHitMask;                    { 184 }
  public
    constructor Create(AOwner: TComponent); override;                                    { 0x869B14 }
    destructor Destroy; override;                                                        { 0x869BEC }
    procedure Assign(Source: TPersistent); override;                                     { 0x86A228 }
    procedure SetVisible(Value: Boolean); override;                                      { slot 14, 0x86A100 }
    procedure Sub_008688B8(Stream: TStream); override;                                   { 0x86A28C }
    procedure Sub_00868D54(Stream: TStream); override;                                   { 0x86A4A4 }
    procedure Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean); override;            { 0x86A2B4 }
    procedure Sub_00868E68(Data: TOSWParserStruct); override;                            { 0x86A4CC }
    procedure Sub_00869F38(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer); virtual; { slot 58: mouse down }
    procedure Sub_0086A018(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer); virtual; { slot 59: mouse up }
    procedure Sub_00869FE8(Shift: TShiftState; X, Y: Integer); virtual;                  { slot 60: mouse move }
    procedure Sub_00869F6C(Shift: TShiftState; X, Y: Integer); virtual;                  { slot 61: mouse enter }
    procedure Sub_00869FBC(Shift: TShiftState; X, Y: Integer); virtual;                  { slot 62: mouse leave }
    procedure Sub_00869EF0(var Key: Char); virtual;                                      { slot 63: key press }
    procedure Sub_00869EA0(var Key: Word; Shift: TShiftState); virtual;                  { slot 64: key down }
    procedure Sub_00869EC8(var Key: Word; Shift: TShiftState); virtual;                  { slot 65: key up }
    procedure Sub_00869F10(var Key: Word; Shift: TShiftState); virtual;                  { slot 66: key repeat }
    procedure Sub_0086A124(Value: Boolean); virtual;                                     { slot 67: visibility changed }
    procedure Sub_0086A18C; virtual;                                                     { slot 68: focus got }
    procedure Sub_0086A1AC; virtual;                                                     { slot 69: focus lost }
    procedure Sub_00869E9C(Sender: TObject; A: Integer); virtual;                        { slot 70 }
    function Sub_0086A67C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
      X, Y: Integer): Boolean; virtual;                                                  { slot 71: mouse down dispatch }
    function Sub_0086AA7C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
      X, Y: Integer): Boolean; virtual;                                                  { slot 72: mouse up dispatch }
    function Sub_0086A8DC(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean; virtual; { slot 73: mouse move dispatch }
    procedure Sub_0086A0AC(Sender: TObject; var Key: Char); virtual;                     { slot 74: key press dispatch }
    procedure Sub_0086A07C(Sender: TObject; var Key: Word; Shift: TShiftState); virtual; { slot 75: key up dispatch }
    procedure Sub_0086A04C(Sender: TObject; var Key: Word; Shift: TShiftState); virtual; { slot 76: key down dispatch }
    procedure Sub_0086A0D0(Sender: TObject; var Key: Word; Shift: TShiftState); virtual; { slot 77: key repeat dispatch }
    function Sub_00869C40(const Name: AnsiString): TOSWBaseGuiControl;                   { direct child by gui name }
    procedure Sub_00869CD4;                                                              { move to the end of the parent }
    procedure Sub_00869CF8;                                                              { move to the front of the parent }
    function Sub_00869D10(Path: AnsiString): TOSWBaseGuiControl;                         { child by dotted path }
    function Sub_00869E14: AnsiString;                                                   { hit mask file name }
    procedure Sub_00869E3C(const Name: AnsiString);                                      { set the hit mask }
    function Sub_0086A1CC: Boolean;                                                      { focused }
    procedure Sub_0086A1D8(Value: Boolean);                                              { set focus }
    function Sub_0086A5B4(X, Y: Integer): Boolean;                                       { hit test }
    function Sub_0086A5FC(X, Y: Integer): TOSWBaseGuiControl;                            { control at a point }
    procedure Sub_0086AA58(Shift: TShiftState; X, Y: Integer);
    property GuiName: String read FGuiName write FGuiName;
    property Events: TOSWControlEvents read FEvents write FEvents;
    property MouseButtons: TOSWGuiMouseButtons read FMouseButtons write FMouseButtons;
    property Hint: String read FHint write FHint;
    property TabOrder: Integer read FTabOrder write FTabOrder;
    property OnMouseDown: TOSWGuiMouseAction read FOnMouseDown write FOnMouseDown;
    property OnMouseMove: TOSWGuiMouseMoveAction read FOnMouseMove write FOnMouseMove;
    property OnMouseUp: TOSWGuiMouseAction read FOnMouseUp write FOnMouseUp;
    property OnMouseEnter: TNotifyEvent read FOnMouseEnter write FOnMouseEnter;
    property OnMouseLeave: TNotifyEvent read FOnMouseLeave write FOnMouseLeave;
    property OnKeyDown: TOSWGuiKeyAction read FOnKeyDown write FOnKeyDown;
    property OnKeyRepeat: TOSWGuiKeyAction read FOnKeyRepeat write FOnKeyRepeat;
    property OnKeyPress: TOSWGuiKeyPressAction read FOnKeyPress write FOnKeyPress;
    property OnKeyUp: TOSWGuiKeyAction read FOnKeyUp write FOnKeyUp;
    property OnFocusLost: TNotifyEvent read FOnFocusLost write FOnFocusLost;
    property OnFocusGot: TNotifyEvent read FOnFocusGot write FOnFocusGot;
  end;

  { native VMT 0x867480, InstanceSize $20C }
  TOSWBaseGuiTextControl = class(TOSWBaseGuiControl)
  public { f5: protected in the native class; read by XDScriptGui }
    FTextVAlign: TOSWVAlign;                     { 188 }
    FTextHAlign: TOSWHAlign;                     { 189 }
    FTextOffsetX: Integer;                       { 18C }
    FTextOffsetY: Integer;                       { 190 }
    FBitmapFont: TOSWUpdateAbleComponent;        { 194 TOSWCustomBitmapFont }
    FSpaceText: TOSWSpaceText;                   { 198 }
    FTextColor: TVector;                         { 19C }
    FTextBlinkColor: TVector;                    { 1AC }
    FFontName: String;                           { 1BC }
    FCaption: String;                            { 1C0 }
    FCaptionW: WideString;                       { 1C4 }
    FUseCaptionW: Boolean;                       { 1C8 }
    FFormatted: Boolean;                         { 1C9 }
    FFormatColAtt: TVector;                      { 1CC }
    FFormatColInf: TVector;                      { 1DC }
    FFormatColExt: TVector;                      { 1EC }
    FFormatColWar: TVector;                      { 1FC }
  public
    constructor Create(AOwner: TComponent); override;                                    { 0x86ACB0 }
    procedure Assign(Source: TPersistent); override;                                     { 0x86AF00 }
    procedure Sub_00869254(var rci: TRenderContextInfo); override;                       { 0x86AD60 }
    procedure Sub_008688B8(Stream: TStream); override;                                   { 0x86B70C }
    procedure Sub_00868D54(Stream: TStream); override;                                   { 0x86BBE8 }
    procedure Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean); override;            { 0x86B824 }
    procedure Sub_00868E68(Data: TOSWParserStruct); override;                            { 0x86BD00 }
    procedure Sub_0086BF38(Value: TOSWUpdateAbleComponent); virtual;                     { slot 78: bitmap font }
    procedure Sub_0086BF40(Value: TOSWSpaceText); virtual;                               { slot 79: space text }
    procedure Sub_0086BF48(const Value: AnsiString); virtual;                            { slot 80: caption }
    procedure Sub_0086BF68(const Value: WideString); virtual;                            { slot 81: wide caption }
    procedure Sub_0086B018(var rci: TRenderContextInfo; Color: TVector; X, Y: Single; const Text: AnsiString;
      W, H: Integer; OnChar: TBitmapFontCharEvent); virtual;                                             { slot 82: draw text }
    procedure Sub_0086B35C(var rci: TRenderContextInfo; Color: TVector; X, Y: Single; const Text: WideString;
      W, H: Integer; OnChar: TBitmapFontCharEvent); virtual;                                             { slot 83: draw wide text }
    procedure Sub_0086AC3C(const Text: AnsiString; var W, H: Integer); virtual;          { slot 84: text extent }
    function Sub_0086AC1C: Byte;                                                         { font alignment of FTextHAlign }
    function Sub_0086AC38: Byte;                                                         { f5: font layout, always 0 (0x86AC38) }
    property Caption: String read FCaption write Sub_0086BF48;
    property CaptionW: WideString read FCaptionW write Sub_0086BF68;
    property TextColor: TVector read FTextColor write FTextColor;
    property FontName: String read FFontName write FFontName;
    property BitmapFont: TOSWUpdateAbleComponent read FBitmapFont write Sub_0086BF38;
    property SpaceText: TOSWSpaceText read FSpaceText write Sub_0086BF40;
  end;

  { native VMT 0x86768C }
  TOSWDummyGuiControl = class(TOSWBaseGuiControl)
  public
    procedure Sub_008691C0(var rci: TRenderContextInfo); override;                       { 0x86BF88: empty }
  end;

  { native VMT 0x867850, InstanceSize $264 }
  TOSWImageGuiControl = class(TOSWBaseGuiTextControl)
  public { f5: protected in the native class; read by XDScriptGui }
    FMaterial: TOSWMaterial;                     { 210 }
    FFadeOptions: TOSWFadeOptions;               { 214 }
    FFadeTime: Single;                           { 218 }
    FFadeAutoDestroy: Boolean;                   { 21C }
    FFadeFreezeTime: Single;                     { 220 }
    FFadeCount: Integer;                         { 224 }
    FOnFadeInEnd: TNotifyEvent;                  { 228 }
    FOnFadeOutEnd: TNotifyEvent;                 { 230 }
    FOnFreezeEnd: TNotifyEvent;                  { 238 }
    FFadePhase: TOSWFadeOption;                  { 240 }
    FFadeAlpha: Single;                          { 244 }
    FFadeStarted: Boolean;                       { 248 }
    FTileOffsetX: Integer;                       { 24C }
    FTileOffsetY: Integer;                       { 250 }
    FTileScaleX: Single;                         { 254 }
    FTileScaleY: Single;                         { 258 }
    FMatOffsetX: Integer;                        { 25C }
    FMatOffsetY: Integer;                        { 260 }
  public
    constructor Create(AOwner: TComponent); override;                                    { 0x86BF8C }
    destructor Destroy; override;                                                        { 0x86C080 }
    procedure Assign(Source: TPersistent); override;                                     { 0x86C0B0 }
    procedure Sub_00890850(const progressTime: TProgressTimes); override;                  { 0x86C8DC }
    procedure Sub_00869258(var rci: TRenderContextInfo); override;                       { 0x86CBD8 }
    procedure Sub_0086925C(var rci: TRenderContextInfo); override;                       { 0x86CC80 }
    procedure Sub_00869260(var rci: TRenderContextInfo); override;                       { 0x86CF18 }
    procedure Sub_00869254(var rci: TRenderContextInfo); override;                       { 0x86D218 }
    procedure Sub_008688B8(Stream: TStream); override;                                   { 0x86C174 }
    procedure Sub_00868D54(Stream: TStream); override;                                   { 0x86C514 }
    procedure Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean); override;            { 0x86C244 }
    procedure Sub_00868E68(Data: TOSWParserStruct); override;                            { 0x86C5E4 }
    procedure Sub_00869ACC; override;                                                    { 0x86C7F0 }
    procedure Sub_0086C8D0(Value: TOSWLibMaterial); virtual;                             { slot 85: lib material }
    procedure Sub_0086C8B8(const Value: String); virtual;                                { slot 86: lib material name }
    procedure Sub_0086C85C; virtual;                                                     { slot 87: fade in end }
    procedure Sub_0086C87C; virtual;                                                     { slot 88: fade out end }
    procedure Sub_0086C83C; virtual;                                                     { slot 89: freeze end }
    procedure Sub_0086C830(Value: TOSWMaterialLibrary); virtual;                         { slot 90: material library }
    procedure Sub_0086CF5C(var rci: TRenderContextInfo); virtual;                        { slot 91: draw image }
    function Sub_0086C89C: String;                                                       { lib material name }
    function Sub_0086C8C4: TOSWMaterialLibrary;                                          { material library }
    procedure Sub_0086CA14(var rci: TRenderContextInfo; LibMaterial: TOSWLibMaterial; Rc: TVector;
      X, Y, W, H: Single);
    procedure Sub_0086D31C(Value: Boolean);                                              { start / stop fading }
    procedure Sub_0086D388;                                                              { next fade phase }
    property Material: TOSWMaterial read FMaterial;
    property FadeOptions: TOSWFadeOptions read FFadeOptions write FFadeOptions;
    property FadeTime: Single read FFadeTime write FFadeTime;
    property FadeFreezeTime: Single read FFadeFreezeTime write FFadeFreezeTime;
    property FadeAutoDestroy: Boolean read FFadeAutoDestroy write FFadeAutoDestroy;
    property FadeCount: Integer read FFadeCount write FFadeCount;
    property FadeStarted: Boolean read FFadeStarted write Sub_0086D31C;
    property OnFadeInEnd: TNotifyEvent read FOnFadeInEnd write FOnFadeInEnd;
    property OnFadeOutEnd: TNotifyEvent read FOnFadeOutEnd write FOnFadeOutEnd;
    property OnFreezeEnd: TNotifyEvent read FOnFreezeEnd write FOnFreezeEnd;
  end;

  TOSWBaseGuiClass = class of TOSWBaseGui;

const
  { native string tables 0x8FACD4 .. 0x8FAD30 }
  cOSWHAlignNames: array[0..7] of AnsiString = ('halLeft', 'halRight', 'halMiddle', 'halRightWidth',
    'halParentLeft', 'halParentRight', 'halParentMiddle', 'halParentRightWidth');
  cOSWVAlignNames: array[0..7] of AnsiString = ('valTop', 'valBottom', 'valMiddle', 'valBottomHeight',
    'valParentTop', 'valParentBottom', 'valParentMiddle', 'valParentBottomHeight');
  cOSWControlEventNames: array[0..3] of AnsiString = ('ceMouse', 'ceKeyPress', 'ceFocuseAble', 'ceDrag');
  cOSWFadeOptionNames: array[0..2] of AnsiString = ('foIn', 'foOut', 'foFreeze');
  cOSWGuiEventNames: array[0..11] of AnsiString = ('geNone', 'geMouseDown', 'geMouseUp', 'geClick',
    'geMouseEnter', 'geMouseLeave', 'geMouseWheel', 'geKeyDown', 'geKeyUp', 'geKeyRepeat', 'geSelect', 'geScroll');

var
  G00905274: TList;                       { registered gui classes }
  G00905278: TStringList;                 { loaded hit masks by file name }
  G0090527C: TOSWBaseGuiControl;          { control under the mouse (hover / drag) }
  G00905280: TOSWBaseGuiControl;          { focused control }
  G00905284: TOSWBaseGuiControl;          { receiver of Sub_00867DA4 }
  G00905288: Integer;                     { depth of the clip-rect stack }
  G0090528C: TRect;                       { current clip rect }
  G0090529C: Boolean;                     { scissor test was enabled before the first clip }
  G009052A0: Integer;                     { drag offset x }
  G009052A4: Integer;                     { drag offset y }
  G009052A8: Boolean;                     { dragging }
  G009052AC: TOSWInstancePoolCollection;  { instance pool of gui images }

function Sub_00867CDC(const FileName: AnsiString): TOSWGuiHitMask;
procedure Sub_00867D48;
procedure Sub_00867D9C(Value: TOSWBaseGuiControl);
procedure Sub_00867DA4(Sender: TObject; A: Integer);
function Sub_00867DC4: Integer;
procedure Sub_00867DCC(const R: TRect; Scene: TOSWScene; var Old: TRect);
procedure Sub_00867E84(const Old: TRect; Scene: TOSWScene);
procedure Sub_00867F14(var R: TRect);
function Sub_00867F24: TOSWBaseGuiControl;
function Sub_00867F2C: TOSWBaseGuiControl;
procedure Sub_00867F34(Value: TOSWBaseGuiControl);
procedure Sub_00867F3C(AClass: TClass);
function Sub_00867F78(const ClassName: AnsiString): TClass;

implementation

const
  { OSWGeometry typed constant 0x8F4BD4 (single 1e-40) }
  cGuiEpsilon: Single = 1e-40;
  { OSWTexture colour constants 0x8F590C (white) and 0x8F58CC (black) }
  cGuiWhite: TVector = (1, 1, 1, 1);
  cGuiBlack: TVector = (0, 0, 0, 1);

{ ---- unit routines ---- }

function Sub_00867CDC(const FileName: AnsiString): TOSWGuiHitMask;
var
  I: Integer;
begin
  I := G00905278.IndexOf(FileName);
  if I >= 0 then
    Result := TOSWGuiHitMask(G00905278.Objects[I])
  else if FileName = '' then
    Result := nil
  else if Sub_004C3618(FileName) then
  begin
    Result := TOSWGuiHitMask.Create;
    G00905278.AddObject(FileName, Result);
    Result.Sub_0086D598(FileName);
  end
  else
    Result := nil;
end;

procedure Sub_00867D48;
var
  I: Integer;
begin
  if G00905278 <> nil then
  begin
    for I := G00905278.Count - 1 downto 0 do
      if G00905278.Objects[I] <> nil then
        G00905278.Objects[I].Free;
    G00905278.Clear;
    G00905278.Free;
    G00905278 := nil;
  end;
end;

procedure Sub_00867D9C(Value: TOSWBaseGuiControl);
begin
  G00905284 := Value;
end;

procedure Sub_00867DA4(Sender: TObject; A: Integer);
begin
  if G00905284 <> nil then
    G00905284.Sub_00869E9C(Sender, A);
end;

function Sub_00867DC4: Integer;
begin
  Result := G00905288;
end;

procedure Sub_00867DCC(const R: TRect; Scene: TOSWScene; var Old: TRect);
var
  Cache: TOSWStateCache;
  Bottom: Integer;
begin
  if Scene = nil then
    Exit;
  if G00905288 = 0 then
  begin
    G0090529C := TOSWStateCache(Scene.FCurrentBuffer.FGLStates).Sub_StateEnabled(TOSWState($11));
    TOSWStateCache(Scene.FCurrentBuffer.FGLStates).Sub_0088EF90($11);
    G0090528C := Rect(0, 0, 0, 0);
  end;
  Old := G0090528C;
  G0090528C := R;
  Bottom := G0090528C.Bottom;
  Cache := TOSWStateCache(Scene.FCurrentBuffer.FGLStates);
  Cache.Sub_0088FCB0(TOSWScissorBox(Sub_004A2208(G0090528C.Left, Scene.FCurrentBuffer.Sub_004D1868 - Bottom,
    G0090528C.Right - G0090528C.Left, Bottom - G0090528C.Top)));
  Inc(G00905288);
end;

procedure Sub_00867E84(const Old: TRect; Scene: TOSWScene);
var
  Bottom: Integer;
begin
  if Scene = nil then
    Exit;
  if G00905288 <= 0 then
    Exit;
  Dec(G00905288);
  G0090528C := Old;
  if G00905288 = 0 then
    TOSWStateCache(Scene.FCurrentBuffer.FGLStates).Sub_0088F0E0($11, G0090529C)
  else
  begin
    Bottom := G0090528C.Bottom;
    TOSWStateCache(Scene.FCurrentBuffer.FGLStates).Sub_0088FCB0(TOSWScissorBox(Sub_004A2208(G0090528C.Left,
      Scene.FCurrentBuffer.Sub_004D1868 - Bottom, G0090528C.Right - G0090528C.Left, Bottom - G0090528C.Top)));
  end;
end;

procedure Sub_00867F14(var R: TRect);
begin
  R := G0090528C;
end;

function Sub_00867F24: TOSWBaseGuiControl;
begin
  Result := G00905280;
end;

function Sub_00867F2C: TOSWBaseGuiControl;
begin
  Result := G0090527C;
end;

procedure Sub_00867F34(Value: TOSWBaseGuiControl);
begin
  G0090527C := Value;
end;

procedure Sub_00867F3C(AClass: TClass);
begin
  if G00905274 = nil then
    G00905274 := TList.Create;
  if G00905274.IndexOf(Pointer(AClass)) >= 0 then
    Exit;
  G00905274.Add(Pointer(AClass));
end;

function Sub_00867F78(const ClassName: AnsiString): TClass;
var
  I: Integer;
begin
  if G00905274 = nil then
    G00905274 := TList.Create;
  for I := 0 to G00905274.Count - 1 do
  begin
    Result := TClass(G00905274[I]);
    if SameText(Result.ClassName, ClassName) then
      Exit;
  end;
  Result := nil;
end;

{ ---- TOSWGuiHitMask ---- }

constructor TOSWGuiHitMask.Create;
begin
  inherited Create;
  FMask := nil;
end;

destructor TOSWGuiHitMask.Destroy;
begin
  FMask := nil;
  inherited Destroy;
end;

function TOSWGuiHitMask.Sub_0086D544(X, Y: Cardinal): Boolean;
begin
  if (X < FWidth) and (Y < FHeight) then
    Result := FMask[X][Y]
  else
    Result := False;
end;

procedure TOSWGuiHitMask.Sub_0086D598(const FileName: AnsiString);
var
  B: TBitmap;
  S: TStream;
  I, J: Integer;
begin
  FWidth := 0;
  FHeight := 0;
  FFileName := FileName;
  B := TBitmap.Create;
  S := nil;
  try
    S := Sub_004C32FC(FileName, 0, False);
    B.LoadFromStream(S);
    SetLength(FMask, B.Width, B.Height);
    for I := B.Height - 1 downto 0 do
      for J := B.Width - 1 downto 0 do
        FMask[J][I] := (B.Canvas.Pixels[J, I] and $FFFFFF) <> 0;
    FWidth := B.Width;
    FHeight := B.Height;
  finally
    S.Free;
    B.Free;
  end;
end;

{ ---- TOSWBaseGui ---- }

constructor TOSWBaseGui.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  VisibilityCulling := TOSWVisibilityCulling(1);
  PByte(@FObjectStyle)^ := PByte(@FObjectStyle)^ or $09;   { native: object style byte or $09 }
  FNoZWrite := True;
  FCursor := 0;
  FAllowScroll := True;
  FNoScreenRect := False;
  FBlinkState := [gbsBlinkHide];
  FAbsoluteBlend := 1;
  FUserBlend := 1;
  FUseColor := False;
  FColor := cGuiWhite;
  FAbsoluteScaleX := 1;
  FAbsoluteScaleY := 1;
  FUpdateBeforeRender := False;
  FIgnoreParentScale := False;
end;

destructor TOSWBaseGui.Destroy;
begin
  if TObject(Self) = TObject(G0090527C) then
    G0090527C := nil;
  inherited Destroy;
end;

procedure TOSWBaseGui.Assign(Source: TPersistent);
var
  S: TOSWBaseGui;
begin
  if Source is TOSWBaseGui then
  begin
    S := TOSWBaseGui(Source);
    FWidth := S.FWidth;
    FHeight := S.FHeight;
    FCursor := S.FCursor;
    FHAlign := S.FHAlign;
    FVAlign := S.FVAlign;
    FPositionX := S.FPositionX;
    FPositionY := S.FPositionY;
    FLogicWidth := S.FLogicWidth;
    FLogicHeight := S.FLogicHeight;
    FRotation := S.FRotation;
    FAllowScroll := S.FAllowScroll;
    FUserBlend := S.FUserBlend;
    FStringTag := S.FStringTag;
    FUpdateBeforeRender := S.FUpdateBeforeRender;
    FIgnoreParentScale := S.FIgnoreParentScale;
  end
  else
    inherited Assign(Source);
end;

function TOSWBaseGui.Sub_00868138: Integer;
var
  K: Byte;
begin
  K := Byte(FHAlign);
  if (K > 3) and not (FParent is TOSWBaseGui) then
    Dec(K, 3);
  case K of
    0: Result := FPositionX;
    1: Result := FScene.FCurrentBuffer.Sub_004D1860 + FPositionX;
    2: Result := Sub_004A6A5C((FScene.FCurrentBuffer.Sub_004D1860 div 2 + FPositionX) -
         (FLogicWidth div 2) * FAbsoluteScaleX);
    3: Result := Sub_004A6A5C((FScene.FCurrentBuffer.Sub_004D1860 + FPositionX) - FLogicWidth * FAbsoluteScaleX);
    4: Result := Sub_004A6A5C(TOSWBaseGui(FParent).Sub_00868580(TOSWHAlign(K), FAllowScroll) +
         FPositionX * TOSWBaseGui(FParent).FAbsoluteScaleX);
    5: Result := Sub_004A6A5C(TOSWBaseGui(FParent).Sub_00868580(TOSWHAlign(K), FAllowScroll) +
         FPositionX * TOSWBaseGui(FParent).FAbsoluteScaleX);
    6: Result := Sub_004A6A5C(TOSWBaseGui(FParent).Sub_00868580(TOSWHAlign(K), FAllowScroll) +
         FPositionX * TOSWBaseGui(FParent).FAbsoluteScaleX - (FLogicWidth div 2) * FAbsoluteScaleX);
    7: Result := Sub_004A6A5C(TOSWBaseGui(FParent).Sub_00868580(TOSWHAlign(K), FAllowScroll) +
         FPositionX * TOSWBaseGui(FParent).FAbsoluteScaleX - FLogicWidth * FAbsoluteScaleX);
  else
    Result := 0; { PORT: the native code returns an undefined register value here }
  end;
end;

function TOSWBaseGui.Sub_0086835C: Integer;
var
  K: Byte;
begin
  K := Byte(FVAlign);
  if (K > 3) and not (FParent is TOSWBaseGui) then
    Dec(K, 3);
  case K of
    0: Result := FPositionY;
    1: Result := FScene.FCurrentBuffer.Sub_004D1868 + FPositionY;
    2: Result := Sub_004A6A5C((FScene.FCurrentBuffer.Sub_004D1868 div 2 + FPositionY) -
         (FLogicHeight div 2) * FAbsoluteScaleY);
    3: Result := Sub_004A6A5C((FScene.FCurrentBuffer.Sub_004D1868 + FPositionY) - FLogicHeight * FAbsoluteScaleY);
    4: Result := Sub_004A6A5C(TOSWBaseGui(FParent).Sub_00868674(TOSWVAlign(K), FAllowScroll) +
         FPositionY * TOSWBaseGui(FParent).FAbsoluteScaleY);
    5: Result := Sub_004A6A5C(TOSWBaseGui(FParent).Sub_00868674(TOSWVAlign(K), FAllowScroll) +
         FPositionY * TOSWBaseGui(FParent).FAbsoluteScaleY);
    6: Result := Sub_004A6A5C(TOSWBaseGui(FParent).Sub_00868674(TOSWVAlign(K), FAllowScroll) +
         FPositionY * TOSWBaseGui(FParent).FAbsoluteScaleY - (FLogicHeight div 2) * FAbsoluteScaleY);
    7: Result := Sub_004A6A5C(TOSWBaseGui(FParent).Sub_00868674(TOSWVAlign(K), FAllowScroll) +
         FPositionY * TOSWBaseGui(FParent).FAbsoluteScaleY - FLogicHeight * FAbsoluteScaleY);
  else
    Result := 0; { PORT: the native code returns an undefined register value here }
  end;
end;

function TOSWBaseGui.Sub_00868580(Align: TOSWHAlign; AllowScroll: Boolean): Integer;
begin
  Result := 0;
  case Ord(Align) and $7F of
    0: Result := 0;
    2: Result := FScene.FCurrentBuffer.Sub_004D1860 div 2;
    1: Result := FScene.FCurrentBuffer.Sub_004D1860;
    3: Result := FScene.FCurrentBuffer.Sub_004D1860;
    4: Result := Sub_004A6A5C(FPosition.X);
    6: Result := Sub_004A6A5C((FLogicWidth div 2) * FAbsoluteScaleX + FPosition.X);
    5: Result := Sub_004A6A5C(FLogicWidth * FAbsoluteScaleX + FPosition.X);
    7: Result := Sub_004A6A5C(FLogicWidth * FAbsoluteScaleX + FPosition.X);
  end;
end;

function TOSWBaseGui.Sub_00868674(Align: TOSWVAlign; AllowScroll: Boolean): Integer;
begin
  Result := 0;
  case Ord(Align) and $7F of
    0: Result := 0;
    2: Result := FScene.FCurrentBuffer.Sub_004D1868 div 2;
    1: Result := FScene.FCurrentBuffer.Sub_004D1868;
    3: Result := FScene.FCurrentBuffer.Sub_004D1868;
    4: Result := Sub_004A6A5C(FPosition.Y);
    6: Result := Sub_004A6A5C((FLogicHeight div 2) * FAbsoluteScaleY + FPosition.Y);
    5: Result := Sub_004A6A5C(FLogicHeight * FAbsoluteScaleY + FPosition.Y);
    7: Result := Sub_004A6A5C(FLogicHeight * FAbsoluteScaleY + FPosition.Y);
  end;
end;

procedure TOSWBaseGui.Sub_00868768(Value: TOSWGuiBlinkState);
begin
  if Ord(Value) < 2 then
    FBlinkState := FBlinkState - [gbsBlinkHide, gbsBlinkColor] + [Value];
end;

function TOSWBaseGui.Sub_008687A4: Boolean;
begin
  if gbsBlinkHide in FBlinkState then
    Result := False
  else if gbsBlinkColor in FBlinkState then
    Result := True
  else
    Result := False;
end;

procedure TOSWBaseGui.Sub_008687C0(Value: Integer);
begin
  FLogicWidth := Value;
end;

procedure TOSWBaseGui.Sub_008687C8(Value: Integer);
begin
  FLogicHeight := Value;
end;

procedure TOSWBaseGui.Sub_008688B8(Stream: TStream);
var
  B: Boolean;
begin
  if Stream <> nil then
  begin
    Stream.Read(FWidth, 4);
    Stream.Read(FHeight, 4);
    Stream.Read(FCursor, 4);
    Stream.Read(FPositionX, 4);
    Stream.Read(FPositionY, 4);
    Stream.Read(FHAlign, 1);
    Stream.Read(FVAlign, 1);
    Stream.Read(FLogicWidth, 4);
    Stream.Read(FLogicHeight, 4);
    Stream.Read(FNoZWrite, 1);
    Stream.Read(FRotation, 4);
    Stream.Read(B, 1);
    SetVisible(B);
    Stream.Read(FAllowScroll, 1);
    Stream.Read(FUserBlend, 4);
  end;
end;

procedure TOSWBaseGui.Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean);
begin
  if Data <> nil then
  begin
    if Reset then
    begin
      FWidth := 0;
      FHeight := 0;
      FCursor := 0;
      FPositionX := 0;
      FPositionY := 0;
      FLogicWidth := 0;
      FLogicHeight := 0;
      FNoZWrite := False;
      FRotation := 0;
      SetVisible(True);
      FAllowScroll := True;
      FUserBlend := 1;
      FStringTag := '';
    end;
    FWidth := Data.Sub_00896A8C('Width', FWidth);
    FHeight := Data.Sub_00896A8C('Height', FHeight);
    FCursor := Data.Sub_00896A8C('Cursor', FCursor);
    FPositionX := Data.Sub_00896A8C('PositionX', FPositionX);
    FPositionY := Data.Sub_00896A8C('PositionY', FPositionY);
    FHAlign := TOSWHAlign(Sub_00895358(cOSWHAlignNames, Data.Sub_00896BAC('HAlign', ''), Ord(FHAlign)));
    FVAlign := TOSWVAlign(Sub_00895358(cOSWVAlignNames, Data.Sub_00896BAC('VAlign', ''), Ord(FVAlign)));
    FLogicWidth := Data.Sub_00896A8C('LogicWidth', FLogicWidth);
    FLogicHeight := Data.Sub_00896A8C('LogicHeight', FLogicHeight);
    FNoZWrite := Data.Sub_008967B4('NoZWrite', FNoZWrite);
    FRotation := Data.Sub_00896B1C('Rotation', FRotation);
    SetVisible(Data.Sub_008967B4('Visible', FVisible));
    FAllowScroll := Data.Sub_008967B4('AllowScroll', FAllowScroll);
    FUserBlend := Data.Sub_00896B1C('UserBlend', FUserBlend);
    FStringTag := Data.Sub_00896BAC('StringTag', FStringTag);
  end;
end;

procedure TOSWBaseGui.Sub_00868D54(Stream: TStream);
var
  B: Boolean;
begin
  if Stream = nil then
    Exit;
  Stream.Write(FWidth, 4);
  Stream.Write(FHeight, 4);
  Stream.Write(FCursor, 4);
  Stream.Write(FPositionX, 4);
  Stream.Write(FPositionY, 4);
  Stream.Write(FHAlign, 1);
  Stream.Write(FVAlign, 1);
  Stream.Write(FLogicWidth, 4);
  Stream.Write(FLogicHeight, 4);
  Stream.Write(FNoZWrite, 1);
  Stream.Write(FRotation, 4);
  B := FVisible;
  Stream.Write(B, 1);
  Stream.Write(FAllowScroll, 1);
  Stream.Write(FUserBlend, 4);
end;

procedure TOSWBaseGui.Sub_00868E68(Data: TOSWParserStruct);
begin
  if Data <> nil then
  begin
    { the native code writes the integer sizes and positions as reals }
    Data.Sub_0089713C('Width', FWidth);
    Data.Sub_0089713C('Height', FHeight);
    Data.Sub_008970B0('Cursor', FCursor);
    Data.Sub_0089713C('PositionX', FPositionX);
    Data.Sub_0089713C('PositionY', FPositionY);
    Data.Sub_008971C4('HAlign', cOSWHAlignNames[Ord(FHAlign)]);
    Data.Sub_008971C4('VAlign', cOSWVAlignNames[Ord(FVAlign)]);
    Data.Sub_008970B0('LogicWidth', FLogicWidth);
    Data.Sub_008970B0('LogicHeight', FLogicHeight);
    Data.Sub_00896E90('NoZWrite', FNoZWrite);
    Data.Sub_0089713C('Rotation', FRotation);
    Data.Sub_00896E90('Visible', FVisible);
    Data.Sub_00896E90('AllowScroll', FAllowScroll);
    Data.Sub_0089713C('UserBlend', FUserBlend);
    Data.Sub_008971C4('StringTag', FStringTag);
  end;
end;

procedure TOSWBaseGui.Sub_008690C8(Value: Single);
begin
  FBlinkInterval := Value;
  if FBlinkInterval <= 0 then
    FBlinkInterval := 0;
  if not Sub_0086914C then
    FBlinkState := FBlinkState - [gbsBlinkPhase];
end;

procedure TOSWBaseGui.Sub_0086911C(Value: Integer);
begin
  FBlinkCount := Value;
  if not Sub_0086914C then
    FBlinkState := FBlinkState - [gbsBlinkPhase];
end;

function TOSWBaseGui.Sub_0086914C: Boolean;
begin
  Result := (FBlinkCount <> 0) and (FBlinkInterval > 0);
end;

procedure TOSWBaseGui.Sub_00869174(Value: Single);
begin
  if Value < 0 then
    FUserBlend := 0
  else if Value > 1 then
    FUserBlend := 1
  else
    FUserBlend := Value;
end;

procedure TOSWBaseGui.Sub_008691C0(var rci: TRenderContextInfo);
begin
  glMatrixMode($1701);
  glLoadIdentity;
  glOrtho(0, rci.viewPortSize.cx, 0, rci.viewPortSize.cy, -1, 1);
  glMatrixMode($1700);
  glLoadIdentity;
  glTranslatef(FPosition.X, rci.viewPortSize.cy - FPosition.Y, 0);
  glScalef(FAbsoluteScaleX, FAbsoluteScaleY, 1);
  Sub_00869254(rci);
end;

procedure TOSWBaseGui.Sub_00869254(var rci: TRenderContextInfo);
begin
end;

procedure TOSWBaseGui.Sub_00869258(var rci: TRenderContextInfo);
begin
end;

procedure TOSWBaseGui.Sub_0086925C(var rci: TRenderContextInfo);
begin
end;

procedure TOSWBaseGui.Sub_00869260(var rci: TRenderContextInfo);
begin
end;

procedure TOSWBaseGui.Sub_00869264;
var
  P: TOSWBaseGui;
begin
  if FParent is TOSWBaseGui then
  begin
    P := TOSWBaseGui(FParent);
    FAbsoluteBlend := FUserBlend * P.FAbsoluteBlend;
    if FIgnoreParentScale then
    begin
      FAbsoluteScaleX := FScaling.X;
      FAbsoluteScaleY := FScaling.Y;
    end
    else
    begin
      FAbsoluteScaleX := FScaling.X * TOSWBaseGui(FParent).FAbsoluteScaleX;
      FAbsoluteScaleY := FScaling.Y * TOSWBaseGui(FParent).FAbsoluteScaleY;
    end;
  end
  else
  begin
    FAbsoluteBlend := FUserBlend;
    FAbsoluteScaleX := FScaling.X;
    FAbsoluteScaleY := FScaling.Y;
  end;
  if 1 - cGuiEpsilon < FAbsoluteBlend then
    FAbsoluteBlend := 1;
end;

procedure TOSWBaseGui.Sub_004CBF58(var rci: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  First: Boolean;
  I, J: Integer;
  Pool, Items: TPersistentObjectList;
  Item: TObject;
  A, B: TOSWBaseGui;
  ProjMatrix, ModelMatrix: TMatrix;
begin
  if FUpdateBeforeRender then
    G009052AC.Sub_0054170C;
  Sub_00869264;
  FPosition.FCoords[0] := Sub_00868138;
  FPosition.FCoords[1] := Sub_0086835C;
  if rci.ignoreMaterials or FNoScreenRect then
  begin
    FScreenRect.Left := 0;
    FScreenRect.Top := 0;
    FScreenRect.Right := -1;
    FScreenRect.Bottom := -1;
    Exit;
  end;
  FScreenRect.Left := Sub_004A6A5C(FPosition.X);
  FScreenRect.Top := Sub_004A6A5C(FPosition.Y);
  FScreenRect.Right := Sub_004A6A5C(FLogicWidth * FAbsoluteScaleX + FScreenRect.Left);
  FScreenRect.Bottom := Sub_004A6A5C(FLogicHeight * FAbsoluteScaleY + FScreenRect.Top);
  if G00905288 > 0 then
    if not IntersectRect(FScreenRect, FScreenRect, G0090528C) then
    begin
      FScreenRect.Left := 0;
      FScreenRect.Top := 0;
      FScreenRect.Right := -1;
      FScreenRect.Bottom := -1;
    end;
  if (gbsBlinkHide in FBlinkState) and Sub_0086914C and (gbsBlinkPhase in FBlinkState) then
    Exit;
  if rci.guiRenderIndex = 0 then
  begin
    First := True;
    rci.guiRenderIndex := 1;
    glGetFloatv($BA7, @ProjMatrix);
    glGetFloatv($BA6, @ModelMatrix);
    TOSWStateCache(rci.GLStates).Sub_0088F148(5);
    TOSWStateCache(rci.GLStates).Sub_0088FAF8(False);
    TOSWStateCache(rci.GLStates).Sub_0088F148(7);
  end
  else
  begin
    First := False;
    Inc(rci.guiRenderIndex);
  end;
  if RenderSelf then
    Sub_008691C0(rci);
  if RenderChildren and (Sub_004C9D90 > 0) then
    Sub_004CBFB4(0, Sub_004C9D90 - 1, rci);
  if First then
  begin
    rci.guiRenderIndex := 0;
    TOSWStateCache(rci.GLStates).Sub_0088FAF8(True);
    TOSWStateCache(rci.GLStates).Sub_0088F0F0(5);
    TOSWStateCache(rci.GLStates).Sub_0088F0F0(7);
    glMatrixMode($1701);
    glLoadIdentity;
    glMultMatrixf(@ProjMatrix);
    glMatrixMode($1700);
    glLoadIdentity;
    glMultMatrixf(@ModelMatrix);
    TOSWStateCache(rci.GLStates).Sub_0088F7BC;
  end
  else
    Dec(rci.guiRenderIndex);
  if FUpdateBeforeRender then
  begin
    G009052AC.Sub_0054171C;
    Pool := G009052AC.FItems;
    for I := 0 to Pool.Count - 1 do
    begin
      Item := Pool.Get(I);
      Items := TOSWInstancePoolItem(Item).FInstances;
      if Items.Count > 0 then
      begin
        A := TOSWBaseGui(Items.Sub_0089DED4);
        B := TOSWBaseGui(TOSWInstancePoolItem(Item).FInstances.Sub_0089DFCC);
        if (A <> nil) and (B <> nil) then
        begin
          A.Sub_00869258(rci);
          for J := 0 to TOSWInstancePoolItem(Item).FInstances.Count - 1 do
            TOSWBaseGui(TOSWInstancePoolItem(Item).FInstances.Get(J)).Sub_0086925C(rci);
          B.Sub_00869260(rci);
          TOSWInstancePoolItem(Item).FInstances.Sub_0089E0F0(0);
        end;
      end;
    end;
  end;
end;

procedure TOSWBaseGui.Sub_00890850(const progressTime: TProgressTimes);
begin
  inherited Sub_00890850(progressTime);
  if FBlinkCount <> 0 then
  begin
    FBlinkTime := FBlinkTime - progressTime.deltaTime;
    if FBlinkTime < 0 then
    begin
      if gbsBlinkPhase in FBlinkState then
        FBlinkState := FBlinkState - [gbsBlinkPhase]
      else
        FBlinkState := FBlinkState + [gbsBlinkPhase];
      FBlinkTime := FBlinkInterval;
      if FBlinkCount > 0 then
        Dec(FBlinkCount);
    end;
  end;
end;

function TOSWBaseGui.Sub_00869704(P: TObject): Boolean;
begin
  Result := FParent = P;
  if not Result and (FParent is TOSWBaseGui) then
    Result := TOSWBaseGui(FParent).Sub_00869704(P);
end;

procedure TOSWBaseGui.Sub_0086973C(var R: TRect);
var
  I: Integer;
  R2, R3: TRect;
  C: TOSWBaseSceneObject;
begin
  FPosition.FCoords[0] := Sub_00868138;
  FPosition.FCoords[1] := Sub_0086835C;
  R.Left := Sub_004A6A5C(FPosition.X);
  R.Top := Sub_004A6A5C(FPosition.Y);
  R.Right := R.Left + FWidth;
  R.Bottom := R.Top + FHeight;
  for I := Sub_004C9D90 - 1 downto 0 do
    if Sub_004C9D70(I) is TOSWBaseGui then
    begin
      C := Sub_004C9D70(I);
      if C.FVisible then
      begin
        TOSWBaseGui(C).Sub_0086973C(R2);
        UnionRect(R3, R, R2);
        R := R3;
      end;
    end;
end;

procedure TOSWBaseGui.Sub_00869804(var R: TRect);
var
  I: Integer;
  R2, R3: TRect;
  C: TOSWBaseSceneObject;
begin
  FPosition.FCoords[0] := Sub_00868138;
  FPosition.FCoords[1] := Sub_0086835C;
  R.Left := Sub_004A6A5C(FPosition.X);
  R.Top := Sub_004A6A5C(FPosition.Y);
  R.Right := R.Left + FLogicWidth;
  R.Bottom := R.Top + FLogicHeight;
  for I := Sub_004C9D90 - 1 downto 0 do
    if Sub_004C9D70(I) is TOSWBaseGui then
    begin
      C := Sub_004C9D70(I);
      if C.FVisible then
      begin
        TOSWBaseGui(C).Sub_00869804(R2);
        UnionRect(R3, R, R2);
        R := R3;
      end;
    end;
end;

procedure TOSWBaseGui.Sub_008698CC;
var
  I: Integer;
begin
  Sub_00869264;
  FPosition.FCoords[0] := Sub_00868138;
  FPosition.FCoords[1] := Sub_0086835C;
  if FNoScreenRect then
  begin
    FScreenRect.Left := 0;
    FScreenRect.Top := 0;
    FScreenRect.Right := -1;
    FScreenRect.Bottom := -1;
  end
  else
  begin
    FScreenRect.Left := Sub_004A6A5C(FPosition.X);
    FScreenRect.Top := Sub_004A6A5C(FPosition.Y);
    FScreenRect.Right := Sub_004A6A5C(FLogicWidth * FAbsoluteScaleX + FScreenRect.Left);
    FScreenRect.Bottom := Sub_004A6A5C(FLogicHeight * FAbsoluteScaleY + FScreenRect.Top);
  end;
  for I := Sub_004C9D90 - 1 downto 0 do
    if Sub_004C9D70(I) is TOSWBaseGui then
      TOSWBaseGui(Sub_004C9D70(I)).Sub_008698CC;
end;

procedure TOSWBaseGui.Sub_008699DC;
begin
  if FParent is TOSWBaseGui then
    TOSWBaseGui(FParent).Sub_008699DC;
  Sub_00869264;
  FPosition.FCoords[0] := Sub_00868138;
  FPosition.FCoords[1] := Sub_0086835C;
  if FNoScreenRect then
  begin
    FScreenRect.Left := 0;
    FScreenRect.Top := 0;
    FScreenRect.Right := -1;
    FScreenRect.Bottom := -1;
  end
  else
  begin
    FScreenRect.Left := Sub_004A6A5C(FPosition.X);
    FScreenRect.Top := Sub_004A6A5C(FPosition.Y);
    FScreenRect.Right := Sub_004A6A5C(FLogicWidth * FAbsoluteScaleX + FScreenRect.Left);
    FScreenRect.Bottom := Sub_004A6A5C(FLogicHeight * FAbsoluteScaleY + FScreenRect.Top);
  end;
end;

procedure TOSWBaseGui.Sub_00869ACC;
var
  I: Integer;
begin
  for I := Sub_004C9D90 - 1 downto 0 do
    if Sub_004C9D70(I) is TOSWBaseGui then
      TOSWBaseGui(Sub_004C9D70(I)).Sub_00869ACC;
end;

{ ---- TOSWBaseGuiControl ---- }

constructor TOSWBaseGuiControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMouseButtons := [gmbLeft, gmbRight, gmbMiddle];
  FTabOrder := -1;
  FGuiName := '';
  FOnMouseDown := nil;
  FOnMouseMove := nil;
  FOnMouseUp := nil;
  FOnMouseEnter := nil;
  FOnMouseLeave := nil;
  FOnKeyDown := nil;
  FOnKeyRepeat := nil;
  FOnKeyPress := nil;
  FEvents := [];
end;

destructor TOSWBaseGuiControl.Destroy;
begin
  if G0090527C = Self then
    G0090527C := nil;
  if G00905280 = Self then
    G00905280 := nil;
  if G00905284 = Self then
    G00905284 := nil;
  inherited Destroy;
end;

function TOSWBaseGuiControl.Sub_00869C40(const Name: AnsiString): TOSWBaseGuiControl;
var
  I: Integer;
begin
  for I := 0 to Sub_004C9D90 - 1 do
  begin
    Result := TOSWBaseGuiControl(Sub_004C9D70(I));
    if (TObject(Result) is TOSWBaseGuiControl) and SameText(Result.FGuiName, Name) then
      Exit;
  end;
  Result := nil;
end;

procedure TOSWBaseGuiControl.Sub_00869CD4;
begin
  if FParent = nil then
    Exit;
  FParent.Sub_004CBBA0(FParent.Sub_004C9D90 - 1, Self);
end;

procedure TOSWBaseGuiControl.Sub_00869CF8;
begin
  if FParent = nil then
    Exit;
  FParent.Sub_004CBBA0(0, Self);
end;

function TOSWBaseGuiControl.Sub_00869D10(Path: AnsiString): TOSWBaseGuiControl;
var
  P, I: Integer;
  Rest: AnsiString;
begin
  P := Pos('.', Path);
  if P > 0 then
  begin
    Rest := Copy(Path, P + 1, Length(Path));
    Delete(Path, P, Length(Path));
  end;
  for I := 0 to Sub_004C9D90 - 1 do
  begin
    Result := TOSWBaseGuiControl(Sub_004C9D70(I));
    if (TObject(Result) is TOSWBaseGuiControl) and SameText(Result.FGuiName, Path) then
    begin
      if P > 0 then
        Result := Result.Sub_00869D10(Rest);
      Exit;
    end;
  end;
  Result := nil;
end;

function TOSWBaseGuiControl.Sub_00869E14: AnsiString;
begin
  if FHitMask = nil then
    Result := ''
  else
    Result := FHitMask.FFileName;
end;

procedure TOSWBaseGuiControl.Sub_00869E3C(const Name: AnsiString);
begin
  if SameText(Name, Sub_00869E14) then
    Exit;
  FHitMask := Sub_00867CDC(Name);
end;

procedure TOSWBaseGuiControl.Sub_00869E9C(Sender: TObject; A: Integer);
begin
end;

procedure TOSWBaseGuiControl.Sub_00869EA0(var Key: Word; Shift: TShiftState);
begin
  if Assigned(FOnKeyDown) then
    FOnKeyDown(Self, Key, Shift);
end;

procedure TOSWBaseGuiControl.Sub_00869EC8(var Key: Word; Shift: TShiftState);
begin
  if Assigned(FOnKeyUp) then
    FOnKeyUp(Self, Key, Shift);
end;

procedure TOSWBaseGuiControl.Sub_00869EF0(var Key: Char);
begin
  if Assigned(FOnKeyPress) then
    FOnKeyPress(Self, Key);
end;

procedure TOSWBaseGuiControl.Sub_00869F10(var Key: Word; Shift: TShiftState);
begin
  if Assigned(FOnKeyRepeat) then
    FOnKeyRepeat(Self, Key, Shift);
end;

procedure TOSWBaseGuiControl.Sub_00869F38(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer);
begin
  if Assigned(FOnMouseDown) then
    FOnMouseDown(Self, Button, Shift, X, Y);
end;

procedure TOSWBaseGuiControl.Sub_00869F6C(Shift: TShiftState; X, Y: Integer);
begin
  if G0090527C <> nil then
    G0090527C.Sub_00869FBC(Shift, X, Y);
  G0090527C := Self;
  if Assigned(FOnMouseEnter) then
    FOnMouseEnter(Self);
end;

procedure TOSWBaseGuiControl.Sub_00869FBC(Shift: TShiftState; X, Y: Integer);
begin
  G0090527C := nil;
  if Assigned(FOnMouseLeave) then
    FOnMouseLeave(Self);
end;

procedure TOSWBaseGuiControl.Sub_00869FE8(Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(FOnMouseMove) then
    FOnMouseMove(Self, Shift, X, Y);
end;

procedure TOSWBaseGuiControl.Sub_0086A018(Shift: TShiftState; Button: TOSWGuiMouseButton; X, Y: Integer);
begin
  if Assigned(FOnMouseUp) then
    FOnMouseUp(Self, Button, Shift, X, Y);
end;

procedure TOSWBaseGuiControl.Sub_0086A04C(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if G00905280 = nil then
    Exit;
  if not (ceKeyPress in FEvents) then
    Exit;
  G00905280.Sub_00869EA0(Key, Shift);
end;

procedure TOSWBaseGuiControl.Sub_0086A07C(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if G00905280 = nil then
    Exit;
  if not (ceKeyPress in FEvents) then
    Exit;
  G00905280.Sub_00869EC8(Key, Shift);
end;

procedure TOSWBaseGuiControl.Sub_0086A0AC(Sender: TObject; var Key: Char);
begin
  if G00905280 = nil then
    Exit;
  if not (ceKeyPress in FEvents) then
    Exit;
  G00905280.Sub_00869EF0(Key);
end;

procedure TOSWBaseGuiControl.Sub_0086A0D0(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if G00905280 = nil then
    Exit;
  if not (ceKeyPress in FEvents) then
    Exit;
  G00905280.Sub_00869F10(Key, Shift);
end;

procedure TOSWBaseGuiControl.SetVisible(Value: Boolean);
begin
  if Value = FVisible then
    Exit;
  Sub_0086A124(Value);
  inherited SetVisible(Value);
end;

procedure TOSWBaseGuiControl.Sub_0086A124(Value: Boolean);
var
  I: Integer;
begin
  if not Value and (Self = G00905280) then
  begin
    Sub_0086A1AC;
    G00905280 := nil;
  end;
  for I := Sub_004C9D90 - 1 downto 0 do
    if Sub_004C9D70(I) is TOSWBaseGuiControl then
      TOSWBaseGuiControl(Sub_004C9D70(I)).Sub_0086A124(Value);
end;

procedure TOSWBaseGuiControl.Sub_0086A18C;
begin
  if not Assigned(FOnFocusGot) then
    Exit;
  FOnFocusGot(Self);
end;

procedure TOSWBaseGuiControl.Sub_0086A1AC;
begin
  if not Assigned(FOnFocusLost) then
    Exit;
  FOnFocusLost(Self);
end;

function TOSWBaseGuiControl.Sub_0086A1CC: Boolean;
begin
  Result := Self = G00905280;
end;

procedure TOSWBaseGuiControl.Sub_0086A1D8(Value: Boolean);
begin
  if Self = G00905280 then
  begin
    if Value then
      Exit;
    Sub_0086A1AC;
    G00905280 := nil;
    Exit;
  end;
  if G00905280 <> nil then
    G00905280.Sub_0086A1D8(False);
  if not FVisible then
    Exit;
  G00905280 := Self;
  Sub_0086A18C;
end;

procedure TOSWBaseGuiControl.Assign(Source: TPersistent);
var
  S: TOSWBaseGuiControl;
begin
  if not (Source is TOSWBaseGuiControl) then
    Exit;
  inherited Assign(Source);
  S := TOSWBaseGuiControl(Source);
  FEvents := S.FEvents;
  FInherited := S.FGuiName;   { as the native code: the source's gui name becomes the inherited name }
  FHint := S.FHint;
  FHitMask := S.FHitMask;
end;

procedure TOSWBaseGuiControl.Sub_008688B8(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  inherited Sub_008688B8(Stream);
  Stream.Read(FEvents, 1);
end;

procedure TOSWBaseGuiControl.Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean);
var
  L: Integer;
begin
  if Data <> nil then
  begin
    if Reset then
    begin
      FEvents := [];
      FInherited := '';
      FHint := '';
      Sub_00869E3C('');
    end;
    inherited Sub_008689D0(Data, Reset);
    Data.Sub_00898004('Events', cOSWControlEventNames, @FEvents, 1);
    FInherited := Data.Sub_00896BAC('Inherited', FInherited);
    FHint := Data.Sub_00897A90('Hint', FHint, True);
    L := Length(FHint);
    if L > 1 then
      if ((FHint[L - 1] = #13) and (FHint[L] = #10)) or ((FHint[L - 1] = #10) and (FHint[L] = #13)) then
        Delete(FHint, L - 1, 2);
    Sub_00869E3C(Data.Sub_00896BAC('HitMask', Sub_00869E14));
  end;
end;

procedure TOSWBaseGuiControl.Sub_00868D54(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  inherited Sub_00868D54(Stream);
  Stream.Write(FEvents, 1);
end;

procedure TOSWBaseGuiControl.Sub_00868E68(Data: TOSWParserStruct);
begin
  if Data <> nil then
  begin
    inherited Sub_00868E68(Data);
    Data.Sub_00898178('Events', cOSWControlEventNames, FEvents, 1);
    Data.Sub_008971C4('Inherited', FInherited);
    Data.Sub_00897C50('Hint', FHint, True);
    Data.Sub_008971C4('HitMask', Sub_00869E14);
  end;
end;

function TOSWBaseGuiControl.Sub_0086A5B4(X, Y: Integer): Boolean;
begin
  if FHitMask <> nil then
  begin
    Result := FHitMask.Sub_0086D544(Cardinal(X - FScreenRect.Left), Cardinal(Y - FScreenRect.Top));
    Exit;
  end;
  Result := (X >= FScreenRect.Left) and (X < FScreenRect.Right) and (Y >= FScreenRect.Top) and
    (Y < FScreenRect.Bottom);
end;

function TOSWBaseGuiControl.Sub_0086A5FC(X, Y: Integer): TOSWBaseGuiControl;
var
  I: Integer;
begin
  if not FVisible then
  begin
    Result := nil;
    Exit;
  end;
  for I := Sub_004C9D90 - 1 downto 0 do
    if Sub_004C9D70(I) is TOSWBaseGuiControl then
    begin
      Result := TOSWBaseGuiControl(Sub_004C9D70(I)).Sub_0086A5FC(X, Y);
      if Result <> nil then
        Exit;
    end;
  if (ceMouse in FEvents) and Sub_0086A5B4(X, Y) then
    Result := Self
  else
    Result := nil;
end;

function TOSWBaseGuiControl.Sub_0086A67C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
  X, Y: Integer): Boolean;
var
  S: TShiftState;
  I: Integer;
begin
  Result := FVisible;
  if Result then
  begin
    S := Shift - [ssShift, ssAlt, ssCtrl, ssDouble];
    case Button of
      gmbLeft: S := S - [ssLeft];
      gmbRight: S := S - [ssRight];
      gmbMiddle: S := S - [ssMiddle];
    end;
    if (G0090527C <> nil) and (S <> []) then
      Exit;
    for I := Sub_004C9D90 - 1 downto 0 do
      if Sub_004C9D70(I) is TOSWBaseGuiControl then
        if TOSWBaseGuiControl(Sub_004C9D70(I)).Sub_0086A67C(Sender, Button, Shift, X, Y) then
          Exit;
    if Button in FMouseButtons then
    begin
      if Button = gmbLeft then
        Result := FEvents * [ceMouse, ceDrag] <> []
      else
        Result := ceMouse in FEvents;
      if Result and Sub_0086A5B4(X, Y) then
        Result := True
      else
        Result := False;
    end
    else
      Result := False;
    if Result then
    begin
      if (Self <> G00905280) and (G00905280 <> nil) then
        G00905280.Sub_0086A1D8(False);
      if ceFocuseAble in FEvents then
        Sub_0086A1D8(True);
      G009052A8 := (Button = gmbLeft) and (ceDrag in FEvents);
      if G009052A8 then
      begin
        if (G0090527C <> nil) and (Self <> G0090527C) then
          G0090527C.Sub_00869FBC(Shift, X, Y);
        G0090527C := Self;
        G009052A0 := X - FPositionX;
        G009052A4 := Y - FPositionY;
        G009052A8 := True;
      end
      else
      begin
        if Self <> G0090527C then
          Sub_00869F6C(Shift, X, Y);
        Sub_00869F38(Shift, Button, X, Y);
      end;
    end
    else
    begin
      G009052A8 := False;
      if Self = G0090527C then
        Sub_00869FBC(Shift, X, Y);
    end;
  end;
end;

function TOSWBaseGuiControl.Sub_0086A8DC(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean;
var
  S: TShiftState;
  I: Integer;
begin
  Result := FVisible;
  if Result then
  begin
    S := Shift - [ssShift, ssAlt, ssCtrl, ssDouble];
    if (G0090527C <> nil) and (S <> []) then
    begin
      if (ceDrag in G0090527C.FEvents) and G009052A8 then
      begin
        G0090527C.FPositionX := X - G009052A0;
        G0090527C.FPositionY := Y - G009052A4;
      end
      else
        G0090527C.Sub_00869FE8(Shift, X, Y);
      Exit;
    end;
    for I := Sub_004C9D90 - 1 downto 0 do
      if Sub_004C9D70(I) is TOSWBaseGuiControl then
        if TOSWBaseGuiControl(Sub_004C9D70(I)).Sub_0086A8DC(Sender, Shift, X, Y) then
          Exit;
    Result := (ceMouse in FEvents) and Sub_0086A5B4(X, Y);
    if Result then
    begin
      if Self <> G0090527C then
        Sub_00869F6C(Shift, X, Y);
      Sub_00869FE8(Shift, X, Y);
    end
    else if Self = G0090527C then
      Sub_00869FBC(Shift, X, Y);
  end;
end;

procedure TOSWBaseGuiControl.Sub_0086AA58(Shift: TShiftState; X, Y: Integer);
begin
  Sub_00869F6C(Shift, X, Y);
end;

function TOSWBaseGuiControl.Sub_0086AA7C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
  X, Y: Integer): Boolean;
var
  S: TShiftState;
  I: Integer;
begin
  Result := FVisible;
  if Result then
  begin
    S := Shift - [ssShift, ssAlt, ssCtrl, ssDouble];
    case Button of
      gmbLeft: S := S - [ssLeft];
      gmbRight: S := S - [ssRight];
      gmbMiddle: S := S - [ssMiddle];
    end;
    if G0090527C <> nil then
    begin
      if G009052A8 then
        G009052A8 := False
      else if S = [] then
        G0090527C.Sub_0086A018(Shift, Button, X, Y);
      Exit;
    end;
    for I := Sub_004C9D90 - 1 downto 0 do
      if Sub_004C9D70(I) is TOSWBaseGuiControl then
        if TOSWBaseGuiControl(Sub_004C9D70(I)).Sub_0086AA7C(Sender, Button, Shift, X, Y) then
          Exit;
    Result := (ceMouse in FEvents) and Sub_0086A5B4(X, Y);
    if Result then
    begin
      if Self <> G0090527C then
        Sub_00869F6C(Shift, X, Y);
      Sub_0086A018(Shift, Button, X, Y);
    end
    else if Self = G0090527C then
      Sub_00869FBC(Shift, X, Y);
  end;
end;

{ ---- TOSWBaseGuiTextControl ---- }

function TOSWBaseGuiTextControl.Sub_0086AC1C: Byte;
begin
  if FTextHAlign = TOSWHAlign(2) then
    Result := 2
  else if FTextHAlign = TOSWHAlign(1) then
    Result := 1
  else
    Result := 0;
end;

{ 0x86AC38: xor eax, eax; ret }
function TOSWBaseGuiTextControl.Sub_0086AC38: Byte;
begin
  Result := 0;
end;

procedure TOSWBaseGuiTextControl.Sub_0086AC3C(const Text: AnsiString; var W, H: Integer);
var
  FW, FH: Single;
begin
  if FSpaceText <> nil then
  begin
    FSpaceText.Sub_0053F068(Text, FW, FH);
    W := Sub_004A6A5C(FW);
    H := Sub_004A6A5C(FH);
  end
  else if FBitmapFont <> nil then
    TOSWCustomBitmapFont(FBitmapFont).Sub_0053C558(Text, W, H, FFormatted)
  else
  begin
    W := 0;
    H := 0;
  end;
end;

constructor TOSWBaseGuiTextControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTextColor := cGuiWhite;
  FTextBlinkColor := cGuiBlack;
  FFormatted := False;
  FFormatColAtt := cGuiWhite;
  FFormatColInf := cGuiWhite;
  FFormatColExt := cGuiWhite;
  FFormatColWar := cGuiWhite;
end;

procedure TOSWBaseGuiTextControl.Sub_00869254(var rci: TRenderContextInfo);
var
  C: TVector;
  R, Old: TRect;
  Clip: Boolean;
begin
  if (FBitmapFont = nil) and (FSpaceText = nil) then
    Exit;
  Clip := (FLogicWidth > 0) and (FLogicHeight > 0);
  if Clip then
  begin
    R.Left := Sub_004A6A5C(FPosition.X);
    R.Top := Sub_004A6A5C(FPosition.Y);
    R.Right := Sub_004A6A5C(FLogicWidth * FAbsoluteScaleX + R.Left);
    R.Bottom := Sub_004A6A5C(FLogicHeight * FAbsoluteScaleY + R.Top);
    if Sub_00867DC4 > 0 then
    begin
      Sub_00867F14(Old);
      if not IntersectRect(R, R, Old) then
        Exit;
    end;
    Sub_00867DCC(R, FScene, Old);
  end;
  if (gbsBlinkColor in FBlinkState) and (gbsBlinkPhase in FBlinkState) and Sub_0086914C then
    C := FTextBlinkColor
  else
    C := FTextColor;
  if FUseCaptionW then
    Sub_0086B35C(rci, C, 0, 0, FCaptionW, -1, -1, nil)
  else
    Sub_0086B018(rci, C, 0, 0, FCaption, -1, -1, nil);
  if Clip then
    Sub_00867E84(Old, FScene);
end;

procedure TOSWBaseGuiTextControl.Assign(Source: TPersistent);
var
  S: TOSWBaseGuiTextControl;
begin
  if not (Source is TOSWBaseGuiTextControl) then
    Exit;
  inherited Assign(Source);
  S := TOSWBaseGuiTextControl(Source);
  FCaption := S.FCaption;
  FTextVAlign := S.FTextVAlign;
  FTextHAlign := S.FTextHAlign;
  FTextOffsetX := S.FTextOffsetX;
  FTextOffsetY := S.FTextOffsetY;
  FBitmapFont := S.FBitmapFont;
  FSpaceText := S.FSpaceText;
  FTextColor := S.FTextColor;
  FTextBlinkColor := S.FTextBlinkColor;
  FFontName := S.FFontName;
  FFormatted := S.FFormatted;
  FFormatColAtt := S.FFormatColAtt;
  FFormatColInf := S.FFormatColInf;
  FFormatColExt := S.FFormatColExt;
  FFormatColWar := S.FFormatColWar;
end;

procedure TOSWBaseGuiTextControl.Sub_0086B018(var rci: TRenderContextInfo; Color: TVector; X, Y: Single;
  const Text: AnsiString; W, H: Integer; OnChar: TBitmapFontCharEvent);
var
  TW, TH: Integer;
  P: TVector;
begin
  if W < 0 then
    W := FLogicWidth;
  if H < 0 then
    H := FLogicHeight;
  Color[3] := Color[3] * FAbsoluteBlend;
  if FSpaceText <> nil then
  begin
    case Ord(FTextVAlign) of
      0: begin FSpaceText.FAdjust.SetVert(TOSWTextVertAdjust(0)); P[1] := FTextOffsetY + Y; end;
      1: begin FSpaceText.FAdjust.SetVert(TOSWTextVertAdjust(2)); P[1] := (Y - FTextOffsetY) - H; end;
    else
      begin FSpaceText.FAdjust.SetVert(TOSWTextVertAdjust(1)); P[1] := (FTextOffsetY + Y) - H div 2; end;
    end;
    case Ord(FTextHAlign) of
      0: begin FSpaceText.FAdjust.SetHorz(TOSWTextHorzAdjust(0)); P[0] := FTextOffsetX + X; end;
      1: begin FSpaceText.FAdjust.SetHorz(TOSWTextHorzAdjust(2)); P[0] := (X - FTextOffsetX) + W; end;
    else
      begin FSpaceText.FAdjust.SetHorz(TOSWTextHorzAdjust(1)); P[0] := (FTextOffsetX + X) + W div 2; end;
    end;
    P[2] := 0;
    P[3] := 0;
    FSpaceText.FTextColor := Color;
    FSpaceText.Sub_00541270(rci, Text, P);
  end
  else if FBitmapFont <> nil then
  begin
    TOSWCustomBitmapFont(FBitmapFont).Sub_0053C558(Text, TW, TH, FFormatted);
    case Ord(FTextVAlign) of
      0: P[1] := FTextOffsetY + Y;
      1: P[1] := ((Y - FTextOffsetY) - H) + TH;
    else
      P[1] := (FTextOffsetY + Y) - (H - TH) div 2;
    end;
    case Ord(FTextHAlign) of
      0: P[0] := FTextOffsetX + X;
      1: P[0] := (X - FTextOffsetX) + W;
    else
      P[0] := (FTextOffsetX + X) + W div 2;
    end;
    P[2] := 0;
    P[3] := 0;
    if Ord(FTextHAlign) = 2 then
      TOSWCustomBitmapFont(FBitmapFont).Sub_0053D3B8(rci, Text, 2, 0, Color, FFormatted, FFormatColAtt,
        FFormatColInf, FFormatColExt, FFormatColWar, @P, OnChar)
    else if Ord(FTextHAlign) = 1 then
      TOSWCustomBitmapFont(FBitmapFont).Sub_0053D3B8(rci, Text, 1, 0, Color, FFormatted, FFormatColAtt,
        FFormatColInf, FFormatColExt, FFormatColWar, @P, OnChar)
    else
      TOSWCustomBitmapFont(FBitmapFont).Sub_0053D3B8(rci, Text, 0, 0, Color, FFormatted, FFormatColAtt,
        FFormatColInf, FFormatColExt, FFormatColWar, @P, OnChar);
  end;
end;

procedure TOSWBaseGuiTextControl.Sub_0086B35C(var rci: TRenderContextInfo; Color: TVector; X, Y: Single;
  const Text: WideString; W, H: Integer; OnChar: TBitmapFontCharEvent);
var
  TW, TH: Integer;
  P: TVector;
begin
  if W < 0 then
    W := FLogicWidth;
  if H < 0 then
    H := FLogicHeight;
  Color[3] := Color[3] * FAbsoluteBlend;
  if FSpaceText <> nil then
  begin
    case Ord(FTextVAlign) of
      0: begin FSpaceText.FAdjust.SetVert(TOSWTextVertAdjust(0)); P[1] := FTextOffsetY + Y; end;
      1: begin FSpaceText.FAdjust.SetVert(TOSWTextVertAdjust(2)); P[1] := (Y - FTextOffsetY) - H; end;
    else
      begin FSpaceText.FAdjust.SetVert(TOSWTextVertAdjust(1)); P[1] := (FTextOffsetY + Y) - H div 2; end;
    end;
    case Ord(FTextHAlign) of
      0: begin FSpaceText.FAdjust.SetHorz(TOSWTextHorzAdjust(0)); P[0] := FTextOffsetX + X; end;
      1: begin FSpaceText.FAdjust.SetHorz(TOSWTextHorzAdjust(2)); P[0] := (X - FTextOffsetX) + W; end;
    else
      begin FSpaceText.FAdjust.SetHorz(TOSWTextHorzAdjust(1)); P[0] := (FTextOffsetX + X) + W div 2; end;
    end;
    P[2] := 0;
    P[3] := 0;
    FSpaceText.FTextColor := Color;
    FSpaceText.Sub_00541310(rci, Text, P);
  end
  else if FBitmapFont <> nil then
  begin
    TOSWCustomBitmapFont(FBitmapFont).Sub_0053C558(AnsiString(Text), TW, TH, FFormatted);
    case Ord(FTextVAlign) of
      0: P[1] := FTextOffsetY + Y;
      1: P[1] := ((Y - FTextOffsetY) - H) + TH;
    else
      P[1] := (FTextOffsetY + Y) - (H - TH) div 2;
    end;
    case Ord(FTextHAlign) of
      0: P[0] := FTextOffsetX + X;
      1: P[0] := (X - FTextOffsetX) + W;
    else
      P[0] := (FTextOffsetX + X) + W div 2;
    end;
    P[2] := 0;
    P[3] := 0;
    if Ord(FTextHAlign) = 2 then
      TOSWCustomBitmapFont(FBitmapFont).Sub_0053D3B8(rci, AnsiString(Text), 2, 0, Color, FFormatted,
        FFormatColAtt, FFormatColInf, FFormatColExt, FFormatColWar, @P, OnChar)
    else if Ord(FTextHAlign) = 1 then
      TOSWCustomBitmapFont(FBitmapFont).Sub_0053D3B8(rci, AnsiString(Text), 1, 0, Color, FFormatted,
        FFormatColAtt, FFormatColInf, FFormatColExt, FFormatColWar, @P, OnChar)
    else
      TOSWCustomBitmapFont(FBitmapFont).Sub_0053D3B8(rci, AnsiString(Text), 0, 0, Color, FFormatted,
        FFormatColAtt, FFormatColInf, FFormatColExt, FFormatColWar, @P, OnChar);
  end;
end;

procedure TOSWBaseGuiTextControl.Sub_008688B8(Stream: TStream);
var
  L: Integer;
begin
  if Stream <> nil then
  begin
    inherited Sub_008688B8(Stream);
    Stream.Read(L, 4);
    SetLength(FCaption, L);
    UniqueString(FCaption);
    Stream.Read(Pointer(FCaption)^, L);
    Stream.Read(FTextVAlign, 1);
    Stream.Read(FTextHAlign, 1);
    Stream.Read(FTextOffsetX, 4);
    Stream.Read(FTextOffsetY, 4);
    Stream.Read(FTextColor, 16);
    Stream.Read(FTextBlinkColor, 16);
    Stream.Read(FFormatted, 1);
    Stream.Read(FFormatColAtt, 16);
    Stream.Read(FFormatColInf, 16);
    Stream.Read(FFormatColExt, 16);
    Stream.Read(FFormatColWar, 16);
  end;
end;

procedure TOSWBaseGuiTextControl.Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean);
begin
  if Data <> nil then
  begin
    if Reset then
    begin
      FTextVAlign := TOSWVAlign(0);
      FTextHAlign := TOSWHAlign(0);
      FTextOffsetX := 0;
      FTextOffsetY := 0;
      FCaption := '';
      FTextColor := cGuiWhite;
      FTextBlinkColor := cGuiBlack;
    end;
    inherited Sub_008689D0(Data, Reset);
    FTextHAlign := TOSWHAlign(Sub_00895358(cOSWHAlignNames, Data.Sub_00896BAC('TextHAlign', ''), Ord(FTextHAlign)));
    FTextVAlign := TOSWVAlign(Sub_00895358(cOSWVAlignNames, Data.Sub_00896BAC('TextVAlign', ''), Ord(FTextVAlign)));
    FTextOffsetX := Data.Sub_00896A8C('TextOffsetX', FTextOffsetX);
    FTextOffsetY := Data.Sub_00896A8C('TextOffsetY', FTextOffsetY);
    FCaption := Data.Sub_00896BAC('Caption', FCaption);
    FTextColor := Data.Sub_008968D4('TextColor', FTextColor, 4);
    FTextBlinkColor := Data.Sub_008968D4('TextBlinkColor', FTextBlinkColor, 4);
    FFontName := Data.Sub_00896BAC('FontName', FFontName);
    FFormatted := Data.Sub_008967B4('Formatted', FFormatted);
    FFormatColAtt := Data.Sub_008968D4('FormatColAtt', FFormatColAtt, 4);
    FFormatColInf := Data.Sub_008968D4('FormatColInf', FFormatColInf, 4);
    FFormatColExt := Data.Sub_008968D4('FormatColExt', FFormatColExt, 4);
    FFormatColWar := Data.Sub_008968D4('FormatColWar', FFormatColWar, 4);
  end;
end;

procedure TOSWBaseGuiTextControl.Sub_00868D54(Stream: TStream);
var
  L: Integer;
begin
  if Stream <> nil then
  begin
    inherited Sub_00868D54(Stream);
    L := Length(FCaption);
    Stream.Write(L, 4);
    Stream.Write(Pointer(FCaption)^, L);
    Stream.Write(FTextVAlign, 1);
    Stream.Write(FTextHAlign, 1);
    Stream.Write(FTextOffsetX, 4);
    Stream.Write(FTextOffsetY, 4);
    Stream.Write(FTextColor, 16);
    Stream.Write(FTextBlinkColor, 16);
    Stream.Write(FFormatted, 1);
    Stream.Write(FFormatColAtt, 16);
    Stream.Write(FFormatColInf, 16);
    Stream.Write(FFormatColExt, 16);
    Stream.Write(FFormatColWar, 16);
  end;
end;

procedure TOSWBaseGuiTextControl.Sub_00868E68(Data: TOSWParserStruct);
begin
  if Data <> nil then
  begin
    inherited Sub_00868E68(Data);
    Data.Sub_008971C4('TextVAlign', cOSWVAlignNames[Ord(FTextVAlign)]);
    Data.Sub_008971C4('TextHAlign', cOSWHAlignNames[Ord(FTextHAlign)]);
    Data.Sub_008970B0('TextOffsetX', FTextOffsetX);
    Data.Sub_008970B0('TextOffsetY', FTextOffsetY);
    Data.Sub_008971C4('Caption', FCaption);
    Data.Sub_00896F1C('TextColor', FTextColor, 4);
    Data.Sub_00896F1C('TextBlinkColor', FTextBlinkColor, 4);
    Data.Sub_008971C4('FontName', FFontName);
    Data.Sub_00896E90('Formatted', FFormatted);
    Data.Sub_00896F1C('FormatColAtt', FFormatColAtt, 4);
    Data.Sub_00896F1C('FormatColInf', FFormatColInf, 4);
    Data.Sub_00896F1C('FormatColExt', FFormatColExt, 4);
    Data.Sub_00896F1C('FormatColWar', FFormatColWar, 4);
  end;
end;

procedure TOSWBaseGuiTextControl.Sub_0086BF38(Value: TOSWUpdateAbleComponent);
begin
  FBitmapFont := Value;
end;

procedure TOSWBaseGuiTextControl.Sub_0086BF40(Value: TOSWSpaceText);
begin
  FSpaceText := Value;
end;

procedure TOSWBaseGuiTextControl.Sub_0086BF48(const Value: AnsiString);
begin
  FCaption := Value;
  FUseCaptionW := False;
end;

procedure TOSWBaseGuiTextControl.Sub_0086BF68(const Value: WideString);
begin
  FCaptionW := Value;
  FUseCaptionW := True;
end;

{ ---- TOSWDummyGuiControl ---- }

procedure TOSWDummyGuiControl.Sub_008691C0(var rci: TRenderContextInfo);
begin
end;

{ ---- TOSWImageGuiControl ---- }

constructor TOSWImageGuiControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMaterial := TOSWMaterial.Create(nil);
  FMaterial.RegUserEnabled := False;
  FMaterial.NotifyTexEnabled := False;
  FFadeOptions := [];
  FFadeAutoDestroy := False;
  FFadeTime := 0;
  FFadeFreezeTime := 0;
  FFadeCount := 1;
  FOnFadeInEnd := nil;
  FOnFadeOutEnd := nil;
  FOnFreezeEnd := nil;
  FFadeStarted := False;
  FTileScaleX := 1;
  FTileScaleY := 1;
  FTileOffsetX := 0;
  FTileOffsetY := 0;
  FMatOffsetX := 0;
  FMatOffsetY := 0;
end;

destructor TOSWImageGuiControl.Destroy;
begin
  FMaterial.Free;
  inherited Destroy;
end;

procedure TOSWImageGuiControl.Assign(Source: TPersistent);
var
  S: TOSWImageGuiControl;
begin
  if Source is TOSWImageGuiControl then
  begin
    S := TOSWImageGuiControl(Source);
    FTileScaleX := S.FTileScaleX;
    FTileScaleY := S.FTileScaleY;
    FTileOffsetX := S.FTileOffsetX;
    FTileOffsetY := S.FTileOffsetY;
    FMatOffsetX := S.FMatOffsetX;
    FMatOffsetY := S.FMatOffsetY;
    Sub_0086C8B8(S.Sub_0086C89C);
    inherited Assign(Source);
  end
  else
    inherited Assign(Source);
end;

procedure TOSWImageGuiControl.Sub_008688B8(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited Sub_008688B8(Stream);
    Stream.Read(FFadeOptions, 1);
    Stream.Read(FFadeAutoDestroy, 1);
    Stream.Read(FFadeTime, 4);
    Stream.Read(FFadeFreezeTime, 4);
    Stream.Read(FTileScaleX, 4);
    Stream.Read(FTileScaleY, 4);
    Stream.Read(FTileOffsetX, 4);
    Stream.Read(FTileOffsetY, 4);
    Stream.Read(FMatOffsetX, 4);
    Stream.Read(FMatOffsetY, 4);
  end;
end;

procedure TOSWImageGuiControl.Sub_008689D0(Data: TOSWParserStruct; Reset: Boolean);
begin
  if Data <> nil then
  begin
    if Reset then
    begin
      FFadeOptions := [];
      FFadeAutoDestroy := False;
      FFadeTime := 0;
      FFadeFreezeTime := 0;
      FTileScaleX := 1;
      FTileScaleY := 1;
      FTileOffsetX := 0;
      FTileOffsetY := 0;
      FMatOffsetX := 0;
      FMatOffsetY := 0;
      Sub_0086C8B8('');
    end;
    inherited Sub_008689D0(Data, Reset);
    Data.Sub_00898004('FadeOptions', cOSWFadeOptionNames, @FFadeOptions, 1);
    FFadeAutoDestroy := Data.Sub_008967B4('FadeAutoDestroy', FFadeAutoDestroy);
    FFadeTime := Data.Sub_00896B1C('FadeTime', FFadeTime);
    FFadeFreezeTime := Data.Sub_00896B1C('FadeFreezeTime', FFadeFreezeTime);
    FTileScaleX := Data.Sub_00896B1C('TileScaleX', FTileScaleX);
    FTileScaleY := Data.Sub_00896B1C('TileScaleY', FTileScaleY);
    FTileOffsetX := Data.Sub_00896A8C('TileOffsetX', FTileOffsetX);
    FTileOffsetY := Data.Sub_00896A8C('TileOffsetY', FTileOffsetY);
    FMatOffsetX := Data.Sub_00896A8C('MatOffsetX', FMatOffsetX);
    FMatOffsetY := Data.Sub_00896A8C('MatOffsetY', FMatOffsetY);
    Sub_0086C8B8(Data.Sub_00896BAC('MaterialName', Sub_0086C89C));
  end;
end;

procedure TOSWImageGuiControl.Sub_00868D54(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited Sub_00868D54(Stream);
    Stream.Write(FFadeOptions, 1);
    Stream.Write(FFadeAutoDestroy, 1);
    Stream.Write(FFadeTime, 4);
    Stream.Write(FFadeFreezeTime, 4);
    Stream.Write(FTileScaleX, 4);
    Stream.Write(FTileScaleY, 4);
    Stream.Write(FTileOffsetX, 4);
    Stream.Write(FTileOffsetY, 4);
    Stream.Write(FMatOffsetX, 4);
    Stream.Write(FMatOffsetY, 4);
  end;
end;

procedure TOSWImageGuiControl.Sub_00868E68(Data: TOSWParserStruct);
begin
  if Data <> nil then
  begin
    inherited Sub_00868E68(Data);
    Data.Sub_00898178('FadeOptions', cOSWFadeOptionNames, FFadeOptions, 1);
    Data.Sub_00896E90('FadeAutoDestroy', FFadeAutoDestroy);
    Data.Sub_0089713C('FadeTime', FFadeTime);
    Data.Sub_0089713C('FadeFreezeTime', FFadeFreezeTime);
    Data.Sub_0089713C('TileScaleX', FTileScaleX);
    Data.Sub_0089713C('TileScaleY', FTileScaleY);
    Data.Sub_008970B0('TileOffsetX', FTileOffsetX);
    Data.Sub_008970B0('TileOffsetY', FTileOffsetY);
    Data.Sub_008970B0('MatOffsetX', FMatOffsetX);
    Data.Sub_008970B0('MatOffsetY', FMatOffsetY);
    Data.Sub_008971C4('MaterialName', Sub_0086C89C);
  end;
end;

procedure TOSWImageGuiControl.Sub_00869ACC;
var
  L: TOSWLibMaterial;
begin
  L := FMaterial.LibMaterial;
  if (L <> nil) and not L.Material.Texture.FDisabled then
    FMaterial.LibMaterial.Material.Texture.Sub_004ED14C;
  inherited Sub_00869ACC;
end;

procedure TOSWImageGuiControl.Sub_0086C830(Value: TOSWMaterialLibrary);
begin
  FMaterial.MaterialLibrary := Value;
end;

procedure TOSWImageGuiControl.Sub_0086C83C;
begin
  if not Assigned(FOnFreezeEnd) then
    Exit;
  FOnFreezeEnd(Self);
end;

procedure TOSWImageGuiControl.Sub_0086C85C;
begin
  if not Assigned(FOnFadeInEnd) then
    Exit;
  FOnFadeInEnd(Self);
end;

procedure TOSWImageGuiControl.Sub_0086C87C;
begin
  if not Assigned(FOnFadeOutEnd) then
    Exit;
  FOnFadeOutEnd(Self);
end;

function TOSWImageGuiControl.Sub_0086C89C: String;
begin
  Result := FMaterial.LibMaterialName;
end;

procedure TOSWImageGuiControl.Sub_0086C8B8(const Value: String);
begin
  FMaterial.LibMaterialName := Value;
end;

function TOSWImageGuiControl.Sub_0086C8C4: TOSWMaterialLibrary;
begin
  Result := FMaterial.MaterialLibrary;
end;

procedure TOSWImageGuiControl.Sub_0086C8D0(Value: TOSWLibMaterial);
begin
  FMaterial.LibMaterial := Value;
end;

procedure TOSWImageGuiControl.Sub_00890850(const progressTime: TProgressTimes);
begin
  inherited Sub_00890850(progressTime);
  if (OC3RenderTrace <> nil) and FFadeStarted and (OC3RenderTrace.Count < 20000) then
    OC3RenderTrace.Add(Format('fade %p phase=%d alpha=%.3f time=%.3f freeze=%.3f dt=%.4f options=%d visible=%d',
      [Pointer(Self), Ord(FFadePhase), FFadeAlpha, FFadeTime, FFadeFreezeTime, progressTime.deltaTime,
       Byte(FFadeOptions), Ord(FVisible)]));
  if FFadeStarted then
  begin
    case FFadePhase of
      foIn:
        if FFadeTime > 0 then
        begin
          FFadeAlpha := progressTime.deltaTime / FFadeTime + FFadeAlpha;
          if FFadeAlpha >= 1 then
            Sub_0086D388;
        end
        else
          Sub_0086D388;
      foFreeze:
        if FFadeFreezeTime > 0 then
        begin
          FFadeAlpha := FFadeAlpha + progressTime.deltaTime;
          if FFadeAlpha >= FFadeFreezeTime then
            Sub_0086D388;
        end
        else
          Sub_0086D388;
      foOut:
        if FFadeTime > 0 then
        begin
          FFadeAlpha := FFadeAlpha - progressTime.deltaTime / FFadeTime;
          if FFadeAlpha <= 0 then
            Sub_0086D388;
        end
        else
          Sub_0086D388;
    end;
    if not FFadeStarted and FFadeAutoDestroy then
      Free;
  end;
end;

procedure TOSWImageGuiControl.Sub_0086CA14(var rci: TRenderContextInfo; LibMaterial: TOSWLibMaterial;
  Rc: TVector; X, Y, W, H: Single);
var
  C: TVector;
  Fading: Boolean;
begin
  LibMaterial.Sub_004F00DC(rci);
  Fading := FFadeStarted and (FFadePhase <> foFreeze);
  if Fading or (1 - cGuiEpsilon > FAbsoluteBlend) then
  begin
    TOSWStateCache(rci.GLStates).Sub_0088F0F0(2);
    TOSWStateCache(rci.GLStates).Sub_0088F0F0(0);
    TOSWStateCache(rci.GLStates).Sub_0088FB78(6, 7);
    TOSWStateCache(rci.GLStates).Sub_0088FC8C($408, $1602);
    if FUseColor then
      C := FColor
    else
      C := LibMaterial.Material.FrontProperties.Diffuse.Color;
    if Fading then
      FAbsoluteBlend := FAbsoluteBlend * FFadeAlpha;
    C[3] := C[3] * FAbsoluteBlend;
    glColor4fv(@C);
  end
  else if FUseColor then
  begin
    TOSWStateCache(rci.GLStates).Sub_0088FC8C($408, $1602);
    glColor4fv(@FColor);
  end;
  glBegin(7);
  glTexCoord2f(0, 0);
  glVertex2f(X, Y);
  glTexCoord2f(0, -1);
  glVertex2f(X, Y - H);
  glTexCoord2f(1, -1);
  glVertex2f(X + W, Y - H);
  glTexCoord2f(1, 0);
  glVertex2f(X + W, Y);
  glEnd;
  LibMaterial.Sub_004F025C(rci);
end;

procedure TOSWImageGuiControl.Sub_00869258(var rci: TRenderContextInfo);
begin
  glMatrixMode($1701);
  glLoadIdentity;
  glOrtho(0, rci.viewPortSize.cx, 0, rci.viewPortSize.cy, -1, 1);
  glMatrixMode($1700);
  glLoadIdentity;
  FMaterial.Sub_004EF810(rci);
  TOSWStateCache(rci.GLStates).Sub_0088F0F0(3);
  TOSWStateCache(rci.GLStates).Sub_0088F0F0(2);
  TOSWStateCache(rci.GLStates).Sub_0088F0F0(0);
  TOSWStateCache(rci.GLStates).Sub_0088FB78(6, 7);
  TOSWStateCache(rci.GLStates).Sub_0088FC8C($408, $1602);
  glBegin(7);
end;

procedure TOSWImageGuiControl.Sub_0086925C(var rci: TRenderContextInfo);
var
  C: TVector;
  Fading: Boolean;
  X, Y: Single;
begin
  if FUseColor then
    C := FColor
  else if FMaterial.LibMaterial <> nil then
    C := FMaterial.LibMaterial.Material.FrontProperties.Diffuse.Color
  else
    C := FMaterial.FrontProperties.Diffuse.Color;
  Fading := FFadeStarted and (FFadePhase <> foFreeze);
  if Fading or (1 - cGuiEpsilon > FAbsoluteBlend) then
  begin
    if Fading then
      FAbsoluteBlend := FAbsoluteBlend * FFadeAlpha;
    C[3] := C[3] * FAbsoluteBlend;
  end;
  X := FPosition.X;
  Y := rci.viewPortSize.cy - FPosition.Y;
  glColor4fv(@C);
  glTexCoord2f(FTileOffsetX, FTileOffsetY);
  glVertex2f(FMatOffsetX * FAbsoluteScaleX + X, Y - FMatOffsetY * FAbsoluteScaleY);
  glColor4fv(@C);
  glTexCoord2f(FTileOffsetX, FTileOffsetY - FTileScaleY);
  glVertex2f(FMatOffsetX * FAbsoluteScaleX + X, Y - (FHeight + FMatOffsetY) * FAbsoluteScaleY);
  glColor4fv(@C);
  glTexCoord2f(FTileOffsetX + FTileScaleX, FTileOffsetY - FTileScaleY);
  glVertex2f((FMatOffsetX + FWidth) * FAbsoluteScaleX + X, Y - (FHeight + FMatOffsetY) * FAbsoluteScaleY);
  glColor4fv(@C);
  glTexCoord2f(FTileOffsetX + FTileScaleX, FTileOffsetY);
  glVertex2f((FWidth + FMatOffsetX) * FAbsoluteScaleX + X, Y - FMatOffsetY * FAbsoluteScaleY);
end;

procedure TOSWImageGuiControl.Sub_00869260(var rci: TRenderContextInfo);
begin
  glEnd;
  FMaterial.Sub_004EFAFC(rci);
  TOSWStateCache(rci.GLStates).Sub_0088F148(3);
  TOSWStateCache(rci.GLStates).Sub_0088F148(2);
  TOSWStateCache(rci.GLStates).Sub_0088F148(0);
  TOSWStateCache(rci.GLStates).Sub_0088F7BC;
end;

procedure TOSWImageGuiControl.Sub_0086CF5C(var rci: TRenderContextInfo);
var
  C: TVector;
  Fading: Boolean;
begin
  FMaterial.Sub_004EF810(rci);
  Fading := FFadeStarted and (FFadePhase <> foFreeze);
  if Fading or (1 - cGuiEpsilon > FAbsoluteBlend) then
  begin
    TOSWStateCache(rci.GLStates).Sub_0088F0F0(2);
    TOSWStateCache(rci.GLStates).Sub_0088F0F0(0);
    TOSWStateCache(rci.GLStates).Sub_0088FB78(6, 7);
    TOSWStateCache(rci.GLStates).Sub_0088FC8C($408, $1602);
    if FUseColor then
      C := FColor
    else if FMaterial.LibMaterial <> nil then
      C := FMaterial.LibMaterial.Material.FrontProperties.Diffuse.Color
    else
      C := FMaterial.FrontProperties.Diffuse.Color;
    if Fading then
      FAbsoluteBlend := FAbsoluteBlend * FFadeAlpha;
    C[3] := C[3] * FAbsoluteBlend;
    glColor4fv(@C);
  end
  else if FUseColor then
  begin
    TOSWStateCache(rci.GLStates).Sub_0088FC8C($408, $1602);
    glColor4fv(@FColor);
  end;
  glBegin(7);
  glTexCoord2f(FTileOffsetX, FTileOffsetY);
  glVertex2f(FMatOffsetX, -FMatOffsetY);
  glTexCoord2f(FTileOffsetX, FTileOffsetY - FTileScaleY);
  glVertex2f(FMatOffsetX, -(FHeight + FMatOffsetY));
  glTexCoord2f(FTileOffsetX + FTileScaleX, FTileOffsetY - FTileScaleY);
  glVertex2f(FMatOffsetX + FWidth, -(FHeight + FMatOffsetY));
  glTexCoord2f(FTileOffsetX + FTileScaleX, FTileOffsetY);
  glVertex2f(FWidth + FMatOffsetX, -FMatOffsetY);
  glEnd;
  FMaterial.Sub_004EFAFC(rci);
end;

procedure TOSWImageGuiControl.Sub_00869254(var rci: TRenderContextInfo);
var
  C: TVector;
begin
  if G009052AC.FDirty then
    G009052AC.Sub_005416EC(LongInt(PtrInt(FMaterial.LibMaterial)), Self)   // PORT: 32-bit key (pointer value)
  else
    Sub_0086CF5C(rci);
  if ((FBitmapFont <> nil) or (FSpaceText <> nil)) and ((FCaption <> '') or (FCaptionW <> '')) then
  begin
    if (gbsBlinkColor in FBlinkState) and (gbsBlinkPhase in FBlinkState) and Sub_0086914C then
      C := FTextBlinkColor
    else
      C := FTextColor;
    if FUseCaptionW then
      Sub_0086B35C(rci, C, 0, 0, FCaptionW, -1, -1, nil)
    else
      Sub_0086B018(rci, C, 0, 0, FCaption, -1, -1, nil);
  end;
end;

procedure TOSWImageGuiControl.Sub_0086D31C(Value: Boolean);
begin
  if Value = FFadeStarted then
    Exit;
  FFadeStarted := Value;
  if FFadeStarted then
  begin
    if foIn in FFadeOptions then
    begin
      FFadeAlpha := 0;
      FFadePhase := foIn;
    end
    else if foFreeze in FFadeOptions then
    begin
      FFadeAlpha := 0;
      FFadePhase := foFreeze;
    end
    else if foOut in FFadeOptions then
    begin
      FFadeAlpha := 1;
      FFadePhase := foOut;
    end
    else
      FFadeStarted := False;
  end;
end;

procedure TOSWImageGuiControl.Sub_0086D388;
begin
  if not FFadeStarted then
    Exit;
  case FFadePhase of
    foIn:
      begin
        Sub_0086C85C;
        if not FFadeStarted then
          Exit;
        if foFreeze in FFadeOptions then
        begin
          FFadeAlpha := 0;
          FFadePhase := foFreeze;
        end
        else if foOut in FFadeOptions then
        begin
          FFadeAlpha := 1;
          FFadePhase := foOut;
        end
        else
          FFadeStarted := False;
      end;
    foFreeze:
      begin
        Sub_0086C83C;
        if not FFadeStarted then
          Exit;
        if foOut in FFadeOptions then
        begin
          FFadeAlpha := 1;
          FFadePhase := foOut;
        end
        else
          FFadeStarted := False;
      end;
    foOut:
      begin
        Sub_0086C87C;
        if not FFadeStarted then
          Exit;
        if FFadeCount > 0 then
        begin
          Dec(FFadeCount);
          FFadeStarted := FFadeCount > 0;
        end;
        if FFadeStarted then
        begin
          if foIn in FFadeOptions then
          begin
            FFadeAlpha := 0;
            FFadePhase := foIn;
            Exit;
          end
          else if foFreeze in FFadeOptions then
          begin
            FFadeAlpha := 0;
            FFadePhase := foFreeze;
            Exit;
          end
          else
            FFadeStarted := False;
        end;
        FFadeCount := 1;
      end;
  end;
end;

initialization
  G0090527C := nil;
  G00905280 := nil;
  G00905288 := 0;
  G0090528C := Rect(0, 0, 0, 0);
  G0090529C := False;
  G00905278 := TStringList.Create;
  G00905278.CaseSensitive := False;
  G00905278.Sorted := True;
  G009052AC := TOSWInstancePoolCollection.Create;
  Sub_00867F3C(TOSWDummyGuiControl);
  Sub_00867F3C(TOSWBaseGuiControl);
  Sub_00867F3C(TOSWBaseGuiTextControl);
  Sub_00867F3C(TOSWImageGuiControl);

finalization
  Sub_00867D48;
  G009052AC.Free;
  if G00905274 <> nil then
    G00905274.Free;

end.

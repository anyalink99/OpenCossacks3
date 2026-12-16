unit OSWGui;

interface

uses OSWCrossPlatform, Classes, Controls, Types, OSWScene, OSWGeometry, OSWBitmapFont, OSWSpaceText, OSWWindowsFont, OSWMisc, OSWTexture, OSWState, OSWSerializer, OSWVectorTypes;

type
  TOSWGuiEvent = (geNone, geMouseDown, geMouseUp, geClick, geMouseEnter, geMouseLeave, geMouseWheel,
    geKeyDown, geKeyUp, geKeyRepeat, geSelect, geScroll); // @size $01
  TOSWHAlign = (halLeft, halRight, halMiddle, halRightWidth, halParentLeft, halParentRight, halParentMiddle, halParentRightWidth); // @size $01
  TOSWVAlign = (valTop, valBottom, valMiddle, valBottomHeight, valParentTop, valParentBottom, valParentMiddle, valParentBottomHeight); // @size $01
  TOSWGuiControlEvent = (ceMouse, ceKeyboard, ceFocuseAble, ceDrag); // @size $01
  TOSWGuiControlEvents = set of TOSWGuiControlEvent; // @size $01
  TOSWGuiAllowMouseButtons = set of TMouseButton; // @size $01
  TOSWFadeOption = (foIn, foOut, foFreeze); // @size $01
  TOSWFadeOptions = set of TOSWFadeOption; // @size $01
  TOSWGuiBlinkMode = (gbmVisible, gbmText, gbmBlinkOn); // @size $01
  TOSWGuiBlinkModes = set of TOSWGuiBlinkMode; // @size $01
  TOSWGuiHitMask = class(TObject) // @size $14
  public
    Width: Integer; // @offset $04
    Height: Integer; // @offset $08
    Pixels: array of array of Boolean; // @offset $0C
    Name: AnsiString; // @offset $10
    constructor Create; virtual; // @addr $86D4D4 @slot $00
    destructor Destroy; override; // @addr $86D510
    function IsHit(X, Y: Integer): Boolean; // @addr $86D544
    procedure LoadMaskFromFile(const FileName: AnsiString); // @addr $86D598
  end;

  TOSWBaseGui = class(TOSWBaseSceneObject) // @size $114
  public
    FWidth: Integer; // @offset $A0
    FHeight: Integer; // @offset $A4
    FLogicWidth: Integer; // @offset $A8
    FLogicHeight: Integer; // @offset $AC
    FCursorByIndex: Integer; // @offset $B0
    FVerticalAlignment: TOSWVAlign; // @offset $B4
    FHorizontalAlignment: TOSWHAlign; // @offset $B5
    FPositionX: Integer; // @offset $B8
    FPositionY: Integer; // @offset $BC
    FRotation: Single; // @offset $C0
    FNoZWrite: Boolean; // @offset $C4
    FAllowScroll: Boolean; // @offset $C5
    FRenderDisabled: Boolean; // @offset $C6
    FBlinkRemaining: Single; // @offset $C8
    FBlinkCount: Integer; // @offset $CC
    FBlinkInterval: Single; // @offset $D0
    FBlinkOptions: TOSWGuiBlinkModes; // @offset $D4
    FEffectiveBlend: Single; // @offset $D8
    FUserBlend: Single; // @offset $DC
    FUseUserColor: Boolean; // @offset $E0
    FUserColor: TVector4f; // @offset $E4
    FScreenScaleX: Single; // @offset $F4
    FScreenScaleY: Single; // @offset $F8
    FStringTag: AnsiString; // @offset $FC
    FInstanced: Boolean; // @offset $100
    FAbsScaled: Boolean; // @offset $101
    FRenderBounds: TRect; // @offset $102
    procedure SetLogicWidth(Value: Integer); virtual; // @addr $8687C0 @slot $B0
    procedure SetLogicHeight(Value: Integer); virtual; // @addr $8687C8 @slot $B4
    constructor Create(AOwner: TComponent); override; // @addr $868038 @slot $2C
    destructor Destroy; override; // @addr $868104
    procedure Assign(Source: TPersistent); override; // @addr $8687D0 @slot $08
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $869674 @slot $30
    procedure DoSelfInternalRender(var RCI: TRenderContextInfo); virtual; // @addr $8691C0 @slot $B8
    procedure BeginInstance(var RCI: TRenderContextInfo); virtual; // @addr $869258 @slot $BC
    procedure DoInstance(var RCI: TRenderContextInfo); virtual; // @addr $86925C @slot $C0
    procedure EndInstance(var RCI: TRenderContextInfo); virtual; // @addr $869260 @slot $C4
    procedure InternalRender(var RCI: TRenderContextInfo); virtual; // @addr $869254 @slot $C8
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    function GetLogicRect: TRect; // @unbound
    procedure LoadFromBinStream(Stream: TStream); virtual; // @addr $8688B8 @slot $CC
    procedure SaveToBinStream(Stream: TStream); virtual; // @addr $868D54 @slot $D0
    procedure LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean); virtual; // @addr $8689D0 @slot $D4
    procedure SaveToStruct(Parser: TOSWParserStruct); virtual; // @addr $868E68 @slot $D8
    function ChildHAlign(Alignment: TOSWHAlign; Scroll: Boolean): Integer; virtual; // @addr $868580 @slot $DC
    function ChildVAlign(Alignment: TOSWVAlign; Scroll: Boolean): Integer; virtual; // @addr $868674 @slot $E0
    procedure PrepareLoad; virtual; // @addr $869ACC @slot $E4
    procedure DoLastAlphaScale; // @addr $869264
    procedure InvalidateParentPositions; // @addr $8699DC
    function AlignX: Integer; // @addr $868138
    function AlignY: Integer; // @addr $86835C
    function IsOwner(Ancestor: TOSWBaseGui): Boolean; // @addr $869704
    procedure CalcBoundingBox(var Bounds: TRect); // @addr $86973C
    procedure CalcBoundingLogicBox(var Bounds: TRect); // @addr $869804
    procedure InvalidateChildrenPositions; // @addr $8698CC
    procedure SetBlinkMode(Mode: TOSWGuiBlinkMode); // @addr $868768
    function GetBlinkModes: TOSWGuiBlinkMode; // @addr $8687A4
    procedure SetBlinkInterval(Value: Single); // @addr $8690C8
    procedure SetBlinksCount(Value: Integer); // @addr $86911C
    function GetIsBlinked: Boolean; // @addr $86914C
    procedure SetUserBlend(aalpha: Single); // @addr $869174
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $869330 @slot $98
    property LogicWidth: Integer read FLogicWidth write SetLogicWidth;
  end;

  TOSWBaseGuiControl = class(TOSWBaseGui) // @size $188
  public
    FOnMouseDown: TMouseEvent; // @offset $118
    FOnPointerMove: TMouseMoveEvent; // @offset $120
    FOnMouseUp: TMouseEvent; // @offset $128
    FOnMouseEnter: TNotifyEvent; // @offset $130
    FOnMouseLeave: TNotifyEvent; // @offset $138
    FOnKeyDown: TKeyEvent; // @offset $140
    FOnKeyUp: TKeyEvent; // @offset $148
    FOnKeyPress: TKeyPressEvent; // @offset $150
    FOnKeyRepeat: TKeyEvent; // @offset $158
    FOnFocusLost: TNotifyEvent; // @offset $160
    FOnFocusGained: TNotifyEvent; // @offset $168
    FInputOptions: TOSWGuiControlEvents; // @offset $170
    FSupportedMouseButtons: TOSWGuiAllowMouseButtons; // @offset $171
    FName: AnsiString; // @offset $174
    FInheritedLayout: AnsiString; // @offset $178
    FHint: AnsiString; // @offset $17C
    FScriptStateIndex: Integer; // @offset $180
    FHitMask: TOSWGuiHitMask; // @offset $184
    function GetHitMaskName: AnsiString; // @addr $869E14
    procedure SetHitMaskName(const Name: AnsiString); // @addr $869E3C
    procedure SetVisible(Value: Boolean); override; // @addr $86A100 @slot $38
    procedure InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); virtual; // @addr $869F38 @slot $E8
    procedure InternalMouseUp(Shift: TShiftState; Button: TMouseButton; X, Y: Integer); virtual; // @addr $86A018 @slot $EC
    procedure InternalMouseMove(Shift: TShiftState; X, Y: Integer); virtual; // @addr $869FE8 @slot $F0
    procedure InternalMouseEnter(Shift: TShiftState; X, Y: Integer); virtual; // @addr $869F6C @slot $F4
    procedure InternalMouseLeave(Shift: TShiftState; X, Y: Integer); virtual; // @addr $869FBC @slot $F8
    procedure InternalKeyPress(var Key: Char); virtual; // @addr $869EF0 @slot $FC
    procedure InternalKeyDown(var Key: Word; Shift: TShiftState); virtual; // @addr $869EA0 @slot $100
    procedure InternalKeyRepeat(var Key: Word; Shift: TShiftState); virtual; // @addr $869EC8 @slot $104
    procedure InternalKeyUp(var Key: Word; Shift: TShiftState); virtual; // @addr $869F10 @slot $108
    procedure NotifyVisible(Value: Boolean); virtual; // @addr $86A124 @slot $10C
    procedure InternalFocusEnter; virtual; // @addr $86A18C @slot $110
    procedure InternalFocusExit; virtual; // @addr $86A1AC @slot $114
    procedure InternalHookEvent(Control: TOSWBaseGuiControl; EventCode: TOSWGuiEvent); virtual; // @addr $869E9C @slot $118
    function MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean; virtual; // @addr $86A67C @slot $11C
    function MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer): Boolean; virtual; // @addr $86AA7C @slot $120
    function MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean; virtual; // @addr $86A8DC @slot $124
    procedure KeyPress(Sender: TObject; var Key: Char); virtual; // @addr $86A0AC @slot $128
    procedure KeyRepeat(Sender: TObject; var Key: Word; Shift: TShiftState); virtual; // @addr $86A07C @slot $12C
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); virtual; // @addr $86A04C @slot $130
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); virtual; // @addr $86A0D0 @slot $134
    procedure MouseEnter(Shift: TShiftState; X, Y: Integer); // @addr $86AA58
    procedure SetFocused(Value: Boolean); // @addr $86A1D8
    procedure BringToFront; // @addr $869CD4
    procedure SendToBack; // @addr $869CF8
    function GetFocused: Boolean; // @addr $86A1CC
    function TestElement(X, Y: Integer): TOSWBaseGuiControl; // @addr $86A5FC
    function ChildElementByName(Name: AnsiString): TOSWBaseGuiControl; // @addr $869C40
    function GetElementByName(Name: AnsiString): TOSWBaseGuiControl; // @addr $869D10
    constructor Create(AOwner: TComponent); override; // @addr $869B14 @slot $2C
    destructor Destroy; override; // @addr $869BEC
    procedure Assign(Source: TPersistent); override; // @addr $86A228 @slot $08
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $86A28C @slot $CC
    procedure LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean); override; // @addr $86A2B4 @slot $D4
    procedure SaveToBinStream(Stream: TStream); override; // @addr $86A4A4 @slot $D0
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $86A4CC @slot $D8
    function TestHit(X, Y: Integer): Boolean; // @addr $86A5B4
  end;

  TOSWBaseGuiControlClass = class of TOSWBaseGuiControl;

  TOSWBaseGuiTextControl = class(TOSWBaseGuiControl) // @size $20C
  public
    FTextVAlign: TOSWVAlign; // @offset $188
    FTextHAlign: TOSWHAlign; // @offset $189
    FTextOffsetX: Integer; // @offset $18C
    FTextOffsetY: Integer; // @offset $190
    FBitmapFont: TOSWCustomBitmapFont; // @offset $194
    FWideFont: TOSWSpaceText2D; // @offset $198
    FColor: TVector4f; // @offset $19C
    FBlinkColor: TVector4f; // @offset $1AC
    FFont: AnsiString; // @offset $1BC
    FText: AnsiString; // @offset $1C0
    FWideText: WideString; // @offset $1C4
    FUseWideText: Boolean; // @offset $1C8
    FTextFormatted: Boolean; // @offset $1C9
    procedure SetBitmapFont(Value: TOSWCustomBitmapFont); virtual; // @addr $86BF38 @slot $138
    function GetBitmapFontAlign: TAlignment; // @addr $86AC1C
    function GetBitmapFontLayout: TOSWTextLayout; // @addr $86AC38
    function GetFontHeight: Integer; // @unbound
    procedure SetVectorFont(Value: TOSWSpaceText2D); virtual; // @addr $86BF40 @slot $13C
    procedure SetCaption(const Value: AnsiString); virtual; // @addr $86BF48 @slot $140
    procedure SetWideCaption(const Value: WideString); virtual; // @addr $86BF68 @slot $144
    procedure InternalRender(var RCI: TRenderContextInfo); override; // @addr $86AD60 @slot $C8
    procedure DoRenderTextA(var RCI: TRenderContextInfo; X, Y: Single;
      Color: TVector4f; const Text: AnsiString; Width, Height: Integer; OnGlyph: TFontRenderCharCallBack); virtual; // @addr $86B018 @slot $148 @ida "void __userpurge $name(void *Self@<eax>, TRenderContextInfo *RCI@<edx>, const float *Color@<ecx>, float X@<^24>, float Y@<^20>, const char *Text@<^16>, int Width@<^12>, int Height@<^8>, void *OnGlyphCode@<^0>, void *OnGlyphData@<^4>);"
    procedure DoRenderTextW(var RCI: TRenderContextInfo; X, Y: Single;
      Color: TVector4f; const Text: WideString; Width, Height: Integer; OnGlyph: TFontRenderCharCallBack); virtual; // @addr $86B35C @slot $14C @ida "void __userpurge $name(void *Self@<eax>, TRenderContextInfo *RCI@<edx>, const float *Color@<ecx>, float X@<^24>, float Y@<^20>, const unsigned short *Text@<^16>, int Width@<^12>, int Height@<^8>, void *OnGlyphCode@<^0>, void *OnGlyphData@<^4>);"
    procedure CalcStringRect(const Text: AnsiString; var Width, Height: Integer); virtual; // @addr $86AC3C @slot $150
  public
    FColorAttention: TVector4f; // @offset $1CC
    FColorInfo: TVector4f; // @offset $1DC
    FColorExtraInfo: TVector4f; // @offset $1EC
    FColorWarning: TVector4f; // @offset $1FC
    constructor Create(AOwner: TComponent); override; // @addr $86ACB0
    procedure Assign(Source: TPersistent); override; // @addr $86AF00
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $86B70C
    procedure LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean); override; // @addr $86B824
    procedure SaveToBinStream(Stream: TStream); override; // @addr $86BBE8
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $86BD00
  end;

  TOSWDummyGuiControl = class(TOSWBaseGuiControl) // @size $188
  public
    procedure DoSelfInternalRender(var RCI: TRenderContextInfo); override; // @addr $86BF88 @slot $B8
  end;

  TOSWImageGuiControl = class(TOSWBaseGuiTextControl) // @size $264
  public
    FMaterial: TOSWMaterial; // @offset $210
    FFadeOptions: TOSWFadeOptions; // @offset $214
    FFadeTime: Single; // @offset $218
    FFadeAutoDestroy: Boolean; // @offset $21C
    FFreezeTime: Single; // @offset $220
    FFadeCount: Integer; // @offset $224
    FOnFadeIn: TNotifyEvent; // @offset $228
    FOnFadeOut: TNotifyEvent; // @offset $230
    FOnFreeze: TNotifyEvent; // @offset $238
    FFadePhase: TOSWFadeOption; // @offset $240
    FFadeProgress: Single; // @offset $244
    FFadeStarted: Boolean; // @offset $248
    constructor Create(AOwner: TComponent); override; // @addr $86BF8C @slot $2C
    destructor Destroy; override; // @addr $86C080
    procedure Assign(Source: TPersistent); override; // @addr $86C0B0 @slot $08
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $86C8DC @slot $30
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $86C174 @slot $CC
    procedure SaveToBinStream(Stream: TStream); override; // @addr $86C514 @slot $D0
    procedure LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean); override; // @addr $86C244 @slot $D4
    procedure SaveToStruct(Parser: TOSWParserStruct); override; // @addr $86C5E4 @slot $D8
    procedure SetLibMaterial(Value: TOSWLibMaterial); virtual; // @addr $86C8D0 @slot $154
    function GetMaterialName: AnsiString; // @addr $86C89C
    procedure SetMaterialName(const Value: AnsiString); virtual; // @addr $86C8B8 @slot $158
    procedure DoOnAfterFadeIn; virtual; // @addr $86C85C @slot $15C
    procedure DoOnAfterFadeOut; virtual; // @addr $86C87C @slot $160
    procedure DoOnAfterFadeFreeze; virtual; // @addr $86C83C @slot $164
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); virtual; // @addr $86C830 @slot $168
    procedure InternalRender(var RCI: TRenderContextInfo); override; // @addr $86D218 @slot $C8
    procedure BeginInstance(var RCI: TRenderContextInfo); override; // @addr $86CBD8 @slot $BC
    procedure DoInstance(var RCI: TRenderContextInfo); override; // @addr $86CC80 @slot $C0
    procedure EndInstance(var RCI: TRenderContextInfo); override; // @addr $86CF18 @slot $C4
    procedure InternalRenderImage(var RCI: TRenderContextInfo); virtual; // @addr $86CF5C @slot $16C
    procedure DrawImageRect(var RCI: TRenderContextInfo; Material: TOSWLibMaterial;
      Color: TVector4f; X, Y, Width, Height: Single); // @addr $86CA14 @ida "void __userpurge $name(TOSWImageGuiControl *Self@<eax>, TRenderContextInfo *RCI@<edx>, TOSWLibMaterial *Material@<ecx>, const TVector4f *Color@<^16>, float X@<^12>, float Y@<^8>, float Width@<^4>, float Height@<^0>);"
    function GetLibMaterial: TOSWLibMaterial; // @unbound
    function GetMaterialLibrary: TOSWMaterialLibrary; // @addr $86C8C4
    procedure SetFadeStarted(enabled: Boolean); // @addr $86D31C
  public
    FTileOffsetX: Integer; // @offset $24C
    FTileOffsetY: Integer; // @offset $250
    FTileScaleX: Single; // @offset $254
    FTileScaleY: Single; // @offset $258
    FImageOffsetX: Integer; // @offset $25C
    FImageOffsetY: Integer; // @offset $260
    procedure PrepareLoad; override; // @addr $86C7F0
    procedure UpdateFadeState; // @addr $86D388
  end;

procedure DoGuiHookEvent(Control: TOSWBaseGuiControl; EventCode: TOSWGuiEvent); // @addr $867DA4
procedure SetGuiHookObject(Control: TOSWBaseGuiControl); // @addr $867D9C

function ScissorModeCounter: Integer; // @addr $867DC4
function EnterScissorMode(const Bounds: TRect; Scene: TOSWScene): TRect; // @addr $867DCC @ida "void __usercall $name(const void *Bounds@<eax>, void *Scene@<edx>, void *Result@<ecx>);"
procedure ExitScissorMode(const Previous: TRect; Scene: TOSWScene); // @addr $867E84
function ScissorRect: TRect; // @addr $867F14
function GetFocusedControl: TOSWBaseGuiControl; // @addr $867F24
function GetControlPressMouse: TOSWBaseGuiControl; // @unbound
function GetControlUnderMouse: TOSWBaseGuiControl; // @addr $867F2C
procedure SetControlUnderMouse(Control: TOSWBaseGuiControl); // @addr $867F34
procedure RegisterGuiClass(ControlClass: TOSWBaseGuiControlClass); // @addr $867F3C
procedure ReleaseLibraryHitMask; // @addr $867D48
{$IFDEF FPC}
{$IFNDEF LINUX}
procedure ResetGuiGlobalStateForReload;
{$ENDIF}
{$ENDIF}
function GetRegisterdGuiClass(Name: AnsiString): TOSWBaseGuiControlClass; // @addr $867F78
function LibraryGetHitMaskByName(const Name: AnsiString): TOSWGuiHitMask; // @addr $867CDC


const
  cTOSWHAlign: array[TOSWHAlign] of AnsiString = ('halLeft', 'halRight', 'halMiddle', 'halRightWidth', 'halParentLeft', 'halParentRight', 'halParentMiddle', 'halParentRightWidth'); // @addr $8FACD4 @indirect $8FBE68
  cTOSWVAlign: array[TOSWVAlign] of AnsiString = ('valTop', 'valBottom', 'valMiddle', 'valBottomHeight', 'valParentTop', 'valParentBottom', 'valParentMiddle', 'valParentBottomHeight'); // @addr $8FACF4 @indirect $8FBD84
  cTOSWGuiControlEvent: array[TOSWGuiControlEvent] of AnsiString = ('ceMouse', 'ceKeyPress', 'ceFocuseAble', 'ceDrag'); // @addr $8FAD14
  cTOSWFadeOption: array[TOSWFadeOption] of AnsiString = ('foIn', 'foOut', 'foFreeze'); // @addr $8FAD24
  cTOSWGUIEvent: array[TOSWGuiEvent] of AnsiString = ('geNone', 'geMouseDown',
    'geMouseUp', 'geClick', 'geMouseEnter', 'geMouseLeave', 'geMouseWheel',
    'geKeyDown', 'geKeyUp', 'geKeyRepeat', 'geSelect', 'geScroll'); // @addr $8FAD30 @indirect $8FBAE0

implementation

uses SysUtils, Graphics, OSWOpenGL, OSWXOpenGL, OSWPersistentClasses, OSWInstancePool, OSWApplicationFileIO{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

{$IFDEF FPC}
{$IFNDEF LINUX}
const
  OSW_CP_ACP = 0;

function OSWGuiWideCharToMultiByte(CodePage: Cardinal; dwFlags: Cardinal;
  lpWideCharStr: PWideChar; cchWideChar: Integer; lpMultiByteStr: PAnsiChar;
  cchMultiByte: Integer; lpDefaultChar: PAnsiChar; lpUsedDefaultChar: Pointer): Integer; stdcall;
  external 'kernel32.dll' name 'WideCharToMultiByte';

function OSWGuiMultiByteToWideChar(CodePage: Cardinal; dwFlags: Cardinal;
  lpMultiByteStr: PAnsiChar; cchMultiByte: Integer; lpWideCharStr: PWideChar;
  cchWideChar: Integer): Integer; stdcall;
  external 'kernel32.dll' name 'MultiByteToWideChar';

{ Lazarus LCL enables UTF8_RTL (DefaultSystemCodePage = CP_UTF8).
  Cossacks 3 bitmap fonts index single-byte Windows ANSI codepage (e.g. CP1251)
  and game text strings in AnsiString are CP_ACP bytes, so implicit FPC
  WideString <-> AnsiString casts would corrupt Cyrillic/non-ASCII text. }
function WideToAnsiACP(const S: WideString): AnsiString;
var
  SrcLen, DstLen: Integer;
begin
  Result := '';
  SrcLen := Length(S);
  if SrcLen = 0 then Exit;
  DstLen := OSWGuiWideCharToMultiByte(OSW_CP_ACP, 0, PWideChar(S), SrcLen, nil, 0, nil, nil);
  if DstLen > 0 then
  begin
    SetLength(Result, DstLen);
    OSWGuiWideCharToMultiByte(OSW_CP_ACP, 0, PWideChar(S), SrcLen, PAnsiChar(Result), DstLen, nil, nil);
  end;
end;

function AnsiACPToWide(const S: AnsiString): WideString;
var
  SrcLen, DstLen: Integer;
begin
  Result := '';
  SrcLen := Length(S);
  if SrcLen = 0 then Exit;
  DstLen := OSWGuiMultiByteToWideChar(OSW_CP_ACP, 0, PAnsiChar(S), SrcLen, nil, 0);
  if DstLen > 0 then
  begin
    SetLength(Result, DstLen);
    OSWGuiMultiByteToWideChar(OSW_CP_ACP, 0, PAnsiChar(S), SrcLen, PWideChar(Result), DstLen);
  end;
end;
{$ENDIF}
{$ENDIF}

const
  GL_MODELVIEW = $1700;
  GL_PROJECTION = $1701;
  GL_FRONT_AND_BACK = $0408;
  GL_AMBIENT_AND_DIFFUSE = $1602;
  GL_QUADS = $0007;

var
  GuiControlClasses: TList; // @addr $905274
  GuiHitMasks: TStringList; // @addr $905278
  GuiControlUnderMouse: TOSWBaseGuiControl; // @addr $90527C
  FocusedGuiControl: TOSWBaseGuiControl; // @addr $905280
  MainGuiControl: TOSWBaseGuiControl; // @addr $905284
  GuiClipDepth: Integer; // @addr $905288
  GuiClipBounds: TRect; // @addr $90528C
  GuiClipWasEnabled: Boolean; // @addr $90529C
  GuiDragOffset: TPoint; // @addr $9052A0
  GuiDragging: Boolean; // @addr $9052A8
  GuiMousePressed: Boolean; // @unbound
  GuiInstancePools: TOSWInstancePoolCollection; // @addr $9052AC

{ @routine $867CDC LibraryGetHitMaskByName }
function LibraryGetHitMaskByName(const Name: AnsiString): TOSWGuiHitMask;
var
  Index: Integer;
begin
  Index := GuiHitMasks.IndexOf(Name);
  if Index >= 0 then Result := TOSWGuiHitMask(GuiHitMasks.Objects[Index])
  else if Name = '' then Result := nil
  else if FileStreamExists(Name) then
  begin
    Result := TOSWGuiHitMask.Create;
    GuiHitMasks.AddObject(Name, Result);
    Result.LoadMaskFromFile(Name);
  end
  else Result := nil;
end;
{ @end $867CDC }

{ @routine $867D48 ReleaseLibraryHitMask }
procedure ReleaseLibraryHitMask;
var
  Index: Integer;
begin
  if Assigned(GuiHitMasks) then
  begin
    for Index := GuiHitMasks.Count - 1 downto 0 do
      if Assigned(GuiHitMasks.Objects[Index]) then GuiHitMasks.Objects[Index].Free;
    GuiHitMasks.Clear;
    GuiHitMasks.Free;
    GuiHitMasks := nil;
  end;
end;
{ @end $867D48 }

{$IFDEF FPC}
{$IFNDEF LINUX}
procedure ResetGuiGlobalStateForReload;
var
  Index: Integer;
begin
  GuiControlUnderMouse := nil;
  FocusedGuiControl := nil;
  MainGuiControl := nil;
  GuiClipDepth := 0;
  GuiClipBounds := Types.Rect(0, 0, 0, 0);
  GuiClipWasEnabled := False;
  GuiDragOffset := Types.Point(0, 0);
  GuiDragging := False;
  GuiMousePressed := False;
  if Assigned(GuiHitMasks) then
  begin
    for Index := GuiHitMasks.Count - 1 downto 0 do
      if Assigned(GuiHitMasks.Objects[Index]) then
        GuiHitMasks.Objects[Index].Free;
    GuiHitMasks.Clear;
  end;
  if Assigned(GuiInstancePools) then
  begin
    GuiInstancePools.Clear;
    GuiInstancePools.Clean;
    GuiInstancePools.Mode := ipmNone;
  end;
end;
{$ENDIF}
{$ENDIF}

{ @routine $867D9C SetGuiHookObject }
procedure SetGuiHookObject(Control: TOSWBaseGuiControl);
begin
  MainGuiControl := Control;
end;
{ @end $867D9C }

{ @routine $867DA4 DoGuiHookEvent }
procedure DoGuiHookEvent(Control: TOSWBaseGuiControl; EventCode: TOSWGuiEvent);
begin
  if Assigned(MainGuiControl) then
    MainGuiControl.InternalHookEvent(Control, EventCode);
end;
{ @end $867DA4 }

{ @routine $867DC4 ScissorModeCounter }
function ScissorModeCounter: Integer;
begin
  Result := GuiClipDepth;
end;
{ @end $867DC4 }

{ @routine $867DCC EnterScissorMode }
function EnterScissorMode(const Bounds: TRect; Scene: TOSWScene): TRect;
begin
  if Scene = nil then Exit;
  if GuiClipDepth = 0 then
  begin
    GuiClipWasEnabled := stScissorTest in Scene.CurrentBuffer.States.EnabledStates;
    Scene.CurrentBuffer.States.Enable(stScissorTest);
    GuiClipBounds := Types.Rect(0, 0, 0, 0);
  end;
  Result := GuiClipBounds;
  GuiClipBounds := Bounds;
  Scene.CurrentBuffer.States.SetScissorBox(IntVectorMake(GuiClipBounds.Left,
    Scene.CurrentBuffer.Height - GuiClipBounds.Bottom,
    GuiClipBounds.Right - GuiClipBounds.Left, GuiClipBounds.Bottom - GuiClipBounds.Top));
  Inc(GuiClipDepth);
end;
{ @end $867DCC }

{ @routine $867E84 ExitScissorMode }
procedure ExitScissorMode(const Previous: TRect; Scene: TOSWScene);
begin
  if Assigned(Scene) and (GuiClipDepth > 0) then
  begin
    Dec(GuiClipDepth);
    GuiClipBounds := Previous;
    if GuiClipDepth = 0 then
      Scene.CurrentBuffer.States.SetGLState(stScissorTest, GuiClipWasEnabled)
    else
      Scene.CurrentBuffer.States.SetScissorBox(IntVectorMake(GuiClipBounds.Left,
        Scene.CurrentBuffer.Height - GuiClipBounds.Bottom,
        GuiClipBounds.Right - GuiClipBounds.Left, GuiClipBounds.Bottom - GuiClipBounds.Top));
  end;
end;
{ @end $867E84 }

{ @routine $867F14 ScissorRect }
function ScissorRect: TRect;
begin
  Result := GuiClipBounds;
end;
{ @end $867F14 }

{ @routine $867F24 GetFocusedControl }
function GetFocusedControl: TOSWBaseGuiControl;
begin
  Result := FocusedGuiControl;
end;
{ @end $867F24 }

{ @routine $867F2C GetControlUnderMouse }
function GetControlUnderMouse: TOSWBaseGuiControl;
begin
  Result := GuiControlUnderMouse;
end;
{ @end $867F2C }

{ @routine $867F34 SetControlUnderMouse }
procedure SetControlUnderMouse(Control: TOSWBaseGuiControl);
begin
  GuiControlUnderMouse := Control;
end;
{ @end $867F34 }

function GetControlPressMouse: TOSWBaseGuiControl;
begin
  if GuiMousePressed then Result := GuiControlUnderMouse else Result := nil;
end;

{ @routine $867F3C RegisterGuiClass }
procedure RegisterGuiClass(ControlClass: TOSWBaseGuiControlClass);
begin
  if GuiControlClasses = nil then
    GuiControlClasses := TList.Create;
  if GuiControlClasses.IndexOf(ControlClass) < 0 then
    GuiControlClasses.Add(ControlClass);
end;
{ @end $867F3C }

{ @routine $867F78 GetRegisterdGuiClass }
function GetRegisterdGuiClass(Name: AnsiString): TOSWBaseGuiControlClass;
var
  Index: Integer;
begin
  if GuiControlClasses = nil then
    GuiControlClasses := TList.Create;
  for Index := 0 to GuiControlClasses.Count - 1 do
  begin
    Result := TOSWBaseGuiControlClass(GuiControlClasses[Index]);
    if SameText(TClass(Result).ClassName, Name) then
      Exit;
  end;
  Result := nil;
end;
{ @end $867F78 }

{ @routine $868038 TOSWBaseGui_Create }
constructor TOSWBaseGui.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetVisibilityCulling(vcNone);
  ObjectStyle := ObjectStyle + [osDirectDraw, osNoVisibilityCulling];
  FNoZWrite := True;
  FCursorByIndex := 0;
  FAllowScroll := True;
  FRenderDisabled := False;
  FBlinkOptions := [gbmVisible];
  FEffectiveBlend := 1;
  FUserBlend := 1;
  FUseUserColor := False;
  FUserColor := clrWhite;
  FScreenScaleX := 1;
  FScreenScaleY := 1;
  FInstanced := False;
  FAbsScaled := False;
end;
{ @end $868038 }

{ @routine $868104 TOSWBaseGui_Destroy }
destructor TOSWBaseGui.Destroy;
begin
  if GuiControlUnderMouse = Self then GuiControlUnderMouse := nil;
  inherited Destroy;
end;
{ @end $868104 }

{ @routine $868138 TOSWBaseGui_AlignX }
function TOSWBaseGui.AlignX: Integer;
var
  Alignment: TOSWHAlign;
  BufWidth: Integer;
begin
  Result := 0;
  if FHorizontalAlignment > halRightWidth then
  begin
    if FParent is TOSWBaseGui then
      Alignment := FHorizontalAlignment
    else
      Alignment := TOSWHAlign(Ord(FHorizontalAlignment) - 4);
  end
  else Alignment := FHorizontalAlignment;
  if (Scene <> nil) and (Scene.CurrentBuffer <> nil) then
    BufWidth := Scene.CurrentBuffer.Width
  else
    BufWidth := 0;
  case Alignment of
    halLeft: Result := FPositionX;
    halMiddle: Result := OSWGeometry.Round(FPositionX + BufWidth div 2 -
         (FLogicWidth div 2) * FScreenScaleX);
    halRight: Result := FPositionX + BufWidth;
    halRightWidth: Result := OSWGeometry.Round(FPositionX + BufWidth -
         FLogicWidth * FScreenScaleX);
    halParentLeft: Result := OSWGeometry.Round(TOSWBaseGui(FParent).ChildHAlign(Alignment, FAllowScroll) +
         FPositionX * TOSWBaseGui(FParent).FScreenScaleX);
    halParentMiddle: Result := OSWGeometry.Round(TOSWBaseGui(FParent).ChildHAlign(Alignment, FAllowScroll) +
         FPositionX * TOSWBaseGui(FParent).FScreenScaleX -
         (FLogicWidth div 2) * FScreenScaleX);
    halParentRight: Result := OSWGeometry.Round(TOSWBaseGui(FParent).ChildHAlign(Alignment, FAllowScroll) +
         FPositionX * TOSWBaseGui(FParent).FScreenScaleX);
    halParentRightWidth: Result := OSWGeometry.Round(TOSWBaseGui(FParent).ChildHAlign(Alignment, FAllowScroll) +
         FPositionX * TOSWBaseGui(FParent).FScreenScaleX -
         FLogicWidth * FScreenScaleX);
  end;
end;
{ @end $868138 }

{ @routine $86835C TOSWBaseGui_AlignY }
function TOSWBaseGui.AlignY: Integer;
var
  Alignment: TOSWVAlign;
  BufHeight: Integer;
begin
  Result := 0;
  if FVerticalAlignment > valBottomHeight then
  begin
    if FParent is TOSWBaseGui then
      Alignment := FVerticalAlignment
    else
      Alignment := TOSWVAlign(Ord(FVerticalAlignment) - 4);
  end
  else Alignment := FVerticalAlignment;
  if (Scene <> nil) and (Scene.CurrentBuffer <> nil) then
    BufHeight := Scene.CurrentBuffer.Height
  else
    BufHeight := 0;
  case Alignment of
    valTop: Result := FPositionY;
    valMiddle: Result := OSWGeometry.Round(FPositionY + BufHeight div 2 -
         (FLogicHeight div 2) * FScreenScaleY);
    valBottom: Result := FPositionY + BufHeight;
    valBottomHeight: Result := OSWGeometry.Round(FPositionY + BufHeight -
         FLogicHeight * FScreenScaleY);
    valParentTop: Result := OSWGeometry.Round(TOSWBaseGui(FParent).ChildVAlign(Alignment, FAllowScroll) +
         FPositionY * TOSWBaseGui(FParent).FScreenScaleY);
    valParentMiddle: Result := OSWGeometry.Round(TOSWBaseGui(FParent).ChildVAlign(Alignment, FAllowScroll) +
         FPositionY * TOSWBaseGui(FParent).FScreenScaleY -
         (FLogicHeight div 2) * FScreenScaleY);
    valParentBottom: Result := OSWGeometry.Round(TOSWBaseGui(FParent).ChildVAlign(Alignment, FAllowScroll) +
         FPositionY * TOSWBaseGui(FParent).FScreenScaleY);
    valParentBottomHeight: Result := OSWGeometry.Round(TOSWBaseGui(FParent).ChildVAlign(Alignment, FAllowScroll) +
         FPositionY * TOSWBaseGui(FParent).FScreenScaleY -
         FLogicHeight * FScreenScaleY);
  end;
end;
{ @end $86835C }

{ @routine $868580 TOSWBaseGui_ChildHAlign }
function TOSWBaseGui.ChildHAlign(Alignment: TOSWHAlign; Scroll: Boolean): Integer;
var
  BufWidth: Integer;
begin
  Result := 0;
  if (Scene <> nil) and (Scene.CurrentBuffer <> nil) then
    BufWidth := Scene.CurrentBuffer.Width
  else
    BufWidth := 0;
  case Alignment of
    halLeft: Result := 0;
    halMiddle: Result := BufWidth div 2;
    halRight: Result := BufWidth;
    halRightWidth: Result := BufWidth;
    halParentLeft: Result := OSWGeometry.Round(FPosition.FCoords[0]);
    halParentMiddle: Result := OSWGeometry.Round(FPosition.FCoords[0] + (FLogicWidth div 2) * FScreenScaleX);
    halParentRight: Result := OSWGeometry.Round(FPosition.FCoords[0] + FLogicWidth * FScreenScaleX);
    halParentRightWidth: Result := OSWGeometry.Round(FPosition.FCoords[0] + FLogicWidth * FScreenScaleX);
  end;
end;
{ @end $868580 }

{ @routine $868674 TOSWBaseGui_ChildVAlign }
function TOSWBaseGui.ChildVAlign(Alignment: TOSWVAlign; Scroll: Boolean): Integer;
var
  BufHeight: Integer;
begin
  Result := 0;
  if (Scene <> nil) and (Scene.CurrentBuffer <> nil) then
    BufHeight := Scene.CurrentBuffer.Height
  else
    BufHeight := 0;
  case Alignment of
    valTop: Result := 0;
    valMiddle: Result := BufHeight div 2;
    valBottom: Result := BufHeight;
    valBottomHeight: Result := BufHeight;
    valParentTop: Result := OSWGeometry.Round(FPosition.FCoords[1]);
    valParentMiddle: Result := OSWGeometry.Round(FPosition.FCoords[1] + (FLogicHeight div 2) * FScreenScaleY);
    valParentBottom: Result := OSWGeometry.Round(FPosition.FCoords[1] + FLogicHeight * FScreenScaleY);
    valParentBottomHeight: Result := OSWGeometry.Round(FPosition.FCoords[1] + FLogicHeight * FScreenScaleY);
  end;
end;
{ @end $868674 }

{ @routine $868768 TOSWBaseGui_SetBlinkMode }
procedure TOSWBaseGui.SetBlinkMode(Mode: TOSWGuiBlinkMode);
begin
  if Mode in [gbmVisible, gbmText] then FBlinkOptions := FBlinkOptions - [gbmVisible, gbmText] + [Mode];
end;
{ @end $868768 }

{ @routine $8687A4 TOSWBaseGui_GetBlinkModes }
function TOSWBaseGui.GetBlinkModes: TOSWGuiBlinkMode;
begin
  if gbmVisible in FBlinkOptions then
  begin
    Result := gbmVisible;
    Exit;
  end;
  if gbmText in FBlinkOptions then
    Result := gbmText
  else
    Result := gbmVisible;
end;
{ @end $8687A4 }

{ @routine $8687C0 TOSWBaseGui_SetLogicWidth }
procedure TOSWBaseGui.SetLogicWidth(Value: Integer);
begin
  FLogicWidth := Value;
end;
{ @end $8687C0 }

{ @routine $8687C8 TOSWBaseGui_SetLogicHeight }
procedure TOSWBaseGui.SetLogicHeight(Value: Integer);
begin
  FLogicHeight := Value;
end;
{ @end $8687C8 }

{ @routine $8687D0 TOSWBaseGui_Assign }
procedure TOSWBaseGui.Assign(Source: TPersistent);
begin
  if Source is TOSWBaseGui then
    with TOSWBaseGui(Source) do
    begin
      Self.FWidth := FWidth;
      Self.FHeight := FHeight;
      Self.FCursorByIndex := FCursorByIndex;
      Self.FHorizontalAlignment := FHorizontalAlignment;
      Self.FVerticalAlignment := FVerticalAlignment;
      Self.FPositionX := FPositionX;
      Self.FPositionY := FPositionY;
      Self.FLogicWidth := FLogicWidth;
      Self.FLogicHeight := FLogicHeight;
      Self.FRotation := FRotation;
      Self.FAllowScroll := FAllowScroll;
      Self.FUserBlend := FUserBlend;
      Self.FStringTag := FStringTag;
      Self.FInstanced := FInstanced;
      Self.FAbsScaled := FAbsScaled;
    end
  else inherited Assign(Source);
end;
{ @end $8687D0 }

procedure TOSWBaseGui.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $8688B8 TOSWBaseGui_LoadFromBinStream }
procedure TOSWBaseGui.LoadFromBinStream(Stream: TStream);
var
  Visible: Boolean;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(FWidth, SizeOf(Integer));
    Stream.Read(FHeight, SizeOf(Integer));
    Stream.Read(FCursorByIndex, SizeOf(Integer));
    Stream.Read(FPositionX, SizeOf(Integer));
    Stream.Read(FPositionY, SizeOf(Integer));
    Stream.Read(FHorizontalAlignment, SizeOf(FHorizontalAlignment));
    Stream.Read(FVerticalAlignment, SizeOf(FVerticalAlignment));
    Stream.Read(FLogicWidth, SizeOf(Integer));
    Stream.Read(FLogicHeight, SizeOf(Integer));
    Stream.Read(FNoZWrite, SizeOf(Boolean));
    Stream.Read(FRotation, SizeOf(Single));
    Stream.Read(Visible, SizeOf(Boolean));
    SetVisible(Visible);
    Stream.Read(FAllowScroll, SizeOf(Boolean));
    Stream.Read(FUserBlend, SizeOf(Single));
  end;
end;
{ @end $8688B8 }

{ @routine $8689D0 TOSWBaseGui_LoadFromStruct }
procedure TOSWBaseGui.LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean);
begin
  if Assigned(Parser) then
  begin
    if Reset then
    begin
      FWidth := 0;
      FHeight := 0;
      FCursorByIndex := 0;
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

    FWidth := Parser.ReadAsInteger('Width', FWidth);
    FHeight := Parser.ReadAsInteger('Height', FHeight);
    FCursorByIndex := Parser.ReadAsInteger('Cursor', FCursorByIndex);
    FPositionX := Parser.ReadAsInteger('PositionX', FPositionX);
    FPositionY := Parser.ReadAsInteger('PositionY', FPositionY);
    FHorizontalAlignment := TOSWHAlign(GetEnumByName(cTOSWHAlign, Parser.ReadAsString('HAlign', ''), Ord(FHorizontalAlignment)));
    FVerticalAlignment := TOSWVAlign(GetEnumByName(cTOSWVAlign, Parser.ReadAsString('VAlign', ''), Ord(FVerticalAlignment)));
    FLogicWidth := Parser.ReadAsInteger('LogicWidth', FLogicWidth);
    FLogicHeight := Parser.ReadAsInteger('LogicHeight', FLogicHeight);
    FNoZWrite := Parser.ReadAsBoolean('NoZWrite', FNoZWrite);
    FRotation := Parser.ReadAsSingle('Rotation', FRotation);
    SetVisible(Parser.ReadAsBoolean('Visible', FVisible));
    FAllowScroll := Parser.ReadAsBoolean('AllowScroll', FAllowScroll);
    FUserBlend := Parser.ReadAsSingle('UserBlend', FUserBlend);
    FStringTag := Parser.ReadAsString('StringTag', FStringTag);
  end;
end;
{ @end $8689D0 }

procedure TOSWBaseGui.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $868D54 TOSWBaseGui_SaveToBinStream }
procedure TOSWBaseGui.SaveToBinStream(Stream: TStream);
var
  Visible: Boolean;
begin
  if Assigned(Stream) then
  begin
    Stream.Write(FWidth, SizeOf(Integer));
    Stream.Write(FHeight, SizeOf(Integer));
    Stream.Write(FCursorByIndex, SizeOf(Integer));
    Stream.Write(FPositionX, SizeOf(Integer));
    Stream.Write(FPositionY, SizeOf(Integer));
    Stream.Write(FHorizontalAlignment, SizeOf(FHorizontalAlignment));
    Stream.Write(FVerticalAlignment, SizeOf(FVerticalAlignment));
    Stream.Write(FLogicWidth, SizeOf(Integer));
    Stream.Write(FLogicHeight, SizeOf(Integer));
    Stream.Write(FNoZWrite, SizeOf(Boolean));
    Stream.Write(FRotation, SizeOf(Single));
    Visible := FVisible;
    Stream.Write(Visible, SizeOf(Boolean));
    Stream.Write(FAllowScroll, SizeOf(Boolean));
    Stream.Write(FUserBlend, SizeOf(Single));
  end;
end;
{ @end $868D54 }

{ @routine $868E68 TOSWBaseGui_SaveToStruct }
procedure TOSWBaseGui.SaveToStruct(Parser: TOSWParserStruct);
begin
  if not Assigned(Parser) then Exit;
  Parser.WriteAsSingle('Width', FWidth);
  Parser.WriteAsSingle('Height', FHeight);
  Parser.WriteAsInteger('Cursor', FCursorByIndex);
  Parser.WriteAsSingle('PositionX', FPositionX);
  Parser.WriteAsSingle('PositionY', FPositionY);
  Parser.WriteAsString('HAlign', cTOSWHAlign[FHorizontalAlignment]);
  Parser.WriteAsString('VAlign', cTOSWVAlign[FVerticalAlignment]);
  Parser.WriteAsInteger('LogicWidth', FLogicWidth);
  Parser.WriteAsInteger('LogicHeight', FLogicHeight);
  Parser.WriteAsBoolean('NoZWrite', FNoZWrite);
  Parser.WriteAsSingle('Rotation', FRotation);
  Parser.WriteAsBoolean('Visible', FVisible);
  Parser.WriteAsBoolean('AllowScroll', FAllowScroll);
  Parser.WriteAsSingle('UserBlend', FUserBlend);
  Parser.WriteAsString('StringTag', FStringTag);
end;
{ @end $868E68 }

{ @routine $8690C8 TOSWBaseGui_SetBlinkInterval }
procedure TOSWBaseGui.SetBlinkInterval(Value: Single);
begin
  FBlinkInterval := Value;
  if FBlinkInterval <= 0 then FBlinkInterval := 0;
  if not GetIsBlinked then FBlinkOptions := FBlinkOptions - [gbmBlinkOn];
end;
{ @end $8690C8 }

{ @routine $86911C TOSWBaseGui_SetBlinksCount }
procedure TOSWBaseGui.SetBlinksCount(Value: Integer);
begin
  FBlinkCount := Value;
  if not GetIsBlinked then FBlinkOptions := FBlinkOptions - [gbmBlinkOn];
end;
{ @end $86911C }

{ @routine $86914C TOSWBaseGui_GetIsBlinked }
function TOSWBaseGui.GetIsBlinked: Boolean;
begin
  Result := (FBlinkCount <> 0) and (FBlinkInterval > 0);
end;
{ @end $86914C }

{ @routine $869174 TOSWBaseGui_SetUserBlend }
procedure TOSWBaseGui.SetUserBlend(aalpha: Single);
begin
  if aalpha < 0 then
    FUserBlend := 0
  else if aalpha > 1 then
    FUserBlend := 1
  else
    FUserBlend := aalpha;
end;
{ @end $869174 }

function TOSWBaseGui.GetLogicRect: TRect;
begin
  Result.Left := AlignX;
  Result.Top := AlignY;
  Result.Right := Result.Left + FLogicWidth;
  Result.Bottom := Result.Top + FLogicHeight;
end;

{ @routine $8691C0 TOSWBaseGui_DoSelfInternalRender }
procedure TOSWBaseGui.DoSelfInternalRender(var RCI: TRenderContextInfo);
begin
  glMatrixMode($1701);
  glLoadIdentity;
  glOrtho(0, RCI.ViewportSize.cx, 0, RCI.ViewportSize.cy, -1, 1);
  glMatrixMode($1700);
  glLoadIdentity;
  glTranslatef(FPosition.FCoords[0], RCI.ViewportSize.cy - FPosition.FCoords[1], 0);
  glScalef(FScreenScaleX, FScreenScaleY, 1);
  InternalRender(RCI);
end;
{ @end $8691C0 }

{ @routine $869254 TOSWBaseGui_InternalRender }
procedure TOSWBaseGui.InternalRender(var RCI: TRenderContextInfo);
begin
end;
{ @end $869254 }

{ @routine $869258 TOSWBaseGui_BeginInstance }
procedure TOSWBaseGui.BeginInstance(var RCI: TRenderContextInfo);
begin
end;
{ @end $869258 }

{ @routine $86925C TOSWBaseGui_DoInstance }
procedure TOSWBaseGui.DoInstance(var RCI: TRenderContextInfo);
begin
end;
{ @end $86925C }

{ @routine $869260 TOSWBaseGui_EndInstance }
procedure TOSWBaseGui.EndInstance(var RCI: TRenderContextInfo);
begin
end;
{ @end $869260 }

{ @routine $869264 TOSWBaseGui_DoLastAlphaScale }
procedure TOSWBaseGui.DoLastAlphaScale;
begin
  if FParent is TOSWBaseGui then
  begin
    FEffectiveBlend := FUserBlend * TOSWBaseGui(FParent).FEffectiveBlend;
    if FAbsScaled then
    begin
      FScreenScaleX := FScale.FCoords[0];
      FScreenScaleY := FScale.FCoords[1];
    end
    else
    begin
      FScreenScaleX := FScale.FCoords[0] * TOSWBaseGui(FParent).FScreenScaleX;
      FScreenScaleY := FScale.FCoords[1] * TOSWBaseGui(FParent).FScreenScaleY;
    end;
  end
  else
  begin
    FEffectiveBlend := FUserBlend;
    FScreenScaleX := FScale.FCoords[0];
    FScreenScaleY := FScale.FCoords[1];
  end;
  if FEffectiveBlend > 1 - EPSILON then FEffectiveBlend := 1;
end;
{ @end $869264 }

{ @routine $869330 TOSWBaseGui_DoRender }
procedure TOSWBaseGui.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  TopLevel: Boolean;
  PoolIndex, InstanceIndex: Integer;
  First: TOSWBaseGui;
  Pool: TOSWInstancePoolItem;
  Last: TOSWBaseGui;
  ModelView, Projection: TMatrix;
begin
  if FInstanced then GuiInstancePools.BeginPrepare;
  try
    DoLastAlphaScale;
    FPosition.FCoords[0] := AlignX;
    FPosition.FCoords[1] := AlignY;
    if RCI.IgnoreMaterials or FRenderDisabled then
    begin
      FRenderBounds.Left := 0;
      FRenderBounds.Top := 0;
      FRenderBounds.Right := -1;
      FRenderBounds.Bottom := -1;
    end
    else
    begin
      FRenderBounds.Left := OSWGeometry.Round(FPosition.FCoords[0]);
      FRenderBounds.Top := OSWGeometry.Round(FPosition.FCoords[1]);
      FRenderBounds.Right := OSWGeometry.Round(FLogicWidth * FScreenScaleX + FRenderBounds.Left);
      FRenderBounds.Bottom := OSWGeometry.Round(FLogicHeight * FScreenScaleY + FRenderBounds.Top);
      if (GuiClipDepth > 0) and not Types.IntersectRect(FRenderBounds, FRenderBounds, GuiClipBounds) then
      begin
        FRenderBounds.Left := 0;
        FRenderBounds.Top := 0;
        FRenderBounds.Right := -1;
        FRenderBounds.Bottom := -1;
      end;

      if not (gbmVisible in FBlinkOptions) or not GetIsBlinked or not (gbmBlinkOn in FBlinkOptions) then
      begin
        if RCI.GuiRenderDepth = 0 then
        begin
          TopLevel := True;
          RCI.GuiRenderDepth := 1;
          {$IFDEF FPC}
          glMatrixMode($1701);
          glPushMatrix;
          glMatrixMode($1700);
          glPushMatrix;
          {$ELSE}
          glGetFloatv($0BA7, @Projection);
          glGetFloatv($0BA6, @ModelView);
          {$ENDIF}
          RCI.States.UnSetGLState(stDepthTest);
          RCI.States.SetDepthWriteMask(False);
          RCI.States.UnSetGLState(stFog);
        end
        else
        begin
          TopLevel := False;
          RCI.GuiRenderDepth := RCI.GuiRenderDepth + 1;
        end;

        try
          if RenderSelf then DoSelfInternalRender(RCI);
          if RenderChildren and (GetCount > 0) then Self.RenderChildren(0, GetCount - 1, RCI);
        finally
          if TopLevel then
          begin
            RCI.GuiRenderDepth := 0;
            RCI.States.SetDepthWriteMask(True);
            RCI.States.SetGLState(stDepthTest);
            RCI.States.SetGLState(stFog);
            {$IFDEF FPC}
            glMatrixMode($1701);
            glPopMatrix;
            glMatrixMode($1700);
            glPopMatrix;
            {$ELSE}
            glMatrixMode($1701);
            glLoadIdentity;
            glMultMatrixf(@Projection);
            glMatrixMode($1700);
            glLoadIdentity;
            glMultMatrixf(@ModelView);
            {$ENDIF}
            RCI.States.ResetGLMaterialColors;
          end
          else RCI.GuiRenderDepth := RCI.GuiRenderDepth - 1;
        end;

        if FInstanced then
        begin
          GuiInstancePools.EndPrepare;
          for PoolIndex := 0 to GuiInstancePools.Items.Count - 1 do
          begin
            Pool := TOSWInstancePoolItem(GuiInstancePools.Items.List^[PoolIndex]);
            if Pool.Instances.Count > 0 then
            begin
              First := TOSWBaseGui(Pool.Instances.First);
              Last := TOSWBaseGui(Pool.Instances.Last);
              if Assigned(First) and Assigned(Last) then
              begin
                First.BeginInstance(RCI);
                for InstanceIndex := 0 to Pool.Instances.Count - 1 do
                  TOSWBaseGui(Pool.Instances.List^[InstanceIndex]).DoInstance(RCI);
                Last.EndInstance(RCI);
                Pool.Instances.Count := 0;
              end;
            end;
          end;
        end;
      end;
    end;
  finally
    if FInstanced and (GuiInstancePools.Mode = ipmPrepare) then
      GuiInstancePools.EndPrepare;
  end;
end;
{ @end $869330 }

{ @routine $869674 TOSWBaseGui_DoProgress }
procedure TOSWBaseGui.DoProgress(const Times: TProgressTimes);
begin
  inherited DoProgress(Times);
  if FBlinkCount <> 0 then
  begin
    FBlinkRemaining := FBlinkRemaining - Times.DeltaTime;
    if FBlinkRemaining < 0 then
    begin
      if gbmBlinkOn in FBlinkOptions then FBlinkOptions := FBlinkOptions - [gbmBlinkOn]
      else FBlinkOptions := FBlinkOptions + [gbmBlinkOn];
      FBlinkRemaining := FBlinkInterval;
      if FBlinkCount > 0 then Dec(FBlinkCount);
    end;
  end;
end;
{ @end $869674 }

{ @routine $869704 TOSWBaseGui_IsOwner }
function TOSWBaseGui.IsOwner(Ancestor: TOSWBaseGui): Boolean;
begin
  Result := Ancestor = FParent;
  if not Result and (FParent is TOSWBaseGui) then
    Result := TOSWBaseGui(FParent).IsOwner(Ancestor);
end;
{ @end $869704 }

{ @routine $86973C TOSWBaseGui_CalcBoundingBox }
procedure TOSWBaseGui.CalcBoundingBox(var Bounds: TRect);
var
  Index: Integer;
  Child: TOSWBaseGui;
  ChildBounds, CombinedBounds: TRect;
begin
  FPosition.FCoords[0] := AlignX;
  FPosition.FCoords[1] := AlignY;
  Bounds.Left := OSWGeometry.Round(FPosition.FCoords[0]);
  Bounds.Top := OSWGeometry.Round(FPosition.FCoords[1]);
  Bounds.Right := Bounds.Left + FWidth;
  Bounds.Bottom := Bounds.Top + FHeight;
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGui then
    begin
      Child := TOSWBaseGui(Get(Index));
      if Child.FVisible then
      begin
        Child.CalcBoundingBox(ChildBounds);
        Types.UnionRect(CombinedBounds, Bounds, ChildBounds);
        Bounds := CombinedBounds;
      end;
    end;
end;
{ @end $86973C }

{ @routine $869804 TOSWBaseGui_CalcBoundingLogicBox }
procedure TOSWBaseGui.CalcBoundingLogicBox(var Bounds: TRect);
var
  Index: Integer;
  Child: TOSWBaseGui;
  ChildBounds, CombinedBounds: TRect;
begin
  FPosition.FCoords[0] := AlignX;
  FPosition.FCoords[1] := AlignY;
  Bounds.Left := OSWGeometry.Round(FPosition.FCoords[0]);
  Bounds.Top := OSWGeometry.Round(FPosition.FCoords[1]);
  Bounds.Right := Bounds.Left + FLogicWidth;
  Bounds.Bottom := Bounds.Top + FLogicHeight;
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGui then
    begin
      Child := TOSWBaseGui(Get(Index));
      if Child.FVisible then
      begin
        Child.CalcBoundingLogicBox(ChildBounds);
        Types.UnionRect(CombinedBounds, Bounds, ChildBounds);
        Bounds := CombinedBounds;
      end;
    end;
end;
{ @end $869804 }

{ @routine $8698CC TOSWBaseGui_InvalidateChildrenPositions }
procedure TOSWBaseGui.InvalidateChildrenPositions;
var
  Index: Integer;
begin
  DoLastAlphaScale;
  FPosition.FCoords[0] := AlignX;
  FPosition.FCoords[1] := AlignY;
  if FRenderDisabled then
  begin
    FRenderBounds.Left := 0;
    FRenderBounds.Top := 0;
    FRenderBounds.Right := -1;
    FRenderBounds.Bottom := -1;
  end
  else
  begin
    FRenderBounds.Left := OSWGeometry.Round(FPosition.FCoords[0]);
    FRenderBounds.Top := OSWGeometry.Round(FPosition.FCoords[1]);
    FRenderBounds.Right := OSWGeometry.Round(FLogicWidth * FScreenScaleX + FRenderBounds.Left);
    FRenderBounds.Bottom := OSWGeometry.Round(FLogicHeight * FScreenScaleY + FRenderBounds.Top);
  end;
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGui then
      TOSWBaseGui(Get(Index)).InvalidateChildrenPositions;
end;
{ @end $8698CC }

{ @routine $8699DC TOSWBaseGui_InvalidateParentPositions }
procedure TOSWBaseGui.InvalidateParentPositions;
begin
  if FParent is TOSWBaseGui then TOSWBaseGui(FParent).InvalidateParentPositions;
  DoLastAlphaScale;
  FPosition.FCoords[0] := AlignX;
  FPosition.FCoords[1] := AlignY;
  if FRenderDisabled then
  begin
    FRenderBounds.Left := 0;
    FRenderBounds.Top := 0;
    FRenderBounds.Right := -1;
    FRenderBounds.Bottom := -1;
  end
  else
  begin
    FRenderBounds.Left := OSWGeometry.Round(FPosition.FCoords[0]);
    FRenderBounds.Top := OSWGeometry.Round(FPosition.FCoords[1]);
    FRenderBounds.Right := OSWGeometry.Round(FLogicWidth * FScreenScaleX + FRenderBounds.Left);
    FRenderBounds.Bottom := OSWGeometry.Round(FLogicHeight * FScreenScaleY + FRenderBounds.Top);
  end;
end;
{ @end $8699DC }

{ @routine $869ACC TOSWBaseGui_PrepareLoad }
procedure TOSWBaseGui.PrepareLoad;
var
  Index: Integer;
begin
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGui then TOSWBaseGui(Get(Index)).PrepareLoad;
end;
{ @end $869ACC }

{ @routine $869B14 TOSWBaseGuiControl_Create }
constructor TOSWBaseGuiControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FSupportedMouseButtons := [mbLeft, mbRight, mbMiddle];
  FScriptStateIndex := -1;
  FName := '';
  FOnMouseDown := nil;
  FOnPointerMove := nil;
  FOnMouseUp := nil;
  FOnMouseEnter := nil;
  FOnMouseLeave := nil;
  FOnKeyDown := nil;
  FOnKeyUp := nil;
  FOnKeyPress := nil;
  FInputOptions := [];
end;
{ @end $869B14 }

{ @routine $869BEC TOSWBaseGuiControl_Destroy }
destructor TOSWBaseGuiControl.Destroy;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  ScriptUnregisterObj(Self);
  {$ENDIF}{$ENDIF}
  if GuiControlUnderMouse = Self then
  begin
    GuiControlUnderMouse := nil;
    GuiDragging := False;
  end;
  if FocusedGuiControl = Self then FocusedGuiControl := nil;
  if MainGuiControl = Self then MainGuiControl := nil;
  inherited Destroy;
end;
{ @end $869BEC }

{ @routine $869C40 TOSWBaseGuiControl_ChildElementByName }
function TOSWBaseGuiControl.ChildElementByName(Name: AnsiString): TOSWBaseGuiControl;
var
  Child: TOSWBaseSceneObject;
  Index: Integer;
begin
  for Index := 0 to GetCount - 1 do
  begin
    Child := Get(Index);
    if Child is TOSWBaseGuiControl then
    begin
      Result := TOSWBaseGuiControl(Child);
      if SameText(Result.FName, Name) then
        Exit;
    end;
  end;
  Result := nil;
end;
{ @end $869C40 }

{ @routine $869CD4 TOSWBaseGuiControl_BringToFront }
procedure TOSWBaseGuiControl.BringToFront;
begin
  if Assigned(FParent) then
    FParent.Insert(FParent.GetCount - 1, Self);
end;
{ @end $869CD4 }

{ @routine $869CF8 TOSWBaseGuiControl_SendToBack }
procedure TOSWBaseGuiControl.SendToBack;
begin
  if Assigned(FParent) then
    FParent.Insert(0, Self);
end;
{ @end $869CF8 }

{ @routine $869D10 TOSWBaseGuiControl_GetElementByName }
function TOSWBaseGuiControl.GetElementByName(Name: AnsiString): TOSWBaseGuiControl;
var
  Child: TOSWBaseSceneObject;
  Separator, Index: Integer;
  SubName: AnsiString;
begin
  Separator := Pos('.', Name);
  if Separator > 0 then
  begin
    SubName := Copy(Name, Separator + 1, Length(Name));
    Delete(Name, Separator, Length(Name));
  end;
  for Index := 0 to GetCount - 1 do
  begin
    Child := Get(Index);
    if Child is TOSWBaseGuiControl then
    begin
      Result := TOSWBaseGuiControl(Child);
      if SameText(Result.FName, Name) then
      begin
        if Separator > 0 then
          Result := Result.GetElementByName(SubName);
        Exit;
      end;
    end;
  end;
  Result := nil;
end;
{ @end $869D10 }

{ @routine $869E14 TOSWBaseGuiControl_GetHitMaskName }
function TOSWBaseGuiControl.GetHitMaskName: AnsiString;
begin
  if FHitMask = nil then Result := ''
  else Result := FHitMask.Name;
end;
{ @end $869E14 }

{ @routine $869E3C TOSWBaseGuiControl_SetHitMaskName }
procedure TOSWBaseGuiControl.SetHitMaskName(const Name: AnsiString);
begin
  if not SameText(Name, GetHitMaskName) then FHitMask := LibraryGetHitMaskByName(Name);
end;
{ @end $869E3C }

{ @routine $869E9C TOSWBaseGuiControl_InternalHookEvent }
procedure TOSWBaseGuiControl.InternalHookEvent(Control: TOSWBaseGuiControl; EventCode: TOSWGuiEvent);
begin
end;
{ @end $869E9C }

{ @routine $869EA0 TOSWBaseGuiControl_InternalKeyDown }
procedure TOSWBaseGuiControl.InternalKeyDown(var Key: Word; Shift: TShiftState);
begin
  if Assigned(FOnKeyDown) then
    FOnKeyDown(Self, Key, Shift);
end;
{ @end $869EA0 }

{ @routine $869EC8 TOSWBaseGuiControl_InternalKeyRepeat }
procedure TOSWBaseGuiControl.InternalKeyRepeat(var Key: Word; Shift: TShiftState);
begin
  if Assigned(FOnKeyRepeat) then
    FOnKeyRepeat(Self, Key, Shift);
end;
{ @end $869EC8 }

{ @routine $869EF0 TOSWBaseGuiControl_InternalKeyPress }
procedure TOSWBaseGuiControl.InternalKeyPress(var Key: Char);
begin
  if Assigned(FOnKeyPress) then
    FOnKeyPress(Self, Key);
end;
{ @end $869EF0 }

{ @routine $869F10 TOSWBaseGuiControl_InternalKeyUp }
procedure TOSWBaseGuiControl.InternalKeyUp(var Key: Word; Shift: TShiftState);
begin
  if Assigned(FOnKeyUp) then
    FOnKeyUp(Self, Key, Shift);
end;
{ @end $869F10 }

{ @routine $869F38 TOSWBaseGuiControl_InternalMouseDown }
procedure TOSWBaseGuiControl.InternalMouseDown(Shift: TShiftState; Button: TMouseButton; X, Y: Integer);
begin
  if Assigned(FOnMouseDown) then
    FOnMouseDown(Self, Button, Shift, X, Y);
end;
{ @end $869F38 }

{ @routine $869F6C TOSWBaseGuiControl_InternalMouseEnter }
procedure TOSWBaseGuiControl.InternalMouseEnter(Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(GuiControlUnderMouse) then
    GuiControlUnderMouse.InternalMouseLeave(Shift, X, Y);
  GuiControlUnderMouse := Self;
  if Assigned(FOnMouseEnter) then
    FOnMouseEnter(Self);
end;
{ @end $869F6C }

{ @routine $869FBC TOSWBaseGuiControl_InternalMouseLeave }
procedure TOSWBaseGuiControl.InternalMouseLeave(Shift: TShiftState; X, Y: Integer);
begin
  GuiControlUnderMouse := nil;
  if Assigned(FOnMouseLeave) then
    FOnMouseLeave(Self);
end;
{ @end $869FBC }

{ @routine $869FE8 TOSWBaseGuiControl_InternalMouseMove }
procedure TOSWBaseGuiControl.InternalMouseMove(Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(FOnPointerMove) then
    FOnPointerMove(Self, Shift, X, Y);
end;
{ @end $869FE8 }

{ @routine $86A018 TOSWBaseGuiControl_InternalMouseUp }
procedure TOSWBaseGuiControl.InternalMouseUp(Shift: TShiftState; Button: TMouseButton; X, Y: Integer);
begin
  if Assigned(FOnMouseUp) then
    FOnMouseUp(Self, Button, Shift, X, Y);
end;
{ @end $86A018 }

{ @routine $86A04C TOSWBaseGuiControl_KeyDown }
procedure TOSWBaseGuiControl.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Assigned(FocusedGuiControl) and (ceKeyboard in FInputOptions) then
    FocusedGuiControl.InternalKeyDown(Key, Shift);
end;
{ @end $86A04C }

{ @routine $86A07C TOSWBaseGuiControl_KeyRepeat }
procedure TOSWBaseGuiControl.KeyRepeat(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Assigned(FocusedGuiControl) and (ceKeyboard in FInputOptions) then
    FocusedGuiControl.InternalKeyRepeat(Key, Shift);
end;
{ @end $86A07C }

{ @routine $86A0AC TOSWBaseGuiControl_KeyPress }
procedure TOSWBaseGuiControl.KeyPress(Sender: TObject; var Key: Char);
begin
  if Assigned(FocusedGuiControl) and (ceKeyboard in FInputOptions) then
    FocusedGuiControl.InternalKeyPress(Key);
end;
{ @end $86A0AC }

{ @routine $86A0D0 TOSWBaseGuiControl_KeyUp }
procedure TOSWBaseGuiControl.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Assigned(FocusedGuiControl) and (ceKeyboard in FInputOptions) then
    FocusedGuiControl.InternalKeyUp(Key, Shift);
end;
{ @end $86A0D0 }

{ @routine $86A100 TOSWBaseGuiControl_SetVisible }
procedure TOSWBaseGuiControl.SetVisible(Value: Boolean);
begin
  if Value <> FVisible then
  begin
    NotifyVisible(Value);
    inherited SetVisible(Value);
  end;
end;
{ @end $86A100 }

{ @routine $86A124 TOSWBaseGuiControl_NotifyVisible }
procedure TOSWBaseGuiControl.NotifyVisible(Value: Boolean);
var
  Index: Integer;
begin
  if not Value and (FocusedGuiControl = Self) then
  begin
    InternalFocusExit;
    FocusedGuiControl := nil;
  end;
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGuiControl then
      TOSWBaseGuiControl(Get(Index)).NotifyVisible(Value);
end;
{ @end $86A124 }

{ @routine $86A18C TOSWBaseGuiControl_InternalFocusEnter }
procedure TOSWBaseGuiControl.InternalFocusEnter;
begin
  if Assigned(FOnFocusGained) then
    FOnFocusGained(Self);
end;
{ @end $86A18C }

{ @routine $86A1AC TOSWBaseGuiControl_InternalFocusExit }
procedure TOSWBaseGuiControl.InternalFocusExit;
begin
  if Assigned(FOnFocusLost) then FOnFocusLost(Self);
end;
{ @end $86A1AC }

{ @routine $86A1CC TOSWBaseGuiControl_GetFocused }
function TOSWBaseGuiControl.GetFocused: Boolean;
begin
  Result := FocusedGuiControl = Self;
end;
{ @end $86A1CC }

{ @routine $86A1D8 TOSWBaseGuiControl_SetFocused }
procedure TOSWBaseGuiControl.SetFocused(Value: Boolean);
begin
  if FocusedGuiControl = Self then
  begin
    if not Value then
    begin
      InternalFocusExit;
      FocusedGuiControl := nil;
    end;
  end
  else
  begin
    if Assigned(FocusedGuiControl) then FocusedGuiControl.SetFocused(False);
    if FVisible then
    begin
      FocusedGuiControl := Self;
      InternalFocusEnter;
    end;
  end;
end;
{ @end $86A1D8 }

{ @routine $86A228 TOSWBaseGuiControl_Assign }
procedure TOSWBaseGuiControl.Assign(Source: TPersistent);
begin
  if Source is TOSWBaseGuiControl then
  begin
    inherited Assign(Source);
    with TOSWBaseGuiControl(Source) do
    begin
      Self.FInputOptions := FInputOptions;
      Self.FInheritedLayout := FName;
      Self.FHint := FHint;
      Self.FHitMask := FHitMask;
    end;
  end;
end;
{ @end $86A228 }

{ @routine $86A28C TOSWBaseGuiControl_LoadFromBinStream }
procedure TOSWBaseGuiControl.LoadFromBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FInputOptions, SizeOf(FInputOptions));
  end;
end;
{ @end $86A28C }

{ @routine $86A2B4 TOSWBaseGuiControl_LoadFromStruct }
procedure TOSWBaseGuiControl.LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean);
begin
  if Assigned(Parser) then
  begin
    if Reset then
    begin
      FInputOptions := [];
      FInheritedLayout := '';
      FHint := '';
      SetHitMaskName('');
    end;

    inherited LoadFromStruct(Parser, Reset);
    Parser.ReadAsEnumerate('Events', cTOSWGuiControlEvent, FInputOptions, SizeOf(FInputOptions));
    FInheritedLayout := Parser.ReadAsString('Inherited', FInheritedLayout);
    FHint := Parser.ReadAsStrings('Hint', FHint, True);
    if (Length(FHint) > 1) and
       (((FHint[Length(FHint) - 1] = #13) and (FHint[Length(FHint)] = #10)) or
        ((FHint[Length(FHint) - 1] = #10) and (FHint[Length(FHint)] = #13))) then
      Delete(FHint, Length(FHint) - 1, 2);
    SetHitMaskName(Parser.ReadAsString('HitMask', GetHitMaskName));
  end;
end;
{ @end $86A2B4 }

{ @routine $86A4A4 TOSWBaseGuiControl_SaveToBinStream }
procedure TOSWBaseGuiControl.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FInputOptions, SizeOf(FInputOptions));
  end;
end;
{ @end $86A4A4 }

{ @routine $86A4CC TOSWBaseGuiControl_SaveToStruct }
procedure TOSWBaseGuiControl.SaveToStruct(Parser: TOSWParserStruct);
begin
  if Assigned(Parser) then
  begin
    inherited SaveToStruct(Parser);
    Parser.WriteAsEnumerate('Events', cTOSWGuiControlEvent, FInputOptions, SizeOf(FInputOptions));
    Parser.WriteAsString('Inherited', FInheritedLayout);
    Parser.WriteAsStrings('Hint', FHint, True);
    Parser.WriteAsString('HitMask', GetHitMaskName);
  end;
end;
{ @end $86A4CC }

{ @routine $86A5B4 TOSWBaseGuiControl_TestHit }
function TOSWBaseGuiControl.TestHit(X, Y: Integer): Boolean;
begin
  Result := (X >= FRenderBounds.Left) and (X < FRenderBounds.Right) and
    (Y >= FRenderBounds.Top) and (Y < FRenderBounds.Bottom);
  if Result and Assigned(FHitMask) then
  begin
    if (FScreenScaleX > EPSILON) and (FScreenScaleY > EPSILON) then
      Result := FHitMask.IsHit(OSWGeometry.Round((X - FPosition.FCoords[0]) / FScreenScaleX),
        OSWGeometry.Round((Y - FPosition.FCoords[1]) / FScreenScaleY))
    else
      Result := FHitMask.IsHit(X - FRenderBounds.Left, Y - FRenderBounds.Top);
  end;
end;
{ @end $86A5B4 }

{ @routine $86A5FC TOSWBaseGuiControl_TestElement }
function TOSWBaseGuiControl.TestElement(X, Y: Integer): TOSWBaseGuiControl;
var
  Index: Integer;
  Hit: TOSWBaseGuiControl;
begin
  if not FVisible then
  begin
    Result := nil;
    Exit;
  end;
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGuiControl then
    begin
      Hit := TOSWBaseGuiControl(Get(Index)).TestElement(X, Y);
      if Hit <> nil then
      begin
        Result := Hit;
        Exit;
      end;
    end;
  if (ceMouse in FInputOptions) and TestHit(X, Y) then
    Result := Self
  else
    Result := nil;
end;
{ @end $86A5FC }

{ @routine $86A67C TOSWBaseGuiControl_MouseDown }
function TOSWBaseGuiControl.MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer): Boolean;
var
  Index: Integer;
  OtherButtons: TShiftState;
begin
  Result := FVisible;
  if not Result then Exit;
  OtherButtons := Shift * [ssLeft, ssRight, ssMiddle];
  case Button of
    mbLeft: OtherButtons := OtherButtons - [ssLeft];
    mbRight: OtherButtons := OtherButtons - [ssRight];
    mbMiddle: OtherButtons := OtherButtons - [ssMiddle];
  end;
  if Assigned(GuiControlUnderMouse) and (OtherButtons <> []) then Exit;
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGuiControl then
      if TOSWBaseGuiControl(Get(Index)).MouseDown(Sender, Button, Shift, X, Y) then
        Exit;
  if Button in FSupportedMouseButtons then
  begin
    if Button = mbLeft then
      Result := [ceMouse, ceDrag] * FInputOptions <> []
    else
      Result := ceMouse in FInputOptions;
    Result := Result and TestHit(X, Y);
  end
  else
    Result := False;
  if Result then
  begin
    if (FocusedGuiControl <> Self) and Assigned(FocusedGuiControl) then
      FocusedGuiControl.SetFocused(False);
    if ceFocuseAble in FInputOptions then SetFocused(True);
    GuiDragging := (Button = mbLeft) and (ceDrag in FInputOptions);
    if GuiDragging then
    begin
      if Assigned(GuiControlUnderMouse) and (GuiControlUnderMouse <> Self) then
        GuiControlUnderMouse.InternalMouseLeave(Shift, X, Y);
      GuiControlUnderMouse := Self;
      GuiDragOffset.X := X - FPositionX;
      GuiDragOffset.Y := Y - FPositionY;
      GuiDragging := True;
    end
    else
    begin
      if GuiControlUnderMouse <> Self then InternalMouseEnter(Shift, X, Y);
      InternalMouseDown(Shift, Button, X, Y);
    end;
  end
  else
  begin
    GuiDragging := False;
    if GuiControlUnderMouse = Self then InternalMouseLeave(Shift, X, Y);
  end;
end;
{ @end $86A67C }

{ @routine $86A8DC TOSWBaseGuiControl_MouseMove }
function TOSWBaseGuiControl.MouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer): Boolean;
var
  Index: Integer;
  Buttons: TShiftState;
begin
  Result := FVisible;
  if not Result then Exit;
  Buttons := Shift * [ssLeft, ssRight, ssMiddle];
  if Assigned(GuiControlUnderMouse) and (Buttons <> []) then
  begin
    if (ceDrag in GuiControlUnderMouse.FInputOptions) and (Byte(GuiDragging) <> 0) then
    begin
      GuiControlUnderMouse.FPositionX := X - GuiDragOffset.X;
      GuiControlUnderMouse.FPositionY := Y - GuiDragOffset.Y;
    end
    else
      GuiControlUnderMouse.InternalMouseMove(Shift, X, Y);
    Exit;
  end;
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGuiControl then
      if TOSWBaseGuiControl(Get(Index)).MouseMove(Sender, Shift, X, Y) then
        Exit;
  Result := (ceMouse in FInputOptions) and TestHit(X, Y);
  if Result then
  begin
    if GuiControlUnderMouse <> Self then InternalMouseEnter(Shift, X, Y);
    InternalMouseMove(Shift, X, Y);
  end
  else if GuiControlUnderMouse = Self then
    InternalMouseLeave(Shift, X, Y);
end;
{ @end $86A8DC }

{ @routine $86AA58 TOSWBaseGuiControl_MouseEnter }
procedure TOSWBaseGuiControl.MouseEnter(Shift: TShiftState; X, Y: Integer);
begin
  InternalMouseEnter(Shift, X, Y);
end;
{ @end $86AA58 }

{ @routine $86AA7C TOSWBaseGuiControl_MouseUp }
function TOSWBaseGuiControl.MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer): Boolean;
var
  Index: Integer;
  OtherButtons: TShiftState;
begin
  Result := FVisible;
  if not Result then Exit;
  OtherButtons := Shift * [ssLeft, ssRight, ssMiddle];
  case Button of
    mbLeft: OtherButtons := OtherButtons - [ssLeft];
    mbRight: OtherButtons := OtherButtons - [ssRight];
    mbMiddle: OtherButtons := OtherButtons - [ssMiddle];
  end;
  if Assigned(GuiControlUnderMouse) then
  begin
    if GuiDragging then
      GuiDragging := False
    else if OtherButtons = [] then
      GuiControlUnderMouse.InternalMouseUp(Shift, Button, X, Y);
    Exit;
  end;
  for Index := GetCount - 1 downto 0 do
    if Get(Index) is TOSWBaseGuiControl then
      if TOSWBaseGuiControl(Get(Index)).MouseUp(Sender, Button, Shift, X, Y) then
        Exit;
  Result := (ceMouse in FInputOptions) and TestHit(X, Y);
  if Result then
  begin
    if GuiControlUnderMouse <> Self then InternalMouseEnter(Shift, X, Y);
    InternalMouseUp(Shift, Button, X, Y);
  end
  else if GuiControlUnderMouse = Self then
    InternalMouseLeave(Shift, X, Y);
end;
{ @end $86AA7C }

{ @routine $86AC1C TOSWBaseGuiTextControl_GetBitmapFontAlign }
function TOSWBaseGuiTextControl.GetBitmapFontAlign: TAlignment;
begin
  if FTextHAlign = halMiddle then
  begin
    Result := taCenter;
    Exit;
  end;
  if FTextHAlign = halRight then
    Result := taRightJustify
  else
    Result := taLeftJustify;
end;
{ @end $86AC1C }

{ @routine $86AC38 TOSWBaseGuiTextControl_GetBitmapFontLayout }
function TOSWBaseGuiTextControl.GetBitmapFontLayout: TOSWTextLayout;
begin
  Result := OSWCrossPlatform.tlTop;
end;
{ @end $86AC38 }

{ @routine $86AC3C TOSWBaseGuiTextControl_CalcStringRect }
procedure TOSWBaseGuiTextControl.CalcStringRect(const Text: AnsiString; var Width, Height: Integer);
var
  WideWidth, WideHeight: Single;
begin
  if Assigned(FWideFont) then
  begin
    {$IFDEF FPC}{$IFNDEF LINUX}
    if FWideFont.IsUnicode then
      FWideFont.WTextMetrics(AnsiACPToWide(Text), WideWidth, WideHeight)
    else
      FWideFont.TextMetrics(Text, WideWidth, WideHeight);
    {$ELSE}
    FWideFont.TextMetrics(Text, WideWidth, WideHeight);
    {$ENDIF}{$ELSE}
    FWideFont.TextMetrics(Text, WideWidth, WideHeight);
    {$ENDIF}
    Width := OSWGeometry.Round(WideWidth);
    Height := OSWGeometry.Round(WideHeight);
  end
  else if Assigned(FBitmapFont) then
    FBitmapFont.CalcStringRect(Text, Width, Height, FTextFormatted)
  else
  begin
    Width := 0;
    Height := 0;
  end;
end;
{ @end $86AC3C }

{ @routine $86ACB0 TOSWBaseGuiTextControl_Create }
constructor TOSWBaseGuiTextControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FColor := clrWhite;
  FBlinkColor := OSWTexture.clrBlack;
  FTextFormatted := False;
  FColorAttention := clrWhite;
  FColorInfo := clrWhite;
  FColorExtraInfo := clrWhite;
  FColorWarning := clrWhite;
end;
{ @end $86ACB0 }

{ @routine $86AD60 TOSWBaseGuiTextControl_InternalRender }
procedure TOSWBaseGuiTextControl.InternalRender(var RCI: TRenderContextInfo);
var
  TextBuffer: AnsiString; // TXEditControl uses the corresponding local for its caret text.
  Color: TVector4f;
  Bounds, PreviousClip: TRect;
  ClipText: Boolean;
begin
  if (FBitmapFont <> nil) or (FWideFont <> nil) then
  begin
    ClipText := (FLogicWidth > 0) and (FLogicHeight > 0);
    if ClipText then
    begin
      Bounds.Left := OSWGeometry.Round(FPosition.FCoords[0]);
      Bounds.Top := OSWGeometry.Round(FPosition.FCoords[1]);
      Bounds.Right := OSWGeometry.Round(FLogicWidth * FScreenScaleX + Bounds.Left);
      Bounds.Bottom := OSWGeometry.Round(FLogicHeight * FScreenScaleY + Bounds.Top);
      if ScissorModeCounter > 0 then
      begin
        PreviousClip := ScissorRect;
        if not Types.IntersectRect(Bounds, Bounds, PreviousClip) then Exit;
      end;
      PreviousClip := EnterScissorMode(Bounds, Scene);
    end;
    try
      if (gbmText in FBlinkOptions) and (gbmBlinkOn in FBlinkOptions) and GetIsBlinked then Color := FBlinkColor
      else Color := FColor;
      if FUseWideText then DoRenderTextW(RCI, 0, 0, Color, FWideText, -1, -1, nil)
      else DoRenderTextA(RCI, 0, 0, Color, FText, -1, -1, nil);
    finally
      if ClipText then ExitScissorMode(PreviousClip, Scene);
    end;
  end;
end;
{ @end $86AD60 }

{ @routine $86AF00 TOSWBaseGuiTextControl_Assign }
procedure TOSWBaseGuiTextControl.Assign(Source: TPersistent);
begin
  if Source is TOSWBaseGuiTextControl then
  begin
    inherited Assign(Source);
    with TOSWBaseGuiTextControl(Source) do
    begin
      Self.FText := FText;
      Self.FWideText := FWideText;
      Self.FUseWideText := FUseWideText;
      Self.FTextVAlign := FTextVAlign;
      Self.FTextHAlign := FTextHAlign;
      Self.FTextOffsetX := FTextOffsetX;
      Self.FTextOffsetY := FTextOffsetY;
      Self.FBitmapFont := FBitmapFont;
      Self.FWideFont := FWideFont;
      Self.FColor := FColor;
      Self.FBlinkColor := FBlinkColor;
      Self.FFont := FFont;
      Self.FTextFormatted := FTextFormatted;
      Self.FColorAttention := FColorAttention;
      Self.FColorInfo := FColorInfo;
      Self.FColorExtraInfo := FColorExtraInfo;
      Self.FColorWarning := FColorWarning;
    end;
  end;
end;
{ @end $86AF00 }

{ @scaffold TOSWBaseGuiTextControl_GetFontHeight }
function TOSWBaseGuiTextControl.GetFontHeight: Integer;
begin
  if FWideFont <> nil then Result := OSWGeometry.Round(FWideFont.FFontHeight)
  else if FBitmapFont <> nil then Result := FBitmapFont.FFontHeight
  else Result := -1;
end;
{ @endscaffold TOSWBaseGuiTextControl_GetFontHeight }

{ @routine $86B018 TOSWBaseGuiTextControl_DoRenderTextA }
procedure TOSWBaseGuiTextControl.DoRenderTextA(var RCI: TRenderContextInfo; X, Y: Single;
  Color: TVector4f; const Text: AnsiString; Width, Height: Integer;
  OnGlyph: TFontRenderCharCallBack);
var
  Position: TVector;
  TextWidth, TextHeight: Integer;
begin
  if Width < 0 then Width := FLogicWidth;
  if Height < 0 then Height := FLogicHeight;
  Color[3] := Color[3] * FEffectiveBlend;
  if FWideFont <> nil then
  begin
    case FTextVAlign of
      valTop:
        begin
          FWideFont.FAdjust.SetVert(vaTop);
          Position[1] := FTextOffsetY + Y;
        end;
      valBottom:
        begin
          FWideFont.FAdjust.SetVert(vaBottom);
          Position[1] := Y - FTextOffsetY - Height;
        end;
    else
      FWideFont.FAdjust.SetVert(vaCenter);
      Position[1] := FTextOffsetY + Y - (Height div 2);
    end;
    case FTextHAlign of
      halLeft:
        begin
          FWideFont.FAdjust.SetHorz(haLeft);
          Position[0] := FTextOffsetX + X;
        end;
      halRight:
        begin
          FWideFont.FAdjust.SetHorz(haRight);
          Position[0] := X - FTextOffsetX + Width;
        end;
    else
      FWideFont.FAdjust.SetHorz(haCenter);
      Position[0] := FTextOffsetX + X + (Width div 2);
    end;
    Position[2] := 0;
    Position[3] := 0;
    FWideFont.FTextColor := Color;
    {$IFDEF FPC}{$IFNDEF LINUX}
    if FWideFont.IsUnicode then
      FWideFont.WTextRender2D(RCI, AnsiACPToWide(Text), Position)
    else
      FWideFont.ATextRender2D(RCI, Text, Position);
    {$ELSE}
    FWideFont.ATextRender2D(RCI, Text, Position);
    {$ENDIF}{$ELSE}
    FWideFont.ATextRender2D(RCI, Text, Position);
    {$ENDIF}
  end
  else if FBitmapFont <> nil then
  begin
    FBitmapFont.CalcStringRect(Text, TextWidth, TextHeight, FTextFormatted);
    case FTextVAlign of
      valTop: Position[1] := FTextOffsetY + Y;
      valBottom: Position[1] := Y - FTextOffsetY - Height + TextHeight;
    else
      Position[1] := FTextOffsetY + Y - ((Height - TextHeight) div 2);
    end;
    case FTextHAlign of
      halLeft: Position[0] := FTextOffsetX + X;
      halRight: Position[0] := X - FTextOffsetX + Width;
    else
      Position[0] := FTextOffsetX + X + (Width div 2);
    end;
    Position[2] := 0;
    Position[3] := 0;
    if FTextHAlign = halMiddle then
      FBitmapFont.RenderString(RCI, Text, taCenter, OSWCrossPlatform.tlTop, Color, FTextFormatted,
        FColorAttention, FColorInfo, FColorExtraInfo, FColorWarning, @Position, OnGlyph)
    else if FTextHAlign = halRight then
      FBitmapFont.RenderString(RCI, Text, taRightJustify, OSWCrossPlatform.tlTop, Color, FTextFormatted,
        FColorAttention, FColorInfo, FColorExtraInfo, FColorWarning, @Position, OnGlyph)
    else
      FBitmapFont.RenderString(RCI, Text, taLeftJustify, OSWCrossPlatform.tlTop, Color, FTextFormatted,
        FColorAttention, FColorInfo, FColorExtraInfo, FColorWarning, @Position, OnGlyph);
  end;
end;
{ @end $86B018 }

{ @routine $86B35C TOSWBaseGuiTextControl_DoRenderTextW }
procedure TOSWBaseGuiTextControl.DoRenderTextW(var RCI: TRenderContextInfo; X, Y: Single;
  Color: TVector4f; const Text: WideString; Width, Height: Integer;
  OnGlyph: TFontRenderCharCallBack);
var
  Position: TVector;
  TextWidth, TextHeight: Integer;
  AnsiText: AnsiString;
begin
  if Width < 0 then Width := FLogicWidth;
  if Height < 0 then Height := FLogicHeight;
  Color[3] := Color[3] * FEffectiveBlend;
  if FWideFont <> nil then
  begin
    case FTextVAlign of
      valTop:
        begin
          FWideFont.FAdjust.SetVert(vaTop);
          Position[1] := FTextOffsetY + Y;
        end;
      valBottom:
        begin
          FWideFont.FAdjust.SetVert(vaBottom);
          Position[1] := Y - FTextOffsetY - Height;
        end;
    else
      FWideFont.FAdjust.SetVert(vaCenter);
      Position[1] := FTextOffsetY + Y - (Height div 2);
    end;
    case FTextHAlign of
      halLeft:
        begin
          FWideFont.FAdjust.SetHorz(haLeft);
          Position[0] := FTextOffsetX + X;
        end;
      halRight:
        begin
          FWideFont.FAdjust.SetHorz(haRight);
          Position[0] := X - FTextOffsetX + Width;
        end;
    else
      FWideFont.FAdjust.SetHorz(haCenter);
      Position[0] := FTextOffsetX + X + (Width div 2);
    end;
    Position[2] := 0;
    Position[3] := 0;
    FWideFont.FTextColor := Color;
    FWideFont.WTextRender2D(RCI, Text, Position);
  end
  else if FBitmapFont <> nil then
  begin
    {$IFDEF FPC}{$IFNDEF LINUX}
    AnsiText := WideToAnsiACP(Text);
    {$ELSE}
    AnsiText := Text;
    {$ENDIF}{$ELSE}
    AnsiText := Text;
    {$ENDIF}
    FBitmapFont.CalcStringRect(AnsiText, TextWidth, TextHeight, FTextFormatted);
    case FTextVAlign of
      valTop: Position[1] := FTextOffsetY + Y;
      valBottom: Position[1] := Y - FTextOffsetY - Height + TextHeight;
    else
      Position[1] := FTextOffsetY + Y - ((Height - TextHeight) div 2);
    end;
    case FTextHAlign of
      halLeft: Position[0] := FTextOffsetX + X;
      halRight: Position[0] := X - FTextOffsetX + Width;
    else
      Position[0] := FTextOffsetX + X + (Width div 2);
    end;
    Position[2] := 0;
    Position[3] := 0;
    if FTextHAlign = halMiddle then
      FBitmapFont.RenderString(RCI, AnsiText, taCenter, OSWCrossPlatform.tlTop, Color, FTextFormatted,
        FColorAttention, FColorInfo, FColorExtraInfo, FColorWarning, @Position, OnGlyph)
    else if FTextHAlign = halRight then
      FBitmapFont.RenderString(RCI, AnsiText, taRightJustify, OSWCrossPlatform.tlTop, Color, FTextFormatted,
        FColorAttention, FColorInfo, FColorExtraInfo, FColorWarning, @Position, OnGlyph)
    else
      FBitmapFont.RenderString(RCI, AnsiText, taLeftJustify, OSWCrossPlatform.tlTop, Color, FTextFormatted,
        FColorAttention, FColorInfo, FColorExtraInfo, FColorWarning, @Position, OnGlyph);
  end;
end;
{ @end $86B35C }

{ @routine $86B70C TOSWBaseGuiTextControl_LoadFromBinStream }
procedure TOSWBaseGuiTextControl.LoadFromBinStream(Stream: TStream);
var
  Count: Integer;
begin
  if Assigned(Stream) then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(Count, SizeOf(Count));
    if Count < 0 then Count := 0;
    SetLength(FText, Count);
    if Count > 0 then
      Stream.Read(FText[1], Count);
    Stream.Read(FTextVAlign, SizeOf(FTextVAlign));
    Stream.Read(FTextHAlign, SizeOf(FTextHAlign));
    Stream.Read(FTextOffsetX, SizeOf(FTextOffsetX));
    Stream.Read(FTextOffsetY, SizeOf(FTextOffsetY));
    Stream.Read(FColor, SizeOf(FColor));
    Stream.Read(FBlinkColor, SizeOf(FBlinkColor));
    Stream.Read(FTextFormatted, SizeOf(FTextFormatted));
    Stream.Read(FColorAttention, SizeOf(FColorAttention));
    Stream.Read(FColorInfo, SizeOf(FColorInfo));
    Stream.Read(FColorExtraInfo, SizeOf(FColorExtraInfo));
    Stream.Read(FColorWarning, SizeOf(FColorWarning));
  end;
end;
{ @end $86B70C }

{ @routine $86B824 TOSWBaseGuiTextControl_LoadFromStruct }
procedure TOSWBaseGuiTextControl.LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean);
begin
  if Assigned(Parser) then
  begin
    if Reset then
    begin
      FTextVAlign := valTop;
      FTextHAlign := halLeft;
      FTextOffsetX := 0;
      FTextOffsetY := 0;
      FText := '';
      FColor := clrWhite;
      FBlinkColor := OSWTexture.clrBlack;
    end;

    inherited LoadFromStruct(Parser, Reset);
    FTextHAlign := TOSWHAlign(GetEnumByName(cTOSWHAlign, Parser.ReadAsString('TextHAlign', ''), Ord(FTextHAlign)));
    FTextVAlign := TOSWVAlign(GetEnumByName(cTOSWVAlign, Parser.ReadAsString('TextVAlign', ''), Ord(FTextVAlign)));
    FTextOffsetX := Parser.ReadAsInteger('TextOffsetX', FTextOffsetX);
    FTextOffsetY := Parser.ReadAsInteger('TextOffsetY', FTextOffsetY);
    FText := Parser.ReadAsString('Caption', FText);
    FColor := Parser.ReadAsColor('TextColor', FColor, 4);
    FBlinkColor := Parser.ReadAsColor('TextBlinkColor', FBlinkColor, 4);
    FFont := Parser.ReadAsString('FontName', FFont);
    FTextFormatted := Parser.ReadAsBoolean('Formatted', FTextFormatted);
    FColorAttention := Parser.ReadAsColor('FormatColAtt', FColorAttention, 4);
    FColorInfo := Parser.ReadAsColor('FormatColInf', FColorInfo, 4);
    FColorExtraInfo := Parser.ReadAsColor('FormatColExt', FColorExtraInfo, 4);
    FColorWarning := Parser.ReadAsColor('FormatColWar', FColorWarning, 4);
  end;
end;
{ @end $86B824 }

{ @routine $86BBE8 TOSWBaseGuiTextControl_SaveToBinStream }
procedure TOSWBaseGuiTextControl.SaveToBinStream(Stream: TStream);
var
  Count: Integer;
begin
  if Assigned(Stream) then
  begin
    inherited SaveToBinStream(Stream);
    Count := Length(FText);
    Stream.Write(Count, SizeOf(Count));
    if Count > 0 then
      Stream.Write(FText[1], Count);
    Stream.Write(FTextVAlign, SizeOf(FTextVAlign));
    Stream.Write(FTextHAlign, SizeOf(FTextHAlign));
    Stream.Write(FTextOffsetX, SizeOf(FTextOffsetX));
    Stream.Write(FTextOffsetY, SizeOf(FTextOffsetY));
    Stream.Write(FColor, SizeOf(FColor));
    Stream.Write(FBlinkColor, SizeOf(FBlinkColor));
    Stream.Write(FTextFormatted, SizeOf(FTextFormatted));
    Stream.Write(FColorAttention, SizeOf(FColorAttention));
    Stream.Write(FColorInfo, SizeOf(FColorInfo));
    Stream.Write(FColorExtraInfo, SizeOf(FColorExtraInfo));
    Stream.Write(FColorWarning, SizeOf(FColorWarning));
  end;
end;
{ @end $86BBE8 }

{ @routine $86BD00 TOSWBaseGuiTextControl_SaveToStruct }
procedure TOSWBaseGuiTextControl.SaveToStruct(Parser: TOSWParserStruct);
begin
  if not Assigned(Parser) then Exit;
  inherited SaveToStruct(Parser);
  Parser.WriteAsString('TextVAlign', cTOSWVAlign[FTextVAlign]);
  Parser.WriteAsString('TextHAlign', cTOSWHAlign[FTextHAlign]);
  Parser.WriteAsInteger('TextOffsetX', FTextOffsetX);
  Parser.WriteAsInteger('TextOffsetY', FTextOffsetY);
  Parser.WriteAsString('Caption', FText);
  Parser.WriteAsColor('TextColor', FColor, 4);
  Parser.WriteAsColor('TextBlinkColor', FBlinkColor, 4);
  Parser.WriteAsString('FontName', FFont);
  Parser.WriteAsBoolean('Formatted', FTextFormatted);
  Parser.WriteAsColor('FormatColAtt', FColorAttention, 4);
  Parser.WriteAsColor('FormatColInf', FColorInfo, 4);
  Parser.WriteAsColor('FormatColExt', FColorExtraInfo, 4);
  Parser.WriteAsColor('FormatColWar', FColorWarning, 4);
end;
{ @end $86BD00 }

{ @routine $86BF38 TOSWBaseGuiTextControl_SetBitmapFont }
procedure TOSWBaseGuiTextControl.SetBitmapFont(Value: TOSWCustomBitmapFont);
begin
  FBitmapFont := Value;
end;
{ @end $86BF38 }

{ @routine $86BF40 TOSWBaseGuiTextControl_SetVectorFont }
procedure TOSWBaseGuiTextControl.SetVectorFont(Value: TOSWSpaceText2D);
begin
  FWideFont := Value;
end;
{ @end $86BF40 }

{ @routine $86BF48 TOSWBaseGuiTextControl_SetCaption }
procedure TOSWBaseGuiTextControl.SetCaption(const Value: AnsiString);
begin
  FText := Value;
  FUseWideText := False;
end;
{ @end $86BF48 }

{ @routine $86BF68 TOSWBaseGuiTextControl_SetWideCaption }
procedure TOSWBaseGuiTextControl.SetWideCaption(const Value: WideString);
begin
  FWideText := Value;
  FUseWideText := True;
end;
{ @end $86BF68 }

{ @routine $86BF88 TOSWDummyGuiControl_DoSelfInternalRender }
procedure TOSWDummyGuiControl.DoSelfInternalRender(var RCI: TRenderContextInfo);
begin
end;
{ @end $86BF88 }

{ @routine $86BF8C TOSWImageGuiControl_Create }
constructor TOSWImageGuiControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMaterial := TOSWMaterial.Create(nil);
  FMaterial.RegUserEnabled := False;
  FMaterial.NotifyTexEnabled := False;
  FFadeOptions := [];
  FFadeAutoDestroy := False;
  FFadeTime := 0;
  FFreezeTime := 0;
  FFadeCount := 1;
  FOnFadeIn := nil;
  FOnFadeOut := nil;
  FOnFreeze := nil;
  FFadeStarted := False;
  FTileScaleX := 1;
  FTileScaleY := 1;
  FTileOffsetX := 0;
  FTileOffsetY := 0;
  FImageOffsetX := 0;
  FImageOffsetY := 0;
end;
{ @end $86BF8C }

{ @routine $86C080 TOSWImageGuiControl_Destroy }
destructor TOSWImageGuiControl.Destroy;
begin
  FMaterial.Free;
  inherited Destroy;
end;
{ @end $86C080 }

{ @routine $86C0B0 TOSWImageGuiControl_Assign }
procedure TOSWImageGuiControl.Assign(Source: TPersistent);
begin
  if Source is TOSWImageGuiControl then
  begin
    with TOSWImageGuiControl(Source) do
    begin
      Self.FTileScaleX := FTileScaleX;
      Self.FTileScaleY := FTileScaleY;
      Self.FTileOffsetX := FTileOffsetX;
      Self.FTileOffsetY := FTileOffsetY;
      Self.FImageOffsetX := FImageOffsetX;
      Self.FImageOffsetY := FImageOffsetY;
      Self.SetMaterialName(GetMaterialName);
    end;
    inherited Assign(Source);
  end
  else
    inherited Assign(Source);
end;
{ @end $86C0B0 }

{ @routine $86C174 TOSWImageGuiControl_LoadFromBinStream }
procedure TOSWImageGuiControl.LoadFromBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FFadeOptions, SizeOf(FFadeOptions));
    Stream.Read(FFadeAutoDestroy, SizeOf(FFadeAutoDestroy));
    Stream.Read(FFadeTime, SizeOf(FFadeTime));
    Stream.Read(FFreezeTime, SizeOf(FFreezeTime));
    Stream.Read(FTileScaleX, SizeOf(FTileScaleX));
    Stream.Read(FTileScaleY, SizeOf(FTileScaleY));
    Stream.Read(FTileOffsetX, SizeOf(FTileOffsetX));
    Stream.Read(FTileOffsetY, SizeOf(FTileOffsetY));
    Stream.Read(FImageOffsetX, SizeOf(FImageOffsetX));
    Stream.Read(FImageOffsetY, SizeOf(FImageOffsetY));
  end;
end;
{ @end $86C174 }

{ @routine $86C244 TOSWImageGuiControl_LoadFromStruct }
procedure TOSWImageGuiControl.LoadFromStruct(Parser: TOSWParserStruct; Reset: Boolean);
var
  UnusedPoint: TPoint;
begin
  if Assigned(Parser) then
  begin
    if Reset then
    begin
      FFadeOptions := [];
      FFadeAutoDestroy := False;
      FFadeTime := 0;
      FFreezeTime := 0;
      FTileScaleX := 1;
      FTileScaleY := 1;
      FTileOffsetX := 0;
      FTileOffsetY := 0;
      FImageOffsetX := 0;
      FImageOffsetY := 0;
      SetMaterialName('');
    end;

    inherited LoadFromStruct(Parser, Reset);
    Parser.ReadAsEnumerate('FadeOptions', cTOSWFadeOption, FFadeOptions, SizeOf(FFadeOptions));
    FFadeAutoDestroy := Parser.ReadAsBoolean('FadeAutoDestroy', FFadeAutoDestroy);
    FFadeTime := Parser.ReadAsSingle('FadeTime', FFadeTime);
    FFreezeTime := Parser.ReadAsSingle('FadeFreezeTime', FFreezeTime);
    FTileScaleX := Parser.ReadAsSingle('TileScaleX', FTileScaleX);
    FTileScaleY := Parser.ReadAsSingle('TileScaleY', FTileScaleY);
    FTileOffsetX := Parser.ReadAsInteger('TileOffsetX', FTileOffsetX);
    FTileOffsetY := Parser.ReadAsInteger('TileOffsetY', FTileOffsetY);
    FImageOffsetX := Parser.ReadAsInteger('MatOffsetX', FImageOffsetX);
    FImageOffsetY := Parser.ReadAsInteger('MatOffsetY', FImageOffsetY);
    SetMaterialName(Parser.ReadAsString('MaterialName', GetMaterialName));
  end;
end;
{ @end $86C244 }

{ @routine $86C514 TOSWImageGuiControl_SaveToBinStream }
procedure TOSWImageGuiControl.SaveToBinStream(Stream: TStream);
begin
  if Assigned(Stream) then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FFadeOptions, SizeOf(FFadeOptions));
    Stream.Write(FFadeAutoDestroy, SizeOf(FFadeAutoDestroy));
    Stream.Write(FFadeTime, SizeOf(FFadeTime));
    Stream.Write(FFreezeTime, SizeOf(FFreezeTime));
    Stream.Write(FTileScaleX, SizeOf(FTileScaleX));
    Stream.Write(FTileScaleY, SizeOf(FTileScaleY));
    Stream.Write(FTileOffsetX, SizeOf(FTileOffsetX));
    Stream.Write(FTileOffsetY, SizeOf(FTileOffsetY));
    Stream.Write(FImageOffsetX, SizeOf(FImageOffsetX));
    Stream.Write(FImageOffsetY, SizeOf(FImageOffsetY));
  end;
end;
{ @end $86C514 }

{ @routine $86C5E4 TOSWImageGuiControl_SaveToStruct }
procedure TOSWImageGuiControl.SaveToStruct(Parser: TOSWParserStruct);
begin
  if Assigned(Parser) then
  begin
    inherited SaveToStruct(Parser);
    Parser.WriteAsEnumerate('FadeOptions', cTOSWFadeOption, FFadeOptions, SizeOf(FFadeOptions));
    Parser.WriteAsBoolean('FadeAutoDestroy', FFadeAutoDestroy);
    Parser.WriteAsSingle('FadeTime', FFadeTime);
    Parser.WriteAsSingle('FadeFreezeTime', FFreezeTime);
    Parser.WriteAsSingle('TileScaleX', FTileScaleX);
    Parser.WriteAsSingle('TileScaleY', FTileScaleY);
    Parser.WriteAsInteger('TileOffsetX', FTileOffsetX);
    Parser.WriteAsInteger('TileOffsetY', FTileOffsetY);
    Parser.WriteAsInteger('MatOffsetX', FImageOffsetX);
    Parser.WriteAsInteger('MatOffsetY', FImageOffsetY);
    Parser.WriteAsString('MaterialName', GetMaterialName);
  end;
end;
{ @end $86C5E4 }

{ @routine $86C7F0 TOSWImageGuiControl_PrepareLoad }
procedure TOSWImageGuiControl.PrepareLoad;
begin
  if Assigned(FMaterial.LibMaterial) and
     not FMaterial.LibMaterial.Material.GetTexture.Disabled then
    FMaterial.LibMaterial.Material.GetTexture.GetHandle;
  inherited PrepareLoad;
end;
{ @end $86C7F0 }

{ @routine $86C830 TOSWImageGuiControl_SetMaterialLibrary }
procedure TOSWImageGuiControl.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  FMaterial.SetMaterialLibrary(Value);
end;
{ @end $86C830 }

{ @routine $86C83C TOSWImageGuiControl_DoOnAfterFadeFreeze }
procedure TOSWImageGuiControl.DoOnAfterFadeFreeze;
begin
  if Assigned(FOnFreeze) then
    FOnFreeze(Self);
end;
{ @end $86C83C }

{ @routine $86C85C TOSWImageGuiControl_DoOnAfterFadeIn }
procedure TOSWImageGuiControl.DoOnAfterFadeIn;
begin
  if Assigned(FOnFadeIn) then
    FOnFadeIn(Self);
end;
{ @end $86C85C }

{ @routine $86C87C TOSWImageGuiControl_DoOnAfterFadeOut }
procedure TOSWImageGuiControl.DoOnAfterFadeOut;
begin
  if Assigned(FOnFadeOut) then
    FOnFadeOut(Self);
end;
{ @end $86C87C }

{ @routine $86C89C TOSWImageGuiControl_GetMaterialName }
function TOSWImageGuiControl.GetMaterialName: AnsiString;
begin
  Result := FMaterial.LibMaterialName;
end;
{ @end $86C89C }

{ @routine $86C8B8 TOSWImageGuiControl_SetMaterialName }
procedure TOSWImageGuiControl.SetMaterialName(const Value: AnsiString);
begin
  FMaterial.SetLibMaterialName(Value);
end;
{ @end $86C8B8 }

{ @routine $86C8C4 TOSWImageGuiControl_GetMaterialLibrary }
function TOSWImageGuiControl.GetMaterialLibrary: TOSWMaterialLibrary;
begin
  Result := FMaterial.MaterialLibrary;
end;
{ @end $86C8C4 }

function TOSWImageGuiControl.GetLibMaterial: TOSWLibMaterial;
begin
  Result := FMaterial.LibMaterial;
end;

{ @routine $86C8D0 TOSWImageGuiControl_SetLibMaterial }
procedure TOSWImageGuiControl.SetLibMaterial(Value: TOSWLibMaterial);
begin
  FMaterial.SetCurrentLibMaterial(Value);
end;
{ @end $86C8D0 }

{ @routine $86C8DC TOSWImageGuiControl_DoProgress }
procedure TOSWImageGuiControl.DoProgress(const Times: TProgressTimes);
begin
  inherited DoProgress(Times);
  if FFadeStarted then
  begin
    case FFadePhase of
      foIn:
        if FFadeTime > 0 then
        begin
          FFadeProgress := FFadeProgress + Times.DeltaTime / FFadeTime;
          if FFadeProgress >= 1 then
            UpdateFadeState;
        end
        else
          UpdateFadeState;
      foFreeze:
        if FFreezeTime > 0 then
        begin
          FFadeProgress := FFadeProgress + Times.DeltaTime;
          if FFadeProgress >= FFreezeTime then
            UpdateFadeState;
        end
        else
          UpdateFadeState;
      foOut:
        if FFadeTime > 0 then
        begin
          FFadeProgress := FFadeProgress - Times.DeltaTime / FFadeTime;
          if FFadeProgress <= 0 then
            UpdateFadeState;
        end
        else
          UpdateFadeState;
    end;
    if not FFadeStarted and FFadeAutoDestroy then
      Free;
  end;
end;
{ @end $86C8DC }

{ @routine $86CA14 TOSWImageGuiControl_DrawImageRect }
procedure TOSWImageGuiControl.DrawImageRect(var RCI: TRenderContextInfo;
  Material: TOSWLibMaterial; Color: TVector4f; X, Y, Width, Height: Single);
var
  DrawColor: TVector4f;
  Fading: Boolean;
begin
  Material.Apply(RCI);
  Fading := FFadeStarted and (FFadePhase <> foFreeze);
  if Fading or (FEffectiveBlend < 1 - EPSILON) then
  begin
    RCI.States.SetGLState(stBlend);
    RCI.States.SetGLState(stAlphaTest);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
    RCI.States.SetGLColorMaterial(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
    if FUseUserColor then DrawColor := FUserColor
    else DrawColor := Material.Material.FrontProperties.Diffuse.Channels;
    if Fading then FEffectiveBlend := FEffectiveBlend * FFadeProgress;
    DrawColor[3] := DrawColor[3] * FEffectiveBlend;
    glColor4fv(@DrawColor);
  end
  else if FUseUserColor then
  begin
    RCI.States.SetGLColorMaterial(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
    glColor4fv(@FUserColor);
  end;
  glBegin(GL_QUADS);
  glTexCoord2f(0, 0);
  glVertex2f(X, Y);
  glTexCoord2f(0, -1);
  glVertex2f(X, Y - Height);
  glTexCoord2f(1, -1);
  glVertex2f(X + Width, Y - Height);
  glTexCoord2f(1, 0);
  glVertex2f(X + Width, Y);
  glEnd;
  Material.UnApply(RCI);
end;
{ @end $86CA14 }

{ @routine $86CBD8 TOSWImageGuiControl_BeginInstance }
procedure TOSWImageGuiControl.BeginInstance(var RCI: TRenderContextInfo);
begin
  glMatrixMode(GL_PROJECTION);
  glLoadIdentity;
  glOrtho(0, RCI.ViewportSize.cx, 0, RCI.ViewportSize.cy, -1, 1);
  glMatrixMode(GL_MODELVIEW);
  glLoadIdentity;
  FMaterial.Apply(RCI);
  RCI.States.SetGLState(stColorMaterial);
  RCI.States.SetGLState(stBlend);
  RCI.States.SetGLState(stAlphaTest);
  RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  RCI.States.SetGLColorMaterial(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
  glBegin(GL_QUADS);
end;
{ @end $86CBD8 }

{ @routine $86CC80 TOSWImageGuiControl_DoInstance }
procedure TOSWImageGuiControl.DoInstance(var RCI: TRenderContextInfo);
var
  Color: TVector4f;
  PositionX, PositionY: Single;
  Fading: Boolean;
begin
  if FUseUserColor then Color := FUserColor
  else if FMaterial.LibMaterial <> nil then
    Color := FMaterial.LibMaterial.Material.FrontProperties.Diffuse.Channels
  else
    Color := FMaterial.FrontProperties.Diffuse.Channels;
  Fading := FFadeStarted and (FFadePhase <> foFreeze);
  if Boolean(Fading) or (FEffectiveBlend < 1 - EPSILON) then
  begin
    if Boolean(Fading) then FEffectiveBlend := FEffectiveBlend * FFadeProgress;
    Color[3] := Color[3] * FEffectiveBlend;
  end;
  PositionX := FPosition.FCoords[0];
  PositionY := RCI.ViewportSize.cy - FPosition.FCoords[1];
  glColor4fv(@Color);
  glTexCoord2f(FTileOffsetX, FTileOffsetY);
  glVertex2f(FImageOffsetX * FScreenScaleX + PositionX, PositionY - FImageOffsetY * FScreenScaleY);
  glColor4fv(@Color);
  glTexCoord2f(FTileOffsetX, FTileOffsetY - FTileScaleY);
  glVertex2f(FImageOffsetX * FScreenScaleX + PositionX,
    PositionY - (FHeight + FImageOffsetY) * FScreenScaleY);
  glColor4fv(@Color);
  glTexCoord2f(FTileOffsetX + FTileScaleX, FTileOffsetY - FTileScaleY);
  glVertex2f((FImageOffsetX + FWidth) * FScreenScaleX + PositionX,
    PositionY - (FHeight + FImageOffsetY) * FScreenScaleY);
  glColor4fv(@Color);
  glTexCoord2f(FTileOffsetX + FTileScaleX, FTileOffsetY);
  glVertex2f((FWidth + FImageOffsetX) * FScreenScaleX + PositionX,
    PositionY - FImageOffsetY * FScreenScaleY);
end;
{ @end $86CC80 }

{ @routine $86CF18 TOSWImageGuiControl_EndInstance }
procedure TOSWImageGuiControl.EndInstance(var RCI: TRenderContextInfo);
begin
  glEnd;
  FMaterial.UnApply(RCI);
  RCI.States.UnSetGLState(stColorMaterial);
  RCI.States.UnSetGLState(stBlend);
  RCI.States.UnSetGLState(stAlphaTest);
  RCI.States.ResetGLMaterialColors;
end;
{ @end $86CF18 }

{ @routine $86CF5C TOSWImageGuiControl_InternalRenderImage }
procedure TOSWImageGuiControl.InternalRenderImage(var RCI: TRenderContextInfo);
var
  Color: TVector4f;
  Fading: Boolean;
begin
  FMaterial.Apply(RCI);
  Fading := FFadeStarted and (FFadePhase <> foFreeze);
  if Fading or (FEffectiveBlend < 1 - EPSILON) then
  begin
    RCI.States.SetGLState(stBlend);
    RCI.States.SetGLState(stAlphaTest);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
    RCI.States.SetGLColorMaterial(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
    if FUseUserColor then Color := FUserColor
    else
    begin
      if FMaterial.LibMaterial <> nil then
        Color := FMaterial.LibMaterial.Material.FrontProperties.Diffuse.Channels
      else
        Color := FMaterial.FrontProperties.Diffuse.Channels;
    end;
    if Fading then FEffectiveBlend := FEffectiveBlend * FFadeProgress;
    Color[3] := Color[3] * FEffectiveBlend;
    glColor4fv(@Color);
  end
  else if FUseUserColor then
  begin
    RCI.States.SetGLColorMaterial(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
    glColor4fv(@FUserColor);
  end;
  glBegin(GL_QUADS);
  glTexCoord2f(FTileOffsetX, FTileOffsetY);
  glVertex2f(FImageOffsetX, -FImageOffsetY);
  glTexCoord2f(FTileOffsetX, FTileOffsetY - FTileScaleY);
  glVertex2f(FImageOffsetX, -(FHeight + FImageOffsetY));
  glTexCoord2f(FTileOffsetX + FTileScaleX, FTileOffsetY - FTileScaleY);
  glVertex2f(FImageOffsetX + FWidth, -(FHeight + FImageOffsetY));
  glTexCoord2f(FTileOffsetX + FTileScaleX, FTileOffsetY);
  glVertex2f(FWidth + FImageOffsetX, -FImageOffsetY);
  glEnd;
  FMaterial.UnApply(RCI);
end;
{ @end $86CF5C }

{ @routine $86D218 TOSWImageGuiControl_InternalRender }
procedure TOSWImageGuiControl.InternalRender(var RCI: TRenderContextInfo);
var
  Color: TVector4f;
begin
  if GuiInstancePools.Mode = ipmPrepare then
    GuiInstancePools.AddInstance(FMaterial.LibMaterial, Self)
  else InternalRenderImage(RCI);
  if ((FBitmapFont <> nil) or (FWideFont <> nil)) and ((FText <> '') or (FWideText <> '')) then
  begin
    if (gbmText in FBlinkOptions) and (gbmBlinkOn in FBlinkOptions) and GetIsBlinked then Color := FBlinkColor
    else Color := FColor;
    if FUseWideText then DoRenderTextW(RCI, 0, 0, Color, FWideText, -1, -1, nil)
    else DoRenderTextA(RCI, 0, 0, Color, FText, -1, -1, nil);
  end;
end;
{ @end $86D218 }

{ @routine $86D31C TOSWImageGuiControl_SetFadeStarted }
procedure TOSWImageGuiControl.SetFadeStarted(enabled: Boolean);
begin
  if enabled <> FFadeStarted then
  begin
    FFadeStarted := enabled;
    if FFadeStarted then
      if foIn in FFadeOptions then
      begin
        FFadeProgress := 0;
        FFadePhase := foIn;
      end
      else if foFreeze in FFadeOptions then
      begin
        FFadeProgress := 0;
        FFadePhase := foFreeze;
      end
      else if foOut in FFadeOptions then
      begin
        FFadeProgress := 1;
        FFadePhase := foOut;
      end
      else
        FFadeStarted := False;
  end;
end;
{ @end $86D31C }

{ @routine $86D388 TOSWImageGuiControl_UpdateFadeState }
procedure TOSWImageGuiControl.UpdateFadeState;
begin
  if FFadeStarted then
    case FFadePhase of
      foIn:
        begin
          DoOnAfterFadeIn;
          if FFadeStarted then
            if foFreeze in FFadeOptions then
            begin
              FFadeProgress := 0;
              FFadePhase := foFreeze;
            end
            else if foOut in FFadeOptions then
            begin
              FFadeProgress := 1;
              FFadePhase := foOut;
            end
            else
              FFadeStarted := False;
        end;
      foFreeze:
        begin
          DoOnAfterFadeFreeze;
          if FFadeStarted then
            if foOut in FFadeOptions then
            begin
              FFadeProgress := 1;
              FFadePhase := foOut;
            end
            else
              FFadeStarted := False;
        end;
      foOut:
        begin
          DoOnAfterFadeOut;
          if FFadeStarted then
          begin
            if FFadeCount > 0 then
            begin
              FFadeCount := FFadeCount - 1;
              FFadeStarted := FFadeCount > 0;
            end;
            if FFadeStarted then
            begin
              if foIn in FFadeOptions then
              begin
                FFadeProgress := 0;
                FFadePhase := foIn;
                Exit;
              end
              else if foFreeze in FFadeOptions then
              begin
                FFadeProgress := 0;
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
end;
{ @end $86D388 }

{ @routine $86D4D4 TOSWGuiHitMask_Create }
constructor TOSWGuiHitMask.Create;
begin
  Pixels := nil;
end;
{ @end $86D4D4 }

{ @routine $86D510 TOSWGuiHitMask_Destroy }
destructor TOSWGuiHitMask.Destroy;
begin
  Pixels := nil;
  inherited Destroy;
end;
{ @end $86D510 }

{ @routine $86D544 TOSWGuiHitMask_IsHit }
function TOSWGuiHitMask.IsHit(X, Y: Integer): Boolean;
begin
  if (X >= 0) and (X < Width) and (Y >= 0) and (Y < Height) then Result := Pixels[X][Y]
  else Result := False;
end;
{ @end $86D544 }

{ @routine $86D598 TOSWGuiHitMask_LoadMaskFromFile }
procedure TOSWGuiHitMask.LoadMaskFromFile(const FileName: AnsiString);
var
  Bitmap: TBitmap;
  Stream: TStream;
  X, Y: Integer;
begin
  Width := 0;
  Height := 0;
  Name := FileName;
  Bitmap := TBitmap.Create;
  Stream := nil;
  try
    Stream := CreateFileStream(FileName, fmOpenRead, False);
    Bitmap.LoadFromStream(Stream);
    SetLength(Pixels, Bitmap.Width, Bitmap.Height);
    for Y := Bitmap.Height - 1 downto 0 do
      for X := Bitmap.Width - 1 downto 0 do
        Pixels[X][Y] := (Bitmap.Canvas.Pixels[X, Y] and $FFFFFF) <> 0;
    Width := Bitmap.Width;
    Height := Bitmap.Height;
  finally
    Stream.Free;
    Bitmap.Free;
  end;
end;
{ @end $86D598 }

// @unit-initialization $86D76C
// @unit-finalization $86D6AC
initialization
  GuiControlUnderMouse := nil;
  FocusedGuiControl := nil;
  GuiClipDepth := 0;
  GuiClipBounds := Rect(0, 0, 0, 0);
  GuiClipWasEnabled := False;
  GuiHitMasks := TStringList.Create;
  GuiHitMasks.CaseSensitive := False;
  GuiHitMasks.Sorted := True;
  GuiInstancePools := TOSWInstancePoolCollection.Create;
  RegisterGuiClass(TOSWDummyGuiControl);
  RegisterGuiClass(TOSWBaseGuiControl);
  RegisterGuiClass(TOSWBaseGuiTextControl);
  RegisterGuiClass(TOSWImageGuiControl);
finalization
  ReleaseLibraryHitMask;
  GuiInstancePools.Free;
  if GuiControlClasses <> nil then
    GuiControlClasses.Free;

end.

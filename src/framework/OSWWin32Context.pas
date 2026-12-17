unit OSWWin32Context;

interface

uses OSWContext, Windows, Classes;

type
  PWin32PixelFormats = ^Integer;
  TCubeMapTargets = array[TOSWRenderTextureCubeMapTargetFace] of Integer;
  TPaletteEntries = packed record // @size $404
    Version: Word; // @offset $00
    Count: Word; // @offset $02
    Entries: array[0..255] of TPaletteEntry; // @offset $04
  end;

  TOSWWin32Context = class(TOSWContext) // @size $68
  private
    FRenderContext: HGLRC; // @offset $48
    FDeviceContext: TOSWDeviceContext; // @offset $4C
    FShareContext: TOSWWin32Context; // @offset $50
    FPbuffer: {$IFDEF CPUX86_64}PtrUInt{$ELSE}Integer{$ENDIF}; // @offset $54
    FPixelAttributes: array of Integer; // @offset $58
    FFloatPixelAttributes: array of Single; // @offset $5C
    FPbufferAttributes: array of Integer; // @offset $60
    FTemporaryContext: Boolean; // @offset $64
    {$IFDEF FPC}
    FTrackedWindow: HWND;
    {$ENDIF}
    procedure ClearPixelAttributes; // @addr $578038
    procedure AddPixelAttribute(Attribute, Value: Integer); // @addr $57805C
    procedure SetPixelAttribute(Attribute, Value: Integer); // @addr $5780A8
    procedure RemovePixelAttribute(Attribute: Integer); // @addr $5780E8
    procedure ClearFloatPixelAttributes; // @addr $578154
    procedure ClearPbufferAttributes; // @addr $578178
    procedure AddPbufferAttribute(Attribute, Value: Integer); // @addr $57819C
    procedure WindowDestroyed(Sender: TObject); // @addr $5781E8
    procedure ChooseAcceleratedFormats(Device: TOSWDeviceContext; MaxFormats: Integer; Formats: PWin32PixelFormats;
      var FormatCount: Cardinal; BufferCount: Integer); // @addr $578238
    procedure CreateNativeContext(Device: TOSWDeviceContext); // @addr $57853C
    procedure CreateTemporaryContext(Device: TOSWDeviceContext); // @addr $578B58
  public
    constructor Create; override; // @addr $577EB0 @slot $24
    destructor Destroy; override; // @addr $577EFC
    procedure DoRenderTextureBindTexImage; override; // @addr $578BC4 @slot $00
    procedure DoRenderTextureReleaseTexImage; override; // @addr $578C04 @slot $04
    procedure DoSetRenderTextureCubeMapTargetFace(Face: TOSWRenderTextureCubeMapTargetFace); override; // @addr $578C44 @slot $08
    procedure DoCreateContext(Device: TOSWDeviceContext); override; // @addr $578704 @slot $0C
    procedure DoCreateMemoryContext(Device: TOSWDeviceContext; Width, Height, BufferCount: Integer); override; // @addr $578C78 @slot $10
    function DoShareLists(Context: TOSWContext): Boolean; override; // @addr $5791AC @slot $14
    {$IFDEF FPC}
    function FindShareGroupPeer: TOSWWin32Context;
    {$ENDIF}
    procedure DoDestroyContext; override; // @addr $579248 @slot $18
    procedure DoActivate; override; // @addr $57930C @slot $1C
    procedure DoDeactivate; override; // @addr $579430 @slot $20
    function IsValid: Boolean; override; // @addr $579494 @slot $28
    procedure SwapBuffers; override; // @addr $57949C @slot $2C
    function RenderOutputDevice: TOSWDeviceContext; override; // @addr $5794B8 @slot $30
  end;

function TrackHookProc(Code: Integer; WParam: WPARAM; LParam: LPARAM): LRESULT; stdcall; // @addr $577BAC
procedure TrackWindow(Window: HWND; Callback: TNotifyEvent); // @addr $577C40
procedure UnTrackWindow(Window: HWND); // @addr $577CD4
function CreateUtilityWindow: HWND; // @addr $577DA8
// All native callers pass zero in EDX.
procedure ReadContextExtensions(Device: TOSWDeviceContext; Flags: Integer); // @addr $577E14
function CreateContextPalette(Device: TOSWDeviceContext; Descriptor: TPixelFormatDescriptor): HPALETTE; // @addr $577F24

implementation
// @unit-initialization $579518
// @unit-finalization $5794BC

uses SysUtils, Messages, OSWOpenGL, OSWOpenGLTokens;

resourcestring
  sIncompatibleContexts = 'Incompatible contexts';
  sDeleteContextFailed = 'Delete context failed';
  sContextActivationFailed = 'Context activation failed: %X, %s';
  sContextDeactivationFailed = 'Context deactivation failed';

const
  WGL_DRAW_TO_WINDOW_ARB = $2001;
  WGL_ACCELERATION_ARB = $2003;
  WGL_SUPPORT_OPENGL_ARB = $2010;
  WGL_DOUBLE_BUFFER_ARB = $2011;
  WGL_STEREO_ARB = $2012;
  WGL_PIXEL_TYPE_ARB = $2013;
  WGL_COLOR_BITS_ARB = $2014;
  WGL_ALPHA_BITS_ARB = $201B;
  WGL_ACCUM_BITS_ARB = $201D;
  WGL_DEPTH_BITS_ARB = $2022;
  WGL_STENCIL_BITS_ARB = $2023;
  WGL_AUX_BUFFERS_ARB = $2024;
  WGL_FULL_ACCELERATION_ARB = $2027;
  WGL_TYPE_RGBA_ARB = $202B;
  WGL_DRAW_TO_PBUFFER_ARB = $202D;
  WGL_SAMPLE_BUFFERS_ARB = $2041;
  WGL_SAMPLES_ARB = $2042;
  WGL_BIND_TO_TEXTURE_RGB_ARB = $2070;
  WGL_BIND_TO_TEXTURE_RGBA_ARB = $2071;
  WGL_TEXTURE_FORMAT_ARB = $2072;
  WGL_TEXTURE_TARGET_ARB = $2073;
  WGL_MIPMAP_TEXTURE_ARB = $2074;
  WGL_CUBE_MAP_FACE_ARB = $207C;
  WGL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB = $207D;
  WGL_FRONT_LEFT_ARB = $2083;
  WGL_CONTEXT_MAJOR_VERSION_ARB = $2091;
  WGL_CONTEXT_MINOR_VERSION_ARB = $2092;
  WGL_CONTEXT_FLAGS_ARB = $2094;
  WGL_CONTEXT_DEBUG_BIT_ARB = $0001;
  WGL_CONTEXT_PROFILE_MASK_ARB = $9126;
  WGL_CONTEXT_COMPATIBILITY_PROFILE_BIT_ARB = $0002;
  WGL_DEPTH_TEXTURE_FORMAT_NV = $20A5;
  WGL_TEXTURE_DEPTH_COMPONENT_NV = $20A6;
  WGL_DEPTH_COMPONENT_NV = $20A7;
  WGL_FLOAT_COMPONENTS_NV = $20B0;
  WGL_TYPE_RGBA_FLOAT_ARB = $21A0;
  GL_DONT_CARE = $1100;
  GL_FASTEST = $1101;
  GL_NICEST = $1102;
  GL_TEXTURE_CUBE_MAP_POSITIVE_X = $8515;
  GL_MULTISAMPLE_FILTER_HINT_NV = $8534;

var
  UseWindowDestroyHook: Boolean = True; // @addr $8F6F9C

const
  CubeMapTargets: TCubeMapTargets = ($8515, $8516, $8517, $8518, $8519, $851A); // @addr $8F6FA0
  PbufferTextureTargets: array[0..2] of Integer = ($2078, $2079, $207A); // @addr $8F6FB8
  PbufferTextureFormats: array[0..1] of Integer = ($2075, $2076); // @addr $8F6FC4

var
  HookCount: Integer; // @addr $903854
  HookWindows: array of HWND; // @addr $903858
  HookCallbacks: array of TNotifyEvent; // @addr $90385C
  WindowHook: HHOOK; // @addr $903860
  CachedPixelFormat: Integer; // @addr $903864
  CachedContextVendor: AnsiString; // @addr $903868
{$IFDEF FPC}
{$IFNDEF LINUX}
threadvar
  gActiveWglDC: TOSWDeviceContext;
  gActiveWglRC: Windows.HGLRC;
{$ENDIF}
{$ENDIF}

{ @routine $577BAC TrackHookProc }
function TrackHookProc(Code: Integer; WParam: WPARAM; LParam: LPARAM): LRESULT; stdcall;
var
  Index: Integer;
  WindowMessage: PCWPStruct;
begin
  if Code = HC_ACTION then
  begin
    WindowMessage := PCWPStruct(LParam);
    if WindowMessage^.Message = WM_DESTROY then
    begin
      Index := HookCount - 1;
      while Index >= 0 do
      begin
        if IsChild(WindowMessage^.hwnd, HookWindows[Index]) then
          HookCallbacks[Index](nil);
        Dec(Index);
        if Index >= HookCount then
          repeat Dec(Index) until Index < HookCount;
      end;
    end;
    CallNextHookEx(WindowHook, Code, WParam, LParam);
    Result := 0;
  end
  else
    Result := CallNextHookEx(WindowHook, Code, WParam, LParam);
end;
{ @end $577BAC }

{ @routine $577C40 TrackWindow }
procedure TrackWindow(Window: HWND; Callback: TNotifyEvent);
begin
  if not IsWindow(Window) then Exit;
  if HookCount = 0 then
    WindowHook := SetWindowsHookEx(WH_CALLWNDPROC, @TrackHookProc, 0, GetCurrentThreadId);
  Inc(HookCount);
  SetLength(HookWindows, HookCount);
  HookWindows[HookCount - 1] := Window;
  SetLength(HookCallbacks, HookCount);
  HookCallbacks[HookCount - 1] := Callback;
end;
{ @end $577C40 }

{ @routine $577CD4 UnTrackWindow }
procedure UnTrackWindow(Window: HWND);
var
  Index, WriteIndex: Integer;
begin
  {$IFDEF FPC}
  if HookCount <> 0 then
  begin
    WriteIndex := 0;
    for Index := 0 to HookCount - 1 do
      if (HookWindows[Index] <> Window) and IsWindow(HookWindows[Index]) then
      begin
        HookWindows[WriteIndex] := HookWindows[Index];
        HookCallbacks[WriteIndex] := HookCallbacks[Index];
        Inc(WriteIndex);
      end;
    if WriteIndex < HookCount then
    begin
      HookCount := WriteIndex;
      SetLength(HookWindows, HookCount);
      SetLength(HookCallbacks, HookCount);
      if (HookCount = 0) and (WindowHook <> 0) then
      begin
        UnhookWindowsHookEx(WindowHook);
        WindowHook := 0;
      end;
    end;
  end;
  {$ELSE}
  if IsWindow(Window) and (HookCount <> 0) then
  begin
    WriteIndex := 0;
    for Index := 0 to HookCount - 1 do
      if HookWindows[Index] <> Window then
      begin
        HookWindows[WriteIndex] := HookWindows[Index];
        HookCallbacks[WriteIndex] := HookCallbacks[Index];
        Inc(WriteIndex);
      end;
    Dec(HookCount);
    SetLength(HookWindows, HookCount);
    SetLength(HookCallbacks, HookCount);
    if HookCount = 0 then UnhookWindowsHookEx(WindowHook);
  end;
  {$ENDIF}
end;
{ @end $577CD4 }

var
  UtilityWindowClass: TWndClass = (Style: 0; lpfnWndProc: @DefWindowProc; cbClsExtra: 0; cbWndExtra: 0; hInstance: 0; hIcon: 0; hCursor: 0; hbrBackground: 0; lpszMenuName: nil; lpszClassName: 'OSWUtilWindow'); // @addr $8F6FCC

const
  AntiAliasingSamples: array[1..5] of Integer = (1, 2, 2, 4, 4); // @addr $8F6FF4
  WindowAttributeFlags: array[0..1] of Integer = (0, 1); // @addr $8F7008

var
  CubeMapAttributes: array[0..2] of Integer = (WGL_CUBE_MAP_FACE_ARB, 0, 0); // @addr $8F7010

{ @routine $577DA8 CreateUtilityWindow }
function CreateUtilityWindow: HWND;
var
  Existing: TWndClass;
begin
  UtilityWindowClass.hInstance := HInstance;
  if not Boolean(GetClassInfo(HInstance, UtilityWindowClass.lpszClassName, Existing)) then
    Windows.RegisterClass(UtilityWindowClass);
  Result := CreateWindowEx(WS_EX_TOOLWINDOW, UtilityWindowClass.lpszClassName, '', WS_POPUP, 0, 0, 0, 0,
    0, 0, HInstance, nil);
end;
{ @end $577DA8 }

{ @routine $577E14 ReadContextExtensions }
procedure ReadContextExtensions(Device: TOSWDeviceContext; Flags: Integer);
var
  PixelFormat: Integer;
begin
  PixelFormat := GetPixelFormat(Device);
  if PixelFormat <> CachedPixelFormat then
  begin
    if AnsiString(glGetString($1F00)) <> CachedContextVendor then
    begin
      ReadExtensions;
      ReadImplementationProperties;
      CachedContextVendor := glGetString($1F00);
    end
    else
    begin
      ReadWGLExtensions;
      ReadWGLImplementationProperties;
    end;
    CachedPixelFormat := PixelFormat;
  end;
end;
{ @end $577E14 }

{ @routine $577EB0 TOSWWin32Context_Create }
constructor TOSWWin32Context.Create;
begin
  inherited Create;
  ClearPixelAttributes;
  ClearFloatPixelAttributes;
  ClearPbufferAttributes;
end;
{ @end $577EB0 }

{ @routine $577EFC TOSWWin32Context_Destroy }
destructor TOSWWin32Context.Destroy;
begin
  inherited Destroy;
end;
{ @end $577EFC }

{ @routine $577F24 CreateContextPalette }
function CreateContextPalette(Device: TOSWDeviceContext; Descriptor: TPixelFormatDescriptor): HPALETTE;
var
  NumEntries, Index: Integer;
  Palette: TPaletteEntries;
  RedMask, GreenMask, BlueMask: Byte;
begin
  NumEntries := 1 shl Descriptor.cColorBits;
  Palette.Version := $300;
  Palette.Count := NumEntries;
  RedMask := (1 shl Descriptor.cRedBits) - 1;
  GreenMask := (1 shl Descriptor.cGreenBits) - 1;
  BlueMask := (1 shl Descriptor.cBlueBits) - 1;
  with Palette, Descriptor do
    for Index := 0 to NumEntries - 1 do
    begin
      Entries[Index].peRed := (((Index shr cRedShift) and RedMask) * 255) div RedMask;
      Entries[Index].peGreen := (((Index shr cGreenShift) and GreenMask) * 255) div GreenMask;
      Entries[Index].peBlue := (((Index shr cBlueShift) and BlueMask) * 255) div BlueMask;
      Entries[Index].peFlags := 0;
    end;
  Result := CreatePalette(PLogPalette(@Palette)^);
  if Result <> 0 then
  begin
    SelectPalette(Device, Result, False);
    RealizePalette(Device);
  end
  else
    RaiseLastOSError;
end;
{ @end $577F24 }

{ @routine $578038 TOSWWin32Context_ClearPixelAttributes }
procedure TOSWWin32Context.ClearPixelAttributes;
begin
  SetLength(FPixelAttributes, 1);
  FPixelAttributes[0] := 0;
end;
{ @end $578038 }

{ @routine $57805C TOSWWin32Context_AddPixelAttribute }
procedure TOSWWin32Context.AddPixelAttribute(Attribute, Value: Integer);
var
  Count: Integer;
begin
  Count := Length(FPixelAttributes);
  SetLength(FPixelAttributes, Count + 2);
  FPixelAttributes[Count - 1] := Attribute;
  FPixelAttributes[Count] := Value;
  FPixelAttributes[Count + 1] := 0;
end;
{ @end $57805C }

{ @routine $5780A8 TOSWWin32Context_SetPixelAttribute }
procedure TOSWWin32Context.SetPixelAttribute(Attribute, Value: Integer);
var
  Index: Integer;
begin
  Index := 0;
  while Index < Length(FPixelAttributes) do
  begin
    if FPixelAttributes[Index] = Attribute then
    begin
      FPixelAttributes[Index + 1] := Value;
      Exit;
    end;
    Inc(Index, 2);
  end;
  AddPixelAttribute(Attribute, Value);
end;
{ @end $5780A8 }

{ @routine $5780E8 TOSWWin32Context_RemovePixelAttribute }
procedure TOSWWin32Context.RemovePixelAttribute(Attribute: Integer);
var
  Index: Integer;
begin
  Index := 0;
  while Index < Length(FPixelAttributes) do
  begin
    if FPixelAttributes[Index] = Attribute then
    begin
      Inc(Index, 2);
      while Index < Length(FPixelAttributes) do
      begin
        FPixelAttributes[Index - 2] := FPixelAttributes[Index];
        Inc(Index);
      end;
      SetLength(FPixelAttributes, Length(FPixelAttributes) - 2);
      Exit;
    end;
    Inc(Index, 2);
  end;
end;
{ @end $5780E8 }

{ @routine $578154 TOSWWin32Context_ClearFloatPixelAttributes }
procedure TOSWWin32Context.ClearFloatPixelAttributes;
begin
  SetLength(FFloatPixelAttributes, 1);
  FFloatPixelAttributes[0] := 0;
end;
{ @end $578154 }

{ @routine $578178 TOSWWin32Context_ClearPbufferAttributes }
procedure TOSWWin32Context.ClearPbufferAttributes;
begin
  SetLength(FPbufferAttributes, 1);
  FPbufferAttributes[0] := 0;
end;
{ @end $578178 }

{ @routine $57819C TOSWWin32Context_AddPbufferAttribute }
procedure TOSWWin32Context.AddPbufferAttribute(Attribute, Value: Integer);
var
  Count: Integer;
begin
  Count := Length(FPbufferAttributes);
  SetLength(FPbufferAttributes, Count + 2);
  FPbufferAttributes[Count - 1] := Attribute;
  FPbufferAttributes[Count] := Value;
  FPbufferAttributes[Count + 1] := 0;
end;
{ @end $57819C }

{ @routine $5781E8 TOSWWin32Context_WindowDestroyed }
procedure TOSWWin32Context.WindowDestroyed(Sender: TObject);
begin
  DestroyContext;
end;
{ @end $5781E8 }

{ @routine $578238 TOSWWin32Context_ChooseAcceleratedFormats }
procedure TOSWWin32Context.ChooseAcceleratedFormats(Device: TOSWDeviceContext; MaxFormats: Integer; Formats: PWin32PixelFormats;
  var FormatCount: Cardinal; BufferCount: Integer);

  // @nested $5781F0 TryFormats
  procedure TryFormats; // @addr $5781F0
  begin
    {$IFDEF FPC}
    if not Assigned(wglChoosePixelFormatARB) then
    begin
      FormatCount := 0;
      Exit;
    end;
    {$ENDIF}
    if not wglChoosePixelFormatARB(OSWOpenGLTokens.HDC(Device), Pointer(FPixelAttributes),
      Pointer(FFloatPixelAttributes), 32, PGLint(Formats), @FormatCount) then
      FormatCount := 0;
  end;

begin
  AddPixelAttribute(WGL_SUPPORT_OPENGL_ARB, 1);
  AddPixelAttribute(WGL_ACCELERATION_ARB, WGL_FULL_ACCELERATION_ARB);
  if Boolean((FColorBits = 64) or (FColorBits = 128)) then
  begin
    if GL_ATI_texture_float then
      AddPixelAttribute(WGL_PIXEL_TYPE_ARB, WGL_TYPE_RGBA_FLOAT_ARB)
    else
    begin
      AddPixelAttribute(WGL_PIXEL_TYPE_ARB, WGL_TYPE_RGBA_ARB);
      AddPixelAttribute(WGL_FLOAT_COMPONENTS_NV, 1);
    end;
  end
  {$IFDEF FPC}
  else
    AddPixelAttribute(WGL_PIXEL_TYPE_ARB, WGL_TYPE_RGBA_ARB)
  {$ENDIF};
  if BufferCount > 1 then AddPixelAttribute(WGL_AUX_BUFFERS_ARB, BufferCount - 1);
  AddPixelAttribute(WGL_COLOR_BITS_ARB, FColorBits);
  if FAlphaBits > 0 then AddPixelAttribute(WGL_ALPHA_BITS_ARB, FAlphaBits);
  AddPixelAttribute(WGL_DEPTH_BITS_ARB, FDepthBits);
  if FStencilBits > 0 then AddPixelAttribute(WGL_STENCIL_BITS_ARB, FStencilBits);
  if FAccumBits > 0 then AddPixelAttribute(WGL_ACCUM_BITS_ARB, FAccumBits);
  if FAuxBuffers > 0 then AddPixelAttribute(WGL_AUX_BUFFERS_ARB, FAuxBuffers);
  if (FAntiAliasing <> aaDefault) and WGL_ARB_multisample and GL_ARB_multisample then
  begin
    if FAntiAliasing = aaNone then AddPixelAttribute(WGL_SAMPLE_BUFFERS_ARB, 0)
    else
    begin
      AddPixelAttribute(WGL_SAMPLE_BUFFERS_ARB, 1);
      AddPixelAttribute(WGL_SAMPLES_ARB, AntiAliasingSamples[Ord(FAntiAliasing)]);
    end;
  end;
  ClearFloatPixelAttributes;
  TryFormats;
  if (FormatCount = 0) and (FDepthBits >= 32) then
  begin
    SetPixelAttribute(WGL_DEPTH_BITS_ARB, 24);
    TryFormats;
  end;
  if (FormatCount = 0) and (FDepthBits >= 24) then
  begin
    SetPixelAttribute(WGL_DEPTH_BITS_ARB, 16);
    TryFormats;
  end;
  if (FormatCount = 0) and (FColorBits >= 24) then
  begin
    SetPixelAttribute(WGL_COLOR_BITS_ARB, 16);
    TryFormats;
  end;
  if (FormatCount = 0) and (FAntiAliasing <> aaDefault) then
  begin
    SetPixelAttribute(WGL_DEPTH_BITS_ARB, FDepthBits);
    RemovePixelAttribute(WGL_SAMPLE_BUFFERS_ARB);
    RemovePixelAttribute(WGL_SAMPLES_ARB);
    TryFormats;
  end;
  if (FormatCount = 0) and (FDepthBits >= 32) then
  begin
    SetPixelAttribute(WGL_DEPTH_BITS_ARB, 24);
    TryFormats;
  end;
  if (FormatCount = 0) and (FDepthBits >= 24) then
  begin
    SetPixelAttribute(WGL_DEPTH_BITS_ARB, 16);
    TryFormats;
  end;
  if (FormatCount = 0) and (FColorBits >= 24) then
  begin
    SetPixelAttribute(WGL_COLOR_BITS_ARB, 16);
    TryFormats;
  end;
  if FormatCount = 0 then
  begin
    SetPixelAttribute(WGL_COLOR_BITS_ARB, FColorBits);
    SetPixelAttribute(WGL_DEPTH_BITS_ARB, FDepthBits);
    RemovePixelAttribute(WGL_ACCELERATION_ARB);
    TryFormats;
  end;
end;
{ @end $578238 }

{ @routine $57853C TOSWWin32Context_CreateNativeContext }
procedure TOSWWin32Context.CreateNativeContext(Device: TOSWDeviceContext);
const
  CompatVersions: array[0..2, 0..1] of Integer = (
    (4, 5),
    (4, 3),
    (3, 3)
  );
var
  Attribs: array[0..6] of Integer;
  ShareRC: OSWOpenGLTokens.HGLRC;
  SharedOnCreate: Boolean;
  I: Integer;
{$IFDEF FPC}
  Rehome: TOSWWin32Context;
{$ENDIF}
begin
  FRenderContext := 0;
  SharedOnCreate := False;
  {$IFDEF FPC}
  { Recreating a context (the viewer window is recreated on some resizes):
    contexts created later shared their objects with the old one, and the
    VBOs, textures and shaders they own are drawn here. Create the new context
    in the same share group, otherwise those names are empty objects here and
    the driver reads vertices from address 0. Sharing at creation also works
    when the Steam overlay has already put objects into the new context. }
  if (not FTemporaryContext) and ((FShareContext = nil) or (FShareContext = Self) or
    (FShareContext.FRenderContext = 0)) then
  begin
    Rehome := FindShareGroupPeer;
    if Rehome <> nil then
      FShareContext := Rehome;
  end;
  {$ENDIF}
  if (not FTemporaryContext) and WGL_ARB_create_context and WGL_ARB_create_context_profile and
    Assigned(wglCreateContextAttribsARB) then
  begin
    if Assigned(FShareContext) and (FShareContext.FRenderContext <> 0) then
      ShareRC := OSWOpenGLTokens.HGLRC(FShareContext.FRenderContext)
    else
      ShareRC := nil;
    Attribs[0] := WGL_CONTEXT_MAJOR_VERSION_ARB;
    Attribs[2] := WGL_CONTEXT_MINOR_VERSION_ARB;
    Attribs[4] := WGL_CONTEXT_PROFILE_MASK_ARB;
    Attribs[5] := WGL_CONTEXT_COMPATIBILITY_PROFILE_BIT_ARB;
    Attribs[6] := 0;
    for I := Low(CompatVersions) to High(CompatVersions) do
    begin
      Attribs[1] := CompatVersions[I, 0];
      Attribs[3] := CompatVersions[I, 1];
      FRenderContext := Windows.HGLRC(
        wglCreateContextAttribsARB(OSWOpenGLTokens.HDC(Device), ShareRC, @Attribs[0]));
      if FRenderContext <> 0 then
      begin
        SharedOnCreate := ShareRC <> nil;
        Break;
      end;
    end;
  end;
  if FRenderContext = 0 then
    FRenderContext := wglCreateContext(Device);
  if FRenderContext = 0 then RaiseLastOSError else CachedPixelFormat := 0;
  FDeviceContext := Device;
  if not wglMakeCurrent(FDeviceContext, FRenderContext) then
  begin
    {$IFDEF FPC}
    {$IFNDEF LINUX}
    gActiveWglDC := 0;
    gActiveWglRC := 0;
    {$ENDIF}
    {$ENDIF}
    raise EOSWContext.Create(Format(sContextActivationFailed, [GetLastError, SysErrorMessage(GetLastError)]));
  end;
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  if FTemporaryContext then
  begin
    // Temporary contexts skip ReadContextExtensions below; leave the cached
    // pair cleared so the caller's DoActivate still loads WGL extensions.
    gActiveWglDC := 0;
    gActiveWglRC := 0;
  end
  else
  begin
    gActiveWglDC := FDeviceContext;
    gActiveWglRC := FRenderContext;
  end;
  {$ENDIF}
  {$ENDIF}
  if not FTemporaryContext then
  begin
    if SharedOnCreate or (Assigned(FShareContext) and (FShareContext.FRenderContext <> 0) and
      wglShareLists(FShareContext.FRenderContext, FRenderContext)) then
    begin
      FSharedContexts.Add(FShareContext);
      PropagateSharedContext;
    end;
    ReadContextExtensions(FDeviceContext, 0);
    if GL_NV_multisample_filter_hint and GL_ARB_multisample then
      if FAntiAliasing in [aa2xHQ, aa4xHQ] then
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_NICEST)
      else if FAntiAliasing in [aa2x, aa4x] then
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_FASTEST)
      else
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_DONT_CARE);
  end;
end;
{ @end $57853C }

{ @routine $578704 TOSWWin32Context_DoCreateContext }
procedure TOSWWin32Context.DoCreateContext(Device: TOSWDeviceContext);
var
  Descriptor: TPixelFormatDescriptor;
  Format, FallbackFormat: Integer;
  FormatCount, ObjectType: Cardinal;
  Formats: array[0..31] of Integer;
  UtilityWindow: HWND;
  UtilityDC, OutputDC, SavedDC: TOSWDeviceContext;
  SavedRC: Windows.HGLRC;
  ShareContext: TOSWWin32Context;

  // @nested $5786C0 IsHardwareFormat
  function IsHardwareFormat: Boolean; // @addr $5786C0
  var
    Information: TPixelFormatDescriptor;
  begin
    Result := False;
    if Format <> 0 then
    begin
      Information.nSize := SizeOf(Information);
      Information.nVersion := 1;
      DescribePixelFormat(OutputDC, Format, SizeOf(Information), Information);
      Result := (Information.dwFlags and PFD_GENERIC_FORMAT) = 0;
    end;
  end;

var
  Index, Attribute, SampleBuffers: Integer;
begin
  OutputDC := Device;
  if UseWindowDestroyHook and not FTemporaryContext then
  begin
    {$IFDEF FPC}
    FTrackedWindow := WindowFromDC(OutputDC);
    if FTrackedWindow <> 0 then
      TrackWindow(FTrackedWindow, WindowDestroyed);
    {$ELSE}
    TrackWindow(WindowFromDC(OutputDC), WindowDestroyed);
    {$ENDIF}
  end;
  if not InitOpenGL then RaiseLastOSError;
  FillChar(Descriptor, SizeOf(Descriptor), 0);
  with Descriptor do
  begin
    nSize := SizeOf(Descriptor);
    nVersion := 1;
    dwFlags := PFD_SUPPORT_OPENGL;
    ObjectType := GetObjectType(OutputDC);
    if ObjectType = 0 then RaiseLastOSError;
    case ObjectType of
      OBJ_METADC, OBJ_MEMDC, OBJ_ENHMETADC: dwFlags := dwFlags or PFD_DRAW_TO_BITMAP;
    else
      dwFlags := dwFlags or PFD_DRAW_TO_WINDOW;
    end;
    if rcoDoubleBuffered in FOptions then dwFlags := dwFlags or PFD_DOUBLEBUFFER;
    if rcoStereo in FOptions then dwFlags := dwFlags or PFD_STEREO;
    iPixelType := PFD_TYPE_RGBA;
    cColorBits := FColorBits;
    cDepthBits := FDepthBits;
    cStencilBits := FStencilBits;
    cAccumBits := FAccumBits;
    cAlphaBits := FAlphaBits;
    cAuxBuffers := FAuxBuffers;
    iLayerType := PFD_MAIN_PLANE;
  end;
  Format := 0;
  {$IFDEF FPC}
  if not FTemporaryContext then
    Format := GetPixelFormat(OutputDC);
  {$ENDIF}
  if (Format = 0) and not IsMesaGL and not FTemporaryContext and
    not (ObjectType in [OBJ_METADC, OBJ_MEMDC, OBJ_ENHMETADC]) then
  begin
    UtilityWindow := CreateUtilityWindow;
    UtilityDC := GetDC(UtilityWindow);
    SavedDC := 0;
    SavedRC := 0;
    try
      CreateTemporaryContext(UtilityDC);
      try
        DoActivate;
        try
          ClearGLError;
          if WGL_ARB_pixel_format {$IFDEF FPC}and Assigned(wglChoosePixelFormatARB){$ENDIF} then
          begin
            ClearPixelAttributes;
            AddPixelAttribute(WGL_DRAW_TO_WINDOW_ARB, 1);
            AddPixelAttribute(WGL_STEREO_ARB, WindowAttributeFlags[Ord(rcoStereo in FOptions)]);
            AddPixelAttribute(WGL_DOUBLE_BUFFER_ARB, WindowAttributeFlags[Ord(rcoDoubleBuffered in FOptions)]);
            ChooseAcceleratedFormats(OutputDC, 32, @Formats[0], FormatCount, 1);
            if Integer(FormatCount) > 0 then
            begin
              if FormatCount > 32 then FormatCount := 32;
              if WGL_ARB_multisample and (FAntiAliasing in [aaDefault, aaNone])
                {$IFDEF FPC}and Assigned(wglGetPixelFormatAttribivARB){$ENDIF} then
              begin
                Attribute := WGL_SAMPLE_BUFFERS_ARB;
                for Index := 0 to FormatCount - 1 do
                begin
                  Format := Formats[Index];
                  SampleBuffers := 0;
                  wglGetPixelFormatAttribivARB(OSWOpenGLTokens.HDC(OutputDC), Format, 0, 1, @Attribute, @SampleBuffers);
                  if SampleBuffers = 0 then Break;
                end;
              end
              else
                Format := Formats[0];
              if (GetPixelFormat(OutputDC) <> Format) and not SetPixelFormat(OutputDC, Format, @Descriptor) then
                RaiseLastOSError;
            end;
          end;
        finally
          DoDeactivate;
        end;
      finally
        ShareContext := FShareContext;
        DoDestroyContext;
        FShareContext := ShareContext;
      end;
    finally
      ReleaseDC(UtilityWindow, UtilityDC);
      DestroyWindow(UtilityWindow);
      FDeviceContext := SavedDC;
      FRenderContext := SavedRC;
    end;
  end;
  if Format = 0 then
  begin
    Format := ChoosePixelFormat(OutputDC, @Descriptor);
    if not (ObjectType in [OBJ_METADC, OBJ_MEMDC, OBJ_ENHMETADC]) and not IsHardwareFormat then
    begin
      FallbackFormat := Format;
      Format := 0;
    end
    else
      FallbackFormat := 0;
    if Format = 0 then
    begin
      Descriptor.cDepthBits := 16;
      Format := ChoosePixelFormat(OutputDC, @Descriptor);
      if not IsHardwareFormat then Format := 0;
      if Format = 0 then
      begin
        Descriptor.cColorBits := 16;
        Format := ChoosePixelFormat(OutputDC, @Descriptor);
      end;
      if not IsHardwareFormat then Format := FallbackFormat;
      if Format = 0 then RaiseLastOSError;
    end;
    ClearGLError;
  end;
  if (GetPixelFormat(OutputDC) <> Format) and not SetPixelFormat(OutputDC, Format, @Descriptor) then
    RaiseLastOSError;
  DescribePixelFormat(OutputDC, Format, SizeOf(Descriptor), Descriptor);
  if (Descriptor.dwFlags and PFD_NEED_PALETTE) <> 0 then CreateContextPalette(OutputDC, Descriptor);
  if (Descriptor.dwFlags and PFD_GENERIC_FORMAT) > 0 then FAcceleration := chaSoftware
  else FAcceleration := chaHardware;
  CreateNativeContext(OutputDC);
end;
{ @end $578704 }

{ @routine $578B58 TOSWWin32Context_CreateTemporaryContext }
procedure TOSWWin32Context.CreateTemporaryContext(Device: TOSWDeviceContext);
begin
  try
    FTemporaryContext := True;
    try
      DoCreateContext(Device);
    finally
      FTemporaryContext := False;
    end;
  except
  end;
end;
{ @end $578B58 }

{ @routine $578BC4 TOSWWin32Context_DoRenderTextureBindTexImage }
procedure TOSWWin32Context.DoRenderTextureBindTexImage;
begin
  if FPbuffer <> 0 then
    if FRenderDepthTexture and WGL_NV_render_depth_texture then
      wglBindTexImageARB(FPbuffer, WGL_DEPTH_COMPONENT_NV)
    else
      wglBindTexImageARB(FPbuffer, WGL_FRONT_LEFT_ARB);
end;
{ @end $578BC4 }

{ @routine $578C04 TOSWWin32Context_DoRenderTextureReleaseTexImage }
procedure TOSWWin32Context.DoRenderTextureReleaseTexImage;
begin
  if FPbuffer <> 0 then
    if FRenderDepthTexture and WGL_NV_render_depth_texture then
      wglReleaseTexImageARB(FPbuffer, WGL_DEPTH_COMPONENT_NV)
    else
      wglReleaseTexImageARB(FPbuffer, WGL_FRONT_LEFT_ARB);
end;
{ @end $578C04 }

{ @routine $578C44 TOSWWin32Context_DoSetRenderTextureCubeMapTargetFace }
procedure TOSWWin32Context.DoSetRenderTextureCubeMapTargetFace(Face: TOSWRenderTextureCubeMapTargetFace);
begin
  if FPbuffer <> 0 then
  begin
    CubeMapAttributes[1] := CubeMapTargets[Face] - GL_TEXTURE_CUBE_MAP_POSITIVE_X +
      WGL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB;
    wglSetPbufferAttribARB(FPbuffer, @CubeMapAttributes[0]);
  end;
end;
{ @end $578C44 }

{ @routine $578C78 TOSWWin32Context_DoCreateMemoryContext }
procedure TOSWWin32Context.DoCreateMemoryContext(Device: TOSWDeviceContext; Width, Height, BufferCount: Integer);
var
  FormatCount: Cardinal;
  NewPbuffer: HPBUFFERARB;
  NewDevice, UtilityDC: TOSWDeviceContext;
  NewContext: Windows.HGLRC;
  UtilityWindow: HWND;
  Formats: array[0..31] of Integer;
  Descriptor: TPixelFormatDescriptor;
  ShareContext: TOSWWin32Context;
begin
  NewPbuffer := 0;
  NewDevice := 0;
  NewContext := 0;
  UtilityWindow := CreateUtilityWindow;
  UtilityDC := GetDC(UtilityWindow);
  try
    CreateTemporaryContext(UtilityDC);
    try
      DoActivate;
      try
        ClearGLError;
        if WGL_ARB_pixel_format and WGL_ARB_pbuffer then
        begin
          ClearPixelAttributes;
          AddPixelAttribute(WGL_DRAW_TO_PBUFFER_ARB, 1);
          if FRenderTexture and WGL_ARB_render_texture then
            if FRenderTextureFormat = rtfRGB then AddPixelAttribute(WGL_BIND_TO_TEXTURE_RGB_ARB, 1)
            else if FRenderTextureFormat = rtfRGBA then AddPixelAttribute(WGL_BIND_TO_TEXTURE_RGBA_ARB, 1);
          ChooseAcceleratedFormats(UtilityDC, 32, @Formats[0], FormatCount, BufferCount);
          if FormatCount = 0 then
            raise Exception.Create('Format not supported for pbuffer operation.');
          ClearPbufferAttributes;
          if FRenderTexture and WGL_ARB_render_texture then
          begin
            if FRenderDepthTexture and WGL_NV_render_depth_texture then
              AddPbufferAttribute(WGL_DEPTH_TEXTURE_FORMAT_NV, WGL_TEXTURE_DEPTH_COMPONENT_NV);
            AddPbufferAttribute(WGL_TEXTURE_FORMAT_ARB, PbufferTextureFormats[Ord(FRenderTextureFormat)]);
            AddPbufferAttribute(WGL_TEXTURE_TARGET_ARB, PbufferTextureTargets[Ord(FRenderTextureTarget)]);
            AddPbufferAttribute(WGL_MIPMAP_TEXTURE_ARB, Ord(FRenderTextureMipmap));
          end;
          NewPbuffer := wglCreatePbufferARB(OSWOpenGLTokens.HDC(UtilityDC), Formats[0], Width, Height, Pointer(FPbufferAttributes));
          if NewPbuffer = 0 then raise Exception.Create('Unabled to create pbuffer.');
          try
            NewDevice := TOSWDeviceContext(wglGetPbufferDCARB(NewPbuffer));
            if NewDevice = 0 then raise Exception.Create('Unabled to create pbuffer''s DC.');
            try
              NewContext := wglCreateContext(NewDevice);
              if NewContext = 0 then raise Exception.Create('Unabled to create pbuffer''s RC.');
            except
              wglReleasePbufferDCARB(NewPbuffer, OSWOpenGLTokens.HDC(NewDevice));
              raise;
            end;
          except
            wglDestroyPbufferARB(NewPbuffer);
            raise;
          end;
        end;
        CheckOpenGLError;
      finally
        DoDeactivate;
      end;
    finally
      ShareContext := FShareContext;
      DoDestroyContext;
      FShareContext := ShareContext;
    end;
  finally
    ReleaseDC(UtilityWindow, UtilityDC);
    DestroyWindow(UtilityWindow);
    FPbuffer := NewPbuffer;
    FDeviceContext := NewDevice;
    FRenderContext := NewContext;
  end;
  DescribePixelFormat(FDeviceContext, GetPixelFormat(FDeviceContext), SizeOf(Descriptor), Descriptor);
  if (Descriptor.dwFlags and PFD_GENERIC_FORMAT) > 0 then FAcceleration := chaSoftware
  else FAcceleration := chaHardware;
  if IsValid then
  begin
    try
      Activate;
      ReadContextExtensions(FDeviceContext, 0);
      if GL_NV_multisample_filter_hint and GL_ARB_multisample then
        if FAntiAliasing in [aa2xHQ, aa4xHQ] then
          glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_NICEST)
        else if FAntiAliasing in [aa2x, aa4x] then
          glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_FASTEST)
        else
          glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_DONT_CARE);
      if BufferCount > 1 then glDrawBuffersARB(BufferCount, @MRT_BUFFERS[0]);
      if Assigned(FShareContext) and (FShareContext.FRenderContext <> 0) and
        wglShareLists(FShareContext.FRenderContext, FRenderContext) then
      begin
        FSharedContexts.Add(FShareContext);
        PropagateSharedContext;
      end;
      Deactivate;
    except
    end;
  end;
end;
{ @end $578C78 }

{$IFDEF FPC}
{ A live context to share objects with when this one is recreated: one that
  was created sharing with this context, else any other live context (the
  engine keeps all of its contexts in one share group). }
function TOSWWin32Context.FindShareGroupPeer: TOSWWin32Context;
var
  List: TList;
  I: Integer;
  C: TOSWWin32Context;
begin
  Result := nil;
  if Manager = nil then
    Exit;
  List := TList.Create;
  try
    Manager.GetContexts(List);
    for I := 0 to List.Count - 1 do
    begin
      if (TObject(List[I]) is TOSWWin32Context) and (List[I] <> Pointer(Self)) then
      begin
        C := TOSWWin32Context(List[I]);
        if (C.FRenderContext <> 0) and (not C.FTemporaryContext) and
          ((C.FShareContext = Self) or (C.FSharedContexts.IndexOf(Self) >= 0)) then
        begin
          Result := C;
          Exit;
        end;
        if (Result = nil) and (C.FRenderContext <> 0) and (not C.FTemporaryContext) then
          Result := C;
      end;
    end;
  finally
    List.Free;
  end;
end;
{$ENDIF}

{ @routine $5791AC TOSWWin32Context_DoShareLists }
function TOSWWin32Context.DoShareLists(Context: TOSWContext): Boolean;
begin
  if Context is TOSWWin32Context then
  begin
    FShareContext := TOSWWin32Context(Context);
    if (FShareContext.FRenderContext <> 0) and (FShareContext.FRenderContext <> FRenderContext) then
      Result := wglShareLists(FRenderContext, FShareContext.FRenderContext)
    else
      Result := False;
  end
  else
    raise Exception.Create(sIncompatibleContexts);
end;
{ @end $5791AC }

{ @routine $579248 TOSWWin32Context_DoDestroyContext }
procedure TOSWWin32Context.DoDestroyContext;
begin
  {$IFDEF FPC}
  if UseWindowDestroyHook and not FTemporaryContext then
  begin
    if FTrackedWindow <> 0 then
    begin
      UnTrackWindow(FTrackedWindow);
      FTrackedWindow := 0;
    end
    else if FDeviceContext <> 0 then
      UnTrackWindow(WindowFromDC(FDeviceContext));
  end;
  if (FRenderContext <> 0) and
     ({$IFNDEF LINUX}(gActiveWglRC = FRenderContext) or {$ENDIF}(Windows.wglGetCurrentContext = FRenderContext)) then
  begin
    wglMakeCurrent(0, 0);
    {$IFNDEF LINUX}
    gActiveWglDC := 0;
    gActiveWglRC := 0;
    {$ENDIF}
  end;
  {$ELSE}
  if UseWindowDestroyHook then
    UnTrackWindow(WindowFromDC(FDeviceContext));
  {$ENDIF}
  if FPbuffer <> 0 then
  begin
    wglReleasePbufferDCARB(FPbuffer, OSWOpenGLTokens.HDC(FDeviceContext));
    wglDestroyPbufferARB(FPbuffer);
    FPbuffer := 0;
  end;
  if (FRenderContext <> 0) and vUseDeleteContext and not wglDeleteContext(FRenderContext) then
    raise EOSWContext.Create(sDeleteContextFailed);
  FRenderContext := 0;
  FDeviceContext := 0;
  FShareContext := nil;
end;
{ @end $579248 }

{ @routine $57930C TOSWWin32Context_DoActivate }
procedure TOSWWin32Context.DoActivate;
{$IFDEF FPC}
{$IFNDEF LINUX}
var
  AlreadyCurrent: Boolean;
{$ENDIF}
{$ENDIF}
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  // Fast path: keep the Win32 WGL context persistently bound on this thread
  // across frames instead of unbinding/rebinding every frame (which flushes
  // the NVIDIA OpenGL worker thread and hammers NtQueryInformationThread).
  // Both wglGetCurrentContext and wglGetCurrentDC are pure user-mode TEB reads.
  AlreadyCurrent := (FRenderContext <> 0) and (FDeviceContext <> 0) and
    (gActiveWglRC = FRenderContext) and (gActiveWglDC = FDeviceContext) and
    (Windows.wglGetCurrentContext = FRenderContext) and
    (TOSWDeviceContext(OSWOpenGL.wglGetCurrentDC) = FDeviceContext);
  if not AlreadyCurrent then
  begin
    if not wglMakeCurrent(FDeviceContext, FRenderContext) then
    begin
      gActiveWglDC := 0;
      gActiveWglRC := 0;
      raise EOSWContext.Create(Format(sContextActivationFailed, [GetLastError, SysErrorMessage(GetLastError)]));
    end;
    gActiveWglDC := FDeviceContext;
    gActiveWglRC := FRenderContext;
    ReadContextExtensions(FDeviceContext, 0);
    if GL_NV_multisample_filter_hint and GL_ARB_multisample then
      if FAntiAliasing in [aa2xHQ, aa4xHQ] then
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_NICEST)
      else if FAntiAliasing in [aa2x, aa4x] then
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_FASTEST)
      else
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_DONT_CARE);
  end;
  {$ELSE}
  if not wglMakeCurrent(FDeviceContext, FRenderContext) then
    raise EOSWContext.Create(Format(sContextActivationFailed, [GetLastError, SysErrorMessage(GetLastError)]));
  ReadContextExtensions(FDeviceContext, 0);
  if GL_NV_multisample_filter_hint and GL_ARB_multisample then
    if FAntiAliasing in [aa2xHQ, aa4xHQ] then
      glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_NICEST)
    else if FAntiAliasing in [aa2x, aa4x] then
      glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_FASTEST)
    else
      glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_DONT_CARE);
  {$ENDIF}
  {$ELSE}
  if not wglMakeCurrent(FDeviceContext, FRenderContext) then
    raise EOSWContext.Create(Format(sContextActivationFailed, [GetLastError, SysErrorMessage(GetLastError)]));
  ReadContextExtensions(FDeviceContext, 0);
  if GL_NV_multisample_filter_hint and GL_ARB_multisample then
    if FAntiAliasing in [aa2xHQ, aa4xHQ] then
      glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_NICEST)
    else if FAntiAliasing in [aa2x, aa4x] then
      glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_FASTEST)
    else
      glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_DONT_CARE);
  {$ENDIF}
end;
{ @end $57930C }

{ @routine $579430 TOSWWin32Context_DoDeactivate }
procedure TOSWWin32Context.DoDeactivate;
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  // Do not call wglMakeCurrent(0, 0) on normal frame end; DoDestroyContext
  // unbinds before deleting an active context, and switching to another
  // context calls wglMakeCurrent(OtherDC, OtherRC) directly in one step.
  if FTemporaryContext then
  begin
    gActiveWglDC := 0;
    gActiveWglRC := 0;
    if not wglMakeCurrent(0, 0) then
      raise Exception.Create(sContextDeactivationFailed);
  end;
  {$ELSE}
  if not wglMakeCurrent(0, 0) then raise Exception.Create(sContextDeactivationFailed);
  {$ENDIF}
  {$ELSE}
  if not wglMakeCurrent(0, 0) then raise Exception.Create(sContextDeactivationFailed);
  {$ENDIF}
end;
{ @end $579430 }

{ @routine $579494 TOSWWin32Context_IsValid }
function TOSWWin32Context.IsValid: Boolean;
begin
  Result := FRenderContext <> 0;
end;
{ @end $579494 }

{ @routine $57949C TOSWWin32Context_SwapBuffers }
procedure TOSWWin32Context.SwapBuffers;
begin
  if (FPbuffer = 0) and (FDeviceContext <> 0) and (rcoDoubleBuffered in FOptions) then
    Windows.SwapBuffers(FDeviceContext);
end;
{ @end $57949C }

{ @routine $5794B8 TOSWWin32Context_RenderOutputDevice }
function TOSWWin32Context.RenderOutputDevice: TOSWDeviceContext;
begin
  Result := FDeviceContext;
end;
{ @end $5794B8 }

initialization
  RegisterOSWContextClass(TOSWContextClass(TOSWWin32Context));
finalization
end.

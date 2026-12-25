unit OSWWin32Context;
{$I oc3.inc}

{ The Win32 OpenGL rendering context of the game (native 0x00577BAC..0x00579553): pixel format selection through
  WGL_ARB_pixel_format, pbuffers, list sharing and the window destruction tracking hook. Translated from this
  repository's decomp/ recovery, checked against the disassembly of the game binary. The virtual slots of
  TOSWContext overridden here (slot order of the native VMT 0x00577AD4):
    0 BindAsTexture, 1 ReleaseAsTexture, 2 SetPBufferTarget, 3 DoCreateContext, 4 DoCreateMemoryContext,
    5 DoShareLists, 6 DoDestroyContext, 7 DoActivate, 8 DoDeactivate, 9 Create, 10 IsValid, 11 SwapBuffers,
    12 RenderOutputDevice. }

interface

uses
  Windows, Classes, SysUtils, OSWContext;

type
  TOSWWin32Context = class(TOSWContext)
  private
    FRC: HGLRC;                                  { 48 }
    FDC: HDC;                                    { 4C }
    FShareContext: TOSWWin32Context;             { 50 }
    FHPBuffer: THandle;                          { 54 }
    FiAttribs: array of Integer;                 { 58 }
    FfAttribs: array of Single;                  { 5C }
    FPAttribs: array of Integer;                 { 60 }
    FInDoCreateContext: Boolean;                 { 64 }
  protected
    procedure ClearIAttribs;
    procedure AddIAttrib(Attrib, Value: Integer);
    procedure ChangeIAttrib(Attrib, NewValue: Integer);
    procedure DropIAttrib(Attrib: Integer);
    procedure ClearFAttribs;
    procedure ClearPAttribs;
    procedure AddPAttrib(Attrib, Value: Integer);
    procedure DestructionEarlyWarning(Sender: TObject);
    procedure ChooseWGLFormat(DC: HDC; NMaxFormats: Cardinal; PiFormats: PInteger; var NNumFormats: Integer;
      BufferCount: Integer);
    procedure DoCreateRC(DC: HDC);
    procedure CreateOldContext(DC: HDC);
    procedure DoCreateContext(OutputDevice: HDC); override;
    procedure DoCreateMemoryContext(OutputDevice: HWND; Width, Height: Integer; BufferCount: Integer); override;
    function DoShareLists(AContext: TOSWContext): Boolean; override;
    procedure DoDestroyContext; override;
    procedure DoActivate; override;
    procedure DoDeactivate; override;
  public
    constructor Create; override;
    destructor Destroy; override;
    procedure BindAsTexture; override;
    procedure ReleaseAsTexture; override;
    procedure SetPBufferTarget(Target: TOSWPBufferTarget); override;
    function IsValid: Boolean; override;
    procedure SwapBuffers; override;
    function RenderOutputDevice: HDC; override;
    property RC: HGLRC read FRC;
    property DC: HDC read FDC;
  end;

var
  { 0x008F6F9C: install the WH_CALLWNDPROC hook that destroys a context before its window }
  vUseWindowTrackingHook: Boolean = True;

procedure WindowOfTrack(H: HWND; NotifyEvent: TNotifyEvent);
procedure UnTrackWindow(H: HWND);
function CreateUtilWindow: HWND;

procedure Sub_00577C40(H: HWND; NotifyEvent: TNotifyEvent); inline;
procedure Sub_00577CD4(H: HWND); inline;
function Sub_00577DA8: HWND; inline;

implementation

uses OSWOpenGL, OC3Diag, OC3Hang, OC3FrameMarker;

resourcestring
  cIncompatibleContexts = 'Incompatible contexts';             { 65210 }
  cDeleteContextFailed = 'Delete context failed';              { 65211 }
  cContextActivationFailed = 'Context activation failed: %X, %s'; { 65212 }
  cContextDeactivationFailed = 'Context deactivation failed';  { 65213 }

type
  TPalette256 = packed record
    palVersion: Word;
    palNumEntries: Word;
    palPalEntry: array[0..255] of TPaletteEntry;
  end;

const
  { 0x008F6FA0: cube map face targets GL_TEXTURE_CUBE_MAP_POSITIVE_X .. NEGATIVE_Z }
  cCubeMapTargets: array[0..5] of Cardinal = ($8515, $8516, $8517, $8518, $8519, $851A);
  { 0x008F6FB8: WGL_TEXTURE_CUBE_MAP_ARB, WGL_TEXTURE_1D_ARB, WGL_TEXTURE_2D_ARB }
  cPBufferTextureTarget: array[TOSWPBufferTextureTarget] of Integer = ($2078, $2079, $207A);
  { 0x008F6FC4: WGL_TEXTURE_RGB_ARB, WGL_TEXTURE_RGBA_ARB }
  cPBufferTextureFormat: array[TOSWPBufferTextureFormat] of Integer = ($2075, $2076);
  { 0x008F6FF4 }
  cAAToSamples: array[aaNone..aa4xHQ] of Integer = (1, 2, 2, 4, 4);
  { 0x008F7008 }
  cBoolToInt: array[Boolean] of Integer = (0, 1);
  cMemoryDCs = [OBJ_METADC, OBJ_MEMDC, OBJ_ENHMETADC];

var
  { 0x008F6FCC }
  UtilWindowClass: TWndClass = (
    style: 0;
    lpfnWndProc: @DefWindowProc;
    cbClsExtra: 0;
    cbWndExtra: 0;
    hInstance: 0;
    hIcon: 0;
    hCursor: 0;
    hbrBackground: 0;
    lpszMenuName: nil;
    lpszClassName: 'OSWUtilWindow');
  { 0x008F7010: WGL_CUBE_MAP_FACE_ARB, face, 0 }
  CubeMapFaceAttribs: array[0..2] of Integer = ($207C, 0, 0);
  vTrackingCount: Integer;                     { 0x00903854 }
  vTrackedHwnd: array of HWND;                 { 0x00903858 }
  vTrackedEvents: array of TNotifyEvent;       { 0x0090385C }
  vTrackingHook: HHOOK;                        { 0x00903860 }
  vLastPixelFormat: Integer;                   { 0x00903864 }
  vLastVendor: AnsiString;                     { 0x00903868 }

{ $00577BAC }
function TrackHookCall(NCode: Integer; WParam: WPARAM; LParam: LPARAM): LRESULT; stdcall;
var
  I: Integer;
  P: PCWPStruct;
begin
  if NCode = 0 then
  begin
    P := PCWPStruct(LParam);
    if P^.message = WM_DESTROY then
    begin
      I := vTrackingCount - 1;
      while I >= 0 do
      begin
        if IsChild(P^.hwnd, vTrackedHwnd[I]) then
          vTrackedEvents[I](nil);
        Dec(I);
        while I >= vTrackingCount do
          Dec(I);
      end;
    end;
    CallNextHookEx(vTrackingHook, NCode, WParam, LParam);
    Result := 0;
  end
  else
    Result := CallNextHookEx(vTrackingHook, NCode, WParam, LParam);
end;

{ $00577C40 }
procedure WindowOfTrack(H: HWND; NotifyEvent: TNotifyEvent);
begin
  if not IsWindow(H) then
    Exit;
  if vTrackingCount = 0 then
    vTrackingHook := SetWindowsHookEx(WH_CALLWNDPROC, @TrackHookCall, 0, GetCurrentThreadId);
  Inc(vTrackingCount);
  SetLength(vTrackedHwnd, vTrackingCount);
  vTrackedHwnd[vTrackingCount - 1] := H;
  SetLength(vTrackedEvents, vTrackingCount);
  vTrackedEvents[vTrackingCount - 1] := NotifyEvent;
end;

{ $00577CD4 }
procedure UnTrackWindow(H: HWND);
var
  I, J: Integer;
begin
  if not IsWindow(H) then
    Exit;
  if vTrackingCount = 0 then
    Exit;
  J := 0;
  for I := 0 to vTrackingCount - 1 do
    if vTrackedHwnd[I] <> H then
    begin
      vTrackedHwnd[J] := vTrackedHwnd[I];
      vTrackedEvents[J] := vTrackedEvents[I];
      Inc(J);
    end;
  Dec(vTrackingCount);
  SetLength(vTrackedHwnd, vTrackingCount);
  SetLength(vTrackedEvents, vTrackingCount);
  if vTrackingCount = 0 then
    UnhookWindowsHookEx(vTrackingHook);
end;

{ $00577DA8 }
function CreateUtilWindow: HWND;
var
  TempClass: TWndClass;
  ClassRegistered: Boolean;
begin
  UtilWindowClass.hInstance := HInstance;
  ClassRegistered := GetClassInfo(HInstance, UtilWindowClass.lpszClassName, @TempClass);
  if not ClassRegistered then
    Windows.RegisterClass(@UtilWindowClass);
  Result := CreateWindowEx(WS_EX_TOOLWINDOW, UtilWindowClass.lpszClassName, '', WS_POPUP, 0, 0, 0, 0, 0, 0,
    HInstance, nil);
end;

procedure Sub_00577C40(H: HWND; NotifyEvent: TNotifyEvent);
begin
  WindowOfTrack(H, NotifyEvent);
end;

procedure Sub_00577CD4(H: HWND);
begin
  UnTrackWindow(H);
end;

function Sub_00577DA8: HWND;
begin
  Result := CreateUtilWindow;
end;

{ $00577E14: re-reads the extensions when the pixel format or the vendor changed }
procedure Sub_00577E14(DC: HDC);
var
  PixelFormat: Integer;
  Vendor: AnsiString;
begin
  PixelFormat := GetPixelFormat(DC);
  if PixelFormat <> vLastPixelFormat then
  begin
    Vendor := AnsiString(PAnsiChar(glGetString($1F00)));
    if Vendor <> vLastVendor then
    begin
      ReadExtensions;
      ReadImplementationProperties;
      vLastVendor := AnsiString(PAnsiChar(glGetString($1F00)));
    end
    else
    begin
      ReadWGLExtensions;
      ReadWGLImplementationProperties;
    end;
    vLastPixelFormat := PixelFormat;
  end;
end;

{ $00577F24 }
function SetupPalette(DC: HDC; PFD: TPixelFormatDescriptor): HPALETTE;
var
  RedMask, GreenMask, BlueMask: Byte;
  Palette: TPalette256;
  NColors, I: Integer;
begin
  NColors := 1 shl PFD.cColorBits;
  Palette.palVersion := $300;
  Palette.palNumEntries := NColors;
  RedMask := Byte((1 shl PFD.cRedBits) - 1);
  GreenMask := Byte((1 shl PFD.cGreenBits) - 1);
  BlueMask := Byte((1 shl PFD.cBlueBits) - 1);
  for I := 0 to NColors - 1 do
  begin
    Palette.palPalEntry[I].peRed := ((I shr PFD.cRedShift) and RedMask) * 255 div RedMask;
    Palette.palPalEntry[I].peGreen := ((I shr PFD.cGreenShift) and GreenMask) * 255 div GreenMask;
    Palette.palPalEntry[I].peBlue := ((I shr PFD.cBlueShift) and BlueMask) * 255 div BlueMask;
    Palette.palPalEntry[I].peFlags := 0;
  end;
  Result := CreatePalette(PLogPalette(@Palette)^);
  if Result <> 0 then
  begin
    SelectPalette(DC, Result, False);
    RealizePalette(DC);
  end
  else
    RaiseLastOSError;
end;

{ TOSWWin32Context }

{ $00577EB0 }
constructor TOSWWin32Context.Create;
begin
  inherited Create;
  ClearIAttribs;
  ClearFAttribs;
  ClearPAttribs;
end;

{ $00577EFC }
destructor TOSWWin32Context.Destroy;
begin
  inherited Destroy;
end;

{ $00578038 }
procedure TOSWWin32Context.ClearIAttribs;
begin
  SetLength(FiAttribs, 1);
  FiAttribs[0] := 0;
end;

{ $0057805C }
procedure TOSWWin32Context.AddIAttrib(Attrib, Value: Integer);
var
  N: Integer;
begin
  N := Length(FiAttribs);
  SetLength(FiAttribs, N + 2);
  FiAttribs[N - 1] := Attrib;
  FiAttribs[N] := Value;
  FiAttribs[N + 1] := 0;
end;

{ $005780A8 }
procedure TOSWWin32Context.ChangeIAttrib(Attrib, NewValue: Integer);
var
  I: Integer;
begin
  I := 0;
  while I < Length(FiAttribs) do
  begin
    if FiAttribs[I] = Attrib then
    begin
      FiAttribs[I + 1] := NewValue;
      Exit;
    end;
    Inc(I, 2);
  end;
  AddIAttrib(Attrib, NewValue);
end;

{ $005780E8 }
procedure TOSWWin32Context.DropIAttrib(Attrib: Integer);
var
  I: Integer;
begin
  I := 0;
  while I < Length(FiAttribs) do
  begin
    if FiAttribs[I] = Attrib then
    begin
      Inc(I, 2);
      while I < Length(FiAttribs) do
      begin
        FiAttribs[I - 2] := FiAttribs[I];
        Inc(I);
      end;
      SetLength(FiAttribs, Length(FiAttribs) - 2);
      Exit;
    end;
    Inc(I, 2);
  end;
end;

{ $00578154 }
procedure TOSWWin32Context.ClearFAttribs;
begin
  SetLength(FfAttribs, 1);
  FfAttribs[0] := 0;
end;

{ $00578178 }
procedure TOSWWin32Context.ClearPAttribs;
begin
  SetLength(FPAttribs, 1);
  FPAttribs[0] := 0;
end;

{ $0057819C }
procedure TOSWWin32Context.AddPAttrib(Attrib, Value: Integer);
var
  N: Integer;
begin
  N := Length(FPAttribs);
  SetLength(FPAttribs, N + 2);
  FPAttribs[N - 1] := Attrib;
  FPAttribs[N] := Value;
  FPAttribs[N + 1] := 0;
end;

{ $005781E8 }
procedure TOSWWin32Context.DestructionEarlyWarning(Sender: TObject);
begin
  Sub_004C030C;
end;

{ $00578238 (nested $005781F0 = ChoosePixelFormat). NMaxFormats is not used: the native call passes 32. }
procedure TOSWWin32Context.ChooseWGLFormat(DC: HDC; NMaxFormats: Cardinal; PiFormats: PInteger;
  var NNumFormats: Integer; BufferCount: Integer);

  procedure ChoosePixelFormat;
  begin
    if not wglChoosePixelFormatARB(DC, PGLint(FiAttribs), PGLfloat(FfAttribs), 32, PGLint(PiFormats),
      PGLuint(@NNumFormats)) then
      NNumFormats := 0;
  end;

var
  Float: Boolean;
begin
  AddIAttrib($2010, 1);                                      { WGL_SUPPORT_OPENGL_ARB }
  AddIAttrib($2003, $2027);                                  { WGL_ACCELERATION_ARB, WGL_FULL_ACCELERATION_ARB }
  Float := (FColorBits = 64) or (FColorBits = 128);
  if Float then
    if GL_ATI_texture_float then
      AddIAttrib($2013, $21A0)                               { WGL_PIXEL_TYPE_ARB, WGL_TYPE_RGBA_FLOAT_ATI }
    else
    begin
      AddIAttrib($2013, $202B);                              { WGL_TYPE_RGBA_ARB }
      AddIAttrib($20B0, 1);                                  { WGL_FLOAT_COMPONENTS_NV }
    end;
  if BufferCount > 1 then
    AddIAttrib($2024, BufferCount - 1);                      { WGL_AUX_BUFFERS_ARB }
  AddIAttrib($2014, FColorBits);                             { WGL_COLOR_BITS_ARB }
  if FAlphaBits > 0 then
    AddIAttrib($201B, FAlphaBits);                           { WGL_ALPHA_BITS_ARB }
  AddIAttrib($2022, FDepthBits);                             { WGL_DEPTH_BITS_ARB }
  if FStencilBits > 0 then
    AddIAttrib($2023, FStencilBits);                         { WGL_STENCIL_BITS_ARB }
  if FAccumBits > 0 then
    AddIAttrib($201D, FAccumBits);                           { WGL_ACCUM_BITS_ARB }
  if FAuxBuffers > 0 then
    AddIAttrib($2024, FAuxBuffers);                          { WGL_AUX_BUFFERS_ARB }
  if (FAntiAliasing <> aaDefault) and WGL_ARB_multisample and GL_ARB_multisample then
  begin
    if FAntiAliasing = aaNone then
      AddIAttrib($2041, 0)                                   { WGL_SAMPLE_BUFFERS_ARB }
    else
    begin
      AddIAttrib($2041, 1);
      AddIAttrib($2042, cAAToSamples[FAntiAliasing]);        { WGL_SAMPLES_ARB }
    end;
  end;
  ClearFAttribs;
  ChoosePixelFormat;
  if (NNumFormats = 0) and (FDepthBits >= 32) then
  begin
    ChangeIAttrib($2022, 24);
    ChoosePixelFormat;
  end;
  if (NNumFormats = 0) and (FDepthBits >= 24) then
  begin
    ChangeIAttrib($2022, 16);
    ChoosePixelFormat;
  end;
  if (NNumFormats = 0) and (FColorBits >= 24) then
  begin
    ChangeIAttrib($2014, 16);
    ChoosePixelFormat;
  end;
  if (NNumFormats = 0) and (FAntiAliasing <> aaDefault) then
  begin
    ChangeIAttrib($2022, FDepthBits);
    DropIAttrib($2041);
    DropIAttrib($2042);
    ChoosePixelFormat;
  end;
  if (NNumFormats = 0) and (FDepthBits >= 32) then
  begin
    ChangeIAttrib($2022, 24);
    ChoosePixelFormat;
  end;
  if (NNumFormats = 0) and (FDepthBits >= 24) then
  begin
    ChangeIAttrib($2022, 16);
    ChoosePixelFormat;
  end;
  if (NNumFormats = 0) and (FColorBits >= 24) then
  begin
    ChangeIAttrib($2014, 16);
    ChoosePixelFormat;
  end;
  if NNumFormats = 0 then
  begin
    ChangeIAttrib($2014, FColorBits);
    ChangeIAttrib($2022, FDepthBits);
    DropIAttrib($2003);
    ChoosePixelFormat;
  end;
end;

{ $0057853C }
procedure TOSWWin32Context.DoCreateRC(DC: HDC);
var
  ShareRC: HGLRC;
  ErrorCode: Integer;
begin
  FRC := wglCreateContext(DC);
  if FRC = 0 then
    RaiseLastOSError
  else
    vLastPixelFormat := 0;
  FDC := DC;
  if not wglMakeCurrent(FDC, FRC) then
  begin
    ErrorCode := GetLastError;
    raise EOSWContext.Create(Format(cContextActivationFailed, [ErrorCode, SysErrorMessage(GetLastError)]));
  end;
  if not FInDoCreateContext then
  begin
    if (FShareContext <> nil) and (FShareContext.FRC <> 0) then
    begin
      ShareRC := FShareContext.FRC;
      if wglShareLists(ShareRC, FRC) then
      begin
        FSharedContexts.Add(FShareContext);
        Sub_004C0250;
      end;
    end;
    Sub_00577E14(FDC);
    if GL_NV_multisample_filter_hint and GL_ARB_multisample then
      if FAntiAliasing in [aa2xHQ, aa4xHQ] then
        glHint($8534, $1102)                                 { GL_MULTISAMPLE_FILTER_HINT_NV, GL_NICEST }
      else if FAntiAliasing in [aa2x, aa4x] then
        glHint($8534, $1101)                                 { GL_FASTEST }
      else
        glHint($8534, $1100);                                { GL_DONT_CARE }
  end;
end;

{ $00578704 (nested $005786C0 = CurrentPixelFormatIsHardwareAccelerated) }
procedure TOSWWin32Context.DoCreateContext(OutputDevice: HDC);
var
  PFDescriptor: TPixelFormatDescriptor;
  PixelFormat, NbFormats, SoftwarePixelFormat: Integer;
  AType: DWORD;
  IFormats: array[0..31] of Integer;
  TempWnd: HWND;
  TempDC, LocalDC: HDC;
  LocalRC: HGLRC;
  BackupShare: TOSWWin32Context;
  I, IAttrib, IValue: Integer;

  function CurrentPixelFormatIsHardwareAccelerated: Boolean;
  var
    LocalPFD: TPixelFormatDescriptor;
  begin
    Result := False;
    if PixelFormat = 0 then
      Exit;
    LocalPFD.nSize := SizeOf(LocalPFD);
    LocalPFD.nVersion := 1;
    DescribePixelFormat(OutputDevice, PixelFormat, SizeOf(LocalPFD), @LocalPFD);
    Result := (LocalPFD.dwFlags and PFD_GENERIC_FORMAT) = 0;
  end;

begin
  if vUseWindowTrackingHook and not FInDoCreateContext then
    WindowOfTrack(WindowFromDC(OutputDevice), DestructionEarlyWarning);
  if not InitOpenGL then
    RaiseLastOSError;
  FillChar(PFDescriptor, SizeOf(PFDescriptor), 0);
  PFDescriptor.nSize := SizeOf(PFDescriptor);
  PFDescriptor.nVersion := 1;
  PFDescriptor.dwFlags := PFD_SUPPORT_OPENGL;
  AType := GetObjectType(OutputDevice);
  if AType = 0 then
    RaiseLastOSError;
  if AType in cMemoryDCs then
    PFDescriptor.dwFlags := PFDescriptor.dwFlags or PFD_DRAW_TO_BITMAP
  else
    PFDescriptor.dwFlags := PFDescriptor.dwFlags or PFD_DRAW_TO_WINDOW;
  if rcoDoubleBuffered in FOptions then
    PFDescriptor.dwFlags := PFDescriptor.dwFlags or PFD_DOUBLEBUFFER;
  if rcoStereo in FOptions then
    PFDescriptor.dwFlags := PFDescriptor.dwFlags or PFD_STEREO;
  PFDescriptor.iPixelType := PFD_TYPE_RGBA;
  PFDescriptor.cColorBits := Byte(FColorBits);
  PFDescriptor.cDepthBits := Byte(FDepthBits);
  PFDescriptor.cStencilBits := Byte(FStencilBits);
  PFDescriptor.cAccumBits := Byte(FAccumBits);
  PFDescriptor.cAlphaBits := Byte(FAlphaBits);
  PFDescriptor.cAuxBuffers := Byte(FAuxBuffers);
  PFDescriptor.iLayerType := PFD_MAIN_PLANE;
  PixelFormat := 0;

  if not (IsMesaGL or FInDoCreateContext or (AType in cMemoryDCs)) then
  begin
    TempWnd := CreateUtilWindow;
    TempDC := GetDC(TempWnd);
    LocalDC := 0;
    LocalRC := 0;
    try
      CreateOldContext(TempDC);
      try
        DoActivate;
        try
          ClearGLError;
          if WGL_ARB_pixel_format then
          begin
            ClearIAttribs;
            AddIAttrib($2001, 1);                            { WGL_DRAW_TO_WINDOW_ARB }
            AddIAttrib($2012, cBoolToInt[rcoStereo in FOptions]);         { WGL_STEREO_ARB }
            AddIAttrib($2011, cBoolToInt[rcoDoubleBuffered in FOptions]); { WGL_DOUBLE_BUFFER_ARB }
            ChooseWGLFormat(OutputDevice, 32, @IFormats, NbFormats, 1);
            if NbFormats > 0 then
            begin
              if WGL_ARB_multisample and (FAntiAliasing in [aaDefault, aaNone]) then
              begin
                IAttrib := $2041;                            { WGL_SAMPLE_BUFFERS_ARB }
                for I := 0 to NbFormats - 1 do
                begin
                  PixelFormat := IFormats[I];
                  IValue := 0;
                  wglGetPixelFormatAttribivARB(OutputDevice, PixelFormat, 0, 1, @IAttrib, @IValue);
                  if IValue = 0 then
                    Break;
                end;
              end
              else
                PixelFormat := IFormats[0];
              if GetPixelFormat(OutputDevice) <> PixelFormat then
                if not SetPixelFormat(OutputDevice, PixelFormat, @PFDescriptor) then
                  RaiseLastOSError;
            end;
          end;
        finally
          DoDeactivate;
        end;
      finally
        BackupShare := FShareContext;
        DoDestroyContext;
        FShareContext := BackupShare;
      end;
    finally
      ReleaseDC(0, TempDC);
      DestroyWindow(TempWnd);
      FDC := LocalDC;
      FRC := LocalRC;
    end;
  end;

  if PixelFormat = 0 then
  begin
    PixelFormat := Windows.ChoosePixelFormat(OutputDevice, @PFDescriptor);
    if not (AType in cMemoryDCs) and not CurrentPixelFormatIsHardwareAccelerated then
    begin
      SoftwarePixelFormat := PixelFormat;
      PixelFormat := 0;
    end
    else
      SoftwarePixelFormat := 0;
    if PixelFormat = 0 then
    begin
      PFDescriptor.cDepthBits := 16;
      PixelFormat := Windows.ChoosePixelFormat(OutputDevice, @PFDescriptor);
      if not CurrentPixelFormatIsHardwareAccelerated then
        PixelFormat := 0;
      if PixelFormat = 0 then
      begin
        PFDescriptor.cColorBits := 16;
        PixelFormat := Windows.ChoosePixelFormat(OutputDevice, @PFDescriptor);
      end;
      if not CurrentPixelFormatIsHardwareAccelerated then
        PixelFormat := SoftwarePixelFormat;
      if PixelFormat = 0 then
        RaiseLastOSError;
    end;
    ClearGLError;
  end;

  if GetPixelFormat(OutputDevice) <> PixelFormat then
    if not SetPixelFormat(OutputDevice, PixelFormat, @PFDescriptor) then
      RaiseLastOSError;

  DescribePixelFormat(OutputDevice, PixelFormat, SizeOf(PFDescriptor), @PFDescriptor);
  if (PFDescriptor.dwFlags and PFD_NEED_PALETTE) <> 0 then
    SetupPalette(OutputDevice, PFDescriptor);
  if (PFDescriptor.dwFlags and PFD_GENERIC_FORMAT) > 0 then
    FAcceleration := chaSoftware
  else
    FAcceleration := chaHardware;

  DoCreateRC(OutputDevice);
end;

{ $00578B58 }
procedure TOSWWin32Context.CreateOldContext(DC: HDC);
begin
  try
    FInDoCreateContext := True;
    try
      DoCreateContext(DC);
    finally
      FInDoCreateContext := False;
    end;
  except
  end;
end;

{ $00578BC4 }
procedure TOSWWin32Context.BindAsTexture;
begin
  if FHPBuffer = 0 then
    Exit;
  if FPBufferDepthTexture and WGL_NV_render_depth_texture then
    wglBindTexImageARB(FHPBuffer, $20A7)                     { WGL_DEPTH_COMPONENT_NV }
  else
    wglBindTexImageARB(FHPBuffer, $2083);                    { WGL_FRONT_LEFT_ARB }
end;

{ $00578C04 }
procedure TOSWWin32Context.ReleaseAsTexture;
begin
  if FHPBuffer = 0 then
    Exit;
  if FPBufferDepthTexture and WGL_NV_render_depth_texture then
    wglReleaseTexImageARB(FHPBuffer, $20A7)
  else
    wglReleaseTexImageARB(FHPBuffer, $2083);
end;

{ $00578C44 }
procedure TOSWWin32Context.SetPBufferTarget(Target: TOSWPBufferTarget);
begin
  if FHPBuffer <> 0 then
  begin
    CubeMapFaceAttribs[1] := Integer(cCubeMapTargets[Ord(Target)] - $8515 + $207D);
    wglSetPbufferAttribARB(FHPBuffer, @CubeMapFaceAttribs);
  end;
end;

{ $00578C78 }
procedure TOSWWin32Context.DoCreateMemoryContext(OutputDevice: HWND; Width, Height: Integer; BufferCount: Integer);
var
  NumFormats: Integer;
  LocalHPBuffer: THandle;
  LocalDC, TempDC: HDC;
  LocalRC: HGLRC;
  TempWnd: HWND;
  Formats: array[0..31] of Integer;
  PFDescriptor: TPixelFormatDescriptor;
  BackupShare: TOSWWin32Context;
  ShareRC: HGLRC;
begin
  LocalHPBuffer := 0;
  LocalDC := 0;
  LocalRC := 0;
  TempWnd := CreateUtilWindow;
  TempDC := GetDC(TempWnd);
  try
    CreateOldContext(TempDC);
    try
      DoActivate;
      try
        ClearGLError;
        if WGL_ARB_pixel_format and WGL_ARB_pbuffer then
        begin
          ClearIAttribs;
          AddIAttrib($202D, 1);                              { WGL_DRAW_TO_PBUFFER_ARB }
          if FPBufferRenderTexture and WGL_ARB_render_texture then
            if FPBufferTextureFormat = ptfRGB then
              AddIAttrib($2070, 1)                           { WGL_BIND_TO_TEXTURE_RGB_ARB }
            else if FPBufferTextureFormat = ptfRGBA then
              AddIAttrib($2071, 1);                          { WGL_BIND_TO_TEXTURE_RGBA_ARB }
          ChooseWGLFormat(TempDC, 32, @Formats, NumFormats, BufferCount);
          if NumFormats = 0 then
            raise Exception.Create('Format not supported for pbuffer operation.');
          ClearPAttribs;
          if FPBufferRenderTexture and WGL_ARB_render_texture then
          begin
            if FPBufferDepthTexture and WGL_NV_render_depth_texture then
              AddPAttrib($20A5, $20A6);                      { WGL_DEPTH_TEXTURE_FORMAT_NV, WGL_TEXTURE_DEPTH_COMPONENT_NV }
            AddPAttrib($2072, cPBufferTextureFormat[FPBufferTextureFormat]);  { WGL_TEXTURE_FORMAT_ARB }
            AddPAttrib($2073, cPBufferTextureTarget[FPBufferTextureTarget]);  { WGL_TEXTURE_TARGET_ARB }
            AddPAttrib($2074, Ord(FPBufferMipmap));          { WGL_MIPMAP_TEXTURE_ARB }
          end;
          LocalHPBuffer := wglCreatePbufferARB(TempDC, Formats[0], Width, Height, PGLint(FPAttribs));
          if LocalHPBuffer = 0 then
            raise Exception.Create('Unabled to create pbuffer.');
          try
            LocalDC := wglGetPbufferDCARB(LocalHPBuffer);
            if LocalDC = 0 then
              raise Exception.Create('Unabled to create pbuffer''s DC.');
            try
              LocalRC := wglCreateContext(LocalDC);
              if LocalRC = 0 then
                raise Exception.Create('Unabled to create pbuffer''s RC.');
            except
              wglReleasePbufferDCARB(LocalHPBuffer, LocalDC);
              raise;
            end;
          except
            wglDestroyPbufferARB(LocalHPBuffer);
            raise;
          end;
        end;
        CheckOpenGLError;
      finally
        DoDeactivate;
      end;
    finally
      BackupShare := FShareContext;
      DoDestroyContext;
      FShareContext := BackupShare;
    end;
  finally
    ReleaseDC(0, TempDC);
    DestroyWindow(TempWnd);
    FHPBuffer := LocalHPBuffer;
    FDC := LocalDC;
    FRC := LocalRC;
  end;

  DescribePixelFormat(FDC, GetPixelFormat(FDC), SizeOf(PFDescriptor), @PFDescriptor);
  if (PFDescriptor.dwFlags and PFD_GENERIC_FORMAT) > 0 then
    FAcceleration := chaSoftware
  else
    FAcceleration := chaHardware;

  if IsValid then
  try
    Sub_004C0464;
    Sub_00577E14(FDC);
    if GL_NV_multisample_filter_hint and GL_ARB_multisample then
      if FAntiAliasing in [aa2xHQ, aa4xHQ] then
        glHint($8534, $1102)
      else if FAntiAliasing in [aa2x, aa4x] then
        glHint($8534, $1101)
      else
        glHint($8534, $1100);
    if BufferCount > 1 then
      glDrawBuffersARB(BufferCount, @MRT_BUFFERS);
    if (FShareContext <> nil) and (FShareContext.FRC <> 0) then
    begin
      ShareRC := FShareContext.FRC;
      if wglShareLists(ShareRC, FRC) then
      begin
        FSharedContexts.Add(FShareContext);
        Sub_004C0250;
      end;
    end;
    Sub_004C04C8;
  except
  end;
end;

{ $005791AC }
function TOSWWin32Context.DoShareLists(AContext: TOSWContext): Boolean;
var
  OtherRC: HGLRC;
begin
  if AContext is TOSWWin32Context then
  begin
    FShareContext := TOSWWin32Context(AContext);
    OtherRC := FShareContext.FRC;
    if (OtherRC <> 0) and (OtherRC <> FRC) then
      Result := wglShareLists(FRC, OtherRC)
    else
      Result := False;
  end
  else
    raise Exception.Create(cIncompatibleContexts);
end;

{ $00579248 }
procedure TOSWWin32Context.DoDestroyContext;
begin
  if vUseWindowTrackingHook then
    UnTrackWindow(WindowFromDC(FDC));
  if FHPBuffer <> 0 then
  begin
    wglReleasePbufferDCARB(FHPBuffer, FDC);
    wglDestroyPbufferARB(FHPBuffer);
    FHPBuffer := 0;
  end;
  OC3FrameMarker.FrameMarkerContextGone(FRC);                             { PORT: the overlay's objects in it }
  if (FRC <> 0) and G008F4D00 then
    if not wglDeleteContext(FRC) then
      raise EOSWContext.Create(cDeleteContextFailed);
  FRC := 0;
  FDC := 0;
  FShareContext := nil;
end;

{ $0057930C }
procedure TOSWWin32Context.DoActivate;
var
  ErrorCode: Integer;
begin
  if not wglMakeCurrent(FDC, FRC) then
  begin
    ErrorCode := GetLastError;
    raise EOSWContext.Create(Format(cContextActivationFailed, [ErrorCode, SysErrorMessage(GetLastError)]));
  end;
  Sub_00577E14(FDC);
  if GL_NV_multisample_filter_hint and GL_ARB_multisample then
    if FAntiAliasing in [aa2xHQ, aa4xHQ] then
      glHint($8534, $1102)
    else if FAntiAliasing in [aa2x, aa4x] then
      glHint($8534, $1101)
    else
      glHint($8534, $1100);
end;

{ $00579430 }
procedure TOSWWin32Context.DoDeactivate;
var
  E: TObject;
begin
  if not wglMakeCurrent(0, 0) then
  begin
    { PORT: OC3Diag: the Windows error of the failure and the error the frame was ending with (a failed deactivation
      in a finally block replaces it) go to the session log }
    DiagSessionWrite(Format('context deactivation failed: Windows error %d; current RC %x DC %x, own RC %x DC %x, ' +
      'window of the DC %x (is a window %d), DC object type %d',
      [GetLastError, PtrUInt(wglGetCurrentContext), PtrUInt(wglGetCurrentDC), PtrUInt(FRC), PtrUInt(FDC),
       PtrUInt(WindowFromDC(FDC)), Ord(IsWindow(WindowFromDC(FDC))), GetObjectType(FDC)]));
    E := ExceptObject;
    if E is Exception then
      DiagSessionWrite(Format('context deactivation failed: Windows error %d; pending %s: %s',
        [GetLastError, E.ClassName, Exception(E).Message]))
    else
      DiagSessionWrite(Format('context deactivation failed: Windows error %d', [GetLastError]));
    raise Exception.Create(cContextDeactivationFailed);
  end;
end;

{ $00579494 }
function TOSWWin32Context.IsValid: Boolean;
begin
  Result := FRC <> 0;
end;

{ $0057949C }
procedure TOSWWin32Context.SwapBuffers;
begin
  if (FHPBuffer = 0) and (FDC <> 0) and (rcoDoubleBuffered in FOptions) then
  begin
    OC3FrameMarker.FrameMarkerPaint(FDC);                                  { PORT: test stand (stand.py) }
    Windows.SwapBuffers(FDC);
    Inc(OC3Hang.HangSwap);                                                 { PORT: hang watchdog }
  end;
end;

{ $005794B8 }
function TOSWWin32Context.RenderOutputDevice: HDC;
begin
  Result := FDC;
end;

initialization
  { $00579518 }
  Sub_004BFA28(TOSWWin32Context);

end.

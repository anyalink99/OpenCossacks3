//sym TOSWWin32Context.DoCreateMemoryContext
//extra GC00578C78_P11.pas
//bind SysUtils.Exception.Create 410DD4
//bind Classes.TList.Add 424BA4
unit GB00578C78_P11;
{ OSWWin32Context: TOSWWin32Context.DoCreateMemoryContext creates a WGL pbuffer context
  (as GLScene's TGLWin32Context does): a temporary context on a utility window reads the
  WGL extensions, chooses a pbuffer pixel format (with render-texture attributes when the
  context renders to a texture) and creates the pbuffer, its DC and RC; then the context
  records its acceleration, sets the multisample filter hint and the draw buffers and
  shares lists with its share context. }
interface
uses Windows, SysUtils, Classes, GC00578C78_P11;
type
  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ);
  TOSWContextAcceleration = (chaUnknown, chaHardware, chaSoftware);
  TOSWPBufferTextureFormat = (ptfRGB, ptfRGBA);
  TOSWPBufferTextureTarget = (pttCubeMap, ptt1D, ptt2D);
  TOSWPBufferTarget = (ptCubeMapPositiveX, ptCubeMapNegativeX, ptCubeMapPositiveY, ptCubeMapNegativeY,
    ptCubeMapPositiveZ, ptCubeMapNegativeZ);
  TOSWContext = class(TObject)
  public
    F4: array[$4..$1B] of Byte;
    FAntiAliasing: TOSWAntiAliasing;
    F1D: array[$1D..$33] of Byte;
    FPBufferRenderTexture: Boolean;
    FPBufferDepthTexture: Boolean;
    FPBufferMipmap: Boolean;
    FPBufferTextureFormat: TOSWPBufferTextureFormat;
    FPBufferTextureTarget: TOSWPBufferTextureTarget;
    F39: array[$39..$3B] of Byte;
    FSharedContexts: TList;
    FAcceleration: TOSWContextAcceleration;
    procedure BindPBufferToTexture; virtual; abstract;
    procedure ReleasePBufferFromTexture; virtual; abstract;
    procedure SetPBufferTarget(Target: TOSWPBufferTarget); virtual; abstract;
    procedure DoCreateContext(OutputDevice: HDC); virtual; abstract;
    procedure DoCreateMemoryContext(OutputDevice: HWND; Width, Height: Integer; BufferCount: Integer); virtual; abstract;
    procedure DoShareLists(AContext: TOSWContext); virtual; abstract;
    procedure DoDestroyContext; virtual; abstract;
    procedure DoActivate; virtual; abstract;
    procedure DoDeactivate; virtual; abstract;
    constructor dep_004BFA64; virtual;                { Create }
    function IsValid: Boolean; virtual; abstract;
    procedure dep_004C0250;                          { propagates the shared lists }
    procedure dep_004C0464;                          { Activate }
    procedure dep_004C04C8;                          { Deactivate }
  end;
  TOSWWin32Context = class(TOSWContext)
  public
    F44: array[$44..$47] of Byte;
    FRC: HGLRC;
    FDC: HDC;
    FShareContext: TOSWWin32Context;
    FHPBuffer: Integer;
    FiAttribs: array of Integer;
    FfAttribs: array of Single;
    FPAttribs: array of Integer;
    procedure dep_00578038;                                      { ClearIAttribs }
    procedure dep_0057805C(Attrib, Value: Integer);              { AddIAttrib }
    procedure dep_00578178;                                      { ClearPAttribs }
    procedure dep_0057819C(Attrib, Value: Integer);              { AddPAttrib }
    procedure dep_00578238(DC: HDC; MaxFormats: Cardinal; piFormats: PInteger; var NumFormats: Integer;
      BufferCount: Integer);                                     { ChooseWGLFormat }
    procedure dep_00578B58(DC: HDC);                             { creates the temporary context }
    procedure DoCreateMemoryContext(OutputDevice: HWND; Width, Height: Integer; BufferCount: Integer); override;
  end;
const
  WGL_DRAW_TO_PBUFFER_ARB = $202D;
  WGL_BIND_TO_TEXTURE_RGB_ARB = $2070;
  WGL_BIND_TO_TEXTURE_RGBA_ARB = $2071;
  WGL_TEXTURE_FORMAT_ARB = $2072;
  WGL_TEXTURE_TARGET_ARB = $2073;
  WGL_MIPMAP_TEXTURE_ARB = $2074;
  WGL_DEPTH_TEXTURE_FORMAT_NV = $20A5;
  WGL_TEXTURE_DEPTH_COMPONENT_NV = $20A6;
  GL_MULTISAMPLE_FILTER_HINT_NV = $8534;
  GL_DONT_CARE = $1100;
  GL_FASTEST = $1101;
  GL_NICEST = $1102;
  dep_008F6FB8: array[TOSWPBufferTextureTarget] of Integer = ($2078, $2079, $207A);   { WGL texture targets }
  dep_008F6FC4: array[TOSWPBufferTextureFormat] of Integer = ($2075, $2076);          { WGL texture formats }
var
  dep_0040AF14: ExceptClass;                                                          { SysUtils.Exception (its VMT self slot) }
function dep_00577DA8: HWND;                                                          { CreateUtilWindow }
procedure dep_00577E14(DC: HDC; Flags: Integer);
procedure dep_004B03B8;                                                               { ReadWGLExtensions }
procedure dep_004B0304;                                                               { CheckOpenGLError }
function dep_004089EC(hWnd: HWND): HDC; stdcall;                                      { GetDC }
function dep_00408CFC(hWnd: HWND; hDC: HDC): Integer; stdcall;                        { ReleaseDC }
function dep_004088C4(hWnd: HWND): BOOL; stdcall;                                     { DestroyWindow }
function dep_00408624(DC: HDC): Integer; stdcall;                                     { GetPixelFormat }
function dep_0040854C(DC: HDC; p2: Integer; p3: UINT; var p4: TPixelFormatDescriptor): BOOL; stdcall;  { DescribePixelFormat }
function dep_004AFF44(DC: HDC): HGLRC; stdcall;                                       { wglCreateContext }
function dep_004AFF64(p1, p2: HGLRC): BOOL; stdcall;                                  { wglShareLists }
procedure dep_004AFBDC(target, mode: Cardinal); stdcall;                              { glHint }
implementation
constructor TOSWContext.dep_004BFA64; begin end;
procedure TOSWContext.dep_004C0250; begin end;
procedure TOSWContext.dep_004C0464; begin end;
procedure TOSWContext.dep_004C04C8; begin end;
procedure TOSWWin32Context.dep_00578038; begin end;
procedure TOSWWin32Context.dep_0057805C(Attrib, Value: Integer); begin end;
procedure TOSWWin32Context.dep_00578178; begin end;
procedure TOSWWin32Context.dep_0057819C(Attrib, Value: Integer); begin end;
procedure TOSWWin32Context.dep_00578238(DC: HDC; MaxFormats: Cardinal; piFormats: PInteger; var NumFormats: Integer;
  BufferCount: Integer); begin end;
procedure TOSWWin32Context.dep_00578B58(DC: HDC); begin end;
function dep_00577DA8: HWND; begin Result := 0; end;
procedure dep_00577E14(DC: HDC; Flags: Integer); begin end;
procedure dep_004B03B8; begin end;
procedure dep_004B0304; begin end;
function dep_004089EC(hWnd: HWND): HDC; begin Result := 0; end;
function dep_00408CFC(hWnd: HWND; hDC: HDC): Integer; begin Result := 0; end;
function dep_004088C4(hWnd: HWND): BOOL; begin Result := False; end;
function dep_00408624(DC: HDC): Integer; begin Result := 0; end;
function dep_0040854C(DC: HDC; p2: Integer; p3: UINT; var p4: TPixelFormatDescriptor): BOOL; begin Result := False; end;
function dep_004AFF44(DC: HDC): HGLRC; begin Result := 0; end;
function dep_004AFF64(p1, p2: HGLRC): BOOL; begin Result := False; end;
procedure dep_004AFBDC(target, mode: Cardinal); begin end;
procedure TOSWWin32Context.DoCreateMemoryContext(OutputDevice: HWND; Width, Height: Integer; BufferCount: Integer);
var
  NumFormats: Integer;
  LocalHPBuffer: Integer;
  LocalDC: HDC;
  LocalRC: HGLRC;
  TempDC: HDC;
  TempWnd: HWND;
  Formats: array[0..31] of Integer;
  PFDescriptor: TPixelFormatDescriptor;
  ShareContext: TOSWWin32Context;
begin
  LocalHPBuffer := 0;
  LocalDC := 0;
  LocalRC := 0;
  TempWnd := dep_00577DA8;
  TempDC := dep_004089EC(TempWnd);
  try
    dep_00578B58(TempDC);
    try
      DoActivate;
      try
        dep_004B03B8;
        if dep_00901BED and dep_00901BEC then
        begin
          dep_00578038;
          dep_0057805C(WGL_DRAW_TO_PBUFFER_ARB, 1);
          if FPBufferRenderTexture and dep_00901BEF then
            if FPBufferTextureFormat = ptfRGB then
              dep_0057805C(WGL_BIND_TO_TEXTURE_RGB_ARB, 1)
            else if FPBufferTextureFormat = ptfRGBA then
              dep_0057805C(WGL_BIND_TO_TEXTURE_RGBA_ARB, 1);
          dep_00578238(TempDC, 32, @Formats, NumFormats, BufferCount);
          if NumFormats = 0 then
            raise dep_0040AF14.Create('Format not supported for pbuffer operation.');
          dep_00578178;
          if FPBufferRenderTexture and dep_00901BEF then
          begin
            if FPBufferDepthTexture and dep_00901BF5 then
              dep_0057819C(WGL_DEPTH_TEXTURE_FORMAT_NV, WGL_TEXTURE_DEPTH_COMPONENT_NV);
            dep_0057819C(WGL_TEXTURE_FORMAT_ARB, dep_008F6FC4[FPBufferTextureFormat]);
            dep_0057819C(WGL_TEXTURE_TARGET_ARB, dep_008F6FB8[FPBufferTextureTarget]);
            dep_0057819C(WGL_MIPMAP_TEXTURE_ARB, Ord(FPBufferMipmap));
          end;
          LocalHPBuffer := dep_0090212C(TempDC, Formats[0], Width, Height, @FPAttribs[0]);
          if LocalHPBuffer = 0 then
            raise dep_0040AF14.Create('Unabled to create pbuffer.');
          try
            LocalDC := dep_00902130(LocalHPBuffer);
            if LocalDC = 0 then
              raise dep_0040AF14.Create('Unabled to create pbuffer''s DC.');
            try
              LocalRC := dep_004AFF44(LocalDC);
              if LocalRC = 0 then
                raise dep_0040AF14.Create('Unabled to create pbuffer''s RC.');
            except
              dep_00902134(LocalHPBuffer, LocalDC);
              raise;
            end;
          except
            dep_00902138(LocalHPBuffer);
            raise;
          end;
        end;
        dep_004B0304;
      finally
        DoDeactivate;
      end;
    finally
      ShareContext := FShareContext;
      DoDestroyContext;
      FShareContext := ShareContext;
    end;
  finally
    dep_00408CFC(0, TempDC);
    dep_004088C4(TempWnd);
    FHPBuffer := LocalHPBuffer;
    FDC := LocalDC;
    FRC := LocalRC;
  end;
  dep_0040854C(FDC, dep_00408624(FDC), SizeOf(PFDescriptor), PFDescriptor);
  if (PFDescriptor.dwFlags and PFD_GENERIC_FORMAT) > 0 then
    FAcceleration := chaSoftware
  else
    FAcceleration := chaHardware;
  if IsValid then
  try
    dep_004C0464;
    dep_00577E14(FDC, 0);
    if dep_00901BC6 and dep_00901B34 then
      if FAntiAliasing in [aa2xHQ, aa4xHQ] then
        dep_004AFBDC(GL_MULTISAMPLE_FILTER_HINT_NV, GL_NICEST)
      else if FAntiAliasing in [aa2x, aa4x] then
        dep_004AFBDC(GL_MULTISAMPLE_FILTER_HINT_NV, GL_FASTEST)
      else
        dep_004AFBDC(GL_MULTISAMPLE_FILTER_HINT_NV, GL_DONT_CARE);
    if BufferCount > 1 then
      dep_00902498(BufferCount, @dep_008F4C78);
    ShareContext := FShareContext;
    if (ShareContext <> nil) and (ShareContext.FRC <> 0) then
      if dep_004AFF64(ShareContext.FRC, FRC) then
      begin
        FSharedContexts.Add(FShareContext);
        dep_004C0250;
      end;
    dep_004C04C8;
  except
  end;
end;
end.

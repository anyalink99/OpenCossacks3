unit OSWContext;
{$I oc3.inc}

{ The rendering context and OpenGL handle classes of the game (native 0x004BFA1C..0x004C1FAA). Translated from
  this repository's decomp/ recovery and checked routine by routine against the disassembly of the game binary.
  Native VMTs: TOSWContext 0x4BF1EC (size $44, slots 0..12 below), TOSWContextHandle 0x4BF278 (slots: 0 Transferable,
  1 DoAllocateHandle, 2 DoDestroyHandle, 3 Create), TOSWContextManager 0x4BF89C (size $14).
  Nothing here is streamed, saved or sent over the network. }

interface

uses
  Windows, SysUtils, Classes, OSWVectorTypes, OSWOpenGL;

resourcestring
  cCannotAlterAnActiveContext = 'Cannot alter an active context';   { 0x004BF9FC }
  cInvalidContextRegistration = 'Invalid context registration';     { 0x004BFA04 }
  cContextAlreadyCreated = 'Context already created';               { 0x004BFA0C }
  cContextNotCreated = 'Context not created';                       { 0x004BFA14 }

type
  { the render texture format (native TypeInfo 0x4BF160) }
  TOSWRenderTextureFormat = (rtfRGB, rtfRGBA);
  { the render texture target (native TypeInfo 0x4BF114) }
  TOSWRenderTextureTarget = (rttCubeMap, rtt1D, rtt2D);
  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ);
  TOSWRCOption = (rcoDoubleBuffered, rcoStereo);
  TOSWRCOptions = set of TOSWRCOption;
  TOSWContextAcceleration = (chaUnknown, chaHardware, chaSoftware);
  { pbuffer names used by the Win32 context: the same enumerations as the native render texture types }
  TOSWPBufferTextureFormat = TOSWRenderTextureFormat;
  TOSWPBufferTextureTarget = TOSWRenderTextureTarget;
  { the cube map face of a pbuffer render target (index into the Win32 context's cube map target table) }
  TOSWPBufferTarget = (pbtCubeMapPX, pbtCubeMapNX, pbtCubeMapPY, pbtCubeMapNY, pbtCubeMapPZ, pbtCubeMapNZ);

const
  ptfRGB = rtfRGB;
  ptfRGBA = rtfRGBA;
  pttCubeMap = rttCubeMap;
  ptt1D = rtt1D;
  ptt2D = rtt2D;

type
  TOSWContextManager = class;
  TOSWUniformVector2 = array[0..1] of Single;

  TOSWContext = class(TObject)
  protected
    FColorBits: Integer;                         { 04 }
    FAlphaBits: Integer;                         { 08 }
    FDepthBits: Integer;                         { 0C }
    FStencilBits: Integer;                       { 10 }
    FAccumBits: Integer;                         { 14 }
    FAuxBuffers: Integer;                        { 18 }
    FAntiAliasing: TOSWAntiAliasing;             { 1C }
    FOptions: TOSWRCOptions;                     { 1D }
    FOnDestroyContext: TNotifyEvent;             { 20 }
    FManager: TOSWContextManager;                { 28 }
    FActivationCount: Integer;                   { 2C }
    FOwnedHandles: TList;                        { 30 }
    FPBufferRenderTexture: Boolean;              { 34 }
    FPBufferDepthTexture: Boolean;               { 35 }
    FPBufferMipmap: Boolean;                     { 36 }
    FPBufferTextureFormat: TOSWRenderTextureFormat; { 37 }
    FPBufferTextureTarget: TOSWRenderTextureTarget; { 38 }
    FSharedContexts: TList;                      { 3C }
    FAcceleration: TOSWContextAcceleration;      { 40 }
  protected
    procedure BindAsTexture; virtual; abstract;                                       { slot 0 }
    procedure ReleaseAsTexture; virtual; abstract;                                    { slot 1 }
    procedure SetPBufferTarget(Target: TOSWPBufferTarget); virtual; abstract;         { slot 2 }
    procedure DoCreateContext(OutputDevice: HDC); virtual; abstract;                  { slot 3 }
    procedure DoCreateMemoryContext(OutputDevice: HWND; Width, Height: Integer;
      BufferCount: Integer); virtual; abstract;                                       { slot 4 }
    function DoShareLists(AContext: TOSWContext): Boolean; virtual; abstract;         { slot 5 }
    procedure DoDestroyContext; virtual; abstract;                                    { slot 6 }
    procedure DoActivate; virtual; abstract;                                          { slot 7 }
    procedure DoDeactivate; virtual; abstract;                                        { slot 8 }
  public
    constructor Create; virtual;                                                      { slot 9, 0x4BFA64 }
    destructor Destroy; override;                                                     { 0x4BFB00 }
    function IsValid: Boolean; virtual; abstract;                                     { slot 10 }
    procedure SwapBuffers; virtual; abstract;                                         { slot 11 }
    function RenderOutputDevice: HDC; virtual; abstract;                              { slot 12 }
    procedure Sub_004BFB54(Value: Boolean);                   { SetPBufferRenderTexture }
    procedure Sub_004BFBC0(Value: Boolean);                   { SetPBufferDepthTexture }
    procedure Sub_004BFC2C(Value: Boolean);                   { SetPBufferMipmap }
    procedure Sub_004BFC98(Value: TOSWRenderTextureFormat);   { SetPBufferTextureFormat }
    procedure Sub_004BFD04(Value: TOSWRenderTextureTarget);   { SetPBufferTextureTarget }
    procedure Sub_004BFD70(Value: Integer);                   { SetColorBits }
    procedure Sub_004BFDDC(Value: Integer);                   { SetAlphaBits }
    procedure Sub_004BFE48(Value: Integer);                   { SetDepthBits }
    procedure Sub_004BFEB4(Value: Integer);                   { SetStencilBits }
    procedure Sub_004BFF20(Value: Integer);                   { SetAccumBits }
    procedure Sub_004BFF8C(Value: Integer);                   { SetAuxBuffers }
    procedure Sub_004BFFF8(Value: TOSWRCOptions);             { SetOptions }
    procedure Sub_004C0070(Value: TOSWAntiAliasing);          { SetAntiAliasing }
    function Sub_004C00DC: Boolean;                           { GetActive }
    procedure Sub_004C00E4(Value: Boolean);                   { SetActive }
    procedure Sub_004C0110(OutputDevice: HDC);                { CreateContext }
    procedure Sub_004C01A8(OutputDevice: HWND; Width, Height: Integer; BufferCount: Integer); { CreateMemoryContext }
    procedure Sub_004C0250;                                   { PropagateSharedContext }
    procedure Sub_004C02CC(AContext: TOSWContext);            { ShareLists }
    procedure Sub_004C030C;                                   { DestroyContext }
    procedure Sub_004C0464;                                   { Activate }
    procedure Sub_004C04C8;                                   { Deactivate }
    function Sub_004C0564: TOSWContext;                       { FindCompatibleContext }
    procedure Activate; inline;
    procedure Deactivate; inline;
    property Active: Boolean read Sub_004C00DC write Sub_004C00E4;
    property ColorBits: Integer read FColorBits write Sub_004BFD70;
    property AlphaBits: Integer read FAlphaBits write Sub_004BFDDC;
    property DepthBits: Integer read FDepthBits write Sub_004BFE48;
    property StencilBits: Integer read FStencilBits write Sub_004BFEB4;
    property AccumBits: Integer read FAccumBits write Sub_004BFF20;
    property AuxBuffers: Integer read FAuxBuffers write Sub_004BFF8C;
    property AntiAliasing: TOSWAntiAliasing read FAntiAliasing write Sub_004C0070;
    property Options: TOSWRCOptions read FOptions write Sub_004BFFF8;
    property Acceleration: TOSWContextAcceleration read FAcceleration;
    property Manager: TOSWContextManager read FManager;
  end;

  TOSWContextClass = class of TOSWContext;

  TOSWContextHandle = class(TObject)
  protected
    FRenderingContext: TOSWContext;          { 04 }
    FHandle: Integer;                        { 08 }
    function Transferable: Boolean; virtual;                  { slot 0, 0x4C0804 }
    function DoAllocateHandle: Integer; virtual; abstract;    { slot 1 }
    procedure DoDestroyHandle; virtual; abstract;             { slot 2 }
  public
    constructor Create; virtual;                              { slot 3, 0x4C05A4 }
    constructor CreateAndAllocate(FailIfAllocationFailed: Boolean = True); { 0x4C05E0 }
    destructor Destroy; override;                             { 0x4C0668 }
    procedure Sub_004C0694;                                   { allocate without context registration }
    procedure Sub_004C06A4;                                   { ContextDestroying }
    procedure Sub_004C06C0;                                   { AllocateHandle }
    procedure Sub_004C0710;                                   { DestroyHandle }
    procedure AllocateHandle; inline;
    procedure DestroyHandle; inline;
    property Handle: Integer read FHandle;
    property RenderingContext: TOSWContext read FRenderingContext;
  end;

  TOSWContextHandleClass = class of TOSWContextHandle;

  TOSWVirtualHandle = class;
  TOSWVirtualHandleEvent = procedure(Sender: TOSWVirtualHandle; var Handle: Integer) of object;

  TOSWVirtualHandle = class(TOSWContextHandle)
  protected
    FOnAllocate: TOSWVirtualHandleEvent;     { 10 }
    FOnDestroy: TOSWVirtualHandleEvent;      { 18 }
    FTag: Integer;                           { 20 }
    function DoAllocateHandle: Integer; override;             { 0x4C0808 }
    procedure DoDestroyHandle; override;                      { 0x4C0828 }
  public
    property OnAllocate: TOSWVirtualHandleEvent read FOnAllocate write FOnAllocate;
    property OnDestroy: TOSWVirtualHandleEvent read FOnDestroy write FOnDestroy;
    property Tag: Integer read FTag write FTag;
  end;

  TOSWListHandle = class(TOSWContextHandle)
  protected
    function DoAllocateHandle: Integer; override;             { 0x4C084C }
    procedure DoDestroyHandle; override;                      { 0x4C0854 }
  end;

  TOSWTextureHandle = class(TOSWContextHandle)
  protected
    function DoAllocateHandle: Integer; override;             { 0x4C0870 }
    procedure DoDestroyHandle; override;                      { 0x4C0880 }
  end;

  TOSWOcclusionQueryHandle = class(TOSWContextHandle)
  protected
    FActive: Boolean;                        { 0C }
    function DoAllocateHandle: Integer; override;             { 0x4C089C }
    procedure DoDestroyHandle; override;                      { 0x4C08B0 }
  public
    procedure Sub_004C08D0;                                   { BeginOcclusionQuery }
    procedure Sub_004C08EC;                                   { EndOcclusionQuery }
    function Sub_004C0900: Integer;                           { PixelCount }
    property Active: Boolean read FActive;
  end;

  TOSWGLSLHandle = class(TOSWContextHandle)
  protected
    procedure DoDestroyHandle; override;                      { 0x4C0920 }
  public
    function Sub_004C093C: AnsiString;                        { InfoLog }
  end;

  TOSWShaderHandle = class(TOSWGLSLHandle)
  protected
    FShaderType: Cardinal;                   { 0C }
    function DoAllocateHandle: Integer; override;             { 0x4C0998 }
  public
    procedure Sub_004C09A8(const Source: AnsiString);         { ShaderSource }
    function Sub_004C09D4: Boolean;                           { CompileShader }
  end;

  TOSWShaderHandleClass = class of TOSWShaderHandle;

  TOSWVertexShaderHandle = class(TOSWShaderHandle)
  public
    constructor Create; override;                             { 0x4C0A08 }
  end;

  TOSWFragmentShaderHandle = class(TOSWShaderHandle)
  public
    constructor Create; override;                             { 0x4C0A44 }
  end;

  TOSWProgramHandle = class(TOSWGLSLHandle)
  protected
    function DoAllocateHandle: Integer; override;             { 0x4C0A80 }
  public
    procedure Sub_004C0A8C(ShaderType: TOSWShaderHandleClass; const ShaderSource: AnsiString;
      TreatWarningsAsErrors: Boolean);                        { AddShader, unregistered shader handle }
    procedure Sub_004C0C9C(ShaderType: TOSWShaderHandleClass; const ShaderSource: AnsiString;
      TreatWarningsAsErrors: Boolean = False);                { AddShader }
    procedure Sub_004C0EA0(Shader: TOSWShaderHandle);         { AttachObject }
    function Sub_004C0EB4: Boolean;                           { LinkProgram }
    function Sub_004C0EE8: Boolean;                           { ValidateProgram }
    function Sub_004C0F1C(const Name: AnsiString): Integer;   { GetAttribLocation }
    function Sub_004C0F3C(const Name: AnsiString): Integer;   { GetUniformLocation }
    procedure Sub_004C0F5C;                                   { UseProgramObject }
    procedure Sub_004C0F6C;                                   { EndUseProgramObject }
    procedure Sub_004C0F78(Location, Count: Integer; Values: PSingle);          { glUniform1fvARB }
    procedure Sub_004C0F90(const Name: AnsiString; Value: Single);               { SetUniform1f }
    procedure Sub_004C0FB8(const Name: AnsiString; Value: Integer);              { SetUniform1i }
    procedure Sub_004C0FDC(const Name: AnsiString; const Value: TOSWUniformVector2); { SetUniform2f }
    procedure Sub_004C1004(const Name: AnsiString; const Value: TAffineVector);  { SetUniform3f }
    procedure Sub_004C102C(const Name: AnsiString; const Value: TVector);        { SetUniform4f }
    procedure Sub_004C1058(const Name: AnsiString; const Value: TMatrix);        { SetUniformMatrix4fv }
    procedure Sub_004C1080(Location: Integer; Value: Single);                    { by location }
    procedure Sub_004C1094(Location: Integer; Value: Integer);
    procedure Sub_004C10A0(Location: Integer; const Value: TOSWUniformVector2);
    procedure Sub_004C10B0(Location: Integer; const Value: TAffineVector);
    procedure Sub_004C10C4(Location: Integer; const Value: TVector);
    procedure Sub_004C10DC(Location: Integer; const Value: TMatrix);
  end;

  TOSWRBOHandle = class(TOSWContextHandle)
  protected
    FInternalFormat: Cardinal;               { 0C }
    FWidth: Integer;                         { 10 }
    FHeight: Integer;                        { 14 }
    FStorageValid: Boolean;                  { 18 }
    FAntiAliasing: TOSWAntiAliasing;         { 19 }
    function DoAllocateHandle: Integer; override;             { 0x4C112C }
    procedure DoDestroyHandle; override;                      { 0x4C1140 }
  public
    constructor Create; override;                             { 0x4C1184 }
    procedure Sub_004C10EC(Value: Cardinal);                  { SetInternalFormat }
    procedure Sub_004C10FC(Value: Integer);                   { SetWidth }
    procedure Sub_004C110C(Value: Integer);                   { SetHeight }
    procedure Sub_004C111C(Value: TOSWAntiAliasing);          { SetAntiAliasing }
    procedure Sub_004C116C;                                   { forget the handle without deleting it }
    procedure Sub_004C11D8;                                   { allocate the storage }
    property InternalFormat: Cardinal read FInternalFormat write Sub_004C10EC;
    property Width: Integer read FWidth write Sub_004C10FC;
    property Height: Integer read FHeight write Sub_004C110C;
    property AntiAliasing: TOSWAntiAliasing read FAntiAliasing write Sub_004C111C;
    property StorageValid: Boolean read FStorageValid;
  end;

  TOSWFBOHandle = class(TOSWContextHandle)
  protected
    FBound: Boolean;                         { 0C }
    FDepthBuffer: TOSWRBOHandle;             { 10 }
    FExternalDepthBuffer: Boolean;           { 14 }
    FDepthOnly: Boolean;                     { 15 }
    function DoAllocateHandle: Integer; override;             { 0x4C1470 }
    procedure DoDestroyHandle; override;                      { 0x4C1484 }
  public
    constructor Create; override;                             { 0x4C151C }
    procedure Sub_004C14D8;                                   { forget handles without deleting them }
    procedure Sub_004C1564;                                   { Bind }
    procedure Sub_004C1580;                                   { UnBind }
    procedure Sub_004C159C(Mode: Cardinal);                   { glDrawBuffer }
    procedure Sub_004C15A4(Count: Integer; Buffers: PCardinal); { glDrawBuffersARB }
    procedure Sub_004C15B0(Mode: Cardinal);                   { glReadBuffer }
    procedure Sub_004C15BC;                                   { CheckComplete }
    procedure Sub_004C17D8(Attachment: Cardinal; RB: TOSWRBOHandle);      { AttachRenderBuffer }
    function Sub_004C180C(Attachment, InternalFormat: Cardinal; Width, Height: Integer): TOSWRBOHandle;
    procedure Sub_004C185C(Attachment, TexTarget, Texture: Cardinal; Level: Integer); { 1D texture }
    procedure Sub_004C187C(Attachment, TexTarget, Texture: Cardinal; Level: Integer); { 2D texture }
    procedure Sub_004C189C(Attachment, TexTarget, Texture: Cardinal; Level, ZOffset: Integer); { 3D texture }
    procedure Sub_004C18C0(Target, Texture: Cardinal; Width, Height: Integer; DepthBuffer: TOSWRBOHandle;
      DepthOnly: Boolean);                                    { set up the frame buffer for one texture }
    procedure Sub_004C1A40(Target, DepthTexture, ColorTexture: Cardinal; Width, Height: Integer;
      DepthBuffer: TOSWRBOHandle);                            { colour and depth textures }
    procedure Sub_004C1B84;                                   { free the own depth buffer }
    property Bound: Boolean read FBound;
    property DepthBuffer: TOSWRBOHandle read FDepthBuffer;
    property DepthOnly: Boolean read FDepthOnly;
  end;

  TOSWContextNotification = record
    obj: TObject;
    event: TNotifyEvent;
  end;

  TOSWContextManager = class(TObject)
  private
    FList: TThreadList;                      { 04 }
    FTerminated: Boolean;                    { 08 }
    FNotifications: array of TOSWContextNotification; { 0C }
    FCreatedRCCount: Integer;                { 10 }
  public
    constructor Create;                                       { 0x4C1BA4 }
    destructor Destroy; override;                             { 0x4C1BE8 }
    function Sub_004C1C18: TOSWContext;                       { CreateContext }
    procedure Sub_004C1C4C;                                   { Lock }
    procedure Sub_004C1C58;                                   { UnLock }
    function Sub_004C1C64: Integer;                           { ContextCount }
    procedure Sub_004C1C80(AContext: TOSWContext);            { RegisterContext }
    procedure Sub_004C1D38(AContext: TOSWContext);            { UnRegisterContext }
    procedure Sub_004C1DF0(AContext: TOSWContext);            { ContextCreatedBy }
    procedure Sub_004C1E34(AContext: TOSWContext);            { DestroyingContextBy }
    procedure Sub_004C1EE4;                                   { Terminate }
    function CreateContext: TOSWContext; inline;
    property Terminated: Boolean read FTerminated;
  end;

  EOSWContext = class(Exception);
  EOSWShader = class(EOSWContext);

var
  { 0x008F4D00: guards wglDeleteContext in the Win32 context (typed constant True) }
  G008F4D00: Boolean = True;
  { 0x008F4D04: names of TOSWAntiAliasing (read by the project settings) }
  cAntiAliasingNames: array[TOSWAntiAliasing] of AnsiString =
    ('aaDefault', 'aaNone', 'aa2x', 'aa2xHQ', 'aa4x', 'aa4xHQ');
  G008F4D04: array[TOSWAntiAliasing] of AnsiString absolute cAntiAliasingNames;
  { 0x008F4D1C: names of the vertical sync modes }
  cVSyncModeNames: array[0..1] of AnsiString = ('vsmSync', 'vsmNoSync');
  G008F4D1C: array[0..1] of AnsiString absolute cVSyncModeNames;
  { 0x008F4D24: registered context classes }
  vContextClasses: TList = nil;
  { 0x008F4D28: when set, deactivation and the GL delete calls of render/frame buffers are skipped (context lost);
    reset by DestroyContext }
  G008F4D28: Boolean = False;
  { 0x00902E5C }
  OSWContextManager: TOSWContextManager = nil;
  { PORT: 0x00902DDC, adapter driver version written by the hardware-info code (0x008D3229); data owner unclear
    (OSWOpenGL data area), declared here because only this unit and the hardware info read it }
  G00902DDC: Cardinal = 0;

function Sub_004BFA1C: TOSWContext;                           { CurrentContext }
procedure Sub_004BFA28(AClass: TOSWContextClass);             { RegisterContextClass }
function Sub_004BFA54: Boolean;
procedure Sub_004BFA5C(Value: Boolean);
procedure Sub_004C15B8(const Msg: AnsiString);                { framebuffer status report (empty in the game) }
procedure Sub_004C0710(H: TOSWContextHandle); overload; inline;
procedure Sub_004C06C0(H: TOSWContextHandle); overload; inline;
function CurrentOSWContext: TOSWContext; inline;
procedure RegisterOSWContextClass(AClass: TOSWContextClass); inline;

implementation

uses
  OC3Diag;

threadvar
  vCurrentContext: TOSWContext;              { TLS +$10 }

function Sub_004BFA1C: TOSWContext;
begin
  Result := vCurrentContext;
end;

function CurrentOSWContext: TOSWContext;
begin
  Result := Sub_004BFA1C;
end;

procedure Sub_004BFA28(AClass: TOSWContextClass);
begin
  if vContextClasses = nil then
    vContextClasses := TList.Create;
  vContextClasses.Add(AClass);
end;

procedure RegisterOSWContextClass(AClass: TOSWContextClass);
begin
  Sub_004BFA28(AClass);
end;

function Sub_004BFA54: Boolean;
begin
  Result := G008F4D28;
end;

procedure Sub_004BFA5C(Value: Boolean);
begin
  G008F4D28 := Value;
end;

procedure Sub_004C0710(H: TOSWContextHandle);
begin
  H.Sub_004C0710;
end;

procedure Sub_004C06C0(H: TOSWContextHandle);
begin
  H.Sub_004C06C0;
end;

{ TOSWContext }

constructor TOSWContext.Create;
begin
  inherited Create;
  FColorBits := 32;
  FStencilBits := 0;
  FAccumBits := 0;
  FAuxBuffers := 0;
  FOptions := [];
  FSharedContexts := TList.Create;
  FOwnedHandles := TList.Create;
  FAcceleration := chaUnknown;
  FPBufferRenderTexture := False;
  FPBufferDepthTexture := False;
  FPBufferMipmap := False;
  FPBufferTextureFormat := rtfRGB;
  FPBufferTextureTarget := rtt2D;
  OSWContextManager.Sub_004C1C80(Self);
end;

destructor TOSWContext.Destroy;
begin
  if IsValid then
    Sub_004C030C;
  OSWContextManager.Sub_004C1D38(Self);
  FOwnedHandles.Free;
  FSharedContexts.Free;
  inherited Destroy;
end;

procedure TOSWContext.Sub_004BFB54(Value: Boolean);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FPBufferRenderTexture := Value;
end;

procedure TOSWContext.Sub_004BFBC0(Value: Boolean);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FPBufferDepthTexture := Value;
end;

procedure TOSWContext.Sub_004BFC2C(Value: Boolean);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FPBufferMipmap := Value;
end;

procedure TOSWContext.Sub_004BFC98(Value: TOSWRenderTextureFormat);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FPBufferTextureFormat := Value;
end;

procedure TOSWContext.Sub_004BFD04(Value: TOSWRenderTextureTarget);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FPBufferTextureTarget := Value;
end;

procedure TOSWContext.Sub_004BFD70(Value: Integer);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FColorBits := Value;
end;

procedure TOSWContext.Sub_004BFDDC(Value: Integer);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FAlphaBits := Value;
end;

procedure TOSWContext.Sub_004BFE48(Value: Integer);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FDepthBits := Value;
end;

procedure TOSWContext.Sub_004BFEB4(Value: Integer);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FStencilBits := Value;
end;

procedure TOSWContext.Sub_004BFF20(Value: Integer);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FAccumBits := Value;
end;

procedure TOSWContext.Sub_004BFF8C(Value: Integer);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FAuxBuffers := Value;
end;

procedure TOSWContext.Sub_004BFFF8(Value: TOSWRCOptions);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FOptions := Value;
end;

procedure TOSWContext.Sub_004C0070(Value: TOSWAntiAliasing);
begin
  if Sub_004C00DC then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FAntiAliasing := Value;
end;

function TOSWContext.Sub_004C00DC: Boolean;
begin
  Result := FActivationCount > 0;
end;

procedure TOSWContext.Sub_004C00E4(Value: Boolean);
begin
  { activation can be nested }
  while Value <> Sub_004C00DC do
    if Value then
      Sub_004C0464
    else
      Sub_004C04C8;
end;

procedure TOSWContext.Sub_004C0110(OutputDevice: HDC);
begin
  if IsValid then
    raise EOSWContext.Create(cContextAlreadyCreated);
  FAcceleration := chaUnknown;
  DoCreateContext(OutputDevice);
  if FSharedContexts.IndexOf(Self) < 0 then
    FSharedContexts.Add(Self);
  FManager.Sub_004C1DF0(Self);
end;

procedure TOSWContext.Sub_004C01A8(OutputDevice: HWND; Width, Height: Integer; BufferCount: Integer);
begin
  if IsValid then
    raise EOSWContext.Create(cContextAlreadyCreated);
  FAcceleration := chaUnknown;
  DoCreateMemoryContext(OutputDevice, Width, Height, BufferCount);
  if FSharedContexts.IndexOf(Self) < 0 then
    FSharedContexts.Add(Self);
  FManager.Sub_004C1DF0(Self);
end;

procedure TOSWContext.Sub_004C0250;
var
  I, J: Integer;
  OtherContext: TOSWContext;
begin
  for I := 0 to FSharedContexts.Count - 1 do
    if TOSWContext(FSharedContexts[I]) <> Self then
    begin
      OtherContext := TOSWContext(FSharedContexts[I]);
      OtherContext.FSharedContexts.Clear;
      for J := 0 to FSharedContexts.Count - 1 do
        OtherContext.FSharedContexts.Add(FSharedContexts[J]);
    end;
end;

procedure TOSWContext.Sub_004C02CC(AContext: TOSWContext);
begin
  if IsValid then
    if FSharedContexts.IndexOf(AContext) < 0 then
      if DoShareLists(AContext) then
      begin
        FSharedContexts.Add(AContext);
        Sub_004C0250;
      end;
end;

procedure TOSWContext.Sub_004C030C;
var
  OldContext, Compatible: TOSWContext;
  I: Integer;
  H: TOSWContextHandle;
begin
  if vCurrentContext <> Self then
  begin
    OldContext := vCurrentContext;
    if OldContext <> nil then
      OldContext.Sub_004C04C8;
  end
  else
    OldContext := nil;
  Sub_004C0464;
  try
    Compatible := Sub_004C0564;
    if Compatible <> nil then
    begin
      { transfer the handles to the compatible context }
      for I := FOwnedHandles.Count - 1 downto 0 do
      begin
        Compatible.FOwnedHandles.Add(FOwnedHandles[I]);
        TOSWContextHandle(FOwnedHandles[I]).FRenderingContext := Compatible;
      end;
    end
    else
      for I := FOwnedHandles.Count - 1 downto 0 do
      begin
        H := TOSWContextHandle(FOwnedHandles[I]);
        H.DoDestroyHandle;
        H.FHandle := 0;
        H.FRenderingContext := nil;
      end;
    FOwnedHandles.Clear;
    FManager.Sub_004C1E34(Self);
    FSharedContexts.Remove(Self);
    Sub_004C0250;
    FSharedContexts.Clear;
    Sub_004C00E4(False);
    DoDestroyContext;
  finally
    if OldContext <> nil then
      OldContext.Sub_004C0464;
  end;
  G008F4D28 := False;
  FAcceleration := chaUnknown;
end;

procedure TOSWContext.Sub_004C0464;
begin
  if IsValid and (FActivationCount = 0) then
  begin
    try
      DoActivate;
    except
      { the game swallows activation failures here }
      on E: Exception do     { PORT: OC3Diag: the failure goes to the session log }
        DiagSessionWrite('context activation failed (swallowed as the original): ' + E.Message);
    end;
    vCurrentContext := Self;
  end;
  Inc(FActivationCount);
end;

procedure TOSWContext.Sub_004C04C8;
begin
  if (vCurrentContext = Self) and (FActivationCount > 0) then
  begin
    Dec(FActivationCount);
    if FActivationCount = 0 then
    begin
      if not IsValid then
        raise EOSWContext.Create(cContextNotCreated);
      if not G008F4D28 then
        DoDeactivate;
      vCurrentContext := nil;
    end;
  end;
end;

function TOSWContext.Sub_004C0564: TOSWContext;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FSharedContexts.Count - 1 do
    if TOSWContext(FSharedContexts[I]) <> Self then
    begin
      Result := TOSWContext(FSharedContexts[I]);
      Break;
    end;
end;

procedure TOSWContext.Activate;
begin
  Sub_004C0464;
end;

procedure TOSWContext.Deactivate;
begin
  Sub_004C04C8;
end;

{ TOSWContextHandle }

constructor TOSWContextHandle.Create;
begin
  FHandle := 0;
  inherited Create;
end;

constructor TOSWContextHandle.CreateAndAllocate(FailIfAllocationFailed: Boolean);
begin
  Create;
  Sub_004C06C0;
  if FailIfAllocationFailed and (FHandle = 0) then
    raise EOSWContext.Create('Auto-allocation failed');
end;

destructor TOSWContextHandle.Destroy;
begin
  Sub_004C0710;
  inherited Destroy;
end;

function TOSWContextHandle.Transferable: Boolean;
begin
  Result := True;
end;

procedure TOSWContextHandle.Sub_004C0694;
begin
  FHandle := DoAllocateHandle;
end;

procedure TOSWContextHandle.Sub_004C06A4;
begin
  if FHandle <> 0 then
  begin
    { always in the original context or a compatible one }
    DoDestroyHandle;
    FHandle := 0;
    FRenderingContext := nil;
  end;
end;

procedure TOSWContextHandle.Sub_004C06C0;
begin
  if (FHandle = 0) and (vCurrentContext <> nil) then
  begin
    FHandle := DoAllocateHandle;
    if FHandle <> 0 then
    begin
      FRenderingContext := vCurrentContext;
      vCurrentContext.FOwnedHandles.Add(Self);
    end;
  end;
end;

procedure TOSWContextHandle.Sub_004C0710;
var
  OldContext, Ctx: TOSWContext;
begin
  if FHandle <> 0 then
  begin
    FRenderingContext.FOwnedHandles.Remove(Self);
    if (vCurrentContext = FRenderingContext) or
      ((vCurrentContext <> nil) and (vCurrentContext.FSharedContexts.IndexOf(FRenderingContext) >= 0)) then
      DoDestroyHandle
    else
    begin
      OldContext := vCurrentContext;
      if OldContext <> nil then
        OldContext.Sub_004C04C8;
      FRenderingContext.Sub_004C0464;
      Ctx := FRenderingContext;
      try
        DoDestroyHandle;
      finally
        Ctx.Sub_004C04C8;
        if OldContext <> nil then
          OldContext.Sub_004C0464;
      end;
    end;
    FHandle := 0;
    FRenderingContext := nil;
  end;
end;

procedure TOSWContextHandle.AllocateHandle;
begin
  Sub_004C06C0;
end;

procedure TOSWContextHandle.DestroyHandle;
begin
  Sub_004C0710;
end;

{ TOSWVirtualHandle }

function TOSWVirtualHandle.DoAllocateHandle: Integer;
begin
  Result := 0;
  if Assigned(FOnAllocate) then
    FOnAllocate(Self, Result);
end;

procedure TOSWVirtualHandle.DoDestroyHandle;
begin
  ClearGLError;
  if Assigned(FOnDestroy) then
    FOnDestroy(Self, FHandle);
  CheckOpenGLError;
end;

{ TOSWListHandle }

function TOSWListHandle.DoAllocateHandle: Integer;
begin
  Result := Integer(glGenLists(1));
end;

procedure TOSWListHandle.DoDestroyHandle;
begin
  ClearGLError;
  glDeleteLists(Cardinal(FHandle), 1);
  CheckOpenGLError;
end;

{ TOSWTextureHandle }

function TOSWTextureHandle.DoAllocateHandle: Integer;
begin
  glGenTextures(1, @Result);
end;

procedure TOSWTextureHandle.DoDestroyHandle;
begin
  glGetError;
  glDeleteTextures(1, @FHandle);
  CheckOpenGLError;
end;

{ TOSWOcclusionQueryHandle }

function TOSWOcclusionQueryHandle.DoAllocateHandle: Integer;
begin
  glGenQueriesARB(1, @Result);
end;

procedure TOSWOcclusionQueryHandle.DoDestroyHandle;
begin
  glGetError;
  glDeleteQueriesARB(1, @FHandle);
  CheckOpenGLError;
end;

procedure TOSWOcclusionQueryHandle.Sub_004C08D0;
begin
  glBeginQueryARB($8914, Cardinal(FHandle));    { GL_SAMPLES_PASSED_ARB }
  FActive := True;
end;

procedure TOSWOcclusionQueryHandle.Sub_004C08EC;
begin
  FActive := False;
  glEndQueryARB($8914);
end;

function TOSWOcclusionQueryHandle.Sub_004C0900: Integer;
begin
  Result := 0;
  glGetQueryObjectuivARB(Cardinal(FHandle), $8866, @Result);   { GL_QUERY_RESULT_ARB }
end;

{ TOSWGLSLHandle }

procedure TOSWGLSLHandle.DoDestroyHandle;
begin
  ClearGLError;
  glDeleteObjectARB(Cardinal(FHandle));
  CheckOpenGLError;
end;

function TOSWGLSLHandle.Sub_004C093C: AnsiString;
var
  MaxLength: Integer;
begin
  MaxLength := 0;
  glGetObjectParameterivARB(Cardinal(FHandle), $8B84, @MaxLength);   { GL_OBJECT_INFO_LOG_LENGTH_ARB }
  SetLength(Result, MaxLength);
  if MaxLength > 0 then
  begin
    glGetInfoLogARB(Cardinal(FHandle), MaxLength, @MaxLength, @Result[1]);
    SetLength(Result, MaxLength);
  end;
end;

{ TOSWShaderHandle }

function TOSWShaderHandle.DoAllocateHandle: Integer;
begin
  Result := Integer(glCreateShaderObjectARB(FShaderType));
end;

procedure TOSWShaderHandle.Sub_004C09A8(const Source: AnsiString);
var
  P: PAnsiChar;
begin
  P := PAnsiChar(Source);
  glShaderSourceARB(Cardinal(FHandle), 1, @P, nil);
end;

function TOSWShaderHandle.Sub_004C09D4: Boolean;
var
  Compiled: Integer;
begin
  glCompileShaderARB(Cardinal(FHandle));
  Compiled := 0;
  glGetObjectParameterivARB(Cardinal(FHandle), $8B81, @Compiled);   { GL_OBJECT_COMPILE_STATUS_ARB }
  Result := Compiled <> 0;
end;

{ TOSWVertexShaderHandle }

constructor TOSWVertexShaderHandle.Create;
begin
  FShaderType := $8B31;    { GL_VERTEX_SHADER_ARB }
  inherited Create;
end;

{ TOSWFragmentShaderHandle }

constructor TOSWFragmentShaderHandle.Create;
begin
  FShaderType := $8B30;    { GL_FRAGMENT_SHADER_ARB }
  inherited Create;
end;

{ TOSWProgramHandle }

function TOSWProgramHandle.DoAllocateHandle: Integer;
begin
  Result := Integer(glCreateProgramObjectARB());
end;

procedure TOSWProgramHandle.Sub_004C0A8C(ShaderType: TOSWShaderHandleClass; const ShaderSource: AnsiString;
  TreatWarningsAsErrors: Boolean);
var
  Shader: TOSWShaderHandle;
begin
  Shader := ShaderType.Create;
  Shader.Sub_004C0694;
  try
    if Shader.FHandle = 0 then
      raise EOSWShader.Create('Couldn''t allocate ' + ShaderType.ClassName);
    Shader.Sub_004C09A8(ShaderSource);
    if (not Shader.Sub_004C09D4) or
      (TreatWarningsAsErrors and (Pos('warning', LowerCase(Shader.Sub_004C093C)) > 0)) then
      raise EOSWShader.Create(Shader.ClassName + ': ' + Shader.Sub_004C093C);
    Sub_004C0EA0(Shader);
  finally
    Shader.Sub_004C06A4;
    Shader.Free;
  end;
  CheckOpenGLError;
end;

procedure TOSWProgramHandle.Sub_004C0C9C(ShaderType: TOSWShaderHandleClass; const ShaderSource: AnsiString;
  TreatWarningsAsErrors: Boolean);
var
  Shader: TOSWShaderHandle;
begin
  Shader := TOSWShaderHandle(ShaderType.CreateAndAllocate(True));
  try
    if Shader.FHandle = 0 then
      raise EOSWShader.Create('Couldn''t allocate ' + ShaderType.ClassName);
    Shader.Sub_004C09A8(ShaderSource);
    if (not Shader.Sub_004C09D4) or
      (TreatWarningsAsErrors and (Pos('warning', LowerCase(Shader.Sub_004C093C)) > 0)) then
      raise EOSWShader.Create(Shader.ClassName + ': ' + Shader.Sub_004C093C);
    Sub_004C0EA0(Shader);
  finally
    Shader.Free;
  end;
  CheckOpenGLError;
end;

procedure TOSWProgramHandle.Sub_004C0EA0(Shader: TOSWShaderHandle);
begin
  glAttachObjectARB(Cardinal(FHandle), Cardinal(Shader.FHandle));
end;

function TOSWProgramHandle.Sub_004C0EB4: Boolean;
var
  Linked: Integer;
begin
  glLinkProgramARB(Cardinal(FHandle));
  Linked := 0;
  glGetObjectParameterivARB(Cardinal(FHandle), $8B82, @Linked);    { GL_OBJECT_LINK_STATUS_ARB }
  Result := Linked <> 0;
end;

function TOSWProgramHandle.Sub_004C0EE8: Boolean;
var
  Validated: Integer;
begin
  glValidateProgramARB(Cardinal(FHandle));
  Validated := 0;
  glGetObjectParameterivARB(Cardinal(FHandle), $8B83, @Validated); { GL_OBJECT_VALIDATE_STATUS_ARB }
  Result := Validated <> 0;
end;

function TOSWProgramHandle.Sub_004C0F1C(const Name: AnsiString): Integer;
begin
  Result := glGetAttribLocationARB(Cardinal(FHandle), PAnsiChar(Name));
end;

function TOSWProgramHandle.Sub_004C0F3C(const Name: AnsiString): Integer;
begin
  Result := glGetUniformLocationARB(Cardinal(FHandle), PAnsiChar(Name));
end;

procedure TOSWProgramHandle.Sub_004C0F5C;
begin
  glUseProgramObjectARB(Cardinal(FHandle));
end;

procedure TOSWProgramHandle.Sub_004C0F6C;
begin
  glUseProgramObjectARB(0);
end;

procedure TOSWProgramHandle.Sub_004C0F78(Location, Count: Integer; Values: PSingle);
begin
  glUniform1fvARB(Location, Count, Pointer(Values));
end;

procedure TOSWProgramHandle.Sub_004C0F90(const Name: AnsiString; Value: Single);
begin
  glUniform1fARB(Sub_004C0F3C(Name), Value);
end;

procedure TOSWProgramHandle.Sub_004C0FB8(const Name: AnsiString; Value: Integer);
begin
  glUniform1iARB(Sub_004C0F3C(Name), Value);
end;

procedure TOSWProgramHandle.Sub_004C0FDC(const Name: AnsiString; const Value: TOSWUniformVector2);
begin
  glUniform2fARB(Sub_004C0F3C(Name), Value[0], Value[1]);
end;

procedure TOSWProgramHandle.Sub_004C1004(const Name: AnsiString; const Value: TAffineVector);
begin
  glUniform3fARB(Sub_004C0F3C(Name), Value[0], Value[1], Value[2]);
end;

procedure TOSWProgramHandle.Sub_004C102C(const Name: AnsiString; const Value: TVector);
begin
  glUniform4fARB(Sub_004C0F3C(Name), Value[0], Value[1], Value[2], Value[3]);
end;

procedure TOSWProgramHandle.Sub_004C1058(const Name: AnsiString; const Value: TMatrix);
begin
  glUniformMatrix4fvARB(Sub_004C0F3C(Name), 1, False, @Value);
end;

procedure TOSWProgramHandle.Sub_004C1080(Location: Integer; Value: Single);
begin
  glUniform1fARB(Location, Value);
end;

procedure TOSWProgramHandle.Sub_004C1094(Location: Integer; Value: Integer);
begin
  glUniform1iARB(Location, Value);
end;

procedure TOSWProgramHandle.Sub_004C10A0(Location: Integer; const Value: TOSWUniformVector2);
begin
  glUniform2fARB(Location, Value[0], Value[1]);
end;

procedure TOSWProgramHandle.Sub_004C10B0(Location: Integer; const Value: TAffineVector);
begin
  glUniform3fARB(Location, Value[0], Value[1], Value[2]);
end;

procedure TOSWProgramHandle.Sub_004C10C4(Location: Integer; const Value: TVector);
begin
  glUniform4fARB(Location, Value[0], Value[1], Value[2], Value[3]);
end;

procedure TOSWProgramHandle.Sub_004C10DC(Location: Integer; const Value: TMatrix);
begin
  glUniformMatrix4fvARB(Location, 1, False, @Value);
end;

{ TOSWRBOHandle }

type
  TglRenderbufferStorageMultisampleEXT = procedure(Target: Cardinal; Samples: Integer; InternalFormat: Cardinal;
    Width, Height: Integer); stdcall;
  TglRenderbufferStorageMultisampleCoverageNV = procedure(Target: Cardinal; CoverageSamples, ColorSamples: Integer;
    InternalFormat: Cardinal; Width, Height: Integer); stdcall;

function TOSWRBOHandle.DoAllocateHandle: Integer;
begin
  glGenRenderbuffersEXT(1, @Result);
end;

procedure TOSWRBOHandle.DoDestroyHandle;
begin
  glGetError;
  if not G008F4D28 then
    glDeleteRenderbuffersEXT(1, @FHandle);
  FStorageValid := False;
  CheckOpenGLError;
end;

constructor TOSWRBOHandle.Create;
begin
  FInternalFormat := $81A6;    { GL_DEPTH_COMPONENT24 }
  FWidth := 512;
  FHeight := 512;
  FStorageValid := False;
  FAntiAliasing := aaNone;
  inherited Create;
end;

procedure TOSWRBOHandle.Sub_004C10EC(Value: Cardinal);
begin
  if Value <> FInternalFormat then
  begin
    FInternalFormat := Value;
    FStorageValid := False;
  end;
end;

procedure TOSWRBOHandle.Sub_004C10FC(Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    FStorageValid := False;
  end;
end;

procedure TOSWRBOHandle.Sub_004C110C(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    FStorageValid := False;
  end;
end;

procedure TOSWRBOHandle.Sub_004C111C(Value: TOSWAntiAliasing);
begin
  if Value <> FAntiAliasing then
  begin
    FAntiAliasing := Value;
    FStorageValid := False;
  end;
end;

procedure TOSWRBOHandle.Sub_004C116C;
begin
  glGetError;
  FHandle := 0;
  FStorageValid := False;
  CheckOpenGLError;
end;

procedure TOSWRBOHandle.Sub_004C11D8;
const
  GL_RENDERBUFFER_EXT = $8D41;
  GL_MAX_SAMPLES_EXT = $8D57;
var
  MaxSamples: Integer;

  procedure Plain;
  begin
    glRenderbufferStorageEXT(GL_RENDERBUFFER_EXT, FInternalFormat, FWidth, FHeight);
  end;

  procedure Multi(Samples: Integer);
  begin
    TglRenderbufferStorageMultisampleEXT(glRenderbufferStorageMultisampleEXT)(GL_RENDERBUFFER_EXT, Samples,
      FInternalFormat, FWidth, FHeight);
  end;

  procedure Coverage(Samples: Integer);
  begin
    TglRenderbufferStorageMultisampleCoverageNV(glRenderbufferStorageMultisampleCoverageNV)(GL_RENDERBUFFER_EXT,
      Samples, Samples, FInternalFormat, FWidth, FHeight);
  end;

begin
  if FHandle = 0 then
    Sub_004C06C0;
  if (FHandle > 0) and not FStorageValid then
  begin
    glBindRenderbufferEXT(GL_RENDERBUFFER_EXT, Cardinal(FHandle));
    if (FAntiAliasing = aaNone) or not GL_EXT_framebuffer_multisample or not GL_EXT_framebuffer_blit or
      ((Ord(GetGLVendor) = 2) and (G00902DDC > $20012)) then
      Plain
    else
    begin
      glGetIntegerv(GL_MAX_SAMPLES_EXT, @MaxSamples);
      case FAntiAliasing of
        aa2x:
          if MaxSamples >= 2 then Multi(2) else Plain;
        aa2xHQ:
          if MaxSamples >= 2 then
          begin
            if GL_NV_framebuffer_multisample_coverage then Coverage(2) else Multi(2);
          end
          else
            Plain;
        aa4x:
          if MaxSamples >= 4 then Multi(4)
          else if MaxSamples >= 2 then Multi(2)
          else Plain;
        aa4xHQ:
          if MaxSamples >= 4 then
          begin
            if GL_NV_framebuffer_multisample_coverage then Coverage(4) else Multi(4);
          end
          else if MaxSamples >= 2 then
          begin
            if GL_NV_framebuffer_multisample_coverage then Coverage(2) else Multi(2);
          end
          else
            Plain;
      end;
    end;
    FStorageValid := True;
  end;
end;

{ TOSWFBOHandle }

const
  GL_FRAMEBUFFER_EXT = $8D40;
  GL_COLOR_ATTACHMENT0_EXT = $8CE0;
  GL_DEPTH_ATTACHMENT_EXT = $8D00;

function TOSWFBOHandle.DoAllocateHandle: Integer;
begin
  glGenFramebuffersEXT(1, @Result);
end;

procedure TOSWFBOHandle.DoDestroyHandle;
begin
  glGetError;
  if (FDepthBuffer <> nil) and not FExternalDepthBuffer then
    FDepthBuffer.Destroy;
  if not G008F4D28 then
    glDeleteFramebuffersEXT(1, @FHandle);
  CheckOpenGLError;
  FHandle := 0;
  FExternalDepthBuffer := False;
  FDepthBuffer := nil;
  FBound := False;
  FDepthOnly := False;
end;

constructor TOSWFBOHandle.Create;
begin
  FBound := False;
  FDepthBuffer := nil;
  FExternalDepthBuffer := False;
  FDepthOnly := False;
  inherited Create;
end;

procedure TOSWFBOHandle.Sub_004C14D8;
begin
  glGetError;
  if (FDepthBuffer <> nil) and not FExternalDepthBuffer then
  begin
    FDepthBuffer.Sub_004C116C;
    FDepthBuffer.Destroy;
  end;
  CheckOpenGLError;
  FHandle := 0;
  FExternalDepthBuffer := False;
  FDepthBuffer := nil;
  FBound := False;
  FDepthOnly := False;
end;

procedure TOSWFBOHandle.Sub_004C1564;
begin
  glBindFramebufferEXT(GL_FRAMEBUFFER_EXT, Cardinal(FHandle));
  FBound := True;
end;

procedure TOSWFBOHandle.Sub_004C1580;
begin
  glBindFramebufferEXT(GL_FRAMEBUFFER_EXT, 0);
  FBound := False;
end;

procedure TOSWFBOHandle.Sub_004C159C(Mode: Cardinal);
begin
  glDrawBuffer(Mode);
end;

procedure TOSWFBOHandle.Sub_004C15A4(Count: Integer; Buffers: PCardinal);
begin
  glDrawBuffersARB(Count, Pointer(Buffers));
end;

procedure TOSWFBOHandle.Sub_004C15B0(Mode: Cardinal);
begin
  glReadBuffer(Mode);
end;

procedure Sub_004C15B8(const Msg: AnsiString);
begin
end;

procedure TOSWFBOHandle.Sub_004C15BC;
begin
  case glCheckFramebufferStatusEXT(GL_FRAMEBUFFER_EXT) of
    $8CD5: Exit;    { GL_FRAMEBUFFER_COMPLETE_EXT }
    $8CD6: Sub_004C15B8('Incomplete attachment');
    $8CD7: Sub_004C15B8('Missing attachment');
    $8CD8: Sub_004C15B8('Duplicate attachment');
    $8CD9: Sub_004C15B8('Incomplete dimensions');
    $8CDA: Sub_004C15B8('Incomplete formats');
    $8CDB: Sub_004C15B8('Incomplete draw buffer');
    $8CDC: Sub_004C15B8('Incomplete read buffer');
    $8D56: Sub_004C15B8('Incomplete multisample buffer');
    $8CDD: Sub_004C15B8('Framebuffer unsupported');
  else
    Sub_004C15B8('Framebuffer object status is invalid');
  end;
end;

procedure TOSWFBOHandle.Sub_004C17D8(Attachment: Cardinal; RB: TOSWRBOHandle);
begin
  if RB = nil then
    Exit;
  if not RB.FStorageValid then
    RB.Sub_004C11D8;
  glFramebufferRenderbufferEXT(GL_FRAMEBUFFER_EXT, Attachment, $8D41, Cardinal(RB.FHandle));
end;

function TOSWFBOHandle.Sub_004C180C(Attachment, InternalFormat: Cardinal; Width, Height: Integer): TOSWRBOHandle;
begin
  Result := TOSWRBOHandle.Create;
  Result.Sub_004C10EC(InternalFormat);
  Result.Sub_004C10FC(Width);
  Result.Sub_004C110C(Height);
  Sub_004C17D8(Attachment, Result);
end;

procedure TOSWFBOHandle.Sub_004C185C(Attachment, TexTarget, Texture: Cardinal; Level: Integer);
begin
  glFramebufferTexture1DEXT(GL_FRAMEBUFFER_EXT, Attachment, TexTarget, Texture, Level);
end;

procedure TOSWFBOHandle.Sub_004C187C(Attachment, TexTarget, Texture: Cardinal; Level: Integer);
begin
  glFramebufferTexture2DEXT(GL_FRAMEBUFFER_EXT, Attachment, TexTarget, Texture, Level);
end;

procedure TOSWFBOHandle.Sub_004C189C(Attachment, TexTarget, Texture: Cardinal; Level, ZOffset: Integer);
begin
  glFramebufferTexture3DEXT(GL_FRAMEBUFFER_EXT, Attachment, TexTarget, Texture, Level, ZOffset);
end;

procedure TOSWFBOHandle.Sub_004C18C0(Target, Texture: Cardinal; Width, Height: Integer; DepthBuffer: TOSWRBOHandle;
  DepthOnly: Boolean);
begin
  if FHandle = 0 then
    Sub_004C06C0;
  if (FDepthBuffer <> nil) and not FExternalDepthBuffer then
  begin
    FDepthBuffer.Destroy;
    FDepthBuffer := nil;
  end;
  FDepthBuffer := DepthBuffer;
  if FDepthBuffer <> nil then
    FExternalDepthBuffer := True
  else
    FExternalDepthBuffer := False;
  FDepthOnly := DepthOnly;
  Sub_004C1564;
  if (DepthBuffer = nil) and not FDepthOnly then
    FDepthBuffer := Sub_004C180C(GL_DEPTH_ATTACHMENT_EXT, $81A6, Width, Height);
  if DepthBuffer <> nil then
  begin
    FDepthBuffer.Sub_004C10FC(Width);
    FDepthBuffer.Sub_004C110C(Height);
    Sub_004C17D8(GL_DEPTH_ATTACHMENT_EXT, FDepthBuffer);
  end;
  if Target = $0DE0 then          { GL_TEXTURE_1D }
  begin
    if FDepthOnly then
      Sub_004C185C(GL_DEPTH_ATTACHMENT_EXT, Target, Texture, 0)
    else
      Sub_004C185C(GL_COLOR_ATTACHMENT0_EXT, Target, Texture, 0);
  end
  else if Target = $806F then     { GL_TEXTURE_3D }
  begin
    if FDepthOnly then
      Sub_004C189C(GL_DEPTH_ATTACHMENT_EXT, Target, Texture, 0, 0)
    else
      Sub_004C189C(GL_COLOR_ATTACHMENT0_EXT, Target, Texture, 0, 0);
  end
  else
  begin
    if FDepthOnly then
      Sub_004C187C(GL_DEPTH_ATTACHMENT_EXT, Target, Texture, 0)
    else
      Sub_004C187C(GL_COLOR_ATTACHMENT0_EXT, Target, Texture, 0);
  end;
  if FDepthOnly then
  begin
    Sub_004C159C(0);
    Sub_004C15B0(0);
  end;
  Sub_004C15BC;
  Sub_004C1580;
end;

procedure TOSWFBOHandle.Sub_004C1A40(Target, DepthTexture, ColorTexture: Cardinal; Width, Height: Integer;
  DepthBuffer: TOSWRBOHandle);
begin
  if FHandle = 0 then
    Sub_004C06C0;
  if (FDepthBuffer <> nil) and not FExternalDepthBuffer then
  begin
    FDepthBuffer.Destroy;
    FDepthBuffer := nil;
  end;
  FDepthBuffer := DepthBuffer;
  if FDepthBuffer <> nil then
    FExternalDepthBuffer := True
  else
    FExternalDepthBuffer := False;
  FDepthOnly := False;
  Sub_004C1564;
  if DepthBuffer = nil then
    FDepthBuffer := Sub_004C180C(GL_DEPTH_ATTACHMENT_EXT, $81A6, Width, Height);
  if DepthBuffer <> nil then
  begin
    FDepthBuffer.Sub_004C10FC(Width);
    FDepthBuffer.Sub_004C110C(Height);
    Sub_004C17D8(GL_DEPTH_ATTACHMENT_EXT, FDepthBuffer);
  end;
  if Target = $0DE0 then
  begin
    Sub_004C185C(GL_DEPTH_ATTACHMENT_EXT, Target, DepthTexture, 0);
    Sub_004C185C(GL_COLOR_ATTACHMENT0_EXT, Target, ColorTexture, 0);
  end
  else if Target = $806F then
  begin
    Sub_004C189C(GL_DEPTH_ATTACHMENT_EXT, Target, DepthTexture, 0, 0);
    Sub_004C189C(GL_COLOR_ATTACHMENT0_EXT, Target, ColorTexture, 0, 0);
  end
  else
  begin
    Sub_004C187C(GL_DEPTH_ATTACHMENT_EXT, Target, DepthTexture, 0);
    Sub_004C187C(GL_COLOR_ATTACHMENT0_EXT, Target, ColorTexture, 0);
  end;
  Sub_004C15BC;
  Sub_004C1580;
end;

procedure TOSWFBOHandle.Sub_004C1B84;
begin
  if (FDepthBuffer <> nil) and not FExternalDepthBuffer then
  begin
    FDepthBuffer.Destroy;
    FDepthBuffer := nil;
  end;
end;

{ TOSWContextManager }

constructor TOSWContextManager.Create;
begin
  inherited Create;
  FList := TThreadList.Create;
end;

destructor TOSWContextManager.Destroy;
begin
  FList.Free;
  inherited Destroy;
end;

function TOSWContextManager.Sub_004C1C18: TOSWContext;
begin
  if (vContextClasses <> nil) and (vContextClasses.Count > 0) then
  begin
    Result := TOSWContextClass(vContextClasses[0]).Create;
    Result.FManager := Self;
  end
  else
    Result := nil;
end;

function TOSWContextManager.CreateContext: TOSWContext;
begin
  Result := Sub_004C1C18;
end;

procedure TOSWContextManager.Sub_004C1C4C;
begin
  FList.LockList;
end;

procedure TOSWContextManager.Sub_004C1C58;
begin
  FList.UnlockList;
end;

function TOSWContextManager.Sub_004C1C64: Integer;
begin
  Result := FList.LockList.Count;
  FList.UnlockList;
end;

procedure TOSWContextManager.Sub_004C1C80(AContext: TOSWContext);
begin
  with FList.LockList do
    try
      if IndexOf(AContext) >= 0 then
        raise EOSWContext.Create(cInvalidContextRegistration)
      else
        Add(AContext);
    finally
      FList.UnlockList;
    end;
end;

procedure TOSWContextManager.Sub_004C1D38(AContext: TOSWContext);
begin
  with FList.LockList do
    try
      if IndexOf(AContext) < 0 then
        raise EOSWContext.Create(cInvalidContextRegistration)
      else
        Remove(AContext);
    finally
      FList.UnlockList;
    end;
end;

procedure TOSWContextManager.Sub_004C1DF0(AContext: TOSWContext);
begin
  Sub_004C1C4C;
  try
    Inc(FCreatedRCCount);
  finally
    Sub_004C1C58;
  end;
end;

procedure TOSWContextManager.Sub_004C1E34(AContext: TOSWContext);
var
  CN: TOSWContextNotification;
begin
  Sub_004C1C4C;
  try
    Dec(FCreatedRCCount);
    if FCreatedRCCount = 0 then
    begin
      { lets the triggered events remove notifications safely }
      while Length(FNotifications) > 0 do
      begin
        CN := FNotifications[High(FNotifications)];
        SetLength(FNotifications, Length(FNotifications) - 1);
        CN.event(CN.obj);
      end;
    end;
  finally
    Sub_004C1C58;
  end;
end;

procedure TOSWContextManager.Sub_004C1EE4;
begin
  FTerminated := True;
  if Sub_004C1C64 = 0 then
  begin
    OSWContextManager := nil;
    Free;
  end;
end;

initialization
  OSWContextManager := TOSWContextManager.Create;

finalization
  if OSWContextManager <> nil then
    OSWContextManager.Sub_004C1EE4;
  if vContextClasses <> nil then
  begin
    vContextClasses.Free;
    vContextClasses := nil;
  end;

end.

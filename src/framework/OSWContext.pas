unit OSWContext;

interface

uses OSWVectorTypes, Classes, SysUtils, OSWGeometry, OSWOpenGLTokens;

type
  TOSWContextManager = class;
  TOSWVirtualHandle = class;
  TOSWShaderHandle = class;

  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ); // @size $01
  TVSyncMode = (vsmSync, vsmNoSync); // @size $01
  TOSWRenderTextureTarget = (rttCubeMap, rtt1D, rtt2D); // @size $01
  TOSWRenderTextureFormat = (rtfRGB, rtfRGBA); // @size $01
  TOSWRCOption = (rcoDoubleBuffered, rcoStereo); // @size $01
  TOSWRCOptions = set of TOSWRCOption; // @size $01
  TOSWRenderTextureCubeMapTargetFace = (rttfPositiveX, rttfNegativeX, rttfPositiveY,
    rttfNegativeY, rttfPositiveZ, rttfNegativeZ); // @size $01
  TOSWContextAcceleration = (chaUnknown, chaHardware, chaSoftware); // @size $01

  TOSWDeviceContext = {$IFDEF LINUX}Integer{$ELSE}{$IFDEF CPU64}PtrUInt{$ELSE}Cardinal{$ENDIF}{$ENDIF};

  TOSWContext = class(TObject) // @size $44
  protected
    FColorBits: Integer; // @offset $04
    FAlphaBits: Integer; // @offset $08
    FDepthBits: Integer; // @offset $0C
    FStencilBits: Integer; // @offset $10
    FAccumBits: Integer; // @offset $14
    FAuxBuffers: Integer; // @offset $18
{$IFNDEF LINUX}
    FAntiAliasing: TOSWAntiAliasing; // @offset $1C
    FOptions: TOSWRCOptions; // @offset $1D
{$ENDIF}
    FOnDestroyContext: TNotifyEvent; // @offset $20
  public
    Manager: TOSWContextManager; // @offset $28
    FActivationCount: Integer; // @offset $2C
    FHandles: TList; // @offset $30
  protected
{$IFDEF LINUX}
  public
    FSharedContexts: TList;
  protected
    FAntiAliasing: TOSWAntiAliasing;
    FOptions: TOSWRCOptions;
{$ENDIF}
    FRenderTexture: Boolean; // @offset $34
    FRenderDepthTexture: Boolean; // @offset $35
    FRenderTextureMipmap: Boolean; // @offset $36
    FRenderTextureFormat: TOSWRenderTextureFormat; // @offset $37
    FRenderTextureTarget: TOSWRenderTextureTarget; // @offset $38
{$IFNDEF LINUX}
  public
    FSharedContexts: TList; // @offset $3C
  protected
{$ENDIF}
    FAcceleration: TOSWContextAcceleration; // @offset $40
  public
    procedure SetRenderTexture(Value: Boolean); // @addr $4BFB54
    procedure SetRenderDepthTexture(Value: Boolean); // @addr $4BFBC0
    procedure SetRenderTextureMipmap(Value: Boolean); // @addr $4BFC2C
    procedure SetRenderTextureFormat(Value: TOSWRenderTextureFormat); // @addr $4BFC98
    procedure SetRenderTextureTarget(Value: TOSWRenderTextureTarget); // @addr $4BFD04
    procedure SetColorBits(Value: Integer); // @addr $4BFD70
    procedure SetAlphaBits(Value: Integer); // @addr $4BFDDC
    procedure SetDepthBits(Value: Integer); // @addr $4BFE48
    procedure SetStencilBits(Value: Integer); // @addr $4BFEB4
    procedure SetAccumBits(Value: Integer); // @addr $4BFF20
    procedure SetAuxBuffers(Value: Integer); // @addr $4BFF8C
    procedure SetOptions(const Value: TOSWRCOptions); // @addr $4BFFF8
    procedure SetAntiAliasing(Value: TOSWAntiAliasing); // @addr $4C0070
    function GetActive: Boolean; // @addr $4C00DC
    procedure SetActive(Value: Boolean); // @addr $4C00E4
    procedure Activate; // @addr $4C0464
    procedure Deactivate; // @addr $4C04C8
    procedure ShareLists(Context: TOSWContext); // @addr $4C02CC
    procedure PropagateSharedContext; // @addr $4C0250
    function FindCompatibleContext: TOSWContext; // @addr $4C0564
    procedure CreateContext(Device: TOSWDeviceContext); // @addr $4C0110
    procedure CreateMemoryContext(Device: TOSWDeviceContext; Width, Height, BufferCount: Integer); // @addr $4C01A8
    procedure DestroyAllHandles; // @unbound
    procedure DestroyContext; // @addr $4C030C
    destructor Destroy; override; // @addr $4BFB00
    procedure DoRenderTextureBindTexImage; virtual; abstract; // @slot $00
    procedure DoRenderTextureReleaseTexImage; virtual; abstract; // @slot $04
    procedure DoSetRenderTextureCubeMapTargetFace(Face: TOSWRenderTextureCubeMapTargetFace); virtual; abstract; // @slot $08
    procedure DoCreateContext(Device: TOSWDeviceContext); virtual; abstract; // @slot $0C
    procedure DoCreateMemoryContext(Device: TOSWDeviceContext; Width, Height, BufferCount: Integer); virtual; abstract; // @slot $10
    function DoShareLists(Context: TOSWContext): Boolean; virtual; abstract; // @slot $14
    procedure DoDestroyContext; virtual; abstract; // @slot $18
    procedure DoActivate; virtual; abstract; // @slot $1C
    procedure DoDeactivate; virtual; abstract; // @slot $20
    constructor Create; virtual; // @addr $4BFA64 @slot $24
    function IsValid: Boolean; virtual; abstract; // @slot $28
    procedure SwapBuffers; virtual; abstract; // @slot $2C
    function RenderOutputDevice: TOSWDeviceContext; virtual; abstract; // @slot $30
    procedure SetAcceleration(Value: TOSWContextAcceleration); // @unbound
    procedure RenderTextureBindTexImage; // @unbound
    procedure RenderTextureReleaseTexImage; // @unbound
    procedure SetRenderTextureCubeMapTargetFace(Face: TOSWRenderTextureCubeMapTargetFace); // @unbound
    property Acceleration: TOSWContextAcceleration read FAcceleration write SetAcceleration;
    property Active: Boolean read GetActive write SetActive;
  end;

  TOSWContextClass = class of TOSWContext;

  TOSWScreenControlingContext = class(TOSWContext) // @size $50
  private
    FWidth: Integer; // @offset $44
    FHeight: Integer; // @offset $48
    FFullScreen: Boolean; // @offset $4C
  public
    property Width: Integer read FWidth write FWidth;
    property Height: Integer read FHeight write FHeight;
    property FullScreen: Boolean read FFullScreen write FFullScreen;
  end;

  TOSWContextNotification = record // @size $10
    Sender: TObject; // @offset $00
    Event: TNotifyEvent; // @offset $08
  end;

  TOSWContextHandle = class(TObject) // @size $0C
  public
    constructor CreateAndAllocate(RaiseOnFailure: Boolean); // @addr $4C05E0
  public
    RenderingContext: TOSWContext; // @offset $04
    Handle: Integer; // @offset $08
    class function Transferable: Boolean; virtual; // @addr $4C0804 @slot $00
    function DoAllocateHandle: Integer; virtual; abstract; // @slot $04
    procedure DoDestroyHandle; virtual; abstract; // @slot $08
    constructor Create; virtual; // @addr $4C05A4 @slot $0C
    destructor Destroy; override; // @addr $4C0668
    procedure AllocateHandle; // @addr $4C06C0
    procedure DestroyHandle; // @addr $4C0710
    procedure AllocateHandleDirect; // @addr $4C0694
    procedure DestroyHandleDirect; // @addr $4C06A4
    procedure ContextDestroying; // @unbound
  end;

  TOSWVirtualHandleEvent = procedure(Sender: TOSWVirtualHandle; var Handle: Integer) of object;

  TOSWVirtualHandle = class(TOSWContextHandle) // @size $24
  public
    FOnAllocate: TOSWVirtualHandleEvent; // @offset $10
    FOnDestroy: TOSWVirtualHandleEvent; // @offset $18
    Tag: Integer; // @offset $20
    function DoAllocateHandle: Integer; override; // @addr $4C0808 @slot $04
    procedure DoDestroyHandle; override; // @addr $4C0828 @slot $08
  end;

  TOSWShaderHandleClass = class of TOSWShaderHandle;
  TOSWListHandle = class(TOSWContextHandle) // @size $0C
    function DoAllocateHandle: Integer; override; // @addr $4C084C @slot $04
    procedure DoDestroyHandle; override; // @addr $4C0854 @slot $08
    procedure NewList(Mode: Cardinal); // @unbound
    procedure EndList; // @unbound
    procedure CallList; // @unbound
  end;

  TOSWTextureHandle = class(TOSWContextHandle) // @size $0C
  public
    function DoAllocateHandle: Integer; override; // @addr $4C0870 @slot $04
    procedure DoDestroyHandle; override; // @addr $4C0880 @slot $08
  end;

  TOSWOcclusionQueryHandle = class(TOSWContextHandle) // @size $10
  public
    FActive: Boolean; // @offset $0C
    function DoAllocateHandle: Integer; override; // @addr $4C089C @slot $04
    procedure DoDestroyHandle; override; // @addr $4C08B0 @slot $08
    procedure BeginOcclusionQuery; // @addr $4C08D0
    procedure EndOcclusionQuery; // @addr $4C08EC
    function PixelCount: Integer; // @addr $4C0900
    function GetQueryResultAvailable: Integer; // @unbound
  end;
  TOSWVBOHandle = class(TOSWContextHandle) // @size $10
  private
    FVBOTarget: Cardinal; // @offset $0C
  public
    function DoAllocateHandle: Integer; override; // @unbound
    procedure DoDestroyHandle; override; // @unbound
    constructor CreateFromData(Data: Pointer; Size: Integer; BufferUsage: Cardinal); // @unbound
    procedure Bind; // @unbound
    procedure UnBind; // @unbound
    procedure BufferData(Data: Pointer; Size: Integer; BufferUsage: Cardinal); // @unbound
    procedure BindBufferData(Data: Pointer; Size: Integer; BufferUsage: Cardinal); // @unbound
    procedure BufferSubData(Offset, Size: Integer; Data: Pointer); // @unbound
    function MapBuffer(Access: Cardinal): Pointer; // @unbound
    function UnmapBuffer: Boolean; // @unbound
    property VBOTarget: Cardinal read FVBOTarget;
  end;

  TOSWVBOArrayBufferHandle = class(TOSWVBOHandle) // @size $10
  public
    constructor Create; override; // @unbound
  end;

  TOSWVBOElementArrayHandle = class(TOSWVBOHandle) // @size $10
  public
    constructor Create; override; // @unbound
  end;

  TOSWGLSLHandle = class(TOSWContextHandle) // @size $0C
    function InfoLog: AnsiString; // @addr $4C093C
    procedure DoDestroyHandle; override; // @addr $4C0920 @slot $08
  end;
  TOSWShaderHandle = class(TOSWGLSLHandle) // @size $10
  public
    FShaderType: Cardinal; // @offset $0C
    function DoAllocateHandle: Integer; override; // @addr $4C0998 @slot $04
    procedure ShaderSource(const Source: AnsiString); // @addr $4C09A8
    function CompileShader: Boolean; // @addr $4C09D4
  end;
  TOSWVertexShaderHandle = class(TOSWShaderHandle) // @size $10
  public
    constructor Create; override; // @addr $4C0A08 @slot $0C
  end;
  TOSWFragmentShaderHandle = class(TOSWShaderHandle) // @size $10
  public
    constructor Create; override; // @addr $4C0A44 @slot $0C
  end;

  TOSWProgramHandle = class(TOSWGLSLHandle) // @size $0C
  public
    function DoAllocateHandle: Integer; override; // @addr $4C0A80 @slot $04
    procedure AttachObject(Shader: TOSWShaderHandle); // @addr $4C0EA0
    procedure AddShader(ShaderClass: TOSWShaderHandleClass; const Source: AnsiString; TreatWarningsAsErrors: Boolean); // @addr $4C0C9C
    procedure AddShaderDirect(ShaderClass: TOSWShaderHandleClass; const Source: AnsiString; TreatWarningsAsErrors: Boolean); // @addr $4C0A8C
    function LinkProgram: Boolean; // @addr $4C0EB4
    function ValidateProgram: Boolean; // @addr $4C0EE8
    procedure EndUseProgramObject; // @addr $4C0F6C
    procedure UseProgramObject; // @addr $4C0F5C
    procedure SetUniform1f(const Name: AnsiString; Value: Single); // @addr $4C0F90
    procedure SetUniform2f(const Name: AnsiString; const Value: TVector2f); // @addr $4C0FDC
    procedure SetUniform3f(const Name: AnsiString; const Value: TVector3f); // @addr $4C1004
    procedure SetUniform4f(const Name: AnsiString; const Value: TVector4f); // @addr $4C102C
    procedure SetUniform1i(const Name: AnsiString; Value: Integer); // @addr $4C0FB8
    function GetUniformLocation(const Name: AnsiString): Integer; // @addr $4C0F3C
    procedure SetUniformL1f(Location: Integer; Value: Single); // @addr $4C1080
    procedure SetUniformL1i(Location: Integer; Value: Integer); // @addr $4C1094
    procedure SetUniformL2f(Location: Integer; const Value: TVector2f); // @addr $4C10A0
    procedure SetUniformL3f(Location: Integer; const Value: TAffineVector); // @addr $4C10B0
    procedure SetUniformL4f(Location: Integer; const Value: TVector); // @addr $4C10C4
    procedure SetUniformMatrix4f(const Name: AnsiString; const Value: TMatrix); // @addr $4C1058
    procedure SetUniformMatrixL4f(Location: Integer; const Value: TMatrix); // @addr $4C10DC
    procedure SetUniformL1fv(Location, Count: Integer; Values: Pointer); // @addr $4C0F78
    function GetAttribLocation(const Name: AnsiString): Integer; // @addr $4C0F1C
    procedure BindAttribLocation(Index: Integer; const Name: AnsiString); // @unbound
    procedure SetUniformL2fv(Location, Count: Integer; Values: Pointer); // @unbound
    procedure SetUniformL3fv(Location, Count: Integer; Values: Pointer); // @unbound
    procedure SetUniformL4fv(Location, Count: Integer; Values: Pointer); // @unbound
    procedure SetUniformL1iv(Location, Count: Integer; Values: Pointer); // @unbound
    procedure SetUniformL2iv(Location, Count: Integer; Values: Pointer); // @unbound
    procedure SetUniformL3iv(Location, Count: Integer; Values: Pointer); // @unbound
    procedure SetUniformL4iv(Location, Count: Integer; Values: Pointer); // @unbound
    procedure SetUniformMatrixL2fv(Location, Count: Integer; Transpose: Boolean; Values: Pointer); // @unbound
    procedure SetUniformMatrixL3fv(Location, Count: Integer; Transpose: Boolean; Values: Pointer); // @unbound
    procedure SetUniformMatrixL4fv(Location, Count: Integer; Transpose: Boolean; Values: Pointer); // @unbound
    function GetUniform1i(const Name: AnsiString): Integer; // @unbound
    function GetUniform1f(const Name: AnsiString): Single; // @unbound
    function GetUniform2f(const Name: AnsiString): TVector2f; // @unbound
    function GetUniform3f(const Name: AnsiString): TVector3f; // @unbound
    function GetUniform4f(const Name: AnsiString): TVector4f; // @unbound
    function GetUniformMatrix4f(const Name: AnsiString): TMatrix4f; // @unbound
    function GetUniformL1i(Location: Integer): Integer; // @unbound
    function GetUniformL1f(Location: Integer): Single; // @unbound
    function GetUniformL2f(Location: Integer): TVector2f; // @unbound
    function GetUniformL3f(Location: Integer): TVector3f; // @unbound
    function GetUniformL4f(Location: Integer): TVector4f; // @unbound
    function GetUniformMatrixL4f(Location: Integer): TMatrix4f; // @unbound
  end;

  TOSWRBOHandle = class(TOSWContextHandle) // @size $1C
  public
    FInternalFormat: Cardinal; // @offset $0C
    FWidth: Integer; // @offset $10
    FHeight: Integer; // @offset $14
    FStorageAllocated: Boolean; // @offset $18
    FAntiAliasing: TOSWAntiAliasing; // @offset $19
    function DoAllocateHandle: Integer; override; // @addr $4C112C @slot $04
    procedure DoDestroyHandle; override; // @addr $4C1140 @slot $08
    procedure DirectDestroyHandle; // @addr $4C116C
    procedure InitializeRenderBuffer; // @addr $4C11D8
    constructor Create; override; // @addr $4C1184 @slot $0C
    procedure SetInternalFormat(Value: Cardinal); // @addr $4C10EC
    procedure SetWidth(Value: Integer); // @addr $4C10FC
    procedure SetHeight(Value: Integer); // @addr $4C110C
    procedure SetAntiAliasing(Value: TOSWAntiAliasing); // @addr $4C111C
  end;

  TOSWFBOHandle = class(TOSWContextHandle) // @size $18
  public
    FBound: Boolean; // @offset $0C
    DepthBuffer: TOSWRBOHandle; // @offset $10
    function DoAllocateHandle: Integer; override; // @addr $4C1470 @slot $04
    procedure DoDestroyHandle; override; // @addr $4C1484 @slot $08
    constructor Create; override; // @addr $4C151C @slot $0C
    procedure DrawBuffer(Buffer: Cardinal); // @addr $4C159C
    procedure ReadBuffer(Buffer: Cardinal); // @addr $4C15B0
    procedure Initialize(Target, Texture: Cardinal; Width, Height: Integer; Depth: TOSWRBOHandle; IsDepthTexture: Boolean); // @addr $4C18C0
    procedure AttachRenderBuffer(Attachment: Cardinal; Buffer: TOSWRBOHandle); // @addr $4C17D8
    procedure AttachTexture2D(Attachment, Target, Texture: Cardinal; Level: Integer); // @addr $4C187C
    procedure CheckFramebufferStatus; // @addr $4C15BC
    procedure DestroyDepthBuffer; // @addr $4C1B84
    procedure DirectDestroyHandle; // @addr $4C14D8
  public
    FUsesExternalDepthBuffer: Boolean; // @offset $14
    FDepthTextureAttachment: Boolean; // @offset $15
    procedure Bind; // @addr $4C1564
    procedure Unbind; // @addr $4C1580
    procedure DrawBuffers(Count: Integer; Buffers: PGLenum); // @addr $4C15A4
    function AttachNewRenderBuffer(Attachment, InternalFormat: Cardinal; Width, Height: Integer): TOSWRBOHandle; // @addr $4C180C
    procedure AttachTexture1D(Attachment, Target, Texture: Cardinal; Level: Integer); // @addr $4C185C
    procedure AttachTexture3D(Attachment, Target, Texture: Cardinal; Level, Layer: Integer); // @addr $4C189C
    procedure InitializeDepthColor(Target, DepthTexture, ColorTexture: Cardinal; Width, Height: Integer; Depth: TOSWRBOHandle); // @addr $4C1A40
    procedure BindAttachRenderbufferAndTexture2D(Buffer: TOSWRBOHandle; RenderBufferAttachment,
      TextureAttachment, TextureTarget, Texture: Cardinal; Level: Integer); // @unbound
  end;

  TOSWContextManager = class(TObject) // @size $14
  private
    FContexts: TThreadList; // @offset $04
    FTerminated: Boolean; // @offset $08
    FNotifications: array of TOSWContextNotification; // @offset $0C
    FCreatedContexts: Integer; // @offset $10
  public
    constructor Create; // @addr $4C1BA4
    destructor Destroy; override; // @addr $4C1BE8
    function CreateContext: TOSWContext; // @addr $4C1C18
    procedure Lock; // @addr $4C1C4C
    procedure Unlock; // @addr $4C1C58
    procedure DestroyAllHandles; // @unbound
    function ContextCount: Integer; // @addr $4C1C64
    procedure RegisterContext(Context: TOSWContext); // @addr $4C1C80
    procedure UnregisterContext(Context: TOSWContext); // @addr $4C1D38
    {$IFDEF FPC}
    procedure GetContexts(List: TList);
    {$ENDIF}
    procedure ContextCreatedBy(Context: TOSWContext); // @addr $4C1DF0
    procedure DestroyingContextBy(Context: TOSWContext); // @addr $4C1E34
    procedure Terminate; // @addr $4C1EE4
    procedure LastContextDestroyNotification(AnObject: TObject; Notify: TNotifyEvent); // @unbound
    procedure RemoveNotification(AnObject: TObject); // @unbound
  end;

  EOSWContext = class(Exception) // @size $0C
  end;
  EOSWShader = class(EOSWContext) // @size $0C
  end;

var
  vUseDeleteContext: Boolean = True; // @addr $8F4D00 @indirect $8FC69C

const
  cTOSWAntiAliasing: array[TOSWAntiAliasing] of AnsiString = ('aaDefault', 'aaNone', 'aa2x', 'aa2xHQ', 'aa4x', 'aa4xHQ'); // @addr $8F4D04 @indirect $8FBBDC

const
  cTVSyncMode: array[TVSyncMode] of AnsiString = ('vsmSync', 'vsmNoSync'); // @addr $8F4D1C @indirect $8FC400

function CurrentOSWContext: TOSWContext; // @addr $4BFA1C
procedure RegisterOSWContextClass(ContextClass: TOSWContextClass); // @addr $4BFA28

function GetIgnoreContextActivationFailures: Boolean; // @addr $4BFA54
procedure SetIgnoreContextActivationFailures(Value: Boolean); // @addr $4BFA5C

var
  OSWContextManager: TOSWContextManager; // @addr $902E5C @indirect $8FC23C

implementation
// @unit-initialization $4C1F90
// @unit-finalization $4C1F08

uses OSWOpenGL, OSWXOpenGL;

threadvar
  CurrentRenderingContext: TOSWContext;

var
  ContextClasses: TList = nil; // @addr $8F4D24
  IgnoreContextActivationFailures: Boolean = False; // @addr $8F4D28

resourcestring
  cCannotAlterAnActiveContext = 'Cannot alter an active context';
  cInvalidContextRegistration = 'Invalid context registration';
  cInvalidNotificationRemoval = 'Invalid notification removal';
  cContextAlreadyCreated = 'Context already created';
  cContextNotCreated = 'Context not created';
  cUnbalancedContexActivations = 'Unbalanced context activations';

const
  GLQueryResultAvailable = $8867;
  GLFramebufferTarget = $8D40;
  GLRenderbufferTarget = $8D41;
  GLMaxSamples = $8D57;
  GLDepthAttachment = $8D00;
  GLColorAttachment0 = $8CE0;
  GLDepthComponent24 = $81A6;
  GLTexture1DTarget = $0DE0;
  GLTexture3DTarget = $806F;

{ @routine $4BFA1C CurrentOSWContext }
function CurrentOSWContext: TOSWContext;
begin
  Result := CurrentRenderingContext;
end;
{ @end $4BFA1C }

{ @routine $4BFA28 RegisterOSWContextClass }
procedure RegisterOSWContextClass(ContextClass: TOSWContextClass);
begin
  if ContextClasses = nil then
    ContextClasses := TList.Create;
  ContextClasses.Add(ContextClass);
end;
{ @end $4BFA28 }

{ @routine $4BFA54 GetIgnoreContextActivationFailures }
function GetIgnoreContextActivationFailures: Boolean;
begin
  Result := IgnoreContextActivationFailures;
end;
{ @end $4BFA54 }

{ @routine $4BFA5C SetIgnoreContextActivationFailures }
procedure SetIgnoreContextActivationFailures(Value: Boolean);
begin
  IgnoreContextActivationFailures := Value;
end;
{ @end $4BFA5C }

{ @routine $4BFA64 TOSWContext_Create }
constructor TOSWContext.Create;
begin
  inherited Create;
  FColorBits := 32;
  FStencilBits := 0;
  FAccumBits := 0;
  FAuxBuffers := 0;
  FOptions := [];
  FSharedContexts := TList.Create;
  FHandles := TList.Create;
  FAcceleration := chaUnknown;
  FRenderTexture := False;
  FRenderDepthTexture := False;
  FRenderTextureMipmap := False;
  FRenderTextureFormat := rtfRGB;
  FRenderTextureTarget := rtt2D;
  OSWContextManager.RegisterContext(Self);
end;
{ @end $4BFA64 }

{ @routine $4BFB00 TOSWContext_Destroy }
destructor TOSWContext.Destroy;
begin
  if IsValid then
    DestroyContext;
  OSWContextManager.UnregisterContext(Self);
  FHandles.Free;
  FSharedContexts.Free;
  inherited Destroy;
end;
{ @end $4BFB00 }

{ @routine $4BFB54 TOSWContext_SetRenderTexture }
procedure TOSWContext.SetRenderTexture(Value: Boolean);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FRenderTexture := Value;
end;
{ @end $4BFB54 }

{ @routine $4BFBC0 TOSWContext_SetRenderDepthTexture }
procedure TOSWContext.SetRenderDepthTexture(Value: Boolean);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FRenderDepthTexture := Value;
end;
{ @end $4BFBC0 }

{ @routine $4BFC2C TOSWContext_SetRenderTextureMipmap }
procedure TOSWContext.SetRenderTextureMipmap(Value: Boolean);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FRenderTextureMipmap := Value;
end;
{ @end $4BFC2C }

{ @routine $4BFC98 TOSWContext_SetRenderTextureFormat }
procedure TOSWContext.SetRenderTextureFormat(Value: TOSWRenderTextureFormat);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FRenderTextureFormat := Value;
end;
{ @end $4BFC98 }

{ @routine $4BFD04 TOSWContext_SetRenderTextureTarget }
procedure TOSWContext.SetRenderTextureTarget(Value: TOSWRenderTextureTarget);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FRenderTextureTarget := Value;
end;
{ @end $4BFD04 }

{ @routine $4BFD70 TOSWContext_SetColorBits }
procedure TOSWContext.SetColorBits(Value: Integer);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FColorBits := Value;
end;
{ @end $4BFD70 }

{ @routine $4BFDDC TOSWContext_SetAlphaBits }
procedure TOSWContext.SetAlphaBits(Value: Integer);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FAlphaBits := Value;
end;
{ @end $4BFDDC }

{ @routine $4BFE48 TOSWContext_SetDepthBits }
procedure TOSWContext.SetDepthBits(Value: Integer);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FDepthBits := Value;
end;
{ @end $4BFE48 }

{ @routine $4BFEB4 TOSWContext_SetStencilBits }
procedure TOSWContext.SetStencilBits(Value: Integer);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FStencilBits := Value;
end;
{ @end $4BFEB4 }

{ @routine $4BFF20 TOSWContext_SetAccumBits }
procedure TOSWContext.SetAccumBits(Value: Integer);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FAccumBits := Value;
end;
{ @end $4BFF20 }

{ @routine $4BFF8C TOSWContext_SetAuxBuffers }
procedure TOSWContext.SetAuxBuffers(Value: Integer);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FAuxBuffers := Value;
end;
{ @end $4BFF8C }

{ @routine $4BFFF8 TOSWContext_SetOptions }
procedure TOSWContext.SetOptions(const Value: TOSWRCOptions);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FOptions := Value;
end;
{ @end $4BFFF8 }

{ @routine $4C0070 TOSWContext_SetAntiAliasing }
procedure TOSWContext.SetAntiAliasing(Value: TOSWAntiAliasing);
begin
  if GetActive then
    raise EOSWContext.Create(cCannotAlterAnActiveContext)
  else
    FAntiAliasing := Value;
end;
{ @end $4C0070 }

procedure TOSWContext.SetAcceleration(Value: TOSWContextAcceleration);
begin
  FAcceleration := Value;
end;

{ @routine $4C00DC TOSWContext_GetActive }
function TOSWContext.GetActive: Boolean;
begin
  Result := FActivationCount > 0;
end;
{ @end $4C00DC }

{ @routine $4C00E4 TOSWContext_SetActive }
procedure TOSWContext.SetActive(Value: Boolean);
begin
  while GetActive <> Value do
    if Value then
      Activate
    else
      Deactivate;
end;
{ @end $4C00E4 }

procedure TOSWContext.RenderTextureBindTexImage;
begin
  DoRenderTextureBindTexImage;
end;

procedure TOSWContext.RenderTextureReleaseTexImage;
begin
  DoRenderTextureReleaseTexImage;
end;

procedure TOSWContext.SetRenderTextureCubeMapTargetFace(Face: TOSWRenderTextureCubeMapTargetFace);
begin
  DoSetRenderTextureCubeMapTargetFace(Face);
end;

{ @routine $4C0110 TOSWContext_CreateContext }
procedure TOSWContext.CreateContext(Device: TOSWDeviceContext);
begin
  if IsValid then
    raise EOSWContext.Create(cContextAlreadyCreated);
  FAcceleration := chaUnknown;
  DoCreateContext(Device);
  if FSharedContexts.IndexOf(Self) < 0 then
    FSharedContexts.Add(Self);
  Manager.ContextCreatedBy(Self);
end;
{ @end $4C0110 }

{ @routine $4C01A8 TOSWContext_CreateMemoryContext }
procedure TOSWContext.CreateMemoryContext(Device: TOSWDeviceContext; Width, Height, BufferCount: Integer);
begin
  if IsValid then
    raise EOSWContext.Create(cContextAlreadyCreated);
  FAcceleration := chaUnknown;
  DoCreateMemoryContext(Device, Width, Height, BufferCount);
  if FSharedContexts.IndexOf(Self) < 0 then
    FSharedContexts.Add(Self);
  Manager.ContextCreatedBy(Self);
end;
{ @end $4C01A8 }

{ @routine $4C0250 TOSWContext_PropagateSharedContext }
procedure TOSWContext.PropagateSharedContext;
var
  Index, OtherIndex: Integer;
  Context: TOSWContext;
begin
  for Index := 0 to FSharedContexts.Count - 1 do
    if FSharedContexts[Index] <> Self then
    begin
      Context := TOSWContext(FSharedContexts[Index]);
      Context.FSharedContexts.Clear;
      for OtherIndex := 0 to FSharedContexts.Count - 1 do
        Context.FSharedContexts.Add(FSharedContexts[OtherIndex]);
    end;
end;
{ @end $4C0250 }

{ @routine $4C02CC TOSWContext_ShareLists }
procedure TOSWContext.ShareLists(Context: TOSWContext);
begin
  if IsValid and (FSharedContexts.IndexOf(Context) < 0) and DoShareLists(Context) then
  begin
    FSharedContexts.Add(Context);
    PropagateSharedContext;
  end;
end;
{ @end $4C02CC }

procedure TOSWContext.DestroyAllHandles;
var
  I: Integer;
begin
  Activate;
  try
    for I := FHandles.Count - 1 downto 0 do
      TOSWContextHandle(FHandles[I]).DestroyHandle;
  finally
    Deactivate;
  end;
end;

{ @routine $4C030C TOSWContext_DestroyContext }
procedure TOSWContext.DestroyContext;
var
  I: Integer;
  Previous, Compatible: TOSWContext;
begin
  if CurrentRenderingContext <> Self then
  begin
    Previous := CurrentRenderingContext;
    if Previous <> nil then
      Previous.Deactivate;
  end
  else
    Previous := nil;
  Activate;
  try
    Compatible := FindCompatibleContext;
    if Compatible <> nil then
    begin
      for I := FHandles.Count - 1 downto 0 do
      begin
        Compatible.FHandles.Add(FHandles[I]);
        TOSWContextHandle(FHandles[I]).RenderingContext := Compatible;
      end;
    end
    else
      for I := FHandles.Count - 1 downto 0 do
        with TOSWContextHandle(FHandles[I]) do
        begin
          DoDestroyHandle;
          Handle := 0;
          RenderingContext := nil;
        end;
    FHandles.Clear;
    Manager.DestroyingContextBy(Self);
    FSharedContexts.Remove(Self);
    PropagateSharedContext;
    FSharedContexts.Clear;
    SetActive(False);
    DoDestroyContext;
  finally
    if Previous <> nil then
      Previous.Activate;
  end;
  IgnoreContextActivationFailures := False;
  FAcceleration := chaUnknown;
end;
{ @end $4C030C }

{ @routine $4C0464 TOSWContext_Activate }
procedure TOSWContext.Activate;
begin
  if IsValid and (FActivationCount = 0) then
  begin
    try
      DoActivate;
    except
    end;
    CurrentRenderingContext := Self;
  end;
  Inc(FActivationCount);
end;
{ @end $4C0464 }

{ @routine $4C04C8 TOSWContext_Deactivate }
procedure TOSWContext.Deactivate;
begin
  if (CurrentRenderingContext = Self) and (FActivationCount > 0) then
  begin
    Dec(FActivationCount);
    if FActivationCount = 0 then
    begin
      if not IsValid then
        raise EOSWContext.Create(cContextNotCreated);
      if not IgnoreContextActivationFailures then
        DoDeactivate;
      CurrentRenderingContext := nil;
    end;
  end;
end;
{ @end $4C04C8 }

{ @routine $4C0564 TOSWContext_FindCompatibleContext }
function TOSWContext.FindCompatibleContext: TOSWContext;
var
  Index: Integer;
begin
  Result := nil;
  for Index := 0 to FSharedContexts.Count - 1 do
    if FSharedContexts[Index] <> Self then
    begin
      Result := TOSWContext(FSharedContexts[Index]);
      Break;
    end;
end;
{ @end $4C0564 }

{ @routine $4C05A4 TOSWContextHandle_Create }
constructor TOSWContextHandle.Create;
begin
  Handle := 0;
  inherited Create;
end;
{ @end $4C05A4 }

{ @routine $4C05E0 TOSWContextHandle_CreateAndAllocate }
constructor TOSWContextHandle.CreateAndAllocate(RaiseOnFailure: Boolean);
begin
  Create;
  AllocateHandle;
  if RaiseOnFailure and (Handle = 0) then
    raise EOSWContext.Create('Auto-allocation failed');
end;
{ @end $4C05E0 }

{ @routine $4C0668 TOSWContextHandle_Destroy }
destructor TOSWContextHandle.Destroy;
begin
  DestroyHandle;
  inherited Destroy;
end;
{ @end $4C0668 }

{ @routine $4C0694 TOSWContextHandle_AllocateHandleDirect }
procedure TOSWContextHandle.AllocateHandleDirect;
begin
  Handle := DoAllocateHandle;
end;
{ @end $4C0694 }

{ @routine $4C06A4 TOSWContextHandle_DestroyHandleDirect }
procedure TOSWContextHandle.DestroyHandleDirect;
begin
  if Handle <> 0 then
  begin
    DoDestroyHandle;
    Handle := 0;
    RenderingContext := nil;
  end;
end;
{ @end $4C06A4 }

{ @routine $4C06C0 TOSWContextHandle_AllocateHandle }
procedure TOSWContextHandle.AllocateHandle;
begin
  if (Handle = 0) and Assigned(CurrentRenderingContext) then
  begin
    Handle := DoAllocateHandle;
    if Handle <> 0 then
    begin
      RenderingContext := CurrentRenderingContext;
      CurrentRenderingContext.FHandles.Add(Self);
    end;
  end;
end;
{ @end $4C06C0 }

{ @routine $4C0710 TOSWContextHandle_DestroyHandle }
procedure TOSWContextHandle.DestroyHandle;
var
  OldContext, HandleContext: TOSWContext;
begin
  if Handle <> 0 then
  begin
    if RenderingContext <> nil then
    begin
      RenderingContext.FHandles.Remove(Self);
      if (CurrentRenderingContext = RenderingContext) or
        (Assigned(CurrentRenderingContext) and (CurrentRenderingContext.FSharedContexts.IndexOf(RenderingContext) >= 0)) then
        DoDestroyHandle
      else
      begin
        OldContext := CurrentRenderingContext;
        if Assigned(OldContext) then
          OldContext.Deactivate;
        RenderingContext.Activate;
        HandleContext := RenderingContext;
        try
          DoDestroyHandle;
        finally
          HandleContext.Deactivate;
          if Assigned(OldContext) then
            OldContext.Activate;
        end;
      end;
    end
    else
      DoDestroyHandle;
    Handle := 0;
    RenderingContext := nil;
  end;
end;
{ @end $4C0710 }

procedure TOSWContextHandle.ContextDestroying;
begin
  if Handle <> 0 then
  begin
    DoDestroyHandle;
    Handle := 0;
    RenderingContext := nil;
  end;
end;

{ @routine $4C0804 TOSWContextHandle_Transferable }
class function TOSWContextHandle.Transferable: Boolean;
begin
  Result := True;
end;
{ @end $4C0804 }

{ @routine $4C0808 TOSWVirtualHandle_DoAllocateHandle }
function TOSWVirtualHandle.DoAllocateHandle: Integer;
begin
  Result := 0;
  if Assigned(FOnAllocate) then
    FOnAllocate(Self, Result);
end;
{ @end $4C0808 }

{ @routine $4C0828 TOSWVirtualHandle_DoDestroyHandle }
procedure TOSWVirtualHandle.DoDestroyHandle;
begin
  {$IFDEF DEBUG}
  ClearGLError;
  {$ENDIF}
  if Assigned(FOnDestroy) then
    FOnDestroy(Self, Handle);
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
end;
{ @end $4C0828 }

{ @routine $4C084C TOSWListHandle_DoAllocateHandle }
function TOSWListHandle.DoAllocateHandle: Integer;
begin
  Result := glGenLists(1);
end;
{ @end $4C084C }

{ @routine $4C0854 TOSWListHandle_DoDestroyHandle }
procedure TOSWListHandle.DoDestroyHandle;
begin
  {$IFDEF DEBUG}
  ClearGLError;
  {$ENDIF}
  glDeleteLists(Handle, 1);
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
end;
{ @end $4C0854 }

procedure TOSWListHandle.NewList(Mode: Cardinal);
begin
  glNewList(Handle, Mode);
end;

procedure TOSWListHandle.EndList;
begin
  glEndList;
end;

procedure TOSWListHandle.CallList;
begin
  glCallList(Handle);
end;

{ @routine $4C0870 TOSWTextureHandle_DoAllocateHandle }
function TOSWTextureHandle.DoAllocateHandle: Integer;
begin
  Result := 0;
  glGenTextures(1, @Result);
end;
{ @end $4C0870 }

{ @routine $4C0880 TOSWTextureHandle_DoDestroyHandle }
procedure TOSWTextureHandle.DoDestroyHandle;
begin
  {$IFDEF DEBUG}
  glGetError;
  {$ENDIF}
  glDeleteTextures(1, @Handle);
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
end;
{ @end $4C0880 }

{ @routine $4C089C TOSWOcclusionQueryHandle_DoAllocateHandle }
function TOSWOcclusionQueryHandle.DoAllocateHandle: Integer;
begin
  Result := 0;
  if Assigned(glGenQueriesARB) then
    glGenQueriesARB(1, @Result);
end;
{ @end $4C089C }

{ @routine $4C08B0 TOSWOcclusionQueryHandle_DoDestroyHandle }
procedure TOSWOcclusionQueryHandle.DoDestroyHandle;
begin
  {$IFDEF DEBUG}
  glGetError;
  {$ENDIF}
  glDeleteQueriesARB(1, @Handle);
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
end;
{ @end $4C08B0 }

{ @routine $4C08D0 TOSWOcclusionQueryHandle_BeginOcclusionQuery }
procedure TOSWOcclusionQueryHandle.BeginOcclusionQuery;
begin
  glBeginQueryARB($8914, Handle);
  FActive := True;
end;
{ @end $4C08D0 }

{ @routine $4C08EC TOSWOcclusionQueryHandle_EndOcclusionQuery }
procedure TOSWOcclusionQueryHandle.EndOcclusionQuery;
begin
  FActive := False;
  glEndQueryARB($8914);
end;
{ @end $4C08EC }

{ @routine $4C0900 TOSWOcclusionQueryHandle_PixelCount }
function TOSWOcclusionQueryHandle.PixelCount: Integer;
begin
  Result := 0;
  glGetQueryObjectuivARB(Handle, $8866, @Result);
end;
{ @end $4C0900 }

function TOSWOcclusionQueryHandle.GetQueryResultAvailable: Integer;
begin
  repeat
    glGetQueryObjectivARB(Handle, GLQueryResultAvailable, @Result);
  until Result <> 0;
end;

constructor TOSWVBOHandle.CreateFromData(Data: Pointer; Size: Integer; BufferUsage: Cardinal);
begin
  Create;
  AllocateHandle;
  Bind;
  BufferData(Data, Size, BufferUsage);
  UnBind;
end;

function TOSWVBOHandle.DoAllocateHandle: Integer;
begin
  Result := 0;
  if Assigned(glGenBuffersARB) then
    glGenBuffersARB(1, @Result);
end;

procedure TOSWVBOHandle.DoDestroyHandle;
begin
  {$IFDEF DEBUG}
  glGetError;
  {$ENDIF}
  glDeleteBuffersARB(1, @Handle);
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
end;

procedure TOSWVBOHandle.Bind;
begin
  glBindBufferARB(FVBOTarget, Handle);
end;

procedure TOSWVBOHandle.UnBind;
begin
  glBindBufferARB(FVBOTarget, 0);
end;

procedure TOSWVBOHandle.BufferData(Data: Pointer; Size: Integer; BufferUsage: Cardinal);
begin
  glBufferDataARB(FVBOTarget, Size, Data, BufferUsage);
end;

procedure TOSWVBOHandle.BindBufferData(Data: Pointer; Size: Integer; BufferUsage: Cardinal);
begin
  glBindBufferARB(FVBOTarget, Handle);
  glBufferDataARB(FVBOTarget, Size, Data, BufferUsage);
end;

procedure TOSWVBOHandle.BufferSubData(Offset, Size: Integer; Data: Pointer);
begin
  glBufferSubDataARB(FVBOTarget, Offset, Size, Data);
end;

function TOSWVBOHandle.MapBuffer(Access: Cardinal): Pointer;
begin
  Result := glMapBufferARB(FVBOTarget, Access);
end;

function TOSWVBOHandle.UnmapBuffer: Boolean;
begin
  Result := glUnmapBufferARB(FVBOTarget);
end;

constructor TOSWVBOArrayBufferHandle.Create;
begin
  FVBOTarget := $8892;
  inherited Create;
end;

constructor TOSWVBOElementArrayHandle.Create;
begin
  FVBOTarget := $8893;
  inherited Create;
end;

{ @routine $4C0920 TOSWGLSLHandle_DoDestroyHandle }
procedure TOSWGLSLHandle.DoDestroyHandle;
begin
  {$IFDEF DEBUG}
  ClearGLError;
  {$ENDIF}
  glDeleteObjectARB(Handle);
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
end;
{ @end $4C0920 }

{ @routine $4C093C TOSWGLSLHandle_InfoLog }
function TOSWGLSLHandle.InfoLog: AnsiString;
var
  LogLength: Integer;
begin
  Result := '';
  LogLength := 0;
  glGetObjectParameterivARB(Handle, $8B84, @LogLength);
  SetLength(Result, LogLength);
  if LogLength > 0 then
  begin
    glGetInfoLogARB(Handle, LogLength, @LogLength, @Result[1]);
    SetLength(Result, LogLength);
  end;
end;
{ @end $4C093C }

{ @routine $4C0998 TOSWShaderHandle_DoAllocateHandle }
function TOSWShaderHandle.DoAllocateHandle: Integer;
begin
  Result := glCreateShaderObjectARB(FShaderType);
end;
{ @end $4C0998 }

{ @routine $4C09A8 TOSWShaderHandle_ShaderSource }
procedure TOSWShaderHandle.ShaderSource(const Source: AnsiString);
var
  Text: PChar;
begin
  Text := PChar(Source);
  glShaderSourceARB(Handle, 1, @Text, nil);
end;
{ @end $4C09A8 }

{ @routine $4C09D4 TOSWShaderHandle_CompileShader }
function TOSWShaderHandle.CompileShader: Boolean;
var
  Status: Integer;
begin
  glCompileShaderARB(Handle);
  Status := 0;
  glGetObjectParameterivARB(Handle, $8B81, @Status);
  Result := Status <> 0;
end;
{ @end $4C09D4 }

{ @routine $4C0A08 TOSWVertexShaderHandle_Create }
constructor TOSWVertexShaderHandle.Create;
begin
  FShaderType := $8B31;
  inherited Create;
end;
{ @end $4C0A08 }

{ @routine $4C0A44 TOSWFragmentShaderHandle_Create }
constructor TOSWFragmentShaderHandle.Create;
begin
  FShaderType := $8B30;
  inherited Create;
end;
{ @end $4C0A44 }

{ @routine $4C0A80 TOSWProgramHandle_DoAllocateHandle }
function TOSWProgramHandle.DoAllocateHandle: Integer;
begin
  Result := glCreateProgramObjectARB;
end;
{ @end $4C0A80 }

{ @routine $4C0A8C TOSWProgramHandle_AddShaderDirect }
procedure TOSWProgramHandle.AddShaderDirect(ShaderClass: TOSWShaderHandleClass; const Source: AnsiString;
  TreatWarningsAsErrors: Boolean);
var
  Shader: TOSWShaderHandle;
begin
  Shader := ShaderClass.Create;
  Shader.AllocateHandleDirect;
  try
    if Shader.Handle = 0 then
      raise EOSWShader.Create('Couldn''t allocate ' + ShaderClass.ClassName);
    Shader.ShaderSource(Source);
    if not Shader.CompileShader or
      (TreatWarningsAsErrors and (Pos('warning', LowerCase(Shader.InfoLog)) > 0)) then
      raise EOSWShader.Create(Shader.ClassName + ': ' + Shader.InfoLog);
    AttachObject(Shader);
  finally
    Shader.DestroyHandleDirect;
    Shader.Free;
  end;
  CheckOpenGLError;
end;
{ @end $4C0A8C }

{ @routine $4C0C9C TOSWProgramHandle_AddShader }
procedure TOSWProgramHandle.AddShader(ShaderClass: TOSWShaderHandleClass; const Source: AnsiString;
  TreatWarningsAsErrors: Boolean);
var
  Shader: TOSWShaderHandle;
begin
  Shader := ShaderClass.CreateAndAllocate(True);
  try
    if Shader.Handle = 0 then
      raise EOSWShader.Create('Couldn''t allocate ' + ShaderClass.ClassName);
    Shader.ShaderSource(Source);
    if not Shader.CompileShader or
      (TreatWarningsAsErrors and (Pos('warning', LowerCase(Shader.InfoLog)) > 0)) then
      raise EOSWShader.Create(Shader.ClassName + ': ' + Shader.InfoLog);
    AttachObject(Shader);
  finally
    Shader.Free;
  end;
  CheckOpenGLError;
end;
{ @end $4C0C9C }

{ @routine $4C0EA0 TOSWProgramHandle_AttachObject }
procedure TOSWProgramHandle.AttachObject(Shader: TOSWShaderHandle);
begin
  glAttachObjectARB(Handle, Shader.Handle);
end;
{ @end $4C0EA0 }

procedure TOSWProgramHandle.BindAttribLocation(Index: Integer; const Name: AnsiString);
begin
  glBindAttribLocationARB(Handle, Index, PAnsiChar(Name));
end;

{ @routine $4C0EB4 TOSWProgramHandle_LinkProgram }
function TOSWProgramHandle.LinkProgram: Boolean;
var
  Status: Integer;
begin
  glLinkProgramARB(Handle);
  Status := 0;
  glGetObjectParameterivARB(Handle, $8B82, @Status);
  Result := Status <> 0;
end;
{ @end $4C0EB4 }

{ @routine $4C0EE8 TOSWProgramHandle_ValidateProgram }
function TOSWProgramHandle.ValidateProgram: Boolean;
var
  Status: Integer;
begin
  glValidateProgramARB(Handle);
  Status := 0;
  glGetObjectParameterivARB(Handle, $8B83, @Status);
  Result := Status <> 0;
end;
{ @end $4C0EE8 }

{ @routine $4C0F1C TOSWProgramHandle_GetAttribLocation }
function TOSWProgramHandle.GetAttribLocation(const Name: AnsiString): Integer;
begin
  Result := glGetAttribLocationARB(Handle, PChar(Name));
end;
{ @end $4C0F1C }

{ @routine $4C0F3C TOSWProgramHandle_GetUniformLocation }
function TOSWProgramHandle.GetUniformLocation(const Name: AnsiString): Integer;
begin
  Result := glGetUniformLocationARB(Handle, PChar(Name));
end;
{ @end $4C0F3C }

{ @routine $4C0F5C TOSWProgramHandle_UseProgramObject }
procedure TOSWProgramHandle.UseProgramObject;
begin
  glUseProgramObjectARB(Self.Handle);
end;
{ @end $4C0F5C }

{ @routine $4C0F6C TOSWProgramHandle_EndUseProgramObject }
procedure TOSWProgramHandle.EndUseProgramObject;
begin
  glUseProgramObjectARB(0);
end;
{ @end $4C0F6C }

{ @routine $4C0F78 TOSWProgramHandle_SetUniformL1fv }
procedure TOSWProgramHandle.SetUniformL1fv(Location: Integer; Count: Integer; Values: Pointer);
begin
  glUniform1fvARB(Location, Count, Values);
end;
{ @end $4C0F78 }

procedure TOSWProgramHandle.SetUniformL2fv(Location, Count: Integer; Values: Pointer);
begin
  glUniform2fvARB(Location, Count, Values);
end;

procedure TOSWProgramHandle.SetUniformL3fv(Location, Count: Integer; Values: Pointer);
begin
  glUniform3fvARB(Location, Count, Values);
end;

procedure TOSWProgramHandle.SetUniformL4fv(Location, Count: Integer; Values: Pointer);
begin
  glUniform4fvARB(Location, Count, Values);
end;

procedure TOSWProgramHandle.SetUniformL1iv(Location, Count: Integer; Values: Pointer);
begin
  glUniform1ivARB(Location, Count, Values);
end;

procedure TOSWProgramHandle.SetUniformL2iv(Location, Count: Integer; Values: Pointer);
begin
  glUniform2ivARB(Location, Count, Values);
end;

procedure TOSWProgramHandle.SetUniformL3iv(Location, Count: Integer; Values: Pointer);
begin
  glUniform3ivARB(Location, Count, Values);
end;

procedure TOSWProgramHandle.SetUniformL4iv(Location, Count: Integer; Values: Pointer);
begin
  glUniform4ivARB(Location, Count, Values);
end;

procedure TOSWProgramHandle.SetUniformMatrixL2fv(Location, Count: Integer; Transpose: Boolean; Values: Pointer);
begin
  glUniformMatrix2fvARB(Location, Count, Transpose, Values);
end;

procedure TOSWProgramHandle.SetUniformMatrixL3fv(Location, Count: Integer; Transpose: Boolean; Values: Pointer);
begin
  glUniformMatrix3fvARB(Location, Count, Transpose, Values);
end;

procedure TOSWProgramHandle.SetUniformMatrixL4fv(Location, Count: Integer; Transpose: Boolean; Values: Pointer);
begin
  glUniformMatrix4fvARB(Location, Count, Transpose, Values);
end;

function TOSWProgramHandle.GetUniform1i(const Name: AnsiString): Integer;
begin
  glGetUniformivARB(Handle, GetUniformLocation(Name), @Result);
end;

{ @routine $4C0F90 TOSWProgramHandle_SetUniform1f }
procedure TOSWProgramHandle.SetUniform1f(const Name: AnsiString; Value: Single);
begin
  glUniform1fARB(GetUniformLocation(Name), Value);
end;
{ @end $4C0F90 }

function TOSWProgramHandle.GetUniform1f(const Name: AnsiString): Single;
begin
  glGetUniformfvARB(Handle, GetUniformLocation(Name), @Result);
end;

{ @routine $4C0FB8 TOSWProgramHandle_SetUniform1i }
procedure TOSWProgramHandle.SetUniform1i(const Name: AnsiString; Value: Integer);
begin
  glUniform1iARB(GetUniformLocation(Name), Value);
end;
{ @end $4C0FB8 }

function TOSWProgramHandle.GetUniform3f(const Name: AnsiString): TVector3f;
begin
  glGetUniformfvARB(Handle, GetUniformLocation(Name), @Result);
end;

function TOSWProgramHandle.GetUniform2f(const Name: AnsiString): TVector2f;
begin
  glGetUniformfvARB(Handle, GetUniformLocation(Name), @Result);
end;

{ @routine $4C0FDC TOSWProgramHandle_SetUniform2f }
procedure TOSWProgramHandle.SetUniform2f(const Name: AnsiString; const Value: TVector2f);
begin
  glUniform2fARB(GetUniformLocation(Name), Value[0], Value[1]);
end;
{ @end $4C0FDC }

{ @routine $4C1004 TOSWProgramHandle_SetUniform3f }
procedure TOSWProgramHandle.SetUniform3f(const Name: AnsiString; const Value: TVector3f);
begin
  glUniform3fARB(GetUniformLocation(Name), Value[0], Value[1], Value[2]);
end;
{ @end $4C1004 }

function TOSWProgramHandle.GetUniform4f(const Name: AnsiString): TVector4f;
begin
  glGetUniformfvARB(Handle, GetUniformLocation(Name), @Result);
end;

{ @routine $4C102C TOSWProgramHandle_SetUniform4f }
procedure TOSWProgramHandle.SetUniform4f(const Name: AnsiString; const Value: TVector4f);
begin
  glUniform4fARB(GetUniformLocation(Name), Value[0], Value[1], Value[2], Value[3]);
end;
{ @end $4C102C }

function TOSWProgramHandle.GetUniformMatrix4f(const Name: AnsiString): TMatrix4f;
begin
  glGetUniformfvARB(Handle, GetUniformLocation(Name), @Result);
end;

{ @routine $4C1058 TOSWProgramHandle_SetUniformMatrix4f }
procedure TOSWProgramHandle.SetUniformMatrix4f(const Name: AnsiString; const Value: TMatrix);
begin
  glUniformMatrix4fvARB(GetUniformLocation(Name), 1, False, @Value);
end;
{ @end $4C1058 }

function TOSWProgramHandle.GetUniformL1i(Location: Integer): Integer;
begin
  glGetUniformivARB(Handle, Location, @Result);
end;

{ @routine $4C1080 TOSWProgramHandle_SetUniformL1f }
procedure TOSWProgramHandle.SetUniformL1f(Location: Integer; Value: Single);
begin
  glUniform1fARB(Location, Value);
end;
{ @end $4C1080 }

function TOSWProgramHandle.GetUniformL1f(Location: Integer): Single;
begin
  glGetUniformfvARB(Handle, Location, @Result);
end;

{ @routine $4C1094 TOSWProgramHandle_SetUniformL1i }
procedure TOSWProgramHandle.SetUniformL1i(Location: Integer; Value: Integer);
begin
  glUniform1iARB(Location, Value);
end;
{ @end $4C1094 }

function TOSWProgramHandle.GetUniformL3f(Location: Integer): TVector3f;
begin
  glGetUniformfvARB(Handle, Location, @Result);
end;

function TOSWProgramHandle.GetUniformL2f(Location: Integer): TVector2f;
begin
  glGetUniformfvARB(Handle, Location, @Result);
end;

{ @routine $4C10A0 TOSWProgramHandle_SetUniformL2f }
procedure TOSWProgramHandle.SetUniformL2f(Location: Integer; const Value: TVector2f);
begin
  glUniform2fARB(Location, Value[0], Value[1]);
end;
{ @end $4C10A0 }

{ @routine $4C10B0 TOSWProgramHandle_SetUniformL3f }
procedure TOSWProgramHandle.SetUniformL3f(Location: Integer; const Value: TAffineVector);
begin
  glUniform3fARB(Location, Value[0], Value[1], Value[2]);
end;
{ @end $4C10B0 }

function TOSWProgramHandle.GetUniformL4f(Location: Integer): TVector4f;
begin
  glGetUniformfvARB(Handle, Location, @Result);
end;

{ @routine $4C10C4 TOSWProgramHandle_SetUniformL4f }
procedure TOSWProgramHandle.SetUniformL4f(Location: Integer; const Value: TVector);
begin
  glUniform4fARB(Location, Value[0], Value[1], Value[2], Value[3]);
end;
{ @end $4C10C4 }

function TOSWProgramHandle.GetUniformMatrixL4f(Location: Integer): TMatrix4f;
begin
  glGetUniformfvARB(Handle, Location, @Result);
end;

{ @routine $4C10DC TOSWProgramHandle_SetUniformMatrixL4f }
procedure TOSWProgramHandle.SetUniformMatrixL4f(Location: Integer; const Value: TMatrix);
begin
  glUniformMatrix4fvARB(Location, 1, False, @Value);
end;
{ @end $4C10DC }

{ @routine $4C10EC TOSWRBOHandle_SetInternalFormat }
procedure TOSWRBOHandle.SetInternalFormat(Value: Cardinal);
begin
  if Value <> FInternalFormat then
  begin
    FInternalFormat := Value;
    FStorageAllocated := False;
  end;
end;
{ @end $4C10EC }

{ @routine $4C10FC TOSWRBOHandle_SetWidth }
procedure TOSWRBOHandle.SetWidth(Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    FStorageAllocated := False;
  end;
end;
{ @end $4C10FC }

{ @routine $4C110C TOSWRBOHandle_SetHeight }
procedure TOSWRBOHandle.SetHeight(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    FStorageAllocated := False;
  end;
end;
{ @end $4C110C }

{ @routine $4C111C TOSWRBOHandle_SetAntiAliasing }
procedure TOSWRBOHandle.SetAntiAliasing(Value: TOSWAntiAliasing);
begin
  if Value <> FAntiAliasing then
  begin
    FAntiAliasing := Value;
    FStorageAllocated := False;
  end;
end;
{ @end $4C111C }

{ @routine $4C112C TOSWRBOHandle_DoAllocateHandle }
function TOSWRBOHandle.DoAllocateHandle: Integer;
begin
  Result := 0;
  if Assigned(glGenRenderbuffersEXT) then
    glGenRenderbuffersEXT(1, @Result);
end;
{ @end $4C112C }

{ @routine $4C1140 TOSWRBOHandle_DoDestroyHandle }
procedure TOSWRBOHandle.DoDestroyHandle;
begin
  {$IFDEF DEBUG}
  glGetError;
  {$ENDIF}
  if not IgnoreContextActivationFailures then glDeleteRenderbuffersEXT(1, @Handle);
  FStorageAllocated := False;
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
end;
{ @end $4C1140 }

{ @routine $4C116C TOSWRBOHandle_DirectDestroyHandle }
procedure TOSWRBOHandle.DirectDestroyHandle;
begin
  {$IFDEF DEBUG}
  glGetError;
  {$ENDIF}
  Handle := 0;
  FStorageAllocated := False;
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
end;
{ @end $4C116C }

{ @routine $4C1184 TOSWRBOHandle_Create }
constructor TOSWRBOHandle.Create;
begin
  FInternalFormat := $81A6;
  FWidth := 512;
  FHeight := 512;
  FStorageAllocated := False;
  FAntiAliasing := aaNone;
  inherited Create;
end;
{ @end $4C1184 }

{ @routine $4C11D8 TOSWRBOHandle_InitializeRenderBuffer }
procedure TOSWRBOHandle.InitializeRenderBuffer;
var
  MaxSamples: Integer;
begin
  if Handle = 0 then
    AllocateHandle;
  if (Handle <> 0) and not FStorageAllocated then
  begin
    glBindRenderbufferEXT(GLRenderbufferTarget, Handle);
    if (FAntiAliasing in [aaDefault, aaNone]) or not GL_EXT_framebuffer_multisample or
      not GL_EXT_framebuffer_blit or not Assigned(glRenderbufferStorageMultisampleEXT) or
      ((GLVendor = dglNVIDIA) and (gAdapter_SubVersionBuild > $20012)) then
      glRenderbufferStorageEXT(GLRenderbufferTarget, FInternalFormat, FWidth, FHeight)
    else
    begin
      MaxSamples := 0;
      glGetIntegerv(GLMaxSamples, @MaxSamples);
      case FAntiAliasing of
        aa2x:
          if MaxSamples >= 2 then
            glRenderbufferStorageMultisampleEXT(GLRenderbufferTarget, 2, FInternalFormat, FWidth, FHeight)
          else
            glRenderbufferStorageEXT(GLRenderbufferTarget, FInternalFormat, FWidth, FHeight);
        aa2xHQ:
          if MaxSamples >= 2 then
          begin
            if GL_NV_framebuffer_multisample_coverage and Assigned(glRenderbufferStorageMultisampleCoverageNV) then
              glRenderbufferStorageMultisampleCoverageNV(GLRenderbufferTarget, 2, 2, FInternalFormat, FWidth, FHeight)
            else
              glRenderbufferStorageMultisampleEXT(GLRenderbufferTarget, 2, FInternalFormat, FWidth, FHeight);
          end
          else
            glRenderbufferStorageEXT(GLRenderbufferTarget, FInternalFormat, FWidth, FHeight);
        aa4x:
          if MaxSamples >= 4 then
            glRenderbufferStorageMultisampleEXT(GLRenderbufferTarget, 4, FInternalFormat, FWidth, FHeight)
          else if MaxSamples >= 2 then
            glRenderbufferStorageMultisampleEXT(GLRenderbufferTarget, 2, FInternalFormat, FWidth, FHeight)
          else
            glRenderbufferStorageEXT(GLRenderbufferTarget, FInternalFormat, FWidth, FHeight);
        aa4xHQ:
          if MaxSamples >= 4 then
          begin
            if GL_NV_framebuffer_multisample_coverage and Assigned(glRenderbufferStorageMultisampleCoverageNV) then
              glRenderbufferStorageMultisampleCoverageNV(GLRenderbufferTarget, 4, 4, FInternalFormat, FWidth, FHeight)
            else
              glRenderbufferStorageMultisampleEXT(GLRenderbufferTarget, 4, FInternalFormat, FWidth, FHeight);
          end
          else if MaxSamples >= 2 then
          begin
            if GL_NV_framebuffer_multisample_coverage and Assigned(glRenderbufferStorageMultisampleCoverageNV) then
              glRenderbufferStorageMultisampleCoverageNV(GLRenderbufferTarget, 2, 2, FInternalFormat, FWidth, FHeight)
            else
              glRenderbufferStorageMultisampleEXT(GLRenderbufferTarget, 2, FInternalFormat, FWidth, FHeight);
          end
          else
            glRenderbufferStorageEXT(GLRenderbufferTarget, FInternalFormat, FWidth, FHeight);
      else
        glRenderbufferStorageEXT(GLRenderbufferTarget, FInternalFormat, FWidth, FHeight);
      end;
    end;
    FStorageAllocated := True;
  end;
end;
{ @end $4C11D8 }

{ @routine $4C1470 TOSWFBOHandle_DoAllocateHandle }
function TOSWFBOHandle.DoAllocateHandle: Integer;
begin
  Result := 0;
  if Assigned(glGenFramebuffersEXT) then
    glGenFramebuffersEXT(1, @Result);
end;
{ @end $4C1470 }

{ @routine $4C1484 TOSWFBOHandle_DoDestroyHandle }
procedure TOSWFBOHandle.DoDestroyHandle;
begin
  {$IFDEF DEBUG}
  glGetError;
  {$ENDIF}
  if (DepthBuffer <> nil) and not FUsesExternalDepthBuffer then DepthBuffer.Destroy;
  if not IgnoreContextActivationFailures then glDeleteFramebuffersEXT(1, @Handle);
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
  Handle := 0;
  FUsesExternalDepthBuffer := False;
  DepthBuffer := nil;
  FBound := False;
  FDepthTextureAttachment := False;
end;
{ @end $4C1484 }

{ @routine $4C14D8 TOSWFBOHandle_DirectDestroyHandle }
procedure TOSWFBOHandle.DirectDestroyHandle;
begin
  {$IFDEF DEBUG}
  glGetError;
  {$ENDIF}
  if (DepthBuffer <> nil) and not FUsesExternalDepthBuffer then
  begin
    DepthBuffer.DirectDestroyHandle;
    DepthBuffer.Destroy;
  end;
  {$IFDEF DEBUG}
  CheckOpenGLError;
  {$ENDIF}
  Handle := 0;
  FUsesExternalDepthBuffer := False;
  DepthBuffer := nil;
  FBound := False;
  FDepthTextureAttachment := False;
end;
{ @end $4C14D8 }

{ @routine $4C151C TOSWFBOHandle_Create }
constructor TOSWFBOHandle.Create;
begin
  FBound := False;
  DepthBuffer := nil;
  FUsesExternalDepthBuffer := False;
  FDepthTextureAttachment := False;
  inherited Create;
end;
{ @end $4C151C }

{ @routine $4C1564 TOSWFBOHandle_Bind }
procedure TOSWFBOHandle.Bind;
begin
  glBindFramebufferEXT(GLFramebufferTarget, Handle);
  FBound := True;
end;
{ @end $4C1564 }

{ @routine $4C1580 TOSWFBOHandle_Unbind }
procedure TOSWFBOHandle.Unbind;
begin
  glBindFramebufferEXT(GLFramebufferTarget, 0);
  FBound := False;
end;
{ @end $4C1580 }

{ @routine $4C159C TOSWFBOHandle_DrawBuffer }
procedure TOSWFBOHandle.DrawBuffer(Buffer: Cardinal);
begin
  glDrawBuffer(Buffer);
end;
{ @end $4C159C }

{ @routine $4C15A4 TOSWFBOHandle_DrawBuffers }
procedure TOSWFBOHandle.DrawBuffers(Count: Integer; Buffers: PGLenum);
begin
  glDrawBuffersARB(Count, Buffers);
end;
{ @end $4C15A4 }

{ @routine $4C15B0 TOSWFBOHandle_ReadBuffer }
procedure TOSWFBOHandle.ReadBuffer(Buffer: Cardinal);
begin
  glReadBuffer(Buffer);
end;
{ @end $4C15B0 }

{ @routine $4C15BC TOSWFBOHandle_CheckFramebufferStatus }
procedure TOSWFBOHandle.CheckFramebufferStatus;

  // The diagnostic hook is disabled in this build.
  // @nested $4C15B8 RaiseExceptionCreate
  procedure RaiseExceptionCreate(const Status: AnsiString); // @addr $4C15B8
  begin
  end;

var
  Status: Cardinal;
begin
  Status := glCheckFramebufferStatusEXT($8D40);
  case Status of
    $8CD5: Exit;
    $8CD6: RaiseExceptionCreate('Incomplete attachment');
    $8CD7: RaiseExceptionCreate('Missing attachment');
    $8CD8: RaiseExceptionCreate('Duplicate attachment');
    $8CD9: RaiseExceptionCreate('Incomplete dimensions');
    $8CDA: RaiseExceptionCreate('Incomplete formats');
    $8CDB: RaiseExceptionCreate('Incomplete draw buffer');
    $8CDC: RaiseExceptionCreate('Incomplete read buffer');
    $8D56: RaiseExceptionCreate('Incomplete multisample buffer');
    $8CDD: RaiseExceptionCreate('Framebuffer unsupported');
  else
    RaiseExceptionCreate('Framebuffer object status is invalid');
  end;
end;
{ @end $4C15BC }

{ @routine $4C17D8 TOSWFBOHandle_AttachRenderBuffer }
procedure TOSWFBOHandle.AttachRenderBuffer(Attachment: Cardinal; Buffer: TOSWRBOHandle);
begin
  if Buffer <> nil then
  begin
    if not Buffer.FStorageAllocated then
      Buffer.InitializeRenderBuffer;
    glFramebufferRenderbufferEXT(GLFramebufferTarget, Attachment, GLRenderbufferTarget, Buffer.Handle);
  end;
end;
{ @end $4C17D8 }

{ @routine $4C180C TOSWFBOHandle_AttachNewRenderBuffer }
function TOSWFBOHandle.AttachNewRenderBuffer(Attachment, InternalFormat: Cardinal; Width, Height: Integer): TOSWRBOHandle;
begin
  Result := TOSWRBOHandle.Create;
  Result.SetInternalFormat(InternalFormat);
  Result.SetWidth(Width);
  Result.SetHeight(Height);
  AttachRenderBuffer(Attachment, Result);
end;
{ @end $4C180C }

{ @routine $4C185C TOSWFBOHandle_AttachTexture1D }
procedure TOSWFBOHandle.AttachTexture1D(Attachment, Target, Texture: Cardinal; Level: Integer);
begin
  glFramebufferTexture1DEXT(GLFramebufferTarget, Attachment, Target, Texture, Level);
end;
{ @end $4C185C }

{ @routine $4C187C TOSWFBOHandle_AttachTexture2D }
procedure TOSWFBOHandle.AttachTexture2D(Attachment: Cardinal; Target: Cardinal; Texture: Cardinal; Level: Integer);
begin
  glFramebufferTexture2DEXT(36160, Attachment, Target, Texture, Level);
end;
{ @end $4C187C }

{ @routine $4C189C TOSWFBOHandle_AttachTexture3D }
procedure TOSWFBOHandle.AttachTexture3D(Attachment, Target, Texture: Cardinal; Level, Layer: Integer);
begin
  glFramebufferTexture3DEXT(GLFramebufferTarget, Attachment, Target, Texture, Level, Layer);
end;
{ @end $4C189C }

{ @routine $4C18C0 TOSWFBOHandle_Initialize }
procedure TOSWFBOHandle.Initialize(Target, Texture: Cardinal; Width, Height: Integer;
  Depth: TOSWRBOHandle; IsDepthTexture: Boolean);
begin
  if Handle = 0 then
    AllocateHandle;
  if (DepthBuffer <> nil) and not FUsesExternalDepthBuffer then
  begin
    DepthBuffer.Destroy;
    DepthBuffer := nil;
  end;
  DepthBuffer := Depth;
  if DepthBuffer <> nil then
    FUsesExternalDepthBuffer := True
  else
    FUsesExternalDepthBuffer := False;
  FDepthTextureAttachment := IsDepthTexture;
  Bind;
  if (Depth = nil) and not FDepthTextureAttachment then
    DepthBuffer := AttachNewRenderBuffer(GLDepthAttachment, GLDepthComponent24, Width, Height);
  if Depth <> nil then
  begin
    DepthBuffer.SetWidth(Width);
    DepthBuffer.SetHeight(Height);
    AttachRenderBuffer(GLDepthAttachment, DepthBuffer);
  end;
  if Target = GLTexture1DTarget then
  begin
    if FDepthTextureAttachment then
      AttachTexture1D(GLDepthAttachment, Target, Texture, 0)
    else
      AttachTexture1D(GLColorAttachment0, Target, Texture, 0);
  end
  else if Target = GLTexture3DTarget then
  begin
    if FDepthTextureAttachment then
      AttachTexture3D(GLDepthAttachment, Target, Texture, 0, 0)
    else
      AttachTexture3D(GLColorAttachment0, Target, Texture, 0, 0);
  end
  else
  begin
    if FDepthTextureAttachment then
      AttachTexture2D(GLDepthAttachment, Target, Texture, 0)
    else
      AttachTexture2D(GLColorAttachment0, Target, Texture, 0);
  end;
  if FDepthTextureAttachment then
  begin
    DrawBuffer(0);
    ReadBuffer(0);
  end;
  CheckFramebufferStatus;
  Unbind;
end;
{ @end $4C18C0 }

{ @routine $4C1A40 TOSWFBOHandle_InitializeDepthColor }
procedure TOSWFBOHandle.InitializeDepthColor(Target, DepthTexture, ColorTexture: Cardinal; Width, Height: Integer; Depth: TOSWRBOHandle);
begin
  if Handle = 0 then AllocateHandle;
  if Assigned(DepthBuffer) and not FUsesExternalDepthBuffer then
  begin
    DepthBuffer.Destroy;
    DepthBuffer := nil;
  end;
  DepthBuffer := Depth;
  if Assigned(DepthBuffer) then FUsesExternalDepthBuffer := True
  else FUsesExternalDepthBuffer := False;
  FDepthTextureAttachment := False;
  Bind;
  if not Assigned(Depth) then
    DepthBuffer := AttachNewRenderBuffer(GLDepthAttachment, GLDepthComponent24, Width, Height);
  if Assigned(Depth) then
  begin
    DepthBuffer.SetWidth(Width);
    DepthBuffer.SetHeight(Height);
    AttachRenderBuffer(GLDepthAttachment, DepthBuffer);
  end;
  if Target = GLTexture1DTarget then
  begin
    AttachTexture1D(GLDepthAttachment, Target, DepthTexture, 0);
    AttachTexture1D(GLColorAttachment0, Target, ColorTexture, 0);
  end
  else if Target = GLTexture3DTarget then
  begin
    AttachTexture3D(GLDepthAttachment, Target, DepthTexture, 0, 0);
    AttachTexture3D(GLColorAttachment0, Target, ColorTexture, 0, 0);
  end
  else
  begin
    AttachTexture2D(GLDepthAttachment, Target, DepthTexture, 0);
    AttachTexture2D(GLColorAttachment0, Target, ColorTexture, 0);
  end;
  CheckFramebufferStatus;
  Unbind;
end;
{ @end $4C1A40 }

procedure TOSWFBOHandle.BindAttachRenderbufferAndTexture2D(Buffer: TOSWRBOHandle; RenderBufferAttachment,
  TextureAttachment, TextureTarget, Texture: Cardinal; Level: Integer);
begin
  if (Handle > 0) and Assigned(Buffer) then
  begin
    Bind;
    AttachRenderBuffer(RenderBufferAttachment, Buffer);
    AttachTexture2D(TextureAttachment, TextureTarget, Texture, Level);
  end;
end;

{ @routine $4C1B84 TOSWFBOHandle_DestroyDepthBuffer }
procedure TOSWFBOHandle.DestroyDepthBuffer;
begin
  if (DepthBuffer <> nil) and not FUsesExternalDepthBuffer then
  begin
    DepthBuffer.Destroy;
    DepthBuffer := nil;
  end;
end;
{ @end $4C1B84 }

{ @routine $4C1BA4 TOSWContextManager_Create }
constructor TOSWContextManager.Create;
begin
  inherited Create;
  FContexts := TThreadList.Create;
end;
{ @end $4C1BA4 }

{ @routine $4C1BE8 TOSWContextManager_Destroy }
destructor TOSWContextManager.Destroy;
begin
  FContexts.Free;
  inherited Destroy;
end;
{ @end $4C1BE8 }

{ @routine $4C1C18 TOSWContextManager_CreateContext }
function TOSWContextManager.CreateContext: TOSWContext;
type
  TContextFactory = class of TOSWContext;
begin
  if Assigned(ContextClasses) and (ContextClasses.Count > 0) then
  begin
    Result := TContextFactory(ContextClasses[0]).Create;
    Result.Manager := Self;
  end
  else
    Result := nil;
end;
{ @end $4C1C18 }

{ @routine $4C1C4C TOSWContextManager_Lock }
procedure TOSWContextManager.Lock;
begin
  FContexts.LockList;
end;
{ @end $4C1C4C }

{ @routine $4C1C58 TOSWContextManager_Unlock }
procedure TOSWContextManager.Unlock;
begin
  FContexts.UnlockList;
end;
{ @end $4C1C58 }

{ @routine $4C1C64 TOSWContextManager_ContextCount }
function TOSWContextManager.ContextCount: Integer;
begin
  Result := FContexts.LockList.Count;
  FContexts.UnlockList;
end;
{ @end $4C1C64 }

{ @routine $4C1C80 TOSWContextManager_RegisterContext }
procedure TOSWContextManager.RegisterContext(Context: TOSWContext);
begin
  with FContexts.LockList do
    try
      if IndexOf(Context) >= 0 then
        raise EOSWContext.Create(cInvalidContextRegistration)
      else
        Add(Context);
    finally
      FContexts.UnlockList;
    end;
end;
{ @end $4C1C80 }

{ @routine $4C1D38 TOSWContextManager_UnregisterContext }
procedure TOSWContextManager.UnregisterContext(Context: TOSWContext);
begin
  with FContexts.LockList do
    try
      if IndexOf(Context) < 0 then
        raise EOSWContext.Create(cInvalidContextRegistration)
      else
        Remove(Context);
    finally
      FContexts.UnlockList;
    end;
end;
{ @end $4C1D38 }

{$IFDEF FPC}
procedure TOSWContextManager.GetContexts(List: TList);
var
  I: Integer;
  Locked: TList;
begin
  List.Clear;
  Locked := FContexts.LockList;
  try
    for I := 0 to Locked.Count - 1 do
      List.Add(Locked[I]);
  finally
    FContexts.UnlockList;
  end;
end;
{$ENDIF}

{ @routine $4C1DF0 TOSWContextManager_ContextCreatedBy }
procedure TOSWContextManager.ContextCreatedBy(Context: TOSWContext);
begin
  Lock;
  try
    Inc(FCreatedContexts);
  finally
    Unlock;
  end;
end;
{ @end $4C1DF0 }

{ @routine $4C1E34 TOSWContextManager_DestroyingContextBy }
procedure TOSWContextManager.DestroyingContextBy(Context: TOSWContext);
var
  Notification: TOSWContextNotification;
begin
  Lock;
  try
    Dec(FCreatedContexts);
    if FCreatedContexts = 0 then
      while Length(FNotifications) > 0 do
      begin
        Notification := FNotifications[High(FNotifications)];
        SetLength(FNotifications, Length(FNotifications) - 1);
        Notification.Event(Notification.Sender);
      end;
  finally
    Unlock;
  end;
end;
{ @end $4C1E34 }

procedure TOSWContextManager.LastContextDestroyNotification(AnObject: TObject; Notify: TNotifyEvent);
begin
  Lock;
  try
    SetLength(FNotifications, Length(FNotifications) + 1);
    with FNotifications[High(FNotifications)] do
    begin
      Sender := AnObject;
      Event := Notify;
    end;
  finally
    Unlock;
  end;
end;

procedure TOSWContextManager.RemoveNotification(AnObject: TObject);
var
  I: Integer;
  Found: Boolean;
begin
  Lock;
  try
    Found := False;
    I := Low(FNotifications);
    while I <= High(FNotifications) do
    begin
      if FNotifications[I].Sender = AnObject then
      begin
        Found := True;
        while I < High(FNotifications) do
        begin
          FNotifications[I] := FNotifications[I + 1];
          Inc(I);
        end;
        SetLength(FNotifications, Length(FNotifications) - 1);
        Break;
      end;
      Inc(I);
    end;
    if not Found then
      raise EOSWContext.Create(cInvalidNotificationRemoval);
  finally
    Unlock;
  end;
end;

{ @routine $4C1EE4 TOSWContextManager_Terminate }
procedure TOSWContextManager.Terminate;
begin
  FTerminated := True;
  if ContextCount = 0 then
  begin
    OSWContextManager := nil;
    Free;
  end;
end;
{ @end $4C1EE4 }

procedure TOSWContextManager.DestroyAllHandles;
var
  I: Integer;
begin
  with FContexts.LockList do
    try
      for I := Count - 1 downto 0 do
        TOSWContext(Items[I]).DestroyAllHandles;
    finally
      FContexts.UnlockList;
    end;
end;

initialization
  OSWContextManager := TOSWContextManager.Create;

finalization
  if OSWContextManager <> nil then
    OSWContextManager.Terminate;
  if ContextClasses <> nil then
  begin
    ContextClasses.Free;
    ContextClasses := nil;
  end;

end.

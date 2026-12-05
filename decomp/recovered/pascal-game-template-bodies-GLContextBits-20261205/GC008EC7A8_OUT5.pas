unit GC008EC7A8_OUT5;
{ External boundaries of the frmConfig GPU test (0x8EC7A8): the OSW port of GLScene's rendering
  context, its context manager and GLSL handles (_Unit100), the OpenGL extension flags and
  wglSwapIntervalEXT of the OpenGL unit, and helpers of _Unit90/_Unit354/_Unit359/_Unit87. }
interface
uses Windows, Classes;
type
  TOSWRCOption = (rcoDoubleBuffered, rcoStereo);
  TOSWRCOptions = set of TOSWRCOption;
  TOSWAntiAliasing = (aaDefault, aaNone, aa2x, aa2xHQ, aa4x, aa4xHQ);

  TOSWContextManager = class;

  { _Unit100.TOSWContext (VMT 0x4BF1EC, size 0x44), GLScene TGLContext }
  TOSWContext = class(TObject)
  private
    FColorBits, FAlphaBits, FDepthBits, FStencilBits, FAccumBits, FAuxBuffers: Integer;
    FAntiAliasing: TOSWAntiAliasing;
    FOptions: TOSWRCOptions;
    FOnDestroyContext: TNotifyEvent;
    FManager: TOSWContextManager;
    FActivationCount: Integer;
    FOwnedHandles: TList;
    FSharedContexts: TList;
  protected
    procedure SetColorBits(const aColorBits: Integer);        // 0x4BFD70
    procedure SetAlphaBits(const aAlphaBits: Integer);        // 0x4BFDDC
    procedure SetDepthBits(const val: Integer);               // 0x4BFE48
    procedure SetStencilBits(const aStencilBits: Integer);    // 0x4BFEB4
    procedure SetAccumBits(const accumBits: Integer);         // 0x4BFF20
    procedure SetAuxBuffers(const aAuxBuffers: Integer);      // 0x4BFF8C
    procedure SetOptions(const aOptions: TOSWRCOptions);      // 0x4BFFF8
    procedure SetAntiAliasing(const val: TOSWAntiAliasing);   // 0x4C0070
  public
    procedure CreateContext(outputDevice: HDC);               // 0x4C0110
    procedure Activate;                                       // 0x4C0464
    procedure Deactivate;                                     // 0x4C04C8
    property ColorBits: Integer read FColorBits write SetColorBits;
    property AlphaBits: Integer read FAlphaBits write SetAlphaBits;
    property DepthBits: Integer read FDepthBits write SetDepthBits;
    property StencilBits: Integer read FStencilBits write SetStencilBits;
    property AccumBits: Integer read FAccumBits write SetAccumBits;
    property AuxBuffers: Integer read FAuxBuffers write SetAuxBuffers;
    property Options: TOSWRCOptions read FOptions write SetOptions;
    property AntiAliasing: TOSWAntiAliasing read FAntiAliasing write SetAntiAliasing;
  end;

  { _Unit100.TOSWContextManager (VMT 0x4BF89C), GLScene TGLContextManager }
  TOSWContextManager = class(TObject)
  public
    function CreateContext: TOSWContext;                      // 0x4C1C18
  end;

  { _Unit100 GLSL handles, GLScene TGLContextHandle / TGLGLSLHandle / TGLShaderHandle / TGLProgramHandle }
  TOSWContextHandle = class(TObject)
  private
    FHandle: Cardinal;
    FRenderingContext: TOSWContext;
  public
    constructor Create; virtual;                              // 0x4C05A4
    procedure AllocateHandle;                                 // 0x4C0694
    procedure DestroyHandle;                                  // 0x4C06A4
  end;
  TOSWGLSLHandle = class(TOSWContextHandle);
  TOSWShaderHandle = class(TOSWGLSLHandle)
  private
    FShaderType: Cardinal;
  end;
  TOSWShaderHandleClass = class of TOSWShaderHandle;
  TOSWVertexShaderHandle = class(TOSWShaderHandle);
  TOSWFragmentShaderHandle = class(TOSWShaderHandle);
  TOSWProgramHandle = class(TOSWGLSLHandle)
  public
    function AddShader(shaderType: TOSWShaderHandleClass; const shaderSource: string;
      treatWarningsAsErrors: Boolean = False): Boolean;       // 0x4C0A8C
    function LinkProgram: Boolean;                            // 0x4C0EB4
    procedure UseProgramObject;                               // 0x4C0F5C
    procedure EndUseProgramObject;                            // 0x4C0F6C
  end;

var
  dep_00902E5C: TOSWContextManager;                           // GLContextManager
  { OpenGL extension flags }
  dep_00901B49, dep_00901B27, dep_00901B6C, dep_00901B1C, dep_00901B47: Boolean;
  dep_00901BEC, dep_00901BED: Boolean;
  dep_00902164: function(interval: Integer): BOOL; stdcall;  // wglSwapIntervalEXT

function dep_0089A764(const FileName: string): string;      // file text
procedure dep_00848410(var Source: string);                  // shader source preparation
procedure dep_00891630(var Counter: Int64);                  // QueryPerformanceCounter
procedure dep_00891638(var Frequency: Int64);                // QueryPerformanceFrequency
function dep_004A6A5C(v: Single): Integer;                   // Round(Single)

implementation

procedure TOSWContext.SetColorBits(const aColorBits: Integer); begin end;
procedure TOSWContext.SetAlphaBits(const aAlphaBits: Integer); begin end;
procedure TOSWContext.SetDepthBits(const val: Integer); begin end;
procedure TOSWContext.SetStencilBits(const aStencilBits: Integer); begin end;
procedure TOSWContext.SetAccumBits(const accumBits: Integer); begin end;
procedure TOSWContext.SetAuxBuffers(const aAuxBuffers: Integer); begin end;
procedure TOSWContext.SetOptions(const aOptions: TOSWRCOptions); begin end;
procedure TOSWContext.SetAntiAliasing(const val: TOSWAntiAliasing); begin end;
procedure TOSWContext.CreateContext(outputDevice: HDC); begin end;
procedure TOSWContext.Activate; begin end;
procedure TOSWContext.Deactivate; begin end;
function TOSWContextManager.CreateContext: TOSWContext; begin Result := nil; end;
constructor TOSWContextHandle.Create; begin end;
procedure TOSWContextHandle.AllocateHandle; begin end;
procedure TOSWContextHandle.DestroyHandle; begin end;
function TOSWProgramHandle.AddShader(shaderType: TOSWShaderHandleClass; const shaderSource: string;
  treatWarningsAsErrors: Boolean): Boolean; begin Result := False; end;
function TOSWProgramHandle.LinkProgram: Boolean; begin Result := False; end;
procedure TOSWProgramHandle.UseProgramObject; begin end;
procedure TOSWProgramHandle.EndUseProgramObject; begin end;
function dep_0089A764(const FileName: string): string; begin end;
procedure dep_00848410(var Source: string); begin end;
procedure dep_00891630(var Counter: Int64); begin end;
procedure dep_00891638(var Frequency: Int64); begin end;
function dep_004A6A5C(v: Single): Integer; begin Result := 0; end;

end.

unit OSWTexture;
interface
uses OSWVectorTypes, OSWContext, OSWState, OSWSerializer, Classes, SysUtils, OSWMisc, OSWGeometry, OSWPersistentClasses, OSWGraphics, Graphics, DDS;
type
  PColorVector = ^TColorVector;
  TColorVector = TVector;
  PRGBColor = ^TRGBColor;
  TRGBColor = TVector3b;

  TOSWDepthTextureMode = (dtmLuminance, dtmIntensity, dtmAlpha); // @size $01

  TOSWShaderStyle = (ssHighLevel, ssLowLevel, ssReplace); // @size $01
  TOSWMaterialLibrary = class;
  TOSWLibMaterial = class;
  TOSWMaterial = class;
  TOSWTexture = class;
  TOSWShaderTexEx = class;
  TOSWShaderTexExItem = class;

  TDrawState = (dsRendering, dsPicking, dsPrinting, dsCustom); // @size $01

  TGLSize = record // @size $08
    cx: Longint; // @offset $00
    cy: Longint; // @offset $04
  end;
  TRenderContextInfo = record // @size $108
    Scene: TObject; // @offset $00
    Buffer: TObject; // @offset $04
    CameraPosition: TVector; // @offset $08
    CameraDirection: TVector; // @offset $18
    CameraUp: TVector; // @offset $28
    ViewMatrix: PMatrix; // @offset $38
    ViewportSize: TGLSize; // @offset $3C
    PixelsPerInch: Integer; // @offset $44
    CurrentLibMaterial: TOSWLibMaterial; // @offset $48
    MaterialLibrary: TOSWMaterialLibrary; // @offset $4C
    LightmapLibrary: TOSWMaterialLibrary; // @offset $50
    FogDisabledCount: Integer; // @offset $54
    LightingDisabledCount: Integer; // @offset $58
    GuiRenderDepth: Integer; // @offset $5C
    DrawState: TDrawState; // @offset $60
    ObjectsSorting: TOSWObjectsSorting; // @offset $61
    VisibilityCulling: TOSWVisibilityCulling; // @offset $62
    States: TOSWStateCache; // @offset $64
    Frustum: TRenderContextClippingInfo; // @offset $68
    AmbientColor: TVector; // @offset $F0
    FaceCulling: Boolean; // @offset $100
    ProxySubObject: Boolean; // @offset $101
    IgnoreMaterials: Boolean; // @offset $102
    IgnoreBlendingRequests: Boolean; // @offset $103
    Amalgamating: Boolean; // @offset $104
    RenderingDeferredObjects: Boolean; // @offset $105
  end;

  TOSWColor = class(TOSWUpdateAbleObject) // @size $2C
  public
    Channels: TVector4f; // @offset $18
  private
    FPDefaultColor: PColorVector; // @offset $28
  public
    procedure SetColorVector(const Value: TVector4f); // @addr $4E9A90
    procedure SetColorComponent(Index: Integer; Value: Single); // @addr $4E9A9C
  private
    procedure SetAsWinColor(const Value: TColor); // @unbound
    function GetAsWinColor: TColor; // @unbound
  protected
    procedure DefineProperties(Filer: TFiler); override; // @addr $4E9B34 @slot $04
    procedure ReadData(Stream: TStream); // @addr $4E9B8C
    procedure WriteData(Stream: TStream); // @addr $4E9BA0
    function GetHSVA: TVector; // @unbound
    procedure SetHSVA(const Value: TVector); // @unbound
  public
    constructor Create(AOwner: TPersistent); override; // @addr $4E9988 @slot $0C
    constructor CreateInitialized(AOwner: TPersistent; const Value: TVector;
      OnChange: TNotifyEvent = nil); // @addr $4E99CC
    destructor Destroy; override; // @addr $4E9A24
    procedure NotifyChange(Sender: TObject); override; // @addr $4E9BB4 @slot $10
    procedure Assign(Source: TPersistent); override; // @addr $4E9AB8 @slot $08
    procedure WriteToFiler(Writer: TWriter); // @addr $4E9AF0
    procedure ReadFromFiler(Reader: TReader); // @addr $4E9B14
    procedure Initialize(const Value: TVector); // @addr $4E9A58
    function AsAddress: PSingle; // @addr $4E9BEC
    procedure RandomColor; // @unbound
    procedure SetColor(Red, Green, Blue, Alpha: Single); // @addr $4E9BF0
    function GetAsString: AnsiString; // @addr $4E9C10
    property Color: TVector4f read Channels write SetColorVector;
    property AsWinColor: TColor read GetAsWinColor write SetAsWinColor;
    property HSVA: TVector read GetHSVA write SetHSVA;
    property DefaultColor: TVector4f read Channels;
  published
    property Red: Single index 0 read Channels[0] write SetColorComponent stored False;
    property Green: Single index 1 read Channels[1] write SetColorComponent stored False;
    property Blue: Single index 2 read Channels[2] write SetColorComponent stored False;
    property Alpha: Single index 3 read Channels[3] write SetColorComponent stored False;
    property AsString: AnsiString read GetAsString;
  end;

  TTextureAllocateEvent = procedure(Sender: TObject; Target: Cardinal) of object;
  TTextureMatrixEvent = procedure of object; // @size $08
  TTextureNeededEvent = procedure(Sender: TObject; var textureFileName: AnsiString) of object; // @size $08
  TOSWTextureImageAlpha = (tiaDefault, tiaAlphaFromIntensity, tiaSuperBlackTransparent, tiaLuminance,
    tiaLuminanceSqrt, tiaOpaque, tiaTopLeftPointColorTransparent, tiaInverseLuminance,
    tiaInverseLuminanceSqrt); // @size $01
  TOSWTextureChange = (tcImage, tcParams); // @size $01
  TOSWTextureChanges = set of TOSWTextureChange; // @size $01

  TOSWTextureImage = class(TOSWUpdateAbleObject) // @size $28
  public
    function Edit : Boolean; // @unbound
  public
    OwnerTexture: TOSWTexture; // @offset $18
    FOnTextureNeeded: TTextureNeededEvent; // @offset $20
    constructor Create(AOwner: TPersistent); override; // @addr $4EA078 @slot $0C
    destructor Destroy; override; // @addr $4EA0D0
    procedure NotifyChange(Sender: TObject); override; // @addr $4EA12C @slot $10
    function GetKeyName: AnsiString; virtual; // @addr $4EA0C4 @slot $14
    function GetHeight: Integer; virtual; abstract; // @slot $18
    function GetWidth: Integer; virtual; abstract; // @slot $1C
    procedure SaveToFile(const FileName: AnsiString); virtual; abstract; // @slot $20
    procedure LoadFromFile(const FileName: AnsiString); virtual; // @addr $4EA144 @slot $24
    class function FriendlyName: AnsiString; virtual; abstract; // @slot $28
    class function FriendlyDescription: AnsiString; virtual; // @addr $4EA0F8 @slot $2C
    class function NativeTextureTarget: Cardinal; virtual; // @addr $4EA108 @slot $30
    procedure Invalidate; virtual; // @addr $4EA110 @slot $34
    function GetBitmap32(Target: Cardinal): TOSWBitmap32; virtual; abstract; // @slot $38
    procedure ReleaseBitmap32; virtual; // @addr $4EA124 @slot $3C
    function GetDDSImage32(Target: Cardinal): TDDSImage32; virtual; // @addr $4EA128 @slot $40
  end;

  TOSWTextureImageClass = class of TOSWTextureImage;

  TOSWRefTextureImage = class(TOSWTextureImage) // @size $2C
  public
    function Edit: Boolean; // @unbound
  public
    ReferenceImage: TOSWTextureImage; // @offset $28
    constructor Create(AOwner: TPersistent); override; // @addr $4EA1E8 @slot $0C
    destructor Destroy; override; // @addr $4EA224
    procedure NotifyChange(Sender: TObject); override; // @addr $4EA250 @slot $10
    function GetKeyName: AnsiString; override; // @addr $4EA19C @slot $14
    function GetHeight: Integer; override; // @addr $4EA1C0 @slot $18
    function GetWidth: Integer; override; // @addr $4EA1D4 @slot $1C
    procedure SaveToFile(const FileName: AnsiString); override; // @addr $4EA254 @slot $20
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $4EA268 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $4EA27C @slot $28
    class function FriendlyDescription: AnsiString; override; // @addr $4EA2AC @slot $2C
    class function NativeTextureTarget: Cardinal; override; // @addr $4EA2E8 @slot $30
    procedure Invalidate; override; // @addr $4EA2F0 @slot $34
    function GetBitmap32(Target: Cardinal): TOSWBitmap32; override; // @addr $4EA2F4 @slot $38
    procedure ReleaseBitmap32; override; // @addr $4EA308 @slot $3C
    function GetDDSImage32(Target: Cardinal): TDDSImage32; override; // @addr $4EA30C @slot $40
  end;

  TOSWTextureImageEditor = class(TObject) // @size $04
  public
    class function Edit(Image: TOSWTextureImage): Boolean; virtual; abstract; // @slot $00
  end;

  TOSWTextureImageEditorClass = class of TOSWTextureImageEditor;

  TOSWCubeMapTarget = (cmtPX, cmtNX, cmtPY, cmtNY, cmtPZ, cmtNZ); // @size $01
  TOSWCubePictures = array[TOSWCubeMapTarget] of TPicture;
  TOSWBlankImage = class(TOSWTextureImage) // @size $34
  public
    FBitmap: TOSWBitmap32; // @offset $28
    FWidth: Integer; // @offset $2C
    FHeight: Integer; // @offset $30
    constructor Create(AOwner: TPersistent); override; // @addr $4EA324 @slot $0C
    destructor Destroy; override; // @addr $4EA368
    procedure Assign(Source: TPersistent); override; // @addr $4EA394 @slot $08
    function GetHeight: Integer; override; // @addr $4EA41C @slot $18
    function GetWidth: Integer; override; // @addr $4EA3FC @slot $1C
    function GetBitmap32(Target: Cardinal): TOSWBitmap32; override; // @addr $4EA420 @slot $38
    procedure ReleaseBitmap32; override; // @addr $4EA458 @slot $3C
    procedure SaveToFile(const FileName: AnsiString); override; // @addr $4EA470 @slot $20
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $4EA530 @slot $24
    class function FriendlyDescription: AnsiString; override; // @addr $4EA688 @slot $2C
    class function FriendlyName: AnsiString; override; // @addr $4EA660 @slot $28
    procedure SetWidth(Value: Integer); // @addr $4EA3E0
    procedure SetHeight(Value: Integer); // @addr $4EA400
  published
    property Width: Integer read GetWidth write SetWidth default 256;
    property Height: Integer read GetHeight write SetHeight default 256;
  end;

  TOSWPictureImage = class(TOSWTextureImage) // @size $34
  public
    procedure EndUpdate; // @unbound
    procedure BeginUpdate; // @unbound
  public
    FBitmap: TOSWBitmap32; // @offset $28
    FPicture: TPicture; // @offset $2C
    FUpdateCounter: Integer; // @offset $30
    constructor Create(AOwner: TPersistent); override; // @addr $4EA6C4 @slot $0C
    destructor Destroy; override; // @addr $4EA6FC
    procedure Assign(Source: TPersistent); override; // @addr $4EA730 @slot $08
    function GetHeight: Integer; override; // @addr $4EA7F8 @slot $18
    function GetWidth: Integer; override; // @addr $4EA80C @slot $1C
    function GetBitmap32(Target: Cardinal): TOSWBitmap32; override; // @addr $4EA820 @slot $38
    procedure ReleaseBitmap32; override; // @addr $4EA8D4 @slot $3C
    procedure SetPicture(const Value: TPicture); // @addr $4EA920
    procedure PictureChanged(Sender: TObject); // @addr $4EA8EC
    function GetPicture: TPicture; // @addr $4EA8F4
    property Picture: TPicture read GetPicture write SetPicture;
  end;

  TOSWPersistentImage = class(TOSWPictureImage) // @size $38
  public
    constructor Create(AOwner: TPersistent); override; // @addr $4EA938 @slot $0C
    destructor Destroy; override; // @addr $4EA970
    procedure SaveToFile(const FileName: AnsiString); override; // @addr $4EA998 @slot $20
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $4EA9B0 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $4EAA7C @slot $28
    class function FriendlyDescription: AnsiString; override; // @addr $4EAAAC @slot $2C
  published
    property Picture;
  end;

  TOSWPicFileImage = class(TOSWPictureImage) // @size $40
  private
    FFileName: AnsiString; // @offset $38
    FLoadFailed: Boolean; // @offset $3C
  public
    constructor Create(AOwner: TPersistent); override; // @addr $4EAB54 @slot $0C
    destructor Destroy; override; // @addr $4EAB8C
    procedure Assign(Source: TPersistent); override; // @addr $4EABB4 @slot $08
    function GetKeyName: AnsiString; override; // @addr $4EABE8 @slot $14
    procedure SetPictureFileName(const Value: AnsiString); // @addr $4EABFC
    procedure Invalidate; override; // @addr $4EAC28 @slot $34
    function GetBitmap32(Target: Cardinal): TOSWBitmap32; override; // @addr $4EAC9C @slot $38
    procedure SaveToFile(const FileName: AnsiString); override; // @addr $4EADE0 @slot $20
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $4EADEC @slot $24
    class function FriendlyName: AnsiString; override; // @addr $4EAE30 @slot $28
    class function FriendlyDescription: AnsiString; override; // @addr $4EAE5C @slot $2C
  published
    property PictureFileName: AnsiString read FFileName write SetPictureFileName;
  end;

  TOSWDDSImage = class(TOSWTextureImage) // @size $38
  public
    FFileName: AnsiString; // @offset $28
    FBitmap: TOSWBitmap32; // @offset $2C
    FDDSImage: TDDSImage32; // @offset $30
    IgnoreDetailLevel: Boolean; // @offset $34
    FLoadFailed: Boolean; // @offset $35
    constructor Create(AOwner: TPersistent); override; // @addr $4EAEA0 @slot $0C
    destructor Destroy; override; // @addr $4EAEFC
    function GetKeyName: AnsiString; override; // @addr $4EAF34 @slot $14
    function GetHeight: Integer; override; // @addr $4EAF48 @slot $18
    function GetWidth: Integer; override; // @addr $4EAF54 @slot $1C
    procedure SetDDSFileName(const Value: AnsiString); // @addr $4EAF60
    procedure Assign(Source: TPersistent); override; // @addr $4EAF8C @slot $08
    procedure SaveToFile(const FileName: AnsiString); override; // @addr $4EAFBC @slot $20
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $4EAFC8 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $4EAFE4 @slot $28
    class function FriendlyDescription: AnsiString; override; // @addr $4EB00C @slot $2C
    procedure ReleaseBitmap32; override; // @addr $4EB050 @slot $3C
    procedure Invalidate; override; // @addr $4EB05C @slot $34
    function GetDDSImage32(Target: Cardinal): TDDSImage32; override; // @addr $4EB070 @slot $40
    function GetBitmap32(Target: Cardinal): TOSWBitmap32; override; // @addr $4EB0B0 @slot $38
  published
    property DDSFileName: AnsiString read FFileName write SetDDSFileName;
    property IgnoreDDSDetailLevel: Boolean read IgnoreDetailLevel write IgnoreDetailLevel;
  end;

  TOSWCubeMapImage = class(TOSWTextureImage) // @size $60
  public
    procedure EndUpdate; // @unbound
    procedure BeginUpdate; // @unbound
  public
    FBitmap: TOSWBitmap32; // @offset $28
    FUpdateCounter: Integer; // @offset $2C
    FPictures: TOSWCubePictures; // @offset $30
    FFileNames: array[TOSWCubeMapTarget] of AnsiString; // @offset $48
    constructor Create(AOwner: TPersistent); override; // @addr $4EB19C @slot $0C
    destructor Destroy; override; // @addr $4EB214
    function GetWidth: Integer; override; // @addr $4EB2C4 @slot $1C
    function GetHeight: Integer; override; // @addr $4EB2D0 @slot $18
    function GetBitmap32(Target: Cardinal): TOSWBitmap32; override; // @addr $4EB2DC @slot $38
    procedure SaveToFile(const FileName: AnsiString); override; // @addr $4EB3E4 @slot $20
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $4EB488 @slot $24
    procedure Assign(Source: TPersistent); override; // @addr $4EB25C @slot $08
    class function FriendlyName: AnsiString; override; // @addr $4EB524 @slot $28
    class function NativeTextureTarget: Cardinal; override; // @addr $4EB550 @slot $30
    procedure ReleaseBitmap32; override; // @addr $4EB3CC @slot $3C
    procedure PictureChanged(Sender: TObject); // @addr $4EB558
    procedure SetPicture(Index: TOSWCubeMapTarget; const Value: TPicture); // @addr $4EB560
    function GetPicture(Index: TOSWCubeMapTarget): TPicture; // @addr $4EB578
    property Picture[Index: TOSWCubeMapTarget]: TPicture read GetPicture write SetPicture;
  published
    property PicturePX: TPicture index cmtPX read GetPicture write SetPicture;
    property PictureNX: TPicture index cmtNX read GetPicture write SetPicture;
    property PicturePY: TPicture index cmtPY read GetPicture write SetPicture;
    property PictureNY: TPicture index cmtNY read GetPicture write SetPicture;
    property PicturePZ: TPicture index cmtPZ read GetPicture write SetPicture;
    property PictureNZ: TPicture index cmtNZ read GetPicture write SetPicture;
  end;

  TOSWFloatDataImage = class(TOSWTextureImage) // @size $34
  public
    FBitmap: TOSWBitmap32; // @offset $28
    FWidth: Integer; // @offset $2C
    FHeight: Integer; // @offset $30
    constructor Create(AOwner: TPersistent); override; // @addr $4F2138 @slot $0C
    destructor Destroy; override; // @addr $4F217C
    procedure Assign(Source: TPersistent); override; // @addr $4F21A8 @slot $08
    procedure SetWidth(Value: Integer); // @addr $4F21F4
    function GetWidth: Integer; override; // @addr $4F2210 @slot $1C
    procedure SetHeight(Value: Integer); // @addr $4F2214
    function GetHeight: Integer; override; // @addr $4F2230 @slot $18
    function GetBitmap32(Target: Cardinal): TOSWBitmap32; override; // @addr $4F2234 @slot $38
    procedure ReleaseBitmap32; override; // @addr $4F226C @slot $3C
    procedure SaveToFile(const FileName: AnsiString); override; // @addr $4F2284 @slot $20
    procedure LoadFromFile(const FileName: AnsiString); override; // @addr $4F2348 @slot $24
    class function FriendlyName: AnsiString; override; // @addr $4F2478 @slot $28
    class function FriendlyDescription: AnsiString; override; // @addr $4F24A4 @slot $2C
    class function NativeTextureTarget: Cardinal; override; // @addr $4F24EC @slot $30
  published
    property Width: Integer read GetWidth write SetWidth default 256;
    property Height: Integer read GetHeight write SetHeight default 256;
  end;

  TOSWShader = class(TOSWUpdateAbleComponent) // @size $48
  public
    FEnabled: Boolean; // @offset $30
    FUsers: TList; // @offset $34
    FActivationHandle: TOSWVirtualHandle; // @offset $38
    FShaderStyle: TOSWShaderStyle; // @offset $3C
    FShaderUpdateCount: Integer; // @offset $40
    FActive: Boolean; // @offset $44
    FShaderInitialized: Boolean; // @offset $45
    procedure DoInitialize; virtual; // @addr $4EB68C @slot $38
    procedure DoApply(var Context: TRenderContextInfo; Sender: TObject); virtual; abstract; // @slot $3C
    function DoUnApply(var Context: TRenderContextInfo): Boolean; virtual; abstract; // @slot $40
    procedure DoFinalize; virtual; // @addr $4EB690 @slot $44
    function GetShaderInitialized: Boolean; // @unbound
    procedure InitializeShader; // @addr $4EB694
    procedure FinalizeShader; // @addr $4EB6C8
    procedure OnVirtualHandleAllocate(Sender: TOSWVirtualHandle; var Handle: Integer); // @addr $4EB7FC
    procedure OnVirtualHandleDestroy(Sender: TOSWVirtualHandle; var Handle: Integer); // @addr $4EB7EC
    procedure SetEnabled(Value: Boolean); // @addr $4EB804
    procedure RegisterUser(User: TOSWLibMaterial); // @addr $4EB810
    procedure UnregisterUser(User: TOSWLibMaterial); // @addr $4EB834
    constructor Create(AOwner: TComponent); override; // @addr $4EB580 @slot $2C
    destructor Destroy; override; // @addr $4EB5E4
    procedure NotifyChange(Sender: TObject); override; // @addr $4EB654 @slot $34
    procedure BeginUpdate; // @unbound
    procedure EndUpdate; // @unbound
    procedure Apply(var Context: TRenderContextInfo; Sender: TObject); // @addr $4EB760
    function UnApply(var Context: TRenderContextInfo): Boolean; // @addr $4EB794
    function IsEqual(Shader: TOSWShader): Boolean; virtual; // @addr $4EB7B8 @slot $48
    procedure PushUniform; virtual; abstract; // @slot $4C
    procedure PopUniform; virtual; abstract; // @slot $50
    procedure SetGLState(State: TOSWState); virtual; // @addr $4EB7C0 @slot $54
    procedure UnSetGLState(State: TOSWState); virtual; // @addr $4EB7D4 @slot $58
    procedure MappingModeChanged(Value: Integer); virtual; // @addr $4EB7E8 @slot $5C
    function GetAttribLocation(const Name: AnsiString): Integer; virtual; abstract; // @slot $60
    function GetUniformLocation(const Name: AnsiString): Integer; virtual; abstract; // @slot $64
    property ShaderInitialized: Boolean read GetShaderInitialized;
    property ShaderActive: Boolean read FActive;
    property ShaderStyle: TOSWShaderStyle read FShaderStyle write FShaderStyle;
  published
    property Enabled: Boolean read FEnabled write SetEnabled default True;
  end;

  TOSWTextureFormat = (tfDefault, tfRGB, tfRGBA, tfRGB16, tfRGBA16, tfAlpha, tfLuminance, tfLuminanceAlpha,
    tfIntensity, tfDepth, tfDepth16, tfDepth24, tfNormalMap, tfRGBAFloat16, tfRGBAFloat32); // @size $01
  TOSWTextureCompression = (tcDefault, tcNone, tcStandard, tcHighQuality, tcHighSpeed); // @size $01
  TOSWTextureFilteringQuality = (tfNone, tfIsotropic, tfAnisotropic, tfAnisotropic4x, tfAnisotropic8x, tfAnisotropic16x); // @size $01
  TOSWTextureMappingMode = (tmmUser, tmmObjectLinear, tmmEyeLinear, tmmSphere, tmmCubeMapReflection,
    tmmCubeMapNormal, tmmCubeMapLight0, tmmEyePlane, tmmCubeMapCamera); // @size $01
  TOSWTextureMode = (tmDecal, tmModulate, tmBlend, tmReplace); // @size $01
  TOSWTextureWrap = (twBoth, twNone, twVertical, twHorizontal); // @size $01

  TOSWMipmapControl = class(TObject) // @size $18
  public
    FTexture: TOSWTexture; // @offset $04
    FBaseLevel: Integer; // @offset $08
    FMaxLevel: Integer; // @offset $0C
    FMinLOD: Single; // @offset $10
    FMaxLOD: Single; // @offset $14
    constructor Create(Texture: TOSWTexture); // @addr $4EB960
    procedure ResetParams; // @addr $4EB8B4
    procedure SetBaseLevel(Value: Integer); // @addr $4EB844
    procedure SetMaxLevel(Value: Integer); // @addr $4EB858
    procedure SetMinLOD(Value: Single); // @addr $4EB86C
    procedure SetMaxLOD(Value: Single); // @addr $4EB890
    class function DefBaseLevel: Integer; // @addr $4EB8E4
    class function DefMaxLevel: Integer; // @addr $4EB8E8
    class function DefMinLOD: Single; // @addr $4EB8F0
    class function DefMaxLOD: Single; // @addr $4EB900
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    class procedure DefPrepareParams(Target: Cardinal); // @unbound
    procedure GetGLParams(Target: Cardinal); // @unbound
    procedure PrepareParams(Target: Cardinal); // @addr $4EB910
    procedure Assign(Source: TOSWMipmapControl); // @addr $4EB998
  published
    property BaseLevel: Integer read FBaseLevel write SetBaseLevel;
    property MaxLevel: Integer read FMaxLevel write SetMaxLevel;
    property MinLOD: Single read FMinLOD write SetMinLOD;
    property MaxLOD: Single read FMaxLOD write SetMaxLOD;
  end;

  TOSWTexture = class(TOSWUpdateAbleObject) // @size $E0
  public
    TextureHandle: TOSWTextureHandle; // @offset $18
    FTextureMode: TOSWTextureMode; // @offset $1C
    FTextureWrap: TOSWTextureWrap; // @offset $1D
    FTextureWrapClampToBorder: Boolean; // @offset $1E
    FTextureFormat: TOSWTextureFormat; // @offset $1F
    FMinFilter: TGLMinFilter; // @offset $20
    FMagFilter: TGLMagFilter; // @offset $21
    FChanges: TOSWTextureChanges; // @offset $22
    FDisabled: Boolean; // @offset $23
    FImage: TOSWTextureImage; // @offset $24
    FImageAlpha: TOSWTextureImageAlpha; // @offset $28
    FImageBrightness: Single; // @offset $2C
    FImageGamma: Single; // @offset $30
    FMappingMode: TOSWTextureMappingMode; // @offset $34
    FMapSCoordinates: TOSWCoordinates4; // @offset $38
    FMapTCoordinates: TOSWCoordinates4; // @offset $3C
    FMapRCoordinates: TOSWCoordinates4; // @offset $40
    FMapQCoordinates: TOSWCoordinates4; // @offset $44
    FOnTextureNeeded: TTextureNeededEvent; // @offset $48
    FCompression: TOSWTextureCompression; // @offset $50
    FRequiredMemorySize: Integer; // @offset $54
    FFilteringQuality: TOSWTextureFilteringQuality; // @offset $58
    FTextureWidth: Integer; // @offset $5C
    FTextureHeight: Integer; // @offset $60
    OnAllocate: TTextureAllocateEvent; // @offset $68
    FOnSetParams: TTextureAllocateEvent; // @offset $70
    FOnApplyMapping: TTextureMatrixEvent; // @offset $78
    FOnUnApplyMapping: TTextureMatrixEvent; // @offset $80
    FOnLoadMatrix: TTextureMatrixEvent; // @offset $88
    FUseTextureMatrix: Boolean; // @offset $90
    FTextureMatrix: TMatrix; // @offset $94
    FEnvColor: TOSWColor; // @offset $D4
    FNormalMapScale: Single; // @offset $D8
    FMipmapControl: TOSWMipmapControl; // @offset $DC
    procedure NotifyImageChange; // @addr $4EBD54
    procedure NotifyParamsChange; // @addr $4EBD60
    function StoreMipmapControl: Boolean; // @addr $4EBD6C
    procedure SetMipmapControlEnabled(Value: Boolean); // @addr $4EBD78
    function GetMipmapControlEnabled: Boolean; // @addr $4EBDD0
    procedure SetMipmapControlBaseLevel(Value: Integer); // @addr $4EBDD8
    function GetMipmapControlBaseLevel: Integer; // @addr $4EBDFC
    procedure SetMipmapControlMaxLevel(Value: Integer); // @addr $4EBE24
    function GetMipmapControlMaxLevel: Integer; // @addr $4EBE48
    procedure SetMipmapControlMinLOD(Value: Single); // @addr $4EBE70
    function GetMipmapControlMinLOD: Single; // @addr $4EBE94
    procedure SetMipmapControlMaxLOD(Value: Single); // @addr $4EBEC8
    function GetMipmapControlMaxLOD: Single; // @addr $4EBEEC
    procedure SetImage(Value: TOSWTextureImage); // @addr $4EBF20
    procedure SetImageAlpha(Value: TOSWTextureImageAlpha); // @addr $4EC06C
    procedure SetImageBrightness(Value: Single); // @addr $4EC07C
    function StoreBrightness: Boolean; // @addr $4EC0A0
    procedure SetImageGamma(Value: Single); // @addr $4EC0B8
    function StoreGamma: Boolean; // @addr $4EC0DC
    procedure SetMagFilter(Value: TGLMagFilter); // @addr $4EC0F4
    procedure SetMinFilter(Value: TGLMinFilter); // @addr $4EC104
    procedure SetTextureMode(Value: TOSWTextureMode); // @addr $4EC114
    procedure SetTextureWrap(Value: TOSWTextureWrap); // @addr $4EC210
    procedure SetTextureWrapClampToBorder(const Value: Boolean); // @unbound
    procedure SetTextureFormat(Value: TOSWTextureFormat); // @addr $4EC220
    procedure SetCompression(Value: TOSWTextureCompression); // @addr $4EC230
    procedure SetFilteringQuality(Value: TOSWTextureFilteringQuality); // @addr $4EC240
    procedure SetMappingMode(const Value: TOSWTextureMappingMode); // @addr $4EC250
    function GetMappingSCoordinates: TOSWCoordinates4; // @addr $4EC2A0
    procedure SetMappingSCoordinates(Value: TOSWCoordinates4); // @addr $4EC2C8
    function GetMappingTCoordinates: TOSWCoordinates4; // @addr $4EC2E0
    procedure SetMappingTCoordinates(Value: TOSWCoordinates4); // @addr $4EC308
    function GetMappingRCoordinates: TOSWCoordinates4; // @addr $4EC320
    procedure SetMappingRCoordinates(Value: TOSWCoordinates4); // @addr $4EC348
    function GetMappingQCoordinates: TOSWCoordinates4; // @addr $4EC360
    procedure SetMappingQCoordinates(Value: TOSWCoordinates4); // @addr $4EC388
    procedure SetDisabled(Value: Boolean); // @addr $4EC124
    procedure SetEnabled(Value: Boolean); // @addr $4EC198
    function GetEnabled: Boolean; // @addr $4EC1A4
    procedure SetEnvColor(Value: TOSWColor); // @addr $4EC1AC
    procedure SetNormalMapScale(Value: Single); // @addr $4EC1C4
    function StoreNormalMapScale: Boolean; // @addr $4EC1F4
    function StoreImageClassName: Boolean; // @addr $4EC3A0
    function GetTextureMatrixLoading: Boolean; // @unbound
    function GetHandle: Cardinal; virtual; // @addr $4ED14C @slot $14
    procedure PrepareImage(Target: Cardinal); virtual; // @addr $4ED38C @slot $18
    procedure PrepareTextureFilter(Target: Cardinal); // @unbound
    procedure PrepareParams(Target: Cardinal); virtual; // @addr $4ED658 @slot $1C
    property OnTextureNeeded: TTextureNeededEvent read FOnTextureNeeded write FOnTextureNeeded;
    procedure DoOnTextureNeeded(Sender: TObject; var FileName: AnsiString); // @addr $4ED95C
    constructor Create(AOwner: TPersistent); override; // @addr $4EB9C0 @slot $0C
    destructor Destroy; override; // @addr $4EBAE8
    function TextureImageRequiredMemory: Integer; // @unbound
    procedure PrepareBuildList; // @addr $4EC3E8
    procedure ApplyMappingMode(var RCI: TRenderContextInfo; TextureUnit: Integer); // @addr $4EC3F0
    procedure UnApplyMappingMode(var RCI: TRenderContextInfo; TextureUnit: Integer); // @addr $4EC738
    procedure Apply(var RCI: TRenderContextInfo); // @addr $4EC794
    procedure UnApply(var RCI: TRenderContextInfo); // @addr $4ECB24
    procedure ApplyAsTexture2(var RCI: TRenderContextInfo; LibMaterial: TOSWLibMaterial); // @addr $4ECBB8
    procedure UnApplyAsTexture2(var RCI: TRenderContextInfo; LibMaterial: TOSWLibMaterial); // @addr $4ECBC8
    procedure ApplyAsTextureN(Index: Integer; var RCI: TRenderContextInfo; LibMaterial: TOSWLibMaterial); // @addr $4ECBD8
    procedure UnApplyAsTextureN(Index: Integer; var RCI: TRenderContextInfo; LibMaterial: TOSWLibMaterial); // @addr $4ED028
    procedure Assign(Source: TPersistent); override; // @addr $4EBB5C @slot $08
    procedure NotifyChange(Sender: TObject); override; // @addr $4EBD28 @slot $10
    procedure DestroyHandles; // @addr $4ED22C
    procedure SetImageClassName(const Value: AnsiString); // @addr $4EBF9C
    function GetImageClassName: AnsiString; // @addr $4EC040
    function AllocateHandle: Cardinal; // @addr $4ED0D8
    function IsHandleAllocated: Boolean; // @addr $4ED140
    function OpenGLTextureFormat: Integer; // @addr $4ED28C
    function IsFloatType: Boolean; // @addr $4ED24C
    function IsDepthType: Boolean; // @addr $4ED258
    function IsDDSType: Boolean; // @addr $4ED264
    function IsMipMapped: Boolean; // @addr $4ED284
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $4ED970
  published
    property ImageClassName: AnsiString read GetImageClassName write SetImageClassName stored StoreImageClassName;
    property Image: TOSWTextureImage read FImage write SetImage;
    property ImageAlpha: TOSWTextureImageAlpha read FImageAlpha write SetImageAlpha default tiaDefault;
    property ImageBrightness: Single read FImageBrightness write SetImageBrightness stored StoreBrightness;
    property ImageGamma: Single read FImageGamma write SetImageGamma stored StoreGamma;
    property MagFilter: TGLMagFilter read FMagFilter write SetMagFilter default maLinear;
    property MinFilter: TGLMinFilter read FMinFilter write SetMinFilter default miLinearMipmapLinear;
    property TextureMode: TOSWTextureMode read FTextureMode write SetTextureMode default tmDecal;
    property TextureWrap: TOSWTextureWrap read FTextureWrap write SetTextureWrap default twBoth;
    property TextureFormat: TOSWTextureFormat read FTextureFormat write SetTextureFormat default tfDefault;
    property Compression: TOSWTextureCompression read FCompression write SetCompression default tcDefault;
    property FilteringQuality: TOSWTextureFilteringQuality read FFilteringQuality write SetFilteringQuality default tfIsotropic;
    property MappingMode: TOSWTextureMappingMode read FMappingMode write SetMappingMode default tmmUser;
    property MappingSCoordinates: TOSWCoordinates4 read GetMappingSCoordinates write SetMappingSCoordinates;
    property MappingTCoordinates: TOSWCoordinates4 read GetMappingTCoordinates write SetMappingTCoordinates;
    property MappingRCoordinates: TOSWCoordinates4 read GetMappingRCoordinates write SetMappingRCoordinates;
    property MappingQCoordinates: TOSWCoordinates4 read GetMappingQCoordinates write SetMappingQCoordinates;
    property Disabled: Boolean read FDisabled write SetDisabled default True;
    property EnvColor: TOSWColor read FEnvColor write SetEnvColor;
    property NormalMapScale: Single read FNormalMapScale write SetNormalMapScale stored StoreNormalMapScale;
    property MipmapControl: TOSWMipmapControl read FMipmapControl;
    property MipmapControlEnabled: Boolean read GetMipmapControlEnabled write SetMipmapControlEnabled stored StoreMipmapControl;
    property MipmapControlBaseLevel: Integer read GetMipmapControlBaseLevel write SetMipmapControlBaseLevel stored StoreMipmapControl;
    property MipmapControlMaxLevel: Integer read GetMipmapControlMaxLevel write SetMipmapControlMaxLevel stored StoreMipmapControl;
    property MipmapControlMinLOD: Single read GetMipmapControlMinLOD write SetMipmapControlMinLOD stored StoreMipmapControl;
    property MipmapControlMaxLOD: Single read GetMipmapControlMaxLOD write SetMipmapControlMaxLOD stored StoreMipmapControl;
  end;

  TOSWTextureExItem = class(TCollectionItem) // @size $64
  public
    FTexture: TOSWTexture; // @offset $0C
    FTextureIndex: Integer; // @offset $10
    FTextureOffset: TOSWCoordinates; // @offset $14
    FTextureScale: TOSWCoordinates; // @offset $18
    FTextureMatrixIdentity: Boolean; // @offset $1C
    FTextureMatrix: TMatrix; // @offset $20
    Applied: Boolean; // @offset $60
    constructor Create(Collection: TCollection); override; // @addr $4EE328 @slot $1C
    destructor Destroy; override; // @addr $4EE3DC
    procedure Assign(Source: TPersistent); override; // @addr $4EE41C @slot $08
    function GetDisplayName: AnsiString; override; // @addr $4EE5AC @slot $0C
    procedure SetTexture(Value: TOSWTexture); // @addr $4EE604
    procedure SetTextureOffset(Value: TOSWCoordinates); // @addr $4EE620
    procedure SetTextureScale(Value: TOSWCoordinates); // @addr $4EE62C
    procedure OnNotifyChange(Sender: TObject); // @addr $4EE694
    procedure Apply(var RCI: TRenderContextInfo); // @addr $4EE480
    procedure UnApply(var RCI: TRenderContextInfo); // @addr $4EE52C
    procedure SetTextureIndex(Value: Integer); // @addr $4EE610
    procedure NotifyChange(Sender: TObject); // @addr $4EE470
    procedure NotifyTexMapChange(Sender: TObject); // @addr $4EE5F0
    function GetOwner: TPersistent; override; // @addr $4EE5EC @dmt -1
    procedure CalculateTextureMatrix; // @addr $4EE638
  published
    property Texture: TOSWTexture read FTexture write SetTexture;
    property TextureIndex: Integer read FTextureIndex write SetTextureIndex;
    property TextureOffset: TOSWCoordinates read FTextureOffset write SetTextureOffset;
    property TextureScale: TOSWCoordinates read FTextureScale write SetTextureScale;
  end;

  TOSWTextureEx = class(TCollection) // @size $1C
  private
    FMaterial: TOSWMaterial; // @offset $18
  protected
    procedure SetItems(Index: Integer; const Value: TOSWTextureExItem); // @unbound
    function GetItems(Index: Integer): TOSWTextureExItem; // @addr $4EE808
    function GetOwner: TPersistent; override; // @addr $4EE804 @dmt -1
    procedure Loaded; // @addr $4EE7D8
  public
    constructor Create(Material: TOSWMaterial); // @addr $4EE69C
    procedure NotifyChange(Sender: TObject); // @addr $4EE6E0
    procedure Apply(var RCI: TRenderContextInfo); // @addr $4EE6F8
    procedure UnApply(var RCI: TRenderContextInfo); // @addr $4EE790
    function IsTextureEnabled(TextureIndex: Integer): Boolean; // @addr $4EE81C
    function Add: TOSWTextureExItem; // @addr $4EE7CC
    property Items[Index: Integer]: TOSWTextureExItem read GetItems write SetItems; default;
  end;
  TShaderTextureEvent = procedure(Sender: TOSWShaderTexExItem; var RCI: TRenderContextInfo) of object;

  TOSWShaderTexExItem = class(TObject) // @size $30
  public
    FOwner: TOSWShaderTexEx; // @offset $04
    FLibMaterialName: AnsiString; // @offset $08
    FLibMaterial: TOSWLibMaterial; // @offset $0C
    TextureIndex: Integer; // @offset $10
    OnApply: TShaderTextureEvent; // @offset $18
    OnUnApply: TShaderTextureEvent; // @offset $20
    Tag: Integer; // @offset $28
    Applied: Boolean; // @offset $2C
    procedure SetLibName(const Value: AnsiString); // @addr $4EE87C
    function GetLibMat: TOSWLibMaterial; // @addr $4EE8A0
    procedure SetRequested(Value: Boolean); // @addr $4EE8E4
    constructor Create(Owner: TOSWShaderTexEx); virtual; // @addr $4EE908 @slot $00
    destructor Destroy; override; // @addr $4EE964
    procedure Assign(Source: TOSWShaderTexExItem); // @addr $4EE98C
    procedure Apply(var RCI: TRenderContextInfo); // @addr $4EE9D0
    procedure UnApply(var RCI: TRenderContextInfo); // @addr $4EEA3C
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $4EEA74
    procedure Loaded; // @addr $4EEB24
    procedure SetLibMat(Value: TOSWLibMaterial); // @unbound
    function GetRequested: Boolean; // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TOSWShaderTexEx = class(TObject) // @size $0C
  public
    FItems: TPersistentObjectList; // @offset $04
    FOwner: TOSWLibMaterial; // @offset $08
    constructor Create(Owner: TOSWLibMaterial); virtual; // @addr $4EEB74 @slot $00
    destructor Destroy; override; // @addr $4EEBB4
    function Get(Index: Integer): TOSWShaderTexExItem; // @addr $4EEC34
    function Add: TOSWShaderTexExItem; // @addr $4EEC40
    function Count: Integer; // @addr $4EEC64
    procedure Apply(var RCI: TRenderContextInfo); // @addr $4EEC6C
    procedure UnApply(var RCI: TRenderContextInfo); // @addr $4EECC8
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $4EED04
    procedure Clear; // @addr $4EEC28
    procedure Assign(Source: TOSWShaderTexEx); // @addr $4EEBE8
    procedure SetRequested(Value: Boolean); // @addr $4EEB40
    procedure Loaded; // @addr $4EED6C
    procedure Delete(Index: Integer); // @unbound
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
  end;

  TShininess = 0..128; // @size $01
  TOSWDepthProperties = class(TOSWUpdateAbleObject) // @size $24
  private
    FZNear: Single; // @offset $18
    FZFar: Single; // @offset $1C
    FDepthTest: Boolean; // @offset $20
    FDepthWrite: Boolean; // @offset $21
    FCompareFunc: TComparisonFunction; // @offset $22
    FDepthClamp: Boolean; // @offset $23
    procedure SetZNear(Value: Single); // @unbound
    procedure SetZFar(Value: Single); // @unbound
    procedure SetCompareFunc(Value: TComparisonFunction); // @unbound
    procedure SetDepthTest(Value: Boolean); // @unbound
    procedure SetDepthWrite(Value: Boolean); // @unbound
    procedure SetDepthClamp(Value: Boolean); // @unbound
    function StoreZNear: Boolean; // @unbound
    function StoreZFar: Boolean; // @unbound
  public
    constructor Create(AOwner: TPersistent); override; // @unbound @slot $0C
    procedure Assign(Source: TPersistent); override; // @unbound @slot $08
    procedure Apply(var RCI: TRenderContextInfo); // @unbound
  published
    property ZNear: Single read FZNear write SetZNear stored StoreZNear;
    property ZFar: Single read FZFar write SetZFar stored StoreZFar;
    property DepthCompareFunction: TComparisonFunction read FCompareFunc write SetCompareFunc default cfLEqual;
    property DepthTest: Boolean read FDepthTest write SetDepthTest default True;
    property DepthWrite: Boolean read FDepthWrite write SetDepthWrite default True;
    property DepthClamp: Boolean read FDepthClamp write SetDepthClamp default False;
  end;

  TOSWFaceProperties = class(TOSWUpdateAbleObject) // @size $2C
  public
    FAmbient: TOSWColor; // @offset $18
    FDiffuse: TOSWColor; // @offset $1C
    FSpecular: TOSWColor; // @offset $20
    FEmission: TOSWColor; // @offset $24
    FPolygonMode: TPolygonMode; // @offset $28
    FShininess: TShininess; // @offset $29
    constructor Create(AOwner: TPersistent); override; // @addr $4E9CA4 @slot $0C
    destructor Destroy; override; // @addr $4E9D34
    procedure Assign(Source: TPersistent); override; // @addr $4E9DFC @slot $08
    procedure Apply(var RCI: TRenderContextInfo; Face: Cardinal); // @addr $4E9D7C
    procedure ApplyNoLighting(var RCI: TRenderContextInfo; Face: Cardinal); // @addr $4E9DCC
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $4E9E70
    procedure SetAmbient(Value: TOSWColor); // @addr $4EA008
    procedure SetDiffuse(Value: TOSWColor); // @addr $4EA01C
    procedure SetEmission(Value: TOSWColor); // @addr $4EA030
    procedure SetSpecular(Value: TOSWColor); // @addr $4EA044
    procedure SetPolygonMode(Value: TPolygonMode); // @addr $4EA058
    procedure SetShininess(Value: TShininess); // @addr $4EA064
  published
    property Ambient: TOSWColor read FAmbient write SetAmbient;
    property Diffuse: TOSWColor read FDiffuse write SetDiffuse;
    property Emission: TOSWColor read FEmission write SetEmission;
    property Shininess: TShininess read FShininess write SetShininess default 1;
    property PolygonMode: TPolygonMode read FPolygonMode write SetPolygonMode default pmFill;
    property Specular: TOSWColor read FSpecular write SetSpecular;
  end;

  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate); // @size $01
  TFaceCulling = (fcBufferDefault, fcCull, fcNoCull); // @size $01
  TMaterialOption = (moIgnoreFog, moNoLighting); // @size $01
  TMaterialOptions = set of TMaterialOption; // @size $01

  TOSWLibTexture = class(TCollectionItem) // @size $18
  public
    Texture: TOSWTexture; // @offset $0C
    FName: AnsiString; // @offset $10
    FUserCount: Integer; // @offset $14
    constructor Create(Collection: TCollection); override; // @addr $4F24F4 @slot $1C
    destructor Destroy; override; // @addr $4F2540
    procedure SaveToStruct(Node: TOSWParserStruct); // @unbound
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $4F258C
    procedure RequestTexture; // @addr $4F2570
    procedure UnrequestTexture; // @addr $4F2574
    property Name: AnsiString read FName write FName;
  end;
  TOSWTextureLibrary = class(TOwnedCollection) // @size $20
  public
    FileName: AnsiString; // @offset $1C
    procedure SaveToFile(const Path: AnsiString); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @addr $4F26DC
    constructor Create(Owner: TComponent); // @addr $4F2608
    destructor Destroy; override; // @addr $4F2644
    function GetLibTextureByLibName(const Name: AnsiString): TOSWLibTexture; // @addr $4F266C
    function GetLibTextureByIndex(Index: Integer): TOSWLibTexture; // @addr $4F268C
    function IndexOf(const Name: AnsiString): Integer; overload; // @addr $4F26A0
    function Add: TOSWLibTexture; // @addr $4F2750
    function RequestTexture(const Name: AnsiString): TOSWLibTexture; // @unbound
    procedure UnrequestTexture(const Name: AnsiString); // @unbound
    function IndexOf(Texture: TOSWTexture): Integer; overload; // @unbound
    procedure ReloadTextures; // @unbound
  end;

  TOSWMaterial = class(TOSWUpdateAbleObject) // @size $4C
  private
    FFrontProperties: TOSWFaceProperties; // @offset $18
    FBackProperties: TOSWFaceProperties; // @offset $1C
    FBlendingMode: TBlendingMode; // @offset $20
    FTextureLibrary: TOSWTextureLibrary; // @offset $24
    FLibTextureName: AnsiString; // @offset $28
    FLibTexture: TOSWLibTexture; // @offset $2C
    FTexture: TOSWTexture; // @offset $30
    FTextureEx: TOSWTextureEx; // @offset $34
    FMaterialLibrary: TOSWMaterialLibrary; // @offset $38
    FLibMaterialName: AnsiString; // @offset $3C
    FMaterialOptions: TMaterialOptions; // @offset $40
    FFaceCulling: TFaceCulling; // @offset $41
    CurrentLibMaterial: TOSWLibMaterial; // @offset $44
    FRegUserEnabled: Boolean; // @offset $48
    FNotifyTexEnabled: Boolean; // @offset $49
  public
    function GetBackProperties: TOSWFaceProperties; // @addr $4EF108
    procedure SetBackProperties(Value: TOSWFaceProperties); // @addr $4EF0F0
    procedure SetFrontProperties(Value: TOSWFaceProperties); // @addr $4EF128
    procedure SetBlendingMode(const Value: TBlendingMode); // @addr $4EF134
    procedure SetMaterialOptions(const Value: TMaterialOptions); // @addr $4EF140
    function GetTexture: TOSWTexture; // @addr $4EF158
    procedure SetTexture(Value: TOSWTexture); // @addr $4EF184
    function GetTextureLibrary: TOSWTextureLibrary; // @addr $4EF1DC
    procedure SetTextureLibrary(Value: TOSWTextureLibrary); // @addr $4EF1B0
    procedure SetLibTextureName(const Value: AnsiString); // @addr $4EF1F0
    procedure SetLibTexture(Value: TOSWLibTexture); // @addr $4EF24C
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $4EF2AC
    procedure SetLibMaterialName(const Name: AnsiString); // @addr $4EF2C0
    procedure SetCurrentLibMaterial(Value: TOSWLibMaterial); // @addr $4EF32C
    procedure SetFaceCulling(const Value: TFaceCulling); // @addr $4EF2A0
    function GetTextureEx: TOSWTextureEx; // @addr $4EF398
    procedure SetTextureEx(Value: TOSWTextureEx); // @addr $4EF3B8
    function StoreTextureEx: Boolean; // @addr $4EF3DC
    procedure NotifyLibMaterialDestruction; // @addr $4EF3FC
    function StoreMaterialProps: Boolean; // @addr $4EF42C
    constructor Create(AOwner: TPersistent); override; // @addr $4EED98 @slot $0C
    destructor Destroy; override; // @addr $4EEE28
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $4EEE8C
    procedure PrepareBuildList; // @addr $4EF438
    procedure ApplyFaceProperties(var RCI: TRenderContextInfo); // @addr $4EF468
    procedure ApplyNoTexture(var RCI: TRenderContextInfo); // @addr $4EF554
    function UnApplyNoTexture(var RCI: TRenderContextInfo): Boolean; // @addr $4EF7A0
    procedure Apply(var RCI: TRenderContextInfo); // @addr $4EF810
    function UnApply(var RCI: TRenderContextInfo): Boolean; // @addr $4EFAFC
    procedure Assign(Source: TPersistent); override; // @addr $4EFBB8 @slot $08
    procedure NotifyChange(Sender: TObject); override; // @addr $4EFC90 @slot $10
    procedure NotifyTexMapChange(Sender: TObject); // @addr $4EFCD4
    procedure DestroyHandles; // @addr $4EFD18
    procedure Loaded; // @addr $4EF41C
    function Blended: Boolean; // @addr $4EFD28
    function HasSecondaryTexture: Boolean; // @unbound
    function MaterialIsLinkedToLib: Boolean; // @unbound
    function GetActualPrimaryTexture: TOSWTexture; // @addr $4EFD50
    function GetActPrimTexWidthScaled: Integer; // @addr $4EFD68
    function GetActPrimTexHeightScaled: Integer; // @addr $4EFDA4
  published
    property BackProperties: TOSWFaceProperties read GetBackProperties write SetBackProperties stored StoreMaterialProps;
    property FrontProperties: TOSWFaceProperties read FFrontProperties write SetFrontProperties stored StoreMaterialProps;
    property BlendingMode: TBlendingMode read FBlendingMode write SetBlendingMode stored StoreMaterialProps default bmOpaque;
    property MaterialOptions: TMaterialOptions read FMaterialOptions write SetMaterialOptions default [];
    property Texture: TOSWTexture read GetTexture write SetTexture stored StoreMaterialProps;
    property FaceCulling: TFaceCulling read FFaceCulling write SetFaceCulling default fcBufferDefault;
    property TextureLibrary: TOSWTextureLibrary read GetTextureLibrary write SetTextureLibrary;
    property LibTextureName: AnsiString read FLibTextureName write SetLibTextureName;
    property LibTexture: TOSWLibTexture read FLibTexture write SetLibTexture;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property LibMaterialName: AnsiString read FLibMaterialName write SetLibMaterialName;
    property LibMaterial: TOSWLibMaterial read CurrentLibMaterial write SetCurrentLibMaterial;
    property TextureEx: TOSWTextureEx read GetTextureEx write SetTextureEx stored StoreTextureEx;
    property RegUserEnabled: Boolean read FRegUserEnabled write FRegUserEnabled;
    property NotifyTexEnabled: Boolean read FNotifyTexEnabled write FNotifyTexEnabled;
  end;

  TOSWLibMaterial = class(TCollectionItem) // @size $84
  public
    procedure ApplyCustTexMatrix(var RCI: TRenderContextInfo; const TextureMatrix: TMatrix); // @addr $4F0304
    function UnApplyCustTexMatrix(var RCI: TRenderContextInfo): Boolean; // @addr $4F047C
    procedure Apply(var RCI: TRenderContextInfo); // @addr $4F00DC
    procedure ApplyNoTexture(var RCI: TRenderContextInfo); // @addr $4F00C0
    function UnApplyNoTexture(var RCI: TRenderContextInfo): Boolean; // @addr $4F00CC
    function UnApply(var RCI: TRenderContextInfo): Boolean; // @addr $4F025C
  public
    FUsers: TList; // @offset $0C
    FName: AnsiString; // @offset $10
    FNameHash: Integer; // @offset $14
    FMaterial: TOSWMaterial; // @offset $18
    FTextureOffset: TOSWCoordinates; // @offset $1C
    FTextureScale: TOSWCoordinates; // @offset $20
    FTextureMatrixIdentity: Boolean; // @offset $24
    FTextureMatrix: TMatrix; // @offset $28
    FTexture2Name: AnsiString; // @offset $68
    FShader: TOSWShader; // @offset $6C
    FNotifyingUsers: Boolean; // @offset $70
    FSecondMaterial: TOSWLibMaterial; // @offset $74
    FTag: Integer; // @offset $78
    FRequested: Boolean; // @offset $7C
    FShaderTextures: TOSWShaderTexEx; // @offset $80
    constructor Create(Collection: TCollection); override; // @addr $4EFDE0 @slot $1C
    destructor Destroy; override; // @addr $4EFF24
    procedure Assign(Source: TPersistent); override; // @addr $4EFFE8 @slot $08
    procedure Loaded; // @addr $4F074C
    class function ComputeNameHashKey(const Name: AnsiString): Integer; // @addr $4F076C
    function GetDisplayName: AnsiString; override; // @addr $4F0738 @slot $0C
    procedure SetShader(Value: TOSWShader); // @addr $4F08C4
    function GetLibMaterial2: TOSWLibMaterial; // @addr $4F090C
    procedure SetLibMaterial2(Value: TOSWLibMaterial); // @addr $4F0954
    procedure CalculateTextureMatrix; // @addr $4F09A8
    procedure OnNotifyChange(Sender: TObject); // @addr $4F0A34
    procedure DoOnTextureNeeded(Sender: TObject; var FileName: AnsiString); // @addr $4F0A3C
    procedure SetTextureOffset(Value: TOSWCoordinates); // @addr $4F0850
    procedure SetTextureScale(Value: TOSWCoordinates); // @addr $4F086C
    procedure SetMaterial(const Value: TOSWMaterial); // @addr $4F0840
    procedure PrepareBuildList; // @addr $4F00B0
    procedure SetName(const Name: AnsiString); // @addr $4F0798
    procedure SetTexture2Name(const Name: AnsiString); // @addr $4F0888
    procedure RegisterUser(User: TOSWUpdateAbleObject); overload; // @addr $4F051C @identity RegisterMaterialUser
    procedure RegisterUser(User: TOSWUpdateAbleComponent); overload; // @unbound
    procedure UnregisterUser(User: TOSWUpdateAbleObject); overload; // @addr $4F0528 @identity UnregisterMaterialUser
    procedure UnregisterUser(User: TOSWUpdateAbleComponent); overload; // @unbound
    procedure RegisterUser(User: TOSWLibMaterial); overload; // @addr $4F0534
    procedure UnregisterUser(User: TOSWLibMaterial); overload; // @addr $4F0540
    procedure NotifyUsers; // @addr $4F054C
    procedure NotifyUsersOfTexMapChange; // @addr $4F0620
    procedure DestroyHandles; // @addr $4F0A0C
    procedure SetRequested(Value: Boolean); // @addr $4F08F8
  published
    property Name: AnsiString read FName write SetName;
    property Material: TOSWMaterial read FMaterial write SetMaterial;
    property Tag: Integer read FTag write FTag;
    property TextureOffset: TOSWCoordinates read FTextureOffset write SetTextureOffset;
    property TextureScale: TOSWCoordinates read FTextureScale write SetTextureScale;
    property Texture2Name: AnsiString read FTexture2Name write SetTexture2Name;
    property LibMaterial2: TOSWLibMaterial read GetLibMaterial2 write SetLibMaterial2;
    property ShaderTexEx: TOSWShaderTexEx read FShaderTextures;
    property Shader: TOSWShader read FShader write SetShader;
    property Requested: Boolean read FRequested write SetRequested;
  end;
  TOSWLibMaterials = class(TOwnedCollection) // @size $1C
  public
    procedure DeleteUnusedMaterials; // @unbound
    procedure SetNamesToTStrings(aStrings : TStrings); // @unbound
    function FindItemID(ID: Integer): TOSWLibMaterial; // @unbound
    function Owner : TPersistent; // @unbound
    constructor Create(Owner: TComponent); // @addr $4F0B74
    procedure Loaded; // @addr $4F0BB0
    procedure PrepareBuildList; // @addr $4F0DC8
    function MakeUniqueName(const Base: AnsiString): AnsiString; // @addr $4F0C3C
    procedure GetLibIndMaterialByName(const Name: AnsiString; var Index: Integer; var Entry: TOSWLibMaterial); // @addr $4F0CBC
    function Add: TOSWLibMaterial; // @addr $4F0C24
    procedure SetItems(Index: Integer; Value: TOSWLibMaterial); // @addr $4F0BDC
    function GetItems(Index: Integer): TOSWLibMaterial; // @addr $4F0BE4
    function GetLibMaterialByName(const Name: AnsiString): TOSWLibMaterial; // @addr $4F0D48
    function GetIndexMaterialByName(const Name: AnsiString): Integer; // @addr $4F0DB4
    procedure DestroyHandles; // @addr $4F0BF8
  end;
  TOSWMaterialLibrary = class(TOSWCadenceAbleComponent) // @size $54
  public
    function UnApplyMaterial(var rci : TRenderContextInfo) : Boolean; // @unbound
    function ApplyMaterial(const materialName : AnsiString; var rci : TRenderContextInfo) : Boolean; // @unbound
    procedure AddMaterialsFromStream(aStream : TStream); // @unbound
    procedure AddMaterialsFromFile(const fileName : AnsiString); // @unbound
    procedure SaveToFile(const fileName : AnsiString); // @unbound
    constructor Create(AOwner: TComponent); override; // @addr $4F0DF4 @slot $2C
    destructor Destroy; override; // @addr $4F0E3C
  public
    FDoNotClearMaterialsOnLoad: Boolean; // @offset $30
    FMaterials: TOSWLibMaterials; // @offset $34
    FTexturePaths: AnsiString; // @offset $38
    FOnTextureNeeded: TTextureNeededEvent; // @offset $40
    FTexturePathList: TStringList; // @offset $48
    FLastAppliedMaterial: TOSWLibMaterial; // @offset $4C
    procedure SetTexturePaths(const Value: AnsiString); // @addr $4F0FAC
    procedure Loaded; override; // @addr $4F0E88 @slot $0C
    procedure SetMaterials(Value: TOSWLibMaterials); // @addr $4F0ED4
    function StoreMaterials: Boolean; // @addr $4F0EE4
    procedure WriteToFiler(Writer: TVirtualWriter); // @addr $4F1044
    procedure ReadFromFiler(Reader: TVirtualReader); // @addr $4F14E8
    procedure SaveToStream(Stream: TStream); virtual; // @addr $4F1970 @slot $34
    procedure LoadFromStream(Stream: TStream); virtual; // @addr $4F19C4 @slot $38
    function AddTextureMaterial(const Name: AnsiString; Graphic: TGraphic): TOSWLibMaterial; overload; // @addr $4F205C @identity AddBitmapMaterial
    procedure LoadFromTextFile(const Path: AnsiString); // @addr $4F1A78
    procedure SaveToTextFile(const Path: AnsiString); // @unbound
    procedure LoadFromFile(const Path: AnsiString); // @unbound
    function AddTextureMaterial(const Name, FileName: AnsiString; Persistent: Boolean): TOSWLibMaterial; overload; // @addr $4F1EF4
    procedure ReloadTextures; // @addr $4F1A18
    function LibMaterialByName(const Name: AnsiString): TOSWLibMaterial; // @addr $4F20B4
  public
    FTextureLibrary: TOSWTextureLibrary; // @offset $50
    procedure DestroyHandles; // @addr $4F0E78
    procedure SetTextureLibrary(Value: TOSWTextureLibrary); // @addr $4F0E9C
  published
    property Materials: TOSWLibMaterials read FMaterials write SetMaterials stored StoreMaterials;
    property TexturePaths: AnsiString read FTexturePaths write SetTexturePaths;
    property OnTextureNeeded: TTextureNeededEvent read FOnTextureNeeded write FOnTextureNeeded;
    property TextureLibrary: TOSWTextureLibrary read FTextureLibrary write SetTextureLibrary;
  end;

  ETexture = class(Exception) // @size $0C
  end;

  PColorEntry = ^TColorEntry;
  TColorEntry = record // @size $30
    Name: String[31]; // @offset $00
    Color: TVector; // @offset $20
  end;

  TOSWColorManager = class(TList) // @size $10
  public
    destructor Destroy; override; // @unbound
    procedure AddColor(const AName: AnsiString; const AColor: TVector); // @unbound
    procedure EnumColors(Proc: TGetStrProc); // @unbound
    function FindColor(const AName: AnsiString): TVector; // @unbound
    function GetColor(const AName: AnsiString): TVector; // @unbound
    function GetColorName(const AColor: TVector): AnsiString; // @unbound
    procedure RegisterDefaultColors; // @unbound
    procedure RemoveColor(const AName: AnsiString); // @unbound
  end;


var
  clrScrollBar: TVector = (0, 0, 0, 1); // @addr $8F572C @indirect $8FCAE8
  clrBackground: TVector = (0, 0, 0, 1); // @addr $8F573C @indirect $8FC680
  clrActiveCaption: TVector = (0, 0, 0, 1); // @addr $8F574C @indirect $8FBA48
  clrInactiveCaption: TVector = (0, 0, 0, 1); // @addr $8F575C @indirect $8FC6D0
  clrMenu: TVector = (0, 0, 0, 1); // @addr $8F576C @indirect $8FBE40
  clrWindow: TVector = (0, 0, 0, 1); // @addr $8F577C @indirect $8FBB10
  clrWindowFrame: TVector = (0, 0, 0, 1); // @addr $8F578C @indirect $8FC47C
  clrMenuText: TVector = (0, 0, 0, 1); // @addr $8F579C @indirect $8FCA64
  clrWindowText: TVector = (0, 0, 0, 1); // @addr $8F57AC @indirect $8FC720
  clrCaptionText: TVector = (0, 0, 0, 1); // @addr $8F57BC @indirect $8FC338
  clrActiveBorder: TVector = (0, 0, 0, 1); // @addr $8F57CC @indirect $8FCB78
  clrInactiveBorder: TVector = (0, 0, 0, 1); // @addr $8F57DC @indirect $8FC370
  clrAppWorkspace: TVector = (0, 0, 0, 1); // @addr $8F57EC @indirect $8FBB1C
  clrHighlight: TVector = (0, 0, 0, 1); // @addr $8F57FC @indirect $8FC36C
  clrHighlightText: TVector = (0, 0, 0, 1); // @addr $8F580C @indirect $8FBBAC
  clrBtnFace: TVector = (0, 0, 0, 1); // @addr $8F581C @indirect $8FC668
  clrBtnShadow: TVector = (0, 0, 0, 1); // @addr $8F582C @indirect $8FC5A4
  clrGrayText: TVector = (0, 0, 0, 1); // @addr $8F583C @indirect $8FC488
  clrBtnText: TVector = (0, 0, 0, 1); // @addr $8F584C @indirect $8FC96C
  clrInactiveCaptionText: TVector = (0, 0, 0, 1); // @addr $8F585C @indirect $8FBE50
  clrBtnHighlight: TVector = (0, 0, 0, 1); // @addr $8F586C @indirect $8FBFB8
  clr3DDkShadow: TVector = (0, 0, 0, 1); // @addr $8F587C @indirect $8FC67C
  clr3DLight: TVector = (0, 0, 0, 1); // @addr $8F588C @indirect $8FC0A8
  clrInfoText: TVector = (0, 0, 0, 1); // @addr $8F589C @indirect $8FC290
  clrInfoBk: TVector = (0, 0, 0, 1); // @addr $8F58AC @indirect $8FC65C

const
  clrGray05: TVector = (0.05, 0.05, 0.05, 1);
  clrGray10: TVector = (0.1, 0.1, 0.1, 1);
  clrGray15: TVector = (0.15, 0.15, 0.15, 1);
  clrGray25: TVector = (0.25, 0.25, 0.25, 1);
  clrGray35: TVector = (0.35, 0.35, 0.35, 1);
  clrGray40: TVector = (0.4, 0.4, 0.4, 1);
  clrGray45: TVector = (0.45, 0.45, 0.45, 1);
  clrGray50: TVector = (0.5, 0.5, 0.5, 1);
  clrGray55: TVector = (0.55, 0.55, 0.55, 1);
  clrGray60: TVector = (0.6, 0.6, 0.6, 1);
  clrGray65: TVector = (0.65, 0.65, 0.65, 1);
  clrGray70: TVector = (0.7, 0.7, 0.7, 1);
  clrGray75: TVector = (0.75, 0.75, 0.75, 1);
  clrGray85: TVector = (0.85, 0.85, 0.85, 1);
  clrGray90: TVector = (0.9, 0.9, 0.9, 1);
  clrGray95: TVector = (0.95, 0.95, 0.95, 1);
  clrGray: TVector = (0.752941, 0.752941, 0.752941, 1);
  clrLightGray: TVector = (0.658824, 0.658824, 0.658824, 1);
  clrAquamarine: TVector = (0.439216, 0.858824, 0.576471, 1);
  clrBakersChoc: TVector = (0.36, 0.2, 0.09, 1);
  clrBlueViolet: TVector = (0.62352, 0.372549, 0.623529, 1);
  clrBrass: TVector = (0.71, 0.65, 0.26, 1);
  clrBrightGold: TVector = (0.85, 0.85, 0.1, 1);
  clrBronze: TVector = (0.55, 0.47, 0.14, 1);
  clrBronze2: TVector = (0.65, 0.49, 0.24, 1);
  clrBrown: TVector = (0.647059, 0.164706, 0.164706, 1);
  clrCadetBlue: TVector = (0.372549, 0.623529, 0.623529, 1);
  clrCoolCopper: TVector = (0.85, 0.53, 0.1, 1);
  clrCopper: TVector = (0.72, 0.45, 0.2, 1);
  clrCoral: TVector = (1, 0.498039, 0, 1);
  clrCornflowerBlue: TVector = (0.258824, 0.258824, 0.435294, 1);
  clrDarkBrown: TVector = (0.36, 0.25, 0.2, 1);
  clrDarkGreen: TVector = (0.184314, 0.309804, 0.184314, 1);
  clrDarkOliveGreen: TVector = (0.309804, 0.309804, 0.184314, 1);
  clrDarkOrchid: TVector = (0.6, 0.196078, 0.8, 1);
  clrDarkPurple: TVector = (0.53, 0.12, 0.47, 1);
  clrDarkSlateGray: TVector = (0.184314, 0.309804, 0.309804, 1);
  clrDarkSlateGrey: TVector = (0.184314, 0.309804, 0.309804, 1);
  clrDarkTan: TVector = (0.59, 0.41, 0.31, 1);
  clrDarkTurquoise: TVector = (0.439216, 0.576471, 0.858824, 1);
  clrDarkWood: TVector = (0.52, 0.37, 0.26, 1);
  clrDkGreenCopper: TVector = (0.29, 0.46, 0.43, 1);
  clrDustyRose: TVector = (0.52, 0.39, 0.39, 1);
  clrFeldspar: TVector = (0.82, 0.57, 0.46, 1);
  clrFirebrick: TVector = (0.556863, 0.137255, 0.137255, 1);
  clrFlesh: TVector = (0.96, 0.8, 0.69, 1);
  clrForestGreen: TVector = (0.137255, 0.556863, 0.137255, 1);
  clrGold: TVector = (0.8, 0.498039, 0.196078, 1);
  clrGoldenrod: TVector = (0.858824, 0.858824, 0.439216, 1);
  clrGreenCopper: TVector = (0.32, 0.49, 0.46, 1);
  clrGreenYellow: TVector = (0.576471, 0.858824, 0.439216, 1);
  clrHuntersGreen: TVector = (0.13, 0.37, 0.31, 1);
  clrIndian: TVector = (0.309804, 0.184314, 0.184314, 1);
  clrKhaki: TVector = (0.623529, 0.623529, 0.372549, 1);
  clrLightBlue: TVector = (0.74902, 0.847059, 0.847059, 1);
  clrLightPurple: TVector = (0.87, 0.58, 0.98, 1);
  clrLightSteelBlue: TVector = (0.560784, 0.560784, 0.737255, 1);
  clrLightWood: TVector = (0.91, 0.76, 0.65, 1);
  clrLimeGreen: TVector = (0.196078, 0.8, 0.196078, 1);
  clrMandarinOrange: TVector = (0.89, 0.47, 0.2, 1);
  clrMaroon: TVector = (0.556863, 0.137255, 0.419608, 1);
  clrMediumAquamarine: TVector = (0.196078, 0.8, 0.6, 1);
  clrMediumBlue: TVector = (0.196078, 0.196078, 0.8, 1);
  clrMediumForestGreen: TVector = (0.419608, 0.556863, 0.137255, 1);
  clrMediumGoldenrod: TVector = (0.917647, 0.917647, 0.678431, 1);
  clrMediumOrchid: TVector = (0.576471, 0.439216, 0.858824, 1);
  clrMediumPurple: TVector = (0.73, 0.16, 0.96, 1);
  clrMediumSeaGreen: TVector = (0.258824, 0.435294, 0.258824, 1);
  clrMediumSlateBlue: TVector = (0.498039, 0, 1, 1);
  clrMediumSpringGreen: TVector = (0.498039, 1, 0, 1);
  clrMediumTurquoise: TVector = (0.439216, 0.858824, 0.858824, 1);
  clrMediumViolet: TVector = (0.858824, 0.439216, 0.576471, 1);
  clrMediumWood: TVector = (0.65, 0.5, 0.39, 1);
  clrMidnightBlue: TVector = (0.184314, 0.184314, 0.309804, 1);
  clrNavy: TVector = (0.137255, 0.137255, 0.556863, 1);
  clrNavyBlue: TVector = (0.137255, 0.137255, 0.556863, 1);
  clrNeonBlue: TVector = (0.3, 0.3, 1, 1);
  clrNeonPink: TVector = (1, 0.43, 0.78, 1);
  clrNewMidnightBlue: TVector = (0, 0, 0.61, 1);
  clrNewTan: TVector = (0.92, 0.78, 0.62, 1);
  clrOldGold: TVector = (0.81, 0.71, 0.23, 1);
  clrOrangeRed: TVector = (1, 0.25, 0, 1);
  clrOrchid: TVector = (0.858824, 0.439216, 0.858824, 1);
  clrPaleGreen: TVector = (0.560784, 0.737255, 0.560784, 1);
  clrPink: TVector = (0.737255, 0.560784, 0.560784, 1);
  clrPlum: TVector = (0.917647, 0.678431, 0.917647, 1);
  clrQuartz: TVector = (0.85, 0.85, 0.95, 1);
  clrRichBlue: TVector = (0.35, 0.35, 0.67, 1);
  clrSalmon: TVector = (0.435294, 0.258824, 0.258824, 1);
  clrScarlet: TVector = (0.55, 0.09, 0.09, 1);
  clrSeaGreen: TVector = (0.137255, 0.556863, 0.419608, 1);
  clrSemiSweetChoc: TVector = (0.42, 0.26, 0.15, 1);
  clrSienna: TVector = (0.556863, 0.419608, 0.137255, 1);
  clrSilver: TVector = (0.9, 0.91, 0.98, 1);
  clrSkyBlue: TVector = (0.196078, 0.6, 0.8, 1);
  clrSlateBlue: TVector = (0, 0.498039, 1, 1);
  clrSpicyPink: TVector = (1, 0.11, 0.68, 1);
  clrSpringGreen: TVector = (0, 1, 0.498039, 1);
  clrSteelBlue: TVector = (0.137255, 0.419608, 0.556863, 1);
  clrSummerSky: TVector = (0.22, 0.69, 0.87, 1);
  clrTan: TVector = (0.858824, 0.576471, 0.439216, 1);
  clrThistle: TVector = (0.847059, 0.74902, 0.847059, 1);
  clrTurquoise: TVector = (0.678431, 0.917647, 0.917647, 1);
  clrViolet: TVector = (0.309804, 0.184314, 0.309804, 1);
  clrVioletRed: TVector = (0.8, 0.196078, 0.6, 1);
  clrVeryDarkBrown: TVector = (0.35, 0.16, 0.14, 1);
  clrVeryLightPurple: TVector = (0.94, 0.81, 0.99, 1);
  clrWheat: TVector = (0.847059, 0.847059, 0.74902, 1);
  clrYellowGreen: TVector = (0.6, 0.8, 0.196078, 1);
  clrOlive: TVector = (0.5, 0.5, 1, 1);
  clrPurple: TVector = (1, 0, 1, 1);
  clrTeal: TVector = (0, 0.5, 0.5, 1);
  clrFuchsia: TVector = (1, 0, 1, 1);
  clrAqua: TVector = (0, 1, 1, 1);
  clrTransparent: TVector = (0, 0, 0, 0); // @addr $8F58BC @indirect $8FCC94
  clrBlack: TVector = (0, 0, 0, 1); // @addr $8F58CC @indirect $8FC9DC
  clrGray20: TVector = (0.2, 0.2, 0.2, 1); // @addr $8F58DC @indirect $8FCAC0
  clrGray30: TVector4f = (0.3, 0.3, 0.3, 1); // @addr $8F58EC @indirect $8FC3CC
  clrGray80: TVector = (0.8, 0.8, 0.8, 1); // @addr $8F58FC @indirect $8FBD2C
  clrWhite: TVector = (1, 1, 1, 1); // @addr $8F590C @indirect $8FCE14
  clrDimGray: TVector = (0.329412, 0.329412, 0.329412, 1); // @addr $8F591C @indirect $8FCB88
  clrDarkSlateBlue: TVector = (0.419608, 0.137255, 0.55686301, 1); // @addr $8F592C @indirect $8FC1A4
  clrOrange: TVector = (1, 0.5, 0, 1); // @addr $8F593C @indirect $8FC970
  clrGreen: TVector4f = (0, 0.5, 0, 1); // @addr $8F594C @indirect $8FC5D0
  clrRed: TVector = (1, 0, 0, 1); // @addr $8F595C @indirect $8FC7BC
  clrLime: TVector = (0, 1, 0, 1); // @addr $8F596C @indirect $8FCD30
  clrYellow: TVector = (1, 1, 0, 1); // @addr $8F597C @indirect $8FC5B0
  clrBlue: TVector = (0, 0, 1, 1); // @addr $8F598C @indirect $8FBAAC
  cTOSWTextureCompression: array[0..4] of AnsiString = ('tcDefault', 'tcNone', 'tcStandard', 'tcHighQuality', 'tcHighSpeed'); // @addr $8F599C @indirect $8FC8A8
  cTOSWTextureFilteringQuality: array[0..5] of AnsiString = ('tfNone', 'tfIsotropic', 'tfAnisotropic', 'tfAnisotropic4x', 'tfAnisotropic8x', 'tfAnisotropic16x'); // @addr $8F59B0 @indirect $8FC2A4
  cTOSWTextureImageAlpha: array[0..8] of AnsiString = ('tiaDefault', 'tiaAlphaFromIntensity', 'tiaSuperBlackTransparent', 'tiaLuminance', 'tiaLuminanceSqrt', 'tiaOpaque', 'tiaTopLeftPointColorTransparent', 'tiaInverseLuminance', 'tiaInverseLuminanceSqrt'); // @addr $8F59C8
  cTOSWTextureMappingMode: array[0..8] of AnsiString = ('tmmUser', 'tmmObjectLinear', 'tmmEyeLinear', 'tmmSphere', 'tmmCubeMapReflection', 'tmmCubeMapNormal', 'tmmCubeMapLight0', 'tmmEyePlane', 'tmmCubeMapCamera'); // @addr $8F59EC
  cTOSWTextureFormat: array[0..14] of AnsiString = ('tfDefault', 'tfRGB', 'tfRGBA', 'tfRGB16', 'tfRGBA16', 'tfAlpha', 'tfLuminance', 'tfLuminanceAlpha', 'tfIntensity', 'tfDepth', 'tfDepth16', 'tfDepth24', 'tfNormalMap', 'tfRGBAFloat16', 'tfRGBAFloat32'); // @addr $8F5A10
  cTOSWTextureMode: array[0..3] of AnsiString = ('tmDecal', 'tmModulate', 'tmBlend', 'tmReplace'); // @addr $8F5A4C
  cTOSWTextureWrap: array[0..3] of AnsiString = ('twBoth', 'twNone', 'twVertical', 'twHorizontal'); // @addr $8F5A5C
  cTPolygonMode: array[0..2] of AnsiString = ('pmFill', 'pmLines', 'pmPoints'); // @addr $8F5A6C
  cTBlendingMode: array[0..5] of AnsiString = ('bmOpaque', 'bmTransparency', 'bmAdditive', 'bmAlphaTest50', 'bmAlphaTest100', 'bmModulate'); // @addr $8F5A78 @indirect $8FC658
  cTFaceCulling: array[0..2] of AnsiString = ('fcBufferDefault', 'fcCull', 'fcNoCull'); // @addr $8F5A90 @indirect $8FC26C
  cTMaterialOption: array[0..1] of AnsiString = ('moIgnoreFog', 'moNoLighting'); // @addr $8F5A9C

var
  vDefaultTextureFormat: Byte = 2; // @addr $8F5AA4 @indirect $8FBB60
  vDefaultTextureCompression: Byte = 1; // @addr $8F5AA8 @indirect $8FC7F4
  vDefaultFilteringQuality: TOSWTextureFilteringQuality = tfNone; // @addr $8F5AAC @indirect $8FC60C


procedure RegisterOSWTextureImageEditor(ImageClass: TOSWTextureImageClass; EditorClass: TOSWTextureImageEditorClass); overload; // @addr $4E97E4 @identity RegisterTextureImageEditor
procedure UnregisterOSWTextureImageEditor(EditorClass: TOSWTextureImageEditorClass); overload; // @addr $4E9830 @identity UnregisterTextureImageEditor
procedure RegisterOSWTextureImageClass(ImageClass: TOSWTextureImageClass); overload; // @addr $4E9868 @identity RegisterTextureImageClass
function FindOSWTextureImageClass(const Name: AnsiString): TOSWTextureImageClass; overload; // @addr $4E9894 @identity FindTextureImageClass

function ColorManager: TOSWColorManager; // @unbound
procedure RegisterColor(const AName: AnsiString; const AColor: TVector); // @unbound
procedure UnregisterColor(const AName: AnsiString); // @unbound
function ConvertColorVector(const Color: TVector): TColor; overload; // @unbound
function ConvertColorVector(const Color: TVector; Intensity: Single): TColor; overload; // @unbound
function ConvertRGBColor(const Color: array of Byte): TVector; // @unbound
function ConvertWinColor(Color: TColor; Alpha: Single): TVector; // @addr $4F20C4 @ida "void __userpurge $name(int Color@<eax>, TVector *Result@<edx>, float Alpha@<^0>);"

function IncludeTrailingBackslash(const Path: AnsiString): AnsiString; // @addr $4E993C
function FindOSWTextureImageClassByFriendlyName(const friendlyName : AnsiString) : TOSWTextureImageClass; // @unbound

procedure SetOSWTextureImageClassesToStrings(aStrings : TStrings); // @unbound

function GetOSWTextureImageClassesAsStrings : TStrings; // @unbound

function EditOSWTextureImage(aTexImage : TOSWTextureImage) : Boolean; // @unbound

implementation
// @unit-initialization $4F2914
// @unit-finalization $4F27C8

uses OSWScene, OSWOpenGL, OSWXOpenGL, OSWGraphicsFormats, OSWUtils, OSWCrossPlatform, OSWStrings, OSWApplicationFileIO, OSWTextureImageEditors;

const
  TextureEnvironmentModes: array[0..3] of Integer = ($2101, $2100, $0BE2, $1E01); // @addr $8F5AB0

var
  TextureImageClasses: TList; // @addr $902EBC
  vColorManager: TOSWColorManager; // @addr $902EC0
  TextureImageEditorImages: TList; // @addr $902EC4
  TextureImageEditors: TList; // @addr $902EC8

// Image and material helpers adapted from the pre-split GLScene GLTexture unit.
function EditOSWTextureImage(aTexImage : TOSWTextureImage) : Boolean;
var
   i : Integer;
   editor : TOSWTextureImageEditorClass;
begin
   if Assigned(TextureImageEditorImages) then begin
      i:=TextureImageEditorImages.IndexOf(Pointer(aTexImage.ClassType));
      if i>=0 then begin
         editor:=TOSWTextureImageEditorClass(TextureImageEditors[i]);
         Result:=editor.Edit(aTexImage);
         Exit;
      end;
   end;
   OSWCrossPlatform.InformationDlg(aTexImage.ClassName+': editing not supported.');
   Result:=False;
end;

// Color registration and color parsing follow the pre-split GLScene GLTexture unit.
{ @routine $4E97E4 RegisterTextureImageEditor }
procedure RegisterOSWTextureImageEditor(ImageClass: TOSWTextureImageClass; EditorClass: TOSWTextureImageEditorClass); // @identity RegisterTextureImageEditor
begin
  if TextureImageEditorImages = nil then
  begin
    TextureImageEditorImages := TList.Create;
    TextureImageEditors := TList.Create;
  end;
  TextureImageEditorImages.Add(ImageClass);
  TextureImageEditors.Add(EditorClass);
end;
{ @end $4E97E4 }

{ @routine $4E9830 UnregisterTextureImageEditor }
procedure UnregisterOSWTextureImageEditor(EditorClass: TOSWTextureImageEditorClass); // @identity UnregisterTextureImageEditor
var
  Index: Integer;
begin
  if TextureImageEditorImages <> nil then
  begin
    Index := TextureImageEditors.IndexOf(EditorClass);
    if Index >= 0 then
    begin
      TextureImageEditorImages.Delete(Index);
      TextureImageEditors.Delete(Index);
    end;
  end;
end;
{ @end $4E9830 }

function ColorManager : TOSWColorManager;
begin
	if not Assigned(vColorManager) then begin
		vColorManager:=TOSWColorManager.Create;
		vColorManager.RegisterDefaultColors;
	end;
	Result:=vColorManager;
end;

{ @routine $4E9868 RegisterTextureImageClass }
procedure RegisterOSWTextureImageClass(ImageClass: TOSWTextureImageClass); // @identity RegisterTextureImageClass
begin
  if not Assigned(TextureImageClasses) then TextureImageClasses := TList.Create;
  TextureImageClasses.Add(ImageClass);
end;
{ @end $4E9868 }

{ @routine $4E9894 FindTextureImageClass }
function FindOSWTextureImageClass(const Name: AnsiString): TOSWTextureImageClass; // @identity FindTextureImageClass
var
  Index: Integer;
  ImageClass: TOSWTextureImageClass;
begin
  Result := nil;
  if Assigned(TextureImageClasses) then
    for Index := 0 to TextureImageClasses.Count - 1 do
    begin
      ImageClass := TOSWTextureImageClass(TextureImageClasses[Index]);
      if AnsiString(ImageClass.ClassName) = Name then
      begin
        Result := ImageClass;
        Break;
      end;
    end;
end;
{ @end $4E9894 }

function FindOSWTextureImageClassByFriendlyName(const friendlyName : AnsiString) : TOSWTextureImageClass;
var
	i : Integer;
	tic : TOSWTextureImageClass;
begin
	Result:=nil;
	if Assigned(TextureImageClasses) then
		for i:=0 to TextureImageClasses.Count-1 do begin
			tic:=TOSWTextureImageClass(TextureImageClasses[i]);
			if tic.FriendlyName=friendlyName then begin
				Result:=tic;
				Break;
			end;
		end;
end;

procedure SetOSWTextureImageClassesToStrings(aStrings : TStrings);
var
	i : Integer;
	tic : TOSWTextureImageClass;
begin
	with aStrings do begin
		BeginUpdate;
		Clear;
		if Assigned(TextureImageClasses) then
			for i:=0 to TextureImageClasses.Count-1 do begin
				tic:=TOSWTextureImageClass(TextureImageClasses[i]);
				AddObject(tic.FriendlyName, TObject(Pointer(tic)) );
			end;
		EndUpdate;
	end;
end;

function GetOSWTextureImageClassesAsStrings : TStrings;
begin
	Result:=TStringList.Create;
	SetOSWTextureImageClassesToStrings(Result);
end;

{ @routine $4E993C IncludeTrailingBackslash }
function IncludeTrailingBackslash(const Path: AnsiString): AnsiString;
begin
  if IsDelimiter('\', Path, Length(Path) - 1) then
    Result := Path + '\'
  else
    Result := Path;
end;
{ @end $4E993C }

{ @routine $4E9988 TOSWColor_Create }
constructor TOSWColor.Create(AOwner: TPersistent);
begin
  inherited;
  Initialize(clrBlack);
end;
{ @end $4E9988 }

{ @routine $4E99CC TOSWColor_CreateInitialized }
constructor TOSWColor.CreateInitialized(AOwner: TPersistent; const Value: TVector;
  OnChange: TNotifyEvent);
begin
  Create(AOwner);
  Initialize(Value);
  OnNotifyChange := OnChange;
end;
{ @end $4E99CC }

{ @routine $4E9A24 TOSWColor_Destroy }
destructor TOSWColor.Destroy;
begin
  Dispose(FPDefaultColor);
  inherited;
end;
{ @end $4E9A24 }

{ @routine $4E9A58 TOSWColor_Initialize }
procedure TOSWColor.Initialize(const Value: TVector);
begin
  SetVector(Channels, Value);
  if vUseDefaultSets then
  begin
    New(FPDefaultColor);
    SetVector(FPDefaultColor^, Value);
  end;
end;
{ @end $4E9A58 }

{ @routine $4E9A90 TOSWColor_SetColorVector }
procedure TOSWColor.SetColorVector(const Value: TVector4f);
begin
  SetVector(Channels, Value);
end;
{ @end $4E9A90 }

{ @routine $4E9A9C TOSWColor_SetColorComponent }
procedure TOSWColor.SetColorComponent(Index: Integer; Value: Single);
begin
  if Channels[Index] <> Value then
    Channels[Index] := Value;
end;
{ @end $4E9A9C }

{ @scaffold TOSWColor_SetAsWinColor }
procedure TOSWColor.SetAsWinColor(const Value: TColor);
begin
  Channels := ConvertWinColor(Value, 1);
end;
{ @endscaffold TOSWColor_SetAsWinColor }

{ @scaffold TOSWColor_GetAsWinColor }
function TOSWColor.GetAsWinColor: TColor;
begin
  Result := ConvertColorVector(Channels);
end;
{ @endscaffold TOSWColor_GetAsWinColor }

{ @routine $4E9AB8 TOSWColor_Assign }
procedure TOSWColor.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TOSWColor) then
    Channels := TOSWColor(Source).Channels
  else
    inherited;
end;
{ @end $4E9AB8 }

{ @routine $4E9AF0 TOSWColor_WriteToFiler }
procedure TOSWColor.WriteToFiler(Writer: TWriter);
begin
  Writer.WriteInteger(0);
  Writer.Write(Channels, SizeOf(Channels));
end;
{ @end $4E9AF0 }

{ @routine $4E9B14 TOSWColor_ReadFromFiler }
procedure TOSWColor.ReadFromFiler(Reader: TReader);
begin
  Reader.ReadInteger;
  Reader.Read(Channels, SizeOf(Channels));
end;
{ @end $4E9B14 }

{ @routine $4E9B34 TOSWColor_DefineProperties }
procedure TOSWColor.DefineProperties(Filer: TFiler);
begin
  inherited;
  Filer.DefineBinaryProperty('Color', ReadData, WriteData,
    not Assigned(FPDefaultColor) or not VectorEquals(Channels, FPDefaultColor^));
end;
{ @end $4E9B34 }

{ @routine $4E9B8C TOSWColor_ReadData }
procedure TOSWColor.ReadData(Stream: TStream);
begin
  Stream.Read(Channels, SizeOf(Channels));
end;
{ @end $4E9B8C }

{ @routine $4E9BA0 TOSWColor_WriteData }
procedure TOSWColor.WriteData(Stream: TStream);
begin
  Stream.Write(Channels, SizeOf(Channels));
end;
{ @end $4E9BA0 }

{ @routine $4E9BB4 TOSWColor_NotifyChange }
procedure TOSWColor.NotifyChange(Sender: TObject);
begin
  if Assigned(FOwner) then
  begin
    if FOwner is TOSWBaseSceneObject then
      TOSWBaseSceneObject(FOwner).StructureChanged;
    inherited;
  end;
end;
{ @end $4E9BB4 }

{ @routine $4E9BEC TOSWColor_AsAddress }
function TOSWColor.AsAddress: PSingle;
begin
  Result := @Channels[0];
end;
{ @end $4E9BEC }

{ @scaffold TOSWColor_RandomColor }
procedure TOSWColor.RandomColor;
begin
  Red := Random;
  Green := Random;
  Blue := Random;
end;
{ @endscaffold TOSWColor_RandomColor }

{ @routine $4E9BF0 TOSWColor_SetColor }
procedure TOSWColor.SetColor(Red: Single; Green: Single; Blue: Single; Alpha: Single);
begin
  Channels[0] := Red;
  Channels[1] := Green;
  Channels[2] := Blue;
  Channels[3] := Alpha;
end;
{ @end $4E9BF0 }

{ @scaffold TOSWColor_GetHSVA }
function TOSWColor.GetHSVA: TVector;
var
   delta, min : Single;
const
   H = 0;
   S = 1;
   V = 2;
begin
   min:=MinFloat(PSingleArray(@Channels), 3);
   Result[V]:=MaxFloat(PSingleArray(@Channels), 3);
   delta:=Result[V]-min;

  // saturation is zero if R, G & B are zero
  // hue undefined (zero) if saturation is zero or color is gray (delta=zero)
   if (Result[V]=0) or (delta=0) then begin
      Result[S]:=0;
      Result[H]:=0;
   end else begin
      Result[S]:=delta/Result[V];
      if Red=Result[V] then
         // between yellow and magenta
         Result[H]:=60*(Green-Blue)/delta
      else if Green=Result[V] then
         // between cyan and yellow
         Result[H]:=120+60*(Blue-Red)/delta
      else // between magenta and cyan
         Result[H]:=240+60*(Red-Green)/delta;
      if Result[H]<0 then  // normalize H
         Result[H]:=Result[H]+360;
   end;
   Result[3]:=Alpha;
end;
{ @endscaffold TOSWColor_GetHSVA }

{ @scaffold TOSWColor_SetHSVA }
procedure TOSWColor.SetHSVA(const Value: TVector);
var
   f, hTemp, p, q, t : Single;
const
   H = 0;
   S = 1;
   V = 2;
begin
   if Value[S]=0 then begin
      // gray (ignore hue)
      Channels[0]:=Value[V];
      Channels[1]:=Value[V];
      Channels[2]:=Value[V];
   end else begin
      hTemp:=Value[H]*(1/60);
      f:=OSWGeometry.Frac(hTemp);

      p:=Value[V]*(1-Value[S]);
      q:=Value[V]*(1-(Value[S]*f));
      t:=Value[V]*(1-(Value[S]*(1-f)));

      case OSWGeometry.Trunc(hTemp) mod 6 of
         0 : begin
            Channels[0]:=Value[V];
            Channels[1]:=t;
            Channels[2]:=p;
         end;
         1 : begin
            Channels[0]:=q;
            Channels[1]:=Value[V];
            Channels[2]:=p;
         end;
         2 : begin
            Channels[0]:=p;
            Channels[1]:=Value[V];
            Channels[2]:=t;
         end;
         3 : begin
            Channels[0]:=p;
            Channels[1]:=q;
            Channels[2]:=Value[V];
         end;
         4 : begin
            Channels[0]:=t;
            Channels[1]:=p;
            Channels[2]:=Value[V];
         end;
         5 : begin
            Channels[0]:=Value[V];
            Channels[1]:=p;
            Channels[2]:=q;
         end;
      end
   end;
   Channels[3]:=Value[3];
end;
{ @endscaffold TOSWColor_SetHSVA }

{ @routine $4E9C10 TOSWColor_GetAsString }
function TOSWColor.GetAsString: AnsiString;
begin
  Result := Format('(%g; %g; %g; %g)', [Channels[0], Channels[1], Channels[2], Channels[3]]);
end;
{ @end $4E9C10 }

{ @routine $4E9CA4 TOSWFaceProperties_Create }
constructor TOSWFaceProperties.Create(AOwner: TPersistent);
begin
  inherited;
  FAmbient := TOSWColor.CreateInitialized(Self, clrGray20);
  FDiffuse := TOSWColor.CreateInitialized(Self, clrGray80);
  FEmission := TOSWColor.Create(Self);
  FSpecular := TOSWColor.Create(Self);
  FShininess := 1;
end;
{ @end $4E9CA4 }

{ @routine $4E9D34 TOSWFaceProperties_Destroy }
destructor TOSWFaceProperties.Destroy;
begin
  FAmbient.Free;
  FDiffuse.Free;
  FEmission.Free;
  FSpecular.Free;
  inherited;
end;
{ @end $4E9D34 }

{ @routine $4E9D7C TOSWFaceProperties_Apply }
procedure TOSWFaceProperties.Apply(var RCI: TRenderContextInfo; Face: Cardinal);
const
  FacePolygonModes: array[0..2] of Cardinal = ($1B02, $1B01, $1B00); // @addr $8F5AC0
begin
  RCI.States.SetGLMaterialColors(Face, FEmission.Channels, FAmbient.Channels,
    FDiffuse.Channels, FSpecular.Channels, FShininess);
  RCI.States.SetGLPolygonMode(Face, FacePolygonModes[Ord(FPolygonMode)]);
end;
{ @end $4E9D7C }

{ @routine $4E9DCC TOSWFaceProperties_ApplyNoLighting }
procedure TOSWFaceProperties.ApplyNoLighting(var RCI: TRenderContextInfo; Face: Cardinal);
const
  UnlitPolygonModes: array[0..2] of Cardinal = ($1B02, $1B01, $1B00); // @addr $8F5ACC
begin
  glColor4fv(@FDiffuse.Channels);
  RCI.States.SetGLPolygonMode(Face, UnlitPolygonModes[Ord(FPolygonMode)]);
end;
{ @end $4E9DCC }

{ @routine $4E9DFC TOSWFaceProperties_Assign }
procedure TOSWFaceProperties.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TOSWFaceProperties) then
  begin
    FAmbient.Channels := TOSWFaceProperties(Source).Ambient.Channels;
    FDiffuse.Channels := TOSWFaceProperties(Source).Diffuse.Channels;
    FSpecular.Channels := TOSWFaceProperties(Source).Specular.Channels;
    FShininess := TOSWFaceProperties(Source).FShininess;
    FPolygonMode := TOSWFaceProperties(Source).PolygonMode;
    FEmission.Channels := TOSWFaceProperties(Source).Emission.Channels;
  end;
end;
{ @end $4E9DFC }

function TOSWFaceProperties.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Color: TVector;
  Name: AnsiString;
  Shininess: Integer;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Color := FAmbient.Channels;
    Node.DoAsColor(Color, 'Ambient', 4);
    Color := FDiffuse.Channels;
    Node.DoAsColor(Color, 'Diffuse', 4);
    Color := FEmission.Channels;
    Node.DoAsColor(Color, 'Emission', 4);
    Color := FSpecular.Channels;
    Node.DoAsColor(Color, 'Specular', 4);
    Shininess := FShininess;
    Node.DoAsInteger(Shininess, 'Shininess');
    Name := cTPolygonMode[Ord(FPolygonMode)];
    Node.DoAsString(Name, 'PolygonMode');
    Result := True;
  end;
end;

{ @routine $4E9E70 TOSWFaceProperties_LoadFromStruct }
function TOSWFaceProperties.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Color: TVector;
  Name: AnsiString;
  Shininess: Integer;
begin
  Result := False;
  if Assigned(Node) then
  begin
    if Node.DoAsColor(Color, 'Ambient', 4) then FAmbient.SetColorVector(Color);
    if Node.DoAsColor(Color, 'Diffuse', 4) then FDiffuse.SetColorVector(Color);
    if Node.DoAsColor(Color, 'Emission', 4) then FEmission.SetColorVector(Color);
    if Node.DoAsColor(Color, 'Specular', 4) then FSpecular.SetColorVector(Color);
    if Node.DoAsInteger(Shininess, 'Shininess') then SetShininess(Shininess);
    Name := '';
    Node.DoAsString(Name, 'PolygonMode');
    SetPolygonMode(TPolygonMode(GetEnumByName(cTPolygonMode, Name, Ord(FPolygonMode))));
    Result := True;
  end;
end;
{ @end $4E9E70 }

{ @routine $4EA008 TOSWFaceProperties_SetAmbient }
procedure TOSWFaceProperties.SetAmbient(Value: TOSWColor);
begin
  FAmbient.Channels := Value.Channels;
end;
{ @end $4EA008 }

{ @routine $4EA01C TOSWFaceProperties_SetDiffuse }
procedure TOSWFaceProperties.SetDiffuse(Value: TOSWColor);
begin
  FDiffuse.Channels := Value.Channels;
end;
{ @end $4EA01C }

{ @routine $4EA030 TOSWFaceProperties_SetEmission }
procedure TOSWFaceProperties.SetEmission(Value: TOSWColor);
begin
  FEmission.Channels := Value.Channels;
end;
{ @end $4EA030 }

{ @routine $4EA044 TOSWFaceProperties_SetSpecular }
procedure TOSWFaceProperties.SetSpecular(Value: TOSWColor);
begin
  FSpecular.Channels := Value.Channels;
end;
{ @end $4EA044 }

{ @routine $4EA058 TOSWFaceProperties_SetPolygonMode }
procedure TOSWFaceProperties.SetPolygonMode(Value: TPolygonMode);
begin
  if Value <> FPolygonMode then
    FPolygonMode := Value;
end;
{ @end $4EA058 }

{ @routine $4EA064 TOSWFaceProperties_SetShininess }
procedure TOSWFaceProperties.SetShininess(Value: TShininess);
begin
  if Value <> FShininess then
    if Value = 0 then
      FShininess := 1
    else
      FShininess := Value;
end;
{ @end $4EA064 }

constructor TOSWDepthProperties.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FDepthTest := True;
  FDepthWrite := True;
  FZNear := 0;
  FZFar := 1;
  FCompareFunc := cfLEqual;
  FDepthClamp := False;
end;

procedure TOSWDepthProperties.Apply(var RCI: TRenderContextInfo);
begin
  with RCI.States do
  begin
    if FDepthTest then SetGLState(stDepthTest)
    else UnSetGLState(stDepthTest);
    SetDepthWriteMask(FDepthWrite);
    SetDepthFunc(FCompareFunc);
    SetDepthRange(FZNear, FZFar);
    if GL_ARB_depth_clamp then
      if FDepthClamp then SetGLState(stDepthClamp)
      else UnSetGLState(stDepthClamp);
  end;
end;

procedure TOSWDepthProperties.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TOSWDepthProperties) then
  begin
    FDepthTest := TOSWDepthProperties(Source).FDepthTest;
    FDepthWrite := TOSWDepthProperties(Source).FDepthWrite;
    FZNear := TOSWDepthProperties(Source).FZNear;
    FZFar := TOSWDepthProperties(Source).FZFar;
    FCompareFunc := TOSWDepthProperties(Source).FCompareFunc;
  end;
end;

procedure TOSWDepthProperties.SetZNear(Value: Single);
begin
  Value := ClampValue(Value, 0, 1);
  if FZNear <> Value then FZNear := Value;
end;

procedure TOSWDepthProperties.SetZFar(Value: Single);
begin
  Value := ClampValue(Value, 0, 1);
  if FZFar <> Value then FZFar := Value;
end;

procedure TOSWDepthProperties.SetCompareFunc(Value: TComparisonFunction);
begin
  if FCompareFunc <> Value then FCompareFunc := Value;
end;

procedure TOSWDepthProperties.SetDepthTest(Value: Boolean);
begin
  if FDepthTest <> Value then FDepthTest := Value;
end;

procedure TOSWDepthProperties.SetDepthWrite(Value: Boolean);
begin
  if FDepthWrite <> Value then FDepthWrite := Value;
end;

procedure TOSWDepthProperties.SetDepthClamp(Value: Boolean);
begin
  if FDepthClamp <> Value then FDepthClamp := Value;
end;

function TOSWDepthProperties.StoreZNear: Boolean;
begin
  Result := FZNear <> 0;
end;

function TOSWDepthProperties.StoreZFar: Boolean;
begin
  Result := FZFar <> 1;
end;

{ @routine $4EA078 TOSWTextureImage_Create }
constructor TOSWTextureImage.Create(AOwner: TPersistent);
begin
  inherited;
  OwnerTexture := AOwner as TOSWTexture;
end;
{ @end $4EA078 }

{ @routine $4EA0C4 TOSWTextureImage_GetKeyName }
function TOSWTextureImage.GetKeyName: AnsiString;
begin
  Result := '';
end;
{ @end $4EA0C4 }

{ @routine $4EA0D0 TOSWTextureImage_Destroy }
destructor TOSWTextureImage.Destroy;
begin
  inherited;
end;
{ @end $4EA0D0 }

{ @routine $4EA0F8 TOSWTextureImage_FriendlyDescription }
class function TOSWTextureImage.FriendlyDescription: AnsiString;
begin
  Result := FriendlyName;
end;
{ @end $4EA0F8 }

{ @routine $4EA108 TOSWTextureImage_NativeTextureTarget }
class function TOSWTextureImage.NativeTextureTarget: Cardinal;
begin
  Result := GL_TEXTURE_2D;
end;
{ @end $4EA108 }

{ @routine $4EA110 TOSWTextureImage_Invalidate }
procedure TOSWTextureImage.Invalidate;
begin
  ReleaseBitmap32;
  Include(OwnerTexture.FChanges, tcImage);
end;
{ @end $4EA110 }

{ @routine $4EA124 TOSWTextureImage_ReleaseBitmap32 }
procedure TOSWTextureImage.ReleaseBitmap32;
begin
end;
{ @end $4EA124 }

{ @routine $4EA128 TOSWTextureImage_GetDDSImage32 }
function TOSWTextureImage.GetDDSImage32(Target: Cardinal): TDDSImage32;
begin
  Result := nil;
end;
{ @end $4EA128 }

{ @routine $4EA12C TOSWTextureImage_NotifyChange }
procedure TOSWTextureImage.NotifyChange(Sender: TObject);
begin
  Include(OwnerTexture.FChanges, tcImage);
  OwnerTexture.NotifyChange(Self);
end;
{ @end $4EA12C }

function TOSWTextureImage.Edit : Boolean;
begin
   Result:=EditOSWTextureImage(Self);
end;

{ @routine $4EA144 TOSWTextureImage_LoadFromFile }
procedure TOSWTextureImage.LoadFromFile(const FileName: AnsiString);
var
  ResolvedFileName: AnsiString;
begin
  if Assigned(FOnTextureNeeded) then
  begin
    ResolvedFileName := FileName;
    FOnTextureNeeded(Self, ResolvedFileName);
  end;
end;
{ @end $4EA144 }

{ @routine $4EA19C TOSWRefTextureImage_GetKeyName }
function TOSWRefTextureImage.GetKeyName: AnsiString;
begin
  if Assigned(ReferenceImage) then Result := ReferenceImage.GetKeyName
  else Result := '';
end;
{ @end $4EA19C }

{ @routine $4EA1C0 TOSWRefTextureImage_GetHeight }
function TOSWRefTextureImage.GetHeight: Integer;
begin
  if Assigned(ReferenceImage) then Result := ReferenceImage.GetHeight
  else Result := 0;
end;
{ @end $4EA1C0 }

{ @routine $4EA1D4 TOSWRefTextureImage_GetWidth }
function TOSWRefTextureImage.GetWidth: Integer;
begin
  if Assigned(ReferenceImage) then Result := ReferenceImage.GetWidth
  else Result := 0;
end;
{ @end $4EA1D4 }

{ @routine $4EA1E8 TOSWRefTextureImage_Create }
constructor TOSWRefTextureImage.Create(AOwner: TPersistent);
begin
  ReferenceImage := nil;
  inherited Create(AOwner);
end;
{ @end $4EA1E8 }

{ @routine $4EA224 TOSWRefTextureImage_Destroy }
destructor TOSWRefTextureImage.Destroy;
begin
  ReferenceImage := nil;
  inherited;
end;
{ @end $4EA224 }

{ @routine $4EA250 TOSWRefTextureImage_NotifyChange }
procedure TOSWRefTextureImage.NotifyChange(Sender: TObject);
begin
end;
{ @end $4EA250 }

function TOSWRefTextureImage.Edit: Boolean;
begin
  if Assigned(ReferenceImage) then Result := ReferenceImage.Edit
  else Result := False;
end;

{ @routine $4EA254 TOSWRefTextureImage_SaveToFile }
procedure TOSWRefTextureImage.SaveToFile(const FileName: AnsiString);
begin
  if Assigned(ReferenceImage) then ReferenceImage.SaveToFile(FileName);
end;
{ @end $4EA254 }

{ @routine $4EA268 TOSWRefTextureImage_LoadFromFile }
procedure TOSWRefTextureImage.LoadFromFile(const FileName: AnsiString);
begin
  if Assigned(ReferenceImage) then ReferenceImage.LoadFromFile(FileName);
end;
{ @end $4EA268 }

{ @routine $4EA27C TOSWRefTextureImage_FriendlyName }
class function TOSWRefTextureImage.FriendlyName: AnsiString;
begin
  Result := 'Reference to Image';
end;
{ @end $4EA27C }

{ @routine $4EA2AC TOSWRefTextureImage_FriendlyDescription }
class function TOSWRefTextureImage.FriendlyDescription: AnsiString;
begin
  Result := 'Just reference to Image data';
end;
{ @end $4EA2AC }

{ @routine $4EA2E8 TOSWRefTextureImage_NativeTextureTarget }
class function TOSWRefTextureImage.NativeTextureTarget: Cardinal;
begin
  Result := GL_TEXTURE_2D;
end;
{ @end $4EA2E8 }

{ @routine $4EA2F0 TOSWRefTextureImage_Invalidate }
procedure TOSWRefTextureImage.Invalidate;
begin
end;
{ @end $4EA2F0 }

{ @routine $4EA2F4 TOSWRefTextureImage_GetBitmap32 }
function TOSWRefTextureImage.GetBitmap32(Target: Cardinal): TOSWBitmap32;
begin
  if Assigned(ReferenceImage) then Result := ReferenceImage.GetBitmap32(Target)
  else Result := nil;
end;
{ @end $4EA2F4 }

{ @routine $4EA308 TOSWRefTextureImage_ReleaseBitmap32 }
procedure TOSWRefTextureImage.ReleaseBitmap32;
begin
end;
{ @end $4EA308 }

{ @routine $4EA30C TOSWRefTextureImage_GetDDSImage32 }
function TOSWRefTextureImage.GetDDSImage32(Target: Cardinal): TDDSImage32;
begin
  if Assigned(ReferenceImage) then Result := ReferenceImage.GetDDSImage32(Target)
  else Result := inherited GetDDSImage32(Target);
end;
{ @end $4EA30C }

{ @routine $4EA324 TOSWBlankImage_Create }
constructor TOSWBlankImage.Create(AOwner: TPersistent);
begin
  inherited;
  FWidth := 256;
  FHeight := 256;
end;
{ @end $4EA324 }

{ @routine $4EA368 TOSWBlankImage_Destroy }
destructor TOSWBlankImage.Destroy;
begin
  ReleaseBitmap32;
  inherited;
end;
{ @end $4EA368 }

{ @routine $4EA394 TOSWBlankImage_Assign }
procedure TOSWBlankImage.Assign(Source: TPersistent);
begin
  if Assigned(Source) then
  begin
    if Source is TOSWBlankImage then
    begin
      FWidth := TOSWBlankImage(Source).FWidth;
      FHeight := TOSWBlankImage(Source).FHeight;
      Invalidate;
    end
    else
      inherited;
  end
  else
    inherited;
end;
{ @end $4EA394 }

{ @routine $4EA3E0 TOSWBlankImage_SetWidth }
procedure TOSWBlankImage.SetWidth(Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    if FWidth < 1 then FWidth := 1;
    Invalidate;
  end;
end;
{ @end $4EA3E0 }

{ @routine $4EA3FC TOSWBlankImage_GetWidth }
function TOSWBlankImage.GetWidth: Integer;
begin
  Result := FWidth;
end;
{ @end $4EA3FC }

{ @routine $4EA400 TOSWBlankImage_SetHeight }
procedure TOSWBlankImage.SetHeight(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    if FHeight < 1 then FHeight := 1;
    Invalidate;
  end;
end;
{ @end $4EA400 }

{ @routine $4EA41C TOSWBlankImage_GetHeight }
function TOSWBlankImage.GetHeight: Integer;
begin
  Result := FHeight;
end;
{ @end $4EA41C }

{ @routine $4EA420 TOSWBlankImage_GetBitmap32 }
function TOSWBlankImage.GetBitmap32(Target: Cardinal): TOSWBitmap32;
begin
  if not Assigned(FBitmap) then
  begin
    FBitmap := TOSWBitmap32.Create;
    FBitmap.SetWidth(FWidth);
    FBitmap.SetHeight(FHeight);
  end;
  Result := FBitmap;
end;
{ @end $4EA420 }

{ @routine $4EA458 TOSWBlankImage_ReleaseBitmap32 }
procedure TOSWBlankImage.ReleaseBitmap32;
begin
  if Assigned(FBitmap) then
  begin
    FBitmap.Free;
    FBitmap := nil;
  end;
end;
{ @end $4EA458 }

{ @routine $4EA470 TOSWBlankImage_SaveToFile }
procedure TOSWBlankImage.SaveToFile(const FileName: AnsiString);
begin
  SaveStringToFile(FileName, '[BlankImage]'#13#10'Width=' + IntToStr(GetWidth) + #13#10'Height=' + IntToStr(GetHeight));
end;
{ @end $4EA470 }

{ @routine $4EA530 TOSWBlankImage_LoadFromFile }
procedure TOSWBlankImage.LoadFromFile(const FileName: AnsiString);
var
  Lines: TStringList;
  ResolvedFileName: AnsiString;
  Stream: TStream;
begin
  ResolvedFileName := FileName;
  if Assigned(FOnTextureNeeded) then
    FOnTextureNeeded(Self, ResolvedFileName);
  if FileStreamExists(ResolvedFileName) then
  begin
    Lines := TStringList.Create;
    Stream := CreateFileStream(ResolvedFileName, fmOpenRead or fmShareDenyNone, False);
    try
      Lines.LoadFromStream(Stream);
      FWidth := StrToInt(Lines.Values['Width']);
      FHeight := StrToInt(Lines.Values['Height']);
    finally
      Stream.Free;
      Lines.Free;
    end;
  end;
end;
{ @end $4EA530 }

{ @routine $4EA660 TOSWBlankImage_FriendlyName }
class function TOSWBlankImage.FriendlyName: AnsiString;
begin
  Result := 'Blank Image';
end;
{ @end $4EA660 }

{ @routine $4EA688 TOSWBlankImage_FriendlyDescription }
class function TOSWBlankImage.FriendlyDescription: AnsiString;
begin
  Result := 'Blank Image (Width x Height)';
end;
{ @end $4EA688 }

{ @routine $4EA6C4 TOSWPictureImage_Create }
constructor TOSWPictureImage.Create(AOwner: TPersistent);
begin
  inherited;
end;
{ @end $4EA6C4 }

{ @routine $4EA6FC TOSWPictureImage_Destroy }
destructor TOSWPictureImage.Destroy;
begin
  ReleaseBitmap32;
  FPicture.Free;
  inherited;
end;
{ @end $4EA6FC }

{ @routine $4EA730 TOSWPictureImage_Assign }
procedure TOSWPictureImage.Assign(Source: TPersistent);
var
  Bitmap: TBitmap;
begin
  if Assigned(Source) then
  begin
    if Source is TOSWPersistentImage then
      Picture.Assign(TOSWPersistentImage(Source).Picture)
    else if Source is TGraphic then
      Picture.Assign(Source)
    else if Source is TPicture then
      Picture.Assign(Source)
    else if Source is TOSWBitmap32 then
    begin
      Bitmap := TOSWBitmap32(Source).Create32BitsBitmap(nil);
      Picture.Graphic := Bitmap;
      Bitmap.Free;
    end
    else
      inherited;
  end
  else
    inherited;
end;
{ @end $4EA730 }

procedure TOSWPictureImage.BeginUpdate;
begin
	Inc(FUpdateCounter);
	Picture.OnChange:=nil;
end;

procedure TOSWPictureImage.EndUpdate;
begin
	Assert(FUpdateCounter>0, ClassName+': Unbalanced Begin/EndUpdate');
	Dec(FUpdateCounter);
	Picture.OnChange:=PictureChanged;
	if FUpdateCounter=0 then
		PictureChanged(Picture);
end;

{ @routine $4EA7F8 TOSWPictureImage_GetHeight }
function TOSWPictureImage.GetHeight: Integer;
begin
  Result := Picture.Height;
end;
{ @end $4EA7F8 }

{ @routine $4EA80C TOSWPictureImage_GetWidth }
function TOSWPictureImage.GetWidth: Integer;
begin
  Result := Picture.Width;
end;
{ @end $4EA80C }

{ @routine $4EA820 TOSWPictureImage_GetBitmap32 }
function TOSWPictureImage.GetBitmap32(Target: Cardinal): TOSWBitmap32;
begin
  if not Assigned(FBitmap) then
  begin
    FBitmap := TOSWBitmap32.Create;
    if Assigned(Picture.OnChange) then
    begin
      Picture.OnChange := nil;
      try
        FBitmap.Assign(Picture.Graphic);
      finally
        Picture.OnChange := PictureChanged;
      end;
    end
    else
      FBitmap.Assign(Picture.Graphic);
  end;
  Result := FBitmap;
end;
{ @end $4EA820 }

{ @routine $4EA8D4 TOSWPictureImage_ReleaseBitmap32 }
procedure TOSWPictureImage.ReleaseBitmap32;
begin
  if Assigned(FBitmap) then
  begin
    FBitmap.Free;
    FBitmap := nil;
  end;
end;
{ @end $4EA8D4 }

{ @routine $4EA8EC TOSWPictureImage_PictureChanged }
procedure TOSWPictureImage.PictureChanged(Sender: TObject);
begin
  Invalidate;
end;
{ @end $4EA8EC }

{ @routine $4EA8F4 TOSWPictureImage_GetPicture }
function TOSWPictureImage.GetPicture: TPicture;
begin
  if FPicture = nil then
  begin
    FPicture := TPicture.Create;
    FPicture.OnChange := PictureChanged;
  end;
  Result := FPicture;
end;
{ @end $4EA8F4 }

{ @routine $4EA920 TOSWPictureImage_SetPicture }
procedure TOSWPictureImage.SetPicture(const Value: TPicture);
begin
  Picture.Assign(Value);
end;
{ @end $4EA920 }

{ @routine $4EA938 TOSWPersistentImage_Create }
constructor TOSWPersistentImage.Create(AOwner: TPersistent);
begin
  inherited;
end;
{ @end $4EA938 }

{ @routine $4EA970 TOSWPersistentImage_Destroy }
destructor TOSWPersistentImage.Destroy;
begin
  inherited;
end;
{ @end $4EA970 }

{ @routine $4EA998 TOSWPersistentImage_SaveToFile }
procedure TOSWPersistentImage.SaveToFile(const FileName: AnsiString);
begin
  Picture.SaveToFile(FileName);
end;
{ @end $4EA998 }

{ @routine $4EA9B0 TOSWPersistentImage_LoadFromFile }
procedure TOSWPersistentImage.LoadFromFile(const FileName: AnsiString);
var
  ResolvedFileName: AnsiString;
begin
  ResolvedFileName := FileName;
  if Assigned(FOnTextureNeeded) then
    FOnTextureNeeded(Self, ResolvedFileName);
  if FileStreamExists(ResolvedFileName) then
    TOSWGraphicFormats.LoadPictureFromFileStream(ResolvedFileName, Picture, nil)
  else
  begin
    Picture.Graphic := nil;
    raise ETexture.CreateFmt(oswsFailedOpenFile, [FileName]);
  end;
end;
{ @end $4EA9B0 }

{ @routine $4EAA7C TOSWPersistentImage_FriendlyName }
class function TOSWPersistentImage.FriendlyName: AnsiString;
begin
  Result := 'Persistent Image';
end;
{ @end $4EAA7C }

{ @routine $4EAAAC TOSWPersistentImage_FriendlyDescription }
class function TOSWPersistentImage.FriendlyDescription: AnsiString;
begin
  Result := 'Image data is stored in its original format with other form resources,' +
    'ie. in the DFM at design-time, and embedded in the EXE at run-time.';
end;
{ @end $4EAAAC }

{ @routine $4EAB54 TOSWPicFileImage_Create }
constructor TOSWPicFileImage.Create(AOwner: TPersistent);
begin
  inherited;
end;
{ @end $4EAB54 }

{ @routine $4EAB8C TOSWPicFileImage_Destroy }
destructor TOSWPicFileImage.Destroy;
begin
  inherited;
end;
{ @end $4EAB8C }

{ @routine $4EABB4 TOSWPicFileImage_Assign }
procedure TOSWPicFileImage.Assign(Source: TPersistent);
begin
  if Source is TOSWPicFileImage then
    FFileName := TOSWPicFileImage(Source).FFileName
  else
    inherited;
end;
{ @end $4EABB4 }

{ @routine $4EABE8 TOSWPicFileImage_GetKeyName }
function TOSWPicFileImage.GetKeyName: AnsiString;
begin
  Result := FFileName;
end;
{ @end $4EABE8 }

{ @routine $4EABFC TOSWPicFileImage_SetPictureFileName }
procedure TOSWPicFileImage.SetPictureFileName(const Value: AnsiString);
begin
  if Value <> FFileName then
  begin
    FFileName := Value;
    FLoadFailed := False;
    Invalidate;
  end;
end;
{ @end $4EABFC }

{ @routine $4EAC28 TOSWPicFileImage_Invalidate }
procedure TOSWPicFileImage.Invalidate;
begin
  Picture.OnChange := nil;
  try
    Picture.Assign(nil);
    ReleaseBitmap32;
  finally
    Picture.OnChange := PictureChanged;
  end;
  inherited;
end;
{ @end $4EAC28 }

{ @routine $4EAC9C TOSWPicFileImage_GetBitmap32 }
function TOSWPicFileImage.GetBitmap32(Target: Cardinal): TOSWBitmap32;
var
  FileName: AnsiString;
begin
  if (GetWidth <= 0) and (FFileName <> '') and (not FLoadFailed) then
  begin
    Picture.OnChange := nil;
    try
      FileName := FFileName;
      if Assigned(FOnTextureNeeded) then
        FOnTextureNeeded(Self, FileName);
      if FileStreamExists(FileName) then
        TOSWGraphicFormats.LoadPictureFromFileStream(FileName, Picture, nil)
      else
      begin
        Picture.Graphic := nil;
        if not FLoadFailed then FLoadFailed := True;
      end;
      Result := inherited GetBitmap32(Target);
      Picture.Graphic := nil;
    finally
      Picture.OnChange := PictureChanged;
    end;
  end
  else
    Result := inherited GetBitmap32(Target);
end;
{ @end $4EAC9C }

{ @routine $4EADE0 TOSWPicFileImage_SaveToFile }
procedure TOSWPicFileImage.SaveToFile(const FileName: AnsiString);
begin
  SaveStringToFile(FileName, FFileName);
end;
{ @end $4EADE0 }

{ @routine $4EADEC TOSWPicFileImage_LoadFromFile }
procedure TOSWPicFileImage.LoadFromFile(const FileName: AnsiString);
var
  Buffer: AnsiString;
begin
  inherited;
  SetPictureFileName(FileName);
end;
{ @end $4EADEC }

{ @routine $4EAE30 TOSWPicFileImage_FriendlyName }
class function TOSWPicFileImage.FriendlyName: AnsiString;
begin
  Result := 'PicFile Image';
end;
{ @end $4EAE30 }

{ @routine $4EAE5C TOSWPicFileImage_FriendlyDescription }
class function TOSWPicFileImage.FriendlyDescription: AnsiString;
begin
  Result := 'Image data is retrieved from a file.';
end;
{ @end $4EAE5C }

{ @routine $4EAEA0 TOSWDDSImage_Create }
constructor TOSWDDSImage.Create(AOwner: TPersistent);
begin
  inherited;
  FFileName := '';
  IgnoreDetailLevel := False;
  FLoadFailed := False;
  FDDSImage := TDDSImage32.Create(Self);
  FBitmap := nil;
end;
{ @end $4EAEA0 }

{ @routine $4EAEFC TOSWDDSImage_Destroy }
destructor TOSWDDSImage.Destroy;
begin
  FDDSImage.Free;
  FBitmap.Free;
  inherited;
end;
{ @end $4EAEFC }

{ @routine $4EAF34 TOSWDDSImage_GetKeyName }
function TOSWDDSImage.GetKeyName: AnsiString;
begin
  Result := FFileName;
end;
{ @end $4EAF34 }

{ @routine $4EAF48 TOSWDDSImage_GetHeight }
function TOSWDDSImage.GetHeight: Integer;
begin
  Result := FDDSImage.Height;
end;
{ @end $4EAF48 }

{ @routine $4EAF54 TOSWDDSImage_GetWidth }
function TOSWDDSImage.GetWidth: Integer;
begin
  Result := FDDSImage.Width;
end;
{ @end $4EAF54 }

{ @routine $4EAF60 TOSWDDSImage_SetDDSFileName }
procedure TOSWDDSImage.SetDDSFileName(const Value: AnsiString);
begin
  if Value <> FFileName then
  begin
    FFileName := Value;
    FLoadFailed := False;
    Invalidate;
  end;
end;
{ @end $4EAF60 }

{ @routine $4EAF8C TOSWDDSImage_Assign }
procedure TOSWDDSImage.Assign(Source: TPersistent);
begin
  if Source is TOSWDDSImage then
    SetDDSFileName(TOSWDDSImage(Source).FFileName)
  else
    inherited;
end;
{ @end $4EAF8C }

{ @routine $4EAFBC TOSWDDSImage_SaveToFile }
procedure TOSWDDSImage.SaveToFile(const FileName: AnsiString);
begin
  SaveStringToFile(FileName, FFileName);
end;
{ @end $4EAFBC }

{ @routine $4EAFC8 TOSWDDSImage_LoadFromFile }
procedure TOSWDDSImage.LoadFromFile(const FileName: AnsiString);
begin
  inherited;
  SetDDSFileName(FileName);
end;
{ @end $4EAFC8 }

{ @routine $4EAFE4 TOSWDDSImage_FriendlyName }
class function TOSWDDSImage.FriendlyName: AnsiString;
begin
  Result := 'DDS Image';
end;
{ @end $4EAFE4 }

{ @routine $4EB00C TOSWDDSImage_FriendlyDescription }
class function TOSWDDSImage.FriendlyDescription: AnsiString;
begin
  Result := 'Image data is retrieved from a file.';
end;
{ @end $4EB00C }

{ @routine $4EB050 TOSWDDSImage_ReleaseBitmap32 }
procedure TOSWDDSImage.ReleaseBitmap32;
begin
  FDDSImage.ReleasePixels;
end;
{ @end $4EB050 }

{ @routine $4EB05C TOSWDDSImage_Invalidate }
procedure TOSWDDSImage.Invalidate;
begin
  FDDSImage.ReleasePixels;
  inherited;
end;
{ @end $4EB05C }

{ @routine $4EB070 TOSWDDSImage_GetDDSImage32 }
function TOSWDDSImage.GetDDSImage32(Target: Cardinal): TDDSImage32;
begin
  if (not Assigned(FDDSImage.Data)) and (FFileName <> '') and (not FLoadFailed) then
  begin
    if FileStreamExists(FFileName) then
      FDDSImage.LoadFromFile(FFileName, IgnoreDetailLevel)
    else if not FLoadFailed then
      FLoadFailed := True;
  end;
  Result := FDDSImage;
end;
{ @end $4EB070 }

{ @routine $4EB0B0 TOSWDDSImage_GetBitmap32 }
function TOSWDDSImage.GetBitmap32(Target: Cardinal): TOSWBitmap32;
const
  GL_COMPRESSED_RGBA_S3TC_DXT1_EXT = $83F1;
  GL_COMPRESSED_RGBA_S3TC_DXT3_EXT = $83F2;
  GL_COMPRESSED_RGBA_S3TC_DXT5_EXT = $83F3;
begin
  if (FBitmap = nil) and (GetDDSImage32(NativeTextureTarget).Data <> nil) then
  begin
    FBitmap := TOSWBitmap32.Create;
    FBitmap.SetWidth(FDDSImage.Width);
    FBitmap.SetHeight(FDDSImage.Height);
    case FDDSImage.InternalFormat of
      GL_COMPRESSED_RGBA_S3TC_DXT1_EXT: DecodeDXT1ToBitmap32(FDDSImage.Data, FBitmap.FData, FDDSImage.Width, FDDSImage.Height);
      GL_COMPRESSED_RGBA_S3TC_DXT3_EXT: DecodeDXT3ToBitmap32(FDDSImage.Data, FBitmap.FData, FDDSImage.Width, FDDSImage.Height);
      GL_COMPRESSED_RGBA_S3TC_DXT5_EXT: DecodeDXT5ToBitmap32(FDDSImage.Data, FBitmap.FData, FDDSImage.Width, FDDSImage.Height);
    end;
    BGRA32ToRGBA32(FBitmap.FData, FBitmap.FData, FBitmap.FWidth * FBitmap.FHeight);
  end;
  Result := FBitmap;
end;
{ @end $4EB0B0 }

{ @routine $4EB19C TOSWCubeMapImage_Create }
constructor TOSWCubeMapImage.Create(AOwner: TPersistent);
var
  Side: TOSWCubeMapTarget;
begin
  inherited;
  for Side := cmtPX to cmtNZ do
  begin
    FPictures[Side] := TPicture.Create;
    FPictures[Side].OnChange := PictureChanged;
    FFileNames[Side] := '';
  end;
end;
{ @end $4EB19C }

{ @routine $4EB214 TOSWCubeMapImage_Destroy }
destructor TOSWCubeMapImage.Destroy;
var
  Side: TOSWCubeMapTarget;
begin
  ReleaseBitmap32;
  for Side := cmtPX to cmtNZ do FPictures[Side].Free;
  inherited;
end;
{ @end $4EB214 }

{ @routine $4EB25C TOSWCubeMapImage_Assign }
procedure TOSWCubeMapImage.Assign(Source: TPersistent);
var
  Side: TOSWCubeMapTarget;
begin
  if Assigned(Source) then
  begin
    if Source is TOSWCubeMapImage then
    begin
      for Side := cmtPX to cmtNZ do
      begin
        FPictures[Side].Assign(TOSWCubeMapImage(Source).FPictures[Side]);
        FFileNames[Side] := TOSWCubeMapImage(Source).FFileNames[Side];
      end;
      Invalidate;
    end
    else
      inherited;
  end
  else
    inherited;
end;
{ @end $4EB25C }

{ @routine $4EB2C4 TOSWCubeMapImage_GetWidth }
function TOSWCubeMapImage.GetWidth: Integer;
begin
  Result := FPictures[cmtPX].Width;
end;
{ @end $4EB2C4 }

{ @routine $4EB2D0 TOSWCubeMapImage_GetHeight }
function TOSWCubeMapImage.GetHeight: Integer;
begin
  Result := FPictures[cmtPX].Height;
end;
{ @end $4EB2D0 }

{ @routine $4EB2DC TOSWCubeMapImage_GetBitmap32 }
function TOSWCubeMapImage.GetBitmap32(Target: Cardinal): TOSWBitmap32;
var
  Side: TOSWCubeMapTarget;
begin
  Side := cmtPX;
  case Target of
    $8515: Side := cmtPX;
    $8516: Side := cmtNX;
    $8517: Side := cmtPY;
    $8518: Side := cmtNY;
    $8519: Side := cmtPZ;
    $851A: Side := cmtNZ;
  end;
  if Assigned(FBitmap) then FBitmap.Free;
  FBitmap := TOSWBitmap32.Create;
  FPictures[Side].OnChange := nil;
  try
    FBitmap.FReadBottomUp := True;
    FBitmap.Assign(FPictures[Side].Graphic);
  finally
    FPictures[Side].OnChange := PictureChanged;
  end;
  Result := FBitmap;
end;
{ @end $4EB2DC }

{ @routine $4EB3CC TOSWCubeMapImage_ReleaseBitmap32 }
procedure TOSWCubeMapImage.ReleaseBitmap32;
begin
  if Assigned(FBitmap) then
  begin
    FBitmap.Free;
    FBitmap := nil;
  end;
end;
{ @end $4EB3CC }

procedure TOSWCubeMapImage.BeginUpdate;
var
   i : TOSWCubeMapTarget;
begin
	Inc(FUpdateCounter);
   for i:=Low(FPictures) to High(FPictures) do
      FPictures[i].OnChange:=nil;
end;

procedure TOSWCubeMapImage.EndUpdate;
var
   i : TOSWCubeMapTarget;
begin
	Assert(FUpdateCounter>0, ClassName+': Unbalanced Begin/EndUpdate');
	Dec(FUpdateCounter);
   for i:=Low(FPictures) to High(FPictures) do
      FPictures[i].OnChange:=PictureChanged;
	if FUpdateCounter=0 then
		PictureChanged(FPictures[cmtPX]);
end;

{ @routine $4EB3E4 TOSWCubeMapImage_SaveToFile }
procedure TOSWCubeMapImage.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
  Bitmap: TBitmap;
  Side: TOSWCubeMapTarget;
  Version: Word;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  Bitmap := TBitmap.Create;
  try
    Version := $100;
    Stream.Write(Version, SizeOf(Version));
    for Side := cmtPX to cmtNZ do
    begin
      Bitmap.Assign(FPictures[Side].Graphic);
      Bitmap.SaveToStream(Stream);
    end;
  finally
    Bitmap.Free;
    Stream.Free;
  end;
end;
{ @end $4EB3E4 }

{ @routine $4EB488 TOSWCubeMapImage_LoadFromFile }
procedure TOSWCubeMapImage.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
  Bitmap: TBitmap;
  Side: TOSWCubeMapTarget;
  Version: Word;
begin
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
  Bitmap := TBitmap.Create;
  try
    Stream.Read(Version, SizeOf(Version));
    for Side := cmtPX to cmtNZ do
    begin
      Bitmap.LoadFromStream(Stream);
      FPictures[Side].Graphic := Bitmap;
    end;
  finally
    Bitmap.Free;
    Stream.Free;
  end;
end;
{ @end $4EB488 }

{ @routine $4EB524 TOSWCubeMapImage_FriendlyName }
class function TOSWCubeMapImage.FriendlyName: AnsiString;
begin
  Result := 'CubeMap Image';
end;
{ @end $4EB524 }

{ @routine $4EB550 TOSWCubeMapImage_NativeTextureTarget }
class function TOSWCubeMapImage.NativeTextureTarget: Cardinal;
begin
  Result := $8513;
end;
{ @end $4EB550 }

{ @routine $4EB558 TOSWCubeMapImage_PictureChanged }
procedure TOSWCubeMapImage.PictureChanged(Sender: TObject);
begin
  Invalidate;
end;
{ @end $4EB558 }

{ @routine $4EB560 TOSWCubeMapImage_SetPicture }
procedure TOSWCubeMapImage.SetPicture(Index: TOSWCubeMapTarget; const Value: TPicture);
begin
  FPictures[Index].Assign(Value);
end;
{ @end $4EB560 }

{ @routine $4EB578 TOSWCubeMapImage_GetPicture }
function TOSWCubeMapImage.GetPicture(Index: TOSWCubeMapTarget): TPicture;
begin
  Result := FPictures[Index];
end;
{ @end $4EB578 }

{ @routine $4EB580 TOSWShader_Create }
constructor TOSWShader.Create(AOwner: TComponent);
begin
  FUsers := TList.Create;
  FActivationHandle := TOSWVirtualHandle.Create;
  FShaderStyle := ssLowLevel;
  FEnabled := True;
  inherited Create(AOwner);
end;
{ @end $4EB580 }

{ @routine $4EB5E4 TOSWShader_Destroy }
destructor TOSWShader.Destroy;
var
  Users: TList;
  Index: Integer;
begin
  FActivationHandle.DestroyHandle;
  FinalizeShader;
  inherited Destroy;
  Users := FUsers;
  FUsers := nil;
  for Index := Users.Count - 1 downto 0 do
    TOSWLibMaterial(Users[Index]).SetShader(nil);
  Users.Free;
  FActivationHandle.Free;
end;
{ @end $4EB5E4 }

{ @routine $4EB654 TOSWShader_NotifyChange }
procedure TOSWShader.NotifyChange(Sender: TObject);
var
  Index: Integer;
begin
  if FShaderUpdateCount = 0 then
  begin
    for Index := FUsers.Count - 1 downto 0 do
      TOSWLibMaterial(FUsers[Index]).NotifyUsers;
    FinalizeShader;
  end;
end;
{ @end $4EB654 }

{ @scaffold TOSWShader_BeginUpdate }
procedure TOSWShader.BeginUpdate;
begin
  Inc(FShaderUpdateCount);
end;
{ @endscaffold TOSWShader_BeginUpdate }

{ @scaffold TOSWShader_EndUpdate }
procedure TOSWShader.EndUpdate;
begin
  Dec(FShaderUpdateCount);
  if FShaderUpdateCount = 0 then NotifyChange(Self);
end;
{ @endscaffold TOSWShader_EndUpdate }

{ @routine $4EB68C TOSWShader_DoInitialize }
procedure TOSWShader.DoInitialize;
begin
end;
{ @end $4EB68C }

{ @routine $4EB690 TOSWShader_DoFinalize }
procedure TOSWShader.DoFinalize;
begin
end;
{ @end $4EB690 }

{ @scaffold TOSWShader_GetShaderInitialized }
function TOSWShader.GetShaderInitialized: Boolean;
begin
  Result := FActivationHandle.Handle <> 0;
end;
{ @endscaffold TOSWShader_GetShaderInitialized }

{ @routine $4EB694 TOSWShader_InitializeShader }
procedure TOSWShader.InitializeShader;
begin
  if FActivationHandle.Handle = 0 then
  begin
    FActivationHandle.FOnAllocate := OnVirtualHandleAllocate;
    FActivationHandle.FOnDestroy := OnVirtualHandleDestroy;
    FActivationHandle.AllocateHandle;
    DoInitialize;
    FShaderInitialized := True;
  end;
end;
{ @end $4EB694 }

{ @routine $4EB6C8 TOSWShader_FinalizeShader }
procedure TOSWShader.FinalizeShader;
var
  ActivateContext: Boolean;
begin
  if FActivationHandle.Handle <> 0 then
    if FShaderInitialized then
    begin
      ActivateContext := not FActivationHandle.RenderingContext.GetActive;
      if ActivateContext then FActivationHandle.RenderingContext.Activate;
      try
        FShaderInitialized := False;
        DoFinalize;
      finally
        if ActivateContext then FActivationHandle.RenderingContext.Deactivate;
      end;
      FActivationHandle.DestroyHandle;
    end;
end;
{ @end $4EB6C8 }

{ @routine $4EB760 TOSWShader_Apply }
procedure TOSWShader.Apply(var Context: TRenderContextInfo; Sender: TObject);
begin
  if Enabled then
  begin
    if FActivationHandle.Handle = 0 then InitializeShader;
    DoApply(Context, Sender);
  end;
  FActive := True;
end;
{ @end $4EB760 }

{ @routine $4EB794 TOSWShader_UnApply }
function TOSWShader.UnApply(var Context: TRenderContextInfo): Boolean;
begin
  if Enabled then
  begin
    Result := DoUnApply(Context);
    if not Result then FActive := False;
  end
  else
  begin
    FActive := False;
    Result := False;
  end;
end;
{ @end $4EB794 }

{ @routine $4EB7B8 TOSWShader_IsEqual }
function TOSWShader.IsEqual(Shader: TOSWShader): Boolean;
begin
  Result := Self = Shader;
end;
{ @end $4EB7B8 }

{ @routine $4EB7C0 TOSWShader_SetGLState }
procedure TOSWShader.SetGLState(State: TOSWState);
begin
  glEnable(cOSWStateToGLEnum[State]);
end;
{ @end $4EB7C0 }

{ @routine $4EB7D4 TOSWShader_UnSetGLState }
procedure TOSWShader.UnSetGLState(State: TOSWState);
begin
  glDisable(cOSWStateToGLEnum[State]);
end;
{ @end $4EB7D4 }

{ @routine $4EB7E8 TOSWShader_MappingModeChanged }
procedure TOSWShader.MappingModeChanged(Value: Integer);
begin
end;
{ @end $4EB7E8 }

{ @routine $4EB7EC TOSWShader_OnVirtualHandleDestroy }
procedure TOSWShader.OnVirtualHandleDestroy(Sender: TOSWVirtualHandle; var Handle: Integer);
begin
  FinalizeShader;
  Handle := 0;
end;
{ @end $4EB7EC }

{ @routine $4EB7FC TOSWShader_OnVirtualHandleAllocate }
procedure TOSWShader.OnVirtualHandleAllocate(Sender: TOSWVirtualHandle; var Handle: Integer);
begin
  Handle := 1;
end;
{ @end $4EB7FC }

{ @routine $4EB804 TOSWShader_SetEnabled }
procedure TOSWShader.SetEnabled(Value: Boolean);
begin
  if Value <> FEnabled then
  begin
    FEnabled := Value;
  end;
end;
{ @end $4EB804 }

{ @routine $4EB810 TOSWShader_RegisterUser }
procedure TOSWShader.RegisterUser(User: TOSWLibMaterial);
begin
  if FUsers.IndexOf(User) < 0 then FUsers.Add(User);
end;
{ @end $4EB810 }

{ @routine $4EB834 TOSWShader_UnregisterUser }
procedure TOSWShader.UnregisterUser(User: TOSWLibMaterial);
begin
  if Assigned(FUsers) then FUsers.Remove(User);
end;
{ @end $4EB834 }

{ @routine $4EB844 TOSWMipmapControl_SetBaseLevel }
procedure TOSWMipmapControl.SetBaseLevel(Value: Integer);
begin
  if FBaseLevel <> Value then
  begin
    FBaseLevel := Value;
    FTexture.NotifyParamsChange;
  end;
end;
{ @end $4EB844 }

{ @routine $4EB858 TOSWMipmapControl_SetMaxLevel }
procedure TOSWMipmapControl.SetMaxLevel(Value: Integer);
begin
  if FMaxLevel <> Value then
  begin
    FMaxLevel := Value;
    FTexture.NotifyParamsChange;
  end;
end;
{ @end $4EB858 }

{ @routine $4EB86C TOSWMipmapControl_SetMinLOD }
procedure TOSWMipmapControl.SetMinLOD(Value: Single);
begin
  if FMinLOD <> Value then
  begin
    FMinLOD := Value;
    FTexture.NotifyParamsChange;
  end;
end;
{ @end $4EB86C }

{ @routine $4EB890 TOSWMipmapControl_SetMaxLOD }
procedure TOSWMipmapControl.SetMaxLOD(Value: Single);
begin
  if FMaxLOD <> Value then
  begin
    FMaxLOD := Value;
    FTexture.NotifyParamsChange;
  end;
end;
{ @end $4EB890 }

{ @routine $4EB8B4 TOSWMipmapControl_ResetParams }
procedure TOSWMipmapControl.ResetParams;
begin
  FBaseLevel := DefBaseLevel;
  FMaxLevel := DefMaxLevel;
  FMinLOD := DefMinLOD;
  FMaxLOD := DefMaxLOD;
end;
{ @end $4EB8B4 }

procedure TOSWMipmapControl.GetGLParams(Target: Cardinal);
begin
  glGetTexParameteriv(Target, $813C, FBaseLevel);
  glGetTexParameteriv(Target, $813D, FMaxLevel);
  glGetTexParameterfv(Target, $813A, FMinLOD);
  glGetTexParameterfv(Target, $813B, FMaxLOD);
end;

{ @routine $4EB8E4 TOSWMipmapControl_DefBaseLevel }
class function TOSWMipmapControl.DefBaseLevel: Integer;
begin
  Result := 0;
end;
{ @end $4EB8E4 }

{ @routine $4EB8E8 TOSWMipmapControl_DefMaxLevel }
class function TOSWMipmapControl.DefMaxLevel: Integer;
begin
  Result := 1000;
end;
{ @end $4EB8E8 }

{ @routine $4EB8F0 TOSWMipmapControl_DefMinLOD }
class function TOSWMipmapControl.DefMinLOD: Single;
begin
  Result := -1000;
end;
{ @end $4EB8F0 }

{ @routine $4EB900 TOSWMipmapControl_DefMaxLOD }
class function TOSWMipmapControl.DefMaxLOD: Single;
begin
  Result := 1000;
end;
{ @end $4EB900 }

class procedure TOSWMipmapControl.DefPrepareParams(Target: Cardinal);
begin
  glTexParameteri(Target, $813C, DefBaseLevel);
  glTexParameteri(Target, $813D, DefMaxLevel);
  glTexParameterf(Target, $813A, DefMinLOD);
  glTexParameterf(Target, $813B, DefMaxLOD);
end;

{ @routine $4EB910 TOSWMipmapControl_PrepareParams }
procedure TOSWMipmapControl.PrepareParams(Target: Cardinal);
begin
  if FTexture.IsMipMapped then
  begin
    glTexParameteri(Target, $813C, FBaseLevel);
    glTexParameteri(Target, $813D, FMaxLevel);
    glTexParameterf(Target, $813A, FMinLOD);
    glTexParameterf(Target, $813B, FMaxLOD);
  end;
end;
{ @end $4EB910 }

{ @routine $4EB960 TOSWMipmapControl_Create }
constructor TOSWMipmapControl.Create(Texture: TOSWTexture);
begin
  FTexture := Texture;
  ResetParams;
end;
{ @end $4EB960 }

function TOSWMipmapControl.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  Node.WriteAsInteger('BaseLevel', FBaseLevel);
  Node.WriteAsInteger('MaxLevel', FMaxLevel);
  Node.WriteAsSingle('MinLOD', FMinLOD);
  Node.WriteAsSingle('MaxLOD', FMaxLOD);
  Result := True;
end;

function TOSWMipmapControl.LoadFromStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not Assigned(Node) then Exit;
  FBaseLevel := Node.ReadAsInteger('BaseLevel', FBaseLevel);
  FMaxLevel := Node.ReadAsInteger('MaxLevel', FMaxLevel);
  FMinLOD := Node.ReadAsSingle('MinLOD', FMinLOD);
  FMaxLOD := Node.ReadAsSingle('MaxLOD', FMaxLOD);
  Result := True;
end;

{ @routine $4EB998 TOSWMipmapControl_Assign }
procedure TOSWMipmapControl.Assign(Source: TOSWMipmapControl);
begin
  if Assigned(Source) then
  begin
    FBaseLevel := Source.FBaseLevel;
    FMaxLevel := Source.FMaxLevel;
    FMinLOD := Source.FMinLOD;
    FMaxLOD := Source.FMaxLOD;
    FTexture.NotifyParamsChange;
  end;
end;
{ @end $4EB998 }

{ @routine $4EB9C0 TOSWTexture_Create }
constructor TOSWTexture.Create(AOwner: TPersistent);
begin
  inherited;
  FDisabled := True;
  FChanges := [tcImage, tcParams];
  FImage := TOSWPersistentImage.Create(Self);
  FImage.FOnTextureNeeded := DoOnTextureNeeded;
  FImageAlpha := tiaDefault;
  FImageBrightness := 1;
  FImageGamma := 1;
  FMagFilter := maLinear;
  FMinFilter := miLinearMipmapLinear;
  FFilteringQuality := tfIsotropic;
  FRequiredMemorySize := -1;
  TextureHandle := TOSWTextureHandle.Create;
  FMappingMode := tmmUser;
  FTextureWrapClampToBorder := False;
  OnAllocate := nil;
  FOnSetParams := nil;
  FOnApplyMapping := nil;
  FOnUnApplyMapping := nil;
  FOnLoadMatrix := nil;
  FUseTextureMatrix := False;
  FTextureMatrix := IdentityHmgMatrix;
  FEnvColor := TOSWColor.CreateInitialized(Self, clrTransparent);
  FNormalMapScale := 0.125;
  FMipmapControl := nil;
end;
{ @end $4EB9C0 }

{ @routine $4EBAE8 TOSWTexture_Destroy }
destructor TOSWTexture.Destroy;
begin
  FEnvColor.Free;
  FMapSCoordinates.Free;
  FMapTCoordinates.Free;
  FMapRCoordinates.Free;
  FMapQCoordinates.Free;
  DestroyHandles;
  TextureHandle.Free;
  FImage.Free;
  FMipmapControl.Free;
  inherited;
end;
{ @end $4EBAE8 }

{ @routine $4EBB5C TOSWTexture_Assign }
procedure TOSWTexture.Assign(Source: TPersistent);
begin
  if Assigned(Source) then
  begin
    if Source is TOSWTexture then
    begin
      if Source <> Self then
      with TOSWTexture(Source) do
      begin
        Self.FImageAlpha := FImageAlpha;
        Self.FTextureMode := FTextureMode;
        Self.FTextureWrap := FTextureWrap;
        Self.FTextureFormat := FTextureFormat;
        Self.FCompression := FCompression;
        Self.FMinFilter := FMinFilter;
        Self.FMagFilter := FMagFilter;
        Self.FMappingMode := FMappingMode;
        Self.GetMappingSCoordinates.Assign(GetMappingSCoordinates);
        Self.GetMappingTCoordinates.Assign(GetMappingTCoordinates);
        Self.FDisabled := FDisabled;
        Self.SetImage(FImage);
        Self.FChanges := [tcImage, tcParams];
        Self.FTextureWrapClampToBorder := FTextureWrapClampToBorder;
        Self.OnAllocate := OnAllocate;
        Self.FOnSetParams := FOnSetParams;
        Self.FOnApplyMapping := FOnApplyMapping;
        Self.FOnUnApplyMapping := FOnUnApplyMapping;
        Self.FOnLoadMatrix := FOnLoadMatrix;
        Self.FUseTextureMatrix := FUseTextureMatrix;
        Self.FTextureMatrix := FTextureMatrix;
        Self.FEnvColor.Assign(FEnvColor);
        Self.FNormalMapScale := FNormalMapScale;
        Self.SetMipmapControlEnabled(GetMipmapControlEnabled);
        if Self.StoreMipmapControl then Self.FMipmapControl.Assign(FMipmapControl);
      end;
    end
    else if Source is TGraphic then
      FImage.Assign(Source)
    else if Source is TPicture then
      FImage.Assign(TPicture(Source).Graphic)
    else
      inherited;
  end
  else
  begin
    FDisabled := True;
    SetImage(nil);
    FChanges := [tcImage, tcParams];
  end;
end;
{ @end $4EBB5C }

{ @routine $4EBD28 TOSWTexture_NotifyChange }
procedure TOSWTexture.NotifyChange(Sender: TObject);
begin
  if Assigned(FOwner) and (FOwner is TOSWTextureExItem) then
    TOSWTextureExItem(FOwner).NotifyChange(Sender);
end;
{ @end $4EBD28 }

{ @routine $4EBD54 TOSWTexture_NotifyImageChange }
procedure TOSWTexture.NotifyImageChange;
begin
  Include(FChanges, tcImage);
end;
{ @end $4EBD54 }

{ @routine $4EBD60 TOSWTexture_NotifyParamsChange }
procedure TOSWTexture.NotifyParamsChange;
begin
  Include(FChanges, tcParams);
end;
{ @end $4EBD60 }

{ @routine $4EBD6C TOSWTexture_StoreMipmapControl }
function TOSWTexture.StoreMipmapControl: Boolean;
begin
  Result := Assigned(FMipmapControl);
end;
{ @end $4EBD6C }

{ @routine $4EBD78 TOSWTexture_SetMipmapControlEnabled }
procedure TOSWTexture.SetMipmapControlEnabled(Value: Boolean);
begin
  if Value and not StoreMipmapControl then
  begin
    FMipmapControl := TOSWMipmapControl.Create(Self);
    NotifyParamsChange;
  end
  else if not Value and StoreMipmapControl then
  begin
    OSWCrossPlatform.FreeAndNil(FMipmapControl);
    NotifyParamsChange;
  end;
end;
{ @end $4EBD78 }

{ @routine $4EBDD0 TOSWTexture_GetMipmapControlEnabled }
function TOSWTexture.GetMipmapControlEnabled: Boolean;
begin
  Result := StoreMipmapControl;
end;
{ @end $4EBDD0 }

{ @routine $4EBDD8 TOSWTexture_SetMipmapControlBaseLevel }
procedure TOSWTexture.SetMipmapControlBaseLevel(Value: Integer);
begin
  if StoreMipmapControl then FMipmapControl.SetBaseLevel(Value);
end;
{ @end $4EBDD8 }

{ @routine $4EBDFC TOSWTexture_GetMipmapControlBaseLevel }
function TOSWTexture.GetMipmapControlBaseLevel: Integer;
begin
  if StoreMipmapControl then
    Result := FMipmapControl.FBaseLevel
  else
    Result := TOSWMipmapControl.DefBaseLevel;
end;
{ @end $4EBDFC }

{ @routine $4EBE24 TOSWTexture_SetMipmapControlMaxLevel }
procedure TOSWTexture.SetMipmapControlMaxLevel(Value: Integer);
begin
  if StoreMipmapControl then FMipmapControl.SetMaxLevel(Value);
end;
{ @end $4EBE24 }

{ @routine $4EBE48 TOSWTexture_GetMipmapControlMaxLevel }
function TOSWTexture.GetMipmapControlMaxLevel: Integer;
begin
  if StoreMipmapControl then
    Result := FMipmapControl.FMaxLevel
  else
    Result := TOSWMipmapControl.DefMaxLevel;
end;
{ @end $4EBE48 }

{ @routine $4EBE70 TOSWTexture_SetMipmapControlMinLOD }
procedure TOSWTexture.SetMipmapControlMinLOD(Value: Single);
begin
  if StoreMipmapControl then FMipmapControl.SetMinLOD(Value);
end;
{ @end $4EBE70 }

{ @routine $4EBE94 TOSWTexture_GetMipmapControlMinLOD }
function TOSWTexture.GetMipmapControlMinLOD: Single;
begin
  if StoreMipmapControl then
    Result := FMipmapControl.FMinLOD
  else
    Result := TOSWMipmapControl.DefMinLOD;
end;
{ @end $4EBE94 }

{ @routine $4EBEC8 TOSWTexture_SetMipmapControlMaxLOD }
procedure TOSWTexture.SetMipmapControlMaxLOD(Value: Single);
begin
  if StoreMipmapControl then FMipmapControl.SetMaxLOD(Value);
end;
{ @end $4EBEC8 }

{ @routine $4EBEEC TOSWTexture_GetMipmapControlMaxLOD }
function TOSWTexture.GetMipmapControlMaxLOD: Single;
begin
  if StoreMipmapControl then
    Result := FMipmapControl.FMaxLOD
  else
    Result := TOSWMipmapControl.DefMaxLOD;
end;
{ @end $4EBEEC }

{ @routine $4EBF20 TOSWTexture_SetImage }
procedure TOSWTexture.SetImage(Value: TOSWTextureImage);
type
  TImageClass = class of TOSWTextureImage;
begin
  if Assigned(Value) then
  begin
    if FImage.ClassType <> Value.ClassType then
    begin
      FImage.Free;
      FImage := TImageClass(Value.ClassType).Create(Self);
      FImage.FOnTextureNeeded := DoOnTextureNeeded;
    end;
    FImage.Assign(Value);
  end
  else
  begin
    FImage.Free;
    FImage := TOSWPersistentImage.Create(Self);
    FImage.FOnTextureNeeded := DoOnTextureNeeded;
  end;
end;
{ @end $4EBF20 }

{ @routine $4EBF9C TOSWTexture_SetImageClassName }
procedure TOSWTexture.SetImageClassName(const Value: AnsiString);
type
  TImageClass = class of TOSWTextureImage;
var
  ImageClass: TOSWTextureImageClass;
begin
  if (Value <> '') and (AnsiString(FImage.ClassName) <> Value) then
  begin
    ImageClass := FindOSWTextureImageClass(Value);
    if ImageClass <> nil then
    begin
      FImage.Free;
      FImage := TImageClass(ImageClass).Create(Self);
      FImage.FOnTextureNeeded := DoOnTextureNeeded;
      NotifyImageChange;
    end;
  end;
end;
{ @end $4EBF9C }

{ @routine $4EC040 TOSWTexture_GetImageClassName }
function TOSWTexture.GetImageClassName: AnsiString;
begin
  Result := FImage.ClassName;
end;
{ @end $4EC040 }

function TOSWTexture.TextureImageRequiredMemory: Integer;
const
  BytesPerPixel: array[tfRGB..High(TOSWTextureFormat)] of Integer =
    (3, 4, 2, 2, 1, 1, 2, 1, 3, 2, 3, 2, 1, 3);
var
  Format: TOSWTextureFormat;
begin
  if FRequiredMemorySize > 0 then Result := FRequiredMemorySize
  else
  begin
    if FTextureFormat = tfDefault then
      if vDefaultTextureFormat = Ord(tfDefault) then Format := tfRGBA
      else Format := TOSWTextureFormat(vDefaultTextureFormat)
    else Format := FTextureFormat;
    Result := BytesPerPixel[Format] * FImage.GetWidth * FImage.GetHeight;
  end;
end;

{ @routine $4EC06C TOSWTexture_SetImageAlpha }
procedure TOSWTexture.SetImageAlpha(Value: TOSWTextureImageAlpha);
begin
  if Value <> FImageAlpha then
  begin
    FImageAlpha := Value;
    NotifyImageChange;
  end;
end;
{ @end $4EC06C }

{ @routine $4EC07C TOSWTexture_SetImageBrightness }
procedure TOSWTexture.SetImageBrightness(Value: Single);
begin
  if FImageBrightness <> Value then
  begin
    FImageBrightness := Value;
    NotifyImageChange;
  end;
end;
{ @end $4EC07C }

{ @routine $4EC0A0 TOSWTexture_StoreBrightness }
function TOSWTexture.StoreBrightness: Boolean;
begin
  Result := FImageBrightness <> 1;
end;
{ @end $4EC0A0 }

{ @routine $4EC0B8 TOSWTexture_SetImageGamma }
procedure TOSWTexture.SetImageGamma(Value: Single);
begin
  if FImageGamma <> Value then
  begin
    FImageGamma := Value;
    NotifyImageChange;
  end;
end;
{ @end $4EC0B8 }

{ @routine $4EC0DC TOSWTexture_StoreGamma }
function TOSWTexture.StoreGamma: Boolean;
begin
  Result := FImageGamma <> 1;
end;
{ @end $4EC0DC }

{ @routine $4EC0F4 TOSWTexture_SetMagFilter }
procedure TOSWTexture.SetMagFilter(Value: TGLMagFilter);
begin
  if Value <> FMagFilter then
  begin
    FMagFilter := Value;
    NotifyParamsChange;
  end;
end;
{ @end $4EC0F4 }

{ @routine $4EC104 TOSWTexture_SetMinFilter }
procedure TOSWTexture.SetMinFilter(Value: TGLMinFilter);
var
  MipmapChanged: Boolean;
begin
  if Value <> FMinFilter then
  begin
    MipmapChanged := (Value > miLinear) <> (FMinFilter > miLinear);
    FMinFilter := Value;
    if MipmapChanged then
      NotifyImageChange
    else
      NotifyParamsChange;
  end;
end;
{ @end $4EC104 }

{ @routine $4EC114 TOSWTexture_SetTextureMode }
procedure TOSWTexture.SetTextureMode(Value: TOSWTextureMode);
begin
  if Value <> FTextureMode then
  begin
    FTextureMode := Value;
    NotifyParamsChange;
  end;
end;
{ @end $4EC114 }

{ @routine $4EC124 TOSWTexture_SetDisabled }
procedure TOSWTexture.SetDisabled(Value: Boolean);
begin
  if Value <> FDisabled then
  begin
    FDisabled := Value;
    if Assigned(FOwner) or ((FOwner is TOSWMaterial) or (FOwner is TOSWTextureExItem)) then
    begin
      if FOwner is TOSWMaterial then
        TOSWMaterial(FOwner).NotifyTexMapChange(Self);
      if FOwner is TOSWTextureExItem then
        TOSWTextureExItem(FOwner).NotifyTexMapChange(Self);
    end;
  end;
end;
{ @end $4EC124 }

{ @routine $4EC198 TOSWTexture_SetEnabled }
procedure TOSWTexture.SetEnabled(Value: Boolean);
begin
  SetDisabled(not Value);
end;
{ @end $4EC198 }

{ @routine $4EC1A4 TOSWTexture_GetEnabled }
function TOSWTexture.GetEnabled: Boolean;
begin
  Result := not FDisabled;
end;
{ @end $4EC1A4 }

{ @routine $4EC1AC TOSWTexture_SetEnvColor }
procedure TOSWTexture.SetEnvColor(Value: TOSWColor);
begin
  FEnvColor.Assign(Value);
  NotifyParamsChange;
end;
{ @end $4EC1AC }

{ @routine $4EC1C4 TOSWTexture_SetNormalMapScale }
procedure TOSWTexture.SetNormalMapScale(Value: Single);
begin
  if Value <> FNormalMapScale then
  begin
    FNormalMapScale := Value;
    if FTextureFormat = tfNormalMap then NotifyImageChange;
  end;
end;
{ @end $4EC1C4 }

{ @routine $4EC1F4 TOSWTexture_StoreNormalMapScale }
function TOSWTexture.StoreNormalMapScale: Boolean;
begin
  Result := FNormalMapScale <> 0.125;
end;
{ @end $4EC1F4 }

{ @routine $4EC210 TOSWTexture_SetTextureWrap }
procedure TOSWTexture.SetTextureWrap(Value: TOSWTextureWrap);
begin
  if Value <> FTextureWrap then
  begin
    FTextureWrap := Value;
    NotifyParamsChange;
  end;
end;
{ @end $4EC210 }

{ @scaffold TOSWTexture_SetTextureWrapClampToBorder }
procedure TOSWTexture.SetTextureWrapClampToBorder(const Value: Boolean);
begin
  if Value <> FTextureWrapClampToBorder then
  begin
    FTextureWrapClampToBorder := Value;
    NotifyParamsChange;
  end;
end;
{ @endscaffold TOSWTexture_SetTextureWrapClampToBorder }

{ @routine $4EC220 TOSWTexture_SetTextureFormat }
procedure TOSWTexture.SetTextureFormat(Value: TOSWTextureFormat);
begin
  if Value <> FTextureFormat then
  begin
    FTextureFormat := Value;
    NotifyImageChange;
  end;
end;
{ @end $4EC220 }

{ @routine $4EC230 TOSWTexture_SetCompression }
procedure TOSWTexture.SetCompression(Value: TOSWTextureCompression);
begin
  if Value <> FCompression then
  begin
    FCompression := Value;
    NotifyImageChange;
  end;
end;
{ @end $4EC230 }

{ @routine $4EC240 TOSWTexture_SetFilteringQuality }
procedure TOSWTexture.SetFilteringQuality(Value: TOSWTextureFilteringQuality);
begin
  if Value <> FFilteringQuality then
  begin
    FFilteringQuality := Value;
    NotifyParamsChange;
  end;
end;
{ @end $4EC240 }

{ @routine $4EC250 TOSWTexture_SetMappingMode }
procedure TOSWTexture.SetMappingMode(const Value: TOSWTextureMappingMode);
var
  MapChanged: Boolean;
begin
  if Value <> FMappingMode then
  begin
    MapChanged := ((Value = tmmUser) and (FMappingMode <> tmmUser)) or
      ((Value <> tmmUser) and (FMappingMode = tmmUser));
    FMappingMode := Value;
    if MapChanged then
    begin
      if Assigned(FOwner) and (FOwner is TOSWMaterial) then
        TOSWMaterial(FOwner).NotifyTexMapChange(Self);
    end;
  end;
end;
{ @end $4EC250 }

{ @routine $4EC2A0 TOSWTexture_GetMappingSCoordinates }
function TOSWTexture.GetMappingSCoordinates: TOSWCoordinates4;
begin
  if not Assigned(FMapSCoordinates) then
    FMapSCoordinates := TOSWCoordinates4.CreateInitialized(Self, XHmgVector, csVector);
  Result := FMapSCoordinates;
end;
{ @end $4EC2A0 }

{ @routine $4EC2C8 TOSWTexture_SetMappingSCoordinates }
procedure TOSWTexture.SetMappingSCoordinates(Value: TOSWCoordinates4);
begin
  GetMappingSCoordinates.Assign(Value);
end;
{ @end $4EC2C8 }

{ @routine $4EC2E0 TOSWTexture_GetMappingTCoordinates }
function TOSWTexture.GetMappingTCoordinates: TOSWCoordinates4;
begin
  if not Assigned(FMapTCoordinates) then
    FMapTCoordinates := TOSWCoordinates4.CreateInitialized(Self, YHmgVector, csVector);
  Result := FMapTCoordinates;
end;
{ @end $4EC2E0 }

{ @routine $4EC308 TOSWTexture_SetMappingTCoordinates }
procedure TOSWTexture.SetMappingTCoordinates(Value: TOSWCoordinates4);
begin
  GetMappingTCoordinates.Assign(Value);
end;
{ @end $4EC308 }

{ @routine $4EC320 TOSWTexture_GetMappingRCoordinates }
function TOSWTexture.GetMappingRCoordinates: TOSWCoordinates4;
begin
  if not Assigned(FMapRCoordinates) then
    FMapRCoordinates := TOSWCoordinates4.CreateInitialized(Self, ZHmgVector, csVector);
  Result := FMapRCoordinates;
end;
{ @end $4EC320 }

{ @routine $4EC348 TOSWTexture_SetMappingRCoordinates }
procedure TOSWTexture.SetMappingRCoordinates(Value: TOSWCoordinates4);
begin
  GetMappingRCoordinates.Assign(Value);
end;
{ @end $4EC348 }

{ @routine $4EC360 TOSWTexture_GetMappingQCoordinates }
function TOSWTexture.GetMappingQCoordinates: TOSWCoordinates4;
begin
  if not Assigned(FMapQCoordinates) then
    FMapQCoordinates := TOSWCoordinates4.CreateInitialized(Self, WHmgVector, csVector);
  Result := FMapQCoordinates;
end;
{ @end $4EC360 }

{ @routine $4EC388 TOSWTexture_SetMappingQCoordinates }
procedure TOSWTexture.SetMappingQCoordinates(Value: TOSWCoordinates4);
begin
  GetMappingQCoordinates.Assign(Value);
end;
{ @end $4EC388 }

{ @routine $4EC3A0 TOSWTexture_StoreImageClassName }
function TOSWTexture.StoreImageClassName: Boolean;
begin
  Result := FImage.ClassName <> TOSWPersistentImage.ClassName;
end;
{ @end $4EC3A0 }

{ @scaffold TOSWTexture_GetTextureMatrixLoading }
function TOSWTexture.GetTextureMatrixLoading: Boolean;
begin
  if Assigned(FOnLoadMatrix) then Result := False
  else Result := FUseTextureMatrix;
end;
{ @endscaffold TOSWTexture_GetTextureMatrixLoading }

{ @routine $4EC3E8 TOSWTexture_PrepareBuildList }
procedure TOSWTexture.PrepareBuildList;
begin
  GetHandle;
end;
{ @end $4EC3E8 }

{ @routine $4EC3F0 TOSWTexture_ApplyMappingMode }
procedure TOSWTexture.ApplyMappingMode(var RCI: TRenderContextInfo; TextureUnit: Integer);
begin
  if TextureUnit = 0 then RCI.States.SetTextureMappingMode(Ord(FMappingMode));
  if Assigned(FOnApplyMapping) then
    FOnApplyMapping
  else
    case FMappingMode of
      tmmUser: ;
      tmmObjectLinear:
        begin
          glTexGeni($2000, $2500, $2401);
          glTexGeni($2001, $2500, $2401);
          glTexGenfv($2000, $2501, @GetMappingSCoordinates.FCoords);
          glTexGenfv($2001, $2501, @GetMappingTCoordinates.FCoords);
          glEnable($0C60);
          glEnable($0C61);
        end;
      tmmEyeLinear:
        begin
          glTexGeni($2000, $2500, $2400);
          glTexGeni($2001, $2500, $2400);
          glTexGenfv($2000, $2502, @GetMappingSCoordinates.FCoords);
          glTexGenfv($2001, $2502, @GetMappingTCoordinates.FCoords);
          glEnable($0C60);
          glEnable($0C61);
        end;
      tmmSphere:
        begin
          glTexGeni($2000, $2500, $2402);
          glTexGeni($2001, $2500, $2402);
          glEnable($0C60);
          glEnable($0C61);
        end;
      tmmCubeMapReflection, tmmCubeMapCamera:
        if GL_ARB_texture_cube_map then
        begin
          glTexGeni($2000, $2500, $8512);
          glTexGeni($2001, $2500, $8512);
          glTexGeni($2002, $2500, $8512);
          glEnable($0C60);
          glEnable($0C61);
          glEnable($0C62);
        end;
      tmmCubeMapNormal, tmmCubeMapLight0:
        if GL_ARB_texture_cube_map then
        begin
          glTexGeni($2000, $2500, $8511);
          glTexGeni($2001, $2500, $8511);
          glTexGeni($2002, $2500, $8511);
          glEnable($0C60);
          glEnable($0C61);
          glEnable($0C62);
        end;
      tmmEyePlane:
        begin
          glTexGeni($2000, $2500, $2400);
          glTexGeni($2001, $2500, $2400);
          glTexGeni($2002, $2500, $2400);
          glTexGeni($2003, $2500, $2400);
          glTexGenfv($2000, $2502, @GetMappingSCoordinates.FCoords);
          glTexGenfv($2001, $2502, @GetMappingTCoordinates.FCoords);
          glTexGenfv($2002, $2502, @GetMappingRCoordinates.FCoords);
          glTexGenfv($2003, $2502, @GetMappingQCoordinates.FCoords);
          glEnable($0C60);
          glEnable($0C61);
          glEnable($0C62);
          glEnable($0C63);
        end;
    end;
end;
{ @end $4EC3F0 }

{ @routine $4EC738 TOSWTexture_UnApplyMappingMode }
procedure TOSWTexture.UnApplyMappingMode(var RCI: TRenderContextInfo; TextureUnit: Integer);
begin
  if TextureUnit = 0 then RCI.States.TextureMappingMode := 0;
  if Assigned(FOnUnApplyMapping) then
    FOnUnApplyMapping
  else if FMappingMode <> tmmUser then
  begin
    glDisable($0C60);
    glDisable($0C61);
    glDisable($0C62);
    glDisable($0C63);
  end;
end;
{ @end $4EC738 }

{ @routine $4EC794 TOSWTexture_Apply }
procedure TOSWTexture.Apply(var RCI: TRenderContextInfo);
var
  Matrix: TMatrix;
  Lights: TPersistentObjectList;
  {$IFDEF FPC}
  Target, TexHandle: Cardinal;
  {$ENDIF}
begin
  if not FDisabled then
  begin
    {$IFDEF FPC}
    Target := FImage.NativeTextureTarget;
    if (TextureHandle.Handle <> 0) and (FChanges = []) then
      TexHandle := TextureHandle.Handle
    else
      TexHandle := GetHandle;
    if Target = GL_TEXTURE_2D then
    begin
      RCI.States.SetGLState(stTexture2D);
      RCI.States.SetGLCurrentTexture(0, GL_TEXTURE_2D, TexHandle);
      if Assigned(FOnLoadMatrix) then
      begin
        glMatrixMode($1702);
        FOnLoadMatrix;
        glMatrixMode($1700);
      end
      else if FUseTextureMatrix then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode($1700);
      end;
    end
    else if Target = $84F5 then
    begin
      RCI.States.SetGLState(stTextureRect);
      RCI.States.SetGLCurrentTexture(0, $84F5, TexHandle);
      if Assigned(FOnLoadMatrix) then
      begin
        glMatrixMode($1702);
        FOnLoadMatrix;
        glMatrixMode($1700);
      end
      else if FUseTextureMatrix then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode($1700);
      end;
    end
    else if GL_ARB_texture_cube_map then
    begin
      RCI.States.SetGLState(stTextureCubeMap);
      RCI.States.SetGLCurrentTexture(0, $8513, TexHandle);
      glMatrixMode($1702);
      if Assigned(FOnLoadMatrix) then
        FOnLoadMatrix
      else if FUseTextureMatrix then
        glLoadMatrixf(@FTextureMatrix)
      else
        case FMappingMode of
          tmmCubeMapReflection, tmmCubeMapNormal:
            begin
              Matrix := RCI.ViewMatrix^;
              NormalizeMatrix(Matrix);
              if GL_ARB_transpose_matrix then
                glLoadTransposeMatrixfARB(@Matrix)
              else
              begin
                TransposeMatrix(Matrix);
                glLoadMatrixf(@Matrix);
              end;
            end;
          tmmCubeMapLight0:
            begin
              Lights := TOSWScene(RCI.Scene).Lights;
              if Lights.Count > 0 then
              begin
                Matrix := TOSWLightSource(Lights[0]).AbsoluteMatrix;
                NormalizeMatrix(Matrix);
                if GL_ARB_transpose_matrix then
                  glLoadTransposeMatrixfARB(@Matrix)
                else
                begin
                  TransposeMatrix(Matrix);
                  glLoadMatrixf(@Matrix);
                end;
                Matrix := RCI.ViewMatrix^;
                NormalizeMatrix(Matrix);
                TransposeMatrix(Matrix);
                glMultMatrixf(@Matrix);
              end;
            end;
          tmmCubeMapCamera:
            begin
              Matrix[0] := VectorCrossProduct(RCI.CameraUp, RCI.CameraDirection);
              Matrix[1] := VectorNegate(RCI.CameraDirection);
              Matrix[2] := RCI.CameraUp;
              Matrix[3] := WHmgPoint;
              if GL_ARB_transpose_matrix then
                glLoadTransposeMatrixfARB(@Matrix)
              else
              begin
                TransposeMatrix(Matrix);
                glLoadMatrixf(@Matrix);
              end;
              Matrix := RCI.ViewMatrix^;
              NormalizeMatrix(Matrix);
              TransposeMatrix(Matrix);
              glMultMatrixf(@Matrix);
            end;
        end;
      glMatrixMode($1700);
    end;
    if not (stagMultiTextured in RCI.States.ShaderOptions) then
      glTexEnvi($2300, $2200, TextureEnvironmentModes[Ord(FTextureMode)]);
    if FTextureMode = tmBlend then
      glTexEnvfv($2300, $2201, @FEnvColor.Channels);
    if (RCI.States.FTextureMappingMode <> Ord(FMappingMode)) or Assigned(FOnApplyMapping) or (FMappingMode <> tmmUser) then
      ApplyMappingMode(RCI, 0);
    xglMapTexCoordToMain;
    {$ELSE}
    if FImage.NativeTextureTarget = GL_TEXTURE_2D then
    begin
      RCI.States.SetGLState(stTexture2D);
      RCI.States.SetGLCurrentTexture(0, GL_TEXTURE_2D, GetHandle);
      if Assigned(FOnLoadMatrix) then
      begin
        glMatrixMode($1702);
        FOnLoadMatrix;
        glMatrixMode($1700);
      end
      else if FUseTextureMatrix then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode($1700);
      end;
    end
    else if FImage.NativeTextureTarget = $84F5 then
    begin
      RCI.States.SetGLState(stTextureRect);
      RCI.States.SetGLCurrentTexture(0, $84F5, GetHandle);
      if Assigned(FOnLoadMatrix) then
      begin
        glMatrixMode($1702);
        FOnLoadMatrix;
        glMatrixMode($1700);
      end
      else if FUseTextureMatrix then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode($1700);
      end;
    end
    else if GL_ARB_texture_cube_map then
    begin
      RCI.States.SetGLState(stTextureCubeMap);
      RCI.States.SetGLCurrentTexture(0, $8513, GetHandle);
      glMatrixMode($1702);
      if Assigned(FOnLoadMatrix) then
        FOnLoadMatrix
      else if FUseTextureMatrix then
        glLoadMatrixf(@FTextureMatrix)
      else
        case FMappingMode of
          tmmCubeMapReflection, tmmCubeMapNormal:
            begin
              Matrix := RCI.ViewMatrix^;
              NormalizeMatrix(Matrix);
              if GL_ARB_transpose_matrix then
                glLoadTransposeMatrixfARB(@Matrix)
              else
              begin
                TransposeMatrix(Matrix);
                glLoadMatrixf(@Matrix);
              end;
            end;
          tmmCubeMapLight0:
            begin
              Lights := TOSWScene(RCI.Scene).Lights;
              if Lights.Count > 0 then
              begin
                Matrix := TOSWLightSource(Lights[0]).AbsoluteMatrix;
                NormalizeMatrix(Matrix);
                if GL_ARB_transpose_matrix then
                  glLoadTransposeMatrixfARB(@Matrix)
                else
                begin
                  TransposeMatrix(Matrix);
                  glLoadMatrixf(@Matrix);
                end;
                Matrix := RCI.ViewMatrix^;
                NormalizeMatrix(Matrix);
                TransposeMatrix(Matrix);
                glMultMatrixf(@Matrix);
              end;
            end;
          tmmCubeMapCamera:
            begin
              Matrix[0] := VectorCrossProduct(RCI.CameraUp, RCI.CameraDirection);
              Matrix[1] := VectorNegate(RCI.CameraDirection);
              Matrix[2] := RCI.CameraUp;
              Matrix[3] := WHmgPoint;
              if GL_ARB_transpose_matrix then
                glLoadTransposeMatrixfARB(@Matrix)
              else
              begin
                TransposeMatrix(Matrix);
                glLoadMatrixf(@Matrix);
              end;
              Matrix := RCI.ViewMatrix^;
              NormalizeMatrix(Matrix);
              TransposeMatrix(Matrix);
              glMultMatrixf(@Matrix);
            end;
        end;
      glMatrixMode($1700);
    end;
    glTexEnvi($2300, $2200, TextureEnvironmentModes[Ord(FTextureMode)]);
    glTexEnvfv($2300, $2201, FEnvColor.AsAddress);
    ApplyMappingMode(RCI, 0);
    xglMapTexCoordToMain;
    {$ENDIF}
  end
  else
  begin
    RCI.States.UnSetGLState(stTexture2D);
    RCI.States.UnSetGLState(stTextureRect);
    xglMapTexCoordToMain;
  end;
end;
{ @end $4EC794 }

{ @routine $4ECB24 TOSWTexture_UnApply }
procedure TOSWTexture.UnApply(var RCI: TRenderContextInfo);
begin
  if not FDisabled then
  begin
    if stTextureCubeMap in RCI.States.EnabledStates then
    begin
      RCI.States.UnSetGLState(stTextureCubeMap);
      glMatrixMode($1702);
      glLoadIdentity;
      glMatrixMode($1700);
    end
    else
    begin
      if Assigned(FOnLoadMatrix) or FUseTextureMatrix then
      begin
        glMatrixMode($1702);
        glLoadIdentity;
        glMatrixMode($1700);
      end;
      if stTexture2D in RCI.States.EnabledStates then
        RCI.States.UnSetGLState(stTexture2D)
      else
        RCI.States.UnSetGLState(stTextureRect);
    end;
    {$IFDEF FPC}
    if (RCI.States.FTextureMappingMode <> 0) or Assigned(FOnUnApplyMapping) or (FMappingMode <> tmmUser) then
      UnApplyMappingMode(RCI, 0);
    {$ELSE}
    UnApplyMappingMode(RCI, 0);
    {$ENDIF}
  end;
end;
{ @end $4ECB24 }

{ @routine $4ECBB8 TOSWTexture_ApplyAsTexture2 }
procedure TOSWTexture.ApplyAsTexture2(var RCI: TRenderContextInfo; LibMaterial: TOSWLibMaterial);
begin
  ApplyAsTextureN(2, RCI, LibMaterial);
end;
{ @end $4ECBB8 }

{ @routine $4ECBC8 TOSWTexture_UnApplyAsTexture2 }
procedure TOSWTexture.UnApplyAsTexture2(var RCI: TRenderContextInfo; LibMaterial: TOSWLibMaterial);
begin
  UnApplyAsTextureN(2, RCI, LibMaterial);
end;
{ @end $4ECBC8 }

{ @routine $4ECBD8 TOSWTexture_ApplyAsTextureN }
procedure TOSWTexture.ApplyAsTextureN(Index: Integer; var RCI: TRenderContextInfo; LibMaterial: TOSWLibMaterial);
var
  Lights: TPersistentObjectList;
  Matrix: TMatrix;
  {$IFDEF FPC}
  Target, TexHandle: Cardinal;
  {$ENDIF}
begin
  if not FDisabled then
  begin
    {$IFDEF FPC}
    Target := FImage.NativeTextureTarget;
    glActiveTextureARB($84C0 + Index - 1);
    if (TextureHandle.Handle <> 0) and (FChanges = []) then
      TexHandle := TextureHandle.Handle
    else
      TexHandle := GetHandle;
    if Target = GL_TEXTURE_2D then
    begin
      glEnable(Target);
      RCI.States.SetGLCurrentTexture(Index - 1, Target, TexHandle);
      if Assigned(FOnLoadMatrix) then
      begin
        glMatrixMode($1702);
        FOnLoadMatrix;
        glMatrixMode($1700);
      end
      else if FUseTextureMatrix then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode($1700);
      end
      else if Assigned(LibMaterial) and not LibMaterial.FTextureMatrixIdentity then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@LibMaterial.FTextureMatrix);
        glMatrixMode($1700);
      end;
    end
    else if Target = $84F5 then
    begin
      glEnable(Target);
      RCI.States.SetGLCurrentTexture(Index - 1, Target, TexHandle);
      if Assigned(FOnLoadMatrix) then
      begin
        glMatrixMode($1702);
        FOnLoadMatrix;
        glMatrixMode($1700);
      end
      else if FUseTextureMatrix then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode($1700);
      end
      else if Assigned(LibMaterial) and not LibMaterial.FTextureMatrixIdentity then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@LibMaterial.FTextureMatrix);
        glMatrixMode($1700);
      end;
    end
    else if GL_ARB_texture_cube_map then
    begin
      glEnable(Target);
      RCI.States.SetGLCurrentTexture(Index - 1, Target, TexHandle);
      glMatrixMode($1702);
      if Assigned(FOnLoadMatrix) then
        FOnLoadMatrix
      else if FUseTextureMatrix then
        glLoadMatrixf(@FTextureMatrix)
      else
        case FMappingMode of
          tmmCubeMapReflection, tmmCubeMapNormal:
            begin
              Matrix := RCI.ViewMatrix^;
              NormalizeMatrix(Matrix);
              if GL_ARB_transpose_matrix then
                glLoadTransposeMatrixfARB(@Matrix)
              else
              begin
                TransposeMatrix(Matrix);
                glLoadMatrixf(@Matrix);
              end;
            end;
          tmmCubeMapLight0:
            begin
              Lights := TOSWScene(RCI.Scene).Lights;
              if Lights.Count > 0 then
              begin
                Matrix := TOSWLightSource(Lights[0]).AbsoluteMatrix;
                NormalizeMatrix(Matrix);
                if GL_ARB_transpose_matrix then
                  glLoadTransposeMatrixfARB(@Matrix)
                else
                begin
                  TransposeMatrix(Matrix);
                  glLoadMatrixf(@Matrix);
                end;
                Matrix := RCI.ViewMatrix^;
                NormalizeMatrix(Matrix);
                TransposeMatrix(Matrix);
                glMultMatrixf(@Matrix);
              end;
            end;
          tmmCubeMapCamera:
            begin
              Matrix[0] := VectorCrossProduct(RCI.CameraUp, RCI.CameraDirection);
              Matrix[1] := VectorNegate(RCI.CameraDirection);
              Matrix[2] := RCI.CameraUp;
              Matrix[3] := WHmgPoint;
              if GL_ARB_transpose_matrix then
                glLoadTransposeMatrixfARB(@Matrix)
              else
              begin
                TransposeMatrix(Matrix);
                glLoadMatrixf(@Matrix);
              end;
              Matrix := RCI.ViewMatrix^;
              NormalizeMatrix(Matrix);
              TransposeMatrix(Matrix);
              glMultMatrixf(@Matrix);
            end;
        end;
      glMatrixMode($1700);
    end;
    if not (stagMultiTextured in RCI.States.ShaderOptions) then
      glTexEnvi($2300, $2200, TextureEnvironmentModes[Ord(FTextureMode)]);
    if FTextureMode = tmBlend then
      glTexEnvfv($2300, $2201, @FEnvColor.Channels);
    if Assigned(FOnApplyMapping) or (FMappingMode <> tmmUser) or (Index = 0) then
      ApplyMappingMode(RCI, Index);
    glActiveTextureARB($84C0);
    {$ELSE}
    glActiveTextureARB($84C0 + Index - 1);
    if FImage.NativeTextureTarget = GL_TEXTURE_2D then
    begin
      glEnable(FImage.NativeTextureTarget);
      RCI.States.SetGLCurrentTexture(Index - 1, FImage.NativeTextureTarget, GetHandle);
      if Assigned(FOnLoadMatrix) then
      begin
        glMatrixMode($1702);
        FOnLoadMatrix;
        glMatrixMode($1700);
      end
      else if FUseTextureMatrix then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode($1700);
      end
      else if Assigned(LibMaterial) and not LibMaterial.FTextureMatrixIdentity then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@LibMaterial.FTextureMatrix);
        glMatrixMode($1700);
      end;
    end
    else if FImage.NativeTextureTarget = $84F5 then
    begin
      glEnable(FImage.NativeTextureTarget);
      RCI.States.SetGLCurrentTexture(Index - 1, FImage.NativeTextureTarget, GetHandle);
      if Assigned(FOnLoadMatrix) then
      begin
        glMatrixMode($1702);
        FOnLoadMatrix;
        glMatrixMode($1700);
      end
      else if FUseTextureMatrix then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode($1700);
      end
      else if Assigned(LibMaterial) and not LibMaterial.FTextureMatrixIdentity then
      begin
        glMatrixMode($1702);
        glLoadMatrixf(@LibMaterial.FTextureMatrix);
        glMatrixMode($1700);
      end;
    end
    else if GL_ARB_texture_cube_map then
    begin
      glEnable(FImage.NativeTextureTarget);
      RCI.States.SetGLCurrentTexture(Index - 1, FImage.NativeTextureTarget, GetHandle);
      glMatrixMode($1702);
      if Assigned(FOnLoadMatrix) then
        FOnLoadMatrix
      else if FUseTextureMatrix then
        glLoadMatrixf(@FTextureMatrix)
      else
        case FMappingMode of
          tmmCubeMapReflection, tmmCubeMapNormal:
            begin
              Matrix := RCI.ViewMatrix^;
              NormalizeMatrix(Matrix);
              if GL_ARB_transpose_matrix then
                glLoadTransposeMatrixfARB(@Matrix)
              else
              begin
                TransposeMatrix(Matrix);
                glLoadMatrixf(@Matrix);
              end;
            end;
          tmmCubeMapLight0:
            begin
              Lights := TOSWScene(RCI.Scene).Lights;
              if Lights.Count > 0 then
              begin
                Matrix := TOSWLightSource(Lights[0]).AbsoluteMatrix;
                NormalizeMatrix(Matrix);
                if GL_ARB_transpose_matrix then
                  glLoadTransposeMatrixfARB(@Matrix)
                else
                begin
                  TransposeMatrix(Matrix);
                  glLoadMatrixf(@Matrix);
                end;
                Matrix := RCI.ViewMatrix^;
                NormalizeMatrix(Matrix);
                TransposeMatrix(Matrix);
                glMultMatrixf(@Matrix);
              end;
            end;
          tmmCubeMapCamera:
            begin
              Matrix[0] := VectorCrossProduct(RCI.CameraUp, RCI.CameraDirection);
              Matrix[1] := VectorNegate(RCI.CameraDirection);
              Matrix[2] := RCI.CameraUp;
              Matrix[3] := WHmgPoint;
              if GL_ARB_transpose_matrix then
                glLoadTransposeMatrixfARB(@Matrix)
              else
              begin
                TransposeMatrix(Matrix);
                glLoadMatrixf(@Matrix);
              end;
              Matrix := RCI.ViewMatrix^;
              NormalizeMatrix(Matrix);
              TransposeMatrix(Matrix);
              glMultMatrixf(@Matrix);
            end;
        end;
      glMatrixMode($1700);
    end;
    glTexEnvi($2300, $2200, TextureEnvironmentModes[Ord(FTextureMode)]);
    glTexEnvfv($2300, $2201, FEnvColor.AsAddress);
    ApplyMappingMode(RCI, Index);
    glActiveTextureARB($84C0);
    {$ENDIF}
  end;
end;
{ @end $4ECBD8 }

{ @routine $4ED028 TOSWTexture_UnApplyAsTextureN }
procedure TOSWTexture.UnApplyAsTextureN(Index: Integer; var RCI: TRenderContextInfo; LibMaterial: TOSWLibMaterial);
{$IFDEF FPC}
var
  Target: Cardinal;
{$ENDIF}
begin
  if not FDisabled then
  begin
    {$IFDEF FPC}
    Target := FImage.NativeTextureTarget;
    glActiveTextureARB($84C0 + Index - 1);
    if Assigned(FOnUnApplyMapping) or (FMappingMode <> tmmUser) or (Index = 0) then
      UnApplyMappingMode(RCI, Index);
    if ((Target <> GL_TEXTURE_2D) and (Target <> $84F5))
      or (Assigned(LibMaterial) and not LibMaterial.FTextureMatrixIdentity)
      or Assigned(FOnLoadMatrix) or FUseTextureMatrix then
    begin
      glMatrixMode($1702);
      glLoadIdentity;
      glMatrixMode($1700);
    end;
    glDisable(Target);
    glActiveTextureARB($84C0);
    {$ELSE}
    glActiveTextureARB($84C0 + Index - 1);
    UnApplyMappingMode(RCI, Index);
    if (FImage.NativeTextureTarget <> GL_TEXTURE_2D) and (FImage.NativeTextureTarget <> $84F5)
      or (Assigned(LibMaterial) and not LibMaterial.FTextureMatrixIdentity)
      or Assigned(FOnLoadMatrix) or FUseTextureMatrix then
    begin
      glMatrixMode($1702);
      glLoadIdentity;
      glMatrixMode($1700);
    end;
    glDisable(FImage.NativeTextureTarget);
    glActiveTextureARB($84C0);
    {$ENDIF}
  end;
end;
{ @end $4ED028 }

{ @routine $4ED0D8 TOSWTexture_AllocateHandle }
function TOSWTexture.AllocateHandle: Cardinal;
var
  Target: Cardinal;
begin
  if TextureHandle.Handle = 0 then
  begin
    TextureHandle.AllocateHandle;
    if TextureHandle.Handle = 0 then
    begin
      Result := 0;
      Exit;
    end;
  end;
  Target := FImage.NativeTextureTarget;
  if (Target <> $8513) or GL_ARB_texture_cube_map then
  begin
    glBindTexture(Target, TextureHandle.Handle);
    PrepareParams(Target);
  end;
  Result := TextureHandle.Handle;
  FChanges := [];
end;
{ @end $4ED0D8 }

{ @routine $4ED140 TOSWTexture_IsHandleAllocated }
function TOSWTexture.IsHandleAllocated: Boolean;
begin
  Result := TextureHandle.Handle <> 0;
end;
{ @end $4ED140 }

{ @routine $4ED14C TOSWTexture_GetHandle }
function TOSWTexture.GetHandle: Cardinal;
const
  GL_TEXTURE_CUBE_MAP = $8513;
  GL_TEXTURE_CUBE_MAP_POSITIVE_X = $8515;
  GL_TEXTURE_CUBE_MAP_NEGATIVE_Z = $851A;
var
  CubeFace, Target: Cardinal;
  ImageSize: Integer;
  Face: TOSWCubeMapTarget;
  ValidSize, NeedImage: Boolean;
  CubeImage: TOSWCubeMapImage;
begin
  if (TextureHandle.Handle = 0) or (FChanges <> []) then
  begin
    NeedImage := (TextureHandle.Handle = 0) or (tcImage in FChanges);
    if AllocateHandle = 0 then
    begin
      Result := 0;
      Exit;
    end;
    if NeedImage then
    begin
      Target := FImage.NativeTextureTarget;
      if (Target <> GL_TEXTURE_CUBE_MAP) or GL_ARB_texture_cube_map then
      begin
        if Target = GL_TEXTURE_CUBE_MAP then
        begin
          CubeImage := FImage as TOSWCubeMapImage;
          ImageSize := CubeImage.Picture[cmtPX].Width;
          ValidSize := ImageSize > 0;
          if ValidSize then
            for Face := cmtPX to cmtNZ do
              with CubeImage.Picture[Face] do
              begin
                ValidSize := (Width = ImageSize) and (Height = ImageSize);
                if not ValidSize then Break;
              end;
          if ValidSize then
            for CubeFace := GL_TEXTURE_CUBE_MAP_POSITIVE_X to GL_TEXTURE_CUBE_MAP_NEGATIVE_Z do
              PrepareImage(CubeFace);
        end
        else
          PrepareImage(Target);
      end;
    end;
  end;
  Result := TextureHandle.Handle;
end;
{ @end $4ED14C }

{ @routine $4ED22C TOSWTexture_DestroyHandles }
procedure TOSWTexture.DestroyHandles;
begin
  TextureHandle.DestroyHandle;
  FChanges := [tcImage, tcParams];
  FRequiredMemorySize := -1;
end;
{ @end $4ED22C }

{ @routine $4ED24C TOSWTexture_IsFloatType }
function TOSWTexture.IsFloatType: Boolean;
begin
  Result := FTextureFormat in [tfRGBAFloat16, tfRGBAFloat32];
end;
{ @end $4ED24C }

{ @routine $4ED258 TOSWTexture_IsDepthType }
function TOSWTexture.IsDepthType: Boolean;
begin
  Result := FTextureFormat in [tfDepth, tfDepth16, tfDepth24];
end;
{ @end $4ED258 }

{ @routine $4ED264 TOSWTexture_IsDDSType }
function TOSWTexture.IsDDSType: Boolean;
begin
  Result := FImage.GetDDSImage32(FImage.NativeTextureTarget) <> nil;
end;
{ @end $4ED264 }

{ @routine $4ED284 TOSWTexture_IsMipMapped }
function TOSWTexture.IsMipMapped: Boolean;
begin
  Result := FMinFilter > miLinear;
end;
{ @end $4ED284 }

{ @routine $4ED28C TOSWTexture_OpenGLTextureFormat }
function TOSWTexture.OpenGLTextureFormat: Integer;
const
  TextureInternalFormats: array[1..14] of Integer = ($8051, $8058, $8050, $8056, $803C, $8040, $8045, $804B, $1902, $81A5, $81A6, $8051, $881A, $8814); // @addr $8F5AD8
  CompressedTextureFormats: array[1..14] of Integer = ($84ED, $84EE, $84ED, $84EE, $84E9, $84EA, $84EB, $84EC, $1902, $81A5, $81A6, $84ED, 0, 0); // @addr $8F5B10
var
  Compression: TOSWTextureCompression;
  Format: TOSWTextureFormat;
begin
  if FTextureFormat = tfDefault then
  begin
    if vDefaultTextureFormat = Ord(tfDefault) then Format := tfRGBA
    else Format := TOSWTextureFormat(vDefaultTextureFormat);
  end
  else Format := FTextureFormat;
  if GL_ARB_texture_compression then
  begin
    if FCompression = tcDefault then
    begin
      if vDefaultTextureCompression = Ord(tcDefault) then Compression := tcNone
      else Compression := TOSWTextureCompression(vDefaultTextureCompression);
    end
    else Compression := FCompression;
  end
  else Compression := tcNone;
  if IsFloatType or IsDepthType then Compression := tcNone;
  if Compression <> tcNone then
  begin
    case Compression of
      tcStandard: glHint($84EF, $1100);
      tcHighQuality: glHint($84EF, $1102);
      tcHighSpeed: glHint($84EF, $1101);
    end;
    Result := CompressedTextureFormats[Ord(Format)];
  end
  else
    Result := TextureInternalFormats[Ord(Format)];
  if IsFloatType and not (GL_ATI_texture_float or GL_ARB_texture_float) then
    case Format of
      tfRGBAFloat16: Result := $888A;
      tfRGBAFloat32: Result := $888B;
    end;
end;
{ @end $4ED28C }

{ @routine $4ED38C TOSWTexture_PrepareImage }
procedure TOSWTexture.PrepareImage(Target: Cardinal);
const
  GL_TEXTURE_CUBE_MAP_POSITIVE_X = $8515;
  GL_TEXTURE_CUBE_MAP_NEGATIVE_Z = $851A;
  GL_TEXTURE_COMPRESSED_IMAGE_SIZE = $86A0;
var
  Bitmap: TOSWBitmap32;
  InternalFormat: Integer;
begin
  if Assigned(OnAllocate) then
  begin
    OnAllocate(Self, Target);
    Exit;
  end;
  if IsDDSType then
  begin
    FImage.GetDDSImage32(FImage.NativeTextureTarget).RegisterAsOpenGLTexture(FImage.NativeTextureTarget);
    FTextureWidth := FImage.GetWidth;
    FTextureHeight := FImage.GetHeight;
    Exit;
  end;
  InternalFormat := OpenGLTextureFormat;
  if IsDepthType then
  begin
    glCopyTexImage2D(GL_TEXTURE_2D, 0, InternalFormat, 0, 0, FImage.GetWidth, FImage.GetHeight, 0);
    FTextureWidth := FImage.GetWidth;
    FTextureHeight := FImage.GetHeight;
    Exit;
  end;
  Bitmap := FImage.GetBitmap32(Target);
  if (Bitmap = nil) or Bitmap.IsEmpty then Exit;
  if FTextureFormat = tfNormalMap then
    Bitmap.GrayScaleToNormalMap(FNormalMapScale, FTextureWrap in [twBoth, twHorizontal], FTextureWrap in [twBoth, twVertical]);
  case FImageAlpha of
    tiaDefault: ;
    tiaAlphaFromIntensity: Bitmap.SetAlphaFromIntensity;
    tiaSuperBlackTransparent: Bitmap.SetAlphaTransparentForColor(0);
    tiaLuminance: Bitmap.SetAlphaFromIntensity;
    tiaLuminanceSqrt:
      begin
        Bitmap.SetAlphaFromIntensity;
        Bitmap.SqrtAlpha;
      end;
    tiaOpaque: Bitmap.SetAlphaToValue(255);
    tiaTopLeftPointColorTransparent: Bitmap.SetAlphaTransparentForColor(POSWPixel32Array(Bitmap.FData)^[0]);
    tiaInverseLuminance:
      begin
        Bitmap.SetAlphaFromIntensity;
        Bitmap.InvertAlpha;
      end;
    tiaInverseLuminanceSqrt:
      begin
        Bitmap.SetAlphaFromIntensity;
        Bitmap.SqrtAlpha;
        Bitmap.InvertAlpha;
      end;
  end;
  if FImageBrightness <> 1 then Bitmap.BrightnessCorrection(FImageBrightness);
  if FImageGamma <> 1 then Bitmap.GammaCorrection(FImageGamma);
  CheckOpenGLError;
  try
    Bitmap.RegisterAsOpenGLTexture(Target, FMinFilter, InternalFormat, FTextureWidth, FTextureHeight);
    if (Target < GL_TEXTURE_CUBE_MAP_POSITIVE_X) or (Target > GL_TEXTURE_CUBE_MAP_NEGATIVE_Z) then
      glGetTexLevelParameteriv(Target, 0, GL_TEXTURE_COMPRESSED_IMAGE_SIZE, FRequiredMemorySize);
  except
  end;
  if glGetError <> 0 then FRequiredMemorySize := -1;
  ClearGLError;
  FImage.ReleaseBitmap32;
end;
{ @end $4ED38C }

{ @scaffold TOSWTexture_PrepareTextureFilter }
procedure TOSWTexture.PrepareTextureFilter(Target: Cardinal);
const
  TextureMagFilters: array[0..1] of Integer = ($2600, $2601);
  TextureMinFilters: array[0..5] of Integer = ($2600, $2601, $2700, $2701, $2702, $2703);
begin
  glTexParameteri(Target, $2801, TextureMinFilters[Ord(FMinFilter)]);
  glTexParameteri(Target, $2800, TextureMagFilters[Ord(FMagFilter)]);
end;
{ @endscaffold TOSWTexture_PrepareTextureFilter }

{ @routine $4ED658 TOSWTexture_PrepareParams }
procedure TOSWTexture.PrepareParams(Target: Cardinal);
const
  TextureEdgeWrapS: array[0..3] of Integer = ($2901, $812F, $812F, $2901); // @addr $8F5B48
  TextureEdgeWrapT: array[0..3] of Integer = ($2901, $812F, $2901, $812F); // @addr $8F5B58
  TextureBorderWrapS: array[0..3] of Integer = ($2901, $812D, $812D, $2901); // @addr $8F5B68
  TextureBorderWrapT: array[0..3] of Integer = ($2901, $812D, $2901, $812D); // @addr $8F5B78
  TextureWrapS: array[0..3] of Integer = ($2901, $2900, $2900, $2901); // @addr $8F5B88
  TextureWrapT: array[0..3] of Integer = ($2901, $2900, $2901, $2900); // @addr $8F5B98
  TextureMagFilters: array[0..1] of Integer = ($2600, $2601); // @addr $8F5BA8
  TextureMinFilters: array[0..5] of Integer = ($2600, $2601, $2700, $2701, $2702, $2703); // @addr $8F5BB0
  TextureAnisotropy: array[1..5] of Integer = (1, 2, 4, 8, 16); // @addr $8F5BC8
begin
  if Assigned(FOnSetParams) then
    FOnSetParams(Self, Target)
  else
  begin
    glHint($0C50, $1102);
    glPixelStorei($0CF5, 4);
    glPixelStorei($0CF2, 0);
    glPixelStorei($0CF3, 0);
    glPixelStorei($0CF4, 0);
    if IsFloatType then
    begin
      glTexParameteri(Target, $2802, $812F);
      glTexParameteri(Target, $2803, $812F);
      if (GL_ATI_texture_float or GL_ARB_texture_float) and (FTextureFormat = tfRGBAFloat16) then
      begin
        glTexParameteri(Target, $2801, TextureMinFilters[Ord(FMinFilter)]);
        glTexParameteri(Target, $2800, TextureMagFilters[Ord(FMagFilter)]);
      end
      else
      begin
        glTexParameteri(Target, $2801, $2600);
        glTexParameteri(Target, $2800, $2600);
      end;
    end
    else
    begin
      if GL_ARB_texture_border_clamp and FTextureWrapClampToBorder then
      begin
        glTexParameteri(Target, $2802, TextureBorderWrapS[Ord(FTextureWrap)]);
        glTexParameteri(Target, $2803, TextureBorderWrapT[Ord(FTextureWrap)]);
      end
      else if GL_VERSION_1_2 or GL_EXT_texture_edge_clamp then
      begin
        glTexParameteri(Target, $2802, TextureEdgeWrapS[Ord(FTextureWrap)]);
        glTexParameteri(Target, $2803, TextureEdgeWrapT[Ord(FTextureWrap)]);
      end
      else
      begin
        glTexParameteri(Target, $2802, TextureWrapS[Ord(FTextureWrap)]);
        glTexParameteri(Target, $2803, TextureWrapT[Ord(FTextureWrap)]);
      end;
      glTexParameteri(Target, $2801, TextureMinFilters[Ord(FMinFilter)]);
      glTexParameteri(Target, $2800, TextureMagFilters[Ord(FMagFilter)]);
      if GL_EXT_texture_filter_anisotropic and (vMaxAnisotropy > 0) then
      begin
        if (vDefaultFilteringQuality = tfNone) and (FFilteringQuality <> tfNone) then
        begin
          if TextureAnisotropy[Ord(FFilteringQuality)] <= vMaxAnisotropy then
            glTexParameteri(Target, $84FE, TextureAnisotropy[Ord(FFilteringQuality)])
          else
            glTexParameteri(Target, $84FE, OSWGeometry.Trunc(vMaxAnisotropy));
        end
        else if vDefaultFilteringQuality <> tfNone then
        begin
          if (FTextureFormat = tfAlpha) and (FFilteringQuality <> tfNone) and (TextureAnisotropy[Ord(FFilteringQuality)] <= vMaxAnisotropy) then
            glTexParameteri(Target, $84FE, TextureAnisotropy[Ord(FFilteringQuality)])
          else
          begin
            if TextureAnisotropy[Ord(vDefaultFilteringQuality)] <= vMaxAnisotropy then
              glTexParameteri(Target, $84FE, TextureAnisotropy[Ord(vDefaultFilteringQuality)])
            else
              glTexParameteri(Target, $84FE, OSWGeometry.Trunc(vMaxAnisotropy));
          end;
        end;
      end;
      if StoreMipmapControl then FMipmapControl.PrepareParams(Target);
    end;
  end;
end;
{ @end $4ED658 }

{ @routine $4ED95C TOSWTexture_DoOnTextureNeeded }
procedure TOSWTexture.DoOnTextureNeeded(Sender: TObject; var FileName: AnsiString);
begin
  if Assigned(FOnTextureNeeded) then
    FOnTextureNeeded(Sender, FileName);
end;
{ @end $4ED95C }

{ @routine $4ED970 TOSWTexture_LoadFromStruct }
function TOSWTexture.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  MipmapNode: TOSWParserStruct;
  Number: Single;
  Value: AnsiString;
  ImageDisabled: Boolean;
  Coords: TVector;
begin
  Result := False;
  if not Assigned(Node) then
    SetDisabled(True)
  else
  begin
    Number := 1;
    Node.DoAsSingle(Number, 'ImageBrightness');
    SetImageBrightness(Number);
    Number := 1;
    Node.DoAsSingle(Number, 'ImageGamma');
    SetImageGamma(Number);
    ImageDisabled := FDisabled;
    Node.DoAsBoolean(ImageDisabled, 'Disabled');
    SetDisabled(ImageDisabled);
    Value := '';
    Node.DoAsString(Value, 'Compression');
    SetCompression(TOSWTextureCompression(GetEnumByName(cTOSWTextureCompression, Value, Ord(FCompression))));
    Value := '';
    Node.DoAsString(Value, 'FilteringQuality');
    SetFilteringQuality(TOSWTextureFilteringQuality(GetEnumByName(cTOSWTextureFilteringQuality, Value, Ord(FFilteringQuality))));
    Value := '';
    Node.DoAsString(Value, 'MappingMode');
    MappingMode := TOSWTextureMappingMode(GetEnumByName(cTOSWTextureMappingMode, Value, Ord(FMappingMode)));
    if (FMappingMode = tmmCubeMapReflection) or (FMappingMode = tmmCubeMapNormal) or
      (FMappingMode = tmmCubeMapLight0) or (FMappingMode = tmmCubeMapCamera) then
    begin
      SetImageClassName(TOSWCubeMapImage.ClassName);
      Value := '';
      Node.DoAsString(Value, 'PicturePX');
      if FileStreamExists(Value) then
        TOSWGraphicFormats.LoadPictureFromFileStream(Value, TOSWCubeMapImage(FImage).PicturePX, nil);
      TOSWCubeMapImage(FImage).FFileNames[cmtPX] := Value;
      Value := '';
      Node.DoAsString(Value, 'PictureNX');
      if FileStreamExists(Value) then
        TOSWGraphicFormats.LoadPictureFromFileStream(Value, TOSWCubeMapImage(FImage).PictureNX, nil);
      TOSWCubeMapImage(FImage).FFileNames[cmtNX] := Value;
      Value := '';
      Node.DoAsString(Value, 'PicturePY');
      if FileStreamExists(Value) then
        TOSWGraphicFormats.LoadPictureFromFileStream(Value, TOSWCubeMapImage(FImage).PicturePY, nil);
      TOSWCubeMapImage(FImage).FFileNames[cmtPY] := Value;
      Value := '';
      Node.DoAsString(Value, 'PictureNY');
      if FileStreamExists(Value) then
        TOSWGraphicFormats.LoadPictureFromFileStream(Value, TOSWCubeMapImage(FImage).PictureNY, nil);
      TOSWCubeMapImage(FImage).FFileNames[cmtNY] := Value;
      Value := '';
      Node.DoAsString(Value, 'PicturePZ');
      if FileStreamExists(Value) then
        TOSWGraphicFormats.LoadPictureFromFileStream(Value, TOSWCubeMapImage(FImage).PicturePZ, nil);
      TOSWCubeMapImage(FImage).FFileNames[cmtPZ] := Value;
      Value := '';
      Node.DoAsString(Value, 'PictureNZ');
      if FileStreamExists(Value) then
        TOSWGraphicFormats.LoadPictureFromFileStream(Value, TOSWCubeMapImage(FImage).PictureNZ, nil);
      TOSWCubeMapImage(FImage).FFileNames[cmtNZ] := Value;
    end
    else
    begin
      Value := '';
      Node.DoAsString(Value, 'Image');
      if IsDDSFileName(Value) then
      begin
        if GetImageClassName <> AnsiString(TOSWDDSImage.ClassName) then
          SetImageClassName(TOSWDDSImage.ClassName);
        TOSWDDSImage(FImage).IgnoreDetailLevel := Node.ReadAsBoolean('IgnoreDDSDetailLevel', False);
      end;
      if FileStreamExists(Value) then
      begin
        if GetImageClassName = AnsiString(TOSWPersistentImage.ClassName) then
          SetImageClassName(TOSWPicFileImage.ClassName);
        FImage.LoadFromFile(Value);
      end
      else
        SetDisabled(True);
    end;
    Value := '';
    Node.DoAsString(Value, 'ImageAlpha');
    SetImageAlpha(TOSWTextureImageAlpha(GetEnumByName(cTOSWTextureImageAlpha, Value, Ord(FImageAlpha))));
    Value := '';
    Node.DoAsString(Value, 'MagFilter');
    SetMagFilter(TGLMagFilter(GetEnumByName(cTGLMagFilter, Value, Ord(FMagFilter))));
    Value := '';
    Node.DoAsString(Value, 'MinFilter');
    SetMinFilter(TGLMinFilter(GetEnumByName(cTGLMinFilter, Value, Ord(FMinFilter))));
    Value := '';
    Node.DoAsString(Value, 'TextureFormat');
    SetTextureFormat(TOSWTextureFormat(GetEnumByName(cTOSWTextureFormat, Value, Ord(FTextureFormat))));
    Value := '';
    Node.DoAsString(Value, 'TextureMode');
    SetTextureMode(TOSWTextureMode(GetEnumByName(cTOSWTextureMode, Value, Ord(FTextureMode))));
    Value := '';
    Node.DoAsString(Value, 'TextureWrap');
    SetTextureWrap(TOSWTextureWrap(GetEnumByName(cTOSWTextureWrap, Value, Ord(FTextureWrap))));
    Coords := XYZHmgVector;
    Node.DoAsVector(Coords, 'MappingSCoordinates', 4);
    GetMappingSCoordinates.SetAsVector(Coords);
    Coords := XYZHmgVector;
    Node.DoAsVector(Coords, 'MappingTCoordinates', 4);
    GetMappingTCoordinates.SetAsVector(Coords);
    if Node.IsExists('MipmapControl') then
    begin
      MipmapNode := Node.GetChild('MipmapControl');
      SetMipmapControlEnabled(True);
      SetMipmapControlBaseLevel(MipmapNode.ReadAsInteger('BaseLevel', GetMipmapControlBaseLevel));
      SetMipmapControlMaxLevel(MipmapNode.ReadAsInteger('MaxLevel', GetMipmapControlMaxLevel));
      SetMipmapControlMinLOD(MipmapNode.ReadAsSingle('MinLOD', GetMipmapControlMinLOD));
      SetMipmapControlMaxLOD(MipmapNode.ReadAsSingle('MaxLOD', GetMipmapControlMaxLOD));
    end
    else
      SetMipmapControlEnabled(False);
    Result := True;
  end;
end;
{ @end $4ED970 }

function TOSWTexture.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Number: Single;
  Name: AnsiString;
  Flag: Boolean;
  Coordinates: TVector;
  MipMap: TOSWParserStruct;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Number := FImageBrightness;
    Node.DoAsSingle(Number, 'ImageBrightness');
    Number := FImageGamma;
    Node.DoAsSingle(Number, 'ImageGamma');
    Flag := FDisabled;
    Node.DoAsBoolean(Flag, 'Disabled');
    Name := cTOSWTextureCompression[Ord(FCompression)];
    Node.DoAsString(Name, 'Compression');
    Name := cTOSWTextureFilteringQuality[Ord(FFilteringQuality)];
    Node.DoAsString(Name, 'FilteringQuality');
    if (FImage is TOSWCubeMapImage) and
      ((FMappingMode = tmmCubeMapReflection) or (FMappingMode = tmmCubeMapNormal) or
       (FMappingMode = tmmCubeMapLight0) or (FMappingMode = tmmCubeMapCamera)) then
    begin
      Name := TOSWCubeMapImage(FImage).FFileNames[cmtPX];
      Node.DoAsString(Name, 'PicturePX');
      Name := TOSWCubeMapImage(FImage).FFileNames[cmtNX];
      Node.DoAsString(Name, 'PictureNX');
      Name := TOSWCubeMapImage(FImage).FFileNames[cmtPY];
      Node.DoAsString(Name, 'PicturePY');
      Name := TOSWCubeMapImage(FImage).FFileNames[cmtNY];
      Node.DoAsString(Name, 'PictureNY');
      Name := TOSWCubeMapImage(FImage).FFileNames[cmtPZ];
      Node.DoAsString(Name, 'PicturePZ');
      Name := TOSWCubeMapImage(FImage).FFileNames[cmtNZ];
      Node.DoAsString(Name, 'PictureNZ');
    end
    else
    begin
      Name := FImage.GetKeyName;
      Node.DoAsString(Name, 'Image');
    end;
    Name := cTOSWTextureImageAlpha[Ord(FImageAlpha)];
    Node.DoAsString(Name, 'ImageAlpha');
    Name := cTGLMagFilter[FMagFilter];
    Node.DoAsString(Name, 'MagFilter');
    Name := cTGLMinFilter[FMinFilter];
    Node.DoAsString(Name, 'MinFilter');
    Name := cTOSWTextureMappingMode[Ord(FMappingMode)];
    Node.DoAsString(Name, 'MappingMode');
    Name := cTOSWTextureFormat[Ord(FTextureFormat)];
    Node.DoAsString(Name, 'TextureFormat');
    Name := cTOSWTextureMode[Ord(FTextureMode)];
    Node.DoAsString(Name, 'TextureMode');
    Name := cTOSWTextureWrap[Ord(FTextureWrap)];
    Node.DoAsString(Name, 'TextureWrap');
    Coordinates := GetMappingSCoordinates.FCoords;
    Node.DoAsVector(Coordinates, 'MappingSCoordinates', 4);
    Coordinates := GetMappingTCoordinates.FCoords;
    Node.DoAsVector(Coordinates, 'MappingTCoordinates', 4);
    if StoreMipmapControl then
    begin
      Mipmap := Node.AddChild('MipmapControl');
      Mipmap.WriteAsInteger('BaseLevel', GetMipmapControlBaseLevel);
      Mipmap.WriteAsInteger('MaxLevel', GetMipmapControlMaxLevel);
      Mipmap.WriteAsSingle('MinLOD', GetMipmapControlMinLOD);
      Mipmap.WriteAsSingle('MaxLOD', GetMipmapControlMaxLOD);
    end;
    Result := True;
  end;
end;

{ @routine $4EE328 TOSWTextureExItem_Create }
constructor TOSWTextureExItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FTexture := TOSWTexture.Create(Self);
  FTextureOffset := TOSWCoordinates.CreateInitialized(Self, NullHmgVector, csUnknown);
  FTextureOffset.OnNotifyChange := OnNotifyChange;
  FTextureScale := TOSWCoordinates.CreateInitialized(Self, XYZHmgVector, csUnknown);
  FTextureScale.OnNotifyChange := OnNotifyChange;
  FTextureIndex := ID;
  FTextureMatrix := IdentityHmgMatrix;
end;
{ @end $4EE328 }

{ @routine $4EE3DC TOSWTextureExItem_Destroy }
destructor TOSWTextureExItem.Destroy;
begin
  FTexture.Free;
  FTextureOffset.Free;
  FTextureScale.Free;
  inherited Destroy;
end;
{ @end $4EE3DC }

{ @routine $4EE41C TOSWTextureExItem_Assign }
procedure TOSWTextureExItem.Assign(Source: TPersistent);
begin
  if Source is TOSWTextureExItem then
    with TOSWTextureExItem(Source) do
    begin
      Self.SetTexture(FTexture);
      Self.SetTextureIndex(FTextureIndex);
      Self.SetTextureOffset(FTextureOffset);
      Self.SetTextureScale(FTextureScale);
    end
  else
    inherited Assign(Source);
end;
{ @end $4EE41C }

{ @routine $4EE470 TOSWTextureExItem_NotifyChange }
procedure TOSWTextureExItem.NotifyChange(Sender: TObject);
begin
  if Assigned(Collection) then
    TOSWTextureEx(Collection).NotifyChange(Sender);
end;
{ @end $4EE470 }

{ @routine $4EE480 TOSWTextureExItem_Apply }
procedure TOSWTextureExItem.Apply(var RCI: TRenderContextInfo);
begin
  Applied := False;
  if FTexture.GetEnabled then
  begin
    glActiveTextureARB($84C0 + FTextureIndex);
    glMatrixMode($1702);
    glPushMatrix;
    if FTextureMatrixIdentity then glLoadIdentity
    else glLoadMatrixf(@FTextureMatrix);
    glMatrixMode($1700);
    glActiveTextureARB($84C0);
    if FTextureIndex = 0 then FTexture.Apply(RCI)
    else if FTextureIndex = 1 then FTexture.ApplyAsTexture2(RCI, nil)
    else if FTextureIndex >= 2 then FTexture.ApplyAsTextureN(FTextureIndex + 1, RCI, nil);
    Applied := True;
  end;
end;
{ @end $4EE480 }

{ @routine $4EE52C TOSWTextureExItem_UnApply }
procedure TOSWTextureExItem.UnApply(var RCI: TRenderContextInfo);
begin
  if Applied then
  begin
    if FTextureIndex = 0 then FTexture.UnApply(RCI)
    else if FTextureIndex = 1 then FTexture.UnApplyAsTexture2(RCI, nil)
    else if FTextureIndex >= 2 then FTexture.UnApplyAsTextureN(FTextureIndex + 1, RCI, nil);
    glActiveTextureARB($84C0 + FTextureIndex);
    glMatrixMode($1702);
    glPopMatrix;
    glMatrixMode($1700);
    glActiveTextureARB($84C0);
    Applied := False;
  end;
end;
{ @end $4EE52C }

{ @routine $4EE5AC TOSWTextureExItem_GetDisplayName }
function TOSWTextureExItem.GetDisplayName: AnsiString;
begin
  Result := Format('Tex [%d]', [FTextureIndex]);
end;
{ @end $4EE5AC }

{ @routine $4EE5EC TOSWTextureExItem_GetOwner }
function TOSWTextureExItem.GetOwner: TPersistent;
begin
  Result := Collection;
end;
{ @end $4EE5EC }

{ @routine $4EE5F0 TOSWTextureExItem_NotifyTexMapChange }
procedure TOSWTextureExItem.NotifyTexMapChange(Sender: TObject);
begin
  if Assigned(TOSWTextureEx(Collection).FMaterial) then
    TOSWTextureEx(Collection).FMaterial.NotifyTexMapChange(Sender);
end;
{ @end $4EE5F0 }

{ @routine $4EE604 TOSWTextureExItem_SetTexture }
procedure TOSWTextureExItem.SetTexture(Value: TOSWTexture);
begin
  FTexture.Assign(Value);
end;
{ @end $4EE604 }

{ @routine $4EE610 TOSWTextureExItem_SetTextureIndex }
procedure TOSWTextureExItem.SetTextureIndex(Value: Integer);
begin
  if Value < 0 then
    Value := 0;
  if Value <> FTextureIndex then
    FTextureIndex := Value;
end;
{ @end $4EE610 }

{ @routine $4EE620 TOSWTextureExItem_SetTextureOffset }
procedure TOSWTextureExItem.SetTextureOffset(Value: TOSWCoordinates);
begin
  FTextureOffset.Assign(Value);
end;
{ @end $4EE620 }

{ @routine $4EE62C TOSWTextureExItem_SetTextureScale }
procedure TOSWTextureExItem.SetTextureScale(Value: TOSWCoordinates);
begin
  FTextureScale.Assign(Value);
end;
{ @end $4EE62C }

{ @routine $4EE638 TOSWTextureExItem_CalculateTextureMatrix }
procedure TOSWTextureExItem.CalculateTextureMatrix;
begin
  if FTextureOffset.AffineEquals(NullHmgVector) and FTextureScale.AffineEquals(XYZHmgVector) then
    FTextureMatrixIdentity := True
  else
  begin
    FTextureMatrixIdentity := False;
    FTextureMatrix := CreateScaleAndTranslationMatrix(FTextureScale.FCoords, FTextureOffset.FCoords);
  end;
end;
{ @end $4EE638 }

{ @routine $4EE694 TOSWTextureExItem_OnNotifyChange }
procedure TOSWTextureExItem.OnNotifyChange(Sender: TObject);
begin
  CalculateTextureMatrix;
end;
{ @end $4EE694 }

{ @routine $4EE69C TOSWTextureEx_Create }
constructor TOSWTextureEx.Create(Material: TOSWMaterial);
begin
  inherited Create(TOSWTextureExItem);
  FMaterial := Material;
end;
{ @end $4EE69C }

{ @routine $4EE6E0 TOSWTextureEx_NotifyChange }
procedure TOSWTextureEx.NotifyChange(Sender: TObject);
begin
  if Assigned(FMaterial) then FMaterial.NotifyChange(Sender);
end;
{ @end $4EE6E0 }

{ @routine $4EE6F8 TOSWTextureEx_Apply }
procedure TOSWTextureEx.Apply(var RCI: TRenderContextInfo);
var
  Index: Integer;
  Mask: Cardinal;
begin
  if not GL_ARB_multitexture then Exit;
  Mask := 0;
  for Index := 0 to Count - 1 do
  begin
    Items[Index].Apply(RCI);
    if Items[Index].Applied then
      if (Items[Index].TextureIndex > 0) and (Items[Index].Texture.MappingMode = tmmUser) then
        Mask := Mask or (1 shl Items[Index].TextureIndex);
  end;
  if Mask > 0 then xglMapTexCoordToArbitraryAdd(Mask);
end;
{ @end $4EE6F8 }

{ @routine $4EE790 TOSWTextureEx_UnApply }
procedure TOSWTextureEx.UnApply(var RCI: TRenderContextInfo);
var
  Index: Integer;
begin
  if GL_ARB_multitexture then
    for Index := 0 to Count - 1 do Items[Index].UnApply(RCI);
end;
{ @end $4EE790 }

{ @routine $4EE7CC TOSWTextureEx_Add }
function TOSWTextureEx.Add: TOSWTextureExItem;
begin
  Result := TOSWTextureExItem(inherited Add);
end;
{ @end $4EE7CC }

{ @routine $4EE7D8 TOSWTextureEx_Loaded }
procedure TOSWTextureEx.Loaded;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do
    Items[Index].CalculateTextureMatrix;
end;
{ @end $4EE7D8 }

{ @routine $4EE804 TOSWTextureEx_GetOwner }
function TOSWTextureEx.GetOwner: TPersistent;
begin
  Result := FMaterial;
end;
{ @end $4EE804 }

{ @scaffold TOSWTextureEx_SetItems }
procedure TOSWTextureEx.SetItems(Index: Integer; const Value: TOSWTextureExItem);
begin
  inherited SetItem(Index, Value);
end;
{ @endscaffold TOSWTextureEx_SetItems }

{ @routine $4EE808 TOSWTextureEx_GetItems }
function TOSWTextureEx.GetItems(Index: Integer): TOSWTextureExItem;
begin
  Result := TOSWTextureExItem(inherited GetItem(Index));
end;
{ @end $4EE808 }

{ @routine $4EE81C TOSWTextureEx_IsTextureEnabled }
function TOSWTextureEx.IsTextureEnabled(TextureIndex: Integer): Boolean;
var
  Index: Integer;
begin
  Result := False;
  if Self = nil then Exit;
  for Index := 0 to Count - 1 do
    if Items[Index].TextureIndex = TextureIndex then
      Result := Result or Items[Index].Texture.GetEnabled;
end;
{ @end $4EE81C }

{ @routine $4EE87C TOSWShaderTexExItem_SetLibName }
procedure TOSWShaderTexExItem.SetLibName(const Value: AnsiString);
begin
  if Value <> FLibMaterialName then
  begin
    FLibMaterial := nil;
    FLibMaterialName := Value;
  end;
end;
{ @end $4EE87C }

{ @routine $4EE8A0 TOSWShaderTexExItem_GetLibMat }
function TOSWShaderTexExItem.GetLibMat: TOSWLibMaterial;
begin
  if (FLibMaterialName <> '') and GL_ARB_multitexture and not Assigned(FLibMaterial) then
  begin
    FLibMaterial := TOSWLibMaterials(FOwner.FOwner.Collection).GetLibMaterialByName(FLibMaterialName);
    if not Assigned(FLibMaterial) then
      FLibMaterialName := '';
  end;
  Result := FLibMaterial;
end;
{ @end $4EE8A0 }

procedure TOSWShaderTexExItem.SetLibMat(Value: TOSWLibMaterial);
begin
  if FLibMaterial <> Value then
  begin
    if Assigned(Value) then
    begin
      FLibMaterialName := Value.Name;
      FLibMaterial := Value;
    end
    else
    begin
      FLibMaterialName := '';
      FLibMaterial := nil;
    end;
  end;
end;

{ @routine $4EE8E4 TOSWShaderTexExItem_SetRequested }
procedure TOSWShaderTexExItem.SetRequested(Value: Boolean);
begin
  if GetLibMat <> nil then
    GetLibMat.SetRequested(Value);
end;
{ @end $4EE8E4 }

function TOSWShaderTexExItem.GetRequested: Boolean;
begin
  if (GetLibMat <> nil) then Result := GetLibMat.FRequested
  else Result := False;
end;

{ @routine $4EE908 TOSWShaderTexExItem_Create }
constructor TOSWShaderTexExItem.Create(Owner: TOSWShaderTexEx);
begin
  FOwner := Owner;
  FLibMaterialName := '';
  FLibMaterial := nil;
  TextureIndex := 0;
  OnApply := nil;
  OnUnApply := nil;
  Tag := 0;
  Applied := False;
end;
{ @end $4EE908 }

{ @routine $4EE964 TOSWShaderTexExItem_Destroy }
destructor TOSWShaderTexExItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $4EE964 }

{ @routine $4EE98C TOSWShaderTexExItem_Assign }
procedure TOSWShaderTexExItem.Assign(Source: TOSWShaderTexExItem);
begin
  FLibMaterialName := Source.FLibMaterialName;
  FLibMaterial := Source.FLibMaterial;
  TextureIndex := Source.TextureIndex;
  OnApply := Source.OnApply;
  OnUnApply := Source.OnUnApply;
  Tag := Source.Tag;
  Applied := Source.Applied;
end;
{ @end $4EE98C }

{ @routine $4EE9D0 TOSWShaderTexExItem_Apply }
procedure TOSWShaderTexExItem.Apply(var RCI: TRenderContextInfo);
{$IFDEF FPC}
var
  LibMat: TOSWLibMaterial;
  Tex: TOSWTexture;
begin
  Applied := False;
  if Assigned(OnApply) then
    OnApply(Self, RCI)
  else
  begin
    LibMat := FLibMaterial;
    if LibMat = nil then LibMat := GetLibMat;
    if LibMat <> nil then
    begin
      if LibMat.FMaterial.FLibTexture <> nil then
        Tex := LibMat.FMaterial.FLibTexture.Texture
      else
        Tex := LibMat.FMaterial.FTexture;
      if (Tex <> nil) and (not Tex.FDisabled) then
      begin
        Tex.ApplyAsTextureN(TextureIndex + 1, RCI, LibMat);
        Applied := True;
      end;
    end;
  end;
end;
{$ELSE}
begin
  Applied := False;
  if Assigned(OnApply) then
    OnApply(Self, RCI)
  else if (GetLibMat <> nil) and GetLibMat.Material.GetTexture.GetEnabled then
  begin
    GetLibMat.Material.GetTexture.ApplyAsTextureN(TextureIndex + 1, RCI, GetLibMat);
    Applied := True;
  end;
end;
{$ENDIF}
{ @end $4EE9D0 }

{ @routine $4EEA3C TOSWShaderTexExItem_UnApply }
procedure TOSWShaderTexExItem.UnApply(var RCI: TRenderContextInfo);
{$IFDEF FPC}
var
  LibMat: TOSWLibMaterial;
  Tex: TOSWTexture;
begin
  if Applied then
  begin
    LibMat := FLibMaterial;
    if LibMat = nil then LibMat := GetLibMat;
    if LibMat <> nil then
    begin
      if LibMat.FMaterial.FLibTexture <> nil then
        Tex := LibMat.FMaterial.FLibTexture.Texture
      else
        Tex := LibMat.FMaterial.FTexture;
      if Tex <> nil then
        Tex.UnApplyAsTextureN(TextureIndex + 1, RCI, LibMat);
    end;
    Applied := False;
  end;
end;
{$ELSE}
begin
  if Applied then
  begin
    if GetLibMat <> nil then
      GetLibMat.Material.GetTexture.UnApplyAsTextureN(TextureIndex + 1, RCI, GetLibMat);
    Applied := False;
  end;
end;
{$ENDIF}
{ @end $4EEA3C }

{ @routine $4EEA74 TOSWShaderTexExItem_LoadFromStruct }
procedure TOSWShaderTexExItem.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    SetLibName(Node.ReadAsString('LibName', ''));
    TextureIndex := Node.ReadAsInteger('TexIndex', 0);
    Tag := Node.ReadAsInteger('Tag', 0);
  end;
end;
{ @end $4EEA74 }

procedure TOSWShaderTexExItem.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsString('LibName', FLibMaterialName);
    Node.WriteAsInteger('TexIndex', TextureIndex);
    Node.WriteAsInteger('Tag', Tag);
  end;
end;

{ @routine $4EEB24 TOSWShaderTexExItem_Loaded }
procedure TOSWShaderTexExItem.Loaded;
begin
  if GetLibMat <> nil then
    GetLibMat.Loaded;
end;
{ @end $4EEB24 }

{ @routine $4EEB40 TOSWShaderTexEx_SetRequested }
procedure TOSWShaderTexEx.SetRequested(Value: Boolean);
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Get(I).SetRequested(Value);
end;
{ @end $4EEB40 }

{ @routine $4EEB74 TOSWShaderTexEx_Create }
constructor TOSWShaderTexEx.Create(Owner: TOSWLibMaterial);
begin
  FOwner := Owner;
  FItems := TPersistentObjectList.Create;
end;
{ @end $4EEB74 }

{ @routine $4EEBB4 TOSWShaderTexEx_Destroy }
destructor TOSWShaderTexEx.Destroy;
begin
  Clear;
  FItems.Free;
  inherited;
end;
{ @end $4EEBB4 }

{ @routine $4EEBE8 TOSWShaderTexEx_Assign }
procedure TOSWShaderTexEx.Assign(Source: TOSWShaderTexEx);
var
  I: Integer;
begin
  Clear;
  for I := 0 to Source.Count - 1 do
    Add.Assign(Source.Get(I));
end;
{ @end $4EEBE8 }

{ @routine $4EEC28 TOSWShaderTexEx_Clear }
procedure TOSWShaderTexEx.Clear;
begin
  FItems.Clean;
end;
{ @end $4EEC28 }

{ @routine $4EEC34 TOSWShaderTexEx_Get }
function TOSWShaderTexEx.Get(Index: Integer): TOSWShaderTexExItem;
begin
  Result := TOSWShaderTexExItem(FItems.List^[Index]);
end;
{ @end $4EEC34 }

{ @routine $4EEC40 TOSWShaderTexEx_Add }
function TOSWShaderTexEx.Add: TOSWShaderTexExItem;
begin
  Result := TOSWShaderTexExItem.Create(Self);
  FItems.Add(Result);
end;
{ @end $4EEC40 }

{ @routine $4EEC64 TOSWShaderTexEx_Count }
function TOSWShaderTexEx.Count: Integer;
begin
  Result := FItems.Count;
end;
{ @end $4EEC64 }

procedure TOSWShaderTexEx.Delete(Index: Integer);
begin
  FItems.DeleteAndFree(Index);
end;

{ @routine $4EEC6C TOSWShaderTexEx_Apply }
procedure TOSWShaderTexEx.Apply(var RCI: TRenderContextInfo);
var
  I: Integer;
  {$IFDEF FPC}
  TexIdx: Integer;
  Item: TOSWShaderTexExItem;
  LibMat: TOSWLibMaterial;
  Tex: TOSWTexture;
  Target, TexHandle: Cardinal;
  ActiveChanged: Boolean;
  TexUnits: TOSWTexUnits;
  List: PPointerObjectList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  if (not GL_ARB_multitexture) or (FItems.Count = 0) then Exit;
  TexUnits := RCI.States.ShaderTextureLevels;
  if TexUnits = [] then Exit;
  List := FItems.List;
  if (stagMultiTextured in RCI.States.ShaderOptions) and (RCI.States.ShaderDepth > 0) then
  begin
    ActiveChanged := False;
    for I := 0 to FItems.Count - 1 do
    begin
      Item := TOSWShaderTexExItem(List^[I]);
      TexIdx := Item.TextureIndex;
      if (TexIdx >= 0) and (TexIdx <= 7) and (TOSWTexUnit(TexIdx) in TexUnits) then
      begin
        Item.Applied := False;
        if Assigned(Item.OnApply) then
        begin
          if ActiveChanged then
          begin
            glActiveTextureARB($84C0);
            ActiveChanged := False;
          end;
          Item.OnApply(Item, RCI);
        end
        else
        begin
          LibMat := Item.FLibMaterial;
          if LibMat = nil then LibMat := Item.GetLibMat;
          if LibMat <> nil then
          begin
            if LibMat.FMaterial.FLibTexture <> nil then
              Tex := LibMat.FMaterial.FLibTexture.Texture
            else
              Tex := LibMat.FMaterial.FTexture;
            if (Tex <> nil) and (not Tex.FDisabled) then
            begin
              Target := Tex.FImage.NativeTextureTarget;
              if (TexIdx > 0) and
                 ((Target = GL_TEXTURE_2D) or (Target = $84F5)) and
                 (Tex.FMappingMode = tmmUser) and
                 (not Assigned(Tex.FOnApplyMapping)) and
                 (not Assigned(Tex.FOnUnApplyMapping)) and
                 (not Assigned(Tex.FOnLoadMatrix)) and
                 (not Tex.FUseTextureMatrix) and
                 LibMat.FTextureMatrixIdentity then
              begin
                if (Tex.TextureHandle.Handle <> 0) and (Tex.FChanges = []) then
                begin
                  TexHandle := Tex.TextureHandle.Handle;
                  if Integer(TexHandle) <> RCI.States.FBoundTextures[TexIdx] then
                  begin
                    glActiveTextureARB($84C0 + TexIdx);
                    ActiveChanged := True;
                    RCI.States.SetGLCurrentTexture(TexIdx, Target, TexHandle);
                  end;
                end
                else
                begin
                  glActiveTextureARB($84C0 + TexIdx);
                  ActiveChanged := True;
                  TexHandle := Tex.GetHandle;
                  RCI.States.SetGLCurrentTexture(TexIdx, Target, TexHandle);
                end;
              end
              else
              begin
                if ActiveChanged then
                begin
                  glActiveTextureARB($84C0);
                  ActiveChanged := False;
                end;
                Tex.ApplyAsTextureN(TexIdx + 1, RCI, LibMat);
                Item.Applied := True;
              end;
            end;
          end;
        end;
      end;
    end;
    if ActiveChanged then
      glActiveTextureARB($84C0);
  end
  else
  begin
    for I := 0 to FItems.Count - 1 do
    begin
      Item := TOSWShaderTexExItem(List^[I]);
      if TOSWTexUnit(Item.TextureIndex) in TexUnits then
        Item.Apply(RCI);
    end;
  end;
  {$ELSE}
  if GL_ARB_multitexture then
    for I := 0 to Count - 1 do
      if TOSWTexUnit(Get(I).TextureIndex) in RCI.States.ShaderTextureLevels then
        Get(I).Apply(RCI);
  {$ENDIF}
end;
{ @end $4EEC6C }

{ @routine $4EECC8 TOSWShaderTexEx_UnApply }
procedure TOSWShaderTexEx.UnApply(var RCI: TRenderContextInfo);
var
  I: Integer;
  {$IFDEF FPC}
  Item: TOSWShaderTexExItem;
  List: PPointerObjectList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  if (not GL_ARB_multitexture) or (FItems.Count = 0) then Exit;
  List := FItems.List;
  for I := 0 to FItems.Count - 1 do
  begin
    Item := TOSWShaderTexExItem(List^[I]);
    if Item.Applied then
      Item.UnApply(RCI);
  end;
  {$ELSE}
  if GL_ARB_multitexture then
    for I := 0 to Count - 1 do
      Get(I).UnApply(RCI);
  {$ENDIF}
end;
{ @end $4EECC8 }

{ @routine $4EED04 TOSWShaderTexEx_LoadFromStruct }
procedure TOSWShaderTexEx.LoadFromStruct(Node: TOSWParserStruct);
var
  I: Integer;
  List: TOSWParserStruct;
begin
  Clear;
  if Assigned(Node) then
  begin
    List := Node.GetChild('List');
    if Assigned(List) then
      for I := 0 to List.GetCount - 1 do
        Add.LoadFromStruct(List.GetChildByIndex(I));
  end;
end;
{ @end $4EED04 }

procedure TOSWShaderTexEx.SaveToStruct(Node: TOSWParserStruct);
var
  Index: Integer;
  List: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    List := Node.AddChild('List');
    for Index := 0 to Count - 1 do
      Get(Index).SaveToStruct(List.AddChild('*'));
  end;
end;

{ @routine $4EED6C TOSWShaderTexEx_Loaded }
procedure TOSWShaderTexEx.Loaded;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Get(I).Loaded;
end;
{ @end $4EED6C }

{ @routine $4EED98 TOSWMaterial_Create }
constructor TOSWMaterial.Create(AOwner: TPersistent);
begin
  inherited;
  FFrontProperties := TOSWFaceProperties.Create(Self);
  FTexture := nil;
  FTextureEx := nil;
  FLibTexture := nil;
  FTextureLibrary := nil;
  FLibTextureName := '';
  FFaceCulling := fcBufferDefault;
  CurrentLibMaterial := nil;
  FBlendingMode := bmOpaque;
  FMaterialLibrary := nil;
  FLibMaterialName := '';
  FMaterialOptions := [];
  RegUserEnabled := False;
  NotifyTexEnabled := False;
end;
{ @end $4EED98 }

{ @routine $4EEE28 TOSWMaterial_Destroy }
destructor TOSWMaterial.Destroy;
begin
  if Assigned(CurrentLibMaterial) and RegUserEnabled then
    CurrentLibMaterial.UnregisterUser(Self);
  FBackProperties.Free;
  FrontProperties.Free;
  OSWCrossPlatform.FreeAndNil(FTexture);
  OSWCrossPlatform.FreeAndNil(FTextureEx);
  SetLibTexture(nil);
  inherited;
end;
{ @end $4EEE28 }

{ @routine $4EEE8C TOSWMaterial_LoadFromStruct }
function TOSWMaterial.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  OptionsNode: TOSWParserStruct;
  Index: Integer;
  Value: AnsiString;
  ModeIndex: Integer;
  Options: TMaterialOptions;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Value := '';
    Node.DoAsString(Value, 'BlendingMode');
    BlendingMode := TBlendingMode(GetEnumByName(cTBlendingMode, Value, Ord(FBlendingMode)));
    Value := '';
    Node.DoAsString(Value, 'FaceCulling');
    FaceCulling := TFaceCulling(GetEnumByName(cTFaceCulling, Value, Ord(FFaceCulling)));
    Options := [];
    OptionsNode := Node.GetChild('MaterialOptions');
    if Assigned(OptionsNode) then
      for Index := 0 to OptionsNode.GetCount - 1 do
        if IsInSetFromStruct(cTMaterialOption, OptionsNode.GetChildByIndex(Index), ModeIndex) then
          Options := Options + [TMaterialOption(ModeIndex)];
    SetMaterialOptions(Options);
    SetLibTextureName(Node.ReadAsString('LibTextureName', ''));
    if Length(FLibTextureName) = 0 then
      GetTexture.LoadFromStruct(Node.GetChild('Texture'));
    BackProperties.LoadFromStruct(Node.GetChild('BackProperties'));
    FrontProperties.LoadFromStruct(Node.GetChild('FrontProperties'));
    Result := True;
  end;
end;
{ @end $4EEE8C }

function TOSWMaterial.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Options: TOSWParserStruct;
  Name: AnsiString;
  Option: TMaterialOption;
  Flag: Boolean;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Name := cTBlendingMode[Ord(FBlendingMode)];
    Node.DoAsString(Name, 'BlendingMode');
    Name := cTFaceCulling[Ord(FFaceCulling)];
    Node.DoAsString(Name, 'FaceCulling');
    Options := Node.AddChild('MaterialOptions');
    for Option := Low(TMaterialOption) to High(TMaterialOption) do
    begin
      Flag := Option in FMaterialOptions;
      Options.DoAsBoolean(Flag, cTMaterialOption[Ord(Option)]);
    end;
    Node.WriteAsString('LibTextureName', FLibTextureName);
    if Length(FLibTextureName) = 0 then GetTexture.SaveToStruct(Node.AddChild('Texture'));
    GetBackProperties.SaveToStruct(Node.AddChild('BackProperties'));
    FFrontProperties.SaveToStruct(Node.AddChild('FrontProperties'));
    Result := True;
  end;
end;

{ @routine $4EF0F0 TOSWMaterial_SetBackProperties }
procedure TOSWMaterial.SetBackProperties(Value: TOSWFaceProperties);
begin
  BackProperties.Assign(Value);
end;
{ @end $4EF0F0 }

{ @routine $4EF108 TOSWMaterial_GetBackProperties }
function TOSWMaterial.GetBackProperties: TOSWFaceProperties;
begin
  if not Assigned(FBackProperties) then
    FBackProperties := TOSWFaceProperties.Create(Self);
  Result := FBackProperties;
end;
{ @end $4EF108 }

{ @routine $4EF128 TOSWMaterial_SetFrontProperties }
procedure TOSWMaterial.SetFrontProperties(Value: TOSWFaceProperties);
begin
  FrontProperties.Assign(Value);
end;
{ @end $4EF128 }

{ @routine $4EF134 TOSWMaterial_SetBlendingMode }
procedure TOSWMaterial.SetBlendingMode(const Value: TBlendingMode);
begin
  if Value <> FBlendingMode then FBlendingMode := Value;
end;
{ @end $4EF134 }

{ @routine $4EF140 TOSWMaterial_SetMaterialOptions }
procedure TOSWMaterial.SetMaterialOptions(const Value: TMaterialOptions);
begin
  if Value <> FMaterialOptions then FMaterialOptions := Value;
end;
{ @end $4EF140 }

{ @routine $4EF158 TOSWMaterial_GetTexture }
function TOSWMaterial.GetTexture: TOSWTexture;
begin
  if Assigned(FLibTexture) then
    Result := FLibTexture.Texture
  else
  begin
    if not Assigned(FTexture) then FTexture := TOSWTexture.Create(Self);
    Result := FTexture;
  end;
end;
{ @end $4EF158 }

{ @routine $4EF184 TOSWMaterial_SetTexture }
procedure TOSWMaterial.SetTexture(Value: TOSWTexture);
begin
  if FLibTexture = nil then
    if Value <> nil then
      GetTexture.Assign(Value)
    else
      OSWCrossPlatform.FreeAndNil(FTexture);
end;
{ @end $4EF184 }

{ @routine $4EF1B0 TOSWMaterial_SetTextureLibrary }
procedure TOSWMaterial.SetTextureLibrary(Value: TOSWTextureLibrary);
begin
  if Value <> FTextureLibrary then
  begin
    FTextureLibrary := nil;
    if Value <> GetTextureLibrary then FTextureLibrary := Value;
    SetLibTextureName(FLibTextureName);
  end;
end;
{ @end $4EF1B0 }

{ @routine $4EF1DC TOSWMaterial_GetTextureLibrary }
function TOSWMaterial.GetTextureLibrary: TOSWTextureLibrary;
var
  Library_: TOSWTextureLibrary;
begin
  Library_ := FTextureLibrary;
  if Library_ = nil then
  begin
    if Self.MaterialLibrary <> nil then
    begin
      Library_ := Self.MaterialLibrary.FTextureLibrary;
    end;
  end;
  Result := Library_;
end;
{ @end $4EF1DC }

{ @routine $4EF1F0 TOSWMaterial_SetLibTextureName }
procedure TOSWMaterial.SetLibTextureName(const Value: AnsiString);
var
  Entry: TOSWLibTexture;
begin
  if Assigned(GetTextureLibrary()) then
    Entry := GetTextureLibrary.GetLibTextureByLibName(Value)
  else
    Entry := nil;
  FLibTextureName := Value;
  if Entry <> FLibTexture then
  begin
    if Assigned(FLibTexture) then FLibTexture.UnrequestTexture;
    FLibTexture := Entry;
    if Assigned(FLibTexture) then
    begin
      FLibTexture.RequestTexture;
      OSWCrossPlatform.FreeAndNil(FTexture);
    end;
  end;
end;
{ @end $4EF1F0 }

{ @routine $4EF24C TOSWMaterial_SetLibTexture }
procedure TOSWMaterial.SetLibTexture(Value: TOSWLibTexture);
begin
  if Assigned(GetTextureLibrary()) and (Value <> FLibTexture) then
  begin
    if Assigned(FLibTexture) then FLibTexture.UnrequestTexture;
    FLibTexture := Value;
    if Assigned(FLibTexture) then
    begin
      FLibTexture.RequestTexture;
      OSWCrossPlatform.FreeAndNil(FTexture);
      FLibTextureName := FLibTexture.Name;
    end
    else
      FLibTextureName := '';
  end;
end;
{ @end $4EF24C }

{ @routine $4EF2A0 TOSWMaterial_SetFaceCulling }
procedure TOSWMaterial.SetFaceCulling(const Value: TFaceCulling);
begin
  if Value <> FFaceCulling then FFaceCulling := Value;
end;
{ @end $4EF2A0 }

{ @routine $4EF2AC TOSWMaterial_SetMaterialLibrary }
procedure TOSWMaterial.SetMaterialLibrary(Value: TOSWMaterialLibrary);
begin
  if Value <> MaterialLibrary then
  begin
    FMaterialLibrary := Value;
    SetLibMaterialName(LibMaterialName);
  end;
end;
{ @end $4EF2AC }

{ @routine $4EF2C0 TOSWMaterial_SetLibMaterialName }
procedure TOSWMaterial.SetLibMaterialName(const Name: AnsiString);
  function MaterialLoopFrom(Entry: TOSWLibMaterial): Boolean;
  var
    Count: Integer;
  begin
    Count := 0;
    while Assigned(Entry) and (Count < 16) do
    begin
      with Entry.Material do
        if MaterialLibrary <> nil then
          Entry := MaterialLibrary.Materials.GetLibMaterialByName(LibMaterialName)
        else
          Entry := nil;
      Inc(Count);
    end;
    Result := Count >= 16;
  end;

var
  Material: TOSWLibMaterial;
begin
  if Assigned(MaterialLibrary) then
    Material := MaterialLibrary.Materials.GetLibMaterialByName(Name)
  else
    Material := nil;
  Assert(not MaterialLoopFrom(Material), 'Error: Cyclic material reference detected!');
  FLibMaterialName := Name;
  if Material <> CurrentLibMaterial then
  begin
    if Assigned(CurrentLibMaterial) and RegUserEnabled then
      CurrentLibMaterial.UnregisterUser(Self);
    CurrentLibMaterial := Material;
    if Assigned(CurrentLibMaterial) and RegUserEnabled then
      CurrentLibMaterial.RegisterUser(Self);
    if NotifyTexEnabled then NotifyTexMapChange(Self);
  end;
end;
{ @end $4EF2C0 }

{ @routine $4EF32C TOSWMaterial_SetCurrentLibMaterial }
procedure TOSWMaterial.SetCurrentLibMaterial(Value: TOSWLibMaterial);
begin
  if Assigned(MaterialLibrary) and (Value <> CurrentLibMaterial) then
  begin
    if Assigned(CurrentLibMaterial) and RegUserEnabled then
      CurrentLibMaterial.UnregisterUser(Self);
    CurrentLibMaterial := Value;
    if Assigned(CurrentLibMaterial) and RegUserEnabled then
      CurrentLibMaterial.RegisterUser(Self);
    if Assigned(CurrentLibMaterial) then
      FLibMaterialName := CurrentLibMaterial.Name
    else
      FLibMaterialName := '';
    if NotifyTexEnabled then NotifyTexMapChange(Self);
  end;
end;
{ @end $4EF32C }

{ @routine $4EF398 TOSWMaterial_GetTextureEx }
function TOSWMaterial.GetTextureEx: TOSWTextureEx;
begin
  if FTextureEx = nil then
    FTextureEx := TOSWTextureEx.Create(Self);
  Result := FTextureEx;
end;
{ @end $4EF398 }

{ @routine $4EF3B8 TOSWMaterial_SetTextureEx }
procedure TOSWMaterial.SetTextureEx(Value: TOSWTextureEx);
begin
  if Assigned(Value) or Assigned(FTextureEx) then GetTextureEx.Assign(Value);
end;
{ @end $4EF3B8 }

{ @routine $4EF3DC TOSWMaterial_StoreTextureEx }
function TOSWMaterial.StoreTextureEx: Boolean;
begin
  Result := Assigned(FTextureEx) and (FTextureEx.Count > 0);
end;
{ @end $4EF3DC }

{ @routine $4EF3FC TOSWMaterial_NotifyLibMaterialDestruction }
procedure TOSWMaterial.NotifyLibMaterialDestruction;
begin
  FMaterialLibrary := nil;
  FLibMaterialName := '';
  CurrentLibMaterial := nil;
  SetLibTexture(nil);
end;
{ @end $4EF3FC }

{ @routine $4EF41C TOSWMaterial_Loaded }
procedure TOSWMaterial.Loaded;
begin
  if Assigned(FTextureEx) then FTextureEx.Loaded;
end;
{ @end $4EF41C }

{ @routine $4EF42C TOSWMaterial_StoreMaterialProps }
function TOSWMaterial.StoreMaterialProps: Boolean;
begin
  Result := not Assigned(CurrentLibMaterial);
end;
{ @end $4EF42C }

{ @routine $4EF438 TOSWMaterial_PrepareBuildList }
procedure TOSWMaterial.PrepareBuildList;
begin
  if Assigned(FLibTexture) then
  begin
    if not FLibTexture.Texture.Disabled then FLibTexture.Texture.PrepareBuildList;
  end
  else if Assigned(FTexture) and not FTexture.Disabled then
    FTexture.PrepareBuildList;
end;
{ @end $4EF438 }

{ @routine $4EF468 TOSWMaterial_ApplyFaceProperties }
procedure TOSWMaterial.ApplyFaceProperties(var RCI: TRenderContextInfo);
begin
  if stLighting in RCI.States.EnabledStates then
    FrontProperties.Apply(RCI, $0404)
  else
    FrontProperties.ApplyNoLighting(RCI, $0404);
  if stCullFace in RCI.States.EnabledStates then
  begin
    case FFaceCulling of
      fcBufferDefault:
        if not RCI.FaceCulling then
        begin
          RCI.States.UnSetGLState(stCullFace);
          BackProperties.Apply(RCI, $0405);
        end;
      fcCull: ;
      fcNoCull:
        begin
          RCI.States.UnSetGLState(stCullFace);
          BackProperties.Apply(RCI, $0405);
        end;
    end;
  end
  else
    case FFaceCulling of
      fcBufferDefault:
        if RCI.FaceCulling then RCI.States.SetGLState(stCullFace)
        else BackProperties.Apply(RCI, $0405);
      fcCull: RCI.States.SetGLState(stCullFace);
      fcNoCull: BackProperties.Apply(RCI, $0405);
    end;
end;
{ @end $4EF468 }

{ @routine $4EF554 TOSWMaterial_ApplyNoTexture }
procedure TOSWMaterial.ApplyNoTexture(var RCI: TRenderContextInfo);
begin
  if Assigned(CurrentLibMaterial) then
    CurrentLibMaterial.ApplyNoTexture(RCI)
  else
  begin
    if moNoLighting in FMaterialOptions then
      if stLighting in RCI.States.EnabledStates then
      begin
        RCI.States.UnSetGLState(stLighting);
        Inc(RCI.LightingDisabledCount);
      end;
    if stLighting in RCI.States.EnabledStates then
      FrontProperties.Apply(RCI, $0404)
    else
      FrontProperties.ApplyNoLighting(RCI, $0404);
    if stCullFace in RCI.States.EnabledStates then
    begin
      case FFaceCulling of
        fcBufferDefault:
          if not RCI.FaceCulling then
          begin
            RCI.States.UnSetGLState(stCullFace);
            BackProperties.Apply(RCI, $0405);
          end;
        fcCull: ;
        fcNoCull:
          begin
            RCI.States.UnSetGLState(stCullFace);
            BackProperties.Apply(RCI, $0405);
          end;
      end;
    end
    else
      case FFaceCulling of
        fcBufferDefault:
          if RCI.FaceCulling then RCI.States.SetGLState(stCullFace)
          else BackProperties.Apply(RCI, $0405);
        fcCull: RCI.States.SetGLState(stCullFace);
        fcNoCull: BackProperties.Apply(RCI, $0405);
      end;
    if not RCI.IgnoreBlendingRequests then
      case FBlendingMode of
        bmOpaque:
          begin
            RCI.States.UnSetGLState(stBlend);
            RCI.States.UnSetGLState(stAlphaTest);
          end;
        bmTransparency:
          begin
            RCI.States.SetGLState(stBlend);
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
          end;
        bmAdditive:
          begin
            RCI.States.SetGLState(stBlend);
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
          end;
        bmAlphaTest50:
          begin
            RCI.States.UnSetGLState(stBlend);
            {$IFNDEF FPC}
            RCI.States.UnSetGLState(stAlphaTest);
            {$ENDIF}
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetGLAlphaFunction(cfGEqual, 0.5);
          end;
        bmAlphaTest100:
          begin
            RCI.States.UnSetGLState(stBlend);
            {$IFNDEF FPC}
            RCI.States.UnSetGLState(stAlphaTest);
            {$ENDIF}
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetGLAlphaFunction(cfGEqual, 1);
          end;
        bmModulate:
          begin
            RCI.States.SetGLState(stBlend);
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetBlendFunc(bfDstColor, bfZero);
          end;
      end;
    if moIgnoreFog in FMaterialOptions then
      if stFog in RCI.States.EnabledStates then
      begin
        RCI.States.UnSetGLState(stFog);
        Inc(RCI.FogDisabledCount);
      end;
  end;
end;
{ @end $4EF554 }

{ @routine $4EF7A0 TOSWMaterial_UnApplyNoTexture }
function TOSWMaterial.UnApplyNoTexture(var RCI: TRenderContextInfo): Boolean;
begin
  if Assigned(CurrentLibMaterial) then
    Result := CurrentLibMaterial.UnApplyNoTexture(RCI)
  else
  begin
    if FBlendingMode in [bmAlphaTest50, bmAlphaTest100] then RCI.States.SetGLAlphaFunction(cfGreater, 0);
    if (moNoLighting in FMaterialOptions) and (RCI.LightingDisabledCount > 0) then
    begin
      RCI.LightingDisabledCount := RCI.LightingDisabledCount - 1;
      if RCI.LightingDisabledCount = 0 then RCI.States.SetGLState(stLighting);
    end;
    if (moIgnoreFog in FMaterialOptions) and (RCI.FogDisabledCount > 0) then
    begin
      RCI.FogDisabledCount := RCI.FogDisabledCount - 1;
      if RCI.FogDisabledCount = 0 then RCI.States.SetGLState(stFog);
    end;
    Result := False;
  end;
end;
{ @end $4EF7A0 }

{ @routine $4EF810 TOSWMaterial_Apply }
procedure TOSWMaterial.Apply(var RCI: TRenderContextInfo);
begin
  if Assigned(CurrentLibMaterial) then
    CurrentLibMaterial.Apply(RCI)
  else
  begin
    if moNoLighting in FMaterialOptions then
      if stLighting in RCI.States.EnabledStates then
      begin
        RCI.States.UnSetGLState(stLighting);
        Inc(RCI.LightingDisabledCount);
      end;
    if stLighting in RCI.States.EnabledStates then
      FrontProperties.Apply(RCI, $0404)
    else
      FrontProperties.ApplyNoLighting(RCI, $0404);
    if stCullFace in RCI.States.EnabledStates then
    begin
      case FFaceCulling of
        fcBufferDefault:
          if not RCI.FaceCulling then
          begin
            RCI.States.UnSetGLState(stCullFace);
            BackProperties.Apply(RCI, $0405);
          end;
        fcCull: ;
        fcNoCull:
          begin
            RCI.States.UnSetGLState(stCullFace);
            BackProperties.Apply(RCI, $0405);
          end;
      end;
    end
    else
      case FFaceCulling of
        fcBufferDefault:
          if RCI.FaceCulling then RCI.States.SetGLState(stCullFace)
          else BackProperties.Apply(RCI, $0405);
        fcCull: RCI.States.SetGLState(stCullFace);
        fcNoCull: BackProperties.Apply(RCI, $0405);
      end;
    if not RCI.IgnoreBlendingRequests then
      case FBlendingMode of
        bmOpaque:
          begin
            RCI.States.UnSetGLState(stBlend);
            RCI.States.UnSetGLState(stAlphaTest);
          end;
        bmTransparency:
          begin
            RCI.States.SetGLState(stBlend);
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
          end;
        bmAdditive:
          begin
            RCI.States.SetGLState(stBlend);
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetBlendFunc(bfSrcAlpha, bfOne);
          end;
        bmAlphaTest50:
          begin
            RCI.States.UnSetGLState(stBlend);
            {$IFNDEF FPC}
            RCI.States.UnSetGLState(stAlphaTest);
            {$ENDIF}
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetGLAlphaFunction(cfGEqual, 0.5);
          end;
        bmAlphaTest100:
          begin
            RCI.States.UnSetGLState(stBlend);
            {$IFNDEF FPC}
            RCI.States.UnSetGLState(stAlphaTest);
            {$ENDIF}
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetGLAlphaFunction(cfGEqual, 1);
          end;
        bmModulate:
          begin
            RCI.States.SetGLState(stBlend);
            RCI.States.SetGLState(stAlphaTest);
            RCI.States.SetBlendFunc(bfDstColor, bfZero);
          end;
      end;
    if moIgnoreFog in FMaterialOptions then
      if stFog in RCI.States.EnabledStates then
      begin
        RCI.States.UnSetGLState(stFog);
        Inc(RCI.FogDisabledCount);
      end;
    if not Assigned(FTextureEx) then
    begin
      if Assigned(FTexture) then FTexture.Apply(RCI)
      else if Assigned(FLibTexture) then FLibTexture.Texture.Apply(RCI);
    end
    else if Assigned(FTexture) then
    begin
      if not FTextureEx.IsTextureEnabled(0) then FTexture.Apply(RCI)
      else if FTextureEx.Count > 0 then FTextureEx.Apply(RCI);
    end
    else if Assigned(FLibTexture) then
    begin
      if not FTextureEx.IsTextureEnabled(0) then FLibTexture.Texture.Apply(RCI)
      else if FTextureEx.Count > 0 then FTextureEx.Apply(RCI);
    end;
  end;
end;
{ @end $4EF810 }

{ @routine $4EFAFC TOSWMaterial_UnApply }
function TOSWMaterial.UnApply(var RCI: TRenderContextInfo): Boolean;
begin
  if Assigned(CurrentLibMaterial) then
    Result := CurrentLibMaterial.UnApply(RCI)
  else
  begin
    if FBlendingMode in [bmAlphaTest50, bmAlphaTest100] then RCI.States.SetGLAlphaFunction(cfGreater, 0);
    if (moNoLighting in FMaterialOptions) and (RCI.LightingDisabledCount > 0) then
    begin
      RCI.LightingDisabledCount := RCI.LightingDisabledCount - 1;
      if RCI.LightingDisabledCount = 0 then RCI.States.SetGLState(stLighting);
    end;
    if (moIgnoreFog in FMaterialOptions) and (RCI.FogDisabledCount > 0) then
    begin
      RCI.FogDisabledCount := RCI.FogDisabledCount - 1;
      if RCI.FogDisabledCount = 0 then RCI.States.SetGLState(stFog);
    end;
    {$IFDEF FPC}
    if Assigned(FTexture) and (not FTexture.FDisabled) and ((FTextureEx = nil) or (not FTextureEx.IsTextureEnabled(0))) then
      FTexture.UnApply(RCI)
    else if Assigned(FTextureEx) then
      FTextureEx.UnApply(RCI)
    else if Assigned(FLibTexture) then
      FLibTexture.Texture.UnApply(RCI);
    {$ELSE}
    if Assigned(FTexture) and not FTexture.Disabled and not FTextureEx.IsTextureEnabled(0) then
      FTexture.UnApply(RCI)
    else if Assigned(FTextureEx) then
      FTextureEx.UnApply(RCI)
    else if Assigned(FLibTexture) then
      FLibTexture.Texture.UnApply(RCI);
    {$ENDIF}
    Result := False;
  end;
end;
{ @end $4EFAFC }

{ @routine $4EFBB8 TOSWMaterial_Assign }
procedure TOSWMaterial.Assign(Source: TPersistent);
begin
  if Assigned(Source) and (Source is TOSWMaterial) then
  with TOSWMaterial(Source) do
  begin
    if Assigned(FBackProperties) then
      Self.BackProperties.Assign(BackProperties)
    else
      OSWCrossPlatform.FreeAndNil(Self.FBackProperties);
    Self.FrontProperties.Assign(FrontProperties);
    Self.FBlendingMode := FBlendingMode;
    Self.FMaterialOptions := FMaterialOptions;
    if Assigned(FTexture) then
      Self.GetTexture.Assign(FTexture)
    else
      OSWCrossPlatform.FreeAndNil(Self.FTexture);
    Self.FFaceCulling := FFaceCulling;
    Self.FMaterialLibrary := FMaterialLibrary;
    Self.SetLibMaterialName(LibMaterialName);
    Self.GetTextureEx.Assign(GetTextureEx);
    Self.RegUserEnabled := RegUserEnabled;
    Self.NotifyTexEnabled := NotifyTexEnabled;
    Self.FTextureLibrary := FTextureLibrary;
    Self.SetLibTextureName(FLibTextureName);
  end
  else
    inherited Assign(Source);
end;
{ @end $4EFBB8 }

{ @routine $4EFC90 TOSWMaterial_NotifyChange }
procedure TOSWMaterial.NotifyChange(Sender: TObject);
begin
  if Assigned(FOwner) then
    if FOwner is TOSWBaseSceneObject then
      TOSWBaseSceneObject(FOwner).NotifyChange(Self)
    else if FOwner is TOSWLibMaterial then
      TOSWLibMaterial(FOwner).NotifyUsers;
end;
{ @end $4EFC90 }

{ @routine $4EFCD4 TOSWMaterial_NotifyTexMapChange }
procedure TOSWMaterial.NotifyTexMapChange(Sender: TObject);
begin
  if Assigned(FOwner) then
    if FOwner is TOSWBaseSceneObject then
      TOSWBaseSceneObject(FOwner).StructureChanged
    else if FOwner is TOSWLibMaterial then
      TOSWLibMaterial(FOwner).NotifyUsersOfTexMapChange;
end;
{ @end $4EFCD4 }

{ @routine $4EFD18 TOSWMaterial_DestroyHandles }
procedure TOSWMaterial.DestroyHandles;
begin
  if FTexture <> nil then
  begin
    FTexture.DestroyHandles;
  end;
end;
{ @end $4EFD18 }

{ @routine $4EFD28 TOSWMaterial_Blended }
function TOSWMaterial.Blended: Boolean;
begin
  if Assigned(CurrentLibMaterial) then
    Result := CurrentLibMaterial.Material.Blended
  else
    Result := not (FBlendingMode in [bmOpaque, bmAlphaTest50, bmAlphaTest100]);
end;
{ @end $4EFD28 }

{ @scaffold TOSWMaterial_HasSecondaryTexture }
function TOSWMaterial.HasSecondaryTexture: Boolean;
begin
  Result := Assigned(CurrentLibMaterial) and Assigned(CurrentLibMaterial.FSecondMaterial);
end;
{ @endscaffold TOSWMaterial_HasSecondaryTexture }

{ @scaffold TOSWMaterial_MaterialIsLinkedToLib }
function TOSWMaterial.MaterialIsLinkedToLib: Boolean;
begin
  Result := Assigned(CurrentLibMaterial);
end;
{ @endscaffold TOSWMaterial_MaterialIsLinkedToLib }

{ @routine $4EFD50 TOSWMaterial_GetActualPrimaryTexture }
function TOSWMaterial.GetActualPrimaryTexture: TOSWTexture;
begin
  if Assigned(CurrentLibMaterial) then Result := CurrentLibMaterial.Material.GetTexture
  else Result := GetTexture;
end;
{ @end $4EFD50 }

{ @routine $4EFD68 TOSWMaterial_GetActPrimTexWidthScaled }
function TOSWMaterial.GetActPrimTexWidthScaled: Integer;
begin
  if Assigned(CurrentLibMaterial) then Result := OSWGeometry.Round(
    CurrentLibMaterial.Material.GetTexture.FTextureWidth * CurrentLibMaterial.TextureScale.FCoords[0])
  else Result := GetTexture.FTextureWidth;
end;
{ @end $4EFD68 }

{ @routine $4EFDA4 TOSWMaterial_GetActPrimTexHeightScaled }
function TOSWMaterial.GetActPrimTexHeightScaled: Integer;
begin
  if Assigned(CurrentLibMaterial) then Result := OSWGeometry.Round(
    CurrentLibMaterial.Material.GetTexture.FTextureHeight * CurrentLibMaterial.TextureScale.FCoords[1])
  else Result := GetTexture.FTextureHeight;
end;
{ @end $4EFDA4 }

{ @routine $4EFDE0 TOSWLibMaterial_Create }
constructor TOSWLibMaterial.Create(Collection: TCollection);
begin
  inherited;
  FUsers := TList.Create;
  FName := TOSWLibMaterials(Collection).MakeUniqueName('LibMaterial');
  FNameHash := ComputeNameHashKey(FName);
  FMaterial := TOSWMaterial.Create(Self);
  FMaterial.GetTexture.FOnTextureNeeded := DoOnTextureNeeded;
  FTextureOffset := TOSWCoordinates.CreateInitialized(Self, NullHmgVector, csUnknown);
  FTextureOffset.OnNotifyChange := OnNotifyChange;
  FTextureScale := TOSWCoordinates.CreateInitialized(Self, XYZHmgVector, csUnknown);
  FTextureScale.OnNotifyChange := OnNotifyChange;
  FTextureMatrixIdentity := True;
  FShaderTextures := TOSWShaderTexEx.Create(Self);
  FRequested := False;
end;
{ @end $4EFDE0 }

{ @routine $4EFF24 TOSWLibMaterial_Destroy }
destructor TOSWLibMaterial.Destroy;
var
  Index: Integer;
  User: TObject;
begin
  SetShader(nil);
  SetTexture2Name('');
  for Index := 0 to FUsers.Count - 1 do
  begin
    User := TObject(FUsers[Index]);
    if User is TOSWMaterial then
      TOSWMaterial(User).NotifyLibMaterialDestruction
    else if User is TOSWLibMaterial then
    begin
      TOSWLibMaterial(User).FSecondMaterial := nil;
      TOSWLibMaterial(User).FTexture2Name := '';
    end;
  end;
  FUsers.Free;
  FMaterial.Free;
  FTextureOffset.Free;
  FTextureScale.Free;
  FShaderTextures.Free;
  inherited;
end;
{ @end $4EFF24 }

{ @routine $4EFFE8 TOSWLibMaterial_Assign }
procedure TOSWLibMaterial.Assign(Source: TPersistent);
begin
  if Source is TOSWLibMaterial then
    with TOSWLibMaterial(Source) do
    begin
      Self.FName := TOSWLibMaterials(Self.Collection).MakeUniqueName(FName);
      Self.FNameHash := Self.ComputeNameHashKey(Self.FName);
      Self.Material.Assign(FMaterial);
      Self.TextureOffset.Assign(FTextureOffset);
      Self.TextureScale.Assign(FTextureScale);
      Self.FTexture2Name := FTexture2Name;
      Self.FShaderTextures.Assign(FShaderTextures);
      Self.CalculateTextureMatrix;
    end
  else
    inherited;
end;
{ @end $4EFFE8 }

{ @routine $4F00B0 TOSWLibMaterial_PrepareBuildList }
procedure TOSWLibMaterial.PrepareBuildList;
begin
  if Assigned(Self) then FMaterial.PrepareBuildList;
end;
{ @end $4F00B0 }

{ @routine $4F00C0 TOSWLibMaterial_ApplyNoTexture }
procedure TOSWLibMaterial.ApplyNoTexture(var RCI: TRenderContextInfo);
begin
  FMaterial.ApplyNoTexture(RCI);
end;
{ @end $4F00C0 }

{ @routine $4F00CC TOSWLibMaterial_UnApplyNoTexture }
function TOSWLibMaterial.UnApplyNoTexture(var RCI: TRenderContextInfo): Boolean;
begin
  Result := False;
  FMaterial.UnApplyNoTexture(RCI);
end;
{ @end $4F00CC }

{ @routine $4F00DC TOSWLibMaterial_Apply }
procedure TOSWLibMaterial.Apply(var RCI: TRenderContextInfo);
var
  MultiTextured: Boolean;
  {$IFDEF FPC}
  Tex: TOSWTexture;
  {$ENDIF}
begin
  {$IFDEF FPC}
  if (FShader = nil) and (FTexture2Name = '') then
  begin
    if (FMaterial.FTextureEx = nil) and (FMaterial.CurrentLibMaterial = nil) then
    begin
      if not FTextureMatrixIdentity then
      begin
        if FMaterial.FLibTexture <> nil then Tex := FMaterial.FLibTexture.Texture
        else Tex := FMaterial.FTexture;
        if (Tex <> nil) and (not Tex.FDisabled) then
          RCI.States.SetGLTextureMatrix(FTextureMatrix);
      end;
      FMaterial.Apply(RCI);
      Exit;
    end;
  end;
  {$ENDIF}
  xglBeginUpdate;
  if Assigned(FShader) then
    case FShader.FShaderStyle of
      ssHighLevel: FShader.Apply(RCI, Self);
      ssReplace:
        begin
          FShader.Apply(RCI, Self);
          xglEndUpdate;
          Exit;
        end;
    end;
  if (FTexture2Name <> '') and GL_ARB_multitexture and not vSecondTextureUnitForbidden then
  begin
    if not Assigned(FSecondMaterial) then
    begin
      FSecondMaterial := TOSWLibMaterials(Collection).GetLibMaterialByName(FTexture2Name);
      if Assigned(FSecondMaterial) then FSecondMaterial.RegisterUser(Self)
      else FTexture2Name := '';
    end;
    MultiTextured := Assigned(FSecondMaterial) and not FSecondMaterial.Material.GetTexture.Disabled;
  end
  else
    MultiTextured := False;
  if not MultiTextured then
  begin
    if {$IFDEF FPC}(not FTextureMatrixIdentity) and (not FMaterial.GetTexture.Disabled){$ELSE}not FMaterial.GetTexture.Disabled and not FTextureMatrixIdentity{$ENDIF} then
      RCI.States.SetGLTextureMatrix(FTextureMatrix);
    FMaterial.Apply(RCI);
  end
  else
  begin
    if not FTextureMatrixIdentity then RCI.States.SetGLTextureMatrix(FTextureMatrix);
    FMaterial.Apply(RCI);
    FSecondMaterial.Material.GetTexture.ApplyAsTexture2(RCI, FSecondMaterial);
    if not FMaterial.GetTexture.Disabled and (FMaterial.GetTexture.MappingMode = tmmUser) then
    begin
      if FSecondMaterial.Material.GetTexture.MappingMode = tmmUser then xglMapTexCoordToDual
      else xglMapTexCoordToMain;
    end
    else if FSecondMaterial.Material.GetTexture.MappingMode = tmmUser then xglMapTexCoordToSecond
    else xglMapTexCoordToMain;
  end;
  if Assigned(FShader) then
    case FShader.FShaderStyle of
      ssLowLevel: FShader.Apply(RCI, Self);
    end;
  xglEndUpdate;
end;
{ @end $4F00DC }

{ @routine $4F025C TOSWLibMaterial_UnApply }
function TOSWLibMaterial.UnApply(var RCI: TRenderContextInfo): Boolean;
begin
  Result := False;
  if Assigned(FShader) then
    case FShader.FShaderStyle of
      ssLowLevel: Result := FShader.UnApply(RCI);
      ssReplace:
        begin
          Result := FShader.UnApply(RCI);
          Exit;
        end;
    end;
  if not Result then
  begin
    if Assigned(FSecondMaterial) and not vSecondTextureUnitForbidden then
    begin
      FSecondMaterial.Material.GetTexture.UnApplyAsTexture2(RCI, FSecondMaterial);
      xglMapTexCoordToMain;
    end;
    FMaterial.UnApply(RCI);
    if {$IFDEF FPC}(not FTextureMatrixIdentity) and (not FMaterial.GetTexture.Disabled){$ELSE}not FMaterial.GetTexture.Disabled and not FTextureMatrixIdentity{$ENDIF} then
      RCI.States.ResetGLTextureMatrix;
    if Assigned(FShader) then
      case FShader.FShaderStyle of
        ssHighLevel: Result := FShader.UnApply(RCI);
      end;
  end;
end;
{ @end $4F025C }

{ @routine $4F0304 TOSWLibMaterial_ApplyCustTexMatrix }
procedure TOSWLibMaterial.ApplyCustTexMatrix(var RCI: TRenderContextInfo; const TextureMatrix: TMatrix);
var
  MultiTextured: Boolean;
begin
  xglBeginUpdate;
  if Assigned(FShader) then
    case FShader.FShaderStyle of
      ssHighLevel: FShader.Apply(RCI, Self);
      ssReplace:
        begin
          FShader.Apply(RCI, Self);
          xglEndUpdate;
          Exit;
        end;
    end;
  if (FTexture2Name <> '') and GL_ARB_multitexture and not vSecondTextureUnitForbidden then
  begin
    if not Assigned(FSecondMaterial) then
    begin
      FSecondMaterial := TOSWLibMaterials(Collection).GetLibMaterialByName(FTexture2Name);
      if Assigned(FSecondMaterial) then FSecondMaterial.RegisterUser(Self)
      else FTexture2Name := '';
    end;
    MultiTextured := Assigned(FSecondMaterial) and not FSecondMaterial.Material.GetTexture.Disabled;
  end
  else
    MultiTextured := False;
  if not MultiTextured then
  begin
    if not FMaterial.GetTexture.Disabled then
      RCI.States.SetGLTextureMatrix(TextureMatrix);
    FMaterial.Apply(RCI);
  end
  else
  begin
    RCI.States.SetGLTextureMatrix(TextureMatrix);
    FMaterial.Apply(RCI);
    FSecondMaterial.Material.GetTexture.ApplyAsTexture2(RCI, FSecondMaterial);
    if not FMaterial.GetTexture.Disabled and (FMaterial.GetTexture.MappingMode = tmmUser) then
    begin
      if FSecondMaterial.Material.GetTexture.MappingMode = tmmUser then xglMapTexCoordToDual
      else xglMapTexCoordToMain;
    end
    else if FSecondMaterial.Material.GetTexture.MappingMode = tmmUser then xglMapTexCoordToSecond
    else xglMapTexCoordToMain;
  end;
  if Assigned(FShader) then
    case FShader.FShaderStyle of
      ssLowLevel: FShader.Apply(RCI, Self);
    end;
  xglEndUpdate;
end;
{ @end $4F0304 }

{ @routine $4F047C TOSWLibMaterial_UnApplyCustTexMatrix }
function TOSWLibMaterial.UnApplyCustTexMatrix(var RCI: TRenderContextInfo): Boolean;
begin
  Result := False;
  if Assigned(FShader) then
    case FShader.FShaderStyle of
      ssLowLevel: Result := FShader.UnApply(RCI);
      ssReplace:
        begin
          Result := FShader.UnApply(RCI);
          Exit;
        end;
    end;
  if not Result then
  begin
    if Assigned(FSecondMaterial) and not vSecondTextureUnitForbidden then
    begin
      FSecondMaterial.Material.GetTexture.UnApplyAsTexture2(RCI, FSecondMaterial);
      xglMapTexCoordToMain;
    end;
    FMaterial.UnApply(RCI);
    if not FMaterial.GetTexture.Disabled then
      RCI.States.ResetGLTextureMatrix;
    if Assigned(FShader) then
      case FShader.FShaderStyle of
        ssHighLevel: Result := FShader.UnApply(RCI);
      end;
  end;
end;
{ @end $4F047C }

{ @routine $4F051C TOSWLibMaterial_RegisterMaterialUser }
procedure TOSWLibMaterial.RegisterUser(User: TOSWUpdateAbleObject); // @identity RegisterMaterialUser
begin
  FUsers.Add(User);
end;
{ @end $4F051C }

{ @routine $4F0528 TOSWLibMaterial_UnregisterMaterialUser }
procedure TOSWLibMaterial.UnregisterUser(User: TOSWUpdateAbleObject); // @identity UnregisterMaterialUser
begin
  FUsers.Remove(User);
end;
{ @end $4F0528 }

procedure TOSWLibMaterial.RegisterUser(User: TOSWUpdateAbleComponent);
begin
  FUsers.Add(User);
end;

procedure TOSWLibMaterial.UnregisterUser(User: TOSWUpdateAbleComponent);
begin
  FUsers.Remove(User);
end;

{ @routine $4F0534 TOSWLibMaterial_RegisterUser }
procedure TOSWLibMaterial.RegisterUser(User: TOSWLibMaterial);
begin
  FUsers.Add(User);
end;
{ @end $4F0534 }

{ @routine $4F0540 TOSWLibMaterial_UnregisterUser }
procedure TOSWLibMaterial.UnregisterUser(User: TOSWLibMaterial);
begin
  FUsers.Remove(User);
end;
{ @end $4F0540 }

{ @routine $4F054C TOSWLibMaterial_NotifyUsers }
procedure TOSWLibMaterial.NotifyUsers;
var
  Index: Integer;
  User: TObject;
begin
  if not FNotifyingUsers then
  begin
    FNotifyingUsers := True;
    try
      for Index := 0 to FUsers.Count - 1 do
      begin
        User := TObject(FUsers[Index]);
        if User is TOSWUpdateAbleObject then
          TOSWUpdateAbleObject(FUsers[Index]).NotifyChange(Self)
        else if User is TOSWUpdateAbleComponent then
          TOSWUpdateAbleComponent(FUsers[Index]).NotifyChange(Self)
        else
          TOSWLibMaterial(FUsers[Index]).NotifyUsers;
      end;
    finally
      FNotifyingUsers := False;
    end;
  end;
end;
{ @end $4F054C }

{ @routine $4F0620 TOSWLibMaterial_NotifyUsersOfTexMapChange }
procedure TOSWLibMaterial.NotifyUsersOfTexMapChange;
var
  Index: Integer;
  User: TObject;
begin
  if not FNotifyingUsers then
  begin
    FNotifyingUsers := True;
    try
      for Index := 0 to FUsers.Count - 1 do
      begin
        User := TObject(FUsers[Index]);
        if User is TOSWMaterial then
          TOSWMaterial(FUsers[Index]).NotifyTexMapChange(Self)
        else if User is TOSWLibMaterial then
          TOSWLibMaterial(FUsers[Index]).NotifyUsersOfTexMapChange
        else if User is TOSWUpdateAbleObject then
          TOSWUpdateAbleObject(FUsers[Index]).NotifyChange(Self)
        else if User is TOSWUpdateAbleComponent then
          TOSWUpdateAbleComponent(FUsers[Index]).NotifyChange(Self);
      end;
    finally
      FNotifyingUsers := False;
    end;
  end;
end;
{ @end $4F0620 }

{ @routine $4F0738 TOSWLibMaterial_GetDisplayName }
function TOSWLibMaterial.GetDisplayName: AnsiString;
begin
  Result := FName;
end;
{ @end $4F0738 }

{ @routine $4F074C TOSWLibMaterial_Loaded }
procedure TOSWLibMaterial.Loaded;
begin
  CalculateTextureMatrix;
  FMaterial.Loaded;
  FShaderTextures.Loaded;
end;
{ @end $4F074C }

{ @routine $4F076C TOSWLibMaterial_ComputeNameHashKey }
class function TOSWLibMaterial.ComputeNameHashKey(const Name: AnsiString): Integer;
var
  Index, Len: Integer;
begin
  Len := Length(Name);
  Result := Len;
  for Index := 1 to Len do
    Result := (Result shl 1) + Byte(Name[Index]);
end;
{ @end $4F076C }

{ @routine $4F0798 TOSWLibMaterial_SetName }
procedure TOSWLibMaterial.SetName(const Name: AnsiString);
begin
  if Name <> Self.FName then
  begin
    if not (csLoading in TComponent(TOSWLibMaterials(Collection).GetOwner).ComponentState) then
    begin
      if TOSWLibMaterials(Collection).GetLibMaterialByName(Name) <> Self then
        Self.FName := TOSWLibMaterials(Collection).MakeUniqueName(Name)
      else
        Self.FName := Name;
    end
    else
      Self.FName := Name;
    FNameHash := ComputeNameHashKey(Self.FName);
  end;
end;
{ @end $4F0798 }

{ @routine $4F0840 TOSWLibMaterial_SetMaterial }
procedure TOSWLibMaterial.SetMaterial(const Value: TOSWMaterial);
begin
  FMaterial.Assign(Value);
end;
{ @end $4F0840 }

{ @routine $4F0850 TOSWLibMaterial_SetTextureOffset }
procedure TOSWLibMaterial.SetTextureOffset(Value: TOSWCoordinates);
begin
  FTextureOffset.SetAsVector(Value.FCoords);
  CalculateTextureMatrix;
end;
{ @end $4F0850 }

{ @routine $4F086C TOSWLibMaterial_SetTextureScale }
procedure TOSWLibMaterial.SetTextureScale(Value: TOSWCoordinates);
begin
  FTextureScale.SetAsVector(Value.FCoords);
  CalculateTextureMatrix;
end;
{ @end $4F086C }

{ @routine $4F0888 TOSWLibMaterial_SetTexture2Name }
procedure TOSWLibMaterial.SetTexture2Name(const Name: AnsiString);
begin
  if Name <> FTexture2Name then
  begin
    if Assigned(FSecondMaterial) then
    begin
      FSecondMaterial.UnregisterUser(Self);
      FSecondMaterial := nil;
    end;
    FTexture2Name := Name;
    NotifyUsers;
  end;
end;
{ @end $4F0888 }

{ @routine $4F08C4 TOSWLibMaterial_SetShader }
procedure TOSWLibMaterial.SetShader(Value: TOSWShader);
begin
  if Value <> FShader then
  begin
    if Assigned(FShader) then FShader.UnregisterUser(Self);
    FShader := Value;
    if Assigned(FShader) then FShader.RegisterUser(Self);
    NotifyUsers;
  end;
end;
{ @end $4F08C4 }

{ @routine $4F08F8 TOSWLibMaterial_SetRequested }
procedure TOSWLibMaterial.SetRequested(Value: Boolean);
begin
  if Value <> FRequested then
  begin
    FRequested := Value;
    FShaderTextures.SetRequested(Value);
  end;
end;
{ @end $4F08F8 }

{ @routine $4F090C TOSWLibMaterial_GetLibMaterial2 }
function TOSWLibMaterial.GetLibMaterial2: TOSWLibMaterial;
begin
  if (FTexture2Name <> '') and GL_ARB_multitexture and not Assigned(FSecondMaterial) then
  begin
    FSecondMaterial := TOSWLibMaterials(Collection).GetLibMaterialByName(FTexture2Name);
    if Assigned(FSecondMaterial) then FSecondMaterial.RegisterUser(Self)
    else FTexture2Name := '';
  end;
  Result := FSecondMaterial;
end;
{ @end $4F090C }

{ @routine $4F0954 TOSWLibMaterial_SetLibMaterial2 }
procedure TOSWLibMaterial.SetLibMaterial2(Value: TOSWLibMaterial);
begin
  if Value <> FSecondMaterial then
  begin
    if Assigned(FSecondMaterial) then
    begin
      FSecondMaterial.UnregisterUser(Self);
      FSecondMaterial := nil;
    end;
    if Assigned(Value) then
    begin
      FTexture2Name := Value.Name;
      FSecondMaterial := Value;
      FSecondMaterial.RegisterUser(Self);
    end
    else
    begin
      FTexture2Name := '';
      FSecondMaterial := nil;
    end;
    NotifyUsers;
  end;
end;
{ @end $4F0954 }

{ @routine $4F09A8 TOSWLibMaterial_CalculateTextureMatrix }
procedure TOSWLibMaterial.CalculateTextureMatrix;
begin
  if FTextureOffset.AffineEquals(NullHmgVector)
     and FTextureScale.AffineEquals(XYZHmgVector) then
    FTextureMatrixIdentity := True
  else
  begin
    FTextureMatrixIdentity := False;
    FTextureMatrix := CreateScaleAndTranslationMatrix(FTextureScale.FCoords, FTextureOffset.FCoords);
  end;
  NotifyUsers;
end;
{ @end $4F09A8 }

{ @routine $4F0A0C TOSWLibMaterial_DestroyHandles }
procedure TOSWLibMaterial.DestroyHandles;
var
  Material2: TOSWLibMaterial;
begin
  FMaterial.DestroyHandles;
  if FTexture2Name <> '' then
  begin
    Material2 := TOSWLibMaterials(Collection).GetLibMaterialByName(FTexture2Name);
    if Assigned(Material2) then Material2.DestroyHandles;
  end;
end;
{ @end $4F0A0C }

{ @routine $4F0A34 TOSWLibMaterial_OnNotifyChange }
procedure TOSWLibMaterial.OnNotifyChange(Sender: TObject);
begin
  CalculateTextureMatrix;
end;
{ @end $4F0A34 }

{ @routine $4F0A3C TOSWLibMaterial_DoOnTextureNeeded }
procedure TOSWLibMaterial.DoOnTextureNeeded(Sender: TObject; var FileName: AnsiString);
var
  Library_: TOSWMaterialLibrary;
  Index: Integer;
  ResolvedFileName: AnsiString;
begin
  Library_ := TOSWMaterialLibrary((Collection as TOSWLibMaterials).GetOwner);
  if (Library_ is TOSWMaterialLibrary) and Assigned(Library_.OnTextureNeeded) then
    Library_.OnTextureNeeded(Library_, FileName);
  if (Pos(':', FileName) <= 0) and (Copy(FileName, 1, 1) <> '\') then
  begin
    if Assigned(Library_.FTexturePathList) then
      for Index := 0 to Library_.FTexturePathList.Count - 1 do
      begin
        ResolvedFileName := IncludeTrailingBackslash(Library_.FTexturePathList[Index]) + FileName;
        if FileStreamExists(ResolvedFileName) then
        begin
          FileName := ResolvedFileName;
          Break;
        end;
      end;
  end;
end;
{ @end $4F0A3C }

{ @routine $4F0B74 TOSWLibMaterials_Create }
constructor TOSWLibMaterials.Create(Owner: TComponent);
begin
  inherited Create(Owner, TOSWLibMaterial);
end;
{ @end $4F0B74 }

{ @routine $4F0BB0 TOSWLibMaterials_Loaded }
procedure TOSWLibMaterials.Loaded;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do GetItems(Index).Loaded;
end;
{ @end $4F0BB0 }

{ @routine $4F0BDC TOSWLibMaterials_SetItems }
procedure TOSWLibMaterials.SetItems(Index: Integer; Value: TOSWLibMaterial);
begin
  SetItem(Index, Value);
end;
{ @end $4F0BDC }

{ @routine $4F0BE4 TOSWLibMaterials_GetItems }
function TOSWLibMaterials.GetItems(Index: Integer): TOSWLibMaterial;
begin
  Result := TOSWLibMaterial(Items[Index]);
end;
{ @end $4F0BE4 }

{ @routine $4F0BF8 TOSWLibMaterials_DestroyHandles }
procedure TOSWLibMaterials.DestroyHandles;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do
    GetItems(Index).DestroyHandles;
end;
{ @end $4F0BF8 }

function TOSWLibMaterials.Owner : TPersistent;
begin
   Result:=GetOwner;
end;

{ @routine $4F0C24 TOSWLibMaterials_Add }
function TOSWLibMaterials.Add: TOSWLibMaterial;
begin
  Result := inherited Add as TOSWLibMaterial;
end;
{ @end $4F0C24 }

function TOSWLibMaterials.FindItemID(ID: Integer): TOSWLibMaterial;
begin
	Result:=(inherited FindItemID(ID)) as TOSWLibMaterial;
end;

{ @routine $4F0C3C TOSWLibMaterials_MakeUniqueName }
function TOSWLibMaterials.MakeUniqueName(const Base: AnsiString): AnsiString;
var
  Suffix: Integer;
begin
  Result := Base;
  Suffix := 1;
  while GetLibMaterialByName(Result) <> nil do
  begin
    Result := Base + IntToStr(Suffix);
    Inc(Suffix);
  end;
end;
{ @end $4F0C3C }

{ @routine $4F0CBC TOSWLibMaterials_GetLibIndMaterialByName }
procedure TOSWLibMaterials.GetLibIndMaterialByName(const Name: AnsiString; var Index: Integer; var Entry: TOSWLibMaterial);
var
  Hash, ItemIndex: Integer;
  Material: TOSWLibMaterial;
begin
  Hash := TOSWLibMaterial.ComputeNameHashKey(Name);
  for ItemIndex := 0 to Count - 1 do
  begin
    Material := TOSWLibMaterial(Items[ItemIndex]);
    if (Material.FNameHash = Hash) and (Material.Name = Name) then
    begin
      Index := ItemIndex;
      Entry := Material;
      Entry.SetRequested(True);
      Exit;
    end;
  end;
  Index := -1;
  Entry := nil;
end;
{ @end $4F0CBC }

{ @routine $4F0D48 TOSWLibMaterials_GetLibMaterialByName }
function TOSWLibMaterials.GetLibMaterialByName(const Name: AnsiString): TOSWLibMaterial;
var
  Hash, Index: Integer;
  Material: TOSWLibMaterial;
begin
  Hash := TOSWLibMaterial.ComputeNameHashKey(Name);
  for Index := 0 to Count - 1 do
  begin
    Material := TOSWLibMaterial(inherited Items[Index]);
    if (Material.FNameHash = Hash) and (Material.Name = Name) then
    begin
      Result := Material;
      Result.SetRequested(True);
      Exit;
    end;
  end;
  Result := nil;
end;
{ @end $4F0D48 }

{ @routine $4F0DB4 TOSWLibMaterials_GetIndexMaterialByName }
function TOSWLibMaterials.GetIndexMaterialByName(const Name: AnsiString): Integer;
var
  Entry: TOSWLibMaterial;
begin
  Entry := GetLibMaterialByName(Name);
  if Assigned(Entry) then Result := Entry.Index
  else Result := -1;
end;
{ @end $4F0DB4 }

{ @routine $4F0DC8 TOSWLibMaterials_PrepareBuildList }
procedure TOSWLibMaterials.PrepareBuildList;
var
  Index: Integer;
begin
  for Index := 0 to Count - 1 do TOSWLibMaterial(Items[Index]).PrepareBuildList;
end;
{ @end $4F0DC8 }

procedure TOSWLibMaterials.SetNamesToTStrings(aStrings : TStrings);
var
   i : Integer;
   lm : TOSWLibMaterial;
begin
   with aStrings do begin
      BeginUpdate;
      Clear;
      for i:=0 to Self.Count-1 do begin
         lm:=TOSWLibMaterial(inherited Items[i]);
         AddObject(lm.Name, lm);
      end;
      EndUpdate;
   end;
end;

procedure TOSWLibMaterials.DeleteUnusedMaterials;
var
   i : Integer;
   gotNone : Boolean;
begin
   BeginUpdate;
   repeat
      gotNone:=True;
      for i:=Count-1 downto 0 do begin
         if TOSWLibMaterial(inherited Items[i]).FUsers.Count=0 then begin
            TOSWLibMaterial(inherited Items[i]).Free;
            gotNone:=False;
         end;
      end;
   until gotNone;
   EndUpdate;
end;

{ @routine $4F0DF4 TOSWMaterialLibrary_Create }
constructor TOSWMaterialLibrary.Create(AOwner: TComponent);
begin
  inherited;
  FMaterials := TOSWLibMaterials.Create(Self);
end;
{ @end $4F0DF4 }

{ @routine $4F0E3C TOSWMaterialLibrary_Destroy }
destructor TOSWMaterialLibrary.Destroy;
begin
  FTexturePathList.Free;
  FMaterials.Free;
  FMaterials := nil;
  inherited;
end;
{ @end $4F0E3C }

{ @routine $4F0E78 TOSWMaterialLibrary_DestroyHandles }
procedure TOSWMaterialLibrary.DestroyHandles;
begin
  if Assigned(FMaterials) then FMaterials.DestroyHandles;
end;
{ @end $4F0E78 }

{ @routine $4F0E88 TOSWMaterialLibrary_Loaded }
procedure TOSWMaterialLibrary.Loaded;
begin
  FMaterials.Loaded;
  inherited;
end;
{ @end $4F0E88 }

{ @routine $4F0E9C TOSWMaterialLibrary_SetTextureLibrary }
procedure TOSWMaterialLibrary.SetTextureLibrary(Value: TOSWTextureLibrary);
var
  Index: Integer;
begin
  FTextureLibrary := Value;
  for Index := FMaterials.Count - 1 downto 0 do
    FMaterials.GetItems(Index).Material.SetTextureLibrary(Value);
end;
{ @end $4F0E9C }

{ @routine $4F0ED4 TOSWMaterialLibrary_SetMaterials }
procedure TOSWMaterialLibrary.SetMaterials(Value: TOSWLibMaterials);
begin
  FMaterials.Assign(Value);
end;
{ @end $4F0ED4 }

{ @routine $4F0EE4 TOSWMaterialLibrary_StoreMaterials }
function TOSWMaterialLibrary.StoreMaterials: Boolean;
begin
  Result := FMaterials.Count > 0;
end;
{ @end $4F0EE4 }

{ @routine $4F0FAC TOSWMaterialLibrary_SetTexturePaths }
procedure TOSWMaterialLibrary.SetTexturePaths(const Value: AnsiString);
var
  Index, Start: Integer;

  // @nested $4F0EF8 AddCurrent
  procedure AddCurrent; // @addr $4F0EF8
  var
    Path: AnsiString;
  begin
    Path := Trim(Copy(Value, Start + 1, Index - Start - 1));
    if Length(Path) > 0 then
    begin
      if Path[Length(Path)] <> '\' then Path := Path + '\';
      FTexturePathList.Add(Path);
    end;
  end;

begin
  FTexturePathList.Free;
  FTexturePathList := nil;
  FTexturePaths := Value;
  if Value <> '' then
  begin
    FTexturePathList := TStringList.Create;
    Start := 0;
    for Index := 1 to Length(Value) do
      if Value[Index] = ';' then
      begin
        AddCurrent;
        Start := Index;
      end;
    Index := Length(Value) + 1;
    AddCurrent;
  end;
end;
{ @end $4F0FAC }

{ @routine $4F1044 TOSWMaterialLibrary_WriteToFiler }
procedure TOSWMaterialLibrary.WriteToFiler(Writer: TVirtualWriter);
var
   i, j : Integer;
   libMat : TOSWLibMaterial;
   tex : TOSWTexture;
   img : TOSWTextureImage;
   pim : TOSWPersistentImage;
   ss : TStringStream;
   bmp : TBitmap;
   texExItem : TOSWTextureExItem;
   optByte : Byte;
begin
   with writer do begin
      WriteInteger(2);


      WriteInteger(FMaterials.Count);
      for i:=0 to FMaterials.Count-1 do begin

         libMat:=FMaterials.GetItems(i);
         WriteString(libMat.Name);
         tex:=libMat.Material.GetTexture;
         img:=tex.Image;
         pim:=TOSWPersistentImage(img);
         if tex.GetEnabled and (img is TOSWPersistentImage) and (pim.Picture.Graphic<>nil) then begin
            WriteBoolean(true);
            ss:=TStringStream.Create('');
            try
               bmp:=TBitmap.Create;
               try
                  bmp.Assign(pim.Picture.Graphic);
                  bmp.SaveToStream(ss);
               finally
                  bmp.Free;
               end;
               WriteString(ss.DataString);
            finally
               ss.Free;
            end;
         end else WriteBoolean(False);
         with libMat.Material.FrontProperties do begin
            Write(Ambient.AsAddress^, SizeOf(Single)*3);
            Write(Diffuse.AsAddress^, SizeOf(Single)*4);
            Write(Emission.AsAddress^, SizeOf(Single)*3);
            Write(Specular.AsAddress^, SizeOf(Single)*3);
         end;


         with libMat.Material.FrontProperties do begin
            Write(FShininess,1);
            WriteInteger(Integer(PolygonMode));
         end;
         with libMat.Material.BackProperties do begin
            Write(Ambient.AsAddress^, SizeOf(Single)*3);
            Write(Diffuse.AsAddress^, SizeOf(Single)*4);
            Write(Emission.AsAddress^, SizeOf(Single)*3);
            Write(Specular.AsAddress^, SizeOf(Single)*3);
            Write(Byte(FShininess),1);
            WriteInteger(Integer(PolygonMode));
         end;
         WriteInteger(Integer(libMat.Material.FBlendingMode));
         optByte := 0;
         if moIgnoreFog in libMat.Material.FMaterialOptions then optByte := optByte or 1;
         if moNoLighting in libMat.Material.FMaterialOptions then optByte := optByte or 2;
         WriteInteger(1);
         Write(optByte, 1);
         Write(libMat.TextureOffset.AsAddress^, SizeOf(Single)*3);
         Write(libMat.TextureScale.AsAddress^, SizeOf(Single)*3);
         WriteString(libMat.Texture2Name);


         WriteInteger(libMat.Material.TextureEx.Count);
         for j:=0 to libMat.Material.TextureEx.Count-1 do begin
            texExItem:=libMat.Material.TextureEx.Items[j];
            img:=texExItem.Texture.Image;
            pim:=TOSWPersistentImage(img);
            if texExItem.Texture.GetEnabled and (img is TOSWPersistentImage)
            and (pim.Picture.Graphic<>nil) then begin
               WriteBoolean(True);
               ss:=TStringStream.Create('');
               try
                  bmp:=TBitmap.Create;
                  try
                     bmp.Assign(pim.Picture.Graphic);
                     bmp.SaveToStream(ss);
                  finally
                     bmp.Free;
                  end;
                  WriteString(ss.DataString);
               finally
                  ss.Free;
               end;
            end else WriteBoolean(False);
            WriteInteger(texExItem.TextureIndex);
            Write(texExItem.TextureOffset.AsAddress^, SizeOf(Single)*3);
            Write(texExItem.TextureScale.AsAddress^, SizeOf(Single)*3);
         end;
      end;
   end;
end;
{ @end $4F1044 }

{ @routine $4F14E8 TOSWMaterialLibrary_ReadFromFiler }
procedure TOSWMaterialLibrary.ReadFromFiler(Reader: TVirtualReader);
var
   archiveVersion : Integer;
   libMat : TOSWLibMaterial;
   i, n, size, tex, texCount : Integer;
   LName : AnsiString;
   ss : TStringStream;
   bmp : TBitmap;
   texExItem : TOSWTextureExItem;
   optByte, skipByte : Byte;
begin
   archiveVersion:=reader.ReadInteger;
   if (archiveVersion>=0) and (archiveVersion<=2) then with reader do begin
      if not FDoNotClearMaterialsOnLoad then
         FMaterials.Clear;
      n:=ReadInteger;
      for i:=0 to n-1 do begin

         LName:=ReadString;
         if FDoNotClearMaterialsOnLoad then
            libMat:=LibMaterialByName(LName)
         else libMat:=nil;
         if ReadBoolean then begin
            ss:=TStringStream.Create(ReadString);
            try
               bmp:=TBitmap.Create;
               try
                  bmp.LoadFromStream(ss);
                  if libMat=nil then
                     libMat:=AddTextureMaterial(LName, bmp)
                  else libMat.Material.GetTexture.Image.Assign(bmp);
               finally
                  bmp.Free;
               end;
            finally
               ss.Free;
            end;
         end else begin
            if libMat=nil then begin
               libMat:=FMaterials.Add;
               libMat.SetName(LName);
            end;
         end;
         with libMat.Material.FrontProperties do begin
            Read(Ambient.AsAddress^, SizeOf(Single)*3);
            Read(Diffuse.AsAddress^, SizeOf(Single)*4);
            Read(Emission.AsAddress^, SizeOf(Single)*3);
            Read(Specular.AsAddress^, SizeOf(Single)*3);
         end;


         if archiveVersion >= 1 then begin
            with libMat.Material.FrontProperties do begin
               Read(FShininess,1);
               SetPolygonMode(TPolygonMode(ReadInteger));
            end;
            with libMat.Material.BackProperties do begin
               Read(Ambient.AsAddress^, SizeOf(Single)*3);
               Read(Diffuse.AsAddress^, SizeOf(Single)*4);
               Read(Emission.AsAddress^, SizeOf(Single)*3);
               Read(Specular.AsAddress^, SizeOf(Single)*3);
               Read(FShininess,1);
               SetPolygonMode(TPolygonMode(ReadInteger));
            end;
            libMat.Material.BlendingMode := TBlendingMode(ReadInteger);
            size:=ReadInteger;
            libMat.Material.FMaterialOptions := [];
            if size > 0 then begin
               optByte := 0;
               Read(optByte, 1);
               for tex := 2 to size do
                  Read(skipByte, 1);
               if (optByte and 1) <> 0 then Include(libMat.Material.FMaterialOptions, moIgnoreFog);
               if (optByte and 2) <> 0 then Include(libMat.Material.FMaterialOptions, moNoLighting);
            end;
            Read(libMat.TextureOffset.AsAddress^, SizeOf(Single)*3);
            Read(libMat.TextureScale.AsAddress^, SizeOf(Single)*3);
            libMat.SetTexture2Name(ReadString);
         end;


         if archiveVersion >= 2 then begin
            texCount:=ReadInteger;
            for tex:=0 to texCount-1 do begin
               texExItem:=libMat.Material.TextureEx.Add;
               if ReadBoolean then begin
                  ss:=TStringStream.Create(ReadString);
                  bmp:=TBitmap.Create;
                  try
                     bmp.LoadFromStream(ss);
                     texExItem.Texture.Image.Assign(bmp);
                     texExItem.Texture.SetEnabled(True);
                  finally
                     bmp.Free;
                     ss.Free;
                  end;
               end;
               texExItem.SetTextureIndex(ReadInteger);
               Read(texExItem.TextureOffset.AsAddress^, SizeOf(Single)*3);
               Read(texExItem.TextureScale.AsAddress^, SizeOf(Single)*3);
            end;
         end;
      end;
   end else OSWPersistentClasses.RaiseFilerException(Self.ClassType, archiveVersion);
end;
{ @end $4F14E8 }

{ @routine $4F1970 TOSWMaterialLibrary_SaveToStream }
procedure TOSWMaterialLibrary.SaveToStream(Stream: TStream);
var
   wr : TBinaryWriter;
begin
   wr:=TBinaryWriter.Create(Stream);
   try
      Self.WriteToFiler(wr);
   finally
      wr.Free;
   end;
end;
{ @end $4F1970 }

{ @routine $4F19C4 TOSWMaterialLibrary_LoadFromStream }
procedure TOSWMaterialLibrary.LoadFromStream(Stream: TStream);
var
   rd : TBinaryReader;
begin
   rd:=TBinaryReader.Create(Stream);
   try
      Self.ReadFromFiler(rd);
   finally
      rd.Free;
   end;
end;
{ @end $4F19C4 }

procedure TOSWMaterialLibrary.AddMaterialsFromStream(aStream : TStream);
begin
   FDoNotClearMaterialsOnLoad:=True;
   try
      LoadFromStream(aStream);
   finally
      FDoNotClearMaterialsOnLoad:=False;
   end;
end;

procedure TOSWMaterialLibrary.SaveToFile(const fileName : AnsiString);
var
   fs : TStream;
begin
   fs:=CreateFileStream(fileName, fmCreate, False);
   try
      SaveToStream(fs);
   finally
      fs.Free;
   end;
end;

procedure TOSWMaterialLibrary.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(Path, fmOpenRead + fmShareDenyNone, False);
  try
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TOSWMaterialLibrary.AddMaterialsFromFile(const fileName : AnsiString);
var
   fs : TStream;
begin
   fs:=CreateFileStream(fileName, fmOpenRead+fmShareDenyNone, False);
   try
      AddMaterialsFromStream(fs);
   finally
      fs.Free;
   end;
end;

{ @routine $4F1A18 TOSWMaterialLibrary_ReloadTextures }
procedure TOSWMaterialLibrary.ReloadTextures;
var
  I: Integer;
begin
  for I := FMaterials.Count - 1 downto 0 do
    if Assigned(FMaterials.GetItems(I).Material.FTexture) then
      if FMaterials.GetItems(I).Material.FTexture.IsHandleAllocated then
        FMaterials.GetItems(I).Material.FTexture.DestroyHandles;
end;
{ @end $4F1A18 }

procedure TOSWMaterialLibrary.SaveToTextFile(const Path: AnsiString);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Index, Tag: Integer;
  Name: AnsiString;
  Coordinates: TVector;
begin
  Parser := TOSWParserEx.Create;
  for Index := 0 to FMaterials.Count - 1 do
  begin
    Node := Parser.AddSection(nil, '', '', '');
    Node := Node.AddChild('Material');
    Name := FMaterials.GetItems(Index).Name;
    Node.DoAsString(Name, 'Name');
    Tag := FMaterials.GetItems(Index).Tag;
    Node.DoAsInteger(Tag, 'Tag');
    Name := '[nil]';
    Node.DoAsString(Name, 'Shader');
    Name := FMaterials.GetItems(Index).Texture2Name;
    Node.DoAsString(Name, 'Texture2Name');
    Coordinates := FMaterials.GetItems(Index).TextureOffset.FCoords;
    Node.DoAsVector(Coordinates, 'TextureOffset', 3);
    Coordinates := FMaterials.GetItems(Index).TextureScale.FCoords;
    Node.DoAsVector(Coordinates, 'TextureScale', 3);
    FMaterials.GetItems(Index).FShaderTextures.SaveToStruct(Node.AddChild('ShaderTexEx'));
    FMaterials.GetItems(Index).Material.SaveToStruct(Node);
  end;
  Parser.SaveToFile(Path);
  Parser.Free;
end;

{ @routine $4F1A78 TOSWMaterialLibrary_LoadFromTextFile }
procedure TOSWMaterialLibrary.LoadFromTextFile(const Path: AnsiString);
var
  Texture2Name, Name, ImageFile: AnsiString;
  Parser: TOSWParserEx;
  Index, Tag, ImageWidth, ImageHeight: Integer;
  Node, Coordinates: TOSWParserStruct;
  Entry, Secondary: TOSWLibMaterial;
  Value: TVector;
begin
  FMaterials.Clear;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromFile(Path);
  for Index := 0 to Parser.GetCount - 1 do
  begin
    Name := '';
    ImageFile := '';
    Entry := nil;
    Node := Parser.GetSection(Index);
    Node := Node.GetChild('Material');
    if not Node.DoAsString(Name, 'Name') then Continue;
    Node.DoAsString(ImageFile, 'Texture.Image');
    Entry := LibMaterialByName(Name);
    if Entry = nil then
      Entry := AddTextureMaterial(Name, ImageFile, False)
    else
      Entry.Material.GetTexture.Image.LoadFromFile(ImageFile);
    Entry.SetRequested(False);
    Entry.Material.LoadFromStruct(Node);
    Value := NullHmgVector;
    Node.DoAsVector(Value, 'TextureOffset', 3);
    Entry.TextureOffset.SetAsVector(Value);
    Value := TVector(XYZWHmgVector);
    Node.DoAsVector(Value, 'TextureScale', 3);
    Entry.TextureScale.SetAsVector(Value);
    if Node.IsExists('TextureCoord') then
    begin
      Coordinates := Node.GetChild('TextureCoord');
      ImageWidth := Coordinates.ReadAsInteger('ImageW', 0);
      ImageHeight := Coordinates.ReadAsInteger('ImageH', 0);
      if (ImageWidth > 0) and (ImageHeight > 0) then
      begin
        Entry.TextureOffset.SetCoordinate(0, Coordinates.ReadAsInteger('CoordX', 0) / ImageWidth);
        Entry.TextureOffset.SetCoordinate(1, 1 - Coordinates.ReadAsInteger('CoordY', 0) / ImageHeight);
        Entry.TextureScale.SetCoordinate(0, Coordinates.ReadAsInteger('CoordW', 0) / ImageWidth);
        Entry.TextureScale.SetCoordinate(1, Coordinates.ReadAsInteger('CoordH', 0) / ImageHeight);
      end;
    end;
    Tag := 0;
    Node.DoAsInteger(Tag, 'Tag');
    Entry.Tag := Tag;
    Texture2Name := '[nil]';
    Node.DoAsString(Texture2Name, 'Texture2Name');
    if (Texture2Name <> '') and not SameText(Texture2Name, '[nil]') and
      not SameText(Texture2Name, 'null') then
    begin
      Secondary := LibMaterialByName(Texture2Name);
      if Secondary = nil then Secondary := AddTextureMaterial(Name, '', False);
      Entry.SetTexture2Name(Texture2Name);
      Secondary.SetRequested(False);
    end;
    Entry.FShaderTextures.LoadFromStruct(Node.GetChild('ShaderTexEx'));
  end;
  Parser.Free;
end;
{ @end $4F1A78 }

{ @routine $4F1EF4 TOSWMaterialLibrary_AddTextureMaterial }
function TOSWMaterialLibrary.AddTextureMaterial(const Name, FileName: AnsiString;
  Persistent: Boolean): TOSWLibMaterial;
begin
  Result := FMaterials.Add;
  Result.SetName(Name);
  with Result.Material.GetTexture do
  begin
    SetMinFilter(miLinearMipmapLinear);
    SetMagFilter(maLinear);
    SetTextureMode(tmModulate);
    SetDisabled(False);
    if Persistent then
    begin
      SetImageClassName(TOSWPersistentImage.ClassName);
      if FileName <> '' then Image.LoadFromFile(FileName);
    end
    else if IsDDSFileName(FileName) then
    begin
      SetImageClassName(TOSWDDSImage.ClassName);
      TOSWDDSImage(Image).SetDDSFileName(FileName);
    end
    else
    begin
      SetImageClassName(TOSWPicFileImage.ClassName);
      TOSWPicFileImage(Image).SetPictureFileName(FileName);
    end;
  end;
end;
{ @end $4F1EF4 }

{ @routine $4F205C TOSWMaterialLibrary_AddBitmapMaterial }
function TOSWMaterialLibrary.AddTextureMaterial(const Name: AnsiString; Graphic: TGraphic): TOSWLibMaterial; // @identity AddBitmapMaterial
begin
  Result := FMaterials.Add;
  Result.SetName(Name);
  with Result.Material.GetTexture do
  begin
    SetMinFilter(miLinearMipmapLinear);
    SetMagFilter(maLinear);
    SetTextureMode(tmModulate);
    SetDisabled(False);
    Image.Assign(Graphic);
  end;
end;
{ @end $4F205C }

{ @routine $4F20B4 TOSWMaterialLibrary_LibMaterialByName }
function TOSWMaterialLibrary.LibMaterialByName(const Name: AnsiString): TOSWLibMaterial;
begin
  if Assigned(Self) then Result := FMaterials.GetLibMaterialByName(Name)
  else Result := nil;
end;
{ @end $4F20B4 }

function TOSWMaterialLibrary.ApplyMaterial(const materialName : AnsiString; var rci : TRenderContextInfo) : Boolean;
begin
   FLastAppliedMaterial:=Materials.GetLibMaterialByName(materialName);
   Result:=Assigned(FLastAppliedMaterial);
   if Result then
      FLastAppliedMaterial.Apply(rci);
end;

function TOSWMaterialLibrary.UnApplyMaterial(var rci : TRenderContextInfo) : Boolean;
begin
   if Assigned(FLastAppliedMaterial) then begin
      Result:=FLastAppliedMaterial.UnApply(rci);
      if not Result then
         FLastAppliedMaterial:=nil;
   end else Result:=False;
end;

function TOSWColorManager.FindColor(const aName: AnsiString): TVector;
var
   i : Integer;
begin
   Result:=clrBlack;
   for i:=0 to Count-1 do
      if CompareText(TColorEntry(Items[i]^).Name, AName)=0 then begin
         SetVector(Result, TColorEntry(Items[i]^).Color);
         Break;
      end;
end;

function TOSWColorManager.GetColor(const aName : AnsiString): TVector;
var
   workCopy  : AnsiString;
   delimiter : Integer;
begin
   if aName='' then
      Result:=clrBlack
   else begin
      workCopy:=Trim(AName);
      if AName[1] in ['(','[','<'] then
         workCopy:=Copy(workCopy, 2, Length(AName)-2);
      if CompareText(Copy(workCopy,1,3),'clr')=0 then
         SetVector(Result, FindColor(workCopy))
      else try
         Result:=clrBlack;
         workCopy:=Trim(workCopy);
         delimiter:=Pos(' ', workCopy);
         if (Length(workCopy)>0) and (delimiter>0) then begin
            Result[0]:=StrToFloat(Copy(workCopy, 1, delimiter-1));
            System.Delete(workCopy, 1, delimiter);
            workCopy:=TrimLeft(workCopy);
            delimiter:=Pos(' ',workCopy);
            if (Length(workCopy)>0) and (delimiter>0) then begin
               Result[1]:=StrToFloat(Copy(workCopy, 1, delimiter-1));
               System.Delete(workCopy, 1, delimiter);
               workCopy:=TrimLeft(workCopy);
               delimiter:=Pos(' ', workCopy);
               if (Length(workCopy)>0) and (delimiter>0) then begin
                  Result[2]:=StrToFloat(Copy(workCopy, 1, delimiter-1));
                  System.Delete(workCopy, 1, delimiter);
                  workCopy:=TrimLeft(workCopy);
                  Result[3]:=StrToFloat(workCopy);
               end else Result[2]:=StrToFloat(workCopy);
            end else Result[1]:=StrToFloat(workCopy);
         end else Result[0]:=StrToFloat(workCopy);
      except
         OSWCrossPlatform.InformationDlg('Wrong vector format. Use: ''<red green blue alpha>''!');
         Abort;
      end;
   end;
end;

function TOSWColorManager.GetColorName(const aColor: TVector): AnsiString;

const MinDiff = 1e-6;

var I : Integer;

begin
  for I:=0 to Count-1 do
    with TColorEntry(Items[I]^) do
      if (Abs(Color[0]-AColor[0]) < MinDiff) and
         (Abs(Color[1]-AColor[1]) < MinDiff) and
         (Abs(Color[2]-AColor[2]) < MinDiff) and
         (Abs(Color[3]-AColor[3]) < MinDiff) then
      begin
        Result := Name;
        Exit;
      end;
  Result:=Format('<%.3f %.3f %.3f %.3f>',[AColor[0],AColor[1],AColor[2],AColor[3]]);
end;

destructor TOSWColorManager.Destroy;
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      FreeMem(Items[i], SizeOf(TColorEntry));
   inherited Destroy;
end;

procedure TOSWColorManager.AddColor(const aName: AnsiString; const aColor: TVector);
var
   newEntry : PColorEntry;
begin
   New(newEntry);
   if newEntry = nil then
      raise Exception.Create('Could not allocate memory for color registration!');
   with newEntry^ do begin
     Name:=AName;
     SetVector(Color, aColor);
   end;
   Add(newEntry);
end;

procedure TOSWColorManager.EnumColors(Proc: TGetStrProc);
var
   i : Integer;
begin
   for i:=0 to Count-1 do
      Proc(TColorEntry(Items[i]^).Name);
end;

procedure TOSWColorManager.RegisterDefaultColors;
begin
  Capacity := 150;
  AddColor('clrTransparent', clrTransparent);
  AddColor('clrBlack', clrBlack);
  AddColor('clrGray05', clrGray05);
  AddColor('clrGray10', clrGray10);
  AddColor('clrGray15', clrGray15);
  AddColor('clrGray20', clrGray20);
  AddColor('clrGray25', clrGray25);
  AddColor('clrGray30', clrGray30);
  AddColor('clrGray35', clrGray35);
  AddColor('clrGray40', clrGray40);
  AddColor('clrGray45', clrGray45);
  AddColor('clrGray50', clrGray50);
  AddColor('clrGray55', clrGray55);
  AddColor('clrGray60', clrGray60);
  AddColor('clrGray65', clrGray65);
  AddColor('clrGray70', clrGray70);
  AddColor('clrGray75', clrGray75);
  AddColor('clrGray80', clrGray80);
  AddColor('clrGray85', clrGray85);
  AddColor('clrGray90', clrGray90);
  AddColor('clrGray95', clrGray95);
  AddColor('clrWhite', clrWhite);
  AddColor('clrDimGray', clrDimGray);
  AddColor('clrGray', clrGray);
  AddColor('clrLightGray', clrLightGray);
  AddColor('clrAquamarine', clrAquamarine);
  AddColor('clrBakersChoc', clrBakersChoc);
  AddColor('clrBlueViolet', clrBlueViolet);
  AddColor('clrBrass', clrBrass);
  AddColor('clrBrightGold', clrBrightGold);
  AddColor('clrBronze', clrBronze);
  AddColor('clrBronze2', clrBronze2);
  AddColor('clrBrown', clrBrown);
  AddColor('clrCadetBlue', clrCadetBlue);
  AddColor('clrCoolCopper', clrCoolCopper);
  AddColor('clrCopper', clrCopper);
  AddColor('clrCoral', clrCoral);
  AddColor('clrCornflowerBlue', clrCornflowerBlue);
  AddColor('clrDarkBrown', clrDarkBrown);
  AddColor('clrDarkGreen', clrDarkGreen);
  AddColor('clrDarkOliveGreen', clrDarkOliveGreen);
  AddColor('clrDarkOrchid', clrDarkOrchid);
  AddColor('clrDarkPurple', clrDarkPurple);
  AddColor('clrDarkSlateBlue', clrDarkSlateBlue);
  AddColor('clrDarkSlateGray', clrDarkSlateGray);
  AddColor('clrDarkSlateGrey', clrDarkSlateGrey);
  AddColor('clrDarkTan', clrDarkTan);
  AddColor('clrDarkTurquoise', clrDarkTurquoise);
  AddColor('clrDarkWood', clrDarkWood);
  AddColor('clrDkGreenCopper', clrDkGreenCopper);
  AddColor('clrDustyRose', clrDustyRose);
  AddColor('clrFeldspar', clrFeldspar);
  AddColor('clrFirebrick', clrFirebrick);
  AddColor('clrFlesh', clrFlesh);
  AddColor('clrForestGreen', clrForestGreen);
  AddColor('clrGold', clrGold);
  AddColor('clrGoldenrod', clrGoldenrod);
  AddColor('clrGreenCopper', clrGreenCopper);
  AddColor('clrGreenYellow', clrGreenYellow);
  AddColor('clrHuntersGreen', clrHuntersGreen);
  AddColor('clrIndian', clrIndian);
  AddColor('clrKhaki', clrKhaki);
  AddColor('clrLightBlue', clrLightBlue);
  AddColor('clrLightPurple', clrLightPurple);
  AddColor('clrLightSteelBlue', clrLightSteelBlue);
  AddColor('clrLightWood', clrLightWood);
  AddColor('clrLimeGreen', clrLimeGreen);
  AddColor('clrMandarinOrange', clrMandarinOrange);
  AddColor('clrMaroon', clrMaroon);
  AddColor('clrMediumAquamarine', clrMediumAquamarine);
  AddColor('clrMediumBlue', clrMediumBlue);
  AddColor('clrMediumForestGreen', clrMediumForestGreen);
  AddColor('clrMediumGoldenrod', clrMediumGoldenrod);
  AddColor('clrMediumOrchid', clrMediumOrchid);
  AddColor('clrMediumPurple', clrMediumPurple);
  AddColor('clrMediumSeaGreen', clrMediumSeaGreen);
  AddColor('clrMediumSlateBlue', clrMediumSlateBlue);
  AddColor('clrMediumSpringGreen', clrMediumSpringGreen);
  AddColor('clrMediumTurquoise', clrMediumTurquoise);
  AddColor('clrMediumViolet', clrMediumViolet);
  AddColor('clrMediumWood', clrMediumWood);
  AddColor('clrMidnightBlue', clrMidnightBlue);
  AddColor('clrNavy', clrNavy);
  AddColor('clrNavyBlue', clrNavyBlue);
  AddColor('clrNeonBlue', clrNeonBlue);
  AddColor('clrNeonPink', clrNeonPink);
  AddColor('clrNewMidnightBlue', clrNewMidnightBlue);
  AddColor('clrNewTan', clrNewTan);
  AddColor('clrOldGold', clrOldGold);
  AddColor('clrOrange', clrOrange);
  AddColor('clrOrangeRed', clrOrangeRed);
  AddColor('clrOrchid', clrOrchid);
  AddColor('clrPaleGreen', clrPaleGreen);
  AddColor('clrPink', clrPink);
  AddColor('clrPlum', clrPlum);
  AddColor('clrQuartz', clrQuartz);
  AddColor('clrRichBlue', clrRichBlue);
  AddColor('clrSalmon', clrSalmon);
  AddColor('clrScarlet', clrScarlet);
  AddColor('clrSeaGreen', clrSeaGreen);
  AddColor('clrSemiSweetChoc', clrSemiSweetChoc);
  AddColor('clrSienna', clrSienna);
  AddColor('clrSilver', clrSilver);
  AddColor('clrSkyBlue', clrSkyBlue);
  AddColor('clrSlateBlue', clrSlateBlue);
  AddColor('clrSpicyPink', clrSpicyPink);
  AddColor('clrSpringGreen', clrSpringGreen);
  AddColor('clrSteelBlue', clrSteelBlue);
  AddColor('clrSummerSky', clrSummerSky);
  AddColor('clrTan', clrTan);
  AddColor('clrThistle', clrThistle);
  AddColor('clrTurquoise', clrTurquoise);
  AddColor('clrViolet', clrViolet);
  AddColor('clrVioletRed', clrVioletRed);
  AddColor('clrVeryDarkBrown', clrVeryDarkBrown);
  AddColor('clrVeryLightPurple', clrVeryLightPurple);
  AddColor('clrWheat', clrWheat);
  AddColor('clrYellowGreen', clrYellowGreen);
  AddColor('clrGreen', clrGreen);
  AddColor('clrOlive', clrOlive);
  AddColor('clrPurple', clrPurple);
  AddColor('clrTeal', clrTeal);
  AddColor('clrRed', clrRed);
  AddColor('clrLime', clrLime);
  AddColor('clrYellow', clrYellow);
  AddColor('clrBlue', clrBlue);
  AddColor('clrFuchsia', clrFuchsia);
  AddColor('clrAqua', clrAqua);
  AddColor('clrScrollBar', clrScrollBar);
  AddColor('clrBackground', clrBackground);
  AddColor('clrActiveCaption', clrActiveCaption);
  AddColor('clrInactiveCaption', clrInactiveCaption);
  AddColor('clrMenu', clrMenu);
  AddColor('clrWindow', clrWindow);
  AddColor('clrWindowFrame', clrWindowFrame);
  AddColor('clrMenuText', clrMenuText);
  AddColor('clrWindowText', clrWindowText);
  AddColor('clrCaptionText', clrCaptionText);
  AddColor('clrActiveBorder', clrActiveBorder);
  AddColor('clrInactiveBorder', clrInactiveBorder);
  AddColor('clrAppWorkSpace', clrAppWorkSpace);
  AddColor('clrHighlight', clrHighlight);
  AddColor('clrHighlightText', clrHighlightText);
  AddColor('clrBtnFace', clrBtnFace);
  AddColor('clrBtnShadow', clrBtnShadow);
  AddColor('clrGrayText', clrGrayText);
  AddColor('clrBtnText', clrBtnText);
  AddColor('clrInactiveCaptionText', clrInactiveCaptionText);
  AddColor('clrBtnHighlight', clrBtnHighlight);
  AddColor('clr3DDkShadow', clr3DDkShadow);
  AddColor('clr3DLight', clr3DLight);
  AddColor('clrInfoText', clrInfoText);
  AddColor('clrInfoBk', clrInfoBk);
end;

procedure TOSWColorManager.RemoveColor(const aName: AnsiString);
var
   i : Integer;
begin
   for i:=0 to Count-1 do begin
      if CompareText(TColorEntry(Items[i]^).Name, aName)=0 then begin
         FreeMem(Items[i], SizeOf(TColorEntry));
         Delete(i);
         Break;
	   end;
   end;
end;

{ @routine $4F20C4 ConvertWinColor }
function ConvertWinColor(Color: TColor; Alpha: Single): TVector;
begin
  Color := OSWCrossPlatform.ColorToRGB(TColor(Color));
  Result[0] := (Color and $FF) * (1 / 255);
  Result[1] := ((Color shr 8) and $FF) * (1 / 255);
  Result[2] := ((Color shr 16) and $FF) * (1 / 255);
  Result[3] := Alpha;
end;
{ @end $4F20C4 }

function ConvertColorVector(const Color: TVector): TColor;
begin
  Result := OSWCrossPlatform.RGB(Byte(OSWGeometry.Round(255 * Color[0])),
    Byte(OSWGeometry.Round(255 * Color[1])), Byte(OSWGeometry.Round(255 * Color[2])));
end;

function ConvertColorVector(const Color: TVector; Intensity: Single): TColor;
begin
  Intensity := Intensity * 255;
  Result := OSWCrossPlatform.RGB(Byte(OSWGeometry.Round(Intensity * Color[0])),
    Byte(OSWGeometry.Round(Intensity * Color[1])), Byte(OSWGeometry.Round(Intensity * Color[2])));
end;

function ConvertRGBColor(const Color: array of Byte): TVector;
const
  Inv255 = 1 / 255;
begin
  Result[0] := Color[0] * Inv255;
  if High(Color) > 0 then Result[1] := Color[1] * Inv255 else Result[1] := 0;
  if High(Color) > 1 then Result[2] := Color[2] * Inv255 else Result[2] := 0;
  if High(Color) > 2 then Result[3] := Color[3] * Inv255 else Result[3] := 1;
end;

procedure RegisterColor(const aName : AnsiString; const aColor : TVector);
begin
   ColorManager.AddColor(AName, AColor);
end;

procedure UnregisterColor(const aName : AnsiString);
begin
   ColorManager.RemoveColor(AName);
end;

{ @routine $4F2138 TOSWFloatDataImage_Create }
constructor TOSWFloatDataImage.Create(AOwner: TPersistent);
begin
  inherited;
  FWidth := 256;
  FHeight := 256;
end;
{ @end $4F2138 }

{ @routine $4F217C TOSWFloatDataImage_Destroy }
destructor TOSWFloatDataImage.Destroy;
begin
  ReleaseBitmap32;
  inherited;
end;
{ @end $4F217C }

{ @routine $4F21A8 TOSWFloatDataImage_Assign }
procedure TOSWFloatDataImage.Assign(Source: TPersistent);
begin
  if Assigned(Source) then
  begin
    if Source is TOSWFloatDataImage then
    begin
      FWidth := TOSWFloatDataImage(Source).FWidth;
      FHeight := TOSWFloatDataImage(Source).FHeight;
      Invalidate;
    end
    else
      inherited Assign(Source);
  end
  else
    inherited Assign(Source);
end;
{ @end $4F21A8 }

{ @routine $4F21F4 TOSWFloatDataImage_SetWidth }
procedure TOSWFloatDataImage.SetWidth(Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    if FWidth < 1 then FWidth := 1;
    Invalidate;
  end;
end;
{ @end $4F21F4 }

{ @routine $4F2210 TOSWFloatDataImage_GetWidth }
function TOSWFloatDataImage.GetWidth: Integer;
begin
  Result := FWidth;
end;
{ @end $4F2210 }

{ @routine $4F2214 TOSWFloatDataImage_SetHeight }
procedure TOSWFloatDataImage.SetHeight(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    if FHeight < 1 then FHeight := 1;
    Invalidate;
  end;
end;
{ @end $4F2214 }

{ @routine $4F2230 TOSWFloatDataImage_GetHeight }
function TOSWFloatDataImage.GetHeight: Integer;
begin
  Result := FHeight;
end;
{ @end $4F2230 }

{ @routine $4F2234 TOSWFloatDataImage_GetBitmap32 }
function TOSWFloatDataImage.GetBitmap32(Target: Cardinal): TOSWBitmap32;
begin
  if not Assigned(FBitmap) then
  begin
    FBitmap := TOSWBitmap32.Create;
    FBitmap.SetWidth(FWidth);
    FBitmap.SetHeight(FHeight);
  end;
  Result := FBitmap;
end;
{ @end $4F2234 }

{ @routine $4F226C TOSWFloatDataImage_ReleaseBitmap32 }
procedure TOSWFloatDataImage.ReleaseBitmap32;
begin
  if Assigned(FBitmap) then
  begin
    FBitmap.Free;
    FBitmap := nil;
  end;
end;
{ @end $4F226C }

{ @routine $4F2284 TOSWFloatDataImage_SaveToFile }
procedure TOSWFloatDataImage.SaveToFile(const FileName: AnsiString);
begin
  SaveStringToFile(FileName, '[FloatDataImage]'#13#10'Width=' + IntToStr(GetWidth) + #13#10'Height=' + IntToStr(GetHeight));
end;
{ @end $4F2284 }

{ @routine $4F2348 TOSWFloatDataImage_LoadFromFile }
procedure TOSWFloatDataImage.LoadFromFile(const FileName: AnsiString);
var
  Lines: TStringList;
  ResolvedFileName: AnsiString;
  Stream: TStream;
begin
  ResolvedFileName := FileName;
  if Assigned(FOnTextureNeeded) then
    FOnTextureNeeded(Self, ResolvedFileName);
  if FileStreamExists(ResolvedFileName) then
  begin
    Lines := TStringList.Create;
    Stream := CreateFileStream(ResolvedFileName, fmOpenRead or fmShareDenyNone, False);
    try
      Lines.LoadFromStream(Stream);
      FWidth := StrToInt(Lines.Values['Width']);
      FHeight := StrToInt(Lines.Values['Height']);
    finally
      Stream.Free;
      Lines.Free;
    end;
  end;
end;
{ @end $4F2348 }

{ @routine $4F2478 TOSWFloatDataImage_FriendlyName }
class function TOSWFloatDataImage.FriendlyName: AnsiString;
begin
  Result := 'FloatData Image';
end;
{ @end $4F2478 }

{ @routine $4F24A4 TOSWFloatDataImage_FriendlyDescription }
class function TOSWFloatDataImage.FriendlyDescription: AnsiString;
begin
  Result := 'Image to be dynamically generated by OpenGL';
end;
{ @end $4F24A4 }

{ @routine $4F24EC TOSWFloatDataImage_NativeTextureTarget }
class function TOSWFloatDataImage.NativeTextureTarget: Cardinal;
begin
  Result := $84F5;
end;
{ @end $4F24EC }

{ @routine $4F24F4 TOSWLibTexture_Create }
constructor TOSWLibTexture.Create(Collection: TCollection);
begin
  inherited;
  FUserCount := 0;
  Texture := TOSWTexture.Create(Self);
end;
{ @end $4F24F4 }

{ @routine $4F2540 TOSWLibTexture_Destroy }
destructor TOSWLibTexture.Destroy;
begin
  Texture.Free;
  inherited;
end;
{ @end $4F2540 }

{ @routine $4F2570 TOSWLibTexture_RequestTexture }
procedure TOSWLibTexture.RequestTexture;
begin
  Inc(FUserCount);
end;
{ @end $4F2570 }

{ @routine $4F2574 TOSWLibTexture_UnrequestTexture }
procedure TOSWLibTexture.UnrequestTexture;
begin
  if FUserCount > 0 then
  begin
    FUserCount := FUserCount - 1;
    if FUserCount = 0 then Texture.DestroyHandles;
  end;
end;
{ @end $4F2574 }

{ @routine $4F258C TOSWLibTexture_LoadFromStruct }
procedure TOSWLibTexture.LoadFromStruct(Node: TOSWParserStruct);
begin
  Name := Node.ReadAsString('LibTextureName', '');
  Texture.LoadFromStruct(Node);
end;
{ @end $4F258C }

procedure TOSWLibTexture.SaveToStruct(Node: TOSWParserStruct);
begin
  Node.WriteAsString('LibTextureName', Name);
  Texture.SaveToStruct(Node);
end;

{ @routine $4F2608 TOSWTextureLibrary_Create }
constructor TOSWTextureLibrary.Create(Owner: TComponent);
begin
  inherited Create(Owner, TOSWLibTexture);
end;
{ @end $4F2608 }

{ @routine $4F2644 TOSWTextureLibrary_Destroy }
destructor TOSWTextureLibrary.Destroy;
begin
  inherited;
end;
{ @end $4F2644 }

function TOSWTextureLibrary.RequestTexture(const Name: AnsiString): TOSWLibTexture;
begin
  Result := GetLibTextureByLibName(Name);
  if Assigned(Result) then Result.RequestTexture;
end;

procedure TOSWTextureLibrary.UnrequestTexture(const Name: AnsiString);
var
  Entry: TOSWLibTexture;
begin
  Entry := GetLibTextureByLibName(Name);
  if Assigned(Entry) then Entry.UnrequestTexture;
end;

{ @routine $4F266C TOSWTextureLibrary_GetLibTextureByLibName }
function TOSWTextureLibrary.GetLibTextureByLibName(const Name: AnsiString): TOSWLibTexture;
var
  Index: Integer;
begin
  Index := IndexOf(Name);
  if Index >= 0 then
    Result := GetLibTextureByIndex(Index)
  else
    Result := nil;
end;
{ @end $4F266C }

{ @routine $4F268C TOSWTextureLibrary_GetLibTextureByIndex }
function TOSWTextureLibrary.GetLibTextureByIndex(Index: Integer): TOSWLibTexture;
begin
  Result := TOSWLibTexture(Items[Index]);
end;
{ @end $4F268C }

{ @routine $4F26A0 TOSWTextureLibrary_IndexOf }
function TOSWTextureLibrary.IndexOf(const Name: AnsiString): Integer;
begin
  for Result := Count - 1 downto 0 do
    if SameText(TOSWLibTexture(Items[Result]).Name, Name) then Exit;
  Result := -1;
end;
{ @end $4F26A0 }

function TOSWTextureLibrary.IndexOf(Texture: TOSWTexture): Integer;
begin
  for Result := Count - 1 downto 0 do
    if TOSWLibTexture(Items[Result]).Texture = Texture then Exit;
  Result := -1;
end;

{ @routine $4F26DC TOSWTextureLibrary_LoadFromFile }
procedure TOSWTextureLibrary.LoadFromFile(const FileName: AnsiString);
var
  Parser: TOSWParserEx;
  Index: Integer;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromFile(FileName) then
    for Index := 0 to Parser.GetCount - 1 do
      Add.LoadFromStruct(Parser.GetSection(Index));
  Parser.Free;
  Self.FileName := FileName;
end;
{ @end $4F26DC }

procedure TOSWTextureLibrary.SaveToFile(const Path: AnsiString);
var
  Parser: TOSWParserEx;
  Index: Integer;
begin
  Parser := TOSWParserEx.Create;
  for Index := 0 to Count - 1 do
    GetLibTextureByIndex(Index).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToFile(Path);
  Parser.Free;
  FileName := Path;
end;

{ @routine $4F2750 TOSWTextureLibrary_Add }
function TOSWTextureLibrary.Add: TOSWLibTexture;
begin
  Result := TOSWLibTexture(inherited Add);
  Result.Name := 'libtexture' + IntToStr(Count);
end;
{ @end $4F2750 }

procedure TOSWTextureLibrary.ReloadTextures;
var
  Index: Integer;
begin
  for Index := Count - 1 downto 0 do
    GetLibTextureByIndex(Index).Texture.DestroyHandles;
end;

initialization
  InitWinColors;
  RegisterOSWTextureImageClass(TOSWBlankImage);
  RegisterOSWTextureImageClass(TOSWPersistentImage);
  RegisterOSWTextureImageClass(TOSWPicFileImage);
  RegisterOSWTextureImageClass(TOSWCubeMapImage);
  RegisterOSWTextureImageClass(TOSWFloatDataImage);
  RegisterOSWTextureImageClass(TOSWDDSImage);
  RegisterOSWTextureImageClass(TOSWRefTextureImage);
finalization
  vColorManager.Free;
  TextureImageClasses.Free;
  TextureImageClasses := nil;
  OSWCrossPlatform.FreeAndNil(TextureImageEditorImages);
  OSWCrossPlatform.FreeAndNil(TextureImageEditors);
end.

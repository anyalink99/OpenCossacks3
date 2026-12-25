unit OSWTexture;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWContext, OSWGeometry, OSWMisc, OSWGraphics, OSWPersistentClasses, OSWSerializer,
  OSWState, dds;

type
  TOSWColor = class;
  TOSWTextureImage = class;
  TOSWRefTextureImage = class;
  TOSWTextureImageEditor = class;
  TOSWBlankImage = class;
  TOSWPictureImage = class;
  TOSWPersistentImage = class;
  TOSWPicFileImage = class;
  TOSWDDSImage = class;
  TOSWCubeMapImage = class;
  TOSWFloatDataImage = class;
  TOSWShader = class;
  TOSWMipmapControl = class;
  TOSWTexture = class;
  TOSWTextureExItem = class;
  TOSWTextureEx = class;
  TOSWShaderTexExItem = class;
  TOSWShaderTexEx = class;
  TOSWFaceProperties = class;
  TOSWLibTexture = class;
  TOSWTextureLibrary = class;
  TOSWMaterial = class;
  TOSWLibMaterial = class;
  TOSWLibMaterials = class;
  TOSWMaterialLibrary = class;
  ETexture = class;
  TOSWTextureImageClass = class of TOSWTextureImage;
  TOSWTextureImageEditorClass = class of TOSWTextureImageEditor;
  TGLSize = record
    cx: Integer;
    cy: Integer;
  end;
  TDrawState = (dsRendering, dsPicking, dsPrinting, dsCustom);
  TRenderContextInfo = record
    scene: TObject;
    buffer: TObject;
    cameraPosition: TVector;
    cameraDirection: TVector;
    cameraUp: TVector;
    modelViewMatrix: PMatrix;
    viewPortSize: TGLSize;
    renderDPI: Integer;
    currentLibMaterial: TOSWLibMaterial;
    materialLibrary: TOSWMaterialLibrary;
    lightmapLibrary: TOSWMaterialLibrary;
    fogDisabledCounter: Integer;
    lightingDisabledCounter: Integer;
    guiRenderIndex: Integer;
    drawState: TDrawState;
    objectsSorting: TOSWObjectsSorting;
    visibilityCulling: TOSWVisibilityCulling;
    GLStates: TOSWStateCache;
    rcci: TRenderContextClippingInfo;
    sceneAmbientColor: TVector;
    bufferFaceCull: Boolean;
    proxySubObject: Boolean;
    ignoreMaterials: Boolean;
    ignoreBlendingRequests: Boolean;
    amalgamating: Boolean;
    partitionRendering: Boolean;
  end;
  TOSWTextureImageAlpha = (tiaDefault, tiaAlphaFromIntensity, tiaSuperBlackTransparent, tiaLuminance, tiaLuminanceSqrt, tiaOpaque, tiaTopLeftPointColorTransparent, tiaInverseLuminance, tiaInverseLuminanceSqrt);
  TOSWTextureMode = (tmDecal, tmModulate, tmBlend, tmReplace);
  TOSWTextureWrap = (twBoth, twNone, twVertical, twHorizontal);
  TOSWTextureFormat = (tfDefault, tfRGB, tfRGBA, tfRGB16, tfRGBA16, tfAlpha, tfLuminance, tfLuminanceAlpha, tfIntensity, tfDepth, tfDepth16, tfDepth24, tfNormalMap, tfRGBAFloat16, tfRGBAFloat32);
  TOSWTextureCompression = (tcDefault, tcNone, tcStandard, tcHighQuality, tcHighSpeed);
  TOSWTextureFilteringQuality = (tfNone, tfIsotropic, tfAnisotropic, tfAnisotropic4x, tfAnisotropic8x, tfAnisotropic16x);
  TOSWTextureMappingMode = (tmmUser, tmmObjectLinear, tmmEyeLinear, tmmSphere, tmmCubeMapReflection, tmmCubeMapNormal, tmmCubeMapLight0, tmmEyePlane, tmmCubeMapCamera);
  TShininess = 0..128;
  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);
  TMaterialOption = (moIgnoreFog, moNoLighting);
  TMaterialOptions = set of TMaterialOption;
  TFaceCulling = (fcBufferDefault, fcCull, fcNoCull);
  TTextureNeededEvent = procedure(Sender: TObject; var textureFileName: string) of object;
  TOSWTextureChange = (tcImage, tcParams);
  TOSWTextureChanges = set of TOSWTextureChange;
  TOSWCubeMapTarget = (cmtPX, cmtNX, cmtPY, cmtNY, cmtPZ, cmtNZ);
  TOSWShaderStyle = (ssHighLevel, ssLowLevel, ssReplace);

  TOSWColor = class(TOSWUpdateAbleObject)
  public
    FColor: TVector;
    FPDefaultColor: PVector;
    constructor Create(AOwner: TPersistent); override; // @004FB630
    constructor CreateInitialized(P0: TPersistent; const P1: TVector; P2: TNotifyEvent); // @004FB674
    destructor Destroy; override; // @004FB6CC
    procedure Initialize(const AColor: TVector); // @004FB700
    procedure SetColorVector(const AColor: TVector); // @004FB738
    procedure SetColorComponent(Index: Integer; Value: Single); // @004FB744
    procedure SetAsWinColor(Value: TColor);
    function GetAsWinColor: TColor;
    procedure Assign(Source: TPersistent); override; // @004FB760
    procedure WriteToFiler(Writer: TWriter); // @004FB798
    procedure ReadFromFiler(Reader: TReader); // @004FB7BC
    procedure DefineProperties(Filer: TFiler); override; // @004FB7DC
    procedure ReadData(Stream: TStream); // @004FB834
    procedure WriteData(Stream: TStream); // @004FB848
    procedure NotifyChange(Sender: TObject); override; // @004FB85C
    function AsAddress: PSingle; // @004FB894
    procedure RandomColor;
    procedure SetColor(Value, Value2, Value3, Value4: Single); // @004FB898
    function Gethsva: TVector;
    procedure Sethsva(const Value: TVector);
    function GetAsString: string; // @004FB8B8
    property Red: Single index 0 read FColor[0] write SetColorComponent;
    property Green: Single index 1 read FColor[1] write SetColorComponent;
    property Blue: Single index 2 read FColor[2] write SetColorComponent;
    property Alpha: Single index 3 read FColor[3] write SetColorComponent;
    property Color: TVector read FColor write SetColorVector;
    property AsString: string read GetAsString;
    property PDefaultColor: PVector read FPDefaultColor write FPDefaultColor;
    property ColorVector: TVector write SetColorVector;
  end;

  TOSWTextureImage = class(TOSWUpdateAbleObject)
  public
    FOwnerTexture: TOSWTexture;
    FOnTextureNeeded: TTextureNeededEvent;
    constructor Create(AOwner: TPersistent); override; // @004FBEA4
    function GetKeyName: string; virtual; // @004FBEF0
    function GetHeight: Integer; virtual; abstract;
    function GetWidth: Integer; virtual; abstract;
    procedure SaveToFile(const S: string); virtual; abstract;
    procedure LoadFromFile(const FileName: string); virtual; // @004FBF78
    class function FriendlyName: string; virtual; abstract;
    destructor Destroy; override; // @004FBEFC
    class function FriendlyDescription: string; virtual; // @004FBF24
    function NativeTextureTarget: Cardinal; virtual; // @004FBF34
    procedure Invalidate; virtual; // @004FBF3C
    function GetBitmap32(AValue: Cardinal): TOSWBitmap32; virtual; abstract;
    procedure ReleaseBitmap32; virtual; // @004FBF50
    function GetDDSImage32(target: Cardinal): TDDSImage32; virtual; // @004FBF54
    procedure NotifyChange(Sender: TObject); override; // @004FBF58
    function Edit: Boolean; // @004FBF70
    property KeyName: string read GetKeyName;
    property DDSImage32[target: Cardinal]: TDDSImage32 read GetDDSImage32;
    property OnTextureNeeded: TTextureNeededEvent read FOnTextureNeeded write FOnTextureNeeded;
    property OwnerTexture: TOSWTexture read FOwnerTexture write FOwnerTexture;
  end;

  TOSWRefTextureImage = class(TOSWTextureImage)
  public
    FRefImage: TOSWTextureImage;
    function GetKeyName: string; override; // @004FBFD0
    function GetHeight: Integer; override; // @004FBFF4
    constructor Create(AOwner: TPersistent); override; // @004FC01C
    function GetWidth: Integer; override; // @004FC008
    destructor Destroy; override; // @004FC058
    procedure NotifyChange(Sender: TObject); override; // @004FC084
    function Edit: Boolean;
    procedure SaveToFile(const S: string); override; // @004FC088
    procedure LoadFromFile(const FileName: string); override; // @004FC09C
    class function FriendlyName: string; override; // @004FC0B0
    class function FriendlyDescription: string; override; // @004FC0E0
    function NativeTextureTarget: Cardinal; override; // @004FC11C
    procedure Invalidate; override; // @004FC124
    function GetBitmap32(AValue: Cardinal): TOSWBitmap32; override; // @004FC128
    procedure ReleaseBitmap32; override; // @004FC13C
    function GetDDSImage32(target: Cardinal): TDDSImage32; override; // @004FC140
    property Height: Integer read GetHeight;
    property Width: Integer read GetWidth;
    property Bitmap32[AValue: Cardinal]: TOSWBitmap32 read GetBitmap32;
    property RefImage: TOSWTextureImage read FRefImage write FRefImage;
  end;

  TOSWTextureImageEditor = class(TObject)
  public
    class function Edit(Sender: TOSWTextureImage): Boolean; virtual; abstract;
  end;

  TOSWBlankImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;
    FWidth: Integer;
    FHeight: Integer;
    constructor Create(AOwner: TPersistent); override; // @004FC158
    destructor Destroy; override; // @004FC19C
    procedure Assign(Source: TPersistent); override; // @004FC1C8
    procedure SetWidth(Value: Integer); // @004FC214
    function GetWidth: Integer; override; // @004FC230
    procedure SetHeight(Value: Integer); // @004FC234
    function GetHeight: Integer; override; // @004FC250
    function GetBitmap32(AValue: Cardinal): TOSWBitmap32; override; // @004FC254
    procedure ReleaseBitmap32; override; // @004FC28C
    procedure SaveToFile(const S: string); override; // @004FC2A4
    procedure LoadFromFile(const FileName: string); override; // @004FC364
    class function FriendlyName: string; override; // @004FC494
    class function FriendlyDescription: string; override; // @004FC4BC
    property Width: Integer read GetWidth write SetWidth;
    property Height: Integer read GetHeight write SetHeight;
    property Bitmap32[AValue: Cardinal]: TOSWBitmap32 read GetBitmap32;
    property Bitmap: TOSWBitmap32 read FBitmap write FBitmap;
  end;

  TOSWPictureImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;
    FPicture: TPicture;
    FUpdateCounter: Integer;
    constructor Create(AOwner: TPersistent); override; // @004FC4F8
    destructor Destroy; override; // @004FC530
    procedure Assign(Source: TPersistent); override; // @004FC564
    function GetHeight: Integer; override; // @004FC62C
    procedure EndUpdate;
    function GetWidth: Integer; override; // @004FC640
    function GetBitmap32(AValue: Cardinal): TOSWBitmap32; override; // @004FC654
    procedure ReleaseBitmap32; override; // @004FC708
    procedure PictureChanged(Sender: TObject); // @004FC720
    function GetPicture: TPicture; // @004FC728
    procedure SetPicture(Value: TPicture); // @004FC754
    property Height: Integer read GetHeight;
    property Width: Integer read GetWidth;
    property Bitmap32[AValue: Cardinal]: TOSWBitmap32 read GetBitmap32;
    property Picture: TPicture read GetPicture write SetPicture;
    property Bitmap: TOSWBitmap32 read FBitmap write FBitmap;
    property UpdateCounter: Integer read FUpdateCounter write FUpdateCounter;
  end;

  TOSWPersistentImage = class(TOSWPictureImage)
  public
    function GetPicture: TPicture; // @004FC728
    procedure SetPicture(Value: TPicture); // @004FC754
    constructor Create(AOwner: TPersistent); override; // @004FC76C
    destructor Destroy; override; // @004FC7A4
    procedure SaveToFile(const S: string); override; // @004FC7CC
    procedure LoadFromFile(const FileName: string); override; // @004FC7E4
    class function FriendlyName: string; override; // @004FC8B0
    class function FriendlyDescription: string; override; // @004FC8E0
  end;

  TOSWPicFileImage = class(TOSWPictureImage)
  public
    FPictureFileName: string;
    FAlreadyWarnedAboutMissingFile: Boolean;
    constructor Create(AOwner: TPersistent); override; // @004FC988
    destructor Destroy; override; // @004FC9C0
    procedure Assign(Source: TPersistent); override; // @004FC9E8
    function GetKeyName: string; override; // @004FCA1C
    procedure SetPictureFileName(const Value: string); // @004FCA30
    procedure Invalidate; override; // @004FCA5C
    function GetBitmap32(AValue: Cardinal): TOSWBitmap32; override; // @004FCAD0
    procedure SaveToFile(const S: string); override; // @004FCC14
    procedure LoadFromFile(const FileName: string); override; // @004FCC20
    class function FriendlyName: string; override; // @004FCC64
    class function FriendlyDescription: string; override; // @004FCC90
    property PictureFileName: string read FPictureFileName write SetPictureFileName;
    property AlreadyWarnedAboutMissingFile: Boolean read FAlreadyWarnedAboutMissingFile write FAlreadyWarnedAboutMissingFile;
  end;

  TOSWDDSImage = class(TOSWTextureImage)
  public
    FDDSFileName: string;
    FBitmap: TOSWBitmap32;
    FDDSImage: TObject;
    FIgnoreDDSDetailLevel: Boolean;
    FAlreadyWarnedAboutMissingFile: Boolean;
    constructor Create(AOwner: TPersistent); override; // @004FCCD4
    destructor Destroy; override; // @004FCD30
    function GetKeyName: string; override; // @004FCD68
    function GetHeight: Integer; override; // @004FCD7C
    function GetWidth: Integer; override; // @004FCD88
    procedure SetDDSFileName(const Value: string); // @004FCD94
    procedure Assign(Source: TPersistent); override; // @004FCDC0
    procedure SaveToFile(const S: string); override; // @004FCDF0
    procedure LoadFromFile(const FileName: string); override; // @004FCDFC
    class function FriendlyName: string; override; // @004FCE18
    class function FriendlyDescription: string; override; // @004FCE40
    procedure ReleaseBitmap32; override; // @004FCE84
    procedure Invalidate; override; // @004FCE90
    function GetDDSImage32(target: Cardinal): TDDSImage32; override; // @004FCEA4
    function GetBitmap32(AValue: Cardinal): TOSWBitmap32; override; // @004FCEE4
    property DDSFileName: string read FDDSFileName write SetDDSFileName;
    property IgnoreDDSDetailLevel: Boolean read FIgnoreDDSDetailLevel write FIgnoreDDSDetailLevel;
    property Height: Integer read GetHeight;
    property Width: Integer read GetWidth;
    property Bitmap32[AValue: Cardinal]: TOSWBitmap32 read GetBitmap32;
    property AlreadyWarnedAboutMissingFile: Boolean read FAlreadyWarnedAboutMissingFile write FAlreadyWarnedAboutMissingFile;
    property Bitmap: TOSWBitmap32 read FBitmap write FBitmap;
    property DDSImage: TObject read FDDSImage write FDDSImage;
  end;

  TOSWCubeMapImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;
    FUpdateCounter: Integer;
    FPicture: array[0..5] of TPicture;
    PictureFileName: array[0..5] of string;
    constructor Create(AOwner: TPersistent); override; // @004FCFD0
    destructor Destroy; override; // @004FD048
    procedure Assign(Source: TPersistent); override; // @004FD090
    function GetWidth: Integer; override; // @004FD0F8
    function GetHeight: Integer; override; // @004FD104
    function GetBitmap32(AValue: Cardinal): TOSWBitmap32; override; // @004FD110
    procedure ReleaseBitmap32; override; // @004FD200
    procedure BeginUpdate;
    procedure EndUpdate;
    procedure SaveToFile(const S: string); override; // @004FD218
    procedure LoadFromFile(const FileName: string); override; // @004FD2BC
    class function FriendlyName: string; override; // @004FD358
    function NativeTextureTarget: Cardinal; override; // @004FD384
    procedure PictureChanged(Sender: TObject); // @004FD38C
    procedure SetPicturePX(Index: Integer; Value: TPicture); // @004FD394
    procedure SetPicture(index: TOSWCubeMapTarget; const val: TPicture);
    function GetPicture(Index: Integer): TPicture; // @004FD3AC
    property PicturePX: TPicture index 0 read GetPicture write SetPicturePX;
    property PictureNX: TPicture index 1 read GetPicture write SetPicturePX;
    property PicturePY: TPicture index 2 read GetPicture write SetPicturePX;
    property PictureNY: TPicture index 3 read GetPicture write SetPicturePX;
    property PicturePZ: TPicture index 4 read GetPicture write SetPicturePX;
    property PictureNZ: TPicture index 5 read GetPicture write SetPicturePX;
    property Width: Integer read GetWidth;
    property Height: Integer read GetHeight;
    property Bitmap32[AValue: Cardinal]: TOSWBitmap32 read GetBitmap32;
    property Picture[Index: Integer]: TPicture read GetPicture;
    property Bitmap: TOSWBitmap32 read FBitmap write FBitmap;
    property UpdateCounter: Integer read FUpdateCounter write FUpdateCounter;
  end;

  TOSWFloatDataImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;
    FWidth: Integer;
    FHeight: Integer;
    constructor Create(AOwner: TPersistent); override; // @00504A90
    destructor Destroy; override; // @00504AD4
    procedure Assign(Source: TPersistent); override; // @00504B00
    procedure SetWidth(Value: Integer); // @00504B4C
    function GetWidth: Integer; override; // @00504B68
    procedure SetHeight(Value: Integer); // @00504B6C
    function GetHeight: Integer; override; // @00504B88
    function GetBitmap32(AValue: Cardinal): TOSWBitmap32; override; // @00504B8C
    procedure ReleaseBitmap32; override; // @00504BC4
    procedure SaveToFile(const S: string); override; // @00504BDC
    procedure LoadFromFile(const FileName: string); override; // @00504CA0
    class function FriendlyName: string; override; // @00504DD0
    class function FriendlyDescription: string; override; // @00504DFC
    function NativeTextureTarget: Cardinal; override; // @00504E44
    property Width: Integer read GetWidth write SetWidth;
    property Height: Integer read GetHeight write SetHeight;
    property Bitmap32[AValue: Cardinal]: TOSWBitmap32 read GetBitmap32;
    property Bitmap: TOSWBitmap32 read FBitmap write FBitmap;
  end;

  TOSWShader = class(TOSWUpdateAbleComponent)
  public
    FEnabled: Boolean;
    FLibMatUsers: TList;
    FVirtualHandle: TOSWVirtualHandle;
    FShaderStyle: TOSWShaderStyle;
    FUpdateCount: Integer;
    FShaderActive: Boolean;
    FShaderInitialized: Boolean;
    constructor Create(AOwner: TComponent); override; // @004FD3B4
    destructor Destroy; override; // @004FD418
    procedure NotifyChange(Sender: TObject); override; // @004FD488
    procedure BeginUpdate;
    procedure EndUpdate;
    procedure DoInitialize; virtual; // @004FD4C0
    procedure DoApply(const AValue: TRenderContextInfo; AObject: TObject); virtual; abstract;
    function DoUnApply(const AValue: TRenderContextInfo): Boolean; virtual; abstract;
    procedure DoFinalize; virtual; // @004FD4C4
    function GetShaderInitialized: Boolean;
    procedure InitializeShader; // @004FD4C8
    procedure FinalizeShader; // @004FD4FC
    procedure Apply(var rci: TRenderContextInfo; Sender: TObject); // @004FD594
    function UnApply(var rci: TRenderContextInfo): Boolean; // @004FD5C8
    function IsEqual(Shader: TOSWShader): Boolean; virtual; // @004FD5EC
    procedure PushUniform; virtual; abstract;
    procedure PopUniform; virtual; abstract;
    procedure SetGLState(aState: TOSWState); virtual; // @004FD5F4
    procedure UnSetGLState(aState: TOSWState); virtual; // @004FD608
    procedure MappingModeChanged(Value: Integer); virtual; // @004FD61C
    function GetAttribLocation(const S: string): Integer; virtual; abstract;
    function GetUniformLocation(const S: string): Integer; virtual; abstract;
    procedure OnVirtualHandleDestroy(Sender: TOSWVirtualHandle; var Handle: Integer); // @004FD620
    procedure OnVirtualHandleAllocate(Sender: TOSWVirtualHandle; var Handle: Integer); // @004FD630
    procedure SetEnabled(Value: Boolean); // @004FD638
    procedure RegisterUser(LibMat: TOSWLibMaterial); // @004FD644
    procedure UnRegisterUser(LibMat: TOSWLibMaterial); // @004FD668
    property Enabled: Boolean read FEnabled write SetEnabled;
    property LibMatUsers: TList read FLibMatUsers write FLibMatUsers;
    property ShaderActive: Boolean read FShaderActive write FShaderActive;
    property ShaderInitialized: Boolean read FShaderInitialized write FShaderInitialized;
    property ShaderStyle: TOSWShaderStyle read FShaderStyle write FShaderStyle;
    property UpdateCount: Integer read FUpdateCount write FUpdateCount;
    property VirtualHandle: TOSWVirtualHandle read FVirtualHandle write FVirtualHandle;
    property GLState: TOSWState write SetGLState;
  end;

  TOSWMipmapControl = class(TObject)
  public
    FOwner: TOSWTexture;
    FBaseLevel: Integer;
    FMaxLevel: Integer;
    FMinLOD: Single;
    FMaxLOD: Single;
    procedure SetBaseLevel(Value: Integer); // @004FD678
    procedure SetMaxLevel(Value: Integer); // @004FD68C
    procedure SetMinLOD(Value: Single); // @004FD6A0
    procedure SetMaxLOD(Value: Single); // @004FD6C4
    procedure ResetParams; // @004FD6E8
    procedure GetGLParams(AValue: Cardinal);
    class function DefBaseLevel: Integer; // @004FD718
    class function DefMaxLevel: Integer; // @004FD71C
    class function DefMinLOD: Single; // @004FD724
    class function DefMaxLOD: Single; // @004FD734
    procedure DefPrepareParams(AValue: Cardinal);
    procedure PrepareParams(Target: Cardinal); // @004FD744
    constructor Create(AOwner: TOSWTexture); // @004FD794
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean;
    procedure Assign(Source: TOSWMipmapControl); // @004FD7CC
    property BaseLevel: Integer read FBaseLevel write SetBaseLevel;
    property MaxLevel: Integer read FMaxLevel write SetMaxLevel;
    property MaxLOD: Single read FMaxLOD write SetMaxLOD;
    property MinLOD: Single read FMinLOD write SetMinLOD;
    property Owner: TOSWTexture read FOwner write FOwner;
  end;

  TOSWTexture = class(TOSWUpdateAbleObject)
  public
    FTextureHandle: TOSWTextureHandle;
    FTextureMode: TOSWTextureMode;
    FTextureWrap: TOSWTextureWrap;
    FClampToBorder: Boolean;
    FTextureFormat: TOSWTextureFormat;
    FMinFilter: TGLMinFilter;
    FMagFilter: TGLMagFilter;
    FChanges: TOSWTextureChanges;
    FDisabled: Boolean;
    FImage: TOSWTextureImage;
    FImageAlpha: TOSWTextureImageAlpha;
    FImageBrightness: Single;
    FImageGamma: Single;
    FMappingMode: TOSWTextureMappingMode;
    FMapSCoordinates: TOSWCoordinates4;
    FMapTCoordinates: TOSWCoordinates4;
    FMapRCoordinates: TOSWCoordinates4;
    FMapQCoordinates: TOSWCoordinates4;
    FOnTextureNeeded: TTextureNeededEvent;
    FCompression: TOSWTextureCompression;
    FRequiredMemorySize: Integer;
    FFilteringQuality: TOSWTextureFilteringQuality;
    FTexWidth: Integer;
    FTexHeight: Integer;
    FPad64: array[0..43] of Byte;
    FTextureMatrixIsIdentity: Boolean;
    TextureMatrix: TMatrix;
    FEnvColor: TOSWColor;
    FNormalMapScale: Single;
    FMipmapControl: TOSWMipmapControl;
    constructor Create(AOwner: TPersistent); override; // @004FD7F4
    destructor Destroy; override; // @004FD91C
    procedure Assign(Source: TPersistent); override; // @004FD990
    procedure NotifyChange(Sender: TObject); override; // @004FDB5C
    procedure NotifyImageChange; // @004FDB88
    procedure NotifyParamsChange; // @004FDB94
    function StoreMipmapControl: Boolean; // @004FDBA0
    procedure SetMipmapControlEnabled(Value: Boolean); // @004FDBAC
    function GetMipmapControlEnabled: Boolean; // @004FDC04
    procedure SetMipmapControlBaseLevel(Value: Integer); // @004FDC0C
    function GetMipmapControlBaseLevel: Integer; // @004FDC30
    procedure SetMipmapControlMaxLevel(Value: Integer); // @004FDC58
    function GetMipmapControlMaxLevel: Integer; // @004FDC7C
    procedure SetMipmapControlMinLOD(Value: Single); // @004FDCA4
    function GetMipmapControlMinLOD: Single; // @004FDCC8
    procedure SetMipmapControlMaxLOD(Value: Single); // @004FDCFC
    function GetMipmapControlMaxLOD: Single; // @004FDD20
    procedure SetImage(Value: TOSWTextureImage); // @004FDD54
    procedure SetImageClassName(const Value: string); // @004FDDD0
    function GetImageClassName: string; // @004FDE74
    function TextureImageRequiredMemory: Integer;
    procedure SetImageAlpha(Value: TOSWTextureImageAlpha); // @004FDEA0
    procedure SetImageBrightness(Value: Single); // @004FDEB0
    function StoreBrightness: Boolean;
    procedure SetImageGamma(Value: Single); // @004FDEEC
    function StoreGamma: Boolean;
    procedure SetMagFilter(Value: TGLMagFilter); // @004FDF28
    procedure SetMinFilter(Value: TGLMinFilter); // @004FDF38
    procedure SetTextureMode(Value: TOSWTextureMode); // @004FDF48
    procedure SetDisabled(Value: Boolean); // @004FDF58
    procedure SetEnabled(Value: Boolean); // @004FDFCC
    function GetEnabled: Boolean; // @004FDFD8
    procedure SetEnvColor(Value: TOSWColor); // @004FDFE0
    procedure SetNormalMapScale(Value: Single); // @004FDFF8
    function StoreNormalMapScale: Boolean;
    procedure SetTextureWrap(Value: TOSWTextureWrap); // @004FE044
    procedure SetTextureWrapClampToBorder(Value: Boolean);
    procedure SetTextureFormat(Value: TOSWTextureFormat); // @004FE054
    procedure SetCompression(Value: TOSWTextureCompression); // @004FE064
    procedure SetFilteringQuality(Value: TOSWTextureFilteringQuality); // @004FE074
    procedure SetMappingMode(Value: TOSWTextureMappingMode); // @004FE084
    function GetMappingsCoordinates: TOSWCoordinates4; // @004FE0D4
    procedure SetMappingsCoordinates(Value: TOSWCoordinates4); // @004FE0FC
    function GetMappingtCoordinates: TOSWCoordinates4; // @004FE114
    procedure SetMappingtCoordinates(Value: TOSWCoordinates4); // @004FE13C
    function GetMappingrCoordinates: TOSWCoordinates4; // @004FE154
    procedure SetMappingrCoordinates(Value: TOSWCoordinates4); // @004FE17C
    function GetMappingqCoordinates: TOSWCoordinates4; // @004FE194
    procedure SetMappingqCoordinates(Value: TOSWCoordinates4); // @004FE1BC
    function StoreImageClassName: Boolean;
    function GetTextureMatrixLoading: Boolean;
    procedure PrepareBuildList; // @004FE21C
    procedure ApplyMappingMode(var rci: TRenderContextInfo; AUnit: Integer); // @004FE224
    procedure UnApplyMappingMode(const AValue: TRenderContextInfo; Index: Integer);
    procedure Apply(var rci: TRenderContextInfo); // @004FE5C8
    procedure UnApply(var rci: TRenderContextInfo); // @004FE958
    procedure ApplyAsTexture2(var rci: TRenderContextInfo; LibMat: TOSWLibMaterial); // @004FE9EC
    procedure UnApplyAsTexture2(var rci: TRenderContextInfo; LibMat: TOSWLibMaterial); // @004FE9FC
    procedure ApplyAsTextureN(Index: Integer; var rci: TRenderContextInfo; LibMat: TOSWLibMaterial); // @004FEA0C
    procedure UnApplyAsTextureN(Index: Integer; var rci: TRenderContextInfo; LibMat: TOSWLibMaterial); // @004FEE5C
    function AllocateHandle: Cardinal; // @004FEF0C
    function IsHandleAllocated: Boolean; // @004FEF74
    function GetHandle: Cardinal; virtual; // @004FEF80
    procedure DestroyHandles; // @004FF060
    function IsFloatType: Boolean; // @004FF080
    function IsDepthType: Boolean; // @004FF08C
    function IsDDSType: Boolean; // @004FF098
    function IsMipMapped: Boolean; // @004FF0B8
    function OpenGLTextureFormat: Integer; // @004FF0C0
    procedure PrepareImage(target: Cardinal); virtual; // @004FF1C0
    procedure PrepareTextureFilter(AValue: Cardinal);
    procedure PrepareParams(target: Cardinal); virtual; // @004FF48C
    procedure DoOnTextureNeeded(AObject: TObject; const S: string); // @004FF790
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @004FF7A4
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @0050015C
    property ImageClassName: string read GetImageClassName write SetImageClassName;
    property Image: TOSWTextureImage read FImage write SetImage;
    property ImageAlpha: TOSWTextureImageAlpha read FImageAlpha write SetImageAlpha;
    property ImageBrightness: Single read FImageBrightness write SetImageBrightness;
    property ImageGamma: Single read FImageGamma write SetImageGamma;
    property MagFilter: TGLMagFilter read FMagFilter write SetMagFilter;
    property MinFilter: TGLMinFilter read FMinFilter write SetMinFilter;
    property TextureMode: TOSWTextureMode read FTextureMode write SetTextureMode;
    property TextureWrap: TOSWTextureWrap read FTextureWrap write SetTextureWrap;
    property TextureFormat: TOSWTextureFormat read FTextureFormat write SetTextureFormat;
    property Compression: TOSWTextureCompression read FCompression write SetCompression;
    property FilteringQuality: TOSWTextureFilteringQuality read FFilteringQuality write SetFilteringQuality;
    property MappingMode: TOSWTextureMappingMode read FMappingMode write SetMappingMode;
    property MappingSCoordinates: TOSWCoordinates4 read GetMappingsCoordinates write SetMappingsCoordinates;
    property MappingTCoordinates: TOSWCoordinates4 read GetMappingtCoordinates write SetMappingtCoordinates;
    property MappingRCoordinates: TOSWCoordinates4 read GetMappingrCoordinates write SetMappingrCoordinates;
    property MappingQCoordinates: TOSWCoordinates4 read GetMappingqCoordinates write SetMappingqCoordinates;
    property Disabled: Boolean read FDisabled write SetDisabled;
    property EnvColor: TOSWColor read FEnvColor write SetEnvColor;
    property NormalMapScale: Single read FNormalMapScale write SetNormalMapScale;
    property MipmapControl: TOSWMipmapControl read FMipmapControl;
    property MipmapControlEnabled: Boolean read GetMipmapControlEnabled write SetMipmapControlEnabled;
    property MipmapControlBaseLevel: Integer read GetMipmapControlBaseLevel write SetMipmapControlBaseLevel;
    property MipmapControlMaxLevel: Integer read GetMipmapControlMaxLevel write SetMipmapControlMaxLevel;
    property MipmapControlMinLOD: Single read GetMipmapControlMinLOD write SetMipmapControlMinLOD;
    property MipmapControlMaxLOD: Single read GetMipmapControlMaxLOD write SetMipmapControlMaxLOD;
    property Enabled: Boolean read GetEnabled write SetEnabled;
    property Handle: Cardinal read GetHandle;
    property Changes: TOSWTextureChanges read FChanges write FChanges;
    property ClampToBorder: Boolean read FClampToBorder write FClampToBorder;
    property MapQCoordinates: TOSWCoordinates4 read FMapQCoordinates write FMapQCoordinates;
    property MapRCoordinates: TOSWCoordinates4 read FMapRCoordinates write FMapRCoordinates;
    property MapSCoordinates: TOSWCoordinates4 read FMapSCoordinates write FMapSCoordinates;
    property MapTCoordinates: TOSWCoordinates4 read FMapTCoordinates write FMapTCoordinates;
    property OnTextureNeeded: TTextureNeededEvent read FOnTextureNeeded write FOnTextureNeeded;
    property RequiredMemorySize: Integer read FRequiredMemorySize write FRequiredMemorySize;
    property TexHeight: Integer read FTexHeight write FTexHeight;
    property TextureHandle: TOSWTextureHandle read FTextureHandle write FTextureHandle;
    property TextureMatrixIsIdentity: Boolean read FTextureMatrixIsIdentity write FTextureMatrixIsIdentity;
    property TextureMatrixSet: Boolean read FTextureMatrixIsIdentity write FTextureMatrixIsIdentity;
    property TexWidth: Integer read FTexWidth write FTexWidth;
  end;

  TOSWTextureExItem = class(TCollectionItem)
  public
    FTexture: TOSWTexture;
    FTextureIndex: Integer;
    FTextureOffset: TOSWCoordinates;
    FTextureScale: TOSWCoordinates;
    FTextureMatrixIsIdentity: Boolean;
    TextureMatrix: TMatrix;
    FApplied: Boolean;
    constructor Create(Collection: TCollection); override; // @0050070C
    destructor Destroy; override; // @005007C0
    procedure Assign(Source: TPersistent); override; // @00500800
    procedure NotifyChange(Sender: TObject); // @00500854
    procedure Apply(var rci: TRenderContextInfo); // @00500864
    procedure UnApply(var rci: TRenderContextInfo); // @00500910
    function GetDisplayName: string; override; // @00500990
    function GetOwner: TPersistent; override; // @005009D0
    procedure NotifyTexMapChange(Sender: TObject); // @005009D4
    procedure SetTexture(Value: TOSWTexture); // @005009E8
    procedure SetTextureIndex(Value: Integer); // @005009F4
    procedure SetTextureOffset(Value: TOSWCoordinates); // @00500A04
    procedure SetTextureScale(Value: TOSWCoordinates); // @00500A10
    procedure CalculateTextureMatrix; // @00500A1C
    procedure OnNotifyChange(Sender: TObject); // @00500A78
    property Texture: TOSWTexture read FTexture write SetTexture;
    property TextureIndex: Integer read FTextureIndex write SetTextureIndex;
    property TextureOffset: TOSWCoordinates read FTextureOffset write SetTextureOffset;
    property TextureScale: TOSWCoordinates read FTextureScale write SetTextureScale;
    property Applied: Boolean read FApplied write FApplied;
    property TextureMatrixIsIdentity: Boolean read FTextureMatrixIsIdentity write FTextureMatrixIsIdentity;
  end;

  TOSWTextureEx = class(TCollection)
  public
    FOwner: TPersistent;
    constructor Create(AOwner: TOSWMaterial); // @00500A80
    procedure NotifyChange(Sender: TObject); // @00500AC4
    procedure Apply(var rci: TRenderContextInfo); // @00500ADC
    procedure UnApply(var rci: TRenderContextInfo); // @00500B74
    function Add: TOSWTextureExItem; // @00500BB0
    procedure Loaded; // @00500BBC
    procedure SetItems(Index: Integer; ATextureExItem: TOSWTextureExItem);
    function GetItems(Index: Integer): TOSWTextureExItem; // @00500BEC
    function IsTextureEnabled(Index: Integer): Boolean; // @00500C00
    property Items[Index: Integer]: TOSWTextureExItem read GetItems; default;
    property Owner: TPersistent read FOwner write FOwner;
  end;

  TOSWShaderTexExItem = class(TObject)
  public
    FOwner: TOSWShaderTexEx;
    FLibMaterialName: string;
    FLibMaterial: TOSWLibMaterial;
    FTextureIndex: Integer;
    FPad14: array[0..19] of Byte;
    FTag: Integer;
    FApplied: Boolean;
    procedure SetLibName(const Value: string); // @00500C60
    function GetLibMat: TOSWLibMaterial; // @00500C84
    procedure SetLibMat(ALibMaterial: TOSWLibMaterial);
    procedure SetRequested(Value: Boolean); // @00500CC8
    function GetRequested: Boolean;
    constructor Create(P0: TOSWShaderTexEx); virtual; // @00500CEC
    destructor Destroy; override; // @00500D48
    procedure Assign(Source: TOSWShaderTexExItem); // @00500D70
    procedure Apply(var rci: TRenderContextInfo); // @00500DB4
    procedure UnApply(var rci: TRenderContextInfo); // @00500E20
    procedure LoadFromStruct(Node: TOSWParserStruct); // @00500E58
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @00500F08
    procedure Loaded; // @00500F74
    property LibMat: TOSWLibMaterial read GetLibMat;
    property Applied: Boolean read FApplied write FApplied;
    property LibMaterial: TOSWLibMaterial read GetLibMat write FLibMaterial;
    property LibMaterialName: string read FLibMaterialName write SetLibName;
    property Owner: TOSWShaderTexEx read FOwner write FOwner;
    property Tag: Integer read FTag write FTag;
    property TextureIndex: Integer read FTextureIndex write FTextureIndex;
    property LibName: string read FLibMaterialName write SetLibName;
    property Requested: Boolean write SetRequested;
  end;

  TOSWShaderTexEx = class(TObject)
  public
    FItems: TPersistentObjectList;
    FOwner: TOSWLibMaterial;
    procedure SetRequested(Value: Boolean); // @00500F90
    constructor Create(AOwner: TOSWLibMaterial); virtual; // @00500FC4
    destructor Destroy; override; // @00501004
    procedure Assign(Source: TOSWShaderTexEx); // @00501038
    procedure Clear; // @00501078
    function Get(Index: Integer): TOSWShaderTexExItem; // @00501084
    function Add: TOSWShaderTexExItem; // @00501090
    function Count: Integer; // @005010B4
    procedure Delete(Index: Integer);
    procedure Apply(var rci: TRenderContextInfo); // @005010BC
    procedure UnApply(var rci: TRenderContextInfo); // @00501118
    procedure LoadFromStruct(Node: TOSWParserStruct); // @00501154
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @005011BC
    procedure Loaded; // @00501228
    property Items[Index: Integer]: TOSWShaderTexExItem read Get; default;
    property Owner: TOSWLibMaterial read FOwner write FOwner;
    property Requested: Boolean write SetRequested;
  end;

  TOSWFaceProperties = class(TOSWUpdateAbleObject)
  public
    FAmbient: TOSWColor;
    FDiffuse: TOSWColor;
    FSpecular: TOSWColor;
    FEmission: TOSWColor;
    FPolygonMode: TPolygonMode;
    FShininess: TShininess;
    constructor Create(AOwner: TPersistent); override; // @004FB94C
    destructor Destroy; override; // @004FB9DC
    procedure Apply(var rci: TRenderContextInfo; aFace: Cardinal); // @004FBA24
    procedure ApplyNoLighting(var rci: TRenderContextInfo; aFace: Cardinal); // @004FBA74
    procedure Assign(Source: TPersistent); override; // @004FBAA4
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @004FBB18
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; // @004FBC9C
    procedure SetAmbient(Value: TOSWColor); // @004FBE34
    procedure SetDiffuse(Value: TOSWColor); // @004FBE48
    procedure SetEmission(Value: TOSWColor); // @004FBE5C
    procedure SetSpecular(Value: TOSWColor); // @004FBE70
    procedure SetPolygonMode(Value: TPolygonMode); // @004FBE84
    procedure SetShininess(Value: TShininess); // @004FBE90
    property Ambient: TOSWColor read FAmbient write SetAmbient;
    property Diffuse: TOSWColor read FDiffuse write SetDiffuse;
    property Emission: TOSWColor read FEmission write SetEmission;
    property Shininess: TShininess read FShininess write SetShininess;
    property PolygonMode: TPolygonMode read FPolygonMode write SetPolygonMode;
    property Specular: TOSWColor read FSpecular write SetSpecular;
    property PolygonModeValue: TPolygonMode read FPolygonMode write FPolygonMode;
  end;

  TOSWLibTexture = class(TCollectionItem)
  public
    FTexture: TOSWTexture;
    FName: string;
    FUserCount: Integer;
    constructor Create(Collection: TCollection); override; // @00504E4C
    destructor Destroy; override; // @00504E98
    procedure RequestTexture; // @00504EC8
    procedure UnRequestTexture; // @00504ECC
    procedure LoadFromStruct(Node: TOSWParserStruct); // @00504EE4
    procedure SaveToStruct(AParserStruct: TOSWParserStruct); // @00504F60
    property Name: string read FName write FName;
    property Texture: TOSWTexture read FTexture write FTexture;
    property UserCount: Integer read FUserCount write FUserCount;
  end;

  TOSWTextureLibrary = class(TOwnedCollection)
  public
    FPath: string;
    constructor Create(AOwner: TComponent); // @00504F9C
    destructor Destroy; override; // @00504FD8
    function RequestTexture(const S: string): TOSWLibTexture;
    procedure UnRequestTexture(const S: string);
    function GetLibTextureByLibName(const AName: string): TOSWLibTexture; // @00505000
    function GetLibTextureByIndex(Index: Integer): TOSWLibTexture; // @00505020
    function IndexOf(const AName: string): Integer; // @00505034
    procedure LoadFromFile(const AFileName: string); // @00505070
    procedure SaveToFile(const S: string); // @005050E4
    function Add: TOSWLibTexture; // @00505154
    procedure ReloadTextures; // @005051CC
    property LibTextureByLibName[const AName: string]: TOSWLibTexture read GetLibTextureByLibName;
    property LibTextureByIndex[Index: Integer]: TOSWLibTexture read GetLibTextureByIndex;
    property Path: string read FPath write FPath;
  end;

  TOSWMaterial = class(TOSWUpdateAbleObject)
  public
    FFrontProperties: TOSWFaceProperties;
    FBackProperties: TOSWFaceProperties;
    FBlendingMode: TBlendingMode;
    FTextureLibrary: TOSWTextureLibrary;
    FLibTextureName: string;
    FLibTexture: TOSWLibTexture;
    FTexture: TOSWTexture;
    FTextureEx: TOSWTextureEx;
    FMaterialLibrary: TOSWMaterialLibrary;
    FLibMaterialName: string;
    FMaterialOptions: TMaterialOptions;
    FFaceCulling: TFaceCulling;
    FLibMaterial: TOSWLibMaterial;
    FRegUserEnabled: Boolean;
    FNotifyTexEnabled: Boolean;
    constructor Create(AOwner: TPersistent); override; // @00501254
    destructor Destroy; override; // @005012E4
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @00501348
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; // @005015AC
    procedure SetBackProperties(Value: TOSWFaceProperties); // @00501790
    function GetBackProperties: TOSWFaceProperties; // @005017A8
    procedure SetFrontProperties(Value: TOSWFaceProperties); // @005017C8
    procedure SetBlendingMode(Value: TBlendingMode); // @005017D4
    procedure SetMaterialOptions(Value: TMaterialOptions); // @005017E0
    function GetTexture: TOSWTexture; // @005017F8
    procedure SetTexture(Value: TOSWTexture); // @00501824
    procedure SetTextureLibrary(Value: TOSWTextureLibrary); // @00501850
    function GetTextureLibrary: TOSWTextureLibrary; // @0050187C
    procedure SetLibTextureName(const Value: string); // @00501890
    procedure SetLibTexture(Value: TOSWLibTexture); // @005018EC
    procedure SetFaceCulling(Value: TFaceCulling); // @00501940
    procedure SetMaterialLibrary(Value: TOSWMaterialLibrary); // @0050194C
    procedure SetLibMaterialName(const Value: string); // @00501960
    procedure SetCurrentLibMaterial(Value: TOSWLibMaterial); // @005019CC
    function GetTextureEx: TOSWTextureEx; // @00501A38
    procedure SetTextureEx(Value: TOSWTextureEx); // @00501A58
    function StoreTextureEx: Boolean;
    procedure NotifyLibMaterialDestruction; // @00501A9C
    procedure Loaded; // @00501ABC
    function StoreMaterialProps: Boolean;
    procedure PrepareBuildList; // @00501AD8
    procedure ApplyFaceProperties(var rci: TRenderContextInfo); // @00501B08
    procedure ApplyNoTexture(var rci: TRenderContextInfo); // @00501BF4
    function UnapplyNoTexture(var rci: TRenderContextInfo): Boolean; // @00501E40
    procedure Apply(var rci: TRenderContextInfo); // @00501EB0
    function UnApply(var rci: TRenderContextInfo): Boolean; // @0050219C
    procedure Assign(Source: TPersistent); override; // @00502258
    procedure NotifyChange(Sender: TObject); override; // @00502330
    procedure NotifyTexMapChange(Sender: TObject); // @00502374
    procedure DestroyHandles; // @005023B8
    function Blended: Boolean; // @005023C8
    function HasSecondaryTexture: Boolean;
    function MaterialIsLinkedToLib: Boolean;
    function GetActualPrimaryTexture: TOSWTexture; // @005023F0
    function GetACtPrimTexWidthScaled: Integer; // @00502408
    function GetACtPrimTexHeightScaled: Integer; // @00502444
    property BackProperties: TOSWFaceProperties read GetBackProperties write SetBackProperties;
    property FrontProperties: TOSWFaceProperties read FFrontProperties write SetFrontProperties;
    property BlendingMode: TBlendingMode read FBlendingMode write SetBlendingMode;
    property MaterialOptions: TMaterialOptions read FMaterialOptions write SetMaterialOptions;
    property Texture: TOSWTexture read GetTexture write SetTexture;
    property FaceCulling: TFaceCulling read FFaceCulling write SetFaceCulling;
    property TextureLibrary: TOSWTextureLibrary read GetTextureLibrary write SetTextureLibrary;
    property LibTextureName: string read FLibTextureName write SetLibTextureName;
    property LibTexture: TOSWLibTexture read FLibTexture write SetLibTexture;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write SetMaterialLibrary;
    property LibMaterialName: string read FLibMaterialName write SetLibMaterialName;
    property LibMaterial: TOSWLibMaterial read FLibMaterial write SetCurrentLibMaterial;
    property TextureEx: TOSWTextureEx read GetTextureEx write SetTextureEx;
    property RegUserEnabled: Boolean read FRegUserEnabled write FRegUserEnabled;
    property NotifyTexEnabled: Boolean read FNotifyTexEnabled write FNotifyTexEnabled;
    property ActualPrimaryTexture: TOSWTexture read GetActualPrimaryTexture;
    property ACtPrimTexWidthScaled: Integer read GetACtPrimTexWidthScaled;
    property ACtPrimTexHeightScaled: Integer read GetACtPrimTexHeightScaled;
    property CurrentLibMaterial: TOSWLibMaterial read FLibMaterial write SetCurrentLibMaterial;
  end;

  TOSWLibMaterial = class(TCollectionItem)
  public
    userList: TList;
    FName: string;
    FNameHashKey: Integer;
    FMaterial: TOSWMaterial;
    FTextureOffset: TOSWCoordinates;
    FTextureScale: TOSWCoordinates;
    FTextureMatrixIsIdentity: Boolean;
    TextureMatrix: TMatrix;
    FTexture2Name: string;
    FShader: TOSWShader;
    notifying: Boolean;
    libMatTexture2: TOSWLibMaterial;
    FTag: Integer;
    FRequested: Boolean;
    FShaderTexEx: TOSWShaderTexEx;
    constructor Create(Collection: TCollection); override; // @00502480
    destructor Destroy; override; // @005025C4
    procedure Assign(Source: TPersistent); override; // @00502688
    procedure PrepareBuildList; // @00502750
    procedure ApplyNoTexture(var rci: TRenderContextInfo); // @00502760
    function UnapplyNoTexture(var rci: TRenderContextInfo): Boolean; // @0050276C
    procedure Apply(var rci: TRenderContextInfo); // @0050277C
    function UnApply(var rci: TRenderContextInfo): Boolean; // @005028FC
    procedure ApplyCustTexMatrix(var rci: TRenderContextInfo; const TextureMatrix: TMatrix); // @005029A4
    function UnapplyCustTexMatrix(var rci: TRenderContextInfo): Boolean; // @00502B1C
    procedure RegisterUser(Obj: TOSWUpdateAbleObject); overload; // @00502BBC
    procedure UnRegisterUser(Obj: TOSWUpdateAbleObject); overload; // @00502BC8
    procedure RegisterUser(LibMat: TOSWLibMaterial); overload; // @00502BD4
    procedure UnRegisterUser(LibMat: TOSWLibMaterial); overload; // @00502BE0
    procedure NotifyUsers; // @00502BEC
    procedure NotifyUsersOfTexMapChange; // @00502CC0
    function GetDisplayName: string; override; // @00502DD8
    procedure Loaded; // @00502DEC
    class function ComputeNameHashKey(const AName: string): Integer; // @00502E0C
    procedure SetName(const Value: string); // @00502E38
    procedure SetMaterial(Value: TOSWMaterial); // @00502EE0
    procedure SetTextureOffset(Value: TOSWCoordinates); // @00502EF0
    procedure SetTextureScale(Value: TOSWCoordinates); // @00502F0C
    procedure SetTexture2Name(const Value: string); // @00502F28
    procedure SetShader(Value: TOSWShader); // @00502F64
    procedure SetRequested(Value: Boolean); // @00502F98
    function GetLibMaterial2: TOSWLibMaterial; // @00502FAC
    procedure SetLibMaterial2(Value: TOSWLibMaterial); // @00502FF4
    procedure CalculateTextureMatrix; // @00503048
    procedure DestroyHandles; // @005030AC
    procedure OnNotifyChange(Sender: TObject); // @005030D4
    procedure DoOnTextureNeeded(AObject: TObject; var S: string); // @005030DC
    property Name: string read FName write SetName;
    property Material: TOSWMaterial read FMaterial write SetMaterial;
    property Tag: Integer read FTag write FTag;
    property TextureOffset: TOSWCoordinates read FTextureOffset write SetTextureOffset;
    property TextureScale: TOSWCoordinates read FTextureScale write SetTextureScale;
    property Texture2Name: string read FTexture2Name write SetTexture2Name;
    property LibMaterial2: TOSWLibMaterial read GetLibMaterial2 write SetLibMaterial2;
    property ShaderTexEx: TOSWShaderTexEx read FShaderTexEx;
    property Shader: TOSWShader read FShader write SetShader;
    property Requested: Boolean read FRequested write SetRequested;
    property NameHashKey: Integer read FNameHashKey write FNameHashKey;
    property TextureMatrixIsIdentity: Boolean read FTextureMatrixIsIdentity write FTextureMatrixIsIdentity;
  end;

  TOSWLibMaterials = class(TOwnedCollection)
  public
    constructor Create(AOwner: TComponent); // @00503214
    procedure Loaded; // @00503250
    procedure SetItems(Index: Integer; const Value: TOSWLibMaterial); // @0050327C
    function GetItems(Index: Integer): TOSWLibMaterial; // @00503284
    procedure DestroyHandles; // @00503298
    function Owner: TPersistent;
    function Add: TOSWLibMaterial; // @005032C4
    function FindItemID(Index: Integer): TOSWLibMaterial;
    function MakeUniqueName(const NameRoot: string): string; // @005032DC
    procedure GetLibIndMaterialByName(const AName: string; var Index: Integer; var Item: TOSWLibMaterial); // @0050335C
    function GetLibMaterialByName(const AName: string): TOSWLibMaterial; // @005033E8
    function GetIndexMaterialByName(const AName: string): Integer; // @00503454
    procedure PrepareBuildList; // @00503468
    procedure SetNameSTOtStrings(Value: TStrings);
    procedure DeleteUnusedMaterials;
    property Items[Index: Integer]: TOSWLibMaterial read GetItems write SetItems; default;
    property LibMaterialByName[const AName: string]: TOSWLibMaterial read GetLibMaterialByName;
    property IndexMaterialByName[const AName: string]: Integer read GetIndexMaterialByName;
  end;

  TOSWMaterialLibrary = class(TOSWCadenceAbleComponent)
  public
    FDoNotClearMaterialsOnLoad: Boolean;
    FMaterials: TOSWLibMaterials;
    FTexturePaths: string;
    FOnTextureNeeded: TTextureNeededEvent;
    FTexturePathList: TStringList;
    FTag: Integer;
    FTextureLibrary: TOSWTextureLibrary;
    constructor Create(AOwner: TComponent); override; // @00503494
    destructor Destroy; override; // @005034DC
    procedure DestroyHandles; // @00503518
    procedure SetTextureLibrary(Value: TOSWTextureLibrary); // @0050353C
    procedure SetMaterials(Value: TOSWLibMaterials); // @00503574
    function StoreMaterials: Boolean;
    procedure SetTexturePaths(const Value: string); // @0050364C
    procedure WriteToFiler(writer: TVirtualWriter); // @005036E4
    procedure ReadFromFiler(reader: TVirtualReader); // @00503B88
    procedure SaveToStream(aStream: TStream); virtual; // @00504010
    procedure LoadFromStream(aStream: TStream); virtual; // @00504064
    procedure AddMaterialsFromStream(Stream: TStream);
    procedure SaveToFile(const S: string);
    procedure LoadFromFile(const S: string);
    procedure AddMaterialsFromFile(const S: string);
    procedure ReloadTextures; // @005040B8
    procedure SaveToTextFile(const S: string); // @00504118
    procedure LoadFromTextFile(const S: string); // @00504380
    function AddTextureMaterial(const AName, AFileName: string; persistent: Boolean): TOSWLibMaterial; overload; // @005047FC
    function AddTextureMaterial(const AName: string; graphic: TGraphic): TOSWLibMaterial; overload; // @00504964
    function LibMaterialByName(const AName: string): TOSWLibMaterial; // @005049BC
    function ApplyMaterial(const S: string; const AValue: TRenderContextInfo): Boolean;
    function UnapplyMaterial(const AValue: TRenderContextInfo): Boolean;
    property Materials: TOSWLibMaterials read FMaterials write SetMaterials;
    property TexturePaths: string read FTexturePaths write SetTexturePaths;
    property OnTextureNeeded: TTextureNeededEvent read FOnTextureNeeded write FOnTextureNeeded;
    property TextureLibrary: TOSWTextureLibrary read FTextureLibrary write SetTextureLibrary;
    property DoNotClearMaterialsOnLoad: Boolean read FDoNotClearMaterialsOnLoad write FDoNotClearMaterialsOnLoad;
    property Tag: Integer read FTag write FTag;
    property TexturePathList: TStringList read FTexturePathList write FTexturePathList;
  end;

  ETexture = class(Exception)
  public
  end;

var
  vOSWTextureImageClasses: TList; // @00A37EC0
  vTIEClass: TList; // @00A37EC8
  vTIEEditor: TList; // @00A37ECC
  clrBackground: TVector; // @00A2988C
  clrActiveCaption: TVector; // @00A2989C
  clrInactiveCaption: TVector; // @00A298AC
  clrMenu: TVector; // @00A298BC
  clrWindow: TVector; // @00A298CC
  clrWindowFrame: TVector; // @00A298DC
  clrMenuText: TVector; // @00A298EC
  clrWindowText: TVector; // @00A298FC
  clrCaptionText: TVector; // @00A2990C
  clrActiveBorder: TVector; // @00A2991C
  clrInactiveBorder: TVector; // @00A2992C
  clrAppWorkSpace: TVector; // @00A2993C
  clrHighlight: TVector; // @00A2994C
  clrHighlightText: TVector; // @00A2995C
  clrBtnFace: TVector; // @00A2996C
  clrBtnShadow: TVector; // @00A2997C
  clrGrayText: TVector; // @00A2998C
  clrBtnText: TVector; // @00A2999C
  clrInactiveCaptionText: TVector; // @00A299AC
  clrBtnHighlight: TVector; // @00A299BC
  clr3DDkShadow: TVector; // @00A299CC
  clr3DLight: TVector; // @00A299DC
  clrInfoText: TVector; // @00A299EC
  clrInfoBk: TVector; // @00A299FC
  vDefaultFilteringQuality: TOSWTextureFilteringQuality; // @00A29A19
  clrTransparent: TVector; // @00A29A1C
  clrBlack: TVector; // @00A29A2C
  clrGray20: TVector; // @00A29A3C
  clrGray30: TVector; // @00A29A4C
  clrGray80: TVector; // @00A29A5C
  clrWhite: TVector; // @00A29A6C
  clrDimGray: TVector; // @00A29A7C
  clrDarkSlateBlue: TVector; // @00A29A8C
  clrOrange: TVector; // @00A29A9C
  clrGreen: TVector; // @00A29AAC
  clrRed: TVector; // @00A29ABC
  clrLime: TVector; // @00A29ACC
  clrYellow: TVector; // @00A29ADC
  clrBlue: TVector; // @00A29AEC
  ctOSWTextureCompression: array[TOSWTextureCompression] of string; // @00A29AFC
  ctOSWTextureFilteringQuality: array[TOSWTextureFilteringQuality] of string; // @00A29B10
  ctOSWTextureImageAlpha: array[TOSWTextureImageAlpha] of string; // @00A29B28
  ctOSWTextureMappingMode: array[TOSWTextureMappingMode] of string; // @00A29B4C
  ctOSWTextureFormat: array[TOSWTextureFormat] of string; // @00A29B70
  ctOSWTextureMode: array[TOSWTextureMode] of string; // @00A29BAC
  ctOSWTextureWrap: array[TOSWTextureWrap] of string; // @00A29BBC
  ctPolygonMode: array[TPolygonMode] of string; // @00A29BCC
  ctBlendingMode: array[TBlendingMode] of string; // @00A29BD8
  ctFaceCulling: array[TFaceCulling] of string; // @00A29BF0
  ctMaterialOption: array[TMaterialOption] of string; // @00A29BFC

function ConvertWinColor(AColor: TColor; Alpha: Single = 1): TVector; // @005049CC
function EditOSWTextureImage(ATextureImage: TOSWTextureImage): Boolean; // @004FB314
procedure RegisterOSWTextureImageEditor(ClassOfImage: TOSWTextureImageClass; EditorClass: TOSWTextureImageEditorClass); // @004FB3E8
procedure UnregisterOSWTextureImageEditor(EditorClass: TOSWTextureImageEditorClass); // @004FB434
procedure RegisterOSWTextureImageClass(ClassOfImage: TOSWTextureImageClass); // @004FB46C
function FindOSWTextureImageClass(const AClassName: string): TOSWTextureImageClass; // @004FB498
procedure SetOSWTextureImageClassesToStrings(Value: TStrings); // @004FB540
function IncludeTrailingBackslash(const Path: string): string; // @004FB5E4
function ConvertColorVector(const V: TVector): TColor; // @00504A40

implementation

uses
  OSWCrossPlatform, OSWOpenGL, OSWXOpenGL, OSWScene, OSWApplicationFileIO, OSWGraphicsFormats, OSWUtils;

function EditOSWTextureImage(ATextureImage: TOSWTextureImage): Boolean;
var
  I: Integer;
  Editor: TOSWTextureImageEditorClass;
begin
  if vTIEClass <> nil then
  begin
    I := vTIEClass.IndexOf(Pointer(ATextureImage.ClassType));
    if I >= 0 then
    begin
      Editor := TOSWTextureImageEditorClass(vTIEEditor[I]);
      Result := Editor.Edit(ATextureImage);
      Exit;
    end;
  end;
  InformationDlg(ATextureImage.ClassName + ': editing not supported.');
  Result := False;
end;

procedure RegisterOSWTextureImageEditor(ClassOfImage: TOSWTextureImageClass; EditorClass: TOSWTextureImageEditorClass); {@004FB3E8}
begin
end;

procedure UnregisterOSWTextureImageEditor(EditorClass: TOSWTextureImageEditorClass); {@004FB434}
begin
end;

procedure RegisterOSWTextureImageClass(ClassOfImage: TOSWTextureImageClass); {@004FB46C}
begin
end;

function FindOSWTextureImageClass(const AClassName: string): TOSWTextureImageClass; {@004FB498}
begin
end;

procedure SetOSWTextureImageClassesToStrings(Value: TStrings);
var
  I: Integer;
  ClassOfImage: TOSWTextureImageClass;
begin
  Value.BeginUpdate;
  Value.Clear;
  if vOSWTextureImageClasses <> nil then
    for I := 0 to vOSWTextureImageClasses.Count - 1 do
    begin
      ClassOfImage := TOSWTextureImageClass(vOSWTextureImageClasses[I]);
      Value.AddObject(ClassOfImage.FriendlyName, Pointer(ClassOfImage));
    end;
  Value.EndUpdate;
end;

function IncludeTrailingBackslash(const Path: string): string; {@004FB5E4}
begin
end;

constructor TOSWColor.Create(AOwner: TPersistent); {@004FB630}
begin
end;

constructor TOSWColor.CreateInitialized(P0: TPersistent; const P1: TVector; P2: TNotifyEvent); {@004FB674}
begin
end;

destructor TOSWColor.Destroy; {@004FB6CC}
begin
end;

procedure TOSWColor.Initialize(const AColor: TVector); {@004FB700}
begin
end;

procedure TOSWColor.SetColorVector(const AColor: TVector); {@004FB738}
begin
end;

procedure TOSWColor.SetColorComponent(Index: Integer; Value: Single); {@004FB744}
begin
end;

procedure TOSWColor.Assign(Source: TPersistent); {@004FB760}
begin
end;

procedure TOSWColor.WriteToFiler(Writer: TWriter); {@004FB798}
begin
end;

procedure TOSWColor.ReadFromFiler(Reader: TReader); {@004FB7BC}
begin
end;

procedure TOSWColor.DefineProperties(Filer: TFiler); {@004FB7DC}
begin
end;

procedure TOSWColor.ReadData(Stream: TStream); {@004FB834}
begin
end;

procedure TOSWColor.WriteData(Stream: TStream); {@004FB848}
begin
end;

procedure TOSWColor.NotifyChange(Sender: TObject); {@004FB85C}
begin
end;

function TOSWColor.AsAddress: PSingle; {@004FB894}
begin
end;

procedure TOSWColor.SetColor(Value, Value2, Value3, Value4: Single); {@004FB898}
begin
end;

function TOSWColor.GetAsString: string; {@004FB8B8}
begin
end;

constructor TOSWFaceProperties.Create(AOwner: TPersistent); {@004FB94C}
begin
end;

destructor TOSWFaceProperties.Destroy; {@004FB9DC}
begin
end;

procedure TOSWFaceProperties.Apply(var rci: TRenderContextInfo; aFace: Cardinal); {@004FBA24}
begin
end;

procedure TOSWFaceProperties.ApplyNoLighting(var rci: TRenderContextInfo; aFace: Cardinal); {@004FBA74}
begin
end;

procedure TOSWFaceProperties.Assign(Source: TPersistent); {@004FBAA4}
begin
end;

function TOSWFaceProperties.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  S: string;
  I: Integer;
  V: TVector;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    V := FAmbient.FColor;
    AParserStruct.DoAsColor(V, 'Ambient', 4);
    V := FDiffuse.FColor;
    AParserStruct.DoAsColor(V, 'Diffuse', 4);
    V := FEmission.FColor;
    AParserStruct.DoAsColor(V, 'Emission', 4);
    V := FSpecular.FColor;
    AParserStruct.DoAsColor(V, 'Specular', 4);
    I := FShininess;
    AParserStruct.DoAsInteger(I, 'Shininess');
    S := ctPolygonMode[FPolygonMode];
    AParserStruct.DoAsString(S, 'PolygonMode');
    Result := True;
  end;
end;

function TOSWFaceProperties.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@004FBC9C}
begin
end;

procedure TOSWFaceProperties.SetAmbient(Value: TOSWColor); {@004FBE34}
begin
end;

procedure TOSWFaceProperties.SetDiffuse(Value: TOSWColor); {@004FBE48}
begin
end;

procedure TOSWFaceProperties.SetEmission(Value: TOSWColor); {@004FBE5C}
begin
end;

procedure TOSWFaceProperties.SetSpecular(Value: TOSWColor); {@004FBE70}
begin
end;

procedure TOSWFaceProperties.SetPolygonMode(Value: TPolygonMode); {@004FBE84}
begin
end;

procedure TOSWFaceProperties.SetShininess(Value: TShininess); {@004FBE90}
begin
end;

constructor TOSWTextureImage.Create(AOwner: TPersistent); {@004FBEA4}
begin
end;

function TOSWTextureImage.GetKeyName: string; {@004FBEF0}
begin
end;

destructor TOSWTextureImage.Destroy; {@004FBEFC}
begin
end;

class function TOSWTextureImage.FriendlyDescription: string; {@004FBF24}
begin
end;

function TOSWTextureImage.NativeTextureTarget: Cardinal; {@004FBF34}
begin
end;

procedure TOSWTextureImage.Invalidate; {@004FBF3C}
begin
end;

procedure TOSWTextureImage.ReleaseBitmap32; {@004FBF50}
begin
end;

function TOSWTextureImage.GetDDSImage32(target: Cardinal): TDDSImage32; {@004FBF54}
begin
end;

procedure TOSWTextureImage.NotifyChange(Sender: TObject); {@004FBF58}
begin
end;

function TOSWTextureImage.Edit: Boolean;
begin
  Result := EditOSWTextureImage(Self);
end;

procedure TOSWTextureImage.LoadFromFile(const FileName: string); {@004FBF78}
begin
end;

function TOSWRefTextureImage.GetKeyName: string; {@004FBFD0}
begin
end;

function TOSWRefTextureImage.GetHeight: Integer; {@004FBFF4}
begin
end;

function TOSWRefTextureImage.GetWidth: Integer; {@004FC008}
begin
end;

constructor TOSWRefTextureImage.Create(AOwner: TPersistent); {@004FC01C}
begin
end;

destructor TOSWRefTextureImage.Destroy; {@004FC058}
begin
end;

procedure TOSWRefTextureImage.NotifyChange(Sender: TObject); {@004FC084}
begin
end;

procedure TOSWRefTextureImage.SaveToFile(const S: string); {@004FC088}
begin
end;

procedure TOSWRefTextureImage.LoadFromFile(const FileName: string); {@004FC09C}
begin
end;

class function TOSWRefTextureImage.FriendlyName: string; {@004FC0B0}
begin
end;

class function TOSWRefTextureImage.FriendlyDescription: string; {@004FC0E0}
begin
end;

function TOSWRefTextureImage.NativeTextureTarget: Cardinal; {@004FC11C}
begin
end;

procedure TOSWRefTextureImage.Invalidate; {@004FC124}
begin
end;

function TOSWRefTextureImage.GetBitmap32(AValue: Cardinal): TOSWBitmap32; {@004FC128}
begin
end;

procedure TOSWRefTextureImage.ReleaseBitmap32; {@004FC13C}
begin
end;

function TOSWRefTextureImage.GetDDSImage32(target: Cardinal): TDDSImage32; {@004FC140}
begin
end;

constructor TOSWBlankImage.Create(AOwner: TPersistent); {@004FC158}
begin
end;

destructor TOSWBlankImage.Destroy; {@004FC19C}
begin
end;

procedure TOSWBlankImage.Assign(Source: TPersistent); {@004FC1C8}
begin
end;

procedure TOSWBlankImage.SetWidth(Value: Integer); {@004FC214}
begin
end;

function TOSWBlankImage.GetWidth: Integer; {@004FC230}
begin
end;

procedure TOSWBlankImage.SetHeight(Value: Integer); {@004FC234}
begin
end;

function TOSWBlankImage.GetHeight: Integer; {@004FC250}
begin
end;

function TOSWBlankImage.GetBitmap32(AValue: Cardinal): TOSWBitmap32; {@004FC254}
begin
end;

procedure TOSWBlankImage.ReleaseBitmap32; {@004FC28C}
begin
end;

procedure TOSWBlankImage.SaveToFile(const S: string); {@004FC2A4}
begin
end;

procedure TOSWBlankImage.LoadFromFile(const FileName: string); {@004FC364}
begin
end;

class function TOSWBlankImage.FriendlyName: string; {@004FC494}
begin
end;

class function TOSWBlankImage.FriendlyDescription: string; {@004FC4BC}
begin
end;

constructor TOSWPictureImage.Create(AOwner: TPersistent); {@004FC4F8}
begin
end;

destructor TOSWPictureImage.Destroy; {@004FC530}
begin
end;

procedure TOSWPictureImage.Assign(Source: TPersistent); {@004FC564}
begin
end;

function TOSWPictureImage.GetHeight: Integer; {@004FC62C}
begin
end;

function TOSWPictureImage.GetWidth: Integer; {@004FC640}
begin
end;

function TOSWPictureImage.GetBitmap32(AValue: Cardinal): TOSWBitmap32; {@004FC654}
begin
end;

procedure TOSWPictureImage.ReleaseBitmap32; {@004FC708}
begin
end;

procedure TOSWPictureImage.PictureChanged(Sender: TObject); {@004FC720}
begin
end;

function TOSWPictureImage.GetPicture: TPicture; {@004FC728}
begin
end;

function TOSWPersistentImage.GetPicture: TPicture; {@004FC728}
begin
end;

procedure TOSWPictureImage.SetPicture(Value: TPicture); {@004FC754}
begin
end;

procedure TOSWPersistentImage.SetPicture(Value: TPicture); {@004FC754}
begin
end;

constructor TOSWPersistentImage.Create(AOwner: TPersistent); {@004FC76C}
begin
end;

destructor TOSWPersistentImage.Destroy; {@004FC7A4}
begin
end;

procedure TOSWPersistentImage.SaveToFile(const S: string); {@004FC7CC}
begin
end;

procedure TOSWPersistentImage.LoadFromFile(const FileName: string); {@004FC7E4}
begin
end;

class function TOSWPersistentImage.FriendlyName: string; {@004FC8B0}
begin
end;

class function TOSWPersistentImage.FriendlyDescription: string; {@004FC8E0}
begin
end;

constructor TOSWPicFileImage.Create(AOwner: TPersistent); {@004FC988}
begin
end;

destructor TOSWPicFileImage.Destroy; {@004FC9C0}
begin
end;

procedure TOSWPicFileImage.Assign(Source: TPersistent); {@004FC9E8}
begin
end;

function TOSWPicFileImage.GetKeyName: string; {@004FCA1C}
begin
end;

procedure TOSWPicFileImage.SetPictureFileName(const Value: string); {@004FCA30}
begin
end;

procedure TOSWPicFileImage.Invalidate; {@004FCA5C}
begin
end;

function TOSWPicFileImage.GetBitmap32(AValue: Cardinal): TOSWBitmap32; {@004FCAD0}
begin
end;

procedure TOSWPicFileImage.SaveToFile(const S: string); {@004FCC14}
begin
end;

procedure TOSWPicFileImage.LoadFromFile(const FileName: string); {@004FCC20}
begin
end;

class function TOSWPicFileImage.FriendlyName: string; {@004FCC64}
begin
end;

class function TOSWPicFileImage.FriendlyDescription: string; {@004FCC90}
begin
end;

constructor TOSWDDSImage.Create(AOwner: TPersistent); {@004FCCD4}
begin
end;

destructor TOSWDDSImage.Destroy; {@004FCD30}
begin
end;

function TOSWDDSImage.GetKeyName: string; {@004FCD68}
begin
end;

function TOSWDDSImage.GetHeight: Integer; {@004FCD7C}
begin
end;

function TOSWDDSImage.GetWidth: Integer; {@004FCD88}
begin
end;

procedure TOSWDDSImage.SetDDSFileName(const Value: string); {@004FCD94}
begin
end;

procedure TOSWDDSImage.Assign(Source: TPersistent); {@004FCDC0}
begin
end;

procedure TOSWDDSImage.SaveToFile(const S: string); {@004FCDF0}
begin
end;

procedure TOSWDDSImage.LoadFromFile(const FileName: string); {@004FCDFC}
begin
end;

class function TOSWDDSImage.FriendlyName: string; {@004FCE18}
begin
end;

class function TOSWDDSImage.FriendlyDescription: string; {@004FCE40}
begin
end;

procedure TOSWDDSImage.ReleaseBitmap32; {@004FCE84}
begin
end;

procedure TOSWDDSImage.Invalidate; {@004FCE90}
begin
end;

function TOSWDDSImage.GetDDSImage32(target: Cardinal): TDDSImage32; {@004FCEA4}
begin
end;

function TOSWDDSImage.GetBitmap32(AValue: Cardinal): TOSWBitmap32; {@004FCEE4}
begin
end;

constructor TOSWCubeMapImage.Create(AOwner: TPersistent); {@004FCFD0}
begin
end;

destructor TOSWCubeMapImage.Destroy; {@004FD048}
begin
end;

procedure TOSWCubeMapImage.Assign(Source: TPersistent); {@004FD090}
begin
end;

function TOSWCubeMapImage.GetWidth: Integer; {@004FD0F8}
begin
end;

function TOSWCubeMapImage.GetHeight: Integer; {@004FD104}
begin
end;

function TOSWCubeMapImage.GetBitmap32(AValue: Cardinal): TOSWBitmap32; {@004FD110}
begin
end;

procedure TOSWCubeMapImage.ReleaseBitmap32; {@004FD200}
begin
end;

procedure TOSWCubeMapImage.SaveToFile(const S: string); {@004FD218}
begin
end;

procedure TOSWCubeMapImage.LoadFromFile(const FileName: string); {@004FD2BC}
begin
end;

class function TOSWCubeMapImage.FriendlyName: string; {@004FD358}
begin
end;

function TOSWCubeMapImage.NativeTextureTarget: Cardinal; {@004FD384}
begin
end;

procedure TOSWCubeMapImage.PictureChanged(Sender: TObject); {@004FD38C}
begin
end;

procedure TOSWCubeMapImage.SetPicturePX(Index: Integer; Value: TPicture); {@004FD394}
begin
end;

function TOSWCubeMapImage.GetPicture(Index: Integer): TPicture; {@004FD3AC}
begin
end;

constructor TOSWShader.Create(AOwner: TComponent); {@004FD3B4}
begin
end;

destructor TOSWShader.Destroy; {@004FD418}
begin
end;

procedure TOSWShader.NotifyChange(Sender: TObject); {@004FD488}
begin
end;

procedure TOSWShader.DoInitialize; {@004FD4C0}
begin
end;

procedure TOSWShader.DoFinalize; {@004FD4C4}
begin
end;

procedure TOSWShader.InitializeShader; {@004FD4C8}
begin
end;

procedure TOSWShader.FinalizeShader; {@004FD4FC}
begin
end;

procedure TOSWShader.Apply(var rci: TRenderContextInfo; Sender: TObject); {@004FD594}
begin
end;

function TOSWShader.UnApply(var rci: TRenderContextInfo): Boolean; {@004FD5C8}
begin
end;

function TOSWShader.IsEqual(Shader: TOSWShader): Boolean; {@004FD5EC}
begin
end;

procedure TOSWShader.SetGLState(aState: TOSWState); {@004FD5F4}
begin
end;

procedure TOSWShader.UnSetGLState(aState: TOSWState); {@004FD608}
begin
end;

procedure TOSWShader.MappingModeChanged(Value: Integer); {@004FD61C}
begin
end;

procedure TOSWShader.OnVirtualHandleDestroy(Sender: TOSWVirtualHandle; var Handle: Integer); {@004FD620}
begin
end;

procedure TOSWShader.OnVirtualHandleAllocate(Sender: TOSWVirtualHandle; var Handle: Integer); {@004FD630}
begin
end;

procedure TOSWShader.SetEnabled(Value: Boolean); {@004FD638}
begin
end;

procedure TOSWShader.RegisterUser(LibMat: TOSWLibMaterial); {@004FD644}
begin
end;

procedure TOSWShader.UnRegisterUser(LibMat: TOSWLibMaterial); {@004FD668}
begin
end;

procedure TOSWMipmapControl.SetBaseLevel(Value: Integer); {@004FD678}
begin
end;

procedure TOSWMipmapControl.SetMaxLevel(Value: Integer); {@004FD68C}
begin
end;

procedure TOSWMipmapControl.SetMinLOD(Value: Single); {@004FD6A0}
begin
end;

procedure TOSWMipmapControl.SetMaxLOD(Value: Single); {@004FD6C4}
begin
end;

procedure TOSWMipmapControl.ResetParams; {@004FD6E8}
begin
end;

class function TOSWMipmapControl.DefBaseLevel: Integer; {@004FD718}
begin
end;

class function TOSWMipmapControl.DefMaxLevel: Integer; {@004FD71C}
begin
end;

class function TOSWMipmapControl.DefMinLOD: Single; {@004FD724}
begin
end;

class function TOSWMipmapControl.DefMaxLOD: Single; {@004FD734}
begin
end;

procedure TOSWMipmapControl.PrepareParams(Target: Cardinal); {@004FD744}
begin
end;

constructor TOSWMipmapControl.Create(AOwner: TOSWTexture); {@004FD794}
begin
end;

procedure TOSWMipmapControl.Assign(Source: TOSWMipmapControl); {@004FD7CC}
begin
end;

constructor TOSWTexture.Create(AOwner: TPersistent); {@004FD7F4}
begin
end;

destructor TOSWTexture.Destroy; {@004FD91C}
begin
end;

procedure TOSWTexture.Assign(Source: TPersistent); {@004FD990}
begin
end;

procedure TOSWTexture.NotifyChange(Sender: TObject); {@004FDB5C}
begin
end;

procedure TOSWTexture.NotifyImageChange; {@004FDB88}
begin
end;

procedure TOSWTexture.NotifyParamsChange; {@004FDB94}
begin
end;

function TOSWTexture.StoreMipmapControl: Boolean; {@004FDBA0}
begin
end;

procedure TOSWTexture.SetMipmapControlEnabled(Value: Boolean); {@004FDBAC}
begin
end;

function TOSWTexture.GetMipmapControlEnabled: Boolean; {@004FDC04}
begin
end;

procedure TOSWTexture.SetMipmapControlBaseLevel(Value: Integer); {@004FDC0C}
begin
end;

function TOSWTexture.GetMipmapControlBaseLevel: Integer; {@004FDC30}
begin
end;

procedure TOSWTexture.SetMipmapControlMaxLevel(Value: Integer); {@004FDC58}
begin
end;

function TOSWTexture.GetMipmapControlMaxLevel: Integer; {@004FDC7C}
begin
end;

procedure TOSWTexture.SetMipmapControlMinLOD(Value: Single); {@004FDCA4}
begin
end;

function TOSWTexture.GetMipmapControlMinLOD: Single; {@004FDCC8}
begin
end;

procedure TOSWTexture.SetMipmapControlMaxLOD(Value: Single); {@004FDCFC}
begin
end;

function TOSWTexture.GetMipmapControlMaxLOD: Single; {@004FDD20}
begin
end;

procedure TOSWTexture.SetImage(Value: TOSWTextureImage); {@004FDD54}
begin
end;

procedure TOSWTexture.SetImageClassName(const Value: string); {@004FDDD0}
begin
end;

function TOSWTexture.GetImageClassName: string; {@004FDE74}
begin
end;

procedure TOSWTexture.SetImageAlpha(Value: TOSWTextureImageAlpha); {@004FDEA0}
begin
end;

procedure TOSWTexture.SetImageBrightness(Value: Single); {@004FDEB0}
begin
end;

procedure TOSWTexture.SetImageGamma(Value: Single); {@004FDEEC}
begin
end;

procedure TOSWTexture.SetMagFilter(Value: TGLMagFilter); {@004FDF28}
begin
end;

procedure TOSWTexture.SetMinFilter(Value: TGLMinFilter); {@004FDF38}
begin
end;

procedure TOSWTexture.SetTextureMode(Value: TOSWTextureMode); {@004FDF48}
begin
end;

procedure TOSWTexture.SetDisabled(Value: Boolean); {@004FDF58}
begin
end;

procedure TOSWTexture.SetEnabled(Value: Boolean); {@004FDFCC}
begin
end;

function TOSWTexture.GetEnabled: Boolean; {@004FDFD8}
begin
end;

procedure TOSWTexture.SetEnvColor(Value: TOSWColor); {@004FDFE0}
begin
end;

procedure TOSWTexture.SetNormalMapScale(Value: Single); {@004FDFF8}
begin
end;

procedure TOSWTexture.SetTextureWrap(Value: TOSWTextureWrap); {@004FE044}
begin
end;

procedure TOSWTexture.SetTextureFormat(Value: TOSWTextureFormat); {@004FE054}
begin
end;

procedure TOSWTexture.SetCompression(Value: TOSWTextureCompression); {@004FE064}
begin
end;

procedure TOSWTexture.SetFilteringQuality(Value: TOSWTextureFilteringQuality); {@004FE074}
begin
end;

procedure TOSWTexture.SetMappingMode(Value: TOSWTextureMappingMode); {@004FE084}
begin
end;

function TOSWTexture.GetMappingsCoordinates: TOSWCoordinates4; {@004FE0D4}
begin
end;

procedure TOSWTexture.SetMappingsCoordinates(Value: TOSWCoordinates4); {@004FE0FC}
begin
end;

function TOSWTexture.GetMappingtCoordinates: TOSWCoordinates4; {@004FE114}
begin
end;

procedure TOSWTexture.SetMappingtCoordinates(Value: TOSWCoordinates4); {@004FE13C}
begin
end;

function TOSWTexture.GetMappingrCoordinates: TOSWCoordinates4; {@004FE154}
begin
end;

procedure TOSWTexture.SetMappingrCoordinates(Value: TOSWCoordinates4); {@004FE17C}
begin
end;

function TOSWTexture.GetMappingqCoordinates: TOSWCoordinates4; {@004FE194}
begin
end;

procedure TOSWTexture.SetMappingqCoordinates(Value: TOSWCoordinates4); {@004FE1BC}
begin
end;

procedure TOSWTexture.PrepareBuildList; {@004FE21C}
begin
end;

procedure TOSWTexture.ApplyMappingMode(var rci: TRenderContextInfo; AUnit: Integer); {@004FE224}
begin
end;

procedure TOSWTexture.Apply(var rci: TRenderContextInfo); {@004FE5C8}
begin
end;

procedure TOSWTexture.UnApply(var rci: TRenderContextInfo); {@004FE958}
begin
end;

procedure TOSWTexture.ApplyAsTexture2(var rci: TRenderContextInfo; LibMat: TOSWLibMaterial); {@004FE9EC}
begin
end;

procedure TOSWTexture.UnApplyAsTexture2(var rci: TRenderContextInfo; LibMat: TOSWLibMaterial); {@004FE9FC}
begin
end;

procedure TOSWTexture.ApplyAsTextureN(Index: Integer; var rci: TRenderContextInfo; LibMat: TOSWLibMaterial); {@004FEA0C}
begin
end;

procedure TOSWTexture.UnApplyAsTextureN(Index: Integer; var rci: TRenderContextInfo; LibMat: TOSWLibMaterial); {@004FEE5C}
begin
end;

function TOSWTexture.AllocateHandle: Cardinal; {@004FEF0C}
begin
end;

function TOSWTexture.IsHandleAllocated: Boolean; {@004FEF74}
begin
end;

function TOSWTexture.GetHandle: Cardinal; {@004FEF80}
begin
end;

procedure TOSWTexture.DestroyHandles; {@004FF060}
begin
end;

function TOSWTexture.IsFloatType: Boolean; {@004FF080}
begin
end;

function TOSWTexture.IsDepthType: Boolean; {@004FF08C}
begin
end;

function TOSWTexture.IsDDSType: Boolean; {@004FF098}
begin
end;

function TOSWTexture.IsMipMapped: Boolean; {@004FF0B8}
begin
end;

function TOSWTexture.OpenGLTextureFormat: Integer; {@004FF0C0}
begin
end;

procedure TOSWTexture.PrepareImage(target: Cardinal); {@004FF1C0}
begin
end;

procedure TOSWTexture.PrepareParams(target: Cardinal); {@004FF48C}
begin
end;

procedure TOSWTexture.DoOnTextureNeeded(AObject: TObject; const S: string); {@004FF790}
begin
end;

function TOSWTexture.LoadFromStruct(Node: TOSWParserStruct): Boolean; {@004FF7A4}
begin
end;

function TOSWTexture.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  F: Single;
  S: string;
  B: Boolean;
  V: TVector;
  Node: TOSWParserStruct;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    F := FImageBrightness;
    AParserStruct.DoAsSingle(F, 'ImageBrightness');
    F := FImageGamma;
    AParserStruct.DoAsSingle(F, 'ImageGamma');
    B := FDisabled;
    AParserStruct.DoAsBoolean(B, 'Disabled');
    S := ctOSWTextureCompression[FCompression];
    AParserStruct.DoAsString(S, 'Compression');
    S := ctOSWTextureFilteringQuality[FFilteringQuality];
    AParserStruct.DoAsString(S, 'FilteringQuality');
    if (FImage is TOSWCubeMapImage) and ((FMappingMode = tmmCubeMapReflection) or (FMappingMode = tmmCubeMapNormal) or
      (FMappingMode = tmmCubeMapLight0) or (FMappingMode = tmmCubeMapCamera)) then
    begin
      S := TOSWCubeMapImage(FImage).PictureFileName[0];
      AParserStruct.DoAsString(S, 'PicturePX');
      S := TOSWCubeMapImage(FImage).PictureFileName[1];
      AParserStruct.DoAsString(S, 'PictureNX');
      S := TOSWCubeMapImage(FImage).PictureFileName[2];
      AParserStruct.DoAsString(S, 'PicturePY');
      S := TOSWCubeMapImage(FImage).PictureFileName[3];
      AParserStruct.DoAsString(S, 'PictureNY');
      S := TOSWCubeMapImage(FImage).PictureFileName[4];
      AParserStruct.DoAsString(S, 'PicturePZ');
      S := TOSWCubeMapImage(FImage).PictureFileName[5];
      AParserStruct.DoAsString(S, 'PictureNZ');
    end
    else
    begin
      S := FImage.GetKeyName;
      AParserStruct.DoAsString(S, 'Image');
    end;
    S := ctOSWTextureImageAlpha[FImageAlpha];
    AParserStruct.DoAsString(S, 'ImageAlpha');
    S := ctGLMagFilter[FMagFilter];
    AParserStruct.DoAsString(S, 'MagFilter');
    S := ctGLMinFilter[FMinFilter];
    AParserStruct.DoAsString(S, 'MinFilter');
    S := ctOSWTextureMappingMode[FMappingMode];
    AParserStruct.DoAsString(S, 'MappingMode');
    S := ctOSWTextureFormat[FTextureFormat];
    AParserStruct.DoAsString(S, 'TextureFormat');
    S := ctOSWTextureMode[FTextureMode];
    AParserStruct.DoAsString(S, 'TextureMode');
    S := ctOSWTextureWrap[FTextureWrap];
    AParserStruct.DoAsString(S, 'TextureWrap');
    V := MappingSCoordinates.FCoords;
    AParserStruct.DoAsVector(V, 'MappingSCoordinates', 4);
    V := MappingTCoordinates.FCoords;
    AParserStruct.DoAsVector(V, 'MappingTCoordinates', 4);
    if StoreMipmapControl then
    begin
      Node := AParserStruct.AddChild('MipmapControl');
      Node.WriteAsInteger('BaseLevel', MipmapControlBaseLevel);
      Node.WriteAsInteger('MaxLevel', MipmapControlMaxLevel);
      Node.WriteAsSingle('MinLOD', MipmapControlMinLOD);
      Node.WriteAsSingle('MaxLOD', MipmapControlMaxLOD);
    end;
    Result := True;
  end;
end;

constructor TOSWTextureExItem.Create(Collection: TCollection); {@0050070C}
begin
end;

destructor TOSWTextureExItem.Destroy; {@005007C0}
begin
end;

procedure TOSWTextureExItem.Assign(Source: TPersistent); {@00500800}
begin
end;

procedure TOSWTextureExItem.NotifyChange(Sender: TObject); {@00500854}
begin
end;

procedure TOSWTextureExItem.Apply(var rci: TRenderContextInfo); {@00500864}
begin
end;

procedure TOSWTextureExItem.UnApply(var rci: TRenderContextInfo); {@00500910}
begin
end;

function TOSWTextureExItem.GetDisplayName: string; {@00500990}
begin
end;

function TOSWTextureExItem.GetOwner: TPersistent; {@005009D0}
begin
end;

procedure TOSWTextureExItem.NotifyTexMapChange(Sender: TObject); {@005009D4}
begin
end;

procedure TOSWTextureExItem.SetTexture(Value: TOSWTexture); {@005009E8}
begin
end;

procedure TOSWTextureExItem.SetTextureIndex(Value: Integer); {@005009F4}
begin
end;

procedure TOSWTextureExItem.SetTextureOffset(Value: TOSWCoordinates); {@00500A04}
begin
end;

procedure TOSWTextureExItem.SetTextureScale(Value: TOSWCoordinates); {@00500A10}
begin
end;

procedure TOSWTextureExItem.CalculateTextureMatrix; {@00500A1C}
begin
end;

procedure TOSWTextureExItem.OnNotifyChange(Sender: TObject); {@00500A78}
begin
end;

constructor TOSWTextureEx.Create(AOwner: TOSWMaterial); {@00500A80}
begin
end;

procedure TOSWTextureEx.NotifyChange(Sender: TObject); {@00500AC4}
begin
end;

procedure TOSWTextureEx.Apply(var rci: TRenderContextInfo); {@00500ADC}
begin
end;

procedure TOSWTextureEx.UnApply(var rci: TRenderContextInfo); {@00500B74}
begin
end;

function TOSWTextureEx.Add: TOSWTextureExItem; {@00500BB0}
begin
end;

procedure TOSWTextureEx.Loaded; {@00500BBC}
begin
end;

function TOSWTextureEx.GetItems(Index: Integer): TOSWTextureExItem; {@00500BEC}
begin
end;

function TOSWTextureEx.IsTextureEnabled(Index: Integer): Boolean; {@00500C00}
begin
end;

procedure TOSWShaderTexExItem.SetLibName(const Value: string); {@00500C60}
begin
end;

function TOSWShaderTexExItem.GetLibMat: TOSWLibMaterial; {@00500C84}
begin
end;

procedure TOSWShaderTexExItem.SetRequested(Value: Boolean); {@00500CC8}
begin
end;

constructor TOSWShaderTexExItem.Create(P0: TOSWShaderTexEx); {@00500CEC}
begin
end;

destructor TOSWShaderTexExItem.Destroy; {@00500D48}
begin
end;

procedure TOSWShaderTexExItem.Assign(Source: TOSWShaderTexExItem); {@00500D70}
begin
end;

procedure TOSWShaderTexExItem.Apply(var rci: TRenderContextInfo); {@00500DB4}
begin
end;

procedure TOSWShaderTexExItem.UnApply(var rci: TRenderContextInfo); {@00500E20}
begin
end;

procedure TOSWShaderTexExItem.LoadFromStruct(Node: TOSWParserStruct); {@00500E58}
begin
end;

procedure TOSWShaderTexExItem.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    AParserStruct.WriteAsString('LibName', FLibMaterialName);
    AParserStruct.WriteAsInteger('TexIndex', FTextureIndex);
    AParserStruct.WriteAsInteger('Tag', FTag);
  end;
end;

procedure TOSWShaderTexExItem.Loaded; {@00500F74}
begin
end;

procedure TOSWShaderTexEx.SetRequested(Value: Boolean); {@00500F90}
begin
end;

constructor TOSWShaderTexEx.Create(AOwner: TOSWLibMaterial); {@00500FC4}
begin
end;

destructor TOSWShaderTexEx.Destroy; {@00501004}
begin
end;

procedure TOSWShaderTexEx.Assign(Source: TOSWShaderTexEx); {@00501038}
begin
end;

procedure TOSWShaderTexEx.Clear; {@00501078}
begin
end;

function TOSWShaderTexEx.Get(Index: Integer): TOSWShaderTexExItem; {@00501084}
begin
end;

function TOSWShaderTexEx.Add: TOSWShaderTexExItem; {@00501090}
begin
end;

function TOSWShaderTexEx.Count: Integer; {@005010B4}
begin
end;

procedure TOSWShaderTexEx.Apply(var rci: TRenderContextInfo); {@005010BC}
begin
end;

procedure TOSWShaderTexEx.UnApply(var rci: TRenderContextInfo); {@00501118}
begin
end;

procedure TOSWShaderTexEx.LoadFromStruct(Node: TOSWParserStruct); {@00501154}
begin
end;

procedure TOSWShaderTexEx.SaveToStruct(AParserStruct: TOSWParserStruct);
var
  I: Integer;
  List: TOSWParserStruct;
begin
  if AParserStruct <> nil then
  begin
    List := AParserStruct.AddChild('List');
    for I := 0 to Count - 1 do
      Get(I).SaveToStruct(List.AddChild('*'));
  end;
end;

procedure TOSWShaderTexEx.Loaded; {@00501228}
begin
end;

constructor TOSWMaterial.Create(AOwner: TPersistent); {@00501254}
begin
end;

destructor TOSWMaterial.Destroy; {@005012E4}
begin
end;

function TOSWMaterial.LoadFromStruct(Node: TOSWParserStruct): Boolean; {@00501348}
begin
end;

function TOSWMaterial.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
var
  Node: TOSWParserStruct;
  S: string;
  B: Boolean;
  I: TMaterialOption;
begin
  Result := False;
  if AParserStruct <> nil then
  begin
    S := ctBlendingMode[FBlendingMode];
    AParserStruct.DoAsString(S, 'BlendingMode');
    S := ctFaceCulling[FFaceCulling];
    AParserStruct.DoAsString(S, 'FaceCulling');
    Node := AParserStruct.AddChild('MaterialOptions');
    for I := Low(TMaterialOption) to High(TMaterialOption) do
    begin
      B := I in FMaterialOptions;
      Node.DoAsBoolean(B, ctMaterialOption[I]);
    end;
    AParserStruct.WriteAsString('LibTextureName', FLibTextureName);
    if Length(FLibTextureName) = 0 then
      Texture.SaveToStruct(AParserStruct.AddChild('Texture'));
    BackProperties.SaveToStruct(AParserStruct.AddChild('BackProperties'));
    FFrontProperties.SaveToStruct(AParserStruct.AddChild('FrontProperties'));
    Result := True;
  end;
end;

procedure TOSWMaterial.SetBackProperties(Value: TOSWFaceProperties); {@00501790}
begin
end;

function TOSWMaterial.GetBackProperties: TOSWFaceProperties; {@005017A8}
begin
end;

procedure TOSWMaterial.SetFrontProperties(Value: TOSWFaceProperties); {@005017C8}
begin
end;

procedure TOSWMaterial.SetBlendingMode(Value: TBlendingMode); {@005017D4}
begin
end;

procedure TOSWMaterial.SetMaterialOptions(Value: TMaterialOptions); {@005017E0}
begin
end;

function TOSWMaterial.GetTexture: TOSWTexture; {@005017F8}
begin
end;

procedure TOSWMaterial.SetTexture(Value: TOSWTexture); {@00501824}
begin
end;

procedure TOSWMaterial.SetTextureLibrary(Value: TOSWTextureLibrary); {@00501850}
begin
end;

function TOSWMaterial.GetTextureLibrary: TOSWTextureLibrary; {@0050187C}
begin
end;

procedure TOSWMaterial.SetLibTextureName(const Value: string); {@00501890}
begin
end;

procedure TOSWMaterial.SetLibTexture(Value: TOSWLibTexture); {@005018EC}
begin
end;

procedure TOSWMaterial.SetFaceCulling(Value: TFaceCulling); {@00501940}
begin
end;

procedure TOSWMaterial.SetMaterialLibrary(Value: TOSWMaterialLibrary); {@0050194C}
begin
end;

procedure TOSWMaterial.SetLibMaterialName(const Value: string); {@00501960}
begin
end;

procedure TOSWMaterial.SetCurrentLibMaterial(Value: TOSWLibMaterial); {@005019CC}
begin
end;

function TOSWMaterial.GetTextureEx: TOSWTextureEx; {@00501A38}
begin
end;

procedure TOSWMaterial.SetTextureEx(Value: TOSWTextureEx); {@00501A58}
begin
end;

procedure TOSWMaterial.NotifyLibMaterialDestruction; {@00501A9C}
begin
end;

procedure TOSWMaterial.Loaded; {@00501ABC}
begin
end;

procedure TOSWMaterial.PrepareBuildList; {@00501AD8}
begin
end;

procedure TOSWMaterial.ApplyFaceProperties(var rci: TRenderContextInfo); {@00501B08}
begin
end;

procedure TOSWMaterial.ApplyNoTexture(var rci: TRenderContextInfo); {@00501BF4}
begin
end;

function TOSWMaterial.UnapplyNoTexture(var rci: TRenderContextInfo): Boolean; {@00501E40}
begin
end;

procedure TOSWMaterial.Apply(var rci: TRenderContextInfo); {@00501EB0}
begin
end;

function TOSWMaterial.UnApply(var rci: TRenderContextInfo): Boolean; {@0050219C}
begin
end;

procedure TOSWMaterial.Assign(Source: TPersistent); {@00502258}
begin
end;

procedure TOSWMaterial.NotifyChange(Sender: TObject); {@00502330}
begin
end;

procedure TOSWMaterial.NotifyTexMapChange(Sender: TObject); {@00502374}
begin
end;

procedure TOSWMaterial.DestroyHandles; {@005023B8}
begin
end;

function TOSWMaterial.Blended: Boolean; {@005023C8}
begin
end;

function TOSWMaterial.GetActualPrimaryTexture: TOSWTexture; {@005023F0}
begin
end;

function TOSWMaterial.GetACtPrimTexWidthScaled: Integer; {@00502408}
begin
end;

function TOSWMaterial.GetACtPrimTexHeightScaled: Integer; {@00502444}
begin
end;

constructor TOSWLibMaterial.Create(Collection: TCollection); {@00502480}
begin
end;

destructor TOSWLibMaterial.Destroy; {@005025C4}
begin
end;

procedure TOSWLibMaterial.Assign(Source: TPersistent); {@00502688}
begin
end;

procedure TOSWLibMaterial.PrepareBuildList; {@00502750}
begin
end;

procedure TOSWLibMaterial.ApplyNoTexture(var rci: TRenderContextInfo); {@00502760}
begin
end;

function TOSWLibMaterial.UnapplyNoTexture(var rci: TRenderContextInfo): Boolean; {@0050276C}
begin
end;

procedure TOSWLibMaterial.Apply(var rci: TRenderContextInfo); {@0050277C}
begin
end;

function TOSWLibMaterial.UnApply(var rci: TRenderContextInfo): Boolean; {@005028FC}
begin
end;

procedure TOSWLibMaterial.ApplyCustTexMatrix(var rci: TRenderContextInfo; const TextureMatrix: TMatrix); {@005029A4}
begin
end;

function TOSWLibMaterial.UnapplyCustTexMatrix(var rci: TRenderContextInfo): Boolean; {@00502B1C}
begin
end;

procedure TOSWLibMaterial.RegisterUser(Obj: TOSWUpdateAbleObject); {@00502BBC}
begin
end;

procedure TOSWLibMaterial.UnRegisterUser(Obj: TOSWUpdateAbleObject); {@00502BC8}
begin
end;

procedure TOSWLibMaterial.RegisterUser(LibMat: TOSWLibMaterial); {@00502BD4}
begin
end;

procedure TOSWLibMaterial.UnRegisterUser(LibMat: TOSWLibMaterial); {@00502BE0}
begin
end;

procedure TOSWLibMaterial.NotifyUsers; {@00502BEC}
begin
end;

procedure TOSWLibMaterial.NotifyUsersOfTexMapChange; {@00502CC0}
begin
end;

function TOSWLibMaterial.GetDisplayName: string; {@00502DD8}
begin
end;

procedure TOSWLibMaterial.Loaded; {@00502DEC}
begin
end;

class function TOSWLibMaterial.ComputeNameHashKey(const AName: string): Integer; {@00502E0C}
begin
end;

procedure TOSWLibMaterial.SetName(const Value: string); {@00502E38}
begin
end;

procedure TOSWLibMaterial.SetMaterial(Value: TOSWMaterial); {@00502EE0}
begin
end;

procedure TOSWLibMaterial.SetTextureOffset(Value: TOSWCoordinates); {@00502EF0}
begin
end;

procedure TOSWLibMaterial.SetTextureScale(Value: TOSWCoordinates); {@00502F0C}
begin
end;

procedure TOSWLibMaterial.SetTexture2Name(const Value: string); {@00502F28}
begin
end;

procedure TOSWLibMaterial.SetShader(Value: TOSWShader); {@00502F64}
begin
end;

procedure TOSWLibMaterial.SetRequested(Value: Boolean); {@00502F98}
begin
end;

function TOSWLibMaterial.GetLibMaterial2: TOSWLibMaterial; {@00502FAC}
begin
end;

procedure TOSWLibMaterial.SetLibMaterial2(Value: TOSWLibMaterial); {@00502FF4}
begin
end;

procedure TOSWLibMaterial.CalculateTextureMatrix; {@00503048}
begin
end;

procedure TOSWLibMaterial.DestroyHandles; {@005030AC}
begin
end;

procedure TOSWLibMaterial.OnNotifyChange(Sender: TObject); {@005030D4}
begin
end;

procedure TOSWLibMaterial.DoOnTextureNeeded(AObject: TObject; var S: string); {@005030DC}
begin
end;

constructor TOSWLibMaterials.Create(AOwner: TComponent); {@00503214}
begin
end;

procedure TOSWLibMaterials.Loaded; {@00503250}
begin
end;

procedure TOSWLibMaterials.SetItems(Index: Integer; const Value: TOSWLibMaterial); {@0050327C}
begin
end;

function TOSWLibMaterials.GetItems(Index: Integer): TOSWLibMaterial; {@00503284}
begin
end;

procedure TOSWLibMaterials.DestroyHandles; {@00503298}
begin
end;

function TOSWLibMaterials.Add: TOSWLibMaterial; {@005032C4}
begin
end;

function TOSWLibMaterials.MakeUniqueName(const NameRoot: string): string; {@005032DC}
begin
end;

procedure TOSWLibMaterials.GetLibIndMaterialByName(const AName: string; var Index: Integer; var Item: TOSWLibMaterial); {@0050335C}
begin
end;

function TOSWLibMaterials.GetLibMaterialByName(const AName: string): TOSWLibMaterial; {@005033E8}
begin
end;

function TOSWLibMaterials.GetIndexMaterialByName(const AName: string): Integer; {@00503454}
begin
end;

procedure TOSWLibMaterials.PrepareBuildList; {@00503468}
begin
end;

constructor TOSWMaterialLibrary.Create(AOwner: TComponent); {@00503494}
begin
end;

destructor TOSWMaterialLibrary.Destroy; {@005034DC}
begin
end;

procedure TOSWMaterialLibrary.DestroyHandles; {@00503518}
begin
end;

procedure TOSWMaterialLibrary.SetTextureLibrary(Value: TOSWTextureLibrary); {@0050353C}
begin
end;

procedure TOSWMaterialLibrary.SetMaterials(Value: TOSWLibMaterials); {@00503574}
begin
end;

procedure TOSWMaterialLibrary.SetTexturePaths(const Value: string); {@0050364C}
begin
end;

procedure TOSWMaterialLibrary.WriteToFiler(writer: TVirtualWriter); {@005036E4}
begin
end;

procedure TOSWMaterialLibrary.ReadFromFiler(reader: TVirtualReader); {@00503B88}
begin
end;

procedure TOSWMaterialLibrary.SaveToStream(aStream: TStream); {@00504010}
begin
end;

procedure TOSWMaterialLibrary.LoadFromStream(aStream: TStream); {@00504064}
begin
end;

procedure TOSWMaterialLibrary.ReloadTextures; {@005040B8}
begin
end;

procedure TOSWMaterialLibrary.SaveToTextFile(const S: string);
var
  Doc: TOSWParserEx;
  Tag: Integer;
  Value: string;
  V: TVector;
  I: Integer;
  Node: TOSWParserStruct;
begin
  Doc := TOSWParserEx.Create;
  for I := 0 to FMaterials.Count - 1 do
  begin
    Node := Doc.AddSection(nil, '', '', '');
    Node := Node.AddChild('Material');
    Value := FMaterials[I].FName;
    Node.DoAsString(Value, 'Name');
    Tag := FMaterials[I].FTag;
    Node.DoAsInteger(Tag, 'Tag');
    Value := '[nil]';
    Node.DoAsString(Value, 'Shader');
    Value := FMaterials[I].FTexture2Name;
    Node.DoAsString(Value, 'Texture2Name');
    V := FMaterials[I].FTextureOffset.FCoords;
    Node.DoAsVector(V, 'TextureOffset', 3);
    V := FMaterials[I].FTextureScale.FCoords;
    Node.DoAsVector(V, 'TextureScale', 3);
    FMaterials[I].FShaderTexEx.SaveToStruct(Node.AddChild('ShaderTexEx'));
    FMaterials[I].FMaterial.SaveToStruct(Node);
  end;
  Doc.SaveToFile(S);
  Doc.Free;
end;

procedure TOSWMaterialLibrary.LoadFromTextFile(const S: string); {@00504380}
begin
end;

function TOSWMaterialLibrary.AddTextureMaterial(const AName, AFileName: string; persistent: Boolean): TOSWLibMaterial; {@005047FC}
begin
end;

function TOSWMaterialLibrary.AddTextureMaterial(const AName: string; graphic: TGraphic): TOSWLibMaterial; {@00504964}
begin
end;

function TOSWMaterialLibrary.LibMaterialByName(const AName: string): TOSWLibMaterial; {@005049BC}
begin
end;

function ConvertWinColor(AColor: TColor; Alpha: Single): TVector; {@005049CC}
begin
end;

function ConvertColorVector(const V: TVector): TColor;
begin
  Result := RGB(Byte(OSWGeometry.Round(255 * V[0])), Byte(OSWGeometry.Round(255 * V[1])), Byte(OSWGeometry.Round(255 * V[2])));
end;

constructor TOSWFloatDataImage.Create(AOwner: TPersistent); {@00504A90}
begin
end;

destructor TOSWFloatDataImage.Destroy; {@00504AD4}
begin
end;

procedure TOSWFloatDataImage.Assign(Source: TPersistent); {@00504B00}
begin
end;

procedure TOSWFloatDataImage.SetWidth(Value: Integer); {@00504B4C}
begin
end;

function TOSWFloatDataImage.GetWidth: Integer; {@00504B68}
begin
end;

procedure TOSWFloatDataImage.SetHeight(Value: Integer); {@00504B6C}
begin
end;

function TOSWFloatDataImage.GetHeight: Integer; {@00504B88}
begin
end;

function TOSWFloatDataImage.GetBitmap32(AValue: Cardinal): TOSWBitmap32; {@00504B8C}
begin
end;

procedure TOSWFloatDataImage.ReleaseBitmap32; {@00504BC4}
begin
end;

procedure TOSWFloatDataImage.SaveToFile(const S: string); {@00504BDC}
begin
end;

procedure TOSWFloatDataImage.LoadFromFile(const FileName: string); {@00504CA0}
begin
end;

class function TOSWFloatDataImage.FriendlyName: string; {@00504DD0}
begin
end;

class function TOSWFloatDataImage.FriendlyDescription: string; {@00504DFC}
begin
end;

function TOSWFloatDataImage.NativeTextureTarget: Cardinal; {@00504E44}
begin
end;

constructor TOSWLibTexture.Create(Collection: TCollection); {@00504E4C}
begin
end;

destructor TOSWLibTexture.Destroy; {@00504E98}
begin
end;

procedure TOSWLibTexture.RequestTexture; {@00504EC8}
begin
end;

procedure TOSWLibTexture.UnRequestTexture; {@00504ECC}
begin
end;

procedure TOSWLibTexture.LoadFromStruct(Node: TOSWParserStruct); {@00504EE4}
begin
end;

procedure TOSWLibTexture.SaveToStruct(AParserStruct: TOSWParserStruct);
begin
  AParserStruct.WriteAsString('LibTextureName', FName);
  FTexture.SaveToStruct(AParserStruct);
end;

constructor TOSWTextureLibrary.Create(AOwner: TComponent); {@00504F9C}
begin
end;

destructor TOSWTextureLibrary.Destroy; {@00504FD8}
begin
end;

function TOSWTextureLibrary.GetLibTextureByLibName(const AName: string): TOSWLibTexture; {@00505000}
begin
end;

function TOSWTextureLibrary.GetLibTextureByIndex(Index: Integer): TOSWLibTexture; {@00505020}
begin
end;

function TOSWTextureLibrary.IndexOf(const AName: string): Integer; {@00505034}
begin
end;

procedure TOSWTextureLibrary.LoadFromFile(const AFileName: string); {@00505070}
begin
end;

procedure TOSWTextureLibrary.SaveToFile(const S: string);
var
  I: Integer;
  Doc: TOSWParserEx;
begin
  Doc := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
    GetLibTextureByIndex(I).SaveToStruct(Doc.AddSection(nil, '', '', ''));
  Doc.SaveToFile(S);
  Doc.Free;
  FPath := S;
end;

function TOSWTextureLibrary.Add: TOSWLibTexture; {@00505154}
begin
end;

procedure TOSWTextureLibrary.ReloadTextures;
var
  I: Integer;
begin
  for I := Count - 1 downto 0 do
    GetLibTextureByIndex(I).FTexture.DestroyHandles;
end;

procedure TOSWColor.SetAsWinColor(Value: TColor);
begin
end;

function TOSWColor.GetAsWinColor: TColor;
begin
end;

procedure TOSWColor.RandomColor;
begin
end;

function TOSWColor.Gethsva: TVector;
begin
end;

procedure TOSWColor.Sethsva(const Value: TVector);
begin
end;

function TOSWRefTextureImage.Edit: Boolean;
begin
end;

procedure TOSWPictureImage.EndUpdate;
begin
end;

procedure TOSWCubeMapImage.BeginUpdate;
begin
end;

procedure TOSWCubeMapImage.EndUpdate;
begin
end;

procedure TOSWCubeMapImage.SetPicture(index: TOSWCubeMapTarget; const val: TPicture);
begin
end;

procedure TOSWShader.BeginUpdate;
begin
end;

procedure TOSWShader.EndUpdate;
begin
end;

function TOSWShader.GetShaderInitialized: Boolean;
begin
end;

procedure TOSWMipmapControl.GetGLParams(AValue: Cardinal);
begin
end;

procedure TOSWMipmapControl.DefPrepareParams(AValue: Cardinal);
begin
end;

function TOSWMipmapControl.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
end;

function TOSWMipmapControl.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean;
begin
end;

function TOSWTexture.TextureImageRequiredMemory: Integer;
begin
end;

function TOSWTexture.StoreBrightness: Boolean;
begin
end;

function TOSWTexture.StoreGamma: Boolean;
begin
end;

function TOSWTexture.StoreNormalMapScale: Boolean;
begin
end;

procedure TOSWTexture.SetTextureWrapClampToBorder(Value: Boolean);
begin
end;

function TOSWTexture.StoreImageClassName: Boolean;
begin
end;

function TOSWTexture.GetTextureMatrixLoading: Boolean;
begin
end;

procedure TOSWTexture.UnApplyMappingMode(const AValue: TRenderContextInfo; Index: Integer);
begin
end;

procedure TOSWTexture.PrepareTextureFilter(AValue: Cardinal);
begin
end;

procedure TOSWTextureEx.SetItems(Index: Integer; ATextureExItem: TOSWTextureExItem);
begin
end;

procedure TOSWShaderTexExItem.SetLibMat(ALibMaterial: TOSWLibMaterial);
begin
end;

function TOSWShaderTexExItem.GetRequested: Boolean;
begin
end;

procedure TOSWShaderTexEx.Delete(Index: Integer);
begin
end;

function TOSWTextureLibrary.RequestTexture(const S: string): TOSWLibTexture;
begin
end;

procedure TOSWTextureLibrary.UnRequestTexture(const S: string);
begin
end;

function TOSWMaterial.StoreTextureEx: Boolean;
begin
end;

function TOSWMaterial.StoreMaterialProps: Boolean;
begin
end;

function TOSWMaterial.HasSecondaryTexture: Boolean;
begin
end;

function TOSWMaterial.MaterialIsLinkedToLib: Boolean;
begin
end;

function TOSWLibMaterials.Owner: TPersistent;
begin
end;

function TOSWLibMaterials.FindItemID(Index: Integer): TOSWLibMaterial;
begin
end;

procedure TOSWLibMaterials.SetNameSTOtStrings(Value: TStrings);
begin
end;

procedure TOSWLibMaterials.DeleteUnusedMaterials;
begin
end;

function TOSWMaterialLibrary.StoreMaterials: Boolean;
begin
end;

procedure TOSWMaterialLibrary.AddMaterialsFromStream(Stream: TStream);
begin
end;

procedure TOSWMaterialLibrary.SaveToFile(const S: string);
begin
end;

procedure TOSWMaterialLibrary.LoadFromFile(const S: string);
begin
end;

procedure TOSWMaterialLibrary.AddMaterialsFromFile(const S: string);
begin
end;

function TOSWMaterialLibrary.ApplyMaterial(const S: string; const AValue: TRenderContextInfo): Boolean;
begin
end;

function TOSWMaterialLibrary.UnapplyMaterial(const AValue: TRenderContextInfo): Boolean;
begin
end;

end.

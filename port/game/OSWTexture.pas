unit OSWTexture;
{$I oc3.inc}

{ The texture / material unit of the game (native unit OSWTexture, the fork of GLScene's GLTexture): colours, face
  properties, texture images, textures, shaders, materials, library materials, the material library and the texture
  library. Translated from this repository's decomp/ recovery and the game binary (decomp/game-g/cossacks.exe);
  bodies missing from the recovery are written from the disassembly. Field layout as proved by port/decl. }

interface

uses
  Windows, Classes, SysUtils, Graphics,
  OSWVectorTypes, OSWGeometry, OSWMisc, OSWState, OSWContext, OSWPersistentClasses, OSWGraphics, OSWSerializer;

type
  TOSWTexture = class;
  TOSWTextureImage = class;
  TOSWMaterialLibrary = class;
  TOSWLibMaterial = class;
  TOSWLibMaterials = class;
  TOSWMaterial = class;
  TOSWShaderTexEx = class;

  { the render context's draw state (native TypeInfo 0x4E6C54) }
  TDrawState = (dsRendering, dsPicking, dsPrinting, dsCustom);

  TGLSize = record
    cx, cy: Longint;
  end;

  { The render context record (SizeOf $108; filled by TOSWScene's render routine 0x4CE23C). }
  TRenderContextInfo = record
    scene: TObject;                             { 00 }
    buffer: TObject;                            { 04 }
    cameraPosition: TVector;                    { 08 }
    cameraDirection, cameraUp: TVector;         { 18, 28 }
    modelViewMatrix: PMatrix;                   { 38 }
    viewPortSize: TGLSize;                      { 3C }
    renderDPI: Integer;                         { 44 }
    currentLibMaterial: TOSWLibMaterial;        { 48 }
    materialLibrary: TOSWMaterialLibrary;       { 4C }
    lightmapLibrary: TOSWMaterialLibrary;       { 50 }
    fogDisabledCounter: Integer;                { 54 }
    lightingDisabledCounter: Integer;           { 58 }
    guiRenderIndex: Integer;                    { 5C }
    drawState: TDrawState;                      { 60 }
    objectsSorting: TOSWObjectsSorting;         { 61 }
    visibilityCulling: TOSWVisibilityCulling;   { 62 }
    GLStates: TOSWStateCache;                   { 64 }
    rcci: TRenderContextClippingInfo;           { 68..EF }
    sceneAmbientColor: TVector;                 { F0 }
    bufferFaceCull: Boolean;                    { 100 }
    proxySubObject: Boolean;                    { 101 }
    ignoreMaterials: Boolean;                   { 102 }
    ignoreBlendingRequests: Boolean;            { 103 }
    amalgamating: Boolean;                      { 104 }
    partitionRendering: Boolean;                { 105 }
  end;
  PRenderContextInfo = ^TRenderContextInfo;

  { The event type of TOSWMaterialLibrary.OnTextureNeeded (native method TypeInfo 0x4E6DDC). }
  TTextureNeededEvent = procedure(Sender: TObject; var textureFileName: String) of object;

  TOSWTextureImageAlpha = (tiaDefault, tiaAlphaFromIntensity, tiaSuperBlackTransparent, tiaLuminance, tiaLuminanceSqrt,
    tiaOpaque, tiaTopLeftPointColorTransparent, tiaInverseLuminance, tiaInverseLuminanceSqrt);
  TOSWTextureMode = (tmDecal, tmModulate, tmBlend, tmReplace);
  TOSWTextureWrap = (twBoth, twNone, twVertical, twHorizontal);
  TOSWTextureFormat = (tfDefault, tfRGB, tfRGBA, tfRGB16, tfRGBA16, tfAlpha, tfLuminance, tfLuminanceAlpha,
    tfIntensity, tfDepth, tfDepth16, tfDepth24, tfNormalMap, tfRGBAFloat16, tfRGBAFloat32);
  TOSWTextureCompression = (tcDefault, tcNone, tcStandard, tcHighQuality, tcHighSpeed);
  TOSWTextureFilteringQuality = (tfNone, tfIsotropic, tfAnisotropic, tfAnisotropic4x, tfAnisotropic8x,
    tfAnisotropic16x);
  TOSWTextureMappingMode = (tmmUser, tmmObjectLinear, tmmEyeLinear, tmmSphere, tmmCubeMapReflection,
    tmmCubeMapNormal, tmmCubeMapLight0, tmmEyePlane, tmmCubeMapCamera);

  TOSWTextureChange = (tcImage, tcParams);
  TOSWTextureChanges = set of TOSWTextureChange;

  TOSWTextureTargetEvent = procedure(Sender: TObject; target: Cardinal) of object;
  TOSWTextureHookEvent = procedure of object;

  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);
  TFaceCulling = (fcBufferDefault, fcCull, fcNoCull);
  TMaterialOption = (moIgnoreFog, moNoLighting);
  TMaterialOptions = set of TMaterialOption;

  TShininess = 0..128;

  ETexture = class(Exception);

  { ------------------------------------------------------------------ colour }
  TOSWColor = class(TOSWUpdateAbleObject)
  public
    FColor: TVector;                             { 18 }
    FPDefaultColor: PVector;                     { 28 }
    procedure dep_004E9A9C(Index: Integer; Value: Single);
    function dep_004E9C10: String;
    procedure ReadData(Stream: TStream);         { 0x4E9B8C }
    procedure WriteData(Stream: TStream);        { 0x4E9BA0 }
  protected
    procedure DefineProperties(Filer: TFiler); override;   { 0x4E9B34 }
  public
    constructor Create(AOwner: TPersistent); overload; override;                                  { 0x4E9988 }
    constructor Create(AOwner: TPersistent; const AColor: TColorVector;
      AChange: TNotifyEvent = nil); overload;                                                    { 0x4E99CC }
    constructor CreateInitialized(AOwner: TPersistent; const AColor: TColorVector; AChange: TNotifyEvent = nil);
    destructor Destroy; override;                                                                 { 0x4E9A24 }
    procedure Sub_008907BC(Sender: TObject); override;                                           { 0x4E9BB4 }
    procedure Assign(Source: TPersistent); override;                                              { 0x4E9AB8 }
    procedure Sub_004E9A58(const AColor: TVector);                                               { Initialize }
    procedure Initialize(const AColor: TVector);
    procedure Sub_004E9A90(const AColor: TVector);                                               { SetColor }
    procedure SetColor(const AColor: TVector);
    procedure Sub_004E9AF0(Writer: TWriter);                                                     { WriteToFiler }
    procedure Sub_004E9B14(Reader: TReader);                                                     { ReadFromFiler }
    function Sub_004E9BEC: PSingle;                                                              { AsAddress }
    function AsAddress: PSingle;
    procedure Sub_004E9BF0(R, G, B, A: Single);                                                  { set components }
    property Color: TVector read FColor write Sub_004E9A90;
  published
    property Red: Single index 0 read FColor[0] write dep_004E9A9C stored False;
    property Green: Single index 1 read FColor[1] write dep_004E9A9C stored False;
    property Blue: Single index 2 read FColor[2] write dep_004E9A9C stored False;
    property Alpha: Single index 3 read FColor[3] write dep_004E9A9C stored False;
    property AsString: String read dep_004E9C10;
  end;

  { ------------------------------------------------------------------ face properties }
  TOSWFaceProperties = class(TOSWUpdateAbleObject)
  public
    FAmbient: TOSWColor;                         { 18 }
    FDiffuse: TOSWColor;                         { 1C }
    FSpecular: TOSWColor;                        { 20 }
    FEmission: TOSWColor;                        { 24 }
    FPolygonMode: TPolygonMode;                  { 28 }
    FShininess: TShininess;                      { 29 }
    procedure dep_004EA008(Value: TOSWColor);
    procedure dep_004EA01C(Value: TOSWColor);
    procedure dep_004EA030(Value: TOSWColor);
    procedure dep_004EA044(Value: TOSWColor);
    procedure dep_004EA058(Value: TPolygonMode);
    procedure dep_004EA064(Value: TShininess);
  public
    constructor Create(AOwner: TPersistent); override;                     { 0x4E9CA4 }
    destructor Destroy; override;                                          { 0x4E9D34 }
    procedure Sub_004E9D7C(var rci: TRenderContextInfo; aFace: Cardinal);  { Apply }
    procedure Sub_004E9DCC(var rci: TRenderContextInfo; aFace: Cardinal);  { ApplyNoLighting }
    procedure Assign(Source: TPersistent); override;                       { 0x4E9DFC }
    function Sub_004E9E70(Node: TOSWParserStruct): Boolean;                { read the definition node }
    property PolygonModeValue: TPolygonMode read FPolygonMode;
  published
    property Ambient: TOSWColor read FAmbient write dep_004EA008;
    property Diffuse: TOSWColor read FDiffuse write dep_004EA01C;
    property Emission: TOSWColor read FEmission write dep_004EA030;
    property Shininess: TShininess read FShininess write dep_004EA064 default 1;
    property PolygonMode: TPolygonMode read FPolygonMode write dep_004EA058 default pmFill;
    property Specular: TOSWColor read FSpecular write dep_004EA044;
  end;

  { ------------------------------------------------------------------ texture images }
  TOSWTextureImage = class(TOSWUpdateAbleObject)
  public
    FOwnerTexture: TOSWTexture;                  { 18 }
    FOnTextureNeeded: TTextureNeededEvent;       { 20 }
  public
    constructor Create(AOwner: TPersistent); override;                          { 3: 0x4EA078 }
    destructor Destroy; override;                                               { 0x4EA0D0 }
    procedure Sub_008907BC(Sender: TObject); override;                          { 4: 0x4EA12C NotifyChange }
    function GetResourceName: AnsiString; virtual;                              { 5: 0x4EA0C4 }
    function GetHeight: Integer; virtual; abstract;                             { 6 }
    function GetWidth: Integer; virtual; abstract;                              { 7 }
    procedure SaveToFile(const FileName: String); virtual; abstract;            { 8 }
    procedure LoadFromFile(const FileName: String); virtual;                    { 9: 0x4EA144 }
    class function FriendlyName: String; virtual; abstract;                     { 10 }
    class function FriendlyDescription: String; virtual;                        { 11: 0x4EA0F8 }
    class function NativeTextureTarget: Cardinal; virtual;                      { 12: 0x4EA108 }
    procedure Invalidate; virtual;                                              { 13: 0x4EA110 }
    function GetBitmap32(target: Cardinal): TOSWBitmap32; virtual; abstract;    { 14 }
    procedure ReleaseBitmap32; virtual;                                         { 15: 0x4EA124 }
    function GetNativeImage(target: Cardinal): TObject; virtual;                { 16: 0x4EA128 }
    property Width: Integer read GetWidth;
    property Height: Integer read GetHeight;
    property OwnerTexture: TOSWTexture read FOwnerTexture write FOwnerTexture;
    property OnTextureNeeded: TTextureNeededEvent read FOnTextureNeeded write FOnTextureNeeded;
  end;

  TOSWTextureImageClass = class of TOSWTextureImage;

  { The texture image editor base class (the three editors of OSWTextureImageEditors descend from it). }
  TOSWTextureImageEditor = class(TObject)
  public
    class function Edit(ATexImage: TOSWTextureImage): Boolean; virtual; abstract;
  end;
  TOSWTextureImageEditorClass = class of TOSWTextureImageEditor;

  { A reference to another image (VMT 0x4E7028). }
  TOSWRefTextureImage = class(TOSWTextureImage)
  public
    FRefImage: TOSWTextureImage;                 { 28 }
  public
    constructor Create(AOwner: TPersistent); override;                          { 0x4EA1E8 }
    destructor Destroy; override;                                               { 0x4EA224 }
    procedure Sub_008907BC(Sender: TObject); override;                          { 0x4EA250 }
    function GetResourceName: AnsiString; override;                             { 0x4EA19C }
    function GetHeight: Integer; override;                                      { 0x4EA1C0 }
    function GetWidth: Integer; override;                                       { 0x4EA1D4 }
    procedure SaveToFile(const FileName: String); override;                     { 0x4EA254 }
    procedure LoadFromFile(const FileName: String); override;                   { 0x4EA268 }
    class function FriendlyName: String; override;                              { 0x4EA27C }
    class function FriendlyDescription: String; override;                       { 0x4EA2AC }
    class function NativeTextureTarget: Cardinal; override;                     { 0x4EA2E8 }
    procedure Invalidate; override;                                             { 0x4EA2F0 }
    function GetBitmap32(target: Cardinal): TOSWBitmap32; override;             { 0x4EA2F4 }
    procedure ReleaseBitmap32; override;                                        { 0x4EA308 }
    function GetNativeImage(target: Cardinal): TObject; override;               { 0x4EA30C }
  end;

  { A blank image of the given size (VMT 0x4E7164). }
  TOSWBlankImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;                       { 28 }
    FWidth, FHeight: Integer;                    { 2C, 30 }
    procedure SetWidth(Value: Integer);                                         { 0x4EA3E0 }
    procedure SetHeight(Value: Integer);                                        { 0x4EA400 }
  public
    constructor Create(AOwner: TPersistent); override;                          { 0x4EA324 }
    destructor Destroy; override;                                               { 0x4EA368 }
    procedure Assign(Source: TPersistent); override;                            { 0x4EA394 }
    function GetHeight: Integer; override;                                      { 0x4EA41C }
    function GetWidth: Integer; override;                                       { 0x4EA3FC }
    procedure SaveToFile(const FileName: String); override;                     { 0x4EA470 }
    procedure LoadFromFile(const FileName: String); override;                   { 0x4EA530 }
    class function FriendlyName: String; override;                              { 0x4EA660 }
    class function FriendlyDescription: String; override;                       { 0x4EA688 }
    function GetBitmap32(target: Cardinal): TOSWBitmap32; override;             { 0x4EA420 }
    procedure ReleaseBitmap32; override;                                        { 0x4EA458 }
  published
    property Width: Integer read GetWidth write SetWidth default 256;
    property Height: Integer read GetHeight write SetHeight default 256;
  end;

  { A picture based image (VMT 0x4E7270). }
  TOSWPictureImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;                       { 28 }
    FPicture: TPicture;                          { 2C }
    FUpdateCounter: Integer;                     { 30 }
    function GetPicture: TPicture;                                              { 0x4EA8F4 }
    procedure SetPicture(const aPicture: TPicture);                             { 0x4EA920 }
    procedure PictureChanged(Sender: TObject);                                  { 0x4EA8EC }
  public
    constructor Create(AOwner: TPersistent); override;                          { 0x4EA6C4 }
    destructor Destroy; override;                                               { 0x4EA6FC }
    procedure Assign(Source: TPersistent); override;                            { 0x4EA730 }
    function GetHeight: Integer; override;                                      { 0x4EA7F8 }
    function GetWidth: Integer; override;                                       { 0x4EA80C }
    function GetBitmap32(target: Cardinal): TOSWBitmap32; override;             { 0x4EA820 }
    procedure ReleaseBitmap32; override;                                        { 0x4EA8D4 }
    property Picture: TPicture read GetPicture write SetPicture;
  end;

  { An image stored with the resources (VMT 0x4E7344). }
  TOSWPersistentImage = class(TOSWPictureImage)
  public
    FReserved34: Integer;                        { 34 (layout only) }
  public
    constructor Create(AOwner: TPersistent); override;                          { 0x4EA938 }
    destructor Destroy; override;                                               { 0x4EA970 }
    procedure SaveToFile(const FileName: String); override;                     { 0x4EA998 }
    procedure LoadFromFile(const FileName: String); override;                   { 0x4EA9B0 }
    class function FriendlyName: String; override;                              { 0x4EAA7C }
    class function FriendlyDescription: String; override;                       { 0x4EAAAC }
  published
    property Picture;
  end;

  { An image loaded from a file on demand (VMT 0x4E743C). }
  TOSWPicFileImage = class(TOSWPictureImage)
  public
    FReserved34: Integer;                        { 34 (layout only) }
    FPictureFileName: String;                    { 38 }
    FAlreadyWarnedAboutMissingFile: Boolean;     { 3C }
    procedure SetPictureFileName(const val: String);                            { 0x4EABFC }
  public
    constructor Create(AOwner: TPersistent); override;                          { 0x4EAB54 }
    destructor Destroy; override;                                               { 0x4EAB8C }
    procedure Assign(Source: TPersistent); override;                            { 0x4EABB4 }
    function GetResourceName: AnsiString; override;                             { 0x4EABE8 }
    procedure SaveToFile(const FileName: String); override;                     { 0x4EADE0 }
    procedure LoadFromFile(const FileName: String); override;                   { 0x4EADEC }
    class function FriendlyName: String; override;                              { 0x4EAE30 }
    class function FriendlyDescription: String; override;                       { 0x4EAE5C }
    procedure Invalidate; override;                                             { 0x4EAC28 }
    function GetBitmap32(target: Cardinal): TOSWBitmap32; override;             { 0x4EAC9C }
  published
    property PictureFileName: String read FPictureFileName write SetPictureFileName;
  end;

  { A DDS file image (VMT 0x4E7548). }
  TOSWDDSImage = class(TOSWTextureImage)
  public
    FDDSFileName: String;                        { 28 }
    FBitmap: TOSWBitmap32;                       { 2C }
    FDDSImage: TObject;                          { 30 TDDSImage32 }
    FIgnoreDDSDetailLevel: Boolean;              { 34 }
    FAlreadyWarnedAboutMissingFile: Boolean;     { 35 }
    procedure SetDDSFileName(const Value: String);                              { 0x4EAF60 }
  public
    constructor Create(AOwner: TPersistent); override;                          { 0x4EAEA0 }
    destructor Destroy; override;                                               { 0x4EAEFC }
    procedure Assign(Source: TPersistent); override;                            { 0x4EAF8C }
    function GetResourceName: AnsiString; override;                             { 0x4EAF34 }
    function GetHeight: Integer; override;                                      { 0x4EAF48 }
    function GetWidth: Integer; override;                                       { 0x4EAF54 }
    procedure SaveToFile(const FileName: String); override;                     { 0x4EAFBC }
    procedure LoadFromFile(const FileName: String); override;                   { 0x4EAFC8 }
    class function FriendlyName: String; override;                              { 0x4EAFE4 }
    class function FriendlyDescription: String; override;                       { 0x4EB00C }
    procedure Invalidate; override;                                             { 0x4EB05C }
    function GetBitmap32(target: Cardinal): TOSWBitmap32; override;             { 0x4EB0B0 }
    procedure ReleaseBitmap32; override;                                        { 0x4EB050 }
    function GetNativeImage(target: Cardinal): TObject; override;               { 0x4EB070 }
  published
    property DDSFileName: String read FDDSFileName write SetDDSFileName;
    property IgnoreDDSDetailLevel: Boolean read FIgnoreDDSDetailLevel write FIgnoreDDSDetailLevel;
  end;

  TOSWCubeMapTarget = (cmtPX, cmtNX, cmtPY, cmtNY, cmtPZ, cmtNZ);

  { A cube map image (VMT 0x4E7690). }
  TOSWCubeMapImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;                       { 28 }
    FUpdateCounter: Integer;                     { 2C }
    FPicture: array[TOSWCubeMapTarget] of TPicture;   { 30 }
    FFileNames: array[TOSWCubeMapTarget] of String;   { 48 }
    procedure SetPicture(index: TOSWCubeMapTarget; const val: TPicture);        { 0x4EB560 }
    function GetPicture(index: TOSWCubeMapTarget): TPicture;                    { 0x4EB578 }
    procedure PictureChanged(Sender: TObject);                                  { 0x4EB558 }
  public
    constructor Create(AOwner: TPersistent); override;                          { 0x4EB19C }
    destructor Destroy; override;                                               { 0x4EB214 }
    procedure Assign(Source: TPersistent); override;                            { 0x4EB25C }
    function GetHeight: Integer; override;                                      { 0x4EB2D0 }
    function GetWidth: Integer; override;                                       { 0x4EB2C4 }
    procedure SaveToFile(const FileName: String); override;                     { 0x4EB3E4 }
    procedure LoadFromFile(const FileName: String); override;                   { 0x4EB488 }
    class function FriendlyName: String; override;                              { 0x4EB524 }
    class function NativeTextureTarget: Cardinal; override;                     { 0x4EB550 }
    function GetBitmap32(target: Cardinal): TOSWBitmap32; override;             { 0x4EB2DC }
    procedure ReleaseBitmap32; override;                                        { 0x4EB3CC }
    property Picture[index: TOSWCubeMapTarget]: TPicture read GetPicture write SetPicture;
  published
    property PicturePX: TPicture index cmtPX read GetPicture write SetPicture;
    property PictureNX: TPicture index cmtNX read GetPicture write SetPicture;
    property PicturePY: TPicture index cmtPY read GetPicture write SetPicture;
    property PictureNY: TPicture index cmtNY read GetPicture write SetPicture;
    property PicturePZ: TPicture index cmtPZ read GetPicture write SetPicture;
    property PictureNZ: TPicture index cmtNZ read GetPicture write SetPicture;
  end;

  { A float data image generated by OpenGL (VMT 0x4E784C). }
  TOSWFloatDataImage = class(TOSWTextureImage)
  public
    FBitmap: TOSWBitmap32;                       { 28 }
    FWidth, FHeight: Integer;                    { 2C, 30 }
    procedure SetWidth(Value: Integer);                                         { 0x4F21F4 }
    procedure SetHeight(Value: Integer);                                        { 0x4F2214 }
  public
    constructor Create(AOwner: TPersistent); override;                          { 0x4F2138 }
    destructor Destroy; override;                                               { 0x4F217C }
    procedure Assign(Source: TPersistent); override;                            { 0x4F21A8 }
    function GetHeight: Integer; override;                                      { 0x4F2230 }
    function GetWidth: Integer; override;                                       { 0x4F2210 }
    procedure SaveToFile(const FileName: String); override;                     { 0x4F2284 }
    procedure LoadFromFile(const FileName: String); override;                   { 0x4F2348 }
    class function FriendlyName: String; override;                              { 0x4F2478 }
    class function FriendlyDescription: String; override;                       { 0x4F24A4 }
    class function NativeTextureTarget: Cardinal; override;                     { 0x4F24EC }
    function GetBitmap32(target: Cardinal): TOSWBitmap32; override;             { 0x4F2234 }
    procedure ReleaseBitmap32; override;                                        { 0x4F226C }
  published
    property Width: Integer read GetWidth write SetWidth default 256;
    property Height: Integer read GetHeight write SetHeight default 256;
  end;

  { ------------------------------------------------------------------ shader }
  TOSWShaderStyle = (ssHighLevel, ssLowLevel, ssReplace);

  TOSWShader = class(TOSWUpdateAbleComponent)
  public
    FEnabled: Boolean;                           { 30 }
    FLibMatUsers: TList;                         { 34 }
    FVirtualHandle: TOSWVirtualHandle;           { 38 }
    FShaderStyle: TOSWShaderStyle;               { 3C }
    FUpdateCount: Integer;                       { 40 }
    FShaderActive: Boolean;                      { 44 }
    FShaderInitialized: Boolean;                 { 45 }
    procedure dep_004EB804(Value: Boolean);                                     { SetEnabled }
    procedure OnVirtualHandleAllocate(Sender: TOSWVirtualHandle; var Handle: Integer);   { 0x4EB7FC }
    procedure OnVirtualHandleDestroy(Sender: TOSWVirtualHandle; var Handle: Integer);    { 0x4EB7EC }
  public
    constructor Create(AOwner: TComponent); override;                           { 11: 0x4EB580 }
    destructor Destroy; override;                                               { 0x4EB5E4 }
    procedure Sub_00890854(Sender: TObject); override;                          { 13: 0x4EB654 NotifyChange }
    procedure DoInitialize; virtual;                                            { 14: 0x4EB68C }
    procedure DoApply(var rci: TRenderContextInfo; Sender: TObject); virtual; abstract;  { 15 }
    function DoUnApply(var rci: TRenderContextInfo): Boolean; virtual; abstract;         { 16 }
    procedure DoFinalize; virtual;                                              { 17: 0x4EB690 }
    function IsEqual(Shader: TOSWShader): Boolean; virtual;                     { 18: 0x4EB7B8 }
    procedure PushUniform; virtual; abstract;                                   { 19 }
    procedure PopUniform; virtual; abstract;                                    { 20 }
    procedure SetGLState(State: TOSWState); virtual;                            { 21: 0x4EB7C0 }
    procedure UnSetGLState(State: TOSWState); virtual;                          { 22: 0x4EB7D4 }
    procedure MappingModeChanged(Mode: Integer); virtual;                       { 23: 0x4EB7E8 }
    function Sub_VMT60(const Name: AnsiString): Integer; virtual; abstract;     { 24 attrib location (TXLightShader 0x85B88C) }
    function Sub_VMT64(const Name: AnsiString): Integer; virtual; abstract;     { 25 uniform location (TXLightShader 0x85B8AC) }
    procedure Sub_004EB694;                                                     { InitializeShader }
    procedure Sub_004EB6C8;                                                     { FinalizeShader }
    procedure Sub_004EB760(var rci: TRenderContextInfo; Sender: TObject);       { Apply }
    function Sub_004EB794(var rci: TRenderContextInfo): Boolean;                { UnApply }
    procedure Sub_004EB810(LibMat: TOSWLibMaterial);                            { RegisterUser }
    procedure Sub_004EB834(LibMat: TOSWLibMaterial);                            { UnRegisterUser }
    procedure Apply(var rci: TRenderContextInfo; Sender: TObject);
    function UnApply(var rci: TRenderContextInfo): Boolean;
    property ShaderActive: Boolean read FShaderActive;
    property ShaderStyle: TOSWShaderStyle read FShaderStyle write FShaderStyle;
  published
    property Enabled: Boolean read FEnabled write dep_004EB804 default True;
  end;

  { ------------------------------------------------------------------ texture }
  TOSWMipmapControl = class(TObject)
  public
    FOwner: TOSWTexture;                         { 04 }
    FBaseLevel: Integer;                         { 08 }
    FMaxLevel: Integer;                          { 0C }
    FMinLOD: Single;                             { 10 }
    FMaxLOD: Single;                             { 14 }
  public
    constructor Create(AOwner: TOSWTexture);                                    { 0x4EB960 }
    procedure SetBaseLevel(Value: Integer);                                     { 0x4EB844 }
    procedure SetMaxLevel(Value: Integer);                                      { 0x4EB858 }
    procedure SetMinLOD(Value: Single);                                         { 0x4EB86C }
    procedure SetMaxLOD(Value: Single);                                         { 0x4EB890 }
    procedure Sub_004EB8B4;                                                     { Reset }
    class function Sub_004EB8E4: Integer;                                       { DefaultBaseLevel }
    class function Sub_004EB8E8: Integer;                                       { DefaultMaxLevel }
    class function Sub_004EB8F0: Single;                                        { DefaultMinLOD }
    class function Sub_004EB900: Single;                                        { DefaultMaxLOD }
    procedure Sub_004EB910(Target: Cardinal);                                   { Apply }
    procedure Sub_004EB998(Source: TOSWMipmapControl);                          { Assign }
    property BaseLevel: Integer read FBaseLevel write SetBaseLevel;
    property MaxLevel: Integer read FMaxLevel write SetMaxLevel;
    property MinLOD: Single read FMinLOD write SetMinLOD;
    property MaxLOD: Single read FMaxLOD write SetMaxLOD;
  end;

  TOSWTexture = class(TOSWUpdateAbleObject)
  public
    FTextureHandle: TOSWTextureHandle;           { 18 }
    FTextureMode: TOSWTextureMode;               { 1C }
    FTextureWrap: TOSWTextureWrap;               { 1D }
    FClampToBorder: Boolean;                     { 1E }
    FTextureFormat: TOSWTextureFormat;           { 1F }
    FMinFilter: TGLMinFilter;                    { 20 }
    FMagFilter: TGLMagFilter;                    { 21 }
    FChanges: TOSWTextureChanges;                { 22 }
    FDisabled: Boolean;                          { 23 }
    FImage: TOSWTextureImage;                    { 24 }
    FImageAlpha: TOSWTextureImageAlpha;          { 28 }
    FImageBrightness: Single;                    { 2C }
    FImageGamma: Single;                         { 30 }
    FMappingMode: TOSWTextureMappingMode;        { 34 }
    FMapSCoordinates: TOSWCoordinates4;          { 38 }
    FMapTCoordinates: TOSWCoordinates4;          { 3C }
    FMapRCoordinates: TOSWCoordinates4;          { 40 }
    FMapQCoordinates: TOSWCoordinates4;          { 44 }
    FOnTextureNeeded: TTextureNeededEvent;       { 48 }
    FCompression: TOSWTextureCompression;        { 50 }
    FRequiredMemorySize: Integer;                { 54 }
    FFilteringQuality: TOSWTextureFilteringQuality; { 58 }
    FTexWidth: Integer;                          { 5C }
    FTexHeight: Integer;                         { 60 }
    FOnPrepareImage: TOSWTextureTargetEvent;     { 68 }
    FOnPrepareParams: TOSWTextureTargetEvent;    { 70 }
    FOnApplyMappingMode: TOSWTextureHookEvent;   { 78 }
    FOnUnApplyMappingMode: TOSWTextureHookEvent; { 80 }
    FOnApplyTextureMatrix: TOSWTextureHookEvent; { 88 }
    FTextureMatrixIsIdentity: Boolean;           { 90 True = FTextureMatrix is loaded on apply (fork semantics) }
    FTextureMatrix: TMatrix;                     { 94 }
    FEnvColor: TOSWColor;                        { D4 }
    FNormalMapScale: Single;                     { D8 }
    FMipmapControl: TOSWMipmapControl;           { DC }
    function dep_004EC040: String;                                  { GetImageClassName }
    procedure dep_004EBF9C(Value: String);                          { SetImageClassName }
    function dep_004EC3A0: Boolean;                                 { StoreImageClassName }
    procedure dep_004EBF20(Value: TOSWTextureImage);                { SetImage }
    procedure dep_004EC06C(Value: TOSWTextureImageAlpha);
    procedure dep_004EC07C(Value: Single);
    function dep_004EC0A0: Boolean;
    procedure dep_004EC0B8(Value: Single);
    function dep_004EC0DC: Boolean;
    procedure dep_004EC0F4(Value: TGLMagFilter);
    procedure dep_004EC104(Value: TGLMinFilter);
    procedure dep_004EC114(Value: TOSWTextureMode);
    procedure dep_004EC210(Value: TOSWTextureWrap);
    procedure dep_004EC220(Value: TOSWTextureFormat);
    procedure dep_004EC230(Value: TOSWTextureCompression);
    procedure dep_004EC240(Value: TOSWTextureFilteringQuality);
    procedure dep_004EC250(Value: TOSWTextureMappingMode);
    function dep_004EC2A0: TOSWCoordinates4;
    procedure dep_004EC2C8(Value: TOSWCoordinates4);
    function dep_004EC2E0: TOSWCoordinates4;
    procedure dep_004EC308(Value: TOSWCoordinates4);
    function dep_004EC320: TOSWCoordinates4;
    procedure dep_004EC348(Value: TOSWCoordinates4);
    function dep_004EC360: TOSWCoordinates4;
    procedure dep_004EC388(Value: TOSWCoordinates4);
    procedure dep_004EC124(Value: Boolean);                         { SetDisabled }
    procedure dep_004EC1AC(Value: TOSWColor);
    procedure dep_004EC1C4(Value: Single);
    function dep_004EC1F4: Boolean;
    function dep_004EBDD0: Boolean;
    procedure dep_004EBD78(Value: Boolean);
    function dep_004EBD6C: Boolean;
    function dep_004EBDFC: Integer;
    procedure dep_004EBDD8(Value: Integer);
    function dep_004EBE48: Integer;
    procedure dep_004EBE24(Value: Integer);
    function dep_004EBE94: Single;
    procedure dep_004EBE70(Value: Single);
    function dep_004EBEEC: Single;
    procedure dep_004EBEC8(Value: Single);
    procedure DoOnTextureNeeded(Sender: TObject; var textureFileName: String);  { 0x4ED95C }
  public
    constructor Create(AOwner: TPersistent); override;                          { 3: 0x4EB9C0 }
    destructor Destroy; override;                                               { 0x4EBAE8 }
    procedure Assign(Source: TPersistent); override;                            { 2: 0x4EBB5C }
    procedure Sub_008907BC(Sender: TObject); override;                          { 4: 0x4EBD28 NotifyChange }
    function Sub_004ED14C: Cardinal; virtual;                                   { 5: GetHandle }
    procedure Sub_004ED38C(target: Cardinal); virtual;                          { 6: PrepareImage }
    procedure Sub_004ED658(target: Cardinal); virtual;                          { 7: PrepareParams }
    procedure Sub_004EBD54;                                                     { NotifyImageChange }
    procedure Sub_004EBD60;                                                     { NotifyParamsChange }
    procedure Sub_004EC198(Value: Boolean);                                     { SetEnabled }
    function Sub_004EC1A4: Boolean;                                             { GetEnabled }
    procedure Sub_004EC3E8;                                                     { prepare (virtual GetHandle) }
    procedure Sub_004EC3F0(var rci: TRenderContextInfo; AUnit: Integer);        { ApplyMappingMode }
    procedure Sub_004EC738(var rci: TRenderContextInfo; AUnit: Integer);        { UnApplyMappingMode }
    procedure Sub_004EC794(var rci: TRenderContextInfo);                        { Apply }
    procedure Sub_004ECB24(var rci: TRenderContextInfo);                        { UnApply }
    procedure Sub_004ECBB8(var rci: TRenderContextInfo; LibMat: TOSWLibMaterial);        { ApplyAsTexture2 }
    procedure Sub_004ECBC8(var rci: TRenderContextInfo; LibMat: TOSWLibMaterial);        { UnApplyAsTexture2 }
    procedure Sub_004ECBD8(N: Integer; var rci: TRenderContextInfo; LibMat: TOSWLibMaterial);  { ApplyAsTextureN }
    procedure Sub_004ED028(N: Integer; var rci: TRenderContextInfo; LibMat: TOSWLibMaterial);  { UnApplyAsTextureN }
    function Sub_004ED0D8: Cardinal;                                            { AllocateHandle }
    function Sub_004ED140: Boolean;                                             { IsHandleAllocated }
    procedure Sub_004ED22C;                                                     { DestroyHandles }
    function Sub_004ED24C: Boolean;                                             { IsFloatType }
    function Sub_004ED258: Boolean;                                             { IsDepthType }
    function Sub_004ED264: Boolean;                                             { image supplies its own data }
    function Sub_004ED284: Boolean;                                             { MipmapsEnabled }
    function Sub_004ED28C: Integer;                                             { OpenGLTextureFormat }
    function Sub_004ED970(Node: TOSWParserStruct): Boolean;                     { read the definition node }
    procedure Apply(var rci: TRenderContextInfo);
    procedure UnApply(var rci: TRenderContextInfo);
    function Handle: Cardinal;
    procedure DestroyHandles;
    function IsHandleAllocated: Boolean;
    property Enabled: Boolean read Sub_004EC1A4 write Sub_004EC198;
    property TexWidth: Integer read FTexWidth;
    property TexHeight: Integer read FTexHeight;
    property OnTextureNeeded: TTextureNeededEvent read FOnTextureNeeded write FOnTextureNeeded;
    property OnPrepareImage: TOSWTextureTargetEvent read FOnPrepareImage write FOnPrepareImage;
    property OnPrepareParams: TOSWTextureTargetEvent read FOnPrepareParams write FOnPrepareParams;
    property OnLoad: TOSWTextureTargetEvent read FOnPrepareImage write FOnPrepareImage;
    property OnApplyMappingMode: TOSWTextureHookEvent read FOnApplyMappingMode write FOnApplyMappingMode;
    property OnUnApplyMappingMode: TOSWTextureHookEvent read FOnUnApplyMappingMode write FOnUnApplyMappingMode;
    property OnApplyTextureMatrix: TOSWTextureHookEvent read FOnApplyTextureMatrix write FOnApplyTextureMatrix;
    property TextureMatrix: TMatrix read FTextureMatrix write FTextureMatrix;
    property TextureMatrixSet: Boolean read FTextureMatrixIsIdentity write FTextureMatrixIsIdentity;
    property ClampToBorder: Boolean read FClampToBorder write FClampToBorder;
    property RequiredMemorySize: Integer read FRequiredMemorySize;
  published
    property ImageClassName: String read dep_004EC040 write dep_004EBF9C stored dep_004EC3A0;
    property Image: TOSWTextureImage read FImage write dep_004EBF20;
    property ImageAlpha: TOSWTextureImageAlpha read FImageAlpha write dep_004EC06C default tiaDefault;
    property ImageBrightness: Single read FImageBrightness write dep_004EC07C stored dep_004EC0A0;
    property ImageGamma: Single read FImageGamma write dep_004EC0B8 stored dep_004EC0DC;
    property MagFilter: TGLMagFilter read FMagFilter write dep_004EC0F4 default maLinear;
    property MinFilter: TGLMinFilter read FMinFilter write dep_004EC104 default miLinearMipmapLinear;
    property TextureMode: TOSWTextureMode read FTextureMode write dep_004EC114 default tmDecal;
    property TextureWrap: TOSWTextureWrap read FTextureWrap write dep_004EC210 default twBoth;
    property TextureFormat: TOSWTextureFormat read FTextureFormat write dep_004EC220 default tfDefault;
    property Compression: TOSWTextureCompression read FCompression write dep_004EC230 default tcDefault;
    property FilteringQuality: TOSWTextureFilteringQuality read FFilteringQuality write dep_004EC240 default tfIsotropic;
    property MappingMode: TOSWTextureMappingMode read FMappingMode write dep_004EC250 default tmmUser;
    property MappingSCoordinates: TOSWCoordinates4 read dep_004EC2A0 write dep_004EC2C8;
    property MappingTCoordinates: TOSWCoordinates4 read dep_004EC2E0 write dep_004EC308;
    property MappingRCoordinates: TOSWCoordinates4 read dep_004EC320 write dep_004EC348;
    property MappingQCoordinates: TOSWCoordinates4 read dep_004EC360 write dep_004EC388;
    property Disabled: Boolean read FDisabled write dep_004EC124 default True;
    property EnvColor: TOSWColor read FEnvColor write dep_004EC1AC;
    property NormalMapScale: Single read FNormalMapScale write dep_004EC1C4 stored dep_004EC1F4;
    property MipmapControl: TOSWMipmapControl read FMipmapControl;
    property MipmapControlEnabled: Boolean read dep_004EBDD0 write dep_004EBD78 stored dep_004EBD6C;
    property MipmapControlBaseLevel: Integer read dep_004EBDFC write dep_004EBDD8 stored dep_004EBD6C;
    property MipmapControlMaxLevel: Integer read dep_004EBE48 write dep_004EBE24 stored dep_004EBD6C;
    property MipmapControlMinLOD: Single read dep_004EBE94 write dep_004EBE70 stored dep_004EBD6C;
    property MipmapControlMaxLOD: Single read dep_004EBEEC write dep_004EBEC8 stored dep_004EBD6C;
  end;

  { ------------------------------------------------------------------ multi-texture list }
  TOSWTextureExItem = class(TCollectionItem)
  public
    FTexture: TOSWTexture;                       { 0C }
    FTextureIndex: Integer;                      { 10 }
    FTextureOffset: TOSWCoordinates;             { 14 }
    FTextureScale: TOSWCoordinates;              { 18 }
    FTextureMatrixIsIdentity: Boolean;           { 1C }
    FTextureMatrix: TMatrix;                     { 20 }
    FApplied: Boolean;                           { 60 }
    procedure dep_004EE604(Value: TOSWTexture);
    procedure dep_004EE610(Value: Integer);
    procedure dep_004EE620(Value: TOSWCoordinates);
    procedure dep_004EE62C(Value: TOSWCoordinates);
    procedure OnNotifyChange(Sender: TObject);                                  { 0x4EE694 }
  protected
    function GetDisplayName: String; override;                                  { 0x4EE5AC }
    function GetOwner: TPersistent; override;                                   { 0x4EE5EC }
  public
    constructor Create(ACollection: TCollection); override;                     { 0x4EE328 }
    destructor Destroy; override;                                               { 0x4EE3DC }
    procedure Assign(Source: TPersistent); override;                            { 0x4EE41C }
    procedure Sub_004EE470(Sender: TObject);                                    { NotifyChange }
    procedure Sub_004EE480(var rci: TRenderContextInfo);                        { Apply }
    procedure Sub_004EE52C(var rci: TRenderContextInfo);                        { UnApply }
    procedure Sub_004EE5F0(Sender: TObject);                                    { NotifyTexMapChange }
    procedure Sub_004EE638;                                                     { CalculateTextureMatrix }
  published
    property Texture: TOSWTexture read FTexture write dep_004EE604;
    property TextureIndex: Integer read FTextureIndex write dep_004EE610;
    property TextureOffset: TOSWCoordinates read FTextureOffset write dep_004EE620;
    property TextureScale: TOSWCoordinates read FTextureScale write dep_004EE62C;
  end;

  TOSWTextureEx = class(TCollection)
  public
    FOwner: TPersistent;                         { 18 }
  protected
    function GetOwner: TPersistent; override;                                   { 0x4EE804 }
  public
    constructor Create(AOwner: TOSWMaterial);                                   { 0x4EE69C }
    procedure Sub_004EE6E0(Sender: TObject);                                    { NotifyChange }
    procedure Sub_004EE6F8(var rci: TRenderContextInfo);                        { Apply }
    procedure Sub_004EE790(var rci: TRenderContextInfo);                        { UnApply }
    function Sub_004EE7CC: TOSWTextureExItem;                                   { Add }
    procedure Sub_004EE7D8;                                                     { Loaded }
    function Sub_004EE808(Index: Integer): TOSWTextureExItem;                   { GetItems }
    function Sub_004EE81C(Index: Integer): Boolean;                             { IsTextureEnabled }
    function Add: TOSWTextureExItem;
    property Items[Index: Integer]: TOSWTextureExItem read Sub_004EE808; default;
  end;

  { ------------------------------------------------------------------ shader texture bindings }
  TOSWShaderTexExItem = class;
  TOSWShaderTexExEvent = procedure(Sender: TOSWShaderTexExItem; var rci: TRenderContextInfo) of object;

  TOSWShaderTexExItem = class(TObject)
  public
    FOwner: TOSWShaderTexEx;                     { 04 }
    FLibMaterialName: String;                    { 08 }
    FLibMaterial: TOSWLibMaterial;               { 0C }
    FTextureIndex: Integer;                      { 10 }
    FOnApply: TOSWShaderTexExEvent;              { 18 }
    FOnUnApply: TOSWShaderTexExEvent;            { 20 }
    FTag: Integer;                               { 28 }
    FApplied: Boolean;                           { 2C }
  public
    constructor Create(AOwner: TOSWShaderTexEx); virtual;                       { 0x4EE908 }
    destructor Destroy; override;                                               { 0x4EE964 }
    procedure Sub_004EE87C(const Value: String);                                { SetLibMaterialName }
    function Sub_004EE8A0: TOSWLibMaterial;                                     { GetLibMaterial }
    procedure Sub_004EE8E4(Value: Boolean);                                     { SetHandleRequested }
    procedure Sub_004EE98C(Source: TOSWShaderTexExItem);                        { Assign }
    procedure Sub_004EE9D0(var rci: TRenderContextInfo);                        { Apply }
    procedure Sub_004EEA3C(var rci: TRenderContextInfo);                        { UnApply }
    procedure Sub_004EEA74(Node: TOSWParserStruct);                             { read the definition node }
    procedure Sub_004EEB24;                                                     { PrepareBuildList }
    property LibMaterial: TOSWLibMaterial read Sub_004EE8A0;
    property LibMaterialName: String read FLibMaterialName write Sub_004EE87C;
    property TextureIndex: Integer read FTextureIndex write FTextureIndex;
    property Tag: Integer read FTag write FTag;
    property OnApply: TOSWShaderTexExEvent read FOnApply write FOnApply;
    property OnUnApply: TOSWShaderTexExEvent read FOnUnApply write FOnUnApply;
  end;

  TOSWShaderTexEx = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    FOwner: TOSWLibMaterial;                     { 08 }
  public
    constructor Create(AOwner: TOSWLibMaterial); virtual;                       { 0x4EEB74 }
    destructor Destroy; override;                                               { 0x4EEBB4 }
    procedure Sub_004EEB40(Value: Boolean);                                     { SetRequested }
    procedure Sub_004EEBE8(Source: TOSWShaderTexEx);                            { Assign }
    procedure Sub_004EEC28;                                                     { Clear }
    function Sub_004EEC34(Index: Integer): TOSWShaderTexExItem;                 { Item }
    function Sub_004EEC40: TOSWShaderTexExItem;                                 { Add }
    function Sub_004EEC64: Integer;                                             { Count }
    procedure Sub_004EEC6C(var rci: TRenderContextInfo);                        { Apply }
    procedure Sub_004EECC8(var rci: TRenderContextInfo);                        { UnApply }
    procedure Sub_004EED04(Node: TOSWParserStruct);                             { read the definition node }
    procedure Sub_004EED6C;                                                     { PrepareBuildList }
    property Count: Integer read Sub_004EEC64;
    property Items[Index: Integer]: TOSWShaderTexExItem read Sub_004EEC34; default;
  end;

  { ------------------------------------------------------------------ texture library }
  TOSWLibTexture = class(TCollectionItem)
  public
    FTexture: TOSWTexture;                       { 0C }
    FName: String;                               { 10 }
    FUserCount: Integer;                         { 14 }
  public
    constructor Create(ACollection: TCollection); override;                     { 0x4F24F4 }
    destructor Destroy; override;                                               { 0x4F2540 }
    procedure Sub_004F2570;                                                     { AddRef }
    procedure Sub_004F2574;                                                     { Release }
    procedure Sub_004F258C(Node: TOSWParserStruct);                             { read the definition node }
    property Texture: TOSWTexture read FTexture;
    property Name: String read FName write FName;
  end;

  TOSWTextureLibrary = class(TOwnedCollection)
  public
    FPath: String;                               { 1C }
  public
    constructor Create(AOwner: TPersistent);                                    { 0x4F2608 }
    destructor Destroy; override;                                               { 0x4F2644 }
    function Sub_004F266C(const AName: String): TOSWLibTexture;                 { find by name }
    function Sub_004F268C(Index: Integer): TOSWLibTexture;                      { item }
    function Sub_004F26A0(const AName: String): Integer;                        { index of name }
    procedure Sub_004F26DC(const AFileName: String);                            { load the library file }
    function Sub_004F2750: TOSWLibTexture;                                      { add }
  end;

  { ------------------------------------------------------------------ material }
  TOSWMaterial = class(TOSWUpdateAbleObject)
  public
    FFrontProperties: TOSWFaceProperties;        { 18 }
    FBackProperties: TOSWFaceProperties;         { 1C }
    FBlendingMode: TBlendingMode;                { 20 }
    FTextureLibrary: TOSWTextureLibrary;         { 24 }
    FLibTextureName: String;                     { 28 }
    FLibTexture: TOSWLibTexture;                 { 2C }
    FTexture: TOSWTexture;                       { 30 }
    FTextureEx: TOSWTextureEx;                   { 34 }
    FMaterialLibrary: TOSWMaterialLibrary;       { 38 }
    FLibMaterialName: String;                    { 3C }
    FMaterialOptions: TMaterialOptions;          { 40 }
    FFaceCulling: TFaceCulling;                  { 41 }
    FLibMaterial: TOSWLibMaterial;               { 44 }
    FRegUserEnabled: Boolean;                    { 48 }
    FNotifyTexEnabled: Boolean;                  { 49 }
    function dep_004EF108: TOSWFaceProperties;                      { GetBackProperties }
    procedure dep_004EF0F0(Value: TOSWFaceProperties);
    function dep_004EF42C: Boolean;
    procedure dep_004EF128(Value: TOSWFaceProperties);
    procedure dep_004EF134(Value: TBlendingMode);
    procedure dep_004EF140(Value: TMaterialOptions);
    function dep_004EF158: TOSWTexture;                             { GetTexture }
    procedure dep_004EF184(Value: TOSWTexture);
    procedure dep_004EF2A0(Value: TFaceCulling);
    function dep_004EF1DC: TOSWTextureLibrary;
    procedure dep_004EF1B0(Value: TOSWTextureLibrary);
    procedure dep_004EF1F0(Value: String);
    procedure dep_004EF24C(Value: TOSWLibTexture);
    procedure dep_004EF2AC(Value: TOSWMaterialLibrary);
    procedure dep_004EF2C0(Value: String);
    procedure dep_004EF32C(Value: TOSWLibMaterial);
    function dep_004EF398: TOSWTextureEx;
    procedure dep_004EF3B8(Value: TOSWTextureEx);
    function dep_004EF3DC: Boolean;
  public
    constructor Create(AOwner: TPersistent); override;                          { 0x4EED98 }
    destructor Destroy; override;                                               { 0x4EEE28 }
    procedure Assign(Source: TPersistent); override;                            { 0x4EFBB8 }
    procedure Sub_008907BC(Sender: TObject); override;                          { 0x4EFC90 NotifyChange }
    function Sub_004EEE8C(Node: TOSWParserStruct): Boolean;                     { read the definition node }
    procedure Sub_004EF3FC;                                                     { ClearLibReferences }
    procedure Sub_004EF41C;                                                     { Loaded }
    procedure Sub_004EF438;                                                     { PrepareBuildList }
    procedure Sub_004EF468(var rci: TRenderContextInfo);                        { apply the face properties }
    procedure Sub_004EF554(var rci: TRenderContextInfo);                        { apply without texture }
    function Sub_004EF7A0(var rci: TRenderContextInfo): Boolean;                { unapply without texture }
    procedure Sub_004EF810(var rci: TRenderContextInfo);                        { Apply }
    function Sub_004EFAFC(var rci: TRenderContextInfo): Boolean;                { UnApply }
    procedure Sub_004EFCD4(Sender: TObject);                                    { NotifyTexMapChange }
    procedure Sub_004EFD18;                                                     { DestroyHandles }
    function Sub_004EFD28: Boolean;                                             { Blended }
    function Sub_004EFD50: TOSWTexture;                                         { texture of the material / library material }
    function Sub_004EFD68: Integer;                                             { texture width }
    function Sub_004EFDA4: Integer;                                             { texture height }
    function GetTexture: TOSWTexture;
    procedure SetLibMaterialName(const Value: String);
    procedure SetMaterialLibrary(const Value: TOSWMaterialLibrary);
    procedure Sub_004EF2C0(const Value: String);
    procedure Apply(var rci: TRenderContextInfo);
    function UnApply(var rci: TRenderContextInfo): Boolean;
    procedure NotifyTexMapChange(Sender: TObject);
  published
    property BackProperties: TOSWFaceProperties read dep_004EF108 write dep_004EF0F0 stored dep_004EF42C;
    property FrontProperties: TOSWFaceProperties read FFrontProperties write dep_004EF128 stored dep_004EF42C;
    property BlendingMode: TBlendingMode read FBlendingMode write dep_004EF134 stored dep_004EF42C default bmOpaque;
    property MaterialOptions: TMaterialOptions read FMaterialOptions write dep_004EF140 default [];
    property Texture: TOSWTexture read dep_004EF158 write dep_004EF184 stored dep_004EF42C;
    property FaceCulling: TFaceCulling read FFaceCulling write dep_004EF2A0 default fcBufferDefault;
    property TextureLibrary: TOSWTextureLibrary read dep_004EF1DC write dep_004EF1B0;
    property LibTextureName: String read FLibTextureName write dep_004EF1F0;
    property LibTexture: TOSWLibTexture read FLibTexture write dep_004EF24C;
    property MaterialLibrary: TOSWMaterialLibrary read FMaterialLibrary write dep_004EF2AC;
    property LibMaterialName: String read FLibMaterialName write dep_004EF2C0;
    property LibMaterial: TOSWLibMaterial read FLibMaterial write dep_004EF32C;
    property TextureEx: TOSWTextureEx read dep_004EF398 write dep_004EF3B8 stored dep_004EF3DC;
  published
    property RegUserEnabled: Boolean read FRegUserEnabled write FRegUserEnabled;
    property NotifyTexEnabled: Boolean read FNotifyTexEnabled write FNotifyTexEnabled;
  end;

  { ------------------------------------------------------------------ library material }
  TOSWLibMaterial = class(TCollectionItem)
  public
    userList: TList;                             { 0C }
    FName: String;                               { 10 }
    FNameHashKey: Integer;                       { 14 }
    FMaterial: TOSWMaterial;                     { 18 }
    FTextureOffset: TOSWCoordinates;             { 1C }
    FTextureScale: TOSWCoordinates;              { 20 }
    FTextureMatrixIsIdentity: Boolean;           { 24 }
    FTextureMatrix: TMatrix;                     { 28 }
    FTexture2Name: String;                       { 68 }
    FShader: TOSWShader;                         { 6C }
    notifying: Boolean;                          { 70 }
    libMatTexture2: TOSWLibMaterial;             { 74 }
    FTag: Integer;                               { 78 }
    FRequested: Boolean;                         { 7C }
    FShaderTexEx: TOSWShaderTexEx;               { 80 }
    procedure dep_004F0798(Value: String);                          { SetName }
    procedure dep_004F0840(Value: TOSWMaterial);
    procedure dep_004F0850(Value: TOSWCoordinates);
    procedure dep_004F086C(Value: TOSWCoordinates);
    procedure dep_004F0888(Value: String);                          { SetTexture2Name }
    function dep_004F090C: TOSWLibMaterial;                         { GetLibMaterial2 }
    procedure dep_004F0954(Value: TOSWLibMaterial);
    procedure dep_004F08C4(Value: TOSWShader);                      { SetShader }
    procedure dep_004F08F8(Value: Boolean);                         { SetRequested }
    procedure Sub_004F0A34(Sender: TObject);                                    { OnNotifyChange }
    procedure Sub_004F0A3C(Sender: TObject; var textureFileName: String);      { DoOnTextureNeeded }
  protected
    function GetDisplayName: String; override;                                  { 0x4F0738 }
  public
    constructor Create(ACollection: TCollection); override;                     { 0x4EFDE0 }
    destructor Destroy; override;                                               { 0x4EFF24 }
    procedure Assign(Source: TPersistent); override;                            { 0x4EFFE8 }
    procedure Sub_004F00B0;                                                     { PrepareBuildList }
    procedure Sub_004F00C0(var rci: TRenderContextInfo);                        { apply without texture }
    function Sub_004F00CC(var rci: TRenderContextInfo): Boolean;                { unapply without texture }
    procedure Sub_004F00DC(var rci: TRenderContextInfo);                        { Apply }
    function Sub_004F025C(var rci: TRenderContextInfo): Boolean;                { UnApply }
    procedure Sub_004F0304(var rci: TRenderContextInfo; const TextureMatrix: TMatrix);  { Apply with texture matrix }
    function Sub_004F047C(var rci: TRenderContextInfo): Boolean;                { UnApply (texture matrix) }
    procedure Sub_004F051C(Obj: TObject);                                       { RegisterUser }
    procedure Sub_004F0528(Obj: TObject);                                       { UnRegisterUser }
    procedure Sub_004F0534(LibMat: TOSWLibMaterial);                            { register a library material user }
    procedure Sub_004F0540(LibMat: TOSWLibMaterial);                            { unregister a library material user }
    procedure Sub_004F054C;                                                     { NotifyUsers }
    procedure Sub_004F0620;                                                     { NotifyUsersOfTexMapChange }
    procedure Sub_004F074C;                                                     { Loaded }
    class function Sub_004F076C(const AName: String): Integer;                  { ComputeNameHashKey }
    procedure Sub_004F09A8;                                                     { CalculateTextureMatrix }
    procedure Sub_004F0A0C;                                                     { DestroyHandles }
    function GetLibMaterial2: TOSWLibMaterial;
    procedure SetName(const Value: String);
    procedure Apply(var rci: TRenderContextInfo);
    function UnApply(var rci: TRenderContextInfo): Boolean;
    procedure NotifyUsers;
    property NameHashKey: Integer read FNameHashKey;
  published
    property Name: String read FName write dep_004F0798;
    property Material: TOSWMaterial read FMaterial write dep_004F0840;
    property Tag: Integer read FTag write FTag;
    property TextureOffset: TOSWCoordinates read FTextureOffset write dep_004F0850;
    property TextureScale: TOSWCoordinates read FTextureScale write dep_004F086C;
    property Texture2Name: String read FTexture2Name write dep_004F0888;
    property LibMaterial2: TOSWLibMaterial read dep_004F090C write dep_004F0954;
    property ShaderTexEx: TOSWShaderTexEx read FShaderTexEx;
    property Shader: TOSWShader read FShader write dep_004F08C4;
    property Requested: Boolean read FRequested write dep_004F08F8;
  end;

  TOSWLibMaterials = class(TOwnedCollection)
  public
    constructor Create(AOwner: TComponent);                                     { 0x4F0B74 }
    procedure Sub_004F0BB0;                                                     { Loaded }
    procedure Sub_004F0BDC(Index: Integer; const Value: TOSWLibMaterial);       { SetItems }
    function Sub_004F0BE4(Index: Integer): TOSWLibMaterial;                     { GetItems }
    procedure Sub_004F0BF8;                                                     { DestroyHandles }
    function Sub_004F0C24: TOSWLibMaterial;                                     { Add }
    function Sub_004F0C3C(const NameRoot: String): String;                      { MakeUniqueName }
    procedure Sub_004F0CBC(const AName: String; var Index: Integer; var Item: TOSWLibMaterial);  { find with index }
    function Sub_004F0D48(const AName: String): TOSWLibMaterial;                { GetLibMaterialByName }
    function Sub_004F0DB4(const AName: String): Integer;                        { GetLibMaterialIndexByName }
    procedure Sub_004F0DC8;                                                     { PrepareBuildList }
    function Add: TOSWLibMaterial;
    function GetLibMaterialByName(const AName: String): TOSWLibMaterial;
    property Items[Index: Integer]: TOSWLibMaterial read Sub_004F0BE4 write Sub_004F0BDC; default;
  end;

  { ------------------------------------------------------------------ material library }
  TOSWMaterialLibrary = class(TOSWCadenceAbleComponent)
  public
    FDoNotClearMaterialsOnLoad: Boolean;         { 30 }
    FMaterials: TOSWLibMaterials;                { 34 }
    FTexturePaths: String;                       { 38 }
    FOnTextureNeeded: TTextureNeededEvent;       { 40 }
    FTexturePathList: TStringList;               { 48 }
    FTag: Integer;                               { 4C (layout only) }
    FTextureLibrary: TOSWTextureLibrary;         { 50 }
    procedure dep_004F0ED4(Value: TOSWLibMaterials);                { SetMaterials }
    function dep_004F0EE4: Boolean;                                 { StoreMaterials }
    procedure dep_004F0FAC(Value: String);                          { SetTexturePaths }
    procedure dep_004F0E9C(Value: TOSWTextureLibrary);              { SetTextureLibrary }
  protected
    procedure Loaded; override;                                                 { 0x4F0E88 }
  public
    constructor Create(AOwner: TComponent); override;                           { 0x4F0DF4 }
    destructor Destroy; override;                                               { 0x4F0E3C }
    procedure Sub_004F1970(aStream: TStream); virtual;                          { 13: SaveToStream }
    procedure Sub_004F19C4(aStream: TStream); virtual;                          { 14: LoadFromStream }
    procedure Sub_004F0E78;                                                     { DestroyHandles }
    procedure Sub_004F1044(writer: TVirtualWriter);                             { WriteToFiler }
    procedure Sub_004F14E8(reader: TVirtualReader);                             { ReadFromFiler }
    procedure Sub_004F1A18;                                                     { destroy the allocated texture handles }
    procedure Sub_004F1A78(const AFileName: String);                            { load the material definition file }
    function Sub_004F1EF4(const AName, AFileName: String; persistent: Boolean): TOSWLibMaterial;  { AddTextureMaterial }
    function Sub_004F205C(const AName: String; graphic: TGraphic): TOSWLibMaterial;              { AddTextureMaterial (graphic) }
    function Sub_004F20B4(const AName: String): TOSWLibMaterial;                { LibMaterialByName }
    function LibMaterialByName(const AName: String): TOSWLibMaterial;
    procedure SaveToStream(aStream: TStream);
    procedure LoadFromStream(aStream: TStream);
    property TexturePathList: TStringList read FTexturePathList;
    property DoNotClearMaterialsOnLoad: Boolean read FDoNotClearMaterialsOnLoad write FDoNotClearMaterialsOnLoad;
  published
    property Materials: TOSWLibMaterials read FMaterials write dep_004F0ED4 stored dep_004F0EE4;
    property TexturePaths: String read FTexturePaths write dep_004F0FAC;
    property OnTextureNeeded: TTextureNeededEvent read FOnTextureNeeded write FOnTextureNeeded;
    property TextureLibrary: TOSWTextureLibrary read FTextureLibrary write dep_004F0E9C;
  end;

const
  { the enumeration name tables of the definition files (0x8F599C..0x8F5AA0) }
  cOSWTextureCompressionNames: array[TOSWTextureCompression] of AnsiString = (
    'tcDefault', 'tcNone', 'tcStandard', 'tcHighQuality', 'tcHighSpeed');
  cOSWTextureFilteringQualityNames: array[TOSWTextureFilteringQuality] of AnsiString = (
    'tfNone', 'tfIsotropic', 'tfAnisotropic', 'tfAnisotropic4x', 'tfAnisotropic8x', 'tfAnisotropic16x');
  cOSWTextureImageAlphaNames: array[TOSWTextureImageAlpha] of AnsiString = (
    'tiaDefault', 'tiaAlphaFromIntensity', 'tiaSuperBlackTransparent', 'tiaLuminance', 'tiaLuminanceSqrt',
    'tiaOpaque', 'tiaTopLeftPointColorTransparent', 'tiaInverseLuminance', 'tiaInverseLuminanceSqrt');
  cOSWTextureMappingModeNames: array[TOSWTextureMappingMode] of AnsiString = (
    'tmmUser', 'tmmObjectLinear', 'tmmEyeLinear', 'tmmSphere', 'tmmCubeMapReflection', 'tmmCubeMapNormal',
    'tmmCubeMapLight0', 'tmmEyePlane', 'tmmCubeMapCamera');
  cOSWTextureFormatNames: array[TOSWTextureFormat] of AnsiString = (
    'tfDefault', 'tfRGB', 'tfRGBA', 'tfRGB16', 'tfRGBA16', 'tfAlpha', 'tfLuminance', 'tfLuminanceAlpha',
    'tfIntensity', 'tfDepth', 'tfDepth16', 'tfDepth24', 'tfNormalMap', 'tfRGBAFloat16', 'tfRGBAFloat32');
  cOSWTextureModeNames: array[TOSWTextureMode] of AnsiString = ('tmDecal', 'tmModulate', 'tmBlend', 'tmReplace');
  cOSWTextureWrapNames: array[TOSWTextureWrap] of AnsiString = ('twBoth', 'twNone', 'twVertical', 'twHorizontal');
  cOSWPolygonModeNames: array[TPolygonMode] of AnsiString = ('pmFill', 'pmLines', 'pmPoints');
  cOSWBlendingModeNames: array[TBlendingMode] of AnsiString = (
    'bmOpaque', 'bmTransparency', 'bmAdditive', 'bmAlphaTest50', 'bmAlphaTest100', 'bmModulate');
  cOSWFaceCullingNames: array[TFaceCulling] of AnsiString = ('fcBufferDefault', 'fcCull', 'fcNoCull');
  cOSWMaterialOptionNames: array[TMaterialOption] of AnsiString = ('moIgnoreFog', 'moNoLighting');

var
  { Windows system colours (0x8F572C..0x8F58AC; set by OSWCrossPlatform.Sub_008919C4 at start-up) }
  clrScrollBar: TColorVector = (0, 0, 0, 1);
  clrBackground: TColorVector = (0, 0, 0, 1);
  clrActiveCaption: TColorVector = (0, 0, 0, 1);
  clrInactiveCaption: TColorVector = (0, 0, 0, 1);
  clrMenu: TColorVector = (0, 0, 0, 1);
  clrWindow: TColorVector = (0, 0, 0, 1);
  clrWindowFrame: TColorVector = (0, 0, 0, 1);
  clrMenuText: TColorVector = (0, 0, 0, 1);
  clrWindowText: TColorVector = (0, 0, 0, 1);
  clrCaptionText: TColorVector = (0, 0, 0, 1);
  clrActiveBorder: TColorVector = (0, 0, 0, 1);
  clrInactiveBorder: TColorVector = (0, 0, 0, 1);
  clrAppWorkSpace: TColorVector = (0, 0, 0, 1);
  clrHighlight: TColorVector = (0, 0, 0, 1);
  clrHighlightText: TColorVector = (0, 0, 0, 1);
  clrBtnFace: TColorVector = (0, 0, 0, 1);
  clrBtnShadow: TColorVector = (0, 0, 0, 1);
  clrGrayText: TColorVector = (0, 0, 0, 1);
  clrBtnText: TColorVector = (0, 0, 0, 1);
  clrInactiveCaptionText: TColorVector = (0, 0, 0, 1);
  clrBtnHighlight: TColorVector = (0, 0, 0, 1);
  clr3DDkShadow: TColorVector = (0, 0, 0, 1);
  clr3DLight: TColorVector = (0, 0, 0, 1);
  clrInfoText: TColorVector = (0, 0, 0, 1);
  clrInfoBk: TColorVector = (0, 0, 0, 1);

  { colour constants (writable typed constants of the game, 0x8F58BC..0x8F598C) }
  clrTransparent: TColorVector = (0, 0, 0, 0);
  clrBlack: TColorVector = (0, 0, 0, 1);
  clrGray20: TColorVector = (0.2, 0.2, 0.2, 1);
  clrGray30: TColorVector = (0.3, 0.3, 0.3, 1);
  clrGray80: TColorVector = (0.8, 0.8, 0.8, 1);
  clrWhite: TColorVector = (1, 1, 1, 1);
  clrDimGray: TColorVector = (0.329412, 0.329412, 0.329412, 1);
  clrDarkSlateBlue: TColorVector = (0.419608, 0.137255, 0.556863, 1);
  clrOrange: TColorVector = (1, 0.5, 0, 1);
  clrGreen: TColorVector = (0, 0.5, 0, 1);
  clrRed: TColorVector = (1, 0, 0, 1);
  clrLime: TColorVector = (0, 1, 0, 1);
  clrYellow: TColorVector = (1, 1, 0, 1);
  clrBlue: TColorVector = (0, 0, 1, 1);

  { texture defaults (0x8F5AA4 / 0x8F5AA8 / 0x8F5AAC) }
  vDefaultTextureFormat: TOSWTextureFormat = tfRGBA;
  vDefaultTextureCompression: TOSWTextureCompression = tcNone;
  vDefaultFilteringQuality: TOSWTextureFilteringQuality = tfNone;
  Var_008F5AA4: TOSWTextureFormat absolute vDefaultTextureFormat;
  Var_008F5AA8: TOSWTextureCompression absolute vDefaultTextureCompression;
  Var_008F5AAC: Byte absolute vDefaultFilteringQuality;

{ registration of the texture image classes and editors }
procedure Sub_004E97E4(ClassOfImage: TOSWTextureImageClass; EditorClass: TOSWTextureImageEditorClass); { RegisterTextureImageEditor }
procedure Sub_004E9830(EditorClass: TOSWTextureImageEditorClass);                                      { UnRegisterTextureImageEditor }
procedure Sub_004E9868(ClassOfImage: TOSWTextureImageClass);                                           { RegisterGLTextureImageClass }
function Sub_004E9894(const AClassName: String): TOSWTextureImageClass;                                { FindGLTextureImageClass }
function Sub_004E993C(const Path: String): String;                                                     { IncludeTrailingBackslash }
function Sub_004F20C4(AColor: TColor; Alpha: Single = 1): TColorVector;                                { ConvertWinColor }
function ConvertWinColor(AColor: TColor; Alpha: Single = 1): TColorVector;
procedure RegisterGLTextureImageClass(ClassOfImage: TOSWTextureImageClass);
function FindGLTextureImageClass(const AClassName: String): TOSWTextureImageClass;

implementation

uses
  D7StrFloat, D7FloatStr,
  OSWOpenGL, OSWXOpenGL, OSWScene, OSWApplicationFileIO, OSWGraphicsFormats, DDS, OSWUtils, OSWCrossPlatform;

resourcestring
  { resourcestring 65231 of the game image (slot 0x8FCBE8) }
  glsFailedOpenFile = 'Could not open file: %s';

const
  { GL enumerations used by the texture code }
  GL_TEXTURE_2D_ = $0DE1;
  GL_TEXTURE_RECTANGLE_ = $84F5;
  GL_TEXTURE_CUBE_MAP_ = $8513;
  GL_TEXTURE0_ARB_ = $84C0;
  GL_MODELVIEW_ = $1700;
  GL_TEXTURE_ = $1702;

  { 0x8F5AB0 }
  cTextureMode: array[TOSWTextureMode] of Cardinal = ($2101, $2100, $0BE2, $1E01);
  { 0x8F5AC0 / 0x8F5ACC }
  cPolygonModeApply: array[TPolygonMode] of Cardinal = ($1B02, $1B01, $1B00);
  cPolygonModeNoLighting: array[TPolygonMode] of Cardinal = ($1B02, $1B01, $1B00);
  { 0x8F5AD8 (indexed from tfRGB) }
  cTextureFormatToOpenGL: array[tfRGB..tfRGBAFloat32] of Integer = (
    $8051, $8058, $8050, $8056, $803C, $8040, $8045, $804B, $1902, $81A5, $81A6, $8051, $881A, $8814);
  { 0x8F5B10 (indexed from tfRGB) }
  cCompressedTextureFormatToOpenGL: array[tfRGB..tfRGBAFloat32] of Integer = (
    $84ED, $84EE, $84ED, $84EE, $84E9, $84EA, $84EB, $84EC, $1902, $81A5, $81A6, $84ED, 0, 0);
  { 0x8F5B48..0x8F5BA0: S / T wrap modes (edge clamp, border clamp, plain clamp) }
  cTextureSWrapEdge: array[TOSWTextureWrap] of Cardinal = ($2901, $812F, $812F, $2901);
  cTextureTWrapEdge: array[TOSWTextureWrap] of Cardinal = ($2901, $812F, $2901, $812F);
  cTextureSWrapBorder: array[TOSWTextureWrap] of Cardinal = ($2901, $812D, $812D, $2901);
  cTextureTWrapBorder: array[TOSWTextureWrap] of Cardinal = ($2901, $812D, $2901, $812D);
  cTextureSWrapClamp: array[TOSWTextureWrap] of Cardinal = ($2901, $2900, $2900, $2901);
  cTextureTWrapClamp: array[TOSWTextureWrap] of Cardinal = ($2901, $2900, $2901, $2900);
  { 0x8F5BA8 / 0x8F5BB0 }
  cTextureMagFilter: array[TGLMagFilter] of Cardinal = ($2600, $2601);
  cTextureMinFilter: array[TGLMinFilter] of Cardinal = ($2600, $2601, $2700, $2701, $2702, $2703);
  { 0x8F5BC8 (indexed from tfIsotropic); element 0 is the last word of cTextureMinFilter in the image, which the
    native code reads when it indexes with tfNone }
  cFilteringQualityToAniso: array[0..5] of Integer = ($2703, 1, 2, 4, 8, 16);

  { 1/255 as stored at 0x4F212C (Extended) }
  cColorScale: Extended = 1 / 255;

var
  vGLTextureImageClasses: TList = nil;           { 0x902EBC }
  G00902EC0: TObject = nil;                      { 0x902EC0 (freed by the finalization only) }
  vTIEClass: TList = nil;                        { 0x902EC4 }
  vTIEEditor: TList = nil;                       { 0x902EC8 }

function StateCache(const rci: TRenderContextInfo): TOSWStateCache; inline;
begin
  Result := rci.GLStates;
end;

{ ---------------------------------------------------------------------------------------------- unit routines }

{ 0x4E97E4 }
procedure Sub_004E97E4(ClassOfImage: TOSWTextureImageClass; EditorClass: TOSWTextureImageEditorClass);
begin
  if vTIEClass = nil then
  begin
    vTIEClass := TList.Create;
    vTIEEditor := TList.Create;
  end;
  vTIEClass.Add(Pointer(ClassOfImage));
  vTIEEditor.Add(Pointer(EditorClass));
end;

{ 0x4E9830 }
procedure Sub_004E9830(EditorClass: TOSWTextureImageEditorClass);
var
  i: Integer;
begin
  if vTIEClass = nil then Exit;
  i := vTIEEditor.IndexOf(Pointer(EditorClass));
  if i < 0 then Exit;
  vTIEClass.Delete(i);
  vTIEEditor.Delete(i);
end;

{ 0x4E9868 }
procedure Sub_004E9868(ClassOfImage: TOSWTextureImageClass);
begin
  if vGLTextureImageClasses = nil then
    vGLTextureImageClasses := TList.Create;
  vGLTextureImageClasses.Add(Pointer(ClassOfImage));
end;

procedure RegisterGLTextureImageClass(ClassOfImage: TOSWTextureImageClass);
begin
  Sub_004E9868(ClassOfImage);
end;

{ 0x4E9894 }
function Sub_004E9894(const AClassName: String): TOSWTextureImageClass;
var
  i: Integer;
  tic: TOSWTextureImageClass;
  S: AnsiString;
begin
  Result := nil;
  if vGLTextureImageClasses <> nil then
    for i := 0 to vGLTextureImageClasses.Count - 1 do
    begin
      tic := TOSWTextureImageClass(vGLTextureImageClasses[i]);
      S := tic.ClassName;
      if S = AClassName then
      begin
        Result := tic;
        Break;
      end;
    end;
end;

function FindGLTextureImageClass(const AClassName: String): TOSWTextureImageClass;
begin
  Result := Sub_004E9894(AClassName);
end;

{ 0x4E993C: the game tests the character before the last one }
function Sub_004E993C(const Path: String): String;
begin
  if IsDelimiter('\', Path, Length(Path) - 1) then
    Result := Path + '\'
  else
    Result := Path;
end;

{ 0x4F20C4 }
function Sub_004F20C4(AColor: TColor; Alpha: Single): TColorVector;
var
  winColor: LongInt;
begin
  winColor := Sub_00891314(AColor);
  Result[0] := (winColor and $FF) * cColorScale;
  Result[1] := ((winColor shr 8) and $FF) * cColorScale;
  Result[2] := ((winColor shr 16) and $FF) * cColorScale;
  Result[3] := Alpha;
end;

function ConvertWinColor(AColor: TColor; Alpha: Single): TColorVector;
begin
  Result := Sub_004F20C4(AColor, Alpha);
end;

{ ---------------------------------------------------------------------------------------------- TOSWColor }

{ 0x4E9988 }
constructor TOSWColor.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  Sub_004E9A58(clrBlack);
end;

{ 0x4E99CC: calls the virtual Create, then Initialize }
constructor TOSWColor.Create(AOwner: TPersistent; const AColor: TColorVector; AChange: TNotifyEvent);
begin
  Create(AOwner);
  Sub_004E9A58(AColor);
  OnNotifyChange := AChange;
end;

constructor TOSWColor.CreateInitialized(AOwner: TPersistent; const AColor: TColorVector; AChange: TNotifyEvent);
begin
  Create(AOwner, AColor, AChange);
end;

{ 0x4E9A24 }
destructor TOSWColor.Destroy;
begin
  if FPDefaultColor <> nil then
    FreeMem(FPDefaultColor);
  inherited Destroy;
end;

{ 0x4E9A58 }
procedure TOSWColor.Sub_004E9A58(const AColor: TVector);
begin
  Sub_004A229C(FColor, AColor);
  if vUseDefaultSets then
  begin
    GetMem(FPDefaultColor, SizeOf(TColorVector));
    Sub_004A229C(FPDefaultColor^, AColor);
  end;
end;

procedure TOSWColor.Initialize(const AColor: TVector);
begin
  Sub_004E9A58(AColor);
end;

{ 0x4E9A90 }
procedure TOSWColor.Sub_004E9A90(const AColor: TVector);
begin
  Sub_004A229C(FColor, AColor);
end;

procedure TOSWColor.SetColor(const AColor: TVector);
begin
  Sub_004E9A90(AColor);
end;

{ 0x4E9A9C }
procedure TOSWColor.dep_004E9A9C(Index: Integer; Value: Single);
begin
  if FColor[Index] <> Value then
    FColor[Index] := Value;
end;

{ 0x4E9AB8 }
procedure TOSWColor.Assign(Source: TPersistent);
begin
  if (Source <> nil) and (Source is TOSWColor) then
    FColor := TOSWColor(Source).FColor
  else
    inherited Assign(Source);
end;

{ 0x4E9AF0 }
procedure TOSWColor.Sub_004E9AF0(Writer: TWriter);
begin
  Writer.WriteInteger(0);
  Writer.Write(FColor, SizeOf(FColor));
end;

{ 0x4E9B14 }
procedure TOSWColor.Sub_004E9B14(Reader: TReader);
begin
  Reader.ReadInteger;
  Reader.Read(FColor, SizeOf(FColor));
end;

{ 0x4E9B34 }
procedure TOSWColor.DefineProperties(Filer: TFiler);
begin
  inherited DefineProperties(Filer);
  Filer.DefineBinaryProperty('Color', ReadData, WriteData,
    not (Assigned(FPDefaultColor) and Sub_004A3830(FColor, FPDefaultColor^)));
end;

{ 0x4E9B8C }
procedure TOSWColor.ReadData(Stream: TStream);
begin
  Stream.Read(FColor, SizeOf(FColor));
end;

{ 0x4E9BA0 }
procedure TOSWColor.WriteData(Stream: TStream);
begin
  Stream.Write(FColor, SizeOf(FColor));
end;

{ 0x4E9BB4 }
procedure TOSWColor.Sub_008907BC(Sender: TObject);
begin
  if Owner <> nil then
  begin
    if Owner is TOSWBaseSceneObject then
      TOSWBaseSceneObject(Owner).Sub_004CB85C;
    inherited Sub_008907BC(Sender);
  end;
end;

{ 0x4E9BEC }
function TOSWColor.Sub_004E9BEC: PSingle;
begin
  Result := @FColor;
end;

function TOSWColor.AsAddress: PSingle;
begin
  Result := @FColor;
end;

{ 0x4E9BF0 }
procedure TOSWColor.Sub_004E9BF0(R, G, B, A: Single);
begin
  FColor[0] := R;
  FColor[1] := G;
  FColor[2] := B;
  FColor[3] := A;
end;

{ 0x4E9C10 }
function TOSWColor.dep_004E9C10: String;
begin
  Result := '(' + D7FormatG(FColor[0]) + '; ' + D7FormatG(FColor[1]) + '; ' + D7FormatG(FColor[2]) + '; ' +
    D7FormatG(FColor[3]) + ')';
end;

{ ---------------------------------------------------------------------------------------------- TOSWFaceProperties }

{ 0x4E9CA4 }
constructor TOSWFaceProperties.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FAmbient := TOSWColor.Create(Self, clrGray20, nil);
  FDiffuse := TOSWColor.Create(Self, clrGray80, nil);
  FEmission := TOSWColor.Create(Self);
  FSpecular := TOSWColor.Create(Self);
  FShininess := 1;
end;

{ 0x4E9D34 }
destructor TOSWFaceProperties.Destroy;
begin
  FAmbient.Free;
  FDiffuse.Free;
  FEmission.Free;
  FSpecular.Free;
  inherited Destroy;
end;

{ 0x4E9D7C }
procedure TOSWFaceProperties.Sub_004E9D7C(var rci: TRenderContextInfo; aFace: Cardinal);
begin
  StateCache(rci).Sub_0088F3E8(aFace, FEmission.FColor, FAmbient.FColor, FDiffuse.FColor, FSpecular.FColor,
    FShininess);
  StateCache(rci).Sub_0088F35C(aFace, cPolygonModeApply[FPolygonMode]);
end;

{ 0x4E9DCC }
procedure TOSWFaceProperties.Sub_004E9DCC(var rci: TRenderContextInfo; aFace: Cardinal);
begin
  glColor4fv(@FDiffuse.FColor);
  StateCache(rci).Sub_0088F35C(aFace, cPolygonModeNoLighting[FPolygonMode]);
end;

{ 0x4E9DFC }
procedure TOSWFaceProperties.Assign(Source: TPersistent);
begin
  if Source = nil then Exit;
  if not (Source is TOSWFaceProperties) then Exit;
  with TOSWFaceProperties(Source) do
  begin
    Self.FAmbient.FColor := FAmbient.FColor;
    Self.FDiffuse.FColor := FDiffuse.FColor;
    Self.FSpecular.FColor := FSpecular.FColor;
    Self.FShininess := FShininess;
    Self.FPolygonMode := FPolygonMode;
    Self.FEmission.FColor := FEmission.FColor;
  end;
end;

{ 0x4E9E70 }
function TOSWFaceProperties.Sub_004E9E70(Node: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  C: Integer;
  V: TVector;
begin
  Result := False;
  if Node <> nil then
  begin
    if Node.Sub_0089667C(V, 'Ambient', 4) then FAmbient.Sub_004E9A90(V);
    if Node.Sub_0089667C(V, 'Diffuse', 4) then FDiffuse.Sub_004E9A90(V);
    if Node.Sub_0089667C(V, 'Emission', 4) then FEmission.Sub_004E9A90(V);
    if Node.Sub_0089667C(V, 'Specular', 4) then FSpecular.Sub_004E9A90(V);
    if Node.Sub_00895E58(C, 'Shininess') then dep_004EA064(C);
    S := '';
    Node.Sub_00895F6C(S, 'PolygonMode');
    dep_004EA058(TPolygonMode(Sub_00895358(cOSWPolygonModeNames, S, Ord(FPolygonMode))));
    Result := True;
  end;
end;

{ 0x4EA008 }
procedure TOSWFaceProperties.dep_004EA008(Value: TOSWColor);
begin
  FAmbient.FColor := Value.FColor;
end;

{ 0x4EA01C }
procedure TOSWFaceProperties.dep_004EA01C(Value: TOSWColor);
begin
  FDiffuse.FColor := Value.FColor;
end;

{ 0x4EA030 }
procedure TOSWFaceProperties.dep_004EA030(Value: TOSWColor);
begin
  FEmission.FColor := Value.FColor;
end;

{ 0x4EA044 }
procedure TOSWFaceProperties.dep_004EA044(Value: TOSWColor);
begin
  FSpecular.FColor := Value.FColor;
end;

{ 0x4EA058 }
procedure TOSWFaceProperties.dep_004EA058(Value: TPolygonMode);
begin
  if FPolygonMode <> Value then
    FPolygonMode := Value;
end;

{ 0x4EA064 }
procedure TOSWFaceProperties.dep_004EA064(Value: TShininess);
begin
  if FShininess <> Value then
    if Value = 0 then
      FShininess := 1
    else
      FShininess := Value;
end;

{ ---------------------------------------------------------------------------------------------- TOSWTextureImage }

{ 0x4EA078 }
constructor TOSWTextureImage.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FOwnerTexture := AOwner as TOSWTexture;
end;

{ 0x4EA0D0 }
destructor TOSWTextureImage.Destroy;
begin
  inherited Destroy;
end;

{ 0x4EA0C4 }
function TOSWTextureImage.GetResourceName: AnsiString;
begin
  Result := '';
end;

{ 0x4EA0F8 }
class function TOSWTextureImage.FriendlyDescription: String;
begin
  Result := FriendlyName;
end;

{ 0x4EA108 }
class function TOSWTextureImage.NativeTextureTarget: Cardinal;
begin
  Result := GL_TEXTURE_2D_;
end;

{ 0x4EA110 }
procedure TOSWTextureImage.Invalidate;
begin
  ReleaseBitmap32;
  Include(FOwnerTexture.FChanges, tcImage);
end;

{ 0x4EA124 }
procedure TOSWTextureImage.ReleaseBitmap32;
begin
end;

{ 0x4EA128 }
function TOSWTextureImage.GetNativeImage(target: Cardinal): TObject;
begin
  Result := nil;
end;

{ 0x4EA12C }
procedure TOSWTextureImage.Sub_008907BC(Sender: TObject);
begin
  Include(FOwnerTexture.FChanges, tcImage);
  FOwnerTexture.Sub_008907BC(Self);
end;

{ 0x4EA144 }
procedure TOSWTextureImage.LoadFromFile(const FileName: String);
var
  buf: String;
begin
  if Assigned(FOnTextureNeeded) then
  begin
    buf := FileName;
    FOnTextureNeeded(Self, buf);
  end;
end;

{ ---------------------------------------------------------------------------------------------- TOSWRefTextureImage }

{ 0x4EA1E8 }
constructor TOSWRefTextureImage.Create(AOwner: TPersistent);
begin
  FRefImage := nil;
  inherited Create(AOwner);
end;

{ 0x4EA224 }
destructor TOSWRefTextureImage.Destroy;
begin
  FRefImage := nil;
  inherited Destroy;
end;

{ 0x4EA250 }
procedure TOSWRefTextureImage.Sub_008907BC(Sender: TObject);
begin
end;

{ 0x4EA19C }
function TOSWRefTextureImage.GetResourceName: AnsiString;
begin
  if FRefImage <> nil then
    Result := FRefImage.GetResourceName
  else
    Result := '';
end;

{ 0x4EA1C0 }
function TOSWRefTextureImage.GetHeight: Integer;
begin
  if FRefImage <> nil then
    Result := FRefImage.GetHeight
  else
    Result := 0;
end;

{ 0x4EA1D4 }
function TOSWRefTextureImage.GetWidth: Integer;
begin
  if FRefImage <> nil then
    Result := FRefImage.GetWidth
  else
    Result := 0;
end;

{ 0x4EA254 }
procedure TOSWRefTextureImage.SaveToFile(const FileName: String);
begin
  if FRefImage = nil then Exit;
  FRefImage.SaveToFile(FileName);
end;

{ 0x4EA268 }
procedure TOSWRefTextureImage.LoadFromFile(const FileName: String);
begin
  if FRefImage = nil then Exit;
  FRefImage.LoadFromFile(FileName);
end;

{ 0x4EA27C }
class function TOSWRefTextureImage.FriendlyName: String;
begin
  Result := 'Reference to Image';
end;

{ 0x4EA2AC }
class function TOSWRefTextureImage.FriendlyDescription: String;
begin
  Result := 'Just reference to Image data';
end;

{ 0x4EA2E8 }
class function TOSWRefTextureImage.NativeTextureTarget: Cardinal;
begin
  Result := GL_TEXTURE_2D_;
end;

{ 0x4EA2F0 }
procedure TOSWRefTextureImage.Invalidate;
begin
end;

{ 0x4EA2F4 }
function TOSWRefTextureImage.GetBitmap32(target: Cardinal): TOSWBitmap32;
begin
  if FRefImage <> nil then
    Result := FRefImage.GetBitmap32(target)
  else
    Result := nil;
end;

{ 0x4EA308 }
procedure TOSWRefTextureImage.ReleaseBitmap32;
begin
end;

{ 0x4EA30C }
function TOSWRefTextureImage.GetNativeImage(target: Cardinal): TObject;
begin
  if FRefImage <> nil then
    Result := FRefImage.GetNativeImage(target)
  else
    Result := inherited GetNativeImage(target);
end;

{ ---------------------------------------------------------------------------------------------- TOSWBlankImage }

{ 0x4EA324 }
constructor TOSWBlankImage.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FWidth := 256;
  FHeight := 256;
end;

{ 0x4EA368 }
destructor TOSWBlankImage.Destroy;
begin
  ReleaseBitmap32;
  inherited Destroy;
end;

{ 0x4EA394 }
procedure TOSWBlankImage.Assign(Source: TPersistent);
begin
  if Source <> nil then
  begin
    if Source is TOSWBlankImage then
    begin
      FWidth := TOSWBlankImage(Source).FWidth;
      FHeight := TOSWBlankImage(Source).FHeight;
      Invalidate;
    end
    else
      inherited Assign(Source);
  end
  else
    inherited Assign(Source);
end;

{ 0x4EA3E0 }
procedure TOSWBlankImage.SetWidth(Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    if FWidth < 1 then FWidth := 1;
    Invalidate;
  end;
end;

{ 0x4EA3FC }
function TOSWBlankImage.GetWidth: Integer;
begin
  Result := FWidth;
end;

{ 0x4EA400 }
procedure TOSWBlankImage.SetHeight(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    if FHeight < 1 then FHeight := 1;
    Invalidate;
  end;
end;

{ 0x4EA41C }
function TOSWBlankImage.GetHeight: Integer;
begin
  Result := FHeight;
end;

{ 0x4EA420 }
function TOSWBlankImage.GetBitmap32(target: Cardinal): TOSWBitmap32;
begin
  if not Assigned(FBitmap) then
  begin
    FBitmap := TOSWBitmap32.Create;
    FBitmap.Sub_004C26F8(FWidth);
    FBitmap.Sub_004C272C(FHeight);
  end;
  Result := FBitmap;
end;

{ 0x4EA458 }
procedure TOSWBlankImage.ReleaseBitmap32;
begin
  if Assigned(FBitmap) then
  begin
    FBitmap.Free;
    FBitmap := nil;
  end;
end;

{ 0x4EA470 }
procedure TOSWBlankImage.SaveToFile(const FileName: String);
begin
  Sub_0089A704(FileName, '[BlankImage]'#13#10'Width=' + IntToStr(GetWidth) + #13#10'Height=' + IntToStr(GetHeight));
end;

{ 0x4EA530 }
procedure TOSWBlankImage.LoadFromFile(const FileName: String);
var
  sl: TStringList;
  buf: String;
  fs: TStream;
begin
  buf := FileName;
  if Assigned(FOnTextureNeeded) then
    FOnTextureNeeded(Self, buf);
  if Sub_004C3618(buf) then
  begin
    sl := TStringList.Create;
    fs := Sub_004C32FC(buf, $40, False);
    try
      sl.LoadFromStream(fs);
      FWidth := D7StrToInt(sl.Values['Width']);
      FHeight := D7StrToInt(sl.Values['Height']);
    finally
      fs.Free;
      sl.Free;
    end;
  end;
end;

{ 0x4EA660 }
class function TOSWBlankImage.FriendlyName: String;
begin
  Result := 'Blank Image';
end;

{ 0x4EA688 }
class function TOSWBlankImage.FriendlyDescription: String;
begin
  Result := 'Blank Image (Width x Height)';
end;

{ ---------------------------------------------------------------------------------------------- TOSWPictureImage }

{ 0x4EA6C4 }
constructor TOSWPictureImage.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
end;

{ 0x4EA6FC }
destructor TOSWPictureImage.Destroy;
begin
  ReleaseBitmap32;
  FPicture.Free;
  inherited Destroy;
end;

{ 0x4EA730 }
procedure TOSWPictureImage.Assign(Source: TPersistent);
var
  bmp: TGraphic;
begin
  if Source <> nil then
  begin
    if Source is TOSWPersistentImage then
      Picture.Assign(TOSWPersistentImage(Source).Picture)
    else if Source is TGraphic then
      Picture.Assign(Source)
    else if Source is TPicture then
      Picture.Assign(Source)
    else if Source is TOSWBitmap32 then
    begin
      bmp := TOSWBitmap32(Source).Sub_004C25FC;
      Picture.Graphic := bmp;
      bmp.Free;
    end
    else
      inherited Assign(Source);
  end
  else
    inherited Assign(Source);
end;

{ 0x4EA7F8 }
function TOSWPictureImage.GetHeight: Integer;
begin
  Result := Picture.Height;
end;

{ 0x4EA80C }
function TOSWPictureImage.GetWidth: Integer;
begin
  Result := Picture.Width;
end;

{ 0x4EA820 }
function TOSWPictureImage.GetBitmap32(target: Cardinal): TOSWBitmap32;
begin
  if not Assigned(FBitmap) then
  begin
    FBitmap := TOSWBitmap32.Create;
    { OnChange is switched off: some graphics trigger it while drawn }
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

{ 0x4EA8D4 }
procedure TOSWPictureImage.ReleaseBitmap32;
begin
  if Assigned(FBitmap) then
  begin
    FBitmap.Free;
    FBitmap := nil;
  end;
end;

{ 0x4EA8EC }
procedure TOSWPictureImage.PictureChanged(Sender: TObject);
begin
  Invalidate;
end;

{ 0x4EA8F4 }
function TOSWPictureImage.GetPicture: TPicture;
begin
  if FPicture = nil then
  begin
    FPicture := TPicture.Create;
    FPicture.OnChange := PictureChanged;
  end;
  Result := FPicture;
end;

{ 0x4EA920 }
procedure TOSWPictureImage.SetPicture(const aPicture: TPicture);
begin
  Picture.Assign(aPicture);
end;

{ ---------------------------------------------------------------------------------------------- TOSWPersistentImage }

{ 0x4EA938 }
constructor TOSWPersistentImage.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
end;

{ 0x4EA970 }
destructor TOSWPersistentImage.Destroy;
begin
  inherited Destroy;
end;

{ 0x4EA998 }
procedure TOSWPersistentImage.SaveToFile(const FileName: String);
begin
  Picture.SaveToFile(FileName);
end;

{ 0x4EA9B0 }
procedure TOSWPersistentImage.LoadFromFile(const FileName: String);
var
  buf: String;
begin
  buf := FileName;
  if Assigned(FOnTextureNeeded) then
    FOnTextureNeeded(Self, buf);
  if Sub_004C3618(buf) then
    TOSWGraphicFormats.Sub_004E659C(buf, Picture, 0)
  else
  begin
    Picture.Graphic := nil;
    raise ETexture.CreateFmt(glsFailedOpenFile, [FileName]);
  end;
end;

{ 0x4EAA7C }
class function TOSWPersistentImage.FriendlyName: String;
begin
  Result := 'Persistent Image';
end;

{ 0x4EAAAC }
class function TOSWPersistentImage.FriendlyDescription: String;
begin
  Result := 'Image data is stored in its original format with other form resources,'
    + 'ie. in the DFM at design-time, and embedded in the EXE at run-time.';
end;

{ ---------------------------------------------------------------------------------------------- TOSWPicFileImage }

{ 0x4EAB54 }
constructor TOSWPicFileImage.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
end;

{ 0x4EAB8C }
destructor TOSWPicFileImage.Destroy;
begin
  inherited Destroy;
end;

{ 0x4EABB4 }
procedure TOSWPicFileImage.Assign(Source: TPersistent);
begin
  if Source is TOSWPicFileImage then
    FPictureFileName := TOSWPicFileImage(Source).FPictureFileName
  else
    inherited Assign(Source);
end;

{ 0x4EABE8 }
function TOSWPicFileImage.GetResourceName: AnsiString;
begin
  Result := FPictureFileName;
end;

{ 0x4EABFC }
procedure TOSWPicFileImage.SetPictureFileName(const val: String);
begin
  if val <> FPictureFileName then
  begin
    FPictureFileName := val;
    FAlreadyWarnedAboutMissingFile := False;
    Invalidate;
  end;
end;

{ 0x4EAC28 }
procedure TOSWPicFileImage.Invalidate;
begin
  Picture.OnChange := nil;
  try
    Picture.Assign(nil);
    FBitmap := nil;
  finally
    Picture.OnChange := PictureChanged;
  end;
  inherited Invalidate;
end;

{ 0x4EAC9C }
function TOSWPicFileImage.GetBitmap32(target: Cardinal): TOSWBitmap32;
var
  buf: String;
begin
  if (GetWidth <= 0) and (FPictureFileName <> '') then
  begin
    Picture.OnChange := nil;
    try
      buf := FPictureFileName;
      if Assigned(FOnTextureNeeded) then
        FOnTextureNeeded(Self, buf);
      if Sub_004C3618(buf) then
        TOSWGraphicFormats.Sub_004E659C(buf, Picture, 0)
      else
      begin
        Picture.Graphic := nil;
        if not FAlreadyWarnedAboutMissingFile then
          FAlreadyWarnedAboutMissingFile := True;
      end;
      Result := inherited GetBitmap32(target);
      Picture.Graphic := nil;
    finally
      Picture.OnChange := PictureChanged;
    end;
  end
  else
    Result := inherited GetBitmap32(target);
end;

{ 0x4EADE0 }
procedure TOSWPicFileImage.SaveToFile(const FileName: String);
begin
  Sub_0089A704(FileName, PictureFileName);
end;

{ 0x4EADEC }
procedure TOSWPicFileImage.LoadFromFile(const FileName: String);
begin
  inherited LoadFromFile(FileName);
  SetPictureFileName(FileName);
end;

{ 0x4EAE30 }
class function TOSWPicFileImage.FriendlyName: String;
begin
  Result := 'PicFile Image';
end;

{ 0x4EAE5C }
class function TOSWPicFileImage.FriendlyDescription: String;
begin
  Result := 'Image data is retrieved from a file.';
end;

{ ---------------------------------------------------------------------------------------------- TOSWDDSImage }

{ 0x4EAEA0 }
constructor TOSWDDSImage.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FDDSFileName := '';
  FIgnoreDDSDetailLevel := False;
  FAlreadyWarnedAboutMissingFile := False;
  FDDSImage := TDDSImage32.Create(Self);
  FBitmap := nil;
end;

{ 0x4EAEFC }
destructor TOSWDDSImage.Destroy;
begin
  FDDSImage.Free;
  FBitmap.Free;
  inherited Destroy;
end;

{ 0x4EAF34 }
function TOSWDDSImage.GetResourceName: AnsiString;
begin
  Result := FDDSFileName;
end;

{ 0x4EAF48 }
function TOSWDDSImage.GetHeight: Integer;
begin
  Result := TDDSImage32(FDDSImage).Height;
end;

{ 0x4EAF54 }
function TOSWDDSImage.GetWidth: Integer;
begin
  Result := TDDSImage32(FDDSImage).Width;
end;

{ 0x4EAF60 }
procedure TOSWDDSImage.SetDDSFileName(const Value: String);
begin
  if Value <> FDDSFileName then
  begin
    FDDSFileName := Value;
    FAlreadyWarnedAboutMissingFile := False;
    Invalidate;
  end;
end;

{ 0x4EAF8C }
procedure TOSWDDSImage.Assign(Source: TPersistent);
begin
  if Source is TOSWDDSImage then
  begin
    SetDDSFileName(TOSWDDSImage(Source).FDDSFileName);
    Exit;
  end;
  inherited Assign(Source);
end;

{ 0x4EAFBC }
procedure TOSWDDSImage.SaveToFile(const FileName: String);
begin
  Sub_0089A704(FileName, FDDSFileName);
end;

{ 0x4EAFC8 }
procedure TOSWDDSImage.LoadFromFile(const FileName: String);
begin
  inherited LoadFromFile(FileName);
  SetDDSFileName(FileName);
end;

{ 0x4EAFE4 }
class function TOSWDDSImage.FriendlyName: String;
begin
  Result := 'DDS Image';
end;

{ 0x4EB00C }
class function TOSWDDSImage.FriendlyDescription: String;
begin
  Result := 'Image data is retrieved from a file.';
end;

{ 0x4EB050 }
procedure TOSWDDSImage.ReleaseBitmap32;
begin
  TDDSImage32(FDDSImage).Sub_0088E770;
end;

{ 0x4EB05C }
procedure TOSWDDSImage.Invalidate;
begin
  TDDSImage32(FDDSImage).Sub_0088E770;
  inherited Invalidate;
end;

{ 0x4EB070 }
function TOSWDDSImage.GetNativeImage(target: Cardinal): TObject;
begin
  if (TDDSImage32(FDDSImage).Data = nil) and (FDDSFileName <> '') then
  begin
    if Sub_004C3618(FDDSFileName) then
      TDDSImage32(FDDSImage).Sub_0088E78C(FDDSFileName, FIgnoreDDSDetailLevel)
    else if not FAlreadyWarnedAboutMissingFile then
      FAlreadyWarnedAboutMissingFile := True;
  end;
  Result := FDDSImage;
end;

{ 0x4EB0B0 }
function TOSWDDSImage.GetBitmap32(target: Cardinal): TOSWBitmap32;
var
  dds: TDDSImage32;
begin
  if (FBitmap = nil) and (TDDSImage32(GetNativeImage(NativeTextureTarget)).Data <> nil) then
  begin
    FBitmap := TOSWBitmap32.Create;
    dds := TDDSImage32(FDDSImage);
    FBitmap.Sub_004C26F8(dds.Width);
    FBitmap.Sub_004C272C(dds.Height);
    case dds.Format of
      $83F1: Sub_0088DA14(dds.Data, FBitmap.Data, dds.Width, dds.Height);
      $83F2: Sub_0088DCC8(dds.Data, FBitmap.Data, dds.Width, dds.Height);
      $83F3: Sub_0088DF98(dds.Data, FBitmap.Data, dds.Width, dds.Height);
    end;
    Sub_004C21F4(FBitmap.Data, FBitmap.Data, FBitmap.Width * FBitmap.Height);
  end;
  Result := FBitmap;
end;

{ ---------------------------------------------------------------------------------------------- TOSWCubeMapImage }

{ 0x4EB19C }
constructor TOSWCubeMapImage.Create(AOwner: TPersistent);
var
  i: TOSWCubeMapTarget;
begin
  inherited Create(AOwner);
  for i := cmtPX to cmtNZ do
  begin
    FPicture[i] := TPicture.Create;
    FPicture[i].OnChange := PictureChanged;
    FFileNames[i] := '';
  end;
end;

{ 0x4EB214 }
destructor TOSWCubeMapImage.Destroy;
var
  i: TOSWCubeMapTarget;
begin
  ReleaseBitmap32;
  for i := cmtPX to cmtNZ do
    FPicture[i].Free;
  inherited Destroy;
end;

{ 0x4EB25C }
procedure TOSWCubeMapImage.Assign(Source: TPersistent);
var
  i: TOSWCubeMapTarget;
begin
  if Assigned(Source) then
  begin
    if Source is TOSWCubeMapImage then
    begin
      for i := cmtPX to cmtNZ do
      begin
        FPicture[i].Assign(TOSWCubeMapImage(Source).FPicture[i]);
        FFileNames[i] := TOSWCubeMapImage(Source).FFileNames[i];
      end;
      Invalidate;
    end
    else
      inherited Assign(Source);
  end
  else
    inherited Assign(Source);
end;

{ 0x4EB2C4 }
function TOSWCubeMapImage.GetWidth: Integer;
begin
  Result := FPicture[cmtPX].Width;
end;

{ 0x4EB2D0 }
function TOSWCubeMapImage.GetHeight: Integer;
begin
  Result := FPicture[cmtPX].Height;
end;

{ 0x4EB2DC }
function TOSWCubeMapImage.GetBitmap32(target: Cardinal): TOSWBitmap32;
var
  i: TOSWCubeMapTarget;
begin
  i := cmtPX;
  case target of
    $8515: i := cmtPX;
    $8516: i := cmtNX;
    $8517: i := cmtPY;
    $8518: i := cmtNY;
    $8519: i := cmtPZ;
    $851A: i := cmtNZ;
  end;
  if Assigned(FBitmap) then
    FBitmap.Free;
  FBitmap := TOSWBitmap32.Create;
  FPicture[i].OnChange := nil;
  try
    FBitmap.VerticalReverseOnAssignFromBitmap := True;
    FBitmap.Assign(FPicture[i].Graphic);
  finally
    FPicture[i].OnChange := PictureChanged;
  end;
  Result := FBitmap;
end;

{ 0x4EB3CC }
procedure TOSWCubeMapImage.ReleaseBitmap32;
begin
  if Assigned(FBitmap) then
  begin
    FBitmap.Free;
    FBitmap := nil;
  end;
end;

{ 0x4EB3E4 }
procedure TOSWCubeMapImage.SaveToFile(const FileName: String);
var
  fs: TStream;
  bmp: TBitmap;
  version: Word;
  i: TOSWCubeMapTarget;
begin
  fs := Sub_004C32FC(FileName, $FFFF, False);
  bmp := TBitmap.Create;
  try
    version := $0100;
    fs.Write(version, 2);
    for i := cmtPX to cmtNZ do
    begin
      bmp.Assign(FPicture[i].Graphic);
      bmp.SaveToStream(fs);
    end;
  finally
    bmp.Free;
    fs.Free;
  end;
end;

{ 0x4EB488 }
procedure TOSWCubeMapImage.LoadFromFile(const FileName: String);
var
  fs: TStream;
  bmp: TBitmap;
  version: Word;
  i: TOSWCubeMapTarget;
begin
  fs := Sub_004C32FC(FileName, $20, False);
  bmp := TBitmap.Create;
  try
    fs.Read(version, 2);
    for i := cmtPX to cmtNZ do
    begin
      bmp.LoadFromStream(fs);
      FPicture[i].Graphic := bmp;
    end;
  finally
    bmp.Free;
    fs.Free;
  end;
end;

{ 0x4EB524 }
class function TOSWCubeMapImage.FriendlyName: String;
begin
  Result := 'CubeMap Image';
end;

{ 0x4EB550 }
class function TOSWCubeMapImage.NativeTextureTarget: Cardinal;
begin
  Result := GL_TEXTURE_CUBE_MAP_;
end;

{ 0x4EB558 }
procedure TOSWCubeMapImage.PictureChanged(Sender: TObject);
begin
  Invalidate;
end;

{ 0x4EB560 }
procedure TOSWCubeMapImage.SetPicture(index: TOSWCubeMapTarget; const val: TPicture);
begin
  FPicture[index].Assign(val);
end;

{ 0x4EB578 }
function TOSWCubeMapImage.GetPicture(index: TOSWCubeMapTarget): TPicture;
begin
  Result := FPicture[index];
end;

{ ---------------------------------------------------------------------------------------------- TOSWShader }

{ 0x4EB580: the fields are set before the inherited constructor runs }
constructor TOSWShader.Create(AOwner: TComponent);
begin
  FLibMatUsers := TList.Create;
  FVirtualHandle := TOSWVirtualHandle.Create;
  FShaderStyle := ssLowLevel;
  FEnabled := True;
  inherited Create(AOwner);
end;

{ 0x4EB5E4 }
destructor TOSWShader.Destroy;
var
  i: Integer;
  list: TList;
begin
  FVirtualHandle.Sub_004C0710;
  Sub_004EB6C8;
  inherited Destroy;
  list := FLibMatUsers;
  FLibMatUsers := nil;
  for i := list.Count - 1 downto 0 do
    TOSWLibMaterial(list[i]).dep_004F08C4(nil);
  list.Free;
  FVirtualHandle.Free;
end;

{ 0x4EB654 }
procedure TOSWShader.Sub_00890854(Sender: TObject);
var
  i: Integer;
begin
  if FUpdateCount = 0 then
  begin
    for i := FLibMatUsers.Count - 1 downto 0 do
      TOSWLibMaterial(FLibMatUsers[i]).Sub_004F054C;
    Sub_004EB6C8;
  end;
end;

{ 0x4EB68C }
procedure TOSWShader.DoInitialize;
begin
end;

{ 0x4EB690 }
procedure TOSWShader.DoFinalize;
begin
end;

{ 0x4EB694 }
procedure TOSWShader.Sub_004EB694;
begin
  if FVirtualHandle.Handle = 0 then
  begin
    FVirtualHandle.OnAllocate := OnVirtualHandleAllocate;
    FVirtualHandle.OnDestroy := OnVirtualHandleDestroy;
    FVirtualHandle.Sub_004C06C0;
    DoInitialize;
    FShaderInitialized := True;
  end;
end;

{ 0x4EB6C8 }
procedure TOSWShader.Sub_004EB6C8;
var
  activateContext: Boolean;
begin
  if (FVirtualHandle.Handle <> 0) and FShaderInitialized then
  begin
    activateContext := not FVirtualHandle.RenderingContext.Sub_004C00DC;
    if activateContext then
      FVirtualHandle.RenderingContext.Sub_004C0464;
    try
      FShaderInitialized := False;
      DoFinalize;
    finally
      if activateContext then
        FVirtualHandle.RenderingContext.Sub_004C04C8;
    end;
    FVirtualHandle.Sub_004C0710;
  end;
end;

{ 0x4EB760 }
procedure TOSWShader.Sub_004EB760(var rci: TRenderContextInfo; Sender: TObject);
begin
  if FEnabled then
  begin
    if FVirtualHandle.Handle = 0 then
      Sub_004EB694;
    DoApply(rci, Sender);
    FShaderActive := True;
  end;
end;

procedure TOSWShader.Apply(var rci: TRenderContextInfo; Sender: TObject);
begin
  Sub_004EB760(rci, Sender);
end;

{ 0x4EB794 }
function TOSWShader.Sub_004EB794(var rci: TRenderContextInfo): Boolean;
begin
  if FEnabled then
  begin
    Result := DoUnApply(rci);
    if not Result then
      FShaderActive := False;
  end
  else
  begin
    FShaderActive := False;
    Result := False;
  end;
end;

function TOSWShader.UnApply(var rci: TRenderContextInfo): Boolean;
begin
  Result := Sub_004EB794(rci);
end;

{ 0x4EB7B8 }
function TOSWShader.IsEqual(Shader: TOSWShader): Boolean;
begin
  Result := (Shader = Self);
end;

{ 0x4EB7C0 }
procedure TOSWShader.SetGLState(State: TOSWState);
begin
  glEnable(cOSWStateToGLEnum[State]);
end;

{ 0x4EB7D4 }
procedure TOSWShader.UnSetGLState(State: TOSWState);
begin
  glDisable(cOSWStateToGLEnum[State]);
end;

{ 0x4EB7E8 }
procedure TOSWShader.MappingModeChanged(Mode: Integer);
begin
end;

{ 0x4EB7EC }
procedure TOSWShader.OnVirtualHandleDestroy(Sender: TOSWVirtualHandle; var Handle: Integer);
begin
  Sub_004EB6C8;
  Handle := 0;
end;

{ 0x4EB7FC }
procedure TOSWShader.OnVirtualHandleAllocate(Sender: TOSWVirtualHandle; var Handle: Integer);
begin
  Handle := 1;
end;

{ 0x4EB804 }
procedure TOSWShader.dep_004EB804(Value: Boolean);
begin
  if Value <> FEnabled then
    FEnabled := Value;
end;

{ 0x4EB810 }
procedure TOSWShader.Sub_004EB810(LibMat: TOSWLibMaterial);
begin
  if FLibMatUsers.IndexOf(LibMat) < 0 then
    FLibMatUsers.Add(LibMat);
end;

{ 0x4EB834 }
procedure TOSWShader.Sub_004EB834(LibMat: TOSWLibMaterial);
begin
  if FLibMatUsers <> nil then
    FLibMatUsers.Remove(LibMat);
end;

{ ---------------------------------------------------------------------------------------------- TOSWMipmapControl }

{ 0x4EB844 }
procedure TOSWMipmapControl.SetBaseLevel(Value: Integer);
begin
  if Value <> FBaseLevel then
  begin
    FBaseLevel := Value;
    FOwner.Sub_004EBD60;
  end;
end;

{ 0x4EB858 }
procedure TOSWMipmapControl.SetMaxLevel(Value: Integer);
begin
  if Value <> FMaxLevel then
  begin
    FMaxLevel := Value;
    FOwner.Sub_004EBD60;
  end;
end;

{ 0x4EB86C }
procedure TOSWMipmapControl.SetMinLOD(Value: Single);
begin
  if FMinLOD <> Value then
  begin
    FMinLOD := Value;
    FOwner.Sub_004EBD60;
  end;
end;

{ 0x4EB890 }
procedure TOSWMipmapControl.SetMaxLOD(Value: Single);
begin
  if FMaxLOD <> Value then
  begin
    FMaxLOD := Value;
    FOwner.Sub_004EBD60;
  end;
end;

{ 0x4EB8B4 }
procedure TOSWMipmapControl.Sub_004EB8B4;
begin
  FBaseLevel := Sub_004EB8E4;
  FMaxLevel := Sub_004EB8E8;
  FMinLOD := Sub_004EB8F0;
  FMaxLOD := Sub_004EB900;
end;

{ 0x4EB8E4 }
class function TOSWMipmapControl.Sub_004EB8E4: Integer;
begin
  Result := 0;
end;

{ 0x4EB8E8 }
class function TOSWMipmapControl.Sub_004EB8E8: Integer;
begin
  Result := 1000;
end;

{ 0x4EB8F0 }
class function TOSWMipmapControl.Sub_004EB8F0: Single;
begin
  Result := -1000;
end;

{ 0x4EB900 }
class function TOSWMipmapControl.Sub_004EB900: Single;
begin
  Result := 1000;
end;

{ 0x4EB910 }
procedure TOSWMipmapControl.Sub_004EB910(Target: Cardinal);
begin
  if FOwner.Sub_004ED284 then
  begin
    glTexParameteri(Target, $813C, FBaseLevel);
    glTexParameteri(Target, $813D, FMaxLevel);
    glTexParameterf(Target, $813A, FMinLOD);
    glTexParameterf(Target, $813B, FMaxLOD);
  end;
end;

{ 0x4EB960 }
constructor TOSWMipmapControl.Create(AOwner: TOSWTexture);
begin
  inherited Create;
  FOwner := AOwner;
  Sub_004EB8B4;
end;

{ 0x4EB998 }
procedure TOSWMipmapControl.Sub_004EB998(Source: TOSWMipmapControl);
begin
  if Source = nil then Exit;
  FBaseLevel := Source.FBaseLevel;
  FMaxLevel := Source.FMaxLevel;
  FMinLOD := Source.FMinLOD;
  FMaxLOD := Source.FMaxLOD;
  FOwner.Sub_004EBD60;
end;

{ ---------------------------------------------------------------------------------------------- TOSWTexture }

{ 0x4EB9C0 }
constructor TOSWTexture.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FDisabled := True;
  FChanges := [tcImage, tcParams];
  FImage := TOSWPersistentImage.Create(Self);
  FImage.FOnTextureNeeded := DoOnTextureNeeded;
  FImageAlpha := tiaDefault;
  FImageBrightness := 1.0;
  FImageGamma := 1.0;
  FMagFilter := maLinear;
  FMinFilter := miLinearMipmapLinear;
  FFilteringQuality := tfIsotropic;
  FRequiredMemorySize := -1;
  FTextureHandle := TOSWTextureHandle.Create;
  FMappingMode := tmmUser;
  FClampToBorder := False;
  FOnPrepareImage := nil;
  FOnPrepareParams := nil;
  FOnApplyMappingMode := nil;
  FOnUnApplyMappingMode := nil;
  FOnApplyTextureMatrix := nil;
  FTextureMatrixIsIdentity := False;
  FTextureMatrix := IdentityHmgMatrix;
  FEnvColor := TOSWColor.Create(Self, clrTransparent, nil);
  FNormalMapScale := 0.125;
  FMipmapControl := nil;
end;

{ 0x4EBAE8 }
destructor TOSWTexture.Destroy;
begin
  FEnvColor.Free;
  FMapSCoordinates.Free;
  FMapTCoordinates.Free;
  FMapRCoordinates.Free;
  FMapQCoordinates.Free;
  Sub_004ED22C;
  FTextureHandle.Free;
  FImage.Free;
  FMipmapControl.Free;
  inherited Destroy;
end;

{ 0x4EBB5C }
procedure TOSWTexture.Assign(Source: TPersistent);
var
  src: TOSWTexture;
begin
  if Assigned(Source) then
  begin
    if Source is TOSWTexture then
    begin
      if Source <> Self then
      begin
        src := TOSWTexture(Source);
        FImageAlpha := src.FImageAlpha;
        FTextureMode := src.FTextureMode;
        FTextureWrap := src.FTextureWrap;
        FTextureFormat := src.FTextureFormat;
        FCompression := src.FCompression;
        FMinFilter := src.FMinFilter;
        FMagFilter := src.FMagFilter;
        FMappingMode := src.FMappingMode;
        dep_004EC2A0.Assign(src.dep_004EC2A0);
        dep_004EC2E0.Assign(src.dep_004EC2E0);
        FDisabled := src.FDisabled;
        dep_004EBF20(src.FImage);
        FChanges := [tcImage, tcParams];
        FClampToBorder := src.FClampToBorder;
        FOnPrepareImage := src.FOnPrepareImage;
        FOnPrepareParams := src.FOnPrepareParams;
        FOnApplyMappingMode := src.FOnApplyMappingMode;
        FOnUnApplyMappingMode := src.FOnUnApplyMappingMode;
        FOnApplyTextureMatrix := src.FOnApplyTextureMatrix;
        FTextureMatrixIsIdentity := src.FTextureMatrixIsIdentity;
        FTextureMatrix := src.FTextureMatrix;
        FEnvColor.Assign(src.FEnvColor);
        FNormalMapScale := src.FNormalMapScale;
        dep_004EBD78(src.dep_004EBDD0);
        if dep_004EBD6C then
          FMipmapControl.Sub_004EB998(src.FMipmapControl);
      end;
    end
    else if Source is TGraphic then
      FImage.Assign(Source)
    else if Source is TPicture then
      FImage.Assign(TPicture(Source).Graphic)
    else
      inherited Assign(Source);
  end
  else
  begin
    FDisabled := True;
    dep_004EBF20(nil);
    FChanges := [tcImage, tcParams];
  end;
end;

{ 0x4EBD28 }
procedure TOSWTexture.Sub_008907BC(Sender: TObject);
begin
  if Assigned(Owner) then
    if Owner is TOSWTextureExItem then
      TOSWTextureExItem(Owner).Sub_004EE470(Sender);
end;

{ 0x4EBD54 }
procedure TOSWTexture.Sub_004EBD54;
begin
  Include(FChanges, tcImage);
end;

{ 0x4EBD60 }
procedure TOSWTexture.Sub_004EBD60;
begin
  Include(FChanges, tcParams);
end;

{ 0x4EBD6C }
function TOSWTexture.dep_004EBD6C: Boolean;
begin
  Result := FMipmapControl <> nil;
end;

{ 0x4EBD78 }
procedure TOSWTexture.dep_004EBD78(Value: Boolean);
begin
  if Value and not dep_004EBD6C then
  begin
    FMipmapControl := TOSWMipmapControl.Create(Self);
    Sub_004EBD60;
  end
  else if not Value and dep_004EBD6C then
  begin
    Sub_0089151C(FMipmapControl);
    Sub_004EBD60;
  end;
end;

{ 0x4EBDD0 }
function TOSWTexture.dep_004EBDD0: Boolean;
begin
  Result := dep_004EBD6C;
end;

{ 0x4EBDD8 }
procedure TOSWTexture.dep_004EBDD8(Value: Integer);
begin
  if dep_004EBD6C then
    FMipmapControl.SetBaseLevel(Value);
end;

{ 0x4EBDFC }
function TOSWTexture.dep_004EBDFC: Integer;
begin
  if dep_004EBD6C then
    Result := FMipmapControl.FBaseLevel
  else
    Result := TOSWMipmapControl.Sub_004EB8E4;
end;

{ 0x4EBE24 }
procedure TOSWTexture.dep_004EBE24(Value: Integer);
begin
  if dep_004EBD6C then
    FMipmapControl.SetMaxLevel(Value);
end;

{ 0x4EBE48 }
function TOSWTexture.dep_004EBE48: Integer;
begin
  if dep_004EBD6C then
    Result := FMipmapControl.FMaxLevel
  else
    Result := TOSWMipmapControl.Sub_004EB8E8;
end;

{ 0x4EBE70 }
procedure TOSWTexture.dep_004EBE70(Value: Single);
begin
  if dep_004EBD6C then
    FMipmapControl.SetMinLOD(Value);
end;

{ 0x4EBE94 }
function TOSWTexture.dep_004EBE94: Single;
begin
  if dep_004EBD6C then
    Result := FMipmapControl.FMinLOD
  else
    Result := TOSWMipmapControl.Sub_004EB8F0;
end;

{ 0x4EBEC8 }
procedure TOSWTexture.dep_004EBEC8(Value: Single);
begin
  if dep_004EBD6C then
    FMipmapControl.SetMaxLOD(Value);
end;

{ 0x4EBEEC }
function TOSWTexture.dep_004EBEEC: Single;
begin
  if dep_004EBD6C then
    Result := FMipmapControl.FMaxLOD
  else
    Result := TOSWMipmapControl.Sub_004EB900;
end;

{ 0x4EBF20 }
procedure TOSWTexture.dep_004EBF20(Value: TOSWTextureImage);
begin
  if Assigned(Value) then
  begin
    if FImage.ClassType <> Value.ClassType then
    begin
      FImage.Free;
      FImage := TOSWTextureImageClass(Value.ClassType).Create(Self);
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

{ 0x4EBF9C }
procedure TOSWTexture.dep_004EBF9C(Value: String);
var
  S: AnsiString;
begin
  if Value <> '' then
  begin
    S := FImage.ClassName;
    if S <> Value then
    begin
      FImage.Free;
      FImage := Sub_004E9894(Value).Create(Self);
      FImage.FOnTextureNeeded := DoOnTextureNeeded;
      Sub_004EBD54;
    end;
  end;
end;

{ 0x4EC040 }
function TOSWTexture.dep_004EC040: String;
begin
  Result := FImage.ClassName;
end;

{ 0x4EC06C }
procedure TOSWTexture.dep_004EC06C(Value: TOSWTextureImageAlpha);
begin
  if FImageAlpha <> Value then
  begin
    FImageAlpha := Value;
    Sub_004EBD54;
  end;
end;

{ 0x4EC07C }
procedure TOSWTexture.dep_004EC07C(Value: Single);
begin
  if FImageBrightness <> Value then
  begin
    FImageBrightness := Value;
    Sub_004EBD54;
  end;
end;

{ 0x4EC0A0 }
function TOSWTexture.dep_004EC0A0: Boolean;
begin
  Result := (FImageBrightness <> 1.0);
end;

{ 0x4EC0B8 }
procedure TOSWTexture.dep_004EC0B8(Value: Single);
begin
  if FImageGamma <> Value then
  begin
    FImageGamma := Value;
    Sub_004EBD54;
  end;
end;

{ 0x4EC0DC }
function TOSWTexture.dep_004EC0DC: Boolean;
begin
  Result := (FImageGamma <> 1.0);
end;

{ 0x4EC0F4 }
procedure TOSWTexture.dep_004EC0F4(Value: TGLMagFilter);
begin
  if Value <> FMagFilter then
  begin
    FMagFilter := Value;
    Sub_004EBD60;
  end;
end;

{ 0x4EC104 }
procedure TOSWTexture.dep_004EC104(Value: TGLMinFilter);
begin
  if Value <> FMinFilter then
  begin
    FMinFilter := Value;
    Sub_004EBD60;
  end;
end;

{ 0x4EC114 }
procedure TOSWTexture.dep_004EC114(Value: TOSWTextureMode);
begin
  if Value <> FTextureMode then
  begin
    FTextureMode := Value;
    Sub_004EBD60;
  end;
end;

{ 0x4EC124: notifies the owning material / multi-texture item }
procedure TOSWTexture.dep_004EC124(Value: Boolean);
begin
  if Value <> FDisabled then
  begin
    FDisabled := Value;
    if (Owner = nil) and not (Owner is TOSWMaterial) and not (Owner is TOSWTextureExItem) then
      Exit;
    if Owner is TOSWMaterial then
      TOSWMaterial(Owner).Sub_004EFCD4(Self);
    if Owner is TOSWTextureExItem then
      TOSWTextureExItem(Owner).Sub_004EE5F0(Self);
  end;
end;

{ 0x4EC198 }
procedure TOSWTexture.Sub_004EC198(Value: Boolean);
begin
  dep_004EC124(not Value);
end;

{ 0x4EC1A4 }
function TOSWTexture.Sub_004EC1A4: Boolean;
begin
  Result := not FDisabled;
end;

{ 0x4EC1AC }
procedure TOSWTexture.dep_004EC1AC(Value: TOSWColor);
begin
  FEnvColor.Assign(Value);
  Sub_004EBD60;
end;

{ 0x4EC1C4 }
procedure TOSWTexture.dep_004EC1C4(Value: Single);
begin
  if Value <> FNormalMapScale then
  begin
    FNormalMapScale := Value;
    if FTextureFormat = tfNormalMap then
      Sub_004EBD54;
  end;
end;

{ 0x4EC1F4 }
function TOSWTexture.dep_004EC1F4: Boolean;
begin
  Result := (FNormalMapScale <> 0.125);
end;

{ 0x4EC210 }
procedure TOSWTexture.dep_004EC210(Value: TOSWTextureWrap);
begin
  if Value <> FTextureWrap then
  begin
    FTextureWrap := Value;
    Sub_004EBD60;
  end;
end;

{ 0x4EC220 }
procedure TOSWTexture.dep_004EC220(Value: TOSWTextureFormat);
begin
  if Value <> FTextureFormat then
  begin
    FTextureFormat := Value;
    Sub_004EBD60;
  end;
end;

{ 0x4EC230 }
procedure TOSWTexture.dep_004EC230(Value: TOSWTextureCompression);
begin
  if Value <> FCompression then
  begin
    FCompression := Value;
    Sub_004EBD60;
  end;
end;

{ 0x4EC240 }
procedure TOSWTexture.dep_004EC240(Value: TOSWTextureFilteringQuality);
begin
  if Value <> FFilteringQuality then
  begin
    FFilteringQuality := Value;
    Sub_004EBD60;
  end;
end;

{ 0x4EC250: the game only reports the switch back to tmmUser }
procedure TOSWTexture.dep_004EC250(Value: TOSWTextureMappingMode);
var
  texMapChange: Boolean;
begin
  if Value <> FMappingMode then
  begin
    texMapChange := (Value = tmmUser) and (FMappingMode <> tmmUser);
    FMappingMode := Value;
    if texMapChange then
      if Assigned(Owner) and (Owner is TOSWMaterial) then
        TOSWMaterial(Owner).Sub_004EFCD4(Self);
  end;
end;

{ 0x4EC2A0 }
function TOSWTexture.dep_004EC2A0: TOSWCoordinates4;
begin
  if not Assigned(FMapSCoordinates) then
    FMapSCoordinates := TOSWCoordinates4.Create(Self, XHmgVector, csPoint2D);
  Result := FMapSCoordinates;
end;

{ 0x4EC2C8 }
procedure TOSWTexture.dep_004EC2C8(Value: TOSWCoordinates4);
begin
  dep_004EC2A0.Assign(Value);
end;

{ 0x4EC2E0 }
function TOSWTexture.dep_004EC2E0: TOSWCoordinates4;
begin
  if not Assigned(FMapTCoordinates) then
    FMapTCoordinates := TOSWCoordinates4.Create(Self, YHmgVector, csPoint2D);
  Result := FMapTCoordinates;
end;

{ 0x4EC308 }
procedure TOSWTexture.dep_004EC308(Value: TOSWCoordinates4);
begin
  dep_004EC2E0.Assign(Value);
end;

{ 0x4EC320 }
function TOSWTexture.dep_004EC320: TOSWCoordinates4;
begin
  if not Assigned(FMapRCoordinates) then
    FMapRCoordinates := TOSWCoordinates4.Create(Self, ZHmgVector, csPoint2D);
  Result := FMapRCoordinates;
end;

{ 0x4EC348 }
procedure TOSWTexture.dep_004EC348(Value: TOSWCoordinates4);
begin
  dep_004EC320.Assign(Value);
end;

{ 0x4EC360 }
function TOSWTexture.dep_004EC360: TOSWCoordinates4;
begin
  if not Assigned(FMapQCoordinates) then
    FMapQCoordinates := TOSWCoordinates4.Create(Self, WHmgVector, csPoint2D);
  Result := FMapQCoordinates;
end;

{ 0x4EC388 }
procedure TOSWTexture.dep_004EC388(Value: TOSWCoordinates4);
begin
  dep_004EC360.Assign(Value);
end;

{ 0x4EC3A0 }
function TOSWTexture.dep_004EC3A0: Boolean;
var
  A, B: AnsiString;
begin
  A := FImage.ClassName;
  B := TOSWPersistentImage.ClassName;
  Result := A <> B;
end;

{ 0x4EC3E8 }
procedure TOSWTexture.Sub_004EC3E8;
begin
  Sub_004ED14C;
end;

{ 0x4EC3F0 }
procedure TOSWTexture.Sub_004EC3F0(var rci: TRenderContextInfo; AUnit: Integer);
begin
  if AUnit = 0 then
    StateCache(rci).Sub_0088FACC(Ord(FMappingMode));
  if Assigned(FOnApplyMappingMode) then
    FOnApplyMappingMode
  else
    case FMappingMode of
      tmmUser: ;
      tmmObjectLinear:
        begin
          glTexGeni($2000, $2500, $2401);
          glTexGeni($2001, $2500, $2401);
          glTexGenfv($2000, $2501, PGLfloat(dep_004EC2A0.Sub_00890CCC));
          glTexGenfv($2001, $2501, PGLfloat(dep_004EC2E0.Sub_00890CCC));
          glEnable($0C60);
          glEnable($0C61);
        end;
      tmmEyeLinear:
        begin
          glTexGeni($2000, $2500, $2400);
          glTexGeni($2001, $2500, $2400);
          glTexGenfv($2000, $2502, PGLfloat(dep_004EC2A0.Sub_00890CCC));
          glTexGenfv($2001, $2502, PGLfloat(dep_004EC2E0.Sub_00890CCC));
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
          glTexGenfv($2000, $2502, PGLfloat(dep_004EC2A0.Sub_00890CCC));
          glTexGenfv($2001, $2502, PGLfloat(dep_004EC2E0.Sub_00890CCC));
          glTexGenfv($2002, $2502, PGLfloat(dep_004EC320.Sub_00890CCC));
          glTexGenfv($2003, $2502, PGLfloat(dep_004EC360.Sub_00890CCC));
          glEnable($0C60);
          glEnable($0C61);
          glEnable($0C62);
          glEnable($0C63);
        end;
    end;
end;

{ 0x4EC738 }
procedure TOSWTexture.Sub_004EC738(var rci: TRenderContextInfo; AUnit: Integer);
begin
  if AUnit = 0 then
    StateCache(rci).Sub_0088FACC(0);
  if Assigned(FOnUnApplyMappingMode) then
  begin
    FOnUnApplyMappingMode;
    Exit;
  end;
  if FMappingMode = tmmUser then Exit;
  glDisable($0C60);
  glDisable($0C61);
  glDisable($0C62);
  glDisable($0C63);
end;

{ the cube map / camera texture matrix of Sub_004EC794 and Sub_004ECBD8 }
procedure LoadCubeMapTextureMatrix(const M: TMatrix);
var
  T: TMatrix;
begin
  T := M;
  if GL_ARB_transpose_matrix then
    glLoadTransposeMatrixfARB(@T)
  else
  begin
    Sub_004A5048(T);
    glLoadMatrixf(@T);
  end;
end;

procedure ApplyCubeMapMatrix(Mode: TOSWTextureMappingMode; var rci: TRenderContextInfo);
var
  M: TMatrix;
begin
  case Mode of
    tmmCubeMapReflection, tmmCubeMapNormal:
      begin
        M := rci.modelViewMatrix^;
        Sub_004A4FE8(M);
        LoadCubeMapTextureMatrix(M);
      end;
    tmmCubeMapLight0:
      with TOSWScene(rci.scene).Lights do
        if Count > 0 then
        begin
          M := TOSWBaseSceneObject(Sub_0089DF30(0)).Sub_004CA134;
          Sub_004A4FE8(M);
          LoadCubeMapTextureMatrix(M);
          M := rci.modelViewMatrix^;
          Sub_004A4FE8(M);
          Sub_004A5048(M);
          glMultMatrixf(@M);
        end;
    tmmCubeMapCamera:
      begin
        M[0] := Sub_004A2A94(rci.cameraUp, rci.cameraDirection);
        M[1] := Sub_004A357C(rci.cameraDirection);
        M[2] := rci.cameraUp;
        M[3] := WHmgPoint;
        LoadCubeMapTextureMatrix(M);
        M := rci.modelViewMatrix^;
        Sub_004A4FE8(M);
        Sub_004A5048(M);
        glMultMatrixf(@M);
      end;
  end;
end;

{ 0x4EC794 }
procedure TOSWTexture.Sub_004EC794(var rci: TRenderContextInfo);
begin
  if not FDisabled then
  begin
    if FImage.NativeTextureTarget = GL_TEXTURE_2D_ then
    begin
      StateCache(rci).Sub_0088F0F0(stTexture2D);
      StateCache(rci).Sub_0088F8A8(0, GL_TEXTURE_2D_, Sub_004ED14C);
      if Assigned(FOnApplyTextureMatrix) then
      begin
        glMatrixMode(GL_TEXTURE_);
        FOnApplyTextureMatrix;
        glMatrixMode(GL_MODELVIEW_);
      end
      else if FTextureMatrixIsIdentity then
      begin
        glMatrixMode(GL_TEXTURE_);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode(GL_MODELVIEW_);
      end;
    end
    else if FImage.NativeTextureTarget = GL_TEXTURE_RECTANGLE_ then
    begin
      StateCache(rci).Sub_0088F0F0(stTextureRect);
      StateCache(rci).Sub_0088F8A8(0, GL_TEXTURE_RECTANGLE_, Sub_004ED14C);
      if Assigned(FOnApplyTextureMatrix) then
      begin
        glMatrixMode(GL_TEXTURE_);
        FOnApplyTextureMatrix;
        glMatrixMode(GL_MODELVIEW_);
      end
      else if FTextureMatrixIsIdentity then
      begin
        glMatrixMode(GL_TEXTURE_);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode(GL_MODELVIEW_);
      end;
    end
    else if GL_ARB_texture_cube_map then
    begin
      StateCache(rci).Sub_0088F0F0(stTextureCubeMap);
      StateCache(rci).Sub_0088F8A8(0, GL_TEXTURE_CUBE_MAP_, Sub_004ED14C);
      glMatrixMode(GL_TEXTURE_);
      if Assigned(FOnApplyTextureMatrix) then
        FOnApplyTextureMatrix
      else if FTextureMatrixIsIdentity then
        glLoadMatrixf(@FTextureMatrix)
      else
        ApplyCubeMapMatrix(FMappingMode, rci);
      glMatrixMode(GL_MODELVIEW_);
    end;
    glTexEnvi($2300, $2200, cTextureMode[FTextureMode]);
    glTexEnvfv($2300, $2201, PGLfloat(FEnvColor.Sub_004E9BEC));
    Sub_004EC3F0(rci, 0);
    Sub_004BEB0C;
  end
  else
  begin
    StateCache(rci).Sub_0088F148(stTexture2D);
    StateCache(rci).Sub_0088F148(stTextureRect);
    Sub_004BEB0C;
  end;
end;

procedure TOSWTexture.Apply(var rci: TRenderContextInfo);
begin
  Sub_004EC794(rci);
end;

{ 0x4ECB24 }
procedure TOSWTexture.Sub_004ECB24(var rci: TRenderContextInfo);
begin
  if not FDisabled then
  begin
    if stTextureCubeMap in StateCache(rci).States then
    begin
      StateCache(rci).Sub_0088F148(stTextureCubeMap);
      glMatrixMode(GL_TEXTURE_);
      glLoadIdentity;
      glMatrixMode(GL_MODELVIEW_);
    end
    else
    begin
      if Assigned(FOnApplyTextureMatrix) or FTextureMatrixIsIdentity then
      begin
        glMatrixMode(GL_TEXTURE_);
        glLoadIdentity;
        glMatrixMode(GL_MODELVIEW_);
      end;
      if stTexture2D in StateCache(rci).States then
        StateCache(rci).Sub_0088F148(stTexture2D)
      else
        StateCache(rci).Sub_0088F148(stTextureRect);
    end;
    Sub_004EC738(rci, 0);
  end;
end;

procedure TOSWTexture.UnApply(var rci: TRenderContextInfo);
begin
  Sub_004ECB24(rci);
end;

{ 0x4ECBB8 }
procedure TOSWTexture.Sub_004ECBB8(var rci: TRenderContextInfo; LibMat: TOSWLibMaterial);
begin
  Sub_004ECBD8(2, rci, LibMat);
end;

{ 0x4ECBC8 }
procedure TOSWTexture.Sub_004ECBC8(var rci: TRenderContextInfo; LibMat: TOSWLibMaterial);
begin
  Sub_004ED028(2, rci, LibMat);
end;

{ 0x4ECBD8 }
procedure TOSWTexture.Sub_004ECBD8(N: Integer; var rci: TRenderContextInfo; LibMat: TOSWLibMaterial);
var
  target: Cardinal;
begin
  if not FDisabled then
  begin
    glActiveTextureARB(GL_TEXTURE0_ARB_ + N - 1);
    if FImage.NativeTextureTarget = GL_TEXTURE_2D_ then
    begin
      target := FImage.NativeTextureTarget;
      glEnable(target);
      StateCache(rci).Sub_0088F8A8(N - 1, FImage.NativeTextureTarget, Sub_004ED14C);
      if Assigned(FOnApplyTextureMatrix) then
      begin
        glMatrixMode(GL_TEXTURE_);
        FOnApplyTextureMatrix;
        glMatrixMode(GL_MODELVIEW_);
      end
      else if FTextureMatrixIsIdentity then
      begin
        glMatrixMode(GL_TEXTURE_);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode(GL_MODELVIEW_);
      end
      else if (LibMat <> nil) and not LibMat.FTextureMatrixIsIdentity then
      begin
        glMatrixMode(GL_TEXTURE_);
        glLoadMatrixf(@LibMat.FTextureMatrix);
        glMatrixMode(GL_MODELVIEW_);
      end;
    end
    else if FImage.NativeTextureTarget = GL_TEXTURE_RECTANGLE_ then
    begin
      target := FImage.NativeTextureTarget;
      glEnable(target);
      StateCache(rci).Sub_0088F8A8(N - 1, FImage.NativeTextureTarget, Sub_004ED14C);
      if Assigned(FOnApplyTextureMatrix) then
      begin
        glMatrixMode(GL_TEXTURE_);
        FOnApplyTextureMatrix;
        glMatrixMode(GL_MODELVIEW_);
      end
      else if FTextureMatrixIsIdentity then
      begin
        glMatrixMode(GL_TEXTURE_);
        glLoadMatrixf(@FTextureMatrix);
        glMatrixMode(GL_MODELVIEW_);
      end
      else if (LibMat <> nil) and not LibMat.FTextureMatrixIsIdentity then
      begin
        glMatrixMode(GL_TEXTURE_);
        glLoadMatrixf(@LibMat.FTextureMatrix);
        glMatrixMode(GL_MODELVIEW_);
      end;
    end
    else if GL_ARB_texture_cube_map then
    begin
      target := FImage.NativeTextureTarget;
      glEnable(target);
      StateCache(rci).Sub_0088F8A8(N - 1, FImage.NativeTextureTarget, Sub_004ED14C);
      glMatrixMode(GL_TEXTURE_);
      if Assigned(FOnApplyTextureMatrix) then
        FOnApplyTextureMatrix
      else if FTextureMatrixIsIdentity then
        glLoadMatrixf(@FTextureMatrix)
      else
        ApplyCubeMapMatrix(FMappingMode, rci);
      glMatrixMode(GL_MODELVIEW_);
    end;
    glTexEnvi($2300, $2200, cTextureMode[FTextureMode]);
    glTexEnvfv($2300, $2201, PGLfloat(FEnvColor.Sub_004E9BEC));
    Sub_004EC3F0(rci, N);
    glActiveTextureARB(GL_TEXTURE0_ARB_);
  end;
end;

{ 0x4ED028: the condition of the game can never hold (one target equal to two values), so the texture matrix is
  always reset }
procedure TOSWTexture.Sub_004ED028(N: Integer; var rci: TRenderContextInfo; LibMat: TOSWLibMaterial);
begin
  if FDisabled then Exit;
  glActiveTextureARB(GL_TEXTURE0_ARB_ + N - 1);
  Sub_004EC738(rci, N);
  if not ((FImage.NativeTextureTarget = GL_TEXTURE_2D_) and (FImage.NativeTextureTarget = GL_TEXTURE_RECTANGLE_)
    and ((LibMat = nil) or LibMat.FTextureMatrixIsIdentity) and not Assigned(FOnApplyTextureMatrix)
    and not FTextureMatrixIsIdentity) then
  begin
    glMatrixMode(GL_TEXTURE_);
    glLoadIdentity;
    glMatrixMode(GL_MODELVIEW_);
  end;
  glDisable(FImage.NativeTextureTarget);
  glActiveTextureARB(GL_TEXTURE0_ARB_);
end;

{ 0x4ED0D8 }
function TOSWTexture.Sub_004ED0D8: Cardinal;
var
  target: Cardinal;
begin
  if FTextureHandle.Handle = 0 then
  begin
    FTextureHandle.Sub_004C06C0;
    if FTextureHandle.Handle = 0 then
    begin
      Result := 0;
      Exit;
    end;
  end;
  target := FImage.NativeTextureTarget;
  if (target <> GL_TEXTURE_CUBE_MAP_) or GL_ARB_texture_cube_map then
  begin
    glBindTexture(target, FTextureHandle.Handle);
    Sub_004ED658(target);
  end;
  Result := FTextureHandle.Handle;
  FChanges := [];
end;

{ 0x4ED140 }
function TOSWTexture.Sub_004ED140: Boolean;
begin
  Result := FTextureHandle.Handle <> 0;
end;

function TOSWTexture.IsHandleAllocated: Boolean;
begin
  Result := Sub_004ED140;
end;

{ 0x4ED14C }
function TOSWTexture.Sub_004ED14C: Cardinal;
var
  target: Cardinal;
  cubeMapImage: TOSWCubeMapImage;
  cubeMapSize: Integer;
  cmt: TOSWCubeMapTarget;
  cubeMapOk: Boolean;
  pic: TPicture;
  i: Cardinal;
begin
  if (FTextureHandle.Handle = 0) or (FChanges <> []) then
  begin
    Sub_004ED0D8;
    target := FImage.NativeTextureTarget;
    if (target <> GL_TEXTURE_CUBE_MAP_) or GL_ARB_texture_cube_map then
      if target = GL_TEXTURE_CUBE_MAP_ then
      begin
        cubeMapImage := FImage as TOSWCubeMapImage;
        cubeMapSize := cubeMapImage.GetPicture(cmtPX).Width;
        cubeMapOk := (cubeMapSize > 0);
        if cubeMapOk then
          for cmt := cmtPX to cmtNZ do
          begin
            pic := cubeMapImage.GetPicture(cmt);
            cubeMapOk := (pic.Width = cubeMapSize) and (pic.Height = cubeMapSize);
            if not cubeMapOk then Break;
          end;
        if cubeMapOk then
          for i := $8515 to $851A do
            Sub_004ED38C(i);
      end
      else
        Sub_004ED38C(target);
  end;
  Result := FTextureHandle.Handle;
end;

function TOSWTexture.Handle: Cardinal;
begin
  Result := Sub_004ED14C;
end;

{ 0x4ED22C }
procedure TOSWTexture.Sub_004ED22C;
begin
  FTextureHandle.Sub_004C0710;
  FChanges := [tcParams, tcImage];
  FRequiredMemorySize := -1;
end;

procedure TOSWTexture.DestroyHandles;
begin
  Sub_004ED22C;
end;

{ 0x4ED24C }
function TOSWTexture.Sub_004ED24C: Boolean;
begin
  Result := FTextureFormat in [tfRGBAFloat16, tfRGBAFloat32];
end;

{ 0x4ED258 }
function TOSWTexture.Sub_004ED258: Boolean;
begin
  Result := FTextureFormat in [tfDepth, tfDepth16, tfDepth24];
end;

{ 0x4ED264 }
function TOSWTexture.Sub_004ED264: Boolean;
begin
  Result := FImage.GetNativeImage(FImage.NativeTextureTarget) <> nil;
end;

{ 0x4ED284 }
function TOSWTexture.Sub_004ED284: Boolean;
begin
  Result := Ord(FMinFilter) > 1;
end;

{ 0x4ED28C }
function TOSWTexture.Sub_004ED28C: Integer;
var
  texForm: TOSWTextureFormat;
  texComp: TOSWTextureCompression;
begin
  if FTextureFormat = tfDefault then
  begin
    if vDefaultTextureFormat = tfDefault then
      texForm := tfRGBA
    else
      texForm := vDefaultTextureFormat;
  end
  else
    texForm := FTextureFormat;
  if GL_ARB_texture_compression then
  begin
    if FCompression = tcDefault then
    begin
      if vDefaultTextureCompression = tcDefault then
        texComp := tcNone
      else
        texComp := vDefaultTextureCompression;
    end
    else
      texComp := FCompression;
  end
  else
    texComp := tcNone;
  if Sub_004ED24C or Sub_004ED258 then
    texComp := tcNone;
  if texComp <> tcNone then
  begin
    case texComp of
      tcStandard: glHint($84EF, $1100);
      tcHighQuality: glHint($84EF, $1102);
      tcHighSpeed: glHint($84EF, $1101);
    end;
    Result := cCompressedTextureFormatToOpenGL[texForm];
  end
  else
    Result := cTextureFormatToOpenGL[texForm];
  if Sub_004ED24C and not GL_ATI_texture_float then
    case texForm of
      tfRGBAFloat16: Result := $888A;
      tfRGBAFloat32: Result := $888B;
    end;
end;

{ 0x4ED38C }
procedure TOSWTexture.Sub_004ED38C(target: Cardinal);
var
  bitmap32: TOSWBitmap32;
  targetFormat: Integer;
begin
  if Assigned(FOnPrepareImage) then
  begin
    FOnPrepareImage(Self, target);
    Exit;
  end;
  { the image supplies its own texture data }
  if Sub_004ED264 then
  begin
    TDDSImage32(FImage.GetNativeImage(FImage.NativeTextureTarget)).Sub_0088E474(FImage.NativeTextureTarget);
    FTexWidth := FImage.Width;
    FTexHeight := FImage.Height;
    Exit;
  end;
  targetFormat := Sub_004ED28C;
  { depth textures are copied from the frame buffer }
  if Sub_004ED258 then
  begin
    glCopyTexImage2D(GL_TEXTURE_2D_, 0, targetFormat, 0, 0, FImage.Width, FImage.Height, 0);
    FTexWidth := FImage.Width;
    FTexHeight := FImage.Height;
    Exit;
  end;
  bitmap32 := FImage.GetBitmap32(target);
  if (bitmap32 = nil) or bitmap32.Sub_004C26E4 then Exit;
  if FTextureFormat = tfNormalMap then
    bitmap32.Sub_004C2BB8(FNormalMapScale, FTextureWrap in [twBoth, twHorizontal],
      FTextureWrap in [twBoth, twVertical]);
  case FImageAlpha of
    tiaDefault: ;
    tiaAlphaFromIntensity:
      bitmap32.Sub_004C275C;
    tiaSuperBlackTransparent:
      bitmap32.Sub_004C27A4($000000);
    tiaLuminance:
      bitmap32.Sub_004C275C;
    tiaLuminanceSqrt:
      begin
        bitmap32.Sub_004C275C;
        bitmap32.Sub_004C28BC;
      end;
    tiaOpaque:
      bitmap32.Sub_004C2868(255);
    tiaTopLeftPointColorTransparent:
      bitmap32.Sub_004C27E4(bitmap32.Data^[0]);
    tiaInverseLuminance:
      begin
        bitmap32.Sub_004C275C;
        bitmap32.Sub_004C2890;
      end;
    tiaInverseLuminanceSqrt:
      begin
        bitmap32.Sub_004C275C;
        bitmap32.Sub_004C28BC;
        bitmap32.Sub_004C2890;
      end;
  end;
  if FImageBrightness <> 1.0 then
    bitmap32.Sub_004C2910(FImageBrightness);
  if FImageGamma <> 1.0 then
    bitmap32.Sub_004C2938(FImageGamma);
  Sub_004B0304;
  try
    bitmap32.Sub_004C29A4(target, FMinFilter, targetFormat, FTexWidth, FTexHeight);
    if (target < $8515) or (target > $851A) then
      glGetTexLevelParameteriv(target, 0, $86A0, @FRequiredMemorySize);
  except
  end;
  if glGetError <> 0 then
    FRequiredMemorySize := -1;
  Sub_004B03B8;
  FImage.ReleaseBitmap32;
end;

{ 0x4ED658 }
procedure TOSWTexture.Sub_004ED658(target: Cardinal);
var
  I: Integer;
begin
  if Assigned(FOnPrepareParams) then
    FOnPrepareParams(Self, target)
  else
  begin
    glHint($0C50, $1102);
    glPixelStorei($0CF5, 4);
    glPixelStorei($0CF2, 0);
    glPixelStorei($0CF3, 0);
    glPixelStorei($0CF4, 0);
    if Sub_004ED24C then
    begin
      glTexParameteri(target, $2802, $812F);
      glTexParameteri(target, $2803, $812F);
      if GL_ATI_texture_float and (FTextureFormat = tfRGBAFloat16) then
      begin
        glTexParameteri(target, $2801, cTextureMinFilter[FMinFilter]);
        glTexParameteri(target, $2800, cTextureMagFilter[FMagFilter]);
      end
      else
      begin
        glTexParameteri(target, $2801, $2600);
        glTexParameteri(target, $2800, $2600);
      end;
    end
    else
    begin
      if GL_ARB_texture_border_clamp and FClampToBorder then
      begin
        glTexParameteri(target, $2802, cTextureSWrapBorder[FTextureWrap]);
        glTexParameteri(target, $2803, cTextureTWrapBorder[FTextureWrap]);
      end
      else if GL_VERSION_1_2 or GL_EXT_texture_edge_clamp then
      begin
        glTexParameteri(target, $2802, cTextureSWrapEdge[FTextureWrap]);
        glTexParameteri(target, $2803, cTextureTWrapEdge[FTextureWrap]);
      end
      else
      begin
        glTexParameteri(target, $2802, cTextureSWrapClamp[FTextureWrap]);
        glTexParameteri(target, $2803, cTextureTWrapClamp[FTextureWrap]);
      end;
      glTexParameteri(target, $2801, cTextureMinFilter[FMinFilter]);
      glTexParameteri(target, $2800, cTextureMagFilter[FMagFilter]);
      if GL_EXT_texture_filter_anisotropic and (MaxAnisotropy > 0) then
      begin
        if (Var_008F5AAC = 0) and (FFilteringQuality <> tfNone) then
        begin
          I := cFilteringQualityToAniso[Ord(FFilteringQuality)];
          if I <= MaxAnisotropy then
            glTexParameteri(target, $84FE, I)
          else
            glTexParameteri(target, $84FE, Sub_004A698C(MaxAnisotropy));
        end
        else if Var_008F5AAC <> 0 then
        begin
          if (FTextureFormat = tfAlpha) and (cFilteringQualityToAniso[Ord(FFilteringQuality)] <= MaxAnisotropy) then
            glTexParameteri(target, $84FE, cFilteringQualityToAniso[Ord(FFilteringQuality)])
          else
          begin
            I := cFilteringQualityToAniso[Var_008F5AAC];
            if I <= MaxAnisotropy then
              glTexParameteri(target, $84FE, I)
            else
              glTexParameteri(target, $84FE, Sub_004A698C(MaxAnisotropy));
          end;
        end;
      end;
      if dep_004EBD6C then
        FMipmapControl.Sub_004EB910(target);
    end;
  end;
end;

{ 0x4ED95C }
procedure TOSWTexture.DoOnTextureNeeded(Sender: TObject; var textureFileName: String);
begin
  if Assigned(FOnTextureNeeded) then
    FOnTextureNeeded(Sender, textureFileName);
end;

{ 0x4ED970 }
function TOSWTexture.Sub_004ED970(Node: TOSWParserStruct): Boolean;
const
  cPictureNames: array[TOSWCubeMapTarget] of AnsiString = ('PicturePX', 'PictureNX', 'PicturePY', 'PictureNY',
    'PicturePZ', 'PictureNZ');
var
  F: Single;
  Text: AnsiString;
  B: Boolean;
  V: TVector;
  cmt: TOSWCubeMapTarget;
begin
  Result := False;
  if Node = nil then
  begin
    dep_004EC124(True);
    Exit;
  end;
  F := 1;
  Node.Sub_00895F10(F, 'ImageBrightness');
  dep_004EC07C(F);
  F := 1;
  Node.Sub_00895F10(F, 'ImageGamma');
  dep_004EC0B8(F);
  B := FDisabled;
  Node.Sub_00895DFC(B, 'Disabled');
  dep_004EC124(B);
  Text := '';
  Node.Sub_00895F6C(Text, 'Compression');
  dep_004EC230(TOSWTextureCompression(Sub_00895358(cOSWTextureCompressionNames, Text, Ord(FCompression))));
  Text := '';
  Node.Sub_00895F6C(Text, 'FilteringQuality');
  dep_004EC240(TOSWTextureFilteringQuality(Sub_00895358(cOSWTextureFilteringQualityNames, Text,
    Ord(FFilteringQuality))));
  Text := '';
  Node.Sub_00895F6C(Text, 'MappingMode');
  dep_004EC250(TOSWTextureMappingMode(Sub_00895358(cOSWTextureMappingModeNames, Text, Ord(FMappingMode))));
  if FMappingMode in [tmmCubeMapReflection, tmmCubeMapNormal, tmmCubeMapLight0, tmmCubeMapCamera] then
  begin
    dep_004EBF9C(TOSWCubeMapImage.ClassName);
    for cmt := cmtPX to cmtNZ do
    begin
      Text := '';
      Node.Sub_00895F6C(Text, cPictureNames[cmt]);
      if Sub_004C3618(Text) then
        TOSWGraphicFormats.Sub_004E659C(Text, TOSWCubeMapImage(FImage).GetPicture(cmt), 0);
      TOSWCubeMapImage(FImage).FFileNames[cmt] := Text;
    end;
  end
  else
  begin
    Text := '';
    Node.Sub_00895F6C(Text, 'Image');
    if Sub_0088D984(Text) then
    begin
      if dep_004EC040 <> TOSWDDSImage.ClassName then
        dep_004EBF9C(TOSWDDSImage.ClassName);
      TOSWDDSImage(FImage).FIgnoreDDSDetailLevel := Node.Sub_008967B4('IgnoreDDSDetailLevel', False);
    end;
    if Sub_004C3618(Text) then
    begin
      if dep_004EC040 = TOSWPersistentImage.ClassName then
        dep_004EBF9C(TOSWPicFileImage.ClassName);
      FImage.LoadFromFile(Text);
    end
    else
      dep_004EC124(True);
  end;
  Text := '';
  Node.Sub_00895F6C(Text, 'ImageAlpha');
  dep_004EC06C(TOSWTextureImageAlpha(Sub_00895358(cOSWTextureImageAlphaNames, Text, Ord(FImageAlpha))));
  Text := '';
  Node.Sub_00895F6C(Text, 'MagFilter');
  dep_004EC0F4(TGLMagFilter(Sub_00895358(cGLMagFilterNames, Text, Ord(FMagFilter))));
  Text := '';
  Node.Sub_00895F6C(Text, 'MinFilter');
  dep_004EC104(TGLMinFilter(Sub_00895358(cGLMinFilterNames, Text, Ord(FMinFilter))));
  Text := '';
  Node.Sub_00895F6C(Text, 'TextureFormat');
  dep_004EC220(TOSWTextureFormat(Sub_00895358(cOSWTextureFormatNames, Text, Ord(FTextureFormat))));
  Text := '';
  Node.Sub_00895F6C(Text, 'TextureMode');
  dep_004EC114(TOSWTextureMode(Sub_00895358(cOSWTextureModeNames, Text, Ord(FTextureMode))));
  Text := '';
  Node.Sub_00895F6C(Text, 'TextureWrap');
  dep_004EC210(TOSWTextureWrap(Sub_00895358(cOSWTextureWrapNames, Text, Ord(FTextureWrap))));
  V := XYZHmgVector;
  Node.Sub_00896550(V, 'MappingSCoordinates', 4);
  dep_004EC2A0.Sub_00890CD0(V);
  V := XYZHmgVector;
  Node.Sub_00896550(V, 'MappingTCoordinates', 4);
  dep_004EC2E0.Sub_00890CD0(V);
  if Node.Sub_0089847C('MipmapControl') then
  begin
    Node := Node.Sub_008959F8('MipmapControl');
    dep_004EBD78(True);
    dep_004EBDD8(Node.Sub_00896A8C('BaseLevel', dep_004EBDFC));
    dep_004EBE24(Node.Sub_00896A8C('MaxLevel', dep_004EBE48));
    dep_004EBE70(Node.Sub_00896B1C('MinLOD', dep_004EBE94));
    dep_004EBEC8(Node.Sub_00896B1C('MaxLOD', dep_004EBEEC));
  end
  else
    dep_004EBD78(False);
  Result := True;
end;

{ ---------------------------------------------------------------------------------------------- TOSWTextureExItem }

{ 0x4EE328 }
constructor TOSWTextureExItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FTexture := TOSWTexture.Create(Self);
  FTextureOffset := TOSWCoordinates.Create(Self, NullHmgVector, csPoint);
  FTextureOffset.OnNotifyChange := OnNotifyChange;
  FTextureScale := TOSWCoordinates.Create(Self, XYZHmgVector, csPoint);
  FTextureScale.OnNotifyChange := OnNotifyChange;
  FTextureIndex := ID;
  FTextureMatrix := IdentityHmgMatrix;
end;

{ 0x4EE3DC }
destructor TOSWTextureExItem.Destroy;
begin
  FTexture.Free;
  FTextureOffset.Free;
  FTextureScale.Free;
  inherited Destroy;
end;

{ 0x4EE41C }
procedure TOSWTextureExItem.Assign(Source: TPersistent);
begin
  if Source is TOSWTextureExItem then
  begin
    dep_004EE604(TOSWTextureExItem(Source).FTexture);
    dep_004EE610(TOSWTextureExItem(Source).FTextureIndex);
    dep_004EE620(TOSWTextureExItem(Source).FTextureOffset);
    dep_004EE62C(TOSWTextureExItem(Source).FTextureScale);
  end
  else
    inherited Assign(Source);
end;

{ 0x4EE470 }
procedure TOSWTextureExItem.Sub_004EE470(Sender: TObject);
begin
  if Collection <> nil then
    TOSWTextureEx(Collection).Sub_004EE6E0(Sender);
end;

{ 0x4EE480 }
procedure TOSWTextureExItem.Sub_004EE480(var rci: TRenderContextInfo);
begin
  FApplied := False;
  if FTexture.Sub_004EC1A4 then
  begin
    glActiveTextureARB(GL_TEXTURE0_ARB_ + FTextureIndex);
    glMatrixMode(GL_TEXTURE_);
    glPushMatrix;
    if FTextureMatrixIsIdentity then
      glLoadIdentity
    else
      glLoadMatrixf(@FTextureMatrix);
    glMatrixMode(GL_MODELVIEW_);
    glActiveTextureARB(GL_TEXTURE0_ARB_);
    if FTextureIndex = 0 then
      FTexture.Sub_004EC794(rci)
    else if FTextureIndex = 1 then
      FTexture.Sub_004ECBB8(rci, nil)
    else if FTextureIndex >= 2 then
      FTexture.Sub_004ECBD8(FTextureIndex + 1, rci, nil);
    FApplied := True;
  end;
end;

{ 0x4EE52C }
procedure TOSWTextureExItem.Sub_004EE52C(var rci: TRenderContextInfo);
begin
  if FApplied then
  begin
    if FTextureIndex = 0 then
      FTexture.Sub_004ECB24(rci)
    else if FTextureIndex = 1 then
      FTexture.Sub_004ECBC8(rci, nil)
    else if FTextureIndex >= 2 then
      FTexture.Sub_004ED028(FTextureIndex + 1, rci, nil);
    glActiveTextureARB(GL_TEXTURE0_ARB_ + FTextureIndex);
    glMatrixMode(GL_TEXTURE_);
    glPopMatrix;
    glMatrixMode(GL_MODELVIEW_);
    glActiveTextureARB(GL_TEXTURE0_ARB_);
    FApplied := False;
  end;
end;

{ 0x4EE5AC }
function TOSWTextureExItem.GetDisplayName: String;
begin
  Result := Format('Tex [%d]', [FTextureIndex]);
end;

{ 0x4EE5EC }
function TOSWTextureExItem.GetOwner: TPersistent;
begin
  Result := Collection;
end;

{ 0x4EE5F0 }
procedure TOSWTextureExItem.Sub_004EE5F0(Sender: TObject);
begin
  if TOSWTextureEx(Collection).FOwner <> nil then
    TOSWMaterial(TOSWTextureEx(Collection).FOwner).Sub_004EFCD4(Sender);
end;

{ 0x4EE604 }
procedure TOSWTextureExItem.dep_004EE604(Value: TOSWTexture);
begin
  FTexture.Assign(Value);
end;

{ 0x4EE610 }
procedure TOSWTextureExItem.dep_004EE610(Value: Integer);
begin
  if Value < 0 then
    Value := 0;
  if Value <> FTextureIndex then
    FTextureIndex := Value;
end;

{ 0x4EE620 }
procedure TOSWTextureExItem.dep_004EE620(Value: TOSWCoordinates);
begin
  FTextureOffset.Assign(Value);
end;

{ 0x4EE62C }
procedure TOSWTextureExItem.dep_004EE62C(Value: TOSWCoordinates);
begin
  FTextureScale.Assign(Value);
end;

{ 0x4EE638 }
procedure TOSWTextureExItem.Sub_004EE638;
begin
  if FTextureOffset.Sub_00890C04(NullHmgVector) and FTextureScale.Sub_00890C04(XYZHmgVector) then
    FTextureMatrixIsIdentity := True
  else
  begin
    FTextureMatrixIsIdentity := False;
    FTextureMatrix := Sub_004A3E30(FTextureScale.AsVector, FTextureOffset.AsVector);
  end;
end;

{ 0x4EE694 }
procedure TOSWTextureExItem.OnNotifyChange(Sender: TObject);
begin
  Sub_004EE638;
end;

{ ---------------------------------------------------------------------------------------------- TOSWTextureEx }

{ 0x4EE69C }
constructor TOSWTextureEx.Create(AOwner: TOSWMaterial);
begin
  inherited Create(TOSWTextureExItem);
  FOwner := AOwner;
end;

{ 0x4EE6E0 }
procedure TOSWTextureEx.Sub_004EE6E0(Sender: TObject);
begin
  if Assigned(FOwner) then
    TOSWMaterial(FOwner).Sub_008907BC(Sender);
end;

{ 0x4EE6F8 }
procedure TOSWTextureEx.Sub_004EE6F8(var rci: TRenderContextInfo);
var
  i: Integer;
  texUnits: Cardinal;
begin
  if not GL_ARB_multitexture then Exit;
  texUnits := 0;
  for i := 0 to Count - 1 do
  begin
    Sub_004EE808(i).Sub_004EE480(rci);
    if Sub_004EE808(i).FApplied and (Sub_004EE808(i).FTextureIndex > 0)
      and (Sub_004EE808(i).FTexture.FMappingMode = tmmUser) then
      texUnits := texUnits or (Cardinal(1) shl Sub_004EE808(i).FTextureIndex);
  end;
  if texUnits > 0 then
    Sub_004BEF4C(texUnits);
end;

{ 0x4EE790 }
procedure TOSWTextureEx.Sub_004EE790(var rci: TRenderContextInfo);
var
  i: Integer;
begin
  if not GL_ARB_multitexture then Exit;
  for i := 0 to Count - 1 do
    Sub_004EE808(i).Sub_004EE52C(rci);
end;

{ 0x4EE7CC }
function TOSWTextureEx.Sub_004EE7CC: TOSWTextureExItem;
begin
  Result := TOSWTextureExItem(inherited Add);
end;

function TOSWTextureEx.Add: TOSWTextureExItem;
begin
  Result := Sub_004EE7CC;
end;

{ 0x4EE7D8 }
procedure TOSWTextureEx.Sub_004EE7D8;
var
  i: Integer;
begin
  for i := 0 to Count - 1 do
    Sub_004EE808(i).Sub_004EE638;
end;

{ 0x4EE804 }
function TOSWTextureEx.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

{ 0x4EE808 }
function TOSWTextureEx.Sub_004EE808(Index: Integer): TOSWTextureExItem;
begin
  Result := TOSWTextureExItem(inherited GetItem(Index));
end;

{ 0x4EE81C: nil-safe }
function TOSWTextureEx.Sub_004EE81C(Index: Integer): Boolean;
var
  i: Integer;
begin
  Result := False;
  if Self = nil then Exit;
  for i := 0 to Count - 1 do
    if Sub_004EE808(i).FTextureIndex = Index then
      Result := Result or Sub_004EE808(i).FTexture.Sub_004EC1A4;
end;

{ ---------------------------------------------------------------------------------------------- TOSWShaderTexExItem }

{ 0x4EE87C }
procedure TOSWShaderTexExItem.Sub_004EE87C(const Value: String);
begin
  if Value <> FLibMaterialName then
  begin
    FLibMaterial := nil;
    FLibMaterialName := Value;
  end;
end;

{ 0x4EE8A0 }
function TOSWShaderTexExItem.Sub_004EE8A0: TOSWLibMaterial;
begin
  if (FLibMaterialName <> '') and GL_ARB_multitexture and (FLibMaterial = nil) then
  begin
    FLibMaterial := TOSWLibMaterials(FOwner.FOwner.Collection).Sub_004F0D48(FLibMaterialName);
    if FLibMaterial = nil then
      FLibMaterialName := '';
  end;
  Result := FLibMaterial;
end;

{ 0x4EE8E4 }
procedure TOSWShaderTexExItem.Sub_004EE8E4(Value: Boolean);
begin
  if Sub_004EE8A0 <> nil then
    Sub_004EE8A0.dep_004F08F8(Value);
end;

{ 0x4EE908 }
constructor TOSWShaderTexExItem.Create(AOwner: TOSWShaderTexEx);
begin
  inherited Create;
  FOwner := AOwner;
  FLibMaterialName := '';
  FLibMaterial := nil;
  FTextureIndex := 0;
  FOnApply := nil;
  FOnUnApply := nil;
  FTag := 0;
  FApplied := False;
end;

{ 0x4EE964 }
destructor TOSWShaderTexExItem.Destroy;
begin
  inherited Destroy;
end;

{ 0x4EE98C }
procedure TOSWShaderTexExItem.Sub_004EE98C(Source: TOSWShaderTexExItem);
begin
  FLibMaterialName := Source.FLibMaterialName;
  FLibMaterial := Source.FLibMaterial;
  FTextureIndex := Source.FTextureIndex;
  FOnApply := Source.FOnApply;
  FOnUnApply := Source.FOnUnApply;
  FTag := Source.FTag;
  FApplied := Source.FApplied;
end;

{ 0x4EE9D0 }
procedure TOSWShaderTexExItem.Sub_004EE9D0(var rci: TRenderContextInfo);
begin
  FApplied := False;
  if Assigned(FOnApply) then
    FOnApply(Self, rci)
  else if Sub_004EE8A0 <> nil then
    if Sub_004EE8A0.FMaterial.dep_004EF158.Sub_004EC1A4 then
    begin
      Sub_004EE8A0.FMaterial.dep_004EF158.Sub_004ECBD8(FTextureIndex + 1, rci, Sub_004EE8A0);
      FApplied := True;
    end;
end;

{ 0x4EEA3C }
procedure TOSWShaderTexExItem.Sub_004EEA3C(var rci: TRenderContextInfo);
begin
  if FApplied then
  begin
    Sub_004EE8A0.FMaterial.dep_004EF158.Sub_004ED028(FTextureIndex + 1, rci, Sub_004EE8A0);
    FApplied := False;
  end;
end;

{ 0x4EEA74 }
procedure TOSWShaderTexExItem.Sub_004EEA74(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    Sub_004EE87C(Node.Sub_00896BAC('LibName', ''));
    FTextureIndex := Node.Sub_00896A8C('TexIndex', 0);
    FTag := Node.Sub_00896A8C('Tag', 0);
  end;
end;

{ 0x4EEB24 }
procedure TOSWShaderTexExItem.Sub_004EEB24;
begin
  if Sub_004EE8A0 <> nil then
    Sub_004EE8A0.Sub_004F00B0;
end;

{ ---------------------------------------------------------------------------------------------- TOSWShaderTexEx }

{ 0x4EEB40 }
procedure TOSWShaderTexEx.Sub_004EEB40(Value: Boolean);
var
  i: Integer;
begin
  for i := 0 to Sub_004EEC64 - 1 do
    Sub_004EEC34(i).Sub_004EE8E4(Value);
end;

{ 0x4EEB74 }
constructor TOSWShaderTexEx.Create(AOwner: TOSWLibMaterial);
begin
  inherited Create;
  FOwner := AOwner;
  FItems := TPersistentObjectList.Create;
end;

{ 0x4EEBB4 }
destructor TOSWShaderTexEx.Destroy;
begin
  Sub_004EEC28;
  FItems.Free;
  inherited Destroy;
end;

{ 0x4EEBE8 }
procedure TOSWShaderTexEx.Sub_004EEBE8(Source: TOSWShaderTexEx);
var
  i: Integer;
begin
  Sub_004EEC28;
  for i := 0 to Source.Sub_004EEC64 - 1 do
    Sub_004EEC40.Sub_004EE98C(Source.Sub_004EEC34(i));
end;

{ 0x4EEC28 }
procedure TOSWShaderTexEx.Sub_004EEC28;
begin
  FItems.Clean;                { VMT +4C: frees the items }
end;

{ 0x4EEC34 }
function TOSWShaderTexEx.Sub_004EEC34(Index: Integer): TOSWShaderTexExItem;
begin
  Result := TOSWShaderTexExItem(FItems.List^[Index]);
end;

{ 0x4EEC40 }
function TOSWShaderTexEx.Sub_004EEC40: TOSWShaderTexExItem;
begin
  Result := TOSWShaderTexExItem.Create(Self);
  FItems.Sub_0089DD90(Result);
end;

{ 0x4EEC64 }
function TOSWShaderTexEx.Sub_004EEC64: Integer;
begin
  Result := FItems.Count;
end;

{ 0x4EEC6C: an index above 7 is applied without the texture unit test }
procedure TOSWShaderTexEx.Sub_004EEC6C(var rci: TRenderContextInfo);
var
  i: Integer;
  idx: Byte;
begin
  if not GL_ARB_multitexture then Exit;
  for i := 0 to Sub_004EEC64 - 1 do
  begin
    idx := Byte(Sub_004EEC34(i).FTextureIndex);
    if (idx > 7) or (idx in StateCache(rci).TexUnits) then
      Sub_004EEC34(i).Sub_004EE9D0(rci);
  end;
end;

{ 0x4EECC8 }
procedure TOSWShaderTexEx.Sub_004EECC8(var rci: TRenderContextInfo);
var
  i: Integer;
begin
  if not GL_ARB_multitexture then Exit;
  for i := 0 to Sub_004EEC64 - 1 do
    Sub_004EEC34(i).Sub_004EEA3C(rci);
end;

{ 0x4EED04 }
procedure TOSWShaderTexEx.Sub_004EED04(Node: TOSWParserStruct);
var
  List: TOSWParserStruct;
  i: Integer;
begin
  Sub_004EEC28;
  if Node <> nil then
  begin
    List := Node.Sub_008959F8('List');
    if List <> nil then
      for i := 0 to List.Sub_008959B0 - 1 do
        Sub_004EEC40.Sub_004EEA74(List.Sub_00895D5C(i));
  end;
end;

{ 0x4EED6C }
procedure TOSWShaderTexEx.Sub_004EED6C;
var
  i: Integer;
begin
  for i := 0 to Sub_004EEC64 - 1 do
    Sub_004EEC34(i).Sub_004EEB24;
end;

{ ---------------------------------------------------------------------------------------------- TOSWMaterial }

{ 0x4EED98 }
constructor TOSWMaterial.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FFrontProperties := TOSWFaceProperties.Create(Self);
  FTexture := nil;
  FTextureEx := nil;
  FLibTexture := nil;
  FTextureLibrary := nil;
  FLibTextureName := '';
  FFaceCulling := fcBufferDefault;
  FLibMaterial := nil;
  FBlendingMode := bmOpaque;
  FMaterialLibrary := nil;
  FLibMaterialName := '';
  FMaterialOptions := [];
  FRegUserEnabled := False;
  FNotifyTexEnabled := False;
end;

{ 0x4EEE28 }
destructor TOSWMaterial.Destroy;
begin
  if Assigned(FLibMaterial) and FRegUserEnabled then
    FLibMaterial.Sub_004F0528(Self);
  FBackProperties.Free;
  FFrontProperties.Free;
  Sub_0089151C(FTexture);
  Sub_0089151C(FTextureEx);
  dep_004EF24C(nil);
  inherited Destroy;
end;

{ 0x4EEE8C }
function TOSWMaterial.Sub_004EEE8C(Node: TOSWParserStruct): Boolean;
var
  OptionsNode: TOSWParserStruct;
  i, optionIndex: Integer;
  Text: AnsiString;
  options: TMaterialOptions;
begin
  Result := False;
  if Node <> nil then
  begin
    Text := '';
    Node.Sub_00895F6C(Text, 'BlendingMode');
    dep_004EF134(TBlendingMode(Sub_00895358(cOSWBlendingModeNames, Text, Ord(FBlendingMode))));
    Text := '';
    Node.Sub_00895F6C(Text, 'FaceCulling');
    dep_004EF2A0(TFaceCulling(Sub_00895358(cOSWFaceCullingNames, Text, Ord(FFaceCulling))));
    options := [];
    OptionsNode := Node.Sub_008959F8('MaterialOptions');
    if OptionsNode <> nil then
      for i := 0 to OptionsNode.Sub_008959B0 - 1 do
        if Sub_00895398(cOSWMaterialOptionNames, OptionsNode.Sub_00895D5C(i), optionIndex) then
          options := options + [TMaterialOption(optionIndex)];
    dep_004EF140(options);
    dep_004EF1F0(Node.Sub_00896BAC('LibTextureName', ''));
    if Length(FLibTextureName) = 0 then
      dep_004EF158.Sub_004ED970(Node.Sub_008959F8('Texture'));
    dep_004EF108.Sub_004E9E70(Node.Sub_008959F8('BackProperties'));
    FFrontProperties.Sub_004E9E70(Node.Sub_008959F8('FrontProperties'));
    Result := True;
  end;
end;

{ 0x4EF0F0 }
procedure TOSWMaterial.dep_004EF0F0(Value: TOSWFaceProperties);
begin
  dep_004EF108.Assign(Value);
end;

{ 0x4EF108 }
function TOSWMaterial.dep_004EF108: TOSWFaceProperties;
begin
  if not Assigned(FBackProperties) then
    FBackProperties := TOSWFaceProperties.Create(Self);
  Result := FBackProperties;
end;

{ 0x4EF128 }
procedure TOSWMaterial.dep_004EF128(Value: TOSWFaceProperties);
begin
  FFrontProperties.Assign(Value);
end;

{ 0x4EF134 }
procedure TOSWMaterial.dep_004EF134(Value: TBlendingMode);
begin
  if Value <> FBlendingMode then
    FBlendingMode := Value;
end;

{ 0x4EF140 }
procedure TOSWMaterial.dep_004EF140(Value: TMaterialOptions);
begin
  if Value <> FMaterialOptions then
    FMaterialOptions := Value;
end;

{ 0x4EF158 }
function TOSWMaterial.dep_004EF158: TOSWTexture;
begin
  if Assigned(FLibTexture) then
    Result := FLibTexture.FTexture
  else
  begin
    if FTexture = nil then
      FTexture := TOSWTexture.Create(Self);
    Result := FTexture;
  end;
end;

function TOSWMaterial.GetTexture: TOSWTexture;
begin
  Result := dep_004EF158;
end;

{ 0x4EF184 }
procedure TOSWMaterial.dep_004EF184(Value: TOSWTexture);
begin
  if FLibTexture <> nil then Exit;
  if Value <> nil then
    dep_004EF158.Assign(Value)
  else
    Sub_0089151C(FTexture);
end;

{ 0x4EF1B0 }
procedure TOSWMaterial.dep_004EF1B0(Value: TOSWTextureLibrary);
begin
  if Value <> FTextureLibrary then
  begin
    FTextureLibrary := nil;
    if Value <> dep_004EF1DC then
      FTextureLibrary := Value;
    dep_004EF1F0(FLibTextureName);
  end;
end;

{ 0x4EF1DC }
function TOSWMaterial.dep_004EF1DC: TOSWTextureLibrary;
begin
  Result := FTextureLibrary;
  if Result = nil then
    if FMaterialLibrary <> nil then
      Result := FMaterialLibrary.FTextureLibrary;
end;

{ 0x4EF1F0 }
procedure TOSWMaterial.dep_004EF1F0(Value: String);
var
  newTexture: TOSWLibTexture;
begin
  if dep_004EF1DC <> nil then
    newTexture := dep_004EF1DC.Sub_004F266C(Value)
  else
    newTexture := nil;
  FLibTextureName := Value;
  if newTexture <> FLibTexture then
  begin
    if FLibTexture <> nil then
      FLibTexture.Sub_004F2574;
    FLibTexture := newTexture;
    if FLibTexture <> nil then
    begin
      FLibTexture.Sub_004F2570;
      Sub_0089151C(FTexture);
    end;
  end;
end;

{ 0x4EF24C }
procedure TOSWMaterial.dep_004EF24C(Value: TOSWLibTexture);
begin
  if (dep_004EF1DC <> nil) and (Value <> FLibTexture) then
  begin
    if FLibTexture <> nil then
      FLibTexture.Sub_004F2574;
    FLibTexture := Value;
    if FLibTexture <> nil then
    begin
      FLibTexture.Sub_004F2570;
      Sub_0089151C(FTexture);
      FLibTextureName := FLibTexture.FName;
    end
    else
      FLibTextureName := '';
  end;
end;

{ 0x4EF2A0 }
procedure TOSWMaterial.dep_004EF2A0(Value: TFaceCulling);
begin
  if Value <> FFaceCulling then
    FFaceCulling := Value;
end;

{ 0x4EF2AC }
procedure TOSWMaterial.dep_004EF2AC(Value: TOSWMaterialLibrary);
begin
  if Value <> FMaterialLibrary then
  begin
    FMaterialLibrary := Value;
    dep_004EF2C0(FLibMaterialName);
  end;
end;

procedure TOSWMaterial.SetMaterialLibrary(const Value: TOSWMaterialLibrary);
begin
  dep_004EF2AC(Value);
end;

{ 0x4EF2C0 }
procedure TOSWMaterial.dep_004EF2C0(Value: String);
var
  newLibMaterial: TOSWLibMaterial;
begin
  if FMaterialLibrary <> nil then
    newLibMaterial := FMaterialLibrary.FMaterials.Sub_004F0D48(Value)
  else
    newLibMaterial := nil;
  FLibMaterialName := Value;
  if newLibMaterial <> FLibMaterial then
  begin
    if Assigned(FLibMaterial) and FRegUserEnabled then
      FLibMaterial.Sub_004F0528(Self);
    FLibMaterial := newLibMaterial;
    if Assigned(FLibMaterial) and FRegUserEnabled then
      FLibMaterial.Sub_004F051C(Self);
    if FNotifyTexEnabled then
      Sub_004EFCD4(Self);
  end;
end;

procedure TOSWMaterial.Sub_004EF2C0(const Value: String);
begin
  dep_004EF2C0(Value);
end;

procedure TOSWMaterial.SetLibMaterialName(const Value: String);
begin
  dep_004EF2C0(Value);
end;

{ 0x4EF32C }
procedure TOSWMaterial.dep_004EF32C(Value: TOSWLibMaterial);
begin
  if FMaterialLibrary = nil then Exit;
  if FLibMaterial = Value then Exit;
  if Assigned(FLibMaterial) and FRegUserEnabled then
    FLibMaterial.Sub_004F0528(Self);
  FLibMaterial := Value;
  if Assigned(FLibMaterial) and FRegUserEnabled then
    FLibMaterial.Sub_004F051C(Self);
  if FLibMaterial <> nil then
    FLibMaterialName := FLibMaterial.FName
  else
    FLibMaterialName := '';
  if not FNotifyTexEnabled then Exit;
  Sub_004EFCD4(Self);
end;

{ 0x4EF398 }
function TOSWMaterial.dep_004EF398: TOSWTextureEx;
begin
  if not Assigned(FTextureEx) then
    FTextureEx := TOSWTextureEx.Create(Self);
  Result := FTextureEx;
end;

{ 0x4EF3B8 }
procedure TOSWMaterial.dep_004EF3B8(Value: TOSWTextureEx);
begin
  if Assigned(Value) or Assigned(FTextureEx) then
    dep_004EF398.Assign(Value);
end;

{ 0x4EF3DC }
function TOSWMaterial.dep_004EF3DC: Boolean;
begin
  Result := False;
  if Assigned(FTextureEx) then
    Result := FTextureEx.Count > 0;
end;

{ 0x4EF3FC }
procedure TOSWMaterial.Sub_004EF3FC;
begin
  FMaterialLibrary := nil;
  FLibMaterialName := '';
  FLibMaterial := nil;
  dep_004EF24C(nil);
end;

{ 0x4EF41C }
procedure TOSWMaterial.Sub_004EF41C;
begin
  if Assigned(FTextureEx) then
    FTextureEx.Sub_004EE7D8;
end;

{ 0x4EF42C }
function TOSWMaterial.dep_004EF42C: Boolean;
begin
  Result := not Assigned(FLibMaterial);
end;

{ 0x4EF438 }
procedure TOSWMaterial.Sub_004EF438;
begin
  if FLibTexture <> nil then
  begin
    if not FLibTexture.FTexture.FDisabled then
      FLibTexture.FTexture.Sub_004EC3E8;
  end
  else if (FTexture <> nil) and not FTexture.FDisabled then
    FTexture.Sub_004EC3E8;
end;

{ the face culling part shared by Sub_004EF468, Sub_004EF554 and Sub_004EF810 }
procedure ApplyFaceCulling(Mat: TOSWMaterial; var rci: TRenderContextInfo);
begin
  if stCullFace in StateCache(rci).States then
    case Mat.FFaceCulling of
      fcBufferDefault:
        if not rci.bufferFaceCull then
        begin
          StateCache(rci).Sub_0088F148(stCullFace);
          Mat.dep_004EF108.Sub_004E9D7C(rci, $0405);
        end;
      fcNoCull:
        begin
          StateCache(rci).Sub_0088F148(stCullFace);
          Mat.dep_004EF108.Sub_004E9D7C(rci, $0405);
        end;
    end
  else
    case Mat.FFaceCulling of
      fcBufferDefault:
        if rci.bufferFaceCull then
          StateCache(rci).Sub_0088F0F0(stCullFace)
        else
          Mat.dep_004EF108.Sub_004E9D7C(rci, $0405);
      fcCull:
        StateCache(rci).Sub_0088F0F0(stCullFace);
      fcNoCull:
        Mat.dep_004EF108.Sub_004E9D7C(rci, $0405);
    end;
end;

{ the blending part shared by Sub_004EF554 and Sub_004EF810 }
procedure ApplyBlending(Mat: TOSWMaterial; var rci: TRenderContextInfo);
begin
  if not rci.ignoreBlendingRequests then
    case Mat.FBlendingMode of
      bmOpaque:
        begin
          StateCache(rci).Sub_0088F148(stBlend);
          StateCache(rci).Sub_0088F148(stAlphaTest);
        end;
      bmTransparency:
        begin
          StateCache(rci).Sub_0088F0F0(stBlend);
          StateCache(rci).Sub_0088F0F0(stAlphaTest);
          StateCache(rci).Sub_0088FB78(bfSrcAlpha, bfOneMinusSrcAlpha);
        end;
      bmAdditive:
        begin
          StateCache(rci).Sub_0088F0F0(stBlend);
          StateCache(rci).Sub_0088F0F0(stAlphaTest);
          StateCache(rci).Sub_0088FB78(bfSrcAlpha, bfOne);
        end;
      bmAlphaTest50:
        begin
          StateCache(rci).Sub_0088F148(stBlend);
          StateCache(rci).Sub_0088F148(stAlphaTest);
          StateCache(rci).Sub_0088F0F0(stAlphaTest);
          StateCache(rci).Sub_0088FB34(cfGEqual, 0.5);
        end;
      bmAlphaTest100:
        begin
          StateCache(rci).Sub_0088F148(stBlend);
          StateCache(rci).Sub_0088F148(stAlphaTest);
          StateCache(rci).Sub_0088F0F0(stAlphaTest);
          StateCache(rci).Sub_0088FB34(cfGEqual, 1.0);
        end;
      bmModulate:
        begin
          StateCache(rci).Sub_0088F0F0(stBlend);
          StateCache(rci).Sub_0088F0F0(stAlphaTest);
          StateCache(rci).Sub_0088FB78(bfDstColor, bfZero);
        end;
    end;
end;

{ 0x4EF468 }
procedure TOSWMaterial.Sub_004EF468(var rci: TRenderContextInfo);
begin
  if stLighting in StateCache(rci).States then
    FFrontProperties.Sub_004E9D7C(rci, $0404)
  else
    FFrontProperties.Sub_004E9DCC(rci, $0404);
  ApplyFaceCulling(Self, rci);
end;

{ 0x4EF554 }
procedure TOSWMaterial.Sub_004EF554(var rci: TRenderContextInfo);
begin
  if FLibMaterial <> nil then
    FLibMaterial.Sub_004F00C0(rci)
  else
  begin
    if moNoLighting in FMaterialOptions then
      if stLighting in StateCache(rci).States then
      begin
        StateCache(rci).Sub_0088F148(stLighting);
        Inc(rci.lightingDisabledCounter);
      end;
    if stLighting in StateCache(rci).States then
      FFrontProperties.Sub_004E9D7C(rci, $0404)
    else
      FFrontProperties.Sub_004E9DCC(rci, $0404);
    ApplyFaceCulling(Self, rci);
    ApplyBlending(Self, rci);
    if moIgnoreFog in FMaterialOptions then
      if stFog in StateCache(rci).States then
      begin
        StateCache(rci).Sub_0088F148(stFog);
        Inc(rci.fogDisabledCounter);
      end;
  end;
end;

{ 0x4EF7A0 }
function TOSWMaterial.Sub_004EF7A0(var rci: TRenderContextInfo): Boolean;
begin
  if Assigned(FLibMaterial) then
    Result := FLibMaterial.Sub_004F00CC(rci)
  else
  begin
    if FBlendingMode in [bmAlphaTest50, bmAlphaTest100] then
      StateCache(rci).Sub_0088FB34(cfGreater, 0);
    if (moNoLighting in FMaterialOptions) and (rci.lightingDisabledCounter > 0) then
    begin
      Dec(rci.lightingDisabledCounter);
      if rci.lightingDisabledCounter = 0 then
        StateCache(rci).Sub_0088F0F0(stLighting);
    end;
    if (moIgnoreFog in FMaterialOptions) and (rci.fogDisabledCounter > 0) then
    begin
      Dec(rci.fogDisabledCounter);
      if rci.fogDisabledCounter = 0 then
        StateCache(rci).Sub_0088F0F0(stFog);
    end;
    Result := False;
  end;
end;

{ 0x4EF810 }
procedure TOSWMaterial.Sub_004EF810(var rci: TRenderContextInfo);
begin
  if FLibMaterial <> nil then
  begin
    FLibMaterial.Sub_004F00DC(rci);
    Exit;
  end;
  if moNoLighting in FMaterialOptions then
    if stLighting in StateCache(rci).States then
    begin
      StateCache(rci).Sub_0088F148(stLighting);
      Inc(rci.lightingDisabledCounter);
    end;
  if stLighting in StateCache(rci).States then
    FFrontProperties.Sub_004E9D7C(rci, $0404)
  else
    FFrontProperties.Sub_004E9DCC(rci, $0404);
  ApplyFaceCulling(Self, rci);
  ApplyBlending(Self, rci);
  if moIgnoreFog in FMaterialOptions then
    if stFog in StateCache(rci).States then
    begin
      StateCache(rci).Sub_0088F148(stFog);
      Inc(rci.fogDisabledCounter);
    end;
  if FTextureEx = nil then
  begin
    if FTexture <> nil then
      FTexture.Sub_004EC794(rci)
    else if FLibTexture <> nil then
      FLibTexture.FTexture.Sub_004EC794(rci);
  end
  else if FTexture <> nil then
  begin
    if not FTextureEx.Sub_004EE81C(0) then
      FTexture.Sub_004EC794(rci)
    else if FTextureEx.Count > 0 then
      FTextureEx.Sub_004EE6F8(rci);
  end
  else if FLibTexture <> nil then
  begin
    if not FTextureEx.Sub_004EE81C(0) then
      FLibTexture.FTexture.Sub_004EC794(rci)
    else if FTextureEx.Count > 0 then
      FTextureEx.Sub_004EE6F8(rci);
  end;
end;

procedure TOSWMaterial.Apply(var rci: TRenderContextInfo);
begin
  Sub_004EF810(rci);
end;

{ 0x4EFAFC }
function TOSWMaterial.Sub_004EFAFC(var rci: TRenderContextInfo): Boolean;
begin
  if FLibMaterial <> nil then
    Result := FLibMaterial.Sub_004F025C(rci)
  else
  begin
    if FBlendingMode in [bmAlphaTest50, bmAlphaTest100] then
      StateCache(rci).Sub_0088FB34(cfGreater, 0);
    if (moNoLighting in FMaterialOptions) and (rci.lightingDisabledCounter > 0) then
    begin
      Dec(rci.lightingDisabledCounter);
      if rci.lightingDisabledCounter = 0 then
        StateCache(rci).Sub_0088F0F0(stLighting);
    end;
    if (moIgnoreFog in FMaterialOptions) and (rci.fogDisabledCounter > 0) then
    begin
      Dec(rci.fogDisabledCounter);
      if rci.fogDisabledCounter = 0 then
        StateCache(rci).Sub_0088F0F0(stFog);
    end;
    if (FTexture <> nil) and not FTexture.FDisabled and not FTextureEx.Sub_004EE81C(0) then
      FTexture.Sub_004ECB24(rci)
    else if FTextureEx <> nil then
      FTextureEx.Sub_004EE790(rci)
    else if FLibTexture <> nil then
      FLibTexture.FTexture.Sub_004ECB24(rci);
    Result := False;
  end;
end;

function TOSWMaterial.UnApply(var rci: TRenderContextInfo): Boolean;
begin
  Result := Sub_004EFAFC(rci);
end;

{ 0x4EFBB8 }
procedure TOSWMaterial.Assign(Source: TPersistent);
var
  src: TOSWMaterial;
begin
  if Assigned(Source) and (Source is TOSWMaterial) then
  begin
    src := TOSWMaterial(Source);
    if Assigned(src.FBackProperties) then
      dep_004EF108.Assign(src.dep_004EF108)
    else
      Sub_0089151C(FBackProperties);
    FFrontProperties.Assign(src.FFrontProperties);
    FBlendingMode := src.FBlendingMode;
    FMaterialOptions := src.FMaterialOptions;
    if Assigned(src.FTexture) then
      dep_004EF158.Assign(src.FTexture)
    else
      Sub_0089151C(FTexture);
    FFaceCulling := src.FFaceCulling;
    FMaterialLibrary := src.FMaterialLibrary;
    dep_004EF2C0(src.FLibMaterialName);
    dep_004EF398.Assign(src.dep_004EF398);
    FRegUserEnabled := src.FRegUserEnabled;
    FNotifyTexEnabled := src.FNotifyTexEnabled;
    FTextureLibrary := src.FTextureLibrary;
    dep_004EF1F0(src.FLibTextureName);
  end
  else
    inherited Assign(Source);
end;

{ 0x4EFC90 }
procedure TOSWMaterial.Sub_008907BC(Sender: TObject);
begin
  if Assigned(Owner) then
    if Owner is TOSWBaseSceneObject then
      TOSWBaseSceneObject(Owner).Sub_00890854(Self)
    else if Owner is TOSWLibMaterial then
      TOSWLibMaterial(Owner).Sub_004F054C;
end;

{ 0x4EFCD4 }
procedure TOSWMaterial.Sub_004EFCD4(Sender: TObject);
begin
  if Assigned(Owner) then
    if Owner is TOSWBaseSceneObject then
      TOSWBaseSceneObject(Owner).Sub_004CB85C
    else if Owner is TOSWLibMaterial then
      TOSWLibMaterial(Owner).Sub_004F0620;
end;

procedure TOSWMaterial.NotifyTexMapChange(Sender: TObject);
begin
  Sub_004EFCD4(Sender);
end;

{ 0x4EFD18 }
procedure TOSWMaterial.Sub_004EFD18;
begin
  if Assigned(FTexture) then
    FTexture.Sub_004ED22C;
end;

{ 0x4EFD28 }
function TOSWMaterial.Sub_004EFD28: Boolean;
begin
  if FLibMaterial <> nil then
    Result := FLibMaterial.FMaterial.Sub_004EFD28
  else
    Result := not (FBlendingMode in [bmOpaque, bmAlphaTest50, bmAlphaTest100]);
end;

{ 0x4EFD50 }
function TOSWMaterial.Sub_004EFD50: TOSWTexture;
begin
  if FLibMaterial <> nil then
  begin
    Result := FLibMaterial.FMaterial.dep_004EF158;
    Exit;
  end;
  Result := dep_004EF158;
end;

{ 0x4EFD68 }
function TOSWMaterial.Sub_004EFD68: Integer;
begin
  if FLibMaterial <> nil then
  begin
    Result := Sub_004A6A5C(FLibMaterial.FMaterial.dep_004EF158.FTexWidth * FLibMaterial.FTextureScale.X);
    Exit;
  end;
  Result := dep_004EF158.FTexWidth;
end;

{ 0x4EFDA4 }
function TOSWMaterial.Sub_004EFDA4: Integer;
begin
  if FLibMaterial <> nil then
  begin
    Result := Sub_004A6A5C(FLibMaterial.FMaterial.dep_004EF158.FTexHeight * FLibMaterial.FTextureScale.Y);
    Exit;
  end;
  Result := dep_004EF158.FTexHeight;
end;

{ ---------------------------------------------------------------------------------------------- TOSWLibMaterial }

{ 0x4EFDE0 }
constructor TOSWLibMaterial.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  userList := TList.Create;
  FName := TOSWLibMaterials(ACollection).Sub_004F0C3C('LibMaterial');
  FNameHashKey := Sub_004F076C(FName);
  FMaterial := TOSWMaterial.Create(Self);
  FMaterial.dep_004EF158.FOnTextureNeeded := Sub_004F0A3C;
  FTextureOffset := TOSWCoordinates.Create(Self, NullHmgVector, csPoint);
  FTextureOffset.OnNotifyChange := Sub_004F0A34;
  FTextureScale := TOSWCoordinates.Create(Self, XYZHmgVector, csPoint);
  FTextureScale.OnNotifyChange := Sub_004F0A34;
  FTextureMatrixIsIdentity := True;
  FShaderTexEx := TOSWShaderTexEx.Create(Self);
  FRequested := False;
end;

{ 0x4EFF24 }
destructor TOSWLibMaterial.Destroy;
var
  i: Integer;
  obj: TObject;
begin
  dep_004F08C4(nil);
  dep_004F0888('');
  for i := 0 to userList.Count - 1 do
  begin
    obj := TObject(userList[i]);
    if obj is TOSWMaterial then
      TOSWMaterial(obj).Sub_004EF3FC
    else if obj is TOSWLibMaterial then
    begin
      TOSWLibMaterial(obj).libMatTexture2 := nil;
      TOSWLibMaterial(obj).FTexture2Name := '';
    end;
  end;
  userList.Free;
  FMaterial.Free;
  FTextureOffset.Free;
  FTextureScale.Free;
  FShaderTexEx.Free;
  inherited Destroy;
end;

{ 0x4EFFE8 }
procedure TOSWLibMaterial.Assign(Source: TPersistent);
begin
  if Source is TOSWLibMaterial then
  begin
    FName := TOSWLibMaterials(Collection).Sub_004F0C3C(TOSWLibMaterial(Source).FName);
    FNameHashKey := Sub_004F076C(FName);
    FMaterial.Assign(TOSWLibMaterial(Source).FMaterial);
    FTextureOffset.Assign(TOSWLibMaterial(Source).FTextureOffset);
    FTextureScale.Assign(TOSWLibMaterial(Source).FTextureScale);
    FTexture2Name := TOSWLibMaterial(Source).FTexture2Name;
    FShaderTexEx.Sub_004EEBE8(TOSWLibMaterial(Source).FShaderTexEx);
    Sub_004F09A8;
  end
  else
    inherited Assign(Source);
end;

{ 0x4F00B0: nil-safe }
procedure TOSWLibMaterial.Sub_004F00B0;
begin
  if Self = nil then Exit;
  FMaterial.Sub_004EF438;
end;

{ 0x4F00C0 }
procedure TOSWLibMaterial.Sub_004F00C0(var rci: TRenderContextInfo);
begin
  FMaterial.Sub_004EF554(rci);
end;

{ 0x4F00CC }
function TOSWLibMaterial.Sub_004F00CC(var rci: TRenderContextInfo): Boolean;
begin
  Result := False;
  FMaterial.Sub_004EF7A0(rci);
end;

{ 0x4F00DC }
procedure TOSWLibMaterial.Sub_004F00DC(var rci: TRenderContextInfo);
var
  multitextured: Boolean;
begin
  Sub_004BE880;
  if FShader <> nil then
    case FShader.FShaderStyle of
      ssHighLevel:
        FShader.Sub_004EB760(rci, Self);
      ssReplace:
        begin
          FShader.Sub_004EB760(rci, Self);
          Sub_004BE8A8;
          Exit;
        end;
    end;
  if (FTexture2Name <> '') and GL_ARB_multitexture and not vSecondTextureUnitForbidden then
  begin
    if libMatTexture2 = nil then
    begin
      libMatTexture2 := TOSWLibMaterials(Collection).Sub_004F0D48(FTexture2Name);
      if libMatTexture2 <> nil then
        libMatTexture2.Sub_004F0534(Self)
      else
        FTexture2Name := '';
    end;
    multitextured := (libMatTexture2 <> nil) and not libMatTexture2.FMaterial.dep_004EF158.FDisabled;
  end
  else
    multitextured := False;
  if not multitextured then
  begin
    if not FMaterial.dep_004EF158.FDisabled and not FTextureMatrixIsIdentity then
      StateCache(rci).Sub_0088F8F0(FTextureMatrix);
    FMaterial.Sub_004EF810(rci);
  end
  else
  begin
    if not FTextureMatrixIsIdentity then
      StateCache(rci).Sub_0088F8F0(FTextureMatrix);
    FMaterial.Sub_004EF810(rci);
    libMatTexture2.FMaterial.dep_004EF158.Sub_004ECBB8(rci, libMatTexture2);
    if not FMaterial.dep_004EF158.FDisabled and (FMaterial.dep_004EF158.FMappingMode = tmmUser) then
    begin
      if libMatTexture2.FMaterial.dep_004EF158.FMappingMode = tmmUser then
        Sub_004BEC98
      else
        Sub_004BEB0C;
    end
    else
    begin
      if libMatTexture2.FMaterial.dep_004EF158.FMappingMode = tmmUser then
        Sub_004BEBC8
      else
        Sub_004BEB0C;
    end;
  end;
  if FShader <> nil then
    case FShader.FShaderStyle of
      ssLowLevel:
        FShader.Sub_004EB760(rci, Self);
    end;
  Sub_004BE8A8;
end;

procedure TOSWLibMaterial.Apply(var rci: TRenderContextInfo);
begin
  Sub_004F00DC(rci);
end;

{ 0x4F025C }
function TOSWLibMaterial.Sub_004F025C(var rci: TRenderContextInfo): Boolean;
begin
  Result := False;
  if FShader <> nil then
    case FShader.FShaderStyle of
      ssLowLevel:
        Result := FShader.Sub_004EB794(rci);
      ssReplace:
        begin
          Result := FShader.Sub_004EB794(rci);
          Exit;
        end;
    end;
  if not Result then
  begin
    if (libMatTexture2 <> nil) and not vSecondTextureUnitForbidden then
    begin
      libMatTexture2.FMaterial.dep_004EF158.Sub_004ECBC8(rci, libMatTexture2);
      Sub_004BEB0C;
    end;
    FMaterial.Sub_004EFAFC(rci);
    if not FMaterial.dep_004EF158.FDisabled and not FTextureMatrixIsIdentity then
      StateCache(rci).Sub_0088F940;
    if FShader <> nil then
      case FShader.FShaderStyle of
        ssHighLevel:
          Result := FShader.Sub_004EB794(rci);
      end;
  end;
end;

function TOSWLibMaterial.UnApply(var rci: TRenderContextInfo): Boolean;
begin
  Result := Sub_004F025C(rci);
end;

{ 0x4F0304 }
procedure TOSWLibMaterial.Sub_004F0304(var rci: TRenderContextInfo; const TextureMatrix: TMatrix);
var
  multitextured: Boolean;
begin
  Sub_004BE880;
  if FShader <> nil then
    case FShader.FShaderStyle of
      ssHighLevel:
        FShader.Sub_004EB760(rci, Self);
      ssReplace:
        begin
          FShader.Sub_004EB760(rci, Self);
          Sub_004BE8A8;
          Exit;
        end;
    end;
  if (FTexture2Name <> '') and GL_ARB_multitexture and not vSecondTextureUnitForbidden then
  begin
    if libMatTexture2 = nil then
    begin
      libMatTexture2 := TOSWLibMaterials(Collection).Sub_004F0D48(FTexture2Name);
      if libMatTexture2 <> nil then
        libMatTexture2.Sub_004F0534(Self)
      else
        FTexture2Name := '';
    end;
    multitextured := (libMatTexture2 <> nil) and not libMatTexture2.FMaterial.dep_004EF158.FDisabled;
  end
  else
    multitextured := False;
  if not multitextured then
  begin
    if not FMaterial.dep_004EF158.FDisabled then
      StateCache(rci).Sub_0088F8F0(TextureMatrix);
    FMaterial.Sub_004EF810(rci);
  end
  else
  begin
    StateCache(rci).Sub_0088F8F0(TextureMatrix);
    FMaterial.Sub_004EF810(rci);
    libMatTexture2.FMaterial.dep_004EF158.Sub_004ECBB8(rci, libMatTexture2);
    if not FMaterial.dep_004EF158.FDisabled and (FMaterial.dep_004EF158.FMappingMode = tmmUser) then
    begin
      if libMatTexture2.FMaterial.dep_004EF158.FMappingMode = tmmUser then
        Sub_004BEC98
      else
        Sub_004BEB0C;
    end
    else
    begin
      if libMatTexture2.FMaterial.dep_004EF158.FMappingMode = tmmUser then
        Sub_004BEBC8
      else
        Sub_004BEB0C;
    end;
  end;
  if FShader <> nil then
    case FShader.FShaderStyle of
      ssLowLevel:
        FShader.Sub_004EB760(rci, Self);
    end;
  Sub_004BE8A8;
end;

{ 0x4F047C }
function TOSWLibMaterial.Sub_004F047C(var rci: TRenderContextInfo): Boolean;
begin
  Result := False;
  if FShader <> nil then
    case FShader.FShaderStyle of
      ssLowLevel:
        Result := FShader.Sub_004EB794(rci);
      ssReplace:
        begin
          Result := FShader.Sub_004EB794(rci);
          Exit;
        end;
    end;
  if not Result then
  begin
    if (libMatTexture2 <> nil) and not vSecondTextureUnitForbidden then
    begin
      libMatTexture2.FMaterial.dep_004EF158.Sub_004ECBC8(rci, libMatTexture2);
      Sub_004BEB0C;
    end;
    FMaterial.Sub_004EFAFC(rci);
    if not FMaterial.dep_004EF158.FDisabled then
      StateCache(rci).Sub_0088F940;
    if FShader <> nil then
      case FShader.FShaderStyle of
        ssHighLevel:
          Result := FShader.Sub_004EB794(rci);
      end;
  end;
end;

{ 0x4F051C }
procedure TOSWLibMaterial.Sub_004F051C(Obj: TObject);
begin
  userList.Add(Obj);
end;

{ 0x4F0528 }
procedure TOSWLibMaterial.Sub_004F0528(Obj: TObject);
begin
  userList.Remove(Obj);
end;

{ 0x4F0534 }
procedure TOSWLibMaterial.Sub_004F0534(LibMat: TOSWLibMaterial);
begin
  userList.Add(LibMat);
end;

{ 0x4F0540 }
procedure TOSWLibMaterial.Sub_004F0540(LibMat: TOSWLibMaterial);
begin
  userList.Remove(LibMat);
end;

{ 0x4F054C }
procedure TOSWLibMaterial.Sub_004F054C;
var
  i: Integer;
  obj: TObject;
begin
  if notifying then Exit;
  notifying := True;
  try
    for i := 0 to userList.Count - 1 do
    begin
      obj := TObject(userList[i]);
      if obj is TOSWUpdateAbleObject then
        TOSWUpdateAbleObject(userList[i]).Sub_008907BC(Self)
      else if obj is TOSWUpdateAbleComponent then
        TOSWUpdateAbleComponent(userList[i]).Sub_00890854(Self)
      else
        TOSWLibMaterial(userList[i]).Sub_004F054C;
    end;
  finally
    notifying := False;
  end;
end;

procedure TOSWLibMaterial.NotifyUsers;
begin
  Sub_004F054C;
end;

{ 0x4F0620 }
procedure TOSWLibMaterial.Sub_004F0620;
var
  i: Integer;
  obj: TObject;
begin
  if notifying then Exit;
  notifying := True;
  try
    for i := 0 to userList.Count - 1 do
    begin
      obj := TObject(userList[i]);
      if obj is TOSWMaterial then
        TOSWMaterial(userList[i]).Sub_004EFCD4(Self)
      else if obj is TOSWLibMaterial then
        TOSWLibMaterial(userList[i]).Sub_004F0620
      else if obj is TOSWUpdateAbleObject then
        TOSWUpdateAbleObject(userList[i]).Sub_008907BC(Self)
      else if obj is TOSWUpdateAbleComponent then
        TOSWUpdateAbleComponent(userList[i]).Sub_00890854(Self);
    end;
  finally
    notifying := False;
  end;
end;

{ 0x4F0738 }
function TOSWLibMaterial.GetDisplayName: String;
begin
  Result := FName;
end;

{ 0x4F074C }
procedure TOSWLibMaterial.Sub_004F074C;
begin
  Sub_004F09A8;
  FMaterial.Sub_004EF41C;
  FShaderTexEx.Sub_004EED6C;
end;

{ 0x4F076C }
{$PUSH}{$Q-}{$R-} { the hash wraps as in the original }
class function TOSWLibMaterial.Sub_004F076C(const AName: String): Integer;
var
  i, n: Integer;
begin
  n := Length(AName);
  Result := n;
  for i := 1 to n do
    Result := (Result shl 1) + Byte(AName[i]);
end;
{$POP}

{ 0x4F0798 }
procedure TOSWLibMaterial.dep_004F0798(Value: String);
begin
  if Value <> FName then
  begin
    if not (csLoading in TComponent(TOSWLibMaterials(Collection).Owner).ComponentState) then
    begin
      if TOSWLibMaterials(Collection).Sub_004F0D48(Value) <> Self then
        FName := TOSWLibMaterials(Collection).Sub_004F0C3C(Value)
      else
        FName := Value;
    end
    else
      FName := Value;
    FNameHashKey := Sub_004F076C(FName);
  end;
end;

procedure TOSWLibMaterial.SetName(const Value: String);
begin
  dep_004F0798(Value);
end;

{ 0x4F0840 }
procedure TOSWLibMaterial.dep_004F0840(Value: TOSWMaterial);
begin
  FMaterial.Assign(Value);
end;

{ 0x4F0850 }
procedure TOSWLibMaterial.dep_004F0850(Value: TOSWCoordinates);
begin
  FTextureOffset.Sub_00890CD0(Value.AsVector);
  Sub_004F09A8;
end;

{ 0x4F086C }
procedure TOSWLibMaterial.dep_004F086C(Value: TOSWCoordinates);
begin
  FTextureScale.Sub_00890CD0(Value.AsVector);
  Sub_004F09A8;
end;

{ 0x4F0888 }
procedure TOSWLibMaterial.dep_004F0888(Value: String);
begin
  if Value <> FTexture2Name then
  begin
    if libMatTexture2 <> nil then
    begin
      libMatTexture2.Sub_004F0540(Self);
      libMatTexture2 := nil;
    end;
    FTexture2Name := Value;
    Sub_004F054C;
  end;
end;

{ 0x4F08C4 }
procedure TOSWLibMaterial.dep_004F08C4(Value: TOSWShader);
begin
  if Value <> FShader then
  begin
    if FShader <> nil then
      FShader.Sub_004EB834(Self);
    FShader := Value;
    if FShader <> nil then
      FShader.Sub_004EB810(Self);
    Sub_004F054C;
  end;
end;

{ 0x4F08F8 }
procedure TOSWLibMaterial.dep_004F08F8(Value: Boolean);
begin
  if FRequested <> Value then
  begin
    FRequested := Value;
    FShaderTexEx.Sub_004EEB40(Value);
  end;
end;

{ 0x4F090C }
function TOSWLibMaterial.dep_004F090C: TOSWLibMaterial;
begin
  if (FTexture2Name <> '') and GL_ARB_multitexture and (libMatTexture2 = nil) then
  begin
    libMatTexture2 := TOSWLibMaterials(Collection).Sub_004F0D48(FTexture2Name);
    if libMatTexture2 <> nil then
      libMatTexture2.Sub_004F0534(Self)
    else
      FTexture2Name := '';
  end;
  Result := libMatTexture2;
end;

function TOSWLibMaterial.GetLibMaterial2: TOSWLibMaterial;
begin
  Result := dep_004F090C;
end;

{ 0x4F0954 }
procedure TOSWLibMaterial.dep_004F0954(Value: TOSWLibMaterial);
begin
  if libMatTexture2 <> Value then
  begin
    if libMatTexture2 <> nil then
    begin
      libMatTexture2.Sub_004F0540(Self);
      libMatTexture2 := nil;
    end;
    if Value <> nil then
    begin
      FTexture2Name := Value.FName;
      libMatTexture2 := Value;
      libMatTexture2.Sub_004F0534(Self);
    end
    else
    begin
      FTexture2Name := '';
      libMatTexture2 := nil;
    end;
    Sub_004F054C;
  end;
end;

{ 0x4F09A8 }
procedure TOSWLibMaterial.Sub_004F09A8;
begin
  if FTextureOffset.Sub_00890C04(NullHmgVector) and FTextureScale.Sub_00890C04(XYZHmgVector) then
    FTextureMatrixIsIdentity := True
  else
  begin
    FTextureMatrixIsIdentity := False;
    FTextureMatrix := Sub_004A3E30(FTextureScale.AsVector, FTextureOffset.AsVector);
  end;
  Sub_004F054C;
end;

{ 0x4F0A0C }
procedure TOSWLibMaterial.Sub_004F0A0C;
var
  libMat: TOSWLibMaterial;
begin
  FMaterial.Sub_004EFD18;
  if FTexture2Name <> '' then
  begin
    libMat := TOSWLibMaterials(Collection).Sub_004F0D48(FTexture2Name);
    if libMat <> nil then
      libMat.Sub_004F0A0C;
  end;
end;

{ 0x4F0A34 }
procedure TOSWLibMaterial.Sub_004F0A34(Sender: TObject);
begin
  Sub_004F09A8;
end;

{ 0x4F0A3C }
procedure TOSWLibMaterial.Sub_004F0A3C(Sender: TObject; var textureFileName: String);
var
  mLib: TOSWMaterialLibrary;
  i: Integer;
  tryName: String;
begin
  mLib := TOSWMaterialLibrary((Collection as TOSWLibMaterials).Owner);
  if (mLib <> nil) and Assigned(mLib.FOnTextureNeeded) then
    mLib.FOnTextureNeeded(mLib, textureFileName);
  { if a ':' is present, or if it starts with a '\', consider it as an absolute path }
  if (Pos(':', textureFileName) > 0) or (Copy(textureFileName, 1, 1) = '\') then Exit;
  { ok, not an absolute path, try given paths }
  with mLib do
    if FTexturePathList <> nil then
      for i := 0 to FTexturePathList.Count - 1 do
      begin
        tryName := Sub_004E993C(FTexturePathList[i]) + textureFileName;
        if Sub_004C3618(tryName) then
        begin
          textureFileName := tryName;
          Break;
        end;
      end;
end;

{ ---------------------------------------------------------------------------------------------- TOSWLibMaterials }

{ 0x4F0B74 }
constructor TOSWLibMaterials.Create(AOwner: TComponent);
begin
  inherited Create(AOwner, TOSWLibMaterial);
end;

{ 0x4F0BB0 }
procedure TOSWLibMaterials.Sub_004F0BB0;
var
  i: Integer;
begin
  for i := 0 to Count - 1 do
    Sub_004F0BE4(i).Sub_004F074C;
end;

{ 0x4F0BDC }
procedure TOSWLibMaterials.Sub_004F0BDC(Index: Integer; const Value: TOSWLibMaterial);
begin
  inherited SetItem(Index, Value);
end;

{ 0x4F0BE4 }
function TOSWLibMaterials.Sub_004F0BE4(Index: Integer): TOSWLibMaterial;
begin
  Result := TOSWLibMaterial(inherited GetItem(Index));
end;

{ 0x4F0BF8 }
procedure TOSWLibMaterials.Sub_004F0BF8;
var
  i: Integer;
begin
  for i := 0 to Count - 1 do
    Sub_004F0BE4(i).Sub_004F0A0C;
end;

{ 0x4F0C24 }
function TOSWLibMaterials.Sub_004F0C24: TOSWLibMaterial;
begin
  Result := (inherited Add) as TOSWLibMaterial;
end;

function TOSWLibMaterials.Add: TOSWLibMaterial;
begin
  Result := Sub_004F0C24;
end;

{ 0x4F0C3C }
function TOSWLibMaterials.Sub_004F0C3C(const NameRoot: String): String;
var
  i: Integer;
begin
  Result := NameRoot;
  i := 1;
  while Sub_004F0D48(Result) <> nil do
  begin
    Result := NameRoot + IntToStr(i);
    Inc(i);
  end;
end;

{ 0x4F0CBC }
procedure TOSWLibMaterials.Sub_004F0CBC(const AName: String; var Index: Integer; var Item: TOSWLibMaterial);
var
  hk, i: Integer;
  lm: TOSWLibMaterial;
begin
  hk := TOSWLibMaterial.Sub_004F076C(AName);
  for i := 0 to Count - 1 do
  begin
    lm := TOSWLibMaterial(inherited GetItem(i));
    if (lm.FNameHashKey = hk) and (lm.FName = AName) then
    begin
      Index := i;
      Item := lm;
      Item.dep_004F08F8(True);
      Exit;
    end;
  end;
  Index := -1;
  Item := nil;
end;

{ 0x4F0D48 }
function TOSWLibMaterials.Sub_004F0D48(const AName: String): TOSWLibMaterial;
var
  i, hk: Integer;
  lm: TOSWLibMaterial;
begin
  hk := TOSWLibMaterial.Sub_004F076C(AName);
  for i := 0 to Count - 1 do
  begin
    lm := TOSWLibMaterial(inherited GetItem(i));
    if (lm.FNameHashKey = hk) and (lm.FName = AName) then
    begin
      Result := lm;
      Result.dep_004F08F8(True);
      Exit;
    end;
  end;
  Result := nil;
end;

function TOSWLibMaterials.GetLibMaterialByName(const AName: String): TOSWLibMaterial;
begin
  Result := Sub_004F0D48(AName);
end;

{ 0x4F0DB4 }
function TOSWLibMaterials.Sub_004F0DB4(const AName: String): Integer;
var
  lm: TOSWLibMaterial;
begin
  lm := Sub_004F0D48(AName);
  if Assigned(lm) then
    Result := lm.Index
  else
    Result := -1;
end;

{ 0x4F0DC8 }
procedure TOSWLibMaterials.Sub_004F0DC8;
var
  i: Integer;
begin
  for i := 0 to Count - 1 do
    TOSWLibMaterial(inherited GetItem(i)).Sub_004F00B0;
end;

{ ---------------------------------------------------------------------------------------------- TOSWMaterialLibrary }

{ 0x4F0DF4 }
constructor TOSWMaterialLibrary.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FMaterials := TOSWLibMaterials.Create(Self);
end;

{ 0x4F0E3C }
destructor TOSWMaterialLibrary.Destroy;
begin
  FTexturePathList.Free;
  FMaterials.Free;
  FMaterials := nil;
  inherited Destroy;
end;

{ 0x4F0E78 }
procedure TOSWMaterialLibrary.Sub_004F0E78;
begin
  if FMaterials <> nil then
    FMaterials.Sub_004F0BF8;
end;

{ 0x4F0E88 }
procedure TOSWMaterialLibrary.Loaded;
begin
  FMaterials.Sub_004F0BB0;
  inherited Loaded;
end;

{ 0x4F0E9C }
procedure TOSWMaterialLibrary.dep_004F0E9C(Value: TOSWTextureLibrary);
var
  i: Integer;
begin
  FTextureLibrary := Value;
  for i := FMaterials.Count - 1 downto 0 do
    FMaterials.Sub_004F0BE4(i).FMaterial.dep_004EF1B0(Value);
end;

{ 0x4F0ED4 }
procedure TOSWMaterialLibrary.dep_004F0ED4(Value: TOSWLibMaterials);
begin
  FMaterials.Assign(Value);
end;

{ 0x4F0EE4 }
function TOSWMaterialLibrary.dep_004F0EE4: Boolean;
begin
  Result := (FMaterials.Count > 0);
end;

{ 0x4F0FAC (with the nested AddCurrent 0x4F0EF8) }
procedure TOSWMaterialLibrary.dep_004F0FAC(Value: String);
var
  i, lp: Integer;

  procedure AddCurrent;
  var
    buf: String;
  begin
    buf := Trim(Copy(Value, lp + 1, i - lp - 1));
    if Length(buf) > 0 then
    begin
      if buf[Length(buf)] <> '\' then
        buf := buf + '\';
      FTexturePathList.Add(buf);
    end;
  end;

begin
  FTexturePathList.Free;
  FTexturePathList := nil;
  FTexturePaths := Value;
  if Value <> '' then
  begin
    FTexturePathList := TStringList.Create;
    lp := 0;
    for i := 1 to Length(Value) do
    begin
      if Value[i] = ';' then
      begin
        AddCurrent;
        lp := i;
      end;
    end;
    i := Length(Value) + 1;
    AddCurrent;
  end;
end;

{ 0x4F1044: archive version 2 (the game's material library stream format) }
procedure TOSWMaterialLibrary.Sub_004F1044(writer: TVirtualWriter);
var
  i, j: Integer;
  libMat: TOSWLibMaterial;
  tex: TOSWTexture;
  img: TOSWTextureImage;
  pim: TOSWPersistentImage;
  ss: TStringStream;
  bmp: TBitmap;
  texExItem: TOSWTextureExItem;
  opts: TMaterialOptions;
begin
  with writer do
  begin
    WriteInteger(2);
    WriteInteger(FMaterials.Count);
    for i := 0 to FMaterials.Count - 1 do
    begin
      { version 0 }
      libMat := FMaterials.Sub_004F0BE4(i);
      WriteString(libMat.FName);
      tex := libMat.FMaterial.dep_004EF158;
      img := tex.FImage;
      pim := TOSWPersistentImage(img);
      if tex.Sub_004EC1A4 and (img is TOSWPersistentImage) and (pim.Picture.Graphic <> nil) then
      begin
        WriteBoolean(True);
        ss := TStringStream.Create('');
        try
          bmp := TBitmap.Create;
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
      end
      else
        WriteBoolean(False);
      with libMat.FMaterial.FFrontProperties do
      begin
        Write(FAmbient.Sub_004E9BEC^, SizeOf(Single) * 3);
        Write(FDiffuse.Sub_004E9BEC^, SizeOf(Single) * 4);
        Write(FEmission.Sub_004E9BEC^, SizeOf(Single) * 3);
        Write(FSpecular.Sub_004E9BEC^, SizeOf(Single) * 3);
      end;
      { version 1 }
      with libMat.FMaterial.FFrontProperties do
      begin
        Write(FShininess, 1);
        WriteInteger(Integer(FPolygonMode));
      end;
      with libMat.FMaterial.dep_004EF108 do
      begin
        Write(FAmbient.Sub_004E9BEC^, SizeOf(Single) * 3);
        Write(FDiffuse.Sub_004E9BEC^, SizeOf(Single) * 4);
        Write(FEmission.Sub_004E9BEC^, SizeOf(Single) * 3);
        Write(FSpecular.Sub_004E9BEC^, SizeOf(Single) * 3);
        Write(FShininess, 1);
        WriteInteger(Integer(FPolygonMode));
      end;
      WriteInteger(Integer(libMat.FMaterial.FBlendingMode));
      WriteInteger(1);   { SizeOf(TMaterialOptions) of the game }
      opts := libMat.FMaterial.FMaterialOptions;
      Write(opts, 1);
      Write(libMat.FTextureOffset.Sub_00890CCC^, SizeOf(Single) * 3);
      Write(libMat.FTextureScale.Sub_00890CCC^, SizeOf(Single) * 3);
      WriteString(libMat.FTexture2Name);
      { version 2 }
      WriteInteger(libMat.FMaterial.dep_004EF398.Count);
      for j := 0 to libMat.FMaterial.dep_004EF398.Count - 1 do
      begin
        texExItem := libMat.FMaterial.dep_004EF398.Sub_004EE808(j);
        img := texExItem.FTexture.FImage;
        pim := TOSWPersistentImage(img);
        if texExItem.FTexture.Sub_004EC1A4 and (img is TOSWPersistentImage) and (pim.Picture.Graphic <> nil) then
        begin
          WriteBoolean(True);
          ss := TStringStream.Create('');
          try
            bmp := TBitmap.Create;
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
        end
        else
          WriteBoolean(False);
        WriteInteger(texExItem.FTextureIndex);
        Write(texExItem.FTextureOffset.Sub_00890CCC^, SizeOf(Single) * 3);
        Write(texExItem.FTextureScale.Sub_00890CCC^, SizeOf(Single) * 3);
      end;
    end;
  end;
end;

{ 0x4F14E8 }
procedure TOSWMaterialLibrary.Sub_004F14E8(reader: TVirtualReader);
var
  archiveVersion: Integer;
  libMat: TOSWLibMaterial;
  i, n, size, tex, texCount: Integer;
  name: String;
  ss: TStringStream;
  bmp: TBitmap;
  texExItem: TOSWTextureExItem;
  b: Byte;
begin
  archiveVersion := reader.ReadInteger;
  if (archiveVersion >= 0) and (archiveVersion <= 2) then
    with reader do
    begin
      if not FDoNotClearMaterialsOnLoad then
        FMaterials.Clear;
      n := ReadInteger;
      for i := 0 to n - 1 do
      begin
        { version 0 }
        name := ReadString;
        if FDoNotClearMaterialsOnLoad then
          libMat := Sub_004F20B4(name)
        else
          libMat := nil;
        if ReadBoolean then
        begin
          ss := TStringStream.Create(ReadString);
          try
            bmp := TBitmap.Create;
            try
              bmp.LoadFromStream(ss);
              if libMat = nil then
                libMat := Sub_004F205C(name, bmp)
              else
                libMat.FMaterial.dep_004EF158.FImage.Assign(bmp);
            finally
              bmp.Free;
            end;
          finally
            ss.Free;
          end;
        end
        else
        begin
          if libMat = nil then
          begin
            libMat := FMaterials.Sub_004F0C24;
            libMat.dep_004F0798(name);
          end;
        end;
        with libMat.FMaterial.FFrontProperties do
        begin
          Read(FAmbient.Sub_004E9BEC^, SizeOf(Single) * 3);
          Read(FDiffuse.Sub_004E9BEC^, SizeOf(Single) * 4);
          Read(FEmission.Sub_004E9BEC^, SizeOf(Single) * 3);
          Read(FSpecular.Sub_004E9BEC^, SizeOf(Single) * 3);
        end;
        { version 1 }
        if archiveVersion >= 1 then
        begin
          with libMat.FMaterial.FFrontProperties do
          begin
            Read(b, 1);
            FShininess := b;
            dep_004EA058(TPolygonMode(ReadInteger));
          end;
          with libMat.FMaterial.dep_004EF108 do
          begin
            Read(FAmbient.Sub_004E9BEC^, SizeOf(Single) * 3);
            Read(FDiffuse.Sub_004E9BEC^, SizeOf(Single) * 4);
            Read(FEmission.Sub_004E9BEC^, SizeOf(Single) * 3);
            Read(FSpecular.Sub_004E9BEC^, SizeOf(Single) * 3);
            Read(b, 1);
            FShininess := b;
            dep_004EA058(TPolygonMode(ReadInteger));
          end;
          libMat.FMaterial.dep_004EF134(TBlendingMode(ReadInteger));
          size := ReadInteger;
          { PORT: 0x4F17BE reads size bytes over the 1-byte option set (+40): a size above 1 writes past it, over
            the face culling and the library material. The port reads the set from the first byte and skips the
            others in the stream; a size of 1 (what the game writes) is read as before }
          if size > SizeOf(libMat.FMaterial.FMaterialOptions) then
          begin
            Read(libMat.FMaterial.FMaterialOptions, SizeOf(libMat.FMaterial.FMaterialOptions));
            for tex := SizeOf(libMat.FMaterial.FMaterialOptions) + 1 to size do
              Read(b, 1);
          end
          else
            Read(libMat.FMaterial.FMaterialOptions, size);
          Read(libMat.FTextureOffset.Sub_00890CCC^, SizeOf(Single) * 3);
          Read(libMat.FTextureScale.Sub_00890CCC^, SizeOf(Single) * 3);
          libMat.dep_004F0888(ReadString);
        end;
        { version 2 }
        if archiveVersion >= 2 then
        begin
          texCount := ReadInteger;
          for tex := 0 to texCount - 1 do
          begin
            texExItem := libMat.FMaterial.dep_004EF398.Sub_004EE7CC;
            if ReadBoolean then
            begin
              ss := TStringStream.Create(ReadString);
              bmp := TBitmap.Create;
              try
                bmp.LoadFromStream(ss);
                texExItem.FTexture.FImage.Assign(bmp);
                texExItem.FTexture.Sub_004EC198(True);
              finally
                bmp.Free;
                ss.Free;
              end;
            end;
            texExItem.dep_004EE610(ReadInteger);
            Read(texExItem.FTextureOffset.Sub_00890CCC^, SizeOf(Single) * 3);
            Read(texExItem.FTextureScale.Sub_00890CCC^, SizeOf(Single) * 3);
          end;
        end;
      end;
    end
  else
    Sub_0089D4AC(Self.ClassType, archiveVersion);
end;

{ 0x4F1970 }
procedure TOSWMaterialLibrary.Sub_004F1970(aStream: TStream);
var
  wr: TBinaryWriter;
begin
  wr := TBinaryWriter.Create(aStream);
  try
    Sub_004F1044(wr);
  finally
    wr.Free;
  end;
end;

procedure TOSWMaterialLibrary.SaveToStream(aStream: TStream);
begin
  Sub_004F1970(aStream);
end;

{ 0x4F19C4 }
procedure TOSWMaterialLibrary.Sub_004F19C4(aStream: TStream);
var
  rd: TBinaryReader;
begin
  rd := TBinaryReader.Create(aStream);
  try
    Sub_004F14E8(rd);
  finally
    rd.Free;
  end;
end;

procedure TOSWMaterialLibrary.LoadFromStream(aStream: TStream);
begin
  Sub_004F19C4(aStream);
end;

{ 0x4F1A18 }
procedure TOSWMaterialLibrary.Sub_004F1A18;
var
  i: Integer;
begin
  for i := FMaterials.Count - 1 downto 0 do
    if (FMaterials.Sub_004F0BE4(i).FMaterial.FTexture <> nil)
      and FMaterials.Sub_004F0BE4(i).FMaterial.FTexture.Sub_004ED140 then
      FMaterials.Sub_004F0BE4(i).FMaterial.FTexture.Sub_004ED22C;
end;

{ 0x4F1A78: the second texture material is created under the name of the material itself }
procedure TOSWMaterialLibrary.Sub_004F1A78(const AFileName: String);
var
  doc: TOSWParserEx;
  N, M: TOSWParserStruct;
  S, matName, libName: AnsiString;
  i, V, W, H: Integer;
  libMat, libMat2: TOSWLibMaterial;
  R: TVector;
begin
  FMaterials.Clear;
  doc := TOSWParserEx.Create;
  doc.Sub_008990CC(AFileName);
  for i := 0 to doc.Sub_0089909C - 1 do
  begin
    matName := '';
    libName := '';
    N := doc.Sub_008990A4(i);
    N := N.Sub_008959F8('Material');
    if N.Sub_00895F6C(matName, 'Name') then
    begin
      N.Sub_00895F6C(libName, 'Texture.Image');
      libMat := Sub_004F20B4(matName);
      if libMat = nil then
        libMat := Sub_004F1EF4(matName, libName, False)
      else
        libMat.FMaterial.dep_004EF158.FImage.LoadFromFile(libName);
      libMat.dep_004F08F8(False);
      libMat.FMaterial.Sub_004EEE8C(N);
      R := NullHmgVector;
      N.Sub_00896550(R, 'TextureOffset', 3);
      libMat.FTextureOffset.Sub_00890CD0(R);
      R := XYZWHmgVector;
      N.Sub_00896550(R, 'TextureScale', 3);
      libMat.FTextureScale.Sub_00890CD0(R);
      if N.Sub_0089847C('TextureCoord') then
      begin
        M := N.Sub_008959F8('TextureCoord');
        W := M.Sub_00896A8C('ImageW', 0);
        H := M.Sub_00896A8C('ImageH', 0);
        libMat.FTextureOffset.Sub_00890D34(0, M.Sub_00896A8C('CoordX', 0) / W);
        libMat.FTextureOffset.Sub_00890D34(1, 1 - M.Sub_00896A8C('CoordY', 0) / H);
        libMat.FTextureScale.Sub_00890D34(0, M.Sub_00896A8C('CoordW', 0) / W);
        libMat.FTextureScale.Sub_00890D34(1, M.Sub_00896A8C('CoordH', 0) / H);
      end;
      V := 0;
      N.Sub_00895E58(V, 'Tag');
      libMat.FTag := V;
      S := '[nil]';
      N.Sub_00895F6C(S, 'Texture2Name');
      if (S <> '') and not SameText(S, '[nil]') and not SameText(S, 'null') then
      begin
        libMat2 := Sub_004F20B4(S);
        if libMat2 = nil then
          libMat2 := Sub_004F1EF4(matName, '', False);
        libMat.dep_004F0888(S);
        libMat2.dep_004F08F8(False);
      end;
      libMat.FShaderTexEx.Sub_004EED04(N.Sub_008959F8('ShaderTexEx'));
    end;
  end;
  doc.Free;
end;

{ 0x4F1EF4 }
function TOSWMaterialLibrary.Sub_004F1EF4(const AName, AFileName: String; persistent: Boolean): TOSWLibMaterial;
var
  texture: TOSWTexture;
begin
  Result := FMaterials.Sub_004F0C24;
  Result.dep_004F0798(AName);
  texture := Result.FMaterial.dep_004EF158;
  texture.dep_004EC104(miLinearMipmapLinear);
  texture.dep_004EC0F4(maLinear);
  texture.dep_004EC114(tmModulate);
  texture.dep_004EC124(False);
  if persistent then
  begin
    texture.dep_004EBF9C(TOSWPersistentImage.ClassName);
    if AFileName <> '' then
      texture.FImage.LoadFromFile(AFileName);
  end
  else if Sub_0088D984(AFileName) then
  begin
    texture.dep_004EBF9C(TOSWDDSImage.ClassName);
    TOSWDDSImage(texture.FImage).SetDDSFileName(AFileName);
  end
  else
  begin
    texture.dep_004EBF9C(TOSWPicFileImage.ClassName);
    TOSWPicFileImage(texture.FImage).SetPictureFileName(AFileName);
  end;
end;

{ 0x4F205C }
function TOSWMaterialLibrary.Sub_004F205C(const AName: String; graphic: TGraphic): TOSWLibMaterial;
var
  texture: TOSWTexture;
begin
  Result := FMaterials.Sub_004F0C24;
  Result.dep_004F0798(AName);
  texture := Result.FMaterial.dep_004EF158;
  texture.dep_004EC104(miLinearMipmapLinear);
  texture.dep_004EC0F4(maLinear);
  texture.dep_004EC114(tmModulate);
  texture.dep_004EC124(False);
  texture.FImage.Assign(graphic);
end;

{ 0x4F20B4: nil-safe }
function TOSWMaterialLibrary.Sub_004F20B4(const AName: String): TOSWLibMaterial;
begin
  if Self <> nil then
    Result := FMaterials.Sub_004F0D48(AName)
  else
    Result := nil;
end;

function TOSWMaterialLibrary.LibMaterialByName(const AName: String): TOSWLibMaterial;
begin
  Result := Sub_004F20B4(AName);
end;

{ ---------------------------------------------------------------------------------------------- TOSWFloatDataImage }

{ 0x4F2138 }
constructor TOSWFloatDataImage.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner);
  FWidth := 256;
  FHeight := 256;
end;

{ 0x4F217C }
destructor TOSWFloatDataImage.Destroy;
begin
  ReleaseBitmap32;
  inherited Destroy;
end;

{ 0x4F21A8 }
procedure TOSWFloatDataImage.Assign(Source: TPersistent);
begin
  if Source <> nil then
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

{ 0x4F21F4 }
procedure TOSWFloatDataImage.SetWidth(Value: Integer);
begin
  if Value <> FWidth then
  begin
    FWidth := Value;
    if FWidth < 1 then FWidth := 1;
    Invalidate;
  end;
end;

{ 0x4F2210 }
function TOSWFloatDataImage.GetWidth: Integer;
begin
  Result := FWidth;
end;

{ 0x4F2214 }
procedure TOSWFloatDataImage.SetHeight(Value: Integer);
begin
  if Value <> FHeight then
  begin
    FHeight := Value;
    if FHeight < 1 then FHeight := 1;
    Invalidate;
  end;
end;

{ 0x4F2230 }
function TOSWFloatDataImage.GetHeight: Integer;
begin
  Result := FHeight;
end;

{ 0x4F2234 }
function TOSWFloatDataImage.GetBitmap32(target: Cardinal): TOSWBitmap32;
begin
  if not Assigned(FBitmap) then
  begin
    FBitmap := TOSWBitmap32.Create;
    FBitmap.Sub_004C26F8(FWidth);
    FBitmap.Sub_004C272C(FHeight);
  end;
  Result := FBitmap;
end;

{ 0x4F226C }
procedure TOSWFloatDataImage.ReleaseBitmap32;
begin
  if Assigned(FBitmap) then
  begin
    FBitmap.Free;
    FBitmap := nil;
  end;
end;

{ 0x4F2284 }
procedure TOSWFloatDataImage.SaveToFile(const FileName: String);
begin
  Sub_0089A704(FileName, '[FloatDataImage]'#13#10'Width=' + IntToStr(GetWidth) + #13#10'Height='
    + IntToStr(GetHeight));
end;

{ 0x4F2348 }
procedure TOSWFloatDataImage.LoadFromFile(const FileName: String);
var
  sl: TStringList;
  buf: String;
  fs: TStream;
begin
  buf := FileName;
  if Assigned(FOnTextureNeeded) then
    FOnTextureNeeded(Self, buf);
  if Sub_004C3618(buf) then
  begin
    sl := TStringList.Create;
    fs := Sub_004C32FC(buf, $40, False);
    try
      sl.LoadFromStream(fs);
      FWidth := D7StrToInt(sl.Values['Width']);
      FHeight := D7StrToInt(sl.Values['Height']);
    finally
      fs.Free;
      sl.Free;
    end;
  end;
end;

{ 0x4F2478 }
class function TOSWFloatDataImage.FriendlyName: String;
begin
  Result := 'FloatData Image';
end;

{ 0x4F24A4 }
class function TOSWFloatDataImage.FriendlyDescription: String;
begin
  Result := 'Image to be dynamically generated by OpenGL';
end;

{ 0x4F24EC }
class function TOSWFloatDataImage.NativeTextureTarget: Cardinal;
begin
  Result := GL_TEXTURE_RECTANGLE_;
end;

{ ---------------------------------------------------------------------------------------------- TOSWLibTexture }

{ 0x4F24F4 }
constructor TOSWLibTexture.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FUserCount := 0;
  FTexture := TOSWTexture.Create(Self);
end;

{ 0x4F2540 }
destructor TOSWLibTexture.Destroy;
begin
  FTexture.Free;
  inherited Destroy;
end;

{ 0x4F2570 }
procedure TOSWLibTexture.Sub_004F2570;
begin
  Inc(FUserCount);
end;

{ 0x4F2574 }
procedure TOSWLibTexture.Sub_004F2574;
begin
  if FUserCount <= 0 then Exit;
  Dec(FUserCount);
  if FUserCount <> 0 then Exit;
  FTexture.Sub_004ED22C;
end;

{ 0x4F258C }
procedure TOSWLibTexture.Sub_004F258C(Node: TOSWParserStruct);
begin
  FName := Node.Sub_00896BAC('LibTextureName', '');
  FTexture.Sub_004ED970(Node);
end;

{ ---------------------------------------------------------------------------------------------- TOSWTextureLibrary }

{ 0x4F2608 }
constructor TOSWTextureLibrary.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner, TOSWLibTexture);
end;

{ 0x4F2644 }
destructor TOSWTextureLibrary.Destroy;
begin
  inherited Destroy;
end;

{ 0x4F266C }
function TOSWTextureLibrary.Sub_004F266C(const AName: String): TOSWLibTexture;
var
  i: Integer;
begin
  i := Sub_004F26A0(AName);
  if i >= 0 then
  begin
    Result := Sub_004F268C(i);
    Exit;
  end;
  Result := nil;
end;

{ 0x4F268C }
function TOSWTextureLibrary.Sub_004F268C(Index: Integer): TOSWLibTexture;
begin
  Result := TOSWLibTexture(inherited GetItem(Index));
end;

{ 0x4F26A0 }
function TOSWTextureLibrary.Sub_004F26A0(const AName: String): Integer;
begin
  for Result := Count - 1 downto 0 do
    if SameText(TOSWLibTexture(inherited GetItem(Result)).FName, AName) then Exit;
  Result := -1;
end;

{ 0x4F26DC }
procedure TOSWTextureLibrary.Sub_004F26DC(const AFileName: String);
var
  doc: TOSWParserEx;
  i: Integer;
begin
  Clear;
  doc := TOSWParserEx.Create;
  if doc.Sub_008990CC(AFileName) then
    for i := 0 to doc.Sub_0089909C - 1 do
      Sub_004F2750.Sub_004F258C(doc.Sub_008990A4(i));
  doc.Free;
  FPath := AFileName;
end;

{ 0x4F2750 }
function TOSWTextureLibrary.Sub_004F2750: TOSWLibTexture;
begin
  Result := TOSWLibTexture(inherited Add);
  Result.FName := 'libtexture' + IntToStr(Count);
end;

{ ---------------------------------------------------------------------------------------------- unit start / end }

initialization
  { 0x4F2914 }
  Sub_008919C4;
  Sub_004E9868(TOSWBlankImage);
  Sub_004E9868(TOSWPersistentImage);
  Sub_004E9868(TOSWPicFileImage);
  Sub_004E9868(TOSWCubeMapImage);
  Sub_004E9868(TOSWFloatDataImage);
  Sub_004E9868(TOSWDDSImage);
  Sub_004E9868(TOSWRefTextureImage);

finalization
  { 0x4F27C8 }
  G00902EC0.Free;
  vGLTextureImageClasses.Free;
  vGLTextureImageClasses := nil;
  Sub_0089151C(vTIEClass);
  Sub_0089151C(vTIEEditor);

end.

unit GB004ED38C_VCL1;
interface
uses Classes, Graphics;
type
  { OpenGL1x scalar types }
  TGLenum = Cardinal;
  TGLint = Integer;
  TGLuint = Cardinal;
  PGLint = ^TGLint;

  { VectorGeometry }
  TVector = array[0..3] of Single;
  TMatrix = array[0..3] of TVector;

  { OSWGraphics.TOSWBitmap32 (the port of GLScene TGLBitmap32) }
  TGLPixel32 = packed record
    r, g, b, a: Byte;
  end;
  TGLPixel32Array = array[0..MaxInt shr 3] of TGLPixel32;
  PGLPixel32Array = ^TGLPixel32Array;

  TOSWBitmap32 = class(TPersistent)
  private
    FData: PGLPixel32Array;
  public
    function dep_004C26E4: Boolean;                                     // IsEmpty
    procedure dep_004C275C;                                             // SetAlphaFromIntensity
    procedure dep_004C27A4(const aColor: TColor);                       // SetAlphaTransparentForColor
    procedure dep_004C27E4(const aColor: TGLPixel32);                   // SetAlphaTransparentForColor
    procedure dep_004C2868(const aValue: Byte);                         // SetAlphaToValue
    procedure dep_004C2890;                                             // InvertAlpha
    procedure dep_004C28BC;                                             // SqrtAlpha
    procedure dep_004C2910(const factor: Single);                       // BrightnessCorrection
    procedure dep_004C2938(const gamma: Single);                        // GammaCorrection
    procedure dep_004C29A4(target: TGLuint; minFilter: Byte; texFormat: Integer;
      var texWidth, texHeight: Integer);                                // RegisterAsOpenGLTexture
    procedure dep_004C2BB8(const scale: Single; wrapX: Boolean = True;
      wrapY: Boolean = True);                                           // GrayScaleToNormalMap
    property Data: PGLPixel32Array read FData;
  end;

  { OSWMisc.TOSWUpdateAbleObject (VMT 0x890110, size 0x18) }
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    F0C: Integer;
    FOnNotifyChange: TNotifyEvent;
  public
    constructor Create(AOwner: TPersistent); virtual;                   // 0x890780
    procedure NotifyChange(Sender: TObject); virtual;                   // 0x8907BC
  end;

  TOSWTexture = class;

  TTextureNeededEvent = procedure(Sender: TObject; var textureFileName: string) of object;
  TOSWTextureMode = (tmDecal, tmModulate, tmBlend, tmReplace);
  TOSWTextureWrap = (twBoth, twNone, twVertical, twHorizontal);
  TOSWTextureFormat = (tfDefault, tfRGB, tfRGBA, tfRGB16, tfRGBA16, tfAlpha, tfLuminance,
    tfLuminanceAlpha, tfIntensity, tfDepth, tfDepth16, tfDepth24, tfNormalMap,
    tfRGBAFloat16, tfRGBAFloat32);
  TGLMinFilter = (miNearest, miLinear, miNearestMipmapNearest, miLinearMipmapNearest,
    miNearestMipmapLinear, miLinearMipmapLinear);
  TGLMagFilter = (maNearest, maLinear);
  TOSWTextureImageAlpha = (tiaDefault, tiaAlphaFromIntensity, tiaSuperBlackTransparent,
    tiaLuminance, tiaLuminanceSqrt, tiaOpaque, tiaTopLeftPointColorTransparent,
    tiaInverseLuminance, tiaInverseLuminanceSqrt);
  TOSWTextureCompression = (tcDefault, tcNone, tcStandard, tcHighQuality, tcHighSpeed);
  TOSWTextureFilteringQuality = (tfNone, tfIsotropic, tfAnisotropic, tfAnisotropic4x,
    tfAnisotropic8x, tfAnisotropic16x);
  TOSWTextureMappingMode = (tmmUser, tmmObjectLinear, tmmEyeLinear, tmmSphere,
    tmmCubeMapReflection, tmmCubeMapNormal, tmmCubeMapLight0, tmmEyePlane, tmmCubeMapCamera);
  TOSWTextureChange = (tcImage, tcParams);
  TOSWTextureChanges = set of TOSWTextureChange;
  TOSWPrepareImageEvent = procedure(Sender: TObject; target: TGLuint) of object;

  { OSWTexture.TOSWTextureImage (VMT 0x4E6F54, size 0x28): virtual slots 0x14..0x40 }
  TOSWTextureImage = class(TOSWUpdateAbleObject)
  private
    FOwnerTexture: TOSWTexture;
    F1C: Integer;
    FOnTextureNeeded: TTextureNeededEvent;
  protected
    function dep_004EA0C4: string; virtual;                              // slot 0x14
    function GetHeight: Integer; virtual; abstract;
    function GetWidth: Integer; virtual; abstract;
    function GetDepth: Integer; virtual; abstract;
  public
    constructor Create(AOwner: TPersistent); override;                   // 0x4EA078
    procedure NotifyChange(Sender: TObject); override;                   // 0x4EA12C
    procedure dep_004EA144(const fileName: string); virtual;             // slot 0x24
    class function FriendlyName: string; virtual; abstract;
    class function FriendlyDescription: string; virtual;                 // 0x4EA0F8
    class function NativeTextureTarget: TGLuint; virtual;                // 0x4EA108
    procedure Invalidate; virtual;                                       // 0x4EA110
    function GetBitmap32(target: TGLuint): TOSWBitmap32; virtual; abstract;
    procedure ReleaseBitmap32; virtual;                                  // 0x4EA124
    function dep_004EA128(target: TGLuint): Integer; virtual;            // slot 0x40
    property Width: Integer read GetWidth;
    property Height: Integer read GetHeight;
    property Depth: Integer read GetDepth;
  end;

  { OSWContext.TOSWTextureHandle }
  TOSWTextureHandle = class(TObject);
  { OSWMisc.TOSWCoordinates4 }
  TOSWCoordinates4 = class(TOSWUpdateAbleObject);
  { OSWTexture.TOSWColor }
  TOSWColor = class(TOSWUpdateAbleObject);
  { OSWTexture.TOSWMipmapControl }
  TOSWMipmapControl = class(TPersistent);

  { OSWTexture.TOSWTexture (VMT 0x4E7EA8, size 0xE0), the port of GLScene TGLTexture: field offsets
    from the published properties and Create 0x4EB9C0, virtual slots 0x14..0x1C }
  TOSWTexture = class(TOSWUpdateAbleObject)
  private
    FTextureHandle: TOSWTextureHandle;          // 18
    FTextureMode: TOSWTextureMode;              // 1C
    FTextureWrap: TOSWTextureWrap;              // 1D
    F1E: Byte;                                  // 1E, cleared by Create
    FTextureFormat: TOSWTextureFormat;          // 1F
    FMinFilter: TGLMinFilter;                   // 20
    FMagFilter: TGLMagFilter;                   // 21
    FChanges: TOSWTextureChanges;               // 22
    FDisabled: Boolean;                         // 23
    FImage: TOSWTextureImage;                   // 24
    FImageAlpha: TOSWTextureImageAlpha;         // 28
    FImageBrightness: Single;                   // 2C
    FImageGamma: Single;                        // 30
    FMappingMode: TOSWTextureMappingMode;       // 34
    FMapSCoordinates: TOSWCoordinates4;         // 38
    FMapTCoordinates: TOSWCoordinates4;         // 3C
    FMapRCoordinates: TOSWCoordinates4;         // 40
    FMapQCoordinates: TOSWCoordinates4;         // 44
    FOnTextureNeeded: TTextureNeededEvent;      // 48
    FCompression: TOSWTextureCompression;       // 50
    FRequiredMemorySize: Integer;               // 54
    FFilteringQuality: TOSWTextureFilteringQuality; // 58
    FTexWidth, FTexHeight, FTexDepth: Integer;  // 5C, 60, 64
    FOnPrepareImage: TOSWPrepareImageEvent;     // 68
    F70: TNotifyEvent;                          // 70..8F: method pointers cleared by Create
    F78: TNotifyEvent;
    F80: TNotifyEvent;
    F88: TNotifyEvent;
    FTextureMatrixIsIdentity: Boolean;          // 90
    FTextureMatrix: TMatrix;                    // 94, IdentityHmgMatrix in Create
    FEnvColor: TOSWColor;                       // D4
    FNormalMapScale: Single;                    // D8
    FMipmapControl: TOSWMipmapControl;          // DC
  protected
    function GetHandle: TGLuint; virtual;                                // 0x4ED14C
    procedure PrepareImage(target: TGLuint); virtual;                    // 0x4ED38C
    procedure PrepareParams(target: TGLuint); virtual;                   // 0x4ED658
  public
    function dep_004ED258: Boolean;                                      // TextureFormat in [tfDepth..tfDepth24]
    function dep_004ED264: Boolean;                                      // Image.dep_004EA128(NativeTextureTarget) <> 0
    function dep_004ED28C: Integer;                                      // OpenGLTextureFormat
    property Image: TOSWTextureImage read FImage;
    property ImageAlpha: TOSWTextureImageAlpha read FImageAlpha;
    property MinFilter: TGLMinFilter read FMinFilter;
    property TextureWrap: TOSWTextureWrap read FTextureWrap;
    property TextureFormat: TOSWTextureFormat read FTextureFormat;
    property NormalMapScale: Single read FNormalMapScale;
  end;

procedure dep_0088E474(handle, target: Integer);
procedure dep_004AFB3C(target: TGLenum; level: TGLint; internalFormat: TGLenum; x, y: TGLint;
  width, height: Integer; border: TGLint); stdcall;                     // glCopyTexImage2D
procedure dep_004AFBD4(target: TGLenum; level: TGLint; pname: TGLenum; params: PGLint); stdcall;  // glGetTexLevelParameteriv
function dep_004AFBB4: TGLenum; stdcall;                                // glGetError
procedure dep_004B0304;                                                 // CheckOpenGLError
procedure dep_004B03B8;                                                 // ClearGLError

implementation

const
  GL_NO_ERROR = 0;
  GL_TEXTURE_2D = $0DE1;
  GL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB = $8515;
  GL_TEXTURE_CUBE_MAP_NEGATIVE_Z_ARB = $851A;
  GL_TEXTURE_COMPRESSED_IMAGE_SIZE_ARB = $86A0;

function TOSWBitmap32.dep_004C26E4: Boolean; begin Result := False; end;
procedure TOSWBitmap32.dep_004C275C; begin end;
procedure TOSWBitmap32.dep_004C27A4(const aColor: TColor); begin end;
procedure TOSWBitmap32.dep_004C27E4(const aColor: TGLPixel32); begin end;
procedure TOSWBitmap32.dep_004C2868(const aValue: Byte); begin end;
procedure TOSWBitmap32.dep_004C2890; begin end;
procedure TOSWBitmap32.dep_004C28BC; begin end;
procedure TOSWBitmap32.dep_004C2910(const factor: Single); begin end;
procedure TOSWBitmap32.dep_004C2938(const gamma: Single); begin end;
procedure TOSWBitmap32.dep_004C29A4(target: TGLuint; minFilter: Byte; texFormat: Integer;
  var texWidth, texHeight: Integer); begin end;
procedure TOSWBitmap32.dep_004C2BB8(const scale: Single; wrapX: Boolean = True;
  wrapY: Boolean = True); begin end;
constructor TOSWUpdateAbleObject.Create(AOwner: TPersistent); begin end;
procedure TOSWUpdateAbleObject.NotifyChange(Sender: TObject); begin end;
constructor TOSWTextureImage.Create(AOwner: TPersistent); begin end;
procedure TOSWTextureImage.NotifyChange(Sender: TObject); begin end;
function TOSWTextureImage.dep_004EA0C4: string; begin end;
procedure TOSWTextureImage.dep_004EA144(const fileName: string); begin end;
class function TOSWTextureImage.FriendlyDescription: string; begin end;
class function TOSWTextureImage.NativeTextureTarget: TGLuint; begin Result := 0; end;
procedure TOSWTextureImage.Invalidate; begin end;
procedure TOSWTextureImage.ReleaseBitmap32; begin end;
function TOSWTextureImage.dep_004EA128(target: TGLuint): Integer; begin Result := 0; end;
function TOSWTexture.GetHandle: TGLuint; begin Result := 0; end;
procedure TOSWTexture.PrepareParams(target: TGLuint); begin end;
function TOSWTexture.dep_004ED258: Boolean; begin Result := False; end;
function TOSWTexture.dep_004ED264: Boolean; begin Result := False; end;
function TOSWTexture.dep_004ED28C: Integer; begin Result := 0; end;
procedure dep_0088E474(handle, target: Integer); begin end;
procedure dep_004AFB3C(target: TGLenum; level: TGLint; internalFormat: TGLenum; x, y: TGLint;
  width, height: Integer; border: TGLint); stdcall; begin end;
procedure dep_004AFBD4(target: TGLenum; level: TGLint; pname: TGLenum; params: PGLint); stdcall; begin end;
function dep_004AFBB4: TGLenum; stdcall; begin Result := 0; end;
procedure dep_004B0304; begin end;
procedure dep_004B03B8; begin end;

// PrepareImage
//
procedure TOSWTexture.PrepareImage(target: TGLuint);
var
  bitmap32: TOSWBitmap32;
  targetFormat: Integer;
begin
  if Assigned(FOnPrepareImage) then
  begin
    FOnPrepareImage(Self, target);
    Exit;
  end;
  // the image supplies its own texture data
  if dep_004ED264 then
  begin
    dep_0088E474(Image.dep_004EA128(Image.NativeTextureTarget), Image.NativeTextureTarget);
    FTexWidth := Image.Width;
    FTexHeight := Image.Height;
    Exit;
  end;
  // select targetFormat from texture format & compression options
  targetFormat := dep_004ED28C;
  // depth textures are copied from the frame buffer
  if dep_004ED258 then
  begin
    dep_004AFB3C(GL_TEXTURE_2D, 0, targetFormat, 0, 0, Image.Width, Image.Height, 0);
    FTexWidth := Image.Width;
    FTexHeight := Image.Height;
    Exit;
  end;
  bitmap32 := Image.GetBitmap32(target);
  if (bitmap32 = nil) or bitmap32.dep_004C26E4 then Exit;
  if TextureFormat = tfNormalMap then
    bitmap32.dep_004C2BB8(NormalMapScale,
                          TextureWrap in [twBoth, twHorizontal],
                          TextureWrap in [twBoth, twVertical]);
  // prepare AlphaChannel
  case ImageAlpha of
    tiaDefault: ; // nothing to do
    tiaAlphaFromIntensity:
      bitmap32.dep_004C275C;
    tiaSuperBlackTransparent:
      bitmap32.dep_004C27A4($000000);
    tiaLuminance:
      bitmap32.dep_004C275C;
    tiaLuminanceSqrt:
      begin
        bitmap32.dep_004C275C;
        bitmap32.dep_004C28BC;
      end;
    tiaOpaque:
      bitmap32.dep_004C2868(255);
    tiaTopLeftPointColorTransparent:
      bitmap32.dep_004C27E4(bitmap32.Data[0]);
    tiaInverseLuminance:
      begin
        bitmap32.dep_004C275C;
        bitmap32.dep_004C2890;
      end;
    tiaInverseLuminanceSqrt:
      begin
        bitmap32.dep_004C275C;
        bitmap32.dep_004C28BC;
        bitmap32.dep_004C2890;
      end;
  else
    Assert(False);
  end;
  // apply brightness correction
  if FImageBrightness <> 1.0 then
    bitmap32.dep_004C2910(FImageBrightness);
  // apply gamma correction
  if FImageGamma <> 1.0 then
    bitmap32.dep_004C2938(FImageGamma);

  dep_004B0304;
  try
    bitmap32.dep_004C29A4(target, Ord(MinFilter), targetFormat, FTexWidth, FTexHeight);
    if (target < GL_TEXTURE_CUBE_MAP_POSITIVE_X_ARB) or (target > GL_TEXTURE_CUBE_MAP_NEGATIVE_Z_ARB) then
      dep_004AFBD4(target, 0, GL_TEXTURE_COMPRESSED_IMAGE_SIZE_ARB, @FRequiredMemorySize);
  except
  end;
  if dep_004AFBB4 <> GL_NO_ERROR then
    FRequiredMemorySize := -1;
  dep_004B03B8; // ignore texture-size errors
  Image.ReleaseBitmap32;
end;

end.

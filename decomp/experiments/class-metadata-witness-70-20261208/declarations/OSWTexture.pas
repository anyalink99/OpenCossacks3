unit OSWTexture;

{ Classes of the native unit OSWTexture (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWMisc, OSWState, OSWVectorTypes, OSWPersistentClasses, OSWContext, OSWGeometry;

type
  { Twenty-fourth route (class-metadata-witness-24, META17), first batch: The texture image editor base class of the
    native unit OSWTexture (GLScene's TGLTextureImageEditor of GLTexture), the parent of the three editors of the
    unit OSWTextureImageEditors; no own fields. }
  TOSWTextureImageEditor = class(TObject);

  TOSWTexture = class;

  { Twenty-first route (class-metadata-witness-21, META15), eighth batch: Classes of detached-TypeInfo units whose
    fields the record's published field accessors name, and the fields their installed code evidences
    (declarations.json: name_evidence). }
  TOSWMipmapControl = class(TObject)
  private
    FOwner: TOSWTexture;                         { 04 }
    FBaseLevel: Integer;                         { 08 }
    FMaxLevel: Integer;                          { 0C }
    FMinLOD: Single;                             { 10 }
    FMaxLOD: Single;                             { 14 }
  end;
  TOSWLibMaterials = class(TOwnedCollection);

  { Fifth route (class-metadata-witness-5): own fields evidenced by RTTI field readers and installed code
    (declarations.json); names of the GLScene ancestor (TGLColor) with the same fields at the same offsets.
    Published Red, Green, Blue, Alpha read the elements of FColor and write through the installed indexed setter
    0x4E9A9C; AsString reads through the installed getter 0x4E9C10 (dep_<VA> boundaries). }
  TOSWColor = class(TOSWUpdateAbleObject)
  private
    FColor: TVector;
    FPDefaultColor: PVector;
    procedure dep_004E9A9C(Index: Integer; Value: Single);
    function dep_004E9C10: String;
  published
    property Red: Single index 0 read FColor[0] write dep_004E9A9C stored False;
    property Green: Single index 1 read FColor[1] write dep_004E9A9C stored False;
    property Blue: Single index 2 read FColor[2] write dep_004E9A9C stored False;
    property Alpha: Single index 3 read FColor[3] write dep_004E9A9C stored False;
    property AsString: String read dep_004E9C10;
  end;

  { TCollection descendant with its own owner field, evidenced by the installed GetOwner override (dynamic). }
  TOSWTextureEx = class(TCollection)
  private
    FOwner: TPersistent;
  end;

  TShininess = 0..128;

  TOSWFaceProperties = class(TOSWUpdateAbleObject)
  private
    FAmbient: TOSWColor;
    FDiffuse: TOSWColor;
    FSpecular: TOSWColor;
    FEmission: TOSWColor;
    FPolygonMode: TPolygonMode;
    FShininess: TShininess;
    procedure dep_004EA008(Value: TOSWColor);
    procedure dep_004EA01C(Value: TOSWColor);
    procedure dep_004EA030(Value: TOSWColor);
    procedure dep_004EA044(Value: TOSWColor);
    procedure dep_004EA058(Value: TPolygonMode);
    procedure dep_004EA064(Value: TShininess);
  published
    property Ambient: TOSWColor read FAmbient write dep_004EA008;
    property Diffuse: TOSWColor read FDiffuse write dep_004EA01C;
    property Emission: TOSWColor read FEmission write dep_004EA030;
    property Shininess: TShininess read FShininess write dep_004EA064 default 1;
    property PolygonMode: TPolygonMode read FPolygonMode write dep_004EA058 default pmFill;
    property Specular: TOSWColor read FSpecular write dep_004EA044;
  end;

  { Eighth route (class-metadata-witness-8): IDR method prefix OSWTexture; own fields from the installed
    constructor. }
  TOSWShaderTexEx = class(TObject)
  private
    FItems: TPersistentObjectList;
    FIndex: Integer;
  end;

  { Thirty-fifth route (class-metadata-witness-35, CORE14): the shader base class (GLScene TGLShader, same layout). }
  TOSWShaderStyle = (ssHighLevel, ssLowLevel, ssReplace);

  TOSWShader = class(TOSWUpdateAbleComponent)
  private
    FEnabled: Boolean;                           { 30 }
    FLibMatUsers: TList;                         { 34 }
    FVirtualHandle: TOSWVirtualHandle;           { 38 }
    FShaderStyle: TOSWShaderStyle;               { 3C }
    FUpdateCount: Integer;                       { 40 }
    FShaderActive: Boolean;                      { 44 }
    FShaderInitialized: Boolean;                 { 45 }
    procedure dep_004EB804(Value: Boolean);
  published
    property Enabled: Boolean read FEnabled write dep_004EB804 default True;
  end;

  { Thirty-fifth route: a texture of the texture library (descriptive field names). }
  TOSWLibTexture = class(TCollectionItem)
  private
    FTexture: TOSWTexture;                       { 0C }
    FName: String;                               { 10 }
    FUserCount: Integer;                         { 14 }
  end;

  { Thirty-fifth route: the texture library (descriptive field name). }
  TOSWTextureLibrary = class(TOwnedCollection)
  private
    FPath: String;                               { 1C }
  end;

  { The event type of TOSWMaterialLibrary.OnTextureNeeded (native method TypeInfo 0x4E6DDC). }
  TTextureNeededEvent = procedure(Sender: TObject; var textureFileName: String) of object;

  { the image alpha mode (native TypeInfo 0x4E6E28, EnumUnitName OSWTexture) }
  TOSWTextureImageAlpha = (tiaDefault, tiaAlphaFromIntensity, tiaSuperBlackTransparent, tiaLuminance, tiaLuminanceSqrt, tiaOpaque, tiaTopLeftPointColorTransparent, tiaInverseLuminance, tiaInverseLuminanceSqrt);

  { the texture mode (native TypeInfo 0x4E7CA0, EnumUnitName OSWTexture) }
  TOSWTextureMode = (tmDecal, tmModulate, tmBlend, tmReplace);

  { the texture wrap mode (native TypeInfo 0x4E7CF4, EnumUnitName OSWTexture) }
  TOSWTextureWrap = (twBoth, twNone, twVertical, twHorizontal);

  { the texture format (native TypeInfo 0x4E7A24, EnumUnitName OSWTexture) }
  TOSWTextureFormat = (tfDefault, tfRGB, tfRGBA, tfRGB16, tfRGBA16, tfAlpha, tfLuminance, tfLuminanceAlpha, tfIntensity, tfDepth, tfDepth16, tfDepth24, tfNormalMap, tfRGBAFloat16, tfRGBAFloat32);

  { the texture compression (native TypeInfo 0x4E7AF0, EnumUnitName OSWTexture) }
  TOSWTextureCompression = (tcDefault, tcNone, tcStandard, tcHighQuality, tcHighSpeed);

  { the filtering quality (native TypeInfo 0x4E7B5C, EnumUnitName OSWTexture) }
  TOSWTextureFilteringQuality = (tfNone, tfIsotropic, tfAnisotropic, tfAnisotropic4x, tfAnisotropic8x, tfAnisotropic16x);

  { the texture coordinate mapping mode (native TypeInfo 0x4E7BE8, EnumUnitName OSWTexture) }
  TOSWTextureMappingMode = (tmmUser, tmmObjectLinear, tmmEyeLinear, tmmSphere, tmmCubeMapReflection, tmmCubeMapNormal, tmmCubeMapLight0, tmmEyePlane, tmmCubeMapCamera);

  { GLScene TGLTextureChange(s) with the fork's prefix (no native TypeInfo): the pending texture changes. }
  TOSWTextureChange = (tcImage, tcParams);
  TOSWTextureChanges = set of TOSWTextureChange;

  { The types of the fork's texture hooks (descriptive names; their calls: Sender and the GL target, or no argument). }
  TOSWTextureTargetEvent = procedure(Sender: TObject; target: Cardinal) of object;
  TOSWTextureHookEvent = procedure of object;

  { Thirty-fifth route (class-metadata-witness-35, CORE14): the texture image (GLScene TGLTextureImage; names of the
    accepted OSWTexture revision; +$1C aligns the event to 8). }
  TOSWTextureImage = class(TOSWUpdateAbleObject)
  private
    FOwnerTexture: TOSWTexture;                  { 18 }
    FOnTextureNeeded: TTextureNeededEvent;       { 20 }
  end;

  { Thirty-fifth route: the texture (GLScene TGLTexture with the fork's border clamp switch, five hooks and the texture
    matrix; +$64 aligns the first hook to 8). }
  TOSWTexture = class(TOSWUpdateAbleObject)
  private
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
    FTextureMatrixIsIdentity: Boolean;           { 90 }
    FTextureMatrix: TMatrix;                     { 94 }
    FEnvColor: TOSWColor;                        { D4 }
    FNormalMapScale: Single;                     { D8 }
    FMipmapControl: TOSWMipmapControl;           { DC }
    function dep_004EC040: String;
    procedure dep_004EBF9C(Value: String);
    function dep_004EC3A0: Boolean;
    procedure dep_004EBF20(Value: TOSWTextureImage);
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
    procedure dep_004EC124(Value: Boolean);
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

  { the blending mode (native TypeInfo 0x4E87CC, EnumUnitName OSWTexture) }
  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);
  { the face culling (native TypeInfo 0x4E8844, EnumUnitName OSWTexture) }
  TFaceCulling = (fcBufferDefault, fcCull, fcNoCull);
  { the material option (native TypeInfo 0x4E8890, EnumUnitName OSWTexture) }
  TMaterialOption = (moIgnoreFog, moNoLighting);
  TMaterialOptions = set of TMaterialOption;

  TOSWMaterialLibrary = class;
  TOSWLibMaterial = class;

  { Thirty-fifth route: an item of the multi-texture list (GLScene TGLTextureExItem). }
  TOSWTextureExItem = class(TCollectionItem)
  private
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
  published
    property Texture: TOSWTexture read FTexture write dep_004EE604;
    property TextureIndex: Integer read FTextureIndex write dep_004EE610;
    property TextureOffset: TOSWCoordinates read FTextureOffset write dep_004EE620;
    property TextureScale: TOSWCoordinates read FTextureScale write dep_004EE62C;
  end;

  { Thirty-fifth route (class-metadata-witness-35, CORE14): the material (GLScene TGLMaterial with the fork's texture
    library, library texture and switches; FTextureLibrary is a descriptive name). }
  TOSWMaterial = class(TOSWUpdateAbleObject)
  private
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
    function dep_004EF108: TOSWFaceProperties;
    procedure dep_004EF0F0(Value: TOSWFaceProperties);
    function dep_004EF42C: Boolean;
    procedure dep_004EF128(Value: TOSWFaceProperties);
    procedure dep_004EF134(Value: TBlendingMode);
    procedure dep_004EF140(Value: TMaterialOptions);
    function dep_004EF158: TOSWTexture;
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
    property RegUserEnabled: Boolean read FRegUserEnabled write FRegUserEnabled;
    property NotifyTexEnabled: Boolean read FNotifyTexEnabled write FNotifyTexEnabled;
  end;

  { Thirty-fifth route: the library material (GLScene TGLLibMaterial with the fork's Requested and ShaderTexEx). }
  TOSWLibMaterial = class(TCollectionItem)
  private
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
    procedure dep_004F0798(Value: String);
    procedure dep_004F0840(Value: TOSWMaterial);
    procedure dep_004F0850(Value: TOSWCoordinates);
    procedure dep_004F086C(Value: TOSWCoordinates);
    procedure dep_004F0888(Value: String);
    function dep_004F090C: TOSWLibMaterial;
    procedure dep_004F0954(Value: TOSWLibMaterial);
    procedure dep_004F08C4(Value: TOSWShader);
    procedure dep_004F08F8(Value: Boolean);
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

  { Thirty-fifth route: the material library (GLScene TGLMaterialLibrary; +$3C aligns the event to 8; FTag at +$4C is
    layout-only, V5). }
  TOSWMaterialLibrary = class(TOSWCadenceAbleComponent)
  private
    FDoNotClearMaterialsOnLoad: Boolean;         { 30 }
    FMaterials: TOSWLibMaterials;                { 34 }
    FTexturePaths: String;                       { 38 }
    FOnTextureNeeded: TTextureNeededEvent;       { 40 }
    FTexturePathList: TStringList;               { 48 }
    FTag: Integer;                               { 4C }
    FTextureLibrary: TOSWTextureLibrary;         { 50 }
    procedure dep_004F0ED4(Value: TOSWLibMaterials);
    function dep_004F0EE4: Boolean;
    procedure dep_004F0FAC(Value: String);
    procedure dep_004F0E9C(Value: TOSWTextureLibrary);
  published
    property Materials: TOSWLibMaterials read FMaterials write dep_004F0ED4 stored dep_004F0EE4;
    property TexturePaths: String read FTexturePaths write dep_004F0FAC;
    property OnTextureNeeded: TTextureNeededEvent read FOnTextureNeeded write FOnTextureNeeded;
    property TextureLibrary: TOSWTextureLibrary read FTextureLibrary write dep_004F0E9C;
  end;

  { the render context's draw state (native TypeInfo 0x4E6C54, EnumUnitName OSWTexture: four values, the fork keeps
    GLScene's dsCustom) }
  TDrawState = (dsRendering, dsPicking, dsPrinting, dsCustom);

  { Thirty-seventh route (class-metadata-witness-37, CORE14; Q-CORE14-4 (A)): GLScene GLTexture's render context
    size record and the render context record of the OSW fork (SizeOf $108: TOSWScene's render routine 0x4CE23C
    clears its local record with FillChar(rci, $108, 0) and fills it, cited as RS). Each member with its native
    accesses; GLScene names, the fork's three members descriptive or from the accepted views. The record is passed
    by reference (var rci) and has no TypeInfo. }
  TGLSize = record
    cx, cy: Longint;
  end;

  TRenderContextInfo = record
    scene: TObject;                             { 00 RS 0x4CE3C0 (the scene); [rci] read by 0x7FE1C9 }
    buffer: TObject;                            { 04 read by XSpacePartition 0x826B06 }
    cameraPosition: TVector;                    { 08 RS lea 0x4CE425; pushed by 0x4CEC4F / 0x4CEC4C / 0x4CEC49 }
    cameraDirection, cameraUp: TVector;         { 18, 28: RS lea 0x4CE450 / 0x4CE485, +$24 written 0x4CE469 }
    modelViewMatrix: PMatrix;                   { 38 RS 0x4CE515; read by 0x7FE10D }
    viewPortSize: TGLSize;                      { 3C RS 0x4CE4F4 / 0x4CE4FD; fild 0x581980 / 0x581994 }
    renderDPI: Integer;                         { 44 RS 0x4CE50F; read by 0x5A5B0B, 0x774865 }
    currentLibMaterial: TOSWLibMaterial;        { 48 0x7C3DC0: stored 0x7C4255, its +$80 read 0x7C42B6 }
    materialLibrary: TOSWMaterialLibrary;       { 4C stored by TOSWBaseMesh 0x509D57 / 0x509D6E }
    lightmapLibrary: TOSWMaterialLibrary;       { 50 stored by TOSWBaseMesh 0x509D7B / 0x509D82 }
    fogDisabledCounter: Integer;                { 54 TOSWMaterial UnApply 0x4EFAFC: dec 0x4EFB56 }
    lightingDisabledCounter: Integer;           { 58 TOSWMaterial Apply 0x4EF810: inc 0x4EF843; dec 0x4EFB37 }
    guiRenderIndex: Integer;                    { 5C OSWGui DoRender 0x869330: := 1 0x8694AC, inc 0x8694F6 }
    drawState: TDrawState;                      { 60 RS := 0 0x4CE3E4, = dsPicking 0x4CE537; byte compares 0x5D85E4 }
    objectsSorting: TOSWObjectsSorting;         { 61 RS byte 0x4CE3C9; 0x827A3B / 0x827A44 }
    visibilityCulling: TOSWVisibilityCulling;   { 62 RS byte 0x4CE3D2; 0x827A19 / 0x827A2B }
    GLStates: TObject;                          { 64 RS 0x4CE51E; read by 0x509D2A and many routines (the state cache
                                                  TOSWStateCache, VMT 0x88ED88, is not declared by this group: its
                                                  nearest declarable ancestor TObject, as owner decision B2) }
    rcci: TRenderContextClippingInfo;           { 68..EF RS (see OSWGeometry) }
    sceneAmbientColor: TVector;                 { F0 RS lea 0x4CE3FC }
    bufferFaceCull: Boolean;                    { 100 RS byte 0x4CE3E1; compared by 0x4EF88F }
    proxySubObject: Boolean;                    { 101 RS := False 0x4CE524; 0x4CF222 / 0x4CF22B }
    ignoreMaterials: Boolean;                   { 102 RS 0x4CE546 (drawState = dsPicking); compared by 0x509D32 }
    ignoreBlendingRequests: Boolean;            { 103 compared by 0x4EF927, 0x4C94F8 }
    amalgamating: Boolean;                      { 104 compared by 0x4CBF6B, 0x4CD153 }
    partitionRendering: Boolean;                { 105 XSpacePartition 0x827814: := True 0x827873, := False 0x8278C5 }
  end;

  { Seventieth route (META19): a texture image that forwards to another texture image (+$28). }
  TOSWRefTextureImage = class(TOSWTextureImage)
  private
    FTextureImage: TOSWTextureImage;             { 28; identifier not evidenced; role from code }
  end;

  { Seventieth route (META19): the DDS file image (published DDSFileName / IgnoreDDSDetailLevel). }
  TOSWDDSImage = class(TOSWTextureImage)
  private
    FDDSFileName: String;                        { 28 }
    FBitmap: TPersistent;                        { 2C TOSWBitmap32; identifier not evidenced; role from code }
    FDDSImage: TObject;                          { 30 TDDSImage32; identifier not evidenced; role from code }
    FIgnoreDDSDetailLevel: Boolean;              { 34 }
    FImageLoaded: Boolean;                       { 35; identifier not evidenced; role from code }
    procedure dep_004EAF60(Value: String);
  published
    property DDSFileName: String read FDDSFileName write dep_004EAF60;
    property IgnoreDDSDetailLevel: Boolean read FIgnoreDDSDetailLevel write FIgnoreDDSDetailLevel;
  end;

implementation

procedure TOSWDDSImage.dep_004EAF60(Value: String); begin end;

procedure TOSWTextureExItem.dep_004EE604(Value: TOSWTexture); begin end;
procedure TOSWTextureExItem.dep_004EE610(Value: Integer); begin end;
procedure TOSWTextureExItem.dep_004EE620(Value: TOSWCoordinates); begin end;
procedure TOSWTextureExItem.dep_004EE62C(Value: TOSWCoordinates); begin end;
function TOSWMaterial.dep_004EF108: TOSWFaceProperties; begin end;
procedure TOSWMaterial.dep_004EF0F0(Value: TOSWFaceProperties); begin end;
function TOSWMaterial.dep_004EF42C: Boolean; begin Result := True; end;
procedure TOSWMaterial.dep_004EF128(Value: TOSWFaceProperties); begin end;
procedure TOSWMaterial.dep_004EF134(Value: TBlendingMode); begin end;
procedure TOSWMaterial.dep_004EF140(Value: TMaterialOptions); begin end;
function TOSWMaterial.dep_004EF158: TOSWTexture; begin end;
procedure TOSWMaterial.dep_004EF184(Value: TOSWTexture); begin end;
procedure TOSWMaterial.dep_004EF2A0(Value: TFaceCulling); begin end;
function TOSWMaterial.dep_004EF1DC: TOSWTextureLibrary; begin end;
procedure TOSWMaterial.dep_004EF1B0(Value: TOSWTextureLibrary); begin end;
procedure TOSWMaterial.dep_004EF1F0(Value: String); begin end;
procedure TOSWMaterial.dep_004EF24C(Value: TOSWLibTexture); begin end;
procedure TOSWMaterial.dep_004EF2AC(Value: TOSWMaterialLibrary); begin end;
procedure TOSWMaterial.dep_004EF2C0(Value: String); begin end;
procedure TOSWMaterial.dep_004EF32C(Value: TOSWLibMaterial); begin end;
function TOSWMaterial.dep_004EF398: TOSWTextureEx; begin end;
procedure TOSWMaterial.dep_004EF3B8(Value: TOSWTextureEx); begin end;
function TOSWMaterial.dep_004EF3DC: Boolean; begin Result := True; end;
procedure TOSWLibMaterial.dep_004F0798(Value: String); begin end;
procedure TOSWLibMaterial.dep_004F0840(Value: TOSWMaterial); begin end;
procedure TOSWLibMaterial.dep_004F0850(Value: TOSWCoordinates); begin end;
procedure TOSWLibMaterial.dep_004F086C(Value: TOSWCoordinates); begin end;
procedure TOSWLibMaterial.dep_004F0888(Value: String); begin end;
function TOSWLibMaterial.dep_004F090C: TOSWLibMaterial; begin end;
procedure TOSWLibMaterial.dep_004F0954(Value: TOSWLibMaterial); begin end;
procedure TOSWLibMaterial.dep_004F08C4(Value: TOSWShader); begin end;
procedure TOSWLibMaterial.dep_004F08F8(Value: Boolean); begin end;

function TOSWTexture.dep_004EC040: String; begin end;
procedure TOSWTexture.dep_004EBF9C(Value: String); begin end;
function TOSWTexture.dep_004EC3A0: Boolean; begin Result := True; end;
procedure TOSWTexture.dep_004EBF20(Value: TOSWTextureImage); begin end;
procedure TOSWTexture.dep_004EC06C(Value: TOSWTextureImageAlpha); begin end;
procedure TOSWTexture.dep_004EC07C(Value: Single); begin end;
function TOSWTexture.dep_004EC0A0: Boolean; begin Result := True; end;
procedure TOSWTexture.dep_004EC0B8(Value: Single); begin end;
function TOSWTexture.dep_004EC0DC: Boolean; begin Result := True; end;
procedure TOSWTexture.dep_004EC0F4(Value: TGLMagFilter); begin end;
procedure TOSWTexture.dep_004EC104(Value: TGLMinFilter); begin end;
procedure TOSWTexture.dep_004EC114(Value: TOSWTextureMode); begin end;
procedure TOSWTexture.dep_004EC210(Value: TOSWTextureWrap); begin end;
procedure TOSWTexture.dep_004EC220(Value: TOSWTextureFormat); begin end;
procedure TOSWTexture.dep_004EC230(Value: TOSWTextureCompression); begin end;
procedure TOSWTexture.dep_004EC240(Value: TOSWTextureFilteringQuality); begin end;
procedure TOSWTexture.dep_004EC250(Value: TOSWTextureMappingMode); begin end;
function TOSWTexture.dep_004EC2A0: TOSWCoordinates4; begin end;
procedure TOSWTexture.dep_004EC2C8(Value: TOSWCoordinates4); begin end;
function TOSWTexture.dep_004EC2E0: TOSWCoordinates4; begin end;
procedure TOSWTexture.dep_004EC308(Value: TOSWCoordinates4); begin end;
function TOSWTexture.dep_004EC320: TOSWCoordinates4; begin end;
procedure TOSWTexture.dep_004EC348(Value: TOSWCoordinates4); begin end;
function TOSWTexture.dep_004EC360: TOSWCoordinates4; begin end;
procedure TOSWTexture.dep_004EC388(Value: TOSWCoordinates4); begin end;
procedure TOSWTexture.dep_004EC124(Value: Boolean); begin end;
procedure TOSWTexture.dep_004EC1AC(Value: TOSWColor); begin end;
procedure TOSWTexture.dep_004EC1C4(Value: Single); begin end;
function TOSWTexture.dep_004EC1F4: Boolean; begin Result := True; end;
function TOSWTexture.dep_004EBDD0: Boolean; begin end;
procedure TOSWTexture.dep_004EBD78(Value: Boolean); begin end;
function TOSWTexture.dep_004EBD6C: Boolean; begin Result := True; end;
function TOSWTexture.dep_004EBDFC: Integer; begin end;
procedure TOSWTexture.dep_004EBDD8(Value: Integer); begin end;
function TOSWTexture.dep_004EBE48: Integer; begin end;
procedure TOSWTexture.dep_004EBE24(Value: Integer); begin end;
function TOSWTexture.dep_004EBE94: Single; begin end;
procedure TOSWTexture.dep_004EBE70(Value: Single); begin end;
function TOSWTexture.dep_004EBEEC: Single; begin end;
procedure TOSWTexture.dep_004EBEC8(Value: Single); begin end;

procedure TOSWShader.dep_004EB804(Value: Boolean); begin end;
procedure TOSWMaterialLibrary.dep_004F0ED4(Value: TOSWLibMaterials); begin end;
function TOSWMaterialLibrary.dep_004F0EE4: Boolean; begin Result := True; end;
procedure TOSWMaterialLibrary.dep_004F0FAC(Value: String); begin end;
procedure TOSWMaterialLibrary.dep_004F0E9C(Value: TOSWTextureLibrary); begin end;

procedure TOSWColor.dep_004E9A9C(Index: Integer; Value: Single); begin end;
function TOSWColor.dep_004E9C10: String; begin end;

procedure TOSWFaceProperties.dep_004EA008(Value: TOSWColor); begin end;
procedure TOSWFaceProperties.dep_004EA01C(Value: TOSWColor); begin end;
procedure TOSWFaceProperties.dep_004EA030(Value: TOSWColor); begin end;
procedure TOSWFaceProperties.dep_004EA044(Value: TOSWColor); begin end;
procedure TOSWFaceProperties.dep_004EA058(Value: TPolygonMode); begin end;
procedure TOSWFaceProperties.dep_004EA064(Value: TShininess); begin end;

end.

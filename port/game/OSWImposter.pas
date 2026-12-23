unit OSWImposter;
{$I oc3.inc}

{ Imposters of the native unit OSWImposter (RTTI/IDR unit name): textured billboards standing in for scene objects,
  built by an imposter builder. Classes (VMT, native instance size): TImposter 0x55BAEC ($130), TOSWImposterBuilder
  0x55BD70 ($74, parent OSWMisc.TOSWUpdateAbleComponent), TOSWStaticImposterBuilderCorona 0x55C0E4 ($18),
  TOSWStaticImposterBuilderCoronas 0x55C218 ($20), TStaticImposter 0x55C304 ($130), TOSWStaticImposterBuilder
  0x55C37C ($A4). Published properties, their accessors and the enumeration element names come from the game RTTI;
  field names of the non-published fields are descriptive. Ported from this repository's decomp/ recovery and the
  disassembly of decomp/game-g/cossacks.exe; field comments give the native 32-bit offsets.

  Virtual slots (VMT offset: implementation):
    TImposter       $00 0x55C600 prepare texture  $04 Create 0x55C4E0      $08 0x55C71C begin render
                    $0C 0x55CBBC render           $10 0x55CD60 end render  $14 0x55D604 / $18 0x55D85C batch quads
    TStaticImposter $0C 0x55E98C   $14 0x55EAB4   $18 0x55EE04
    TOSWImposterBuilder $34 0x55E0E0 (introduced by OSWMisc 0x890854)  $38 0x55DF54 create imposter
                    $3C 0x55DF64 prepare imposters  $40 abstract render imposter (named after its implementation 0x55F498)
                    $44 0x55E0B8 load imposter
    TOSWStaticImposterBuilder $38 0x55F288  $40 0x55F498  $44 0x55F4B0
    TOSWStaticImposterBuilderCoronas $28 0x55E6D4 notify change
  Overrides take the name of the introducing method (Sub_<VA of the introducer>). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWPersistentClasses, OSWVectorLists, OSWMisc, OSWScene, OSWContext,
  OSWTexture, OSWGraphics;

type
  TImposterOption = (impoBlended, impoAlphaTest, impoPerspectiveCorrection, impoRotated);
  TImposterOptions = set of TImposterOption;
  TImposterReference = (irCenter, irTop, irBottom);
  TSIBLigthing = (siblNoLighting, siblStaticLighting, siblLocalLighting);

  TImposter = class;
  TOSWImposterBuilder = class;

  { the texture size / samples per axis pair of the static builder (native TPoint-like record of two Integers) }
  TImposterTextureSize = record
    X, Y: Integer;
  end;

  { the radius query and the render callback of an imposter (fields +$20 / +$28; type names descriptive) }
  TImposterRadiusEvent = function(Sender: TImposter): Single of object;
  TImposterRenderEvent = procedure(var rci: TRenderContextInfo; Sender: TImposter) of object;

  TLoadingImposterEvent = function(Sender: TObject; ImpostoredObject: TOSWBaseSceneObject; Material: TObject;
    DestImposter: TImposter): TOSWBitmap32 of object;
  TImposterLoadedEvent = procedure(Sender: TObject; ImpostoredObject: TOSWBaseSceneObject; Material: TObject;
    DestImposter: TImposter) of object;

  TImposter = class(TObject)
  public { fields read by XLODActor (0x565BB0) }
    FRequestCount: Integer;                        { 04 }
    FBuilder: TOSWImposterBuilder;                 { 08 }
    FTexture: TOSWTextureHandle;                   { 0C }
    FImpostoredObject: TOSWBaseSceneObject;        { 10 }
    FMaterial: TObject;                            { 14 TOSWLibMaterial (key of the register with the object) }
    FAspectRatio: Single;                          { 18 }
    FModulated: Boolean;                           { 1C }
    FOnRadius: TImposterRadiusEvent;               { 20 }
    FOnRender: TImposterRenderEvent;               { 28 }
    FSceneAmbient: TVector;                        { 30 ambient colour of the scene buffer at build time }
    FLightPosition: TAffineVector;                 { 40 position of the first light at build time }
    FLightSpotX: Single;                           { 4C its spot direction X }
    FLightAmbient: TVector;                        { 5C its ambient colour }
    FLightDiffuse: TVector;                        { 6C its diffuse colour }
    FVertices: TAffineVectorList;                  { 7C }
    FTexCoords: TAffineVectorList;                 { 80 }
    FNormals: TAffineVectorList;                   { 84 }
    FFrameBuffer: TOSWFBOHandle;                   { 88 }
    FMipmapsBuilt: Boolean;                        { 8C }
    FRight: TVector;                               { 90 }
    FUp: TVector;                                  { A0 }
    FBuildOffset: TVector;                         { B0 }
    FCorners: array[0..3] of TVector;              { C0 }
    FNormal: TAffineVector;                        { 100 }
    FSize: Single;                                 { 10C }
    FSavedLighting: Boolean;                       { 110 }
    FSavedCullFace: Boolean;                       { 111 }
    FSavedTexture2D: Boolean;                      { 112 }
    FSavedAlphaTest: Boolean;                      { 113 }
    FSavedBlend: Boolean;                          { 114 }
    FSavedAlphaFunc: Byte;                         { 115 }
    FSavedAlphaRef: Single;                        { 118 }
    FSavedBlendSrc: Byte;                          { 11C }
    FSavedBlendDst: Byte;                          { 11D }
    FSavedColor: TVector;                          { 120 }
  public
    procedure Sub_0055C600; virtual;
    constructor Create(ABuilder: TOSWImposterBuilder); virtual;
    procedure Sub_0055C71C(var rci: TRenderContextInfo); virtual;
    procedure Sub_0055CBBC(var rci: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector; Size: Single); virtual;
    procedure Sub_0055CD60(var rci: TRenderContextInfo); virtual;
    procedure Sub_0055D604(const ObjPos: TVector; const LocalCameraPos: TVector; Size: Single; Index: Integer); virtual;
    procedure Sub_0055D85C(var rci: TRenderContextInfo; const Matrix: TMatrix; Index: Integer); virtual;
    destructor Destroy; override;
    procedure Sub_0055CBD0(const TexExtents: TVector; const ObjPos: TVector; Size: Single);
    procedure Sub_0055CE04(AObject: TOSWBaseSceneObject);
    procedure Sub_0055CE08(var rci: TRenderContextInfo);
    procedure Sub_0055D034(var rci: TRenderContextInfo);
    procedure Sub_0055D070(var rci: TRenderContextInfo; Count: Integer);
    procedure Sub_0055DAF4(var rci: TRenderContextInfo; Count: Integer);
    procedure Sub_0055DC74(var rci: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector; Size: Single);
    function Sub_0055DCAC(var rci: TRenderContextInfo; ColorTolerance, DistanceTolerance: Single): Boolean;
    function Sub_0055DD98: Boolean;
    procedure Sub_0055DDA4;
    property RequestCount: Integer read FRequestCount write FRequestCount;
    property Builder: TOSWImposterBuilder read FBuilder;
    property Texture: TOSWTextureHandle read FTexture;
    property ImpostoredObject: TOSWBaseSceneObject read FImpostoredObject write Sub_0055CE04;
    property Material: TObject read FMaterial write FMaterial;
    property AspectRatio: Single read FAspectRatio write FAspectRatio;
    property Modulated: Boolean read FModulated write FModulated;
    property OnRadius: TImposterRadiusEvent read FOnRadius write FOnRadius;
    property OnRender: TImposterRenderEvent read FOnRender write FOnRender;
    property FrameBuffer: TOSWFBOHandle read FFrameBuffer;
  end;

  TOSWImposterBuilder = class(TOSWUpdateAbleComponent)
  private
    FBackColor: TOSWColor;                         { 30 }
    FBuildOffset: TOSWCoordinates;                 { 34 }
    FImposterRegister: TPersistentObjectList;      { 38 }
    FRenderPoint: TOSWRenderPoint;                 { 3C }
    FImposterOptions: TImposterOptions;            { 40 }
    FAlphaTreshold: Single;                        { 44 }
    FImposterReference: TImposterReference;        { 48 }
    FOnLoadingImposter: TLoadingImposterEvent;     { 50 }
    FOnImposterLoaded: TImposterLoadedEvent;       { 58 }
    FPixelBuffer: TOSWMemoryViewer;                { 60 }
    FFBOEnable: Boolean;                           { 64 }
    FMagFilter: TGLMagFilter;                      { 65 }
    FMinFilter: TGLMinFilter;                      { 66 }
    FCompression: TOSWTextureCompression;          { 67 }
    FMinDistance: Single;                          { 68 }
    FMinDistance2: Single;                         { 6C }
    FLighting: TSIBLigthing;                       { 70 }
    procedure SetRenderPoint(Value: TOSWRenderPoint);
    procedure SetBackColor(Value: TOSWColor);
    procedure SetBuildOffset(Value: TOSWCoordinates);
    procedure SetImposterReference(Value: TImposterReference);
    procedure SetFBOEnable(Value: Boolean);
    procedure SetMinDistance(Value: Single);
    procedure SetLighting(Value: TSIBLigthing);
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Sub_00890854(Sender: TObject); override;
    function Sub_0055DF54: TImposter; virtual;
    procedure Sub_0055DF64(Sender: TObject; var rci: TRenderContextInfo); virtual;
    procedure Sub_0055F498(var rci: TRenderContextInfo; AObject: TOSWBaseSceneObject; AMaterial: TObject;
      Imposter: TImposter); virtual; abstract;
    procedure Sub_0055E0B8(Imposter: TImposter; Bitmap: TOSWBitmap32); virtual;
    procedure Sub_0055DEC4;
    function Sub_0055E024: Cardinal;
    function Sub_0055E118(AObject: TOSWBaseSceneObject; AMaterial: TObject): TImposter;
    function Sub_0055E158(AObject: TOSWBaseSceneObject; AMaterial: TObject): TImposter;
    procedure Sub_0055E1F8(Sender: TObject);
    procedure Sub_0055E240(const Size: TImposterTextureSize; Imposter: TImposter);
    procedure Sub_0055E3B4(Imposter: TImposter);
  published
    property RenderPoint: TOSWRenderPoint read FRenderPoint write SetRenderPoint;
    property BackColor: TOSWColor read FBackColor write SetBackColor;
    property BuildOffset: TOSWCoordinates read FBuildOffset write SetBuildOffset;
    property ImposterOptions: TImposterOptions read FImposterOptions write FImposterOptions default [impoAlphaTest];
    property ImposterReference: TImposterReference read FImposterReference write SetImposterReference
      default irCenter;
    property AlphaTreshold: Single read FAlphaTreshold write FAlphaTreshold;
    property OnLoadingImposter: TLoadingImposterEvent read FOnLoadingImposter write FOnLoadingImposter;
    property OnImposterLoaded: TImposterLoadedEvent read FOnImposterLoaded write FOnImposterLoaded;
    property ImposterRegister: TPersistentObjectList read FImposterRegister;
    property PixelBuffer: TOSWMemoryViewer read FPixelBuffer write FPixelBuffer;
    property FBOEnable: Boolean read FFBOEnable write SetFBOEnable;
    property MagFilter: TGLMagFilter read FMagFilter write FMagFilter default maLinear;
    property MinFilter: TGLMinFilter read FMinFilter write FMinFilter default miLinear;
    property Compression: TOSWTextureCompression read FCompression write FCompression default tcDefault;
    property MinDistance: Single read FMinDistance write SetMinDistance;
    property MinDistance2: Single read FMinDistance2;
    property Lighting: TSIBLigthing read FLighting write SetLighting default siblStaticLighting;
  end;

  TOSWStaticImposterBuilderCorona = class(TCollectionItem)
  private
    FSamples: Integer;                             { 0C }
    FElevation: Single;                            { 10 }
    FSampleBaseIndex: Integer;                     { 14 }
    procedure SetSamples(Value: Integer);
    procedure SetElevation(Value: Single);
  protected
    function GetDisplayName: string; override;
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    property SampleBaseIndex: Integer read FSampleBaseIndex;
  published
    property Samples: Integer read FSamples write SetSamples default 8;
    property Elevation: Single read FElevation write SetElevation;
  end;

  TCoronaTangentLookup = record
    MinTan, MaxTan: Single;
    Corona: TOSWStaticImposterBuilderCorona;
  end;

  TOSWStaticImposterBuilderCoronas = class(TOwnedCollection)
  private
    FCoronaTangentLookup: array of TCoronaTangentLookup; { 1C }
  protected
    procedure Update(Item: TCollectionItem); override;
  public
    constructor Create(AOwner: TPersistent);
    procedure EndUpdate; override;
    procedure Sub_0055E6D4; virtual;
    function Sub_0055E65C: TOSWStaticImposterBuilderCorona;
    function Sub_0055E674(Samples: Integer; Elevation: Single): TOSWStaticImposterBuilderCorona;
    function Sub_0055E6AC(Index: Integer): TOSWStaticImposterBuilderCorona;
    function Sub_0055E730: Integer;
    procedure Sub_0055E760;
    procedure Sub_0055E79C;
    function Sub_0055E8FC(Tangent: Single): TOSWStaticImposterBuilderCorona;
    property Items[Index: Integer]: TOSWStaticImposterBuilderCorona read Sub_0055E6AC; default;
  end;

  TStaticImposter = class(TImposter)
  public
    procedure Sub_0055CBBC(var rci: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector; Size: Single); override;
    procedure Sub_0055D604(const ObjPos: TVector; const LocalCameraPos: TVector; Size: Single; Index: Integer); override;
    procedure Sub_0055D85C(var rci: TRenderContextInfo; const Matrix: TMatrix; Index: Integer); override;
  end;

  TOSWStaticImposterBuilder = class(TOSWImposterBuilder)
  private
    FCoronas: TOSWStaticImposterBuilderCoronas;    { 78 }
    FSampleSize: Integer;                          { 7C }
    FTextureSize: TImposterTextureSize;                       { 80 }
    FSamplesPerAxis: TImposterTextureSize;                    { 88 }
    FInvSamplesPerAxis: array[0..1] of Single;     { 90 }
    FSamplingRatioBias: Single;                    { 98 }
    FInvSamplingRatioBias: Single;                 { 9C }
    FSamplesAlphaScale: Single;                    { A0 }
    procedure SetCoronas(Value: TOSWStaticImposterBuilderCoronas);
    procedure SetSampleSize(Value: Integer);
    procedure SetSamplingRatioBias(Value: Single);
    function IsStoredSamplingRatioBias: Boolean;
    procedure SetSamplesAlphaScale(Value: Single);
    function IsStoredSamplesAlphaScale: Boolean;
    function GetTextureSizeInfo: string;
    procedure SetTextureSizeInfo(const Value: string);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function Sub_0055DF54: TImposter; override;
    procedure Sub_0055F498(var rci: TRenderContextInfo; AObject: TOSWBaseSceneObject; AMaterial: TObject;
      Imposter: TImposter); override;
    procedure Sub_0055E0B8(Imposter: TImposter; Bitmap: TOSWBitmap32); override;
    procedure Sub_0055F4E4(Imposter: TImposter);
    procedure Sub_0055F5B0(var rci: TRenderContextInfo; AObject: TOSWBaseSceneObject; AMaterial: TObject;
      Imposter: TImposter);
    function Sub_0055FE04: TImposterTextureSize;
    function Sub_0055FF18: Single;
    property TextureSize: TImposterTextureSize read FTextureSize;
    property SamplesPerAxis: TImposterTextureSize read FSamplesPerAxis;
  published
    property Coronas: TOSWStaticImposterBuilderCoronas read FCoronas write SetCoronas;
    property SampleSize: Integer read FSampleSize write SetSampleSize default 32;
    property SamplingRatioBias: Single read FSamplingRatioBias write SetSamplingRatioBias
      stored IsStoredSamplingRatioBias;
    property SamplesAlphaScale: Single read FSamplesAlphaScale write SetSamplesAlphaScale
      stored IsStoredSamplesAlphaScale;
    property TextureSizeInfo: string read GetTextureSizeInfo write SetTextureSizeInfo stored False;
  end;

implementation

uses
  D7Compare, Math, OSWOpenGL, OSWXOpenGL, OSWGeometry, OSWState, OSWUtils, D7FloatStr;

type
  PAffine = ^TAffineVector;

const
  { 0x8F62A8: vertical offset of the imposter quad by reference (centre, top, bottom) }
  cReferenceOffsets: array[TImposterReference] of Single = (0, -1, 1);
  { 0x8F62B4 / 0x8F62BC: GL filter values }
  cMagFilters: array[TGLMagFilter] of Cardinal = (GL_NEAREST, GL_LINEAR);
  cMinFilters: array[TGLMinFilter] of Cardinal = (GL_NEAREST, GL_LINEAR, GL_NEAREST_MIPMAP_NEAREST,
    GL_LINEAR_MIPMAP_NEAREST, GL_NEAREST_MIPMAP_LINEAR, GL_LINEAR_MIPMAP_LINEAR);
  { 0x8F62D4: anisotropy by texture anisotropy level 1..5 }
  cAnisotropies: array[1..5] of Integer = (1, 2, 4, 8, 16);
  { 0x8F62E8: the full texture extents }
  cFullTexExtents: TVector = (0, 0, 1, 1);
  { 0x8F62F8 / 0x8F6308: texture corners of the batched quads (S0, T0, S1, T1) }
  cTexCorners: TVector = (0, 0, 1, 1);
  cTexCorners2: TVector = (0, 0, 1, 1);
  { OSWGeometry constants the native code reads (values copied from the executable) }
  cPI: Single = 3.1415927;                       { 0x8F4BDC }
  cPIdiv180: Single = 0.017453292;               { 0x8F4BE0 }
  c2PI: Single = 6.2831855;                      { 0x8F4BE8 }
  cInv2PI: Single = 0.15915494;                  { 0x8F4BF8 }
  cXHmgVector: TVector = (1, 0, 0, 0);           { 0x8F4AA4 }
  cYHmgVector: TVector = (0, 1, 0, 0);           { 0x8F4AB4 }
  cZVector: TAffineVector = (0, 0, 1);           { 0x8F4B14 }
  cXYZHmgVector: TVector = (1, 1, 1, 1);         { 0x8F4AF4 }
  cColorWhite: TVector = (1, 1, 1, 1);           { OSWTexture 0x8F590C }

{ 0x4A6A5C: fistp under the current control word }
function GeomRound(X: Single): Integer; inline;
begin
  Result := Round(X);
end;

{ 0x4A6AA0: Floor (truncating control word, decremented for a negative fraction) }
function GeomFloor(X: Single): Integer;
var
  F: Extended;
begin
  Result := Trunc(X);
  F := X - Result;
  if NotTrue(F >= 0) then  { 4A6ACC }
    Dec(Result);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TImposter                                                                                                         }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x55C4E0 }
constructor TImposter.Create(ABuilder: TOSWImposterBuilder);
begin
  inherited Create;
  FBuilder := ABuilder;
  FTexture := TOSWTextureHandle.Create;
  ABuilder.FImposterRegister.Add(Self);
  FAspectRatio := 1;
  FOnRadius := nil;
  FOnRender := nil;
  FVertices := nil;
  FTexCoords := nil;
  FNormals := nil;
  if FBuilder.FFBOEnable and GL_EXT_framebuffer_object then
    FFrameBuffer := TOSWFBOHandle.Create
  else
    FFrameBuffer := nil;
  FMipmapsBuilt := False;
end;

{ 0x55C598 }
destructor TImposter.Destroy;
begin
  if FBuilder <> nil then
    FBuilder.Sub_0055E3B4(Self);
  FTexture.Free;
  FVertices.Free;
  FTexCoords.Free;
  FNormals.Free;
  if FFrameBuffer <> nil then
    FFrameBuffer.Free;
  inherited Destroy;
end;

{ 0x55C600: allocates and sets up the texture }
procedure TImposter.Sub_0055C600;
var
  Wrap: Cardinal;
  A: Integer;
begin
  if FTexture.Handle = 0 then
  begin
    FTexture.Sub_004C06C0;
    glBindTexture(GL_TEXTURE_2D, FTexture.Handle);
    if GL_EXT_texture_edge_clamp then
      Wrap := GL_CLAMP_TO_EDGE
    else
      Wrap := GL_CLAMP;
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, Wrap);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, Wrap);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, cMinFilters[FBuilder.FMinFilter]);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, cMagFilters[FBuilder.FMagFilter]);
    if GL_EXT_texture_filter_anisotropic and (MaxAnisotropy > 0) and (OSWTexture.Var_008F5AAC <> 0) then
    begin
      A := cAnisotropies[OSWTexture.Var_008F5AAC];
      if A <= MaxAnisotropy then
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAX_ANISOTROPY_EXT, A)
      else
        glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAX_ANISOTROPY_EXT, Trunc(MaxAnisotropy));
    end;
  end;
end;

{ the render states saved by 0x55C71C / 0x55D070 and restored by 0x55CD60 / 0x55DAF4 }
procedure SaveImposterStates(I: TImposter; States: TOSWStateCache);
begin
  I.FSavedLighting := stLighting in States.States;
  I.FSavedCullFace := stCullFace in States.States;
  I.FSavedTexture2D := stTexture2D in States.States;
  I.FSavedAlphaTest := stAlphaTest in States.States;
  I.FSavedAlphaFunc := Ord(States.AlphaFunc);
  I.FSavedAlphaRef := States.AlphaRef;
  I.FSavedBlend := stBlend in States.States;
  I.FSavedBlendSrc := Ord(States.BlendSrcAlpha);
  I.FSavedBlendDst := Ord(States.BlendDstAlpha);
  glGetFloatv(GL_CURRENT_COLOR, @I.FSavedColor);
end;

{ shared tail of 0x55C71C and 0x55D070: render states, texture and the four corners of the quad }
procedure SetupImposterRender(I: TImposter; var rci: TRenderContextInfo);
var
  States: TOSWStateCache;
  D, Size, A, B, C: Single;
  M: TMatrix;
begin
  States := TOSWStateCache(rci.GLStates);
  if I.FBuilder.FLighting <> siblLocalLighting then
  begin
    States.Sub_0088EFE8(8);
    States.Sub_0088EFE8(4);
  end
  else
    States.Sub_0088EF90(4);
  States.Sub_0088EF90(20);
  if impoAlphaTest in I.FBuilder.FImposterOptions then
  begin
    States.Sub_0088EF90(0);
    States.Sub_0088FB34(7, I.FBuilder.FAlphaTreshold);
  end
  else
    States.Sub_0088EFE8(0);
  if impoBlended in I.FBuilder.FImposterOptions then
  begin
    States.Sub_0088EF90(2);
    States.Sub_0088FB78(6, 7);
  end
  else
    States.Sub_0088EFE8(2);
  States.Sub_0088F8A8(0, GL_TEXTURE_2D, I.FTexture.Handle);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, cMinFilters[I.FBuilder.FMinFilter]);
  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, cMagFilters[I.FBuilder.FMagFilter]);
  if not I.FMipmapsBuilt then
  begin
    I.FMipmapsBuilt := True;
    if (I.FFrameBuffer <> nil) and (Ord(I.FBuilder.FMinFilter) > 1) then
      glGenerateMipmapEXT(GL_TEXTURE_2D);
  end;
  if I.FBuilder.FLighting <> siblLocalLighting then
    if I.FModulated then
    begin
      glColor4fv(@cXYZHmgVector);
      glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_MODULATE);
    end
    else
      glTexEnvi(GL_TEXTURE_ENV, GL_TEXTURE_ENV_MODE, GL_REPLACE);
  glGetFloatv(GL_MODELVIEW_MATRIX, @M);
  I.FRight[0] := M[0][0];
  I.FRight[1] := M[1][0];
  I.FRight[2] := M[2][0];
  OSWGeometry.Sub_004A3418(I.FRight);
  I.FUp[0] := M[0][1];
  I.FUp[1] := M[1][1];
  I.FUp[2] := M[2][1];
  OSWGeometry.Sub_004A3418(I.FUp);
  if impoPerspectiveCorrection in I.FBuilder.FImposterOptions then
  begin
    D := OSWGeometry.Sub_004A29E8(I.FUp, cYHmgVector);
    I.FUp := OSWGeometry.Sub_004A2DB0(I.FUp, cYHmgVector, Abs(D));
    OSWGeometry.Sub_004A3418(I.FUp);
    Size := OSWGeometry.Sub_004A6E64(1 / D, 1, 1.414) * I.FSize;
  end
  else
    Size := I.FSize;
  A := Sqrt(I.FAspectRatio);
  B := 1 / A;
  C := cReferenceOffsets[I.FBuilder.FImposterReference] * Size * B;
  A := A * Size;
  B := B * Size;
  I.FCorners[0] := OSWGeometry.Sub_004A257C(OSWGeometry.Sub_004A2888(I.FRight, I.FUp, A, B + C), I.FBuildOffset);
  I.FCorners[1] := OSWGeometry.Sub_004A257C(OSWGeometry.Sub_004A2888(I.FRight, I.FUp, -A, B + C), I.FBuildOffset);
  I.FCorners[2] := OSWGeometry.Sub_004A257C(OSWGeometry.Sub_004A2888(I.FRight, I.FUp, -A, -B + C), I.FBuildOffset);
  I.FCorners[3] := OSWGeometry.Sub_004A257C(OSWGeometry.Sub_004A2888(I.FRight, I.FUp, A, -B + C), I.FBuildOffset);
end;

{ 0x55C71C: begin render (immediate mode) }
procedure TImposter.Sub_0055C71C(var rci: TRenderContextInfo);
begin
  if FBuilder.FLighting = siblLocalLighting then
    Sub_0055CE08(rci);
  SaveImposterStates(Self, TOSWStateCache(rci.GLStates));
  SetupImposterRender(Self, rci);
  glBegin(GL_QUADS);
end;

{ 0x55CBBC: render one imposter with the full texture }
procedure TImposter.Sub_0055CBBC(var rci: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector; Size: Single);
begin
  Sub_0055CBD0(cFullTexExtents, ObjPos, Size);
end;

{ 0x55CBD0: emits the quad of the imposter at ObjPos with the texture extents (S0, T0, S1, T1) }
procedure TImposter.Sub_0055CBD0(const TexExtents: TVector; const ObjPos: TVector; Size: Single);
var
  V: TVector;
begin
  if FBuilder.FLighting = siblLocalLighting then
  begin
    V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[0], Size);
    glTexCoord2f(TexExtents[2], TexExtents[3]);
    glNormal3fv(@FNormal);
    glVertex3fv(@V);
    V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[1], Size);
    glTexCoord2f(TexExtents[0], TexExtents[3]);
    glNormal3fv(@FNormal);
    glVertex3fv(@V);
    V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[2], Size);
    glTexCoord2f(TexExtents[0], TexExtents[1]);
    glNormal3fv(@FNormal);
    glVertex3fv(@V);
    V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[3], Size);
    glTexCoord2f(TexExtents[2], TexExtents[1]);
    glNormal3fv(@FNormal);
    glVertex3fv(@V);
  end
  else
  begin
    V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[0], Size);
    glTexCoord2f(TexExtents[2], TexExtents[3]);
    glVertex3fv(@V);
    V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[1], Size);
    glTexCoord2f(TexExtents[0], TexExtents[3]);
    glVertex3fv(@V);
    V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[2], Size);
    glTexCoord2f(TexExtents[0], TexExtents[1]);
    glVertex3fv(@V);
    V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[3], Size);
    glTexCoord2f(TexExtents[2], TexExtents[1]);
    glVertex3fv(@V);
  end;
end;

{ the render states restore shared by 0x55CD60 and 0x55DAF4 }
procedure RestoreImposterStates(I: TImposter; var rci: TRenderContextInfo);
var
  States: TOSWStateCache;
begin
  States := TOSWStateCache(rci.GLStates);
  States.Sub_0088F0E0(2, I.FSavedBlend);
  States.Sub_0088FB78(I.FSavedBlendSrc, I.FSavedBlendDst);
  States.Sub_0088F0E0(0, I.FSavedAlphaTest);
  States.Sub_0088FB34(I.FSavedAlphaFunc, I.FSavedAlphaRef);
  States.Sub_0088F0E0($14, I.FSavedTexture2D);
  States.Sub_0088F0E0(4, I.FSavedCullFace);
  States.Sub_0088F0E0(8, I.FSavedLighting);
  glColor4fv(@I.FSavedColor);
  if I.FBuilder.FLighting = siblLocalLighting then
    I.Sub_0055D034(rci);
end;

{ 0x55CD60: end render (immediate mode) }
procedure TImposter.Sub_0055CD60(var rci: TRenderContextInfo);
begin
  glEnd;
  RestoreImposterStates(Self, rci);
end;

{ 0x55CE04 }
procedure TImposter.Sub_0055CE04(AObject: TOSWBaseSceneObject);
begin
  FImpostoredObject := AObject;
end;

{ 0x55CE08: local lighting: the normal of the quad and the material colours lit by the first light }
procedure TImposter.Sub_0055CE08(var rci: TRenderContextInfo);
var
  CosAngle, Dist, Blend: Single;
  Shininess: Single;
  LightDir: TAffineVector;
  LightPos, CamDir, Emission, Ambient, Diffuse, Specular: TVector;
  Light: TOSWLightSource;
  Front: TOSWFaceProperties;
  States: TOSWStateCache;
begin
  if FMaterial = nil then
    OSWGeometry.Sub_004A56E4(FCorners[0], FCorners[1], FCorners[2], FNormal)
  else
  begin
    if (rci.scene <> nil) and (TOSWScene(rci.scene).CurrentGLCamera <> nil) then
      Light := TOSWScene(rci.scene).Sub_004D0890
    else
      Light := nil;
    if Light <> nil then
    begin
      LightPos := Light.Sub_004CA428;
      CamDir := TOSWScene(rci.scene).CurrentGLCamera.FLastDirection;   { camera +B8 (0x55CE67) }
      FNormal[0] := CamDir[0];
      FNormal[1] := CamDir[1];
      FNormal[2] := CamDir[2];
      LightPos[1] := 0;
      Dist := OSWGeometry.Sub_004A3224(LightPos);
      CamDir[3] := 0;
      OSWGeometry.Sub_004A3418(CamDir);
      CosAngle := OSWGeometry.Sub_004A29E8(CamDir, LightPos);
      Blend := (CosAngle + Dist) / (Dist * 2.0);
      Blend := Blend * 0.5;
      LightDir := Light.SpotDirection.Sub_00890D28;
      OSWGeometry.Sub_004A328C(LightDir);
      OSWGeometry.Sub_004A359C(FNormal);
      OSWGeometry.Sub_004A328C(FNormal);
      OSWGeometry.Sub_004A2D38(FNormal, LightDir, Blend, FNormal);
      OSWGeometry.Sub_004A328C(FNormal);
      Front := TOSWLibMaterial(FMaterial).Material.FrontProperties;
      Emission := Front.Emission.Color;
      Ambient := OSWGeometry.Sub_004A2DB0(Front.Ambient.Color, cColorWhite, Blend);
      Diffuse := OSWGeometry.Sub_004A2DB0(Front.Diffuse.Color, cColorWhite, Blend);
      Specular := Front.Specular.Color;
      Shininess := Front.Shininess;
      States := TOSWStateCache(rci.GLStates);
      if stLighting in States.States then
        States.Sub_0088F3E8($404, Emission, Ambient, Diffuse, Specular, GeomRound(Shininess))
      else
        glColor4fv(@Diffuse);
    end
    else
    begin
      OSWGeometry.Sub_004A56E4(FCorners[0], FCorners[1], FCorners[2], FNormal);
      TOSWLibMaterial(FMaterial).Sub_004F00C0(rci);
    end;
  end;
end;

{ 0x55D034: local lighting: restores the material after 0x55CE08 }
procedure TImposter.Sub_0055D034(var rci: TRenderContextInfo);
var
  Light: TOSWLightSource;
begin
  if FMaterial <> nil then
  begin
    if (rci.scene <> nil) and (TOSWScene(rci.scene).CurrentGLCamera <> nil) then
      Light := TOSWScene(rci.scene).Sub_004D0890
    else
      Light := nil;
    if Light <> nil then
      TOSWStateCache(rci.GLStates).Sub_0088F7BC
    else
      TOSWLibMaterial(FMaterial).Sub_004F00CC(rci);
  end;
end;

{ 0x55D070: begin render of a batch of Count quads (vertex arrays) }
procedure TImposter.Sub_0055D070(var rci: TRenderContextInfo; Count: Integer);
var
  N: Integer;
begin
  if FVertices = nil then
    FVertices := TAffineVectorList.Create;
  if FTexCoords = nil then
    FTexCoords := TAffineVectorList.Create;
  if (FBuilder.FLighting = siblLocalLighting) and (FNormals = nil) then
    FNormals := TAffineVectorList.Create;
  if FRequestCount shl 2 > FVertices.Count then
    FVertices.Sub_004A95B4(FRequestCount shl 2);
  if FRequestCount shl 2 > FTexCoords.Count then
    FTexCoords.Sub_004A95B4(FRequestCount shl 2);
  if (FBuilder.FLighting = siblLocalLighting) and (FRequestCount shl 2 > FNormals.Count) then
    FNormals.Sub_004A95B4(FRequestCount shl 2);
  N := Count shl 2;
  if N > FVertices.Count then
    FVertices.Sub_004A95B4(N);
  if N > FTexCoords.Count then
    FTexCoords.Sub_004A95B4(N);
  if (FBuilder.FLighting = siblLocalLighting) and (Count shl 2 > FNormals.Count) then
    FNormals.Sub_004A95B4(Count shl 2);
  if FBuilder.FLighting = siblLocalLighting then
    Sub_0055CE08(rci);
  SaveImposterStates(Self, TOSWStateCache(rci.GLStates));
  SetupImposterRender(Self, rci);
end;

{ 0x55D604: stores the quad Index of the batch (billboard at ObjPos) }
procedure TImposter.Sub_0055D604(const ObjPos: TVector; const LocalCameraPos: TVector; Size: Single; Index: Integer);
var
  K: Integer;
  V: TAffineVector;
  T: TVector;
begin
  K := Index * 4;
  V[0] := cTexCorners[2]; V[1] := cTexCorners[3]; V[2] := 0;
  FTexCoords.List^[K] := V;
  T := OSWGeometry.Sub_004A2968(ObjPos, FCorners[0], Size);
  FVertices.List^[K] := PAffine(@T)^;
  V[0] := cTexCorners[0]; V[1] := cTexCorners[3]; V[2] := 0;
  FTexCoords.List^[K + 1] := V;
  T := OSWGeometry.Sub_004A2968(ObjPos, FCorners[1], Size);
  FVertices.List^[K + 1] := PAffine(@T)^;
  V[0] := cTexCorners[0]; V[1] := cTexCorners[1]; V[2] := 0;
  FTexCoords.List^[K + 2] := V;
  T := OSWGeometry.Sub_004A2968(ObjPos, FCorners[2], Size);
  FVertices.List^[K + 2] := PAffine(@T)^;
  V[0] := cTexCorners[2]; V[1] := cTexCorners[1]; V[2] := 0;
  FTexCoords.List^[K + 3] := V;
  T := OSWGeometry.Sub_004A2968(ObjPos, FCorners[3], Size);
  FVertices.List^[K + 3] := PAffine(@T)^;
  if FBuilder.FLighting = siblLocalLighting then
  begin
    FNormals.List^[K] := FNormal;
    FNormals.List^[K + 1] := FNormal;
    FNormals.List^[K + 2] := FNormal;
    FNormals.List^[K + 3] := FNormal;
  end;
end;

{ 0x55D85C: stores the quad Index of the batch (billboard of the object matrix) }
procedure TImposter.Sub_0055D85C(var rci: TRenderContextInfo; const Matrix: TMatrix; Index: Integer);
var
  S: Single;
  J: Integer;
  V: TAffineVector;
  P, T: TVector;
begin
  P := Matrix[3];
  S := OSWGeometry.Sub_004A6C5C(OSWGeometry.Sub_004A3224(Matrix[0]), OSWGeometry.Sub_004A3224(Matrix[1]),
    OSWGeometry.Sub_004A3224(Matrix[2]));
  J := Index * 4;
  V[0] := cTexCorners2[2]; V[1] := cTexCorners2[3]; V[2] := 0;
  FTexCoords.List^[J] := V;
  T := OSWGeometry.Sub_004A2968(P, FCorners[0], S);
  FVertices.List^[J] := PAffine(@T)^;
  V[0] := cTexCorners2[0]; V[1] := cTexCorners2[3]; V[2] := 0;
  FTexCoords.List^[J + 1] := V;
  T := OSWGeometry.Sub_004A2968(P, FCorners[1], S);
  FVertices.List^[J + 1] := PAffine(@T)^;
  V[0] := cTexCorners2[0]; V[1] := cTexCorners2[1]; V[2] := 0;
  FTexCoords.List^[J + 2] := V;
  T := OSWGeometry.Sub_004A2968(P, FCorners[2], S);
  FVertices.List^[J + 2] := PAffine(@T)^;
  V[0] := cTexCorners2[2]; V[1] := cTexCorners2[1]; V[2] := 0;
  FTexCoords.List^[J + 3] := V;
  T := OSWGeometry.Sub_004A2968(P, FCorners[3], S);
  FVertices.List^[J + 3] := PAffine(@T)^;
  if FBuilder.FLighting = siblLocalLighting then
  begin
    FNormals.List^[J] := FNormal;
    FNormals.List^[J + 1] := FNormal;
    FNormals.List^[J + 2] := FNormal;
    FNormals.List^[J + 3] := FNormal;
  end;
end;

{ 0x55DAF4: draws the batch of Count quads and restores the render states }
procedure TImposter.Sub_0055DAF4(var rci: TRenderContextInfo; Count: Integer);
begin
  glEnableClientState(GL_VERTEX_ARRAY);
  glVertexPointer(3, GL_FLOAT, 0, FVertices.List);
  if FBuilder.FLighting = siblLocalLighting then
  begin
    glEnableClientState(GL_NORMAL_ARRAY);
    glNormalPointer(GL_FLOAT, 0, FNormals.List);
  end;
  xglEnableClientState(GL_TEXTURE_COORD_ARRAY);
  xglTexCoordPointer(2, GL_FLOAT, 12, FTexCoords.List);
  if GL_EXT_compiled_vertex_array then
    glLockArraysEXT(0, Count * 4);
  glDrawArrays(GL_QUADS, 0, Count * 4);
  if GL_EXT_compiled_vertex_array then
    glUnlockArraysEXT;
  xglDisableClientState(GL_TEXTURE_COORD_ARRAY);
  if FBuilder.FLighting = siblLocalLighting then
    glDisableClientState(GL_NORMAL_ARRAY);
  glDisableClientState(GL_VERTEX_ARRAY);
  RestoreImposterStates(Self, rci);
end;

{ 0x55DC74: renders one imposter (begin, render, end) }
procedure TImposter.Sub_0055DC74(var rci: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector; Size: Single);
begin
  Sub_0055C71C(rci);
  Sub_0055CBBC(rci, ObjPos, LocalCameraPos, Size);
  Sub_0055CD60(rci);
end;

{ 0x55DCAC: the imposter texture is still valid for the current camera and light }
function TImposter.Sub_0055DCAC(var rci: TRenderContextInfo; ColorTolerance, DistanceTolerance: Single): Boolean;
var
  V, M: TVector;
  U, W: TAffineVector;
  Light: TOSWLightSource;
begin
  if (FBuilder.FLighting = siblLocalLighting) or (FBuilder.FLighting = siblNoLighting) then
  begin
    Result := True;
    Exit;
  end;
  Result := False;
  V := OSWGeometry.Sub_004A257C(FSceneAmbient, TOSWScene(rci.scene).CurrentBuffer.AmbientColor.Color);
  if OSWGeometry.Sub_004A3224(V) > ColorTolerance then Exit;
  Light := TOSWScene(rci.scene).Sub_004D0890;
  if Light <> nil then
  begin
    M := Light.Sub_004CA428;
    OSWGeometry.Sub_004A21A0(U, M);
    W := OSWGeometry.Sub_004A2504(FLightPosition, U);
    if OSWGeometry.Sub_004A31FC(W) > DistanceTolerance then Exit;
    V := OSWGeometry.Sub_004A257C(FLightAmbient, Light.Ambient.Color);
    if OSWGeometry.Sub_004A3224(V) > ColorTolerance then Exit;
    V := OSWGeometry.Sub_004A257C(FLightDiffuse, Light.Diffuse.Color);
    if OSWGeometry.Sub_004A3224(V) > ColorTolerance then Exit;
  end;
  Result := True;
end;

{ 0x55DD98 }
function TImposter.Sub_0055DD98: Boolean;
begin
  Result := FTexture.Handle <> 0;
end;

{ 0x55DDA4: destroys the GL handles }
procedure TImposter.Sub_0055DDA4;
begin
  OSWContext.Sub_004C0710(FTexture);
  if FFrameBuffer = nil then Exit;
  OSWContext.Sub_004C0710(FFrameBuffer);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWImposterBuilder                                                                                               }
{ ---------------------------------------------------------------------------------------------------------------- }

const
  cClrTransparent: TVector = (0, 0, 0, 0);      { OSWTexture 0x8F58BC }
  cNullHmgPoint: TVector = (0, 0, 0, 1);         { OSWGeometry 0x8F4B34 }

{ 0x55DDC0 }
constructor TOSWImposterBuilder.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FImposterRegister := TPersistentObjectList.Create;
  FBackColor := TOSWColor.Create(Self, cClrTransparent, nil);
  FBuildOffset := TOSWCoordinates.Create(Self, cNullHmgPoint, csPoint);
  FImposterOptions := [impoAlphaTest];
  FAlphaTreshold := 0.5;
  FMinDistance := 0;
  FMinDistance2 := 0;
  FFBOEnable := True;
  FLighting := siblStaticLighting;
end;

{ 0x55DE60 }
destructor TOSWImposterBuilder.Destroy;
var
  I: Integer;
begin
  FBuildOffset.Free;
  FBackColor.Free;
  for I := 0 to FImposterRegister.Count - 1 do
    TImposter(FImposterRegister.Get(I)).FBuilder := nil;
  FImposterRegister.CleanAndDestroy;
  inherited Destroy;
end;

{ 0x55DEC4: detaches every imposter of the register and clears it }
procedure TOSWImposterBuilder.Sub_0055DEC4;
var
  I: Integer;
begin
  for I := 0 to FImposterRegister.Count - 1 do
    TImposter(FImposterRegister.Get(I)).FBuilder := nil;
  FImposterRegister.Clean;
end;

{ 0x55DEF8 }
procedure TOSWImposterBuilder.Notification(AComponent: TComponent; Operation: TOperation);
var
  I: Integer;
  Item: TImposter;
begin
  if Operation = opRemove then
  begin
    if AComponent = FRenderPoint then
      FRenderPoint := nil;
    if AComponent = FPixelBuffer then
      FPixelBuffer := nil;
    for I := FImposterRegister.Count - 1 downto 0 do
    begin
      Item := TImposter(FImposterRegister.Get(I));
      if Item.FImpostoredObject = AComponent then
      begin
        Item.Free;
        Break;
      end;
    end;
  end;
  inherited Notification(AComponent, Operation);
end;

{ 0x55DF54: creates an imposter of this builder }
function TOSWImposterBuilder.Sub_0055DF54: TImposter;
begin
  Result := TImposter.Create(Self);
end;

{ 0x55DF64: callback of the render point: builds the imposters whose texture is not allocated yet }
procedure TOSWImposterBuilder.Sub_0055DF64(Sender: TObject; var rci: TRenderContextInfo);
var
  I: Integer;
  Bmp: TOSWBitmap32;
  It: TImposter;
begin
  for I := 0 to FImposterRegister.Count - 1 do
  begin
    It := TImposter(FImposterRegister.Get(I));
    if (It.FImpostoredObject <> nil) and (It.FTexture.Handle = 0) then
    begin
      if Assigned(FOnLoadingImposter) then
        Bmp := FOnLoadingImposter(Self, It.FImpostoredObject, It.FMaterial, It)
      else
        Bmp := nil;
      if Bmp = nil then
        Sub_0055F498(rci, It.FImpostoredObject, It.FMaterial, It)
      else
      begin
        Sub_0055E0B8(It, Bmp);
        Bmp.Free;
      end;
      if Assigned(FOnImposterLoaded) then
        FOnImposterLoaded(Self, It.FImpostoredObject, It.FMaterial, It);
    end;
  end;
end;

{ 0x55E024: the internal format of the imposter textures }
function TOSWImposterBuilder.Sub_0055E024: Cardinal;
var
  M: TOSWTextureCompression;
begin
  if GL_ARB_texture_compression and (Ord(GetGLVendor) <> 2) then
  begin
    M := FCompression;
    if M = tcDefault then
      if OSWTexture.Var_008F5AA8 = tcDefault then
        M := tcNone
      else
        M := OSWTexture.Var_008F5AA8;
  end
  else
    M := tcNone;
  if (M = tcNone) or (FFBOEnable and Assigned(FOnLoadingImposter)) then
    Result := GL_RGBA8
  else
  begin
    case M of
      tcStandard: glHint(GL_TEXTURE_COMPRESSION_HINT_ARB, GL_DONT_CARE);
      tcHighQuality: glHint(GL_TEXTURE_COMPRESSION_HINT_ARB, GL_NICEST);
      tcHighSpeed: glHint(GL_TEXTURE_COMPRESSION_HINT_ARB, GL_FASTEST);
    end;
    Result := GL_COMPRESSED_RGBA_ARB;
  end;
end;

{ 0x55E0B8: loads the imposter texture from a bitmap }
procedure TOSWImposterBuilder.Sub_0055E0B8(Imposter: TImposter; Bitmap: TOSWBitmap32);
begin
  Imposter.Sub_0055C600;
  Bitmap.Sub_004C2960(GL_TEXTURE_2D, FMinFilter, Sub_0055E024);
end;

{ 0x55E0E0: change notification: releases the imposter textures }
procedure TOSWImposterBuilder.Sub_00890854(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to FImposterRegister.Count - 1 do
    TImposter(FImposterRegister.Get(I)).Sub_0055DDA4;
  inherited Sub_00890854(Sender);
end;

{ 0x55E118: the registered imposter of the object and material }
function TOSWImposterBuilder.Sub_0055E118(AObject: TOSWBaseSceneObject; AMaterial: TObject): TImposter;
var
  I: Integer;
begin
  for I := 0 to FImposterRegister.Count - 1 do
  begin
    Result := TImposter(FImposterRegister.Get(I));
    if (Result.FImpostoredObject = AObject) and (AMaterial = Result.FMaterial) then
      Exit;
  end;
  Result := nil;
end;

{ 0x55E158: requests the imposter of the object and material (created on first request) }
function TOSWImposterBuilder.Sub_0055E158(AObject: TOSWBaseSceneObject; AMaterial: TObject): TImposter;
begin
  Result := nil;
  if AObject <> nil then
  begin
    Result := Sub_0055E118(AObject, AMaterial);
    if Result = nil then
    begin
      Result := Sub_0055DF54;
      Result.Sub_0055CE04(AObject);
      Result.FMaterial := AMaterial;
    end;
    Inc(Result.FRequestCount);
  end;
end;

{ 0x55E198 }
procedure TOSWImposterBuilder.SetLighting(Value: TSIBLigthing);
begin
  if Value = FLighting then Exit;
  FLighting := Value;
  Sub_00890854(Self);
end;

{ 0x55E1A8 }
procedure TOSWImposterBuilder.SetRenderPoint(Value: TOSWRenderPoint);
begin
  if Value <> FRenderPoint then
  begin
    if FRenderPoint <> nil then
    begin
      OSWMisc.Sub_00890844(FRenderPoint, Self);
      FRenderPoint.Sub_004CEFB0(Sub_0055DF64);
    end;
    FRenderPoint := Value;
    if FRenderPoint <> nil then
    begin
      FRenderPoint.FreeNotification(Self);
      FRenderPoint.Sub_004CEF34(Sub_0055DF64, Sub_0055E1F8);
    end;
  end;
end;

{ 0x55E1F8: the render point was freed }
procedure TOSWImposterBuilder.Sub_0055E1F8(Sender: TObject);
begin
  FRenderPoint := nil;
end;

{ 0x55E200 }
procedure TOSWImposterBuilder.SetBackColor(Value: TOSWColor);
begin
  FBackColor.Assign(Value);
end;

{ 0x55E20C }
procedure TOSWImposterBuilder.SetBuildOffset(Value: TOSWCoordinates);
begin
  FBuildOffset.Assign(Value);
end;

{ 0x55E218 }
procedure TOSWImposterBuilder.SetImposterReference(Value: TImposterReference);
begin
  if Value = FImposterReference then Exit;
  FImposterReference := Value;
  Sub_00890854(Self);
end;

{ 0x55E228 }
procedure TOSWImposterBuilder.SetMinDistance(Value: Single);
begin
  FMinDistance := Value;
  FMinDistance2 := Value * Value;
end;

{ 0x55E240: allocates the texture image of the imposter (and attaches it to its frame buffer) }
procedure TOSWImposterBuilder.Sub_0055E240(const Size: TImposterTextureSize; Imposter: TImposter);
var
  Fmt: Cardinal;
  Buf: Pointer;
begin
  if Imposter.FFrameBuffer <> nil then
  begin
    Fmt := Sub_0055E024;
    glTexImage2D(GL_TEXTURE_2D, 0, Fmt, Size.X, Size.Y, 0, GL_RGBA, GL_UNSIGNED_BYTE, nil);
    if Ord(FMinFilter) > 1 then
      glGenerateMipmapEXT(GL_TEXTURE_2D);
    Imposter.FFrameBuffer.Sub_004C0710;
    Imposter.FFrameBuffer.Sub_004C18C0(GL_TEXTURE_2D, Imposter.FTexture.Handle, Size.X, Size.Y,
      Imposter.FFrameBuffer.DepthBuffer, False);
  end
  else
  begin
    GetMem(Buf, Size.X * Size.Y * 4);
    try
      Fmt := Sub_0055E024;
      if FMinFilter in [miNearest, miLinear] then
        glTexImage2D(GL_TEXTURE_2D, 0, Fmt, Size.X, Size.Y, 0, GL_RGBA, GL_UNSIGNED_BYTE, Buf)
      else if GL_SGIS_generate_mipmap then
      begin
        glTexParameteri(GL_TEXTURE_2D, GL_GENERATE_MIPMAP_SGIS, 1);
        glTexImage2D(GL_TEXTURE_2D, 0, Fmt, Size.X, Size.Y, 0, GL_RGBA, GL_UNSIGNED_BYTE, Buf);
      end
      else
        gluBuild2DMipmaps(GL_TEXTURE_2D, Fmt, Size.X, Size.Y, GL_RGBA, GL_UNSIGNED_BYTE, Buf);
    finally
      FreeMem(Buf);
    end;
  end;
end;

{ 0x55E3B4 }
procedure TOSWImposterBuilder.Sub_0055E3B4(Imposter: TImposter);
begin
  if Imposter.FBuilder = Self then
  begin
    FImposterRegister.Sub_0089E038(Imposter);
    Imposter.FBuilder := nil;
  end;
end;

{ 0x55E3D0 }
procedure TOSWImposterBuilder.SetFBOEnable(Value: Boolean);
var
  I: Integer;
begin
  if Value <> FFBOEnable then
  begin
    FFBOEnable := Value;
    if FFBOEnable and not GL_EXT_framebuffer_object then
      FFBOEnable := False;
    if not FFBOEnable then
    begin
      for I := 0 to FImposterRegister.Count - 1 do
      begin
        TImposter(FImposterRegister.Get(I)).FTexture.Sub_004C0710;
        if TImposter(FImposterRegister.Get(I)).FFrameBuffer <> nil then
        begin
          TImposter(FImposterRegister.Get(I)).FFrameBuffer.Free;
          TImposter(FImposterRegister.Get(I)).FFrameBuffer := nil;
        end;
      end;
    end
    else
      for I := 0 to FImposterRegister.Count - 1 do
      begin
        TImposter(FImposterRegister.Get(I)).FTexture.Sub_004C0710;
        if TImposter(FImposterRegister.Get(I)).FFrameBuffer = nil then
          TImposter(FImposterRegister.Get(I)).FFrameBuffer := TOSWFBOHandle.Create;
      end;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWStaticImposterBuilderCorona                                                                                   }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x55E4BC }
constructor TOSWStaticImposterBuilderCorona.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FSamples := 8;
end;

{ 0x55E4F8 }
destructor TOSWStaticImposterBuilderCorona.Destroy;
begin
  inherited Destroy;
end;

{ 0x55E520 }
procedure TOSWStaticImposterBuilderCorona.Assign(Source: TPersistent);
begin
  if Source is TOSWStaticImposterBuilderCorona then
  begin
    FSamples := TOSWStaticImposterBuilderCorona(Source).FSamples;
    FElevation := TOSWStaticImposterBuilderCorona(Source).FElevation;
  end;
  inherited Assign(Source);
end;

{ 0x55E554 (the format string at 0x55E5A0 holds the code page byte $B0) }
function TOSWStaticImposterBuilderCorona.GetDisplayName: string;
begin
  Result := D7Format('%.1f'#$B0' / %d samples', [FElevation, FSamples]);
end;

{ 0x55E5B4 }
procedure TOSWStaticImposterBuilderCorona.SetSamples(Value: Integer);
begin
  if Value <> FSamples then
  begin
    FSamples := Value;
    if FSamples < 1 then
      FSamples := 1;
    (Collection as TOSWStaticImposterBuilderCoronas).Sub_0055E6D4;
  end;
end;

{ 0x55E5E0 }
procedure TOSWStaticImposterBuilderCorona.SetElevation(Value: Single);
begin
  if Value <> FElevation then
  begin
    FElevation := OSWGeometry.Sub_004A6E64(Value, -89, 89);
    (Collection as TOSWStaticImposterBuilderCoronas).Sub_0055E6D4;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWStaticImposterBuilderCoronas                                                                                  }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x55E620 }
constructor TOSWStaticImposterBuilderCoronas.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner, TOSWStaticImposterBuilderCorona);
end;

{ 0x55E65C: adds a corona }
function TOSWStaticImposterBuilderCoronas.Sub_0055E65C: TOSWStaticImposterBuilderCorona;
begin
  Result := Add as TOSWStaticImposterBuilderCorona;
end;

{ 0x55E674: adds a corona with the samples and elevation }
function TOSWStaticImposterBuilderCoronas.Sub_0055E674(Samples: Integer; Elevation: Single):
  TOSWStaticImposterBuilderCorona;
begin
  Result := Add as TOSWStaticImposterBuilderCorona;
  Result.SetElevation(Elevation);
  Result.SetSamples(Samples);
end;

{ 0x55E6AC }
function TOSWStaticImposterBuilderCoronas.Sub_0055E6AC(Index: Integer): TOSWStaticImposterBuilderCorona;
begin
  Result := TOSWStaticImposterBuilderCorona(inherited Items[Index]);
end;

{ 0x55E6C0 }
procedure TOSWStaticImposterBuilderCoronas.Update(Item: TCollectionItem);
begin
  inherited Update(Item);
  Sub_0055E6D4;
end;

{ 0x55E6D4: notifies the owning builder }
procedure TOSWStaticImposterBuilderCoronas.Sub_0055E6D4;
begin
  if (UpdateCount = 0) and (GetOwner <> nil) and (GetOwner is TOSWUpdateAbleComponent) then
    TOSWUpdateAbleComponent(GetOwner).Sub_00890854(Self);
end;

{ 0x55E71C }
procedure TOSWStaticImposterBuilderCoronas.EndUpdate;
begin
  inherited EndUpdate;
  Sub_0055E6D4;
end;

{ 0x55E730: total samples }
function TOSWStaticImposterBuilderCoronas.Sub_0055E730: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    Result := Result + Sub_0055E6AC(I).FSamples;
end;

{ 0x55E760: the first sample index of every corona }
procedure TOSWStaticImposterBuilderCoronas.Sub_0055E760;
var
  P, I: Integer;
begin
  P := 0;
  for I := 0 to Count - 1 do
  begin
    Sub_0055E6AC(I).FSampleBaseIndex := P;
    Inc(P, Sub_0055E6AC(I).FSamples);
  end;
end;

{ 0x55E79C: the corona lookup by elevation tangent (coronas sorted by ascending elevation) }
procedure TOSWStaticImposterBuilderCoronas.Sub_0055E79C;
var
  I, J: Integer;
  Boundary: Single;
  Corona: TOSWStaticImposterBuilderCorona;
begin
  SetLength(FCoronaTangentLookup, Count);
  for I := 0 to Count - 1 do
    FCoronaTangentLookup[I].Corona := Sub_0055E6AC(I);
  for I := 0 to Count - 2 do
    for J := I + 1 to Count - 1 do
      if FCoronaTangentLookup[J].Corona.FElevation < FCoronaTangentLookup[I].Corona.FElevation then
      begin
        Corona := FCoronaTangentLookup[J].Corona;
        FCoronaTangentLookup[J].Corona := FCoronaTangentLookup[I].Corona;
        FCoronaTangentLookup[I].Corona := Corona;
      end;
  PCardinal(@FCoronaTangentLookup[0].MinTan)^ := $F149F2CA;         { -1e30 }
  PCardinal(@FCoronaTangentLookup[Count - 1].MaxTan)^ := $7149F2CA; { 1e30 }
  for I := 0 to Count - 2 do
  begin
    Boundary := OSWGeometry.Sub_004A6914((0.5 * cPIdiv180) * (FCoronaTangentLookup[I].Corona.FElevation +
      FCoronaTangentLookup[I + 1].Corona.FElevation));
    FCoronaTangentLookup[I].MaxTan := Boundary;
    FCoronaTangentLookup[I + 1].MinTan := Boundary;
  end;
end;

{ 0x55E8FC: the corona of the elevation tangent }
function TOSWStaticImposterBuilderCoronas.Sub_0055E8FC(Tangent: Single): TOSWStaticImposterBuilderCorona;
var
  I, N: Integer;
begin
  N := High(FCoronaTangentLookup);
  if (N = 0) or (Tangent <= FCoronaTangentLookup[0].MaxTan) then
    Result := FCoronaTangentLookup[0].Corona
  else if Tangent > FCoronaTangentLookup[N].MinTan then
    Result := FCoronaTangentLookup[N].Corona
  else
  begin
    Result := FCoronaTangentLookup[1].Corona;
    for I := 2 to N - 2 do
    begin
      if Tangent <= FCoronaTangentLookup[I].MinTan then Break;
      Result := FCoronaTangentLookup[I].Corona;
    end;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TStaticImposter                                                                                                   }
{ ---------------------------------------------------------------------------------------------------------------- }

{ the sample of the static builder texture seen from Dir (texture extents S0, T0, S1, T1) }
procedure StaticImposterExtents(B: TOSWStaticImposterBuilder; const Dir: TVector; Angle: Single;
  var Extents: TVector);
var
  Corona: TOSWStaticImposterBuilderCorona;
  Azimuth: Single;
  I: Integer;
  X, Y: Word;
begin
  Corona := B.FCoronas.Sub_0055E8FC(Dir[1] / OSWGeometry.Sub_004A31C8(Dir[0], Dir[2]));
  Azimuth := OSWGeometry.Sub_004A6848(Dir[2], Dir[0]) + cPI;
  Azimuth := Azimuth - Angle;
  Azimuth := Azimuth - GeomFloor(Azimuth * cInv2PI) * 2 * Pi;
  I := GeomRound(Corona.FSamples * Azimuth * cInv2PI);
  if I < 0 then
    I := 0
  else if I >= Corona.FSamples then
    I := Corona.FSamples - 1;
  I := Corona.FSampleBaseIndex + I;
  OSWGeometry.Sub_004A6F88(I, B.FSamplesPerAxis.X, Y, X);
  Extents[0] := X * B.FInvSamplesPerAxis[0];
  Extents[1] := Y * B.FInvSamplesPerAxis[1];
  Extents[2] := Extents[0] + B.FInvSamplesPerAxis[0];
  Extents[3] := Extents[1] + B.FInvSamplesPerAxis[1];
end;

{ 0x55E98C: render one static imposter with the sample of the camera direction }
procedure TStaticImposter.Sub_0055CBBC(var rci: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector;
  Size: Single);
var
  B: TOSWStaticImposterBuilder;
  Corona: TOSWStaticImposterBuilderCorona;
  W, H, A: Single;
  R: TVector;
  I: Integer;
  Row, Col: Word;
begin
  B := TOSWStaticImposterBuilder(FBuilder);
  Corona := B.FCoronas.Sub_0055E8FC(LocalCameraPos[1] / OSWGeometry.Sub_004A31C8(LocalCameraPos[0], LocalCameraPos[2]));
  A := OSWGeometry.Sub_004A6848(LocalCameraPos[2], LocalCameraPos[0]) + cPI;
  A := A - GeomFloor(A * cInv2PI) * 2 * Pi;
  I := GeomRound(Corona.FSamples * A * cInv2PI);
  if I < 0 then
    I := 0
  else if I >= Corona.FSamples then
    I := Corona.FSamples - 1;
  Inc(I, Corona.FSampleBaseIndex);
  W := B.FInvSamplesPerAxis[0];
  H := B.FInvSamplesPerAxis[1];
  OSWGeometry.Sub_004A6F88(I, B.FSamplesPerAxis.X, Col, Row);
  R[0] := Row * W;
  R[1] := Col * H;
  R[2] := R[0] + W;
  R[3] := R[1] + H;
  Sub_0055CBD0(R, ObjPos, Size);
end;

{ 0x55EAB4: stores the quad Index of the batch with the sample of the camera direction }
procedure TStaticImposter.Sub_0055D604(const ObjPos: TVector; const LocalCameraPos: TVector; Size: Single;
  Index: Integer);
var
  B: TOSWStaticImposterBuilder;
  Corona: TOSWStaticImposterBuilderCorona;
  W, H, A, X0, Y0, X1, Y1: Single;
  K, J: Integer;
  Q, R: Word;
  V: TVector;
  T: TAffineVector;
begin
  B := TOSWStaticImposterBuilder(FBuilder);
  Corona := B.FCoronas.Sub_0055E8FC(LocalCameraPos[1] / OSWGeometry.Sub_004A31C8(LocalCameraPos[0], LocalCameraPos[2]));
  A := OSWGeometry.Sub_004A6848(LocalCameraPos[2], LocalCameraPos[0]) + cPI;
  A := A - GeomFloor(A * cInv2PI) * 2 * Pi;
  K := GeomRound(Corona.FSamples * A * cInv2PI);
  if K < 0 then
    K := 0
  else if K >= Corona.FSamples then
    K := Corona.FSamples - 1;
  K := K + Corona.FSampleBaseIndex;
  W := B.FInvSamplesPerAxis[0];
  H := B.FInvSamplesPerAxis[1];
  OSWGeometry.Sub_004A6F88(K, B.FSamplesPerAxis.X, Q, R);
  X0 := R * W;
  Y0 := Q * H;
  X1 := X0 + W;
  Y1 := Y0 + H;
  J := Index * 4;
  T[0] := X1; T[1] := Y1; T[2] := 0;
  FTexCoords.List^[J] := T;
  V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[0], Size);
  FVertices.List^[J] := PAffine(@V)^;
  T[0] := X0; T[1] := Y1; T[2] := 0;
  FTexCoords.List^[J + 1] := T;
  V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[1], Size);
  FVertices.List^[J + 1] := PAffine(@V)^;
  T[0] := X0; T[1] := Y0; T[2] := 0;
  FTexCoords.List^[J + 2] := T;
  V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[2], Size);
  FVertices.List^[J + 2] := PAffine(@V)^;
  T[0] := X1; T[1] := Y0; T[2] := 0;
  FTexCoords.List^[J + 3] := T;
  V := OSWGeometry.Sub_004A2968(ObjPos, FCorners[3], Size);
  FVertices.List^[J + 3] := PAffine(@V)^;
  if FBuilder.FLighting = siblLocalLighting then
  begin
    FNormals.List^[J] := FNormal;
    FNormals.List^[J + 1] := FNormal;
    FNormals.List^[J + 2] := FNormal;
    FNormals.List^[J + 3] := FNormal;
  end;
end;

{ 0x55EE04: stores the quad Index of the batch for the object matrix, with the sample of the camera direction }
procedure TStaticImposter.Sub_0055D85C(var rci: TRenderContextInfo; const Matrix: TMatrix; Index: Integer);
var
  Angle, Scale: Single;
  TexExtents, Dir, Corner, Pos, Axis: TVector;
  TexCoord: TAffineVector;
  N: Integer;
  B: TOSWStaticImposterBuilder;
begin
  B := TOSWStaticImposterBuilder(FBuilder);
  Pos := Matrix[3];
  Axis := OSWGeometry.Sub_004A34A0(Matrix[1]);
  Angle := OSWGeometry.Sub_004A6848(Axis[2], Axis[0]);
  Dir := OSWGeometry.Sub_004A257C(rci.cameraPosition, Pos);
  Scale := OSWGeometry.Sub_004A6C5C(OSWGeometry.Sub_004A3224(Matrix[0]), OSWGeometry.Sub_004A3224(Matrix[1]),
    OSWGeometry.Sub_004A3224(Matrix[2]));
  StaticImposterExtents(B, Dir, Angle, TexExtents);
  N := Index * 4;
  TexCoord[0] := TexExtents[2]; TexCoord[1] := TexExtents[3]; TexCoord[2] := 0;
  FTexCoords.List^[N] := TexCoord;
  Corner := OSWGeometry.Sub_004A2968(Pos, FCorners[0], Scale);
  FVertices.List^[N] := PAffine(@Corner)^;
  TexCoord[0] := TexExtents[0]; TexCoord[1] := TexExtents[3]; TexCoord[2] := 0;
  FTexCoords.List^[N + 1] := TexCoord;
  Corner := OSWGeometry.Sub_004A2968(Pos, FCorners[1], Scale);
  FVertices.List^[N + 1] := PAffine(@Corner)^;
  TexCoord[0] := TexExtents[0]; TexCoord[1] := TexExtents[1]; TexCoord[2] := 0;
  FTexCoords.List^[N + 2] := TexCoord;
  Corner := OSWGeometry.Sub_004A2968(Pos, FCorners[2], Scale);
  FVertices.List^[N + 2] := PAffine(@Corner)^;
  TexCoord[0] := TexExtents[2]; TexCoord[1] := TexExtents[1]; TexCoord[2] := 0;
  FTexCoords.List^[N + 3] := TexCoord;
  Corner := OSWGeometry.Sub_004A2968(Pos, FCorners[3], Scale);
  FVertices.List^[N + 3] := PAffine(@Corner)^;
  if B.FLighting = siblLocalLighting then
  begin
    FNormals.List^[N] := FNormal;
    FNormals.List^[N + 1] := FNormal;
    FNormals.List^[N + 2] := FNormal;
    FNormals.List^[N + 3] := FNormal;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWStaticImposterBuilder                                                                                         }
{ ---------------------------------------------------------------------------------------------------------------- }

{ 0x55F1D4 }
constructor TOSWStaticImposterBuilder.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCoronas := TOSWStaticImposterBuilderCoronas.Create(Self);
  FCoronas.Sub_0055E65C;
  FSampleSize := 16;
  FSamplingRatioBias := 1;
  FInvSamplingRatioBias := 1;
  FSamplesAlphaScale := 1;
  FPixelBuffer := nil;
end;

{ 0x55F258 }
destructor TOSWStaticImposterBuilder.Destroy;
begin
  FCoronas.Free;
  inherited Destroy;
end;

{ 0x55F288 }
function TOSWStaticImposterBuilder.Sub_0055DF54: TImposter;
begin
  Result := TStaticImposter.Create(Self);
end;

{ 0x55F298 }
procedure TOSWStaticImposterBuilder.SetCoronas(Value: TOSWStaticImposterBuilderCoronas);
begin
  FCoronas.Assign(Value);
  Sub_00890854(Self);
end;

{ 0x55F2B0 }
procedure TOSWStaticImposterBuilder.SetSampleSize(Value: Integer);
begin
  Value := OSWUtils.Sub_0089A218(Value);
  if Value < 8 then Value := 8;
  if Value > 1024 then Value := 1024;
  if Value <> FSampleSize then
  begin
    FSampleSize := Value;
    Sub_00890854(Self);
  end;
end;

{ 0x55F2E8 }
procedure TOSWStaticImposterBuilder.SetSamplingRatioBias(Value: Single);
begin
  Value := OSWGeometry.Sub_004A6E64(Value, 0.1, 10);
  if Value <> FSamplingRatioBias then
  begin
    FSamplingRatioBias := Value;
    FInvSamplingRatioBias := 1 / Value;
    Sub_00890854(Self);
  end;
end;

{ 0x55F340 }
function TOSWStaticImposterBuilder.IsStoredSamplingRatioBias: Boolean;
begin
  Result := FSamplingRatioBias <> 1;
end;

{ 0x55F35C }
procedure TOSWStaticImposterBuilder.SetSamplesAlphaScale(Value: Single);
begin
  if FSamplesAlphaScale <> Value then
  begin
    FSamplesAlphaScale := Value;
    Sub_00890854(Self);
  end;
end;

{ 0x55F384 }
function TOSWStaticImposterBuilder.IsStoredSamplesAlphaScale: Boolean;
begin
  Result := FSamplesAlphaScale <> 1;
end;

{ 0x55F3A0 }
function TOSWStaticImposterBuilder.GetTextureSizeInfo: string;
var
  T: TImposterTextureSize;
  Fill: Integer;
begin
  T := Sub_0055FE04;
  Result := Format('%d x %d', [T.X, T.Y]);
  Fill := FCoronas.Sub_0055E730 * FSampleSize * FSampleSize;
  if Fill < T.X * T.Y then
    Result := Result + D7Format(' (%.1f%%)', [(100 * Fill) / (T.X * T.Y)]);
end;

{ 0x55F494 }
procedure TOSWStaticImposterBuilder.SetTextureSizeInfo(const Value: string);
begin
end;

{ 0x55F498: renders the samples of the imposter }
procedure TOSWStaticImposterBuilder.Sub_0055F498(var rci: TRenderContextInfo; AObject: TOSWBaseSceneObject;
  AMaterial: TObject; Imposter: TImposter);
begin
  Sub_0055F5B0(rci, AObject, AMaterial, Imposter);
end;

{ 0x55F4B0: loads the imposter texture from a bitmap and sets the sampling up }
procedure TOSWStaticImposterBuilder.Sub_0055E0B8(Imposter: TImposter; Bitmap: TOSWBitmap32);
begin
  inherited Sub_0055E0B8(Imposter, Bitmap);
  FTextureSize.X := Bitmap.Width;
  FTextureSize.Y := Bitmap.Height;
  Sub_0055F4E4(Imposter);
end;

{ 0x55F4E4: the sampling of the texture and the size and offset of the imposter }
procedure TOSWStaticImposterBuilder.Sub_0055F4E4(Imposter: TImposter);
var
  S: Single;
begin
  FCoronas.Sub_0055E79C;
  FCoronas.Sub_0055E760;
  FSamplesPerAxis.X := FTextureSize.X div FSampleSize;
  FSamplesPerAxis.Y := FTextureSize.Y div FSampleSize;
  FInvSamplesPerAxis[0] := 1 / FSamplesPerAxis.X;
  FInvSamplesPerAxis[1] := 1 / FSamplesPerAxis.Y;
  if Assigned(Imposter.FOnRadius) then
    S := Imposter.FOnRadius(Imposter) / FSamplingRatioBias
  else
    S := Imposter.FImpostoredObject.Sub_004CA7DC / FSamplingRatioBias;
  if FImposterReference = irCenter then
    Imposter.FSize := S
  else
    Imposter.FSize := S * 0.5;
  Imposter.FBuildOffset := FBuildOffset.AsVector;
end;

{ 0x55F5B0: renders the samples of every corona into the imposter texture }
procedure TOSWStaticImposterBuilder.Sub_0055F5B0(var rci: TRenderContextInfo; AObject: TOSWBaseSceneObject;
  AMaterial: TObject; Imposter: TImposter);
var
  Radius: Single;
  SavedFrameBuffer: TObject;
  HalfW, HalfH, YOffset: Single;
  X, OffsetX, Y, OffsetY: Integer;
  Corona: TOSWStaticImposterBuilderCorona;
  J, I, K: Integer;
  MaxLights: Integer;
  SavedLighting, SavedFog: Boolean;
  Viewport, SavedViewport: array[0..3] of Integer;
  Base, Eye: TVector;
  LightPos: TVector;
  Light: TOSWLightSource;
  Scene: TOSWScene;
  States: TOSWStateCache;
begin
  States := TOSWStateCache(rci.GLStates);
  Scene := TOSWScene(rci.scene);
  SavedFrameBuffer := States.Sub_0088F2B8;
  if (Imposter.FFrameBuffer = nil) and (FPixelBuffer <> nil) and WGL_ARB_pbuffer and WGL_ARB_pixel_format then
  begin
    if Scene.CurrentBuffer.RenderingContext.Sub_004C00DC then
      Scene.CurrentBuffer.RenderingContext.Sub_004C00E4(False);
    FPixelBuffer.Buffer.BackgroundColor := Scene.CurrentBuffer.BackgroundColor;
    FPixelBuffer.Buffer.AmbientColor.Sub_004E9A90(Scene.CurrentBuffer.AmbientColor.Color);
    FPixelBuffer.Buffer.ContextOptions := Scene.CurrentBuffer.ContextOptions + [roDestinationAlpha];
    FPixelBuffer.Buffer.FaceCulling := Scene.CurrentBuffer.FaceCulling;
    FPixelBuffer.Buffer.Lighting := Scene.CurrentBuffer.Lighting;
    FPixelBuffer.Buffer.ShadeModel := Scene.CurrentBuffer.ShadeModel;
    if FPixelBuffer.Buffer.RenderingContext = nil then
    begin
      FPixelBuffer.Sub_004D2C60;
      Scene.Sub_004CFDCC(FPixelBuffer.Buffer);
    end;
    if not FPixelBuffer.Buffer.RenderingContext.Sub_004C00DC and FPixelBuffer.Buffer.RenderingContext.IsValid then
    begin
      FPixelBuffer.Buffer.RenderingContext.Sub_004C00E4(True);
      FPixelBuffer.Buffer.Rendering := True;
    end
    else if not FPixelBuffer.Buffer.RenderingContext.IsValid then
      Scene.CurrentBuffer.RenderingContext.Sub_004C00E4(True);
  end
  else if (SavedFrameBuffer <> nil) and (SavedFrameBuffer <> Imposter.FFrameBuffer) then
    States.Sub_0088F318(SavedFrameBuffer);
  Imposter.FSceneAmbient := Scene.CurrentBuffer.AmbientColor.Color;
  Light := Scene.Sub_004D0890;
  if Light <> nil then
  begin
    LightPos := Light.Sub_004CA428;
    OSWGeometry.Sub_004A21A0(Imposter.FLightPosition, LightPos);
    Imposter.FLightSpotX := Light.SpotDirection.X;
    Imposter.FLightAmbient := Light.Ambient.Color;
    Imposter.FLightDiffuse := Light.Diffuse.Color;
  end;
  FTextureSize := Sub_0055FE04;
  if (FTextureSize.X <= 0) and (FTextureSize.Y <= 0) then
    SetSampleSize(FSampleSize shr 1);
  Sub_0055F4E4(Imposter);
  if Assigned(Imposter.FOnRadius) then
    Radius := Imposter.FOnRadius(Imposter) / FSamplingRatioBias
  else
    Radius := Imposter.FImpostoredObject.Sub_004CA7DC / FSamplingRatioBias;
  if FImposterReference <> irCenter then
    Radius := Radius * 0.5;
  if Imposter.FTexture.Handle = 0 then
  begin
    Imposter.Sub_0055C600;
    Sub_0055E240(FTextureSize, Imposter);
    States.Sub_0088F8DC;
  end;
  if Imposter.FFrameBuffer <> nil then
  begin
    States.Sub_0088F2D0(Imposter.FFrameBuffer);
    glGetIntegerv(GL_VIEWPORT, @SavedViewport);
    glViewport(0, 0, FSampleSize, FSampleSize);
  end;
  glGetIntegerv(GL_MAX_LIGHTS, @MaxLights);
  glGetIntegerv(GL_VIEWPORT, @Viewport);
  SavedLighting := stLighting in States.States;
  SavedFog := stFog in States.States;
  glClearColor(FBackColor.Red, FBackColor.Green, FBackColor.Blue, FBackColor.Alpha);
  if (FLighting = siblNoLighting) or (FLighting = siblLocalLighting) then
    States.Sub_0088EFE8(8);
  States.Sub_0088EFE8(7);
  if FPixelBuffer <> nil then
    glLightModelfv(GL_LIGHT_MODEL_AMBIENT, FPixelBuffer.Buffer.AmbientColor.Sub_004E9BEC);
  glMatrixMode(GL_PROJECTION);
  glPushMatrix;
  glLoadIdentity;
  HalfW := Viewport[2] * Radius / FSampleSize;
  HalfH := Viewport[3] * Radius / FSampleSize;
  YOffset := cReferenceOffsets[FImposterReference] * Radius;
  glOrtho(-HalfW, HalfW, YOffset - HalfH, YOffset + HalfH, Radius * 0.5, Radius * 5.0);
  OffsetX := (Viewport[2] - FSampleSize) div 2;
  OffsetY := (Viewport[3] - FSampleSize) div 2;
  glMatrixMode(GL_MODELVIEW);
  glPushMatrix;
  glPixelTransferf(GL_ALPHA_SCALE, FSamplesAlphaScale);
  if Imposter.FFrameBuffer <> nil then
    glClear(GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT);
  K := 0;
  for I := 0 to FCoronas.Count - 1 do
  begin
    Corona := FCoronas.Sub_0055E6AC(I);
    Base := cXHmgVector;
    OSWGeometry.Sub_004A3AC4(Base, cZVector, Corona.FElevation * cPIdiv180);
    for J := 0 to Corona.FSamples - 1 do
    begin
      X := (K mod FSamplesPerAxis.X) * FSampleSize;
      Y := (K div FSamplesPerAxis.X) * FSampleSize;
      Eye := Base;
      OSWGeometry.Sub_004A3AC4(Eye, PAffine(@cYHmgVector)^, J * c2PI / Corona.FSamples);
      OSWGeometry.Sub_004A35F4(Eye, -Radius * 2.0);
      if Imposter.FFrameBuffer = nil then
        glClear(GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT)
      else
        glViewport(X, Y, FSampleSize, FSampleSize);
      glLoadIdentity;
      gluLookAt(Eye[0], Eye[1], Eye[2], 0, 0, 0, 0, 1, 0);
      if FLighting = siblStaticLighting then
        (rci.scene as TOSWScene).Sub_004D08BC(MaxLights);
      glTranslatef(FBuildOffset.X, FBuildOffset.Y, FBuildOffset.Z);
      if Assigned(Imposter.FOnRender) then
        Imposter.FOnRender(rci, Imposter)
      else
        Imposter.FImpostoredObject.Sub_004CBD38(rci);
      States.Sub_0088F9FC;   { 0x55FC1E }
      CheckOpenGLError;
      if Imposter.FFrameBuffer = nil then
      begin
        glBindTexture(GL_TEXTURE_2D, Imposter.FTexture.Handle);
        glCopyTexSubImage2D(GL_TEXTURE_2D, 0, X, Y, OffsetX, OffsetY, FSampleSize, FSampleSize);
      end;
      Inc(K);
    end;
  end;
  glPixelTransferf(GL_ALPHA_SCALE, 1.0);
  States.Sub_0088F0E0(7, SavedFog);
  States.Sub_0088F0E0(8, SavedLighting);
  glPopMatrix;
  glMatrixMode(GL_PROJECTION);
  glPopMatrix;
  glMatrixMode(GL_MODELVIEW);
  States.Sub_0088F9FC;
  if Imposter.FFrameBuffer <> nil then
  begin
    glViewport(SavedViewport[0], SavedViewport[1], SavedViewport[2], SavedViewport[3]);
    States.Sub_0088F318(Imposter.FFrameBuffer);
  end
  else
    glClear(GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT);
  if FLighting = siblStaticLighting then
    (rci.scene as TOSWScene).Sub_004D08BC(MaxLights);
  if (Imposter.FFrameBuffer = nil) and (FPixelBuffer <> nil) and WGL_ARB_pbuffer and WGL_ARB_pixel_format then
  begin
    if FPixelBuffer.Buffer.RenderingContext.Sub_004C00DC and FPixelBuffer.Buffer.RenderingContext.IsValid then
      FPixelBuffer.Buffer.RenderingContext.Sub_004C00E4(False);
    if not Scene.CurrentBuffer.RenderingContext.Sub_004C00DC then
    begin
      Scene.CurrentBuffer.RenderingContext.Sub_004C00E4(True);
      FPixelBuffer.Buffer.Rendering := False;
    end;
  end
  else if (SavedFrameBuffer <> nil) and (SavedFrameBuffer <> Imposter.FFrameBuffer) then
    States.Sub_0088F2D0(SavedFrameBuffer);
  Imposter.FMipmapsBuilt := False;
end;

{ 0x55FE04: the texture size with the best fill ratio for all samples }
function TOSWStaticImposterBuilder.Sub_0055FE04: TImposterTextureSize;
var
  TexDim, BestTexDim: TImposterTextureSize;
  NbSamples, MaxSamples, MaxTexSize, BaseSize: Integer;
  RequiredSurface, CurrentSurface, BestSurface: Integer;
begin
  NbSamples := FCoronas.Sub_0055E730;
  if OSWContext.Sub_004BFA1C = nil then
    MaxTexSize := 16 * 1024
  else
    glGetIntegerv(GL_MAX_TEXTURE_SIZE, @MaxTexSize);
  MaxSamples := Sqr(MaxTexSize div FSampleSize);
  if MaxSamples > NbSamples then
  begin
    Result.X := -1;
    Result.Y := -1;
  end;
  RequiredSurface := NbSamples * FSampleSize * FSampleSize;
  BaseSize := OSWUtils.Sub_0089A218(FSampleSize);
  BestSurface := MaxInt;
  TexDim.X := BaseSize;
  while TexDim.X <= MaxTexSize do
  begin
    TexDim.Y := BaseSize;
    while TexDim.Y <= MaxTexSize do
    begin
      CurrentSurface := TexDim.X * TexDim.Y;
      if CurrentSurface >= RequiredSurface then
      begin
        if CurrentSurface < BestSurface then
        begin
          BestTexDim := TexDim;
          BestSurface := CurrentSurface;
        end
        else if (CurrentSurface = BestSurface) and
          (OSWGeometry.Sub_004A6D18(TexDim.X, TexDim.Y) < OSWGeometry.Sub_004A6D18(BestTexDim.X, BestTexDim.Y)) then
        begin
          BestTexDim := TexDim;
          BestSurface := CurrentSurface;
        end
        else
          Break;
      end;
      TexDim.Y := TexDim.Y * 2;
    end;
    TexDim.X := TexDim.X * 2;
  end;
  Result := BestTexDim;
end;

{ 0x55FF18: the fill ratio of the optimal texture size }
function TOSWStaticImposterBuilder.Sub_0055FF18: Single;
var
  TexDim: TImposterTextureSize;
begin
  TexDim := Sub_0055FE04;
  Result := (FCoronas.Sub_0055E730 * FSampleSize * FSampleSize) / (TexDim.X * TexDim.Y);
end;

end.

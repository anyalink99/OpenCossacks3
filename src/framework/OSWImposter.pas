unit OSWImposter;

interface

uses Types, Classes, OSWContext, OSWScene, OSWTexture, OSWMisc, OSWPersistentClasses, OSWGeometry, OSWVectorTypes, OSWVectorLists, OSWGraphics, OSWState;

type
  TOSWImposterBuilder = class;
  TImposter = class;
  TOSWStaticImposterBuilderCorona = class;

  TImposterOption = (impoBlended, impoAlphaTest, impoPerspectiveCorrection, impoRotated); // @size $01
  TImposterOptions = set of TImposterOption; // @size $01
  TImposterRadiusEvent = function(Imposter: TObject): Single of object; // @size $08
  TImposterRenderEvent = procedure(var RCI: TRenderContextInfo; Imposter: TObject) of object; // @size $08

  TImposter = class(TObject) // @size $130
  public
    RequestCount: Integer; // @offset $04
    Builder: TOSWImposterBuilder; // @offset $08
    Texture: TOSWTextureHandle; // @offset $0C
    ImpostoredObject: TObject; // @offset $10
    Material: TOSWLibMaterial; // @offset $14
    AspectRatio: Single; // @offset $18
    FModulate: Boolean; // @offset $1C
    OnRadius: TImposterRadiusEvent; // @offset $20
    OnRender: TImposterRenderEvent; // @offset $28
    SceneAmbient: TVector; // @offset $30
    LightPosition: TAffineVector; // @offset $40
    LightDirection: TVector; // @offset $4C
    LightAmbient: TVector; // @offset $5C
    LightDiffuse: TVector; // @offset $6C
    FVertexBuffer: TAffineVectorList; // @offset $7C
    FTexCoordBuffer: TAffineVectorList; // @offset $80
    FNormalBuffer: TAffineVectorList; // @offset $84
    Framebuffer: TOSWFBOHandle; // @offset $88
    FMipmapsGenerated: Boolean; // @offset $8C
    FRight: TVector; // @offset $90
    FUp: TVector; // @offset $A0
    FBuildOffset: TVector; // @offset $B0
    FQuadVertices: array[0..3] of TVector; // @offset $C0
    FNormal: TAffineVector; // @offset $100
    FBillboardRadius: Single; // @offset $10C
    FSavedLighting: Boolean; // @offset $110
    FSavedCull: Boolean; // @offset $111
    FSavedTexture: Boolean; // @offset $112
    FSavedAlphaTest: Boolean; // @offset $113
    FSavedBlend: Boolean; // @offset $114
    FSavedAlphaFunc: TComparisonFunction; // @offset $115
    FSavedAlphaRef: Single; // @offset $118
    FSavedSource: TBlendFunction; // @offset $11C
    FSavedDestination: TDstBlendFunction; // @offset $11D
    FSavedColor: TVector; // @offset $120
    destructor Destroy; override; // @addr $55C598
    procedure PrepareTexture; virtual; // @addr $55C600 @slot $00
    constructor Create(ABuilder: TOSWImposterBuilder); virtual; // @addr $55C4E0 @slot $04
    procedure BeginRender(var RCI: TRenderContextInfo); virtual; // @addr $55C71C @slot $08
    procedure Render(var RCI: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector;
      Size: Single); virtual; // @addr $55CBBC @slot $0C
    procedure RenderQuad(const TexExtents, ObjPos: TVector; Size: Single); // @addr $55CBD0
    procedure EndRender(var RCI: TRenderContextInfo); virtual; // @addr $55CD60 @slot $10
    procedure SetImpostoredObject(Value: TObject); // @addr $55CE04
    procedure ApplyImpMaterial(var RCI: TRenderContextInfo); // @addr $55CE08
    procedure UnApplyImpMaterial(var RCI: TRenderContextInfo); // @addr $55D034
    procedure BeginRenderDrawArrays(var RCI: TRenderContextInfo; Count: Integer); // @addr $55D070
    procedure RenderDrawArrays(const ObjPos, LocalCameraPos: TVector; Size: Single;
      Index: Integer); virtual; // @addr $55D604 @slot $14
    procedure RenderDrawArraysExt(var RCI: TRenderContextInfo; ObjMatrix: PMatrix;
      Index: Integer); virtual; // @addr $55D85C @slot $18
    procedure EndRenderDrawArrays(var RCI: TRenderContextInfo; Count: Integer); // @addr $55DAF4
    procedure RenderOnce(var RCI: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector;
      Size: Single); // @addr $55DC74
    function EqualRenderedLight(var RCI: TRenderContextInfo;
      Tolerance, MaxDistance: Single): Boolean; // @addr $55DCAC
    function IsTextureAllocated: Boolean; // @addr $55DD98
    procedure TextureDestroyHandle; // @addr $55DDA4
  end;

  TLoadingImposterEvent = function(sender, impostoredobject: TObject;
    impostoredmaterial: TOSWLibMaterial; destimposter: TImposter): TOSWBitmap32 of object; // @size $08
  TImposterLoadedEvent = procedure(sender, impostoredobject: TObject;
    impostoredmaterial: TOSWLibMaterial; destimposter: TImposter) of object; // @size $08

  TImposterReference = (irCenter, irTop, irBottom); // @size $01
  TSIBLigthing = (siblNoLighting, siblStaticLighting, siblLocalLighting); // @size $01

  TCoronaTangentLookup = record // @size $0C
    MinTan: Single; // @offset $00
    MaxTan: Single; // @offset $04
    Corona: TOSWStaticImposterBuilderCorona; // @offset $08
  end;
  TOSWImposterBuilder = class(TOSWUpdateAbleComponent) // @size $74
  private
    FBackColor: TOSWColor; // @offset $30
    FBuildOffset: TOSWCoordinates; // @offset $34
    FImposterRegister: TPersistentObjectList; // @offset $38
    FRenderPoint: TOSWRenderPoint; // @offset $3C
    FImposterOptions: TImposterOptions; // @offset $40
    FAlphaTreshold: Single; // @offset $44
    FImposterReference: TImposterReference; // @offset $48
    FOnLoadingImposter: TLoadingImposterEvent; // @offset $50
    FOnImposterLoaded: TImposterLoadedEvent; // @offset $58
    FPixelBuffer: TOSWMemoryViewer; // @offset $60
    FFBOEnable: Boolean; // @offset $64
    FMagFilter: TGLMagFilter; // @offset $65
    FMinFilter: TGLMinFilter; // @offset $66
    FCompression: TOSWTextureCompression; // @offset $67
    FMinDistance: Single; // @offset $68
    FMinDistance2: Single; // @offset $6C
    FLighting: TSIBLigthing; // @offset $70
  protected
    procedure SetLighting(Value: TSIBLigthing); // @addr $55E198
    procedure SetRenderPoint(Value: TOSWRenderPoint); // @addr $55E1A8
    procedure RenderPointFreed(Sender: TObject); // @addr $55E1F8
    procedure SetBackColor(Value: TOSWColor); // @addr $55E200
    procedure SetBuildOffset(Value: TOSWCoordinates); // @addr $55E20C
    procedure SetImposterReference(Value: TImposterReference); // @addr $55E218
    procedure SetMinDistance(Value: Single); // @addr $55E228
    procedure InitializeImpostorTexture(const TextureSize: TPoint; DestImposter: TImposter); // @addr $55E240
    procedure UnregisterImposter(Imposter: TImposter); // @addr $55E3B4
    procedure SetFBOEnable(Value: Boolean); // @addr $55E3D0
    function CreateNewImposter: TImposter; virtual; // @addr $55DF54 @slot $38
    procedure PrepareImposters(Sender: TObject; var RCI: TRenderContextInfo); virtual; // @addr $55DF64 @slot $3C
  public
    procedure UnRequestImposterFor(ImpostoredObject: TObject; Material: TOSWLibMaterial); // @unbound
    procedure DoPrepareImposter(var RCI: TRenderContextInfo; ImpostoredObject: TObject;
      Material: TOSWLibMaterial; DestImposter: TImposter); virtual; abstract; // @slot $40
    function GLTextureCompression: Integer; // @addr $55E024
    procedure DoUserSpecifiedImposter(DestImposter: TImposter;
      Bitmap: TOSWBitmap32); virtual; // @addr $55E0B8 @slot $44
    constructor Create(AOwner: TComponent); override; // @addr $55DDC0 @slot $2C
    destructor Destroy; override; // @addr $55DE60
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $55DEF8 @slot $10
    procedure NotifyChange(Sender: TObject); override; // @addr $55E0E0 @slot $34
    procedure CleanImposterRegister; // @addr $55DEC4
    function ImposterFor(ImpostoredObject: TObject; Material: TOSWLibMaterial): TImposter; // @addr $55E118
    function RequestImposterFor(ImpostoredObject: TObject; Material: TOSWLibMaterial): TImposter; // @addr $55E158
  published
    property RenderPoint: TOSWRenderPoint read FRenderPoint write SetRenderPoint;
    property BackColor: TOSWColor read FBackColor write SetBackColor;
    property BuildOffset: TOSWCoordinates read FBuildOffset write SetBuildOffset;
    property ImposterOptions: TImposterOptions read FImposterOptions write FImposterOptions default [impoAlphaTest];
    property ImposterReference: TImposterReference read FImposterReference write SetImposterReference default irCenter;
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

  TOSWStaticImposterBuilderCorona = class(TCollectionItem) // @size $18
  public
    FSamples: Integer; // @offset $0C
    FElevation: Single; // @offset $10
    SampleBaseIndex: Integer; // @offset $14
    procedure SetSamples(Value: Integer); // @addr $55E5B4
    procedure SetElevation(Value: Single); // @addr $55E5E0
    constructor Create(Collection: TCollection); override; // @addr $55E4BC @slot $1C
    destructor Destroy; override; // @addr $55E4F8
    procedure Assign(Source: TPersistent); override; // @addr $55E520 @slot $08
    function GetDisplayName: AnsiString; override; // @addr $55E554 @slot $0C
  published
    property Samples: Integer read FSamples write SetSamples default 8;
    property Elevation: Single read FElevation write SetElevation;
  end;

  TOSWStaticImposterBuilderCoronas = class(TOwnedCollection) // @size $20
  public
    FCoronaTangents: array of TCoronaTangentLookup; // @offset $1C
    procedure PrepareCoronaTangentLookup; // @addr $55E79C
    function CoronaForElevationTangent(ATangent: Single): TOSWStaticImposterBuilderCorona; // @addr $55E8FC
    procedure SetItems(Index: Integer; const Value: TOSWStaticImposterBuilderCorona); // @unbound
    function GetItems(Index: Integer): TOSWStaticImposterBuilderCorona; // @addr $55E6AC
    function Add: TOSWStaticImposterBuilderCorona; overload; // @addr $55E65C
    constructor Create(AOwner: TPersistent); // @addr $55E620
    function Add(const Elevation: Single; Samples: Integer): TOSWStaticImposterBuilderCorona; overload; // @addr $55E674 @identity AddSampleBand
    procedure NotifyChange; virtual; // @addr $55E6D4 @slot $28
    procedure Update(Item: TCollectionItem); override; // @addr $55E6C0 @slot $1C
    procedure EndUpdate; override; // @addr $55E71C @slot $24
    function SampleCount: Integer; // @addr $55E730
    procedure PrepareSampleBaseIndices; // @addr $55E760
    property Items[Index: Integer]: TOSWStaticImposterBuilderCorona read GetItems write SetItems; default;
  end;

  TStaticImposter = class(TImposter) // @size $130
    procedure Render(var RCI: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector;
      Size: Single); override; // @addr $55E98C @slot $0C
    procedure RenderDrawArrays(const ObjPos, LocalCameraPos: TVector; Size: Single;
      Index: Integer); override; // @addr $55EAB4 @slot $14
    procedure RenderDrawArraysExt(var RCI: TRenderContextInfo; ObjMatrix: PMatrix;
      Index: Integer); override; // @addr $55EE04 @slot $18
  end;

  TOSWStaticImposterBuilder = class(TOSWImposterBuilder) // @size $A4
  public
    FCoronas: TOSWStaticImposterBuilderCoronas; // @offset $78
    FSampleSize: Integer; // @offset $7C
    FTextureSize: TPoint; // @offset $80
    FSamplesPerAxis: TPoint; // @offset $88
    FInvSamplesPerAxis: TVector2f; // @offset $90
    procedure ComputeStaticParams(DestImposter: TImposter); // @addr $55F4E4
    procedure Render(var RCI: TRenderContextInfo; ImpostoredObject: TObject;
      Material: TOSWLibMaterial; DestImposter: TImposter); // @addr $55F5B0
  public
    FSamplingRatioBias: Single; // @offset $98
    InvSamplingRatioBias: Single; // @offset $9C
    FSamplesAlphaScale: Single; // @offset $A0
    procedure SetSampleSize(Value: Integer); // @addr $55F2B0
    procedure SetSamplingRatioBias(Value: Single); // @addr $55F2E8
    procedure SetSamplesAlphaScale(Value: Single); // @addr $55F35C
    function TextureFillRatio: Single; // @addr $55FF18
    function StoreSamplingRatioBias: Boolean; // @addr $55F340
    function StoreSamplesAlphaScale: Boolean; // @addr $55F384
    procedure SetTextureSizeInfo(const TexSize: AnsiString); // @addr $55F494
    function ComputeOptimalTextureSize: TPoint; // @addr $55FE04
    function GetTextureSizeInfo: AnsiString; // @addr $55F3A0
    function CreateNewImposter: TImposter; override; // @addr $55F288 @slot $38
    procedure DoPrepareImposter(var RCI: TRenderContextInfo; ImpostoredObject: TObject;
      Material: TOSWLibMaterial; DestImposter: TImposter); override; // @addr $55F498 @slot $40
    constructor Create(AOwner: TComponent); override; // @addr $55F1D4 @slot $2C
    destructor Destroy; override; // @addr $55F258
    procedure DoUserSpecifiedImposter(DestImposter: TImposter;
      Bitmap: TOSWBitmap32); override; // @addr $55F4B0 @slot $44
    procedure SetCoronas(Value: TOSWStaticImposterBuilderCoronas); // @addr $55F298
    property TextureSize: TPoint read FTextureSize;
    property SamplesPerAxis: TPoint read FSamplesPerAxis;
  published
    property Coronas: TOSWStaticImposterBuilderCoronas read FCoronas write SetCoronas;
    property SampleSize: Integer read FSampleSize write SetSampleSize default 32;
    property SamplingRatioBias: Single read FSamplingRatioBias write SetSamplingRatioBias stored StoreSamplingRatioBias;
    property SamplesAlphaScale: Single read FSamplesAlphaScale write SetSamplesAlphaScale stored StoreSamplesAlphaScale;
    property TextureSizeInfo: AnsiString read GetTextureSizeInfo write SetTextureSizeInfo stored False;
  end;


  TOSWDynamicImposterBuilder = class(TOSWImposterBuilder) // @partial
  private
    FMinTexSize: Integer; // @offset $74
    FMaxTexSize: Integer; // @offset $78
    FMinDistance: Single; // @offset $7C
    FTolerance: Single; // @offset $80
    FUseMatrixError: Boolean; // @offset $84
  protected
    procedure SetMinDistance(const Value: Single); // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound @slot $2C
    destructor Destroy; override; // @unbound
  published
    property MinTexSize: Integer read FMinTexSize write FMinTexSize;
    property MaxTexSize: Integer read FMaxTexSize write FMaxTexSize;
    property MinDistance: Single read FMinDistance write SetMinDistance;
    property Tolerance: Single read FTolerance write FTolerance;
    property UseMatrixError: Boolean read FUseMatrixError write FUseMatrixError;
  end;

  TOSWImposter = class(TOSWImmaterialSceneObject) // @partial
  private
    FBuilder: TOSWImposterBuilder; // @offset $A8
    FImpostoredObject: TObject; // @offset $AC
    FImpostoredMaterial: TOSWLibMaterial; // @offset $B0
  protected
    procedure SetBuilder(const Value: TOSWImposterBuilder); // @unbound
  public
    constructor Create(AOwner: TComponent); override; // @unbound @slot $2C
    destructor Destroy; override; // @unbound
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @unbound @slot $10
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @unbound @slot $98
    procedure SetImpostoredObject(const Value: TObject; const Material: TOSWLibMaterial); // @unbound
  published
    property Builder: TOSWImposterBuilder read FBuilder write SetBuilder;
    property ImpostoredObject: TObject read FImpostoredObject;
    property ImpostoredMaterial: TOSWLibMaterial read FImpostoredMaterial;
  end;

const
  cImposterNormal: TAffineVector = (0, 1, 0); // @unbound

implementation

uses OSWXOpenGL, OSWOpenGL, OSWUtils, SysUtils;

const
  ImposterReferenceFactors: array[0..2] of Single = (0, -1, 1); // @addr $8F62A8
  ImposterMagFilters: array[0..1] of Integer = ($2600, $2601); // @addr $8F62B4
  ImposterMinFilters: array[0..5] of Integer = ($2600, $2601, $2700, $2701, $2702, $2703); // @addr $8F62BC
  ImposterAnisotropy: array[1..5] of Integer = (1, 2, 4, 8, 16); // @addr $8F62D4

{ @routine $55C4E0 TImposter_Create }
constructor TImposter.Create(ABuilder: TOSWImposterBuilder);
begin
  inherited Create;
  Builder := ABuilder;
  Texture := TOSWTextureHandle.Create;
  ABuilder.ImposterRegister.Add(Self);
  AspectRatio := 1;
  OnRadius := nil;
  OnRender := nil;
  FVertexBuffer := nil;
  FTexCoordBuffer := nil;
  FNormalBuffer := nil;
  if Builder.FBOEnable and GL_EXT_framebuffer_object then
    Framebuffer := TOSWFBOHandle.Create
  else
    Framebuffer := nil;
  FMipmapsGenerated := False;
end;
{ @end $55C4E0 }

{ @routine $55C598 TImposter_Destroy }
destructor TImposter.Destroy;
begin
  if Assigned(Builder) then
    Builder.UnregisterImposter(Self);
  Texture.Free;
  FVertexBuffer.Free;
  FTexCoordBuffer.Free;
  FNormalBuffer.Free;
  if Assigned(Framebuffer) then
    Framebuffer.Free;
  inherited Destroy;
end;
{ @end $55C598 }

{ @routine $55C600 TImposter_PrepareTexture }
procedure TImposter.PrepareTexture;
var
  EdgeMode: Integer;
begin
  if Texture.Handle <> 0 then Exit;
  Texture.AllocateHandle;
  glBindTexture($0DE1, Texture.Handle);
  if GL_EXT_texture_edge_clamp then
    EdgeMode := $812F
  else
    EdgeMode := $2900;
  glTexParameteri($0DE1, $2802, EdgeMode);
  glTexParameteri($0DE1, $2803, EdgeMode);
  glTexParameteri($0DE1, $2801, ImposterMinFilters[Ord(Builder.MinFilter)]);
  glTexParameteri($0DE1, $2800, ImposterMagFilters[Ord(Builder.MagFilter)]);
  if GL_EXT_texture_filter_anisotropic and (vMaxAnisotropy > 0) and
    (vDefaultFilteringQuality <> tfNone) then
  begin
    if ImposterAnisotropy[Ord(vDefaultFilteringQuality)] <= vMaxAnisotropy then
      glTexParameteri($0DE1, $84FE, ImposterAnisotropy[Ord(vDefaultFilteringQuality)])
    else
      glTexParameteri($0DE1, $84FE, OSWGeometry.Trunc(vMaxAnisotropy));
  end;
end;
{ @end $55C600 }

{ @routine $55C71C TImposter_BeginRender }
procedure TImposter.BeginRender(var RCI: TRenderContextInfo);
var
  ModelView: TMatrix;
  HalfWidth, HalfHeight, ReferenceOffset, UpDot, Radius: Single;
begin
  if Builder.Lighting = siblLocalLighting then
    ApplyImpMaterial(RCI);
  FSavedLighting := stLighting in RCI.States.EnabledStates;
  FSavedCull := stCullFace in RCI.States.EnabledStates;
  FSavedTexture := stTexture2D in RCI.States.EnabledStates;
  FSavedAlphaTest := stAlphaTest in RCI.States.EnabledStates;
  FSavedAlphaFunc := RCI.States.AlphaFunction;
  FSavedAlphaRef := RCI.States.AlphaReference;
  FSavedBlend := stBlend in RCI.States.EnabledStates;
  FSavedSource := RCI.States.BlendSourceAlpha;
  FSavedDestination := RCI.States.BlendDestinationAlpha;
  glGetFloatv($0B00, @FSavedColor);
  if Builder.Lighting <> siblLocalLighting then
  begin
    RCI.States.Disable(stLighting);
    RCI.States.Disable(stCullFace);
  end
  else
    RCI.States.Enable(stCullFace);
  RCI.States.Enable(stTexture2D);
  if impoAlphaTest in Builder.ImposterOptions then
  begin
    RCI.States.Enable(stAlphaTest);
    RCI.States.SetGLAlphaFunction(cfGEqual, Builder.AlphaTreshold);
  end
  else
    RCI.States.Disable(stAlphaTest);
  if impoBlended in Builder.ImposterOptions then
  begin
    RCI.States.Enable(stBlend);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  end
  else
    RCI.States.Disable(stBlend);
  RCI.States.SetGLCurrentTexture(0, $0DE1, Texture.Handle);
  glTexParameteri($0DE1, $2801, ImposterMinFilters[Ord(Builder.MinFilter)]);
  glTexParameteri($0DE1, $2800, ImposterMagFilters[Ord(Builder.MagFilter)]);
  if not FMipmapsGenerated then
  begin
    FMipmapsGenerated := True;
    if Assigned(Framebuffer) and (Builder.MinFilter > miLinear) then
      glGenerateMipmapEXT($0DE1);
  end;
  if Builder.Lighting <> siblLocalLighting then
  begin
    if FModulate then
    begin
      glColor4fv(@XYZWHmgVector);
      glTexEnvi($2300, $2200, $2100);
    end
    else
      glTexEnvi($2300, $2200, $1E01);
  end;
  glGetFloatv($0BA6, @ModelView);
  FRight[0] := ModelView[0][0];
  FRight[1] := ModelView[1][0];
  FRight[2] := ModelView[2][0];
  NormalizeVector(FRight);
  FUp[0] := ModelView[0][1];
  FUp[1] := ModelView[1][1];
  FUp[2] := ModelView[2][1];
  NormalizeVector(FUp);
  if impoPerspectiveCorrection in Builder.ImposterOptions then
  begin
    UpDot := VectorDotProduct(FUp, YHmgVector);
    FUp := VectorLerp(FUp, YHmgVector, Abs(UpDot));
    NormalizeVector(FUp);
    Radius := ClampValue(1 / UpDot, 1, 1.414) * FBillboardRadius;
  end
  else
    Radius := FBillboardRadius;
  HalfWidth := Sqrt(AspectRatio);
  HalfHeight := 1 / HalfWidth;
  ReferenceOffset := ImposterReferenceFactors[Ord(Builder.ImposterReference)] * Radius * HalfHeight;
  HalfWidth := HalfWidth * Radius;
  HalfHeight := HalfHeight * Radius;
  FQuadVertices[0] := VectorSubtract(VectorCombine(FRight, FUp, HalfWidth,
    HalfHeight + ReferenceOffset), FBuildOffset);
  FQuadVertices[1] := VectorSubtract(VectorCombine(FRight, FUp, -HalfWidth,
    HalfHeight + ReferenceOffset), FBuildOffset);
  FQuadVertices[2] := VectorSubtract(VectorCombine(FRight, FUp, -HalfWidth,
    -HalfHeight + ReferenceOffset), FBuildOffset);
  FQuadVertices[3] := VectorSubtract(VectorCombine(FRight, FUp, HalfWidth,
    -HalfHeight + ReferenceOffset), FBuildOffset);
  glBegin(7);
end;
{ @end $55C71C }

{ @routine $55CBBC TImposter_Render }
procedure TImposter.Render(var RCI: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector;
  Size: Single);
const
  FullTextureExtents: TVector = (0, 0, 1, 1); // @addr $8F62E8
begin
  RenderQuad(FullTextureExtents, ObjPos, Size);
end;
{ @end $55CBBC }

{ @routine $55CBD0 TImposter_RenderQuad }
procedure TImposter.RenderQuad(const TexExtents, ObjPos: TVector; Size: Single);
var
  Vertex: TVector;
begin
  if Builder.Lighting = siblLocalLighting then
  begin
    VectorCombine(ObjPos, FQuadVertices[0], Size, Vertex);
    glTexCoord2f(TexExtents[2], TexExtents[3]);
    glNormal3fv(@FNormal);
    glVertex3fv(@Vertex);
    VectorCombine(ObjPos, FQuadVertices[1], Size, Vertex);
    glTexCoord2f(TexExtents[0], TexExtents[3]);
    glNormal3fv(@FNormal);
    glVertex3fv(@Vertex);
    VectorCombine(ObjPos, FQuadVertices[2], Size, Vertex);
    glTexCoord2f(TexExtents[0], TexExtents[1]);
    glNormal3fv(@FNormal);
    glVertex3fv(@Vertex);
    VectorCombine(ObjPos, FQuadVertices[3], Size, Vertex);
    glTexCoord2f(TexExtents[2], TexExtents[1]);
    glNormal3fv(@FNormal);
    glVertex3fv(@Vertex);
  end
  else
  begin
    VectorCombine(ObjPos, FQuadVertices[0], Size, Vertex);
    glTexCoord2f(TexExtents[2], TexExtents[3]);
    glVertex3fv(@Vertex);
    VectorCombine(ObjPos, FQuadVertices[1], Size, Vertex);
    glTexCoord2f(TexExtents[0], TexExtents[3]);
    glVertex3fv(@Vertex);
    VectorCombine(ObjPos, FQuadVertices[2], Size, Vertex);
    glTexCoord2f(TexExtents[0], TexExtents[1]);
    glVertex3fv(@Vertex);
    VectorCombine(ObjPos, FQuadVertices[3], Size, Vertex);
    glTexCoord2f(TexExtents[2], TexExtents[1]);
    glVertex3fv(@Vertex);
  end;
end;
{ @end $55CBD0 }

{ @routine $55CD60 TImposter_EndRender }
procedure TImposter.EndRender(var RCI: TRenderContextInfo);
begin
  glEnd;
  RCI.States.SetGLState(stBlend, FSavedBlend);
  RCI.States.SetBlendFunc(FSavedSource, FSavedDestination);
  RCI.States.SetGLState(stAlphaTest, FSavedAlphaTest);
  RCI.States.SetGLAlphaFunction(FSavedAlphaFunc, FSavedAlphaRef);
  RCI.States.SetGLState(stTexture2D, FSavedTexture);
  RCI.States.SetGLState(stCullFace, FSavedCull);
  RCI.States.SetGLState(stLighting, FSavedLighting);
  glColor4fv(@FSavedColor);
  if Builder.Lighting = siblLocalLighting then
    UnApplyImpMaterial(RCI);
end;
{ @end $55CD60 }

{ @routine $55CE04 TImposter_SetImpostoredObject }
procedure TImposter.SetImpostoredObject(Value: TObject);
begin
  ImpostoredObject := Value;
end;
{ @end $55CE04 }

{ @routine $55CE08 TImposter_ApplyImpMaterial }
procedure TImposter.ApplyImpMaterial(var RCI: TRenderContextInfo);
var
  SpotDirection: TAffineVector;
  LightPosition, CameraDirection: TVector;
  Dot, Distance, Factor, MaterialShininess: Single;
  EmissionColor, AmbientColor, DiffuseColor, SpecularColor: TVector;
  Light: TOSWLightSource;
begin
  if not Assigned(Material) then
    CalcPlaneNormal(FQuadVertices[0], FQuadVertices[1], FQuadVertices[2], FNormal)
  else
  begin
    if Assigned(RCI.Scene) and Assigned(TOSWScene(RCI.Scene).CurrentCamera) then
      Light := TOSWScene(RCI.Scene).FirstLight
    else
      Light := nil;
    if Assigned(Light) then
    begin
      LightPosition := Light.GetAbsolutePosition;
      CameraDirection := TOSWScene(RCI.Scene).CurrentCamera.LastDirection;
      FNormal := PAffineVector(@CameraDirection)^;
      LightPosition[1] := 0;
      Distance := VectorLength(LightPosition);
      CameraDirection[3] := 0;
      NormalizeVector(CameraDirection);
      Dot := VectorDotProduct(CameraDirection, LightPosition);
      Factor := (Dot + Distance) / (Distance * 2);
      Factor := Factor * 0.5;
      SpotDirection := Light.SpotDirection.GetAsAffineVector;
      NormalizeVector(SpotDirection);
      NegateVector(FNormal);
      NormalizeVector(FNormal);
      VectorLerp(FNormal, SpotDirection, Factor, FNormal);
      NormalizeVector(FNormal);
      with Material.Material.FrontProperties do
      begin
        EmissionColor := Emission.Channels;
        AmbientColor := VectorLerp(Ambient.Channels, clrWhite, Factor);
        DiffuseColor := VectorLerp(Diffuse.Channels, clrWhite, Factor);
        SpecularColor := Specular.Channels;
        MaterialShininess := FShininess;
      end;
      if stLighting in RCI.States.EnabledStates then
        RCI.States.SetGLMaterialColors($0404, EmissionColor, AmbientColor, DiffuseColor, SpecularColor, OSWGeometry.Round(MaterialShininess))
      else
        glColor4fv(@DiffuseColor);
    end
    else
    begin
      CalcPlaneNormal(FQuadVertices[0], FQuadVertices[1], FQuadVertices[2], FNormal);
      Material.ApplyNoTexture(RCI);
    end;
  end;
end;
{ @end $55CE08 }

{ @routine $55D034 TImposter_UnApplyImpMaterial }
procedure TImposter.UnApplyImpMaterial(var RCI: TRenderContextInfo);
var
  Light: TOSWLightSource;
begin
  if not Assigned(Material) then Exit;
  with RCI do
  begin
    if Assigned(Scene) and Assigned(TOSWScene(Scene).CurrentCamera) then
      Light := TOSWScene(Scene).FirstLight
    else
      Light := nil;
    if Assigned(Light) then
      States.ResetGLMaterialColors
    else
      Material.UnApplyNoTexture(RCI);
  end;
end;
{ @end $55D034 }

{ @routine $55D070 TImposter_BeginRenderDrawArrays }
procedure TImposter.BeginRenderDrawArrays(var RCI: TRenderContextInfo; Count: Integer);
var
  ModelView: TMatrix;
  HalfWidth, HalfHeight, ReferenceOffset, UpDot, Radius: Single;
begin
  if not Assigned(FVertexBuffer) then FVertexBuffer := TAffineVectorList.Create;
  if not Assigned(FTexCoordBuffer) then FTexCoordBuffer := TAffineVectorList.Create;
  if (Builder.Lighting = siblLocalLighting) and not Assigned(FNormalBuffer) then
    FNormalBuffer := TAffineVectorList.Create;
  if RequestCount * 4 > FVertexBuffer.Count then
    FVertexBuffer.SetCount(RequestCount * 4);
  if RequestCount * 4 > FTexCoordBuffer.Count then
    FTexCoordBuffer.SetCount(RequestCount * 4);
  if (Builder.Lighting = siblLocalLighting) and (RequestCount * 4 > FNormalBuffer.Count) then
    FNormalBuffer.SetCount(RequestCount * 4);
  if Count * 4 > FVertexBuffer.Count then
    FVertexBuffer.SetCount(Count * 4);
  if Count * 4 > FTexCoordBuffer.Count then
    FTexCoordBuffer.SetCount(Count * 4);
  if (Builder.Lighting = siblLocalLighting) and (Count * 4 > FNormalBuffer.Count) then
    FNormalBuffer.SetCount(Count * 4);
  if Builder.Lighting = siblLocalLighting then
    ApplyImpMaterial(RCI);
  FSavedLighting := stLighting in RCI.States.EnabledStates;
  FSavedCull := stCullFace in RCI.States.EnabledStates;
  FSavedTexture := stTexture2D in RCI.States.EnabledStates;
  FSavedAlphaTest := stAlphaTest in RCI.States.EnabledStates;
  FSavedAlphaFunc := RCI.States.AlphaFunction;
  FSavedAlphaRef := RCI.States.AlphaReference;
  FSavedBlend := stBlend in RCI.States.EnabledStates;
  FSavedSource := RCI.States.BlendSourceAlpha;
  FSavedDestination := RCI.States.BlendDestinationAlpha;
  glGetFloatv($0B00, @FSavedColor);
  if Builder.Lighting <> siblLocalLighting then
  begin
    RCI.States.Disable(stLighting);
    RCI.States.Disable(stCullFace);
  end
  else
    RCI.States.Enable(stCullFace);
  RCI.States.Enable(stTexture2D);
  if impoAlphaTest in Builder.ImposterOptions then
  begin
    RCI.States.Enable(stAlphaTest);
    RCI.States.SetGLAlphaFunction(cfGEqual, Builder.AlphaTreshold);
  end
  else
    RCI.States.Disable(stAlphaTest);
  if impoBlended in Builder.ImposterOptions then
  begin
    RCI.States.Enable(stBlend);
    RCI.States.SetBlendFunc(bfSrcAlpha, bfOneMinusSrcAlpha);
  end
  else
    RCI.States.Disable(stBlend);
  RCI.States.SetGLCurrentTexture(0, $0DE1, Texture.Handle);
  glTexParameteri($0DE1, $2801, ImposterMinFilters[Ord(Builder.MinFilter)]);
  glTexParameteri($0DE1, $2800, ImposterMagFilters[Ord(Builder.MagFilter)]);
  if not FMipmapsGenerated then
  begin
    FMipmapsGenerated := True;
    if Assigned(Framebuffer) and (Builder.MinFilter > miLinear) then
      glGenerateMipmapEXT($0DE1);
  end;
  if Builder.Lighting <> siblLocalLighting then
  begin
    if FModulate then
    begin
      glColor4fv(@XYZWHmgVector);
      glTexEnvi($2300, $2200, $2100);
    end
    else
      glTexEnvi($2300, $2200, $1E01);
  end;
  glGetFloatv($0BA6, @ModelView);
  FRight[0] := ModelView[0][0];
  FRight[1] := ModelView[1][0];
  FRight[2] := ModelView[2][0];
  NormalizeVector(FRight);
  FUp[0] := ModelView[0][1];
  FUp[1] := ModelView[1][1];
  FUp[2] := ModelView[2][1];
  NormalizeVector(FUp);
  if impoPerspectiveCorrection in Builder.ImposterOptions then
  begin
    UpDot := VectorDotProduct(FUp, YHmgVector);
    FUp := VectorLerp(FUp, YHmgVector, Abs(UpDot));
    NormalizeVector(FUp);
    Radius := ClampValue(1 / UpDot, 1, 1.414) * FBillboardRadius;
  end
  else
    Radius := FBillboardRadius;
  HalfWidth := Sqrt(AspectRatio);
  HalfHeight := 1 / HalfWidth;
  ReferenceOffset := ImposterReferenceFactors[Ord(Builder.ImposterReference)] * Radius * HalfHeight;
  HalfWidth := HalfWidth * Radius;
  HalfHeight := HalfHeight * Radius;
  FQuadVertices[0] := VectorSubtract(VectorCombine(FRight, FUp, HalfWidth,
    HalfHeight + ReferenceOffset), FBuildOffset);
  FQuadVertices[1] := VectorSubtract(VectorCombine(FRight, FUp, -HalfWidth,
    HalfHeight + ReferenceOffset), FBuildOffset);
  FQuadVertices[2] := VectorSubtract(VectorCombine(FRight, FUp, -HalfWidth,
    -HalfHeight + ReferenceOffset), FBuildOffset);
  FQuadVertices[3] := VectorSubtract(VectorCombine(FRight, FUp, HalfWidth,
    -HalfHeight + ReferenceOffset), FBuildOffset);
end;
{ @end $55D070 }

{ @routine $55D604 TImposter_RenderDrawArrays }
procedure TImposter.RenderDrawArrays(const ObjPos, LocalCameraPos: TVector;
  Size: Single; Index: Integer);
const
  BufferTextureExtents: TVector = (0, 0, 1, 1); // @addr $8F62F8
var
  Vertex: TVector;
  TexCoord: TAffineVector;
  First: Integer;
begin
  First := Index * 4;
  TexCoord[0] := BufferTextureExtents[2];
  TexCoord[1] := BufferTextureExtents[3];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[0], Size, Vertex);
  FVertexBuffer.Data^[First] := PAffineVector(@Vertex)^;
  TexCoord[0] := BufferTextureExtents[0];
  TexCoord[1] := BufferTextureExtents[3];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 1] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[1], Size, Vertex);
  FVertexBuffer.Data^[First + 1] := PAffineVector(@Vertex)^;
  TexCoord[0] := BufferTextureExtents[0];
  TexCoord[1] := BufferTextureExtents[1];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 2] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[2], Size, Vertex);
  FVertexBuffer.Data^[First + 2] := PAffineVector(@Vertex)^;
  TexCoord[0] := BufferTextureExtents[2];
  TexCoord[1] := BufferTextureExtents[1];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 3] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[3], Size, Vertex);
  FVertexBuffer.Data^[First + 3] := PAffineVector(@Vertex)^;
  if Builder.Lighting = siblLocalLighting then
  begin
    FNormalBuffer.Data^[First] := FNormal;
    FNormalBuffer.Data^[First + 1] := FNormal;
    FNormalBuffer.Data^[First + 2] := FNormal;
    FNormalBuffer.Data^[First + 3] := FNormal;
  end;
end;
{ @end $55D604 }

{ @routine $55D85C TImposter_RenderDrawArraysExt }
procedure TImposter.RenderDrawArraysExt(var RCI: TRenderContextInfo; ObjMatrix: PMatrix;
  Index: Integer);
const
  MatrixTextureExtents: TVector = (0, 0, 1, 1); // @addr $8F6308
var
  Size: Single;
  TexCoord: TAffineVector;
  Vertex, ObjPos: TVector;
  First: Integer;
begin
  ObjPos := ObjMatrix^[3];
  Size := OSWGeometry.MaxFloat(VectorLength(ObjMatrix^[0]), VectorLength(ObjMatrix^[1]),
    VectorLength(ObjMatrix^[2]));
  First := Index * 4;
  TexCoord[0] := MatrixTextureExtents[2];
  TexCoord[1] := MatrixTextureExtents[3];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[0], Size, Vertex);
  FVertexBuffer.Data^[First] := PAffineVector(@Vertex)^;
  TexCoord[0] := MatrixTextureExtents[0];
  TexCoord[1] := MatrixTextureExtents[3];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 1] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[1], Size, Vertex);
  FVertexBuffer.Data^[First + 1] := PAffineVector(@Vertex)^;
  TexCoord[0] := MatrixTextureExtents[0];
  TexCoord[1] := MatrixTextureExtents[1];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 2] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[2], Size, Vertex);
  FVertexBuffer.Data^[First + 2] := PAffineVector(@Vertex)^;
  TexCoord[0] := MatrixTextureExtents[2];
  TexCoord[1] := MatrixTextureExtents[1];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 3] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[3], Size, Vertex);
  FVertexBuffer.Data^[First + 3] := PAffineVector(@Vertex)^;
  if Builder.Lighting = siblLocalLighting then
  begin
    FNormalBuffer.Data^[First] := FNormal;
    FNormalBuffer.Data^[First + 1] := FNormal;
    FNormalBuffer.Data^[First + 2] := FNormal;
    FNormalBuffer.Data^[First + 3] := FNormal;
  end;
end;
{ @end $55D85C }

{ @routine $55DAF4 TImposter_EndRenderDrawArrays }
procedure TImposter.EndRenderDrawArrays(var RCI: TRenderContextInfo; Count: Integer);
begin
  glEnableClientState($8074);
  glVertexPointer(3, $1406, 0, FVertexBuffer.Data);
  if Builder.Lighting = siblLocalLighting then
  begin
    glEnableClientState($8075);
    glNormalPointer($1406, 0, FNormalBuffer.Data);
  end;
  xglEnableClientState($8078);
  xglTexCoordPointer(2, $1406, SizeOf(TAffineVector), FTexCoordBuffer.Data);
  if GL_EXT_compiled_vertex_array then
    glLockArraysEXT(0, Count * 4);
  glDrawArrays(7, 0, Count * 4);
  if GL_EXT_compiled_vertex_array then
    glUnlockArraysEXT;
  xglDisableClientState($8078);
  if Builder.Lighting = siblLocalLighting then
    glDisableClientState($8075);
  glDisableClientState($8074);
  RCI.States.SetGLState(stBlend, FSavedBlend);
  RCI.States.SetBlendFunc(FSavedSource, FSavedDestination);
  RCI.States.SetGLState(stAlphaTest, FSavedAlphaTest);
  RCI.States.SetGLAlphaFunction(FSavedAlphaFunc, FSavedAlphaRef);
  RCI.States.SetGLState(stTexture2D, FSavedTexture);
  RCI.States.SetGLState(stCullFace, FSavedCull);
  RCI.States.SetGLState(stLighting, FSavedLighting);
  glColor4fv(@FSavedColor);
  if Builder.Lighting = siblLocalLighting then
    UnApplyImpMaterial(RCI);
end;
{ @end $55DAF4 }

{ @routine $55DC74 TImposter_RenderOnce }
procedure TImposter.RenderOnce(var RCI: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector;
  Size: Single);
begin
  BeginRender(RCI);
  Render(RCI, ObjPos, LocalCameraPos, Size);
  EndRender(RCI);
end;
{ @end $55DC74 }

{ @routine $55DCAC TImposter_EqualRenderedLight }
function TImposter.EqualRenderedLight(var RCI: TRenderContextInfo;
  Tolerance, MaxDistance: Single): Boolean;
var
  Light: TOSWLightSource;
  ColorDelta: TVector;
  PositionDelta, Position: TAffineVector;
begin
  if (Builder.Lighting = siblLocalLighting) or (Builder.Lighting = siblNoLighting) then
    Result := True
  else
  begin
    Result := False;
    ColorDelta := VectorSubtract(SceneAmbient,
      TOSWScene(RCI.Scene).CurrentBuffer.AmbientColor.Channels);
    if VectorLength(ColorDelta) > Tolerance then Exit;
    Light := TOSWScene(RCI.Scene).FirstLight;
    if Assigned(Light) then
    begin
      SetVector(Position, Light.GetAbsolutePosition);
      PositionDelta := VectorSubtract(LightPosition, Position);
      if VectorLength(PositionDelta) > MaxDistance then Exit;
      ColorDelta := VectorSubtract(LightAmbient, Light.Ambient.Channels);
      if VectorLength(ColorDelta) > Tolerance then Exit;
      ColorDelta := VectorSubtract(LightDiffuse, Light.Diffuse.Channels);
      if VectorLength(ColorDelta) > Tolerance then Exit;
    end;
    Result := True;
  end;
end;
{ @end $55DCAC }

{ @routine $55DD98 TImposter_IsTextureAllocated }
function TImposter.IsTextureAllocated: Boolean;
begin
  Result := Texture.Handle <> 0;
end;
{ @end $55DD98 }

{ @routine $55DDA4 TImposter_TextureDestroyHandle }
procedure TImposter.TextureDestroyHandle;
begin
  Texture.DestroyHandle;
  if Assigned(Framebuffer) then Framebuffer.DestroyHandle;
end;
{ @end $55DDA4 }

{ @routine $55DDC0 TOSWImposterBuilder_Create }
constructor TOSWImposterBuilder.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FImposterRegister := TPersistentObjectList.Create;
  FBackColor := TOSWColor.CreateInitialized(Self, clrTransparent);
  FBuildOffset := TOSWCoordinates.CreateInitialized(Self, NullHmgPoint, csUnknown);
  FImposterOptions := [impoAlphaTest];
  FAlphaTreshold := 0.5;
  FMinDistance := 0;
  FMinDistance2 := 0;
  FFBOEnable := True;
  FLighting := siblStaticLighting;
end;
{ @end $55DDC0 }

{ @routine $55DE60 TOSWImposterBuilder_Destroy }
destructor TOSWImposterBuilder.Destroy;
var
  I: Integer;
begin
  BuildOffset.Free;
  BackColor.Free;
  for I := 0 to ImposterRegister.Count - 1 do TImposter(ImposterRegister[I]).Builder := nil;
  ImposterRegister.CleanFree;
  inherited Destroy;
end;
{ @end $55DE60 }

{ @routine $55DEC4 TOSWImposterBuilder_CleanImposterRegister }
procedure TOSWImposterBuilder.CleanImposterRegister;
var
  I: Integer;
begin
  for I := 0 to ImposterRegister.Count - 1 do TImposter(ImposterRegister[I]).Builder := nil;
  ImposterRegister.Clean;
end;
{ @end $55DEC4 }

{ @routine $55DEF8 TOSWImposterBuilder_Notification }
procedure TOSWImposterBuilder.Notification(AComponent: TComponent; Operation: TOperation);
var
  I: Integer;
  Imposter: TImposter;
begin
  if Operation = opRemove then
  begin
    if AComponent = FRenderPoint then
      FRenderPoint := nil;
    if AComponent = PixelBuffer then
      FPixelBuffer := nil;
    for I := ImposterRegister.Count - 1 downto 0 do
    begin
      Imposter := TImposter(ImposterRegister[I]);
      if Imposter.ImpostoredObject = AComponent then
      begin
        Imposter.Free;
        Break;
      end;
    end;
  end;
  inherited Notification(AComponent, Operation);
end;
{ @end $55DEF8 }

{ @routine $55DF54 TOSWImposterBuilder_CreateNewImposter }
function TOSWImposterBuilder.CreateNewImposter: TImposter;
begin
  Result := TImposter.Create(Self);
end;
{ @end $55DF54 }

{ @routine $55DF64 TOSWImposterBuilder_PrepareImposters }
procedure TOSWImposterBuilder.PrepareImposters(Sender: TObject; var RCI: TRenderContextInfo);
var
  I: Integer;
  Imposter: TImposter;
  Bitmap: TOSWBitmap32;
begin
  for I := 0 to ImposterRegister.Count - 1 do
  begin
    Imposter := TImposter(ImposterRegister[I]);
    if Assigned(Imposter.ImpostoredObject) and (Imposter.Texture.Handle = 0) then
    begin
      if Assigned(FOnLoadingImposter) then
        Bitmap := FOnLoadingImposter(Self, Imposter.ImpostoredObject, Imposter.Material, Imposter)
      else
        Bitmap := nil;
      if not Assigned(Bitmap) then
        DoPrepareImposter(RCI, Imposter.ImpostoredObject, Imposter.Material, Imposter)
      else
      begin
        DoUserSpecifiedImposter(Imposter, Bitmap);
        Bitmap.Free;
      end;
      if Assigned(FOnImposterLoaded) then
        FOnImposterLoaded(Self, Imposter.ImpostoredObject, Imposter.Material, Imposter);
    end;
  end;
end;
{ @end $55DF64 }

{ @routine $55E024 TOSWImposterBuilder_GLTextureCompression }
function TOSWImposterBuilder.GLTextureCompression: Integer;
var
  EffectiveCompression: TOSWTextureCompression;
begin
  if GL_ARB_texture_compression and (GLVendor <> dglNVIDIA) then
  begin
    if Compression = tcDefault then
    begin
      if vDefaultTextureCompression = Ord(tcDefault) then
        EffectiveCompression := tcNone
      else
        EffectiveCompression := TOSWTextureCompression(vDefaultTextureCompression);
    end
    else
      EffectiveCompression := Compression;
  end
  else
    EffectiveCompression := tcNone;
  if (EffectiveCompression <> tcNone) and (not FBOEnable or Assigned(FOnLoadingImposter)) then
  begin
    case EffectiveCompression of
      tcStandard: glHint($84EF, $1100);
      tcHighQuality: glHint($84EF, $1102);
      tcHighSpeed: glHint($84EF, $1101);
    end;
    Result := $84EE;
  end
  else
    Result := $8058;
end;
{ @end $55E024 }

{ @routine $55E0B8 TOSWImposterBuilder_DoUserSpecifiedImposter }
procedure TOSWImposterBuilder.DoUserSpecifiedImposter(DestImposter: TImposter; Bitmap: TOSWBitmap32);
begin
  DestImposter.PrepareTexture;
  Bitmap.RegisterAsOpenGLTexture($0DE1, MinFilter, GLTextureCompression);
end;
{ @end $55E0B8 }

{ @routine $55E0E0 TOSWImposterBuilder_NotifyChange }
procedure TOSWImposterBuilder.NotifyChange(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to ImposterRegister.Count - 1 do TImposter(ImposterRegister[I]).TextureDestroyHandle;
  inherited NotifyChange(Sender);
end;
{ @end $55E0E0 }

{ @routine $55E118 TOSWImposterBuilder_ImposterFor }
function TOSWImposterBuilder.ImposterFor(ImpostoredObject: TObject;
  Material: TOSWLibMaterial): TImposter;
var
  Index: Integer;
begin
  for Index := 0 to ImposterRegister.Count - 1 do
  begin
    Result := TImposter(ImposterRegister.Get(Index));
    if (Result.ImpostoredObject = ImpostoredObject) and (Result.Material = Material) then Exit;
  end;
  Result := nil;
end;
{ @end $55E118 }

{ @routine $55E158 TOSWImposterBuilder_RequestImposterFor }
function TOSWImposterBuilder.RequestImposterFor(ImpostoredObject: TObject;
  Material: TOSWLibMaterial): TImposter;
begin
  if not Assigned(ImpostoredObject) then Exit;
  Result := ImposterFor(ImpostoredObject, Material);
  if Result = nil then
  begin
    Result := CreateNewImposter;
    Result.SetImpostoredObject(ImpostoredObject);
    Result.Material := Material;
  end;
  Inc(Result.RequestCount);
end;
{ @end $55E158 }

procedure TOSWImposterBuilder.UnRequestImposterFor(ImpostoredObject: TObject; Material: TOSWLibMaterial);
var Imposter: TImposter;
begin
  if Assigned(ImpostoredObject) then
  begin
    Imposter := ImposterFor(ImpostoredObject, Material);
    if Assigned(Imposter) then
    begin
      Dec(Imposter.RequestCount);
      if Imposter.RequestCount = 0 then Imposter.Free;
    end;
  end;
end;

{ @routine $55E198 TOSWImposterBuilder_SetLighting }
procedure TOSWImposterBuilder.SetLighting(Value: TSIBLigthing);
begin
  if Value <> Lighting then
  begin
    FLighting := Value;
    NotifyChange(Self);
  end;
end;
{ @end $55E198 }

{ @routine $55E1A8 TOSWImposterBuilder_SetRenderPoint }
procedure TOSWImposterBuilder.SetRenderPoint(Value: TOSWRenderPoint);
begin
  if Value <> FRenderPoint then
  begin
    if Assigned(FRenderPoint) then
    begin
      FRenderPoint.RemoveFreeNotification(Self);
      FRenderPoint.UnRegisterCallBack(PrepareImposters);
    end;
    FRenderPoint := Value;
    if Assigned(FRenderPoint) then
    begin
      FRenderPoint.FreeNotification(Self);
      FRenderPoint.RegisterCallBack(PrepareImposters, RenderPointFreed);
    end;
  end;
end;
{ @end $55E1A8 }

{ @routine $55E1F8 TOSWImposterBuilder_RenderPointFreed }
procedure TOSWImposterBuilder.RenderPointFreed(Sender: TObject);
begin
  FRenderPoint := nil;
end;
{ @end $55E1F8 }

{ @routine $55E200 TOSWImposterBuilder_SetBackColor }
procedure TOSWImposterBuilder.SetBackColor(Value: TOSWColor);
begin
  BackColor.Assign(Value);
end;
{ @end $55E200 }

{ @routine $55E20C TOSWImposterBuilder_SetBuildOffset }
procedure TOSWImposterBuilder.SetBuildOffset(Value: TOSWCoordinates);
begin
  BuildOffset.Assign(Value);
end;
{ @end $55E20C }

{ @routine $55E218 TOSWImposterBuilder_SetImposterReference }
procedure TOSWImposterBuilder.SetImposterReference(Value: TImposterReference);
begin
  if Value <> ImposterReference then
  begin
    FImposterReference := Value;
    NotifyChange(Self);
  end;
end;
{ @end $55E218 }

{ @routine $55E228 TOSWImposterBuilder_SetMinDistance }
procedure TOSWImposterBuilder.SetMinDistance(Value: Single);
begin
  FMinDistance := Value;
  FMinDistance2 := Value * Value;
end;
{ @end $55E228 }

{ @routine $55E240 TOSWImposterBuilder_InitializeImpostorTexture }
procedure TOSWImposterBuilder.InitializeImpostorTexture(const TextureSize: TPoint; DestImposter: TImposter);
var
  Pixels: Pointer;
  InternalFormat: Integer;
begin
  if Assigned(DestImposter.Framebuffer) then
  begin
    InternalFormat := GLTextureCompression;
    glTexImage2D($0DE1, 0, InternalFormat, TextureSize.X, TextureSize.Y, 0, $1908, $1401, nil);
    if MinFilter > miLinear then glGenerateMipmapEXT($0DE1);
    DestImposter.Framebuffer.DestroyHandle;
    DestImposter.Framebuffer.Initialize($0DE1, DestImposter.Texture.Handle,
      TextureSize.X, TextureSize.Y, DestImposter.Framebuffer.DepthBuffer, False);
  end
  else
  begin
    GetMem(Pixels, TextureSize.X * TextureSize.Y * 4);
    try
      InternalFormat := GLTextureCompression;
      case MinFilter of
        miNearest, miLinear:
          glTexImage2D($0DE1, 0, InternalFormat, TextureSize.X, TextureSize.Y, 0, $1908, $1401, Pixels);
      else
        if GL_SGIS_generate_mipmap then
        begin
          glTexParameteri($0DE1, $8191, 1);
          glTexImage2D($0DE1, 0, InternalFormat, TextureSize.X, TextureSize.Y, 0, $1908, $1401, Pixels);
        end
        else
          gluBuild2DMipmaps($0DE1, InternalFormat, TextureSize.X, TextureSize.Y, $1908, $1401, Pixels);
      end;
    finally
      FreeMem(Pixels);
    end;
  end;
end;
{ @end $55E240 }

{ @routine $55E3B4 TOSWImposterBuilder_UnregisterImposter }
procedure TOSWImposterBuilder.UnregisterImposter(Imposter: TImposter);
begin
  if Imposter.Builder = Self then
  begin
    ImposterRegister.Remove(Imposter);
    Imposter.Builder := nil;
  end;
end;
{ @end $55E3B4 }

{ @routine $55E3D0 TOSWImposterBuilder_SetFBOEnable }
procedure TOSWImposterBuilder.SetFBOEnable(Value: Boolean);
var
  I: Integer;
begin
  if Value <> FBOEnable then
  begin
    FFBOEnable := Value;
    if FBOEnable and not GL_EXT_framebuffer_object then
      FFBOEnable := False;
    if not FBOEnable then
    begin
      for I := 0 to ImposterRegister.Count - 1 do
      begin
        TImposter(ImposterRegister[I]).Texture.DestroyHandle;
        if Assigned(TImposter(ImposterRegister[I]).Framebuffer) then
        begin
          TImposter(ImposterRegister[I]).Framebuffer.Free;
          TImposter(ImposterRegister[I]).Framebuffer := nil;
        end;
      end;
    end
    else
      for I := 0 to ImposterRegister.Count - 1 do
      begin
        TImposter(ImposterRegister[I]).Texture.DestroyHandle;
        if not Assigned(TImposter(ImposterRegister[I]).Framebuffer) then
          TImposter(ImposterRegister[I]).Framebuffer := TOSWFBOHandle.Create;
      end;
  end;
end;
{ @end $55E3D0 }

{ @routine $55E4BC TOSWStaticImposterBuilderCorona_Create }
constructor TOSWStaticImposterBuilderCorona.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FSamples := 8;
end;
{ @end $55E4BC }

{ @routine $55E4F8 TOSWStaticImposterBuilderCorona_Destroy }
destructor TOSWStaticImposterBuilderCorona.Destroy;
begin
  inherited Destroy;
end;
{ @end $55E4F8 }

{ @routine $55E520 TOSWStaticImposterBuilderCorona_Assign }
procedure TOSWStaticImposterBuilderCorona.Assign(Source: TPersistent);
begin
  if Source is TOSWStaticImposterBuilderCorona then
  begin
    FSamples := TOSWStaticImposterBuilderCorona(Source).Samples;
    FElevation := TOSWStaticImposterBuilderCorona(Source).Elevation;
  end;
  inherited Assign(Source);
end;
{ @end $55E520 }

{ @routine $55E554 TOSWStaticImposterBuilderCorona_GetDisplayName }
function TOSWStaticImposterBuilderCorona.GetDisplayName: AnsiString;
begin
  Result := Format('%.1f'#176' / %d samples', [FElevation, FSamples]);
end;
{ @end $55E554 }

{ @routine $55E5B4 TOSWStaticImposterBuilderCorona_SetSamples }
procedure TOSWStaticImposterBuilderCorona.SetSamples(Value: Integer);
begin
  if Value <> FSamples then
  begin
    FSamples := Value;
    if FSamples < 1 then FSamples := 1;
    (Collection as TOSWStaticImposterBuilderCoronas).NotifyChange;
  end;
end;
{ @end $55E5B4 }

{ @routine $55E5E0 TOSWStaticImposterBuilderCorona_SetElevation }
procedure TOSWStaticImposterBuilderCorona.SetElevation(Value: Single);
begin
  if Value <> FElevation then
  begin
    FElevation := ClampValue(Value, -89, 89);
    (Collection as TOSWStaticImposterBuilderCoronas).NotifyChange;
  end;
end;
{ @end $55E5E0 }

{ @routine $55E620 TOSWStaticImposterBuilderCoronas_Create }
constructor TOSWStaticImposterBuilderCoronas.Create(AOwner: TPersistent);
begin
  inherited Create(AOwner, TOSWStaticImposterBuilderCorona);
end;
{ @end $55E620 }

{ @routine $55E65C TOSWStaticImposterBuilderCoronas_Add }
function TOSWStaticImposterBuilderCoronas.Add: TOSWStaticImposterBuilderCorona;
begin
  Result := inherited Add as TOSWStaticImposterBuilderCorona;
end;
{ @end $55E65C }

{ @routine $55E674 TOSWStaticImposterBuilderCoronas_AddSampleBand }
function TOSWStaticImposterBuilderCoronas.Add(const Elevation: Single; Samples: Integer): TOSWStaticImposterBuilderCorona; // @identity AddSampleBand
begin
  Result := (inherited Add) as TOSWStaticImposterBuilderCorona;
  Result.SetElevation(Elevation);
  Result.SetSamples(Samples);
end;
{ @end $55E674 }

procedure TOSWStaticImposterBuilderCoronas.SetItems(Index: Integer; const Value: TOSWStaticImposterBuilderCorona);
begin
  inherited SetItem(Index, Value);
end;

{ @routine $55E6AC TOSWStaticImposterBuilderCoronas_GetItems }
function TOSWStaticImposterBuilderCoronas.GetItems(Index: Integer): TOSWStaticImposterBuilderCorona;
begin
  Result := TOSWStaticImposterBuilderCorona(inherited Items[Index]);
end;
{ @end $55E6AC }

{ @routine $55E6C0 TOSWStaticImposterBuilderCoronas_Update }
procedure TOSWStaticImposterBuilderCoronas.Update(Item: TCollectionItem);
begin
  inherited Update(Item);
  NotifyChange;
end;
{ @end $55E6C0 }

{ @routine $55E6D4 TOSWStaticImposterBuilderCoronas_NotifyChange }
procedure TOSWStaticImposterBuilderCoronas.NotifyChange;
begin
  if (UpdateCount = 0) and (GetOwner <> nil) and (GetOwner is TOSWUpdateAbleComponent) then
    TOSWUpdateAbleComponent(GetOwner).NotifyChange(Self);
end;
{ @end $55E6D4 }

{ @routine $55E71C TOSWStaticImposterBuilderCoronas_EndUpdate }
procedure TOSWStaticImposterBuilderCoronas.EndUpdate;
begin
  inherited EndUpdate;
  NotifyChange;
end;
{ @end $55E71C }

{ @routine $55E730 TOSWStaticImposterBuilderCoronas_SampleCount }
function TOSWStaticImposterBuilderCoronas.SampleCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to Count - 1 do
    Result := Result + GetItems(I).Samples;
end;
{ @end $55E730 }

{ @routine $55E760 TOSWStaticImposterBuilderCoronas_PrepareSampleBaseIndices }
procedure TOSWStaticImposterBuilderCoronas.PrepareSampleBaseIndices;
var
  Index, I: Integer;
begin
  Index := 0;
  for I := 0 to Count - 1 do
  begin
    GetItems(I).SampleBaseIndex := Index;
    Inc(Index, GetItems(I).Samples);
  end;
end;
{ @end $55E760 }

{ @routine $55E79C TOSWStaticImposterBuilderCoronas_PrepareCoronaTangentLookup }
procedure TOSWStaticImposterBuilderCoronas.PrepareCoronaTangentLookup;
var
  I, J: Integer;
  Boundary: Single;
  Corona: TOSWStaticImposterBuilderCorona;
begin
  SetLength(FCoronaTangents, Count);
  for I := 0 to Count - 1 do
    FCoronaTangents[I].Corona := GetItems(I);
  for I := 0 to Count - 2 do
    for J := I + 1 to Count - 1 do
      if FCoronaTangents[J].Corona.Elevation < FCoronaTangents[I].Corona.Elevation then
      begin
        Corona := FCoronaTangents[J].Corona;
        FCoronaTangents[J].Corona := FCoronaTangents[I].Corona;
        FCoronaTangents[I].Corona := Corona;
      end;
  FCoronaTangents[0].MinTan := -1E30;
  FCoronaTangents[Count - 1].MaxTan := 1E30;
  for I := 0 to Count - 2 do
  begin
    Boundary := OSWGeometry.Tan((0.5 * cPIdiv180) *
      (FCoronaTangents[I].Corona.Elevation + FCoronaTangents[I + 1].Corona.Elevation));
    FCoronaTangents[I].MaxTan := Boundary;
    FCoronaTangents[I + 1].MinTan := Boundary;
  end;
end;
{ @end $55E79C }

{ @routine $55E8FC TOSWStaticImposterBuilderCoronas_CoronaForElevationTangent }
function TOSWStaticImposterBuilderCoronas.CoronaForElevationTangent(
  ATangent: Single): TOSWStaticImposterBuilderCorona;
var
  I, N: Integer;
begin
  N := High(FCoronaTangents);
  if (N = 0) or (ATangent <= FCoronaTangents[0].MaxTan) then
    Result := FCoronaTangents[0].Corona
  else if ATangent > FCoronaTangents[N].MinTan then
    Result := FCoronaTangents[N].Corona
  else
  begin
    Result := FCoronaTangents[1].Corona;
    for I := 2 to N - 2 do
    begin
      if ATangent <= FCoronaTangents[I].MinTan then Break;
      Result := FCoronaTangents[I].Corona;
    end;
  end;
end;
{ @end $55E8FC }

{ @routine $55E98C TStaticImposter_Render }
procedure TStaticImposter.Render(var RCI: TRenderContextInfo; const ObjPos, LocalCameraPos: TVector;
  Size: Single);
var
  X, Y: Word;
  Tx, Ty: Single;
  Extents: TVector;
  Azimuth: Single;
  Corona: TOSWStaticImposterBuilderCorona;
  Index: Integer;
  StaticBuilder: TOSWStaticImposterBuilder;
begin
  StaticBuilder := TOSWStaticImposterBuilder(Builder);
  Corona := StaticBuilder.Coronas.CoronaForElevationTangent(
    LocalCameraPos[1] / VectorLength(LocalCameraPos[0], LocalCameraPos[2]));
  Azimuth := FastArcTan2(LocalCameraPos[2], LocalCameraPos[0]) + cPI;
  Azimuth := Azimuth - (2 * OSWGeometry.Floor(Azimuth * cInv2PI)) * Pi;
  Index := OSWGeometry.Round(Corona.Samples * Azimuth * cInv2PI);
  if Index < 0 then
    Index := 0
  else if Index >= Corona.Samples then
    Index := Corona.Samples - 1;
  Index := Corona.SampleBaseIndex + Index;
  Tx := StaticBuilder.FInvSamplesPerAxis[0];
  Ty := StaticBuilder.FInvSamplesPerAxis[1];
  DivMod(Index, StaticBuilder.SamplesPerAxis.X, Y, X);
  Extents[0] := X * Tx;
  Extents[1] := Y * Ty;
  Extents[2] := Extents[0] + Tx;
  Extents[3] := Extents[1] + Ty;
  RenderQuad(Extents, ObjPos, Size);
end;
{ @end $55E98C }

{ @routine $55EAB4 TStaticImposter_RenderDrawArrays }
procedure TStaticImposter.RenderDrawArrays(const ObjPos, LocalCameraPos: TVector;
  Size: Single; Index: Integer);
var
  X, Y: Word;
  Tx, Ty: Single;
  Extents: TVector;
  Azimuth: Single;
  Vertex: TVector;
  TexCoord: TAffineVector;
  Corona: TOSWStaticImposterBuilderCorona;
  SampleIndex, First: Integer;
  StaticBuilder: TOSWStaticImposterBuilder;
begin
  StaticBuilder := TOSWStaticImposterBuilder(Builder);
  Corona := StaticBuilder.Coronas.CoronaForElevationTangent(
    LocalCameraPos[1] / VectorLength(LocalCameraPos[0], LocalCameraPos[2]));
  Azimuth := FastArcTan2(LocalCameraPos[2], LocalCameraPos[0]) + cPI;
  Azimuth := Azimuth - (2 * OSWGeometry.Floor(Azimuth * cInv2PI)) * Pi;
  SampleIndex := OSWGeometry.Round(Corona.Samples * Azimuth * cInv2PI);
  if SampleIndex < 0 then
    SampleIndex := 0
  else if SampleIndex >= Corona.Samples then
    SampleIndex := Corona.Samples - 1;
  SampleIndex := Corona.SampleBaseIndex + SampleIndex;
  Tx := StaticBuilder.FInvSamplesPerAxis[0];
  Ty := StaticBuilder.FInvSamplesPerAxis[1];
  DivMod(SampleIndex, StaticBuilder.SamplesPerAxis.X, Y, X);
  Extents[0] := X * Tx;
  Extents[1] := Y * Ty;
  Extents[2] := Extents[0] + Tx;
  Extents[3] := Extents[1] + Ty;
  First := Index * 4;
  TexCoord[0] := Extents[2];
  TexCoord[1] := Extents[3];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[0], Size, Vertex);
  FVertexBuffer.Data^[First] := PAffineVector(@Vertex)^;
  TexCoord[0] := Extents[0];
  TexCoord[1] := Extents[3];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 1] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[1], Size, Vertex);
  FVertexBuffer.Data^[First + 1] := PAffineVector(@Vertex)^;
  TexCoord[0] := Extents[0];
  TexCoord[1] := Extents[1];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 2] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[2], Size, Vertex);
  FVertexBuffer.Data^[First + 2] := PAffineVector(@Vertex)^;
  TexCoord[0] := Extents[2];
  TexCoord[1] := Extents[1];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 3] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[3], Size, Vertex);
  FVertexBuffer.Data^[First + 3] := PAffineVector(@Vertex)^;
  if Builder.Lighting = siblLocalLighting then
  begin
    FNormalBuffer.Data^[First] := FNormal;
    FNormalBuffer.Data^[First + 1] := FNormal;
    FNormalBuffer.Data^[First + 2] := FNormal;
    FNormalBuffer.Data^[First + 3] := FNormal;
  end;
end;
{ @end $55EAB4 }

{ @routine $55EE04 TStaticImposter_RenderDrawArraysExt }
procedure TStaticImposter.RenderDrawArraysExt(var RCI: TRenderContextInfo;
  ObjMatrix: PMatrix; Index: Integer);
var
  Azimuth, ObjectAzimuth, Tx, Ty, Size: Single;
  Extents: TVector;
  X, Y: Word;
  TexCoord: TAffineVector;
  LocalCameraPos, Vertex, ObjPos, ObjYAxis: TVector;
  RotationTurns: Integer;
  Corona: TOSWStaticImposterBuilderCorona;
  SampleIndex, First: Integer;
  StaticBuilder: TOSWStaticImposterBuilder;
begin
  StaticBuilder := TOSWStaticImposterBuilder(Builder);
  ObjPos := ObjMatrix^[3];
  ObjYAxis := VectorNormalize(ObjMatrix^[1]);
  ObjectAzimuth := FastArcTan2(ObjYAxis[2], ObjYAxis[0]);
  LocalCameraPos := VectorSubtract(RCI.CameraPosition, ObjPos);
  Size := OSWGeometry.MaxFloat(VectorLength(ObjMatrix^[0]), VectorLength(ObjMatrix^[1]),
    VectorLength(ObjMatrix^[2]));
  Corona := StaticBuilder.Coronas.CoronaForElevationTangent(
    LocalCameraPos[1] / VectorLength(LocalCameraPos[0], LocalCameraPos[2]));
  Azimuth := FastArcTan2(LocalCameraPos[2], LocalCameraPos[0]) + cPI;
  Azimuth := Azimuth - ObjectAzimuth;
  RotationTurns := 2 * OSWGeometry.Floor(Azimuth * cInv2PI);
  Azimuth := Azimuth - RotationTurns * Pi;
  SampleIndex := OSWGeometry.Round(Corona.Samples * Azimuth * cInv2PI);
  if SampleIndex < 0 then
    SampleIndex := 0
  else if SampleIndex >= Corona.Samples then
    SampleIndex := Corona.Samples - 1;
  SampleIndex := Corona.SampleBaseIndex + SampleIndex;
  Tx := StaticBuilder.FInvSamplesPerAxis[0];
  Ty := StaticBuilder.FInvSamplesPerAxis[1];
  DivMod(SampleIndex, StaticBuilder.SamplesPerAxis.X, Y, X);
  Extents[0] := X * Tx;
  Extents[1] := Y * Ty;
  Extents[2] := Extents[0] + Tx;
  Extents[3] := Extents[1] + Ty;
  First := Index * 4;
  TexCoord[0] := Extents[2];
  TexCoord[1] := Extents[3];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[0], Size, Vertex);
  FVertexBuffer.Data^[First] := PAffineVector(@Vertex)^;
  TexCoord[0] := Extents[0];
  TexCoord[1] := Extents[3];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 1] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[1], Size, Vertex);
  FVertexBuffer.Data^[First + 1] := PAffineVector(@Vertex)^;
  TexCoord[0] := Extents[0];
  TexCoord[1] := Extents[1];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 2] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[2], Size, Vertex);
  FVertexBuffer.Data^[First + 2] := PAffineVector(@Vertex)^;
  TexCoord[0] := Extents[2];
  TexCoord[1] := Extents[1];
  TexCoord[2] := 0;
  FTexCoordBuffer.Data^[First + 3] := TexCoord;
  VectorCombine(ObjPos, FQuadVertices[3], Size, Vertex);
  FVertexBuffer.Data^[First + 3] := PAffineVector(@Vertex)^;
  if Builder.Lighting = siblLocalLighting then
  begin
    FNormalBuffer.Data^[First] := FNormal;
    FNormalBuffer.Data^[First + 1] := FNormal;
    FNormalBuffer.Data^[First + 2] := FNormal;
    FNormalBuffer.Data^[First + 3] := FNormal;
  end;
end;
{ @end $55EE04 }

{ @routine $55F1D4 TOSWStaticImposterBuilder_Create }
constructor TOSWStaticImposterBuilder.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCoronas := TOSWStaticImposterBuilderCoronas.Create(Self);
  Coronas.Add;
  FSampleSize := 16;
  FSamplingRatioBias := 1;
  InvSamplingRatioBias := 1;
  FSamplesAlphaScale := 1;
  FPixelBuffer := nil;
end;
{ @end $55F1D4 }

{ @routine $55F258 TOSWStaticImposterBuilder_Destroy }
destructor TOSWStaticImposterBuilder.Destroy;
begin
  Coronas.Free;
  inherited Destroy;
end;
{ @end $55F258 }

{ @routine $55F288 TOSWStaticImposterBuilder_CreateNewImposter }
function TOSWStaticImposterBuilder.CreateNewImposter: TImposter;
begin
  Result := TStaticImposter.Create(Self);
end;
{ @end $55F288 }

{ @routine $55F298 TOSWStaticImposterBuilder_SetCoronas }
procedure TOSWStaticImposterBuilder.SetCoronas(Value: TOSWStaticImposterBuilderCoronas);
begin
  Coronas.Assign(Value);
  NotifyChange(Self);
end;
{ @end $55F298 }

{ @routine $55F2B0 TOSWStaticImposterBuilder_SetSampleSize }
procedure TOSWStaticImposterBuilder.SetSampleSize(Value: Integer);
begin
  Value := RoundUpToPowerOf2(Value);
  if Value < 8 then Value := 8;
  if Value > 1024 then Value := 1024;
  if Value <> SampleSize then
  begin
    FSampleSize := Value;
    NotifyChange(Self);
  end;
end;
{ @end $55F2B0 }

{ @routine $55F2E8 TOSWStaticImposterBuilder_SetSamplingRatioBias }
procedure TOSWStaticImposterBuilder.SetSamplingRatioBias(Value: Single);
begin
  Value := ClampValue(Value, 0.1, 10);
  if Value <> SamplingRatioBias then
  begin
    FSamplingRatioBias := Value;
    InvSamplingRatioBias := 1 / Value;
    NotifyChange(Self);
  end;
end;
{ @end $55F2E8 }

{ @routine $55F340 TOSWStaticImposterBuilder_StoreSamplingRatioBias }
function TOSWStaticImposterBuilder.StoreSamplingRatioBias: Boolean;
begin
  Result := SamplingRatioBias <> 1;
end;
{ @end $55F340 }

{ @routine $55F35C TOSWStaticImposterBuilder_SetSamplesAlphaScale }
procedure TOSWStaticImposterBuilder.SetSamplesAlphaScale(Value: Single);
begin
  if SamplesAlphaScale <> Value then
  begin
    FSamplesAlphaScale := Value;
    NotifyChange(Self);
  end;
end;
{ @end $55F35C }

{ @routine $55F384 TOSWStaticImposterBuilder_StoreSamplesAlphaScale }
function TOSWStaticImposterBuilder.StoreSamplesAlphaScale: Boolean;
begin
  Result := SamplesAlphaScale <> 1;
end;
{ @end $55F384 }

{ @routine $55F3A0 TOSWStaticImposterBuilder_GetTextureSizeInfo }
function TOSWStaticImposterBuilder.GetTextureSizeInfo: AnsiString;
var
  Extent: TPoint;
  Fill: Integer;
begin
  Extent := ComputeOptimalTextureSize;
  Result := Format('%d x %d', [Extent.X, Extent.Y]);
  Fill := Coronas.SampleCount * SampleSize * SampleSize;
  if Fill < Extent.X * Extent.Y then
    Result := Result + Format(' (%.1f%%)', [(100 * Fill) / (Extent.X * Extent.Y)]);
end;
{ @end $55F3A0 }

{ @routine $55F494 TOSWStaticImposterBuilder_SetTextureSizeInfo }
procedure TOSWStaticImposterBuilder.SetTextureSizeInfo(const TexSize: AnsiString);
begin
end;
{ @end $55F494 }

{ @routine $55F498 TOSWStaticImposterBuilder_DoPrepareImposter }
procedure TOSWStaticImposterBuilder.DoPrepareImposter(var RCI: TRenderContextInfo;
  ImpostoredObject: TObject; Material: TOSWLibMaterial; DestImposter: TImposter);
begin
  Render(RCI, ImpostoredObject, Material, DestImposter);
end;
{ @end $55F498 }

{ @routine $55F4B0 TOSWStaticImposterBuilder_DoUserSpecifiedImposter }
procedure TOSWStaticImposterBuilder.DoUserSpecifiedImposter(DestImposter: TImposter;
  Bitmap: TOSWBitmap32);
begin
  inherited DoUserSpecifiedImposter(DestImposter, Bitmap);
  FTextureSize.X := Bitmap.FWidth;
  FTextureSize.Y := Bitmap.FHeight;
  ComputeStaticParams(DestImposter);
end;
{ @end $55F4B0 }

{ @routine $55F4E4 TOSWStaticImposterBuilder_ComputeStaticParams }
procedure TOSWStaticImposterBuilder.ComputeStaticParams(DestImposter: TImposter);
var
  Radius: Single;
begin
  Coronas.PrepareCoronaTangentLookup;
  Coronas.PrepareSampleBaseIndices;
  FSamplesPerAxis.X := FTextureSize.X div SampleSize;
  FSamplesPerAxis.Y := FTextureSize.Y div SampleSize;
  FInvSamplesPerAxis[0] := 1 / FSamplesPerAxis.X;
  FInvSamplesPerAxis[1] := 1 / FSamplesPerAxis.Y;
  if Assigned(DestImposter.OnRadius) then
    Radius := DestImposter.OnRadius(DestImposter) / SamplingRatioBias
  else
    Radius := TOSWBaseSceneObject(DestImposter.ImpostoredObject).BoundingSphereRadius /
      SamplingRatioBias;
  if ImposterReference = irCenter then
    DestImposter.FBillboardRadius := Radius
  else
    DestImposter.FBillboardRadius := Radius * 0.5;
  DestImposter.FBuildOffset := BuildOffset.FCoords;
end;
{ @end $55F4E4 }

{ @routine $55F5B0 TOSWStaticImposterBuilder_Render }
procedure TOSWStaticImposterBuilder.Render(var RCI: TRenderContextInfo;
  ImpostoredObject: TObject; Material: TOSWLibMaterial; DestImposter: TImposter);
var
  Radius: Single;
  SavedFramebuffer: TOSWFBOHandle;
  Viewport: array[0..3] of Integer;
  HalfWidth, HalfHeight, VerticalOffset: Single;
  DestX, SourceX, DestY, SourceY: Integer;
  Corona: TOSWStaticImposterBuilderCorona;
  SampleIndex, CoronaIndex, AtlasIndex: Integer;
  CameraDirection, CameraOffset: TVector;
  MaxLights: Integer;
  LightingEnabled, FogEnabled: Boolean;
  SavedViewport: array[0..3] of Integer;
  Light: TOSWLightSource;
begin
  SavedFramebuffer := RCI.States.BindedFBOHandle;
  if not Assigned(DestImposter.Framebuffer) and Assigned(PixelBuffer) and
    WGL_ARB_pbuffer and WGL_ARB_pixel_format then
  begin
    if TOSWScene(RCI.Scene).CurrentBuffer.RenderingContext.GetActive then
      TOSWScene(RCI.Scene).CurrentBuffer.RenderingContext.SetActive(False);
    PixelBuffer.FBuffer.SetBackgroundColor(TOSWScene(RCI.Scene).CurrentBuffer.BackgroundColor);
    PixelBuffer.FBuffer.AmbientColor.SetColorVector(TOSWScene(RCI.Scene).CurrentBuffer.AmbientColor.Channels);
    PixelBuffer.FBuffer.SetContextOptions(TOSWScene(RCI.Scene).CurrentBuffer.ContextOptions + [roDestinationAlpha]);
    PixelBuffer.FBuffer.SetFaceCulling(TOSWScene(RCI.Scene).CurrentBuffer.FaceCulling);
    PixelBuffer.FBuffer.SetLighting(TOSWScene(RCI.Scene).CurrentBuffer.Lighting);
    PixelBuffer.FBuffer.SetShadeModel(TOSWScene(RCI.Scene).CurrentBuffer.ShadeModel);
    if not Assigned(PixelBuffer.FBuffer.RenderingContext) then
    begin
      PixelBuffer.InstantiateRenderingContext;
      TOSWScene(RCI.Scene).AddBuffer(PixelBuffer.FBuffer);
    end;
    if not PixelBuffer.FBuffer.RenderingContext.GetActive and
      PixelBuffer.FBuffer.RenderingContext.IsValid then
    begin
      PixelBuffer.FBuffer.RenderingContext.SetActive(True);
      PixelBuffer.FBuffer.FRendering := True;
    end
    else if not PixelBuffer.FBuffer.RenderingContext.IsValid then
      TOSWScene(RCI.Scene).CurrentBuffer.RenderingContext.SetActive(True);
  end
  else if Assigned(SavedFramebuffer) and (SavedFramebuffer <> DestImposter.Framebuffer) then
    RCI.States.UnbindFBOHandle(SavedFramebuffer);

  DestImposter.SceneAmbient := TOSWScene(RCI.Scene).CurrentBuffer.AmbientColor.Channels;
  Light := TOSWScene(RCI.Scene).FirstLight;
  if Assigned(Light) then
  begin
    SetVector(DestImposter.LightPosition, Light.GetAbsolutePosition);
    DestImposter.LightDirection := Light.SpotDirection.FCoords;
    DestImposter.LightAmbient := Light.Ambient.Channels;
    DestImposter.LightDiffuse := Light.Diffuse.Channels;
  end;

  FTextureSize := ComputeOptimalTextureSize;
  if (FTextureSize.X <= 0) and (FTextureSize.Y <= 0) then
    SetSampleSize(SampleSize shr 1);
  ComputeStaticParams(DestImposter);
  if Assigned(DestImposter.OnRadius) then
    Radius := DestImposter.OnRadius(DestImposter) / SamplingRatioBias
  else
    Radius := TOSWBaseSceneObject(DestImposter.ImpostoredObject).BoundingSphereRadius /
      SamplingRatioBias;
  if ImposterReference <> irCenter then Radius := Radius * 0.5;
  if DestImposter.Texture.Handle = 0 then
  begin
    DestImposter.PrepareTexture;
    InitializeImpostorTexture(FTextureSize, DestImposter);
    RCI.States.ResetGLCurrentTexture;
  end;
  if Assigned(DestImposter.Framebuffer) then
  begin
    RCI.States.BindFBOHandle(DestImposter.Framebuffer);
    glGetIntegerv($0BA2, @SavedViewport);
    glViewport(0, 0, SampleSize, SampleSize);
  end;

  glGetIntegerv($0D31, @MaxLights);
  glGetIntegerv($0BA2, @Viewport);
  LightingEnabled := stLighting in RCI.States.EnabledStates;
  FogEnabled := stFog in RCI.States.EnabledStates;
  with BackColor do
    glClearColor(Channels[0], Channels[1], Channels[2], Channels[3]);
  if (Lighting = siblNoLighting) or (Lighting = siblLocalLighting) then
    RCI.States.Disable(stLighting);
  RCI.States.Disable(stFog);
  if Assigned(PixelBuffer) then
    glLightModelfv($0B53, PixelBuffer.FBuffer.AmbientColor.AsAddress);
  glMatrixMode($1701);
  glPushMatrix;
  glLoadIdentity;
  HalfWidth := Viewport[2] * Radius / SampleSize;
  HalfHeight := Viewport[3] * Radius / SampleSize;
  VerticalOffset := ImposterReferenceFactors[Ord(ImposterReference)] * Radius;
  glOrtho(-HalfWidth, HalfWidth, VerticalOffset - HalfHeight, VerticalOffset + HalfHeight,
    Radius * 0.5, Radius * 5);
  SourceX := (Viewport[2] - SampleSize) div 2;
  SourceY := (Viewport[3] - SampleSize) div 2;
  glMatrixMode($1700);
  glPushMatrix;
  glPixelTransferf($0D1C, SamplesAlphaScale);
  if Assigned(DestImposter.Framebuffer) then glClear($4100);

  AtlasIndex := 0;
  for CoronaIndex := 0 to Coronas.Count - 1 do
  begin
    Corona := Coronas.GetItems(CoronaIndex);
    CameraDirection := XHmgVector;
    RotateVector(CameraDirection, ZHmgPoint, Corona.Elevation * cPIdiv180);
    for SampleIndex := 0 to Corona.Samples - 1 do
    begin
      DestX := (AtlasIndex mod FSamplesPerAxis.X) * SampleSize;
      DestY := (AtlasIndex div FSamplesPerAxis.X) * SampleSize;
      CameraOffset := CameraDirection;
      RotateVector(CameraOffset, YHmgVector, SampleIndex * c2PI / Corona.Samples);
      ScaleVector(CameraOffset, -Radius * 2);
      if not Assigned(DestImposter.Framebuffer) then
        glClear($4100)
      else
        glViewport(DestX, DestY, SampleSize, SampleSize);
      glLoadIdentity;
      gluLookAt(CameraOffset[0], CameraOffset[1], CameraOffset[2], 0, 0, 0, 0, 1, 0);
      if Lighting = siblStaticLighting then
        (RCI.Scene as TOSWScene).SetupLights(MaxLights);
      glTranslatef(BuildOffset.X, BuildOffset.Y, BuildOffset.Z);
      if Assigned(DestImposter.OnRender) then
        DestImposter.OnRender(RCI, DestImposter)
      else
        TOSWBaseSceneObject(DestImposter.ImpostoredObject).Render(RCI);
      RCI.States.ResetAll;
      CheckOpenGLError;
      if not Assigned(DestImposter.Framebuffer) then
      begin
        glBindTexture($0DE1, DestImposter.Texture.Handle);
        glCopyTexSubImage2D($0DE1, 0, DestX, DestY, SourceX, SourceY, SampleSize, SampleSize);
      end;
      Inc(AtlasIndex);
    end;
  end;

  glPixelTransferf($0D1C, 1);
  RCI.States.SetGLState(stFog, FogEnabled);
  RCI.States.SetGLState(stLighting, LightingEnabled);
  glPopMatrix;
  glMatrixMode($1701);
  glPopMatrix;
  glMatrixMode($1700);
  RCI.States.ResetAll;
  if Assigned(DestImposter.Framebuffer) then
  begin
    glViewport(SavedViewport[0], SavedViewport[1], SavedViewport[2], SavedViewport[3]);
    RCI.States.UnbindFBOHandle(DestImposter.Framebuffer);
  end
  else
    glClear($4100);
  if Lighting = siblStaticLighting then
    (RCI.Scene as TOSWScene).SetupLights(MaxLights);
  if not Assigned(DestImposter.Framebuffer) and Assigned(PixelBuffer) and
    WGL_ARB_pbuffer and WGL_ARB_pixel_format then
  begin
    if PixelBuffer.FBuffer.RenderingContext.GetActive and
      PixelBuffer.FBuffer.RenderingContext.IsValid then
      PixelBuffer.FBuffer.RenderingContext.SetActive(False);
    if not TOSWScene(RCI.Scene).CurrentBuffer.RenderingContext.GetActive then
    begin
      TOSWScene(RCI.Scene).CurrentBuffer.RenderingContext.SetActive(True);
      PixelBuffer.FBuffer.FRendering := False;
    end;
  end
  else if Assigned(SavedFramebuffer) and (SavedFramebuffer <> DestImposter.Framebuffer) then
    RCI.States.BindFBOHandle(SavedFramebuffer);
  DestImposter.FMipmapsGenerated := False;
end;
{ @end $55F5B0 }

{ @routine $55FE04 TOSWStaticImposterBuilder_ComputeOptimalTextureSize }
function TOSWStaticImposterBuilder.ComputeOptimalTextureSize: TPoint;
var
  Size, BestSize: TPoint;
  SampleCount, MaxSamples, MaxTextureSize, BaseSize: Integer;
  RequiredArea, Area, BestArea: Integer;
begin
  SampleCount := Coronas.SampleCount;
  if CurrentOSWContext = nil then MaxTextureSize := 16384
  else glGetIntegerv($0D33, @MaxTextureSize);
  MaxSamples := Sqr(MaxTextureSize div SampleSize);
  if SampleCount < MaxSamples then
  begin
    Result.X := -1;
    Result.Y := -1;
  end;
  RequiredArea := SampleCount * SampleSize * SampleSize;
  BaseSize := RoundUpToPowerOf2(SampleSize);
  BestArea := MaxInt;
  Size.X := BaseSize;
  while Size.X <= MaxTextureSize do
  begin
    Size.Y := BaseSize;
    while Size.Y <= MaxTextureSize do
    begin
      Area := Size.X * Size.Y;
      if Area >= RequiredArea then
      begin
        if Area < BestArea then
        begin
          BestSize := Size;
          BestArea := Area;
        end
        else if (Area = BestArea) and
          (OSWGeometry.MaxInteger(Size.X, Size.Y) < OSWGeometry.MaxInteger(BestSize.X, BestSize.Y)) then
        begin
          BestSize := Size;
          BestArea := Area;
        end
        else Break;
      end;
      Size.Y := Size.Y * 2;
    end;
    Size.X := Size.X * 2;
  end;
  Result := BestSize;
end;
{ @end $55FE04 }

{ @routine $55FF18 TOSWStaticImposterBuilder_TextureFillRatio }
function TOSWStaticImposterBuilder.TextureFillRatio: Single;
var
  Extent: TPoint;
begin
  Extent := ComputeOptimalTextureSize;
  Result := (Coronas.SampleCount * SampleSize * SampleSize) / (Extent.X * Extent.Y);
end;
{ @end $55FF18 }

constructor TOSWDynamicImposterBuilder.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTolerance := 0.1;
  FUseMatrixError := True;
  FMinTexSize := 16;
  FMaxTexSize := 64;
end;

destructor TOSWDynamicImposterBuilder.Destroy;
begin
  inherited Destroy;
end;

procedure TOSWDynamicImposterBuilder.SetMinDistance(const Value: Single);
begin
  if Value <> FMinDistance then
  begin
    FMinDistance := Value;
    NotifyChange(Self);
  end;
end;

constructor TOSWImposter.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := ObjectStyle + [osDirectDraw];
end;

destructor TOSWImposter.Destroy;
begin
  Builder := nil;
  SetImpostoredObject(nil, nil);
  inherited Destroy;
end;

procedure TOSWImposter.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
  begin
    if AComponent = Builder then Builder := nil;
    if AComponent = ImpostoredObject then SetImpostoredObject(nil, nil);
  end;
  inherited Notification(AComponent, Operation);
end;

procedure TOSWImposter.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  CameraPosition: TVector;
  Imposter: TImposter;
begin
  if RenderSelf and Assigned(Builder) and Assigned(ImpostoredObject) then
  begin
    Imposter := Builder.ImposterFor(ImpostoredObject, ImpostoredMaterial);
    if Assigned(Imposter) and (Imposter.Texture.Handle <> 0) then
    begin
      CameraPosition := AbsoluteToLocal(RCI.CameraPosition);
      Imposter.BeginRender(RCI);
      Imposter.Render(RCI, NullHmgPoint, CameraPosition, Scale.MaxXYZ);
      Imposter.EndRender(RCI);
    end;
  end;
  if RenderChildren then
    Self.RenderChildren(0, GetCount - 1, RCI);
end;

procedure TOSWImposter.SetBuilder(const Value: TOSWImposterBuilder);
begin
  if Value <> FBuilder then
  begin
    if Assigned(FBuilder) then
    begin
      FBuilder.RemoveFreeNotification(Self);
      FBuilder.UnRequestImposterFor(ImpostoredObject, ImpostoredMaterial);
    end;
    FBuilder := Value;
    if Assigned(FBuilder) and Assigned(ImpostoredObject) then
    begin
      FBuilder.FreeNotification(Self);
      FBuilder.RequestImposterFor(ImpostoredObject, ImpostoredMaterial);
    end;
  end;
end;

procedure TOSWImposter.SetImpostoredObject(const Value: TObject; const Material: TOSWLibMaterial);
begin
  if (Value <> FImpostoredObject) or (Material <> FImpostoredMaterial) then
  begin
    if Assigned(Builder) then
      FBuilder.UnRequestImposterFor(ImpostoredObject, ImpostoredMaterial);
    FImpostoredObject := Value;
    FImpostoredMaterial := Material;
    if Assigned(Builder) and Assigned(ImpostoredObject) then
      FBuilder.RequestImposterFor(ImpostoredObject, ImpostoredMaterial);
  end;
end;

// @unit-initialization $55FF90
// @unit-finalization $55FF60
initialization
end.

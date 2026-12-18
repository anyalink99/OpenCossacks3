unit XShadowMap;

interface

uses OSWXOpenGL, OSWMisc, XViewFrustum, OSWGeometry, XMath, OSWScene, XLightShader, OSWTexture, OSWContext, OSWState, Classes;

type
  TXShadowMap = class(TOSWBaseSceneObject) // @size $1B0
  public
    function QuadrangleTransform(const Quad: TQuad; const Matrix: TMatrix): TQuad; // @addr $81C638 @ida "void __userpurge $name(void *Self@<eax>, const float *Quad@<edx>, const float *Matrix@<ecx>, float *Result@<^0>);"
    procedure TrapezoidTransformationXZ(const CornerA, CornerB, CornerC, CornerD: TVector; var Projection: TMatrix); // @unbound
    procedure DoApplyTSMMatrices(var RCI: TRenderContextInfo); // @unbound
    procedure TrapezoidTransformationXY(const CornerA, CornerB, CornerC, CornerD: TVector; var Projection: TMatrix); // @addr $81C6C0
    procedure MakeBounds(const Quad: TQuad; var HalfWidth, HalfHeight: Single); // @addr $81D2FC
    procedure DoApplyPowerTSMMatrices(var RCI: TRenderContextInfo); // @addr $81D88C
  public
    FEnabled: Boolean; // @offset $A0
    FDepthTexture: TOSWTextureHandle; // @offset $A4
    FColorTexture: TOSWTextureHandle; // @offset $A8
    FUseColorAttachment: Boolean; // @offset $AC
    FFramebuffer: TOSWFBOHandle; // @offset $B0
    FViewportWidth: Integer; // @offset $B4
    FViewportHeight: Integer; // @offset $B8
    FShadowTextureEnabled: Boolean; // @offset $BC
    RenderingShadow: Boolean; // @offset $BD
    FDepthTextureSupported: Boolean; // @offset $BE
    FShadowCompareSupported: Boolean; // @offset $BF
    FMultitextureSupported: Boolean; // @offset $C0
    FFramebufferSupported: Boolean; // @offset $C1
    FTextureUnitCount: Integer; // @offset $C4
    FSupported: Boolean; // @offset $C8
    FPolygonOffsetScale: Single; // @offset $CC
    FPolygonOffsetBias: Single; // @offset $D0
    FMinShadowedHeight: Single; // @offset $D4
    FAvShadowedHeight: Single; // @offset $D8
    FViewportScale: Single; // @offset $DC
    FLightDiffuse: TOSWColor; // @offset $E0
    FLightPosition: TOSWCoordinates; // @offset $E4
    FLightTarget: TOSWCoordinates; // @offset $E8
    FLightUp: TOSWCoordinates; // @offset $EC
    FLightDepth: Single; // @offset $F0
    FProjection: TMatrix; // @offset $F4
    FModelView: TMatrix; // @offset $134
    FFrustum: TXViewFrustum; // @offset $174
    FMinHeight: Single; // @offset $178
    FMaxHeight: Single; // @offset $17C
    FMinimumSpan: Single; // @offset $180
    FMinimumDepthSpan: Single; // @offset $184
    FHeightOffset: Single; // @offset $188
    FTexturesDirty: Boolean; // @offset $18C
    procedure UnApplyLSSM(var RCI: TRenderContextInfo; var ShaderSuspended: Boolean; var TextureDisabled: Boolean; var ShaderID: Integer; var ShaderType: TXShaderType; var Target: TXShaderTarget); // @addr $81EAA8
    procedure ApplyLSSM(var RCI: TRenderContextInfo; ShaderSuspended: Boolean; TextureDisabled: Boolean; ShaderID: Integer; ShaderType: TXShaderType; Target: TXShaderTarget); // @addr $81EBA4
    procedure DoUnApplyShadowMapMatrices(var RCI: TRenderContextInfo); // @addr $81E3FC
    procedure DoRenderDepthTexture(var RCI: TRenderContextInfo); // @addr $81E438
    procedure DoApplyDepthTexture(var RCI: TRenderContextInfo); // @addr $81E7EC
    procedure DoUnApplyDepthTexture(var RCI: TRenderContextInfo); // @addr $81E9CC
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $81B97C @slot $98
    procedure RenderChildren(FirstChild, LastChild: Integer; var RCI: TRenderContextInfo); override; // @addr $81BE60 @slot $9C
    procedure SetFrustumMaxWidth(Value: Integer); // @addr $81B924
    procedure SetFrustumMaxHeight(Value: Integer); // @addr $81B940
    procedure SetFrustumZOffset(Value: Single); // @addr $81B964
    constructor Create(AOwner: TComponent); override; // @addr $81B72C @slot $2C
    destructor Destroy; override; // @addr $81B858
    function GetBlendingShadow: Boolean; // @addr $81B8DC
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $81BE68 @slot $30
    procedure LoadExtensions; // @addr $81BE78
    procedure PrepareData; // @addr $81BF4C
    function GetHardwareLoaded: Boolean; // @addr $81C030
    procedure DoAllocateDepthTextureHandle; // @addr $81C04C
    procedure DoDestroyDepthTextureHandle; // @addr $81C3AC
    procedure SetDepthTextureSize(Width, Height: Integer); // @addr $81C518
    function GetTextureSize(Value: Integer): Integer; // @addr $81C5D8
    function GetDepthUnit: Integer; // @addr $81EA4C
    function GetDepthHandle: Integer; // @addr $81EA54
    function GetDepthTarget: Integer; // @addr $81EA68
    function GetShadowed: Boolean; // @addr $81C014
  public
    FLightShader: TXLightShader; // @offset $190
    FHorizon: TOSWBaseSceneObject; // @offset $194
    FTerrain: TOSWBaseSceneObject; // @offset $198
    FGroupDataViewer: TOSWBaseSceneObject; // @offset $19C
    FHighlightRender: TOSWBaseSceneObject; // @offset $1A0
    FSpacePartition: TOSWBaseSceneObject; // @offset $1A4
    FHeightFactor: Single; // @offset $1A8
    FTime: Single; // @offset $1AC
    procedure SetDepthTextureWidth(Value: Integer); // @addr $81C438
    procedure SetDepthTextureHeight(Value: Integer); // @addr $81C4A8
    function GetSMapResolution: Integer; // @addr $81EA70
    procedure SetBlendingDiffuse(Value: TOSWColor); // @addr $81B8CC
    procedure SetLightPosition(Value: TOSWCoordinates); // @addr $81B8F0
    procedure SetLightTarget(Value: TOSWCoordinates); // @addr $81B8FC
    procedure SetLightUp(Value: TOSWCoordinates); // @addr $81B908
    function GetFrustumMaxWidth: Integer; // @addr $81B914
    function GetFrustumMaxHeight: Integer; // @addr $81B930
    function GetFrustumZOffset: Single; // @addr $81B94C
    procedure SetSMapResolution(Size: Integer); // @addr $81EA78
  published
    property Shadowed: Boolean read GetShadowed write FEnabled;
    property DepthTexture: TOSWTextureHandle read FDepthTexture;
    property DepthUnit: Integer read GetDepthUnit;
    property DepthHandle: Integer read GetDepthHandle;
    property DepthTarget: Integer read GetDepthTarget;
    property DepthTextureWidth: Integer read FViewportWidth write SetDepthTextureWidth;
    property DepthTextureHeight: Integer read FViewportHeight write SetDepthTextureHeight;
    property BlendingShadow: Boolean read GetBlendingShadow write FShadowTextureEnabled;
    property BlendingDiffuse: TOSWColor read FLightDiffuse write SetBlendingDiffuse;
    property ARBShadowAmbient: Boolean read RenderingShadow;
    property EXTFrameBufferObject: Boolean read FFramebufferSupported;
    property PolygonOffsetScale: Single read FPolygonOffsetScale write FPolygonOffsetScale;
    property PolygonOffsetBias: Single read FPolygonOffsetBias write FPolygonOffsetBias;
    property MinShadowedHeight: Single read FMinShadowedHeight write FMinShadowedHeight;
    property AvShadowedHeight: Single read FAvShadowedHeight write FAvShadowedHeight;
    property MaxShadowedHeight: Single read FViewportScale write FViewportScale;
    property LightPosition: TOSWCoordinates read FLightPosition write SetLightPosition;
    property LightTarget: TOSWCoordinates read FLightTarget write SetLightTarget;
    property LightUp: TOSWCoordinates read FLightUp write SetLightUp;
    property LightDepth: Single read FLightDepth write FLightDepth;
    property FrustumMaxWidth: Integer read GetFrustumMaxWidth write SetFrustumMaxWidth;
    property FrustumMaxHeight: Integer read GetFrustumMaxHeight write SetFrustumMaxHeight;
    property FrustumZOffset: Single read GetFrustumZOffset write SetFrustumZOffset;
    property SpaceMinHeight: Single read FMinHeight write FMinHeight;
    property SpaceMaxHeight: Single read FMaxHeight write FMaxHeight;
    property CriticalAltitude: Single read FMinimumSpan write FMinimumSpan;
    property CorrectAltitude: Single read FMinimumDepthSpan write FMinimumDepthSpan;
    property AddHeight: Single read FHeightOffset write FHeightOffset;
    property ReallocateDepthTextureHandleNeeded: Boolean read FTexturesDirty write FTexturesDirty;
    property ShadowMapResolution: Integer read GetSMapResolution write SetSMapResolution;
    property LightShader: TXLightShader read FLightShader;
    property Frustum: TXViewFrustum read FFrustum;
    property HorizonRender: TOSWBaseSceneObject read FHorizon write FHorizon;
    property Terrain: TOSWBaseSceneObject read FTerrain write FTerrain;
    property GroupDataViewer: TOSWBaseSceneObject read FGroupDataViewer write FGroupDataViewer;
    property HighlightRender: TOSWBaseSceneObject read FHighlightRender write FHighlightRender;
    property SpacePartition: TOSWBaseSceneObject read FSpacePartition write FSpacePartition;
    property SpaceHeightScale: Single read FHeightFactor write FHeightFactor;
  end;

{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  gPerfShadowTicks: Int64 = 0;
  gPerfTerrainTicks: Int64 = 0;
  gPerfMainTicks: Int64 = 0;
  gPerfCullTicks: Int64 = 0;
  gPerfWaterTicks: Int64 = 0;
  gShadowCamProjValid: Boolean = False;
  gShadowCamProj: TMatrix;
  gShadowCamModelView: TMatrix;
{$ENDIF}{$ENDIF}

implementation

uses OSWVectorTypes, OSWOpenGL, XTerrain{$IFDEF FPC}{$IFNDEF LINUX}, Windows, XPortSettings, XSpacePartition{$ENDIF}{$ENDIF};

{$IFDEF FPC}
{$IFNDEF LINUX}
  {$DEFINE XSHADOWMAP_WIN_OPT}
{$ENDIF}
{$ENDIF}

const
  GLTexture2DTarget = $0DE1;
  GLDepthFormat = $1902;
  GLRGBFormat = $1907;
  GLUnsignedByteType = $1401;
  GLTextureMagFilter = $2800;
  GLTextureMinFilter = $2801;
  GLTextureWrapS = $2802;
  GLTextureWrapT = $2803;
  GLLinearFilter = $2601;
  GLClampToBorder = $812D;
  GLTextureBorderColor = $1004;
  GLTextureEnv = $2300;
  GLTextureEnvMode = $2200;
  GLModulate = $2100;
  GLDepthTextureMode = $884B;
  GLTextureCompareMode = $884C;
  GLTextureCompareFunc = $884D;
  GLCompareRToTexture = $884E;
  GLShadowAmbient = $80BF;
  GLLuminance = $1909;
  GLLEqual = $0203;
  GLTextureGenS = $0C60;
  GLTextureGenT = $0C61;
  GLTextureGenR = $0C62;
  GLTextureGenQ = $0C63;
  GLTexCoordS = $2000;
  GLTexCoordT = $2001;
  GLTexCoordR = $2002;
  GLTexCoordQ = $2003;
  GLTextureGenMode = $2500;
  GLEyeLinear = $2400;
  GLTextureMatrix = $1702;
  GLModelView = $1700;
  GLProjection = $1701;
  GLProjectionMatrix = $0BA7;
  GLModelViewMatrix = $0BA6;
  GLEyePlane = $2502;
  GLDepthBufferBit = $0100;
  GLColorAttachment0 = $8CE0;
  GLDepthAttachment = $8D00;
  GLMaxTextureUnits = $84E2;
  GLTextureUnit0 = $84C0;
  GLTextureUnit3 = $84C3;
  GLGenerateMipmap = $8191;

{$IFDEF FPC}
type
  TShadowTSMCacheKey = record
    Owner: TXShadowMap;
    CamProjection: TMatrix;
    CamModelView: TMatrix;
    LightPos: TVector;
    LightTarget: TVector;
    LightDepth: Single;
    MinHeight: Single;
    MaxHeight: Single;
    HeightFactor: Single;
    HeightOffset: Single;
    MinimumSpan: Single;
    ViewportWidth: Integer;
    ViewportHeight: Integer;
    PlaneWidth: Integer;
    PlaneHeight: Integer;
    CamDown: Boolean;
  end;

var
  gShadowTSMCacheValid: Boolean = False;
  gShadowTSMCacheKey: TShadowTSMCacheKey;
  gShadowTSMCacheProj: TMatrix;
  gShadowTSMCacheModelView: TMatrix;
  {$IFNDEF LINUX}
const
  cShadowMegaBattleUnitThreshold = 5000;
  cShadowMegaBattleInterval = 4;

var
  gShadowMapCacheValid: Boolean = False;
  gShadowMapCacheOwner: TXShadowMap = nil;
  gShadowMapSkipCount: Integer = 0;
  gShadowMapLastTarget: TVector;
  gShadowMapLastCamPos: TVector;
  gShadowMapLastCamDir: TVector;
  gShadowMapLastLightDir: TVector;
  gShadowMapLastW: Integer = 0;
  gShadowMapLastH: Integer = 0;
  gShadowTexUnit3InitHandle: Cardinal = 0;
  gShadowAmbientHandle: Cardinal = 0;
  gShadowAmbientValue: Single = -1.0;
  gShadowDrawBuffersFBOHandle: Cardinal = 0;
  gShadowTexMatValid: Boolean = False;
  gShadowTexMatProj: TMatrix;
  gShadowTexMatMV: TMatrix;
  gShadowTexMat: TMatrix;

procedure InvalidateShadowMapSkipCache(Owner: TXShadowMap);
begin
  if gShadowMapCacheValid and ((Owner = nil) or (gShadowMapCacheOwner = Owner)) then
  begin
    gShadowMapCacheValid := False;
    gShadowMapCacheOwner := nil;
    gShadowMapSkipCount := 0;
  end;
end;

procedure InvalidateShadowGLStateCache;
begin
  gShadowTexUnit3InitHandle := 0;
  gShadowAmbientHandle := 0;
  gShadowAmbientValue := -1.0;
  gShadowDrawBuffersFBOHandle := 0;
  gShadowTexMatValid := False;
end;

procedure BuildShadowBiasVPMatrix(const MV, Proj: TMatrix; out OutMat: TMatrix);
var
  VP: TMatrix;
  I: Integer;
begin
  VP := MatrixMultiply(MV, Proj);
  for I := 0 to 3 do
  begin
    OutMat[I, 0] := 0.5 * (VP[I, 0] + VP[I, 3]);
    OutMat[I, 1] := 0.5 * (VP[I, 1] + VP[I, 3]);
    OutMat[I, 2] := 0.5 * (VP[I, 2] + VP[I, 3]);
    OutMat[I, 3] := VP[I, 3];
  end;
end;
  {$ENDIF}

function BuildOrthoMatrix(HalfWidth, HalfHeight, Depth: Single; out M: TMatrix): Boolean;
begin
  if (Abs(HalfWidth) <= 1e-12) or (Abs(HalfHeight) <= 1e-12) or (Abs(Depth) <= 1e-12) then
  begin
    Result := False;
    Exit;
  end;
  FillChar(M, SizeOf(M), 0);
  M[0, 0] := 1.0 / HalfWidth;
  M[1, 1] := 1.0 / HalfHeight;
  M[2, 2] := -2.0 / Depth;
  M[3, 2] := -1.0;
  M[3, 3] := 1.0;
  Result := True;
end;

function BuildLookAtMatrix(const Eye, Center, Up: TVector3f; out M: TMatrix): Boolean;
var
  fx, fy, fz, flen, invLen: Single;
  sx, sy, sz, slen: Single;
  ux, uy, uz: Single;
begin
  fx := Center[0] - Eye[0];
  fy := Center[1] - Eye[1];
  fz := Center[2] - Eye[2];
  flen := Sqrt(fx * fx + fy * fy + fz * fz);
  if flen <= 1e-12 then
  begin
    Result := False;
    Exit;
  end;
  invLen := 1.0 / flen;
  fx := fx * invLen;
  fy := fy * invLen;
  fz := fz * invLen;

  sx := fy * Up[2] - fz * Up[1];
  sy := fz * Up[0] - fx * Up[2];
  sz := fx * Up[1] - fy * Up[0];
  slen := Sqrt(sx * sx + sy * sy + sz * sz);
  if slen <= 1e-12 then
  begin
    Result := False;
    Exit;
  end;
  invLen := 1.0 / slen;
  sx := sx * invLen;
  sy := sy * invLen;
  sz := sz * invLen;

  ux := sy * fz - sz * fy;
  uy := sz * fx - sx * fz;
  uz := sx * fy - sy * fx;

  M[0, 0] := sx;  M[0, 1] := ux;  M[0, 2] := -fx; M[0, 3] := 0;
  M[1, 0] := sy;  M[1, 1] := uy;  M[1, 2] := -fy; M[1, 3] := 0;
  M[2, 0] := sz;  M[2, 1] := uz;  M[2, 2] := -fz; M[2, 3] := 0;
  M[3, 0] := -(sx * Eye[0] + sy * Eye[1] + sz * Eye[2]);
  M[3, 1] := -(ux * Eye[0] + uy * Eye[1] + uz * Eye[2]);
  M[3, 2] :=  (fx * Eye[0] + fy * Eye[1] + fz * Eye[2]);
  M[3, 3] := 1;
  Result := True;
end;
{$ENDIF}

{ @routine $81B72C TXShadowMap_Create }
constructor TXShadowMap.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];
  FLightPosition := TOSWCoordinates.CreateInitialized(nil, NullHmgPoint, csPoint);
  FLightTarget := TOSWCoordinates.CreateInitialized(nil, NullHmgPoint, csPoint);
  FLightUp := TOSWCoordinates.CreateInitialized(nil, YHmgVector, csVector);
  FLightDiffuse := TOSWColor.Create(nil);
  FLightDiffuse.Initialize(clrDimGray);
  FFrustum := TXViewFrustum.Create;
  FMinShadowedHeight := 0;
  FAvShadowedHeight := 0;
  FViewportScale := 0;
  FMinimumSpan := 0.07;
  FMinimumDepthSpan := 0.07;
  FHeightOffset := 3;
  FLightShader := TXLightShader.Create(Self);
  FTerrain := nil;
  PrepareData;
end;
{ @end $81B72C }

{ @routine $81B858 TXShadowMap_Destroy }
destructor TXShadowMap.Destroy;
begin
  {$IFDEF FPC}
  if gShadowTSMCacheValid and (gShadowTSMCacheKey.Owner = Self) then
    gShadowTSMCacheValid := False;
  {$IFNDEF LINUX}
  InvalidateShadowMapSkipCache(Self);
  InvalidateShadowGLStateCache;
  {$ENDIF}
  {$ENDIF}
  DoDestroyDepthTextureHandle;
  FLightDiffuse.Free;
  FLightPosition.Free;
  FLightTarget.Free;
  FLightUp.Free;
  FFrustum.Free;
  FLightShader.Free;
  inherited Destroy;
end;
{ @end $81B858 }

{ @routine $81B8CC TXShadowMap_SetBlendingDiffuse }
procedure TXShadowMap.SetBlendingDiffuse(Value: TOSWColor);
begin
  FLightDiffuse.SetColorVector(Value.Channels);
end;
{ @end $81B8CC }

{ @routine $81B8DC TXShadowMap_GetBlendingShadow }
function TXShadowMap.GetBlendingShadow: Boolean;
begin
  if RenderingShadow then
    Result := FShadowTextureEnabled
  else
    Result := False;
end;
{ @end $81B8DC }

{ @routine $81B8F0 TXShadowMap_SetLightPosition }
procedure TXShadowMap.SetLightPosition(Value: TOSWCoordinates);
begin
  FLightPosition.Assign(Value);
end;
{ @end $81B8F0 }

{ @routine $81B8FC TXShadowMap_SetLightTarget }
procedure TXShadowMap.SetLightTarget(Value: TOSWCoordinates);
begin
  FLightTarget.Assign(Value);
end;
{ @end $81B8FC }

{ @routine $81B908 TXShadowMap_SetLightUp }
procedure TXShadowMap.SetLightUp(Value: TOSWCoordinates);
begin
  FLightUp.Assign(Value);
end;
{ @end $81B908 }

{ @routine $81B914 TXShadowMap_GetFrustumMaxWidth }
function TXShadowMap.GetFrustumMaxWidth: Integer;
begin
  Result := FFrustum.PlaneWidth;
end;
{ @end $81B914 }

{ @routine $81B924 TXShadowMap_SetFrustumMaxWidth }
procedure TXShadowMap.SetFrustumMaxWidth(Value: Integer);
begin
  FFrustum.PlaneWidth := Value;
end;
{ @end $81B924 }

{ @routine $81B930 TXShadowMap_GetFrustumMaxHeight }
function TXShadowMap.GetFrustumMaxHeight: Integer;
begin
  Result := FFrustum.PlaneHeight;
end;
{ @end $81B930 }

{ @routine $81B940 TXShadowMap_SetFrustumMaxHeight }
procedure TXShadowMap.SetFrustumMaxHeight(Value: Integer);
begin
  FFrustum.PlaneHeight := Value;
end;
{ @end $81B940 }

{ @routine $81B94C TXShadowMap_GetFrustumZOffset }
function TXShadowMap.GetFrustumZOffset: Single;
begin
  Result := FFrustum.SliceHeight;
end;
{ @end $81B94C }

{ @routine $81B964 TXShadowMap_SetFrustumZOffset }
procedure TXShadowMap.SetFrustumZOffset(Value: Single);
begin
  FFrustum.SliceHeight := Value;
end;
{ @end $81B964 }

{ @routine $81B97C TXShadowMap_DoRender }
procedure TXShadowMap.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  UseLightShader: Boolean;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  TrackPerf: Boolean;
  T0, T1: Int64;
  {$ENDIF}{$ENDIF}
  {$IFDEF FPC}{$IFNDEF LINUX}
  FastGfxMode: Integer;
  SkipShadowsFast, SkipCoverUltra: Boolean;
  {$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  TrackPerf := (RCI.States.DrawState = 0) and (RCI.DrawState <> dsPrinting);
  {$ENDIF}{$ENDIF}
  {$IFDEF FPC}{$IFNDEF LINUX}
  FastGfxMode := 0;
  SkipShadowsFast := False;
  SkipCoverUltra := False;
  if (RCI.DrawState <> dsPrinting) and (RCI.States.DrawState = 0) then
  begin
    FastGfxMode := GetPortSettings^.FastGraphicsMode;
    { Never force SkipShadowsFast here because flipping LightShader.Shadowed off
      alters scene brightness/contrast (shadow toggle belongs to the vanilla
      Shadow Maps checkbox). On Low effects mode, skip decorative grass clutter
      and let DoRenderDepthTexture use a coarser shadow update cadence instead. }
    if FastGfxMode >= 2 then
      SkipCoverUltra := True;
  end;
  {$ENDIF}{$ENDIF}
  UseLightShader := (LightShader <> nil) and LightShader.Enabled and LightShader.GetGLSLSupport;
  if ({$IFDEF FPC}{$IFNDEF LINUX}(not SkipShadowsFast) and {$ENDIF}{$ENDIF}GetShadowed and RenderSelf) and (RenderingShadow or UseLightShader) then
  begin
    if UseLightShader then
    begin
      LightShader.Environment.NewTime := FTime;
      LightShader.Environment.Shadowed := True;
      LightShader.Environment.ShadowSize := FViewportWidth;
      LightShader.Environment.ShadowColor := FLightDiffuse.Channels;
    end;
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    if TrackPerf then QueryPerformanceCounter(T0);
    {$ENDIF}{$ENDIF}
    DoRenderDepthTexture(RCI);
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    if TrackPerf then
    begin
      QueryPerformanceCounter(T1);
      gPerfShadowTicks := gPerfShadowTicks + (T1 - T0);
    end;
    {$ENDIF}{$ENDIF}
    RCI.States.ResetGLMaterialColors;
    if FHorizon <> nil then
      FHorizon.DoRender(RCI, True, True);
    DoApplyDepthTexture(RCI);
    if UseLightShader then
    begin
      LightShader.SetShaderTarget(stHF);
      RCI.States.ApplyShader(LightShader, @RCI, Self);
    end;
    if FTerrain <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then QueryPerformanceCounter(T0);
      {$ENDIF}{$ENDIF}
      FTerrain.DoRender(RCI, True, True);
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then
      begin
        QueryPerformanceCounter(T1);
        gPerfTerrainTicks := gPerfTerrainTicks + (T1 - T0);
      end;
      {$ENDIF}{$ENDIF}
    end;
    if UseLightShader then
      RCI.States.UnApplyShader(LightShader, @RCI);
    {$IFDEF XSHADOWMAP_WIN_OPT}
    if (FGroupDataViewer <> nil) or (FHighlightRender <> nil) then
    begin
      glActiveTextureARB(GLTextureUnit3);
      glDisable(GLTexture2DTarget);
      glActiveTextureARB(GLTextureUnit0);
      if FGroupDataViewer <> nil then
        FGroupDataViewer.DoRender(RCI, True, False);
      if FHighlightRender <> nil then
        FHighlightRender.DoRender(RCI, True, False);
      glActiveTextureARB(GLTextureUnit3);
      glEnable(GLTexture2DTarget);
      glActiveTextureARB(GLTextureUnit0);
    end;
    {$ELSE}
    glActiveTextureARB(GLTextureUnit3);
    glDisable(GLTexture2DTarget);
    glActiveTextureARB(GLTextureUnit0);
    if FGroupDataViewer <> nil then
      FGroupDataViewer.DoRender(RCI, True, False);
    if FHighlightRender <> nil then
      FHighlightRender.DoRender(RCI, True, False);
    glActiveTextureARB(GLTextureUnit3);
    glEnable(GLTexture2DTarget);
    glActiveTextureARB(GLTextureUnit0);
    {$ENDIF}
    if UseLightShader then
    begin
      LightShader.SetShaderTarget(stDef);
      RCI.States.ApplyShader(LightShader, @RCI, Self);
    end;
    if FSpacePartition <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then QueryPerformanceCounter(T0);
      {$ENDIF}{$ENDIF}
      FSpacePartition.DoRender(RCI, True, True);
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then
      begin
        QueryPerformanceCounter(T1);
        gPerfMainTicks := gPerfMainTicks + (T1 - T0);
      end;
      {$ENDIF}{$ENDIF}
    end;
    if UseLightShader then
      RCI.States.UnApplyShader(LightShader, @RCI);
    if {$IFDEF FPC}{$IFNDEF LINUX}(not SkipCoverUltra) and {$ENDIF}{$ENDIF}(FTerrain <> nil) and (TXTerrain(FTerrain).FHeightField <> nil) and
       TXTerrain(FTerrain).FHeightField.GetCoverNeeded then
    begin
      if UseLightShader then
      begin
        if TXTerrain(FTerrain).FHeightField.FCoverPPLEnabled then
          LightShader.SetShaderTarget(stGrass)
        else LightShader.SetShaderTarget(stNon);
        RCI.States.ApplyShader(LightShader, @RCI, Self);
      end;
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then QueryPerformanceCounter(T0);
      {$ENDIF}{$ENDIF}
      TXTerrain(FTerrain).DoRenderCover(RCI);
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then
      begin
        QueryPerformanceCounter(T1);
        gPerfTerrainTicks := gPerfTerrainTicks + (T1 - T0);
      end;
      {$ENDIF}{$ENDIF}
      if UseLightShader then
        RCI.States.UnApplyShader(LightShader, @RCI);
    end;
    DoUnApplyDepthTexture(RCI);
  end
  else
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    gShadowCamProjValid := False;
    {$ENDIF}{$ENDIF}
    {$IFDEF FPC}{$IFNDEF LINUX}
    InvalidateShadowMapSkipCache(Self);
    {$ENDIF}{$ENDIF}
    if UseLightShader then
    begin
      LightShader.Environment.NewTime := FTime;
      LightShader.Environment.Shadowed := False;
      LightShader.Environment.ShadowSize := FViewportWidth;
      LightShader.Environment.ShadowColor := FLightDiffuse.Channels;
    end;
    RCI.States.ResetGLMaterialColors;
    if FHorizon <> nil then
      FHorizon.DoRender(RCI, True, True);
    if UseLightShader then
    begin
      LightShader.SetShaderTarget(stHF);
      RCI.States.ApplyShader(LightShader, @RCI, Self);
    end;
    if FTerrain <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then QueryPerformanceCounter(T0);
      {$ENDIF}{$ENDIF}
      FTerrain.DoRender(RCI, True, True);
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then
      begin
        QueryPerformanceCounter(T1);
        gPerfTerrainTicks := gPerfTerrainTicks + (T1 - T0);
      end;
      {$ENDIF}{$ENDIF}
    end;
    if UseLightShader then
      RCI.States.UnApplyShader(LightShader, @RCI);
    if FGroupDataViewer <> nil then
      FGroupDataViewer.DoRender(RCI, True, False);
    if FHighlightRender <> nil then
      FHighlightRender.DoRender(RCI, True, False);
    if UseLightShader then
    begin
      LightShader.SetShaderTarget(stDef);
      RCI.States.ApplyShader(LightShader, @RCI, Self);
    end;
    if FSpacePartition <> nil then
    begin
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then QueryPerformanceCounter(T0);
      {$ENDIF}{$ENDIF}
      FSpacePartition.DoRender(RCI, True, True);
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then
      begin
        QueryPerformanceCounter(T1);
        gPerfMainTicks := gPerfMainTicks + (T1 - T0);
      end;
      {$ENDIF}{$ENDIF}
    end;
    if UseLightShader then
      RCI.States.UnApplyShader(LightShader, @RCI);
    if {$IFDEF FPC}{$IFNDEF LINUX}(not SkipCoverUltra) and {$ENDIF}{$ENDIF}(FTerrain <> nil) and (TXTerrain(FTerrain).FHeightField <> nil) and
       TXTerrain(FTerrain).FHeightField.GetCoverNeeded then
    begin
      if UseLightShader then
      begin
        if TXTerrain(FTerrain).FHeightField.FCoverPPLEnabled then
          LightShader.SetShaderTarget(stGrass)
        else LightShader.SetShaderTarget(stNon);
        RCI.States.ApplyShader(LightShader, @RCI, Self);
      end;
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then QueryPerformanceCounter(T0);
      {$ENDIF}{$ENDIF}
      TXTerrain(FTerrain).DoRenderCover(RCI);
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      if TrackPerf then
      begin
        QueryPerformanceCounter(T1);
        gPerfTerrainTicks := gPerfTerrainTicks + (T1 - T0);
      end;
      {$ENDIF}{$ENDIF}
      if UseLightShader then
        RCI.States.UnApplyShader(LightShader, @RCI);
    end;
  end;
end;
{ @end $81B97C }

{ @routine $81BE60 TXShadowMap_RenderChildren }
procedure TXShadowMap.RenderChildren(FirstChild, LastChild: Integer; var RCI: TRenderContextInfo);
begin
end;
{ @end $81BE60 }

{ @routine $81BE68 TXShadowMap_DoProgress }
procedure TXShadowMap.DoProgress(const Times: TProgressTimes);
begin
  FTime := Times.NewTime;
  inherited DoProgress(Times);
end;
{ @end $81BE68 }

{ @routine $81BE78 TXShadowMap_LoadExtensions }
procedure TXShadowMap.LoadExtensions;
begin
  FSupported := True;
  FDepthTextureSupported := GL_ARB_depth_texture;
  FShadowCompareSupported := GL_ARB_shadow;
  RenderingShadow := GL_ARB_shadow_ambient;
  FMultitextureSupported := GL_ARB_multitexture;
  FFramebufferSupported := GL_EXT_framebuffer_object;
  if not FMultitextureSupported then
    FSupported := False;
  if not Assigned(glActiveTextureARB) then
    FSupported := False;
  if not FDepthTextureSupported then
    FSupported := False;
  if not FShadowCompareSupported then
    FSupported := False;
  FTextureUnitCount := 0;
  if FSupported then
  begin
    glGetIntegerv(GLMaxTextureUnits, @FTextureUnitCount);
    if FTextureUnitCount < 2 then
      FSupported := False;
  end;
  if FSupported and FFramebufferSupported and (GLVendor = dglATI) then
    FUseColorAttachment := True;
end;
{ @end $81BE78 }

{ @routine $81BF4C TXShadowMap_PrepareData }
procedure TXShadowMap.PrepareData;
begin
  FEnabled := False;
  FViewportWidth := 1024;
  FViewportHeight := 1024;
  FSupported := False;
  FShadowTextureEnabled := False;
  RenderingShadow := False;
  FDepthTextureSupported := False;
  FShadowCompareSupported := False;
  FMultitextureSupported := False;
  FFramebufferSupported := False;
  FDepthTexture := nil;
  FFramebuffer := nil;
  FPolygonOffsetScale := 10;
  FPolygonOffsetBias := 2;
  FLightDepth := 100;
  SetFrustumMaxWidth(10);
  SetFrustumMaxHeight(10);
  SetFrustumZOffset(0);
  FTexturesDirty := True;
  FHeightFactor := 1;
  FTime := 0;
  FColorTexture := nil;
  FUseColorAttachment := False;
end;
{ @end $81BF4C }

{ @routine $81C014 TXShadowMap_GetShadowed }
function TXShadowMap.GetShadowed: Boolean;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  if not FEnabled then
  begin
    Result := False;
    Exit;
  end;
  {$ENDIF}{$ENDIF}
  if GetHardwareLoaded then
    Result := FEnabled
  else
    Result := False;
end;
{ @end $81C014 }

{ @routine $81C030 TXShadowMap_GetHardwareLoaded }
function TXShadowMap.GetHardwareLoaded: Boolean;
begin
  if not FSupported then
    LoadExtensions;
  Result := FSupported;
end;
{ @end $81C030 }

{ @routine $81C04C TXShadowMap_DoAllocateDepthTextureHandle }
procedure TXShadowMap.DoAllocateDepthTextureHandle;
var
  BorderColor: TVector;
begin
  if FSupported then
  begin
    if FDepthTexture = nil then
      FDepthTexture := TOSWTextureHandle.Create;
    glActiveTextureARB(GLTextureUnit3);
    if FDepthTexture.Handle <> 0 then
      FDepthTexture.DestroyHandle;
    FDepthTexture.AllocateHandle;
    glBindTexture(GLTexture2DTarget, FDepthTexture.Handle);
    glTexImage2D(GLTexture2DTarget, 0, GLDepthFormat, FViewportWidth, FViewportHeight,
      0, GLDepthFormat, GLUnsignedByteType, nil);
    glTexParameteri(GLTexture2DTarget, GLTextureMagFilter, GLLinearFilter);
    glTexParameteri(GLTexture2DTarget, GLTextureMinFilter, GLLinearFilter);
    glTexParameteri(GLTexture2DTarget, GLTextureWrapS, GLClampToBorder);
    glTexParameteri(GLTexture2DTarget, GLTextureWrapT, GLClampToBorder);
    SetVector(BorderColor, 1, 1, 1, 0);
    glTexParameterfv(GLTexture2DTarget, GLTextureBorderColor, @BorderColor);
    glTexEnvi(GLTextureEnv, GLTextureEnvMode, GLModulate);
    glTexParameteri(GLTexture2DTarget, GLDepthTextureMode, GLLuminance);
    glTexParameteri(GLTexture2DTarget, GLTextureCompareMode, GLCompareRToTexture);
    glTexParameteri(GLTexture2DTarget, GLTextureCompareFunc, GLLEqual);
    if RenderingShadow then
      glTexParameterf(GLTexture2DTarget, GLShadowAmbient,
        (FLightDiffuse.Channels[0] + FLightDiffuse.Channels[1] + FLightDiffuse.Channels[2]) / 3);
    glEnable(GLTextureGenS);
    glEnable(GLTextureGenT);
    glEnable(GLTextureGenR);
    glEnable(GLTextureGenQ);
    glTexGeni(GLTexCoordS, GLTextureGenMode, GLEyeLinear);
    glTexGeni(GLTexCoordT, GLTextureGenMode, GLEyeLinear);
    glTexGeni(GLTexCoordR, GLTextureGenMode, GLEyeLinear);
    glTexGeni(GLTexCoordQ, GLTextureGenMode, GLEyeLinear);
    glMatrixMode(GLTextureMatrix);
    glLoadIdentity;
    glMatrixMode(GLModelView);
    glDisable(GLTexture2DTarget);
    glDisable(GLTextureGenS);
    glDisable(GLTextureGenT);
    glDisable(GLTextureGenR);
    glDisable(GLTextureGenQ);
    if FUseColorAttachment then
    begin
      if FColorTexture = nil then
        FColorTexture := TOSWTextureHandle.Create;
      if FColorTexture.Handle <> 0 then
        FColorTexture.DestroyHandle;
      FColorTexture.AllocateHandle;
      glBindTexture(GLTexture2DTarget, FColorTexture.Handle);
      glTexParameteri(GLTexture2DTarget, GLTextureMagFilter, GLLinearFilter);
      glTexParameteri(GLTexture2DTarget, GLTextureMinFilter, GLLinearFilter);
      glTexParameteri(GLTexture2DTarget, GLTextureWrapS, GLClampToBorder);
      glTexParameteri(GLTexture2DTarget, GLTextureWrapT, GLClampToBorder);
      glTexParameteri(GLTexture2DTarget, GLGenerateMipmap, 0);
      glTexImage2D(GLTexture2DTarget, 0, GLRGBFormat, FViewportWidth, FViewportHeight,
        0, GLRGBFormat, GLUnsignedByteType, nil);
    end;
    glBindTexture(GLTexture2DTarget, 0);
    glActiveTextureARB(GLTextureUnit0);
    {$IFDEF FPC}{$IFNDEF LINUX}
    gShadowTexUnit3InitHandle := FDepthTexture.Handle;
    if RenderingShadow then
    begin
      gShadowAmbientHandle := FDepthTexture.Handle;
      gShadowAmbientValue :=
        (FLightDiffuse.Channels[0] + FLightDiffuse.Channels[1] + FLightDiffuse.Channels[2]) / 3;
    end
    else
    begin
      gShadowAmbientHandle := 0;
      gShadowAmbientValue := -1.0;
    end;
    gShadowDrawBuffersFBOHandle := 0;
    {$ENDIF}{$ENDIF}
    FTexturesDirty := False;
  end;
end;
{ @end $81C04C }

{ @routine $81C3AC TXShadowMap_DoDestroyDepthTextureHandle }
procedure TXShadowMap.DoDestroyDepthTextureHandle;
begin
  {$IFDEF FPC}
  if gShadowTSMCacheValid and (gShadowTSMCacheKey.Owner = Self) then
    gShadowTSMCacheValid := False;
  {$IFNDEF LINUX}
  InvalidateShadowMapSkipCache(Self);
  InvalidateShadowGLStateCache;
  {$ENDIF}
  {$ENDIF}
  if FDepthTexture <> nil then
  begin
    if FDepthTexture.Handle <> 0 then
      FDepthTexture.DestroyHandle;
    FDepthTexture.Destroy;
    FDepthTexture := nil;
  end;
  if FColorTexture <> nil then
  begin
    if FColorTexture.Handle <> 0 then
      FColorTexture.DestroyHandle;
    FColorTexture.Destroy;
    FColorTexture := nil;
  end;
  if FFramebuffer <> nil then
  begin
    if FFramebuffer.Handle <> 0 then
      FFramebuffer.DestroyHandle;
    FFramebuffer.Destroy;
    FFramebuffer := nil;
  end;
  FTexturesDirty := True;
end;
{ @end $81C3AC }

{ @routine $81C438 TXShadowMap_SetDepthTextureWidth }
procedure TXShadowMap.SetDepthTextureWidth(Value: Integer);
begin
  if (Value <> FViewportWidth) and (Value > 0) and ((Value and (Value - 1)) = 0) then
  begin
    FViewportWidth := Value;
    FTexturesDirty := True;
  end;
end;
{ @end $81C438 }

{ @routine $81C4A8 TXShadowMap_SetDepthTextureHeight }
procedure TXShadowMap.SetDepthTextureHeight(Value: Integer);
begin
  if (Value <> FViewportHeight) and (Value > 0) and ((Value and (Value - 1)) = 0) then
  begin
    FViewportHeight := Value;
    FTexturesDirty := True;
  end;
end;
{ @end $81C4A8 }

{ @routine $81C518 TXShadowMap_SetDepthTextureSize }
procedure TXShadowMap.SetDepthTextureSize(Width, Height: Integer);
begin
  if ((Width <> FViewportWidth) or (Height <> FViewportHeight)) and
     (Width > 0) and ((Width and (Width - 1)) = 0) and
     (Height > 0) and ((Height and (Height - 1)) = 0) then
  begin
    FViewportWidth := Width;
    FViewportHeight := Height;
    FTexturesDirty := True;
  end;
end;
{ @end $81C518 }

{ @routine $81C5D8 TXShadowMap_GetTextureSize }
function TXShadowMap.GetTextureSize(Value: Integer): Integer;
begin
  Result := 1;
  if Value <= 1 then Exit;
  while Result <= (Value shr 1) do
    Result := Result shl 1;
end;
{ @end $81C5D8 }

{ @routine $81C638 TXShadowMap_QuadrangleTransform }
function TXShadowMap.QuadrangleTransform(const Quad: TQuad; const Matrix: TMatrix): TQuad;
var
  I: Integer;
  Points: array[0..3] of TVector;
begin
  for I := 0 to 3 do
  begin
    SetVector(Points[I], Quad[I], 0);
    Points[I][3] := 1;
    Points[I] := VectorTransform(Points[I], Matrix);
    if Abs(Points[I][3]) > 1e-12 then
      ScaleVector(Points[I], 1 / Points[I][3]);
    SetVector(Result[I], Points[I]);
  end;
end;
{ @end $81C638 }

{ @routine $81C6C0 TXShadowMap_TrapezoidTransformationXY }
procedure TXShadowMap.TrapezoidTransformationXY(const CornerA, CornerB, CornerC, CornerD: TVector; var Projection: TMatrix);
var
  I: Integer;
  EdgeLen: Single;
  V, W, Intersection, A, B, C, D: TVector;
  Scale, Project, Recenter, Stretch, Translate, Rotate, Center, Shear: TMatrix;
begin
  V := VectorCombine(CornerC, CornerD, 0.5, 0.5);
  SetVector(Translate[0], 1, 0, 0, 0);
  SetVector(Translate[1], 0, 1, 0, 0);
  SetVector(Translate[2], 0, 0, 1, 0);
  SetVector(Translate[3], -V[0], -V[1], 0, 1);
  A := VectorTransform(CornerA, Translate);
  B := VectorTransform(CornerB, Translate);
  C := VectorTransform(CornerC, Translate);
  D := VectorTransform(CornerD, Translate);
  V := VectorSubtract(C, D);
  EdgeLen := VectorLength(V);
  if EdgeLen <= 1e-12 then Exit;
  ScaleVector(V, 1 / EdgeLen);
  SetVector(Rotate[0], V[0], V[1], 0, 0);
  SetVector(Rotate[1], V[1], -V[0], 0, 0);
  SetVector(Rotate[2], 0, 0, 1, 0);
  SetVector(Rotate[3], 0, 0, 0, 1);
  A := VectorTransform(A, Rotate);
  B := VectorTransform(B, Rotate);
  C := VectorTransform(C, Rotate);
  D := VectorTransform(D, Rotate);
  if InfiniteLineIntersection(A[0], A[1], D[0], D[1], B[0], B[1], C[0], C[1], Intersection[0], Intersection[1]) then
  begin
    Intersection[2] := 0;
    Intersection[3] := 1;
    V := Intersection;
    SetVector(Center[0], 1, 0, 0, 0);
    SetVector(Center[1], 0, 1, 0, 0);
    SetVector(Center[2], 0, 0, 1, 0);
    SetVector(Center[3], -V[0], -V[1], 0, 1);
    A := VectorTransform(A, Center);
    B := VectorTransform(B, Center);
    C := VectorTransform(C, Center);
    D := VectorTransform(D, Center);
    Intersection := VectorAdd(C, D);
    V := VectorScale(Intersection, 0.5);
    if Abs(V[1]) <= 1e-12 then Exit;
    SetVector(Shear[0], 1, 0, 0, 0);
    SetVector(Shear[1], -V[0] / V[1], 1, 0, 0);
    SetVector(Shear[2], 0, 0, 1, 0);
    SetVector(Shear[3], 0, 0, 0, 1);
    A := VectorTransform(A, Shear);
    B := VectorTransform(B, Shear);
    C := VectorTransform(C, Shear);
    D := VectorTransform(D, Shear);
    V := C;
    if (Abs(V[0]) <= 1e-12) or (Abs(V[1]) <= 1e-12) then Exit;
    SetVector(Scale[0], 1 / V[0], 0, 0, 0);
    SetVector(Scale[1], 0, 1 / V[1], 0, 0);
    SetVector(Scale[2], 0, 0, 1, 0);
    SetVector(Scale[3], 0, 0, 0, 1);
    A := VectorTransform(A, Scale);
    B := VectorTransform(B, Scale);
    C := VectorTransform(C, Scale);
    D := VectorTransform(D, Scale);
    SetVector(Project[0], 1, 0, 0, 0);
    SetVector(Project[1], 0, 1, 0, 1);
    SetVector(Project[2], 0, 0, 1, 0);
    SetVector(Project[3], 0, 1, 0, 0);
    A := VectorTransform(A, Project);
    B := VectorTransform(B, Project);
    C := VectorTransform(C, Project);
    D := VectorTransform(D, Project);
    W := C;
    V := A;
    if (Abs(V[3]) <= 1e-12) or (Abs(W[3]) <= 1e-12) then Exit;
    SetVector(Recenter[0], 1, 0, 0, 0);
    SetVector(Recenter[1], 0, 1, 0, 0);
    SetVector(Recenter[2], 0, 0, 1, 0);
    SetVector(Recenter[3], 0, -(V[1] / V[3] + W[1] / W[3]) / 2, 0, 1);
    A := VectorTransform(A, Recenter);
    B := VectorTransform(B, Recenter);
    C := VectorTransform(C, Recenter);
    D := VectorTransform(D, Recenter);
    if (Abs(A[3]) <= 1e-12) or (Abs(B[3]) <= 1e-12) or
       (Abs(C[3]) <= 1e-12) or (Abs(D[3]) <= 1e-12) then Exit;
    for I := 0 to 3 do A[I] := A[I] / A[3];
    for I := 0 to 3 do B[I] := B[I] / B[3];
    for I := 0 to 3 do C[I] := C[I] / C[3];
    for I := 0 to 3 do D[I] := D[I] / D[3];
    V := A;
    if Abs(V[1]) <= 1e-12 then Exit;
    SetVector(Stretch[0], 1, 0, 0, 0);
    SetVector(Stretch[1], 0, -V[3] / V[1], 0, 0);
    SetVector(Stretch[2], 0, 0, 1, 0);
    SetVector(Stretch[3], 0, 0, 0, 1);
    A := VectorTransform(A, Stretch);
    B := VectorTransform(B, Stretch);
    C := VectorTransform(C, Stretch);
    D := VectorTransform(D, Stretch);
    Projection := MatrixMultiply(Translate, Rotate);
    Projection := MatrixMultiply(Projection, Center);
    Projection := MatrixMultiply(Projection, Shear);
    Projection := MatrixMultiply(Projection, Scale);
    Projection := MatrixMultiply(Projection, Project);
    Projection := MatrixMultiply(Projection, Recenter);
    Projection := MatrixMultiply(Projection, Stretch);
  end
  else
  begin
    V[0] := (A[0] + B[0]) / 2;
    V[1] := (B[1] + C[1]) / 2;
    SetVector(Center[0], 1, 0, 0, 0);
    SetVector(Center[1], 0, 1, 0, 0);
    SetVector(Center[2], 0, 0, 1, 0);
    SetVector(Center[3], -V[0], -V[1], 0, 1);
    A := VectorTransform(A, Center);
    B := VectorTransform(B, Center);
    C := VectorTransform(C, Center);
    D := VectorTransform(D, Center);
    if (Abs(A[0]) <= 1e-12) or (Abs(A[1]) <= 1e-12) then Exit;
    V[0] := 1 / Abs(A[0]);
    V[1] := 1 / Abs(A[1]);
    SetVector(Shear[0], V[0], 0, 0, 0);
    SetVector(Shear[1], 0, V[1], 0, 0);
    SetVector(Shear[2], 0, 0, 1, 0);
    SetVector(Shear[3], 0, 0, 0, 1);
    A := VectorTransform(A, Shear);
    B := VectorTransform(B, Shear);
    C := VectorTransform(C, Shear);
    D := VectorTransform(D, Shear);
    Projection := MatrixMultiply(Translate, Rotate);
    Projection := MatrixMultiply(Projection, Center);
    Projection := MatrixMultiply(Projection, Shear);
  end;
end;
{ @end $81C6C0 }

procedure TXShadowMap.TrapezoidTransformationXZ(const CornerA, CornerB, CornerC, CornerD: TVector; var Projection: TMatrix);
var
  I: Integer;
  EdgeLen: Single;
  V, W, Intersection, A, B, C, D: TVector;
  Scale, Project, Recenter, Stretch, Translate, Rotate, Center, Shear: TMatrix;
begin
  V := VectorCombine(CornerC, CornerD, 0.5, 0.5);
  SetVector(Translate[0], 1, 0, 0, 0);
  SetVector(Translate[1], 0, 1, 0, 0);
  SetVector(Translate[2], 0, 0, 1, 0);
  SetVector(Translate[3], -V[0], 0, -V[2], 1);
  A := VectorTransform(CornerA, Translate);
  B := VectorTransform(CornerB, Translate);
  C := VectorTransform(CornerC, Translate);
  D := VectorTransform(CornerD, Translate);
  V := VectorSubtract(C, D);
  EdgeLen := VectorLength(V);
  if EdgeLen <= 1e-12 then Exit;
  ScaleVector(V, 1 / EdgeLen);
  SetVector(Rotate[0], V[0], 0, V[2], 0);
  SetVector(Rotate[1], 0, 1, 0, 0);
  SetVector(Rotate[2], V[2], 0, -V[0], 0);
  SetVector(Rotate[3], 0, 0, 0, 1);
  A := VectorTransform(A, Rotate);
  B := VectorTransform(B, Rotate);
  C := VectorTransform(C, Rotate);
  D := VectorTransform(D, Rotate);
  if not InfiniteLineIntersection(A[0], A[2], D[0], D[2], B[0], B[2], C[0], C[2], Intersection[0], Intersection[2]) then Exit;
  Intersection[1] := 0;
  Intersection[3] := 1;
  V := Intersection;
  SetVector(Center[0], 1, 0, 0, 0);
  SetVector(Center[1], 0, 1, 0, 0);
  SetVector(Center[2], 0, 0, 1, 0);
  SetVector(Center[3], -V[0], 0, -V[2], 1);
  A := VectorTransform(A, Center);
  B := VectorTransform(B, Center);
  C := VectorTransform(C, Center);
  D := VectorTransform(D, Center);
  Intersection := VectorAdd(C, D);
  V := VectorScale(Intersection, 0.5);
  if Abs(V[2]) <= 1e-12 then Exit;
  SetVector(Shear[0], 1, 0, 0, 0);
  SetVector(Shear[1], -V[0] / V[2], 1, 0, 0);
  SetVector(Shear[2], 0, 0, 1, 0);
  SetVector(Shear[3], 0, 0, 0, 1);
  A := VectorTransform(A, Shear);
  B := VectorTransform(B, Shear);
  C := VectorTransform(C, Shear);
  D := VectorTransform(D, Shear);
  V := C;
  if (Abs(V[0]) <= 1e-12) or (Abs(V[2]) <= 1e-12) then Exit;
  SetVector(Scale[0], 1 / V[0], 0, 0, 0);
  SetVector(Scale[1], 0, 1, 0, 0);
  SetVector(Scale[2], 0, 0, 1 / V[2], 0);
  SetVector(Scale[3], 0, 0, 0, 1);
  A := VectorTransform(A, Scale);
  B := VectorTransform(B, Scale);
  C := VectorTransform(C, Scale);
  D := VectorTransform(D, Scale);
  SetVector(Project[0], 1, 0, 0, 0);
  SetVector(Project[1], 0, 1, 0, 0);
  SetVector(Project[2], 0, 0, 1, 1);
  SetVector(Project[3], 0, 0, 1, 0);
  A := VectorTransform(A, Project);
  B := VectorTransform(B, Project);
  C := VectorTransform(C, Project);
  D := VectorTransform(D, Project);
  W := C;
  V := A;
  if (Abs(V[3]) <= 1e-12) or (Abs(W[3]) <= 1e-12) then Exit;
  SetVector(Recenter[0], 1, 0, 0, 0);
  SetVector(Recenter[1], 0, 1, 0, 0);
  SetVector(Recenter[2], 0, 0, 1, 0);
  SetVector(Recenter[3], 0, 0, -(V[2] / V[3] + W[2] / W[3]) / 2, 1);
  A := VectorTransform(A, Recenter);
  B := VectorTransform(B, Recenter);
  C := VectorTransform(C, Recenter);
  D := VectorTransform(D, Recenter);
  if (Abs(A[3]) <= 1e-12) or (Abs(B[3]) <= 1e-12) or
     (Abs(C[3]) <= 1e-12) or (Abs(D[3]) <= 1e-12) then Exit;
  for I := 0 to 3 do A[I] := A[I] / A[3];
  for I := 0 to 3 do B[I] := B[I] / B[3];
  for I := 0 to 3 do C[I] := C[I] / C[3];
  for I := 0 to 3 do D[I] := D[I] / D[3];
  V := A;
  if Abs(V[2]) <= 1e-12 then Exit;
  SetVector(Stretch[0], 1, 0, 0, 0);
  SetVector(Stretch[1], 0, 1, 0, 0);
  SetVector(Stretch[2], 0, 0, -V[3] / V[2], 0);
  SetVector(Stretch[3], 0, 0, 0, 1);
  A := VectorTransform(A, Stretch);
  B := VectorTransform(B, Stretch);
  C := VectorTransform(C, Stretch);
  D := VectorTransform(D, Stretch);
  Projection := MatrixMultiply(Translate, Rotate);
  Projection := MatrixMultiply(Projection, Center);
  Projection := MatrixMultiply(Projection, Shear);
  Projection := MatrixMultiply(Projection, Scale);
  Projection := MatrixMultiply(Projection, Project);
  Projection := MatrixMultiply(Projection, Recenter);
  Projection := MatrixMultiply(Projection, Stretch);
end;

procedure TXShadowMap.DoApplyTSMMatrices(var RCI: TRenderContextInfo);
var
  LightDirection, Eye, Center, Up: TVector3f;
  HalfWidth, HalfHeight, Alignment, Scale, Altitude: Single;
  Hull, ShadowPlane: TXQuadrangle;
  Corners: array[0..3] of TVector;
  Warp: TMatrix;
  I: Integer;
begin
  Altitude := Scene.CurrentCamera.GetAbsolutePosition[1];
  Warp := IdentityHmgMatrix;
  Warp[0][0] := Altitude;
  FFrustum.CalculateFrustum(FProjection, FModelView);
  FFrustum.BuildViewShadowedQuadrangle(Hull, 0, 0, RCI.Frustum);
  ShadowPlane := Hull;
  for I := 0 to 3 do ShadowPlane[I][1] := FAvShadowedHeight;
  Scale := 1;
  ShadowPlane[0] := VectorAdd(ShadowPlane[3], VectorScale(VectorSubtract(ShadowPlane[0], ShadowPlane[3]), Scale));
  ShadowPlane[1] := VectorAdd(ShadowPlane[2], VectorScale(VectorSubtract(ShadowPlane[1], ShadowPlane[2]), Scale));
  glViewport(0, 0, FViewportWidth, FViewportHeight);
  glMatrixMode(GLProjection);
  glPushMatrix();
  glLoadIdentity();
  glMatrixMode(GLModelView);
  glPushMatrix();
  glLoadIdentity();
  SetVector(LightDirection, VectorSubtract(FLightPosition.AsVector, FLightTarget.AsVector));
  BoundingRectBox(LightDirection, ShadowPlane, FLightDepth, Eye, Center, Up, HalfWidth, HalfHeight);
  glMatrixMode(GLProjection);
  glLoadIdentity();
  glOrtho(-HalfWidth, HalfWidth, -HalfHeight, HalfHeight, 0, FLightDepth);
  glMatrixMode(GLModelView);
  glLoadIdentity();
  gluLookAt(Eye[0], Eye[1], Eye[2], Center[0], Center[1], Center[2], Up[0], Up[1], Up[2]);
  glGetFloatv(GLModelViewMatrix, @FModelView);
  glGetFloatv(GLProjectionMatrix, @FProjection);
  glGetFloatv(GLModelViewMatrix, @FModelView);
  Hull := QuadrangleTransform(ShadowPlane, FModelView);
  Hull := QuadrangleTransform(Hull, FProjection);
  for I := 0 to 3 do
  begin
    SetVector(Corners[I], Hull[I], 0);
    Corners[I][3] := 1;
  end;
  Alignment := VectorAngleCosine(VectorSubtract(Hull[0], Hull[1]), VectorSubtract(Hull[2], Hull[3]));
  if (Abs(Alignment) > 0.999) and
     (VectorLength(VectorSubtract(Hull[0], Hull[1])) > VectorLength(VectorSubtract(Hull[2], Hull[3]))) then
    TrapezoidTransformationXY(Corners[0], Corners[1], Corners[2], Corners[3], Warp);
  glMatrixMode(GLProjection);
  glLoadIdentity();
  glMultMatrixf(@Warp);
  glOrtho(-HalfWidth, HalfWidth, -HalfHeight, HalfHeight, 0, FLightDepth);
  glGetFloatv(GLProjectionMatrix, @FProjection);
  glMatrixMode(GLModelView);
end;


{ @routine $81D2FC TXShadowMap_MakeBounds }
procedure TXShadowMap.MakeBounds(const Quad: TQuad; var HalfWidth, HalfHeight: Single);
var
  I: Integer;
  MinX, MinZ, MaxX, MaxZ, XScale, ZScale: Single;
begin
  MaxX := -3.4e38;
  MinX := 3.4e38;
  MaxZ := -3.4e38;
  MinZ := 3.4e38;
  for I := 0 to 3 do
  begin
    MaxX := MaxFloat(MaxX, Quad[I][0]);
    MaxZ := MaxFloat(MaxZ, Quad[I][2]);
    MinX := MinFloat(MinX, Quad[I][0]);
    MinZ := MinFloat(MinZ, Quad[I][2]);
  end;
  XScale := 0;
  ZScale := 0;
  MaxX := OSWGeometry.MaxFloat(Abs(MaxX), Abs(MinX));
  MaxZ := OSWGeometry.MaxFloat(Abs(MaxZ), Abs(MinZ));
  XScale := MaxX;
  ZScale := MaxZ;
  if ZScale > XMath.Epsilon then HalfHeight := HalfHeight * ZScale;
  if XScale > XMath.Epsilon then HalfWidth := HalfWidth * XScale;
end;
{ @end $81D2FC }

{$IFDEF FPC}
{ Scale/translate (row-vector) matrix mapping the light-clip XY bounds of the
  visible ground/object quads onto the whole shadow map. }
function FitShadowFocusWarp(const ViewProj: TMatrix; const Ground, Height, Upper, Near: TQuad;
  UseUpper, UseNear: Boolean; out Warp: TMatrix): Boolean;
var
  MinX, MinY, MaxX, MaxY, SX, SY, PadX, PadY: Single;
  Count: Integer;

  procedure AddQuad(const Q: TQuad);
  var
    I: Integer;
    P: TVector;
  begin
    for I := 0 to 3 do
      if VectorLength(Q[I]) > XMath.Epsilon then
      begin
        P := VectorTransform(VectorMake(Q[I][0], Q[I][1], Q[I][2], 1), ViewProj);
        if Abs(P[3]) < 1e-12 then Continue;
        P[0] := P[0] / P[3];
        P[1] := P[1] / P[3];
        if P[0] < MinX then MinX := P[0];
        if P[0] > MaxX then MaxX := P[0];
        if P[1] < MinY then MinY := P[1];
        if P[1] > MaxY then MaxY := P[1];
        Inc(Count);
      end;
  end;

begin
  Result := False;
  Warp := IdentityHmgMatrix;
  MinX := 3.4e38; MinY := 3.4e38; MaxX := -3.4e38; MaxY := -3.4e38;
  Count := 0;
  AddQuad(Ground);
  AddQuad(Height);
  if UseUpper then AddQuad(Upper);
  if UseNear then AddQuad(Near);
  if Count < 3 then Exit;
  PadX := (MaxX - MinX) * 0.02;
  PadY := (MaxY - MinY) * 0.02;
  MinX := MinX - PadX; MaxX := MaxX + PadX;
  MinY := MinY - PadY; MaxY := MaxY + PadY;
  if (MaxX - MinX < 1e-6) or (MaxY - MinY < 1e-6) then Exit;
  SX := 2 / (MaxX - MinX);
  SY := 2 / (MaxY - MinY);
  Warp[0][0] := SX;
  Warp[1][1] := SY;
  Warp[3][0] := -(MaxX + MinX) * 0.5 * SX;
  Warp[3][1] := -(MaxY + MinY) * 0.5 * SY;
  Result := True;
end;

function QuadEdgesValid(const Q: TQuad): Boolean;
begin
  { "not (x > eps)" also rejects NaN }
  Result := (VectorLength(VectorSubtract(Q[0], Q[1])) > XMath.Epsilon) and
            (VectorLength(VectorSubtract(Q[2], Q[3])) > XMath.Epsilon);
end;

{ The ground slice ends where the view ray hits the ground at the top of the
  screen, but a building standing just past that line still shows its roof and
  walls there. At a close zoom the slice is only ~20 units deep, so such a
  building sat outside the shadow map: its walls lost their shading and its
  shadow was missing. Push the far edge back by a margin for tall objects
  (capped to half the slice depth so far zooms barely change). }
procedure ExtendGroundFarEdge(var G: TQuad; const CamDir: TVector);
var
  F: TVector3f;
  S: array[0..3] of Single;
  Order: array[0..3] of Integer;
  I, J, T: Integer;
  Depth, Margin: Single;
begin
  for I := 0 to 3 do
    if not (VectorLength(G[I]) > XMath.Epsilon) then Exit;
  F[0] := CamDir[0];
  F[1] := 0;
  F[2] := CamDir[2];
  if not (VectorLength(F) > 1e-4) then Exit;
  NormalizeVector(F);
  for I := 0 to 3 do
  begin
    S[I] := VectorDotProduct(G[I], F);
    Order[I] := I;
  end;
  for I := 0 to 2 do
    for J := I + 1 to 3 do
      if S[Order[J]] > S[Order[I]] then
      begin
        T := Order[I]; Order[I] := Order[J]; Order[J] := T;
      end;
  Depth := S[Order[0]] - S[Order[3]];
  if not (Depth > 0) then Exit;
  Margin := 12.0;
  if Margin > Depth * 0.5 then Margin := Depth * 0.5;
  for I := 0 to 1 do
    G[Order[I]] := VectorAdd(G[Order[I]], VectorScale(F, Margin));
end;

function WarpKeepsView(const VP: TMatrix; const G, H: TQuad): Boolean;

  function QuadInside(const Q: TQuad): Boolean;
  var
    K: Integer;
    C: TVector;
  begin
    Result := True;
    for K := 0 to 3 do
    begin
      if not (VectorLength(Q[K]) > XMath.Epsilon) then Continue;
      C := VectorTransform(VectorMake(Q[K][0], Q[K][1], Q[K][2], 1), VP);
      if not (C[3] > 1e-6) then Exit(False);
      if not ((Abs(C[0] / C[3]) <= 1.05) and (Abs(C[1] / C[3]) <= 1.05)) then Exit(False);
    end;
  end;

begin
  Result := QuadInside(G) and QuadInside(H);
end;

{ The light box depth is a fixed LightDepth slab placed from one corner of the
  camera near plane, and the trapezoid warp then divides depth by a varying w.
  At some camera heights and angles part of the visible ground and its casters
  fall outside clip depth [-1, 1] and are cut from the shadow map, so their
  shadows vanish. Widen (never narrow) the depth mapping so every given point
  lands inside. z' = A*z + B*w keeps the change exact after the divide by w. }
procedure FitShadowDepthRange(const ModelView: TMatrix; var Proj: TMatrix;
  const Pts: array of TVector3f; Count: Integer);
var
  VP: TMatrix;
  C: TVector;
  I: Integer;
  Z, A, B, Pad, ZLo, ZHi: Single;
begin
  ZLo := -1;
  ZHi := 1;
  VP := MatrixMultiply(ModelView, Proj);
  for I := 0 to Count - 1 do
  begin
    C := VectorTransform(VectorMake(Pts[I][0], Pts[I][1], Pts[I][2], 1), VP);
    if not (C[3] > 1e-6) then Continue;
    Z := C[2] / C[3];
    if not ((Z > -1e6) and (Z < 1e6)) then Continue;
    if Z < ZLo then ZLo := Z;
    if Z > ZHi then ZHi := Z;
  end;
  if (ZLo >= -1) and (ZHi <= 1) then Exit;
  Pad := (ZHi - ZLo) * 0.02;
  if ZLo < -1 then ZLo := ZLo - Pad;
  if ZHi > 1 then ZHi := ZHi + Pad;
  { a far ground corner at a low camera can ask for many times the range;
    widening that much costs depth precision and loses small shadows, so cap
    it. Casters still beyond are kept by depth clamp in the depth pass. }
  if ZLo < -1.5 then ZLo := -1.5;
  if ZHi > 1.5 then ZHi := 1.5;
  A := 2 / (ZHi - ZLo);
  B := -(ZHi + ZLo) / (ZHi - ZLo);
  for I := 0 to 3 do
    Proj[I][2] := A * Proj[I][2] + B * Proj[I][3];
end;
{$ENDIF}

{ @routine $81D88C TXShadowMap_DoApplyPowerTSMMatrices }
procedure TXShadowMap.DoApplyPowerTSMMatrices(var RCI: TRenderContextInfo);
var
  I: Integer;
  LightDirection, Eye, Center, Up: TVector3f;
  HalfWidth, HalfHeight, EdgeAlignment, Span, GroundHeight, SliceHeight: Single;
  CorrectedWidth, EdgeParallel, UpperHeight, NearHeight, NearWidth, FarWidth: Single;
  Trapezoid, ProjectedGround, ProjectedHeight, NearClip, FarClip, Ground, Height, Hull: TQuad;
  Upper, Near, ProjectedUpper, ProjectedNear: TQuad;
  Corners: array[0..3] of TVector;
  Warp: TMatrix;
  Midpoint, LeftEdge, RightEdge: TVector;
  {$IFDEF FPC}
  CacheKey: TShadowTSMCacheKey;
  OrthoMat, ViewProj: TMatrix;
  CamDown: Boolean;
  {$ENDIF}

  // @nested $81D3FC TSMQuadrangle
  function TSMQuadrangle: TQuad; // @addr $81D3FC @ida "void __usercall $name(float *Result@<eax>, void *Frame@<^0>);"
  {$IFDEF FPC}
  var
    EdgeA, EdgeB: TQuad;
  {$ENDIF}
  begin
    {$IFDEF FPC}
    { At some camera heights the near (or upper) slice does not cut the view
      frustum and comes back empty or NaN. Its zero-length edges made both
      cosines NaN, which sent the frame to the free-camera fallback fit and
      left about half of the visible objects outside the shadow map. Judge
      the edge directions on a neighbouring slice that is valid instead. }
    if QuadEdgesValid(Near) then EdgeA := Near else EdgeA := Ground;
    if QuadEdgesValid(Upper) then EdgeB := Upper else EdgeB := Height;
    EdgeAlignment := VectorAngleCosine(VectorSubtract(EdgeA[0], EdgeA[1]), VectorSubtract(EdgeB[0], EdgeB[1]));
    EdgeParallel := VectorAngleCosine(VectorSubtract(EdgeA[0], EdgeA[1]), VectorSubtract(EdgeA[2], EdgeA[3]));
    {$ELSE}
    EdgeAlignment := VectorAngleCosine(VectorSubtract(Near[0], Near[1]), VectorSubtract(Upper[0], Upper[1]));
    EdgeParallel := VectorAngleCosine(VectorSubtract(Near[0], Near[1]), VectorSubtract(Near[2], Near[3]));
    {$ENDIF}
    if (Abs(EdgeAlignment) > 0.9999) and (Abs(EdgeParallel) > 0.99999) then
    begin
      {$IFDEF FPC}
      ViewProj := MatrixMultiply(FModelView, FProjection);
      if VectorLength(Ground[0]) > XMath.Epsilon then
        ProjectedGround := QuadrangleTransform(Ground, ViewProj);
      if VectorLength(Height[0]) > XMath.Epsilon then
        ProjectedHeight := QuadrangleTransform(Height, ViewProj);
      if VectorLength(Upper[0]) > XMath.Epsilon then
        ProjectedUpper := QuadrangleTransform(Upper, ViewProj);
      if VectorLength(Near[0]) > XMath.Epsilon then
        ProjectedNear := QuadrangleTransform(Near, ViewProj);
      {$ELSE}
      if VectorLength(Ground[0]) > XMath.Epsilon then
      begin
        ProjectedGround := QuadrangleTransform(Ground, FModelView);
        ProjectedGround := QuadrangleTransform(ProjectedGround, FProjection);
      end;
      if VectorLength(Height[0]) > XMath.Epsilon then
      begin
        ProjectedHeight := QuadrangleTransform(Height, FModelView);
        ProjectedHeight := QuadrangleTransform(ProjectedHeight, FProjection);
      end;
      if VectorLength(Upper[0]) > XMath.Epsilon then
      begin
        ProjectedUpper := QuadrangleTransform(Upper, FModelView);
        ProjectedUpper := QuadrangleTransform(ProjectedUpper, FProjection);
      end;
      if VectorLength(Near[0]) > XMath.Epsilon then
      begin
        ProjectedNear := QuadrangleTransform(Near, FModelView);
        ProjectedNear := QuadrangleTransform(ProjectedNear, FProjection);
      end;
      {$ENDIF}
    end;
    ChangeQuadrangleYZ(ProjectedGround);
    ChangeQuadrangleYZ(ProjectedHeight);
    ChangeQuadrangleYZ(ProjectedUpper);
    ChangeQuadrangleYZ(ProjectedNear);
    ChangeTrapeziumBases(ProjectedGround[0], ProjectedGround[1], ProjectedGround[2], ProjectedGround[3]);
    ShakeTrapezium(ProjectedHeight, ProjectedGround);
    ReshakeTrapezium(ProjectedHeight, ProjectedGround);
    ShakeTrapezium(ProjectedUpper, ProjectedGround);
    ReshakeTrapezium(ProjectedUpper, ProjectedGround);
    ShakeTrapezium(ProjectedNear, ProjectedGround);
    ReshakeTrapezium(ProjectedNear, ProjectedGround);
    if VectorLength(ProjectedHeight[0]) > XMath.Epsilon then
      Result := QuadrangleHull(ProjectedGround, ProjectedHeight)
    else Result := ProjectedGround;
    if (SliceHeight - UpperHeight) * (GroundHeight - UpperHeight) < 0 then
      Result := QuadrangleHull(Result, ProjectedUpper);
    if (SliceHeight - NearHeight) * (GroundHeight - NearHeight) < 0 then
      Result := QuadrangleHull(Result, ProjectedNear);
  end;
{$IFDEF FPC}
  procedure FitDepth;
  var
    Pts: array[0..39] of TVector3f;
    Cnt: Integer;
    L: TVector3f;
    T, Top: Single;
    procedure AddQuad(const Q: TQuad; Extrude: Boolean);
    var
      K: Integer;
    begin
      for K := 0 to 3 do
      begin
        if not (VectorLength(Q[K]) > XMath.Epsilon) then Continue;
        Pts[Cnt] := Q[K];
        Inc(Cnt);
        { casters outside the view that still shade it sit up the light ray }
        if Extrude and (L[1] > 0.05) and (Top > Q[K][1]) then
        begin
          T := (Top - Q[K][1]) / L[1];
          Pts[Cnt] := VectorAdd(Q[K], VectorScale(L, T));
          Inc(Cnt);
        end;
      end;
    end;
  begin
    Cnt := 0;
    L := VectorSubtract(FLightPosition.AsAffineVector, FLightTarget.AsAffineVector);
    NormalizeVector(L);
    Top := FMaxHeight + 30;
    AddQuad(Ground, True);
    AddQuad(Height, True);
    FitShadowDepthRange(FModelView, FProjection, Pts, Cnt);
    glMatrixMode(GLProjection);
    glLoadMatrixf(@FProjection);
    glMatrixMode(GLModelView);
  end;
  {$ENDIF}

begin
  {$IFDEF FPC}
  CamDown := (Scene <> nil) and (Scene.CurrentCamera <> nil) and
    (Scene.CurrentCamera.AbsoluteVectorToTarget[1] < 0);
  FillChar(CacheKey, SizeOf(CacheKey), 0);
  CacheKey.Owner := Self;
  CacheKey.CamProjection := FProjection;
  CacheKey.CamModelView := FModelView;
  CacheKey.LightPos := FLightPosition.AsVector;
  CacheKey.LightTarget := FLightTarget.AsVector;
  CacheKey.LightDepth := FLightDepth;
  CacheKey.MinHeight := FMinHeight;
  CacheKey.MaxHeight := FMaxHeight;
  CacheKey.HeightFactor := FHeightFactor;
  CacheKey.HeightOffset := FHeightOffset;
  CacheKey.MinimumSpan := FMinimumSpan;
  CacheKey.ViewportWidth := FViewportWidth;
  CacheKey.ViewportHeight := FViewportHeight;
  CacheKey.PlaneWidth := FFrustum.PlaneWidth;
  CacheKey.PlaneHeight := FFrustum.PlaneHeight;
  CacheKey.CamDown := CamDown;
  if gShadowTSMCacheValid and (CompareByte(CacheKey, gShadowTSMCacheKey, SizeOf(CacheKey)) = 0) then
  begin
    FProjection := gShadowTSMCacheProj;
    FModelView := gShadowTSMCacheModelView;
    glViewport(0, 0, FViewportWidth, FViewportHeight);
    glMatrixMode(GLProjection);
    glPushMatrix;
    glLoadMatrixf(@FProjection);
    glMatrixMode(GLModelView);
    glPushMatrix;
    glLoadMatrixf(@FModelView);
    Exit;
  end;
  {$ENDIF}
  for I := 0 to 3 do
  begin
    ProjectedGround[I] := NullVector;
    ProjectedHeight[I] := NullVector;
    ProjectedUpper[I] := NullVector;
    ProjectedNear[I] := NullVector;
    Ground[I] := NullVector;
    Height[I] := NullVector;
    Upper[I] := NullVector;
    Near[I] := NullVector;
  end;
  FFrustum.CalculateFrustum(FProjection, FModelView);
  with FFrustum do
  begin
    NearClip := TFrustumSides(CullCorners)[0];
    FarClip := TFrustumSides(CullCorners)[1];
  end;
  Warp := IdentityHmgMatrix;
  GroundHeight := FMinHeight;
  FFrustum.SliceHeight := GroundHeight;
  FFrustum.ViewShadowedQuadrangle(Ground);
  for I := 0 to 3 do
    if VectorLength(Ground[I]) > XMath.Epsilon then Ground[I][1] := GroundHeight;
  {$IFDEF FPC}
  ExtendGroundFarEdge(Ground, RCI.CameraDirection);
  {$ENDIF}
  UpperHeight := FFrustum.GetBottomHeight - 0.1;
  FFrustum.SliceHeight := UpperHeight;
  FFrustum.ViewShadowedQuadrangle(Upper);
  for I := 0 to 3 do
    if VectorLength(Upper[I]) > XMath.Epsilon then Upper[I][1] := UpperHeight;
  SliceHeight := (FMaxHeight - FMinHeight) * FHeightFactor + FMinHeight + FHeightOffset;
  FFrustum.SliceHeight := SliceHeight;
  FFrustum.ViewShadowedQuadrangle(Height);
  for I := 0 to 3 do
    if VectorLength(Height[I]) > XMath.Epsilon then Height[I][1] := SliceHeight;
  {$IFDEF FPC}
  if CamDown then
    NearHeight := NearClip[0][1] - XMath.Epsilon
  else NearHeight := NearClip[1][1] - XMath.Epsilon;
  {$ELSE}
  if (Scene <> nil) and (Scene.CurrentCamera <> nil) and
     (Scene.CurrentCamera.AbsoluteVectorToTarget[1] < 0) then
    NearHeight := NearClip[0][1] - XMath.Epsilon
  else NearHeight := NearClip[1][1] - XMath.Epsilon;
  {$ENDIF}
  FFrustum.SliceHeight := NearHeight;
  FFrustum.ViewShadowedQuadrangle(Near);
  for I := 0 to 3 do
    if VectorLength(Near[I]) > XMath.Epsilon then Near[I][1] := NearHeight;
  ChangeTrapeziumBases(Ground[0], Ground[1], Ground[2], Ground[3]);
  ShakeTrapezium(Height, Ground);
  ReshakeTrapezium(Height, Ground);
  ShakeTrapezium(Upper, Ground);
  ReshakeTrapezium(Upper, Ground);
  ShakeTrapezium(Near, Ground);
  ReshakeTrapezium(Near, Ground);
  {$IFDEF FPC}
  SetVector(LightDirection, VectorSubtract(CacheKey.LightPos, CacheKey.LightTarget));
  NewBoundingTSMRectBox(LightDirection, NearClip, FarClip, FLightDepth, Eye, Center, Up, HalfWidth, HalfHeight);
  EdgeAlignment := 0; EdgeParallel := 0;
  if (not BuildOrthoMatrix(HalfWidth, HalfHeight, FLightDepth, FProjection)) or
     (not BuildLookAtMatrix(Eye, Center, Up, FModelView)) then
  begin
    glViewport(0, 0, FViewportWidth, FViewportHeight);
    glMatrixMode(GLProjection);
    glPushMatrix;
    glLoadIdentity;
    glOrtho(-HalfWidth, HalfWidth, -HalfHeight, HalfHeight, 0, FLightDepth);
    glGetFloatv(GLProjectionMatrix, @FProjection);
    glMatrixMode(GLModelView);
    glPushMatrix;
    glLoadIdentity;
    gluLookAt(Eye[0], Eye[1], Eye[2], Center[0], Center[1], Center[2], Up[0], Up[1], Up[2]);
    glGetFloatv(GLModelViewMatrix, @FModelView);
    Hull := TSMQuadrangle;
    MakeBounds(Hull, HalfWidth, HalfHeight);
    glMatrixMode(GLProjection);
    glLoadIdentity;
    glOrtho(-HalfWidth, HalfWidth, -HalfHeight, HalfHeight, 0, FLightDepth);
    glGetFloatv(GLProjectionMatrix, @FProjection);
    glMatrixMode(GLModelView);
    Hull := TSMQuadrangle;
    ChangeTrapeziumBases(Hull[0], Hull[1], Hull[2], Hull[3]);
    ChangeQuadrangleYZ(Hull);
    Trapezoid := Hull;
    for I := 0 to 3 do
    begin
      SetVector(Corners[I], Trapezoid[I], 0);
      Corners[I][2] := -0.4;
      Corners[I][3] := 1;
    end;
    NearWidth := VectorLength(VectorSubtract(Corners[0], Corners[1]));
    FarWidth := VectorLength(VectorSubtract(Corners[2], Corners[3]));
    Span := PointLineDistance(Trapezoid[0], Trapezoid[2], VectorSubtract(Trapezoid[2], Trapezoid[3]));
    if (FarWidth > XMath.Epsilon) and (NearWidth > XMath.Epsilon) and (Span > XMath.Epsilon) and
       (Span / (NearWidth / FarWidth) < FMinimumSpan) then
    begin
      CorrectedWidth := FMinimumSpan * NearWidth / Span;
      SetVector(Midpoint, VectorCombine(Corners[2], Corners[3], 0.5, 0.5));
      SetVector(LeftEdge, VectorSubtract(Corners[2], Midpoint));
      SetVector(RightEdge, VectorSubtract(Corners[3], Midpoint));
      NormalizeVector(LeftEdge);
      ScaleVector(LeftEdge, CorrectedWidth / 2);
      NormalizeVector(RightEdge);
      ScaleVector(RightEdge, CorrectedWidth / 2);
      SetVector(Corners[2], VectorAdd(Midpoint, LeftEdge));
      SetVector(Corners[3], VectorAdd(Midpoint, RightEdge));
    end;
    if VectorLength(Trapezoid[0]) > XMath.Epsilon then
      if VectorLength(VectorSubtract(Trapezoid[0], Trapezoid[1])) -
        VectorLength(VectorSubtract(Trapezoid[2], Trapezoid[3])) > -0.00001 then
        TrapezoidTransformationXY(Corners[0], Corners[1], Corners[2], Corners[3], Warp);
    glMatrixMode(GLProjection);
    glLoadIdentity;
    glMultMatrixf(@Warp);
    glOrtho(-HalfWidth, HalfWidth, -HalfHeight, HalfHeight, 0, FLightDepth);
    glGetFloatv(GLProjectionMatrix, @FProjection);
    glMatrixMode(GLModelView);
  end
  else
  begin
    Hull := TSMQuadrangle;
    MakeBounds(Hull, HalfWidth, HalfHeight);
    if not BuildOrthoMatrix(HalfWidth, HalfHeight, FLightDepth, OrthoMat) then
      OrthoMat := FProjection;
    FProjection := OrthoMat;
    Hull := TSMQuadrangle;
    {$IFDEF FPC}
    if not ((Abs(EdgeAlignment) > 0.9999) and (Abs(EdgeParallel) > 0.99999)) then
    begin
      { Free-camera poses can make the slice quads non-parallel: the original TSM
        then leaves the trapezoid empty and the visible ground ends up in a few
        texels in a corner of the huge light box, so shadows vanish. Focus the
        shadow map on the light-space bounds of the visible region instead. }
      if FitShadowFocusWarp(MatrixMultiply(FModelView, OrthoMat), Ground, Height,
           Upper, Near, (SliceHeight - UpperHeight) * (GroundHeight - UpperHeight) < 0,
           (SliceHeight - NearHeight) * (GroundHeight - NearHeight) < 0, Warp) then
        FProjection := MatrixMultiply(OrthoMat, Warp);
      glViewport(0, 0, FViewportWidth, FViewportHeight);
      glMatrixMode(GLProjection);
      glPushMatrix;
      glLoadMatrixf(@FProjection);
      glMatrixMode(GLModelView);
      glPushMatrix;
      glLoadMatrixf(@FModelView);
      FitDepth;
      gShadowTSMCacheKey := CacheKey;
      gShadowTSMCacheProj := FProjection;
      gShadowTSMCacheModelView := FModelView;
      gShadowTSMCacheValid := True;
      Exit;
    end;
    {$ENDIF}
    ChangeTrapeziumBases(Hull[0], Hull[1], Hull[2], Hull[3]);
    ChangeQuadrangleYZ(Hull);
    Trapezoid := Hull;
    for I := 0 to 3 do
    begin
      SetVector(Corners[I], Trapezoid[I], 0);
      Corners[I][2] := -0.4;
      Corners[I][3] := 1;
    end;
    NearWidth := VectorLength(VectorSubtract(Corners[0], Corners[1]));
    FarWidth := VectorLength(VectorSubtract(Corners[2], Corners[3]));
    Span := PointLineDistance(Trapezoid[0], Trapezoid[2], VectorSubtract(Trapezoid[2], Trapezoid[3]));
    if (FarWidth > XMath.Epsilon) and (NearWidth > XMath.Epsilon) and (Span > XMath.Epsilon) and
       (Span / (NearWidth / FarWidth) < FMinimumSpan) then
    begin
      CorrectedWidth := FMinimumSpan * NearWidth / Span;
      {$IFDEF FPC}
      { a far base this close to the near one makes the warp singular (its
        focus point goes to infinity); keep it clearly wider instead }
      if (CorrectedWidth > NearWidth * 0.9) and (CorrectedWidth < NearWidth * 1.1) then
        CorrectedWidth := NearWidth * 1.1;
      {$ENDIF}
      SetVector(Midpoint, VectorCombine(Corners[2], Corners[3], 0.5, 0.5));
      SetVector(LeftEdge, VectorSubtract(Corners[2], Midpoint));
      SetVector(RightEdge, VectorSubtract(Corners[3], Midpoint));
      NormalizeVector(LeftEdge);
      ScaleVector(LeftEdge, CorrectedWidth / 2);
      NormalizeVector(RightEdge);
      ScaleVector(RightEdge, CorrectedWidth / 2);
      SetVector(Corners[2], VectorAdd(Midpoint, LeftEdge));
      SetVector(Corners[3], VectorAdd(Midpoint, RightEdge));
    end;
    if VectorLength(Trapezoid[0]) > XMath.Epsilon then
      if VectorLength(VectorSubtract(Trapezoid[0], Trapezoid[1])) -
        VectorLength(VectorSubtract(Trapezoid[2], Trapezoid[3])) > -0.00001 then
        TrapezoidTransformationXY(Corners[0], Corners[1], Corners[2], Corners[3], Warp);
    {$IFDEF FPC}
    { When the minimum-span correction makes the far base almost as wide as
      the near one, the trapezoid is nearly a parallelogram and the warp's
      focus point runs off to infinity. The result is garbage: at a camera
      height where that happens the visible ground lands far outside the map
      and shadows vanish in the middle of the screen. Keep the plain fit then. }
    if not WarpKeepsView(MatrixMultiply(FModelView, MatrixMultiply(OrthoMat, Warp)), Ground, Height) then
      Warp := IdentityHmgMatrix;
    {$ENDIF}
    FProjection := MatrixMultiply(OrthoMat, Warp);
    glViewport(0, 0, FViewportWidth, FViewportHeight);
    glMatrixMode(GLProjection);
    glPushMatrix;
    glLoadMatrixf(@FProjection);
    glMatrixMode(GLModelView);
    glPushMatrix;
    glLoadMatrixf(@FModelView);
  end;
  FitDepth;
  gShadowTSMCacheKey := CacheKey;
  gShadowTSMCacheProj := FProjection;
  gShadowTSMCacheModelView := FModelView;
  gShadowTSMCacheValid := True;
  {$ELSE}
  glViewport(0, 0, FViewportWidth, FViewportHeight);
  glMatrixMode($1701);
  glPushMatrix;
  glLoadIdentity();
  glMatrixMode($1700);
  glPushMatrix;
  glLoadIdentity();
  SetVector(LightDirection, VectorSubtract(FLightPosition.AsVector, FLightTarget.AsVector));
  NewBoundingTSMRectBox(LightDirection, NearClip, FarClip, FLightDepth, Eye, Center, Up, HalfWidth, HalfHeight);
  glMatrixMode($1701);
  glLoadIdentity();
  glOrtho(-HalfWidth, HalfWidth, -HalfHeight, HalfHeight, 0, FLightDepth);
  glGetFloatv($0BA7, @FProjection);
  glMatrixMode($1700);
  glLoadIdentity();
  gluLookAt(Eye[0], Eye[1], Eye[2], Center[0], Center[1], Center[2], Up[0], Up[1], Up[2]);
  glGetFloatv($0BA6, @FModelView);
  Hull := TSMQuadrangle;
  MakeBounds(Hull, HalfWidth, HalfHeight);
  glMatrixMode($1701);
  glLoadIdentity();
  glOrtho(-HalfWidth, HalfWidth, -HalfHeight, HalfHeight, 0, FLightDepth);
  glGetFloatv($0BA7, @FProjection);
  glMatrixMode($1700);
  Hull := TSMQuadrangle;
  ChangeTrapeziumBases(Hull[0], Hull[1], Hull[2], Hull[3]);
  ChangeQuadrangleYZ(Hull);
  EdgeAlignment := VectorAngleCosine(VectorScale(VectorSubtract(Hull[0], Hull[1]), 1000), VectorScale(VectorSubtract(Hull[2], Hull[3]), 1000));
  Trapezoid := Hull;
  for I := 0 to 3 do
  begin
    SetVector(Corners[I], Trapezoid[I], 0);
    Corners[I][2] := -0.4;
    Corners[I][3] := 1;
  end;
  NearWidth := VectorLength(VectorSubtract(Corners[0], Corners[1]));
  FarWidth := VectorLength(VectorSubtract(Corners[2], Corners[3]));
  Span := PointLineDistance(Trapezoid[0], Trapezoid[2], VectorSubtract(Trapezoid[2], Trapezoid[3]));
  if (FarWidth > XMath.Epsilon) and (NearWidth > XMath.Epsilon) and (Span > XMath.Epsilon) and
     (Span / (NearWidth / FarWidth) < FMinimumSpan) then
  begin
    CorrectedWidth := FMinimumSpan * NearWidth / Span;
    SetVector(Midpoint, VectorCombine(Corners[2], Corners[3], 0.5, 0.5));
    SetVector(LeftEdge, VectorSubtract(Corners[2], Midpoint));
    SetVector(RightEdge, VectorSubtract(Corners[3], Midpoint));
    NormalizeVector(LeftEdge);
    ScaleVector(LeftEdge, CorrectedWidth / 2);
    NormalizeVector(RightEdge);
    ScaleVector(RightEdge, CorrectedWidth / 2);
    SetVector(Corners[2], VectorAdd(Midpoint, LeftEdge));
    SetVector(Corners[3], VectorAdd(Midpoint, RightEdge));
  end;
  EdgeAlignment := VectorAngleCosine(VectorSubtract(Trapezoid[0], Trapezoid[1]), VectorSubtract(Trapezoid[2], Trapezoid[3]));
  NearWidth := Abs(VectorLength(VectorSubtract(Trapezoid[0], Trapezoid[3])) -
    VectorLength(VectorSubtract(Trapezoid[2], Trapezoid[1])));
  if VectorLength(Trapezoid[0]) > XMath.Epsilon then
    if VectorLength(VectorSubtract(Trapezoid[0], Trapezoid[1])) -
      VectorLength(VectorSubtract(Trapezoid[2], Trapezoid[3])) > -0.00001 then
      TrapezoidTransformationXY(Corners[0], Corners[1], Corners[2], Corners[3], Warp);
  glMatrixMode($1701);
  glLoadIdentity();
  glMultMatrixf(@Warp);
  glOrtho(-HalfWidth, HalfWidth, -HalfHeight, HalfHeight, 0, FLightDepth);
  glGetFloatv($0BA7, @FProjection);
  glMatrixMode($1700);
  {$ENDIF}
end;
{ @end $81D88C }

{ @routine $81E3FC TXShadowMap_DoUnApplyShadowMapMatrices }
procedure TXShadowMap.DoUnApplyShadowMapMatrices(var RCI: TRenderContextInfo);
begin
  glViewport(0, 0, RCI.ViewportSize.cx, RCI.ViewportSize.cy);
  glMatrixMode(GLModelView);
  glPopMatrix;
  glMatrixMode(GLProjection);
  glPopMatrix;
  glMatrixMode(GLModelView);
end;
{ @end $81E3FC }

{ @routine $81E438 TXShadowMap_DoRenderDepthTexture }
procedure TXShadowMap.DoRenderDepthTexture(var RCI: TRenderContextInfo);
var
  DrawBuffers: array[0..1] of Cardinal;
  SavedFactor, SavedUnits: Single;
  SavedIgnoreMaterials, SavedCullFace, SavedLighting, SavedPolygonOffsetFill: Boolean;
  {$IFDEF FPC}{$IFNDEF LINUX}
  FastGfxMode, ShadowInterval: Integer;
  LightDir: TVector;
  DX, DY, DZ, TargetMove2, CamMove2, CamDirMove2, LightMove2: Single;
  TargetLim2, CamLim2: Single;
  UseDepthTerrainShader: Boolean;
  SavedVisibleQuad: TQuad;

  { The shadow pass used the camera's ground quad to pick sectors, so a tree
    or building just off screen lost its shadow although the shadow still lay
    in view. Stretch the corners on the sun side by the shadow length of a
    ~20 unit tall caster. }
  procedure StretchQuadTowardSun(Part: TXSpacePartition);
  var
    L, S, C: TVector3f;
    I: Integer;
    Q: TQuad;
  begin
    L := VectorSubtract(FLightPosition.AsAffineVector, FLightTarget.AsAffineVector);
    NormalizeVector(L);
    if not (L[1] > 0.05) then Exit;
    S[0] := L[0] / L[1] * 20;
    S[1] := 0;
    S[2] := L[2] / L[1] * 20;
    Q := Part.FVisibleQuad;
    C := NullVector;
    for I := 0 to 3 do C := VectorAdd(C, Q[I]);
    C := VectorScale(C, 0.25);
    for I := 0 to 3 do
      if VectorDotProduct(VectorSubtract(Q[I], C), S) > 0 then
        Q[I] := VectorAdd(Q[I], S);
    Part.FVisibleQuad := Q;
  end;
  {$ENDIF}{$ENDIF}
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  FastGfxMode := GetPortSettings^.FastGraphicsMode;
  ShadowInterval := GetPortSettings^.ShadowUpdateInterval;
  if (FastGfxMode >= 2) and (ShadowInterval < 4) then
    ShadowInterval := 4
  else if (FastGfxMode = 1) and (ShadowInterval < 3) then
    ShadowInterval := 3;
  if (ShadowInterval >= 2) and (gActiveSimUnitLoad >= cShadowMegaBattleUnitThreshold) and
     (ShadowInterval < cShadowMegaBattleInterval) then
    ShadowInterval := cShadowMegaBattleInterval;
  if FastGfxMode >= 2 then
  begin
    TargetLim2 := 25.0;
    CamLim2 := 100.0;
  end
  else if FastGfxMode = 1 then
  begin
    TargetLim2 := 16.0;
    CamLim2 := 64.0;
  end
  else
  begin
    TargetLim2 := 4.0;
    CamLim2 := 16.0;
  end;
  LightDir := VectorSubtract(FLightPosition.AsVector, FLightTarget.AsVector);
  if (ShadowInterval >= 2) and FFramebufferSupported and
     (RCI.DrawState <> dsPrinting) and (RCI.States.DrawState = 0) and
     (not FTexturesDirty) and
     (FDepthTexture <> nil) and (FDepthTexture.Handle <> 0) and
     (FFramebuffer <> nil) and (FFramebuffer.Handle <> 0) and
     gShadowMapCacheValid and (gShadowMapCacheOwner = Self) and
     (FViewportWidth = gShadowMapLastW) and (FViewportHeight = gShadowMapLastH) and
     (gShadowMapSkipCount < ShadowInterval - 1) then
  begin
    DX := FLightTarget.AsVector[0] - gShadowMapLastTarget[0];
    DY := FLightTarget.AsVector[1] - gShadowMapLastTarget[1];
    DZ := FLightTarget.AsVector[2] - gShadowMapLastTarget[2];
    TargetMove2 := DX * DX + DY * DY + DZ * DZ;
    DX := RCI.CameraPosition[0] - gShadowMapLastCamPos[0];
    DY := RCI.CameraPosition[1] - gShadowMapLastCamPos[1];
    DZ := RCI.CameraPosition[2] - gShadowMapLastCamPos[2];
    CamMove2 := DX * DX + DY * DY + DZ * DZ;
    DX := RCI.CameraDirection[0] - gShadowMapLastCamDir[0];
    DY := RCI.CameraDirection[1] - gShadowMapLastCamDir[1];
    DZ := RCI.CameraDirection[2] - gShadowMapLastCamDir[2];
    CamDirMove2 := DX * DX + DY * DY + DZ * DZ;
    DX := LightDir[0] - gShadowMapLastLightDir[0];
    DY := LightDir[1] - gShadowMapLastLightDir[1];
    DZ := LightDir[2] - gShadowMapLastLightDir[2];
    LightMove2 := DX * DX + DY * DY + DZ * DZ;
    if (TargetMove2 <= TargetLim2) and (CamMove2 <= CamLim2) and
       (CamDirMove2 <= 1e-3) and (LightMove2 <= 1e-4) then
    begin
      Inc(gShadowMapSkipCount);
      {$IFDEF CPUX86_64}
      gShadowCamProjValid := False;
      {$ENDIF}
      Exit;
    end;
  end;
  {$ENDIF}{$ENDIF}
  {$IFDEF FPC}
  {$IFDEF CPUX86_64}
  if gShadowCamProjValid and (RCI.DrawState <> dsPrinting) and (RCI.States.DrawState = 0) then
  begin
    FProjection := gShadowCamProj;
    FModelView := gShadowCamModelView;
    gShadowCamProjValid := False;
  end
  else
  begin
    glGetFloatv(GLProjectionMatrix, @FProjection);
    glGetFloatv(GLModelViewMatrix, @FModelView);
  end;
  {$ELSE}
  glGetFloatv(GLProjectionMatrix, @FProjection);
  glGetFloatv(GLModelViewMatrix, @FModelView);
  {$ENDIF}
  {$ELSE}
  glGetFloatv(GLProjectionMatrix, @FProjection);
  glGetFloatv(GLModelViewMatrix, @FModelView);
  {$ENDIF}
  if FFramebufferSupported then
  begin
    {$IFNDEF XSHADOWMAP_WIN_OPT}
    SetDepthTextureSize(FViewportWidth, FViewportHeight);
    {$ENDIF}
    if FTexturesDirty or (FDepthTexture = nil) or (FDepthTexture.Handle = 0)
      or (FFramebuffer = nil) or (FFramebuffer.Handle = 0) then
    begin
      DoDestroyDepthTextureHandle;
      DoAllocateDepthTextureHandle;
    end;
    if (FDepthTexture = nil) or (FDepthTexture.Handle = 0) then Exit;
    if FFramebuffer = nil then FFramebuffer := TOSWFBOHandle.Create;
    if FUseColorAttachment and (FColorTexture <> nil) and (FColorTexture.Handle <> 0) then
    begin
      if FFramebuffer.Handle = 0 then
        FFramebuffer.InitializeDepthColor(GLTexture2DTarget, FDepthTexture.Handle,
          FColorTexture.Handle, FViewportWidth, FViewportHeight, FFramebuffer.DepthBuffer);
      RCI.States.BindFBOHandle(FFramebuffer);
      {$IFDEF XSHADOWMAP_WIN_OPT}
      if Assigned(glDrawBuffersARB) and (gShadowDrawBuffersFBOHandle <> FFramebuffer.Handle) then
      begin
        DrawBuffers[0] := GLColorAttachment0;
        FFramebuffer.DrawBuffers(1, @DrawBuffers);
        gShadowDrawBuffersFBOHandle := FFramebuffer.Handle;
      end;
      {$ELSE}
      if Assigned(glDrawBuffersARB) then
      begin
        DrawBuffers[0] := GLColorAttachment0;
        FFramebuffer.DrawBuffers(1, @DrawBuffers);
      end;
      {$ENDIF}
    end
    else
    begin
      if FFramebuffer.Handle = 0 then
        FFramebuffer.Initialize(GLTexture2DTarget, FDepthTexture.Handle,
          FViewportWidth, FViewportHeight, FFramebuffer.DepthBuffer, True);
      RCI.States.BindFBOHandle(FFramebuffer);
    end;
  end
  else
  begin
    SetDepthTextureSize(GetTextureSize(RCI.ViewportSize.cx), GetTextureSize(RCI.ViewportSize.cy));
    if FTexturesDirty or (FDepthTexture = nil) or (FDepthTexture.Handle = 0) then
    begin
      DoDestroyDepthTextureHandle;
      DoAllocateDepthTextureHandle;
    end;
    if (FDepthTexture = nil) or (FDepthTexture.Handle = 0) then Exit;
  end;
  DoApplyPowerTSMMatrices(RCI);
  SavedCullFace := stCullFace in RCI.States.EnabledStates;
  SavedLighting := stLighting in RCI.States.EnabledStates;
  SavedFactor := RCI.States.PolygonFactor;
  SavedUnits := RCI.States.PolygonUnits;
  SavedPolygonOffsetFill := stPolygonOffsetFill in RCI.States.EnabledStates;
  RCI.States.Disable(stCullFace);
  RCI.States.Disable(stLighting);
  RCI.States.SetPolygonOffset(FPolygonOffsetScale, FPolygonOffsetBias);
  RCI.States.Enable(stPolygonOffsetFill);
  glColorMask(False, False, False, False);
  if FFramebufferSupported then glClear(GLDepthBufferBit);
  SavedIgnoreMaterials := RCI.IgnoreMaterials;
  RCI.IgnoreMaterials := True;
  {$IFDEF FPC}
  glEnable($864F); { GL_DEPTH_CLAMP: casters past the depth range still write }
  {$ENDIF}
  {$IFDEF FPC}{$IFNDEF LINUX}
  SavedVisibleQuad := TXSpacePartition(FSpacePartition).FVisibleQuad;
  StretchQuadTowardSun(TXSpacePartition(FSpacePartition));
  gShadowCasterPass := True;
  {$ENDIF}{$ENDIF}
  FSpacePartition.DoRender(RCI, True, True);
  {$IFDEF FPC}{$IFNDEF LINUX}
  gShadowCasterPass := False;
  TXSpacePartition(FSpacePartition).FVisibleQuad := SavedVisibleQuad;
  {$ENDIF}{$ENDIF}
  {$IFDEF XSHADOWMAP_WIN_OPT}
  UseDepthTerrainShader := (LightShader <> nil) and LightShader.Enabled and LightShader.GetGLSLSupport;
  if UseDepthTerrainShader then
  begin
    LightShader.SetShaderTarget(stNon);
    RCI.States.ApplyShader(LightShader, @RCI, Self);
  end;
  FTerrain.DoRender(RCI, True, True);
  if UseDepthTerrainShader then
    RCI.States.UnApplyShader(LightShader, @RCI);
  {$ELSE}
  if LightShader.Enabled and LightShader.GetGLSLSupport then
  begin
    LightShader.SetShaderTarget(stNon);
    RCI.States.ApplyShader(LightShader, @RCI, Self);
  end;
  FTerrain.DoRender(RCI, True, True);
  if LightShader.Enabled and LightShader.GetGLSLSupport then
    RCI.States.UnApplyShader(LightShader, @RCI);
  {$ENDIF}
  {$IFDEF FPC}
  glDisable($864F);
  {$ENDIF}
  RCI.IgnoreMaterials := SavedIgnoreMaterials;
  if not FFramebufferSupported then
  begin
    glActiveTextureARB(GLTextureUnit3);
    glBindTexture(GLTexture2DTarget, FDepthTexture.Handle);
    glCopyTexSubImage2D(GLTexture2DTarget, 0, 0, 0, 0, 0, FViewportWidth, FViewportHeight);
  end;
  glColorMask(True, True, True, True);
  RCI.States.SetGLState(stPolygonOffsetFill, SavedPolygonOffsetFill);
  RCI.States.SetPolygonOffset(SavedFactor, SavedUnits);
  RCI.States.SetGLState(stLighting, SavedLighting);
  RCI.States.SetGLState(stCullFace, SavedCullFace);
  DoUnApplyShadowMapMatrices(RCI);
  if FFramebufferSupported then RCI.States.UnbindFBOHandle(FFramebuffer)
  else glClear(GLDepthBufferBit);
  {$IFDEF FPC}{$IFNDEF LINUX}
  if (RCI.DrawState = dsPrinting) or (RCI.States.DrawState <> 0) then
    InvalidateShadowMapSkipCache(Self)
  else if FFramebufferSupported and (FDepthTexture <> nil) and (FDepthTexture.Handle <> 0) and
          (FFramebuffer <> nil) and (FFramebuffer.Handle <> 0) then
  begin
    gShadowMapCacheOwner := Self;
    gShadowMapCacheValid := True;
    gShadowMapSkipCount := 0;
    gShadowMapLastTarget := FLightTarget.AsVector;
    gShadowMapLastCamPos := RCI.CameraPosition;
    gShadowMapLastCamDir := RCI.CameraDirection;
    gShadowMapLastLightDir := LightDir;
    gShadowMapLastW := FViewportWidth;
    gShadowMapLastH := FViewportHeight;
  end;
  {$ENDIF}{$ENDIF}
end;
{ @end $81E438 }

{ @routine $81E7EC TXShadowMap_DoApplyDepthTexture }
procedure TXShadowMap.DoApplyDepthTexture(var RCI: TRenderContextInfo);
{$IFDEF XSHADOWMAP_WIN_OPT}
var
  ShadowAmbientVal: Single;
{$ENDIF}
begin
  if (FDepthTexture = nil) or (FDepthTexture.Handle = 0) then Exit;
  glActiveTextureARB(GLTextureUnit3);
  glEnable(GLTexture2DTarget);
  RCI.States.SetGLCurrentTexture(3, GLTexture2DTarget, FDepthTexture.Handle);
  glTexGenfv(GLTexCoordS, GLEyePlane, @XHmgVector);
  glTexGenfv(GLTexCoordT, GLEyePlane, @YHmgVector);
  glTexGenfv(GLTexCoordR, GLEyePlane, @ZHmgVector);
  glTexGenfv(GLTexCoordQ, GLEyePlane, @WHmgVector);
  {$IFDEF XSHADOWMAP_WIN_OPT}
  if gShadowTexUnit3InitHandle <> FDepthTexture.Handle then
  begin
    glTexGeni(GLTexCoordS, GLTextureGenMode, GLEyeLinear);
    glTexGeni(GLTexCoordT, GLTextureGenMode, GLEyeLinear);
    glTexGeni(GLTexCoordR, GLTextureGenMode, GLEyeLinear);
    glTexGeni(GLTexCoordQ, GLTextureGenMode, GLEyeLinear);
    gShadowTexUnit3InitHandle := FDepthTexture.Handle;
  end;
  {$ELSE}
  glTexGeni(GLTexCoordS, GLTextureGenMode, GLEyeLinear);
  glTexGeni(GLTexCoordT, GLTextureGenMode, GLEyeLinear);
  glTexGeni(GLTexCoordR, GLTextureGenMode, GLEyeLinear);
  glTexGeni(GLTexCoordQ, GLTextureGenMode, GLEyeLinear);
  {$ENDIF}
  glEnable(GLTextureGenS);
  glEnable(GLTextureGenT);
  glEnable(GLTextureGenR);
  glEnable(GLTextureGenQ);
  {$IFDEF XSHADOWMAP_WIN_OPT}
  if (not gShadowTexMatValid) or
     (CompareByte(FProjection, gShadowTexMatProj, SizeOf(TMatrix)) <> 0) or
     (CompareByte(FModelView, gShadowTexMatMV, SizeOf(TMatrix)) <> 0) then
  begin
    BuildShadowBiasVPMatrix(FModelView, FProjection, gShadowTexMat);
    gShadowTexMatProj := FProjection;
    gShadowTexMatMV := FModelView;
    gShadowTexMatValid := True;
  end;
  glMatrixMode(GLTextureMatrix);
  glPushMatrix;
  glLoadMatrixf(@gShadowTexMat);
  glMatrixMode(GLModelView);
  if RenderingShadow then
  begin
    if GetBlendingShadow then
      ShadowAmbientVal :=
        (FLightDiffuse.Channels[0] + FLightDiffuse.Channels[1] + FLightDiffuse.Channels[2]) / 3
    else
      ShadowAmbientVal := 0.0;
    if (gShadowAmbientHandle <> FDepthTexture.Handle) or (gShadowAmbientValue <> ShadowAmbientVal) then
    begin
      glTexParameterf(GLTexture2DTarget, GLShadowAmbient, ShadowAmbientVal);
      gShadowAmbientHandle := FDepthTexture.Handle;
      gShadowAmbientValue := ShadowAmbientVal;
    end;
  end;
  {$ELSE}
  glMatrixMode(GLTextureMatrix);
  glPushMatrix;
  glLoadIdentity;
  glTranslatef(0.5, 0.5, 0.5);
  glScalef(0.5, 0.5, 0.5);
  glMultMatrixf(@FProjection);
  glMultMatrixf(@FModelView);
  glMatrixMode(GLModelView);
  if GetBlendingShadow and RenderingShadow then
    glTexParameterf(GLTexture2DTarget, GLShadowAmbient,
      (FLightDiffuse.Channels[0] + FLightDiffuse.Channels[1] + FLightDiffuse.Channels[2]) / 3)
  else if not GetBlendingShadow and RenderingShadow then
    glTexParameterf(GLTexture2DTarget, GLShadowAmbient, 0);
  {$ENDIF}
  glActiveTextureARB(GLTextureUnit0);
end;
{ @end $81E7EC }

{ @routine $81E9CC TXShadowMap_DoUnApplyDepthTexture }
procedure TXShadowMap.DoUnApplyDepthTexture(var RCI: TRenderContextInfo);
begin
  glActiveTextureARB(GLTextureUnit3);
  glDisable(GLTexture2DTarget);
  glDisable(GLTextureGenS);
  glDisable(GLTextureGenT);
  glDisable(GLTextureGenR);
  glDisable(GLTextureGenQ);
  RCI.States.SetGLCurrentTexture(3, GLTexture2DTarget, 0);
  glMatrixMode(GLTextureMatrix);
  glPopMatrix;
  glMatrixMode(GLModelView);
  glActiveTextureARB(GLTextureUnit0);
end;
{ @end $81E9CC }

{ @routine $81EA4C TXShadowMap_GetDepthUnit }
function TXShadowMap.GetDepthUnit: Integer;
begin
  Result := GLTextureUnit3 - GLTextureUnit0;
end;
{ @end $81EA4C }

{ @routine $81EA54 TXShadowMap_GetDepthHandle }
function TXShadowMap.GetDepthHandle: Integer;
begin
  if Assigned(FDepthTexture) then Result := FDepthTexture.Handle
  else Result := 0;
end;
{ @end $81EA54 }

{ @routine $81EA68 TXShadowMap_GetDepthTarget }
function TXShadowMap.GetDepthTarget: Integer;
begin
  Result := $0DE1;
end;
{ @end $81EA68 }

{ @routine $81EA70 TXShadowMap_GetSMapResolution }
function TXShadowMap.GetSMapResolution: Integer;
begin
  Result := FViewportWidth;
end;
{ @end $81EA70 }

{ @routine $81EA78 TXShadowMap_SetSMapResolution }
procedure TXShadowMap.SetSMapResolution(Size: Integer);
begin
  if Size < 128 then Size := 128;
  Size := GetTextureSize(Size);
  FViewportWidth := Size;
  FViewportHeight := Size;
  FTexturesDirty := True;
end;
{ @end $81EA78 }

{ @routine $81EAA8 TXShadowMap_UnApplyLSSM }
procedure TXShadowMap.UnApplyLSSM(var RCI: TRenderContextInfo; var ShaderSuspended: Boolean; var TextureDisabled: Boolean; var ShaderID: Integer; var ShaderType: TXShaderType; var Target: TXShaderTarget);
begin
  ShaderSuspended := False;
  TextureDisabled := False;
  if (RCI.States.AppliedShader = LightShader) and (LightShader.GetAppliedShader <> nil) then
  begin
    ShaderID := LightShader.ShaderID;
    ShaderType := LightShader.FShaderType;
    Target := LightShader.ShaderTarget;
    RCI.States.UnApplyShader(LightShader, @RCI);
    ShaderSuspended := True;
    if LightShader.Environment.Shadowed then
    begin
      glActiveTextureARB(GLTextureUnit3);
      glDisable(GLTexture2DTarget);
      glActiveTextureARB(GLTextureUnit0);
      TextureDisabled := True;
    end;
  end
  else if GetShadowed and RenderingShadow then
  begin
    glActiveTextureARB(GLTextureUnit3);
    glDisable(GLTexture2DTarget);
    glActiveTextureARB(GLTextureUnit0);
    TextureDisabled := True;
  end;
end;
{ @end $81EAA8 }

{ @routine $81EBA4 TXShadowMap_ApplyLSSM }
procedure TXShadowMap.ApplyLSSM(var RCI: TRenderContextInfo; ShaderSuspended: Boolean; TextureDisabled: Boolean; ShaderID: Integer; ShaderType: TXShaderType; Target: TXShaderTarget);
begin
  if ShaderSuspended then
  begin
    LightShader.ShaderID := ShaderID;
    {$IFDEF FPC}
    if LightShader.FShaderType <> ShaderType then
      LightShader.SetShaderLevel(ShaderType);
    {$ELSE}
    LightShader.SetShaderLevel(ShaderType);
    {$ENDIF}
    LightShader.SetShaderTarget(Target);
    RCI.States.ApplyShader(LightShader, @RCI, LightShader.Owner);
  end;
  if TextureDisabled then
  begin
    glActiveTextureARB(GLTextureUnit3);
    glEnable(GLTexture2DTarget);
    glActiveTextureARB(GLTextureUnit0);
  end;
end;
{ @end $81EBA4 }

// @unit-initialization $81EC50
// @unit-finalization $81EC20
initialization
end.

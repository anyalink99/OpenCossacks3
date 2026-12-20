unit XSkyDome;

{$I oc3.inc}

{ Port of the native unit XSkyDome (0x0058C1E0..0x0058E6E0): the colour bands of the sky dome
  (TXSkyDomeBand: plain, alpha-blended and textured rendering) and the sky dome object TXSkyDome (bands,
  stars, optional blend material, own projection), with its parser loading and its binary stream format.
  Field layouts follow the game RTTI and the installed code; the 32-bit offsets of the game are kept as
  comments. Virtual overrides of slots that the ancestor introduces without a known name carry the name
  Sub_<VA of the introducing implementation>; routines without a known name carry Sub_<own VA>. }

interface

uses Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWSerializer, OSWScene, OSWTexture, XDateTimeManager,
  XColorTable, XStars;

type
  TXSkyDomeBand = class(TObject)
  private
    FStartAngle: Single;                       { 04 }
    FStopAngle: Single;                        { 08 }
    FStartColor: TOSWColor;                    { 0C }
    FStopColor: TOSWColor;                     { 10 }
    FSlices: Integer;                          { 14 }
    FStacks: Integer;                          { 18 }
    FStartAngleUV: Single;                     { 1C }
    FStopAngleUV: Single;                      { 20 }
    procedure SetStartAngle(Value: Single);
    procedure SetStartColor(Value: TOSWColor);
    procedure SetStopAngle(Value: Single);
    procedure SetStopColor(Value: TOSWColor);
    procedure SetSlices(Value: Integer);
    procedure SetStacks(Value: Integer);
  public
    constructor Create;
    destructor Destroy; override;
    { 0x0058C294: copies another band (nothing for nil) }
    procedure Sub_0058C294(Source: TXSkyDomeBand);
    { 0x0058C530: renders the band with its colours }
    procedure Sub_0058C530(var rci: TRenderContextInfo);
    { 0x0058C864: renders the band with its colours and the alpha Alpha }
    procedure Sub_0058C864(var rci: TRenderContextInfo; Alpha: Single);
    { 0x0058CAC8: renders the band with texture coordinates }
    procedure Sub_0058CAC8(var rci: TRenderContextInfo);
    { 0x0058CC60: reads the band from a parser structure }
    function Sub_0058CC60(Parser: TOSWParserStruct): Boolean;
    property StartAngle: Single read FStartAngle write SetStartAngle;
    property StopAngle: Single read FStopAngle write SetStopAngle;
    property StartColor: TOSWColor read FStartColor write SetStartColor;
    property StopColor: TOSWColor read FStopColor write SetStopColor;
    property Slices: Integer read FSlices write SetSlices;
    property Stacks: Integer read FStacks write SetStacks;
    property StartAngleUV: Single read FStartAngleUV write FStartAngleUV;
    property StopAngleUV: Single read FStopAngleUV write FStopAngleUV;
  end;

  TXSkyDome = class(TOSWCameraInvariantObject)
  private
    FFieldAC: Integer;                         { AC not used by this unit }
    FVisible: Boolean;                         { B0 }
    FActive: Boolean;                          { B1 }
    FUpSkyDomeBand: TXSkyDomeBand;             { B4 }
    FDownSkyDomeBand: TXSkyDomeBand;           { B8 }
    FDateTimeManager: TXDateTimeManager;       { BC }
    FColorTableInterface: TXColorTableInterface; { C0 }
    FStars: TXStars;                           { C4 }
    FFileName: String;                         { C8 }
    FMaterialLibraryFileName: String;          { CC }
    FScaleFactor: TOSWCoordinates;             { D0 }
    FBlendLibMaterial: TOSWLibMaterial;        { D4 }
    FBlendAlpha: Single;                       { D8 }
    FBlendMode: Boolean;                       { DC }
    FFocalLength: Single;                      { E0 }
    FSceneScaleX: Single;                      { E4 }
    FSceneScaleY: Single;                      { E8 }
    procedure SetUpSkyDomeBand(Value: TXSkyDomeBand);
    procedure SetDownSkyDomeBand(Value: TXSkyDomeBand);
    procedure SetDateTimeManager(Value: TXDateTimeManager);
    procedure SetColorTableInterface(Value: TXColorTableInterface);
    function HasOwnProjection: Boolean;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;   { slot 30 }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;          { slot 90 }
    { 0x0058D048: applies the own perspective (focal length / scene scale) }
    procedure Sub_0058D048(var rci: TRenderContextInfo);
    { 0x0058DB94: resets the sky dome to the default sky }
    procedure Sub_0058DB94;
    { 0x0058DD30: resets the band geometry and the projection }
    procedure Sub_0058DD30;
    { 0x0058DE58: loads a sky dome description file }
    procedure Sub_0058DE58(const AFileName: String);
    { 0x0058DEC4: loads a sky dome description from a stream (parser format) }
    procedure Sub_0058DEC4(Stream: TStream);
    { 0x0058E1FC: reads the binary sky dome state }
    procedure Sub_0058E1FC(Stream: TStream);
    { 0x0058E460: writes the binary sky dome state }
    procedure Sub_0058E460(Stream: TStream);
  published
    property Visible: Boolean read FVisible write FVisible;
    property Active: Boolean read FActive write FActive;
    property UpSkyDomeBand: TXSkyDomeBand read FUpSkyDomeBand write SetUpSkyDomeBand;
    property DownSkyDomeBand: TXSkyDomeBand read FDownSkyDomeBand write SetDownSkyDomeBand;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write SetColorTableInterface;
    property Stars: TXStars read FStars;
    property FileName: String read FFileName;
    property MaterialLibraryFileName: String read FMaterialLibraryFileName;
    property ScaleFactor: TOSWCoordinates read FScaleFactor;
    property BlendLibMaterial: TOSWLibMaterial read FBlendLibMaterial write FBlendLibMaterial;
    property BlendAlpha: Single read FBlendAlpha write FBlendAlpha;
    property BlendMode: Boolean read FBlendMode write FBlendMode;
    property FocalLength: Single read FFocalLength write FFocalLength;
    property SceneScaleX: Single read FSceneScaleX write FSceneScaleX;
    property SceneScaleY: Single read FSceneScaleY write FSceneScaleY;
  end;

const
  { 0x008F708C: the names of the camera invariance modes (parser value 'CamInvarianceMode') }
  G008F708C: array[TOSWCameraInvarianceMode] of AnsiString = ('cimNone', 'cimPosition', 'cimOrientation');

implementation

uses OSWOpenGL, OSWXOpenGL, OSWGeometry, OSWState, OSWApplicationFileIO, ValueReader;

const
  c2PI: Extended = 6.283185307179586477;         { 0x0058C520 / 0x0058C854 / 0x0058CAB4 }
  cWhiteColor: TVector = (1, 1, 1, 1);           { 0x008F590C }
  cBlueColor: TVector = (0, 0, 1, 1);            { 0x008F598C }
  cXYZHmgVector: TVector = (1, 1, 1, 0);         { 0x008F4A8C }
  { the game passes state ordinal $17 (stClipPlane0 of OSWState, GL_CLIP_PLANE0) where this unit saves/disables
    the clip plane around the dome }

{ ors the low byte of an object style set with Bits (the game sets style bits by their byte value) }
function StyleOr(const Styles: TOSWObjectStyles; Bits: Byte): TOSWObjectStyles;
begin
  Result := Styles;
  PByte(@Result)^ := PByte(@Result)^ or Bits;
end;

function StateCache(var rci: TRenderContextInfo): TOSWStateCache; inline;
begin
  Result := TOSWStateCache(rci.GLStates);
end;

{ ---------------------------------- TXSkyDomeBand ---------------------------------- }

constructor TXSkyDomeBand.Create;
begin
  inherited Create;
  FStartColor := TOSWColor.Create(nil);
  FStartColor.Initialize(cBlueColor);
  FStopColor := TOSWColor.Create(nil);
  FStopColor.Initialize(cBlueColor);
  FSlices := 16;
  FStacks := 4;
end;

destructor TXSkyDomeBand.Destroy;
begin
  FStartColor.Free;
  FStopColor.Free;
  inherited Destroy;
end;

procedure TXSkyDomeBand.Sub_0058C294(Source: TXSkyDomeBand);
begin
  if Source = nil then
    Exit;
  FStartAngleUV := Source.FStartAngleUV;
  FStopAngleUV := Source.FStopAngleUV;
  FStartAngle := Source.FStartAngle;
  FStopAngle := Source.FStopAngle;
  FStartColor.Assign(Source.FStartColor);
  FStopColor.Assign(Source.FStopColor);
  FSlices := Source.FSlices;
  FStacks := Source.FStacks;
end;

procedure TXSkyDomeBand.Sub_0058C530(var rci: TRenderContextInfo);

  { 0x0058C2DC: one stack of the band (a fan at the poles, a quad strip elsewhere) }
  procedure Sub_0058C2DC(const ColStart, ColStop: TVector; Start, Stop: Single);
  var
    F: Single;
    I: Integer;
    C1, C2: Single;
    V1, V2: TVector;
  begin
    V1[3] := 1;
    if Start = -90 then
    begin
      glBegin(GL_TRIANGLE_FAN);
      glColor4fv(@ColStart);
      glVertex3f(0, -1, 0);
      F := c2PI / FSlices;
      OSWGeometry.Sub_004A6634(OSWGeometry.Sub_004A64E4(Stop), V1[1], C1);
      glColor4fv(@ColStop);
      for I := 0 to FSlices do
      begin
        OSWGeometry.Sub_004A6644(I * F, C1, V1[2], V1[0]);
        glVertex4fv(@V1);
      end;
      glEnd;
    end
    else if Stop = 90 then
    begin
      glBegin(GL_TRIANGLE_FAN);
      glColor4fv(@ColStop);
      glVertex3f(0, 1, 0);
      F := c2PI / FSlices;
      OSWGeometry.Sub_004A6634(OSWGeometry.Sub_004A64E4(Start), V1[1], C1);
      glColor4fv(@ColStart);
      for I := 0 to FSlices do
      begin
        OSWGeometry.Sub_004A6644(I * F, C1, V1[2], V1[0]);
        glVertex4fv(@V1);
      end;
      glEnd;
    end
    else
    begin
      V2[3] := 1;
      glBegin(GL_QUAD_STRIP);
      F := c2PI / FSlices;
      OSWGeometry.Sub_004A6634(OSWGeometry.Sub_004A64E4(Start), V1[1], C1);
      OSWGeometry.Sub_004A6634(OSWGeometry.Sub_004A64E4(Stop), V2[1], C2);
      for I := 0 to FSlices do
      begin
        OSWGeometry.Sub_004A6644(I * F, C1, V1[2], V1[0]);
        glColor4fv(@ColStart);
        glVertex4fv(@V1);
        OSWGeometry.Sub_004A6644(I * F, C2, V2[2], V2[0]);
        glColor4fv(@ColStop);
        glVertex4fv(@V2);
      end;
      glEnd;
    end;
  end;

var
  I: Integer;
  F1, F2: Single;
begin
  if FStartAngle <> FStopAngle then
    for I := 0 to FStacks - 1 do
    begin
      F1 := I / FStacks;
      F2 := (I + 1) / FStacks;
      Sub_0058C2DC(OSWGeometry.Sub_004A2DB0(FStartColor.Color, FStopColor.Color, F1),
        OSWGeometry.Sub_004A2DB0(FStartColor.Color, FStopColor.Color, F2),
        OSWGeometry.Sub_004A2B6C(FStartAngle, FStopAngle, F1),
        OSWGeometry.Sub_004A2B6C(FStartAngle, FStopAngle, F2));
    end;
end;

procedure TXSkyDomeBand.Sub_0058C864(var rci: TRenderContextInfo; Alpha: Single);

  { 0x0058C610: one stack of the band (the same geometry as 0x0058C2DC) }
  procedure Sub_0058C610(const ColStart, ColStop: TVector; Start, Stop: Single);
  var
    F: Single;
    I: Integer;
    C1, C2: Single;
    V1, V2: TVector;
  begin
    V1[3] := 1;
    if Start = -90 then
    begin
      glBegin(GL_TRIANGLE_FAN);
      glColor4fv(@ColStart);
      glVertex3f(0, -1, 0);
      F := c2PI / FSlices;
      OSWGeometry.Sub_004A6634(OSWGeometry.Sub_004A64E4(Stop), V1[1], C1);
      glColor4fv(@ColStop);
      for I := 0 to FSlices do
      begin
        OSWGeometry.Sub_004A6644(I * F, C1, V1[2], V1[0]);
        glVertex4fv(@V1);
      end;
      glEnd;
    end
    else if Stop = 90 then
    begin
      glBegin(GL_TRIANGLE_FAN);
      glColor4fv(@ColStop);
      glVertex3f(0, 1, 0);
      F := c2PI / FSlices;
      OSWGeometry.Sub_004A6634(OSWGeometry.Sub_004A64E4(Start), V1[1], C1);
      glColor4fv(@ColStart);
      for I := 0 to FSlices do
      begin
        OSWGeometry.Sub_004A6644(I * F, C1, V1[2], V1[0]);
        glVertex4fv(@V1);
      end;
      glEnd;
    end
    else
    begin
      V2[3] := 1;
      glBegin(GL_QUAD_STRIP);
      F := c2PI / FSlices;
      OSWGeometry.Sub_004A6634(OSWGeometry.Sub_004A64E4(Start), V1[1], C1);
      OSWGeometry.Sub_004A6634(OSWGeometry.Sub_004A64E4(Stop), V2[1], C2);
      for I := 0 to FSlices do
      begin
        OSWGeometry.Sub_004A6644(I * F, C1, V1[2], V1[0]);
        glColor4fv(@ColStart);
        glVertex4fv(@V1);
        OSWGeometry.Sub_004A6644(I * F, C2, V2[2], V2[0]);
        glColor4fv(@ColStop);
        glVertex4fv(@V2);
      end;
      glEnd;
    end;
  end;

var
  I: Integer;
  F1, F2: Single;
  C1, C2: TVector;
begin
  if FStartAngle <> FStopAngle then
    for I := 0 to FStacks - 1 do
    begin
      F1 := I / FStacks;
      F2 := (I + 1) / FStacks;
      C1 := FStartColor.Color;
      C2 := FStopColor.Color;
      C1[3] := Alpha;
      C2[3] := Alpha;
      Sub_0058C610(OSWGeometry.Sub_004A2DB0(C1, C2, F1), OSWGeometry.Sub_004A2DB0(C1, C2, F2),
        OSWGeometry.Sub_004A2B6C(FStartAngle, FStopAngle, F1),
        OSWGeometry.Sub_004A2B6C(FStartAngle, FStopAngle, F2));
    end;
end;

procedure TXSkyDomeBand.Sub_0058CAC8(var rci: TRenderContextInfo);
var
  I: Integer;
  F1, F2: Single;
  SinUV1, SinUV2: Single;

  { 0x0058C964: one textured stack of the band (quad strip; t from the sine of the UV angles) }
  procedure Sub_0058C964(Start, Stop: Single);
  var
    F: Single;
    J: Integer;
    C1, C2: Single;
    V1, V2: TVector;
  begin
    V1[3] := 1;
    V2[3] := 1;
    glBegin(GL_QUAD_STRIP);
    F := c2PI / FSlices;
    OSWGeometry.Sub_004A6634(OSWGeometry.Sub_004A64E4(Start), V1[1], C1);
    OSWGeometry.Sub_004A6634(OSWGeometry.Sub_004A64E4(Stop), V2[1], C2);
    for J := 0 to FSlices do
    begin
      OSWGeometry.Sub_004A6644(J * F, C1, V1[2], V1[0]);
      xglTexCoord2f((J * F) / c2PI, SinUV1 / 2 + 0.5);
      glVertex4fv(@V1);
      OSWGeometry.Sub_004A6644(J * F, C2, V2[2], V2[0]);
      xglTexCoord2f((J * F) / c2PI, SinUV2 / 2 + 0.5);
      glVertex4fv(@V2);
    end;
    glEnd;
  end;

begin
  if FStartAngle <> FStopAngle then
    for I := 0 to FStacks - 1 do
    begin
      F1 := I / FStacks;
      F2 := (I + 1) / FStacks;
      SinUV1 := Sin(OSWGeometry.Sub_004A64E4(OSWGeometry.Sub_004A2B6C(FStartAngleUV, FStopAngleUV, F1)));
      SinUV2 := Sin(OSWGeometry.Sub_004A64E4(OSWGeometry.Sub_004A2B6C(FStartAngleUV, FStopAngleUV, F2)));
      Sub_0058C964(OSWGeometry.Sub_004A2B6C(FStartAngle, FStopAngle, F1),
        OSWGeometry.Sub_004A2B6C(FStartAngle, FStopAngle, F2));
    end;
end;

procedure TXSkyDomeBand.SetStartAngle(Value: Single);
begin
  FStartAngle := OSWGeometry.Sub_004A6E64(Value, -90, 90);
  if FStartAngle > FStopAngle then
    FStopAngle := FStartAngle;
end;

procedure TXSkyDomeBand.SetStartColor(Value: TOSWColor);
begin
  FStartColor.Assign(Value);
end;

procedure TXSkyDomeBand.SetStopAngle(Value: Single);
begin
  FStopAngle := OSWGeometry.Sub_004A6E64(Value, -90, 90);
  if FStopAngle < FStartAngle then
    FStartAngle := FStopAngle;
end;

procedure TXSkyDomeBand.SetStopColor(Value: TOSWColor);
begin
  FStopColor.Assign(Value);
end;

procedure TXSkyDomeBand.SetSlices(Value: Integer);
begin
  if Value < 3 then
    FSlices := 3
  else
    FSlices := Value;
end;

procedure TXSkyDomeBand.SetStacks(Value: Integer);
begin
  if Value < 1 then
    FStacks := 1
  else
    FStacks := Value;
end;

function TXSkyDomeBand.Sub_0058CC60(Parser: TOSWParserStruct): Boolean;
var
  N: Integer;
  F: Single;
  V: TVector;
begin
  Result := False;
  if Parser = nil then
    Exit;
  if Parser.Sub_00895F10(F, 'startangle') then
    SetStartAngle(F);
  if Parser.Sub_00895F10(F, 'stopangle') then
    SetStopAngle(F);
  if Parser.Sub_0089667C(V, 'startcolor', 4) then
    FStartColor.SetColor(V);
  if Parser.Sub_0089667C(V, 'stopcolor', 4) then
    FStopColor.SetColor(V);
  if Parser.Sub_00895E58(N, 'slices') then
    SetSlices(N);
  if Parser.Sub_00895E58(N, 'stacks') then
    SetStacks(N);
  if Parser.Sub_00895F10(F, 'startangleuv') then
    FStartAngleUV := F;
  if Parser.Sub_00895F10(F, 'stopangleuv') then
    FStopAngleUV := F;
  Result := True;
end;

{ ---------------------------------- TXSkyDome ---------------------------------- }

constructor TXSkyDome.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  CamInvarianceMode := cimPosition;
  { the game ors the style byte with 9 (osDirectDraw and the style of ordinal 3) }
  ObjectStyle := StyleOr(ObjectStyle, 9);
  FVisible := False;
  FActive := False;
  FDateTimeManager := nil;
  FColorTableInterface := nil;
  FUpSkyDomeBand := TXSkyDomeBand.Create;
  FDownSkyDomeBand := TXSkyDomeBand.Create;
  FStars := TXStars.Create;
  FFileName := '';
  FMaterialLibraryFileName := '';
  Material.MaterialLibrary := TOSWMaterialLibrary.Create(nil);
  FScaleFactor := TOSWCoordinates.Create(nil);
  FScaleFactor.Sub_00890D00(PAffineVector(@cXYZHmgVector)^);
  FBlendLibMaterial := nil;
  FBlendAlpha := 0;
  FBlendMode := False;
  FFocalLength := 0;
  FSceneScaleX := 0;
  FSceneScaleY := 0;
end;

destructor TXSkyDome.Destroy;
begin
  FUpSkyDomeBand.Free;
  FDownSkyDomeBand.Free;
  FStars.Free;
  Material.MaterialLibrary.Free;
  FScaleFactor.Free;
  inherited Destroy;
end;

procedure TXSkyDome.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  if FActive then
  begin
    if FColorTableInterface <> nil then
    begin
      FUpSkyDomeBand.FStartColor.SetColor(FColorTableInterface.Sub_00588490);
      FUpSkyDomeBand.FStopColor.SetColor(FColorTableInterface.Sub_00588638);
      FDownSkyDomeBand.FStartColor.SetColor(FColorTableInterface.Sub_00588490);
      FDownSkyDomeBand.FStopColor.SetColor(FColorTableInterface.Sub_00588490);
    end;
    FStars.Sub_0058B434;
    inherited Sub_00890850(ProgressTime);
  end;
end;

procedure TXSkyDome.Sub_0058D048(var rci: TRenderContextInfo);
var
  Focal, ScaleX, ScaleY: Single;
  Viewport: TRectangle;
  Camera: TOSWCamera;
begin
  if FFocalLength <> 0 then
    Focal := FFocalLength
  else
    Focal := TOSWScene(rci.scene).CurrentGLCamera.FocalLength;
  if (FSceneScaleX <> 0) and (FSceneScaleY <> 0) then
  begin
    ScaleX := FSceneScaleX;
    ScaleY := FSceneScaleY;
  end
  else
  begin
    Camera := TOSWScene(rci.scene).CurrentGLCamera;
    ScaleX := Camera.SceneScaleX;
    ScaleY := Camera.SceneScaleY;
  end;
  Viewport.Left := 0;
  Viewport.Top := 0;
  Viewport.Width := rci.viewPortSize.cx;
  Viewport.Height := rci.viewPortSize.cy;
  TOSWScene(rci.scene).CurrentGLCamera.Sub_004CD798(Viewport, Viewport.Width, Viewport.Height, 96,
    Focal, ScaleX, ScaleY);
end;

function TXSkyDome.HasOwnProjection: Boolean;
begin
  Result := (FFocalLength <> 0) or ((FSceneScaleX <> 0) and (FSceneScaleY <> 0));
end;

procedure TXSkyDome.Sub_004C9A0C(var rci: TRenderContextInfo);
var
  S: Single;
  LightingWas, DepthTestWas, FogWas, CullFaceWas, ScissorWas, BlendWas: Boolean;
  DepthMaskWas: Boolean;
  BlendSrcWas, BlendDstWas: TBlendFunction;
  ColorMaterialFaceWas, ColorMaterialModeWas: Cardinal;
  Diffuse, CurrentColor: TVector;

  procedure PushOwnProjection;
  begin
    if HasOwnProjection then
    begin
      glMatrixMode(GL_PROJECTION);
      glPushMatrix;
      glLoadIdentity;
      Sub_0058D048(rci);
      glMatrixMode(GL_MODELVIEW);
    end;
  end;

  procedure PopOwnProjection;
  begin
    if HasOwnProjection then
    begin
      glMatrixMode(GL_PROJECTION);
      glPopMatrix;
      glMatrixMode(GL_MODELVIEW);
    end;
  end;

  procedure ScaleToScene;
  var
    Camera: TOSWCamera;
  begin
    Camera := Scene.CurrentGLCamera;
    S := (Camera.NearPlane + Camera.DepthOfView) * 0.9;
    glScalef(S * FScaleFactor.X, S * FScaleFactor.Y, S * FScaleFactor.Z);
  end;

begin
  if not FVisible then
    Exit;
  if Material.LibMaterial <> nil then
  begin
    PushOwnProjection;
    glPushMatrix;
    DepthTestWas := StateCache(rci).Sub_StateEnabled(stDepthTest);
    ScissorWas := StateCache(rci).Sub_StateEnabled(stClipPlane0);
    DepthMaskWas := StateCache(rci).DepthWriteMask;
    StateCache(rci).Sub_0088EFE8(stDepthTest);
    StateCache(rci).Sub_0088EFE8(stClipPlane0);
    StateCache(rci).Sub_0088FAF8(False);
    ScaleToScene;
    Material.Sub_004EF810(rci);
    FUpSkyDomeBand.Sub_0058CAC8(rci);
    FDownSkyDomeBand.Sub_0058CAC8(rci);
    Material.Sub_004EFAFC(rci);
    FStars.Sub_0058B4A8(rci);
    StateCache(rci).Sub_0088FAF8(DepthMaskWas);
    StateCache(rci).Sub_0088F0E0(stClipPlane0, ScissorWas);
    StateCache(rci).Sub_0088F0E0(stDepthTest, DepthTestWas);
    glPopMatrix;
    PopOwnProjection;
  end
  else
  begin
    PushOwnProjection;
    glPushMatrix;
    LightingWas := StateCache(rci).Sub_StateEnabled(stLighting);
    DepthTestWas := StateCache(rci).Sub_StateEnabled(stDepthTest);
    FogWas := StateCache(rci).Sub_StateEnabled(stFog);
    CullFaceWas := StateCache(rci).Sub_StateEnabled(stCullFace);
    ScissorWas := StateCache(rci).Sub_StateEnabled(stClipPlane0);
    DepthMaskWas := StateCache(rci).DepthWriteMask;
    StateCache(rci).Sub_0088EFE8(stLighting);
    StateCache(rci).Sub_0088EFE8(stDepthTest);
    StateCache(rci).Sub_0088EFE8(stFog);
    StateCache(rci).Sub_0088EFE8(stCullFace);
    StateCache(rci).Sub_0088EFE8(stClipPlane0);
    StateCache(rci).Sub_0088FAF8(False);
    ScaleToScene;
    FUpSkyDomeBand.Sub_0058C530(rci);
    FDownSkyDomeBand.Sub_0058C530(rci);
    FStars.Sub_0058B4A8(rci);
    StateCache(rci).Sub_0088FAF8(DepthMaskWas);
    StateCache(rci).Sub_0088F0E0(stClipPlane0, ScissorWas);
    StateCache(rci).Sub_0088F0E0(stCullFace, CullFaceWas);
    StateCache(rci).Sub_0088F0E0(stFog, FogWas);
    StateCache(rci).Sub_0088F0E0(stDepthTest, DepthTestWas);
    StateCache(rci).Sub_0088F0E0(stLighting, LightingWas);
    glPopMatrix;
    PopOwnProjection;
  end;

  if not FBlendMode then
    Exit;
  if FBlendLibMaterial <> nil then
  begin
    PushOwnProjection;
    glPushMatrix;
    DepthTestWas := StateCache(rci).Sub_StateEnabled(stDepthTest);
    ScissorWas := StateCache(rci).Sub_StateEnabled(stClipPlane0);
    DepthMaskWas := StateCache(rci).DepthWriteMask;
    BlendWas := StateCache(rci).Sub_StateEnabled(stBlend);
    BlendSrcWas := StateCache(rci).BlendSrc;
    BlendDstWas := StateCache(rci).BlendDst;
    ColorMaterialFaceWas := StateCache(rci).ColorMaterialFace;
    ColorMaterialModeWas := StateCache(rci).ColorMaterialMode;
    glGetFloatv(GL_CURRENT_COLOR, @CurrentColor);
    StateCache(rci).Sub_0088EFE8(stDepthTest);
    StateCache(rci).Sub_0088EFE8(stClipPlane0);
    StateCache(rci).Sub_0088FAF8(False);
    ScaleToScene;
    FBlendLibMaterial.Sub_004F00DC(rci);
    StateCache(rci).Sub_0088EF90(stBlend);
    StateCache(rci).Sub_0088FB78(6, 7);
    StateCache(rci).Sub_0088FC8C(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
    Diffuse := FBlendLibMaterial.Material.FrontProperties.Diffuse.Color;
    Diffuse[3] := FBlendAlpha;
    glColor4fv(@Diffuse);
    FUpSkyDomeBand.Sub_0058CAC8(rci);
    FDownSkyDomeBand.Sub_0058CAC8(rci);
    StateCache(rci).Sub_0088F0E0(stBlend, BlendWas);
    FBlendLibMaterial.Sub_004F025C(rci);
    FStars.Sub_0058B4A8(rci);
    glColor4fv(@CurrentColor);
    StateCache(rci).Sub_0088FC8C(ColorMaterialFaceWas, ColorMaterialModeWas);
    StateCache(rci).Sub_0088F0E0(stBlend, BlendWas);
    StateCache(rci).Sub_0088FB78(BlendSrcWas, BlendDstWas);
    StateCache(rci).Sub_0088FAF8(DepthMaskWas);
    StateCache(rci).Sub_0088F0E0(stClipPlane0, ScissorWas);
    StateCache(rci).Sub_0088F0E0(stDepthTest, DepthTestWas);
    glPopMatrix;
    PopOwnProjection;
  end
  else if Material.LibMaterial <> nil then
  begin
    PushOwnProjection;
    glPushMatrix;
    LightingWas := StateCache(rci).Sub_StateEnabled(stLighting);
    DepthTestWas := StateCache(rci).Sub_StateEnabled(stDepthTest);
    FogWas := StateCache(rci).Sub_StateEnabled(stFog);
    CullFaceWas := StateCache(rci).Sub_StateEnabled(stCullFace);
    ScissorWas := StateCache(rci).Sub_StateEnabled(stClipPlane0);
    DepthMaskWas := StateCache(rci).DepthWriteMask;
    BlendWas := StateCache(rci).Sub_StateEnabled(stBlend);
    BlendSrcWas := StateCache(rci).BlendSrc;
    BlendDstWas := StateCache(rci).BlendDst;
    ColorMaterialFaceWas := StateCache(rci).ColorMaterialFace;
    ColorMaterialModeWas := StateCache(rci).ColorMaterialMode;
    StateCache(rci).Sub_0088EFE8(stLighting);
    StateCache(rci).Sub_0088EFE8(stDepthTest);
    StateCache(rci).Sub_0088EFE8(stFog);
    StateCache(rci).Sub_0088EFE8(stCullFace);
    StateCache(rci).Sub_0088EFE8(stClipPlane0);
    StateCache(rci).Sub_0088FAF8(False);
    ScaleToScene;
    StateCache(rci).Sub_0088EF90(stBlend);
    StateCache(rci).Sub_0088FB78(6, 7);
    StateCache(rci).Sub_0088FC8C(GL_FRONT_AND_BACK, GL_AMBIENT_AND_DIFFUSE);
    FUpSkyDomeBand.Sub_0058C864(rci, FBlendAlpha);
    FDownSkyDomeBand.Sub_0058C864(rci, FBlendAlpha);
    FStars.Sub_0058B4A8(rci);
    StateCache(rci).Sub_0088FC8C(ColorMaterialFaceWas, ColorMaterialModeWas);
    StateCache(rci).Sub_0088F0E0(stBlend, BlendWas);
    StateCache(rci).Sub_0088FB78(BlendSrcWas, BlendDstWas);
    StateCache(rci).Sub_0088FAF8(DepthMaskWas);
    StateCache(rci).Sub_0088F0E0(stClipPlane0, ScissorWas);
    StateCache(rci).Sub_0088F0E0(stCullFace, CullFaceWas);
    StateCache(rci).Sub_0088F0E0(stFog, FogWas);
    StateCache(rci).Sub_0088F0E0(stDepthTest, DepthTestWas);
    StateCache(rci).Sub_0088F0E0(stLighting, LightingWas);
    glPopMatrix;
    PopOwnProjection;
  end;
end;

procedure TXSkyDome.Assign(Source: TPersistent);
var
  Src: TXSkyDome;
begin
  if Source is TXSkyDome then
  begin
    Src := TXSkyDome(Source);
    FVisible := Src.FVisible;
    FActive := Src.FActive;
    SetDateTimeManager(Src.FDateTimeManager);
    SetColorTableInterface(Src.FColorTableInterface);
    FUpSkyDomeBand.Sub_0058C294(Src.FUpSkyDomeBand);
    FDownSkyDomeBand.Sub_0058C294(Src.FDownSkyDomeBand);
    FStars.Sub_0058B3D4;
    FFileName := Src.FFileName;
    FMaterialLibraryFileName := Src.FMaterialLibraryFileName;
    FScaleFactor.Sub_00890D00(Src.FScaleFactor.Sub_00890D28);
    FBlendLibMaterial := Src.FBlendLibMaterial;
    FBlendAlpha := Src.FBlendAlpha;
    FBlendMode := Src.FBlendMode;
    FFocalLength := Src.FFocalLength;
    FSceneScaleX := Src.FSceneScaleX;
    FSceneScaleY := Src.FSceneScaleY;
    CamInvarianceMode := Src.CamInvarianceMode;
  end;
end;

procedure TXSkyDome.Sub_0058DB94;
begin
  FVisible := True;
  FActive := True;
  FUpSkyDomeBand.SetStartAngle(0);
  FUpSkyDomeBand.FStartColor.Initialize(cWhiteColor);
  FUpSkyDomeBand.SetStopAngle(90);
  FUpSkyDomeBand.FStopColor.Initialize(cBlueColor);
  FUpSkyDomeBand.SetSlices(16);
  FUpSkyDomeBand.SetStacks(4);
  FUpSkyDomeBand.FStartAngleUV := 256;
  FUpSkyDomeBand.FStopAngleUV := 90;
  FDownSkyDomeBand.SetStartAngle(-35);
  FDownSkyDomeBand.FStartColor.Initialize(cBlueColor);
  FDownSkyDomeBand.SetStopAngle(0);
  FDownSkyDomeBand.FStopColor.Initialize(cWhiteColor);
  FDownSkyDomeBand.SetSlices(16);
  FDownSkyDomeBand.SetStacks(4);
  FDownSkyDomeBand.FStartAngleUV := 270;
  FDownSkyDomeBand.FStopAngleUV := 256;
  FStars.Sub_0058B3D4;
  FFileName := '';
  FMaterialLibraryFileName := '';
  Material.MaterialLibrary.Materials.Clear;
  FScaleFactor.Sub_00890D00(OSWGeometry.Sub_004A2144(1, 0.8, 1));
  FFocalLength := 0;
  FSceneScaleX := 0;
  FSceneScaleY := 0;
  CamInvarianceMode := cimPosition;
  FBlendLibMaterial := nil;
  FBlendAlpha := 0;
  FBlendMode := False;
end;

procedure TXSkyDome.Sub_0058DD30;
begin
  FUpSkyDomeBand.SetStartAngle(0);
  FUpSkyDomeBand.SetStopAngle(90);
  FUpSkyDomeBand.SetSlices(16);
  FUpSkyDomeBand.SetStacks(4);
  FUpSkyDomeBand.FStartAngleUV := 256;
  FUpSkyDomeBand.FStopAngleUV := 90;
  FDownSkyDomeBand.SetStartAngle(-35);
  FDownSkyDomeBand.SetStopAngle(0);
  FDownSkyDomeBand.SetSlices(16);
  FDownSkyDomeBand.SetStacks(4);
  FDownSkyDomeBand.FStartAngleUV := 270;
  FDownSkyDomeBand.FStopAngleUV := 256;
  FScaleFactor.Sub_00890D00(OSWGeometry.Sub_004A2144(1, 0.8, 1));
  FFocalLength := 0;
  FSceneScaleX := 0;
  FSceneScaleY := 0;
  CamInvarianceMode := cimPosition;
end;

procedure TXSkyDome.SetUpSkyDomeBand(Value: TXSkyDomeBand);
begin
  FUpSkyDomeBand.Sub_0058C294(Value);
end;

procedure TXSkyDome.SetDownSkyDomeBand(Value: TXSkyDomeBand);
begin
  FDownSkyDomeBand.Sub_0058C294(Value);
end;

procedure TXSkyDome.SetDateTimeManager(Value: TXDateTimeManager);
begin
  FDateTimeManager := Value;
  FStars.DateTimeManager := Value;
end;

procedure TXSkyDome.SetColorTableInterface(Value: TXColorTableInterface);
begin
  FColorTableInterface := Value;
end;

procedure TXSkyDome.Sub_0058DE58(const AFileName: String);
var
  Stream: TStream;
begin
  if OSWApplicationFileIO.Sub_004C3618(AFileName) then
  begin
    Stream := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
    try
      Sub_0058DEC4(Stream);
      FFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXSkyDome.Sub_0058DEC4(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  S, ModeName: AnsiString;
  B: Boolean;
  F: Single;
  V: TAffineVector;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Root := Parser.Sub_008990A4(0);
  if Root <> nil then
  begin
    if Root.Sub_00895F6C(S, 'materiallibrary.loadfromfile') and OSWApplicationFileIO.Sub_004C3618(S) then
    begin
      FMaterialLibraryFileName := S;
      Material.MaterialLibrary.Sub_004F1A78(FMaterialLibraryFileName);
    end;
    if Root.Sub_00895F6C(S, 'libmaterialname') then
      Material.LibMaterialName := S;
    if Root.Sub_00895DFC(B, 'visible') then
      FVisible := B;
    if Root.Sub_00895DFC(B, 'active') then
      FActive := B;
    if Root.Sub_00895F6C(S, 'stars.loadfromfile') and OSWApplicationFileIO.Sub_004C3618(S) then
      FStars.Sub_0058B820(S);
    FUpSkyDomeBand.Sub_0058CC60(Root.Sub_008959F8('upskydomeband'));
    FDownSkyDomeBand.Sub_0058CC60(Root.Sub_008959F8('downskydomeband'));
    if Root.Sub_008977B8(@V, 'ScaleFactor', 3) then
      FScaleFactor.Sub_00890D00(V);
    if Root.Sub_00895F10(F, 'FocalLength') then
      FFocalLength := F;
    if Root.Sub_00895F10(F, 'SceneScaleX') then
      FSceneScaleX := F;
    if Root.Sub_00895F10(F, 'SceneScaleY') then
      FSceneScaleY := F;
    ModeName := Root.Sub_00896BAC('CamInvarianceMode', '');
    CamInvarianceMode := TOSWCameraInvarianceMode(OSWSerializer.Sub_00895358(G008F708C, ModeName, 1));
  end;
  Parser.Free;
end;

{ The binary state: Visible, Active (1 byte each); for the up band then the down band: StartAngle,
  StopAngle (Single), StartColor red, green, blue (Single), Slices, Stacks (32-bit); the stars; the
  library material name (32-bit length + characters). The stop colours are not stored. }
procedure TXSkyDome.Sub_0058E1FC(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  Count: LongInt;
  Name: AnsiString;

  procedure ReadBand(Band: TXSkyDomeBand);
  begin
    Stream.Read(Value, 4);
    Band.SetStartAngle(Value);
    Stream.Read(Value, 4);
    Band.SetStopAngle(Value);
    Stream.Read(Value, 4);
    Band.FStartColor.Red := Value;
    Stream.Read(Value, 4);
    Band.FStartColor.Green := Value;
    Stream.Read(Value, 4);
    Band.FStartColor.Blue := Value;
    Stream.Read(Count, 4);
    Band.SetSlices(Count);
    Stream.Read(Count, 4);
    Band.SetStacks(Count);
  end;

begin
  if Stream = nil then
    Exit;
  Stream.Read(Flag, 1);
  FVisible := Flag;
  Stream.Read(Flag, 1);
  FActive := Flag;
  ReadBand(FUpSkyDomeBand);
  ReadBand(FDownSkyDomeBand);
  FStars.Sub_0058BA1C(Stream);
  Name := ValueReader.Sub_00846A44(Stream);
  Material.LibMaterialName := Name;
end;

procedure TXSkyDome.Sub_0058E460(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  Count: LongInt;
  Name: AnsiString;

  procedure WriteBand(Band: TXSkyDomeBand);
  begin
    Value := Band.FStartAngle;
    Stream.Write(Value, 4);
    Value := Band.FStopAngle;
    Stream.Write(Value, 4);
    Value := Band.FStartColor.Color[0];
    Stream.Write(Value, 4);
    Value := Band.FStartColor.Color[1];
    Stream.Write(Value, 4);
    Value := Band.FStartColor.Color[2];
    Stream.Write(Value, 4);
    Count := Band.FSlices;
    Stream.Write(Count, 4);
    Count := Band.FStacks;
    Stream.Write(Count, 4);
  end;

begin
  if Stream = nil then
    Exit;
  Flag := FVisible;
  Stream.Write(Flag, 1);
  Flag := FActive;
  Stream.Write(Flag, 1);
  WriteBand(FUpSkyDomeBand);
  WriteBand(FDownSkyDomeBand);
  FStars.Sub_0058BB1C(Stream);
  Name := Material.LibMaterialName;
  ValueReader.Sub_00846A88(Stream, Name);
end;

{ The unit initialization and finalization of the game only count the unit init counter (and finalize
  the camera invariance mode names). }

end.

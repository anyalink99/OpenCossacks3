unit XEnvironment;

{$I oc3.inc}

{ Port of the native unit XEnvironment (0x0059D064..0x005A1ACC): TXEnvironment (VMT 0x59CAC8, parent
  OSWScene.TOSWBaseSceneObject, instance size 0x104). It owns the date/time manager, the colour table
  interface, the sky dome, the air, the clouds block, the lens flares, the moon, the light source and
  particle cube managers, and moves sun/moon/lights/fog every frame. There is no type skeleton for this
  unit: the interface follows the published RTTI (field offsets of the property getters) and the installed
  code of decomp/game-g/cossacks.exe; bodies are from this repository's decomp/ recovery carriers, checked
  against the disassembly. Native 32-bit offsets are given as comments.
  Virtual slots: $2C Create 0x59D074, $30 DoProgress 0x59D2D8, $98 DoRender 0x59DE20.
  Binary state (Sub_0059E674 read / Sub_0059E890 write; saves): Visible, Active (1 byte each),
  LensFlareSunriseHour, LensFlareDawnHour (Word), LensFlareOrbitRadius, ZOffset, Angle (4 bytes each),
  MoonSunriseHour, MoonDawnHour (Word), MoonOrbitRadius, ZOffset, Angle (4 bytes each), then the blocks of
  the date/time manager, sky dome, air, clouds, lens flares (Sub_0059FA88), moon (Sub_005A164C), light
  sources, and the lens flare file name (32-bit length + characters). }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWMisc, OSWScene, OSWTexture, OSWLensFlare, XDateTimeManager,
  XColorTable, XSkyDome, XAir, XClouds, XLightSourceManager, XSedimentInterface, XHorizonRender,
  XLightPatterns;

type
  TXEnvironment = class(TOSWBaseSceneObject)
  public { t5c: sky dome and lens flares read by XProject }
    FVisibleA0: Boolean;                         { A0 published Visible }
    FActiveA1: Boolean;                          { A1 published Active }
    FDateTimeManager: TXDateTimeManager;         { A4 }
    FColorTableInterface: TXColorTableInterface; { A8 }
    FSkyDome: TXSkyDome;                         { AC }
    FAir: TXAir;                                 { B0 }
    FCloudsBlock: TXCloudsBlock;                 { B4 }
    FLensFlare: TOSWLensFlare;                   { B8 }
    FTexturedLensFlare: TOSWTextureLensFlare;    { BC }
    FMoon: TOSWTextureLensFlare;                 { C0 }
    FLightSourceManager: TXLightSourceManager;   { C4 }
    FParticleCubeManager: TXParticleCubeManager; { C8 }
    FHorizonRender: TXHorizonRender;             { CC }
    FLensFlareSunriseHour: Word;                 { D0 }
    FLensFlareDawnHour: Word;                    { D2 }
    FLensFlareOrbitRadius: Single;               { D4 }
    FLensFlareZOffset: Single;                   { D8 }
    FLensFlareAngle: Single;                     { DC }
    FMoonSunriseHour: Word;                      { E0 }
    FMoonDawnHour: Word;                         { E2 }
    FMoonOrbitRadius: Single;                    { E4 }
    FMoonZOffset: Single;                        { E8 }
    FMoonAngle: Single;                          { EC }
    FFileName: AnsiString;                       { F0 }
    FLensFlareFileName: AnsiString;              { F4 }
    FMoonFileName: AnsiString;                   { F8 }
    FBackLightLerpFactor: Single;                { FC }
    FLightPatterns: TXLightPatterns;             { 100 }
  public
    constructor Create(AOwner: TComponent); override;                               { 0x59D074 }
    destructor Destroy; override;                                                   { 0x59D244 }
    procedure SetLightPatterns(Value: TXLightPatterns);                             { 0x59D064 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;            { 0x59D2D8 DoProgress }
    procedure Sub_0059D330;                                                         { per-frame sun/moon/light/fog update }
    procedure Sub_0059DD34(var rci: TRenderContextInfo);                           { render the lens flares and the moon }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 0x59DE20 DoRender }
    procedure Sub_0059DE7C(LensFlareData: TXLensFlareData);                        { apply loaded lens flare data }
    procedure Sub_0059DEBC(Value: Boolean);                                        { blend the lens flares between two patterns }
    procedure Sub_0059DF54;                                                         { reset }
    function GetLensFlareTextured: Boolean;                                         { 0x59E024 }
    procedure SetLensFlareTextured(Value: Boolean);                                 { 0x59E038 }
    procedure Sub_0059E068(const AFileName: AnsiString);                           { LoadFromFile }
    procedure Sub_0059E0D4(Stream: TStream);                                       { LoadFromStream (description) }
    procedure Sub_0059E674(Stream: TStream);                                       { read the binary state }
    procedure Sub_0059E890(Stream: TStream);                                       { write the binary state }
    procedure Sub_0059EA68(const AFileName: AnsiString);                           { load the lens flare file }
    procedure Sub_0059EAD4(Stream: TStream);                                       { lens flare description }
    procedure Sub_0059FA88(Stream: TStream);                                       { read the lens flare block }
    procedure Sub_005A07E8(Stream: TStream);                                       { write the lens flare block }
    procedure Sub_005A1404(const AFileName: AnsiString);                           { load the moon file }
    procedure Sub_005A1470(Stream: TStream);                                       { moon description }
    procedure Sub_005A164C(Stream: TStream);                                       { read the moon block }
    procedure Sub_005A16EC(Stream: TStream);                                       { write the moon block }
    function Sub_005A193C(SunriseHour, SunriseMinute, SunriseSecond, DawnHour, DawnMinute,
      DawnSecond: Word; ZOffset, Angle: Single): TVector;                          { orbit direction at the current time }
    function Sub_005A1A1C: Word;                                                   { current hour (blended) }
    procedure Sub_0059D064(Value: TXLightPatterns); inline;
    function Sub_0059E024: Boolean; inline;
    procedure Sub_0059E038(Value: Boolean); inline;
  published
    property Active: Boolean read FActiveA1 write FActiveA1;
    property Visible: Boolean read FVisibleA0 write FVisibleA0;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager;
    property SkyDome: TXSkyDome read FSkyDome;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface;
    property Air: TXAir read FAir;
    property CloudsBlock: TXCloudsBlock read FCloudsBlock;
    property LensFlare: TOSWLensFlare read FLensFlare;
    property TexturedLensFlare: TOSWTextureLensFlare read FTexturedLensFlare;
    property Moon: TOSWTextureLensFlare read FMoon;
    property LightSourceManager: TXLightSourceManager read FLightSourceManager;
    property ParticleCubeManager: TXParticleCubeManager read FParticleCubeManager write FParticleCubeManager;
    property HorizonRender: TXHorizonRender read FHorizonRender write FHorizonRender;
    property LensFlareTextured: Boolean read GetLensFlareTextured write SetLensFlareTextured;
    property LensFlareSunriseHour: Word read FLensFlareSunriseHour write FLensFlareSunriseHour;
    property LensFlareDawnHour: Word read FLensFlareDawnHour write FLensFlareDawnHour;
    property LensFlareOrbitRadius: Single read FLensFlareOrbitRadius write FLensFlareOrbitRadius;
    property LensFlareZOffset: Single read FLensFlareZOffset write FLensFlareZOffset;
    property LensFlareAngle: Single read FLensFlareAngle write FLensFlareAngle;
    property MoonSunriseHour: Word read FMoonSunriseHour write FMoonSunriseHour;
    property MoonDawnHour: Word read FMoonDawnHour write FMoonDawnHour;
    property MoonOrbitRadius: Single read FMoonOrbitRadius write FMoonOrbitRadius;
    property MoonZOffset: Single read FMoonZOffset write FMoonZOffset;
    property MoonAngle: Single read FMoonAngle write FMoonAngle;
    property FileName: AnsiString read FFileName;
    property LensFlareFileName: AnsiString read FLensFlareFileName;
    property MoonFileName: AnsiString read FMoonFileName;
    property BackLightLerpFactor: Single read FBackLightLerpFactor;
    property LightPatterns: TXLightPatterns read FLightPatterns write SetLightPatterns;
  end;

implementation

uses
  Math, OSWGeometry, OSWOpenGL, OSWSerializer, OSWApplicationFileIO, ValueReader, XCamera, XHeightField,
  XTerrainData, XMaterialLibraryInterface;

const
  cPiSingle: Single = 3.14159265358979;        { 0x40490FDB }
  cSecondsPerDay: Single = 86400;              { 0x005A1928 }
  cOneSingle: Single = 1;                      { 0x005A192C }
  cOneTwentyFourth: Extended = 1 / 24;         { 0x005A1930 }
  cTwoSingle: Single = 2;                      { 0x0059DD30 }

{ TXEnvironment }

{ 0x59D064 }
procedure TXEnvironment.SetLightPatterns(Value: TXLightPatterns);
begin
  FLightPatterns := Value;
  FColorTableInterface.LightPatterns := Value;
end;

procedure TXEnvironment.Sub_0059D064(Value: TXLightPatterns);
begin
  SetLightPatterns(Value);
end;

{ 0x59D074 }
constructor TXEnvironment.Create(AOwner: TComponent);
begin
  inherited Create(nil);                       // the native passes no owner (xor edx, edx)
  FObjectStyle := [osDirectDraw];              { byte at 0x59D240 = 1 }
  FDateTimeManager := TXDateTimeManager.Create;
  XDateTimeManager.Sub_00873688(FDateTimeManager);
  FColorTableInterface := TXColorTableInterface.Create;
  FColorTableInterface.DateTimeManager := FDateTimeManager;
  FSkyDome := TXSkyDome(Sub_004C9EE4(TXSkyDome));
  FSkyDome.DateTimeManager := FDateTimeManager;
  FSkyDome.ColorTableInterface := FColorTableInterface;
  FAir := TXAir.Create;
  FAir.Sub_0058EACC(FDateTimeManager);
  FCloudsBlock := TXCloudsBlock(Sub_004C9EE4(TXCloudsBlock));
  FCloudsBlock.Air := FAir;
  FCloudsBlock.DateTimeManager := FDateTimeManager;
  FCloudsBlock.ColorTableInterface := FColorTableInterface;
  FMoon := TOSWTextureLensFlare(Sub_004C9EE4(TOSWTextureLensFlare));
  FMoon.AutoZTest := False;
  FLensFlare := TOSWLensFlare(Sub_004C9EE4(TOSWLensFlare));
  FLensFlare.Visible := True;
  FTexturedLensFlare := TOSWTextureLensFlare(Sub_004C9EE4(TOSWTextureLensFlare));
  FTexturedLensFlare.Visible := False;
  FTexturedLensFlare.AutoZTest := False;
  FLightSourceManager := TXLightSourceManager.Create(FScene);
  FParticleCubeManager := TXParticleCubeManager.Create;
  FDirection.Sub_00890CD0(Sub_004A2224(-1, 0, 0));
  FLightPatterns := nil;
  Sub_0059DF54;
end;

{ 0x59D244 }
destructor TXEnvironment.Destroy;
begin
  FDateTimeManager.Free;
  FSkyDome.Free;
  FColorTableInterface.Free;
  FAir.Free;
  FCloudsBlock.Free;
  FLensFlare.Free;
  FTexturedLensFlare.Free;
  FMoon.Free;
  FLightSourceManager.Free;
  FParticleCubeManager.Free;
  inherited Destroy;
end;

{ 0x59D2D8 }
procedure TXEnvironment.Sub_00890850(const ProgressTime: TProgressTimes);
var
  DeltaTime: Double;
begin
  if not FActiveA1 then Exit;
  if FScene.CurrentBuffer = nil then Exit;
  if FDateTimeManager <> nil then
    FDateTimeManager.Sub_00872D5C(ProgressTime);
  if FAir <> nil then
    FAir.Sub_0058E7C0(ProgressTime);
  if FLightPatterns <> nil then
  begin
    // PORT: the native passes the address of ProgressTime (deltaTime is its first field); the routine only reads it
    DeltaTime := ProgressTime.deltaTime;
    FLightPatterns.Sub_007EAB5C(DeltaTime);
  end;
  inherited Sub_00890850(ProgressTime);
end;

{ 0x59D330 }
procedure TXEnvironment.Sub_0059D330;
var
  T1, CamPos, MoonPos, FlarePos, FlareAbs, D, E, F, T3, T4, CamPos2, Dir: TVector;
  Aff, Aff2: TAffineVector;
  S0, S4, V8, VC, V10, S14, S18, S1C, S20, S24, S28, FogEndBase: Single;
  MaxExt: Extended;
  L: TOSWLightSource;
  SkyMat: TOSWMaterial;
  BlendLib: TOSWLibMaterial;
  HR: TXHorizonRender;
  HF: TXHeightField;
  Fog: TOSWFogEnvironment;
  Cam: TOSWCamera;
  LP: TXLightPatterns;
  W, H: Integer;
begin
  if FColorTableInterface = nil then Exit;
  if FScene = nil then Exit;
  if FScene.CurrentBuffer = nil then Exit;
  if FDateTimeManager = nil then Exit;
  if FLightSourceManager = nil then Exit;

  T1 := FColorTableInterface.Sub_00588988;
  FScene.CurrentBuffer.FAmbientColor.Sub_004E9A90(T1);

  { moon position }
  if FLightSourceManager.Sub_00592B18 <> nil then
    MoonPos := FLightSourceManager.Sub_00592B18.Sub_004CA428
  else
  begin
    T1 := Sub_005A193C(FMoonSunriseHour, 0, 0, FMoonDawnHour, 0, 0, FMoonZOffset, FMoonAngle);
    MoonPos := Sub_004A36CC(T1, FMoonOrbitRadius);
  end;
  CamPos := FScene.CurrentGLCamera.Sub_004CA428;
  T1 := Sub_004A238C(MoonPos, CamPos);
  FMoon.Sub_004CA444(T1);

  { lens flare (sun) position }
  if FLightSourceManager.Sub_00592AE0 <> nil then
    FlarePos := FLightSourceManager.Sub_00592AE0.Sub_004CA428
  else
  begin
    T1 := Sub_005A193C(FLensFlareSunriseHour, 0, 0, FLensFlareDawnHour, 0, 0, FLensFlareZOffset, FLensFlareAngle);
    FlarePos := Sub_004A36CC(T1, FLensFlareOrbitRadius);
  end;
  T1 := FScene.CurrentGLCamera.Sub_004CA428;
  FlareAbs := Sub_004A238C(FlarePos, T1);
  FLensFlare.Sub_004CA444(FlareAbs);
  FTexturedLensFlare.Sub_004CA444(FlareAbs);

  { main light: sun colours by day, moon colours by night }
  L := FLightSourceManager.Sub_00592A6C;
  if L <> nil then
  begin
    if (Sub_005A1A1C >= FLensFlareSunriseHour) and (Sub_005A1A1C < FLensFlareDawnHour) then
    begin
      if FLightSourceManager.Attached then
        L.Sub_004CA444(FlarePos);
      T1 := FColorTableInterface.Sub_00588E80;
      L.Ambient.Sub_004E9A90(T1);
      T1 := FColorTableInterface.Sub_0058901C;
      L.Diffuse.Sub_004E9A90(T1);
      T1 := FColorTableInterface.Sub_005891C4;
      L.Specular.Sub_004E9A90(T1);
    end;
    if (Sub_005A1A1C >= FMoonSunriseHour) or (Sub_005A1A1C < FMoonDawnHour) then
    begin
      if FLightSourceManager.Attached then
        L.Sub_004CA444(MoonPos);
      T1 := FColorTableInterface.Sub_00589360;
      L.Ambient.Sub_004E9A90(T1);
      T1 := FColorTableInterface.Sub_005894FC;
      L.Diffuse.Sub_004E9A90(T1);
      T1 := FColorTableInterface.Sub_005896A4;
      L.Specular.Sub_004E9A90(T1);
    end;
    if Ord(L.LightStyle) = 2 then
    begin
      T1 := L.Sub_004CA428;
      L.SpotDirection.Sub_00890CD0(T1);
    end;
  end;

  { fog colours (front D, back E): sky material, optionally blended to the pattern's material }
  SkyMat := FSkyDome.Material;
  LP := FLightPatterns;
  BlendLib := FSkyDome.BlendLibMaterial;
  if (SkyMat.FLibMaterial <> nil) and (SkyMat.FLibMaterial.FTag = 1) then
  begin
    if (LP <> nil) and FSkyDome.BlendMode and (BlendLib <> nil) and (BlendLib.FTag = 1) then
    begin
      D := Sub_004A2DB0(SkyMat.FLibMaterial.FMaterial.FFrontProperties.Ambient.FColor,
        BlendLib.FMaterial.FFrontProperties.Ambient.FColor, LP.BlendToPatternLerp);
      T3 := FSkyDome.BlendLibMaterial.FMaterial.dep_004EF108.Ambient.FColor;
      E := Sub_004A2DB0(FSkyDome.Material.FLibMaterial.FMaterial.dep_004EF108.Ambient.FColor, T3,
        FLightPatterns.BlendToPatternLerp);
    end
    else
    begin
      D := FColorTableInterface.Sub_0058A9E8(SkyMat.FLibMaterial.FMaterial.FFrontProperties.Ambient.FColor);
      E := FColorTableInterface.Sub_0058AAD8(FSkyDome.Material.FLibMaterial.FMaterial.dep_004EF108.Ambient.FColor);
    end;
  end
  else if (FLightPatterns <> nil) and FSkyDome.BlendMode and (FSkyDome.BlendLibMaterial <> nil) and
    (FSkyDome.BlendLibMaterial.FTag = 1) then
  begin
    T1 := FColorTableInterface.Sub_0058ABC8;
    D := Sub_004A2DB0(T1, FSkyDome.BlendLibMaterial.FMaterial.FFrontProperties.Ambient.FColor,
      FLightPatterns.BlendToPatternLerp);
    T1 := FColorTableInterface.Sub_0058AC98;
    E := Sub_004A2DB0(T1, FSkyDome.BlendLibMaterial.FMaterial.dep_004EF108.Ambient.FColor,
      FLightPatterns.BlendToPatternLerp);
  end
  else
  begin
    D := FColorTableInterface.Sub_005887E0;
    E := FColorTableInterface.Sub_0058A3A0;
  end;

  { fog distances and mode }
  HR := FHorizonRender;
  Fog := FScene.CurrentBuffer.FFogEnvironment;
  if (HR <> nil) and HR.Enabled then
  begin
    Fog.FogStart := FColorTableInterface.Sub_00589E40;
    if FHorizonRender.FogCorrecting then
    begin
      HF := FHorizonRender.HeightField;
      H := HF.Data.FHeight;
      W := FHorizonRender.HeightField.Data.FWidth;
      MaxExt := Max(W, H);
      FScene.CurrentBuffer.FFogEnvironment.FogEnd := FColorTableInterface.Sub_0058A0C8 * MaxExt;
    end
    else
    begin
      FogEndBase := FColorTableInterface.Sub_00589BB8;
      FScene.CurrentBuffer.FFogEnvironment.FogEnd := FColorTableInterface.Sub_0058A0C8 * FogEndBase;
    end;
    if FColorTableInterface.Sub_0058A010 <> Byte(FScene.CurrentBuffer.FFogEnvironment.FogMode) then
      FScene.CurrentBuffer.FFogEnvironment.FogMode := TFogMode(FColorTableInterface.Sub_0058A010);
  end
  else
  begin
    Fog.FogStart := FColorTableInterface.Sub_005899E8;
    FogEndBase := FColorTableInterface.Sub_00589BB8;
    FScene.CurrentBuffer.FFogEnvironment.FogEnd := FColorTableInterface.Sub_0058A0C8 * FogEndBase;
    if FColorTableInterface.Sub_00589D88 <> Byte(FScene.CurrentBuffer.FFogEnvironment.FogMode) then
      FScene.CurrentBuffer.FFogEnvironment.FogMode := TFogMode(FColorTableInterface.Sub_00589D88);
  end;

  { back light: how far the camera looks towards the sun }
  CamPos2 := FScene.CurrentGLCamera.Sub_004CA428;
  Dir := FScene.CurrentGLCamera.FLastDirection;
  T1 := FLensFlare.Sub_004CA428;
  Sub_004A21A0(Aff, T1);
  Aff2 := Sub_004A2504(Aff, PAffineVector(@CamPos2)^);
  Aff2[1] := 0;
  S4 := Sub_004A31FC(Aff2);
  Dir[3] := 0;
  Sub_004A3418(Dir);
  S0 := Sub_004A2A08(Dir, Aff2);
  FBackLightLerpFactor := (S0 + S4) / (S4 * cTwoSingle);
  F := Sub_004A2DB0(E, D, FBackLightLerpFactor);
  F[3] := FColorTableInterface.Sub_0058A234 * F[3];
  T3 := FColorTableInterface.Sub_00588B30;
  T4 := FColorTableInterface.Sub_0058A548;
  FCloudsBlock.FFogColor := Sub_004A2DB0(T4, T3, FBackLightLerpFactor);
  FScene.CurrentBuffer.FFogEnvironment.FogColor.Sub_004E9A90(F);

  { dynamic fog of the game camera }
  Cam := FScene.CurrentGLCamera;
  if not (Cam is TXCamera) then Exit;
  if not TXCamera(Cam).DynFogDepth then Exit;
  TXCamera(Cam).Sub_007AE320(True, @V8, VC, V10);
  Fog := FScene.CurrentBuffer.FFogEnvironment;
  S14 := Fog.FogStart;
  S1C := Fog.FogEnd;
  S24 := Fog.FogColor.FColor[3];
  Cam := FScene.CurrentGLCamera;
  S18 := S14 * TXCamera(Cam).DynFogStart;
  S20 := S1C * TXCamera(Cam).DynFogEnd;
  S28 := S24 * TXCamera(Cam).DynFogDensity;
  Fog.FogStart := Sub_004A2B6C(S14, S18, V10);
  Fog.FogEnd := Sub_004A2B6C(S1C, S20, V10);
  if Fog.FogStart > Fog.FogEnd then
    Fog.FogEnd := Fog.FogStart;
  Fog.FogColor.Alpha := Sub_004A2B6C(S24, S28, V10);
end;

{ 0x59DD34 }
procedure TXEnvironment.Sub_0059DD34(var rci: TRenderContextInfo);
begin
  if not FVisibleA0 then Exit;
  if FTexturedLensFlare.FVisible then
  begin
    glMatrixMode(GL_MODELVIEW);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FTexturedLensFlare.Sub_004CA154));
    FTexturedLensFlare.Sub_00582914(rci);
    glMatrixMode(GL_MODELVIEW);
    glPopMatrix;
  end
  else if FLensFlare.FVisible then
  begin
    glMatrixMode(GL_MODELVIEW);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FLensFlare.Sub_004CA154));
    FLensFlare.Sub_005811EC(rci);
    glMatrixMode(GL_MODELVIEW);
    glPopMatrix;
  end;
  if not FMoon.FVisible then Exit;
  // PORT: the native pops the matrix of the moon without pushing it (kept as in the game)
  glMatrixMode(GL_MODELVIEW);
  glMultMatrixf(PGLfloat(FMoon.Sub_004CA154));
  FMoon.Sub_00582914(rci);
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
end;

{ 0x59DE20 }
procedure TXEnvironment.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  if FActiveA1 and (FScene <> nil) and (FScene.CurrentBuffer <> nil) then
  begin
    FScene.Sub_004CFEF4;
    Sub_0059D330;
    FScene.Sub_004CFEF8;
  end;
  if FVisibleA0 then
    inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
end;

{ 0x59DE7C }
procedure TXEnvironment.Sub_0059DE7C(LensFlareData: TXLensFlareData);
begin
  if not LensFlareData.Sub_007E79C0 then Exit;
  FLensFlare.Assign(LensFlareData.LensFlare);
  FTexturedLensFlare.Assign(LensFlareData.TexturedLensFlare);
  FLensFlareFileName := LensFlareData.FileName;
end;

{ 0x59DEBC }
procedure TXEnvironment.Sub_0059DEBC(Value: Boolean);
var
  A, B: TXLensFlareData;
  LP: TXLightPatterns;
begin
  if FLightPatterns = nil then Exit;
  if not FLightPatterns.Sub_007EB634 then Exit;
  A := FLightPatterns.LensFlareDataList.Sub_007E8A44(FLensFlareFileName);
  LP := FLightPatterns;
  B := LP.LensFlareDataList.Sub_007E8A44(LP.BlendToPattern.LensFlareFile);
  if (A = nil) or (B = nil) then Exit;
  FLensFlare.Sub_005806FC(A.LensFlare, B.LensFlare, FLightPatterns.BlendToPatternLerp);
  FTexturedLensFlare.Sub_00583D7C(A.TexturedLensFlare, B.TexturedLensFlare, FLightPatterns.BlendToPatternLerp, Value);
end;

{ 0x59DF54 }
procedure TXEnvironment.Sub_0059DF54;
begin
  VisibilityCulling := vcNone;
  FVisibleA0 := True;
  FActiveA1 := True;
  FLensFlareSunriseHour := 7;
  FLensFlareDawnHour := 20;
  FLensFlareOrbitRadius := 100;
  FMoonSunriseHour := 20;
  FMoonDawnHour := 7;
  FMoonOrbitRadius := 100;
  if FColorTableInterface <> nil then
    FColorTableInterface.Sub_0058829C;
  if FDateTimeManager <> nil then
    FDateTimeManager.Sub_00872DE4;
  if FSkyDome <> nil then
    FSkyDome.Sub_0058DB94;
  if FAir <> nil then
    FAir.Sub_0058EA3C;
  if FCloudsBlock <> nil then
    FCloudsBlock.Sub_00590E00;
  if FLightSourceManager <> nil then
  begin
    FLightSourceManager.SetScene(FScene);
    FLightSourceManager.Sub_00592BB4;
  end;
  FFileName := '';
  FBackLightLerpFactor := 0;
end;

{ 0x59E024 }
function TXEnvironment.GetLensFlareTextured: Boolean;
begin
  if FTexturedLensFlare <> nil then
    Result := FTexturedLensFlare.FVisible
  else
    Result := False;
end;

function TXEnvironment.Sub_0059E024: Boolean;
begin
  Result := GetLensFlareTextured;
end;

{ 0x59E038 }
procedure TXEnvironment.SetLensFlareTextured(Value: Boolean);
begin
  if FTexturedLensFlare <> nil then
    FTexturedLensFlare.Visible := Value;
  if FLensFlare <> nil then
    FLensFlare.Visible := Boolean(Byte(Value) xor 1);
end;

procedure TXEnvironment.Sub_0059E038(Value: Boolean);
begin
  SetLensFlareTextured(Value);
end;

{ 0x59E068 }
procedure TXEnvironment.Sub_0059E068(const AFileName: AnsiString);
var
  Stream: TStream;
begin
  if OSWApplicationFileIO.Sub_004C3618(AFileName) then
  begin
    Stream := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
    try
      Sub_0059E0D4(Stream);
      FFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x59E0D4 }
procedure TXEnvironment.Sub_0059E0D4(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  B: Boolean;
  I: Integer;
  F: Single;
  S: AnsiString;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Root := Parser.Sub_008990A4(0);
  if Root <> nil then
  begin
    B := True;
    Root.Sub_00895DFC(B, 'visible');
    FVisibleA0 := B;
    B := True;
    Root.Sub_00895DFC(B, 'active');
    FActiveA1 := B;
    I := 7;
    Root.Sub_00895E58(I, 'lensflaresunrisehour');
    FLensFlareSunriseHour := Word(I);
    I := 20;
    Root.Sub_00895E58(I, 'lensflaredawnhour');
    FLensFlareDawnHour := Word(I);
    F := 100;
    Root.Sub_00895F10(F, 'lensflareorbitradius');
    FLensFlareOrbitRadius := F;
    I := 7;
    Root.Sub_00895E58(I, 'moonsunrisehour');
    FMoonSunriseHour := Word(I);
    I := 20;
    Root.Sub_00895E58(I, 'moondawnhour');
    FMoonDawnHour := Word(I);
    F := 100;
    Root.Sub_00895F10(F, 'moonorbitradius');
    FMoonOrbitRadius := F;
    S := '';
    Root.Sub_00895F6C(S, 'datetimemanager.loadfromfile');
    if S <> '' then
      FDateTimeManager.Sub_0087329C(S);
    S := '';
    Root.Sub_00895F6C(S, 'colortableinterface.loadfromfile');
    if S <> '' then
      FColorTableInterface.Sub_0058A85C(S);
    S := '';
    Root.Sub_00895F6C(S, 'skydome.loadfromfile');
    if S <> '' then
      FSkyDome.Sub_0058DE58(S);
    S := '';
    Root.Sub_00895F6C(S, 'air.loadfromfile');
    if S <> '' then
      FAir.Sub_0058ED08(S);
    S := '';
    Root.Sub_00895F6C(S, 'cloudsblock.loadfromfile');
    if S <> '' then
      FCloudsBlock.Sub_00591BD0(S);
    S := '';
    Root.Sub_00895F6C(S, 'lensflare.loadfromfile');
    if S <> '' then
      Sub_0059EA68(S);
    S := '';
    Root.Sub_00895F6C(S, 'moon.loadfromfile');
    if S <> '' then
      Sub_005A1404(S);
    S := '';
    Root.Sub_00895F6C(S, 'lightsourcemanager.loadfromfile');
    if S <> '' then
      FLightSourceManager.Sub_00592BF8(S);
    S := '';
    Root.Sub_00895F6C(S, 'particlecubemanager.loadfromfile');
    if S <> '' then
      FParticleCubeManager.Sub_00596EDC(S);
    S := '';
    Root.Sub_00895F6C(S, 'particlecubemanager.materiallibraryinterface.loadfromfile');
    if S <> '' then
      FParticleCubeManager.MaterialLibraryInterface.Sub_00870B7C(S);
    B := False;
    Root.Sub_00895DFC(B, 'lensflaretextured');
    SetLensFlareTextured(B);
  end;
  Parser.Free;
end;

{ 0x59E674 }
procedure TXEnvironment.Sub_0059E674(Stream: TStream);
var
  B: Boolean;
  W: Word;
  C: Cardinal;
  S: AnsiString;
begin
  if Stream = nil then Exit;
  if FScene <> nil then
    FScene.Sub_004CFEF4;
  Stream.Read(B, 1);
  FVisibleA0 := B;
  Stream.Read(B, 1);
  FActiveA1 := B;
  Stream.Read(W, 2);
  FLensFlareSunriseHour := W;
  Stream.Read(W, 2);
  FLensFlareDawnHour := W;
  Stream.Read(C, 4);
  PCardinal(@FLensFlareOrbitRadius)^ := C;
  Stream.Read(C, 4);
  PCardinal(@FLensFlareZOffset)^ := C;
  Stream.Read(C, 4);
  PCardinal(@FLensFlareAngle)^ := C;
  Stream.Read(W, 2);
  FMoonSunriseHour := W;
  Stream.Read(W, 2);
  FMoonDawnHour := W;
  Stream.Read(C, 4);
  PCardinal(@FMoonOrbitRadius)^ := C;
  Stream.Read(C, 4);
  PCardinal(@FMoonZOffset)^ := C;
  Stream.Read(C, 4);
  PCardinal(@FMoonAngle)^ := C;
  if FDateTimeManager <> nil then
    FDateTimeManager.Sub_008734D8(Stream);
  if FSkyDome <> nil then
    FSkyDome.Sub_0058E1FC(Stream);
  if FAir <> nil then
    FAir.Sub_0058F034(Stream);
  if FCloudsBlock <> nil then
    FCloudsBlock.Sub_00591FFC(Stream);
  if FLensFlare <> nil then
    Sub_0059FA88(Stream);
  if FMoon <> nil then
    Sub_005A164C(Stream);
  if FLightSourceManager <> nil then
    FLightSourceManager.Sub_00592CC4(Stream);
  S := ValueReader.Sub_00846A44(Stream);
  Sub_0059EA68(S);
  if FScene <> nil then
    FScene.Sub_004CFEF8;
end;

{ 0x59E890 }
procedure TXEnvironment.Sub_0059E890(Stream: TStream);
var
  B: Boolean;
  W: Word;
  C: Cardinal;
begin
  if Stream = nil then Exit;
  B := FVisibleA0;
  Stream.Write(B, 1);
  B := FActiveA1;
  Stream.Write(B, 1);
  W := FLensFlareSunriseHour;
  Stream.Write(W, 2);
  W := FLensFlareDawnHour;
  Stream.Write(W, 2);
  C := PCardinal(@FLensFlareOrbitRadius)^;
  Stream.Write(C, 4);
  C := PCardinal(@FLensFlareZOffset)^;
  Stream.Write(C, 4);
  C := PCardinal(@FLensFlareAngle)^;
  Stream.Write(C, 4);
  W := FMoonSunriseHour;
  Stream.Write(W, 2);
  W := FMoonDawnHour;
  Stream.Write(W, 2);
  C := PCardinal(@FMoonOrbitRadius)^;
  Stream.Write(C, 4);
  C := PCardinal(@FMoonZOffset)^;
  Stream.Write(C, 4);
  C := PCardinal(@FMoonAngle)^;
  Stream.Write(C, 4);
  if FDateTimeManager <> nil then
    FDateTimeManager.Sub_008735B0(Stream);
  if FSkyDome <> nil then
    FSkyDome.Sub_0058E460(Stream);
  if FAir <> nil then
    FAir.Sub_0058F2C4(Stream);
  if FCloudsBlock <> nil then
    FCloudsBlock.Sub_0059216C(Stream);
  if FLensFlare <> nil then
    Sub_005A07E8(Stream);
  if FMoon <> nil then
    Sub_005A16EC(Stream);
  if FLightSourceManager <> nil then
    FLightSourceManager.Sub_005930A8(Stream);
  ValueReader.Sub_00846A88(Stream, FLensFlareFileName);
end;

{ 0x59EA68 }
procedure TXEnvironment.Sub_0059EA68(const AFileName: AnsiString);
var
  Stream: TStream;
begin
  if OSWApplicationFileIO.Sub_004C3618(AFileName) then
  begin
    Stream := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
    try
      Sub_0059EAD4(Stream);
      FLensFlareFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x59EAD4 }
procedure TXEnvironment.Sub_0059EAD4(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
  Elements: TFlareElements;
  T: TOSWTextureLensFlare;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Root := Parser.Sub_008990A4(0);
  if Root <> nil then
  begin
    FLensFlare.Size := Root.Sub_00896A8C('size', 50);
    FLensFlare.Seed := Root.Sub_00896A8C('seed', 50);
    FLensFlare.Squeeze := Root.Sub_00896B1C('squeeze', 1);
    FLensFlare.NumStreaks := Root.Sub_00896A8C('numstreaks', 4);
    FLensFlare.StreakWidth := Root.Sub_00896B1C('streakwidth', 1);
    FLensFlare.StreakAngle := Root.Sub_00896B1C('streakangle', 0);
    FLensFlare.NumSecs := Root.Sub_00896A8C('numsecs', 4);
    FLensFlare.Resolution := Root.Sub_00896A8C('resolution', 640);
    FLensFlare.AutoZTest := Root.Sub_008967B4('autoztest', True);
    FLensFlare.FlareIsNotOccluded := Root.Sub_008967B4('flareisnotoccluded', True);
    Elements := [];
    Node := Root.Sub_008959F8('flareelement');
    if Node <> nil then
    begin
      if Node.Sub_008967B4('feGlow', False) then
        Elements := Elements + [feGlow];
      if Node.Sub_008967B4('feRing', False) then
        Elements := Elements + [feRing];
      if Node.Sub_008967B4('feStreaks', False) then
        Elements := Elements + [feStreaks];
      if Node.Sub_008967B4('feRays', False) then
        Elements := Elements + [feRays];
      if Node.Sub_008967B4('feSecondaries', False) then
        Elements := Elements + [feSecondaries];
    end;
    FLensFlare.Elements := Elements;
    FLensFlare.Dynamic := Root.Sub_008967B4('dynamic', True);
    FLensFlare.Visible := Root.Sub_008967B4('visible', True);
    FLensFlare.GlowGradient.Sub_00580284(Root.Sub_008959F8('glowgradient'));
    FLensFlare.RingGradient.Sub_00580284(Root.Sub_008959F8('ringgradient'));
    FLensFlare.StreaksGradient.Sub_00580284(Root.Sub_008959F8('streaksgradient'));
    FLensFlare.RaysGradient.Sub_00580284(Root.Sub_008959F8('raysgradient'));
    FLensFlare.SecondariesGradient.Sub_00580284(Root.Sub_008959F8('secondariesgradient'));
    T := FTexturedLensFlare;
    T.Size := Root.Sub_00896A8C('texturedsize', 50);
    T.Seed := Root.Sub_00896A8C('texturedseed', 50);
    T.NumSecs := Root.Sub_00896A8C('texturednumsecs', 4);
    T.AutoZTest := Root.Sub_008967B4('texturedautoztest', True);
    T.Visible := Root.Sub_008967B4('texturedvisible', True);
    T.ImgGlow.Sub_004ED970(Root.Sub_008959F8('imgglow'));
    T.ImgGlowSec.Sub_004ED970(Root.Sub_008959F8('imgglowsec'));
    T.ImgRays.Sub_004ED970(Root.Sub_008959F8('imgrays'));
    T.ImgSecondaries.Sub_004ED970(Root.Sub_008959F8('imgsecondaries'));
    T.ImgSec0.Sub_004ED970(Root.Sub_008959F8('imgsec0'));
    T.ImgSec1.Sub_004ED970(Root.Sub_008959F8('imgsec1'));
    T.ImgSec2.Sub_004ED970(Root.Sub_008959F8('imgsec2'));
    T.ImgSec3.Sub_004ED970(Root.Sub_008959F8('imgsec3'));
    T.ImgSec4.Sub_004ED970(Root.Sub_008959F8('imgsec4'));
    T.ImgSec5.Sub_004ED970(Root.Sub_008959F8('imgsec5'));
    T.GlowScaleX := Root.Sub_00896B1C('GlowScaleX', 1);
    T.GlowScaleY := Root.Sub_00896B1C('GlowScaleY', 1);
    T.GlowSecScaleX := Root.Sub_00896B1C('GlowSecScaleX', 1);
    T.GlowSecScaleY := Root.Sub_00896B1C('GlowSecScaleY', 1);
    T.RaysScaleX := Root.Sub_00896B1C('RaysScaleX', 1);
    T.RaysScaleY := Root.Sub_00896B1C('RaysScaleY', 1);
    T.RingScaleX := Root.Sub_00896B1C('RingScaleX', 1);
    T.RingScaleY := Root.Sub_00896B1C('RingScaleY', 1);
    T.RingMulX := Root.Sub_00896B1C('RingMulX', 1.1);
    T.RingMulY := Root.Sub_00896B1C('RingMulY', 1.1);
    T.SecondariesScaleX := Root.Sub_00896B1C('SecondariesScaleX', 1);
    T.SecondariesScaleY := Root.Sub_00896B1C('SecondariesScaleY', 1);
    T.Sec0ScaleX := Root.Sub_00896B1C('Sec0ScaleX', 1);
    T.Sec0ScaleY := Root.Sub_00896B1C('Sec0ScaleY', 1);
    T.Sec0MulX := Root.Sub_00896B1C('Sec0MulX', 1.15);
    T.Sec0MulY := Root.Sub_00896B1C('Sec0MulY', 1.15);
    T.Sec1ScaleX := Root.Sub_00896B1C('Sec1ScaleX', 1);
    T.Sec1ScaleY := Root.Sub_00896B1C('Sec1ScaleY', 1);
    T.Sec1MulX := Root.Sub_00896B1C('Sec1MulX', 1.2);
    T.Sec1MulY := Root.Sub_00896B1C('Sec1MulY', 1.2);
    T.Sec2ScaleX := Root.Sub_00896B1C('Sec2ScaleX', 1);
    T.Sec2ScaleY := Root.Sub_00896B1C('Sec2ScaleY', 1);
    T.Sec2MulX := Root.Sub_00896B1C('Sec2MulX', 1.25);
    T.Sec2MulY := Root.Sub_00896B1C('Sec2MulY', 1.25);
    T.Sec3ScaleX := Root.Sub_00896B1C('Sec3ScaleX', 1);
    T.Sec3ScaleY := Root.Sub_00896B1C('Sec3ScaleY', 1);
    T.Sec3MulX := Root.Sub_00896B1C('Sec3MulX', 1.3);
    T.Sec3MulY := Root.Sub_00896B1C('Sec3MulY', 1.3);
    T.Sec4ScaleX := Root.Sub_00896B1C('Sec4ScaleX', 1);
    T.Sec4ScaleY := Root.Sub_00896B1C('Sec4ScaleY', 1);
    T.Sec4MulX := Root.Sub_00896B1C('Sec4MulX', 1.35);
    T.Sec4MulY := Root.Sub_00896B1C('Sec4MulY', 1.35);
    T.Sec5ScaleX := Root.Sub_00896B1C('Sec5ScaleX', 1);
    T.Sec5ScaleY := Root.Sub_00896B1C('Sec5ScaleY', 1);
    T.Sec5MulX := Root.Sub_00896B1C('Sec5MulX', 1.4);
    T.Sec5MulY := Root.Sub_00896B1C('Sec5MulY', 1.4);
    T.InterpTime := Root.Sub_00896A8C('InterpolationTime', 300);
    T.OffsetX := Root.Sub_00896B1C('OffsetX', 0);
    T.OffsetY := Root.Sub_00896B1C('OffsetY', 0);
    SetLensFlareTextured(Root.Sub_008967B4('lensflaretextured', True));
  end;
  Parser.Free;
end;

{ The lens flare block of the binary state: the flare (Size, Seed, Squeeze, NumStreaks, StreakWidth, NumSecs,
  Resolution: 4 bytes each; AutoZTest, FlareIsNotOccluded, the five element flags, Dynamic, Visible: 1 byte
  each; from/to colours of the glow, ring, streaks, rays and secondaries gradients: 4 Singles each), the
  textured flare (Size, Seed, NumSecs; AutoZTest, Visible; 36 scale/multiplier Singles), LensFlareTextured
  (1 byte) and the textured interpolation time (4 bytes). }

{ 0x59FA88 }
procedure TXEnvironment.Sub_0059FA88(Stream: TStream);
var
  B: Boolean;
  I: LongInt;
  F: Single;

  procedure ReadColor(Color: TOSWColor);
  begin
    Stream.Read(F, 4);
    Color.Red := F;
    Stream.Read(F, 4);
    Color.Green := F;
    Stream.Read(F, 4);
    Color.Blue := F;
    Stream.Read(F, 4);
    Color.Alpha := F;
  end;

  procedure ReadGradient(G: TOSWFlareGradient);
  begin
    ReadColor(G.FromColor);
    ReadColor(G.ToColor);
  end;

  function ReadSingle: Single;
  begin
    Stream.Read(F, 4);
    Result := F;
  end;

var
  T: TOSWTextureLensFlare;
begin
  if Stream = nil then Exit;
  Stream.Read(I, 4);
  FLensFlare.Size := I;
  Stream.Read(I, 4);
  FLensFlare.Seed := I;
  Stream.Read(F, 4);
  FLensFlare.Squeeze := F;
  Stream.Read(I, 4);
  FLensFlare.NumStreaks := I;
  Stream.Read(F, 4);
  FLensFlare.StreakWidth := F;
  Stream.Read(I, 4);
  FLensFlare.NumSecs := I;
  Stream.Read(I, 4);
  FLensFlare.Resolution := I;
  Stream.Read(B, 1);
  FLensFlare.AutoZTest := B;
  Stream.Read(B, 1);
  FLensFlare.FlareIsNotOccluded := B;
  Stream.Read(B, 1);
  if B then
    FLensFlare.Elements := FLensFlare.Elements + [feGlow];
  Stream.Read(B, 1);
  if B then
    FLensFlare.Elements := FLensFlare.Elements + [feRing];
  Stream.Read(B, 1);
  if B then
    FLensFlare.Elements := FLensFlare.Elements + [feStreaks];
  Stream.Read(B, 1);
  if B then
    FLensFlare.Elements := FLensFlare.Elements + [feRays];
  Stream.Read(B, 1);
  if B then
    FLensFlare.Elements := FLensFlare.Elements + [feSecondaries];
  Stream.Read(B, 1);
  FLensFlare.Dynamic := B;
  Stream.Read(B, 1);
  FLensFlare.Visible := B;
  ReadGradient(FLensFlare.GlowGradient);
  ReadGradient(FLensFlare.RingGradient);
  ReadGradient(FLensFlare.StreaksGradient);
  ReadGradient(FLensFlare.RaysGradient);
  ReadGradient(FLensFlare.SecondariesGradient);
  T := FTexturedLensFlare;
  Stream.Read(I, 4);
  T.Size := I;
  Stream.Read(I, 4);
  T.Seed := I;
  Stream.Read(I, 4);
  T.NumSecs := I;
  Stream.Read(B, 1);
  T.AutoZTest := B;
  Stream.Read(B, 1);
  T.Visible := B;
  T.GlowScaleX := ReadSingle;
  T.GlowScaleY := ReadSingle;
  T.GlowSecScaleX := ReadSingle;
  T.GlowSecScaleY := ReadSingle;
  T.RaysScaleX := ReadSingle;
  T.RaysScaleY := ReadSingle;
  T.RingScaleX := ReadSingle;
  T.RingScaleY := ReadSingle;
  T.RingMulX := ReadSingle;
  T.RingMulY := ReadSingle;
  T.SecondariesScaleX := ReadSingle;
  T.SecondariesScaleY := ReadSingle;
  T.Sec0ScaleX := ReadSingle;
  T.Sec0ScaleY := ReadSingle;
  T.Sec0MulX := ReadSingle;
  T.Sec0MulY := ReadSingle;
  T.Sec1ScaleX := ReadSingle;
  T.Sec1ScaleY := ReadSingle;
  T.Sec1MulX := ReadSingle;
  T.Sec1MulY := ReadSingle;
  T.Sec2ScaleX := ReadSingle;
  T.Sec2ScaleY := ReadSingle;
  T.Sec2MulX := ReadSingle;
  T.Sec2MulY := ReadSingle;
  T.Sec3ScaleX := ReadSingle;
  T.Sec3ScaleY := ReadSingle;
  T.Sec3MulX := ReadSingle;
  T.Sec3MulY := ReadSingle;
  T.Sec4ScaleX := ReadSingle;
  T.Sec4ScaleY := ReadSingle;
  T.Sec4MulX := ReadSingle;
  T.Sec4MulY := ReadSingle;
  T.Sec5ScaleX := ReadSingle;
  T.Sec5ScaleY := ReadSingle;
  T.Sec5MulX := ReadSingle;
  T.Sec5MulY := ReadSingle;
  Stream.Read(B, 1);
  SetLensFlareTextured(B);
  Stream.Read(I, 4);
  FTexturedLensFlare.InterpTime := I;
end;

{ 0x5A07E8 }
procedure TXEnvironment.Sub_005A07E8(Stream: TStream);
var
  B: Boolean;
  I: LongInt;
  F: Single;

  procedure WriteColor(Color: TOSWColor);
  begin
    F := Color.FColor[0];
    Stream.Write(F, 4);
    F := Color.FColor[1];
    Stream.Write(F, 4);
    F := Color.FColor[2];
    Stream.Write(F, 4);
    F := Color.FColor[3];
    Stream.Write(F, 4);
  end;

  procedure WriteGradient(G: TOSWFlareGradient);
  begin
    WriteColor(G.FromColor);
    WriteColor(G.ToColor);
  end;

  procedure WriteSingle(Value: Single);
  begin
    F := Value;
    Stream.Write(F, 4);
  end;

var
  L: TOSWLensFlare;
  T: TOSWTextureLensFlare;
begin
  if Stream = nil then Exit;
  L := FLensFlare;
  I := L.Size;
  Stream.Write(I, 4);
  I := L.Seed;
  Stream.Write(I, 4);
  F := L.Squeeze;
  Stream.Write(F, 4);
  I := L.NumStreaks;
  Stream.Write(I, 4);
  F := L.StreakWidth;
  Stream.Write(F, 4);
  I := L.NumSecs;
  Stream.Write(I, 4);
  I := L.Resolution;
  Stream.Write(I, 4);
  B := L.AutoZTest;
  Stream.Write(B, 1);
  B := L.FlareIsNotOccluded;
  Stream.Write(B, 1);
  B := feGlow in L.Elements;
  Stream.Write(B, 1);
  B := feRing in L.Elements;
  Stream.Write(B, 1);
  B := feStreaks in L.Elements;
  Stream.Write(B, 1);
  B := feRays in L.Elements;
  Stream.Write(B, 1);
  B := feSecondaries in L.Elements;
  Stream.Write(B, 1);
  B := L.Dynamic;
  Stream.Write(B, 1);
  B := L.FVisible;
  Stream.Write(B, 1);
  WriteGradient(L.GlowGradient);
  WriteGradient(L.RingGradient);
  WriteGradient(L.StreaksGradient);
  WriteGradient(L.RaysGradient);
  WriteGradient(L.SecondariesGradient);
  T := FTexturedLensFlare;
  I := T.Size;
  Stream.Write(I, 4);
  I := T.Seed;
  Stream.Write(I, 4);
  I := T.NumSecs;
  Stream.Write(I, 4);
  B := T.AutoZTest;
  Stream.Write(B, 1);
  B := T.FVisible;
  Stream.Write(B, 1);
  WriteSingle(T.GlowScaleX);
  WriteSingle(T.GlowScaleY);
  WriteSingle(T.GlowSecScaleX);
  WriteSingle(T.GlowSecScaleY);
  WriteSingle(T.RaysScaleX);
  WriteSingle(T.RaysScaleY);
  WriteSingle(T.RingScaleX);
  WriteSingle(T.RingScaleY);
  WriteSingle(T.RingMulX);
  WriteSingle(T.RingMulY);
  WriteSingle(T.SecondariesScaleX);
  WriteSingle(T.SecondariesScaleY);
  WriteSingle(T.Sec0ScaleX);
  WriteSingle(T.Sec0ScaleY);
  WriteSingle(T.Sec0MulX);
  WriteSingle(T.Sec0MulY);
  WriteSingle(T.Sec1ScaleX);
  WriteSingle(T.Sec1ScaleY);
  WriteSingle(T.Sec1MulX);
  WriteSingle(T.Sec1MulY);
  WriteSingle(T.Sec2ScaleX);
  WriteSingle(T.Sec2ScaleY);
  WriteSingle(T.Sec2MulX);
  WriteSingle(T.Sec2MulY);
  WriteSingle(T.Sec3ScaleX);
  WriteSingle(T.Sec3ScaleY);
  WriteSingle(T.Sec3MulX);
  WriteSingle(T.Sec3MulY);
  WriteSingle(T.Sec4ScaleX);
  WriteSingle(T.Sec4ScaleY);
  WriteSingle(T.Sec4MulX);
  WriteSingle(T.Sec4MulY);
  WriteSingle(T.Sec5ScaleX);
  WriteSingle(T.Sec5ScaleY);
  WriteSingle(T.Sec5MulX);
  WriteSingle(T.Sec5MulY);
  B := GetLensFlareTextured;
  Stream.Write(B, 1);
  I := FTexturedLensFlare.InterpTime;
  Stream.Write(I, 4);
end;

{ 0x5A1404 }
procedure TXEnvironment.Sub_005A1404(const AFileName: AnsiString);
var
  Stream: TStream;
begin
  if OSWApplicationFileIO.Sub_004C3618(AFileName) then
  begin
    Stream := OSWApplicationFileIO.Sub_004C32FC(AFileName, $20, False);
    try
      Sub_005A1470(Stream);
      FMoonFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x5A1470 }
procedure TXEnvironment.Sub_005A1470(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  I: Integer;
  B: Boolean;
begin
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Root := Parser.Sub_008990A4(0);
  if Root <> nil then
  begin
    I := 50;
    Root.Sub_00895E58(I, 'size');
    FMoon.Size := I;
    I := 50;
    Root.Sub_00895E58(I, 'numsecs');
    FMoon.NumSecs := I;
    I := 50;
    Root.Sub_00895E58(I, 'seed');
    FMoon.Seed := I;
    B := True;
    Root.Sub_00895DFC(B, 'autoztest');
    FMoon.AutoZTest := B;
    B := True;
    Root.Sub_00895DFC(B, 'visible');
    FMoon.Visible := B;
    FMoon.ImgGlow.Sub_004ED970(Root.Sub_008959F8('imgglow'));
    FMoon.ImgRays.Sub_004ED970(Root.Sub_008959F8('imgrays'));
    FMoon.ImgSecondaries.Sub_004ED970(Root.Sub_008959F8('imgsecondaries'));
  end;
  Parser.Free;
end;

{ 0x5A164C: moon block: Size, Seed, NumSecs (4 bytes each), AutoZTest, Visible (1 byte each) }
procedure TXEnvironment.Sub_005A164C(Stream: TStream);
var
  M: TOSWTextureLensFlare;
  I: LongInt;
  B: Boolean;
begin
  if Stream = nil then Exit;
  M := FMoon;
  Stream.Read(I, 4);
  M.Size := I;
  Stream.Read(I, 4);
  M.Seed := I;
  Stream.Read(I, 4);
  M.NumSecs := I;
  Stream.Read(B, 1);
  M.AutoZTest := B;
  Stream.Read(B, 1);
  M.Visible := B;
end;

{ 0x5A16EC }
procedure TXEnvironment.Sub_005A16EC(Stream: TStream);
var
  M: TOSWTextureLensFlare;
  I: LongInt;
  B: Boolean;
begin
  if Stream = nil then Exit;
  M := FMoon;
  I := M.Size;
  Stream.Write(I, 4);
  I := M.Seed;
  Stream.Write(I, 4);
  I := M.NumSecs;
  Stream.Write(I, 4);
  B := M.AutoZTest;
  Stream.Write(B, 1);
  B := M.FVisible;
  Stream.Write(B, 1);
end;

{ 0x5A193C; the nested routine 0x5A1780 gives the orbit direction for a time of day (hours, minutes, seconds)
  between sunrise and dawn of the outer parameters. }
function TXEnvironment.Sub_005A193C(SunriseHour, SunriseMinute, SunriseSecond, DawnHour, DawnMinute,
  DawnSecond: Word; ZOffset, Angle: Single): TVector;

  { 0x5A1780 }
  function OrbitVector(Hour, Minute, Second: Word): TVector;
  var
    Sunrise, Dawn, Current, Phase, Tmp, F: Single;
    CosAngle, SinAngle: Extended;
  begin
    Sunrise := Integer(SunriseHour) * 3600 + Integer(SunriseMinute) * 60 + Integer(SunriseSecond);
    Dawn := Integer(DawnHour) * 3600 + Integer(DawnMinute) * 60 + Integer(DawnSecond);
    Current := Integer(Hour) * 3600 + Integer(Minute) * 60 + Integer(Second);
    Phase := 0;
    if Sunrise > Dawn then
    begin
      Tmp := Sunrise;
      Sunrise := Dawn;
      Dawn := Tmp;
      Phase := cPiSingle;
    end;
    if Current > Sunrise then
      F := (Current - Sunrise) / (Dawn - Sunrise)
    else
    begin
      Dawn := Dawn - Sunrise;
      Current := cSecondsPerDay - (Sunrise - Current);
      F := (Current - Dawn) / (cSecondsPerDay - Dawn) + cOneSingle - cOneTwentyFourth;
    end;
    F := Sub_004A2B6C(0, cPiSingle, F);
    CosAngle := Cos(Sub_004A64E4(Angle));
    Result[0] := Cos(F + Phase) * CosAngle;
    CosAngle := Cos(Sub_004A64E4(Angle));
    Result[1] := Sin(F + Phase) * CosAngle;
    SinAngle := Sin(Sub_004A64E4(Angle));
    Result[2] := Sin(F) * SinAngle + ZOffset;
    Result[3] := 1;
  end;

var
  H, M, S: Word;
  P: TXLightPattern;
  V2: TVector;
begin
  if FDateTimeManager = nil then Exit;
  S := FDateTimeManager.GetSecond;
  M := FDateTimeManager.GetMinute;
  H := FDateTimeManager.GetHour;
  Result := OrbitVector(H, M, S);
  if FLightPatterns = nil then Exit;
  if not FLightPatterns.Sub_007EB634 then Exit;
  P := FLightPatterns.BlendToPattern;
  V2 := OrbitVector(Word(P.DateTimeHour), Word(P.DateTimeMinute), Word(P.DateTimeSecond));
  Result := Sub_004A2DB0(Result, V2, FLightPatterns.BlendToPatternLerp);
end;

{ 0x5A1A1C }
function TXEnvironment.Sub_005A1A1C: Word;
var
  Hour: Single;
begin
  if (FLightPatterns <> nil) and FLightPatterns.Sub_007EB634 then
  begin
    Hour := FDateTimeManager.GetHour;
    Result := Word(Sub_004A6A5C(Sub_004A2B6C(Hour, FLightPatterns.BlendToPattern.DateTimeHour,
      FLightPatterns.BlendToPatternLerp)));
  end
  else
    Result := FDateTimeManager.GetHour;
end;

end.

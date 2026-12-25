unit XEnvironment;

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWCadencer, OSWScene, OSWTexture, OSWLensFlare, XDateTimeManager, XColorTable, XSkyDome, XAir,
  XClouds, XLightSourceManager, XSedimentInterface, XHorizonRender, XLightPatterns;

type
  TXEnvironment = class(TOSWBaseSceneObject)
  private
    FVisible: Boolean;
    FActive: Boolean;
    FDateTimeManager: TXDateTimeManager;
    FColorTableInterface: TXColorTableInterface;
    FSkyDome: TXSkyDome;
    FAir: TXAir;
    FCloudsBlock: TXCloudsBlock;
    FLensFlare: TOSWLensFlare;
    FTexturedLensFlare: TOSWTextureLensFlare;
    FMoon: TOSWTextureLensFlare;
    FLightSourceManager: TXLightSourceManager;
    FParticleCubeManager: TXParticleCubeManager;
    FHorizonRender: TXHorizonRender;
    FLensFlareSunriseHour: Word;
    FLensFlareDawnHour: Word;
    FLensFlareOrbitRadius: Single;
    FLensFlareZOffset: Single;
    FLensFlareAngle: Single;
    FMoonSunriseHour: Word;
    FMoonDawnHour: Word;
    FMoonOrbitRadius: Single;
    FMoonZOffset: Single;
    FMoonAngle: Single;
    FFileName: string;
    FLensFlareFileName: string;
    FMoonFileName: string;
    FBackLightLerpFactor: Single;
    FLightPatterns: TXLightPatterns;
    procedure SetLightPatterns(Value: TXLightPatterns);
    function GetLensFlareTextured: Boolean;
    procedure SetLensFlareTextured(Value: Boolean);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure DoProgress(const ProgressTime: TProgressTimes); override;
    procedure DoUpdate;
    procedure DoRenderSec(var rci: TRenderContextInfo);
    procedure DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override;
    procedure LfAssignFrom(LensFlareData: TXLensFlareData);
    procedure LfBlend(Value: Boolean);
    procedure PrepareData;
    procedure LoadFromFile(const AFileName: string);
    procedure LoadFromStream(Stream: TStream);
    procedure SaveToFile(const S: string);
    procedure SaveToStream(Stream: TStream);
    procedure LoadFromBinStream(Stream: TStream);
    procedure SaveToBinStream(Stream: TStream);
    procedure LfLoadFromFile(const AFileName: string);
    procedure LfLoadFromStream(Stream: TStream);
    procedure LfSaveToFile(const S: string);
    procedure LfSaveToStream(Stream: TStream);
    procedure LfLoadFromBinStream(Stream: TStream);
    procedure LfSaveToBinStream(Stream: TStream);
    procedure MoonLoadFromFile(const AFileName: string);
    procedure MoonLoadFromStream(Stream: TStream);
    procedure MoonSaveToFile(const S: string);
    procedure MoonSaveToStream(Stream: TStream);
    procedure MoonLoadFromBinStream(Stream: TStream);
    procedure MoonSaveToBinStream(Stream: TStream);
    function LensFlareCoordsEx(SunriseHour, SunriseMinute, SunriseSecond, DawnHour, DawnMinute, DawnSecond: Word; ZOffset, Angle: Single): TVector;
    function DateTimeBlendedHour: Word;
  published
    property Active: Boolean read FActive write FActive;
    property Visible: Boolean read FVisible write FVisible;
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
    property FileName: string read FFileName;
    property LensFlareFileName: string read FLensFlareFileName;
    property MoonFileName: string read FMoonFileName;
    property BackLightLerpFactor: Single read FBackLightLerpFactor;
    property LightPatterns: TXLightPatterns read FLightPatterns write SetLightPatterns;
  end;

implementation

uses
  SysUtils, Math, OSWOpenGL, OSWGeometry, OSWSerializer, OSWApplicationFileIO, XMisc, XCamera;

procedure TXEnvironment.SetLightPatterns(Value: TXLightPatterns);
begin
  FLightPatterns := Value;
  FColorTableInterface.LightPatterns := Value;
end;

constructor TXEnvironment.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FObjectStyle := [osDirectDraw];
  FDateTimeManager := TXDateTimeManager.Create;
  FDateTimeManager.Activate;
  FColorTableInterface := TXColorTableInterface.Create;
  FColorTableInterface.DateTimeManager := FDateTimeManager;
  FSkyDome := TXSkyDome(AddNewChild(TXSkyDome));
  FSkyDome.DateTimeManager := FDateTimeManager;
  FSkyDome.ColorTableInterface := FColorTableInterface;
  FAir := TXAir.Create;
  FAir.DateTimeManager := FDateTimeManager;
  FCloudsBlock := TXCloudsBlock(AddNewChild(TXCloudsBlock));
  FCloudsBlock.Air := FAir;
  FCloudsBlock.DateTimeManager := FDateTimeManager;
  FCloudsBlock.ColorTableInterface := FColorTableInterface;
  FMoon := TOSWTextureLensFlare(AddNewChild(TOSWTextureLensFlare));
  FMoon.AutoZTest := False;
  FLensFlare := TOSWLensFlare(AddNewChild(TOSWLensFlare));
  FLensFlare.Visible := True;
  FTexturedLensFlare := TOSWTextureLensFlare(AddNewChild(TOSWTextureLensFlare));
  FTexturedLensFlare.Visible := False;
  FTexturedLensFlare.AutoZTest := False;
  FLightSourceManager := TXLightSourceManager.Create(FScene);
  FParticleCubeManager := TXParticleCubeManager.Create;
  FDirection.AsVector := PointMake(-1, 0, 0);
  FLightPatterns := nil;
  PrepareData;
end;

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

procedure TXEnvironment.DoProgress(const ProgressTime: TProgressTimes);
begin
  if not FActive then
    Exit;
  if FScene.CurrentBuffer = nil then
    Exit;
  if FDateTimeManager <> nil then
    FDateTimeManager.DoProgress(ProgressTime);
  if FAir <> nil then
    FAir.DoProgress(ProgressTime);
  if FLightPatterns <> nil then
    FLightPatterns.DoProgress(ProgressTime);
  inherited DoProgress(ProgressTime);
end;

procedure TXEnvironment.DoUpdate;
var
  DotProduct, Distance, FogStartDistance, FogEndDistance, FogFactor: Single;
  OldStart, NewStart, OldEnd, NewEnd, OldAlpha, NewAlpha: Single;
  PosOfMoon, LensFlarePosition, FlareAbsolutePosition, FogNearDist, FogBack, BlendedFog: TVector;
  LightVector, LightDirection: TAffineVector;
  CameraPosition, CameraDirection: TVector;
  Light: TOSWLightSource;
begin
  if (FColorTableInterface = nil) or (FScene = nil) or (FScene.CurrentBuffer = nil) or (FDateTimeManager = nil) or
    (FLightSourceManager = nil) then
    Exit;
  FScene.CurrentBuffer.AmbientColor.Color := FColorTableInterface.Ambient;
  if FLightSourceManager.MoonLight <> nil then
    PosOfMoon := FLightSourceManager.MoonLight.AbsolutePosition
  else
    PosOfMoon := VectorScale(LensFlareCoordsEx(FMoonSunriseHour, 0, 0, FMoonDawnHour, 0, 0, FMoonZOffset, FMoonAngle),
      FMoonOrbitRadius);
  FMoon.AbsolutePosition := VectorAdd(PosOfMoon, FScene.CurrentGLCamera.AbsolutePosition);
  if FLightSourceManager.LensFlareLight <> nil then
    LensFlarePosition := FLightSourceManager.LensFlareLight.AbsolutePosition
  else
    LensFlarePosition := VectorScale(LensFlareCoordsEx(FLensFlareSunriseHour, 0, 0, FLensFlareDawnHour, 0, 0,
      FLensFlareZOffset, FLensFlareAngle), FLensFlareOrbitRadius);
  FlareAbsolutePosition := VectorAdd(LensFlarePosition, FScene.CurrentGLCamera.AbsolutePosition);
  FLensFlare.AbsolutePosition := FlareAbsolutePosition;
  FTexturedLensFlare.AbsolutePosition := FlareAbsolutePosition;
  Light := FLightSourceManager.MainLight;
  if Light <> nil then
  begin
    if (DateTimeBlendedHour >= FLensFlareSunriseHour) and (DateTimeBlendedHour < FLensFlareDawnHour) then
    begin
      if FLightSourceManager.Attached then
        Light.AbsolutePosition := LensFlarePosition;
      Light.Ambient.Color := FColorTableInterface.lsAmbient;
      Light.Diffuse.Color := FColorTableInterface.lsDiffuse;
      Light.Specular.Color := FColorTableInterface.lsSpecular;
    end;
    if (DateTimeBlendedHour >= FMoonSunriseHour) or (DateTimeBlendedHour < FMoonDawnHour) then
    begin
      if FLightSourceManager.Attached then
        Light.AbsolutePosition := PosOfMoon;
      Light.Ambient.Color := FColorTableInterface.MoonAmbient;
      Light.Diffuse.Color := FColorTableInterface.MoonDiffuse;
      Light.Specular.Color := FColorTableInterface.MoonSpecular;
    end;
    if Light.LightStyle = lsParallel then
      Light.SpotDirection.AsVector := Light.AbsolutePosition;
  end;
  if (FSkyDome.Material.LibMaterial <> nil) and (FSkyDome.Material.LibMaterial.Tag = 1) then
  begin
    if (FLightPatterns <> nil) and FSkyDome.BlendMode and (FSkyDome.BlendLibMaterial <> nil) and
      (FSkyDome.BlendLibMaterial.Tag = 1) then
    begin
      FogNearDist := VectorLerp(FSkyDome.Material.LibMaterial.Material.FrontProperties.Ambient.Color,
        FSkyDome.BlendLibMaterial.Material.FrontProperties.Ambient.Color, FLightPatterns.BlendToPatternLerp);
      FogBack := VectorLerp(FSkyDome.Material.LibMaterial.Material.BackProperties.Ambient.Color,
        FSkyDome.BlendLibMaterial.Material.BackProperties.Ambient.Color, FLightPatterns.BlendToPatternLerp);
    end
    else
    begin
      FogNearDist := FColorTableInterface.BlendFog[FSkyDome.Material.LibMaterial.Material.FrontProperties.Ambient.Color];
      FogBack := FColorTableInterface.BlendFogBack[FSkyDome.Material.LibMaterial.Material.BackProperties.Ambient.Color];
    end;
  end
  else if (FLightPatterns <> nil) and FSkyDome.BlendMode and (FSkyDome.BlendLibMaterial <> nil) and
    (FSkyDome.BlendLibMaterial.Tag = 1) then
  begin
    FogNearDist := VectorLerp(FColorTableInterface.DirectFog,
      FSkyDome.BlendLibMaterial.Material.FrontProperties.Ambient.Color, FLightPatterns.BlendToPatternLerp);
    FogBack := VectorLerp(FColorTableInterface.DirectFogBack,
      FSkyDome.BlendLibMaterial.Material.BackProperties.Ambient.Color, FLightPatterns.BlendToPatternLerp);
  end
  else
  begin
    FogNearDist := FColorTableInterface.Fog;
    FogBack := FColorTableInterface.FogBack;
  end;
  if (FHorizonRender <> nil) and FHorizonRender.Enabled then
  begin
    FScene.CurrentBuffer.FogEnvironment.FogStart := FColorTableInterface.hFogStart;
    if FHorizonRender.FogCorrecting then
      FScene.CurrentBuffer.FogEnvironment.FogEnd := Max(FHorizonRender.HeightField.Data.Width,
        FHorizonRender.HeightField.Data.Height) * FColorTableInterface.FogDepthFactor
    else
      FScene.CurrentBuffer.FogEnvironment.FogEnd := FColorTableInterface.FogEnd * FColorTableInterface.FogDepthFactor;
    if FScene.CurrentBuffer.FogEnvironment.FogMode <> FColorTableInterface.hFogMode then
      FScene.CurrentBuffer.FogEnvironment.FogMode := FColorTableInterface.hFogMode;
  end
  else
  begin
    FScene.CurrentBuffer.FogEnvironment.FogStart := FColorTableInterface.FogStart;
    FScene.CurrentBuffer.FogEnvironment.FogEnd := FColorTableInterface.FogEnd * FColorTableInterface.FogDepthFactor;
    if FScene.CurrentBuffer.FogEnvironment.FogMode <> FColorTableInterface.FogMode then
      FScene.CurrentBuffer.FogEnvironment.FogMode := FColorTableInterface.FogMode;
  end;
  CameraPosition := FScene.CurrentGLCamera.AbsolutePosition;
  CameraDirection := FScene.CurrentGLCamera.LastDirection;
  SetVector(LightVector, FLensFlare.AbsolutePosition);
  LightDirection := VectorSubtract(LightVector, PAffineVector(@CameraPosition)^);
  LightDirection[1] := 0;
  Distance := VectorLength(LightDirection);
  CameraDirection[3] := 0;
  NormalizeVector(CameraDirection);
  DotProduct := VectorDotProduct(CameraDirection, LightDirection);
  FBackLightLerpFactor := (DotProduct + Distance) / (Distance * 2);
  BlendedFog := VectorLerp(FogBack, FogNearDist, FBackLightLerpFactor);
  BlendedFog[3] := FColorTableInterface.FogExpDepthFactor * BlendedFog[3];
  FCloudsBlock.FogColor := VectorLerp(FColorTableInterface.CloudFogBackColor, FColorTableInterface.CloudFogColor,
    FBackLightLerpFactor);
  FScene.CurrentBuffer.FogEnvironment.FogColor.Color := BlendedFog;
  if (FScene.CurrentGLCamera is TXCamera) and TXCamera(FScene.CurrentGLCamera).DynFogDepth then
  begin
    TXCamera(FScene.CurrentGLCamera).CalcDynFogDistance(True, FogStartDistance, FogEndDistance, FogFactor);
    with FScene.CurrentBuffer.FogEnvironment do
    begin
      OldStart := FogStart;
      OldEnd := FogEnd;
      OldAlpha := FogColor.Alpha;
    end;
    with TXCamera(FScene.CurrentGLCamera) do
    begin
      NewStart := OldStart * DynFogStart;
      NewEnd := OldEnd * DynFogEnd;
      NewAlpha := OldAlpha * DynFogDensity;
    end;
    with FScene.CurrentBuffer.FogEnvironment do
    begin
      FogStart := Lerp(OldStart, NewStart, FogFactor);
      FogEnd := Lerp(OldEnd, NewEnd, FogFactor);
      if FogStart > FogEnd then
        FogEnd := FogStart;
      FogColor.Alpha := Lerp(OldAlpha, NewAlpha, FogFactor);
    end;
  end;
end;

procedure TXEnvironment.DoRenderSec(var rci: TRenderContextInfo);
begin
  if not FVisible then
    Exit;
  if FTexturedLensFlare.Visible then
  begin
    glMatrixMode(GL_MODELVIEW);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FTexturedLensFlare.AbsoluteMatrixAsAddress));
    FTexturedLensFlare.BuildListSec(rci);
    glMatrixMode(GL_MODELVIEW);
    glPopMatrix;
  end
  else if FLensFlare.Visible then
  begin
    glMatrixMode(GL_MODELVIEW);
    glPushMatrix;
    glMultMatrixf(PGLfloat(FLensFlare.AbsoluteMatrixAsAddress));
    FLensFlare.BuildListSec(rci);
    glMatrixMode(GL_MODELVIEW);
    glPopMatrix;
  end;
  if not FMoon.Visible then
    Exit;
  // the matrix is not saved here although it is restored below
  glMatrixMode(GL_MODELVIEW);
  glMultMatrixf(PGLfloat(FMoon.AbsoluteMatrixAsAddress));
  FMoon.BuildListSec(rci);
  glMatrixMode(GL_MODELVIEW);
  glPopMatrix;
end;

procedure TXEnvironment.DoRender(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  if FActive and (FScene <> nil) and (FScene.CurrentBuffer <> nil) then
  begin
    FScene.BeginUpdate;
    DoUpdate;
    FScene.EndUpdate;
  end;
  if FVisible then
    inherited DoRender(rci, ARenderSelf, ARenderChildren);
end;

procedure TXEnvironment.LfAssignFrom(LensFlareData: TXLensFlareData);
begin
  if not LensFlareData.IsLoaded then
    Exit;
  FLensFlare.Assign(LensFlareData.LensFlare);
  FTexturedLensFlare.Assign(LensFlareData.TexturedLensFlare);
  FLensFlareFileName := LensFlareData.FileName;
end;

procedure TXEnvironment.LfBlend(Value: Boolean);
var
  A, B: TXLensFlareData;
  LP: TXLightPatterns;
begin
  if FLightPatterns = nil then
    Exit;
  if not FLightPatterns.IsBlended then
    Exit;
  A := FLightPatterns.LensFlareDataList.Get(FLensFlareFileName);
  LP := FLightPatterns;
  B := LP.LensFlareDataList.Get(LP.BlendToPattern.LensFlareFile);
  if (A = nil) or (B = nil) then
    Exit;
  FLensFlare.Lerp(A.LensFlare, B.LensFlare, FLightPatterns.BlendToPatternLerp);
  FTexturedLensFlare.Lerp(A.TexturedLensFlare, B.TexturedLensFlare, FLightPatterns.BlendToPatternLerp, Value);
end;

procedure TXEnvironment.PrepareData;
begin
  VisibilityCulling := vcNone;
  FVisible := True;
  FActive := True;
  FLensFlareSunriseHour := 7;
  FLensFlareDawnHour := 20;
  FLensFlareOrbitRadius := 100;
  FMoonSunriseHour := 20;
  FMoonDawnHour := 7;
  FMoonOrbitRadius := 100;
  if FColorTableInterface <> nil then
    FColorTableInterface.PrepareData;
  if FDateTimeManager <> nil then
    FDateTimeManager.PrepareData;
  if FSkyDome <> nil then
    FSkyDome.PrepareData;
  if FAir <> nil then
    FAir.PrepareData;
  if FCloudsBlock <> nil then
    FCloudsBlock.PrepareData;
  if FLightSourceManager <> nil then
  begin
    FLightSourceManager.Scene := FScene;
    FLightSourceManager.PrepareData;
  end;
  FFileName := '';
  FBackLightLerpFactor := 0;
end;

function TXEnvironment.GetLensFlareTextured: Boolean;
begin
  if FTexturedLensFlare <> nil then
    Result := FTexturedLensFlare.Visible
  else
    Result := False;
end;

procedure TXEnvironment.SetLensFlareTextured(Value: Boolean);
begin
  if FTexturedLensFlare <> nil then
    FTexturedLensFlare.Visible := Value;
  if FLensFlare <> nil then
    FLensFlare.Visible := not Value;
end;

procedure TXEnvironment.LoadFromFile(const AFileName: string);
var
  Stream: TStream;
begin
  if FileStreamExists(AFileName) then
  begin
    Stream := CreateFileStream(AFileName);
    try
      LoadFromStream(Stream);
      FFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXEnvironment.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct: TOSWParserStruct;
  B: Boolean;
  I: Integer;
  S: string;
  F: Single;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  ParserStruct := Parser.Section[0];
  if ParserStruct <> nil then
  begin
    B := True;
    ParserStruct.DoAsBoolean(B, 'visible');
    FVisible := B;
    B := True;
    ParserStruct.DoAsBoolean(B, 'active');
    FActive := B;
    I := 7;
    ParserStruct.DoAsInteger(I, 'lensflaresunrisehour');
    FLensFlareSunriseHour := I;
    I := 20;
    ParserStruct.DoAsInteger(I, 'lensflaredawnhour');
    FLensFlareDawnHour := I;
    F := 100;
    ParserStruct.DoAsSingle(F, 'lensflareorbitradius');
    FLensFlareOrbitRadius := F;
    I := 7;
    ParserStruct.DoAsInteger(I, 'moonsunrisehour');
    FMoonSunriseHour := I;
    I := 20;
    ParserStruct.DoAsInteger(I, 'moondawnhour');
    FMoonDawnHour := I;
    F := 100;
    ParserStruct.DoAsSingle(F, 'moonorbitradius');
    FMoonOrbitRadius := F;
    S := '';
    ParserStruct.DoAsString(S, 'datetimemanager.loadfromfile');
    if S <> '' then
      FDateTimeManager.LoadFromFile(S);
    S := '';
    ParserStruct.DoAsString(S, 'colortableinterface.loadfromfile');
    if S <> '' then
      FColorTableInterface.LoadFromFile(S);
    S := '';
    ParserStruct.DoAsString(S, 'skydome.loadfromfile');
    if S <> '' then
      FSkyDome.LoadFromFile(S);
    S := '';
    ParserStruct.DoAsString(S, 'air.loadfromfile');
    if S <> '' then
      FAir.LoadFromFile(S);
    S := '';
    ParserStruct.DoAsString(S, 'cloudsblock.loadfromfile');
    if S <> '' then
      FCloudsBlock.LoadFromFile(S);
    S := '';
    ParserStruct.DoAsString(S, 'lensflare.loadfromfile');
    if S <> '' then
      LfLoadFromFile(S);
    S := '';
    ParserStruct.DoAsString(S, 'moon.loadfromfile');
    if S <> '' then
      MoonLoadFromFile(S);
    S := '';
    ParserStruct.DoAsString(S, 'lightsourcemanager.loadfromfile');
    if S <> '' then
      FLightSourceManager.LoadFromFile(S);
    S := '';
    ParserStruct.DoAsString(S, 'particlecubemanager.loadfromfile');
    if S <> '' then
      FParticleCubeManager.LoadFromFile(S);
    S := '';
    ParserStruct.DoAsString(S, 'particlecubemanager.materiallibraryinterface.loadfromfile');
    if S <> '' then
      FParticleCubeManager.MaterialLibraryInterface.LoadFromFile(S);
    B := False;
    ParserStruct.DoAsBoolean(B, 'lensflaretextured');
    LensFlareTextured := B;
  end;
  Parser.Free;
end;

procedure TXEnvironment.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXEnvironment.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct: TOSWParserStruct;
  B: Boolean;
  I: Integer;
  F: Single;
  S: string;
begin
  Parser := TOSWParserEx.Create;
  ParserStruct := Parser.AddSection(nil, '', '', '');
  B := FVisible;
  ParserStruct.DoAsBoolean(B, 'visible');
  B := FActive;
  ParserStruct.DoAsBoolean(B, 'active');
  I := FLensFlareSunriseHour;
  ParserStruct.DoAsInteger(I, 'lensflaresunrisehour');
  I := FLensFlareDawnHour;
  ParserStruct.DoAsInteger(I, 'lensflaredawnhour');
  F := FLensFlareOrbitRadius;
  ParserStruct.DoAsSingle(F, 'lensflareorbitradius');
  I := FMoonSunriseHour;
  ParserStruct.DoAsInteger(I, 'moonsunrisehour');
  I := FMoonDawnHour;
  ParserStruct.DoAsInteger(I, 'moondawnhour');
  F := FMoonOrbitRadius;
  ParserStruct.DoAsSingle(F, 'moonorbitradius');
  B := False;
  if FTexturedLensFlare <> nil then
    B := FTexturedLensFlare.Visible;
  ParserStruct.DoAsBoolean(B, 'lensflaretextured');
  B := FActive;
  ParserStruct.DoAsBoolean(B, 'active');
  if FDateTimeManager <> nil then
  begin
    S := FDateTimeManager.FileName;
    ParserStruct.DoAsString(S, 'datetimemanager.loadfromfile');
  end;
  if FColorTableInterface <> nil then
  begin
    S := FColorTableInterface.FileName;
    ParserStruct.DoAsString(S, 'colortableinterface.loadfromfile');
  end;
  if FSkyDome <> nil then
  begin
    S := FSkyDome.FileName;
    ParserStruct.DoAsString(S, 'skydome.loadfromfile');
  end;
  if FAir <> nil then
  begin
    S := FAir.FileName;
    ParserStruct.DoAsString(S, 'air.loadfromfile');
  end;
  if FCloudsBlock <> nil then
  begin
    S := FCloudsBlock.FileName;
    ParserStruct.DoAsString(S, 'cloudsblock.loadfromfile');
  end;
  S := FLensFlareFileName;
  ParserStruct.DoAsString(S, 'lensflare.loadfromfile');
  S := FMoonFileName;
  ParserStruct.DoAsString(S, 'moon.loadfromfile');
  if FLightSourceManager <> nil then
  begin
    S := FLightSourceManager.FileName;
    ParserStruct.DoAsString(S, 'lightsourcemanager.loadfromfile');
  end;
  if FParticleCubeManager <> nil then
  begin
    S := FParticleCubeManager.FileName;
    ParserStruct.DoAsString(S, 'ParticleCubeManager.loadfromfile');
    S := FParticleCubeManager.MaterialLibraryFileName;
    ParserStruct.DoAsString(S, 'ParticleCubeManager.MaterialLibraryInterface.loadfromfile');
  end;
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXEnvironment.LoadFromBinStream(Stream: TStream);
var
  B: Boolean;
  W: Word;
  F: Single;
  S: string;
begin
  if Stream = nil then
    Exit;
  if FScene <> nil then
    FScene.BeginUpdate;
  Stream.Read(B, 1);
  FVisible := B;
  Stream.Read(B, 1);
  FActive := B;
  Stream.Read(W, 2);
  FLensFlareSunriseHour := W;
  Stream.Read(W, 2);
  FLensFlareDawnHour := W;
  Stream.Read(F, 4);
  FLensFlareOrbitRadius := F;
  Stream.Read(F, 4);
  FLensFlareZOffset := F;
  Stream.Read(F, 4);
  FLensFlareAngle := F;
  Stream.Read(W, 2);
  FMoonSunriseHour := W;
  Stream.Read(W, 2);
  FMoonDawnHour := W;
  Stream.Read(F, 4);
  FMoonOrbitRadius := F;
  Stream.Read(F, 4);
  FMoonZOffset := F;
  Stream.Read(F, 4);
  FMoonAngle := F;
  if FDateTimeManager <> nil then
    FDateTimeManager.LoadFromBinStream(Stream);
  if FSkyDome <> nil then
    FSkyDome.LoadFromBinStream(Stream);
  if FAir <> nil then
    FAir.LoadFromBinStream(Stream);
  if FCloudsBlock <> nil then
    FCloudsBlock.LoadFromBinStream(Stream);
  if FLensFlare <> nil then
    LfLoadFromBinStream(Stream);
  if FMoon <> nil then
    MoonLoadFromBinStream(Stream);
  if FLightSourceManager <> nil then
    FLightSourceManager.LoadFromBinStream(Stream);
  S := LoadStrStream(Stream);
  LfLoadFromFile(S);
  if FScene <> nil then
    FScene.EndUpdate;
end;

procedure TXEnvironment.SaveToBinStream(Stream: TStream);
var
  B: Boolean;
  W: Word;
  F: Single;
begin
  if Stream <> nil then
  begin
    B := FVisible;
    Stream.Write(B, 1);
    B := FActive;
    Stream.Write(B, 1);
    W := FLensFlareSunriseHour;
    Stream.Write(W, 2);
    W := FLensFlareDawnHour;
    Stream.Write(W, 2);
    F := FLensFlareOrbitRadius;
    Stream.Write(F, 4);
    F := FLensFlareZOffset;
    Stream.Write(F, 4);
    F := FLensFlareAngle;
    Stream.Write(F, 4);
    W := FMoonSunriseHour;
    Stream.Write(W, 2);
    W := FMoonDawnHour;
    Stream.Write(W, 2);
    F := FMoonOrbitRadius;
    Stream.Write(F, 4);
    F := FMoonZOffset;
    Stream.Write(F, 4);
    F := FMoonAngle;
    Stream.Write(F, 4);
    if FDateTimeManager <> nil then
      FDateTimeManager.SaveToBinStream(Stream);
    if FSkyDome <> nil then
      FSkyDome.SaveToBinStream(Stream);
    if FAir <> nil then
      FAir.SaveToBinStream(Stream);
    if FCloudsBlock <> nil then
      FCloudsBlock.SaveToBinStream(Stream);
    if FLensFlare <> nil then
      LfSaveToBinStream(Stream);
    if FMoon <> nil then
      MoonSaveToBinStream(Stream);
    if FLightSourceManager <> nil then
      FLightSourceManager.SaveToBinStream(Stream);
    SaveStrStream(Stream, FLensFlareFileName);
  end;
end;

procedure TXEnvironment.LfLoadFromFile(const AFileName: string);
var
  Stream: TStream;
begin
  if FileStreamExists(AFileName) then
  begin
    Stream := CreateFileStream(AFileName);
    try
      LfLoadFromStream(Stream);
      FLensFlareFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXEnvironment.LfLoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct, ElementStruct: TOSWParserStruct;
  Elements: TFlareElements;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  ParserStruct := Parser.Section[0];
  if ParserStruct <> nil then
  begin
    FLensFlare.Size := ParserStruct.ReadAsInteger('size', 50);
    FLensFlare.Seed := ParserStruct.ReadAsInteger('seed', 50);
    FLensFlare.Squeeze := ParserStruct.ReadAsSingle('squeeze', 1);
    FLensFlare.NumStreaks := ParserStruct.ReadAsInteger('numstreaks', 4);
    FLensFlare.StreakWidth := ParserStruct.ReadAsSingle('streakwidth', 1);
    FLensFlare.StreakAngle := ParserStruct.ReadAsSingle('streakangle', 0);
    FLensFlare.NumSecs := ParserStruct.ReadAsInteger('numsecs', 4);
    FLensFlare.Resolution := ParserStruct.ReadAsInteger('resolution', 640);
    FLensFlare.AutoZTest := ParserStruct.ReadAsBoolean('autoztest', True);
    FLensFlare.FlareIsNotOccluded := ParserStruct.ReadAsBoolean('flareisnotoccluded', True);
    Elements := [];
    ElementStruct := ParserStruct.Child['flareelement'];
    if ElementStruct <> nil then
    begin
      if ElementStruct.ReadAsBoolean('feGlow', False) then
        Elements := Elements + [feGlow];
      if ElementStruct.ReadAsBoolean('feRing', False) then
        Elements := Elements + [feRing];
      if ElementStruct.ReadAsBoolean('feStreaks', False) then
        Elements := Elements + [feStreaks];
      if ElementStruct.ReadAsBoolean('feRays', False) then
        Elements := Elements + [feRays];
      if ElementStruct.ReadAsBoolean('feSecondaries', False) then
        Elements := Elements + [feSecondaries];
    end;
    FLensFlare.Elements := Elements;
    FLensFlare.Dynamic := ParserStruct.ReadAsBoolean('dynamic', True);
    FLensFlare.Visible := ParserStruct.ReadAsBoolean('visible', True);
    FLensFlare.GlowGradient.LoadFromStruct(ParserStruct.Child['glowgradient']);
    FLensFlare.RingGradient.LoadFromStruct(ParserStruct.Child['ringgradient']);
    FLensFlare.StreaksGradient.LoadFromStruct(ParserStruct.Child['streaksgradient']);
    FLensFlare.RaysGradient.LoadFromStruct(ParserStruct.Child['raysgradient']);
    FLensFlare.SecondariesGradient.LoadFromStruct(ParserStruct.Child['secondariesgradient']);
      FTexturedLensFlare.Size := ParserStruct.ReadAsInteger('texturedsize', 50);
    FTexturedLensFlare.Seed := ParserStruct.ReadAsInteger('texturedseed', 50);
    FTexturedLensFlare.NumSecs := ParserStruct.ReadAsInteger('texturednumsecs', 4);
    FTexturedLensFlare.AutoZTest := ParserStruct.ReadAsBoolean('texturedautoztest', True);
    FTexturedLensFlare.Visible := ParserStruct.ReadAsBoolean('texturedvisible', True);
    FTexturedLensFlare.ImgGlow.LoadFromStruct(ParserStruct.Child['imgglow']);
    FTexturedLensFlare.ImgGlowSec.LoadFromStruct(ParserStruct.Child['imgglowsec']);
    FTexturedLensFlare.ImgRays.LoadFromStruct(ParserStruct.Child['imgrays']);
    FTexturedLensFlare.ImgSecondaries.LoadFromStruct(ParserStruct.Child['imgsecondaries']);
    FTexturedLensFlare.ImgSec0.LoadFromStruct(ParserStruct.Child['imgsec0']);
    FTexturedLensFlare.ImgSec1.LoadFromStruct(ParserStruct.Child['imgsec1']);
    FTexturedLensFlare.ImgSec2.LoadFromStruct(ParserStruct.Child['imgsec2']);
    FTexturedLensFlare.ImgSec3.LoadFromStruct(ParserStruct.Child['imgsec3']);
    FTexturedLensFlare.ImgSec4.LoadFromStruct(ParserStruct.Child['imgsec4']);
    FTexturedLensFlare.ImgSec5.LoadFromStruct(ParserStruct.Child['imgsec5']);
    FTexturedLensFlare.GlowScaleX := ParserStruct.ReadAsSingle('GlowScaleX', 1);
    FTexturedLensFlare.GlowScaleY := ParserStruct.ReadAsSingle('GlowScaleY', 1);
    FTexturedLensFlare.GlowSecScaleX := ParserStruct.ReadAsSingle('GlowSecScaleX', 1);
    FTexturedLensFlare.GlowSecScaleY := ParserStruct.ReadAsSingle('GlowSecScaleY', 1);
    FTexturedLensFlare.RaysScaleX := ParserStruct.ReadAsSingle('RaysScaleX', 1);
    FTexturedLensFlare.RaysScaleY := ParserStruct.ReadAsSingle('RaysScaleY', 1);
    FTexturedLensFlare.RingScaleX := ParserStruct.ReadAsSingle('RingScaleX', 1);
    FTexturedLensFlare.RingScaleY := ParserStruct.ReadAsSingle('RingScaleY', 1);
    FTexturedLensFlare.RingMulX := ParserStruct.ReadAsSingle('RingMulX', 1.1);
    FTexturedLensFlare.RingMulY := ParserStruct.ReadAsSingle('RingMulY', 1.1);
    FTexturedLensFlare.SecondariesScaleX := ParserStruct.ReadAsSingle('SecondariesScaleX', 1);
    FTexturedLensFlare.SecondariesScaleY := ParserStruct.ReadAsSingle('SecondariesScaleY', 1);
    FTexturedLensFlare.Sec0ScaleX := ParserStruct.ReadAsSingle('Sec0ScaleX', 1);
    FTexturedLensFlare.Sec0ScaleY := ParserStruct.ReadAsSingle('Sec0ScaleY', 1);
    FTexturedLensFlare.Sec0MulX := ParserStruct.ReadAsSingle('Sec0MulX', 1.15);
    FTexturedLensFlare.Sec0MulY := ParserStruct.ReadAsSingle('Sec0MulY', 1.15);
    FTexturedLensFlare.Sec1ScaleX := ParserStruct.ReadAsSingle('Sec1ScaleX', 1);
    FTexturedLensFlare.Sec1ScaleY := ParserStruct.ReadAsSingle('Sec1ScaleY', 1);
    FTexturedLensFlare.Sec1MulX := ParserStruct.ReadAsSingle('Sec1MulX', 1.2);
    FTexturedLensFlare.Sec1MulY := ParserStruct.ReadAsSingle('Sec1MulY', 1.2);
    FTexturedLensFlare.Sec2ScaleX := ParserStruct.ReadAsSingle('Sec2ScaleX', 1);
    FTexturedLensFlare.Sec2ScaleY := ParserStruct.ReadAsSingle('Sec2ScaleY', 1);
    FTexturedLensFlare.Sec2MulX := ParserStruct.ReadAsSingle('Sec2MulX', 1.25);
    FTexturedLensFlare.Sec2MulY := ParserStruct.ReadAsSingle('Sec2MulY', 1.25);
    FTexturedLensFlare.Sec3ScaleX := ParserStruct.ReadAsSingle('Sec3ScaleX', 1);
    FTexturedLensFlare.Sec3ScaleY := ParserStruct.ReadAsSingle('Sec3ScaleY', 1);
    FTexturedLensFlare.Sec3MulX := ParserStruct.ReadAsSingle('Sec3MulX', 1.3);
    FTexturedLensFlare.Sec3MulY := ParserStruct.ReadAsSingle('Sec3MulY', 1.3);
    FTexturedLensFlare.Sec4ScaleX := ParserStruct.ReadAsSingle('Sec4ScaleX', 1);
    FTexturedLensFlare.Sec4ScaleY := ParserStruct.ReadAsSingle('Sec4ScaleY', 1);
    FTexturedLensFlare.Sec4MulX := ParserStruct.ReadAsSingle('Sec4MulX', 1.35);
    FTexturedLensFlare.Sec4MulY := ParserStruct.ReadAsSingle('Sec4MulY', 1.35);
    FTexturedLensFlare.Sec5ScaleX := ParserStruct.ReadAsSingle('Sec5ScaleX', 1);
    FTexturedLensFlare.Sec5ScaleY := ParserStruct.ReadAsSingle('Sec5ScaleY', 1);
    FTexturedLensFlare.Sec5MulX := ParserStruct.ReadAsSingle('Sec5MulX', 1.4);
    FTexturedLensFlare.Sec5MulY := ParserStruct.ReadAsSingle('Sec5MulY', 1.4);
    FTexturedLensFlare.InterpTime := ParserStruct.ReadAsInteger('InterpolationTime', 300);
    FTexturedLensFlare.OffsetX := ParserStruct.ReadAsSingle('OffsetX', 0);
    FTexturedLensFlare.OffsetY := ParserStruct.ReadAsSingle('OffsetY', 0);
    LensFlareTextured := ParserStruct.ReadAsBoolean('lensflaretextured', True);
  end;
  Parser.Free;
end;

procedure TXEnvironment.LfSaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    LfSaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXEnvironment.LfSaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct, ElementStruct: TOSWParserStruct;
  I: Integer;
  F: Single;
  B: Boolean;
begin
  try
    Parser := TOSWParserEx.Create;
    ParserStruct := Parser.AddSection(nil, '', '', '');
    I := FLensFlare.Size;
    ParserStruct.DoAsInteger(I, 'size');
    I := FLensFlare.Seed;
    ParserStruct.DoAsInteger(I, 'seed');
    F := FLensFlare.Squeeze;
    ParserStruct.DoAsSingle(F, 'squeeze');
    I := FLensFlare.NumStreaks;
    ParserStruct.DoAsInteger(I, 'numstreaks');
    F := FLensFlare.StreakWidth;
    ParserStruct.DoAsSingle(F, 'streakwidth');
    F := FLensFlare.StreakAngle;
    ParserStruct.DoAsSingle(F, 'streakangle');
    I := FLensFlare.NumSecs;
    ParserStruct.DoAsInteger(I, 'numsecs');
    I := FLensFlare.Resolution;
    ParserStruct.DoAsInteger(I, 'resolution');
    B := FLensFlare.AutoZTest;
    ParserStruct.DoAsBoolean(B, 'autoztest');
    B := FLensFlare.FlareIsNotOccluded;
    ParserStruct.DoAsBoolean(B, 'flareisnotoccluded');
    ElementStruct := ParserStruct.AddChild('flareelement');
    B := feGlow in FLensFlare.Elements;
    ElementStruct.DoAsBoolean(B, 'feGlow');
    B := feRing in FLensFlare.Elements;
    ElementStruct.DoAsBoolean(B, 'feRing');
    B := feStreaks in FLensFlare.Elements;
    ElementStruct.DoAsBoolean(B, 'feStreaks');
    B := feRays in FLensFlare.Elements;
    ElementStruct.DoAsBoolean(B, 'feRays');
    B := feSecondaries in FLensFlare.Elements;
    ElementStruct.DoAsBoolean(B, 'feSecondaries');
    B := FLensFlare.Dynamic;
    ParserStruct.DoAsBoolean(B, 'dynamic');
    B := FLensFlare.Visible;
    ParserStruct.DoAsBoolean(B, 'visible');
    FLensFlare.GlowGradient.SaveToStruct(ParserStruct.AddChild('glowgradient'));
    FLensFlare.RingGradient.SaveToStruct(ParserStruct.AddChild('ringgradient'));
    FLensFlare.StreaksGradient.SaveToStruct(ParserStruct.AddChild('streaksgradient'));
    FLensFlare.RaysGradient.SaveToStruct(ParserStruct.AddChild('raysgradient'));
    FLensFlare.SecondariesGradient.SaveToStruct(ParserStruct.AddChild('secondariesgradient'));
    I := FTexturedLensFlare.Size;
    ParserStruct.DoAsInteger(I, 'texturedsize');
    I := FTexturedLensFlare.Seed;
    ParserStruct.DoAsInteger(I, 'texturedseed');
    I := FTexturedLensFlare.NumSecs;
    ParserStruct.DoAsInteger(I, 'texturednumsecs');
    B := FTexturedLensFlare.AutoZTest;
    ParserStruct.DoAsBoolean(B, 'texturedautoztest');
    B := FTexturedLensFlare.Visible;
    ParserStruct.DoAsBoolean(B, 'texturedvisible');
    FTexturedLensFlare.ImgGlow.SaveToStruct(ParserStruct.AddChild('imgglow'));
    FTexturedLensFlare.ImgGlowSec.SaveToStruct(ParserStruct.AddChild('imgglowsec'));
    FTexturedLensFlare.ImgRays.SaveToStruct(ParserStruct.AddChild('imgrays'));
    FTexturedLensFlare.ImgSecondaries.SaveToStruct(ParserStruct.AddChild('imgsecondaries'));
    FTexturedLensFlare.ImgSec0.SaveToStruct(ParserStruct.AddChild('imgsec0'));
    FTexturedLensFlare.ImgSec1.SaveToStruct(ParserStruct.AddChild('imgsec1'));
    FTexturedLensFlare.ImgSec2.SaveToStruct(ParserStruct.AddChild('imgsec2'));
    FTexturedLensFlare.ImgSec3.SaveToStruct(ParserStruct.AddChild('imgsec3'));
    FTexturedLensFlare.ImgSec4.SaveToStruct(ParserStruct.AddChild('imgsec4'));
    FTexturedLensFlare.ImgSec5.SaveToStruct(ParserStruct.AddChild('imgsec5'));
    ParserStruct.WriteAsSingle('GlowScaleX', FTexturedLensFlare.GlowScaleX);
    ParserStruct.WriteAsSingle('GlowScaleY', FTexturedLensFlare.GlowScaleY);
    ParserStruct.WriteAsSingle('GlowSecScaleX', FTexturedLensFlare.GlowSecScaleX);
    ParserStruct.WriteAsSingle('GlowSecScaleY', FTexturedLensFlare.GlowSecScaleY);
    ParserStruct.WriteAsSingle('RaysScaleX', FTexturedLensFlare.RaysScaleX);
    ParserStruct.WriteAsSingle('RaysScaleY', FTexturedLensFlare.RaysScaleY);
    ParserStruct.WriteAsSingle('RingScaleX', FTexturedLensFlare.RingScaleX);
    ParserStruct.WriteAsSingle('RingScaleY', FTexturedLensFlare.RingScaleY);
    ParserStruct.WriteAsSingle('RingMulX', FTexturedLensFlare.RingMulX);
    ParserStruct.WriteAsSingle('RingMulY', FTexturedLensFlare.RingMulY);
    ParserStruct.WriteAsSingle('SecondariesScaleX', FTexturedLensFlare.SecondariesScaleX);
    ParserStruct.WriteAsSingle('SecondariesScaleY', FTexturedLensFlare.SecondariesScaleY);
    ParserStruct.WriteAsSingle('Sec0ScaleX', FTexturedLensFlare.Sec0ScaleX);
    ParserStruct.WriteAsSingle('Sec0ScaleY', FTexturedLensFlare.Sec0ScaleY);
    ParserStruct.WriteAsSingle('Sec0MulX', FTexturedLensFlare.Sec0MulX);
    ParserStruct.WriteAsSingle('Sec0MulY', FTexturedLensFlare.Sec0MulY);
    ParserStruct.WriteAsSingle('Sec1ScaleX', FTexturedLensFlare.Sec1ScaleX);
    ParserStruct.WriteAsSingle('Sec1ScaleY', FTexturedLensFlare.Sec1ScaleY);
    ParserStruct.WriteAsSingle('Sec1MulX', FTexturedLensFlare.Sec1MulX);
    ParserStruct.WriteAsSingle('Sec1MulY', FTexturedLensFlare.Sec1MulY);
    ParserStruct.WriteAsSingle('Sec2ScaleX', FTexturedLensFlare.Sec2ScaleX);
    ParserStruct.WriteAsSingle('Sec2ScaleY', FTexturedLensFlare.Sec2ScaleY);
    ParserStruct.WriteAsSingle('Sec2MulX', FTexturedLensFlare.Sec2MulX);
    ParserStruct.WriteAsSingle('Sec2MulY', FTexturedLensFlare.Sec2MulY);
    ParserStruct.WriteAsSingle('Sec3ScaleX', FTexturedLensFlare.Sec3ScaleX);
    ParserStruct.WriteAsSingle('Sec3ScaleY', FTexturedLensFlare.Sec3ScaleY);
    ParserStruct.WriteAsSingle('Sec3MulX', FTexturedLensFlare.Sec3MulX);
    ParserStruct.WriteAsSingle('Sec3MulY', FTexturedLensFlare.Sec3MulY);
    ParserStruct.WriteAsSingle('Sec4ScaleX', FTexturedLensFlare.Sec4ScaleX);
    ParserStruct.WriteAsSingle('Sec4ScaleY', FTexturedLensFlare.Sec4ScaleY);
    ParserStruct.WriteAsSingle('Sec4MulX', FTexturedLensFlare.Sec4MulX);
    ParserStruct.WriteAsSingle('Sec4MulY', FTexturedLensFlare.Sec4MulY);
    ParserStruct.WriteAsSingle('Sec5ScaleX', FTexturedLensFlare.Sec5ScaleX);
    ParserStruct.WriteAsSingle('Sec5ScaleY', FTexturedLensFlare.Sec5ScaleY);
    ParserStruct.WriteAsSingle('Sec5MulX', FTexturedLensFlare.Sec5MulX);
    ParserStruct.WriteAsSingle('Sec5MulY', FTexturedLensFlare.Sec5MulY);
    B := LensFlareTextured;
    ParserStruct.DoAsBoolean(B, 'lensflaretextured');
    ParserStruct.WriteAsInteger('InterpolationTime', FTexturedLensFlare.InterpTime);
    ParserStruct.WriteAsSingle('OffsetX', FTexturedLensFlare.OffsetX);
    ParserStruct.WriteAsSingle('OffsetY', FTexturedLensFlare.OffsetY);
    Parser.SaveToStream(Stream);
    Parser.Free;
  finally
  end;
end;

procedure TXEnvironment.LfLoadFromBinStream(Stream: TStream);
var
  B: Boolean;
  F: Single;
  I: Integer;
begin
  if Stream = nil then
    Exit;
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
  Stream.Read(F, 4);
  FLensFlare.GlowGradient.FromColor.Red := F;
  Stream.Read(F, 4);
  FLensFlare.GlowGradient.FromColor.Green := F;
  Stream.Read(F, 4);
  FLensFlare.GlowGradient.FromColor.Blue := F;
  Stream.Read(F, 4);
  FLensFlare.GlowGradient.FromColor.Alpha := F;
  Stream.Read(F, 4);
  FLensFlare.GlowGradient.ToColor.Red := F;
  Stream.Read(F, 4);
  FLensFlare.GlowGradient.ToColor.Green := F;
  Stream.Read(F, 4);
  FLensFlare.GlowGradient.ToColor.Blue := F;
  Stream.Read(F, 4);
  FLensFlare.GlowGradient.ToColor.Alpha := F;
  Stream.Read(F, 4);
  FLensFlare.RingGradient.FromColor.Red := F;
  Stream.Read(F, 4);
  FLensFlare.RingGradient.FromColor.Green := F;
  Stream.Read(F, 4);
  FLensFlare.RingGradient.FromColor.Blue := F;
  Stream.Read(F, 4);
  FLensFlare.RingGradient.FromColor.Alpha := F;
  Stream.Read(F, 4);
  FLensFlare.RingGradient.ToColor.Red := F;
  Stream.Read(F, 4);
  FLensFlare.RingGradient.ToColor.Green := F;
  Stream.Read(F, 4);
  FLensFlare.RingGradient.ToColor.Blue := F;
  Stream.Read(F, 4);
  FLensFlare.RingGradient.ToColor.Alpha := F;
  Stream.Read(F, 4);
  FLensFlare.StreaksGradient.FromColor.Red := F;
  Stream.Read(F, 4);
  FLensFlare.StreaksGradient.FromColor.Green := F;
  Stream.Read(F, 4);
  FLensFlare.StreaksGradient.FromColor.Blue := F;
  Stream.Read(F, 4);
  FLensFlare.StreaksGradient.FromColor.Alpha := F;
  Stream.Read(F, 4);
  FLensFlare.StreaksGradient.ToColor.Red := F;
  Stream.Read(F, 4);
  FLensFlare.StreaksGradient.ToColor.Green := F;
  Stream.Read(F, 4);
  FLensFlare.StreaksGradient.ToColor.Blue := F;
  Stream.Read(F, 4);
  FLensFlare.StreaksGradient.ToColor.Alpha := F;
  Stream.Read(F, 4);
  FLensFlare.RaysGradient.FromColor.Red := F;
  Stream.Read(F, 4);
  FLensFlare.RaysGradient.FromColor.Green := F;
  Stream.Read(F, 4);
  FLensFlare.RaysGradient.FromColor.Blue := F;
  Stream.Read(F, 4);
  FLensFlare.RaysGradient.FromColor.Alpha := F;
  Stream.Read(F, 4);
  FLensFlare.RaysGradient.ToColor.Red := F;
  Stream.Read(F, 4);
  FLensFlare.RaysGradient.ToColor.Green := F;
  Stream.Read(F, 4);
  FLensFlare.RaysGradient.ToColor.Blue := F;
  Stream.Read(F, 4);
  FLensFlare.RaysGradient.ToColor.Alpha := F;
  Stream.Read(F, 4);
  FLensFlare.SecondariesGradient.FromColor.Red := F;
  Stream.Read(F, 4);
  FLensFlare.SecondariesGradient.FromColor.Green := F;
  Stream.Read(F, 4);
  FLensFlare.SecondariesGradient.FromColor.Blue := F;
  Stream.Read(F, 4);
  FLensFlare.SecondariesGradient.FromColor.Alpha := F;
  Stream.Read(F, 4);
  FLensFlare.SecondariesGradient.ToColor.Red := F;
  Stream.Read(F, 4);
  FLensFlare.SecondariesGradient.ToColor.Green := F;
  Stream.Read(F, 4);
  FLensFlare.SecondariesGradient.ToColor.Blue := F;
  Stream.Read(F, 4);
  FLensFlare.SecondariesGradient.ToColor.Alpha := F;
  Stream.Read(I, 4);
  FTexturedLensFlare.Size := I;
  Stream.Read(I, 4);
  FTexturedLensFlare.Seed := I;
  Stream.Read(I, 4);
  FTexturedLensFlare.NumSecs := I;
  Stream.Read(B, 1);
  FTexturedLensFlare.AutoZTest := B;
  Stream.Read(B, 1);
  FTexturedLensFlare.Visible := B;
  Stream.Read(F, 4);
  FTexturedLensFlare.GlowScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.GlowScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.GlowSecScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.GlowSecScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.RaysScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.RaysScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.RingScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.RingScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.RingMulX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.RingMulY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.SecondariesScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.SecondariesScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec0ScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec0ScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec0MulX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec0MulY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec1ScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec1ScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec1MulX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec1MulY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec2ScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec2ScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec2MulX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec2MulY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec3ScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec3ScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec3MulX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec3MulY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec4ScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec4ScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec4MulX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec4MulY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec5ScaleX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec5ScaleY := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec5MulX := F;
  Stream.Read(F, 4);
  FTexturedLensFlare.Sec5MulY := F;
  Stream.Read(B, 1);
  LensFlareTextured := B;
  Stream.Read(I, 4);
  FTexturedLensFlare.InterpTime := I;
end;

procedure TXEnvironment.LfSaveToBinStream(Stream: TStream);
var
  B: Boolean;
  F: Single;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  I := FLensFlare.Size;
  Stream.Write(I, 4);
  I := FLensFlare.Seed;
  Stream.Write(I, 4);
  F := FLensFlare.Squeeze;
  Stream.Write(F, 4);
  I := FLensFlare.NumStreaks;
  Stream.Write(I, 4);
  F := FLensFlare.StreakWidth;
  Stream.Write(F, 4);
  I := FLensFlare.NumSecs;
  Stream.Write(I, 4);
  I := FLensFlare.Resolution;
  Stream.Write(I, 4);
  B := FLensFlare.AutoZTest;
  Stream.Write(B, 1);
  B := FLensFlare.FlareIsNotOccluded;
  Stream.Write(B, 1);
  B := feGlow in FLensFlare.Elements;
  Stream.Write(B, 1);
  B := feRing in FLensFlare.Elements;
  Stream.Write(B, 1);
  B := feStreaks in FLensFlare.Elements;
  Stream.Write(B, 1);
  B := feRays in FLensFlare.Elements;
  Stream.Write(B, 1);
  B := feSecondaries in FLensFlare.Elements;
  Stream.Write(B, 1);
  B := FLensFlare.Dynamic;
  Stream.Write(B, 1);
  B := FLensFlare.Visible;
  Stream.Write(B, 1);
  F := FLensFlare.GlowGradient.FromColor.Red;
  Stream.Write(F, 4);
  F := FLensFlare.GlowGradient.FromColor.Green;
  Stream.Write(F, 4);
  F := FLensFlare.GlowGradient.FromColor.Blue;
  Stream.Write(F, 4);
  F := FLensFlare.GlowGradient.FromColor.Alpha;
  Stream.Write(F, 4);
  F := FLensFlare.GlowGradient.ToColor.Red;
  Stream.Write(F, 4);
  F := FLensFlare.GlowGradient.ToColor.Green;
  Stream.Write(F, 4);
  F := FLensFlare.GlowGradient.ToColor.Blue;
  Stream.Write(F, 4);
  F := FLensFlare.GlowGradient.ToColor.Alpha;
  Stream.Write(F, 4);
  F := FLensFlare.RingGradient.FromColor.Red;
  Stream.Write(F, 4);
  F := FLensFlare.RingGradient.FromColor.Green;
  Stream.Write(F, 4);
  F := FLensFlare.RingGradient.FromColor.Blue;
  Stream.Write(F, 4);
  F := FLensFlare.RingGradient.FromColor.Alpha;
  Stream.Write(F, 4);
  F := FLensFlare.RingGradient.ToColor.Red;
  Stream.Write(F, 4);
  F := FLensFlare.RingGradient.ToColor.Green;
  Stream.Write(F, 4);
  F := FLensFlare.RingGradient.ToColor.Blue;
  Stream.Write(F, 4);
  F := FLensFlare.RingGradient.ToColor.Alpha;
  Stream.Write(F, 4);
  F := FLensFlare.StreaksGradient.FromColor.Red;
  Stream.Write(F, 4);
  F := FLensFlare.StreaksGradient.FromColor.Green;
  Stream.Write(F, 4);
  F := FLensFlare.StreaksGradient.FromColor.Blue;
  Stream.Write(F, 4);
  F := FLensFlare.StreaksGradient.FromColor.Alpha;
  Stream.Write(F, 4);
  F := FLensFlare.StreaksGradient.ToColor.Red;
  Stream.Write(F, 4);
  F := FLensFlare.StreaksGradient.ToColor.Green;
  Stream.Write(F, 4);
  F := FLensFlare.StreaksGradient.ToColor.Blue;
  Stream.Write(F, 4);
  F := FLensFlare.StreaksGradient.ToColor.Alpha;
  Stream.Write(F, 4);
  F := FLensFlare.RaysGradient.FromColor.Red;
  Stream.Write(F, 4);
  F := FLensFlare.RaysGradient.FromColor.Green;
  Stream.Write(F, 4);
  F := FLensFlare.RaysGradient.FromColor.Blue;
  Stream.Write(F, 4);
  F := FLensFlare.RaysGradient.FromColor.Alpha;
  Stream.Write(F, 4);
  F := FLensFlare.RaysGradient.ToColor.Red;
  Stream.Write(F, 4);
  F := FLensFlare.RaysGradient.ToColor.Green;
  Stream.Write(F, 4);
  F := FLensFlare.RaysGradient.ToColor.Blue;
  Stream.Write(F, 4);
  F := FLensFlare.RaysGradient.ToColor.Alpha;
  Stream.Write(F, 4);
  F := FLensFlare.SecondariesGradient.FromColor.Red;
  Stream.Write(F, 4);
  F := FLensFlare.SecondariesGradient.FromColor.Green;
  Stream.Write(F, 4);
  F := FLensFlare.SecondariesGradient.FromColor.Blue;
  Stream.Write(F, 4);
  F := FLensFlare.SecondariesGradient.FromColor.Alpha;
  Stream.Write(F, 4);
  F := FLensFlare.SecondariesGradient.ToColor.Red;
  Stream.Write(F, 4);
  F := FLensFlare.SecondariesGradient.ToColor.Green;
  Stream.Write(F, 4);
  F := FLensFlare.SecondariesGradient.ToColor.Blue;
  Stream.Write(F, 4);
  F := FLensFlare.SecondariesGradient.ToColor.Alpha;
  Stream.Write(F, 4);
  I := FTexturedLensFlare.Size;
  Stream.Write(I, 4);
  I := FTexturedLensFlare.Seed;
  Stream.Write(I, 4);
  I := FTexturedLensFlare.NumSecs;
  Stream.Write(I, 4);
  B := FTexturedLensFlare.AutoZTest;
  Stream.Write(B, 1);
  B := FTexturedLensFlare.Visible;
  Stream.Write(B, 1);
  F := FTexturedLensFlare.GlowScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.GlowScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.GlowSecScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.GlowSecScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.RaysScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.RaysScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.RingScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.RingScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.RingMulX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.RingMulY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.SecondariesScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.SecondariesScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec0ScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec0ScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec0MulX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec0MulY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec1ScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec1ScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec1MulX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec1MulY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec2ScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec2ScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec2MulX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec2MulY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec3ScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec3ScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec3MulX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec3MulY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec4ScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec4ScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec4MulX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec4MulY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec5ScaleX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec5ScaleY;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec5MulX;
  Stream.Write(F, 4);
  F := FTexturedLensFlare.Sec5MulY;
  Stream.Write(F, 4);
  B := LensFlareTextured;
  Stream.Write(B, 1);
  I := FTexturedLensFlare.InterpTime;
  Stream.Write(I, 4);
end;

procedure TXEnvironment.MoonLoadFromFile(const AFileName: string);
var
  Stream: TStream;
begin
  if FileStreamExists(AFileName) then
  begin
    Stream := CreateFileStream(AFileName);
    try
      MoonLoadFromStream(Stream);
      FMoonFileName := AFileName;
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXEnvironment.MoonLoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct: TOSWParserStruct;
  I: Integer;
  B: Boolean;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  ParserStruct := Parser.Section[0];
  if ParserStruct <> nil then
  begin
    I := 50;
    ParserStruct.DoAsInteger(I, 'size');
    FMoon.Size := I;
    I := 50;
    ParserStruct.DoAsInteger(I, 'numsecs');
    FMoon.NumSecs := I;
    I := 50;
    ParserStruct.DoAsInteger(I, 'seed');
    FMoon.Seed := I;
    B := True;
    ParserStruct.DoAsBoolean(B, 'autoztest');
    FMoon.AutoZTest := B;
    B := True;
    ParserStruct.DoAsBoolean(B, 'visible');
    FMoon.Visible := B;
    FMoon.ImgGlow.LoadFromStruct(ParserStruct.Child['imgglow']);
    FMoon.ImgRays.LoadFromStruct(ParserStruct.Child['imgrays']);
    FMoon.ImgSecondaries.LoadFromStruct(ParserStruct.Child['imgsecondaries']);
  end;
  Parser.Free;
end;

procedure TXEnvironment.MoonSaveToFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    MoonSaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXEnvironment.MoonSaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  ParserStruct: TOSWParserStruct;
  I: Integer;
  B: Boolean;
begin
  Parser := TOSWParserEx.Create;
  ParserStruct := Parser.AddSection(nil, '', '', '');
  I := FMoon.Size;
  ParserStruct.DoAsInteger(I, 'size');
  I := FMoon.NumSecs;
  ParserStruct.DoAsInteger(I, 'numsecs');
  I := FMoon.Seed;
  ParserStruct.DoAsInteger(I, 'seed');
  B := FMoon.AutoZTest;
  ParserStruct.DoAsBoolean(B, 'autoztest');
  B := FMoon.Visible;
  ParserStruct.DoAsBoolean(B, 'visible');
  FMoon.ImgGlow.SaveToStruct(ParserStruct.AddChild('imgglow'));
  FMoon.ImgRays.SaveToStruct(ParserStruct.AddChild('imgrays'));
  FMoon.ImgSecondaries.SaveToStruct(ParserStruct.AddChild('imgsecondaries'));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXEnvironment.MoonLoadFromBinStream(Stream: TStream);
var
  M: TOSWTextureLensFlare;
  B: Boolean;
  I: Integer;
begin
  if Stream = nil then
    Exit;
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

procedure TXEnvironment.MoonSaveToBinStream(Stream: TStream);
var
  M: TOSWTextureLensFlare;
  B: Boolean;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  M := FMoon;
  I := M.Size;
  Stream.Write(I, 4);
  I := M.Seed;
  Stream.Write(I, 4);
  I := M.NumSecs;
  Stream.Write(I, 4);
  B := M.AutoZTest;
  Stream.Write(B, 1);
  B := M.Visible;
  Stream.Write(B, 1);
end;

function TXEnvironment.LensFlareCoordsEx(SunriseHour, SunriseMinute, SunriseSecond, DawnHour, DawnMinute, DawnSecond: Word; ZOffset, Angle: Single): TVector;
  function OrbitPosition(Hour, Minute, Second: Word): TVector;
  var
    Current, Sunrise, Dawn, F, Phase: Single;
  begin
    Sunrise := SunriseHour * 3600 + SunriseMinute * 60 + SunriseSecond;
    Dawn := DawnHour * 3600 + DawnMinute * 60 + DawnSecond;
    Current := Hour * 3600 + Minute * 60 + Second;
    Phase := 0;
    if Sunrise > Dawn then
    begin
      F := Sunrise;
      Sunrise := Dawn;
      Dawn := F;
      Phase := Pi;
    end;
    if Current > Sunrise then
      F := (Current - Sunrise) / (Dawn - Sunrise)
    else
    begin
      Dawn := Dawn - Sunrise;
      Current := 86400 - (Sunrise - Current);
      F := (Current - Dawn) / (86400 - Dawn) + 1 - 1 / 24;
    end;
    F := Lerp(0, Pi, F);
    Result[0] := Cos(DegToRad(Angle)) * Cos(F + Phase);
    Result[1] := Cos(DegToRad(Angle)) * Sin(F + Phase);
    Result[2] := Sin(DegToRad(Angle)) * Sin(F) + ZOffset;
    Result[3] := 1;
  end;

begin
  if FDateTimeManager = nil then
    Exit;
  Result := OrbitPosition(FDateTimeManager.Hour, FDateTimeManager.Minute, FDateTimeManager.Second);
  if (FLightPatterns <> nil) and FLightPatterns.IsBlended then
    Result := VectorLerp(Result, OrbitPosition(FLightPatterns.BlendToPattern.DateTimeHour,
      FLightPatterns.BlendToPattern.DateTimeMinute, FLightPatterns.BlendToPattern.DateTimeSecond),
      FLightPatterns.BlendToPatternLerp);
end;

function TXEnvironment.DateTimeBlendedHour: Word;
begin
  if (FLightPatterns <> nil) and FLightPatterns.IsBlended then
    Result := OSWGeometry.Round(Lerp(FDateTimeManager.Hour, FLightPatterns.BlendToPattern.DateTimeHour,
      FLightPatterns.BlendToPatternLerp))
  else
    Result := FDateTimeManager.Hour;
end;

end.

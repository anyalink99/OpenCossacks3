unit XEnvironment;
{$IFDEF FPC}{$MODE DELPHI}{$H+}{$ENDIF}

interface

uses XHorizonRender, OSWMisc, Math, OSWGeometry, XSkyDome, Classes, OSWScene, OSWLensFlare, XAir, XDateTimeManager, XClouds, XLightSourceManager, XColorTable, XLightPatterns, XSedimentInterface, OSWState, OSWTexture;

type
  TXEnvironment = class(TOSWBaseSceneObject) // @size $104
  public
    FEnvironmentVisible: Boolean; // @offset $A0
    FActive: Boolean; // @offset $A1
    FDateTimeManager: TXDateTimeManager; // @offset $A4
    FColorTableInterface: TXColorTableInterface; // @offset $A8
    Sky: TXSkyDome; // @offset $AC
    FAir: TXAir; // @offset $B0
    FCloudsBlock: TXCloudsBlock; // @offset $B4
    FLensFlare: TOSWLensFlare; // @offset $B8
    TexturedFlare: TOSWTextureLensFlare; // @offset $BC
    MoonFlare: TOSWTextureLensFlare; // @offset $C0
    FLightSourceManager: TXLightSourceManager; // @offset $C4
    FParticleCubeManager: TXParticleCubeManager; // @offset $C8
    FHorizon: TXHorizonRender; // @offset $CC
    FLensFlareSunriseHour: Word; // @offset $D0
    FLensFlareDawnHour: Word; // @offset $D2
    FLensFlareOrbitRadius: Single; // @offset $D4
    FLensFlareZOffset: Single; // @offset $D8
    FLensFlareAngle: Single; // @offset $DC
    FMoonSunriseHour: Word; // @offset $E0
    FMoonDawnHour: Word; // @offset $E2
    FMoonOrbitRadius: Single; // @offset $E4
    FMoonZOffset: Single; // @offset $E8
    FMoonAngle: Single; // @offset $EC
    EnvironmentFileName: AnsiString; // @offset $F0
    FlareFileName: AnsiString; // @offset $F4
    FMoonFileName: AnsiString; // @offset $F8
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $59D2D8 @slot $30
    procedure DoUpdate; // @addr $59D330
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $59DE20 @slot $98
    function LensFlareCoords(StartHour, StartMinute, StartSecond, EndHour, EndMinute, EndSecond: Word): TVector; // @unbound
    function LensFlareCoordsEx(StartHour, StartMinute, StartSecond, EndHour, EndMinute, EndSecond: Word; ZOffset, Angle: Single): TVector; // @addr $5A193C @ida "void __userpurge $name(void *Self@<eax>, unsigned short StartHour@<dx>, unsigned short StartMinute@<cx>, float *Result@<^0>, float Angle@<^4>, float ZOffset@<^8>, unsigned short EndSecond@<^12>, unsigned short EndMinute@<^16>, unsigned short EndHour@<^20>, unsigned short StartSecond@<^24>);"
    function DateTimeBlendedYear: Word; // @unbound
    function DateTimeBlendedMonth: Word; // @unbound
    function DateTimeBlendedDay: Word; // @unbound
    function DateTimeBlendedMinute: Word; // @unbound
    function DateTimeBlendedSecond: Word; // @unbound
    function DateTimeBlendedHour: Word; // @addr $5A1A1C
    procedure DoRenderSec(var RCI: TRenderContextInfo); // @addr $59DD34
    procedure LFAssignFrom(Data: TXLensFlareData); // @addr $59DE7C
    procedure LFBlend(SwitchFlare: Boolean); // @addr $59DEBC
  public
    FProgressTime: Single; // @offset $FC
    FLightPatterns: TXLightPatterns; // @offset $100
    procedure SetLightPatterns(Value: TXLightPatterns); // @addr $59D064
    constructor Create(AOwner: TComponent); override; // @addr $59D074 @slot $2C
    destructor Destroy; override; // @addr $59D244
    procedure PrepareData; // @addr $59DF54
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromBinStream(Stream: TStream); // @addr $59E674
    procedure SaveToBinStream(Stream: TStream); // @addr $59E890
    function GetLensFlareTextured: Boolean; // @addr $59E024
    procedure SetLensFlareTextured(Value: Boolean); // @addr $59E038
    procedure LFSaveToFile(const FileName: AnsiString); // @unbound
    procedure LFLoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure LFSaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LFSaveToStream(Stream: TStream); // @unbound
    procedure LFLoadFromBinStream(Stream: TStream); // @addr $59FA88
    procedure LFSaveToBinStream(Stream: TStream); // @addr $5A07E8
    procedure LFLoadFromStream(Stream: TStream); // @addr $59EAD4
    procedure MoonSaveToFile(const FileName: AnsiString); // @unbound
    procedure MoonLoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure MoonSaveToBinFile(const FileName: AnsiString); // @unbound
    procedure MoonSaveToStream(Stream: TStream); // @unbound
    procedure MoonLoadFromBinStream(Stream: TStream); // @addr $5A164C
    procedure MoonSaveToBinStream(Stream: TStream); // @addr $5A16EC
    procedure MoonLoadFromStream(Stream: TStream); // @addr $5A1470
    procedure LoadFromStream(Stream: TStream); // @addr $59E0D4
    procedure LoadFromFile(const FileName: AnsiString); // @addr $59E068
    procedure LFLoadFromFile(const FileName: AnsiString); // @addr $59EA68
    procedure MoonLoadFromFile(const FileName: AnsiString); // @addr $5A1404
  published
    property Active: Boolean read FActive write FActive;
    property Visible: Boolean read FEnvironmentVisible write FEnvironmentVisible;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager;
    property SkyDome: TXSkyDome read Sky;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface;
    property Air: TXAir read FAir;
    property CloudsBlock: TXCloudsBlock read FCloudsBlock;
    property LensFlare: TOSWLensFlare read FLensFlare;
    property TexturedLensFlare: TOSWTextureLensFlare read TexturedFlare;
    property Moon: TOSWTextureLensFlare read MoonFlare;
    property LightSourceManager: TXLightSourceManager read FLightSourceManager;
    property ParticleCubeManager: TXParticleCubeManager read FParticleCubeManager write FParticleCubeManager;
    property HorizonRender: TXHorizonRender read FHorizon write FHorizon;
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
    property FileName: AnsiString read EnvironmentFileName;
    property LensFlareFileName: AnsiString read FlareFileName;
    property MoonFileName: AnsiString read FMoonFileName;
    property BackLightLerpFactor: Single read FProgressTime;
    property LightPatterns: TXLightPatterns read FLightPatterns write SetLightPatterns;
  end;

implementation

uses SysUtils, OSWSerializer, OSWOpenGL, XMisc, OSWXOpenGL, XCamera, OSWApplicationFileIO{$IFDEF FPC}{$IFNDEF LINUX}, XPortSettings{$ENDIF}{$ENDIF};

{ @routine $59D064 TXEnvironment_SetLightPatterns }
procedure TXEnvironment.SetLightPatterns(Value: TXLightPatterns);
begin
  FLightPatterns := Value;
  ColorTableInterface.LightPatterns := Value;
end;
{ @end $59D064 }

{ @routine $59D074 TXEnvironment_Create }
constructor TXEnvironment.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ObjectStyle := [osDirectDraw];
  FDateTimeManager := TXDateTimeManager.Create;
  DateTimeManager.Activate;
  FColorTableInterface := TXColorTableInterface.Create;
  ColorTableInterface.SetDateTimeManager(DateTimeManager);
  Sky := TXSkyDome(AddNewChild(TXSkyDome));
  Sky.SetDateTimeManager(DateTimeManager);
  Sky.SetColorTableInterface(ColorTableInterface);
  FAir := TXAir.Create;
  Air.SetDateTimeManager(DateTimeManager);
  FCloudsBlock := TXCloudsBlock(AddNewChild(TXCloudsBlock));
  CloudsBlock.Air := Air;
  CloudsBlock.DateTimeManager := DateTimeManager;
  CloudsBlock.ColorTableInterface := ColorTableInterface;
  MoonFlare := TOSWTextureLensFlare(AddNewChild(TOSWTextureLensFlare));
  MoonFlare.SetAutoZTest(False);
  FLensFlare := TOSWLensFlare(AddNewChild(TOSWLensFlare));
  LensFlare.SetVisible(True);
  TexturedFlare := TOSWTextureLensFlare(AddNewChild(TOSWTextureLensFlare));
  TexturedFlare.SetVisible(False);
  TexturedFlare.SetAutoZTest(False);
  FLightSourceManager := TXLightSourceManager.Create(Scene);
  ParticleCubeManager := TXParticleCubeManager.Create;
  FDirection.SetAsVector(PointMake(-1, 0, 0));
  FLightPatterns := nil;
  PrepareData;
end;
{ @end $59D074 }

{ @routine $59D244 TXEnvironment_Destroy }
destructor TXEnvironment.Destroy;
begin
  DateTimeManager.Free;
  Sky.Free;
  ColorTableInterface.Free;
  Air.Free;
  CloudsBlock.Free;
  LensFlare.Free;
  TexturedFlare.Free;
  MoonFlare.Free;
  LightSourceManager.Free;
  ParticleCubeManager.Free;
  inherited Destroy;
end;
{ @end $59D244 }

{ @routine $59D2D8 TXEnvironment_DoProgress }
procedure TXEnvironment.DoProgress(const Times: TProgressTimes);
begin
  if FActive and Assigned(Scene.CurrentBuffer) then
  begin
    if Assigned(DateTimeManager) then DateTimeManager.DoProgress(Times);
    if Assigned(Air) then Air.DoProgress(Times);
    if Assigned(FLightPatterns) then FLightPatterns.DoProgress(Times);
    inherited DoProgress(Times);
  end;
end;
{ @end $59D2D8 }

{ @routine $59D330 TXEnvironment_DoUpdate }
procedure TXEnvironment.DoUpdate;
var
  MoonPosition, SunPosition, SunFlarePosition, FogFront, FogBack, FogColor: TVector;
  FlarePosition, Direction: TAffineVector;
  Dot, Distance: Single;
  CameraPosition, CameraDirection: TVector;
  Light: TOSWLightSource;
  MaximumDistance, CameraBlend, Blend: Single;
  SavedFogStart, ScaledFogStart, SavedFogEnd, ScaledFogEnd, Density, ScaledDensity: Single;
{$IFDEF FPC}{$IFNDEF LINUX}
  PortSettings: PPortSettings;
  FarDist, ExtFogStart, ExtFogEnd, OrigFogEnd, FogScale, CurDensity, MaxDensity: Single;
{$ENDIF}{$ENDIF}
begin
  if Assigned(ColorTableInterface) and Assigned(Scene) and Assigned(Scene.CurrentBuffer) and
    Assigned(Scene.CurrentCamera) and Assigned(DateTimeManager) and Assigned(LightSourceManager) then
  begin
    Scene.CurrentBuffer.AmbientColor.SetColorVector(ColorTableInterface.GetAmbient);
    if (LightSourceManager.GetMoonLight <> nil) then
      MoonPosition := LightSourceManager.GetMoonLight.GetAbsolutePosition
    else
      MoonPosition := VectorScale(LensFlareCoordsEx(FMoonSunriseHour, 0, 0,
        FMoonDawnHour, 0, 0, FMoonZOffset, FMoonAngle), FMoonOrbitRadius);
    MoonFlare.SetAbsolutePosition(VectorAdd(MoonPosition, Scene.CurrentCamera.GetAbsolutePosition));
    if (LightSourceManager.GetLensFlareLight <> nil) then
      SunPosition := LightSourceManager.GetLensFlareLight.GetAbsolutePosition
    else
      SunPosition := VectorScale(LensFlareCoordsEx(FLensFlareSunriseHour, 0, 0,
        FLensFlareDawnHour, 0, 0, FLensFlareZOffset, FLensFlareAngle), FLensFlareOrbitRadius);
    SunFlarePosition := VectorAdd(SunPosition, Scene.CurrentCamera.GetAbsolutePosition);
    LensFlare.SetAbsolutePosition(SunFlarePosition);
    TexturedFlare.SetAbsolutePosition(SunFlarePosition);
    Light := LightSourceManager.GetMainLight;
    if Assigned(Light) then
    begin
      if (DateTimeBlendedHour >= FLensFlareSunriseHour) and (DateTimeBlendedHour < FLensFlareDawnHour) then
      begin
        if LightSourceManager.Attached then Light.SetAbsolutePosition(SunPosition);
        Light.Ambient.SetColorVector(ColorTableInterface.GetLSAmbient);
        Light.Diffuse.SetColorVector(ColorTableInterface.GetLSDiffuse);
        Light.Specular.SetColorVector(ColorTableInterface.GetLSSpecular);
      end;
      if (DateTimeBlendedHour >= FMoonSunriseHour) or (DateTimeBlendedHour < FMoonDawnHour) then
      begin
        if LightSourceManager.Attached then Light.SetAbsolutePosition(MoonPosition);
        Light.Ambient.SetColorVector(ColorTableInterface.GetMoonAmbient);
        Light.Diffuse.SetColorVector(ColorTableInterface.GetMoonDiffuse);
        Light.Specular.SetColorVector(ColorTableInterface.GetMoonSpecular);
      end;
      if Light.LightStyle = lsParallel then
        Light.SpotDirection.SetAsVector(Light.GetAbsolutePosition);
    end;
    if Assigned(Sky.Material.LibMaterial) and (Sky.Material.LibMaterial.Tag = 1) then
    begin
      if Assigned(FLightPatterns) and Sky.BlendMode and Assigned(Sky.BlendLibMaterial) and
        (Sky.BlendLibMaterial.Tag = 1) then
      begin
        FogFront := VectorLerp(Sky.Material.LibMaterial.Material.FrontProperties.Ambient.Channels,
          Sky.BlendLibMaterial.Material.FrontProperties.Ambient.Channels, FLightPatterns.BlendFactor);
        FogBack := VectorLerp(Sky.Material.LibMaterial.Material.BackProperties.Ambient.Channels,
          Sky.BlendLibMaterial.Material.BackProperties.Ambient.Channels, FLightPatterns.BlendFactor);
      end
      else
      begin
        FogFront := ColorTableInterface.GetBlendFog(Sky.Material.LibMaterial.Material.FrontProperties.Ambient.Channels);
        FogBack := ColorTableInterface.GetBlendFogBack(Sky.Material.LibMaterial.Material.BackProperties.Ambient.Channels);
      end;
    end
    else if Assigned(FLightPatterns) and Sky.BlendMode and Assigned(Sky.BlendLibMaterial) and
      (Sky.BlendLibMaterial.Tag = 1) then
    begin
      FogFront := VectorLerp(ColorTableInterface.GetDirectFog,
        Sky.BlendLibMaterial.Material.FrontProperties.Ambient.Channels, FLightPatterns.BlendFactor);
      FogBack := VectorLerp(ColorTableInterface.GetDirectFogBack,
        Sky.BlendLibMaterial.Material.BackProperties.Ambient.Channels, FLightPatterns.BlendFactor);
    end
    else
    begin
      FogFront := ColorTableInterface.GetFog;
      FogBack := ColorTableInterface.GetFogBack;
    end;
    if Assigned(HorizonRender) and HorizonRender.FEnabled then
    begin
      Scene.CurrentBuffer.FogEnvironment.SetFogStart(ColorTableInterface.GetHFogStart);
      if HorizonRender.FFogCorrecting and (HorizonRender.GetHeightField <> nil) and
         (HorizonRender.GetHeightField.TerrainData <> nil) then
        Scene.CurrentBuffer.FogEnvironment.SetFogEnd(Math.Max(
          HorizonRender.GetHeightField.TerrainData.Width,
          HorizonRender.GetHeightField.TerrainData.Height) * ColorTableInterface.GetFogDepthFactor)
      else
        Scene.CurrentBuffer.FogEnvironment.SetFogEnd(ColorTableInterface.GetFogEnd * ColorTableInterface.GetFogDepthFactor);
      if Scene.CurrentBuffer.FogEnvironment.FogMode <> ColorTableInterface.GetHFogMode then
        Scene.CurrentBuffer.FogEnvironment.SetFogMode(ColorTableInterface.GetHFogMode);
    end
    else
    begin
      Scene.CurrentBuffer.FogEnvironment.SetFogStart(ColorTableInterface.GetFogStart);
      Scene.CurrentBuffer.FogEnvironment.SetFogEnd(ColorTableInterface.GetFogEnd * ColorTableInterface.GetFogDepthFactor);
      if Scene.CurrentBuffer.FogEnvironment.FogMode <> ColorTableInterface.GetFogMode then
        Scene.CurrentBuffer.FogEnvironment.SetFogMode(ColorTableInterface.GetFogMode);
    end;
    CameraPosition := Scene.CurrentCamera.GetAbsolutePosition;
    CameraDirection := Scene.CurrentCamera.LastDirection;
    SetVector(FlarePosition, LensFlare.GetAbsolutePosition);
    Direction := VectorSubtract(FlarePosition, PAffineVector(@CameraPosition)^);
    Direction[1] := 0;
    Distance := VectorLength(Direction);
    CameraDirection[3] := 0;
    NormalizeVector(CameraDirection);
    if Distance > 0.000001 then
    begin
      Dot := VectorDotProduct(CameraDirection, Direction);
      FProgressTime := ClampValue((Dot + Distance) / (Distance * 2), 0, 1);
    end
    else
      FProgressTime := 0.5;
    FogColor := VectorLerp(FogBack, FogFront, FProgressTime);
    FogColor[3] := ColorTableInterface.GetFogExpDepthFactor * FogColor[3];
    CloudsBlock.FogColor := VectorLerp(ColorTableInterface.GetCloudFogBackColor,
      ColorTableInterface.GetCloudFogColor, FProgressTime);
    Scene.CurrentBuffer.FogEnvironment.Color.SetColorVector(FogColor);
    if (Scene.CurrentCamera is TXCamera) and TXCamera(Scene.CurrentCamera).FDynamicFogDepth then
    begin
      TXCamera(Scene.CurrentCamera).CalcDynFogDistance(True, MaximumDistance, CameraBlend, Blend);
      with Scene.CurrentBuffer.FogEnvironment do
      begin
        SavedFogStart := FogStart;
        SavedFogEnd := FogEnd;
        Density := Color.Channels[3];
      end;
      with TXCamera(Scene.CurrentCamera) do
      begin
        ScaledFogStart := SavedFogStart * FDynFogStart;
        ScaledFogEnd := SavedFogEnd * FDynFogEnd;
        ScaledDensity := Density * FDynFogDensity;
      end;
      with Scene.CurrentBuffer.FogEnvironment do
      begin
        SetFogStart(OSWGeometry.Lerp(SavedFogStart, ScaledFogStart, Blend));
        SetFogEnd(OSWGeometry.Lerp(SavedFogEnd, ScaledFogEnd, Blend));
        if FogStart > FogEnd then SetFogEnd(FogStart);
        Color.SetColorComponent(3, OSWGeometry.Lerp(Density, ScaledDensity, Blend));
      end;
    end;
    {$IFDEF FPC}{$IFNDEF LINUX}
    PortSettings := GetPortSettings;
    if (PortSettings <> nil) and PortSettings^.ExtendedCameraZoom and
       Assigned(Scene.CurrentCamera) then
    begin
      FarDist := Scene.CurrentCamera.DepthOfView;
      if FarDist < 120.0 then
        FarDist := 260.0;
      ExtFogStart := FarDist * 0.68;
      ExtFogEnd := FarDist * 0.96;
      with Scene.CurrentBuffer.FogEnvironment do
      begin
        OrigFogEnd := FogEnd;
        if FogStart < ExtFogStart then
          SetFogStart(ExtFogStart);
        if FogEnd < ExtFogEnd then
          SetFogEnd(ExtFogEnd);
        if FogStart > FogEnd then
          SetFogEnd(FogStart);
        if FogMode in [fmExp, fmExp2] then
        begin
          CurDensity := Color.Channels[3];
          if CurDensity > 0.0 then
          begin
            if OrigFogEnd > 1.0 then
              FogScale := FogEnd / OrigFogEnd
            else
              FogScale := FarDist / 50.0;
            if FogScale < 1.0 then
              FogScale := 1.0;
            CurDensity := CurDensity / FogScale;
            if FogMode = fmExp then
              MaxDensity := 0.40 / FarDist
            else
              MaxDensity := 0.90 / FarDist;
            if CurDensity > MaxDensity then
              CurDensity := MaxDensity;
            Color.SetColorComponent(3, CurDensity);
          end;
        end;
      end;
    end;
    {$ENDIF}{$ENDIF}
  end;
end;
{ @end $59D330 }

{ @routine $59DD34 TXEnvironment_DoRenderSec }
procedure TXEnvironment.DoRenderSec(var RCI: TRenderContextInfo);
begin
  if FEnvironmentVisible then
  begin
    if TexturedFlare.FVisible then
    begin
      glMatrixMode($1700);
      glPushMatrix;
      glMultMatrixf(TexturedFlare.AbsoluteMatrixAsAddress);
      TexturedFlare.BuildListSec(RCI);
      glMatrixMode($1700);
      glPopMatrix;
    end
    else if LensFlare.FVisible then
    begin
      glMatrixMode($1700);
      glPushMatrix;
      glMultMatrixf(LensFlare.AbsoluteMatrixAsAddress);
      LensFlare.BuildListSec(RCI);
      glMatrixMode($1700);
      glPopMatrix;
    end;
    if MoonFlare.FVisible then
    begin
      glMatrixMode($1700);
      glMultMatrixf(MoonFlare.AbsoluteMatrixAsAddress);
      MoonFlare.BuildListSec(RCI);
      glMatrixMode($1700);
      glPopMatrix;
    end;
  end;
end;
{ @end $59DD34 }

{ @routine $59DE20 TXEnvironment_DoRender }
procedure TXEnvironment.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
begin
  if FActive and Assigned(Scene) and Assigned(Scene.CurrentBuffer) then
  begin
    Scene.BeginUpdate;
    DoUpdate;
    Scene.EndUpdate;
    {$IFDEF FPC}{$IFNDEF LINUX}
    if Scene.CurrentBuffer.FogEnabled then
      Scene.CurrentBuffer.FogEnvironment.ApplyFog(False);
    {$ENDIF}{$ENDIF}
  end;
  if FEnvironmentVisible then inherited DoRender(RCI, RenderSelf, RenderChildren);
end;
{ @end $59DE20 }

{ @routine $59DE7C TXEnvironment_LFAssignFrom }
procedure TXEnvironment.LFAssignFrom(Data: TXLensFlareData);
begin
  if Data.IsLoaded then
  begin
    LensFlare.Assign(Data.LensFlare);
    TexturedFlare.Assign(Data.TexturedFlare);
    FlareFileName := Data.FileName;
  end;
end;
{ @end $59DE7C }

{ @routine $59DEBC TXEnvironment_LFBlend }
procedure TXEnvironment.LFBlend(SwitchFlare: Boolean);
var
  First, Second: TXLensFlareData;
begin
  if Assigned(FLightPatterns) and FLightPatterns.IsBlended and
     (FLightPatterns.GetBlendToPattern <> nil) then
  begin
    First := FLightPatterns.FlareData.Get(FlareFileName);
    Second := FLightPatterns.FlareData.Get(FLightPatterns.GetBlendToPattern.LensFlareFile);
    if Assigned(First) and Assigned(Second) then
    begin
      LensFlare.Lerp(First.LensFlare, Second.LensFlare, FLightPatterns.BlendFactor);
      TexturedFlare.Lerp(First.TexturedFlare, Second.TexturedFlare,
        FLightPatterns.BlendFactor, SwitchFlare);
    end;
  end;
end;
{ @end $59DEBC }

{ @routine $59DF54 TXEnvironment_PrepareData }
procedure TXEnvironment.PrepareData;
begin
  SetVisibilityCulling(vcNone);
  FEnvironmentVisible := True;
  FActive := True;
  FLensFlareSunriseHour := 7;
  FLensFlareDawnHour := 20;
  FLensFlareOrbitRadius := 100;
  FMoonSunriseHour := 20;
  FMoonDawnHour := 7;
  FMoonOrbitRadius := 100;
  if Assigned(ColorTableInterface) then ColorTableInterface.PrepareData;
  if Assigned(DateTimeManager) then DateTimeManager.PrepareData;
  if Assigned(Sky) then Sky.PrepareData;
  if Assigned(Air) then Air.PrepareData;
  if Assigned(CloudsBlock) then CloudsBlock.PrepareData;
  if Assigned(LightSourceManager) then
  begin
    LightSourceManager.SetScene(Scene);
    LightSourceManager.PrepareData;
  end;
  EnvironmentFileName := '';
  FProgressTime := 0;
end;
{ @end $59DF54 }

{ @routine $59E024 TXEnvironment_GetLensFlareTextured }
function TXEnvironment.GetLensFlareTextured: Boolean;
begin
  if Assigned(TexturedFlare) then Result := TexturedFlare.FVisible
  else Result := False;
end;
{ @end $59E024 }

{ @routine $59E038 TXEnvironment_SetLensFlareTextured }
procedure TXEnvironment.SetLensFlareTextured(Value: Boolean);
begin
  if Assigned(TexturedFlare) then TexturedFlare.SetVisible(Value);
  if Assigned(LensFlare) then LensFlare.SetVisible(not Value);
end;
{ @end $59E038 }

{ @routine $59E068 TXEnvironment_LoadFromFile }
procedure TXEnvironment.LoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
      EnvironmentFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $59E068 }

{ @routine $59E0D4 TXEnvironment_LoadFromStream }
procedure TXEnvironment.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  Flag: Boolean;
  Hour: Integer;
  FileName: AnsiString;
  Radius: Single;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    Root := Parser.GetSection(0);
    if Assigned(Root) then
    begin
      Flag := True;
      Root.DoAsBoolean(Flag, 'visible');
      FEnvironmentVisible := Flag;
      Flag := True;
      Root.DoAsBoolean(Flag, 'active');
      FActive := Flag;
      Hour := 7;
      Root.DoAsInteger(Hour, 'lensflaresunrisehour');
      FLensFlareSunriseHour := Hour;
      Hour := 20;
      Root.DoAsInteger(Hour, 'lensflaredawnhour');
      FLensFlareDawnHour := Hour;
      Radius := 100;
      Root.DoAsSingle(Radius, 'lensflareorbitradius');
      FLensFlareOrbitRadius := Radius;
      Hour := 7;
      Root.DoAsInteger(Hour, 'moonsunrisehour');
      FMoonSunriseHour := Hour;
      Hour := 20;
      Root.DoAsInteger(Hour, 'moondawnhour');
      FMoonDawnHour := Hour;
      Radius := 100;
      Root.DoAsSingle(Radius, 'moonorbitradius');
      FMoonOrbitRadius := Radius;
      FileName := '';
      Root.DoAsString(FileName, 'datetimemanager.loadfromfile');
      if FileName <> '' then DateTimeManager.LoadFromFile(FileName);
      FileName := '';
      Root.DoAsString(FileName, 'colortableinterface.loadfromfile');
      if FileName <> '' then ColorTableInterface.LoadFromFile(FileName);
      FileName := '';
      Root.DoAsString(FileName, 'skydome.loadfromfile');
      if FileName <> '' then Sky.LoadFromFile(FileName);
      FileName := '';
      Root.DoAsString(FileName, 'air.loadfromfile');
      if FileName <> '' then Air.LoadFromFile(FileName);
      FileName := '';
      Root.DoAsString(FileName, 'cloudsblock.loadfromfile');
      if FileName <> '' then CloudsBlock.LoadFromFile(FileName);
      FileName := '';
      Root.DoAsString(FileName, 'lensflare.loadfromfile');
      if FileName <> '' then LFLoadFromFile(FileName);
      FileName := '';
      Root.DoAsString(FileName, 'moon.loadfromfile');
      if FileName <> '' then MoonLoadFromFile(FileName);
      FileName := '';
      Root.DoAsString(FileName, 'lightsourcemanager.loadfromfile');
      if FileName <> '' then LightSourceManager.LoadFromFile(FileName);
      FileName := '';
      Root.DoAsString(FileName, 'particlecubemanager.loadfromfile');
      if FileName <> '' then ParticleCubeManager.LoadFromFile(FileName);
      FileName := '';
      Root.DoAsString(FileName, 'particlecubemanager.materiallibraryinterface.loadfromfile');
      if FileName <> '' then ParticleCubeManager.MaterialLibraryInterface.LoadFromFile(FileName);
      Flag := False;
      Root.DoAsBoolean(Flag, 'lensflaretextured');
      SetLensFlareTextured(Flag);
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $59E0D4 }

procedure TXEnvironment.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXEnvironment.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  Flag: Boolean;
  IntValue: Integer;
  Number: Single;
  FileName: AnsiString;
begin
  Parser := TOSWParserEx.Create;
  try
    Root := Parser.AddSection(nil, '', '', '');
    Flag := FEnvironmentVisible;
    Root.DoAsBoolean(Flag, 'visible');
    Flag := FActive;
    Root.DoAsBoolean(Flag, 'active');
    IntValue := FLensFlareSunriseHour;
    Root.DoAsInteger(IntValue, 'lensflaresunrisehour');
    IntValue := FLensFlareDawnHour;
    Root.DoAsInteger(IntValue, 'lensflaredawnhour');
    Number := FLensFlareOrbitRadius;
    Root.DoAsSingle(Number, 'lensflareorbitradius');
    IntValue := FMoonSunriseHour;
    Root.DoAsInteger(IntValue, 'moonsunrisehour');
    IntValue := FMoonDawnHour;
    Root.DoAsInteger(IntValue, 'moondawnhour');
    Number := FMoonOrbitRadius;
    Root.DoAsSingle(Number, 'moonorbitradius');
    Flag := False;
    if Assigned(TexturedFlare) then Flag := TexturedFlare.FVisible;
    Root.DoAsBoolean(Flag, 'lensflaretextured');
    Flag := FActive;
    Root.DoAsBoolean(Flag, 'active');
    if Assigned(DateTimeManager) then
    begin
      FileName := DateTimeManager.FileName;
      Root.DoAsString(FileName, 'datetimemanager.loadfromfile');
    end;
    if Assigned(ColorTableInterface) then
    begin
      FileName := ColorTableInterface.FileName;
      Root.DoAsString(FileName, 'colortableinterface.loadfromfile');
    end;
    if Assigned(Sky) then
    begin
      FileName := Sky.FileName;
      Root.DoAsString(FileName, 'skydome.loadfromfile');
    end;
    if Assigned(Air) then
    begin
      FileName := Air.FileName;
      Root.DoAsString(FileName, 'air.loadfromfile');
    end;
    if Assigned(CloudsBlock) then
    begin
      FileName := CloudsBlock.FileName;
      Root.DoAsString(FileName, 'cloudsblock.loadfromfile');
    end;
    FileName := FlareFileName;
    Root.DoAsString(FileName, 'lensflare.loadfromfile');
    FileName := FMoonFileName;
    Root.DoAsString(FileName, 'moon.loadfromfile');
    if Assigned(LightSourceManager) then
    begin
      FileName := LightSourceManager.FileName;
      Root.DoAsString(FileName, 'lightsourcemanager.loadfromfile');
    end;
    if Assigned(ParticleCubeManager) then
    begin
      FileName := ParticleCubeManager.FileName;
      Root.DoAsString(FileName, 'ParticleCubeManager.loadfromfile');
      FileName := ParticleCubeManager.MaterialLibraryFileName;
      Root.DoAsString(FileName, 'ParticleCubeManager.MaterialLibraryInterface.loadfromfile');
    end;
    Parser.SaveToStream(Stream);
  finally
    Parser.Free;
  end;
end;

procedure TXEnvironment.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $59E674 TXEnvironment_LoadFromBinStream }
procedure TXEnvironment.LoadFromBinStream(Stream: TStream);
var
  Flag: Boolean;
  Hour: Word;
  Number: Single;
  FileName: AnsiString;
begin
  if Assigned(Stream) then
  begin
    if Assigned(Scene) then Scene.BeginUpdate;
    Stream.Read(Flag, SizeOf(Flag));
    FEnvironmentVisible := Flag;
    Stream.Read(Flag, SizeOf(Flag));
    FActive := Flag;
    Stream.Read(Hour, SizeOf(Hour));
    FLensFlareSunriseHour := Hour;
    Stream.Read(Hour, SizeOf(Hour));
    FLensFlareDawnHour := Hour;
    Stream.Read(Number, SizeOf(Number));
    FLensFlareOrbitRadius := Number;
    Stream.Read(Number, SizeOf(Number));
    FLensFlareZOffset := Number;
    Stream.Read(Number, SizeOf(Number));
    FLensFlareAngle := Number;
    Stream.Read(Hour, SizeOf(Hour));
    FMoonSunriseHour := Hour;
    Stream.Read(Hour, SizeOf(Hour));
    FMoonDawnHour := Hour;
    Stream.Read(Number, SizeOf(Number));
    FMoonOrbitRadius := Number;
    Stream.Read(Number, SizeOf(Number));
    FMoonZOffset := Number;
    Stream.Read(Number, SizeOf(Number));
    FMoonAngle := Number;
    if Assigned(DateTimeManager) then DateTimeManager.LoadFromBinStream(Stream);
    if Assigned(Sky) then Sky.LoadFromBinStream(Stream);
    if Assigned(Air) then Air.LoadFromBinStream(Stream);
    if Assigned(CloudsBlock) then CloudsBlock.LoadFromBinStream(Stream);
    if Assigned(LensFlare) then LFLoadFromBinStream(Stream);
    if Assigned(MoonFlare) then MoonLoadFromBinStream(Stream);
    if Assigned(LightSourceManager) then LightSourceManager.LoadFromBinStream(Stream);
    FileName := LoadStrStream(Stream);
    LFLoadFromFile(FileName);
    if Assigned(Scene) then Scene.EndUpdate;
  end;
end;
{ @end $59E674 }

procedure TXEnvironment.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $59E890 TXEnvironment_SaveToBinStream }
procedure TXEnvironment.SaveToBinStream(Stream: TStream);
var
  Flag: Boolean;
  Hour: Word;
  Number: Single;
begin
  if Assigned(Stream) then
  begin
    Flag := FEnvironmentVisible;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := FActive;
    Stream.Write(Flag, SizeOf(Flag));
    Hour := FLensFlareSunriseHour;
    Stream.Write(Hour, SizeOf(Hour));
    Hour := FLensFlareDawnHour;
    Stream.Write(Hour, SizeOf(Hour));
    Number := FLensFlareOrbitRadius;
    Stream.Write(Number, SizeOf(Number));
    Number := FLensFlareZOffset;
    Stream.Write(Number, SizeOf(Number));
    Number := FLensFlareAngle;
    Stream.Write(Number, SizeOf(Number));
    Hour := FMoonSunriseHour;
    Stream.Write(Hour, SizeOf(Hour));
    Hour := FMoonDawnHour;
    Stream.Write(Hour, SizeOf(Hour));
    Number := FMoonOrbitRadius;
    Stream.Write(Number, SizeOf(Number));
    Number := FMoonZOffset;
    Stream.Write(Number, SizeOf(Number));
    Number := FMoonAngle;
    Stream.Write(Number, SizeOf(Number));
    if Assigned(DateTimeManager) then DateTimeManager.SaveToBinStream(Stream);
    if Assigned(Sky) then Sky.SaveToBinStream(Stream);
    if Assigned(Air) then Air.SaveToBinStream(Stream);
    if Assigned(CloudsBlock) then CloudsBlock.SaveToBinStream(Stream);
    if Assigned(LensFlare) then LFSaveToBinStream(Stream);
    if Assigned(MoonFlare) then MoonSaveToBinStream(Stream);
    if Assigned(LightSourceManager) then LightSourceManager.SaveToBinStream(Stream);
    SaveStrStream(Stream, FlareFileName);
  end;
end;
{ @end $59E890 }

{ @routine $59EA68 TXEnvironment_LFLoadFromFile }
procedure TXEnvironment.LFLoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LFLoadFromStream(Stream);
      FlareFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $59EA68 }

{ @routine $59EAD4 TXEnvironment_LFLoadFromStream }
procedure TXEnvironment.LFLoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  ElementsNode: TOSWParserStruct;
  Elements: TFlareElements;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    Root := Parser.GetSection(0);
  if Assigned(Root) then
  begin
    LensFlare.SetSize(Root.ReadAsInteger('size', 50));
    LensFlare.SetSeed(Root.ReadAsInteger('seed', 50));
    LensFlare.SetSqueeze(Root.ReadAsSingle('squeeze', 1));
    LensFlare.SetNumStreaks(Root.ReadAsInteger('numstreaks', 4));
    LensFlare.SetStreakWidth(Root.ReadAsSingle('streakwidth', 1));
    LensFlare.SetStreakAngle(Root.ReadAsSingle('streakangle', 0));
    LensFlare.SetNumSecs(Root.ReadAsInteger('numsecs', 4));
    LensFlare.SetResolution(Root.ReadAsInteger('resolution', 640));
    LensFlare.SetAutoZTest(Root.ReadAsBoolean('autoztest', True));
    LensFlare.FlareIsNotOccluded := Root.ReadAsBoolean('flareisnotoccluded', True);
    Elements := [];
    ElementsNode := Root.GetChild('flareelement');
    if Assigned(ElementsNode) then
    begin
      if ElementsNode.ReadAsBoolean('feGlow', False) then Elements := Elements + [feGlow];
      if ElementsNode.ReadAsBoolean('feRing', False) then Elements := Elements + [feRing];
      if ElementsNode.ReadAsBoolean('feStreaks', False) then Elements := Elements + [feStreaks];
      if ElementsNode.ReadAsBoolean('feRays', False) then Elements := Elements + [feRays];
      if ElementsNode.ReadAsBoolean('feSecondaries', False) then Elements := Elements + [feSecondaries];
    end;
    LensFlare.SetElements(Elements);
    LensFlare.Dynamic := Root.ReadAsBoolean('dynamic', True);
    LensFlare.SetVisible(Root.ReadAsBoolean('visible', True));
    LensFlare.GlowGradient.LoadFromStruct(Root.GetChild('glowgradient'));
    LensFlare.RingGradient.LoadFromStruct(Root.GetChild('ringgradient'));
    LensFlare.StreaksGradient.LoadFromStruct(Root.GetChild('streaksgradient'));
    LensFlare.RaysGradient.LoadFromStruct(Root.GetChild('raysgradient'));
    LensFlare.SecondariesGradient.LoadFromStruct(Root.GetChild('secondariesgradient'));
    TexturedFlare.SetSize(Root.ReadAsInteger('texturedsize', 50));
    TexturedFlare.SetSeed(Root.ReadAsInteger('texturedseed', 50));
    TexturedFlare.SetNumSecs(Root.ReadAsInteger('texturednumsecs', 4));
    TexturedFlare.SetAutoZTest(Root.ReadAsBoolean('texturedautoztest', True));
    TexturedFlare.SetVisible(Root.ReadAsBoolean('texturedvisible', True));
    TexturedFlare.ImgGlow.LoadFromStruct(Root.GetChild('imgglow'));
    TexturedFlare.ImgGlowSec.LoadFromStruct(Root.GetChild('imgglowsec'));
    TexturedFlare.ImgRays.LoadFromStruct(Root.GetChild('imgrays'));
    TexturedFlare.ImgSecondaries.LoadFromStruct(Root.GetChild('imgsecondaries'));
    TexturedFlare.ImgSec0.LoadFromStruct(Root.GetChild('imgsec0'));
    TexturedFlare.ImgSec1.LoadFromStruct(Root.GetChild('imgsec1'));
    TexturedFlare.ImgSec2.LoadFromStruct(Root.GetChild('imgsec2'));
    TexturedFlare.ImgSec3.LoadFromStruct(Root.GetChild('imgsec3'));
    TexturedFlare.ImgSec4.LoadFromStruct(Root.GetChild('imgsec4'));
    TexturedFlare.ImgSec5.LoadFromStruct(Root.GetChild('imgsec5'));
    TexturedFlare.GlowScaleX := Root.ReadAsSingle('GlowScaleX', 1);
    TexturedFlare.GlowScaleY := Root.ReadAsSingle('GlowScaleY', 1);
    TexturedFlare.GlowSecScaleX := Root.ReadAsSingle('GlowSecScaleX', 1);
    TexturedFlare.GlowSecScaleY := Root.ReadAsSingle('GlowSecScaleY', 1);
    TexturedFlare.RaysScaleX := Root.ReadAsSingle('RaysScaleX', 1);
    TexturedFlare.RaysScaleY := Root.ReadAsSingle('RaysScaleY', 1);
    TexturedFlare.RingScaleX := Root.ReadAsSingle('RingScaleX', 1);
    TexturedFlare.RingScaleY := Root.ReadAsSingle('RingScaleY', 1);
    TexturedFlare.RingMulX := Root.ReadAsSingle('RingMulX', 1.1);
    TexturedFlare.RingMulY := Root.ReadAsSingle('RingMulY', 1.1);
    TexturedFlare.SecondariesScaleX := Root.ReadAsSingle('SecondariesScaleX', 1);
    TexturedFlare.SecondariesScaleY := Root.ReadAsSingle('SecondariesScaleY', 1);
    TexturedFlare.Sec0ScaleX := Root.ReadAsSingle('Sec0ScaleX', 1);
    TexturedFlare.Sec0ScaleY := Root.ReadAsSingle('Sec0ScaleY', 1);
    TexturedFlare.Sec0MulX := Root.ReadAsSingle('Sec0MulX', 1.15);
    TexturedFlare.Sec0MulY := Root.ReadAsSingle('Sec0MulY', 1.15);
    TexturedFlare.Sec1ScaleX := Root.ReadAsSingle('Sec1ScaleX', 1);
    TexturedFlare.Sec1ScaleY := Root.ReadAsSingle('Sec1ScaleY', 1);
    TexturedFlare.Sec1MulX := Root.ReadAsSingle('Sec1MulX', 1.2);
    TexturedFlare.Sec1MulY := Root.ReadAsSingle('Sec1MulY', 1.2);
    TexturedFlare.Sec2ScaleX := Root.ReadAsSingle('Sec2ScaleX', 1);
    TexturedFlare.Sec2ScaleY := Root.ReadAsSingle('Sec2ScaleY', 1);
    TexturedFlare.Sec2MulX := Root.ReadAsSingle('Sec2MulX', 1.25);
    TexturedFlare.Sec2MulY := Root.ReadAsSingle('Sec2MulY', 1.25);
    TexturedFlare.Sec3ScaleX := Root.ReadAsSingle('Sec3ScaleX', 1);
    TexturedFlare.Sec3ScaleY := Root.ReadAsSingle('Sec3ScaleY', 1);
    TexturedFlare.Sec3MulX := Root.ReadAsSingle('Sec3MulX', 1.3);
    TexturedFlare.Sec3MulY := Root.ReadAsSingle('Sec3MulY', 1.3);
    TexturedFlare.Sec4ScaleX := Root.ReadAsSingle('Sec4ScaleX', 1);
    TexturedFlare.Sec4ScaleY := Root.ReadAsSingle('Sec4ScaleY', 1);
    TexturedFlare.Sec4MulX := Root.ReadAsSingle('Sec4MulX', 1.35);
    TexturedFlare.Sec4MulY := Root.ReadAsSingle('Sec4MulY', 1.35);
    TexturedFlare.Sec5ScaleX := Root.ReadAsSingle('Sec5ScaleX', 1);
    TexturedFlare.Sec5ScaleY := Root.ReadAsSingle('Sec5ScaleY', 1);
    TexturedFlare.Sec5MulX := Root.ReadAsSingle('Sec5MulX', 1.4);
    TexturedFlare.Sec5MulY := Root.ReadAsSingle('Sec5MulY', 1.4);
    TexturedFlare.InterpTime := Root.ReadAsInteger('InterpolationTime', 300);
    TexturedFlare.OffsetX := Root.ReadAsSingle('OffsetX', 0);
    TexturedFlare.OffsetY := Root.ReadAsSingle('OffsetY', 0);
    SetLensFlareTextured(Root.ReadAsBoolean('lensflaretextured', True));
  end;
  finally
    Parser.Free;
  end;
end;
{ @end $59EAD4 }

procedure TXEnvironment.LFSaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    LFSaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXEnvironment.LFSaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  Elements: TOSWParserStruct;
  IntValue: Integer;
  Number: Single;
  UnusedNumber: Single;
  Flag: Boolean;
begin
  Parser := TOSWParserEx.Create;
  try
    Root := Parser.AddSection(nil, '', '', '');
    IntValue := LensFlare.Size;
    Root.DoAsInteger(IntValue, 'size');
    IntValue := LensFlare.Seed;
    Root.DoAsInteger(IntValue, 'seed');
    Number := LensFlare.Squeeze;
    Root.DoAsSingle(Number, 'squeeze');
    IntValue := LensFlare.NumStreaks;
    Root.DoAsInteger(IntValue, 'numstreaks');
    Number := LensFlare.StreakWidth;
    Root.DoAsSingle(Number, 'streakwidth');
    Number := LensFlare.StreakAngle;
    Root.DoAsSingle(Number, 'streakangle');
    IntValue := LensFlare.NumSecs;
    Root.DoAsInteger(IntValue, 'numsecs');
    IntValue := LensFlare.Resolution;
    Root.DoAsInteger(IntValue, 'resolution');
    Flag := LensFlare.AutoZTest;
    Root.DoAsBoolean(Flag, 'autoztest');
    Flag := LensFlare.FlareIsNotOccluded;
    Root.DoAsBoolean(Flag, 'flareisnotoccluded');
    Elements := Root.AddChild('flareelement');
    Flag := feGlow in LensFlare.Elements;
    Elements.DoAsBoolean(Flag, 'feGlow');
    Flag := feRing in LensFlare.Elements;
    Elements.DoAsBoolean(Flag, 'feRing');
    Flag := feStreaks in LensFlare.Elements;
    Elements.DoAsBoolean(Flag, 'feStreaks');
    Flag := feRays in LensFlare.Elements;
    Elements.DoAsBoolean(Flag, 'feRays');
    Flag := feSecondaries in LensFlare.Elements;
    Elements.DoAsBoolean(Flag, 'feSecondaries');
    Flag := LensFlare.Dynamic;
    Root.DoAsBoolean(Flag, 'dynamic');
    Flag := LensFlare.Visible;
    Root.DoAsBoolean(Flag, 'visible');
    LensFlare.GlowGradient.SaveToStruct(Root.AddChild('glowgradient'));
    LensFlare.RingGradient.SaveToStruct(Root.AddChild('ringgradient'));
    LensFlare.StreaksGradient.SaveToStruct(Root.AddChild('streaksgradient'));
    LensFlare.RaysGradient.SaveToStruct(Root.AddChild('raysgradient'));
    LensFlare.SecondariesGradient.SaveToStruct(Root.AddChild('secondariesgradient'));
    IntValue := TexturedFlare.Size;
    Root.DoAsInteger(IntValue, 'texturedsize');
    IntValue := TexturedFlare.Seed;
    Root.DoAsInteger(IntValue, 'texturedseed');
    IntValue := TexturedFlare.NumSecs;
    Root.DoAsInteger(IntValue, 'texturednumsecs');
    Flag := TexturedFlare.AutoZTest;
    Root.DoAsBoolean(Flag, 'texturedautoztest');
    Flag := TexturedFlare.Visible;
    Root.DoAsBoolean(Flag, 'texturedvisible');
    TexturedFlare.ImgGlow.SaveToStruct(Root.AddChild('imgglow'));
    TexturedFlare.ImgGlowSec.SaveToStruct(Root.AddChild('imgglowsec'));
    TexturedFlare.ImgRays.SaveToStruct(Root.AddChild('imgrays'));
    TexturedFlare.ImgSecondaries.SaveToStruct(Root.AddChild('imgsecondaries'));
    TexturedFlare.ImgSec0.SaveToStruct(Root.AddChild('imgsec0'));
    TexturedFlare.ImgSec1.SaveToStruct(Root.AddChild('imgsec1'));
    TexturedFlare.ImgSec2.SaveToStruct(Root.AddChild('imgsec2'));
    TexturedFlare.ImgSec3.SaveToStruct(Root.AddChild('imgsec3'));
    TexturedFlare.ImgSec4.SaveToStruct(Root.AddChild('imgsec4'));
    TexturedFlare.ImgSec5.SaveToStruct(Root.AddChild('imgsec5'));
    Root.WriteAsSingle('GlowScaleX', TexturedFlare.GlowScaleX);
    Root.WriteAsSingle('GlowScaleY', TexturedFlare.GlowScaleY);
    Root.WriteAsSingle('GlowSecScaleX', TexturedFlare.GlowSecScaleX);
    Root.WriteAsSingle('GlowSecScaleY', TexturedFlare.GlowSecScaleY);
    Root.WriteAsSingle('RaysScaleX', TexturedFlare.RaysScaleX);
    Root.WriteAsSingle('RaysScaleY', TexturedFlare.RaysScaleY);
    Root.WriteAsSingle('RingScaleX', TexturedFlare.RingScaleX);
    Root.WriteAsSingle('RingScaleY', TexturedFlare.RingScaleY);
    Root.WriteAsSingle('RingMulX', TexturedFlare.RingMulX);
    Root.WriteAsSingle('RingMulY', TexturedFlare.RingMulY);
    Root.WriteAsSingle('SecondariesScaleX', TexturedFlare.SecondariesScaleX);
    Root.WriteAsSingle('SecondariesScaleY', TexturedFlare.SecondariesScaleY);
    Root.WriteAsSingle('Sec0ScaleX', TexturedFlare.Sec0ScaleX);
    Root.WriteAsSingle('Sec0ScaleY', TexturedFlare.Sec0ScaleY);
    Root.WriteAsSingle('Sec0MulX', TexturedFlare.Sec0MulX);
    Root.WriteAsSingle('Sec0MulY', TexturedFlare.Sec0MulY);
    Root.WriteAsSingle('Sec1ScaleX', TexturedFlare.Sec1ScaleX);
    Root.WriteAsSingle('Sec1ScaleY', TexturedFlare.Sec1ScaleY);
    Root.WriteAsSingle('Sec1MulX', TexturedFlare.Sec1MulX);
    Root.WriteAsSingle('Sec1MulY', TexturedFlare.Sec1MulY);
    Root.WriteAsSingle('Sec2ScaleX', TexturedFlare.Sec2ScaleX);
    Root.WriteAsSingle('Sec2ScaleY', TexturedFlare.Sec2ScaleY);
    Root.WriteAsSingle('Sec2MulX', TexturedFlare.Sec2MulX);
    Root.WriteAsSingle('Sec2MulY', TexturedFlare.Sec2MulY);
    Root.WriteAsSingle('Sec3ScaleX', TexturedFlare.Sec3ScaleX);
    Root.WriteAsSingle('Sec3ScaleY', TexturedFlare.Sec3ScaleY);
    Root.WriteAsSingle('Sec3MulX', TexturedFlare.Sec3MulX);
    Root.WriteAsSingle('Sec3MulY', TexturedFlare.Sec3MulY);
    Root.WriteAsSingle('Sec4ScaleX', TexturedFlare.Sec4ScaleX);
    Root.WriteAsSingle('Sec4ScaleY', TexturedFlare.Sec4ScaleY);
    Root.WriteAsSingle('Sec4MulX', TexturedFlare.Sec4MulX);
    Root.WriteAsSingle('Sec4MulY', TexturedFlare.Sec4MulY);
    Root.WriteAsSingle('Sec5ScaleX', TexturedFlare.Sec5ScaleX);
    Root.WriteAsSingle('Sec5ScaleY', TexturedFlare.Sec5ScaleY);
    Root.WriteAsSingle('Sec5MulX', TexturedFlare.Sec5MulX);
    Root.WriteAsSingle('Sec5MulY', TexturedFlare.Sec5MulY);
    Flag := GetLensFlareTextured;
    Root.DoAsBoolean(Flag, 'lensflaretextured');
    Root.WriteAsInteger('InterpolationTime', TexturedFlare.InterpTime);
    Root.WriteAsSingle('OffsetX', TexturedFlare.OffsetX);
    Root.WriteAsSingle('OffsetY', TexturedFlare.OffsetY);
    Parser.SaveToStream(Stream);
  finally
    Parser.Free;
  end;
end;

procedure TXEnvironment.LFLoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LFLoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $59FA88 TXEnvironment_LFLoadFromBinStream }
procedure TXEnvironment.LFLoadFromBinStream(Stream: TStream);
var
  Flag: Boolean;
  Number: Single;
  IntValue: Integer;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(IntValue, SizeOf(IntValue));
    LensFlare.SetSize(IntValue);
    Stream.Read(IntValue, SizeOf(IntValue));
    LensFlare.SetSeed(IntValue);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.SetSqueeze(Number);
    Stream.Read(IntValue, SizeOf(IntValue));
    LensFlare.SetNumStreaks(IntValue);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.SetStreakWidth(Number);
    Stream.Read(IntValue, SizeOf(IntValue));
    LensFlare.SetNumSecs(IntValue);
    Stream.Read(IntValue, SizeOf(IntValue));
    LensFlare.SetResolution(IntValue);
    Stream.Read(Flag, SizeOf(Flag));
    LensFlare.SetAutoZTest(Flag);
    Stream.Read(Flag, SizeOf(Flag));
    LensFlare.FlareIsNotOccluded := Flag;
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then LensFlare.SetElements(LensFlare.Elements + [feGlow]);
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then LensFlare.SetElements(LensFlare.Elements + [feRing]);
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then LensFlare.SetElements(LensFlare.Elements + [feStreaks]);
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then LensFlare.SetElements(LensFlare.Elements + [feRays]);
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then LensFlare.SetElements(LensFlare.Elements + [feSecondaries]);
    Stream.Read(Flag, SizeOf(Flag));
    LensFlare.Dynamic := Flag;
    Stream.Read(Flag, SizeOf(Flag));
    LensFlare.SetVisible(Flag);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.GlowGradient.FromColor.SetColorComponent(0, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.GlowGradient.FromColor.SetColorComponent(1, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.GlowGradient.FromColor.SetColorComponent(2, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.GlowGradient.FromColor.SetColorComponent(3, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.GlowGradient.ToColor.SetColorComponent(0, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.GlowGradient.ToColor.SetColorComponent(1, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.GlowGradient.ToColor.SetColorComponent(2, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.GlowGradient.ToColor.SetColorComponent(3, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RingGradient.FromColor.SetColorComponent(0, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RingGradient.FromColor.SetColorComponent(1, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RingGradient.FromColor.SetColorComponent(2, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RingGradient.FromColor.SetColorComponent(3, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RingGradient.ToColor.SetColorComponent(0, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RingGradient.ToColor.SetColorComponent(1, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RingGradient.ToColor.SetColorComponent(2, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RingGradient.ToColor.SetColorComponent(3, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.StreaksGradient.FromColor.SetColorComponent(0, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.StreaksGradient.FromColor.SetColorComponent(1, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.StreaksGradient.FromColor.SetColorComponent(2, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.StreaksGradient.FromColor.SetColorComponent(3, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.StreaksGradient.ToColor.SetColorComponent(0, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.StreaksGradient.ToColor.SetColorComponent(1, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.StreaksGradient.ToColor.SetColorComponent(2, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.StreaksGradient.ToColor.SetColorComponent(3, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RaysGradient.FromColor.SetColorComponent(0, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RaysGradient.FromColor.SetColorComponent(1, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RaysGradient.FromColor.SetColorComponent(2, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RaysGradient.FromColor.SetColorComponent(3, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RaysGradient.ToColor.SetColorComponent(0, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RaysGradient.ToColor.SetColorComponent(1, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RaysGradient.ToColor.SetColorComponent(2, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.RaysGradient.ToColor.SetColorComponent(3, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.SecondariesGradient.FromColor.SetColorComponent(0, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.SecondariesGradient.FromColor.SetColorComponent(1, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.SecondariesGradient.FromColor.SetColorComponent(2, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.SecondariesGradient.FromColor.SetColorComponent(3, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.SecondariesGradient.ToColor.SetColorComponent(0, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.SecondariesGradient.ToColor.SetColorComponent(1, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.SecondariesGradient.ToColor.SetColorComponent(2, Number);
    Stream.Read(Number, SizeOf(Number));
    LensFlare.SecondariesGradient.ToColor.SetColorComponent(3, Number);
    Stream.Read(IntValue, SizeOf(IntValue));
    TexturedFlare.SetSize(IntValue);
    Stream.Read(IntValue, SizeOf(IntValue));
    TexturedFlare.SetSeed(IntValue);
    Stream.Read(IntValue, SizeOf(IntValue));
    TexturedFlare.SetNumSecs(IntValue);
    Stream.Read(Flag, SizeOf(Flag));
    TexturedFlare.SetAutoZTest(Flag);
    Stream.Read(Flag, SizeOf(Flag));
    TexturedFlare.SetVisible(Flag);
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.GlowScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.GlowScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.GlowSecScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.GlowSecScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.RaysScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.RaysScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.RingScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.RingScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.RingMulX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.RingMulY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.SecondariesScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.SecondariesScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec0ScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec0ScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec0MulX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec0MulY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec1ScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec1ScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec1MulX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec1MulY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec2ScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec2ScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec2MulX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec2MulY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec3ScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec3ScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec3MulX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec3MulY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec4ScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec4ScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec4MulX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec4MulY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec5ScaleX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec5ScaleY := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec5MulX := Number;
    Stream.Read(Number, SizeOf(Number));
    TexturedFlare.Sec5MulY := Number;
    Stream.Read(Flag, SizeOf(Flag));
    SetLensFlareTextured(Flag);
    Stream.Read(IntValue, SizeOf(IntValue));
    TexturedFlare.InterpTime := IntValue;
  end;
end;
{ @end $59FA88 }

procedure TXEnvironment.LFSaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    LFSaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $5A07E8 TXEnvironment_LFSaveToBinStream }
procedure TXEnvironment.LFSaveToBinStream(Stream: TStream);
var
  Flag: Boolean;
  Number: Single;
  IntValue: Integer;
begin
  if Assigned(Stream) then
  begin
    IntValue := LensFlare.Size;
    Stream.Write(IntValue, SizeOf(IntValue));
    IntValue := LensFlare.Seed;
    Stream.Write(IntValue, SizeOf(IntValue));
    Number := LensFlare.Squeeze;
    Stream.Write(Number, SizeOf(Number));
    IntValue := LensFlare.NumStreaks;
    Stream.Write(IntValue, SizeOf(IntValue));
    Number := LensFlare.StreakWidth;
    Stream.Write(Number, SizeOf(Number));
    IntValue := LensFlare.NumSecs;
    Stream.Write(IntValue, SizeOf(IntValue));
    IntValue := LensFlare.Resolution;
    Stream.Write(IntValue, SizeOf(IntValue));
    Flag := LensFlare.AutoZTest;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := LensFlare.FlareIsNotOccluded;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := feGlow in LensFlare.Elements;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := feRing in LensFlare.Elements;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := feStreaks in LensFlare.Elements;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := feRays in LensFlare.Elements;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := feSecondaries in LensFlare.Elements;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := LensFlare.Dynamic;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := LensFlare.FVisible;
    Stream.Write(Flag, SizeOf(Flag));
    Number := LensFlare.GlowGradient.FromColor.Channels[0];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.GlowGradient.FromColor.Channels[1];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.GlowGradient.FromColor.Channels[2];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.GlowGradient.FromColor.Channels[3];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.GlowGradient.ToColor.Channels[0];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.GlowGradient.ToColor.Channels[1];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.GlowGradient.ToColor.Channels[2];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.GlowGradient.ToColor.Channels[3];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RingGradient.FromColor.Channels[0];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RingGradient.FromColor.Channels[1];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RingGradient.FromColor.Channels[2];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RingGradient.FromColor.Channels[3];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RingGradient.ToColor.Channels[0];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RingGradient.ToColor.Channels[1];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RingGradient.ToColor.Channels[2];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RingGradient.ToColor.Channels[3];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.StreaksGradient.FromColor.Channels[0];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.StreaksGradient.FromColor.Channels[1];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.StreaksGradient.FromColor.Channels[2];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.StreaksGradient.FromColor.Channels[3];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.StreaksGradient.ToColor.Channels[0];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.StreaksGradient.ToColor.Channels[1];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.StreaksGradient.ToColor.Channels[2];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.StreaksGradient.ToColor.Channels[3];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RaysGradient.FromColor.Channels[0];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RaysGradient.FromColor.Channels[1];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RaysGradient.FromColor.Channels[2];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RaysGradient.FromColor.Channels[3];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RaysGradient.ToColor.Channels[0];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RaysGradient.ToColor.Channels[1];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RaysGradient.ToColor.Channels[2];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.RaysGradient.ToColor.Channels[3];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.SecondariesGradient.FromColor.Channels[0];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.SecondariesGradient.FromColor.Channels[1];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.SecondariesGradient.FromColor.Channels[2];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.SecondariesGradient.FromColor.Channels[3];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.SecondariesGradient.ToColor.Channels[0];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.SecondariesGradient.ToColor.Channels[1];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.SecondariesGradient.ToColor.Channels[2];
    Stream.Write(Number, SizeOf(Number));
    Number := LensFlare.SecondariesGradient.ToColor.Channels[3];
    Stream.Write(Number, SizeOf(Number));
    IntValue := TexturedFlare.Size;
    Stream.Write(IntValue, SizeOf(IntValue));
    IntValue := TexturedFlare.Seed;
    Stream.Write(IntValue, SizeOf(IntValue));
    IntValue := TexturedFlare.NumSecs;
    Stream.Write(IntValue, SizeOf(IntValue));
    Flag := TexturedFlare.AutoZTest;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := TexturedFlare.FVisible;
    Stream.Write(Flag, SizeOf(Flag));
    Number := TexturedFlare.GlowScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.GlowScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.GlowSecScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.GlowSecScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.RaysScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.RaysScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.RingScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.RingScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.RingMulX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.RingMulY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.SecondariesScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.SecondariesScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec0ScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec0ScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec0MulX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec0MulY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec1ScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec1ScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec1MulX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec1MulY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec2ScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec2ScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec2MulX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec2MulY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec3ScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec3ScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec3MulX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec3MulY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec4ScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec4ScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec4MulX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec4MulY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec5ScaleX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec5ScaleY;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec5MulX;
    Stream.Write(Number, SizeOf(Number));
    Number := TexturedFlare.Sec5MulY;
    Stream.Write(Number, SizeOf(Number));
    Flag := GetLensFlareTextured;
    Stream.Write(Flag, SizeOf(Flag));
    IntValue := TexturedFlare.InterpTime;
    Stream.Write(IntValue, SizeOf(IntValue));
  end;
end;
{ @end $5A07E8 }

{ @routine $5A1404 TXEnvironment_MoonLoadFromFile }
procedure TXEnvironment.MoonLoadFromFile(const FileName: AnsiString);
var Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      MoonLoadFromStream(Stream);
      FMoonFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $5A1404 }

{ @routine $5A1470 TXEnvironment_MoonLoadFromStream }
procedure TXEnvironment.MoonLoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  IntValue: Integer;
  Flag: Boolean;
begin
  Parser := TOSWParserEx.Create;
  try
    Parser.LoadFromStream(Stream);
    Root := Parser.GetSection(0);
    if Assigned(Root) then
    begin
      IntValue := 50;
      Root.DoAsInteger(IntValue, 'size');
      MoonFlare.SetSize(IntValue);
      IntValue := 50;
      Root.DoAsInteger(IntValue, 'numsecs');
      MoonFlare.SetNumSecs(IntValue);
      IntValue := 50;
      Root.DoAsInteger(IntValue, 'seed');
      MoonFlare.SetSeed(IntValue);
      Flag := True;
      Root.DoAsBoolean(Flag, 'autoztest');
      MoonFlare.SetAutoZTest(Flag);
      Flag := True;
      Root.DoAsBoolean(Flag, 'visible');
      MoonFlare.SetVisible(Flag);
      MoonFlare.ImgGlow.LoadFromStruct(Root.GetChild('imgglow'));
      MoonFlare.ImgRays.LoadFromStruct(Root.GetChild('imgrays'));
      MoonFlare.ImgSecondaries.LoadFromStruct(Root.GetChild('imgsecondaries'));
    end;
  finally
    Parser.Free;
  end;
end;
{ @end $5A1470 }

procedure TXEnvironment.MoonSaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    MoonSaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXEnvironment.MoonSaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  IntValue: Integer;
  Flag: Boolean;
begin
  Parser := TOSWParserEx.Create;
  try
    Root := Parser.AddSection(nil, '', '', '');
    IntValue := MoonFlare.Size;
    Root.DoAsInteger(IntValue, 'size');
    IntValue := MoonFlare.NumSecs;
    Root.DoAsInteger(IntValue, 'numsecs');
    IntValue := MoonFlare.Seed;
    Root.DoAsInteger(IntValue, 'seed');
    Flag := MoonFlare.AutoZTest;
    Root.DoAsBoolean(Flag, 'autoztest');
    Flag := MoonFlare.Visible;
    Root.DoAsBoolean(Flag, 'visible');
    MoonFlare.ImgGlow.SaveToStruct(Root.AddChild('imgglow'));
    MoonFlare.ImgRays.SaveToStruct(Root.AddChild('imgrays'));
    MoonFlare.ImgSecondaries.SaveToStruct(Root.AddChild('imgsecondaries'));
    Parser.SaveToStream(Stream);
  finally
    Parser.Free;
  end;
end;

procedure TXEnvironment.MoonLoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      MoonLoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $5A164C TXEnvironment_MoonLoadFromBinStream }
procedure TXEnvironment.MoonLoadFromBinStream(Stream: TStream);
var
  Flag: Boolean;
  IntValue: Integer;
begin
  if Assigned(Stream) then
    with MoonFlare do
    begin
      Stream.Read(IntValue, SizeOf(IntValue));
      SetSize(IntValue);
      Stream.Read(IntValue, SizeOf(IntValue));
      SetSeed(IntValue);
      Stream.Read(IntValue, SizeOf(IntValue));
      SetNumSecs(IntValue);
      Stream.Read(Flag, SizeOf(Flag));
      SetAutoZTest(Flag);
      Stream.Read(Flag, SizeOf(Flag));
      SetVisible(Flag);
    end;
end;
{ @end $5A164C }

procedure TXEnvironment.MoonSaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    MoonSaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $5A16EC TXEnvironment_MoonSaveToBinStream }
procedure TXEnvironment.MoonSaveToBinStream(Stream: TStream);
var
  Flag: Boolean;
  IntValue: Integer;
begin
  if Assigned(Stream) then
    with MoonFlare do
    begin
      IntValue := Size;
      Stream.Write(IntValue, SizeOf(IntValue));
      IntValue := Seed;
      Stream.Write(IntValue, SizeOf(IntValue));
      IntValue := NumSecs;
      Stream.Write(IntValue, SizeOf(IntValue));
      Flag := AutoZTest;
      Stream.Write(Flag, SizeOf(Flag));
      Flag := FVisible;
      Stream.Write(Flag, SizeOf(Flag));
    end;
end;
{ @end $5A16EC }

function TXEnvironment.LensFlareCoords(StartHour, StartMinute, StartSecond,
  EndHour, EndMinute, EndSecond: Word): TVector;

  function GetCoords(Hour, Minute, Second: Word): TVector;
  var
    CurrentSeconds, StartSeconds, EndSeconds, T, Phase: Single;
  begin
    StartSeconds := StartHour * 3600 + StartMinute * 60 + StartSecond;
    EndSeconds := EndHour * 3600 + EndMinute * 60 + EndSecond;
    CurrentSeconds := Hour * 3600 + Minute * 60 + Second;
    Phase := 0;
    if StartSeconds > EndSeconds then
    begin
      T := StartSeconds;
      StartSeconds := EndSeconds;
      EndSeconds := T;
      Phase := Pi;
    end;
    if CurrentSeconds > StartSeconds then
    begin
      if EndSeconds - StartSeconds > 0.000001 then
        T := (CurrentSeconds - StartSeconds) / (EndSeconds - StartSeconds)
      else
        T := 0.5;
    end
    else
    begin
      EndSeconds := EndSeconds - StartSeconds;
      CurrentSeconds := 86400 - (StartSeconds - CurrentSeconds);
      if 86400 - EndSeconds > 0.000001 then
        T := (CurrentSeconds - EndSeconds) / (86400 - EndSeconds) + 1 - 1 / 24
      else
        T := 0.5;
    end;
    T := OSWGeometry.Lerp(0, Pi, T);
    Result[0] := Cos(T + Phase);
    Result[1] := Sin(T + Phase);
    Result[2] := 0;
    Result[3] := 1;
  end;

begin
  Result := VectorMake(0, 1, 0, 1);
  if Assigned(DateTimeManager) then
  begin
    Result := GetCoords(DateTimeManager.GetHour, DateTimeManager.GetMinute, DateTimeManager.GetSecond);
    if Assigned(FLightPatterns) and FLightPatterns.IsBlended and
       (FLightPatterns.GetBlendToPattern <> nil) then
      Result := VectorLerp(Result, GetCoords(FLightPatterns.GetBlendToPattern.Hour,
        FLightPatterns.GetBlendToPattern.Minute, FLightPatterns.GetBlendToPattern.Second), FLightPatterns.BlendFactor);
  end;
end;

{ @routine $5A193C TXEnvironment_LensFlareCoordsEx }
function TXEnvironment.LensFlareCoordsEx(StartHour, StartMinute, StartSecond,
  EndHour, EndMinute, EndSecond: Word; ZOffset, Angle: Single): TVector;

  // @nested $5A1780 GetCoords
  function GetCoords(Hour, Minute, Second: Word): TVector; // @addr $5A1780 @ida "void __userpurge $name(unsigned short Hour@<ax>, unsigned short Minute@<dx>, unsigned short Second@<cx>, float *Result@<^0>, void *ParentFrame@<^4>);"
  var
    CurrentSeconds, StartSeconds, EndSeconds, T, Phase: Single;
  begin
    StartSeconds := StartHour * 3600 + StartMinute * 60 + StartSecond;
    EndSeconds := EndHour * 3600 + EndMinute * 60 + EndSecond;
    CurrentSeconds := Hour * 3600 + Minute * 60 + Second;
    Phase := 0;
    if StartSeconds > EndSeconds then
    begin
      T := StartSeconds;
      StartSeconds := EndSeconds;
      EndSeconds := T;
      Phase := Pi;
    end;
    if CurrentSeconds > StartSeconds then
    begin
      if EndSeconds - StartSeconds > 0.000001 then
        T := (CurrentSeconds - StartSeconds) / (EndSeconds - StartSeconds)
      else
        T := 0.5;
    end
    else
    begin
      EndSeconds := EndSeconds - StartSeconds;
      CurrentSeconds := 86400 - (StartSeconds - CurrentSeconds);
      if 86400 - EndSeconds > 0.000001 then
        T := (CurrentSeconds - EndSeconds) / (86400 - EndSeconds) + 1 - 1 / 24
      else
        T := 0.5;
    end;
    T := OSWGeometry.Lerp(0, Pi, T);
    Result[0] := Cos(T + Phase) * Cos(DegToRad(Angle));
    Result[1] := Sin(T + Phase) * Cos(DegToRad(Angle));
    Result[2] := Sin(T) * Sin(DegToRad(Angle)) + ZOffset;
    Result[3] := 1;
  end;

begin
  Result := VectorMake(0, 1, 0, 1);
  if Assigned(DateTimeManager) then
  begin
    Result := GetCoords(DateTimeManager.GetHour, DateTimeManager.GetMinute, DateTimeManager.GetSecond);
    if Assigned(FLightPatterns) and FLightPatterns.IsBlended and
       (FLightPatterns.GetBlendToPattern <> nil) then
      Result := VectorLerp(Result, GetCoords(FLightPatterns.GetBlendToPattern.Hour,
        FLightPatterns.GetBlendToPattern.Minute, FLightPatterns.GetBlendToPattern.Second), FLightPatterns.BlendFactor);
  end;
end;
{ @end $5A193C }

function TXEnvironment.DateTimeBlendedYear: Word;
begin
  if Assigned(FLightPatterns) and FLightPatterns.IsBlended and
     (FLightPatterns.GetBlendToPattern <> nil) then
    Result := OSWGeometry.Round(OSWGeometry.Lerp(DateTimeManager.GetYear,
      FLightPatterns.GetBlendToPattern.Year, FLightPatterns.BlendFactor))
  else
    Result := DateTimeManager.GetYear;
end;

function TXEnvironment.DateTimeBlendedMonth: Word;
begin
  if Assigned(FLightPatterns) and FLightPatterns.IsBlended and
     (FLightPatterns.GetBlendToPattern <> nil) then
    Result := OSWGeometry.Round(OSWGeometry.Lerp(DateTimeManager.GetMonth,
      FLightPatterns.GetBlendToPattern.Month, FLightPatterns.BlendFactor))
  else
    Result := DateTimeManager.GetMonth;
end;

function TXEnvironment.DateTimeBlendedDay: Word;
begin
  if Assigned(FLightPatterns) and FLightPatterns.IsBlended and
     (FLightPatterns.GetBlendToPattern <> nil) then
    Result := OSWGeometry.Round(OSWGeometry.Lerp(DateTimeManager.GetDay,
      FLightPatterns.GetBlendToPattern.Day, FLightPatterns.BlendFactor))
  else
    Result := DateTimeManager.GetDay;
end;

{ @routine $5A1A1C TXEnvironment_DateTimeBlendedHour }
function TXEnvironment.DateTimeBlendedHour: Word;
begin
  if Assigned(FLightPatterns) and FLightPatterns.IsBlended and
     (FLightPatterns.GetBlendToPattern <> nil) then
    Result := OSWGeometry.Round(OSWGeometry.Lerp(DateTimeManager.GetHour,
      FLightPatterns.GetBlendToPattern.Hour, FLightPatterns.BlendFactor))
  else
    Result := DateTimeManager.GetHour;
end;
{ @end $5A1A1C }

function TXEnvironment.DateTimeBlendedMinute: Word;
begin
  if Assigned(FLightPatterns) and FLightPatterns.IsBlended and
     (FLightPatterns.GetBlendToPattern <> nil) then
    Result := OSWGeometry.Round(OSWGeometry.Lerp(DateTimeManager.GetMinute,
      FLightPatterns.GetBlendToPattern.Minute, FLightPatterns.BlendFactor))
  else
    Result := DateTimeManager.GetMinute;
end;

function TXEnvironment.DateTimeBlendedSecond: Word;
begin
  if Assigned(FLightPatterns) and FLightPatterns.IsBlended and
     (FLightPatterns.GetBlendToPattern <> nil) then
    Result := OSWGeometry.Round(OSWGeometry.Lerp(DateTimeManager.GetSecond,
      FLightPatterns.GetBlendToPattern.Second, FLightPatterns.BlendFactor))
  else
    Result := DateTimeManager.GetSecond;
end;

// @unit-initialization $5A1AC4
// @unit-finalization $5A1A94
initialization
end.

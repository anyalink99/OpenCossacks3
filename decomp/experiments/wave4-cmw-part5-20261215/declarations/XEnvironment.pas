unit XEnvironment;

interface

uses
  Wave4Base;

type
  TXEnvironment = class(TOSWBaseSceneObject)
  public
    FEnvironmentVisible: Boolean;
    FActive: Boolean;
    FDateTimeManager: TXDateTimeManager;
    FColorTableInterface: TXColorTableInterface;
    Sky: TXSkyDome;
    FAir: TXAir;
    FCloudsBlock: TXCloudsBlock;
    FLensFlare: TOSWLensFlare;
    TexturedFlare: TOSWTextureLensFlare;
    MoonFlare: TOSWTextureLensFlare;
    FLightSourceManager: TXLightSourceManager;
    FParticleCubeManager: TXParticleCubeManager;
    FHorizon: TXHorizonRender;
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
    EnvironmentFileName: AnsiString;
    FlareFileName: AnsiString;
    FMoonFileName: AnsiString;
    FProgressTime: Single;
    FLightPatterns: TXLightPatterns;
  end;

implementation

end.

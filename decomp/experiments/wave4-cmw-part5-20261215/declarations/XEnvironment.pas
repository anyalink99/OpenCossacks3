unit XEnvironment;

interface

uses
  Wave4Base;

type
  TXEnvironment = class(TOSWBaseSceneObject)
  public
    FField0253: Boolean;
    FActive: Boolean;
    FDateTimeManager: TXDateTimeManager;
    FColorTableInterface: TXColorTableInterface;
    Sky: TXSkyDome;
    FAir: TXAir;
    FCloudsBlock: TXCloudsBlock;
    FLensFlare: TOSWLensFlare;
    Member1215: TOSWTextureLensFlare;
    Member1077: TOSWTextureLensFlare;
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
    Member0403: AnsiString;
    FMoonFileName: AnsiString;
    FProgressTime: Single;
    FLightPatterns: TXLightPatterns;
  end;

implementation

end.

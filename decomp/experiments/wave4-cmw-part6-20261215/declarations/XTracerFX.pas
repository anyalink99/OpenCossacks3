unit XTracerFX;

interface

uses OSWParents;

type
  TXTracerFXManager = class;

  TXTracerParticle = class(TObject)
  public
    Manager: TXTracerFXManager;
    Effect: TObject;
    MaxPoints: Integer;
    MinStep: Single;
    Points: TObject;
    Offset: TAffineVector;
    PhaseOffset: Single;
    MatOffset: Single;
    CameraDistance: Single;
    Center: TAffineVector;
    Frequency: Single;
    MatScrollSpeed: Single;
    Dispersion: TObject;
  end;

  TXTracerFXManager = class(TOSWCadenceAbleComponent)
  public
    FProgressTimes: TProgressTimes;
    Cadencer: TObject;
    PointPool: TObject;
    Particles: TObject;
    Presets: TObject;
    SortedPoints: TObject;
    Renderer: TObject;
    FXRenderMode: TXTracerFXMode;
    RayCastFunction: TXTracerRayCastFunction;
    Material: TObject;
    MatScrollSpeed: Single;
    LineWidth: Single;
    Frequency: Single;
    MaxPoints: Integer;
    MinStep: Single;
    Offset: TAffineVector;
    UpVector: TAffineVector;
    UpVectorCameraFactor: Single;
    AutoDivide: Boolean;
    RayCast: Boolean;
    Repeatable: Boolean;
    UseSorting: Boolean;
    InternSorting: Boolean;
    WriteZ: Boolean;
    SmoothAlphaEndLength: Single;
    SmoothAlphaStartLength: Single;
    SmoothEndColor: TVector;
    SmoothStartColor: TVector;
    DispersionMatScrollSpeed: Single;
    DispersionFrequency: Single;
    DispersionLineWidth: Single;
    DispersionOffset: TAffineVector;
    DispersionPreset: TObject;
    DispersionPhaseOffset: Single;
    DispersionMatOffset: Single;
    LibManagerName: AnsiString;
  end;

implementation

end.

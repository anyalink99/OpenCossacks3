unit XSedimentInterface;

{ Classes of the native unit XSedimentInterface declared by the class witness routes. Sixty-first route
  (class-metadata-witness-61, ANON17): the particle item (RTTI unit name): published properties of the RTTI record; the
  three vectors carry the XML element names of the load routine 0x595078, FInitialMoveDirection is descriptive
  (identifier not evidenced; role from code). declarations.json cites the native accesses. Methods are outside this
  description. }

interface

uses Classes, OSWVectorTypes, OSWVectorLists;

type
  TXBillboardType = (btNone, btBillboard, btYOnly);

  TXParticleItem = class(TCollectionItem)
  private
    FName: String;                               { 0C }
    FLibMaterialName: String;                    { 10 }
    FHeight: Single;                             { 14 }
    FWidth: Single;                              { 18 }
    FAlphaChannel: Single;                       { 1C }
    FNoZWrite: Boolean;                          { 20 }
    FMirrorU: Boolean;                           { 21 }
    FMirrorV: Boolean;                           { 22 }
    FWindInteraction: Boolean;                   { 23 }
    FWeatherInteraction: Boolean;                { 24 }
    FRotation: Single;                           { 28 }
    FRotationSpeed: Single;                      { 2C }
    FSpiralRotatingRadius: Single;               { 30 }
    FSpiralRotatingSpeed: Single;                { 34 }
    FCreatingCubeStart: TAffineVector;           { 38 }
    FCreatingCubeEnd: TAffineVector;             { 44 }
    FMoveDirection: TAffineVector;               { 50 }
    FBillboardType: TXBillboardType;             { 5C }
    FWeatherStart: Word;                         { 5E }
    FWeatherEnd: Word;                           { 60 }
    FMonthStart: Word;                           { 62 }
    FMonthEnd: Word;                             { 64 }
    FSpeed: Single;                              { 68 }
    FCount: Integer;                             { 6C }
    FCameraSpeedFactor: Single;                  { 70 }
    FPositions: TAffineVectorList;               { 74 }
    FInitialMoveDirection: TAffineVector;        { 78 identifier not evidenced; role from code }
    procedure dep_00595074(Value: Integer);
  published
    property Name: String read FName write FName;
    property LibMaterialName: String read FLibMaterialName write FLibMaterialName;
    property Width: Single read FWidth write FWidth;
    property Height: Single read FHeight write FHeight;
    property AlphaChannel: Single read FAlphaChannel write FAlphaChannel;
    property NoZWrite: Boolean read FNoZWrite write FNoZWrite;
    property MirrorU: Boolean read FMirrorU write FMirrorU;
    property MirrorV: Boolean read FMirrorV write FMirrorV;
    property WindInteraction: Boolean read FWindInteraction write FWindInteraction;
    property WeatherInteraction: Boolean read FWeatherInteraction write FWeatherInteraction;
    property Rotation: Single read FRotation write FRotation;
    property RotationSpeed: Single read FRotationSpeed write FRotationSpeed;
    property SpiralRotatingRadius: Single read FSpiralRotatingRadius write FSpiralRotatingRadius;
    property SpiralRotatingSpeed: Single read FSpiralRotatingSpeed write FSpiralRotatingSpeed;
    property BillboardType: TXBillboardType read FBillboardType write FBillboardType;
    property WeatherStart: Word read FWeatherStart write FWeatherStart;
    property WeatherEnd: Word read FWeatherEnd write FWeatherEnd;
    property MonthStart: Word read FMonthStart write FMonthStart;
    property MonthEnd: Word read FMonthEnd write FMonthEnd;
    property Speed: Single read FSpeed write FSpeed;
    property Count: Integer read FCount write dep_00595074;
    property CameraSpeedFactor: Single read FCameraSpeedFactor write FCameraSpeedFactor;
    property Positions: TAffineVectorList read FPositions;
  end;

implementation

procedure TXParticleItem.dep_00595074(Value: Integer); begin end;

end.

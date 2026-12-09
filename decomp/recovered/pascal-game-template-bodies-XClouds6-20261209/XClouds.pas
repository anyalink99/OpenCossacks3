unit XClouds;

{ Source revision v3 of XClouds (wave 14, LIT15): the cloud's reset 0x59094C (save-replay-06, pascal-environment-state
  C3EnvironmentState.TCloudItem.Reset, 132 B) as TXCloud.Reset in the real unit XClouds. Revisions v1
  (game-template-bodies-XClouds-20261204, UpdateCloudLists 0x591904) and v2 (game-template-bodies-XClouds2-20261205,
  TXCloudsBlock.Destroy 0x590DC4) are unchanged; their declarations are repeated here without their methods (see v2
  for the unit's classes, their order and their layouts).

  TXCloud (VMT 0x58F928, size 0xC4, parent TOSWCustomSceneObject) is declared with its own fields: A8 Active, AC
  HDispersion, B0 BillboardFactor, B4 AlphaLerpDistance, B8 SpeedFactor (the published properties of its TypeInfo,
  class-metadata-witness-16, with the installed setters 0x5909D4..0x590A0C), BC and C0 two Singles (round 315 and the
  witness name them FWidth and FDepth; Reset sets both to 4). Reset: invisible and inactive, dispersion 0, billboard
  factor 5, alpha lerp distance 100, speed factor 1, size 4 x 4, position (0, 0, 0, 1) (VectorGeometry.NullHmgPoint
  through the imported-data cell 0x8FC308, companion unit GCVectorGeometry), the material without face culling and
  with the options [moNoLighting]: the routine's literal pool 0x5909D0 is that one-byte set (02).

  Boundaries (owner decisions V1/V2; targets.json): the setters 0x5909D4, 0x5909DC, 0x5909EC, 0x5909FC, 0x590A0C,
  TOSWCoordinates.SetAsVector 0x890D00, TOSWMaterial's SetFaceCulling 0x4EF2A0 and SetMaterialOptions 0x4EF140, and
  TOSWBaseSceneObject's SetVisible (virtual slot 14). Behavior and source-edit tests: pending. 
  Source revision (CORE18, wave 14; COORDINATOR 2026-12-09) of the XClouds3-20261207 revision: TXCloudsBlock's published section
  in its native order (the re-published Visible and twelve field properties, all accessors fields, as
  class-metadata-witness-55 declares them); its four object fields have their real classes, declared as type
  stubs (owner decision Q-META6-1 A) in their native units XMaterialLibraryInterface, XAir, XDateTimeManager
  and XColorTable. TXCloud re-publishes Visible. }

interface

uses
  Classes, OSWVectorTypes, OSWScene, XMaterialLibraryInterface, XAir, XDateTimeManager, XColorTable;

type
  TXCloudItem = class(TCollectionItem)
  private
    FName: string;                           { 0C }
    FLibMaterialName: string;                { 10 }
    FMinHeight: Single;                      { 14 }
    FMaxHeight: Single;                      { 18 }
    FMinWidth: Single;                       { 1C }
    FMaxWidth: Single;                       { 20 }
    FMinWeather: Word;                       { 24 }
    FMaxWeather: Word;                       { 26 }
    FMinUpHeight: Single;                    { 28 }
    FMaxUpHeight: Single;                    { 2C }
    FPriority: Single;                       { 30 }
    FSeason: Byte;                           { 34 }
    FBillboardFactor: Single;                { 38 }
    FAlphaLerpDistance: Single;              { 3C }
    FSpeedFactor: Single;                    { 40 }
  published
    property Name: string read FName write FName;
    property LibMaterialName: string read FLibMaterialName write FLibMaterialName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MinWidth: Single read FMinWidth write FMinWidth;
    property MaxWidth: Single read FMaxWidth write FMaxWidth;
    property MinWeather: Word read FMinWeather write FMinWeather;
    property MaxWeather: Word read FMaxWeather write FMaxWeather;
    property MinUpHeight: Single read FMinUpHeight write FMinUpHeight;
    property MaxUpHeight: Single read FMaxUpHeight write FMaxUpHeight;
    property Priority: Single read FPriority write FPriority;
    property Season: Byte read FSeason write FSeason;
    property BillboardFactor: Single read FBillboardFactor write FBillboardFactor;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write FAlphaLerpDistance;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
  end;

  TXCloudsCollection = class(TCollection)
  private
    FFileName: string;                       { 18 }
  published
    property FileName: string read FFileName;
  end;

  TXCloud = class(TOSWCustomSceneObject)
  private
    FActive: Boolean;                        { A8 }
    FHDispersion: Single;                    { AC }
    FBillboardFactor: Single;                { B0 }
    FAlphaLerpDistance: Single;              { B4 }
    FSpeedFactor: Single;                    { B8 }
    FWidth: Single;                          { BC }
    FDepth: Single;                          { C0 }
    procedure dep_005909D4(Value: Boolean);
    procedure dep_005909DC(Value: Single);
    procedure dep_005909EC(Value: Single);
    procedure dep_005909FC(Value: Single);
    procedure dep_00590A0C(Value: Single);
  public
    procedure Reset;
  published
    property Visible;
    property Active: Boolean read FActive write dep_005909D4;
    property HDispersion: Single read FHDispersion write dep_005909DC;
    property BillboardFactor: Single read FBillboardFactor write dep_005909EC;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write dep_005909FC;
    property SpeedFactor: Single read FSpeedFactor write dep_00590A0C;
  end;

  TXCloudsBlock = class(TOSWBaseSceneObject)
  private
    FActive: Boolean;                        { A0 }
    FHorizont: Single;                       { A4 }
    FHeight: Single;                         { A8 }
    FFogDensity: Single;                     { AC }
    FSpeedFactor: Single;                    { B0 }
    FMaterialLibraryInterface: TXMaterialLibraryInterface; { B4 }
    FCloudsCollection: TXCloudsCollection;   { B8 }
    FAir: TXAir;                             { BC }
    FDateTimeManager: TXDateTimeManager;     { C0 }
    FColorTableInterface: TXColorTableInterface; { C4 }
    FFileName: string;                       { C8 }
    FRenderedClouds: Integer;                { CC }
    FColor: TVector;                         { D0 }
    FLastTime: Double;                       { E0 }
    FCloudsFileName: string;                 { E8 }
    FCloudLists: array[0..3, 0..99] of array of Word; { EC }
    FWeatherCounts: array[0..9] of Word;     { 72C }
    FWeatherDistances: array[0..9] of Single; { 740 }
    FReserved: Integer;                      { 768 }
  published
    property Visible;
    property Active: Boolean read FActive write FActive;
    property Horizont: Single read FHorizont write FHorizont;
    property Height: Single read FHeight write FHeight;
    property FogDensity: Single read FFogDensity write FFogDensity;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property CloudsCollection: TXCloudsCollection read FCloudsCollection;
    property Air: TXAir read FAir write FAir;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write FDateTimeManager;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write FColorTableInterface;
    property FileName: string read FFileName;
    property RenderedClouds: Integer read FRenderedClouds;
  end;

implementation

uses OSWTexture, GCVectorGeometry;

procedure TXCloud.dep_005909D4(Value: Boolean); begin end;
procedure TXCloud.dep_005909DC(Value: Single); begin end;
procedure TXCloud.dep_005909EC(Value: Single); begin end;
procedure TXCloud.dep_005909FC(Value: Single); begin end;
procedure TXCloud.dep_00590A0C(Value: Single); begin end;

procedure TXCloud.Reset;
begin
  Visible := False;
  Active := False;
  HDispersion := 0;
  BillboardFactor := 5;
  AlphaLerpDistance := 100;
  SpeedFactor := 1;
  FDepth := 4;
  FWidth := 4;
  Position.AsVector := NullHmgPoint;
  Material.FaceCulling := fcNoCull;
  Material.MaterialOptions := [moNoLighting];
end;

end.

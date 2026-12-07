unit XMapCover;

{ Classes of the native unit XMapCover (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWPersistentClasses, XPattern;

type
  TXAngleTileZonesCollection = class(TCollection);
  TXHeightTileZonesCollection = class(TCollection);
  TXTileCoverCollection = class(TCollection);

type
  TXClimaticZonesCollection = class(TCollection)
  private
    FProject: TObject;
    FCurrentIndex: Integer;
    procedure dep_00731388(Value: Integer);
  published
    property Project: TObject read FProject write FProject;
    property CurrentIndex: Integer read FCurrentIndex write dep_00731388;
  end;

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXLightPatternList = class(TPersistentObjectList);
  TXPatternCover = class;

  { Forty-fifth route (META15W): the cover list declares its element accessor sub_00730944 (an
    installed XMapCover routine; its adder sub_00730968 creates TXPatternCover), the return type that
    the accessor-result items of TXPatternCover cite (Q-META15W-2). }
  TXPatternCoverList = class(TPersistentObjectList)
  private
    function dep_00730944(Index: Integer): TXPatternCover;
  public
    property Items[Index: Integer]: TXPatternCover read dep_00730944; default;
  end;
  TXPatternLocalZonesList = class(TPersistentObjectList);

  { Forty-fifth route (META15W): a pattern cover of the map generator; names from the XML attributes of its loader
    sub_00730498, +$44..+$54 descriptive from the generator's use (accessor-result items, Q-META15W-2). }
  TXPatternCover = class(TObject)
  private
    FPatternName: String;                        { 04 }
    FName: String;                               { 08 }
    FPattern: TXPattern;                         { 0C }
    FMinHeight: Single;                          { 10 }
    FMaxHeight: Single;                          { 14 }
    FFrequency: Single;                          { 18 }
    FMaxMapCount: Integer;                       { 1C }
    FMaxBorderCount: Integer;                    { 20 }
    FMinAngle: Single;                           { 24 }
    FMaxAngle: Single;                           { 28 }
    FMinDeltaHeight: Single;                     { 2C }
    FMaxDeltaHeight: Single;                     { 30 }
    FMinObjectAngle: Single;                     { 34 }
    FMaxObjectAngle: Single;                     { 38 }
    FOnMap: Boolean;                             { 3C }
    FOnBorder: Boolean;                          { 3D }
    FNoIntersect: Boolean;                       { 3E }
    FNoObjectsOnBorder: Boolean;                 { 3F }
    FBorderIntersect: Boolean;                   { 40 }
    FObjectAngleEnabled: Boolean;                { 41 }
    FLastStand: Boolean;                         { 42 }
    FRandomAngle: Boolean;                       { 43 }
    FMapQuota: Integer;                          { 44 }
    FBorderQuota: Integer;                       { 48 }
    FMapPlaced: Integer;                         { 4C }
    FBorderPlaced: Integer;                      { 50 }
    FMaxCellFrequency: Single;                   { 54 }
    FHint: String;                               { 58 }
    FPatternLocalZones: TXPatternLocalZonesList; { 5C }
  end;

type
  { Eighth route (class-metadata-witness-8): persistent object lists whose own fields and published properties
    come from their RTTI (PropInfo field accessors); method accessors are dep_<VA> boundaries of installed
    bodies. Other methods are outside this description. }
  TXClimaticZoneParamsList = class(TPersistentObjectList)
  private
    FProject: TObject;
  published
    property Project: TObject read FProject write FProject;
  end;

  TXTerrainLocalPresetList = class(TPersistentObjectList)
  private
    FCurrentIndex: Integer;
    function dep_00730D90: String;
    procedure dep_00730DC4(const Value: String);
  published
    property CurrentIndex: Integer read FCurrentIndex write FCurrentIndex;
    property CurrentName: String read dep_00730D90 write dep_00730DC4;
  end;

  TXTerrainLocalPreset = class(TPersistentObjectList)
  private
    FName: String;
    FRed: Integer;
    FGreen: Integer;
    FBlue: Integer;
  published
    property Name: String read FName write FName;
    property Red: Integer read FRed write FRed;
    property Green: Integer read FGreen write FGreen;
    property Blue: Integer read FBlue write FBlue;
  end;

type
  { Seventeenth route (class-metadata-witness-17): classes without RTTI in the game whose sibling builds of this
  unit (Cossacks 3 / Real Warfare / XIII Century editor.exe) publish all their own fields: names F<Property> and
  types from those published properties, layout evidenced by installed game code; undeclared class types as
  their nearest declarable ancestor (B2, the real class in the field comment). }
  TXLightPatternItem = class(TObject)
  private
    FID: String;                                 { 04 }
    FFrequency: Single;                          { 08 }
  end;

type
  { Forty-fifth route batch b (META15W): a local zone of a pattern cover; names from the XML attributes of its loader
    sub_00730188. }
  TXPatternLocalZone = class(TObject)
  private
    FLocalItemName: String;                      { 04 }
    FLocalItem: TCollectionItem;                 { 08 TXTerrainLocalParamsItem }
    FFrequency: Single;                          { 0C }
  end;

  { Forty-fifth route batch b (META15W): terrain local parameters of a preset; names from the XML attributes of its
    loader sub_00730A30. }
  TXTerrainLocalParams = class(TObject)
  private
    FItemName: String;                           { 04 }
    FLocalItem: TCollectionItem;                 { 08 TXTerrainLocalParamsItem }
    FMapFrequency: Single;                       { 0C }
    FBorderFrequency: Single;                    { 10 }
    FOnMap: Boolean;                             { 14 }
    FOnBorder: Boolean;                          { 15 }
  end;

implementation

function TXPatternCoverList.dep_00730944(Index: Integer): TXPatternCover; begin Result := nil; end;

procedure TXClimaticZonesCollection.dep_00731388(Value: Integer); begin end;

function TXTerrainLocalPresetList.dep_00730D90: String; begin end;
procedure TXTerrainLocalPresetList.dep_00730DC4(const Value: String); begin end;

end.

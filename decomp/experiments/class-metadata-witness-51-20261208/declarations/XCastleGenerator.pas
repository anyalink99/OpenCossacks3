unit XCastleGenerator;

{ Classes of the native unit XCastleGenerator (RTTI/IDR unit name) that add no fields to their parent: InstanceSize
  equals the parent's in the game image. Methods and published properties are outside this description. }

interface

uses Classes, OSWPersistentClasses, XCastleScheme, XPatternFreqs;

type
  { Twenty-first route (class-metadata-witness-21, META15), second batch: data classes whose fields their unit's
    installed XML loader fills from the attributes named by its string literals (field name F + attribute name;
    declarations.json: name_evidence). }
  TXDonjonColor = class(TObject)
  private
    FName: string;                               { 04 }
    FRed: Integer;                               { 08 }
    FGreen: Integer;                             { 0C }
    FBlue: Integer;                              { 10 }
    FDonjonPatterns: TXPatternFreqs;             { 14 }
  end;
  TXCastleColorMapCollection = class(TCollection);
  TXCastleTypeCollection = class(TCollection);
  TXDonjonColorMapCollection = class(TCollection);
  TXPatternListCollection = class(TCollection);
  TXVariationsCollection = class(TCollection);

type
  { Seventh route (class-metadata-witness-7): persistent object lists of the native unit (RTTI unit name) that add
    no fields to TPersistentObjectList: InstanceSize equals the parent's in the game image. Methods are outside
    this description. }
  TXCastleBlockSetList = class(TPersistentObjectList);
  TXDonjonColorList = class(TPersistentObjectList);

  { Eighth route (class-metadata-witness-8): own fields and published properties from the RTTI (PropInfo field
    accessors; property types declared by the class witness routes). Methods are outside this description. }
  TXCastleBlockSet = class(TPersistentObjectList)
  private
    FRed: Integer;
    FGreen: Integer;
    FBlue: Integer;
  published
    property Red: Integer read FRed write FRed;
    property Green: Integer read FGreen write FGreen;
    property Blue: Integer read FBlue write FBlue;
  end;

  TXCastleColorMapItem = class(TCollectionItem)
  private
    FName: String;
    FCastleBlockSetList: TXCastleBlockSetList;
  published
    property Name: String read FName write FName;
    property CastleBlockSetList: TXCastleBlockSetList read FCastleBlockSetList;
  end;

  TXDonjonColorMapItem = class(TCollectionItem)
  private
    FName: String;
    FDonjonColorList: TXDonjonColorList;
  published
    property Name: String read FName write FName;
    property DonjonColorList: TXDonjonColorList read FDonjonColorList write FDonjonColorList;
  end;

  TXPatternListItem = class(TCollectionItem)
  private
    FName: String;
    FPatternFreqs: TXPatternFreqs;
  published
    property Name: String read FName write FName;
    property PatternFreqs: TXPatternFreqs read FPatternFreqs write FPatternFreqs;
  end;

  TXCastleTypeItem = class(TCollectionItem)
  private
    FName: String;
    FCastleColorMapName: String;
    FDonjonColorMapName: String;
    FPatternListName: String;
    FCastleSchemesName: String;
    FCastleColorMap: TXCastleColorMapItem;
    FDonjonColorMap: TXDonjonColorMapItem;
    FPatternList: TXPatternListItem;
    FCastleSchemes: TXCastleSchemesItem;
  published
    property Name: String read FName write FName;
    property CastleColorMapName: String read FCastleColorMapName write FCastleColorMapName;
    property DonjonColorMapName: String read FDonjonColorMapName write FDonjonColorMapName;
    property PatternListName: String read FPatternListName write FPatternListName;
    property CastleSchemesName: String read FCastleSchemesName write FCastleSchemesName;
    property CastleColorMap: TXCastleColorMapItem read FCastleColorMap write FCastleColorMap;
    property DonjonColorMap: TXDonjonColorMapItem read FDonjonColorMap write FDonjonColorMap;
    property PatternList: TXPatternListItem read FPatternList write FPatternList;
    property CastleSchemes: TXCastleSchemesItem read FCastleSchemes write FCastleSchemes;
  end;

type
  { Fortieth route (class-metadata-witness-40, META15W): a castle block (IDR method prefix); names after the XML
    attributes of its load routine sub_0072959C; FTag: a dword only the constructor clears (review point). }
  TXCastleBlock = class(TObject)
  private
    FCastleName: String;                         { 04 }
    FBlockName: String;                          { 08 }
    FTag: Integer;                               { 0C }
    FFrequency: Single;                          { 10 }
    FMinHeight: Single;                          { 14 }
    FMaxHeight: Single;                          { 18 }
    FDeltaHeight: Single;                        { 1C }
    FPlateauRadius: Single;                      { 20 }
    FPlateauRadiusFactor: Single;                { 24 }
    FSmoothRadius: Single;                       { 28 }
    FSmoothRadiusFactor: Single;                 { 2C }
    FSmoothPasses: Integer;                      { 30 }
    FFinalSmoothMinRadius: Single;               { 34 }
    FFinalSmoothMaxRadius: Single;               { 38 }
    FFinalSmoothPasses: Integer;                 { 3C }
    FPatternMaskRadius: Integer;                 { 40 }
    FVariations: TXVariationsCollection;         { 44 }
  end;

implementation

end.

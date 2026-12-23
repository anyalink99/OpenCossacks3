unit XCastleGenerator;
{$I oc3.inc}

{ Castle generator (native unit XCastleGenerator, code 0x7292B4..0x72D373): castle colour maps, donjon colour maps,
  pattern lists and castle types loaded from parser files, and the generator that reads the castle scheme bitmap
  (towers, donjons, road points by colour), links towers/road points and keeps the pattern mask.
  Layout of the published classes from port/decl; the other fields from their loaders (attribute names) and the
  disassembly. Bodies translated literally from the game disassembly (float order, x87 Extended intermediates).
  Deterministic game logic: the generator random numbers come from the map generator seed (0x72D2B8), the RTL
  Random fallback is OC3Random. }

interface

uses
  Classes, Graphics, OSWVectorTypes, OSWPersistentClasses, OSWSerializer, XCastleScheme, XPatternFreqs,
  XSchemeObject, XTrackNode, XDecalSet, XCastleCollection;

type
  TXCastleIntColor = array[0..2] of Integer;     { Red, Green, Blue read with Sub_00896A8C }
  TXCastleBoolMatrix = array of array of Boolean;

  { TXVariationItem (VMT 0x7282AC area): one block variation of a castle block }
  TXVariationItem = class(TCollectionItem)
  public
    FGreen: Integer;                             { 0C 'Green' }
    FVariationName: AnsiString;                  { 10 'VariationName' }
    FBlockVariation: TXBlockVariationItem;       { 14 resolved by Sub_0072ADC4 }
    FFrequency: Single;                          { 18 'Frequency' }
    constructor Create(ACollection: TCollection); override;          { 0x7292B4 }
    destructor Destroy; override;                                    { 0x729300 }
    procedure Sub_00729328(Node: TOSWParserStruct);                  { load }
  published
    property Green: Integer read FGreen write FGreen;
    property VariationName: AnsiString read FVariationName write FVariationName;
    property VariationItem: TXBlockVariationItem read FBlockVariation write FBlockVariation;
    property Frequency: Single read FFrequency write FFrequency;
  end;

  TXVariationsCollection = class(TCollection)
  public
    constructor Create;                                              { 0x7293E8 }
    destructor Destroy; override;                                    { 0x729424 }
    function Sub_00729450: TXVariationItem;                          { Add }
    function Sub_0072945C(I: Integer): TXVariationItem;              { item or nil }
    procedure Sub_00729484(Node: TOSWParserStruct);                  { load all children }
  end;

  { TXCastleBlock (VMT 0x728518, InstanceSize $48) }
  TXCastleBlock = class(TObject)
  public
    FCastleName: AnsiString;                     { 04 'CastleName' }
    FBlockName: AnsiString;                      { 08 'BlockName' }
    FMainWallBlock: TXMainWallBlockItem;         { 0C resolved by Sub_0072ADC4 }
    FFrequency: Single;                          { 10 'Frequency' }
    FMinHeight: Single;                          { 14 'MinHeight' }
    FMaxHeight: Single;                          { 18 'MaxHeight' }
    FDeltaHeight: Single;                        { 1C 'DeltaHeight' }
    FPlateauRadius: Single;                      { 20 'PlateauRadius' }
    FPlateauRadiusFactor: Single;                { 24 'PlateauRadiusFactor' }
    FSmoothRadius: Single;                       { 28 'SmoothRadius' }
    FSmoothRadiusFactor: Single;                 { 2C 'SmoothRadiusFactor' }
    FSmoothPasses: Integer;                      { 30 'SmoothPasses' }
    FFinalSmoothMinRadius: Single;               { 34 'FinalSmoothMinRadius' }
    FFinalSmoothMaxRadius: Single;               { 38 'FinalSmoothMaxRadius' }
    FFinalSmoothPasses: Integer;                 { 3C 'FinalSmoothPasses' }
    FPatternMaskRadius: Integer;                 { 40 'PatternMaskRadius' }
    FVariations: TXVariationsCollection;         { 44 'Variations' }
    constructor Create;                                              { 0x7294D4 }
    destructor Destroy; override;                                    { 0x72956C }
    procedure Sub_0072959C(Node: TOSWParserStruct);                  { load }
    property FField08: AnsiString read FBlockName write FBlockName;
    property FField14: Single read FMinHeight write FMinHeight;
    property FField18: Single read FMaxHeight write FMaxHeight;
    property FField1C: Single read FDeltaHeight write FDeltaHeight;
    property FField20: Single read FPlateauRadius write FPlateauRadius;
    property FField24: Single read FPlateauRadiusFactor write FPlateauRadiusFactor;
    property FField28: Single read FSmoothRadius write FSmoothRadius;
    property FField2C: Single read FSmoothRadiusFactor write FSmoothRadiusFactor;
    property FField30: Integer read FSmoothPasses write FSmoothPasses;
    property FField34: Single read FFinalSmoothMinRadius write FFinalSmoothMinRadius;
    property FField38: Single read FFinalSmoothMaxRadius write FFinalSmoothMaxRadius;
    property FField3C: Integer read FFinalSmoothPasses write FFinalSmoothPasses;
    property FField40: Integer read FPatternMaskRadius write FPatternMaskRadius;
  end;

  TXDonjonColor = class(TObject)
  public
    FName: string;                               { 04 }
    FRed: Integer;                               { 08 }
    FGreen: Integer;                             { 0C }
    FBlue: Integer;                              { 10 }
    FDonjonPatterns: TXPatternFreqs;             { 14 }
    constructor Create;                                              { 0x729E94 }
    destructor Destroy; override;                                    { 0x729EE8 }
    procedure Sub_00729F18(Node: TOSWParserStruct);                  { load }
  end;

  TXCastleBlockSet = class(TPersistentObjectList)
  public
    FRed: Integer;                               { 1C }
    FGreen: Integer;                             { 20 }
    FBlue: Integer;                              { 24 }
    destructor Destroy; override;                                    { 0x7298B4 }
    function Sub_007298E0(I: Integer): TXCastleBlock;                { block or nil }
    function Sub_00729904: TXCastleBlock;                            { add a new block }
    procedure Sub_00729924(Node: TOSWParserStruct);                  { load }
  published
    property Red: Integer read FRed write FRed;
    property Green: Integer read FGreen write FGreen;
    property Blue: Integer read FBlue write FBlue;
  end;

  TXCastleBlockSetList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                    { 0x729A04 }
    function Sub_00729A30(I: Integer): TXCastleBlockSet;             { set or nil }
    function Sub_00729A54: TXCastleBlockSet;                         { add a new set }
    function Sub_00729A74(const S: AnsiString): TXCastleBlock;       { block whose wall block is named S }
    procedure Sub_00729B2C(Node: TOSWParserStruct);                  { load }
  end;

  TXDonjonColorList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                                    { 0x72A018 }
    function Sub_0072A044: TXDonjonColor;                            { add }
    function Sub_0072A064(I: Integer): TXDonjonColor;                { item or nil }
    procedure Sub_0072A088(Node: TOSWParserStruct);                  { load }
  end;

  TXCastleColorMapItem = class(TCollectionItem)
  public
    FName: String;                               { 0C }
    FCastleBlockSetList: TXCastleBlockSetList;   { 10 }
    constructor Create(ACollection: TCollection); override;          { 0x729B7C }
    destructor Destroy; override;                                    { 0x729BC8 }
    procedure Sub_00729BF8(Node: TOSWParserStruct);                  { load }
  published
    property Name: String read FName write FName;
    property CastleBlockSetList: TXCastleBlockSetList read FCastleBlockSetList;
  end;

  TXCastleColorMapCollection = class(TCollection)
  public
    constructor Create;                                              { 0x729C98 }
    destructor Destroy; override;                                    { 0x729CD4 }
    function Sub_00729CFC: TXCastleColorMapItem;                     { Add }
    function Sub_00729D08(I: Integer): TXCastleColorMapItem;         { item or nil }
    function Sub_00729D30(const S: AnsiString): TXCastleColorMapItem; { by name }
    procedure Sub_00729D80(const FileName: AnsiString);              { load file }
    procedure Sub_00729DE0(Stream: TStream);                         { load stream }
  end;

  TXDonjonColorMapItem = class(TCollectionItem)
  public
    FName: String;                               { 0C }
    FDonjonColorList: TXDonjonColorList;         { 10 }
    constructor Create(ACollection: TCollection); override;          { 0x72A0D8 }
    destructor Destroy; override;                                    { 0x72A124 }
    procedure Sub_0072A154(Node: TOSWParserStruct);                  { load }
  published
    property Name: String read FName write FName;
    property DonjonColorList: TXDonjonColorList read FDonjonColorList write FDonjonColorList;
  end;

  TXDonjonColorMapCollection = class(TCollection)
  public
    constructor Create;                                              { 0x72A1F0 }
    destructor Destroy; override;                                    { 0x72A22C }
    function Sub_0072A254: TXDonjonColorMapItem;                     { Add }
    function Sub_0072A260(I: Integer): TXDonjonColorMapItem;         { item or nil }
    function Sub_0072A288(const S: AnsiString): TXDonjonColorMapItem; { by name }
    procedure Sub_0072A2D8(const FileName: AnsiString);              { load file }
    procedure Sub_0072A338(Stream: TStream);                         { load stream }
  end;

  TXPatternListItem = class(TCollectionItem)
  public
    FName: String;                               { 0C }
    FPatternFreqs: TXPatternFreqs;               { 10 }
    constructor Create(ACollection: TCollection); override;          { 0x72A3EC }
    destructor Destroy; override;                                    { 0x72A438 }
    procedure Sub_0072A468(Node: TOSWParserStruct);                  { load }
  published
    property Name: String read FName write FName;
    property PatternFreqs: TXPatternFreqs read FPatternFreqs write FPatternFreqs;
  end;

  TXPatternListCollection = class(TCollection)
  public
    constructor Create;                                              { 0x72A500 }
    destructor Destroy; override;                                    { 0x72A53C }
    function Sub_0072A564: TXPatternListItem;                        { Add }
    function Sub_0072A570(I: Integer): TXPatternListItem;            { item or nil }
    function Sub_0072A598(const S: AnsiString): TXPatternListItem;   { by name }
    procedure Sub_0072A5E8(const FileName: AnsiString);              { load file }
    procedure Sub_0072A648(Stream: TStream);                         { load stream }
  end;

  TXCastleTypeItem = class(TCollectionItem)
  public
    FName: String;                               { 0C }
    FCastleColorMapName: String;                 { 10 }
    FDonjonColorMapName: String;                 { 14 }
    FPatternListName: String;                    { 18 }
    FCastleSchemesName: String;                  { 1C 'CastleSchemeList' }
    FCastleColorMap: TXCastleColorMapItem;       { 20 }
    FDonjonColorMap: TXDonjonColorMapItem;       { 24 }
    FPatternList: TXPatternListItem;             { 28 }
    FCastleSchemes: TXCastleSchemesItem;         { 2C }
    constructor Create(ACollection: TCollection); override;          { 0x72A700 }
    destructor Destroy; override;                                    { 0x72A774 }
    procedure Sub_0072A79C(Node: TOSWParserStruct);                  { load }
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

  TXCastleTypeCollection = class(TCollection)
  public
    constructor Create;                                              { 0x72A8F0 }
    destructor Destroy; override;                                    { 0x72A92C }
    function Sub_0072A954: TXCastleTypeItem;                         { Add }
    function Sub_0072A960(I: Integer): TXCastleTypeItem;             { item or nil }
    function Sub_0072A988(const S: AnsiString): TXCastleTypeItem;    { by name }
    procedure Sub_0072AA14(const FileName: AnsiString);              { load file }
    procedure Sub_0072AA74(Stream: TStream);                         { load stream }
  end;

  { TXCastleGenerator (VMT 0x72921C, InstanceSize $BC) }
  TXCastleGenerator = class(TObject)
  public
    FProject: TComponent;                        { 04 TXProject, written by TXMapGenerator.SetProject }
    FVariationsFileName: AnsiString;             { 08 }
    FDonjonsFileName: AnsiString;                { 0C }
    FPatternsFileName: AnsiString;               { 10 }
    FSchemesFileName: AnsiString;                { 14 }
    FCastleTypesFileName: AnsiString;            { 18 }
    FWallSouth: Integer;                         { 1C }
    FWallNorth: Integer;                         { 20 }
    FWallWest: Integer;                          { 24 }
    FWallEast: Integer;                          { 28 }
    FWallPercent: Single;                        { 2C }
    FSchemeScale: Single;                        { 30 }
    FWallMaskRadius: Integer;                    { 34 }
    FGatesMaskRadius: Integer;                   { 38 }
    FFillColor: Integer;                         { 3C FillColor.Red/Green/Blue }
    FPatternColor: Integer;                      { 40 PatternColor.Red/Green/Blue }
    FCastleColorMaps: TXCastleColorMapCollection;     { 44 }
    FDonjonColorMaps: TXDonjonColorMapCollection;     { 48 }
    FPatternLists: TXPatternListCollection;           { 4C }
    FCastleSchemes: TXCastleSchemesCollection;        { 50 }
    FCastleTypes: TXCastleTypeCollection;             { 54 }
    FTowers: TXSchemeTowerList;                  { 58 }
    FWallParams: TXSchemeTower;                  { 5C last link result (Sub_0072C250) }
    FSchemeBitmap: TBitmap;                      { 60 created/freed by XMapGenerator }
    FMatchCount: Integer;                        { 64 }
    FTotalCount: Integer;                        { 68 }
    FWidth: Integer;                             { 6C }
    FHeight: Integer;                            { 70 }
    FDonjons: TXSchemeDonjonList;                { 74 }
    FRoadPointsColor: TXCastleIntColor;          { 78 }
    FRoadConnectionsColor: TXCastleIntColor;     { 84 }
    FRoadDecalSetName: AnsiString;               { 90 }
    FRoadDecalSet: TXDecalSet;                   { 94 }
    FRoadNodes: TXDecalTrackNodeList;            { 98 }
    FCastleName: AnsiString;                     { 9C }
    FFieldA0: TAffineVector;                     { A0 }
    FPatternMask: TXCastleBoolMatrix;            { AC }
    FCastleTypeName: AnsiString;                 { B0 }
    FCastleType: TXCastleTypeItem;               { B4 }
    FCastleScheme: TXCastleScheme;               { B8 }
    constructor Create;                                              { 0x72AB24 }
    destructor Destroy; override;                                    { 0x72ACF8 }
    function Sub_0072AD84(I, J: Integer): Boolean;                   { pattern mask cell }
    procedure Sub_0072ADC4;                                          { resolve the loaded references }
    procedure Sub_0072B0B0(const FileName: AnsiString);              { load the castles file }
    procedure Sub_0072B110(Stream: TStream);                         { load the castles stream }
    procedure Sub_0072B70C;                                          { pick the castle type and scheme }
    procedure Sub_0072B780;                                          { clear the generated castle }
    procedure Sub_0072B7D8;                                          { read the scheme bitmap }
    procedure Sub_0072C0C0;                                          { empty }
    procedure Sub_0072C0C4;                                          { generate }
    function Sub_0072C0D8(L: TXCastleBlockSet): TXCastleBlock;       { random block by frequency }
    function Sub_0072C18C(L: TXVariationsCollection): TXVariationItem; { random variation by frequency }
    function Sub_0072C250(A, B: TXSchemeTower): Boolean;             { towers linked by a wall }
    function Sub_0072CB98(A, B: TXDecalTrackNode; Color: TXCastleIntColor): Boolean; { road points linked }
    procedure Sub_0072D130(C: Integer; out V: TAffineVector);        { wall direction by colour }
    procedure Sub_0072D1A8;                                          { size and clear the pattern mask }
    procedure Sub_0072D200;                                          { mark the towers reachable from 0 }
    function Sub_0072D2B8: Single;                                   { random [0, 1) }
    function Sub_0072D314(N: Integer): Integer;                      { random [0, N) }
    property FField04: TComponent read FProject write FProject;
    property FField30: Single read FSchemeScale write FSchemeScale;
    property FField34: Integer read FWallMaskRadius write FWallMaskRadius;
    property FField38: Integer read FGatesMaskRadius write FGatesMaskRadius;
    property FField58: TXSchemeTowerList read FTowers write FTowers;
    property FField5C: TXSchemeTower read FWallParams write FWallParams;
    property FField60: TBitmap read FSchemeBitmap write FSchemeBitmap;
    property FField6C: Integer read FWidth write FWidth;
    property FField70: Integer read FHeight write FHeight;
    property FField74: TXSchemeDonjonList read FDonjons write FDonjons;
    property FField94: TXDecalSet read FRoadDecalSet write FRoadDecalSet;
    property FField98: TXDecalTrackNodeList read FRoadNodes write FRoadNodes;
    property FField9C: AnsiString read FCastleName write FCastleName;
    property FFieldB0: AnsiString read FCastleTypeName write FCastleTypeName;
    property FFieldB4: TXCastleTypeItem read FCastleType write FCastleType;
    property FFieldB8: TXCastleScheme read FCastleScheme write FCastleScheme;
  end;

implementation

uses
  D7Compare, GraphType, OC3Random, OSWGeometry, OSWApplicationFileIO, XProject, XWallConstructor, XResource,
  XPattern, XMapGenerator;

var
  G00905154: Integer;   { unit init counter }

const
  CMaxBits: LongWord = $7F7FC99E;                { 3.4E38 }
  CMinBits: LongWord = $FF7FC99E;                { -3.4E38 }

{ the tower/donjon fields of XSchemeObject written here (retyped there by f5: objects / Singles as in the game) }

procedure SetTowerBlocks(T: TXSchemeTower; Block: TXMainWallBlockItem; V: TXBlockVariationItem);
begin
  T.FField20 := Block;
  T.FField24 := V;
end;

procedure SetDonjonPos(D: TXSchemeDonjon; X, Y: Single);
begin
  D.FField08 := X;
  D.FField0C := Y;
end;

function Pix(B: TBitmap; X, Y: Integer): Integer;
begin
  Result := B.Canvas.Pixels[X, Y];
end;

{ TXVariationItem }

constructor TXVariationItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FGreen := 0;
  FVariationName := '';
  FBlockVariation := nil;
  FFrequency := 0;
end;

destructor TXVariationItem.Destroy;
begin
  inherited Destroy;
end;

procedure TXVariationItem.Sub_00729328(Node: TOSWParserStruct);
begin
  if Node <> nil then
  begin
    FGreen := Node.Sub_00896A8C('Green', FGreen);
    FVariationName := Node.Sub_00896BAC('VariationName', FVariationName);
    FFrequency := Node.Sub_00896B1C('Frequency', FFrequency);
  end;
end;

{ TXVariationsCollection }

constructor TXVariationsCollection.Create;
begin
  inherited Create(TXVariationItem);
end;

destructor TXVariationsCollection.Destroy;
begin
  Clear;
  inherited Destroy;
end;

function TXVariationsCollection.Sub_00729450: TXVariationItem;
begin
  Result := TXVariationItem(Add);
end;

function TXVariationsCollection.Sub_0072945C(I: Integer): TXVariationItem;
begin
  if (I > -1) and (I < Count) then
    Result := TXVariationItem(Items[I])
  else
    Result := nil;
end;

procedure TXVariationsCollection.Sub_00729484(Node: TOSWParserStruct);
var
  I: Integer;
  Child: TOSWParserStruct;
begin
  if Node = nil then
    Exit;
  Clear;
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    Child := Node.Sub_00895D5C(I);
    Sub_00729450.Sub_00729328(Child);
  end;
end;

{ TXCastleBlock }

constructor TXCastleBlock.Create;
begin
  inherited Create;
  FCastleName := '';
  FBlockName := '';
  FMainWallBlock := nil;
  FFrequency := 0;
  FMinHeight := PSingle(@CMinBits)^;
  FMaxHeight := PSingle(@CMaxBits)^;
  FDeltaHeight := PSingle(@CMaxBits)^;
  FPlateauRadius := 0;
  FPlateauRadiusFactor := 0;
  FSmoothRadius := 0;
  FSmoothRadiusFactor := 0;
  FSmoothPasses := 0;
  FFinalSmoothMinRadius := 0;
  FFinalSmoothMaxRadius := 0;
  FFinalSmoothPasses := 0;
  FPatternMaskRadius := 0;
  FVariations := TXVariationsCollection.Create;
end;

destructor TXCastleBlock.Destroy;
begin
  FVariations.Free;
  inherited Destroy;
end;

procedure TXCastleBlock.Sub_0072959C(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FCastleName := Node.Sub_00896BAC('CastleName', FCastleName);
  FBlockName := Node.Sub_00896BAC('BlockName', FBlockName);
  FFrequency := Node.Sub_00896B1C('Frequency', FFrequency);
  FMinHeight := Node.Sub_00896B1C('MinHeight', FMinHeight);
  FMaxHeight := Node.Sub_00896B1C('MaxHeight', FMaxHeight);
  FDeltaHeight := Node.Sub_00896B1C('DeltaHeight', FDeltaHeight);
  FPlateauRadius := Node.Sub_00896B1C('PlateauRadius', FPlateauRadius);
  FPlateauRadiusFactor := Node.Sub_00896B1C('PlateauRadiusFactor', FPlateauRadiusFactor);
  FSmoothRadius := Node.Sub_00896B1C('SmoothRadius', FSmoothRadius);
  FSmoothRadiusFactor := Node.Sub_00896B1C('SmoothRadiusFactor', FSmoothRadiusFactor);
  FSmoothPasses := Node.Sub_00896A8C('SmoothPasses', FSmoothPasses);
  FFinalSmoothMinRadius := Node.Sub_00896B1C('FinalSmoothMinRadius', FFinalSmoothMinRadius);
  FFinalSmoothMaxRadius := Node.Sub_00896B1C('FinalSmoothMaxRadius', FFinalSmoothMaxRadius);
  FFinalSmoothPasses := Node.Sub_00896A8C('FinalSmoothPasses', FFinalSmoothPasses);
  FPatternMaskRadius := Node.Sub_00896A8C('PatternMaskRadius', FPatternMaskRadius);
  FVariations.Sub_00729484(Node.Sub_008959F8('Variations'));
end;

{ TXCastleBlockSet }

destructor TXCastleBlockSet.Destroy;
begin
  Clean;                       { VMT +4C: frees the items }
  inherited Destroy;
end;

function TXCastleBlockSet.Sub_007298E0(I: Integer): TXCastleBlock;
begin
  if (I > -1) and (I < FCount) then
    Result := TXCastleBlock(Sub_0089DF30(I))
  else
    Result := nil;
end;

function TXCastleBlockSet.Sub_00729904: TXCastleBlock;
begin
  Result := TXCastleBlock.Create;
  Sub_0089DD90(Result);
end;

procedure TXCastleBlockSet.Sub_00729924(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  I: Integer;
  B: TXCastleBlock;
begin
  if Node = nil then
    Exit;
  FRed := Node.Sub_00896A8C('Red', 0);
  FGreen := Node.Sub_00896A8C('Green', 0);
  FBlue := Node.Sub_00896A8C('Blue', 0);
  L := Node.Sub_008959F8('CastleBlocks');
  Clean;                       { VMT +4C: frees the items }
  if L = nil then
    Exit;
  for I := 0 to L.Sub_008959B0 - 1 do
  begin
    B := Sub_00729904;
    B.Sub_0072959C(L.Sub_00895D5C(I));
  end;
end;

{ TXCastleBlockSetList }

destructor TXCastleBlockSetList.Destroy;
begin
  Clean;                       { VMT +4C: frees the items }
  inherited Destroy;
end;

function TXCastleBlockSetList.Sub_00729A30(I: Integer): TXCastleBlockSet;
begin
  if (I > -1) and (I < FCount) then
    Result := TXCastleBlockSet(Sub_0089DF30(I))
  else
    Result := nil;
end;

function TXCastleBlockSetList.Sub_00729A54: TXCastleBlockSet;
begin
  Result := TXCastleBlockSet.Create;
  Sub_0089DD90(Result);
end;

function TXCastleBlockSetList.Sub_00729A74(const S: AnsiString): TXCastleBlock;
var
  I, J: Integer;
begin
  Result := nil;
  for I := 0 to FCount - 1 do
    for J := 0 to Sub_00729A30(I).FCount - 1 do
      if Sub_00729A30(I).Sub_007298E0(J).FMainWallBlock.Name = S then
      begin
        Result := Sub_00729A30(I).Sub_007298E0(J);
        Exit;
      end;
end;

procedure TXCastleBlockSetList.Sub_00729B2C(Node: TOSWParserStruct);
var
  I: Integer;
  S: TXCastleBlockSet;
begin
  if Node = nil then
    Exit;
  Clean;                       { VMT +4C: frees the items }
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    S := Sub_00729A54;
    S.Sub_00729924(Node.Sub_00895D5C(I));
  end;
end;

{ TXCastleColorMapItem }

constructor TXCastleColorMapItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FName := '';
  FCastleBlockSetList := TXCastleBlockSetList.Create;
end;

destructor TXCastleColorMapItem.Destroy;
begin
  FCastleBlockSetList.Free;
  inherited Destroy;
end;

procedure TXCastleColorMapItem.Sub_00729BF8(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FName := Node.Sub_00896BAC('Name', FName);
  FCastleBlockSetList.Sub_00729B2C(Node.Sub_008959F8('CastleBlockSetList'));
end;

{ TXCastleColorMapCollection }

constructor TXCastleColorMapCollection.Create;
begin
  inherited Create(TXCastleColorMapItem);
end;

destructor TXCastleColorMapCollection.Destroy;
begin
  inherited Destroy;
end;

function TXCastleColorMapCollection.Sub_00729CFC: TXCastleColorMapItem;
begin
  Result := TXCastleColorMapItem(Add);
end;

function TXCastleColorMapCollection.Sub_00729D08(I: Integer): TXCastleColorMapItem;
begin
  if (I > -1) and (I < Count) then
    Result := TXCastleColorMapItem(Items[I])
  else
    Result := nil;
end;

function TXCastleColorMapCollection.Sub_00729D30(const S: AnsiString): TXCastleColorMapItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_00729D08(I).FName = S then
    begin
      Result := Sub_00729D08(I);
      Break;
    end;
end;

procedure TXCastleColorMapCollection.Sub_00729D80(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not Sub_004C3618(FileName) then
    Exit;
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_00729DE0(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCastleColorMapCollection.Sub_00729DE0(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, Child: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Node := Parser.Sub_008990A4(0);
  if Node <> nil then
  begin
    Node := Node.Sub_008959F8('CastleColorMaps');
    if Node <> nil then
    begin
      Clear;
      for I := 0 to Node.Sub_008959B0 - 1 do
      begin
        Child := Node.Sub_00895D5C(I);
        Sub_00729CFC.Sub_00729BF8(Child);
      end;
    end;
  end;
  Parser.Free;
end;

{ TXDonjonColor }

constructor TXDonjonColor.Create;
begin
  inherited Create;
  FName := '';
  FRed := 0;
  FGreen := 0;
  FBlue := 0;
  FDonjonPatterns := TXPatternFreqs.Create;
end;

destructor TXDonjonColor.Destroy;
begin
  FDonjonPatterns.Free;
  inherited Destroy;
end;

procedure TXDonjonColor.Sub_00729F18(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FName := Node.Sub_00896BAC('Name', FName);
  FRed := Node.Sub_00896A8C('Red', FRed);
  FGreen := Node.Sub_00896A8C('Green', FGreen);
  FBlue := Node.Sub_00896A8C('Blue', FBlue);
  FDonjonPatterns.Sub_00577814(Node.Sub_008959F8('DonjonPatterns'));
end;

{ TXDonjonColorList }

destructor TXDonjonColorList.Destroy;
begin
  Clean;                       { VMT +4C: frees the items }
  inherited Destroy;
end;

function TXDonjonColorList.Sub_0072A044: TXDonjonColor;
begin
  Result := TXDonjonColor.Create;
  Sub_0089DD90(Result);
end;

function TXDonjonColorList.Sub_0072A064(I: Integer): TXDonjonColor;
begin
  if (I > -1) and (I < FCount) then
    Result := TXDonjonColor(Sub_0089DF30(I))
  else
    Result := nil;
end;

procedure TXDonjonColorList.Sub_0072A088(Node: TOSWParserStruct);
var
  I: Integer;
  D: TXDonjonColor;
begin
  if Node = nil then
    Exit;
  Clean;                       { VMT +4C: frees the items }
  for I := 0 to Node.Sub_008959B0 - 1 do
  begin
    D := Sub_0072A044;
    D.Sub_00729F18(Node.Sub_00895D5C(I));
  end;
end;

{ TXDonjonColorMapItem }

constructor TXDonjonColorMapItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FName := '';
  FDonjonColorList := TXDonjonColorList.Create;
end;

destructor TXDonjonColorMapItem.Destroy;
begin
  FDonjonColorList.Destroy;
  inherited Destroy;
end;

procedure TXDonjonColorMapItem.Sub_0072A154(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FName := Node.Sub_00896BAC('Name', FName);
  FDonjonColorList.Sub_0072A088(Node.Sub_008959F8('DonjonColorList'));
end;

{ TXDonjonColorMapCollection }

constructor TXDonjonColorMapCollection.Create;
begin
  inherited Create(TXDonjonColorMapItem);
end;

destructor TXDonjonColorMapCollection.Destroy;
begin
  inherited Destroy;
end;

function TXDonjonColorMapCollection.Sub_0072A254: TXDonjonColorMapItem;
begin
  Result := TXDonjonColorMapItem(Add);
end;

function TXDonjonColorMapCollection.Sub_0072A260(I: Integer): TXDonjonColorMapItem;
begin
  if (I > -1) and (I < Count) then
    Result := TXDonjonColorMapItem(Items[I])
  else
    Result := nil;
end;

function TXDonjonColorMapCollection.Sub_0072A288(const S: AnsiString): TXDonjonColorMapItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_0072A260(I).FName = S then
    begin
      Result := Sub_0072A260(I);
      Break;
    end;
end;

procedure TXDonjonColorMapCollection.Sub_0072A2D8(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not Sub_004C3618(FileName) then
    Exit;
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_0072A338(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXDonjonColorMapCollection.Sub_0072A338(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, Child: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Node := Parser.Sub_008990A4(0);
  if Node <> nil then
  begin
    Node := Node.Sub_008959F8('DonjonColorMaps');
    if Node <> nil then
    begin
      Clear;
      for I := 0 to Node.Sub_008959B0 - 1 do
      begin
        Child := Node.Sub_00895D5C(I);
        Sub_0072A254.Sub_0072A154(Child);
      end;
    end;
  end;
  Parser.Free;
end;

{ TXPatternListItem }

constructor TXPatternListItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FName := '';
  FPatternFreqs := TXPatternFreqs.Create;
end;

destructor TXPatternListItem.Destroy;
begin
  FPatternFreqs.Free;
  inherited Destroy;
end;

procedure TXPatternListItem.Sub_0072A468(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FName := Node.Sub_00896BAC('Name', FName);
  FPatternFreqs.Sub_00577814(Node.Sub_008959F8('PatternList'));
end;

{ TXPatternListCollection }

constructor TXPatternListCollection.Create;
begin
  inherited Create(TXPatternListItem);
end;

destructor TXPatternListCollection.Destroy;
begin
  inherited Destroy;
end;

function TXPatternListCollection.Sub_0072A564: TXPatternListItem;
begin
  Result := TXPatternListItem(Add);
end;

function TXPatternListCollection.Sub_0072A570(I: Integer): TXPatternListItem;
begin
  if (I > -1) and (I < Count) then
    Result := TXPatternListItem(Items[I])
  else
    Result := nil;
end;

function TXPatternListCollection.Sub_0072A598(const S: AnsiString): TXPatternListItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_0072A570(I).FName = S then
    begin
      Result := Sub_0072A570(I);
      Break;
    end;
end;

procedure TXPatternListCollection.Sub_0072A5E8(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not Sub_004C3618(FileName) then
    Exit;
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_0072A648(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXPatternListCollection.Sub_0072A648(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, Child: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Node := Parser.Sub_008990A4(0);
  if Node <> nil then
  begin
    Node := Node.Sub_008959F8('CastlePatternLists');
    if Node <> nil then
    begin
      Clear;
      for I := 0 to Node.Sub_008959B0 - 1 do
      begin
        Child := Node.Sub_00895D5C(I);
        Sub_0072A564.Sub_0072A468(Child);
      end;
    end;
  end;
  Parser.Free;
end;

{ TXCastleTypeItem }

constructor TXCastleTypeItem.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FName := '';
  FCastleColorMapName := '';
  FDonjonColorMapName := '';
  FPatternListName := '';
  FCastleSchemesName := '';
  FCastleColorMap := nil;
  FDonjonColorMap := nil;
  FPatternList := nil;
  FCastleSchemes := nil;
end;

destructor TXCastleTypeItem.Destroy;
begin
  inherited Destroy;
end;

procedure TXCastleTypeItem.Sub_0072A79C(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FName := Node.Sub_00896BAC('Name', FName);
  FCastleColorMapName := Node.Sub_00896BAC('CastleColorMap', FCastleColorMapName);
  FDonjonColorMapName := Node.Sub_00896BAC('DonjonColorMap', FDonjonColorMapName);
  FPatternListName := Node.Sub_00896BAC('PatternList', FPatternListName);
  FCastleSchemesName := Node.Sub_00896BAC('CastleSchemeList', FCastleSchemesName);
end;

{ TXCastleTypeCollection }

constructor TXCastleTypeCollection.Create;
begin
  inherited Create(TXCastleTypeItem);
end;

destructor TXCastleTypeCollection.Destroy;
begin
  inherited Destroy;
end;

function TXCastleTypeCollection.Sub_0072A954: TXCastleTypeItem;
begin
  Result := TXCastleTypeItem(Add);
end;

function TXCastleTypeCollection.Sub_0072A960(I: Integer): TXCastleTypeItem;
begin
  if (I > -1) and (I < Count) then
    Result := TXCastleTypeItem(Items[I])
  else
    Result := nil;
end;

function TXCastleTypeCollection.Sub_0072A988(const S: AnsiString): TXCastleTypeItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if Sub_0072A960(I).FName = S then
    begin
      Result := Sub_0072A960(I);
      Break;
    end;
end;

procedure TXCastleTypeCollection.Sub_0072AA14(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not Sub_004C3618(FileName) then
    Exit;
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_0072AA74(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCastleTypeCollection.Sub_0072AA74(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node, Child: TOSWParserStruct;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Node := Parser.Sub_008990A4(0);
  if Node <> nil then
  begin
    Node := Node.Sub_008959F8('CastleTypes');
    if Node <> nil then
    begin
      Clear;
      for I := 0 to Node.Sub_008959B0 - 1 do
      begin
        Child := Node.Sub_00895D5C(I);
        Sub_0072A954.Sub_0072A79C(Child);
      end;
    end;
  end;
  Parser.Free;
end;

{ TXCastleGenerator }

constructor TXCastleGenerator.Create;
begin
  inherited Create;
  FProject := nil;
  FVariationsFileName := '';
  FDonjonsFileName := '';
  FPatternsFileName := '';
  FSchemesFileName := '';
  FCastleTypesFileName := '';
  FWallSouth := 0;
  FWallNorth := 0;
  FWallWest := 0;
  FWallEast := 0;
  FWallPercent := 100;
  FSchemeScale := 0;
  FWallMaskRadius := 0;
  FGatesMaskRadius := 0;
  FFillColor := 0;
  FPatternColor := 0;
  FCastleColorMaps := TXCastleColorMapCollection.Create;
  FDonjonColorMaps := TXDonjonColorMapCollection.Create;
  FPatternLists := TXPatternListCollection.Create;
  FCastleSchemes := TXCastleSchemesCollection.Create;
  FCastleTypes := TXCastleTypeCollection.Create;
  FTowers := TXSchemeTowerList.Create;
  FWallParams := TXSchemeTower.Create;
  FMatchCount := 0;
  FTotalCount := 0;
  FWidth := 0;
  FHeight := 0;
  FDonjons := TXSchemeDonjonList.Create;
  FRoadPointsColor[0] := 0;
  FRoadPointsColor[1] := 0;
  FRoadPointsColor[2] := 0;
  FRoadConnectionsColor[0] := 0;
  FRoadConnectionsColor[1] := 0;
  FRoadConnectionsColor[2] := 0;
  FRoadDecalSetName := '';
  FRoadDecalSet := nil;
  FRoadNodes := TXDecalTrackNodeList.Create;
  FCastleName := '';
  FFieldA0 := Sub_004A2144(0, 0, 0);
  FPatternMask := nil;
  FCastleTypeName := '';
  FCastleType := nil;
  FCastleScheme := nil;
  FSchemeBitmap := nil;
end;

destructor TXCastleGenerator.Destroy;
begin
  FDonjonColorMaps.Free;
  FCastleColorMaps.Free;
  FPatternLists.Free;
  FCastleSchemes.Free;
  FCastleTypes.Free;
  FTowers.Free;
  FWallParams.Free;
  FDonjons.Free;
  FRoadNodes.Free;
  FPatternMask := nil;
  FSchemeBitmap.Free;
  inherited Destroy;
end;

function TXCastleGenerator.Sub_0072AD84(I, J: Integer): Boolean;
begin
  if (I <= High(FPatternMask)) and (J <= High(FPatternMask[I])) then
    Result := FPatternMask[I][J]
  else
    Result := False;
end;

procedure TXCastleGenerator.Sub_0072ADC4;
var
  I, J, K, L: Integer;
  Block: TXCastleBlock;
  Castle: TXCastleItem;
  V: TXVariationItem;
  PF: TXPatternFreq;
  T: TXCastleTypeItem;
begin
  for I := 0 to FCastleColorMaps.Count - 1 do
    for J := 0 to FCastleColorMaps.Sub_00729D08(I).FCastleBlockSetList.FCount - 1 do
      for K := 0 to FCastleColorMaps.Sub_00729D08(I).FCastleBlockSetList.Sub_00729A30(J).FCount - 1 do
      begin
        Block := FCastleColorMaps.Sub_00729D08(I).FCastleBlockSetList.Sub_00729A30(J).Sub_007298E0(K);
        Castle := TXProject(FProject).FWallConstructor.FCastleTypes.Sub_0074A2E4(Block.FCastleName);
        if Castle <> nil then
        begin
          Block.FMainWallBlock := Castle.MainWallBlocks.Sub_00749D14(Block.FBlockName);
          if Block.FMainWallBlock <> nil then
            for L := 0 to Block.FVariations.Count - 1 do
            begin
              V := Block.FVariations.Sub_0072945C(L);
              Block.FVariations.Sub_0072945C(L).FBlockVariation :=
                Block.FMainWallBlock.BlockVariations.Sub_007492EC(V.FVariationName);
            end;
        end;
      end;
  for I := 0 to FDonjonColorMaps.Count - 1 do
    for J := 0 to FDonjonColorMaps.Sub_0072A260(I).FDonjonColorList.FCount - 1 do
      for K := 0 to FDonjonColorMaps.Sub_0072A260(I).FDonjonColorList.Sub_0072A064(J).FDonjonPatterns.FCount - 1 do
      begin
        PF := FDonjonColorMaps.Sub_0072A260(I).FDonjonColorList.Sub_0072A064(J).FDonjonPatterns.Sub_005777D0(K);
        PF.FField08 := TXProject(FProject).FResource.FPatternCollection.Sub_0075D11C(PF.FPattern);
      end;
  for I := 0 to FPatternLists.Count - 1 do
    for J := 0 to FPatternLists.Sub_0072A570(I).FPatternFreqs.FCount - 1 do
    begin
      PF := FPatternLists.Sub_0072A570(I).FPatternFreqs.Sub_005777D0(J);
      PF.FField08 := TXProject(FProject).FResource.FPatternCollection.Sub_0075D11C(PF.FPattern);
    end;
  for I := 0 to FCastleTypes.Count - 1 do
  begin
    T := FCastleTypes.Sub_0072A960(I);
    T.FCastleColorMap := FCastleColorMaps.Sub_00729D30(T.FCastleColorMapName);
    T.FDonjonColorMap := FDonjonColorMaps.Sub_0072A288(T.FDonjonColorMapName);
    T.FPatternList := FPatternLists.Sub_0072A598(T.FPatternListName);
    T.FCastleSchemes := FCastleSchemes.Sub_005E03FC(T.FCastleSchemesName);
  end;
  FRoadDecalSet := TXProject(FProject).FDecalSetManager.FDecalSetList.Sub_00806D40(FRoadDecalSetName);
end;

procedure TXCastleGenerator.Sub_0072B0B0(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not Sub_004C3618(FileName) then
    Exit;
  Stream := Sub_004C32FC(FileName, $20, False);
  try
    Sub_0072B110(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCastleGenerator.Sub_0072B110(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  R, G: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Node := Parser.Sub_008990A4(0);
  if Node <> nil then
  begin
    FVariationsFileName := Node.Sub_00896BAC('VariationsFileName', FVariationsFileName);
    FDonjonsFileName := Node.Sub_00896BAC('DonjonsFileName', FDonjonsFileName);
    FPatternsFileName := Node.Sub_00896BAC('PatternsFileName', FPatternsFileName);
    FSchemesFileName := Node.Sub_00896BAC('SchemesFileName', FSchemesFileName);
    FCastleTypesFileName := Node.Sub_00896BAC('CastleTypesFileName', FCastleTypesFileName);
    FWallSouth := Node.Sub_00896A8C('WallSouth', FWallSouth);
    FWallNorth := Node.Sub_00896A8C('WallNorth', FWallNorth);
    FWallWest := Node.Sub_00896A8C('WallWest', FWallWest);
    FWallEast := Node.Sub_00896A8C('WallEast', FWallEast);
    FWallPercent := Node.Sub_00896B1C('WallPercent', FWallPercent);
    FSchemeScale := Node.Sub_00896B1C('SchemeScale', FSchemeScale);
    FWallMaskRadius := Node.Sub_00896A8C('WallMaskRadius', FWallMaskRadius);
    FGatesMaskRadius := Node.Sub_00896A8C('GatesMaskRadius', FGatesMaskRadius);
    R := Node.Sub_00896A8C('FillColor.Red', 0);
    G := Node.Sub_00896A8C('FillColor.Green', 0);
    FFillColor := (G shl 8) + R + (Node.Sub_00896A8C('FillColor.Blue', 0) shl 16);
    R := Node.Sub_00896A8C('PatternColor.Red', 0);
    G := Node.Sub_00896A8C('PatternColor.Green', 0);
    FPatternColor := (G shl 8) + R + (Node.Sub_00896A8C('PatternColor.Blue', 0) shl 16);
    Node.Sub_008959F8('Patterns');   { result unused in the game }
    FRoadPointsColor[0] := Node.Sub_00896A8C('RoadPointsColor.Red', FRoadPointsColor[0]);
    FRoadPointsColor[1] := Node.Sub_00896A8C('RoadPointsColor.Green', FRoadPointsColor[1]);
    FRoadPointsColor[2] := Node.Sub_00896A8C('RoadPointsColor.Blue', FRoadPointsColor[2]);
    FRoadConnectionsColor[0] := Node.Sub_00896A8C('RoadConnectionsColor.Red', FRoadConnectionsColor[0]);
    FRoadConnectionsColor[1] := Node.Sub_00896A8C('RoadConnectionsColor.Green', FRoadConnectionsColor[1]);
    FRoadConnectionsColor[2] := Node.Sub_00896A8C('RoadConnectionsColor.Blue', FRoadConnectionsColor[2]);
    FRoadDecalSetName := Node.Sub_00896BAC('RoadDecalSetName', FRoadDecalSetName);
    FCastleColorMaps.Sub_00729D80(FVariationsFileName);
    FDonjonColorMaps.Sub_0072A2D8(FDonjonsFileName);
    FPatternLists.Sub_0072A5E8(FPatternsFileName);
    FCastleSchemes.Sub_005E044C(FSchemesFileName);
    FCastleTypes.Sub_0072AA14(FCastleTypesFileName);
  end;
  Parser.Free;
  Sub_0072ADC4;
end;

procedure TXCastleGenerator.Sub_0072B70C;
var
  I: Integer;
begin
  FCastleType := nil;
  FCastleScheme := nil;
  FCastleType := FCastleTypes.Sub_0072A988(FCastleTypeName);
  if (FCastleType <> nil) and (FCastleType.FCastleSchemes <> nil) and
    (FCastleType.FCastleSchemes.FCastleSchemeList.FCount > 0) then
  begin
    I := Sub_0072D314(FCastleType.FCastleSchemes.FCastleSchemeList.FCount);
    FCastleScheme := FCastleType.FCastleSchemes.FCastleSchemeList.Sub_005E01E0(I);
  end;
end;

procedure TXCastleGenerator.Sub_0072B780;
begin
  FTowers.Clean;               { VMT +4C, all three: frees the items }
  FDonjons.Clean;
  FRoadNodes.Clean;
  SetLength(FPatternMask, 0, 0);
  FCastleTypeName := '';
  FCastleType := nil;
  FCastleScheme := nil;
end;

procedure TXCastleGenerator.Sub_0072B7D8;
var
  X, Y, X2, Y2, I, J, Lim, C, R, G, B: Integer;
  CM: TXCastleColorMapItem;
  DL: TXDonjonColorList;
  Block: TXCastleBlock;
  V: TXVariationItem;
  T: TXSchemeTower;
  D: TXSchemeDonjon;
  N, N2: TXDecalTrackNode;
  P: TAffineVector;
  Tmp: Extended;

  procedure ScanRight;
  begin
    Lim := FSchemeBitmap.Width - 1;
    X2 := X;
    while (X2 <= Lim) and (Pix(FSchemeBitmap, X2, Y) = C) do
      Inc(X2);
  end;

  procedure ScanDown;
  begin
    Lim := FSchemeBitmap.Height - 1;
    Y2 := Y;
    while (Y2 <= Lim) and (Pix(FSchemeBitmap, X, Y2) = C) do
      Inc(Y2);
  end;

  procedure Fill;
  begin
    FSchemeBitmap.Canvas.Brush.Color := FFillColor;
    FSchemeBitmap.Canvas.FloodFill(X, Y, C, fsSurface);
  end;

begin
  if FCastleScheme = nil then
    Exit;
  FWidth := FSchemeBitmap.Width;
  FHeight := FSchemeBitmap.Height;
  Sub_0072D1A8;
  for X := 0 to FSchemeBitmap.Width - 1 do
    for Y := 0 to FSchemeBitmap.Height - 1 do
    begin
      C := Pix(FSchemeBitmap, X, Y);
      B := C div $10000;
      G := (C mod $10000) div $100;
      R := C mod $100;
      if C = FPatternColor then
        FPatternMask[X][Y] := True;
      CM := FCastleType.FCastleColorMap;
      for I := 0 to CM.FCastleBlockSetList.FCount - 1 do
        if (CM.FCastleBlockSetList.Sub_00729A30(I).FRed = R) and
          (CM.FCastleBlockSetList.Sub_00729A30(I).FGreen = G) and
          (CM.FCastleBlockSetList.Sub_00729A30(I).FBlue = B) and
          (CM.FCastleBlockSetList.Sub_00729A30(I).FCount > 0) then
        begin
          { the game stores the first block name into the colour map name }
          CM.FName := CM.FCastleBlockSetList.Sub_00729A30(I).Sub_007298E0(0).FBlockName;
          if TXProject(FProject).FWallConstructor.FCastleTypes.Sub_0074A444(CM.FName).BlockType <> btWall then
          begin
            FCastleName := CM.FCastleBlockSetList.Sub_00729A30(I).Sub_007298E0(0).FCastleName;
            Block := Sub_0072C0D8(CM.FCastleBlockSetList.Sub_00729A30(I));
            V := Sub_0072C18C(Block.FVariations);
            T := FTowers.Sub_005DFBD8;
            T.FRed := R;
            T.FGreen := G;
            T.FBlue := B;
            ScanRight;
            ScanDown;
            T.FBMPPosX := (X + X2) / 2 - (FSchemeBitmap.Width + 1) / 2;
            T.FBMPPosY := (Y + Y2) / 2 - (FSchemeBitmap.Height + 1) / 2;
            T.FBMPIndexX := (X + X2) div 2;
            T.FBMPIndexY := (Y + Y2) div 2;
            SetTowerBlocks(T, Block.FMainWallBlock, V.FBlockVariation);
            Fill;
          end;
        end;
      DL := FCastleType.FDonjonColorMap.FDonjonColorList;
      for I := 0 to DL.FCount - 1 do
        if (DL.Sub_0072A064(I).FRed = R) and (DL.Sub_0072A064(I).FGreen = G) and
          (DL.Sub_0072A064(I).FBlue = B) then
        begin
          D := FDonjons.Sub_005DFCBC;
          ScanRight;
          ScanDown;
          SetDonjonPos(D, (X + X2) / 2 - (FSchemeBitmap.Width + 1) / 2,
            (Y + Y2) / 2 - (FSchemeBitmap.Height + 1) / 2);
          D.FField10 := (X + X2) div 2;
          D.FField14 := (Y + Y2) div 2;
          D.FField04 := DL.Sub_0072A064(I).FDonjonPatterns;
          Fill;
        end;
      if (R = FRoadPointsColor[0]) and (G = FRoadPointsColor[1]) and (B = FRoadPointsColor[2]) then
      begin
        ScanRight;
        ScanDown;
        N := FRoadNodes.Sub_007E6120;
        N.Sub_007E4758(Sub_004A2144((X + X2) / 2, 0, (Y + Y2) / 2));
        Fill;
      end;
    end;
  for I := 0 to FTowers.FCount - 1 do
    for J := I + 1 to FTowers.FCount - 1 do
    begin
      T := FTowers.Sub_005DFBF8(I);
      if Sub_0072C250(T, FTowers.Sub_005DFBF8(J)) then
      begin
        T.FList.Sub_0089DD90(FTowers.Sub_005DFBF8(J));
        FTowers.Sub_005DFBF8(J).FList.Sub_0089DD90(T);
      end;
    end;
  for I := 0 to FRoadNodes.FCount - 1 do
    for J := I + 1 to FRoadNodes.FCount - 1 do
      if Sub_0072CB98(FRoadNodes.Sub_007E60FC(I), FRoadNodes.Sub_007E60FC(J), FRoadConnectionsColor) then
      begin
        N := FRoadNodes.Sub_007E60FC(I);
        N2 := FRoadNodes.Sub_007E60FC(J);
        N.FNeighbours.Add(N2);
        N.FLinkNames.Add(N2.FName);
        N2.FNeighbours.Add(N);
        N2.FLinkNames.Add(N.FName);
      end;
  for I := 0 to FRoadNodes.FCount - 1 do
  begin
    Tmp := (FSchemeBitmap.Width + 1) / 2;
    P[0] := FRoadNodes.Sub_007E60FC(I).FPosition[0] - Tmp;
    P[1] := 0;
    Tmp := (FSchemeBitmap.Height + 1) / 2;
    P[2] := FRoadNodes.Sub_007E60FC(I).FPosition[2] - Tmp;
    FRoadNodes.Sub_007E60FC(I).Sub_007E4758(P);
    P := Sub_004A368C(FRoadNodes.Sub_007E60FC(I).FPosition, FSchemeScale);
    FRoadNodes.Sub_007E60FC(I).Sub_007E4758(P);
  end;
end;

procedure TXCastleGenerator.Sub_0072C0C0;
begin
end;

procedure TXCastleGenerator.Sub_0072C0C4;
begin
  Sub_0072B7D8;
  Sub_0072C0C0;
end;

function TXCastleGenerator.Sub_0072C0D8(L: TXCastleBlockSet): TXCastleBlock;
var
  I, N: Integer;
  Sum, R: Single;
begin
  Sum := 0;
  for I := 0 to L.FCount - 1 do
    Sum := L.Sub_007298E0(I).FFrequency + Sum;
  if Sum = 0 then
    Result := L.Sub_007298E0(Sub_0072D314(L.FCount))
  else
  begin
    R := Sub_0072D2B8 * Sum;
    Sum := 0;
    N := L.FCount;
    I := 0;
    while I < N do
    begin
      Sum := L.Sub_007298E0(I).FFrequency + Sum;
      if Sum >= R then
        Break;
      Inc(I);
    end;
    Result := L.Sub_007298E0(I);
  end;
end;

function TXCastleGenerator.Sub_0072C18C(L: TXVariationsCollection): TXVariationItem;
var
  I, N: Integer;
  Sum, R: Single;
begin
  Sum := 0;
  for I := 0 to L.Count - 1 do
    Sum := L.Sub_0072945C(I).FFrequency + Sum;
  if Sum = 0 then
    Result := L.Sub_0072945C(Sub_0072D314(L.Count))
  else
  begin
    R := Sub_0072D2B8 * Sum;
    Sum := 0;
    N := L.Count;
    I := 0;
    while I < N do
    begin
      Sum := L.Sub_0072945C(I).FFrequency + Sum;
      if Sum >= R then
        Break;
      Inc(I);
    end;
    Result := L.Sub_0072945C(I);
  end;
end;

function TXCastleGenerator.Sub_0072C250(A, B: TXSchemeTower): Boolean;
var
  X1, X2, Y1, Y2, XX, YY, Last, TC, Index, D1, D2, DY: Integer;
  Found, Flag: Boolean;
  Block: TXCastleBlock;
  V: TXVariationItem;
  K30, K2C: Single;
  Dir: TAffineVector;

  { first pass: True when the pixel colour matches a block set (by its red channel) }
  function Probe(PX, PY: Integer): Boolean;
  var
    C, R, Cnt: Integer;
  begin
    Result := False;
    C := Pix(FSchemeBitmap, PX, PY);
    if Last <> C then
    begin
      R := C mod $100;
      Found := False;
      Cnt := FCastleType.FCastleColorMap.FCastleBlockSetList.FCount;
      Index := 0;
      while Index < Cnt do
      begin
        if FCastleType.FCastleColorMap.FCastleBlockSetList.Sub_00729A30(Index).FRed = R then
        begin
          Found := True;
          Break;
        end;
        Inc(Index);
      end;
      Last := C;
      Result := Found;
    end;
  end;

  procedure PickBlock;
  begin
    Block := Sub_0072C0D8(FCastleType.FCastleColorMap.FCastleBlockSetList.Sub_00729A30(Index));
    V := Sub_0072C18C(Block.FVariations);
  end;

  { second pass: True when the wall is interrupted (counts reset) }
  function Count(PX, PY: Integer): Boolean;
  begin
    Result := False;
    if Pix(FSchemeBitmap, PX, PY) = FFillColor then
    begin
      if FMatchCount > 0 then
        Flag := True;
    end
    else if Flag then
    begin
      FMatchCount := 0;
      FTotalCount := 1;
      Result := True;
    end
    else
    begin
      if TC = Pix(FSchemeBitmap, PX, PY) then
        Inc(FMatchCount);
      Inc(FTotalCount);
    end;
  end;

begin
  Result := False;   // PORT: the game returns an uninitialised byte when the bitmap is empty
  if (FSchemeBitmap.Width <= 0) or (FSchemeBitmap.Height <= 0) then
    Exit;
  X1 := A.FBMPIndexX;
  X2 := B.FBMPIndexX;
  Y1 := A.FBMPIndexY;
  Y2 := B.FBMPIndexY;
  FMatchCount := 0;
  FTotalCount := 0;
  Flag := False;
  Block := nil;
  V := nil;
  Found := False;
  TC := 0;
  if X1 = X2 then
  begin
    XX := X1;
    if Y1 > Y2 then
    begin
      Y1 := Y1 + Y2; Y2 := Y1 - Y2; Y1 := Y1 - Y2;
    end;
    Found := False;
    Last := -1;
    for YY := Y1 to Y2 do
      if Probe(XX, YY) then
        Break;
    if Found then
    begin
      PickBlock;
      TC := Last;
      FMatchCount := 0;
      FTotalCount := 0;
      for YY := Y1 to Y2 do
        if Count(XX, YY) then
          Break;
    end;
  end
  else if Y1 = Y2 then
  begin
    YY := Y1;
    if X1 > X2 then
    begin
      X1 := X1 + X2; X2 := X1 - X2; X1 := X1 - X2;
    end;
    Last := -1;
    Found := False;
    for XX := X1 to X2 do
      if Probe(XX, YY) then
        Break;
    if Found then
    begin
      PickBlock;
      TC := Last;
      FMatchCount := 0;
      for XX := X1 to X2 do
        if Count(XX, YY) then
          Break;
    end;
  end
  else
  begin
    D1 := Abs(X2 - X1);
    DY := Y2 - Y1;
    D2 := Abs(DY);
    if D1 > D2 then
    begin
      K30 := 1 / (Y1 - (DY * X1) / (X2 - X1));
      K2C := (-K30 * DY) / (X2 - X1);
      if X1 > X2 then
      begin
        X1 := X1 + X2; X2 := X1 - X2; X1 := X1 - X2;
      end;
      Last := -1;
      Found := False;
      for XX := X1 to X2 do
      begin
        YY := Sub_004A6AA0((1 - XX * K2C) / K30);
        if Probe(XX, YY) then
          Break;
      end;
      if Found then
      begin
        PickBlock;
        TC := Last;
        FMatchCount := 0;
        for XX := X1 to X2 do
        begin
          YY := Sub_004A6AA0((1 - XX * K2C) / K30);
          if Count(XX, YY) then
            Break;
        end;
      end;
    end
    else if Abs(X2 - X1) <= Abs(Y2 - Y1) then
    begin
      K30 := 1 / (Y1 - (DY * X1) / (X2 - X1));
      K2C := (-K30 * DY) / (X2 - X1);
      if Y1 > Y2 then
      begin
        Y1 := Y1 + Y2; Y2 := Y1 - Y2; Y1 := Y1 - Y2;
      end;
      Last := -1;
      Found := False;
      for YY := Y1 to Y2 do
      begin
        XX := Sub_004A6AA0((1 - YY * K30) / K2C);
        if Probe(XX, YY) then
          Break;
      end;
      if Found then
      begin
        PickBlock;
        TC := Last;
        FMatchCount := 0;
        for YY := Y1 to Y2 do
        begin
          XX := Sub_004A6AA0((1 - YY * K30) / K2C);
          if Count(XX, YY) then
            Break;
        end;
      end;
    end;
  end;
  if Found and NotTrue(FWallPercent / 100 >= FMatchCount / FTotalCount) then  { 72CAF5 }
  begin
    Result := True;
    FWallParams.FBlue := TC div $10000;
    FWallParams.FGreen := (TC mod $10000) div $100;
    FWallParams.FRed := TC mod $100;
    SetTowerBlocks(FWallParams, Block.FMainWallBlock, V.FBlockVariation);
    Sub_0072D130(FWallParams.FBlue, Dir);
    FWallParams.FDirection := Dir;
  end
  else
    Result := False;
end;

function TXCastleGenerator.Sub_0072CB98(A, B: TXDecalTrackNode; Color: TXCastleIntColor): Boolean;
var
  X1, X2, Y1, Y2, XX, YY: Integer;
  Flag: Boolean;
  K20, K1C: Single;

  { True when the road is interrupted (counts reset) }
  function Count(PX, PY: Integer): Boolean;
  var
    CB, CG, CR: Integer;
  begin
    Result := False;
    CB := Pix(FSchemeBitmap, PX, PY) div $10000;
    CG := (Pix(FSchemeBitmap, PX, PY) mod $10000) div $100;
    CR := Pix(FSchemeBitmap, PX, PY) mod $100;
    if Pix(FSchemeBitmap, PX, PY) = FFillColor then
    begin
      if FMatchCount > 0 then
        Flag := True;
    end
    else if Flag then
    begin
      FMatchCount := 0;
      FTotalCount := 1;
      Result := True;
    end
    else
    begin
      if (CR = Color[0]) and (CG = Color[1]) and (CB = Color[2]) then
        Inc(FMatchCount);
      Inc(FTotalCount);
    end;
  end;

begin
  Result := False;   // PORT: the game returns an uninitialised byte when the bitmap is empty
  if (FSchemeBitmap.Width <= 0) or (FSchemeBitmap.Height <= 0) then
    Exit;
  X1 := Sub_004A6A5C(A.FPosition[0]);
  X2 := Sub_004A6A5C(B.FPosition[0]);
  Y1 := Sub_004A6A5C(A.FPosition[2]);
  Y2 := Sub_004A6A5C(B.FPosition[2]);
  FMatchCount := 0;
  FTotalCount := 0;
  Flag := False;
  if X1 = X2 then
  begin
    if Y2 < Y1 then
    begin
      Y1 := Y1 + Y2; Y2 := Y1 - Y2; Y1 := Y1 - Y2;
    end;
    FMatchCount := 0;
    FTotalCount := 0;
    for YY := Y1 to Y2 do
      if Count(X1, YY) then
        Break;
  end
  else if Y2 = Y1 then
  begin
    if X1 > X2 then
    begin
      X1 := X1 + X2; X2 := X1 - X2; X1 := X1 - X2;
    end;
    FMatchCount := 0;
    for XX := X1 to X2 do
      if Count(XX, Y1) then
        Break;
  end
  else if Y2 - Y1 < X2 - X1 then
  begin
    K20 := 1 / (Y1 - ((Y2 - Y1) * X1) / (X2 - X1));
    K1C := (-K20 * (Y2 - Y1)) / (X2 - X1);
    if X1 > X2 then
    begin
      X1 := X1 + X2; X2 := X1 - X2; X1 := X1 - X2;
    end;
    FMatchCount := 0;
    for XX := X1 to X2 do
    begin
      YY := Sub_004A6AA0((1 - XX * K1C) / K20);
      if Count(XX, YY) then
        Break;
    end;
  end
  else if Y2 - Y1 >= X2 - X1 then
  begin
    K20 := 1 / (Y1 - ((Y2 - Y1) * X1) / (X2 - X1));
    K1C := (-K20 * (Y2 - Y1)) / (X2 - X1);
    if Y2 < Y1 then
    begin
      Y1 := Y1 + Y2; Y2 := Y1 - Y2; Y1 := Y1 - Y2;
    end;
    FMatchCount := 0;
    for YY := Y1 to Y2 do
    begin
      XX := Sub_004A6AA0((1 - YY * K20) / K1C);
      if Count(XX, YY) then
        Break;
    end;
  end;
  Result := NotTrue(FWallPercent / 100 >= FMatchCount / FTotalCount);  { 72D110 }
end;

procedure TXCastleGenerator.Sub_0072D130(C: Integer; out V: TAffineVector);
begin
  if C = FWallSouth then
    V := ZVector
  else if C = FWallNorth then
    V := Sub_004A3564(ZVector)
  else if C = FWallEast then
    V := XVector
  else if C = FWallWest then
    V := Sub_004A3564(XVector)
  else
    V := XVector;
end;

procedure TXCastleGenerator.Sub_0072D1A8;
var
  I, J: Integer;
begin
  SetLength(FPatternMask, FWidth, FHeight);
  for I := 0 to FWidth - 1 do
    for J := 0 to FHeight - 1 do
      FPatternMask[I][J] := False;
end;

procedure TXCastleGenerator.Sub_0072D200;
var
  I, J, Cur, Cnt: Integer;
  Changed: Boolean;
  L: TPersistentObjectList;
begin
  if FTowers.FCount = 0 then
    Exit;
  for I := 0 to FTowers.FCount - 1 do
    FTowers.Sub_005DFBF8(I).FField34 := False;
  Changed := True;
  Cur := 0;
  FTowers.Sub_005DFBF8(Cur).FField34 := True;
  while Changed do
  begin
    Changed := False;
    L := FTowers.Sub_005DFBF8(Cur).FList;
    Cnt := L.FCount;
    J := 0;
    while J < Cnt do
    begin
      if not TXSchemeTower(L.Sub_0089DF30(J)).FField34 then
      begin
        Changed := True;
        TXSchemeTower(L.Sub_0089DF30(J)).FField34 := True;
        Cur := FTowers.Sub_0089DF38(L.Sub_0089DF30(J));
        Break;
      end;
      Inc(J);
    end;
  end;
end;

function TXCastleGenerator.Sub_0072D2B8: Single;
var
  MG: TXMapGenerator;
begin
  if FProject <> nil then
  begin
    MG := TXMapGenerator(TXProject(FProject).FMapGen);
    MG.FSeed := (MG.FSeed * $FC0D + $3C6EF35F) mod $100000000;
    Result := MG.FSeed / 4294967296.0;
  end
  else
    Result := Random;
end;

function TXCastleGenerator.Sub_0072D314(N: Integer): Integer;
begin
  Result := Sub_004A698C(Sub_0072D2B8 * N);
end;

initialization
  Dec(G00905154);   { 0x72D36C }
finalization
  Inc(G00905154);   { 0x72D33C }
end.

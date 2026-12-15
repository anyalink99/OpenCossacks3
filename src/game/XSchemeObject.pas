unit XSchemeObject;

interface

uses OSWGeometry, OSWPersistentClasses, XCastleCollection, XPatternFreqs;

type
  TXSchemeObject = class(TObject) // @size $20
  public
    FRed: Integer; // @offset $04
    FGreen: Integer; // @offset $08
    FBlue: Integer; // @offset $0C
    X: Single; // @offset $10
    Z: Single; // @offset $14
    PixelX: Integer; // @offset $18
    PixelY: Integer; // @offset $1C
    constructor Create; virtual; // @addr $5DFAB4 @slot $00
  published
    property Red: Integer read FRed write FRed;
    property Green: Integer read FGreen write FGreen;
    property Blue: Integer read FBlue write FBlue;
    property BMPPosX: Single read X write X;
    property BMPPosY: Single read Z write Z;
    property BMPIndexX: Integer read PixelX write PixelX;
    property BMPIndexY: Integer read PixelY write PixelY;
  end;

  TXSchemeTower = class(TXSchemeObject) // @size $3C
  public
    Block: TXMainWallBlockItem; // @offset $20
    Variation: TXBlockVariationItem; // @offset $24
    Direction: TAffineVector; // @offset $28
    Visited: Boolean; // @offset $34
    Neighbours: TPersistentObjectList; // @offset $38
    constructor Create; override; // @addr $5DFB0C @slot $00
    destructor Destroy; override; // @addr $5DFB74
  published
    property CastleBlock: TXMainWallBlockItem read Block write Block;
    property VariationItem: TXBlockVariationItem read Variation write Variation;
    property Marked: Boolean read Visited write Visited;
    property ConnectedTowers: TPersistentObjectList read Neighbours write Neighbours;
  end;

  TXSchemeTowerList = class(TPersistentObjectList) // @size $1C
  public
    function GetSchemeTower(Index: Integer): TXSchemeTower; // @addr $5DFBF8
    function AddSchemeTower: TXSchemeTower; // @addr $5DFBD8
    destructor Destroy; override; // @addr $5DFBAC
  end;

  TXSchemeDonjon = class(TObject) // @size $18
  public
    Patterns: TXPatternFreqs; // @offset $04
    X: Single; // @offset $08
    Z: Single; // @offset $0C
    PixelX: Integer; // @offset $10
    PixelY: Integer; // @offset $14
    destructor Destroy; reintroduce; // @unbound
    constructor Create; // @addr $5DFC1C
  published
    property PatternFreqs: TXPatternFreqs read Patterns write Patterns;
    property BMPPosX: Single read X write X;
    property BMPPosY: Single read Z write Z;
    property BMPIndexX: Integer read PixelX write PixelX;
    property BMPIndexY: Integer read PixelY write PixelY;
  end;

  TXSchemeDonjonList = class(TPersistentObjectList) // @size $1C
  public
    function GetSchemeDonjon(Index: Integer): TXSchemeDonjon; // @addr $5DFC98
    function AddSchemeDonjon: TXSchemeDonjon; // @addr $5DFCBC
    destructor Destroy; override; // @addr $5DFC6C
  end;

implementation

{ @routine $5DFAB4 TXSchemeObject_Create }
constructor TXSchemeObject.Create;
begin
  inherited Create;
  Red := 0;
  Green := 0;
  Blue := 0;
  X := 0;
  Z := 0;
  PixelX := 0;
  PixelY := 0;
end;
{ @end $5DFAB4 }

{ @routine $5DFB0C TXSchemeTower_Create }
constructor TXSchemeTower.Create;
begin
  inherited Create;
  Block := nil;
  Variation := nil;
  Direction := XVector;
  Visited := False;
  Neighbours := TPersistentObjectList.Create;
end;
{ @end $5DFB0C }

{ @routine $5DFB74 TXSchemeTower_Destroy }
destructor TXSchemeTower.Destroy;
begin
  Neighbours.Clear;
  Neighbours.Destroy;
  inherited Destroy;
end;
{ @end $5DFB74 }

{ @routine $5DFBAC TXSchemeTowerList_Destroy }
destructor TXSchemeTowerList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $5DFBAC }

{ @routine $5DFBD8 TXSchemeTowerList_AddSchemeTower }
function TXSchemeTowerList.AddSchemeTower: TXSchemeTower;
begin
  Result := TXSchemeTower.Create;
  Add(Result);
end;
{ @end $5DFBD8 }

{ @routine $5DFBF8 TXSchemeTowerList_GetSchemeTower }
function TXSchemeTowerList.GetSchemeTower(Index: Integer): TXSchemeTower;
begin
  if (Index > -1) and (Index < Count) then Result := TXSchemeTower(Get(Index))
  else Result := nil;
end;
{ @end $5DFBF8 }

{ @routine $5DFC1C TXSchemeDonjon_Create }
constructor TXSchemeDonjon.Create;
begin
  inherited Create;
  X := 0;
  Z := 0;
  PixelX := 0;
  PixelY := 0;
  Patterns := nil;
end;
{ @end $5DFC1C }

destructor TXSchemeDonjon.Destroy;
begin
  inherited Destroy;
end;

{ @routine $5DFC6C TXSchemeDonjonList_Destroy }
destructor TXSchemeDonjonList.Destroy;
begin
  Clean;
  inherited Destroy;
end;
{ @end $5DFC6C }

{ @routine $5DFC98 TXSchemeDonjonList_GetSchemeDonjon }
function TXSchemeDonjonList.GetSchemeDonjon(Index: Integer): TXSchemeDonjon;
begin
  if (Index > -1) and (Index < Count) then Result := TXSchemeDonjon(Get(Index))
  else Result := nil;
end;
{ @end $5DFC98 }

{ @routine $5DFCBC TXSchemeDonjonList_AddSchemeDonjon }
function TXSchemeDonjonList.AddSchemeDonjon: TXSchemeDonjon;
begin
  Result := TXSchemeDonjon.Create;
  Add(Result);
end;
{ @end $5DFCBC }

// @unit-initialization $5DFD0C
// @unit-finalization $5DFCDC
initialization
end.

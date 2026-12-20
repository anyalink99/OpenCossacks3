unit XSchemeObject;
{$I oc3.inc}

{ Castle scheme objects (native unit XSchemeObject, code 0x5DFAB4..0x5DFD13): TXSchemeObject (VMT 0x5DF81C,
  InstanceSize $20, virtual Create), TXSchemeTower (VMT 0x5DF87C, $3C), TXSchemeDonjon (VMT 0x5DF9C0, $18) and the
  two persistent object lists (no own fields). Field names of TXSchemeObject from port/decl; the other fields are
  only initialised in this unit (descriptive names, types by their initial values). Bodies from the disassembly. }

interface

uses
  OSWVectorTypes, OSWGeometry, OSWPersistentClasses, XPatternFreqs, XCastleCollection;

type
  TXSchemeObject = class(TObject)
  public
    FRed: Integer;                               { 04 }
    FGreen: Integer;                             { 08 }
    FBlue: Integer;                              { 0C }
    FBMPPosX: Single;                            { 10 }
    FBMPPosY: Single;                            { 14 }
    FBMPIndexX: Integer;                         { 18 }
    FBMPIndexY: Integer;                         { 1C }
    constructor Create; virtual;                 { slot 0, 0x5DFAB4 }
  end;

  TXSchemeTower = class(TXSchemeObject)
  public
    FField20: TXMainWallBlockItem;               { 20 f5: typed from XMapGenerator 0x726488 }
    FField24: TXBlockVariationItem;              { 24 }
    FDirection: TAffineVector;                   { 28 initialised from XVector }
    FField34: Boolean;                           { 34 }
    FList: TPersistentObjectList;                { 38 }
    constructor Create; override;                { 0x5DFB0C }
    destructor Destroy; override;                { 0x5DFB74 }
    property FField28: TAffineVector read FDirection write FDirection;   { s10c: alias used by XMapGenerator }
    property FField38: TPersistentObjectList read FList write FList;     { s10c: alias used by XMapGenerator }
  end;

  TXSchemeTowerList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                { 0x5DFBAC }
    function Sub_005DFBD8: TXSchemeTower;        { add a new tower }
    function Sub_005DFBF8(Index: Integer): TXSchemeTower;  { item or nil when out of range }
  end;

  TXSchemeDonjon = class(TObject)
  public
    FField04: TXPatternFreqs;                    { 04 f5: list at 0x7250E4 (count +0C) }
    FField08: Single;                            { 08 f5: fld at 0x72512B }
    FField0C: Single;                            { 0C f5: fld at 0x725154 }
    FField10: Integer;                           { 10 }
    FField14: Integer;                           { 14 }
    constructor Create;                          { 0x5DFC1C }
  end;

  TXSchemeDonjonList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                { 0x5DFC6C }
    function Sub_005DFC98(Index: Integer): TXSchemeDonjon; { item or nil when out of range }
    function Sub_005DFCBC: TXSchemeDonjon;       { add a new donjon }
  end;

implementation

{ 0x5DFAB4 }
constructor TXSchemeObject.Create;
begin
  inherited Create;
  FRed := 0;
  FGreen := 0;
  FBlue := 0;
  FBMPPosX := 0;
  FBMPPosY := 0;
  FBMPIndexX := 0;
  FBMPIndexY := 0;
end;

{ 0x5DFB0C }
constructor TXSchemeTower.Create;
begin
  inherited Create;
  FField20 := nil;
  FField24 := nil;
  FDirection := XVector;
  FField34 := False;
  FList := TPersistentObjectList.Create;
end;

{ 0x5DFB74 }
destructor TXSchemeTower.Destroy;
begin
  FList.Clear;
  FList.Free;
  inherited Destroy;
end;

{ 0x5DFBAC }
destructor TXSchemeTowerList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x5DFBD8 }
function TXSchemeTowerList.Sub_005DFBD8: TXSchemeTower;
begin
  Result := TXSchemeTower.Create;
  Sub_0089DD90(Result);
end;

{ 0x5DFBF8 }
function TXSchemeTowerList.Sub_005DFBF8(Index: Integer): TXSchemeTower;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXSchemeTower(Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x5DFC1C }
constructor TXSchemeDonjon.Create;
begin
  inherited Create;
  FField08 := 0;
  FField0C := 0;
  FField10 := 0;
  FField14 := 0;
  FField04 := nil;
end;

{ 0x5DFC6C }
destructor TXSchemeDonjonList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x5DFC98 }
function TXSchemeDonjonList.Sub_005DFC98(Index: Integer): TXSchemeDonjon;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXSchemeDonjon(Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x5DFCBC }
function TXSchemeDonjonList.Sub_005DFCBC: TXSchemeDonjon;
begin
  Result := TXSchemeDonjon.Create;
  Sub_0089DD90(Result);
end;

end.

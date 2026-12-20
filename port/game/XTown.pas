unit XTown;
{$I oc3.inc}

{ Town types of the global map generator (native unit XTown, code 0x71BE80..0x71C04B): TXTownType (VMT 0x71B9DC,
  TCollectionItem, InstanceSize $24), TXTownTypeCollection (VMT 0x71BB5C, TCollection, $1C) and three persistent
  object lists. Published names from the RTTI (port/decl). Bodies from the game disassembly. }

interface

uses Classes, OSWPersistentClasses, XGlobalCover;

type
  TXTownChildList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                { 0x71BF90 }
  end;

  TXTownList = class(TPersistentObjectList)
  public
    destructor Destroy; override;                { 0x71BFBC }
  end;

  TXFractionList = class(TPersistentObjectList)
  public
    FProject: TObject;                           { 1C }
    destructor Destroy; override;                { 0x71BFE8 }
  published
    property Project: TObject read FProject write FProject;
  end;

  TXTownType = class(TCollectionItem)
  public
    FName: String;                               { 0C }
    FGlobalPatterns: TXGlobalPatternList;        { 10 }
    FMakeRoad: Boolean;                          { 14 }
    FSize: Single;                               { 18 }
    FChildRadius: Single;                        { 1C }
    FChilds: TXTownChildList;                    { 20 }
    constructor Create(Collection: TCollection); override;    { 0x71BE80 }
    destructor Destroy; override;                             { 0x71BEEC }
  published
    property Name: String read FName write FName;
    property GlobalPatterns: TXGlobalPatternList read FGlobalPatterns write FGlobalPatterns;
    property MakeRoad: Boolean read FMakeRoad write FMakeRoad;
    property Size: Single read FSize write FSize;
    property ChildRadius: Single read FChildRadius write FChildRadius;
    property Childs: TXTownChildList read FChilds write FChilds;
  end;

  TXTownTypeCollection = class(TCollection)
  public
    FProject: TObject;                           { 18 }
    constructor Create;                          { 0x71BF28 }
    destructor Destroy; override;                { 0x71BF68 }
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

{ 0x71BE80 }
constructor TXTownType.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FName := '';
  FGlobalPatterns := TXGlobalPatternList.Create;
  FMakeRoad := True;
  FSize := 0;
  FChildRadius := 0;
  FChilds := TXTownChildList.Create;
end;

{ 0x71BEEC }
destructor TXTownType.Destroy;
begin
  FGlobalPatterns.Destroy;
  FChilds.Destroy;
  inherited Destroy;
end;

{ 0x71BF28 }
constructor TXTownTypeCollection.Create;
begin
  inherited Create(TXTownType);
  FProject := nil;
end;

{ 0x71BF68 }
destructor TXTownTypeCollection.Destroy;
begin
  inherited Destroy;
end;

{ 0x71BF90 }
destructor TXTownChildList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x71BFBC }
destructor TXTownList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

{ 0x71BFE8 }
destructor TXFractionList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

end.

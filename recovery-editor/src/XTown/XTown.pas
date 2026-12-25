unit XTown;

interface

uses
  Classes, OSWVectorTypes, OSWPersistentClasses, OSWSerializer, XGlobalCover;

type
  TXTown = class;
  TXTownList = class;
  TXTownChildList = class;

  TXTownType = class(TCollectionItem)
  private
    FName: string;
    FGlobalPatterns: TXGlobalPatternList;
    FMakeRoad: Boolean;
    FSize: Single;
    FChildRadius: Single;
    FChilds: TXTownChildList;
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
  published
    property Name: string read FName write FName;
    property GlobalPatterns: TXGlobalPatternList read FGlobalPatterns write FGlobalPatterns;
    property MakeRoad: Boolean read FMakeRoad write FMakeRoad;
    property Size: Single read FSize write FSize;
    property ChildRadius: Single read FChildRadius write FChildRadius;
    property Childs: TXTownChildList read FChilds write FChilds;
  end;

  TXTownTypeCollection = class(TCollection)
  private
    FProject: TObject;
    function GetTownType(Index: Integer): TXTownType;
    function GetTownTypeByName(S: string): TXTownType;
  public
    constructor Create;
    destructor Destroy; override;
    function AddTownType: TXTownType;
    procedure LoadFromFile(const S: string);
    procedure LoadFromStream(Stream: TStream);
    procedure AfterLoad;
    property TownType[Index: Integer]: TXTownType read GetTownType;
    property TownTypeByName[S: string]: TXTownType read GetTownTypeByName;
  published
    property Project: TObject read FProject write FProject;
  end;

  TXTownChild = class
  private
    FTownTypeName: string;
    FMinCount: Integer;
    FMaxCount: Integer;
    FTownType: TXTownType;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property TownTypeName: string read FTownTypeName write FTownTypeName;
    property MinCount: Integer read FMinCount write FMinCount;
    property MaxCount: Integer read FMaxCount write FMaxCount;
    property TownType: TXTownType read FTownType write FTownType;
  end;

  TXTownChildList = class(TPersistentObjectList)
  private
    function GetTownChild(Index: Integer): TXTownChild;
  public
    destructor Destroy; override;
    function AddTownChild: TXTownChild;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property TownChild[Index: Integer]: TXTownChild read GetTownChild;
  end;

  TXTown = class
  private
    FTownTypeName: string;
    FName: string;
    FLangKey: string;
    FHint: string;
    FPlayerName: string;
    FPosition: TAffineVector;
    FTownType: TXTownType;
    FAddRoad: Boolean;
    FCustomVillages: TXTownList;
    FCustomCastles: TXTownList;
    FChilds: TXTownList;
    FAddedChilds: Boolean;
    FParent: TXTown;
    FRootTown: TXTown;
    FCustomName: string;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property Position: TAffineVector read FPosition write FPosition;
    property TownTypeName: string read FTownTypeName write FTownTypeName;
    property Name: string read FName write FName;
    property LangKey: string read FLangKey write FLangKey;
    property Hint: string read FHint write FHint;
    property PlayerName: string read FPlayerName write FPlayerName;
    property TownType: TXTownType read FTownType write FTownType;
    property AddRoad: Boolean read FAddRoad write FAddRoad;
    property CustomVillages: TXTownList read FCustomVillages write FCustomVillages;
    property CustomCastles: TXTownList read FCustomCastles write FCustomCastles;
    property Childs: TXTownList read FChilds write FChilds;
    property AddedChilds: Boolean read FAddedChilds write FAddedChilds;
    property Parent: TXTown read FParent write FParent;
    property RootTown: TXTown read FRootTown write FRootTown;
    property CustomName: string read FCustomName write FCustomName;
  end;

  TXTownList = class(TPersistentObjectList)
  private
    function GetTown(Index: Integer): TXTown;
  public
    destructor Destroy; override;
    function AddTown: TXTown; overload;
    function AddTown(ATownType: TXTownType): TXTown; overload;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property Town[Index: Integer]: TXTown read GetTown;
  end;

  TXFraction = class
  private
    FPlayerName: string;
    FLangKey: string;
    FTowns: TXTownList;
  public
    constructor Create;
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct);
    property PlayerName: string read FPlayerName write FPlayerName;
    property LangKey: string read FLangKey write FLangKey;
    property Towns: TXTownList read FTowns write FTowns;
  end;

  TXFractionList = class(TPersistentObjectList)
  private
    FProject: TObject;
    function GetFraction(Index: Integer): TXFraction;
  public
    destructor Destroy; override;
    function AddFraction: TXFraction;
    procedure LoadFromFile(const S: string);
    procedure LoadFromStream(Stream: TStream);
    procedure AfterLoad;
    property Fraction[Index: Integer]: TXFraction read GetFraction;
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

uses
  SysUtils, OSWGeometry, OSWApplicationFileIO, XPattern, XDecal, XProject;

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

destructor TXTownType.Destroy;
begin
  FGlobalPatterns.Destroy;
  FChilds.Destroy;
  inherited Destroy;
end;

procedure TXTownType.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  Struct: TOSWParserStruct;
begin
  if AParserStruct <> nil then
  begin
    FName := AParserStruct.ReadAsString('Name', FName);
    FMakeRoad := AParserStruct.ReadAsBoolean('MakeRoad', FMakeRoad);
    FSize := AParserStruct.ReadAsSingle('Size', FSize);
    FChildRadius := AParserStruct.ReadAsSingle('ChildRadius', FChildRadius);
    FGlobalPatterns.LoadFromStruct(AParserStruct.Child['GlobalPatterns']);
    Struct := AParserStruct.Child['Childs'];
    if Struct <> nil then
      FChilds.LoadFromStruct(Struct);
  end;
end;

constructor TXTownTypeCollection.Create;
begin
  inherited Create(TXTownType);
  FProject := nil;
end;

destructor TXTownTypeCollection.Destroy;
begin
  inherited Destroy;
end;

function TXTownTypeCollection.GetTownType(Index: Integer): TXTownType;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTownType(GetItem(Index))
  else
    Result := nil;
end;

function TXTownTypeCollection.AddTownType: TXTownType;
begin
  Result := TXTownType(Add);
end;

function TXTownTypeCollection.GetTownTypeByName(S: string): TXTownType;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if TownType[I].Name = S then
    begin
      Result := TownType[I];
      Break;
    end;
end;

procedure TXTownTypeCollection.LoadFromFile(const S: string);
var
  Stream: TStream;
begin
  if FileStreamExists(S) then
  try
    Stream := CreateFileStream(S);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXTownTypeCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Struct: TOSWParserStruct;
  ATownType: TXTownType;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Struct := Parser.Section[0];
  if Struct <> nil then
    Struct := Struct.Child['TownTypes'];
  if Struct <> nil then
  begin
    Clear;
    for I := 0 to Struct.Count - 1 do
    begin
      ATownType := AddTownType;
      ATownType.LoadFromStruct(Struct.ChildByIndex[I]);
    end;
  end;
  Parser.Free;
  AfterLoad;
end;

procedure TXTownTypeCollection.AfterLoad;
var
  I, J, K: Integer;
  Pattern: TXPattern;
  Decal: TXDecal;
  Child: TXTownChild;
begin
  for I := 0 to Count - 1 do
    for J := 0 to TownType[I].GlobalPatterns.Count - 1 do
    begin
      Pattern := TXProject(FProject).Resource.PatternCollection.PatternByName[
        TownType[I].GlobalPatterns.GlobalPattern[J].PatternName];
      TownType[I].GlobalPatterns.GlobalPattern[J].Pattern := Pattern;
      Decal := TXProject(FProject).Resource.DecalCollection.GetDecal(
        TownType[I].GlobalPatterns.GlobalPattern[J].DecalName);
      TownType[I].GlobalPatterns.GlobalPattern[J].Decal := Decal;
      for K := 0 to TownType[I].Childs.Count - 1 do
      begin
        Child := TownType[I].Childs.TownChild[K];
        Child.TownType := TownTypeByName[Child.TownTypeName];
      end;
    end;
end;

constructor TXTownChild.Create;
begin
  inherited Create;
  FTownTypeName := '';
  FMinCount := 0;
  FMaxCount := 0;
  FTownType := nil;
end;

procedure TXTownChild.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FTownTypeName := AParserStruct.ReadAsString('TownType', FTownTypeName);
    FMinCount := AParserStruct.ReadAsInteger('MinCount', FMinCount);
    FMaxCount := AParserStruct.ReadAsInteger('MaxCount', FMaxCount);
  end;
end;

destructor TXTownChildList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXTownChildList.GetTownChild(Index: Integer): TXTownChild;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTownChild(Get(Index))
  else
    Result := nil;
end;

function TXTownChildList.AddTownChild: TXTownChild;
begin
  Result := TXTownChild.Create;
  Add(Result);
end;

procedure TXTownChildList.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  TownChild: TXTownChild;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    Clean;
    for I := 0 to AParserStruct.Count - 1 do
    begin
      TownChild := AddTownChild;
      TownChild.LoadFromStruct(AParserStruct.ChildByIndex[I]);
    end;
  end;
end;

constructor TXTown.Create;
begin
  inherited Create;
  FTownTypeName := '';
  FName := '';
  FLangKey := '';
  FHint := '';
  FPlayerName := '';
  FTownType := nil;
  FAddRoad := True;
  FPosition := NullVector;
  FCustomVillages := TXTownList.Create;
  FCustomCastles := TXTownList.Create;
  FChilds := TXTownList.Create;
  FAddedChilds := False;
  FParent := nil;
  FRootTown := nil;
  FCustomName := '';
end;

procedure TXTown.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  Struct: TOSWParserStruct;
  Town: TXTown;
  TownStruct: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    FTownTypeName := AParserStruct.ReadAsString('TownType', FTownTypeName);
    FName := AParserStruct.ReadAsString('Name', FName);
    FLangKey := AParserStruct.ReadAsString('LangKey', FLangKey);
    FHint := AParserStruct.ReadAsString('Hint', FHint);
    FAddRoad := AParserStruct.ReadAsBoolean('AddRoad', FAddRoad);
    FPosition := AParserStruct.ReadAsAffineVector('Position', FPosition, 3);
    Struct := AParserStruct.Child['CustomVillages'];
    if Struct <> nil then
    begin
      FCustomVillages.Clean;
      for I := 0 to Struct.Count - 1 do
      begin
        TownStruct := Struct.ChildByIndex[I];
        Town := FCustomVillages.AddTown;
        Town.Name := TownStruct.ReadAsString('Name', '');
        Town.TownTypeName := TownStruct.ReadAsString('TownType', '');
        Town.LangKey := TownStruct.ReadAsString('LangKey', '');
        Town.AddRoad := TownStruct.ReadAsBoolean('AddRoad', True);
        Town.Position := TownStruct.ReadAsAffineVector('Position', NullVector, 3);
      end;
    end;
    Struct := AParserStruct.Child['CustomCastles'];
    if Struct <> nil then
    begin
      FCustomCastles.Clean;
      for I := 0 to Struct.Count - 1 do
      begin
        TownStruct := Struct.ChildByIndex[I];
        Town := FCustomCastles.AddTown;
        Town.Name := TownStruct.ReadAsString('Name', '');
        Town.TownTypeName := TownStruct.ReadAsString('TownType', '');
        Town.LangKey := TownStruct.ReadAsString('LangKey', '');
        Town.AddRoad := TownStruct.ReadAsBoolean('AddRoad', True);
        Town.Position := TownStruct.ReadAsAffineVector('Position', NullVector, 3);
      end;
    end;
  end;
end;

destructor TXTownList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXTownList.GetTown(Index: Integer): TXTown;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXTown(Get(Index))
  else
    Result := nil;
end;

function TXTownList.AddTown: TXTown;
begin
  Result := TXTown.Create;
  Add(Result);
end;

function TXTownList.AddTown(ATownType: TXTownType): TXTown;
begin
  Result := TXTown.Create;
  if ATownType <> nil then
  begin
    Result.TownTypeName := ATownType.Name;
    Result.TownType := ATownType;
  end;
  Add(Result);
end;

procedure TXTownList.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  Town: TXTown;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    Clean;
    for I := 0 to AParserStruct.Count - 1 do
    begin
      Town := AddTown;
      Town.LoadFromStruct(AParserStruct.ChildByIndex[I]);
    end;
  end;
end;

constructor TXFraction.Create;
begin
  inherited Create;
  FPlayerName := '';
  FLangKey := '';
  FTowns := TXTownList.Create;
end;

procedure TXFraction.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  Struct: TOSWParserStruct;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    FPlayerName := AParserStruct.ReadAsString('PlayerName', '');
    FLangKey := AParserStruct.ReadAsString('LangKey', '');
    Struct := AParserStruct.Child['Towns'];
    if Struct <> nil then
    begin
      FTowns.LoadFromStruct(Struct);
      for I := 0 to FTowns.Count - 1 do
        FTowns.Town[I].PlayerName := FPlayerName;
    end;
  end;
end;

destructor TXFractionList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXFractionList.GetFraction(Index: Integer): TXFraction;
begin
  if (Index > -1) and (Index < Count) then
    Result := TXFraction(Get(Index))
  else
    Result := nil;
end;

function TXFractionList.AddFraction: TXFraction;
begin
  Result := TXFraction.Create;
  Add(Result);
end;

procedure TXFractionList.LoadFromFile(const S: string);
var
  Stream: TStream;
begin
  if FileStreamExists(S) then
  try
    Stream := CreateFileStream(S);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXFractionList.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Struct: TOSWParserStruct;
  AFraction: TXFraction;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Struct := Parser.Section[0];
  if Struct <> nil then
    Struct := Struct.Child['Countries'];
  if Struct <> nil then
  begin
    Clean;
    for I := 0 to Struct.Count - 1 do
    begin
      AFraction := AddFraction;
      AFraction.LoadFromStruct(Struct.ChildByIndex[I]);
    end;
  end;
  Parser.Free;
  AfterLoad;
end;

procedure TXFractionList.AfterLoad;
var
  I, J, K: Integer;
  Town: TXTown;
begin
  for I := 0 to Count - 1 do
    for J := 0 to Fraction[I].Towns.Count - 1 do
    begin
      Town := Fraction[I].Towns.Town[J];
      Town.TownType := TXProject(FProject).GlobalMapGen.TownTypes.TownTypeByName[Town.TownTypeName];
      for K := 0 to Town.CustomVillages.Count - 1 do
        Town.CustomVillages.Town[K].TownType :=
          TXProject(FProject).GlobalMapGen.TownTypes.TownTypeByName[Town.CustomVillages.Town[K].TownTypeName];
      for K := 0 to Town.CustomCastles.Count - 1 do
        Town.CustomCastles.Town[K].TownType :=
          TXProject(FProject).GlobalMapGen.TownTypes.TownTypeByName[Town.CustomCastles.Town[K].TownTypeName];
    end;
end;

end.

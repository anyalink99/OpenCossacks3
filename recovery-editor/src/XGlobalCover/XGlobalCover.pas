unit XGlobalCover;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, XPattern, XDecal, OSWPersistentClasses, OSWSerializer, OSWVectorTypes;

type
  TXGlobalPattern = class;
  TXGlobalPatternList = class;
  TXAngleRange = class;
  TXAngleRangeList = class;
  TXGlobalTile = class;
  TXGlobalTileList = class;

  { InstanceSize 24 }
  TXGlobalPattern = class(TObject)
  public
    FPatternName: string;
    FPattern: TXPattern;
    FDecalName: string;
    FDecal: TXDecal;
    FFrequency: Single;
    constructor Create; // @00896970
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @008969C4
  end;

  { InstanceSize 28 }
  TXGlobalPatternList = class(TPersistentObjectList)
  public
    destructor Destroy; override; // @00896A90
    function GetGlobalPattern(Index: Integer): TXGlobalPattern; // @00896ABC
    function AddGlobalPattern: TXGlobalPattern; // @00896AE0
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @00896B00
    property GlobalPattern[Index: Integer]: TXGlobalPattern read GetGlobalPattern; // ?
  end;

  { InstanceSize 16 }
  TXAngleRange = class(TObject)
  public
    FMinAngle: Single;
    FMaxAngle: Single;
    FPatterns: TXGlobalPatternList;
    constructor Create; // @00896B50
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @00896BA0
  end;

  { InstanceSize 28 }
  TXAngleRangeList = class(TPersistentObjectList)
  public
    destructor Destroy; override; // @00896C28
    function GetAngleRange(Index: Integer): TXAngleRange; // @00896C54
    function AddAngleRange: TXAngleRange; // @00896C78
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @00896C98
    property AngleRange[Index: Integer]: TXAngleRange read GetAngleRange; // ?
  end;

  { InstanceSize 16 }
  TXGlobalTile = class(TObject)
  public
    FTileName: string;
    FTileIndex: Integer;
    FAngleRanges: TXAngleRangeList;
    constructor Create; // @00896CE8
    procedure LoadFromStruct(AParserStruct: TOSWParserStruct); // @00896D3C
  end;

  { InstanceSize 32 }
  TXGlobalTileList = class(TPersistentObjectList)
  public
    FProject: TObject; // +1C
    constructor Create; override; // @00896DD8
    destructor Destroy; override; // @00896E14
    function GetGlobalTile(Index: Integer): TXGlobalTile; // @00896E40
    function AddGlobalTile: TXGlobalTile; // @00896E64
    procedure LoadFromFile(const S: string); // @00896E84
    procedure LoadFromStream(Stream: TStream); // @00896EE4
    procedure AfterLoad; // @00896F9C
    property GlobalTile[Index: Integer]: TXGlobalTile read GetGlobalTile; // ?
  published
    property Project: TObject read FProject write FProject;
  end;


implementation

uses
  OSWApplicationFileIO, XProject, XMap, XResource, XSeason, XTerrainData;


constructor TXGlobalPattern.Create;
begin
  inherited Create;
  FPatternName := '';
  FPattern := nil;
  FDecalName := '';
  FDecal := nil;
  FFrequency := 0;
end;

procedure TXGlobalPattern.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FPatternName := AParserStruct.ReadAsString('Pattern', FPatternName);
    FDecalName := AParserStruct.ReadAsString('Decal', FDecalName);
    FFrequency := AParserStruct.ReadAsSingle('Frequency', FFrequency);
  end;
end;

destructor TXGlobalPatternList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXGlobalPatternList.GetGlobalPattern(Index: Integer): TXGlobalPattern;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXGlobalPattern(Get(Index))
  else
    Result := nil;
end;

function TXGlobalPatternList.AddGlobalPattern: TXGlobalPattern;
begin
  Result := TXGlobalPattern.Create;
  Add(Result);
end;

procedure TXGlobalPatternList.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  Pattern: TXGlobalPattern;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    Clean;
    for I := 0 to AParserStruct.Count - 1 do
    begin
      Pattern := AddGlobalPattern;
      Pattern.LoadFromStruct(AParserStruct.ChildByIndex[I]);
    end;
  end;
end;

constructor TXAngleRange.Create;
begin
  inherited Create;
  FMinAngle := 0;
  FMaxAngle := 0;
  FPatterns := TXGlobalPatternList.Create;
end;

procedure TXAngleRange.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FMinAngle := AParserStruct.ReadAsSingle('MinAngle', FMinAngle);
    FMaxAngle := AParserStruct.ReadAsSingle('MaxAngle', FMaxAngle);
    FPatterns.LoadFromStruct(AParserStruct.Child['Patterns']);
  end;
end;

destructor TXAngleRangeList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXAngleRangeList.GetAngleRange(Index: Integer): TXAngleRange;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXAngleRange(Get(Index))
  else
    Result := nil;
end;

function TXAngleRangeList.AddAngleRange: TXAngleRange;
begin
  Result := TXAngleRange.Create;
  Add(Result);
end;

procedure TXAngleRangeList.LoadFromStruct(AParserStruct: TOSWParserStruct);
var
  Range: TXAngleRange;
  I: Integer;
begin
  if AParserStruct <> nil then
  begin
    Clean;
    for I := 0 to AParserStruct.Count - 1 do
    begin
      Range := AddAngleRange;
      Range.LoadFromStruct(AParserStruct.ChildByIndex[I]);
    end;
  end;
end;

constructor TXGlobalTile.Create;
begin
  inherited Create;
  FTileName := '';
  FTileIndex := -1;
  FAngleRanges := TXAngleRangeList.Create;
end;

procedure TXGlobalTile.LoadFromStruct(AParserStruct: TOSWParserStruct);
begin
  if AParserStruct <> nil then
  begin
    FTileName := AParserStruct.ReadAsString('TileName', FTileName);
    FAngleRanges.LoadFromStruct(AParserStruct.Child['AngleRanges']);
  end;
end;

constructor TXGlobalTileList.Create;
begin
  inherited Create;
  FProject := nil;
end;

destructor TXGlobalTileList.Destroy;
begin
  Clean;
  inherited Destroy;
end;

function TXGlobalTileList.GetGlobalTile(Index: Integer): TXGlobalTile;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXGlobalTile(Get(Index))
  else
    Result := nil;
end;

function TXGlobalTileList.AddGlobalTile: TXGlobalTile;
begin
  Result := TXGlobalTile.Create;
  Add(Result);
end;

procedure TXGlobalTileList.LoadFromFile(const S: string);
var
  Stream: TStream;
begin
  if OSWApplicationFileIO.FileStreamExists(S) then
  try
    Stream := CreateFileStream(S);
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXGlobalTileList.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
  Tile: TXGlobalTile;
  I: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Node := Parser.Section[0];
  if Node <> nil then
    Node := Node.Child['Tiles'];
  if Node <> nil then
  begin
    Clean;
    for I := 0 to Node.Count - 1 do
    begin
      Tile := AddGlobalTile;
      Tile.LoadFromStruct(Node.ChildByIndex[I]);
    end;
  end;
  Parser.Free;
  AfterLoad;
end;

procedure TXGlobalTileList.AfterLoad;
var
  I, J, K: Integer;
  Pattern: TXGlobalPattern;
begin
  for I := 0 to Count - 1 do
  begin
    GlobalTile[I].FTileIndex := TXProject(FProject).Map.SeasonSet.DefaultSeason.FindTileBlock(GlobalTile[I].FTileName);
    for J := 0 to GlobalTile[I].FAngleRanges.Count - 1 do
      for K := 0 to GlobalTile[I].FAngleRanges.AngleRange[J].FPatterns.Count - 1 do
      begin
        Pattern := GlobalTile[I].FAngleRanges.AngleRange[J].FPatterns.GlobalPattern[K];
        Pattern.FPattern := TXProject(FProject).Resource.PatternCollection.PatternByName[Pattern.FPatternName];
        Pattern.FDecal := TXProject(FProject).Resource.DecalCollection.GetDecal(Pattern.FDecalName);
      end;
  end;
end;

end.

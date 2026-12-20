unit XTileSeason;
{$I oc3.inc}

{ Season variants of the terrain tile textures (native unit XTileSeason, code 0x5DF344..0x5DF7CF; class TXTileSeason
  0x5DF1F0). Field layout from port\decl\XTileSeason.pas; every routine written from the disassembly of
  decomp/game-g/cossacks.exe. The library reads a parser text file: one node per tile texture with the attributes
  TexName, Summer, Autumn, Winter, Spring. }

interface

uses
  Classes, SysUtils, OSWPersistentClasses, OSWSerializer, OSWApplicationFileIO, XSeasonType;

type
  TXTileSeason = class(TObject)
  public
    FTexName: string;                            { 04 }
    FSummer: string;                             { 08 }
    FAutumn: string;                             { 0C }
    FWinter: string;                             { 10 }
    FSpring: string;                             { 14 }
    constructor Create;                                              { 0x5DF344 }
    destructor Destroy; override;                                    { 0x5DF398 }
    function Sub_005DF3A8(Season: TXSeasonType): AnsiString;         { tile block name of a season }
    function Sub_005DF3FC(Node: TOSWParserStruct): Boolean;          { read the node }
  end;

  TXTileSeasonLibrary = class(TObject)
  public
    FItems: TPersistentObjectList;               { 04 }
    FFileName: string;                           { 08 }
    constructor Create;                                              { 0x5DF534 }
    destructor Destroy; override;                                    { 0x5DF578 }
    function Sub_005DF5AC: TXTileSeason;                             { Add }
    function Sub_005DF5D0(Index: Integer): TXTileSeason;             { Items }
    function Sub_005DF5E4(const Name: AnsiString): TXTileSeason;     { by tile texture name (last match, nil) }
    procedure Sub_005DF66C(Index: Integer);                          { Delete }
    procedure Sub_005DF6A0;                                          { Clear }
    function GetCount: Integer;                                      { 0x5DF6C8 }
    procedure Sub_005DF6D0(const FileName: AnsiString);              { load the file }
    procedure Sub_005DF73C(Stream: TStream);                         { load the parser text }
    property Count: Integer read GetCount;
  end;

implementation

{ TXTileSeason }

{ 0x5DF344: the game does not call the inherited constructor }
constructor TXTileSeason.Create;
begin
  FTexName := '';
  FSummer := '';
  FAutumn := '';
  FWinter := '';
  FSpring := '';
end;

{ 0x5DF398 }
destructor TXTileSeason.Destroy;
begin
  inherited Destroy;
end;

{ 0x5DF3A8 }
function TXTileSeason.Sub_005DF3A8(Season: TXSeasonType): AnsiString;
begin
  Result := '';
  case Ord(Season) of
    0: Result := FSummer;
    1: Result := FAutumn;
    2: Result := FWinter;
    3: Result := FSpring;
  end;
end;

{ 0x5DF3FC }
function TXTileSeason.Sub_005DF3FC(Node: TOSWParserStruct): Boolean;
begin
  if Node <> nil then
  begin
    FTexName := Node.Sub_00896BAC('TexName', '');
    FSummer := Node.Sub_00896BAC('Summer', '');
    FAutumn := Node.Sub_00896BAC('Autumn', '');
    FWinter := Node.Sub_00896BAC('Winter', '');
    FSpring := Node.Sub_00896BAC('Spring', '');
    Result := True;   { PORT: the game returns EBX unchanged here (no caller uses the result) }
  end
  else
    Result := False;
end;

{ TXTileSeasonLibrary }

{ 0x5DF534 }
constructor TXTileSeasonLibrary.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
end;

{ 0x5DF578 }
destructor TXTileSeasonLibrary.Destroy;
begin
  Sub_005DF6A0;
  FItems.Free;
  inherited Destroy;
end;

{ 0x5DF5AC }
function TXTileSeasonLibrary.Sub_005DF5AC: TXTileSeason;
begin
  Result := TXTileSeason.Create;
  FItems.Sub_0089DD90(Result);
end;

{ 0x5DF5D0 }
function TXTileSeasonLibrary.Sub_005DF5D0(Index: Integer): TXTileSeason;
begin
  Result := TXTileSeason(FItems.Sub_0089DF30(Index));
end;

{ 0x5DF5E4 }
function TXTileSeasonLibrary.Sub_005DF5E4(const Name: AnsiString): TXTileSeason;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
    if SameText(Name, Sub_005DF5D0(I).FTexName) then
      Result := Sub_005DF5D0(I);
end;

{ 0x5DF66C }
procedure TXTileSeasonLibrary.Sub_005DF66C(Index: Integer);
begin
  if (Index >= 0) and (Index < GetCount) then
  begin
    FItems.Sub_0089DF30(Index).Free;
    FItems.Sub_0089DE54(Index);
  end;
end;

{ 0x5DF6A0 }
procedure TXTileSeasonLibrary.Sub_005DF6A0;
var
  I: Integer;
begin
  for I := GetCount - 1 downto 0 do
    Sub_005DF66C(I);
end;

{ 0x5DF6C8 }
function TXTileSeasonLibrary.GetCount: Integer;
begin
  Result := FItems.Count;
end;

{ 0x5DF6D0 }
procedure TXTileSeasonLibrary.Sub_005DF6D0(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    Stream := Sub_004C32FC(FileName, $20, False);
    try
      Sub_005DF73C(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;

{ 0x5DF73C }
procedure TXTileSeasonLibrary.Sub_005DF73C(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
  Node: TOSWParserStruct;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  for I := 0 to Parser.Sub_0089909C - 1 do
  begin
    Node := Parser.Sub_008990A4(I);
    Sub_005DF5AC.Sub_005DF3FC(Node);
  end;
  Parser.Free;
end;

end.

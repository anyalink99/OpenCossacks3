unit XSeason;
{$I oc3.inc}

{ Season sets of a map (native unit XSeason, code 0x576C90..0x5773D3; class TXSeasonSet VMT 0x5769FC).
  Field layout from port\decl\XSeason.pas; every routine written from the disassembly of decomp/game-g/cossacks.exe.
  TXSeasonSet.Sub_00576E40 / Sub_00576E88 write and read the map-file record: a 256-byte ShortString name and the
  season index byte, in that order. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWSerializer, OSWApplicationFileIO, XTerrainData,
  XSeasonType, GameUnit158;

type
  TXSeasonSetLibrary = class;

  TXSeasonSet = class(TObject)
  public
    FName: String;                               { 04 }
    Member1160: array[0..3] of TXTerrainSet;     { 08 terrain set of every season }
    FSeasonIndex: Byte;                          { 18 }
    FTerrainSetLibrary: TXTerrainSetLibrary;     { 1C }
    FSeasonSetLibrary: TXSeasonSetLibrary;       { 20 }
    TextureScale: TVector;                       { 24 }
    TextureOffset: TVector;                      { 34 }
    TextureMatrix: TMatrix;                      { 44 }
    Member1217: Boolean;                         { 84 identity texture transform }
    Member0075: Boolean;                         { 85 CoverDisabled }
    constructor Create;                                              { 0x576D04 }
    destructor Destroy; override;                                    { 0x576D74 }
    procedure Sub_00576CA8;                                          { update the texture matrix }
    procedure Sub_00576DC4;                                          { free the season terrain sets }
    function Sub_00576DFC(Season: TXSeasonType): TXTerrainSet;       { terrain set of a season }
    procedure Sub_00576E04(Season: TXSeasonType; Value: TXTerrainSet); { empty in the game }
    procedure SetDefaultIndex(Value: Byte);                          { 0x576E08 select the season }
    procedure SetTerrainSetLibrary(Value: TXTerrainSetLibrary);      { 0x576E30 }
    function GetDefaultSeason: TXTerrainSet;                         { 0x576E34 terrain set of the selected season }
    procedure Sub_00576E40(Stream: TStream);                         { save }
    procedure Sub_00576E88(Stream: TStream);                         { load }
  end;

  TXSeasonSetLibrary = class(TList)
  public
    FDefaultIndex: Integer;                      { 10 }
    FNULLSet: TXSeasonSet;                       { 14 }
    FTerrainSetLibrary: TXTerrainSetLibrary;     { 18 }
    constructor Create;                                              { 0x576EE4 }
    destructor Destroy; override;                                    { 0x576F28 }
    procedure Clear; override;                                       { 0x576F64 }
    procedure SetDefaultIndex(Value: Integer);                       { 0x576F6C }
    function GetDefaultSet: TXSeasonSet;                             { 0x576F90 }
    procedure SetTerrainSetLibrary(Value: TXTerrainSetLibrary);      { 0x576F9C }
    procedure Sub_00576FA8;                                          { create the NULL set }
    function Sub_00576FD8(const Name: AnsiString): Integer;          { index by name (case-sensitive) }
    procedure Sub_0057701C(ASet: TXSeasonSet);                       { add once }
    function Sub_0057703C(Index: Integer): TXSeasonSet;              { set (NULL set if out of range) }
    function Sub_00577068(const Name: AnsiString): TXSeasonSet;      { set by name (last match, else NULL set) }
    procedure Sub_005770B0(Stream: TStream);                         { load the library text }
    procedure Sub_0057734C(const FileName: AnsiString);              { load the library file }
  end;

function Sub_00576C90(Value, Lo, Hi: Integer): Boolean;              { Lo <= Value <= Hi (False when Hi < Lo) }

implementation

{ 0x576C90 }
function Sub_00576C90(Value, Lo, Hi: Integer): Boolean;
begin
  if Hi < Lo then
    Result := False
  else if (Value < Lo) or (Hi < Value) then
    Result := False
  else
    Result := True;
end;

{ TXSeasonSet }

{ 0x576D04 }
constructor TXSeasonSet.Create;
begin
  inherited Create;
  FSeasonIndex := 0;
  FTerrainSetLibrary := nil;
  TextureScale := XYZHmgVector;      { slot 0x8FC880 -> 0x8F4AE4 }
  TextureOffset := NullHmgVector;    { slot 0x8FBD00 -> 0x8F4B04 }
  Sub_00576CA8;
  Member0075 := False;
end;

{ 0x576D74 }
destructor TXSeasonSet.Destroy;
var
  I: Byte;
begin
  for I := 0 to 3 do
    if Member1160[I and $7F] <> nil then
    begin
      Member1160[I and $7F].Free;
      Member1160[I and $7F] := nil;
    end;
  inherited Destroy;
end;

{ 0x576CA8 }
procedure TXSeasonSet.Sub_00576CA8;
begin
  if Sub_004A389C(PAffineVector(@TextureOffset)^, PAffineVector(@NullHmgVector)^) and
     Sub_004A389C(PAffineVector(@TextureScale)^, PAffineVector(@XYZHmgVector)^) then   { 0x4A389C compares 3 components }
    Member1217 := True
  else
  begin
    Member1217 := False;
    TextureMatrix := Sub_004A3E30(TextureScale, TextureOffset);
  end;
end;

{ 0x576DC4 }
procedure TXSeasonSet.Sub_00576DC4;
var
  I: Byte;
begin
  for I := 0 to 3 do
    if Sub_00576DFC(TXSeasonType(I)) <> nil then
    begin
      Sub_00576DFC(TXSeasonType(I)).Free;
      Sub_00576E04(TXSeasonType(I), nil);   { PORT: the game's setter is empty, the pointer stays }
    end;
end;

{ 0x576DFC }
function TXSeasonSet.Sub_00576DFC(Season: TXSeasonType): TXTerrainSet;
begin
  Result := Member1160[Ord(Season) and $7F];
end;

{ 0x576E04 }
procedure TXSeasonSet.Sub_00576E04(Season: TXSeasonType; Value: TXTerrainSet);
begin
end;

{ 0x576E08 }
procedure TXSeasonSet.SetDefaultIndex(Value: Byte);
begin
  if Value <> FSeasonIndex then
  begin
    FTerrainSetLibrary.FTileBlockLibrary.Sub_0054446C;
    FTerrainSetLibrary.FCliffBlockSetLibrary.Sub_008509C4;
    FSeasonIndex := Value;
  end;
end;

{ 0x576E30 }
procedure TXSeasonSet.SetTerrainSetLibrary(Value: TXTerrainSetLibrary);
begin
  FTerrainSetLibrary := Value;
end;

{ 0x576E34 }
function TXSeasonSet.GetDefaultSeason: TXTerrainSet;
begin
  Result := Member1160[FSeasonIndex];
end;

{ 0x576E40 }
procedure TXSeasonSet.Sub_00576E40(Stream: TStream);
var
  S: ShortString;
begin
  if Stream <> nil then
  begin
    FillChar(S, SizeOf(S), 0);   { PORT: the game leaves the bytes after the name uninitialised (stack) }
    S := Copy(FName, 1, 255);
    Stream.Write(S, 256);
    Stream.Write(FSeasonIndex, 1);
  end;
end;

{ 0x576E88 }
procedure TXSeasonSet.Sub_00576E88(Stream: TStream);
var
  Buf: packed record
    Index: Byte;
    Name: ShortString;
  end;
begin
  if (Stream <> nil) and (FTerrainSetLibrary <> nil) then
  begin
    Sub_00576DC4;
    Stream.Read(Buf.Name, 256);
    FName := Buf.Name;
    Stream.Read(Buf.Index, 1);
    SetDefaultIndex(Buf.Index);
  end;
end;

{ TXSeasonSetLibrary }

{ 0x576EE4 }
constructor TXSeasonSetLibrary.Create;
begin
  inherited Create;
  FDefaultIndex := 0;
  FNULLSet := nil;
  FTerrainSetLibrary := nil;
end;

{ 0x576F28 }
destructor TXSeasonSetLibrary.Destroy;
begin
  Clear;
  if FNULLSet <> nil then
    FreeAndNil(FNULLSet);
  inherited Destroy;
end;

{ 0x576F64 }
procedure TXSeasonSetLibrary.Clear;
begin
  inherited Clear;
end;

{ 0x576F6C }
procedure TXSeasonSetLibrary.SetDefaultIndex(Value: Integer);
begin
  FDefaultIndex := Value;
  if not Sub_00576C90(Value, 0, Count - 1) then
    FDefaultIndex := -1;
end;

{ 0x576F90 }
function TXSeasonSetLibrary.GetDefaultSet: TXSeasonSet;
begin
  Result := Sub_0057703C(FDefaultIndex);
end;

{ 0x576F9C }
procedure TXSeasonSetLibrary.SetTerrainSetLibrary(Value: TXTerrainSetLibrary);
begin
  FTerrainSetLibrary := Value;
  Sub_00576FA8;
end;

{ 0x576FA8 }
procedure TXSeasonSetLibrary.Sub_00576FA8;
begin
  if FNULLSet = nil then
  begin
    FNULLSet := TXSeasonSet.Create;
    FNULLSet.SetTerrainSetLibrary(FTerrainSetLibrary);
    { the game runs an empty loop over the four seasons here }
  end;
end;

{ 0x576FD8 }
function TXSeasonSetLibrary.Sub_00576FD8(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if TXSeasonSet(Items[I]).FName = Name then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x57701C }
procedure TXSeasonSetLibrary.Sub_0057701C(ASet: TXSeasonSet);
begin
  if IndexOf(ASet) < 0 then
    Add(ASet);
end;

{ 0x57703C }
function TXSeasonSetLibrary.Sub_0057703C(Index: Integer): TXSeasonSet;
begin
  Result := FNULLSet;
  if Sub_00576C90(Index, 0, Count - 1) then
    Result := TXSeasonSet(Items[Index]);
end;

{ 0x577068 }
function TXSeasonSetLibrary.Sub_00577068(const Name: AnsiString): TXSeasonSet;
var
  I: Integer;
begin
  Result := FNULLSet;
  for I := 0 to Count - 1 do
    if TXSeasonSet(Items[I]).FName = Name then
      Result := TXSeasonSet(Items[I]);
end;

{ 0x5770B0 }
procedure TXSeasonSetLibrary.Sub_005770B0(Stream: TStream);
var
  S: AnsiString;
  I, J: Integer;
  Parser: TOSWParserEx;
  Node, Seasons: TOSWParserStruct;
  Season: Byte;
  ASet: TXSeasonSet;
begin
  if Stream = nil then
    Exit;
  Clear;
  Parser := TOSWParserEx.Create;
  if Parser.Sub_0089917C(Stream) then
    for I := 0 to Parser.Count - 1 do
    begin
      Node := Parser.Sub_008990A4(I);
      if Node.Sub_00895F6C(S, 'Name') and (Sub_00576FD8(S) + 1 <= 0) then
      begin
        ASet := TXSeasonSet.Create;
        ASet.FName := S;
        ASet.SetTerrainSetLibrary(FTerrainSetLibrary);
        ASet.FSeasonSetLibrary := Self;
        Sub_0057701C(ASet);
        if Node.Sub_00895F6C(S, 'Default') then
          ASet.SetDefaultIndex(Ord(Sub_00576914(S)));
        ASet.TextureOffset := Node.Sub_00896CD4('TextureOffset', @NullHmgVector, 4);
        ASet.TextureScale := Node.Sub_00896CD4('TextureScale', @XYZHmgVector, 4);
        ASet.Sub_00576CA8;
        ASet.Member0075 := Node.Sub_008967B4('CoverDisabled', False);
        Seasons := Node.Sub_008959F8('seasons');
        if Seasons <> nil then
          for J := 0 to Seasons.Count - 1 do
          begin
            Season := Ord(Sub_00576914(Seasons.Sub_00895D5C(J).FName));
            if CompareText(Seasons.Sub_00895D5C(J).FValue, 'NULL') <> 0 then
              ASet.Member1160[Season] := FTerrainSetLibrary.Sub_0082E650(Seasons.Sub_00895D5C(J).FValue);
          end;
      end;
    end;
  Parser.Free;
end;

{ 0x57734C }
procedure TXSeasonSetLibrary.Sub_0057734C(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := nil;   { PORT: in the game the slot is uninitialised if opening raises }
  try
    Stream := Sub_004C32FC(FileName, 0, False);
    Sub_005770B0(Stream);
  finally
    Stream.Free;
  end;
end;

end.

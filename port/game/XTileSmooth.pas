unit XTileSmooth;
{$I oc3.inc}

{ The tile smoother of the native unit XTileSmooth (RTTI unit name): the tile map type TXTileMap, the smoother
  TXTileSmooth (VMT 0x72D6E8, InstanceSize 0x0C: one ordered chain of tile covers) and its list TXTileSmoothList
  (VMT 0x72D754, InstanceSize 0x20). Ported from this repository's decomp/ recovery (including the accepted
  XTileSmooth/XMapCover source revision of decomp/recovered) and the disassembly of decomp/game-g/cossacks.exe.

  The smoothing pass (Sub_0072DD94) rewrites the tile indices of a map region: it must stay bit-exact (map
  generation feeds the shared game state). It is pure integer code. }

interface

uses
  Classes, OSWPersistentClasses, OSWApplicationFileIO, OSWSerializer, XMapCover;

type
  TXTileMap = array of array of Byte;

  TXTileSmooth = class(TObject)
  private
    FCount: Integer;                         { 04 }
    FCovers: array of TXTileCover;           { 08 (Tile index, TileName) }
  public
    constructor Create;
    procedure Sub_0072D858(Struct: TOSWParserStruct);     { load the 'TileName' chain }
  end;

  TXTileSmoothList = class(TPersistentObjectList)
  private
    FProject: TObject;                       { 1C TXProject }
  public
    constructor Create; override;
    destructor Destroy; override;
    function Sub_0072D984(Index: Integer): TXTileSmooth;  { item or nil }
    function Sub_0072D9A8: TXTileSmooth;                  { add a new smoother }
    procedure Sub_0072D9C8(const FileName: AnsiString);   { load from file }
    procedure Sub_0072DA28(Stream: TStream);              { load from stream }
    procedure Sub_0072DABC;                               { resolve tile names to tile indices }
    procedure Sub_0072DB2C(A, B: Integer; var R1, R2: Integer);
    procedure Sub_0072DD94(X0, Y0, X1, Y1: Integer; var Map: TXTileMap; N: Integer);
  published
    property Project: TObject read FProject write FProject;
  end;

implementation

uses
  XProject, XMap, XSeason, XTerrainData, XTile;

{ TXTileSmooth }

{ 0x72D808 }
constructor TXTileSmooth.Create;
begin
  inherited Create;
  SetLength(FCovers, 0);
end;

{ 0x72D858 }
procedure TXTileSmooth.Sub_0072D858(Struct: TOSWParserStruct);
var
  I, N: Integer;
begin
  if Struct = nil then
    Exit;
  FCount := Struct.Sub_008959B0;
  SetLength(FCovers, FCount);
  N := Struct.Sub_008959B0;
  for I := 0 to N - 1 do
    FCovers[I].TileName := Struct.Sub_00895D5C(I).Sub_00896BAC('TileName', '');
end;

{ TXTileSmoothList }

function DefaultTerrainSet(Project: TObject): TXTerrainSet;
begin
  Result := TXProject(Project).FMap.FSeasonSet.GetDefaultSeason;
end;

{ 0x72D91C }
constructor TXTileSmoothList.Create;
begin
  inherited Create;
  FProject := nil;
end;

{ 0x72D958 }
destructor TXTileSmoothList.Destroy;
begin
  Sub_0089E1A0;
  inherited Destroy;
end;

{ 0x72D984 }
function TXTileSmoothList.Sub_0072D984(Index: Integer): TXTileSmooth;
begin
  if (Index > -1) and (Index < FCount) then
    Result := TXTileSmooth(Sub_0089DF30(Index))
  else
    Result := nil;
end;

{ 0x72D9A8 }
function TXTileSmoothList.Sub_0072D9A8: TXTileSmooth;
begin
  Result := TXTileSmooth.Create;
  Sub_0089DD90(Result);
end;

{ 0x72D9C8 }
procedure TXTileSmoothList.Sub_0072D9C8(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(FileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
  try
    Sub_0072DA28(Stream);
  finally
    Stream.Free;
  end;
end;

{ 0x72DA28 }
procedure TXTileSmoothList.Sub_0072DA28(Stream: TStream);
var
  Parser: TOSWParserEx;
  Struct: TOSWParserStruct;
  I, N: Integer;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  Sub_0089E1A0;
  N := Parser.Sub_0089909C;
  for I := 0 to N - 1 do
  begin
    Struct := Parser.Sub_008990A4(I).Sub_008959F8('SmoothTiles');
    Sub_0072D9A8.Sub_0072D858(Struct);
  end;
  Sub_0072DABC;
  Parser.Free;
end;

{ 0x72DABC }
procedure TXTileSmoothList.Sub_0072DABC;
var
  I, J, N, M: Integer;
begin
  N := FCount;
  for I := 0 to N - 1 do
  begin
    M := Sub_0072D984(I).FCount;
    for J := 0 to M - 1 do
      with Sub_0072D984(I).FCovers[J] do
        Tile := DefaultTerrainSet(FProject).Sub_0082E438(TileName);
  end;
end;

{ 0x72DB2C: the replacement tiles for the neighbouring tiles A and B: the chain where both occur closest
  together decides; -1 = keep. }
procedure TXTileSmoothList.Sub_0072DB2C(A, B: Integer; var R1, R2: Integer);
var
  S1, S2: AnsiString;
  I, J, N, M, P1, P2, D: Integer;
  Best, BestIndex, BA, BB: Integer;
begin
  S1 := DefaultTerrainSet(FProject).Sub_0082E2F4(A).FTileBlockName;
  S2 := DefaultTerrainSet(FProject).Sub_0082E2F4(B).FTileBlockName;
  BestIndex := -1;
  Best := MaxInt;
  BA := -1;
  BB := -1;
  N := FCount;
  for I := 0 to N - 1 do
  begin
    P1 := -1;
    P2 := -1;
    M := Sub_0072D984(I).FCount;
    for J := 0 to M - 1 do
    begin
      if Sub_0072D984(I).FCovers[J].TileName = S1 then
        P1 := J;
      if Sub_0072D984(I).FCovers[J].TileName = S2 then
        P2 := J;
    end;
    if (P1 > -1) and (P2 > -1) then
      if Abs(P1 - P2) < Best then
      begin
        Best := Abs(P1 - P2);
        BA := P1;
        BB := P2;
        BestIndex := I;
      end;
  end;
  if BestIndex > -1 then
  begin
    D := BA - BB;
    if Abs(D) = 1 then
    begin
      R1 := -1;
      R2 := -1;
    end
    else if D = 2 then
    begin
      R1 := Sub_0072D984(BestIndex).FCovers[(BA + BB) div 2].Tile;
      R2 := -1;
    end
    else if BB - BA = 2 then
    begin
      R1 := -1;
      R2 := Sub_0072D984(BestIndex).FCovers[(BA + BB) div 2].Tile;
    end
    else if BA < BB then
    begin
      R1 := -1;
      R2 := Sub_0072D984(BestIndex).FCovers[BA + 1].Tile;
    end
    else
    begin
      R1 := Sub_0072D984(BestIndex).FCovers[BB + 1].Tile;
      R2 := -1;
    end;
  end
  else
  begin
    R1 := -1;
    R2 := -1;
  end;
end;

{ 0x72DD94: N smoothing passes over Map[X0..X1, Y0..Y1] (first index X), first along X then along Y }
procedure TXTileSmoothList.Sub_0072DD94(X0, Y0, X1, Y1: Integer; var Map: TXTileMap; N: Integer);
var
  K, I, J, A, B, R1, R2: Integer;
begin
  for K := 0 to N - 1 do
  begin
    for I := X0 to X1 - 1 do
      for J := Y0 to Y1 do
      begin
        A := Map[I][J];
        B := Map[I + 1][J];
        if B <> A then
        begin
          Sub_0072DB2C(A, B, R1, R2);
          if R1 > -1 then
            Map[I][J] := Byte(R1);
          if R2 > -1 then
            Map[I + 1][J] := Byte(R2);
        end;
      end;
    for J := Y0 to Y1 - 1 do
      for I := X0 to X1 do
      begin
        A := Map[I][J];
        B := Map[I][J + 1];
        if B <> A then
        begin
          Sub_0072DB2C(A, B, R1, R2);
          if R1 > -1 then
            Map[I][J] := Byte(R1);
          if R2 > -1 then
            Map[I][J + 1] := Byte(R2);
        end;
      end;
  end;
end;

initialization
  { 0x72DF0C: unit init counter only }

finalization
  { 0x72DEDC: nothing }

end.

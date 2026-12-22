unit TestPatternFiles;

{ The binary part of the map patterns (XPattern 0x75CA34, files data/pattern/*.pattern). The original reads it in
  pieces of 1 to 24 bytes; the port reads the file once and takes the pieces from memory. Every file, also a cut, an
  empty or a damaged one, must give the same grids: ReadInPieces below is the original's way. }

{$I oc3.inc}

interface

uses
  Classes, SysUtils, fpcunit, testregistry, OSWVectorTypes, XPattern,
  OSWApplicationFileIO, OSWPak;

type
  TTestPatternFiles = class(TTestCase)
  private
    FDir: string;
    procedure Compare(const Name: string);
    procedure CompareData(const Data: AnsiString; const Name: string);
  protected
    procedure SetUp; override;
    procedure TearDown; override;
  published
    procedure TestEveryFileOfTheGame;
    procedure TestCutFiles;
    procedure TestOldFormatAndTrailingBytes;
    procedure TestMissingFile;
    procedure TestArchiveEntries;
    procedure TestFileIsClosed;
  end;

implementation

type
  TGrids = record
    Width, Height: Integer;
    HasCliffs, Loaded: Boolean;
    Data: AnsiString;                            { every row of the five grids, with its length in front }
  end;

  { an entry of an archive in memory: the stream class of the game on a made-up archive }
  TSource = (srFile, srPlainEntry, srCodedEntry, srShortReads);

  { a stream that brings at most 7 bytes a read, as a slow or damaged source may }
  TShortStream = class(TMemoryStream)
  public
    function Read(var Buffer; Count: Longint): Longint; override;
  end;

var
  Source: TSource;
  EntryData: AnsiString;                         { the archive: 100 other bytes, then the entry }
  EntrySize: Integer;                            { the size the archive names; the data may be shorter }
  Pak: TOSWPak;
  Backing: TMemoryStream;

function TShortStream.Read(var Buffer; Count: Longint): Longint;
begin
  if Count > 7 then
    Count := 7;
  Result := inherited Read(Buffer, Count);
end;

function MakeStream(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
var
  E: TOSWPakFileTable;
begin
  if Source = srShortReads then
  begin
    Result := TShortStream.Create;
    if EntryData <> '' then
      Result.Write(EntryData[1], Length(EntryData));
    Result.Position := 0;
    Exit;
  end;
  FillChar(E, SizeOf(E), 0);
  E.Offset := 100;
  E.Size := EntrySize;
  E.Stream := Backing;
  E.Flags := Ord(Source = srCodedEntry);
  Result := TOSWPakFileStream.Create(Pak, E, InMemory);
end;

function MadeStreamExists(const FileName: AnsiString): Boolean;
begin
  Result := True;
end;

procedure Add(var S: AnsiString; const Buffer; Count: Integer);
var
  N: Integer;
begin
  N := Length(S);
  SetLength(S, N + 4 + Count);
  Move(Count, S[N + 1], 4);
  if Count > 0 then
    Move(Buffer, S[N + 5], Count);
end;

function GridsOf(P: TXPattern): TGrids;
var
  I, N: Integer;
begin
  Result.Width := P.FWidth;
  Result.Height := P.FHeight;
  Result.HasCliffs := P.FHasCliffs;
  Result.Loaded := P.FLoaded;
  Result.Data := '';
  N := 0;
  for I := 0 to High(P.FMask) do
    Add(Result.Data, Pointer(P.FMask[I])^, Length(P.FMask[I]));
  Add(Result.Data, N, 0);
  for I := 0 to High(P.FHeights) do
    Add(Result.Data, Pointer(P.FHeights[I])^, Length(P.FHeights[I]) * 4);
  Add(Result.Data, N, 0);
  for I := 0 to High(P.FTiles) do
    Add(Result.Data, Pointer(P.FTiles[I])^, Length(P.FTiles[I]) * SizeOf(TXPatternTileCell));
  Add(Result.Data, N, 0);
  for I := 0 to High(P.FCellHeights) do
    Add(Result.Data, Pointer(P.FCellHeights[I])^, Length(P.FCellHeights[I]) * SizeOf(TXPatternHeightCell));
  Add(Result.Data, N, 0);
  for I := 0 to High(P.FCliffs) do
    Add(Result.Data, Pointer(P.FCliffs[I])^, Length(P.FCliffs[I]) * SizeOf(TXPatternCliffCell));
end;

type
  TOldCell = packed record
    Tiles: array[0..3] of Byte;
    Variant: Byte;
  end;

const
  DefaultTileColor: TVector = (1, 1, 1, 1);      { 0x8F616C }

{ 0x75CA34 as the original has it }
procedure ReadInPieces(P: TXPattern; St: TStream);
var
  I, J, Sz: Integer;
  R: TOldCell;
begin
  FillChar(R, SizeOf(R), 0);
  St.Read(P.FWidth, 4);
  St.Read(P.FHeight, 4);
  Dec(P.FWidth);
  Dec(P.FHeight);
  SetLength(P.FMask, P.FHeight, P.FWidth);
  SetLength(P.FHeights, P.FHeight + 1, P.FWidth + 1);
  SetLength(P.FTiles, P.FHeight, P.FWidth);
  SetLength(P.FCellHeights, P.FHeight, P.FWidth);
  SetLength(P.FCliffs, P.FHeight, P.FWidth);
  for I := 0 to P.FHeight - 1 do
    for J := 0 to P.FWidth - 1 do
      St.Read(P.FMask[I][J], 1);
  for I := 0 to P.FHeight do
    for J := 0 to P.FWidth do
      St.Read(P.FHeights[I][J], 4);
  Sz := St.Size;
  if St.Position + P.FWidth * 24 * P.FHeight + P.FWidth * 16 * P.FHeight + P.FWidth * 13 * P.FHeight > St.Size then
  begin
    for I := 0 to P.FHeight - 1 do
      for J := 0 to P.FWidth - 1 do
      begin
        St.Read(R, 5);
        Move(R, P.FTiles[I][J], 4);
        P.FTiles[I][J].Variant := R.Variant;
        P.FTiles[I][J].Color := DefaultTileColor;
      end;
  end
  else
    for I := 0 to P.FHeight - 1 do
      for J := 0 to P.FWidth - 1 do
        St.Read(P.FTiles[I][J], 24);
  for I := 0 to P.FHeight - 1 do
    for J := 0 to P.FWidth - 1 do
      St.Read(P.FCellHeights[I][J], 16);
  if Sz > St.Position then
  begin
    for I := 0 to P.FHeight - 1 do
      for J := 0 to P.FWidth - 1 do
        St.Read(P.FCliffs[I][J], 13);
    P.FHasCliffs := True;
  end;
  Inc(P.FWidth);
  Inc(P.FHeight);
  P.FLoaded := True;
end;

{ a pattern file: W x H points, random bytes in the grids }
function MakeFile(W, H, TileBytes: Integer; Cliffs: Boolean): AnsiString;
var
  I, N: Integer;
  Seed: Cardinal;
begin
  N := 8 + (W - 1) * (H - 1) * (1 + TileBytes + 16) + W * H * 4;
  if Cliffs then
    Inc(N, (W - 1) * (H - 1) * 13);
  SetLength(Result, N);
  Seed := W * 1000 + H;
  for I := 1 to N do
  begin
    Seed := Cardinal(Int64(Seed) * 1664525 + 1013904223);
    Result[I] := AnsiChar(Seed shr 16);
  end;
  Move(W, Result[1], 4);
  Move(H, Result[5], 4);
end;

procedure TTestPatternFiles.SetUp;
begin
  FDir := GetTempDir + 'oc3pattern_' + IntToStr(GetProcessID) + PathDelim;
  ForceDirectories(FDir);
  Source := srFile;
end;

procedure TTestPatternFiles.TearDown;
begin
  vAFIOCreateFileStream := nil;
  vAFIOFileStreamExists := nil;
  DeleteFile(FDir + 'p.pattern');
  RemoveDir(FDir);
end;

{ Name: the whole name of the file without its extension }
procedure TTestPatternFiles.Compare(const Name: string);
var
  C: TXPatternCollection;
  P, Q: TXPattern;
  St: TStream;
  A, B: TGrids;
begin
  C := TXPatternCollection.Create;
  try
    C.FRootDir := '';
    C.FRootExt := '.pattern';
    P := C.Sub_0075D0E4;
    Q := C.Sub_0075D0E4;
    P.FName := Name;
    P.FWidth := 5;                               { the size from the list of patterns; the file has its own }
    P.FHeight := 3;
    Q.FWidth := 5;
    Q.FHeight := 3;
    P.Sub_0075CA34;
    St := Sub_004C32FC(Name + '.pattern', $20, False);
    try
      ReadInPieces(Q, St);
    finally
      St.Free;
    end;
    A := GridsOf(P);
    B := GridsOf(Q);
    AssertEquals(Name + ': width', B.Width, A.Width);
    AssertEquals(Name + ': height', B.Height, A.Height);
    AssertEquals(Name + ': cliffs', B.HasCliffs, A.HasCliffs);
    AssertTrue(Name + ': loaded', A.Loaded);
    AssertEquals(Name + ': bytes', Length(B.Data), Length(A.Data));
    AssertTrue(Name + ': the same grids', A.Data = B.Data);
  finally
    C.Free;
  end;
end;

procedure TTestPatternFiles.CompareData(const Data: AnsiString; const Name: string);
var
  F: TFileStream;
begin
  F := TFileStream.Create(FDir + 'p.pattern', fmCreate);
  try
    if Data <> '' then
      F.WriteBuffer(Data[1], Length(Data));
  finally
    F.Free;
  end;
  try
    Compare(FDir + 'p');
  except
    on E: EAssertionFailedError do
      Fail(Name + ': ' + E.Message);
  end;
end;

procedure TTestPatternFiles.TestEveryFileOfTheGame;
var
  Dir: string;
  SR: TSearchRec;
  N: Integer;
begin
  Dir := GetEnvironmentVariable('OC3_GAME_DIR');
  if Dir = '' then
    Exit;
  Dir := IncludeTrailingPathDelimiter(Dir) + 'data' + PathDelim + 'pattern' + PathDelim;
  N := 0;
  if FindFirst(Dir + '*.pattern', faAnyFile, SR) = 0 then
  begin
    repeat
      Compare(Dir + ChangeFileExt(SR.Name, ''));
      Inc(N);
    until FindNext(SR) <> 0;
    FindClose(SR);
  end;
  AssertTrue('files: ' + IntToStr(N), N > 500);
end;

{ a file that ends anywhere: in the size, in a grid, in the middle of a value }
procedure TTestPatternFiles.TestCutFiles;
var
  S: AnsiString;
  I: Integer;
begin
  S := MakeFile(4, 3, 24, True);
  for I := 0 to Length(S) do
    CompareData(Copy(S, 1, I), 'cut to ' + IntToStr(I));
end;

procedure TTestPatternFiles.TestOldFormatAndTrailingBytes;
var
  S: AnsiString;
  I: Integer;
begin
  S := MakeFile(6, 5, 5, False);                 { 5 bytes a tile, no cliffs }
  for I := Length(S) - 40 to Length(S) do
    CompareData(Copy(S, 1, I), 'old format, cut to ' + IntToStr(I));
  CompareData(S + MakeFile(2, 2, 5, False), 'old format with more bytes');
  CompareData(MakeFile(6, 5, 24, False), 'no cliffs');
  CompareData(MakeFile(6, 5, 24, True) + 'more', 'more bytes');
  CompareData(MakeFile(1, 1, 24, False), 'one point');
end;

procedure TTestPatternFiles.TestMissingFile;
var
  C: TXPatternCollection;
  P: TXPattern;
begin
  C := TXPatternCollection.Create;
  try
    C.FRootDir := FDir;
    C.FRootExt := '.pattern';
    P := C.Sub_0075D0E4;
    P.FName := 'none';
    P.FWidth := 5;
    P.FHeight := 3;
    P.Sub_0075CA34;
    AssertTrue('counts as loaded, as in the original', P.FLoaded);
    AssertEquals('size kept', 503, P.FWidth * 100 + P.FHeight);
    AssertEquals('no grid', 0, Length(P.FMask) + Length(P.FHeights) + Length(P.FTiles));
  finally
    C.Free;
  end;
end;

procedure TTestPatternFiles.TestArchiveEntries;
var
  Whole: AnsiString;
  K: TSource;
  Cut: Integer;
begin
  Whole := MakeFile(4, 3, 24, True);
  Pak := TOSWPak(TOSWPak.NewInstance);
  vAFIOCreateFileStream := @MakeStream;
  vAFIOFileStreamExists := @MadeStreamExists;
  try
    for K := srPlainEntry to srShortReads do
    begin
      Source := K;
      for Cut := 0 to Length(Whole) - 12 do      { the archive is cut: the entry names more bytes than there are }
      begin
        if K = srCodedEntry then
        begin
          EntryData := Whole;                    { the size of the grids is what the key makes of the bytes }
          UniqueString(EntryData);
          Sub_0089C208(@EntryData[1], 0, 8);
        end
        else
          EntryData := Whole;
        EntryData := Copy(EntryData, 1, Length(Whole) - Cut);
        EntrySize := Length(Whole);
        Backing := TMemoryStream.Create;
        try
          Backing.SetSize(100);
          FillChar(Backing.Memory^, 100, $55);
          Backing.Position := 100;
          Backing.Write(EntryData[1], Length(EntryData));
          Pak.FActive := nil;
          Compare(Format('source %d, %d bytes missing', [Ord(K), Cut]));
        finally
          Backing.Free;
        end;
      end;
    end;
  finally
    vAFIOCreateFileStream := nil;
    vAFIOFileStreamExists := nil;
    Pak.FreeInstance;
  end;
end;

{ after loading, the file can be deleted: nothing holds it }
procedure TTestPatternFiles.TestFileIsClosed;
begin
  CompareData(MakeFile(4, 3, 24, True), 'file');
  AssertTrue('deleted', DeleteFile(FDir + 'p.pattern'));
end;

initialization
  RegisterTest(TTestPatternFiles);
end.

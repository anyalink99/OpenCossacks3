unit OSWZipFile;
{$I oc3.inc}

{ ZIP archive container (native unit OSWZipFile, code 0x4A07EC..0x4A1440): local file headers, central directory
  and end record are read and written field by field in the PKZIP layout; entries are deflate streams without the
  zlib header and checksum. Ported from this repository's decomp/ recovery and the disassembly of
  decomp/game-g/cossacks.exe. All on-disk records are packed with fixed-size fields. }

interface

uses
  SysUtils, Classes, ZStream;

type
  { 26 bytes on disk }
  TCommonFileHeader = packed record
    VersionNeededToExtract: Word;
    GeneralPurposeBitFlag: Word;
    CompressionMethod: Word;
    LastModFileTimeDate: LongWord;
    Crc32: LongWord;
    CompressedSize: LongWord;
    UncompressedSize: LongWord;
    FilenameLength: Word;
    ExtraFieldLength: Word;
  end;

  TLocalFile = packed record
    LocalFileHeaderSignature: LongWord;   { 00 }
    CommonFileHeader: TCommonFileHeader;  { 04 }
    FileName: AnsiString;                 { 1E }
    ExtraField: AnsiString;               { 22 }
    CompressedData: AnsiString;           { 26 }
  end;

  TFileHeader = packed record
    CentralFileHeaderSignature: LongWord; { 00 }
    VersionMadeBy: Word;                  { 04 }
    CommonFileHeader: TCommonFileHeader;  { 06 }
    FileCommentLength: Word;              { 20 }
    DiskNumberStart: Word;                { 22 }
    InternalFileAttributes: Word;         { 24 }
    ExternalFileAttributes: LongWord;     { 26 }
    RelativeOffsetOfLocalHeader: LongWord;{ 2A }
    FileName: AnsiString;                 { 2E }
    ExtraField: AnsiString;               { 32 }
    FileComment: AnsiString;              { 36 }
  end;

  { 22 bytes on disk }
  TEndOfCentralDir = packed record
    EndOfCentralDirSignature: LongWord;
    NumberOfThisDisk: Word;
    NumberOfTheDiskWithTheStart: Word;
    TotalNumberOfEntriesOnThisDisk: Word;
    TotalNumberOfEntries: Word;
    SizeOfTheCentralDirectory: LongWord;
    OffsetOfTheStartOfTheCentralDirectory: LongWord;
    ZipfileCommentLength: Word;
  end;

  TZipFile = class(TObject)
  public
    Files: array of TLocalFile;                   { 04 }
    CentralDirectory: array of TFileHeader;       { 08 }
    EndOfCentralDirectory: TEndOfCentralDir;      { 0C }
    ZipFileComment: AnsiString;                   { 24 }
    procedure Sub_004A07EC(const FileName: AnsiString);                    { SaveToFile }
    procedure Sub_004A0844(S: TStream);                                    { SaveToStream }
    procedure Sub_004A0A78(S: TStream);                                    { LoadFromStream }
    procedure Sub_004A0D20(const FileName: AnsiString);                    { LoadFromFile }
    function Sub_004A0D74(Index: Integer): AnsiString;                     { GetUncompressed }
    procedure Sub_004A0F60(i: Integer; Data: Pointer; Size: Integer);      { SetUncompressed }
    procedure Sub_004A1174(const Name: AnsiString; FAttribute: LongWord);  { AddFile }
    function Sub_004A1330: Integer;                                        { GetCount }
    class function Sub_004A1340(S: TStream): Boolean;                      { IsZipStream (position kept) }
  end;

  EZipFileCRCError = class(Exception);

{ IsZipStream without an instance (the method does not use Self) }
function Sub_004A1340(S: TStream): Boolean;
function Sub_004A1390(const S: AnsiString): LongWord;            { CRC-32 of a string }
function Sub_004A13D0(P: Pointer; N: Integer): LongWord;         { CRC-32 of a buffer }

implementation

const
  { 0x008F465C }
  CRCTable: array[0..255] of LongWord = (
    $00000000, $77073096, $EE0E612C, $990951BA, $076DC419, $706AF48F, $E963A535, $9E6495A3,
    $0EDB8832, $79DCB8A4, $E0D5E91E, $97D2D988, $09B64C2B, $7EB17CBD, $E7B82D07, $90BF1D91,
    $1DB71064, $6AB020F2, $F3B97148, $84BE41DE, $1ADAD47D, $6DDDE4EB, $F4D4B551, $83D385C7,
    $136C9856, $646BA8C0, $FD62F97A, $8A65C9EC, $14015C4F, $63066CD9, $FA0F3D63, $8D080DF5,
    $3B6E20C8, $4C69105E, $D56041E4, $A2677172, $3C03E4D1, $4B04D447, $D20D85FD, $A50AB56B,
    $35B5A8FA, $42B2986C, $DBBBC9D6, $ACBCF940, $32D86CE3, $45DF5C75, $DCD60DCF, $ABD13D59,
    $26D930AC, $51DE003A, $C8D75180, $BFD06116, $21B4F4B5, $56B3C423, $CFBA9599, $B8BDA50F,
    $2802B89E, $5F058808, $C60CD9B2, $B10BE924, $2F6F7C87, $58684C11, $C1611DAB, $B6662D3D,
    $76DC4190, $01DB7106, $98D220BC, $EFD5102A, $71B18589, $06B6B51F, $9FBFE4A5, $E8B8D433,
    $7807C9A2, $0F00F934, $9609A88E, $E10E9818, $7F6A0DBB, $086D3D2D, $91646C97, $E6635C01,
    $6B6B51F4, $1C6C6162, $856530D8, $F262004E, $6C0695ED, $1B01A57B, $8208F4C1, $F50FC457,
    $65B0D9C6, $12B7E950, $8BBEB8EA, $FCB9887C, $62DD1DDF, $15DA2D49, $8CD37CF3, $FBD44C65,
    $4DB26158, $3AB551CE, $A3BC0074, $D4BB30E2, $4ADFA541, $3DD895D7, $A4D1C46D, $D3D6F4FB,
    $4369E96A, $346ED9FC, $AD678846, $DA60B8D0, $44042D73, $33031DE5, $AA0A4C5F, $DD0D7CC9,
    $5005713C, $270241AA, $BE0B1010, $C90C2086, $5768B525, $206F85B3, $B966D409, $CE61E49F,
    $5EDEF90E, $29D9C998, $B0D09822, $C7D7A8B4, $59B33D17, $2EB40D81, $B7BD5C3B, $C0BA6CAD,
    $EDB88320, $9ABFB3B6, $03B6E20C, $74B1D29A, $EAD54739, $9DD277AF, $04DB2615, $73DC1683,
    $E3630B12, $94643B84, $0D6D6A3E, $7A6A5AA8, $E40ECF0B, $9309FF9D, $0A00AE27, $7D079EB1,
    $F00F9344, $8708A3D2, $1E01F268, $6906C2FE, $F762575D, $806567CB, $196C3671, $6E6B06E7,
    $FED41B76, $89D32BE0, $10DA7A5A, $67DD4ACC, $F9B9DF6F, $8EBEEFF9, $17B7BE43, $60B08ED5,
    $D6D6A3E8, $A1D1937E, $38D8C2C4, $4FDFF252, $D1BB67F1, $A6BC5767, $3FB506DD, $48B2364B,
    $D80D2BDA, $AF0A1B4C, $36034AF6, $41047A60, $DF60EFC3, $A867DF55, $316E8EEF, $4669BE79,
    $CB61B38C, $BC66831A, $256FD2A0, $5268E236, $CC0C7795, $BB0B4703, $220216B9, $5505262F,
    $C5BA3BBE, $B2BD0B28, $2BB45A92, $5CB36A04, $C2D7FFA7, $B5D0CF31, $2CD99E8B, $5BDEAE1D,
    $9B64C2B0, $EC63F226, $756AA39C, $026D930A, $9C0906A9, $EB0E363F, $72076785, $05005713,
    $95BF4A82, $E2B87A14, $7BB12BAE, $0CB61B38, $92D28E9B, $E5D5BE0D, $7CDCEFB7, $0BDBDF21,
    $86D3D2D4, $F1D4E242, $68DDB3F8, $1FDA836E, $81BE16CD, $F6B9265B, $6FB077E1, $18B74777,
    $88085AE6, $FF0F6A70, $66063BCA, $11010B5C, $8F659EFF, $F862AE69, $616BFFD3, $166CCF45,
    $A00AE278, $D70DD2EE, $4E048354, $3903B3C2, $A7672661, $D06016F7, $4969474D, $3E6E77DB,
    $AED16A4A, $D9D65ADC, $40DF0B66, $37D83BF0, $A9BCAE53, $DEBB9EC5, $47B2CF7F, $30B5FFE9,
    $BDBDF21C, $CABAC28A, $53B39330, $24B4A3A6, $BAD03605, $CDD70693, $54DE5729, $23D967BF,
    $B3667A2E, $C4614AB8, $5D681B02, $2A6F2B94, $B40BBE37, $C30C8EA1, $5A05DF1B, $2D02EF8D);

procedure TZipFile.Sub_004A07EC(const FileName: AnsiString);
var
  S: TFileStream;
begin
  S := TFileStream.Create(FileName, $FFFF);
  try
    Sub_004A0844(S);
  finally
    S.Free;
  end;
end;

procedure TZipFile.Sub_004A0844(S: TStream);
var
  I: Integer;
begin
  for I := 0 to High(Files) do
    with Files[I] do
    begin
      CentralDirectory[I].RelativeOffsetOfLocalHeader := LongWord(S.Position);
      S.Write(LocalFileHeaderSignature, 4);
      if LocalFileHeaderSignature = $04034B50 then
      begin
        S.Write(CommonFileHeader, 26);
        S.Write(PAnsiChar(FileName)^, CommonFileHeader.FilenameLength);
        S.Write(PAnsiChar(ExtraField)^, CommonFileHeader.ExtraFieldLength);
        S.Write(PAnsiChar(CompressedData)^, CommonFileHeader.CompressedSize);
      end;
    end;
  EndOfCentralDirectory.OffsetOfTheStartOfTheCentralDirectory := LongWord(S.Position);
  for I := 0 to High(CentralDirectory) do
    with CentralDirectory[I] do
    begin
      S.Write(CentralFileHeaderSignature, 4);
      S.Write(VersionMadeBy, 2);
      S.Write(CommonFileHeader, 26);
      S.Write(FileCommentLength, 2);
      S.Write(DiskNumberStart, 2);
      S.Write(InternalFileAttributes, 2);
      S.Write(ExternalFileAttributes, 4);
      S.Write(RelativeOffsetOfLocalHeader, 4);
      S.Write(PAnsiChar(FileName)^, Length(FileName));
      S.Write(PAnsiChar(ExtraField)^, Length(ExtraField));
      S.Write(PAnsiChar(FileComment)^, Length(FileComment));
    end;
  with EndOfCentralDirectory do
  begin
    EndOfCentralDirSignature := $06054B50;
    NumberOfThisDisk := 0;
    NumberOfTheDiskWithTheStart := 0;
    TotalNumberOfEntriesOnThisDisk := High(Files) + 1;
    TotalNumberOfEntries := High(Files) + 1;
    SizeOfTheCentralDirectory := LongWord(S.Position) - OffsetOfTheStartOfTheCentralDirectory;
    ZipfileCommentLength := Length(ZipFileComment);
  end;
  S.Write(EndOfCentralDirectory, 22);
  S.Write(PAnsiChar(ZipFileComment)^, Length(ZipFileComment));
end;

procedure TZipFile.Sub_004A0A78(S: TStream);
var
  Signature: LongWord;
  N: Integer;
begin
  N := 0;
  repeat
    Signature := 0;
    S.Read(Signature, 4);
    if S.Size = S.Position then
      Exit;
  until Signature = $04034B50;
  repeat
    if Signature = $04034B50 then
    begin
      Inc(N);
      SetLength(Files, N);
      SetLength(CentralDirectory, N);
      with Files[N - 1] do
      begin
        LocalFileHeaderSignature := Signature;
        S.Read(CommonFileHeader, 26);
        SetLength(FileName, CommonFileHeader.FilenameLength);
        S.Read(PAnsiChar(FileName)^, CommonFileHeader.FilenameLength);
        SetLength(ExtraField, CommonFileHeader.ExtraFieldLength);
        S.Read(PAnsiChar(ExtraField)^, CommonFileHeader.ExtraFieldLength);
        SetLength(CompressedData, CommonFileHeader.CompressedSize);
        S.Read(PAnsiChar(CompressedData)^, CommonFileHeader.CompressedSize);
      end;
    end;
    Signature := 0;
    S.Read(Signature, 4);
  until Signature <> $04034B50;
  N := 0;
  repeat
    if Signature = $02014B50 then
    begin
      Inc(N);
      with CentralDirectory[N - 1] do
      begin
        CentralFileHeaderSignature := Signature;
        S.Read(VersionMadeBy, 2);
        S.Read(CommonFileHeader, 26);
        S.Read(FileCommentLength, 2);
        S.Read(DiskNumberStart, 2);
        S.Read(InternalFileAttributes, 2);
        S.Read(ExternalFileAttributes, 4);
        S.Read(RelativeOffsetOfLocalHeader, 4);
        SetLength(FileName, CommonFileHeader.FilenameLength);
        S.Read(PAnsiChar(FileName)^, CommonFileHeader.FilenameLength);
        SetLength(ExtraField, CommonFileHeader.ExtraFieldLength);
        S.Read(PAnsiChar(ExtraField)^, CommonFileHeader.ExtraFieldLength);
        SetLength(FileComment, FileCommentLength);
        S.Read(PAnsiChar(FileComment)^, FileCommentLength);
      end;
    end;
    Signature := 0;
    S.Read(Signature, 4);
  until Signature <> $02014B50;
  if Signature = $06054B50 then
  begin
    EndOfCentralDirectory.EndOfCentralDirSignature := Signature;
    S.Read(EndOfCentralDirectory.NumberOfThisDisk, 18);
    SetLength(ZipFileComment, EndOfCentralDirectory.ZipfileCommentLength);
    S.Read(PAnsiChar(ZipFileComment)^, EndOfCentralDirectory.ZipfileCommentLength);
  end;
end;

procedure TZipFile.Sub_004A0D20(const FileName: AnsiString);
var
  S: TFileStream;
begin
  S := TFileStream.Create(FileName, $20);
  try
    Sub_004A0A78(S);
  finally
    S.Free;
  end;
end;

function TZipFile.Sub_004A0D74(Index: Integer): AnsiString;
var
  Z: TDecompressionStream;
  Strm: TStringStream;
  Head: AnsiString;
begin
  if (Index < 0) or (Index > High(Files)) then
    raise Exception.Create('Index out of range.');
  Head := #$78#$9C;
  Strm := TStringStream.Create(Head + Files[Index].CompressedData);
  try
    Z := TDecompressionStream.Create(Strm);
    try
      SetLength(Result, Files[Index].CommonFileHeader.UncompressedSize);
      if Z.Read(PAnsiChar(Result)^, Files[Index].CommonFileHeader.UncompressedSize) <>
         Integer(Files[Index].CommonFileHeader.UncompressedSize) then
        Result := '';
    finally
      Z.Free;
    end;
  finally
    Strm.Free;
  end;
  if Sub_004A1390(Result) <> Files[Index].CommonFileHeader.Crc32 then
    raise EZipFileCRCError.CreateFmt('CRC Error in "%s".', [Files[Index].FileName]);
end;

procedure TZipFile.Sub_004A0F60(i: Integer; Data: Pointer; Size: Integer);
var
  Zip: TCompressionStream;
  Strm: TStringStream;
begin
  if i > High(Files) then
    raise Exception.Create('Index out of range.');
  Strm := TStringStream.Create('');
  try
    { PORT: the deflate bytes come from FPC's paszlib instead of the zlib objects linked into the original; the
      archive stays readable by both, the compressed bytes may differ }
    Zip := TCompressionStream.Create(clDefault, Strm);
    try
      Zip.Write(Data^, Size);
    finally
      Zip.Free;
    end;
    Files[i].CompressedData := Copy(Strm.DataString, 3, Length(Strm.DataString) - 6);
    Files[i].LocalFileHeaderSignature := $04034B50;
    with Files[i].CommonFileHeader do
    begin
      VersionNeededToExtract := 20;
      GeneralPurposeBitFlag := 0;
      CompressionMethod := 8;
      LastModFileTimeDate := LongWord(DateTimeToFileDate(Now));
      Crc32 := Sub_004A13D0(Data, Size);
      CompressedSize := Length(Files[i].CompressedData);
      UncompressedSize := Size;
      FilenameLength := Length(Files[i].FileName);
      ExtraFieldLength := Length(Files[i].ExtraField);
    end;
    with CentralDirectory[i] do
    begin
      CentralFileHeaderSignature := $02014B50;
      VersionMadeBy := 20;
      CommonFileHeader := Files[i].CommonFileHeader;
      FileCommentLength := 0;
      DiskNumberStart := 0;
      InternalFileAttributes := 0;
      RelativeOffsetOfLocalHeader := 0;
      FileName := Files[i].FileName;
      ExtraField := Files[i].ExtraField;
      FileComment := '';
    end;
  finally
    Strm.Free;
  end;
end;

procedure TZipFile.Sub_004A1174(const Name: AnsiString; FAttribute: LongWord);
begin
  SetLength(Files, High(Files) + 2);
  SetLength(CentralDirectory, Length(Files));
  Files[High(Files)].FileName := Name;
  Files[High(Files)].CompressedData := '';
  Files[High(Files)].ExtraField := '';
  Files[High(Files)].LocalFileHeaderSignature := $04034B50;
  with Files[High(Files)].CommonFileHeader do
  begin
    VersionNeededToExtract := 20;
    GeneralPurposeBitFlag := 0;
    CompressionMethod := 8;
    LastModFileTimeDate := LongWord(DateTimeToFileDate(Now));
    Crc32 := 0;
    CompressedSize := 0;
    UncompressedSize := 0;
    FilenameLength := Length(Files[High(Files)].FileName);
    ExtraFieldLength := Length(Files[High(Files)].ExtraField);
  end;
  with CentralDirectory[High(Files)] do
  begin
    CentralFileHeaderSignature := $02014B50;
    VersionMadeBy := 20;
    CommonFileHeader := Files[High(Files)].CommonFileHeader;
    FileCommentLength := 0;
    DiskNumberStart := 0;
    InternalFileAttributes := 0;
    ExternalFileAttributes := FAttribute;
    RelativeOffsetOfLocalHeader := 0;
    FileName := Files[High(Files)].FileName;
    ExtraField := Files[High(Files)].ExtraField;
    FileComment := '';
  end;
end;

function TZipFile.Sub_004A1330: Integer;
begin
  Result := High(Files) + 1;
end;

class function TZipFile.Sub_004A1340(S: TStream): Boolean;
var
  P: Int64;
  Signature: LongWord;
begin
  if S <> nil then
  begin
    P := S.Position;
    S.Read(Signature, 4);
    Result := Signature = $04034B50;
    S.Position := P;
  end
  else
    Result := False;
end;

function Sub_004A1340(S: TStream): Boolean;
begin
  Result := TZipFile.Sub_004A1340(S);
end;

function Sub_004A1390(const S: AnsiString): LongWord;
var
  I: Integer;
  C: LongWord;
begin
  C := $FFFFFFFF;
  for I := 0 to Length(S) - 1 do
    C := CRCTable[Byte(Ord(S[I + 1]) xor C)] xor (C shr 8);
  C := C xor $FFFFFFFF;
  Result := C;
end;

function Sub_004A13D0(P: Pointer; N: Integer): LongWord;
var
  I: Integer;
  R: LongWord;
begin
  R := $FFFFFFFF;
  for I := 0 to N - 1 do
    R := CRCTable[Byte(PByte(P)[I] xor Byte(R))] xor (R shr 8);
  R := R xor $FFFFFFFF;
  Result := R;
end;

end.

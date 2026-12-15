unit OSWZipFile;

interface

uses Classes, SysUtils;

type
  TCommonFileHeader = packed record // @size $1A
    VersionNeeded: Word; // @offset $00
    Flags: Word; // @offset $02
    CompressionMethod: Word; // @offset $04
    ModificationTime: Cardinal; // @offset $06
    CRC: Cardinal; // @offset $0A
    CompressedSize: Cardinal; // @offset $0E
    UncompressedSize: Cardinal; // @offset $12
    FileNameLength: Word; // @offset $16
    ExtraFieldLength: Word; // @offset $18
  end;

  TLocalFile = packed record // @size $2A
    Signature: Cardinal; // @offset $00
    Common: TCommonFileHeader; // @offset $04
    FileName: AnsiString; // @offset $1E
    ExtraField: AnsiString; // @offset $22
    CompressedData: AnsiString; // @offset $26
  end;

  TFileHeader = packed record // @size $3A
    Signature: Cardinal; // @offset $00
    VersionMadeBy: Word; // @offset $04
    Common: TCommonFileHeader; // @offset $06
    CommentLength: Word; // @offset $20
    DiskNumber: Word; // @offset $22
    InternalAttributes: Word; // @offset $24
    ExternalAttributes: Cardinal; // @offset $26
    LocalHeaderOffset: Cardinal; // @offset $2A
    FileName: AnsiString; // @offset $2E
    ExtraField: AnsiString; // @offset $32
    Comment: AnsiString; // @offset $36
  end;

  TEndOfCentralDir = packed record // @size $16
    Signature: Cardinal; // @offset $00
    DiskNumber: Word; // @offset $04
    CentralDirectoryDisk: Word; // @offset $06
    DiskEntryCount: Word; // @offset $08
    EntryCount: Word; // @offset $0A
    DirectorySize: Cardinal; // @offset $0C
    DirectoryOffset: Cardinal; // @offset $10
    CommentLength: Word; // @offset $14
  end;

  TZipFile = class(TObject) // @size $28
  private
    FLocalFiles: array of TLocalFile; // @offset $04
    FFileHeaders: array of TFileHeader; // @offset $08
    FEndOfDirectory: TEndOfCentralDir; // @offset $0C
    FComment: AnsiString; // @offset $24
  public
    procedure SaveToFile(const FileName: AnsiString); // @addr $4A07EC
    procedure SaveToStream(Stream: TStream); // @addr $4A0844
    procedure LoadFromStream(Stream: TStream); // @addr $4A0A78
    procedure LoadFromFile(const FileName: AnsiString); // @addr $4A0D20
    function GetUncompressed(Index: Integer): AnsiString; // @addr $4A0D74
    procedure SetUncompressedBuffer(Index: Integer; Buffer: Pointer; Size: Integer); // @addr $4A0F60
    procedure AddFile(const FileName: AnsiString; Attributes: Cardinal); // @addr $4A1174
    function GetCount: Integer; // @addr $4A1330
    class function IsZipStream(Stream: TStream): Boolean; // @addr $4A1340
    procedure SetUncompressed(Index: Integer; const Data: AnsiString); // @unbound
    function GetDateTime(Index: Integer): TDateTime; // @unbound
    procedure SetDateTime(Index: Integer; Value: TDateTime); // @unbound
    function GetName(Index: Integer): AnsiString; // @unbound
    procedure SetName(Index: Integer; const Value: AnsiString); // @unbound
    class function IsZipFile(const FileName: AnsiString): Boolean; // @unbound
  end;

  EZipFileCRCError = class(Exception) // @size $0C
  end;

function ZipCRC32(const Data: AnsiString): Cardinal; overload; // @addr $4A1390 @identity ZipStringCRC32
function ZipCRC32(Data: Pointer; Size: Cardinal): Cardinal; overload; // @addr $4A13D0 @identity ZipBufferCRC32

implementation
// @unit-initialization $4A1438
// @unit-finalization $4A1408

uses ZLib{$IFDEF FPC}, ZStream{$ENDIF};

const
  LocalFileSignature = $04034B50;
  FileHeaderSignature = $02014B50;
  EndOfDirectorySignature = $06054B50;

  ZipCRCTable: array[0..255] of Cardinal = (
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
    $B3667A2E, $C4614AB8, $5D681B02, $2A6F2B94, $B40BBE37, $C30C8EA1, $5A05DF1B, $2D02EF8D
  ); // @addr $8F465C

{ @routine $4A07EC TZipFile_SaveToFile }
procedure TZipFile.SaveToFile(const FileName: AnsiString);
var
  Stream: TFileStream;
begin
  Stream := TFileStream.Create(FileName, fmCreate);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $4A07EC }

{ @routine $4A0844 TZipFile_SaveToStream }
procedure TZipFile.SaveToStream(Stream: TStream);
var
  Index: Integer;
begin
  for Index := 0 to High(FLocalFiles) do
    with FLocalFiles[Index] do
    begin
      FFileHeaders[Index].LocalHeaderOffset := Stream.Position;
      Stream.Write(Signature, SizeOf(Signature));
      if Signature = LocalFileSignature then
      begin
        Stream.Write(Common, SizeOf(Common));
        Stream.Write(PAnsiChar(FileName)^, Common.FileNameLength);
        Stream.Write(PAnsiChar(ExtraField)^, Common.ExtraFieldLength);
        Stream.Write(PAnsiChar(CompressedData)^, Common.CompressedSize);
      end;
    end;
  FEndOfDirectory.DirectoryOffset := Stream.Position;
  for Index := 0 to High(FFileHeaders) do
    with FFileHeaders[Index] do
    begin
      Stream.Write(Signature, SizeOf(Signature));
      Stream.Write(VersionMadeBy, SizeOf(VersionMadeBy));
      Stream.Write(Common, SizeOf(Common));
      Stream.Write(CommentLength, SizeOf(CommentLength));
      Stream.Write(DiskNumber, SizeOf(DiskNumber));
      Stream.Write(InternalAttributes, SizeOf(InternalAttributes));
      Stream.Write(ExternalAttributes, SizeOf(ExternalAttributes));
      Stream.Write(LocalHeaderOffset, SizeOf(LocalHeaderOffset));
      Stream.Write(PAnsiChar(FileName)^, Length(FileName));
      Stream.Write(PAnsiChar(ExtraField)^, Length(ExtraField));
      Stream.Write(PAnsiChar(Comment)^, Length(Comment));
    end;
  with FEndOfDirectory do
  begin
    Signature := EndOfDirectorySignature;
    DiskNumber := 0;
    CentralDirectoryDisk := 0;
    DiskEntryCount := High(FLocalFiles) + 1;
    EntryCount := High(FLocalFiles) + 1;
    DirectorySize := Stream.Position - DirectoryOffset;
    CommentLength := Length(FComment);
  end;
  Stream.Write(FEndOfDirectory, SizeOf(FEndOfDirectory));
  Stream.Write(PAnsiChar(FComment)^, Length(FComment));
end;
{ @end $4A0844 }

{ @routine $4A0A78 TZipFile_LoadFromStream }
procedure TZipFile.LoadFromStream(Stream: TStream);
var
  ScannedSignature: Cardinal;
  Count: Integer;
begin
  Count := 0;
  repeat
    ScannedSignature := 0;
    Stream.Read(ScannedSignature, SizeOf(ScannedSignature));
    if Stream.Position = Stream.Size then Exit;
  until ScannedSignature = LocalFileSignature;
  repeat
    if ScannedSignature = LocalFileSignature then
    begin
      Inc(Count);
      SetLength(FLocalFiles, Count);
      SetLength(FFileHeaders, Count);
      with FLocalFiles[Count - 1] do
      begin
        Signature := ScannedSignature;
        Stream.Read(Common, SizeOf(Common));
        SetLength(FileName, Common.FileNameLength);
        Stream.Read(PAnsiChar(FileName)^, Common.FileNameLength);
        SetLength(ExtraField, Common.ExtraFieldLength);
        Stream.Read(PAnsiChar(ExtraField)^, Common.ExtraFieldLength);
        SetLength(CompressedData, Common.CompressedSize);
        Stream.Read(PAnsiChar(CompressedData)^, Common.CompressedSize);
      end;
    end;
    ScannedSignature := 0;
    Stream.Read(ScannedSignature, SizeOf(ScannedSignature));
  until ScannedSignature <> LocalFileSignature;
  Count := 0;
  repeat
    if ScannedSignature = FileHeaderSignature then
    begin
      Inc(Count);
      with FFileHeaders[Count - 1] do
      begin
        Signature := ScannedSignature;
        Stream.Read(VersionMadeBy, SizeOf(VersionMadeBy));
        Stream.Read(Common, SizeOf(Common));
        Stream.Read(CommentLength, SizeOf(CommentLength));
        Stream.Read(DiskNumber, SizeOf(DiskNumber));
        Stream.Read(InternalAttributes, SizeOf(InternalAttributes));
        Stream.Read(ExternalAttributes, SizeOf(ExternalAttributes));
        Stream.Read(LocalHeaderOffset, SizeOf(LocalHeaderOffset));
        SetLength(FileName, Common.FileNameLength);
        Stream.Read(PAnsiChar(FileName)^, Common.FileNameLength);
        SetLength(ExtraField, Common.ExtraFieldLength);
        Stream.Read(PAnsiChar(ExtraField)^, Common.ExtraFieldLength);
        SetLength(Comment, CommentLength);
        Stream.Read(PAnsiChar(Comment)^, CommentLength);
      end;
    end;
    ScannedSignature := 0;
    Stream.Read(ScannedSignature, SizeOf(ScannedSignature));
  until ScannedSignature <> FileHeaderSignature;
  if ScannedSignature = EndOfDirectorySignature then
  begin
    FEndOfDirectory.Signature := ScannedSignature;
    Stream.Read(FEndOfDirectory.DiskNumber, SizeOf(FEndOfDirectory) - SizeOf(ScannedSignature));
    SetLength(FComment, FEndOfDirectory.CommentLength);
    Stream.Read(PAnsiChar(FComment)^, FEndOfDirectory.CommentLength);
  end;
end;
{ @end $4A0A78 }

{ @routine $4A0D20 TZipFile_LoadFromFile }
procedure TZipFile.LoadFromFile(const FileName: AnsiString);
var
  Stream: TFileStream;
begin
  Stream := TFileStream.Create(FileName, fmOpenRead or fmShareDenyWrite);
  try
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $4A0D20 }

{ @routine $4A0D74 TZipFile_GetUncompressed }
function TZipFile.GetUncompressed(Index: Integer): AnsiString;
var
  Decompressor: TDecompressionStream;
  Stream: TStringStream;
  Prefix: AnsiString;
  ReadBytes: Integer;
  LoadedCRC32: Cardinal;
begin
  if (Index < 0) or (Index > High(FLocalFiles)) then
    raise Exception.Create('Index out of range.');
  Prefix := #120#156;
  Stream := TStringStream.Create(Prefix + FLocalFiles[Index].CompressedData);
  try
    Decompressor := TDecompressionStream.Create(Stream);
    try
      SetLength(Result, FLocalFiles[Index].Common.UncompressedSize);
      ReadBytes := Decompressor.Read(PAnsiChar(Result)^, FLocalFiles[Index].Common.UncompressedSize);
      if ReadBytes <> Integer(FLocalFiles[Index].Common.UncompressedSize) then Result := '';
    finally
      Decompressor.Free;
    end;
  finally
    Stream.Free;
  end;
  LoadedCRC32 := ZipCRC32(Result);
  if LoadedCRC32 <> FLocalFiles[Index].Common.CRC then
    raise EZipFileCRCError.CreateFmt('CRC Error in "%s".', [FLocalFiles[Index].FileName]);
end;
{ @end $4A0D74 }

procedure TZipFile.SetUncompressed(Index: Integer; const Data: AnsiString);
var
  Compressor: TCompressionStream;
  Stream: TStringStream;
begin
  if Index > High(FLocalFiles) then raise Exception.Create('Index out of range.');
  Stream := TStringStream.Create('');
  try
    Compressor := TCompressionStream.Create(clDefault, Stream);
    try
      Compressor.Write(PAnsiChar(Data)^, Length(Data));
    finally
      Compressor.Free;
    end;
    FLocalFiles[Index].CompressedData := Copy(Stream.DataString, 3, Length(Stream.DataString) - 6);
    FLocalFiles[Index].Signature := LocalFileSignature;
    with FLocalFiles[Index].Common do
    begin
      VersionNeeded := 20;
      Flags := 0;
      CompressionMethod := 8;
      ModificationTime := DateTimeToFileDate(Now);
      CRC := ZipCRC32(Data);
      CompressedSize := Length(FLocalFiles[Index].CompressedData);
      UncompressedSize := Length(Data);
      FileNameLength := Length(FLocalFiles[Index].FileName);
      ExtraFieldLength := Length(FLocalFiles[Index].ExtraField);
    end;
    with FFileHeaders[Index] do
    begin
      Signature := FileHeaderSignature;
      VersionMadeBy := 20;
      Common := FLocalFiles[Index].Common;
      CommentLength := 0;
      DiskNumber := 0;
      InternalAttributes := 0;
      LocalHeaderOffset := 0;
      FileName := FLocalFiles[Index].FileName;
      ExtraField := FLocalFiles[Index].ExtraField;
      Comment := '';
    end;
  finally
    Stream.Free;
  end;
end;

{ @routine $4A0F60 TZipFile_SetUncompressedBuffer }
procedure TZipFile.SetUncompressedBuffer(Index: Integer; Buffer: Pointer; Size: Integer);
var
  Compressor: TCompressionStream;
  Stream: TStringStream;
begin
  if Index > High(FLocalFiles) then raise Exception.Create('Index out of range.');
  Stream := TStringStream.Create('');
  try
    Compressor := TCompressionStream.Create(clDefault, Stream);
    try
      Compressor.Write(Buffer^, Size);
    finally
      Compressor.Free;
    end;
    FLocalFiles[Index].CompressedData := Copy(Stream.DataString, 3, Length(Stream.DataString) - 6);
    FLocalFiles[Index].Signature := LocalFileSignature;
    with FLocalFiles[Index].Common do
    begin
      VersionNeeded := 20;
      Flags := 0;
      CompressionMethod := 8;
      ModificationTime := DateTimeToFileDate(Now);
      CRC := ZipCRC32(Buffer, Size);
      CompressedSize := Length(FLocalFiles[Index].CompressedData);
      UncompressedSize := Size;
      FileNameLength := Length(FLocalFiles[Index].FileName);
      ExtraFieldLength := Length(FLocalFiles[Index].ExtraField);
    end;
    with FFileHeaders[Index] do
    begin
      Signature := FileHeaderSignature;
      VersionMadeBy := 20;
      Common := FLocalFiles[Index].Common;
      CommentLength := 0;
      DiskNumber := 0;
      InternalAttributes := 0;
      LocalHeaderOffset := 0;
      FileName := FLocalFiles[Index].FileName;
      ExtraField := FLocalFiles[Index].ExtraField;
      Comment := '';
    end;
  finally
    Stream.Free;
  end;
end;
{ @end $4A0F60 }

{ @routine $4A1174 TZipFile_AddFile }
procedure TZipFile.AddFile(const FileName: AnsiString; Attributes: Cardinal);
begin
  SetLength(FLocalFiles, High(FLocalFiles) + 2);
  SetLength(FFileHeaders, Length(FLocalFiles));
  FLocalFiles[High(FLocalFiles)].FileName := FileName;
  FLocalFiles[High(FLocalFiles)].CompressedData := '';
  FLocalFiles[High(FLocalFiles)].ExtraField := '';
  FLocalFiles[High(FLocalFiles)].Signature := LocalFileSignature;
  with FLocalFiles[High(FLocalFiles)].Common do
  begin
    VersionNeeded := 20;
    Flags := 0;
    CompressionMethod := 8;
    ModificationTime := DateTimeToFileDate(Now);
    CRC := 0;
    CompressedSize := 0;
    UncompressedSize := 0;
    FileNameLength := Length(FLocalFiles[High(FLocalFiles)].FileName);
    ExtraFieldLength := Length(FLocalFiles[High(FLocalFiles)].ExtraField);
  end;
  with FFileHeaders[High(FLocalFiles)] do
  begin
    Signature := FileHeaderSignature;
    VersionMadeBy := 20;
    Common := FLocalFiles[High(FLocalFiles)].Common;
    CommentLength := 0;
    DiskNumber := 0;
    InternalAttributes := 0;
    ExternalAttributes := Attributes;
    LocalHeaderOffset := 0;
    FileName := FLocalFiles[High(FLocalFiles)].FileName;
    ExtraField := FLocalFiles[High(FLocalFiles)].ExtraField;
    Comment := '';
  end;
end;
{ @end $4A1174 }

function TZipFile.GetDateTime(Index: Integer): TDateTime;
begin
  if Index > High(FLocalFiles) then raise Exception.Create('Index out of range.');
  Result := FileDateToDateTime(FLocalFiles[Index].Common.ModificationTime);
end;

procedure TZipFile.SetDateTime(Index: Integer; Value: TDateTime);
begin
  if Index > High(FLocalFiles) then raise Exception.Create('Index out of range.');
  FLocalFiles[Index].Common.ModificationTime := DateTimeToFileDate(Value);
end;

{ @routine $4A1330 TZipFile_GetCount }
function TZipFile.GetCount: Integer;
begin
  Result := High(FLocalFiles) + 1;
end;
{ @end $4A1330 }

function TZipFile.GetName(Index: Integer): AnsiString;
begin
  Result := FLocalFiles[Index].FileName;
end;

procedure TZipFile.SetName(Index: Integer; const Value: AnsiString);
begin
  FLocalFiles[Index].FileName := Value;
end;

class function TZipFile.IsZipFile(const FileName: AnsiString): Boolean;
var
  Stream: TFileStream;
begin
  Stream := TFileStream.Create(FileName, fmOpenRead);
  try
    Result := IsZipStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $4A1340 TZipFile_IsZipStream }
class function TZipFile.IsZipStream(Stream: TStream): Boolean;
var
  Position: Int64;
  Signature: Cardinal;
begin
  if Stream <> nil then
  begin
    Position := Stream.Position;
    Stream.Read(Signature, SizeOf(Signature));
    Result := Signature = LocalFileSignature;
    Stream.Position := Position;
  end
  else
    Result := False;
end;
{ @end $4A1340 }

{ @routine $4A1390 ZipStringCRC32 }
function ZipCRC32(const Data: AnsiString): Cardinal; // @identity ZipStringCRC32
var
  Index: Integer;
  CRC: Cardinal;
begin
  CRC := $FFFFFFFF;
  for Index := 0 to Length(Data) - 1 do
    CRC := (CRC shr 8) xor ZipCRCTable[Byte(CRC) xor Byte(Data[Index + 1])];
  CRC := CRC xor $FFFFFFFF;
  Result := CRC;
end;
{ @end $4A1390 }

{ @routine $4A13D0 ZipBufferCRC32 }
function ZipCRC32(Data: Pointer; Size: Cardinal): Cardinal; // @identity ZipBufferCRC32
var
  Index: Integer;
  CRC: Cardinal;
begin
  CRC := $FFFFFFFF;
  for Index := 0 to Integer(Size) - 1 do
    CRC := (CRC shr 8) xor ZipCRCTable[Byte(CRC) xor Byte(PAnsiChar(Data)[Index])];
  CRC := CRC xor $FFFFFFFF;
  Result := CRC;
end;
{ @end $4A13D0 }

initialization
finalization
end.

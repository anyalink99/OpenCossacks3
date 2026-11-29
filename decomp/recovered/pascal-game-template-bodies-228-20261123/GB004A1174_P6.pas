unit GB004A1174_P6;
//VA 004A1174
//SYM TZipFile.AddFile
//NOTE hand-written: SciZipFile TZipFile.AddFile port (grow both directories, fill the local and central headers of the new entry)
interface
uses SysUtils;
type
TCommonFileHeader = packed record
  VersionNeededToExtract: Word;
  GeneralPurposeBitFlag: Word;
  CompressionMethod: Word;
  LastModFileTimeDate: Longword;
  Crc32: Longword;
  CompressedSize: Longword;
  UncompressedSize: Longword;
  FilenameLength: Word;
  ExtraFieldLength: Word;
end;
TLocalFile = packed record
  LocalFileHeaderSignature: Longword;
  CommonFileHeader: TCommonFileHeader;
  FileName: AnsiString;
  ExtraField: AnsiString;
  CompressedData: AnsiString;
end;
TFileHeader = packed record
  CentralFileHeaderSignature: Longword;
  VersionMadeBy: Word;
  CommonFileHeader: TCommonFileHeader;
  FileCommentLength: Word;
  DiskNumberStart: Word;
  InternalFileAttributes: Word;
  ExternalFileAttributes: Longword;
  RelativeOffsetOfLocalHeader: Longword;
  FileName: AnsiString;
  ExtraField: AnsiString;
  FileComment: AnsiString;
end;
TZipFile = class(TObject)
public
  Files: array of TLocalFile;
  CentralDirectory: array of TFileHeader;
  procedure AddFile(const name: string; FAttribute: Longword);
end;
function dep_0040F008: TDateTime;  { SysUtils.Now }
function dep_0040D5CC(DateTime: TDateTime): Integer;  { SysUtils.DateTimeToFileDate }
implementation
function dep_0040F008: TDateTime; begin Result := 0; end;
function dep_0040D5CC(DateTime: TDateTime): Integer; begin Result := 0; end;
procedure TZipFile.AddFile(const name: string; FAttribute: Longword);
begin
  SetLength(Files, High(Files) + 2);
  SetLength(CentralDirectory, Length(Files));
  Files[High(Files)].FileName := name;
  Files[High(Files)].CompressedData := '';
  Files[High(Files)].ExtraField := '';
  Files[High(Files)].LocalFileHeaderSignature := $04034B50;
  with Files[High(Files)].CommonFileHeader do
  begin
    VersionNeededToExtract := 20;
    GeneralPurposeBitFlag := 0;
    CompressionMethod := 8;
    LastModFileTimeDate := dep_0040D5CC(dep_0040F008);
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
end.

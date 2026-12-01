unit OSWZipFile;

{ OSWZipFile is the game's copy of SciZipFile (IDR _Unit84, 0x4A07EC..0x4A1438). TZipFile: VMT 0x4A0760, instance
  size 0x28, parent TObject, no class TypeInfo, no virtual overrides. The two directories are anonymous dynamic
  arrays: their TypeInfo records `.2` (array of TLocalFile, elSize 42) and `.3` (array of TFileHeader, elSize 58)
  of unit OSWZipFile come from these field declarations. EndOfCentralDirectory (0x0C, 22 bytes) and
  ZipFileComment (0x24) complete the native instance size 0x28, as in SciZipFile.
  Only AddFile (0x4A1174) is implemented here; the other routines of the unit stay native. }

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
TEndOfCentralDir = packed record
  EndOfCentralDirSignature: Longword;
  NumberOfThisDisk: Word;
  NumberOfTheDiskWithTheStart: Word;
  TotalNumberOfEntriesOnThisDisk: Word;
  TotalNumberOfEntries: Word;
  SizeOfTheCentralDirectory: Longword;
  OffsetOfStartOfCentralDirectory: Longword;
  ZipfileCommentLength: Word;
end;
TZipFile = class(TObject)
public
  Files: array of TLocalFile;                    { 04 }
  CentralDirectory: array of TFileHeader;        { 08 }
  EndOfCentralDirectory: TEndOfCentralDir;       { 0C }
  ZipFileComment: string;                        { 24 }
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

unit GB004A0F60_X2;
//VA 004A0F60 SIZE 502
//SYM TZipFile.SetUncompressed
//NOTE hand-written: SciZipFile TZipFile.SetUncompressed port (deflate through TCompressionStream into a TStringStream, then local and central headers); entry extended over its finally stub and the code after the try (TRYCONT)
interface
uses SysUtils, Classes;
type
TCompressionLevel = (clNone, clFastest, clDefault, clMax);  { ZLib.TCompressionLevel }
{ TC00497524 is ZLib.TCompressionStream (VMT 00497570): the prover binds a class reference by this name }
TC00497524 = class(TStream)
public
  constructor dep_004978A0(CompressionLevel: TCompressionLevel; Dest: TStream);
end;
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
  procedure SetUncompressed(i: Integer; Data: Pointer; Size: Integer);
end;
function dep_004A13D0(Data: Pointer; Size: Integer): Longword;  { ZipCRC32 }
function dep_0040F008: TDateTime;  { SysUtils.Now }
function dep_0040D5CC(DateTime: TDateTime): Integer;  { SysUtils.DateTimeToFileDate }
implementation
function dep_0040F008: TDateTime; begin Result := 0; end;
function dep_0040D5CC(DateTime: TDateTime): Integer; begin Result := 0; end;
constructor TC00497524.dep_004978A0(CompressionLevel: TCompressionLevel; Dest: TStream); begin end;
function dep_004A13D0(Data: Pointer; Size: Integer): Longword; begin Result := 0; end;
procedure TZipFile.SetUncompressed(i: Integer; Data: Pointer; Size: Integer);
var
  Zip: TC00497524;
  Strm: TStringStream;
begin
  if i > High(Files) then
    raise Exception.Create('Index out of range.');
  Strm := TStringStream.Create('');
  try
    Zip := TC00497524.dep_004978A0(clDefault, Strm);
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
      LastModFileTimeDate := dep_0040D5CC(dep_0040F008);
      Crc32 := dep_004A13D0(Data, Size);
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
end.

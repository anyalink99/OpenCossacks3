unit OSWZipFile;
{$I oc3.inc}

{ The game's copy of SciZipFile (IDR segment _Unit84; unit name OSWZipFile from the segment's TypeInfo records,
  Q-META12-1), declared by the sixteenth class witness route (class-metadata-witness-16) in place of the accepted
  OSWZipFile revision (decomp/recovered/pascal-game-template-bodies-OSWZipFile-20261130/OSWZipFile.pas) in the declarations group: the record types and
  TZipFile's fields are that unit's declarations verbatim (its AddFile body stays in the accepted code layer), plus
  SciZipFile's EZipFileCRCError, whose VMT (0x4A07D8, InstanceSize $0C, parent Exception, no TypeInfo) the game links
  in the same segment. Only the layout is described. }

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
end;

EZipFileCRCError = class(Exception);

implementation

end.

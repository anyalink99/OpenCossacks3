unit GB004C36D8_CA;
{ OSWApplicationFileIO: GetFileList fills List with the files (not directories) matching Path, plus the files the
  optional file-stream handler adds, and returns the count }

interface

uses SysUtils, Classes;

type
  { OSWPersistentClasses (GLScene PersistentClasses): the list type of FItems/FPaks }
  TPersistentObjectList = class(TPersistent)
  end;
  { _Unit360.TOSWModLibrary (VMT 0x892370, size 0x28) }
  TOSWModLibrary = class(TObject)
  end;
  { _Unit88.TOSWPakCollection (VMT 0x89C098, size 8) }
  TOSWPakCollection = class(TObject)
  private
    FPaks: TPersistentObjectList;      { 04 }
  end;
  { OSWApplicationFileIO.TOSWApplicationFileIO (VMT 0x4C2F0C, size 0x40) }
  TOSWApplicationFileIO = class(TComponent)
  private
    FDlcLibrary: TOSWModLibrary;       { 30 }
    FModLibrary: TOSWModLibrary;       { 34 }
    FPakCollect: TOSWPakCollection;    { 38 }
    FPakPath: AnsiString;              { 3C  cleared by the ctor }
    procedure dep_004C39CC(List: TStrings);
  public
    procedure ScanPaks(const Path: string; Recursive: Boolean);
  published
    property DlcLibrary: TOSWModLibrary read FDlcLibrary;
    property ModLibrary: TOSWModLibrary read FModLibrary;
    property PakCollect: TOSWPakCollection read FPakCollect;
  end;
  { OSWApplicationFileIO: the optional file-stream handler (global 008F4D48) that adds its own files to a listing }
  TAFIOFileStreamHandler = class(TObject)
  public
    procedure dep_004C3CF8(const Path: string; List: TStrings);
  end;

var
  dep_008F4D48: TAFIOFileStreamHandler;

{ OSWApplicationFileIO: its wrappers of the SysUtils file search (native 0x4C3198, 0x4C31C4, 0x4C31CC, same unit) }
function dep_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer;  { FindFirst }
function dep_004C31C4(var F: TSearchRec): Integer;  { FindNext }
procedure dep_004C31CC(var F: TSearchRec);  { FindClose }
function GetFileList(const Path: string; List: TStrings): Integer;

implementation

{ _Unit85: a real dependency of this unit (its path helper 0x4A17E8 is called by 0x4C322C, 0x4C32FC and
  ScanPaks 0x4C3A4C) }
uses GC004C36D8_CA;

function dep_004C3198(const Path: string; Attr: Integer; out F: TSearchRec): Integer; begin Result := 0; end;
function dep_004C31C4(var F: TSearchRec): Integer; begin Result := 0; end;
procedure dep_004C31CC(var F: TSearchRec); begin end;

procedure TAFIOFileStreamHandler.dep_004C3CF8(const Path: string; List: TStrings); begin end;
procedure TOSWApplicationFileIO.dep_004C39CC(List: TStrings); begin end;
procedure TOSWApplicationFileIO.ScanPaks(const Path: string; Recursive: Boolean); begin end;

function GetFileList(const Path: string; List: TStrings): Integer;
var
  SR: TSearchRec;
begin
  try
    List.Clear;
    if dep_004C3198(Path, faAnyFile, SR) = 0 then
    begin
      repeat
        if (SR.Attr and faDirectory) <> faDirectory then
          List.Add(SR.Name);
      until dep_004C31C4(SR) <> 0;
      dep_004C31CC(SR);
    end;
    if dep_008F4D48 <> nil then
      dep_008F4D48.dep_004C3CF8(Path, List);
  finally
    Result := List.Count;
  end;
end;

end.

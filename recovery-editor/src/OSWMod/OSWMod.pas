unit OSWMod;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWPersistentClasses, OSWSerializer, OSWVectorTypes;

type
  TOSWModLib = class;
  TOSWModLibrary = class;
  TOSWModDat = class;

  { InstanceSize 32 }
  TOSWModLib = class(TObject)
  public
    FDirectory: string; // +4
    FileID: array[0..1] of Integer; // +8
    FData: TObject; // +10
    FDisabled: Boolean; // +14
    FFiles: TStrings; // +18
    FLibrary: TOSWModLibrary; // +1C
    destructor Destroy; override; // @00A148F0
    function GetModLastDir: string; // @00A14794
    procedure SetModDir(Folder: string); // @00A147A8
    function GetCountOfFiles: Integer; // @00A1480C
    procedure SetDisabled(Value: Boolean); // @00A14818
    constructor Create(AModLibrary: TOSWModLibrary; S: string); // @00A14850
    procedure Clear; // @00A14924
    function FileExist(const AFileName: string): Boolean; // @00A14930
    function FileIndex(const AFileName: string): Integer; // @00A14948
    function FileStream(const AFileName: string; Mode: Word; InMemory: Boolean): TStream; overload; // @00A149D8
    function FileStream(Index: Integer; Mode: Word; InMemory: Boolean): TStream; overload; // @00A14A04
    procedure Update; // @00A14D2C
    procedure LoadDat; // @00A14D80
    procedure SaveDat; // @00A14E38
    function ExistDat: Boolean; // @00A14EAC
    procedure FreeDat; // @00A14EB8
    function GetOrCreate: TOSWModDat; overload; // @00A14EDC
    function GetOrCreate(Id: Int64): TOSWModDat; overload; // @00A14F10
    function GetOrCreate(const AValue: Int64; S: string): TOSWModDat; overload; // @00A14F58
    function IsRoot: Boolean; // @00A14FE8
    function Index: Integer; // @00A15000
    procedure GetDir(const S: string; AValue: TStringList); // @00A15014
    property ModLastDir: string read GetModLastDir; // ?
    property CountOfFiles: Integer read GetCountOfFiles; // ?
    property Data: TObject read FData write FData; // ?
    property Directory: string read FDirectory write FDirectory;
    property Disabled: Boolean read FDisabled write SetDisabled;
    property Files: TStrings read FFiles write FFiles; // ?
    property ModDir: string write SetModDir; // ?
  end;

  { InstanceSize 40 }
  TOSWModLibrary = class(TObject)
  public
    FLastIndex: Integer; // +4
    FLastPath: string; // +8
    FLastMod: TOSWModLib; // +C
    FDisabled: Boolean; // +10
    FModified: Boolean; // +11
    FFileCount: Integer; // +14
    FIniFile: string; // +18
    FRootDir: string; // +1C
    FField0207: string; // +20
    FItems: TPersistentObjectList; // +24
    destructor Destroy; override; // @00A15350
    procedure SetRootDir(Dir: string); // @00A15194
    function GetCount: Integer; // @00A15230
    function Normalize(Index: string): string; // @00A15238
    procedure Reload; // @00A15254
    constructor Create(S, S2: string); // @00A1526C
    procedure Reset; // @00A153CC
    procedure Preio; // @00A153E8
    procedure Clear; // @00A1541C
    function FindMod(Id: Int64): TOSWModLib; overload; // @00A1543C
    function FindMod(const S: string; Value: Boolean): TOSWModLib; overload; // @00A15488
    function AddMod(Folder: string): TOSWModLib; // @00A15574
    function InsMod(Index: Integer; Folder: string): TOSWModLib; // @00A155E8
    function RemMod(AMod: TOSWModLib): Integer; // @00A15678
    function IndexOf(Folder: string): Integer; overload; // @00A15714
    function IndexOf(AMod: TOSWModLib): Integer; overload; // @00A1579C
    procedure Update; // @00A157A8
    procedure SaveToParser(Node: TOSWParserStruct; WithSteam: Boolean); // @00A15934
    procedure SaveToFile(const FileName: string); // @00A15C58
    procedure LoadFromFile(const AFileName: string); // @00A15D6C
    function GetMod(const AFileName: Integer): TOSWModLib; // @00A15F90
    function FileExists(const AFileName: string): Boolean; // @00A16038
    function FileStream(const AFileName: string; Mode: Word; InMemory: Boolean): TStream; // @00A16120
    procedure First(AMod: TOSWModLib); // @00A16158
    procedure GetDir(const Path: string; List: TStringList); // @00A1618C
    property Count: Integer read GetCount; // ?
    property Disabled: Boolean read FDisabled write FDisabled; // ?
    property FileCount: Integer read FFileCount write FFileCount;
    property IniFile: string read FIniFile write FIniFile;
    property Items: TPersistentObjectList read FItems write FItems; // ?
    property LastIndex: Integer read FLastIndex write FLastIndex; // ?
    property LastMod: TOSWModLib read FLastMod write FLastMod; // ?
    property LastPath: string read FLastPath write FLastPath; // ?
    property Modified: Boolean read FModified write FModified;
    property RootDir: string read FRootDir write SetRootDir;
  end;

  { InstanceSize 96 }
  TOSWModDat = class(TObject)
  public
    ChangeNote: string; // +4
    FPad8: array[0..7] of Byte; // +8
    CreatorAppID: Integer; // +10
    ConsumerAppID: Integer; // +14
    ContentFolder: string; // +18
    PreviewFile: string; // +1C
    FPad20: array[0..7] of Byte; // +20
    TimeCreated: Integer; // +28
    TimeUpdated: Integer; // +2C
    Visibility: Integer; // +30
    Banned: Boolean; // +34
    Title: string; // +38
    Description: string; // +3C
    Metadata: string; // +40
    Tags: TStringList; // +44
    FileName: string; // +48
    FileSize: Integer; // +4C
    PreviewFileSize: Integer; // +50
    URL: string; // +54
    FileType: Integer; // +58
    AcceptedForUse: Boolean; // +5C
    destructor Destroy; override; // @00A16324
    constructor Create(AValue: Int64; S: string); // @00A161C8
    procedure SaveToFile(const AFileName: string); // @00A16354
    procedure LoadFromFile(const S: string); // @00A16730
  end;

function ModsCreateFileStream(const FileName: string; Mode: Word; InMemory: Boolean): TStream; // @00A1430C
function ModsFileStreamExists(const FileName: string): Boolean; // @00A14380
function ModsCountOfFiles: Integer; // @00A143E0
function ExtractLastDir(const Path: string): string; // @00A1442C
function ExtractRelativeDir(Path: string): string; // @00A144C0
function IsAbsolutePath(const Path: string): Boolean; // @00A145A8
function IsRelativePath(const Path: string): Boolean; // @00A145D4
function CountFileSinDir(Dir: string; Recursive: Boolean): Integer; // @00A145E4

implementation

uses
  OSWApplicationFileIO;


function ModsCreateFileStream(const FileName: string; Mode: Word; InMemory: Boolean): TStream; {@00A1430C}
begin
end;

function ModsFileStreamExists(const FileName: string): Boolean; {@00A14380}
begin
end;

function ModsCountOfFiles: Integer; {@00A143E0}
begin
end;

function ExtractLastDir(const Path: string): string; {@00A1442C}
begin
end;

function ExtractRelativeDir(Path: string): string; {@00A144C0}
begin
end;

function IsAbsolutePath(const Path: string): Boolean; {@00A145A8}
begin
end;

function IsRelativePath(const Path: string): Boolean; {@00A145D4}
begin
end;

function CountFileSinDir(Dir: string; Recursive: Boolean): Integer; {@00A145E4}
begin
end;

function TOSWModLib.GetModLastDir: string; {@00A14794}
begin
end;

procedure TOSWModLib.SetModDir(Folder: string); {@00A147A8}
begin
end;

function TOSWModLib.GetCountOfFiles: Integer; {@00A1480C}
begin
end;

procedure TOSWModLib.SetDisabled(Value: Boolean); {@00A14818}
begin
end;

constructor TOSWModLib.Create(AModLibrary: TOSWModLibrary; S: string); {@00A14850}
begin
end;

destructor TOSWModLib.Destroy; {@00A148F0}
begin
end;

procedure TOSWModLib.Clear; {@00A14924}
begin
end;

function TOSWModLib.FileExist(const AFileName: string): Boolean; {@00A14930}
begin
end;

function TOSWModLib.FileIndex(const AFileName: string): Integer; {@00A14948}
begin
end;

function TOSWModLib.FileStream(const AFileName: string; Mode: Word; InMemory: Boolean): TStream; {@00A149D8}
begin
end;

function TOSWModLib.FileStream(Index: Integer; Mode: Word; InMemory: Boolean): TStream; {@00A14A04}
begin
end;

procedure TOSWModLib.Update; {@00A14D2C}
begin
end;

procedure TOSWModLib.LoadDat; {@00A14D80}
begin
end;

procedure TOSWModLib.SaveDat; {@00A14E38}
begin
end;

function TOSWModLib.ExistDat: Boolean; {@00A14EAC}
begin
end;

procedure TOSWModLib.FreeDat; {@00A14EB8}
begin
end;

function TOSWModLib.GetOrCreate: TOSWModDat; {@00A14EDC}
begin
end;

function TOSWModLib.GetOrCreate(Id: Int64): TOSWModDat; {@00A14F10}
begin
end;

function TOSWModLib.GetOrCreate(const AValue: Int64; S: string): TOSWModDat; {@00A14F58}
begin
end;

function TOSWModLib.IsRoot: Boolean; {@00A14FE8}
begin
end;

function TOSWModLib.Index: Integer; {@00A15000}
begin
end;

procedure TOSWModLib.GetDir(const S: string; AValue: TStringList); {@00A15014}
begin
end;

procedure TOSWModLibrary.SetRootDir(Dir: string); {@00A15194}
begin
end;

function TOSWModLibrary.GetCount: Integer; {@00A15230}
begin
end;

function TOSWModLibrary.Normalize(Index: string): string; {@00A15238}
begin
end;

procedure TOSWModLibrary.Reload; {@00A15254}
begin
end;

constructor TOSWModLibrary.Create(S, S2: string); {@00A1526C}
begin
end;

destructor TOSWModLibrary.Destroy; {@00A15350}
begin
end;

procedure TOSWModLibrary.Reset; {@00A153CC}
begin
end;

procedure TOSWModLibrary.Preio; {@00A153E8}
begin
end;

procedure TOSWModLibrary.Clear; {@00A1541C}
begin
end;

function TOSWModLibrary.FindMod(Id: Int64): TOSWModLib; {@00A1543C}
begin
end;

function TOSWModLibrary.FindMod(const S: string; Value: Boolean): TOSWModLib; {@00A15488}
begin
end;

function TOSWModLibrary.AddMod(Folder: string): TOSWModLib; {@00A15574}
begin
end;

function TOSWModLibrary.InsMod(Index: Integer; Folder: string): TOSWModLib; {@00A155E8}
begin
end;

function TOSWModLibrary.RemMod(AMod: TOSWModLib): Integer; {@00A15678}
begin
end;

function TOSWModLibrary.IndexOf(Folder: string): Integer; {@00A15714}
begin
end;

function TOSWModLibrary.IndexOf(AMod: TOSWModLib): Integer; {@00A1579C}
begin
end;

procedure TOSWModLibrary.Update;
var
  Mask: string;
  SearchRec: TSearchRec;
begin
  try
    Clear;
    Mask := FRootDir + '\' + '*';
    if OSWFindFirst(Mask, -1, SearchRec) = 0 then
    begin
      repeat
        if (SearchRec.Attr and faDirectory = faDirectory) and (SearchRec.Name <> '.') and (SearchRec.Name <> '..') then
          AddMod(FRootDir + '\' + SearchRec.Name);
      until OSWFindNext(SearchRec) <> 0;
      OSWFindClose(SearchRec);
    end;
    Preio;
  except
  end;
end;

procedure TOSWModLibrary.SaveToParser(Node: TOSWParserStruct; WithSteam: Boolean); {@00A15934}
begin
end;

procedure TOSWModLibrary.SaveToFile(const FileName: string); {@00A15C58}
begin
end;

procedure TOSWModLibrary.LoadFromFile(const AFileName: string); {@00A15D6C}
begin
end;

function TOSWModLibrary.GetMod(const AFileName: Integer): TOSWModLib; {@00A15F90}
begin
end;

function TOSWModLibrary.FileExists(const AFileName: string): Boolean; {@00A16038}
begin
end;

function TOSWModLibrary.FileStream(const AFileName: string; Mode: Word; InMemory: Boolean): TStream; {@00A16120}
begin
end;

procedure TOSWModLibrary.First(AMod: TOSWModLib); {@00A16158}
begin
end;

procedure TOSWModLibrary.GetDir(const Path: string; List: TStringList); {@00A1618C}
begin
end;

constructor TOSWModDat.Create(AValue: Int64; S: string); {@00A161C8}
begin
end;

destructor TOSWModDat.Destroy; {@00A16324}
begin
end;

procedure TOSWModDat.SaveToFile(const AFileName: string); {@00A16354}
begin
end;

procedure TOSWModDat.LoadFromFile(const S: string); {@00A16730}
begin
end;

end.

unit OSWModLibrary;

{ The game's mod library unit (_Unit360 in the IDR segments; the native unit has no name in the image).
  TOSWModDat (size 0x60): the Workshop details of a mod, saved with the SteamUGCDetails_t key names.
  TOSWModLib (VMT 0x892304, size 0x20): one installed or subscribed mod. Field layouts as round 277 proved them
  (game-template-bodies-277-20261123, 0x705024); the methods stay native: Save (0x892FA4) and the path test
  (0x892740) are dep_<VA> boundaries. }

interface

uses Classes;

type
  TOSWModDat = class(TObject)
  private
    FChangeNote: AnsiString;             { 04 }
    FPublishedFileID: UInt64;            { 08 }
    FCreatorAppID: Integer;              { 10 }
    FConsumerAppID: Integer;             { 14 }
    FContentFolder: AnsiString;          { 18 }
    FPreviewFile: AnsiString;            { 1C }
    FOwnerSteamID: UInt64;               { 20 }
    FTimeCreated: Integer;               { 28 }
    FTimeUpdated: Integer;               { 2C }
    FVisibility: Integer;                { 30 }
    FBanned: Boolean;                    { 34 }
    FTitle: AnsiString;                  { 38 }
    FDescription: AnsiString;            { 3C }
    FMetadata: AnsiString;               { 40 }
    FTags: TStringList;                  { 44 }
    FFileName: AnsiString;               { 48 }
    FFileSize: Integer;                  { 4C }
    FPreviewFileSize: Integer;           { 50 }
    FURL: AnsiString;                    { 54 }
    FFileType: Integer;                  { 58 }
    FAcceptedForUse: Boolean;            { 5C }
  public
    property ChangeNote: AnsiString read FChangeNote;
    property PreviewFile: AnsiString read FPreviewFile;
    property Visibility: Integer read FVisibility;
    property Title: AnsiString read FTitle;
    property Description: AnsiString read FDescription;
    property Tags: TStringList read FTags;
  end;

  TOSWModLibrary = class(TObject)
  end;

  TOSWModLib = class(TObject)
  private
    FFolder: AnsiString;                 { 04 }
    FPublishedFileID: UInt64;            { 08 }
    FDetails: TOSWModDat;                { 10 }
    FDisabled: Boolean;                  { 14 }
    FFiles: TStringList;                 { 18 }
    FLibrary: TOSWModLibrary;            { 1C }
  public
    procedure dep_00892FA4;              { Save }
    property Folder: AnsiString read FFolder;
    property PublishedFileID: UInt64 read FPublishedFileID;
    property Details: TOSWModDat read FDetails;
  end;

function dep_00892740(const Path: AnsiString): Boolean;   { the path is relative }

implementation

procedure TOSWModLib.dep_00892FA4;
begin
end;

function dep_00892740(const Path: AnsiString): Boolean;
begin
  Result := False;
end;

end.

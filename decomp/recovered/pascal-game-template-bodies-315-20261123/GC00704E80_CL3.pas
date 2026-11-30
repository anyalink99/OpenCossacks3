unit GC00704E80_CL3;

{ OSW mod library classes, the application file IO object vAFIO (0x8F4D44) and the steam_api entry points
  loaded at run time (procedure variables of the Steam import unit) }

interface

uses Classes;

type
  { ---- _Unit360 (OSW mod library) and OSWApplicationFileIO: reconstructed declarations (CL3, wave 5) ----
    Evidence: TOSWModLib (VMT 0x892304, size 0x20): ctor 0x8929BC, Destroy 0x892A5C, fields as CL2 (rules/CL2,
    SteamUGCDetails_t key names of 0x8944C0); InLibraryFolder 0x893154 = Pos(FLibrary.FPath, FFolder) = 1.
    TOSWModLibrary (VMT 0x892370, size 0x28): ctor 0x8933D8 (F10/F11 := False, F20 := literal, F24 :=
    TPersistentObjectList.Create, SetPath 0x893300 stores F1C, 0x893ED8 gets the file name kept at F18), reset
    0x893538 (F4 := -1, F8 := '', FC := 0), Clear 0x893588 (F24.Clear, F14 := 0), Count 0x89339C = F24.FCount,
    Items 0x8933A4 = F24.FList[I] with bounds test, SaveToFile 0x893DC4 (one const string parameter: eax/edx only).
    TOSWPakCollection (VMT 0x89C098, size 8): ctor 0x89CD54 (F4 := TPersistentObjectList.Create).
    TOSWApplicationFileIO (VMT 0x4C2F0C, size 0x40, TComponent): RTTI published DlcLibrary (+30), ModLibrary (+34),
    PakCollect (+38); ctor 0x4C37DC clears the string at +3C and stores Self in vAFIO (0x8F4D44); one new
    virtual (slot 12 = 0x4C3984). }

  { OSWPersistentClasses (GLScene PersistentClasses): the list type of FItems/FPaks; its members are not used here }
  TPersistentObject = class(TPersistent, IInterface)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  end;
  TPersistentObjectList = class(TPersistentObject)
  end;

  TOSWModLibrary = class;

  { _Unit360.TOSWModDat (VMT 0x892420, size 0x60): Workshop details of a mod (CL2, SteamUGCDetails_t keys) }
  TOSWModDat = class(TObject)
  private
    FChangeNote: AnsiString;           { 04 }
    FPublishedFileID: UInt64;          { 08 }
    FCreatorAppID: Integer;            { 10 }
    FConsumerAppID: Integer;           { 14 }
    FContentFolder: AnsiString;        { 18 }
    FPreviewFile: AnsiString;          { 1C }
    FOwnerSteamID: UInt64;             { 20 }
    FTimeCreated: Integer;             { 28 }
    FTimeUpdated: Integer;             { 2C }
    FVisibility: Integer;              { 30 }
    FBanned: Boolean;                  { 34 }
    FTitle: AnsiString;                { 38 }
    FDescription: AnsiString;          { 3C }
    FMetadata: AnsiString;             { 40 }
    FTags: TStringList;                { 44 }
    FFileName: AnsiString;             { 48 }
    FFileSize: Integer;                { 4C }
    FPreviewFileSize: Integer;         { 50 }
    FURL: AnsiString;                  { 54 }
    FFileType: Integer;                { 58 }
    FAcceptedForUse: Boolean;          { 5C }
  end;

  { _Unit360.TOSWModLib (VMT 0x892304, size 0x20): one installed or subscribed mod }
  TOSWModLib = class(TObject)
  private
    FFolder: AnsiString;               { 04 }
    FPublishedFileID: UInt64;          { 08 }
    FDetails: TOSWModDat;              { 10 }
    FDisabled: Boolean;                { 14 }
    FFiles: TStringList;               { 18 }
    FLibrary: TOSWModLibrary;          { 1C }
  public
    function dep_00893154: Boolean;    { InLibraryFolder: Pos(FLibrary.FPath, FFolder) = 1 }
    property PublishedFileID: UInt64 read FPublishedFileID;
  end;

  { _Unit360.TOSWModLibrary (VMT 0x892370, size 0x28): the mods of one folder, saved to FFileName }
  TOSWModLibrary = class(TObject)
  private
    FFindIndex: Integer;               { 04  reset to -1 by 0x893538 }
    FFindName: AnsiString;             { 08  reset to '' by 0x893538 }
    FFindCount: Integer;               { 0C  reset to 0 by 0x893538 }
    FLoading: Boolean;                 { 10  False in the ctor }
    FModified: Boolean;                { 11  False in the ctor; tested before saving }
    FUpdateCount: Integer;             { 14  zeroed by Clear 0x893588 }
    FFileName: AnsiString;             { 18  passed to SaveToFile }
    FPath: AnsiString;                 { 1C  set by 0x893300 (StringReplace of the folder) }
    FMask: AnsiString;                 { 20  literal assigned in the ctor }
    FItems: TPersistentObjectList;     { 24 }
  public
    function dep_0089339C: Integer;                   { Count }
    function dep_008933A4(Index: Integer): TOSWModLib; { Items }
    procedure dep_008937E4(AMod: TOSWModLib);         { Remove }
    procedure dep_00893DC4(const FileName: AnsiString); { SaveToFile }
    property Count: Integer read dep_0089339C;
    property Items[Index: Integer]: TOSWModLib read dep_008933A4; default;
    property Modified: Boolean read FModified;
    property FileName: AnsiString read FFileName;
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
    FBasePath: AnsiString;             { 3C  cleared by the ctor }
  published
    property DlcLibrary: TOSWModLibrary read FDlcLibrary;
    property ModLibrary: TOSWModLibrary read FModLibrary;
    property PakCollect: TOSWPakCollection read FPakCollect;
  end;

var
  dep_008F4D44: TOSWApplicationFileIO;                                    { vAFIO }
  dep_00904C88: function: Integer; cdecl;                                 { GetNumSubscribedItems }
  dep_00904C8C: function(Items: Pointer; MaxEntries: Integer): Integer; cdecl; { GetSubscribedItems }

implementation

function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
function TOSWModLib.dep_00893154: Boolean; begin Result := False; end;
function TOSWModLibrary.dep_0089339C: Integer; begin Result := 0; end;
function TOSWModLibrary.dep_008933A4(Index: Integer): TOSWModLib; begin Result := nil; end;
procedure TOSWModLibrary.dep_008937E4(AMod: TOSWModLib); begin end;
procedure TOSWModLibrary.dep_00893DC4(const FileName: AnsiString); begin end;
end.

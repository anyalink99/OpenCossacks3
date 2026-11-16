unit SoundUnload;
{$C-}{$R-}{$Q-}{$B-}
interface
type
  TSoundSourceView = class(TObject)
    Gap004: array[0..$f] of Byte;
    SourceId: Pointer;
    Gap018: array[0..$2c] of Byte;
    Requested: Boolean;
    procedure Unload(Enabled: Boolean);
  end;
  TSoundEngineView = class(TObject)
    procedure Slot00; virtual;
    procedure Slot01; virtual;
    procedure Slot02; virtual;
    procedure Slot03; virtual;
    procedure Slot04; virtual;
    procedure Slot05; virtual;
    procedure Slot06; virtual;
    procedure Slot07; virtual;
    procedure Slot08; virtual;
    procedure Slot09; virtual;
    procedure Slot10; virtual;
    procedure Slot11; virtual;
    procedure Slot12; virtual;
    procedure Slot13; virtual;
    procedure Slot14; virtual;
    procedure Slot15; virtual;
    procedure Slot16; virtual;
    function HasSource(SourceId: Pointer): Boolean; virtual;
    procedure Preload(Source: TSoundSourceView); virtual;
  end;
  TSoundManagerView = class(TObject)
    function GetEngine: TSoundEngineView;
  end;
  TSoundNameMapView = class(TObject)
    function Find(const Name: AnsiString): TSoundSourceView;
  end;
  TSoundSampleListView = class(TObject)
    Gap004: array[0..$2b] of Byte;
    Names: TSoundNameMapView;
    function Count: Integer;
    function GetItem(Index: Integer): TSoundSourceView;
  end;
  TSoundLibraryView = class(TObject)
    Gap004: array[0..7] of Byte;
    Samples: TSoundSampleListView;
  end;
  TSoundLibraryListView = class(TObject)
    function Find(const Name: AnsiString): TSoundLibraryView;
  end;
  TSoundAssetView = class(TObject)
    Gap004: array[0..$73] of Byte;
    Libraries: TSoundLibraryListView;
  end;
  TAmbientEntryView = class(TObject)
    Gap004: array[0..$b] of Byte;
    SoundName: AnsiString;
  end;
  TAmbientEntryListView = class(TObject)
    function Count: Integer;
    function GetItem(Index: Integer): TAmbientEntryView;
  end;
  TAmbientGroupView = class(TObject)
    Gap004: array[0..3] of Byte;
    Entries: TAmbientEntryListView;
  end;
  TAmbientGroupsView = class(TObject)
    Gap004: array[0..$b] of Byte;
    SourceList: TSoundSampleListView;
    function Count: Integer;
    function GetItem(Index: Integer): TAmbientGroupView;
  end;
  TSubManagerView = class(TObject)
    Gap004: array[0..$4b] of Byte;
    Assets: TSoundAssetView;
    Gap054: array[0..$33] of Byte;
    SoundManager: TSoundManagerView;
    function GetAmbientGroups: TAmbientGroupsView;
  end;
  TScriptRootView = class(TObject)
    Gap004: array[0..$47] of Byte;
    SubManager: TSubManagerView;
  end;

function GetDMScriptRoot: TScriptRootView;
procedure SoundManagerUnloadSource(const LibraryName, SoundName: AnsiString); stdcall;
procedure SoundManagerUnloadLibrary(const LibraryName: AnsiString); stdcall;
function SoundManagerPreloadSource(const LibraryName, SoundName: AnsiString): Boolean; stdcall;
function SoundManagerRequestAmbientThreads: Boolean; stdcall;
function SoundManagerUnloadAmbientThreads: Boolean; stdcall;

implementation
uses SysUtils;
function GetDMScriptRoot: TScriptRootView;
begin raise Exception.Create('Retained native boundary'); end;
procedure TSoundEngineView.Slot00; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot01; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot02; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot03; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot04; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot05; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot06; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot07; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot08; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot09; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot10; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot11; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot12; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot13; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot14; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot15; begin raise Exception.Create('Retained native slot'); end;
procedure TSoundEngineView.Slot16; begin raise Exception.Create('Retained native slot'); end;
function TSoundEngineView.HasSource(SourceId: Pointer): Boolean;
begin raise Exception.Create('Retained native boundary'); end;
procedure TSoundEngineView.Preload(Source: TSoundSourceView);
begin raise Exception.Create('Retained native boundary'); end;
function TSoundManagerView.GetEngine: TSoundEngineView;
begin raise Exception.Create('Retained native boundary'); end;
procedure TSoundSourceView.Unload(Enabled: Boolean);
begin raise Exception.Create('Retained native boundary'); end;
function TSoundNameMapView.Find(const Name: AnsiString): TSoundSourceView;
begin raise Exception.Create('Retained native boundary'); end;
function TSoundSampleListView.Count: Integer;
begin raise Exception.Create('Retained native boundary'); end;
function TSoundSampleListView.GetItem(Index: Integer): TSoundSourceView;
begin raise Exception.Create('Retained native boundary'); end;
function TSoundLibraryListView.Find(const Name: AnsiString): TSoundLibraryView;
begin raise Exception.Create('Retained native boundary'); end;
function TAmbientEntryListView.Count: Integer;
begin raise Exception.Create('Retained native boundary'); end;
function TAmbientEntryListView.GetItem(Index: Integer): TAmbientEntryView;
begin raise Exception.Create('Retained native boundary'); end;
function TAmbientGroupsView.Count: Integer;
begin raise Exception.Create('Retained native boundary'); end;
function TAmbientGroupsView.GetItem(Index: Integer): TAmbientGroupView;
begin raise Exception.Create('Retained native boundary'); end;
function TSubManagerView.GetAmbientGroups: TAmbientGroupsView;
begin raise Exception.Create('Retained native boundary'); end;

procedure SoundManagerUnloadSource(const LibraryName, SoundName: AnsiString); stdcall;
var LibraryItem: TSoundLibraryView; Source: TSoundSourceView;
begin
  LibraryItem:=GetDMScriptRoot.SubManager.Assets.Libraries.Find(LibraryName);
  if LibraryItem<>nil then begin
    Source:=LibraryItem.Samples.Names.Find(SoundName);
    if Source<>nil then Source.Unload(False);
  end;
end;

procedure SoundManagerUnloadLibrary(const LibraryName: AnsiString); stdcall;
var LibraryItem: TSoundLibraryView; Source: TSoundSourceView; Index: Integer;
begin
  LibraryItem:=GetDMScriptRoot.SubManager.Assets.Libraries.Find(LibraryName);
  if LibraryItem<>nil then
    for Index:=LibraryItem.Samples.Count-1 downto 0 do begin
      Source:=LibraryItem.Samples.GetItem(Index);
      if Source<>nil then Source.Unload(False);
    end;
end;

function SoundManagerPreloadSource(const LibraryName, SoundName: AnsiString): Boolean; stdcall;
var LibraryItem: TSoundLibraryView; Source: TSoundSourceView; Loaded: array[0..0] of Boolean;
begin
  Loaded[0]:=False;
  LibraryItem:=GetDMScriptRoot.SubManager.Assets.Libraries.Find(LibraryName);
  if LibraryItem<>nil then
    if GetDMScriptRoot.SubManager.SoundManager.GetEngine<>nil then begin
      Source:=LibraryItem.Samples.Names.Find(SoundName);
      if Source<>nil then begin
        if not GetDMScriptRoot.SubManager.SoundManager.GetEngine.HasSource(Source.SourceId) then
          GetDMScriptRoot.SubManager.SoundManager.GetEngine.Preload(Source);
        Loaded[0]:=GetDMScriptRoot.SubManager.SoundManager.GetEngine.HasSource(Source.SourceId);
        Source.Requested:=True;
      end;
    end;
  Result:=Loaded[0];
end;

function SoundManagerRequestAmbientThreads: Boolean; stdcall;
var GroupIndex, EntryIndex: Integer; Group: TAmbientGroupView;
    Source: TSoundSourceView;
begin
  for GroupIndex:=GetDMScriptRoot.SubManager.GetAmbientGroups.Count-1 downto 0 do begin
    Group:=GetDMScriptRoot.SubManager.GetAmbientGroups.GetItem(GroupIndex);
    for EntryIndex:=Group.Entries.Count-1 downto 0 do begin
      Source:=GetDMScriptRoot.SubManager.GetAmbientGroups.SourceList.Names.Find(
        Group.Entries.GetItem(EntryIndex).SoundName);
      if Source<>nil then Source.Requested:=True;
    end;
  end;
  Result:=True;
end;

function SoundManagerUnloadAmbientThreads: Boolean; stdcall;
var GroupIndex, EntryIndex: Integer; Group: TAmbientGroupView;
    Source: TSoundSourceView;
begin
  for GroupIndex:=GetDMScriptRoot.SubManager.GetAmbientGroups.Count-1 downto 0 do begin
    Group:=GetDMScriptRoot.SubManager.GetAmbientGroups.GetItem(GroupIndex);
    for EntryIndex:=Group.Entries.Count-1 downto 0 do begin
      Source:=GetDMScriptRoot.SubManager.GetAmbientGroups.SourceList.Names.Find(
        Group.Entries.GetItem(EntryIndex).SoundName);
      if Source<>nil then Source.Unload(False);
    end;
  end;
  Result:=True;
end;


end.

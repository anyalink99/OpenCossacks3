unit GB00705024_CL2;

{ XDScriptSteamAPP: publishes a mod to the Steam Workshop: once per manager, it
  remembers the mod, starts a Steam item update for its published file and passes
  the title, description, visibility, content folder and preview file (relative
  paths resolved against the executable folder), the tag list and the change note. }
// {TAIL 14} the index entry ends at the finally block's ret; the handler tail follows

interface

uses Classes, GC00705024_CL2;

type
  { dsBase.TDSBaseObject (size 0x18): a named object of a compiled DScript program }
  TDSBaseObject = class(TObject)
  private
    FName: AnsiString;
    FOwner: TDSBaseObject;
    FTag: Integer;
    FFlags: Integer;
    FAddress: Pointer;          { entry point once compiled }
  end;

  { OSWVectorLists }
  TPersistentObject = class(TPersistent)
  end;
  TBaseList = class(TPersistentObject)
  end;
  TPtrList = class(TBaseList)
  end;

  { OSWCadencer / OSWMisc }
  TOSWCadencer = class(TComponent)
  end;
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(Sender: TObject); virtual;
  end;

  { _Unit360 (OSWMod): Workshop details of a mod, saved with the SteamUGCDetails_t key names (size 0x60) }
  TOSWModDat = class(TObject)
  private
    FChangeNote: AnsiString;
    FPublishedFileID: UInt64;
    FCreatorAppID: Integer;
    FConsumerAppID: Integer;
    FContentFolder: AnsiString;
    FPreviewFile: AnsiString;
    FOwnerSteamID: UInt64;
    FTimeCreated: Integer;
    FTimeUpdated: Integer;
    FVisibility: Integer;
    FBanned: Boolean;
    FTitle: AnsiString;
    FDescription: AnsiString;
    FMetadata: AnsiString;
    FTags: TStringList;
    FFileName: AnsiString;
    FFileSize: Integer;
    FPreviewFileSize: Integer;
    FURL: AnsiString;
    FFileType: Integer;
    FAcceptedForUse: Boolean;
  end;

  TOSWModLibrary = class(TObject)
  end;

  { _Unit360 (OSWMod): one installed mod (size 0x20) }
  TOSWModLib = class(TObject)
  private
    FFolder: AnsiString;
    FPublishedFileID: UInt64;
    FDetails: TOSWModDat;
    FDisabled: Boolean;
    FFiles: TStringList;
    FLibrary: TOSWModLibrary;
  public
    procedure dep_00892FA4;     { Save }
  end;

  { steamwraptypes: the callback table handed to steamwrap by value }
  TSteamCallbacks = array[0..144] of Pointer;

  { XDScriptSteamAPP.TSteamCallbacksManager (VMT 0x6F4224, size 0x2E4) }
  TSteamCallbacksManager = class(TOSWCadenceAbleComponent)
  private
    FCallbacksChanged: Boolean;
    FCadencer: TOSWCadencer;
    FCallbacks: TSteamCallbacks;
    FDefaultCallbacks: TPtrList;
    FScriptCallbacks: TPtrList;
    FProgressFunc: TDSBaseObject;
    FPendingMod: TOSWModLib;
    FUpdatingMod: TOSWModLib;
    FUpdateHandle: UInt64;
  public
    procedure sub_00705024(AMod: TOSWModLib);
  end;

function dep_00892740(const Path: AnsiString): Boolean;          { _Unit360: path is relative }
function dep_0040D0A4(const FileName: AnsiString): AnsiString;  { SysUtils.ExtractFilePath }

implementation

procedure TOSWCadenceAbleComponent.DoProgress(Sender: TObject);
begin
end;

procedure TOSWModLib.dep_00892FA4;
begin
end;

function dep_00892740(const Path: AnsiString): Boolean;
begin
  Result := False;
end;

function dep_0040D0A4(const FileName: AnsiString): AnsiString;
begin
  Result := '';
end;

procedure TSteamCallbacksManager.sub_00705024(AMod: TOSWModLib);
var
  Handle: Int64;
  FileID: UInt64;
  Tags: array of PChar;
  TagArray: TSteamParamStringArray;
  ContentFolder: AnsiString;
  PreviewFile: AnsiString;
  I: Integer;
begin
  if (AMod <> nil) and (AMod.FPublishedFileID > 0) and (AMod.FDetails <> nil)
    and (FPendingMod = nil) and (FUpdatingMod = nil) then
  begin
    AMod.dep_00892FA4;
    FUpdatingMod := AMod;
    FileID := AMod.FPublishedFileID;
    Handle := dep_00904C5C(dep_00904A3C, FileID);
    FUpdateHandle := Handle;
    dep_00904C60(Handle, PChar(AMod.FDetails.FTitle));
    dep_00904C64(Handle, PChar(AMod.FDetails.FDescription));
    dep_00904C68(Handle, AMod.FDetails.FVisibility);
    if (AMod.FFolder <> '') and dep_00892740(AMod.FFolder) then
      ContentFolder := dep_0040D0A4(ParamStr(0)) + AMod.FFolder
    else
      ContentFolder := AMod.FFolder;
    dep_00904C70(Handle, @ContentFolder[1]);
    if (AMod.FDetails.FPreviewFile <> '') and dep_00892740(AMod.FDetails.FPreviewFile) then
      PreviewFile := dep_0040D0A4(ParamStr(0)) + AMod.FDetails.FPreviewFile
    else
      PreviewFile := AMod.FDetails.FPreviewFile;
    dep_00904C74(Handle, @PreviewFile[1]);
    SetLength(Tags, AMod.FDetails.FTags.Count + 1);
    for I := 0 to AMod.FDetails.FTags.Count - 1 do
      Tags[I] := PChar(AMod.FDetails.FTags[I]);
    Tags[AMod.FDetails.FTags.Count] := '';
    TagArray.Strings := Pointer(Tags);
    TagArray.NumStrings := AMod.FDetails.FTags.Count;
    dep_00904C6C(Handle, @TagArray);
    dep_00904C78(Handle, PChar(AMod.FDetails.FChangeNote));
  end;
end;

end.

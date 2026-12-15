unit XUserProfile;

interface

uses OSWSerializer, XStateMachine, Classes;

type
  TXUserProfile = class(TObject) // @size $24
  public
    FProfileName: AnsiString; // @offset $04
    FProject: TObject; // @offset $08
    FSaves: TStringList; // @offset $0C
    FReplays: TStringList; // @offset $10
    FCustoms: TStringList; // @offset $14
    FProfiles: TStringList; // @offset $18
    FStateMachine: TXStateMachine; // @offset $1C
    FParserSelectUser: TOSWParserStruct; // @offset $20
    constructor Create(AProject: TObject); virtual; // @addr $737250 @slot $00
    destructor Destroy; override; // @addr $73732C
    procedure ExecuteState(const State: AnsiString); // @unbound
    function NormProfileName(const Name: AnsiString): AnsiString; // @addr $737384
    function CheckName(const Name: AnsiString): Boolean; // @addr $737424
    function GetProfilesRoot: AnsiString; // @addr $737498
    function CreateProfile(const aname: AnsiString): Boolean; // @addr $737548
    procedure SaveProfile(SaveConfig, SaveData: Boolean); // @addr $7375EC
    function DeleteProfile(const aname: AnsiString): Boolean; // @addr $7377E4
    function RenameProfile(const aname: AnsiString): Boolean; // @addr $737844
    function SelectProfile(const aname: AnsiString): Boolean; // @addr $73791C
    function GetReplaysCount: Integer; // @addr $737CC0
    function GetReplayIndexByName(const aname: AnsiString): Integer; // @addr $737CCC
    function GetReplayNameByIndex(aindex: Integer): AnsiString; // @addr $737D78
    function GetCustomsCount: Integer; // @addr $737E3C
    function GetCustomIndexByName(const aname: AnsiString): Integer; // @addr $737E48
    function GetCustomNameByIndex(aindex: Integer): AnsiString; // @addr $737EF4
    function GetSaveNameByIndex(aindex: Integer): AnsiString; // @addr $737FB8
    function GetSaveIndexByName(const aname: AnsiString): Integer; // @addr $73807C
    function GetSavesCount: Integer; // @addr $738128
    procedure RefreshSavesList; // @addr $738134
    procedure RefreshReplaysList; // @addr $738260
    procedure RefreshCustomsList; // @addr $738390
    function GetProfileNameByIndex(aindex: Integer): AnsiString; // @addr $7384AC
    function GetProfileIndexByName(const Name: AnsiString): Integer; // @addr $7384E0
    function GetProfilesCount: Integer; // @addr $738538
    procedure RefreshProfilesList; // @addr $738544
    function GetSaveFileByName(const Name: AnsiString): AnsiString; // @addr $738764
    function GetReplayFileByName(const Name: AnsiString): AnsiString; // @addr $738834
    function GetCustomFileByName(const Name: AnsiString): AnsiString; // @addr $738908
  end;

var
{$IFDEF LINUX}
  gUserProfileCustomsRoot: AnsiString = '/customs/';
{$ELSE}
  gUserProfileCustomsRoot: AnsiString = '\customs\'; // @addr $8FA520 @indirect $8FBF50
{$ENDIF}

implementation

uses SysUtils, XProject, OSWCrossPlatform, OSWApplicationFileIO{$IFDEF LINUX}, OSWFileStream{$ENDIF}{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

{$IFDEF CPUX86_64}
{$IFDEF FPC}
procedure UnregisterUserParserTree(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then Exit;
  for I := Node.GetCount - 1 downto 0 do
    UnregisterUserParserTree(Node.GetChildByIndex(I));
  ScriptUnregisterObj(Node);
end;

procedure UnregisterUserParserChildren(Node: TOSWParserStruct);
var
  I: Integer;
begin
  if Node = nil then Exit;
  for I := Node.GetCount - 1 downto 0 do
    UnregisterUserParserTree(Node.GetChildByIndex(I));
end;
{$ENDIF}
{$ENDIF}

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

const
{$IFDEF LINUX}
  LocalProfilesRoot = 'data/profiles/';
  DefaultProfileConfig = 'data/resources/config.res';
{$ELSE}
  LocalProfilesRoot = '.\data\profiles\';
  DefaultProfileConfig = '.\data\resources\config.res';
{$ENDIF}
  SavesSubdirectory = PathDelim + 'saves' + PathDelim;
  ReplaysSubdirectory = PathDelim + 'replays' + PathDelim;

{ @routine $737250 TXUserProfile_Create }
constructor TXUserProfile.Create(AProject: TObject);
begin
  FProject := AProject;
  FStateMachine := TXStateMachine.Create;
  FSaves := TStringList.Create;
  FSaves.CaseSensitive := False;
  FReplays := TStringList.Create;
  FReplays.CaseSensitive := False;
  FCustoms := TStringList.Create;
  FCustoms.CaseSensitive := False;
  FProfiles := TStringList.Create;
  FProfiles.CaseSensitive := False;
  FParserSelectUser := TOSWParserStruct.Create(nil);
  CreateProfile('player0');
end;
{ @end $737250 }

{ @routine $73732C TXUserProfile_Destroy }
destructor TXUserProfile.Destroy;
begin
  FSaves.Free;
  FReplays.Free;
  FCustoms.Free;
  FProfiles.Free;
  FStateMachine.Free;
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  UnregisterUserParserTree(FParserSelectUser);
  {$ENDIF}{$ENDIF}
  FParserSelectUser.Free;
  inherited Destroy;
end;
{ @end $73732C }

{ @routine $737384 TXUserProfile_NormProfileName }
function TXUserProfile.NormProfileName(const Name: AnsiString): AnsiString;
var
  Index: Integer;
begin
  Result := Name;
  for Index := Length(Result) downto 1 do
    if (Result[Index] in [' ', '"', #39, '*', '.', '/', ':', '<', '>', '?', '\']) = True then
      Delete(Result, Index, 1);
  Result := Trim(Result);
end;
{ @end $737384 }

{ @routine $737424 TXUserProfile_CheckName }
function TXUserProfile.CheckName(const Name: AnsiString): Boolean;
var
  Normalized: AnsiString;
begin
  Result := False;
  Normalized := NormProfileName(Name);
  if Pos('..', Normalized) <= 0 then
    Result := Normalized <> '';
end;
{ @end $737424 }

{ @routine $737498 TXUserProfile_GetProfilesRoot }
function TXUserProfile.GetProfilesRoot: AnsiString;
begin
  if TXProject(FProject).FUseLocalDataDirectory then
    Result := LocalProfilesRoot
  else
    Result := OSWGetAppSaveDirectoryPath + 'profiles' + PathDelim;
end;
{ @end $737498 }

{ @routine $737548 TXUserProfile_CreateProfile }
function TXUserProfile.CreateProfile(const aname: AnsiString): Boolean;
var
  Normalized: AnsiString;
begin
  Result := False;
  if CheckName(aname) then
  begin
    RefreshProfilesList;
    Normalized := NormProfileName(aname);
    if GetProfileIndexByName(Normalized) < 0 then
    begin
      FProfileName := Normalized;
      FStateMachine.FStack.Clear;
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      UnregisterUserParserChildren(FParserSelectUser);
      {$ENDIF}{$ENDIF}
      FParserSelectUser.Clear;
      RefreshSavesList;
      RefreshReplaysList;
      RefreshCustomsList;
      Result := True;
    end;
  end;
end;
{ @end $737548 }

{ @routine $7375EC TXUserProfile_SaveProfile }
procedure TXUserProfile.SaveProfile(SaveConfig, SaveData: Boolean);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if CreateDirectories(GetProfilesRoot + FProfileName + PathDelim) then
  begin
    Parser := TOSWParserEx.Create;
    try
      Node := Parser.AddSection(nil, '', '', '');
      if SaveConfig then
      begin
        TXProject(FProject).SaveToEngineIniStruct(Node.AddChild('Engine'));
        Parser.SaveToFile(GetProfilesRoot + FProfileName + PathDelim + 'profile.cfg');
        Node.Clear;
      end;
      if SaveData then
      begin
        FStateMachine.FStack.SaveToStruct(Node.AddChild('Variables'));
        Node.AddChild('UserStruct').Assign(FParserSelectUser, True);
        Parser.SaveToFile(GetProfilesRoot + FProfileName + PathDelim + 'profile.dat');
      end;
    finally
      Parser.Free;
    end;
  end;
end;
{ @end $7375EC }

{ @routine $7377E4 TXUserProfile_DeleteProfile }
function TXUserProfile.DeleteProfile(const aname: AnsiString): Boolean;
begin
  Result := True;
  OSWCrossPlatform.DeleteDirectory(GetProfilesRoot + aname);
end;
{ @end $7377E4 }

{ @routine $737844 TXUserProfile_RenameProfile }
function TXUserProfile.RenameProfile(const aname: AnsiString): Boolean;
var
  OldPath: AnsiString;
begin
  Result := False;
  if not CheckName(aname) then Exit;
  if not SameText(FProfileName, NormProfileName(aname)) then
  begin
    RefreshProfilesList;
    if GetProfileIndexByName(aname) <> -1 then Exit;
    OldPath := GetProfilesRoot + FProfileName;
    FProfileName := NormProfileName(aname);
    OSWRenameFile(OldPath, GetProfilesRoot + FProfileName);
  end;
  Result := True;
end;
{ @end $737844 }

{ @routine $73791C TXUserProfile_SelectProfile }
function TXUserProfile.SelectProfile(const aname: AnsiString): Boolean;
var
  Index: Integer;
  NeedsSave: Boolean;
  Name: AnsiString;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  Result := False;
  if not CheckName(aname) then Exit;
  Name := NormProfileName(aname);
  if Name = '' then Exit;
  Parser := TOSWParserEx.Create;
  try
    if not Parser.LoadFromFile(GetProfilesRoot + Name + PathDelim + 'profile.cfg') or (Parser.GetCount = 0) then
    begin
      Result := CreateProfile(Name);
      Parser.LoadFromFile(DefaultProfileConfig);
      FProfileName := Name;
      Node := Parser.GetSection(0);
      if Node <> nil then
      begin
        TXProject(FProject).LoadFromEngineIniStruct(Node.GetChild('Engine.static'));
        FStateMachine.FStack.LoadFromStruct(Node.GetChild('Game.static'));
      end;
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      UnregisterUserParserChildren(FParserSelectUser);
      {$ENDIF}{$ENDIF}
      FParserSelectUser.Clear;
      NeedsSave := True;
    end
    else
    begin
      FProfileName := Name;
      Node := Parser.GetSection(0);
      TXProject(FProject).LoadFromEngineIniStruct(Node.GetChild('Engine'));
      FStateMachine.FStack.LoadFromStruct(Node.GetChild('Variables'));
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      UnregisterUserParserChildren(FParserSelectUser);
      {$ENDIF}{$ENDIF}
      FParserSelectUser.Clear;
      FParserSelectUser.Assign(Node.GetChild('UserStruct'), True);
      NeedsSave := False;
    end;
    if not Parser.LoadFromFile(GetProfilesRoot + Name + PathDelim + 'profile.dat') or (Parser.GetCount = 0) then
      NeedsSave := True
    else
    begin
      Node := Parser.GetSection(0);
      FStateMachine.FStack.LoadFromStruct(Node.GetChild('Variables'));
      {$IFDEF CPUX86_64}{$IFDEF FPC}
      UnregisterUserParserChildren(FParserSelectUser);
      {$ENDIF}{$ENDIF}
      FParserSelectUser.Clear;
      FParserSelectUser.Assign(Node.GetChild('UserStruct'), True);
    end;
    if NeedsSave then SaveProfile(True, True);
  finally
    Parser.Free;
  end;
  RefreshSavesList;
  RefreshReplaysList;
  RefreshCustomsList;
  RefreshProfilesList;
  Index := FProfiles.IndexOf(FProfileName);
  if Index >= 0 then FProfileName := FProfiles[Index];
  Result := True;
end;
{ @end $73791C }

{ @routine $737CC0 TXUserProfile_GetReplaysCount }
function TXUserProfile.GetReplaysCount: Integer;
begin
  Result := FReplays.Count;
end;
{ @end $737CC0 }

{ @routine $737CCC TXUserProfile_GetReplayIndexByName }
function TXUserProfile.GetReplayIndexByName(const aname: AnsiString): Integer;
var
  FileName: AnsiString;
begin
  if not SameText('.rep', Copy(aname, Length(aname) - 3, 4)) then
    FileName := aname + '.rep'
  else
    FileName := aname;
  Result := FReplays.IndexOf(FileName);
end;
{ @end $737CCC }

{ @routine $737D78 TXUserProfile_GetReplayNameByIndex }
function TXUserProfile.GetReplayNameByIndex(aindex: Integer): AnsiString;
begin
  if (aindex < 0) or (aindex >= FReplays.Count) then
    Result := ''
  else
    Result := FReplays[aindex];
  if SameText('.rep', Copy(Result, Length(Result) - 3, 4)) then
    Delete(Result, Length(Result) - 3, 4);
end;
{ @end $737D78 }

{ @routine $737E3C TXUserProfile_GetCustomsCount }
function TXUserProfile.GetCustomsCount: Integer;
begin
  Result := FCustoms.Count;
end;
{ @end $737E3C }

{ @routine $737E48 TXUserProfile_GetCustomIndexByName }
function TXUserProfile.GetCustomIndexByName(const aname: AnsiString): Integer;
var
  FileName: AnsiString;
begin
  if not SameText('.map', Copy(aname, Length(aname) - 3, 4)) then
    FileName := aname + '.map'
  else
    FileName := aname;
  Result := FCustoms.IndexOf(FileName);
end;
{ @end $737E48 }

{ @routine $737EF4 TXUserProfile_GetCustomNameByIndex }
function TXUserProfile.GetCustomNameByIndex(aindex: Integer): AnsiString;
begin
  if (aindex < 0) or (aindex >= FCustoms.Count) then
    Result := ''
  else
    Result := FCustoms[aindex];
  if SameText('.map', Copy(Result, Length(Result) - 3, 4)) then
    Delete(Result, Length(Result) - 3, 4);
end;
{ @end $737EF4 }

{ @routine $737FB8 TXUserProfile_GetSaveNameByIndex }
function TXUserProfile.GetSaveNameByIndex(aindex: Integer): AnsiString;
begin
  if (aindex < 0) or (aindex >= FSaves.Count) then
    Result := ''
  else
    Result := FSaves[aindex];
  if SameText('.map', Copy(Result, Length(Result) - 3, 4)) then
    Delete(Result, Length(Result) - 3, 4);
end;
{ @end $737FB8 }

{ @routine $73807C TXUserProfile_GetSaveIndexByName }
function TXUserProfile.GetSaveIndexByName(const aname: AnsiString): Integer;
var
  FileName: AnsiString;
begin
  if not SameText('.map', Copy(aname, Length(aname) - 3, 4)) then
    FileName := aname + '.map'
  else
    FileName := aname;
  Result := FSaves.IndexOf(FileName);
end;
{ @end $73807C }

{ @routine $738128 TXUserProfile_GetSavesCount }
function TXUserProfile.GetSavesCount: Integer;
begin
  Result := FSaves.Count;
end;
{ @end $738128 }

{ @routine $738134 TXUserProfile_RefreshSavesList }
procedure TXUserProfile.RefreshSavesList;
var
  Search: TSearchRec;
begin
  FSaves.Clear;
  if OSWFindFirst({$IFDEF LINUX}OSWDirSeparators{$ENDIF}(GetProfilesRoot + FProfileName + SavesSubdirectory + '*.map'), faAnyFile, Search) = 0 then
  begin
    repeat
      if (Search.Attr and faDirectory) <> faDirectory then
        FSaves.Add(Search.Name);
    until OSWFindNext(Search) <> 0;
    OSWFindClose(Search);
  end;
end;
{ @end $738134 }

{ @routine $738260 TXUserProfile_RefreshReplaysList }
procedure TXUserProfile.RefreshReplaysList;
var
  Search: TSearchRec;
begin
  FReplays.Clear;
  if OSWFindFirst({$IFDEF LINUX}OSWDirSeparators{$ENDIF}(GetProfilesRoot + FProfileName + ReplaysSubdirectory + '*.rep'), faAnyFile, Search) = 0 then
  begin
    repeat
      if (Search.Attr and faDirectory) <> faDirectory then
        FReplays.Add(Search.Name);
    until OSWFindNext(Search) <> 0;
    OSWFindClose(Search);
  end;
end;
{ @end $738260 }

{ @routine $738390 TXUserProfile_RefreshCustomsList }
procedure TXUserProfile.RefreshCustomsList;
var
  Search: TSearchRec;
begin
  FCustoms.Clear;
  if OSWFindFirst({$IFDEF LINUX}OSWDirSeparators{$ENDIF}(GetProfilesRoot + FProfileName + gUserProfileCustomsRoot + '*.map'), faAnyFile, Search) = 0 then
  begin
    repeat
      if (Search.Attr and faDirectory) <> faDirectory then
        FCustoms.Add(Search.Name);
    until OSWFindNext(Search) <> 0;
    OSWFindClose(Search);
  end;
end;
{ @end $738390 }

{ @routine $7384AC TXUserProfile_GetProfileNameByIndex }
function TXUserProfile.GetProfileNameByIndex(aindex: Integer): AnsiString;
begin
  if (aindex < 0) or (aindex >= FProfiles.Count) then
    Result := ''
  else
    Result := FProfiles[aindex];
end;
{ @end $7384AC }

{ @routine $7384E0 TXUserProfile_GetProfileIndexByName }
function TXUserProfile.GetProfileIndexByName(const Name: AnsiString): Integer;
begin
  Result := FProfiles.IndexOf(NormProfileName(Name));
end;
{ @end $7384E0 }

{ @routine $738538 TXUserProfile_GetProfilesCount }
function TXUserProfile.GetProfilesCount: Integer;
begin
  Result := FProfiles.Count;
end;
{ @end $738538 }

{ @routine $738544 TXUserProfile_RefreshProfilesList }
procedure TXUserProfile.RefreshProfilesList;
var
  Search: TSearchRec;
begin
  FProfiles.Clear;
  if OSWFindFirst({$IFDEF LINUX}OSWDirSeparators{$ENDIF}(GetProfilesRoot + '*'), faDirectory, Search) = 0 then
  begin
    repeat
      if ((Search.Attr and faDirectory) = faDirectory) and (Search.Name <> '.') and
         (Search.Name <> '..') and
         (FileStreamExists(GetProfilesRoot + Search.Name + PathDelim + 'profile.cfg') or
          FileStreamExists(GetProfilesRoot + Search.Name + PathDelim + 'profile.dat')) then
        FProfiles.Add(Search.Name);
    until OSWFindNext(Search) <> 0;
    OSWFindClose(Search);
  end;
end;
{ @end $738544 }

{ @routine $738764 TXUserProfile_GetSaveFileByName }
function TXUserProfile.GetSaveFileByName(const Name: AnsiString): AnsiString;
begin
  Result := {$IFDEF LINUX}OSWDirSeparators{$ENDIF}(Trim(GetProfilesRoot + FProfileName + SavesSubdirectory + Name));
  if not SameText('.map', Copy(Name, Length(Name) - 3, 4)) then
    Result := Result + '.map';
end;
{ @end $738764 }

{ @routine $738834 TXUserProfile_GetReplayFileByName }
function TXUserProfile.GetReplayFileByName(const Name: AnsiString): AnsiString;
begin
  Result := {$IFDEF LINUX}OSWDirSeparators{$ENDIF}(Trim(GetProfilesRoot + FProfileName + ReplaysSubdirectory + Name));
  if not SameText('.rep', Copy(Name, Length(Name) - 3, 4)) then
    Result := Result + '.rep';
end;
{ @end $738834 }

{ @routine $738908 TXUserProfile_GetCustomFileByName }
function TXUserProfile.GetCustomFileByName(const Name: AnsiString): AnsiString;
begin
  Result := {$IFDEF LINUX}OSWDirSeparators{$ENDIF}(Trim(GetProfilesRoot + FProfileName + gUserProfileCustomsRoot + Name));
  if not SameText('.map', Copy(Name, Length(Name) - 3, 4)) then
    Result := Result + '.map';
end;
{ @end $738908 }

procedure TXUserProfile.ExecuteState(const State: AnsiString);
begin
  FStateMachine.FTagObjectByStateMachine := PtrInt(Self);
  FStateMachine.ExecuteState(State);
end;

// @unit-initialization $738A04
// @unit-finalization $7389C8
initialization
finalization
end.

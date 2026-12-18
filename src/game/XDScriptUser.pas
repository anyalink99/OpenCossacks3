unit XDScriptUser;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses dsUnit, XDMScript, XProject, XStateMachine, XUserProfile;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $6C60AC

procedure DScriptSetUserValue(const key: AnsiString; const value: AnsiString); stdcall; // @addr $6C7440
function DScriptGetUserValue(const key: AnsiString): AnsiString; stdcall; // @addr $6C7464 @ida "void __stdcall $name(char **a_Result, char * a_key);"
procedure DScriptSetUserIntValue(const key: AnsiString; value: Integer); stdcall; // @addr $6C7488
function DScriptGetUserIntValue(const key: AnsiString): Integer; stdcall; // @addr $6C74AC
procedure DScriptSetUserFloatValue(const key: AnsiString; value: Single); stdcall; // @addr $6C74CC
function DScriptGetUserFloatValue(const key: AnsiString): Single; stdcall; // @addr $6C74F0
function DScriptGetUserBoolValue(const key: AnsiString): Boolean; stdcall; // @addr $6C751C
procedure DScriptSetUserBoolValue(const key: AnsiString; value: Boolean); stdcall; // @addr $6C753C
procedure DScriptSetUserValueInd(index: Integer; const value: AnsiString); stdcall; // @addr $6C7560
function DScriptGetUserValueInd(index: Integer): AnsiString; stdcall; // @addr $6C7584 @ida "void __stdcall $name(char **a_Result, int a_index);"
function DScriptGetUserIntValueInd(index: Integer): Integer; stdcall; // @addr $6C75A8
procedure DScriptSetUserIntValueInd(index: Integer; value: Integer); stdcall; // @addr $6C75C8
function DScriptGetUserFloatValueInd(index: Integer): Single; stdcall; // @addr $6C75EC
procedure DScriptSetUserFloatValueInd(index: Integer; value: Single); stdcall; // @addr $6C7618
function DScriptGetUserBoolValueInd(index: Integer): Boolean; stdcall; // @addr $6C763C
procedure DScriptSetUserBoolValueInd(index: Integer; value: Boolean); stdcall; // @addr $6C765C
procedure DScriptUserExecuteState(const state: AnsiString); stdcall; // @addr $6C7680
function DScriptUserCreateProfile(const aname: AnsiString): Boolean; stdcall; // @addr $6C7700
function DScriptUserSelectProfile(const aname: AnsiString): Boolean; stdcall; // @addr $6C774C
function DScriptUserRenameProfile(const aname: AnsiString): Boolean; stdcall; // @addr $6C7798
function DScriptUserDeleteProfile(const aname: AnsiString): Boolean; stdcall; // @addr $6C77E4
function DScriptUserSaveProfile: Boolean; stdcall; // @addr $6C7830
function DScriptUserSaveProfileExt(const engine, data: Boolean): Boolean; stdcall; // @addr $6C787C
function DScriptUserGetProfileName: AnsiString; stdcall; // @addr $6C807C @ida "void __stdcall $name(char **a_Result);"
function DScriptUserGetProfileNameByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C809C @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptUserGetProfileFileNameByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C80BC @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptUserGetProfilesCount: Integer; stdcall; // @addr $6C8168
procedure DScriptUserProfileLoadMap(const aname: AnsiString); stdcall; // @addr $6C78CC
procedure DScriptUserProfileSaveMap(const aname: AnsiString); stdcall; // @addr $6C7940
procedure DScriptUserProfileSaveMapExt(const filename: AnsiString; const hidegui: Boolean); stdcall; // @addr $6C7A24
procedure DScriptUserProfileDeleteMap(const aname: AnsiString); stdcall; // @addr $6C7B08
function DScriptUserProfileSaveMapIndex(const aname: AnsiString): Integer; stdcall; // @addr $6C7B88
procedure DScriptUserProfileLoadReplay(const aname: AnsiString); stdcall; // @addr $6C7BA8
procedure DScriptUserProfileSaveReplay(const aname: AnsiString; const sorignmap: AnsiString); stdcall; // @addr $6C7C1C
procedure DScriptUserProfileDeleteReplay(const aname: AnsiString); stdcall; // @addr $6C7D00
function DScriptUserProfileReplayIndex(const aname: AnsiString): Integer; stdcall; // @addr $6C7D80
procedure DScriptUserProfileLoadCustom(const aname: AnsiString); stdcall; // @addr $6C7DA0
procedure DScriptUserProfileSaveCustom(const aname: AnsiString); stdcall; // @addr $6C7E14
procedure DScriptUserProfileSaveCustomExt(const filename: AnsiString; hidegui: Boolean); stdcall; // @addr $6C7EF8
procedure DScriptUserProfileDeleteCustom(const aname: AnsiString); stdcall; // @addr $6C7FDC
function DScriptUserProfileCustomIndex(const aname: AnsiString): Integer; stdcall; // @addr $6C805C
function DScriptUserGetProfileSavesCount: Integer; stdcall; // @addr $6C817C
function DScriptUserGetProfileSaveByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C8190 @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptUserGetProfileSaveFilePathByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C81B0 @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptUserGetProfileSaveDateByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C821C @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptUserGetProfileReplaysCount: Integer; stdcall; // @addr $6C82BC
function DScriptUserGetProfileReplayByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C82D0 @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptUserGetProfileReplayFilePathByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C82F0 @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptUserGetProfileReplayDateByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C835C @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptUserGetProfileCustomsCount: Integer; stdcall; // @addr $6C83FC
function DScriptUserGetProfileCustomByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C8410 @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptUserGetProfileCustomFilePathByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C8430 @ida "void __stdcall $name(char **a_Result, int a_aindex);"
function DScriptUserGetProfileCustomDateByIndex(aindex: Integer): AnsiString; stdcall; // @addr $6C849C @ida "void __stdcall $name(char **a_Result, int a_aindex);"
procedure DScriptUserProfileRefreshSavesList; stdcall; // @addr $6C853C
procedure DScriptUserProfileRefreshReplaysList; stdcall; // @addr $6C8550
procedure DScriptUserProfileRefreshCustomsList; stdcall; // @addr $6C8564
procedure DScriptUserProfileRefreshProfilesList; stdcall; // @addr $6C8578
procedure DScriptSetUserProfileCustomsRoot(const customsroot: AnsiString); stdcall; // @addr $6C858C
function DScriptGetUserProfileCustomsRoot: AnsiString; stdcall; // @addr $6C85A0 @ida "void __stdcall $name(char **a_Result);"
function DScriptGetUserProfileStateMachineHandle: Integer; stdcall; // @addr $6C85B8

implementation

uses SysUtils, OSWApplicationFileIO{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

{ @routine $6C60AC RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction('procedure SetUserValue(const key: String; const value: String)', @DScriptSetUserValue);
  ScriptUnit.CreateFunction(' function GetUserValue(const key: String): String', @DScriptGetUserValue);
  ScriptUnit.CreateFunction('procedure SetUserIntValue(const key: String; value: Integer)', @DScriptSetUserIntValue);
  ScriptUnit.CreateFunction(' function GetUserIntValue(const key: String): Integer', @DScriptGetUserIntValue);
  ScriptUnit.CreateFunction('procedure SetUserFloatValue(const key: String; value: Float)', @DScriptSetUserFloatValue);
  ScriptUnit.CreateFunction(' function GetUserFloatValue(const key: String): Float', @DScriptGetUserFloatValue);
  ScriptUnit.CreateFunction(' function GetUserBoolValue(const key: String): Boolean', @DScriptGetUserBoolValue);
  ScriptUnit.CreateFunction('procedure SetUserBoolValue(const key: String; value: Boolean)', @DScriptSetUserBoolValue);
  ScriptUnit.CreateFunction('procedure SetUserValueInd(index: Integer; const value: String)', @DScriptSetUserValueInd);
  ScriptUnit.CreateFunction(' function GetUserValueInd(index: Integer): String', @DScriptGetUserValueInd);
  ScriptUnit.CreateFunction(' function GetUserIntValueInd(index: Integer): Integer', @DScriptGetUserIntValueInd);
  ScriptUnit.CreateFunction('procedure SetUserIntValueInd(index: Integer; value: Integer)', @DScriptSetUserIntValueInd);
  ScriptUnit.CreateFunction(' function GetUserFloatValueInd(index: Integer): Float', @DScriptGetUserFloatValueInd);
  ScriptUnit.CreateFunction('procedure SetUserFloatValueInd(index: Integer; value: Float)', @DScriptSetUserFloatValueInd);
  ScriptUnit.CreateFunction(' function GetUserBoolValueInd(index: Integer): Boolean', @DScriptGetUserBoolValueInd);
  ScriptUnit.CreateFunction('procedure SetUserBoolValueInd(index: Integer; value: Boolean)', @DScriptSetUserBoolValueInd);
  ScriptUnit.CreateFunction('procedure UserExecuteState(const state: String)', @DScriptUserExecuteState);
  ScriptUnit.CreateFunction(' function UserCreateProfile(const aname: String): Boolean', @DScriptUserCreateProfile);
  ScriptUnit.CreateFunction(' function UserSelectProfile(const aname: String): Boolean', @DScriptUserSelectProfile);
  ScriptUnit.CreateFunction(' function UserRenameProfile(const aname: String): Boolean', @DScriptUserRenameProfile);
  ScriptUnit.CreateFunction(' function UserDeleteProfile(const aname: String): Boolean', @DScriptUserDeleteProfile);
  ScriptUnit.CreateFunction(' function UserSaveProfile: Boolean', @DScriptUserSaveProfile);
  ScriptUnit.CreateFunction(' function UserSaveProfileExt(const engine, data: boolean): Boolean', @DScriptUserSaveProfileExt);
  ScriptUnit.CreateFunction(' function UserGetProfileName: String', @DScriptUserGetProfileName);
  ScriptUnit.CreateFunction(' function UserGetProfileNameByIndex(aindex: Integer): String', @DScriptUserGetProfileNameByIndex);
  ScriptUnit.CreateFunction(' function UserGetProfileFileNameByIndex(aindex: Integer): String', @DScriptUserGetProfileFileNameByIndex);
  ScriptUnit.CreateFunction(' function UserGetProfilesCount: Integer', @DScriptUserGetProfilesCount);
  ScriptUnit.CreateFunction('procedure UserProfileLoadMap(const aname: String)', @DScriptUserProfileLoadMap);
  ScriptUnit.CreateFunction('procedure UserProfileSaveMap(const aname: String)', @DScriptUserProfileSaveMap);
  ScriptUnit.CreateFunction('procedure UserProfileSaveMapExt(const filename: String; const hidegui: Boolean)', @DScriptUserProfileSaveMapExt);
  ScriptUnit.CreateFunction('procedure UserProfileDeleteMap(const aname: String)', @DScriptUserProfileDeleteMap);
  ScriptUnit.CreateFunction(' function UserProfileSaveMapIndex(const aname: String): Integer', @DScriptUserProfileSaveMapIndex);
  ScriptUnit.CreateFunction('procedure UserProfileLoadReplay(const aname: String)', @DScriptUserProfileLoadReplay);
  ScriptUnit.CreateFunction('procedure UserProfileSaveReplay(const aname: String; const sorignmap: String)', @DScriptUserProfileSaveReplay);
  ScriptUnit.CreateFunction('procedure UserProfileDeleteReplay(const aname: String)', @DScriptUserProfileDeleteReplay);
  ScriptUnit.CreateFunction(' function UserProfileReplayIndex(const aname: String): Integer', @DScriptUserProfileReplayIndex);
  ScriptUnit.CreateFunction('procedure UserProfileLoadCustom(const aname: String)', @DScriptUserProfileLoadCustom);
  ScriptUnit.CreateFunction('procedure UserProfileSaveCustom(const aname: String)', @DScriptUserProfileSaveCustom);
  ScriptUnit.CreateFunction('procedure UserProfileSaveCustomExt(const filename: String; hidegui: Boolean)', @DScriptUserProfileSaveCustomExt);
  ScriptUnit.CreateFunction('procedure UserProfileDeleteCustom(const aname: String)', @DScriptUserProfileDeleteCustom);
  ScriptUnit.CreateFunction(' function UserProfileCustomIndex(const aname: String): Integer', @DScriptUserProfileCustomIndex);
  ScriptUnit.CreateFunction(' function UserGetProfileSavesCount: Integer', @DScriptUserGetProfileSavesCount);
  ScriptUnit.CreateFunction(' function UserGetProfileSaveByIndex(aindex: Integer): String', @DScriptUserGetProfileSaveByIndex);
  ScriptUnit.CreateFunction(' function UserGetProfileSaveFilePathByIndex(aindex: Integer): String', @DScriptUserGetProfileSaveFilePathByIndex);
  ScriptUnit.CreateFunction(' function UserGetProfileSaveDateByIndex(aindex: Integer): String', @DScriptUserGetProfileSaveDateByIndex);
  ScriptUnit.CreateFunction(' function UserGetProfileReplaysCount: Integer', @DScriptUserGetProfileReplaysCount);
  ScriptUnit.CreateFunction(' function UserGetProfileReplayByIndex(aindex: Integer): String', @DScriptUserGetProfileReplayByIndex);
  ScriptUnit.CreateFunction(' function UserGetProfileReplayFilePathByIndex(aindex: Integer): String', @DScriptUserGetProfileReplayFilePathByIndex);
  ScriptUnit.CreateFunction(' function UserGetProfileReplayDateByIndex(aindex: Integer): String', @DScriptUserGetProfileReplayDateByIndex);
  ScriptUnit.CreateFunction(' function UserGetProfileCustomsCount: Integer', @DScriptUserGetProfileCustomsCount);
  ScriptUnit.CreateFunction(' function UserGetProfileCustomByIndex(aindex: Integer): String', @DScriptUserGetProfileCustomByIndex);
  ScriptUnit.CreateFunction(' function UserGetProfileCustomFilePathByIndex(aindex: Integer): String', @DScriptUserGetProfileCustomFilePathByIndex);
  ScriptUnit.CreateFunction(' function UserGetProfileCustomDateByIndex(aindex: Integer): String', @DScriptUserGetProfileCustomDateByIndex);
  ScriptUnit.CreateFunction('procedure UserProfileRefreshSavesList', @DScriptUserProfileRefreshSavesList);
  ScriptUnit.CreateFunction('procedure UserProfileRefreshReplaysList', @DScriptUserProfileRefreshReplaysList);
  ScriptUnit.CreateFunction('procedure UserProfileRefreshCustomsList', @DScriptUserProfileRefreshCustomsList);
  ScriptUnit.CreateFunction('procedure UserProfileRefreshProfilesList', @DScriptUserProfileRefreshProfilesList);
  ScriptUnit.CreateFunction('procedure SetUserProfileCustomsRoot(const customsroot: String)', @DScriptSetUserProfileCustomsRoot);
  ScriptUnit.CreateFunction(' function GetUserProfileCustomsRoot: String', @DScriptGetUserProfileCustomsRoot);
  ScriptUnit.CreateFunction(' function GetUserProfileStateMachineHandle: Integer', @DScriptGetUserProfileStateMachineHandle);
  Result := True;
end;
{ @end $6C60AC }

{ @routine $6C7440 DScriptSetUserValue }
procedure DScriptSetUserValue(const key: AnsiString; const value: AnsiString); stdcall;
begin
  DMScript.FProject.FUserProfile.FStateMachine.SetValue(key, value);
end;
{ @end $6C7440 }

{ @routine $6C7464 DScriptGetUserValue }
function DScriptGetUserValue(const key: AnsiString): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.FStateMachine.GetValue(key);
end;
{ @end $6C7464 }

{ @routine $6C7488 DScriptSetUserIntValue }
procedure DScriptSetUserIntValue(const key: AnsiString; value: Integer); stdcall;
begin
  DMScript.FProject.FUserProfile.FStateMachine.SetIntValue(key, value);
end;
{ @end $6C7488 }

{ @routine $6C74AC DScriptGetUserIntValue }
function DScriptGetUserIntValue(const key: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.FStateMachine.GetIntValue(key);
end;
{ @end $6C74AC }

{ @routine $6C74CC DScriptSetUserFloatValue }
procedure DScriptSetUserFloatValue(const key: AnsiString; value: Single); stdcall;
begin
  DMScript.FProject.FUserProfile.FStateMachine.SetFloatValue(key, value);
end;
{ @end $6C74CC }

{ @routine $6C74F0 DScriptGetUserFloatValue }
function DScriptGetUserFloatValue(const key: AnsiString): Single; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.FStateMachine.GetFloatValue(key);
end;
{ @end $6C74F0 }

{ @routine $6C751C DScriptGetUserBoolValue }
function DScriptGetUserBoolValue(const key: AnsiString): Boolean; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.FStateMachine.GetBoolValue(key);
end;
{ @end $6C751C }

{ @routine $6C753C DScriptSetUserBoolValue }
procedure DScriptSetUserBoolValue(const key: AnsiString; value: Boolean); stdcall;
begin
  DMScript.FProject.FUserProfile.FStateMachine.SetBoolValue(key, value);
end;
{ @end $6C753C }

{ @routine $6C7560 DScriptSetUserValueInd }
procedure DScriptSetUserValueInd(index: Integer; const value: AnsiString); stdcall;
begin
  DMScript.FProject.FUserProfile.FStateMachine.SetValueByInd(index, value);
end;
{ @end $6C7560 }

{ @routine $6C7584 DScriptGetUserValueInd }
function DScriptGetUserValueInd(index: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.FStateMachine.GetValueByInd(index);
end;
{ @end $6C7584 }

{ @routine $6C75A8 DScriptGetUserIntValueInd }
function DScriptGetUserIntValueInd(index: Integer): Integer; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.FStateMachine.GetIntValueByInd(index);
end;
{ @end $6C75A8 }

{ @routine $6C75C8 DScriptSetUserIntValueInd }
procedure DScriptSetUserIntValueInd(index: Integer; value: Integer); stdcall;
begin
  DMScript.FProject.FUserProfile.FStateMachine.SetIntValueByInd(index, value);
end;
{ @end $6C75C8 }

{ @routine $6C75EC DScriptGetUserFloatValueInd }
function DScriptGetUserFloatValueInd(index: Integer): Single; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.FStateMachine.GetFloatValueByInd(index);
end;
{ @end $6C75EC }

{ @routine $6C7618 DScriptSetUserFloatValueInd }
procedure DScriptSetUserFloatValueInd(index: Integer; value: Single); stdcall;
begin
  DMScript.FProject.FUserProfile.FStateMachine.SetFloatValueByInd(index, value);
end;
{ @end $6C7618 }

{ @routine $6C763C DScriptGetUserBoolValueInd }
function DScriptGetUserBoolValueInd(index: Integer): Boolean; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.FStateMachine.GetBoolValueByInd(index);
end;
{ @end $6C763C }

{ @routine $6C765C DScriptSetUserBoolValueInd }
procedure DScriptSetUserBoolValueInd(index: Integer; value: Boolean); stdcall;
begin
  DMScript.FProject.FUserProfile.FStateMachine.SetBoolValueByInd(index, value);
end;
{ @end $6C765C }

{ @routine $6C7680 DScriptUserExecuteState }
procedure DScriptUserExecuteState(const state: AnsiString); stdcall;
var
  StateName: AnsiString;
begin
  StateName := state;
  DMScript.FProject.FUserProfile.FStateMachine.FTagObjectByStateMachine := PtrInt(DMScript.FProject.FUserProfile);
  DMScript.FProject.FUserProfile.FStateMachine.ExecuteState(StateName);
end;
{ @end $6C7680 }

{ @routine $6C7700 DScriptUserCreateProfile }
function DScriptUserCreateProfile(const aname: AnsiString): Boolean; stdcall;
begin
  try
    Result := DMScript.FProject.FUserProfile.CreateProfile(aname);
  except
    Result := False;
  end;
end;
{ @end $6C7700 }

{ @routine $6C774C DScriptUserSelectProfile }
function DScriptUserSelectProfile(const aname: AnsiString): Boolean; stdcall;
begin
  try
    Result := DMScript.FProject.FUserProfile.SelectProfile(aname);
  except
    Result := False;
  end;
end;
{ @end $6C774C }

{ @routine $6C7798 DScriptUserRenameProfile }
function DScriptUserRenameProfile(const aname: AnsiString): Boolean; stdcall;
begin
  try
    Result := DMScript.FProject.FUserProfile.RenameProfile(aname);
  except
    Result := False;
  end;
end;
{ @end $6C7798 }

{ @routine $6C77E4 DScriptUserDeleteProfile }
function DScriptUserDeleteProfile(const aname: AnsiString): Boolean; stdcall;
begin
  try
    Result := DMScript.FProject.FUserProfile.DeleteProfile(aname);
  except
    Result := False;
  end;
end;
{ @end $6C77E4 }

{ @routine $6C7830 DScriptUserSaveProfile }
function DScriptUserSaveProfile: Boolean; stdcall;
begin
  try
    DMScript.FProject.FUserProfile.SaveProfile(True, True);
    Result := True;
  except
    Result := False;
  end;
end;
{ @end $6C7830 }

{ @routine $6C787C DScriptUserSaveProfileExt }
function DScriptUserSaveProfileExt(const engine, data: Boolean): Boolean; stdcall;
begin
  try
    DMScript.FProject.FUserProfile.SaveProfile(engine, data);
    Result := True;
  except
    Result := False;
  end;
end;
{ @end $6C787C }

{ @routine $6C78CC DScriptUserProfileLoadMap }
procedure DScriptUserProfileLoadMap(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.FPendingMapFile := DMScript.FProject.FUserProfile.GetSaveFileByName(aname);
  DMScript.FProject.FLoadMapNeeded := True;
end;
{ @end $6C78CC }

{ @routine $6C7940 DScriptUserProfileSaveMap }
procedure DScriptUserProfileSaveMap(const aname: AnsiString); stdcall;
begin
  try
    CreateDirectories(ExtractFilePath(DMScript.FProject.FUserProfile.GetSaveFileByName(aname)));
    DMScript.FProject.CreateCurrentFrameSnapshot(True);
    DMScript.FProject.SaveToFileGameMap(DMScript.FProject.FUserProfile.GetSaveFileByName(aname));
    DMScript.FProject.FUserProfile.RefreshSavesList;
  except
  end;
end;
{ @end $6C7940 }

{ @routine $6C7A24 DScriptUserProfileSaveMapExt }
procedure DScriptUserProfileSaveMapExt(const filename: AnsiString; const hidegui: Boolean); stdcall;
begin
  try
    CreateDirectories(ExtractFilePath(DMScript.FProject.FUserProfile.GetSaveFileByName(filename)));
    DMScript.FProject.CreateCurrentFrameSnapshot(hidegui);
    DMScript.FProject.SaveToFileGameMap(DMScript.FProject.FUserProfile.GetSaveFileByName(filename));
    DMScript.FProject.FUserProfile.RefreshSavesList;
  except
  end;
end;
{ @end $6C7A24 }

{ @routine $6C7B08 DScriptUserProfileDeleteMap }
procedure DScriptUserProfileDeleteMap(const aname: AnsiString); stdcall;
begin
  try
    DeleteFile(DMScript.FProject.FUserProfile.GetSaveFileByName(aname));
  except
  end;
end;
{ @end $6C7B08 }

{ @routine $6C7B88 DScriptUserProfileSaveMapIndex }
function DScriptUserProfileSaveMapIndex(const aname: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetSaveIndexByName(aname);
end;
{ @end $6C7B88 }

{ @routine $6C7BA8 DScriptUserProfileLoadReplay }
procedure DScriptUserProfileLoadReplay(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.FPendingMapFile := DMScript.FProject.FUserProfile.GetReplayFileByName(aname);
  DMScript.FProject.FLoadMapNeeded := True;
end;
{ @end $6C7BA8 }

{ @routine $6C7C1C DScriptUserProfileSaveReplay }
procedure DScriptUserProfileSaveReplay(const aname: AnsiString; const sorignmap: AnsiString); stdcall;
begin
  try
    CreateDirectories(ExtractFilePath(DMScript.FProject.FUserProfile.GetReplayFileByName(aname)));
    DMScript.FProject.CreateCurrentFrameSnapshot(True);
    DMScript.FProject.ReplaySaveToFile(DMScript.FProject.FUserProfile.GetReplayFileByName(aname), sorignmap);
    DMScript.FProject.FUserProfile.RefreshReplaysList;
  except
  end;
end;
{ @end $6C7C1C }

{ @routine $6C7D00 DScriptUserProfileDeleteReplay }
procedure DScriptUserProfileDeleteReplay(const aname: AnsiString); stdcall;
begin
  try
    DeleteFile(DMScript.FProject.FUserProfile.GetReplayFileByName(aname));
  except
  end;
end;
{ @end $6C7D00 }

{ @routine $6C7D80 DScriptUserProfileReplayIndex }
function DScriptUserProfileReplayIndex(const aname: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetReplayIndexByName(aname);
end;
{ @end $6C7D80 }

{ @routine $6C7DA0 DScriptUserProfileLoadCustom }
procedure DScriptUserProfileLoadCustom(const aname: AnsiString); stdcall;
begin
  DMScript.FProject.FPendingMapFile := DMScript.FProject.FUserProfile.GetCustomFileByName(aname);
  DMScript.FProject.FLoadMapNeeded := True;
end;
{ @end $6C7DA0 }

{ @routine $6C7E14 DScriptUserProfileSaveCustom }
procedure DScriptUserProfileSaveCustom(const aname: AnsiString); stdcall;
begin
  try
    CreateDirectories(ExtractFilePath(DMScript.FProject.FUserProfile.GetCustomFileByName(aname)));
    DMScript.FProject.CreateCurrentFrameSnapshot(True);
    DMScript.FProject.SaveToFileGameMap(DMScript.FProject.FUserProfile.GetCustomFileByName(aname));
    DMScript.FProject.FUserProfile.RefreshCustomsList;
  except
  end;
end;
{ @end $6C7E14 }

{ @routine $6C7EF8 DScriptUserProfileSaveCustomExt }
procedure DScriptUserProfileSaveCustomExt(const filename: AnsiString; hidegui: Boolean); stdcall;
begin
  try
    CreateDirectories(ExtractFilePath(DMScript.FProject.FUserProfile.GetCustomFileByName(filename)));
    DMScript.FProject.CreateCurrentFrameSnapshot(hidegui);
    DMScript.FProject.SaveToFileGameMap(DMScript.FProject.FUserProfile.GetCustomFileByName(filename));
    DMScript.FProject.FUserProfile.RefreshCustomsList;
  except
  end;
end;
{ @end $6C7EF8 }

{ @routine $6C7FDC DScriptUserProfileDeleteCustom }
procedure DScriptUserProfileDeleteCustom(const aname: AnsiString); stdcall;
begin
  try
    DeleteFile(DMScript.FProject.FUserProfile.GetCustomFileByName(aname));
  except
  end;
end;
{ @end $6C7FDC }

{ @routine $6C805C DScriptUserProfileCustomIndex }
function DScriptUserProfileCustomIndex(const aname: AnsiString): Integer; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetCustomIndexByName(aname);
end;
{ @end $6C805C }

{ @routine $6C807C DScriptUserGetProfileName }
function DScriptUserGetProfileName: AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.FProfileName;
end;
{ @end $6C807C }

{ @routine $6C809C DScriptUserGetProfileNameByIndex }
function DScriptUserGetProfileNameByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetProfileNameByIndex(aindex);
end;
{ @end $6C809C }

{ @routine $6C80BC DScriptUserGetProfileFileNameByIndex }
function DScriptUserGetProfileFileNameByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetProfilesRoot + DMScript.FProject.FUserProfile.GetProfileNameByIndex(aindex) + PathDelim + 'profile.cfg';
end;
{ @end $6C80BC }

{ @routine $6C8168 DScriptUserGetProfilesCount }
function DScriptUserGetProfilesCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetProfilesCount;
end;
{ @end $6C8168 }

{ @routine $6C817C DScriptUserGetProfileSavesCount }
function DScriptUserGetProfileSavesCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetSavesCount;
end;
{ @end $6C817C }

{ @routine $6C8190 DScriptUserGetProfileSaveByIndex }
function DScriptUserGetProfileSaveByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetSaveNameByIndex(aindex);
end;
{ @end $6C8190 }

{ @routine $6C81B0 DScriptUserGetProfileSaveFilePathByIndex }
function DScriptUserGetProfileSaveFilePathByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetSaveFileByName(DMScript.FProject.FUserProfile.GetSaveNameByIndex(aindex));
end;
{ @end $6C81B0 }

{ Original code fed FileAge = -1 (file not found) into FileDateToDateTime, which
  raises EConvertError and aborts the whole ShowLoadGame script (empty list). }
function SafeFileDateString(const FileName: AnsiString): AnsiString;
var
  Age: LongInt;
begin
  Result := '';
  try
    {$IFDEF FPC}{$IFNDEF LINUX}
    Age := FileAge(OSWPathToSystemEncoding(FileName));
    {$ELSE}
    Age := FileAge(FileName);
    {$ENDIF}{$ELSE}
    Age := FileAge(FileName);
    {$ENDIF}
    if Age <> -1 then
      Result := FormatDateTime('dd/mm/yy hh:nn', FileDateToDateTime(Age));
  except
    Result := '';
  end;
end;

{ @routine $6C821C DScriptUserGetProfileSaveDateByIndex }
function DScriptUserGetProfileSaveDateByIndex(aindex: Integer): AnsiString; stdcall;
begin
  with DMScript.FProject.FUserProfile do
    Result := SafeFileDateString(GetSaveFileByName(GetSaveNameByIndex(aindex)));
end;
{ @end $6C821C }

{ @routine $6C82BC DScriptUserGetProfileReplaysCount }
function DScriptUserGetProfileReplaysCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetReplaysCount;
end;
{ @end $6C82BC }

{ @routine $6C82D0 DScriptUserGetProfileReplayByIndex }
function DScriptUserGetProfileReplayByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetReplayNameByIndex(aindex);
end;
{ @end $6C82D0 }

{ @routine $6C82F0 DScriptUserGetProfileReplayFilePathByIndex }
function DScriptUserGetProfileReplayFilePathByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetReplayFileByName(DMScript.FProject.FUserProfile.GetReplayNameByIndex(aindex));
end;
{ @end $6C82F0 }

{ @routine $6C835C DScriptUserGetProfileReplayDateByIndex }
function DScriptUserGetProfileReplayDateByIndex(aindex: Integer): AnsiString; stdcall;
begin
  with DMScript.FProject.FUserProfile do
    Result := SafeFileDateString(GetReplayFileByName(GetReplayNameByIndex(aindex)));
end;
{ @end $6C835C }

{ @routine $6C83FC DScriptUserGetProfileCustomsCount }
function DScriptUserGetProfileCustomsCount: Integer; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetCustomsCount;
end;
{ @end $6C83FC }

{ @routine $6C8410 DScriptUserGetProfileCustomByIndex }
function DScriptUserGetProfileCustomByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetCustomNameByIndex(aindex);
end;
{ @end $6C8410 }

{ @routine $6C8430 DScriptUserGetProfileCustomFilePathByIndex }
function DScriptUserGetProfileCustomFilePathByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := DMScript.FProject.FUserProfile.GetCustomFileByName(DMScript.FProject.FUserProfile.GetCustomNameByIndex(aindex));
end;
{ @end $6C8430 }

{ @routine $6C849C DScriptUserGetProfileCustomDateByIndex }
function DScriptUserGetProfileCustomDateByIndex(aindex: Integer): AnsiString; stdcall;
begin
  with DMScript.FProject.FUserProfile do
    Result := SafeFileDateString(GetCustomFileByName(GetCustomNameByIndex(aindex)));
end;
{ @end $6C849C }

{ @routine $6C853C DScriptUserProfileRefreshSavesList }
procedure DScriptUserProfileRefreshSavesList; stdcall;
begin
  DMScript.FProject.FUserProfile.RefreshSavesList;
end;
{ @end $6C853C }

{ @routine $6C8550 DScriptUserProfileRefreshReplaysList }
procedure DScriptUserProfileRefreshReplaysList; stdcall;
begin
  DMScript.FProject.FUserProfile.RefreshReplaysList;
end;
{ @end $6C8550 }

{ @routine $6C8564 DScriptUserProfileRefreshCustomsList }
procedure DScriptUserProfileRefreshCustomsList; stdcall;
begin
  DMScript.FProject.FUserProfile.RefreshCustomsList;
end;
{ @end $6C8564 }

{ @routine $6C8578 DScriptUserProfileRefreshProfilesList }
procedure DScriptUserProfileRefreshProfilesList; stdcall;
begin
  DMScript.FProject.FUserProfile.RefreshProfilesList;
end;
{ @end $6C8578 }

{ @routine $6C858C DScriptSetUserProfileCustomsRoot }
procedure DScriptSetUserProfileCustomsRoot(const customsroot: AnsiString); stdcall;
begin
  gUserProfileCustomsRoot := customsroot;
end;
{ @end $6C858C }

{ @routine $6C85A0 DScriptGetUserProfileCustomsRoot }
function DScriptGetUserProfileCustomsRoot: AnsiString; stdcall;
begin
  Result := gUserProfileCustomsRoot;
end;
{ @end $6C85A0 }

{ @routine $6C85B8 DScriptGetUserProfileStateMachineHandle }
function DScriptGetUserProfileStateMachineHandle: Integer; stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(DMScript.FProject.FUserProfile.FStateMachine);
  {$ELSE}
  Result := PtrInt(DMScript.FProject.FUserProfile.FStateMachine);
  {$ENDIF}{$ELSE}
  Result := PtrInt(DMScript.FProject.FUserProfile.FStateMachine);
  {$ENDIF}
end;
{ @end $6C85B8 }

// @unit-initialization $6C85FC
// @unit-finalization $6C85CC
initialization
finalization
end.

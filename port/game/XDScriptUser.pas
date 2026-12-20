unit XDScriptUser;
{$I oc3.inc}

{ Script API of the user profile: profile variables (the profile state machine), profiles, saved maps, replays and
  custom maps of the profile: the native unit XDScriptUser (code 0x006C60AC..0x006C85CB). RegisterUnit
  (0x006C60AC) registers 60 native functions with the script unit through TDSUnit slot $30 (Sub_0051A78C) with
  the original declaration strings in the original order; the script engine calls each DScript* function
  (stdcall). Translated from this repository's decomp/ recovery and the disassembly of the game binary.
  PORT: script handles are object references kept in a script Integer, exactly as in the 32-bit original. }

interface

uses Classes, SysUtils, dsUnit;

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_006C60AC(AUnit: TDSUnit): Boolean; inline;

implementation

uses OSWApplicationFileIO, XDMScript, XProject, XStateMachine, XUserProfile;

function HandleOf(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

function Project: TXProject; inline;
begin
  Result := XDMScript.Sub_00705944.F4C;
end;

function Profile: TXUserProfile; inline;
begin
  Result := XDMScript.Sub_00705944.F4C.FUserProfile;
end;

{ the profile variables machine (TXUserProfile +$1C) }
function Vars: TXStateMachine; inline;
begin
  Result := XDMScript.Sub_00705944.F4C.FUserProfile.FStateMachine;
end;

{ 0x006C7440 }
procedure DScriptSetUserValue(const key: AnsiString; const value: AnsiString); stdcall;
begin
  Vars.Sub_00863FD0(key, value);
end;

{ 0x006C7464 }
function DScriptGetUserValue(const key: AnsiString): AnsiString; stdcall;
begin
  Result := Vars.Sub_00863FB4(key);
end;

{ 0x006C7488 }
procedure DScriptSetUserIntValue(const key: AnsiString; value: Integer); stdcall;
begin
  Vars.Sub_008640F4(key, value);
end;

{ 0x006C74AC }
function DScriptGetUserIntValue(const key: AnsiString): Integer; stdcall;
begin
  Result := Vars.Sub_0086409C(key);
end;

{ 0x006C74CC }
procedure DScriptSetUserFloatValue(const key: AnsiString; value: Single); stdcall;
begin
  Vars.Sub_00864040(key, value);
end;

{ 0x006C74F0 }
function DScriptGetUserFloatValue(const key: AnsiString): Single; stdcall;
begin
  Result := Vars.Sub_00863FDC(key);
end;

{ 0x006C751C }
function DScriptGetUserBoolValue(const key: AnsiString): Boolean; stdcall;
begin
  Result := Vars.Sub_0086414C(key);
end;

{ 0x006C753C }
procedure DScriptSetUserBoolValue(const key: AnsiString; value: Boolean); stdcall;
begin
  Vars.Sub_008641D8(key, value);
end;

{ 0x006C7560 }
procedure DScriptSetUserValueInd(index: Integer; const value: AnsiString); stdcall;
begin
  Vars.Sub_0086422C(index, value);
end;

{ 0x006C7584 }
function DScriptGetUserValueInd(index: Integer): AnsiString; stdcall;
begin
  Result := Vars.Sub_00864210(index);
end;

{ 0x006C75A8 }
function DScriptGetUserIntValueInd(index: Integer): Integer; stdcall;
begin
  Result := Vars.Sub_008642F8(index);
end;

{ 0x006C75C8 }
procedure DScriptSetUserIntValueInd(index: Integer; value: Integer); stdcall;
begin
  Vars.Sub_00864350(index, value);
end;

{ 0x006C75EC }
function DScriptGetUserFloatValueInd(index: Integer): Single; stdcall;
begin
  Result := Vars.Sub_00864238(index);
end;

{ 0x006C7618 }
procedure DScriptSetUserFloatValueInd(index: Integer; value: Single); stdcall;
begin
  Vars.Sub_0086429C(index, value);
end;

{ 0x006C763C }
function DScriptGetUserBoolValueInd(index: Integer): Boolean; stdcall;
begin
  Result := Vars.Sub_008643A8(index);
end;

{ 0x006C765C }
procedure DScriptSetUserBoolValueInd(index: Integer; value: Boolean); stdcall;
begin
  Vars.Sub_0086444C(index, value);
end;

{ 0x006C7680 }
procedure DScriptUserExecuteState(const state: AnsiString); stdcall;
var
  S: AnsiString;
begin
  S := state;
  { the owner of the profile machine is the profile }
  Vars.FField0842 := Profile;
  Vars.Sub_008638E0(S);
end;

{ 0x006C7700 }
function DScriptUserCreateProfile(const aname: AnsiString): Boolean; stdcall;
begin
  try
    Result := Profile.Sub_00737548(aname);
  except
    Result := False;
  end;
end;

{ 0x006C774C }
function DScriptUserSelectProfile(const aname: AnsiString): Boolean; stdcall;
begin
  try
    Result := Profile.Sub_0073791C(aname);
  except
    Result := False;
  end;
end;

{ 0x006C7798 }
function DScriptUserRenameProfile(const aname: AnsiString): Boolean; stdcall;
begin
  try
    Result := Profile.Sub_00737844(aname);
  except
    Result := False;
  end;
end;

{ 0x006C77E4 }
function DScriptUserDeleteProfile(const aname: AnsiString): Boolean; stdcall;
begin
  try
    Result := Profile.Sub_007377E4(aname);
  except
    Result := False;
  end;
end;

{ 0x006C7830 }
function DScriptUserSaveProfile: Boolean; stdcall;
begin
  try
    Profile.Sub_007375EC(True, True);
    Result := True;
  except
    Result := False;
  end;
end;

{ 0x006C787C }
function DScriptUserSaveProfileExt(const engine, data: Boolean): Boolean; stdcall;
begin
  try
    Profile.Sub_007375EC(engine, data);
    Result := True;
  except
    Result := False;
  end;
end;

{ 0x006C807C }
function DScriptUserGetProfileName: AnsiString; stdcall;
begin
  Result := Profile.FField04;
end;

{ 0x006C809C }
function DScriptUserGetProfileNameByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := Profile.Sub_007384AC(aindex);
end;

{ 0x006C80BC }
function DScriptUserGetProfileFileNameByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := Profile.Sub_00737498 + Profile.Sub_007384AC(aindex) + '\' + 'profile.cfg';
end;

{ 0x006C8168 }
function DScriptUserGetProfilesCount: Integer; stdcall;
begin
  Result := Profile.Sub_00738538;
end;

{ 0x006C78CC }
procedure DScriptUserProfileLoadMap(const aname: AnsiString); stdcall;
begin
  Project.FNeededMapFileName := Profile.Sub_00738764(aname);
  Project.FNeededMap := True;
end;

{ 0x006C7940 }
procedure DScriptUserProfileSaveMap(const aname: AnsiString); stdcall;
begin
  try
    OSWApplicationFileIO.Sub_004C322C(ExtractFilePath(Profile.Sub_00738764(aname)));
    Project.Sub_00712E88(True);
    Project.Sub_0071228C(Profile.Sub_00738764(aname));
    Profile.Sub_00738134;
  except
  end;
end;

{ 0x006C7A24 }
procedure DScriptUserProfileSaveMapExt(const filename: AnsiString; const hidegui: Boolean); stdcall;
begin
  try
    OSWApplicationFileIO.Sub_004C322C(ExtractFilePath(Profile.Sub_00738764(filename)));
    Project.Sub_00712E88(hidegui);
    Project.Sub_0071228C(Profile.Sub_00738764(filename));
    Profile.Sub_00738134;
  except
  end;
end;

{ 0x006C7B08 }
procedure DScriptUserProfileDeleteMap(const aname: AnsiString); stdcall;
begin
  try
    DeleteFile(Profile.Sub_00738764(aname));
  except
  end;
end;

{ 0x006C7B88 }
function DScriptUserProfileSaveMapIndex(const aname: AnsiString): Integer; stdcall;
begin
  Result := Profile.Sub_0073807C(aname);
end;

{ 0x006C7BA8 }
procedure DScriptUserProfileLoadReplay(const aname: AnsiString); stdcall;
begin
  Project.FNeededMapFileName := Profile.Sub_00738834(aname);
  Project.FNeededMap := True;
end;

{ 0x006C7C1C }
procedure DScriptUserProfileSaveReplay(const aname: AnsiString; const sorignmap: AnsiString); stdcall;
begin
  try
    OSWApplicationFileIO.Sub_004C322C(ExtractFilePath(Profile.Sub_00738834(aname)));
    Project.Sub_00712E88(True);
    Project.Sub_007145D4(Profile.Sub_00738834(aname), sorignmap);
    Profile.Sub_00738260;
  except
  end;
end;

{ 0x006C7D00 }
procedure DScriptUserProfileDeleteReplay(const aname: AnsiString); stdcall;
begin
  try
    DeleteFile(Profile.Sub_00738834(aname));
  except
  end;
end;

{ 0x006C7D80 }
function DScriptUserProfileReplayIndex(const aname: AnsiString): Integer; stdcall;
begin
  Result := Profile.Sub_00737CCC(aname);
end;

{ 0x006C7DA0 }
procedure DScriptUserProfileLoadCustom(const aname: AnsiString); stdcall;
begin
  Project.FNeededMapFileName := Profile.Sub_00738908(aname);
  Project.FNeededMap := True;
end;

{ 0x006C7E14 }
procedure DScriptUserProfileSaveCustom(const aname: AnsiString); stdcall;
begin
  try
    OSWApplicationFileIO.Sub_004C322C(ExtractFilePath(Profile.Sub_00738908(aname)));
    Project.Sub_00712E88(True);
    Project.Sub_0071228C(Profile.Sub_00738908(aname));
    Profile.Sub_00738390;
  except
  end;
end;

{ 0x006C7EF8 }
procedure DScriptUserProfileSaveCustomExt(const filename: AnsiString; hidegui: Boolean); stdcall;
begin
  try
    OSWApplicationFileIO.Sub_004C322C(ExtractFilePath(Profile.Sub_00738908(filename)));
    Project.Sub_00712E88(hidegui);
    Project.Sub_0071228C(Profile.Sub_00738908(filename));
    Profile.Sub_00738390;
  except
  end;
end;

{ 0x006C7FDC }
procedure DScriptUserProfileDeleteCustom(const aname: AnsiString); stdcall;
begin
  try
    DeleteFile(Profile.Sub_00738908(aname));
  except
  end;
end;

{ 0x006C805C }
function DScriptUserProfileCustomIndex(const aname: AnsiString): Integer; stdcall;
begin
  Result := Profile.Sub_00737E48(aname);
end;

{ 0x006C817C }
function DScriptUserGetProfileSavesCount: Integer; stdcall;
begin
  Result := Profile.Sub_00738128;
end;

{ 0x006C8190 }
function DScriptUserGetProfileSaveByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := Profile.Sub_00737FB8(aindex);
end;

{ 0x006C81B0 }
function DScriptUserGetProfileSaveFilePathByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := Profile.Sub_00738764(Profile.Sub_00737FB8(aindex));
end;

{ 0x006C821C }
function DScriptUserGetProfileSaveDateByIndex(aindex: Integer): AnsiString; stdcall;
var
  P: TXUserProfile;
begin
  P := Profile;
  Result := FormatDateTime('dd/mm/yy hh:nn', FileDateToDateTime(FileAge(P.Sub_00738764(P.Sub_00737FB8(aindex)))));
end;

{ 0x006C82BC }
function DScriptUserGetProfileReplaysCount: Integer; stdcall;
begin
  Result := Profile.Sub_00737CC0;
end;

{ 0x006C82D0 }
function DScriptUserGetProfileReplayByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := Profile.Sub_00737D78(aindex);
end;

{ 0x006C82F0 }
function DScriptUserGetProfileReplayFilePathByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := Profile.Sub_00738834(Profile.Sub_00737D78(aindex));
end;

{ 0x006C835C }
function DScriptUserGetProfileReplayDateByIndex(aindex: Integer): AnsiString; stdcall;
var
  P: TXUserProfile;
begin
  P := Profile;
  Result := FormatDateTime('dd/mm/yy hh:nn', FileDateToDateTime(FileAge(P.Sub_00738834(P.Sub_00737D78(aindex)))));
end;

{ 0x006C83FC }
function DScriptUserGetProfileCustomsCount: Integer; stdcall;
begin
  Result := Profile.Sub_00737E3C;
end;

{ 0x006C8410 }
function DScriptUserGetProfileCustomByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := Profile.Sub_00737EF4(aindex);
end;

{ 0x006C8430 }
function DScriptUserGetProfileCustomFilePathByIndex(aindex: Integer): AnsiString; stdcall;
begin
  Result := Profile.Sub_00738908(Profile.Sub_00737EF4(aindex));
end;

{ 0x006C849C }
function DScriptUserGetProfileCustomDateByIndex(aindex: Integer): AnsiString; stdcall;
var
  P: TXUserProfile;
begin
  P := Profile;
  Result := FormatDateTime('dd/mm/yy hh:nn', FileDateToDateTime(FileAge(P.Sub_00738908(P.Sub_00737EF4(aindex)))));
end;

{ 0x006C853C }
procedure DScriptUserProfileRefreshSavesList; stdcall;
begin
  Profile.Sub_00738134;
end;

{ 0x006C8550 }
procedure DScriptUserProfileRefreshReplaysList; stdcall;
begin
  Profile.Sub_00738260;
end;

{ 0x006C8564 }
procedure DScriptUserProfileRefreshCustomsList; stdcall;
begin
  Profile.Sub_00738390;
end;

{ 0x006C8578 }
procedure DScriptUserProfileRefreshProfilesList; stdcall;
begin
  Profile.Sub_00738544;
end;

{ 0x006C858C }
procedure DScriptSetUserProfileCustomsRoot(const customsroot: AnsiString); stdcall;
begin
  XUserProfile.G008FA520 := customsroot;
end;

{ 0x006C85A0 }
function DScriptGetUserProfileCustomsRoot: AnsiString; stdcall;
begin
  Result := XUserProfile.G008FA520;
end;

{ 0x006C85B8 }
function DScriptGetUserProfileStateMachineHandle: Integer; stdcall;
begin
  Result := HandleOf(Vars);
end;


{ 0x006C60AC }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C('procedure SetUserValue(const key: String; const value: String)', @DScriptSetUserValue);
  AUnit.Sub_0051A78C(' function GetUserValue(const key: String): String', @DScriptGetUserValue);
  AUnit.Sub_0051A78C('procedure SetUserIntValue(const key: String; value: Integer)', @DScriptSetUserIntValue);
  AUnit.Sub_0051A78C(' function GetUserIntValue(const key: String): Integer', @DScriptGetUserIntValue);
  AUnit.Sub_0051A78C('procedure SetUserFloatValue(const key: String; value: Float)', @DScriptSetUserFloatValue);
  AUnit.Sub_0051A78C(' function GetUserFloatValue(const key: String): Float', @DScriptGetUserFloatValue);
  AUnit.Sub_0051A78C(' function GetUserBoolValue(const key: String): Boolean', @DScriptGetUserBoolValue);
  AUnit.Sub_0051A78C('procedure SetUserBoolValue(const key: String; value: Boolean)', @DScriptSetUserBoolValue);
  AUnit.Sub_0051A78C('procedure SetUserValueInd(index: Integer; const value: String)', @DScriptSetUserValueInd);
  AUnit.Sub_0051A78C(' function GetUserValueInd(index: Integer): String', @DScriptGetUserValueInd);
  AUnit.Sub_0051A78C(' function GetUserIntValueInd(index: Integer): Integer', @DScriptGetUserIntValueInd);
  AUnit.Sub_0051A78C('procedure SetUserIntValueInd(index: Integer; value: Integer)', @DScriptSetUserIntValueInd);
  AUnit.Sub_0051A78C(' function GetUserFloatValueInd(index: Integer): Float', @DScriptGetUserFloatValueInd);
  AUnit.Sub_0051A78C('procedure SetUserFloatValueInd(index: Integer; value: Float)', @DScriptSetUserFloatValueInd);
  AUnit.Sub_0051A78C(' function GetUserBoolValueInd(index: Integer): Boolean', @DScriptGetUserBoolValueInd);
  AUnit.Sub_0051A78C('procedure SetUserBoolValueInd(index: Integer; value: Boolean)', @DScriptSetUserBoolValueInd);
  AUnit.Sub_0051A78C('procedure UserExecuteState(const state: String)', @DScriptUserExecuteState);
  AUnit.Sub_0051A78C(' function UserCreateProfile(const aname: String): Boolean', @DScriptUserCreateProfile);
  AUnit.Sub_0051A78C(' function UserSelectProfile(const aname: String): Boolean', @DScriptUserSelectProfile);
  AUnit.Sub_0051A78C(' function UserRenameProfile(const aname: String): Boolean', @DScriptUserRenameProfile);
  AUnit.Sub_0051A78C(' function UserDeleteProfile(const aname: String): Boolean', @DScriptUserDeleteProfile);
  AUnit.Sub_0051A78C(' function UserSaveProfile: Boolean', @DScriptUserSaveProfile);
  AUnit.Sub_0051A78C(' function UserSaveProfileExt(const engine, data: boolean): Boolean', @DScriptUserSaveProfileExt);
  AUnit.Sub_0051A78C(' function UserGetProfileName: String', @DScriptUserGetProfileName);
  AUnit.Sub_0051A78C(' function UserGetProfileNameByIndex(aindex: Integer): String', @DScriptUserGetProfileNameByIndex);
  AUnit.Sub_0051A78C(' function UserGetProfileFileNameByIndex(aindex: Integer): String', @DScriptUserGetProfileFileNameByIndex);
  AUnit.Sub_0051A78C(' function UserGetProfilesCount: Integer', @DScriptUserGetProfilesCount);
  AUnit.Sub_0051A78C('procedure UserProfileLoadMap(const aname: String)', @DScriptUserProfileLoadMap);
  AUnit.Sub_0051A78C('procedure UserProfileSaveMap(const aname: String)', @DScriptUserProfileSaveMap);
  AUnit.Sub_0051A78C('procedure UserProfileSaveMapExt(const filename: String; const hidegui: Boolean)', @DScriptUserProfileSaveMapExt);
  AUnit.Sub_0051A78C('procedure UserProfileDeleteMap(const aname: String)', @DScriptUserProfileDeleteMap);
  AUnit.Sub_0051A78C(' function UserProfileSaveMapIndex(const aname: String): Integer', @DScriptUserProfileSaveMapIndex);
  AUnit.Sub_0051A78C('procedure UserProfileLoadReplay(const aname: String)', @DScriptUserProfileLoadReplay);
  AUnit.Sub_0051A78C('procedure UserProfileSaveReplay(const aname: String; const sorignmap: String)', @DScriptUserProfileSaveReplay);
  AUnit.Sub_0051A78C('procedure UserProfileDeleteReplay(const aname: String)', @DScriptUserProfileDeleteReplay);
  AUnit.Sub_0051A78C(' function UserProfileReplayIndex(const aname: String): Integer', @DScriptUserProfileReplayIndex);
  AUnit.Sub_0051A78C('procedure UserProfileLoadCustom(const aname: String)', @DScriptUserProfileLoadCustom);
  AUnit.Sub_0051A78C('procedure UserProfileSaveCustom(const aname: String)', @DScriptUserProfileSaveCustom);
  AUnit.Sub_0051A78C('procedure UserProfileSaveCustomExt(const filename: String; hidegui: Boolean)', @DScriptUserProfileSaveCustomExt);
  AUnit.Sub_0051A78C('procedure UserProfileDeleteCustom(const aname: String)', @DScriptUserProfileDeleteCustom);
  AUnit.Sub_0051A78C(' function UserProfileCustomIndex(const aname: String): Integer', @DScriptUserProfileCustomIndex);
  AUnit.Sub_0051A78C(' function UserGetProfileSavesCount: Integer', @DScriptUserGetProfileSavesCount);
  AUnit.Sub_0051A78C(' function UserGetProfileSaveByIndex(aindex: Integer): String', @DScriptUserGetProfileSaveByIndex);
  AUnit.Sub_0051A78C(' function UserGetProfileSaveFilePathByIndex(aindex: Integer): String', @DScriptUserGetProfileSaveFilePathByIndex);
  AUnit.Sub_0051A78C(' function UserGetProfileSaveDateByIndex(aindex: Integer): String', @DScriptUserGetProfileSaveDateByIndex);
  AUnit.Sub_0051A78C(' function UserGetProfileReplaysCount: Integer', @DScriptUserGetProfileReplaysCount);
  AUnit.Sub_0051A78C(' function UserGetProfileReplayByIndex(aindex: Integer): String', @DScriptUserGetProfileReplayByIndex);
  AUnit.Sub_0051A78C(' function UserGetProfileReplayFilePathByIndex(aindex: Integer): String', @DScriptUserGetProfileReplayFilePathByIndex);
  AUnit.Sub_0051A78C(' function UserGetProfileReplayDateByIndex(aindex: Integer): String', @DScriptUserGetProfileReplayDateByIndex);
  AUnit.Sub_0051A78C(' function UserGetProfileCustomsCount: Integer', @DScriptUserGetProfileCustomsCount);
  AUnit.Sub_0051A78C(' function UserGetProfileCustomByIndex(aindex: Integer): String', @DScriptUserGetProfileCustomByIndex);
  AUnit.Sub_0051A78C(' function UserGetProfileCustomFilePathByIndex(aindex: Integer): String', @DScriptUserGetProfileCustomFilePathByIndex);
  AUnit.Sub_0051A78C(' function UserGetProfileCustomDateByIndex(aindex: Integer): String', @DScriptUserGetProfileCustomDateByIndex);
  AUnit.Sub_0051A78C('procedure UserProfileRefreshSavesList', @DScriptUserProfileRefreshSavesList);
  AUnit.Sub_0051A78C('procedure UserProfileRefreshReplaysList', @DScriptUserProfileRefreshReplaysList);
  AUnit.Sub_0051A78C('procedure UserProfileRefreshCustomsList', @DScriptUserProfileRefreshCustomsList);
  AUnit.Sub_0051A78C('procedure UserProfileRefreshProfilesList', @DScriptUserProfileRefreshProfilesList);
  AUnit.Sub_0051A78C('procedure SetUserProfileCustomsRoot(const customsroot: String)', @DScriptSetUserProfileCustomsRoot);
  AUnit.Sub_0051A78C(' function GetUserProfileCustomsRoot: String', @DScriptGetUserProfileCustomsRoot);
  AUnit.Sub_0051A78C(' function GetUserProfileStateMachineHandle: Integer', @DScriptGetUserProfileStateMachineHandle);
  Result := True;
end;

function Sub_006C60AC(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

end.

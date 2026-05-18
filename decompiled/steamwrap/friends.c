// =============================================================== //
// Bucket: steamwrap/friends
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   SteamwrapFriendsGetFriendByIndex                             @ 006fa7ac  body=81, c=0/1
//   SteamwrapFriendsGetFriendCount                               @ 006fa788  body=35, c=0/0
//   SteamwrapFriendsGetFriendGamePlayed                          @ 006fa8b4  body=76, c=0/1
//   SteamwrapFriendsGetFriendPersonaName                         @ 006fa868  body=75, c=0/2
//   SteamwrapFriendsGetFriendPersonaNameHistory                  @ 006fa900  body=79, c=0/2
//   SteamwrapFriendsGetFriendPersonaState                        @ 006fa834  body=51, c=0/0
//   SteamwrapFriendsGetFriendRelationship                        @ 006fa800  body=51, c=0/0
//   SteamwrapFriendsGetPersonaName                               @ 006fa714  body=49, c=0/2
//   SteamwrapFriendsGetPersonaState                              @ 006fa770  body=23, c=0/0
//   SteamwrapFriendsGetPlayerNickname                            @ 006fa950  body=75, c=0/2
//   SteamwrapFriendsHasFriend                                    @ 006fa99c  body=55, c=0/0
//   SteamwrapFriendsSetPersonaName                               @ 006fa748  body=40, c=0/1
//
// =============================================================== //

// --- SteamwrapFriendsGetFriendByIndex  @006fa7ac  body=81  c=0/1 ---
//   callees: _System_AllocMem


/* DWS-native: procedure SteamwrapFriendsGetFriendByIndex(friendindex, friendflags: integer; var
   steamid: pointer) */

void __stdcall SteamwrapFriendsGetFriendByIndex(int friendindex,int friendflags,undefined **steamid)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 local_c;
  undefined4 local_8;
  
  if (*(int *)PTR_DAT_008fc6b4 != 0) {
    if (*steamid == (undefined *)0x0) {
      puVar2 = (undefined *)_System_AllocMem(8);
      *steamid = puVar2;
    }
    (**(code **)PTR_DAT_008fc6b4)();
    puVar1 = (undefined4 *)*steamid;
    *puVar1 = local_c;
    puVar1[1] = local_8;
  }
  return;
}


// --- SteamwrapFriendsGetFriendCount  @006fa788  body=35  c=0/0 ---


/* DWS-native: function SteamwrapFriendsGetFriendCount(friendflags: integer): integer */

int __stdcall SteamwrapFriendsGetFriendCount(int friendflags)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc9d4 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fc9d4)();
  }
  return iVar1;
}


// --- SteamwrapFriendsGetFriendGamePlayed  @006fa8b4  body=76  c=0/1 ---
//   callees: _System_AllocMem


/* DWS-native: function SteamwrapFriendsGetFriendGamePlayed(const friendid: pointer; var
   friendgameinfo: pointer): boolean */

bool __stdcall SteamwrapFriendsGetFriendGamePlayed(undefined *friendid,undefined **friendgameinfo)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  if (*(int *)PTR_DAT_008fca00 == 0) {
    uVar1 = 0;
  }
  else {
    if (*friendgameinfo == (undefined *)0x0) {
      puVar2 = (undefined *)_System_AllocMem(0x18);
      *friendgameinfo = puVar2;
    }
    if (friendid == (undefined *)0x0) {
      uVar1 = 0;
    }
    else {
      uVar1 = (**(code **)PTR_DAT_008fca00)();
    }
  }
  return (bool)uVar1;
}


// --- SteamwrapFriendsGetFriendPersonaName  @006fa868  body=75  c=0/2 ---
//   callees: FUN_004055f8, _System_LStrClr


/* DWS-native: function SteamwrapFriendsGetFriendPersonaName(const friendid: pointer): string */

char * __stdcall SteamwrapFriendsGetFriendPersonaName(undefined *friendid)

{
  undefined4 uVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  if (*(int *)PTR_DAT_008fba38 == 0) {
    pcVar2 = _System_LStrClr((char **)friendid);
  }
  else if (in_stack_00000008 == 0) {
    pcVar2 = _System_LStrClr((char **)friendid);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fba38)();
    pcVar2 = (char *)FUN_004055f8(friendid,uVar1);
  }
  return pcVar2;
}


// --- SteamwrapFriendsGetFriendPersonaNameHistory  @006fa900  body=79  c=0/2 ---
//   callees: FUN_004055f8, _System_LStrClr


/* DWS-native: function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: pointer;
   personanamenum: integer): string */

char * __stdcall SteamwrapFriendsGetFriendPersonaNameHistory(undefined *friendid,int personanamenum)

{
  undefined4 uVar1;
  char *pcVar2;
  
  if (*(int *)PTR_DAT_008fc2c0 == 0) {
    pcVar2 = _System_LStrClr((char **)friendid);
  }
  else if (personanamenum == 0) {
    pcVar2 = _System_LStrClr((char **)friendid);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc2c0)();
    pcVar2 = (char *)FUN_004055f8(friendid,uVar1);
  }
  return pcVar2;
}


// --- SteamwrapFriendsGetFriendPersonaState  @006fa834  body=51  c=0/0 ---


/* DWS-native: function SteamwrapFriendsGetFriendPersonaState(const friendid: pointer): integer */

int __stdcall SteamwrapFriendsGetFriendPersonaState(undefined *friendid)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc140 == 0) {
    iVar1 = 0;
  }
  else if (friendid == (undefined *)0x0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fc140)();
  }
  return iVar1;
}


// --- SteamwrapFriendsGetFriendRelationship  @006fa800  body=51  c=0/0 ---


/* DWS-native: function SteamwrapFriendsGetFriendRelationship(const friendid: pointer): integer */

int __stdcall SteamwrapFriendsGetFriendRelationship(undefined *friendid)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc300 == 0) {
    iVar1 = 0;
  }
  else if (friendid == (undefined *)0x0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fc300)();
  }
  return iVar1;
}


// --- SteamwrapFriendsGetPersonaName  @006fa714  body=49  c=0/2 ---
//   callees: FUN_004055f8, _System_LStrClr


/* DWS-native: function SteamwrapFriendsGetPersonaName: string */

char * __stdcall SteamwrapFriendsGetPersonaName(void)

{
  undefined4 uVar1;
  char *pcVar2;
  char **in_stack_00000004;
  
  if (*(int *)PTR_DAT_008fba50 == 0) {
    pcVar2 = _System_LStrClr(in_stack_00000004);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fba50)();
    pcVar2 = (char *)FUN_004055f8(in_stack_00000004,uVar1);
  }
  return pcVar2;
}


// --- SteamwrapFriendsGetPersonaState  @006fa770  body=23  c=0/0 ---


/* DWS-native: function SteamwrapFriendsGetPersonaState: integer */

int __stdcall SteamwrapFriendsGetPersonaState(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc184 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fc184)();
    return iVar1;
  }
  return 0;
}


// --- SteamwrapFriendsGetPlayerNickname  @006fa950  body=75  c=0/2 ---
//   callees: FUN_004055f8, _System_LStrClr


/* DWS-native: function SteamwrapFriendsGetPlayerNickname(const playerid: pointer): string */

char * __stdcall SteamwrapFriendsGetPlayerNickname(undefined *playerid)

{
  undefined4 uVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  if (*(int *)PTR_DAT_008fce08 == 0) {
    pcVar2 = _System_LStrClr((char **)playerid);
  }
  else if (in_stack_00000008 == 0) {
    pcVar2 = _System_LStrClr((char **)playerid);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fce08)();
    pcVar2 = (char *)FUN_004055f8(playerid,uVar1);
  }
  return pcVar2;
}


// --- SteamwrapFriendsHasFriend  @006fa99c  body=55  c=0/0 ---


/* DWS-native: function SteamwrapFriendsHasFriend(const friendid: pointer; friendflags: integer):
   boolean */

bool __stdcall SteamwrapFriendsHasFriend(undefined *friendid,int friendflags)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fcd70 == 0) {
    uVar1 = 0;
  }
  else if (friendid == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fcd70)();
  }
  return (bool)uVar1;
}


// --- SteamwrapFriendsSetPersonaName  @006fa748  body=40  c=0/1 ---
//   callees: thunk_FUN_004058cc


/* DWS-native: function SteamwrapFriendsSetPersonaName(var name: string): integer */

int __stdcall SteamwrapFriendsSetPersonaName(char **name)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc504 == 0) {
    iVar1 = 0;
  }
  else {
    thunk_FUN_004058cc(name);
    iVar1 = (**(code **)PTR_DAT_008fc504)();
  }
  return iVar1;
}



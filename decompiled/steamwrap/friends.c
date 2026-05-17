// =============================================================== //
// Bucket: steamwrap/friends
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   SteamwrapFriendsGetFriendByIndex                             @ 006fa7ac  body=81, callers=0
//   SteamwrapFriendsGetFriendCount                               @ 006fa788  body=35, callers=0
//   SteamwrapFriendsGetFriendGamePlayed                          @ 006fa8b4  body=76, callers=0
//   SteamwrapFriendsGetFriendPersonaName                         @ 006fa868  body=75, callers=0
//   SteamwrapFriendsGetFriendPersonaNameHistory                  @ 006fa900  body=79, callers=0
//   SteamwrapFriendsGetFriendPersonaState                        @ 006fa834  body=51, callers=0
//   SteamwrapFriendsGetFriendRelationship                        @ 006fa800  body=51, callers=0
//   SteamwrapFriendsGetPersonaName                               @ 006fa714  body=49, callers=0
//   SteamwrapFriendsGetPersonaState                              @ 006fa770  body=23, callers=0
//   SteamwrapFriendsGetPlayerNickname                            @ 006fa950  body=75, callers=0
//   SteamwrapFriendsHasFriend                                    @ 006fa99c  body=55, callers=0
//   SteamwrapFriendsSetPersonaName                               @ 006fa748  body=40, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006fa7ac
// name:      SteamwrapFriendsGetFriendByIndex
// signature: DWS-native: procedure SteamwrapFriendsGetFriendByIndex(friendindex, friendflags: integer; var steamid: pointer)
// body_size: 81
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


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
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamid = puVar2;
    }
    (**(code **)PTR_DAT_008fc6b4)();
    puVar1 = (undefined4 *)*steamid;
    *puVar1 = local_c;
    puVar1[1] = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      006fa788
// name:      SteamwrapFriendsGetFriendCount
// signature: DWS-native: function SteamwrapFriendsGetFriendCount(friendflags: integer): integer
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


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


// ====================================================================== //
// addr:      006fa8b4
// name:      SteamwrapFriendsGetFriendGamePlayed
// signature: DWS-native: function SteamwrapFriendsGetFriendGamePlayed(const friendid: pointer; var friendgameinfo: pointer): boolean
// body_size: 76
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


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
      puVar2 = (undefined *)FUN_00402e7c(0x18);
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


// ====================================================================== //
// addr:      006fa868
// name:      SteamwrapFriendsGetFriendPersonaName
// signature: DWS-native: function SteamwrapFriendsGetFriendPersonaName(const friendid: pointer): string
// body_size: 75
// callers (0): (none)
// callees (2): FUN_00405400, FUN_004055f8
// ====================================================================== //


/* DWS-native: function SteamwrapFriendsGetFriendPersonaName(const friendid: pointer): string */

char * __stdcall SteamwrapFriendsGetFriendPersonaName(undefined *friendid)

{
  undefined4 uVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  if (*(int *)PTR_DAT_008fba38 == 0) {
    pcVar2 = (char *)FUN_00405400(friendid);
  }
  else if (in_stack_00000008 == 0) {
    pcVar2 = (char *)FUN_00405400(friendid);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fba38)();
    pcVar2 = (char *)FUN_004055f8(friendid,uVar1);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006fa900
// name:      SteamwrapFriendsGetFriendPersonaNameHistory
// signature: DWS-native: function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: pointer; personanamenum: integer): string
// body_size: 79
// callers (0): (none)
// callees (2): FUN_00405400, FUN_004055f8
// ====================================================================== //


/* DWS-native: function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: pointer;
   personanamenum: integer): string */

char * __stdcall SteamwrapFriendsGetFriendPersonaNameHistory(undefined *friendid,int personanamenum)

{
  undefined4 uVar1;
  char *pcVar2;
  
  if (*(int *)PTR_DAT_008fc2c0 == 0) {
    pcVar2 = (char *)FUN_00405400(friendid);
  }
  else if (personanamenum == 0) {
    pcVar2 = (char *)FUN_00405400(friendid);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc2c0)();
    pcVar2 = (char *)FUN_004055f8(friendid,uVar1);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006fa834
// name:      SteamwrapFriendsGetFriendPersonaState
// signature: DWS-native: function SteamwrapFriendsGetFriendPersonaState(const friendid: pointer): integer
// body_size: 51
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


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


// ====================================================================== //
// addr:      006fa800
// name:      SteamwrapFriendsGetFriendRelationship
// signature: DWS-native: function SteamwrapFriendsGetFriendRelationship(const friendid: pointer): integer
// body_size: 51
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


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


// ====================================================================== //
// addr:      006fa714
// name:      SteamwrapFriendsGetPersonaName
// signature: DWS-native: function SteamwrapFriendsGetPersonaName: string
// body_size: 49
// callers (0): (none)
// callees (2): FUN_00405400, FUN_004055f8
// ====================================================================== //


/* DWS-native: function SteamwrapFriendsGetPersonaName: string */

char * __stdcall SteamwrapFriendsGetPersonaName(void)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  if (*(int *)PTR_DAT_008fba50 == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fba50)();
    pcVar2 = (char *)FUN_004055f8(in_stack_00000004,uVar1);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006fa770
// name:      SteamwrapFriendsGetPersonaState
// signature: DWS-native: function SteamwrapFriendsGetPersonaState: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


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


// ====================================================================== //
// addr:      006fa950
// name:      SteamwrapFriendsGetPlayerNickname
// signature: DWS-native: function SteamwrapFriendsGetPlayerNickname(const playerid: pointer): string
// body_size: 75
// callers (0): (none)
// callees (2): FUN_00405400, FUN_004055f8
// ====================================================================== //


/* DWS-native: function SteamwrapFriendsGetPlayerNickname(const playerid: pointer): string */

char * __stdcall SteamwrapFriendsGetPlayerNickname(undefined *playerid)

{
  undefined4 uVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  if (*(int *)PTR_DAT_008fce08 == 0) {
    pcVar2 = (char *)FUN_00405400(playerid);
  }
  else if (in_stack_00000008 == 0) {
    pcVar2 = (char *)FUN_00405400(playerid);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fce08)();
    pcVar2 = (char *)FUN_004055f8(playerid,uVar1);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006fa99c
// name:      SteamwrapFriendsHasFriend
// signature: DWS-native: function SteamwrapFriendsHasFriend(const friendid: pointer; friendflags: integer): boolean
// body_size: 55
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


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


// ====================================================================== //
// addr:      006fa748
// name:      SteamwrapFriendsSetPersonaName
// signature: DWS-native: function SteamwrapFriendsSetPersonaName(var name: string): integer
// body_size: 40
// callers (0): (none)
// callees (1): thunk_FUN_004058cc
// ====================================================================== //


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



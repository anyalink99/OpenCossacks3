// =============================================================== //
// Bucket: lan/public
// Functions: 90
// =============================================================== //
//
// Table of contents:
//   IsLanPublicServerMode                                        @ 006844d8  body=17, callers=0
//   LanPublicServerBanningAdmins                                 @ 00686a58  body=29, callers=0
//   LanPublicServerClientsToParser                               @ 00684514  body=190, callers=0
//   LanPublicServerCloseSession                                  @ 00684478  body=17, callers=0
//   LanPublicServerDeleteAdmins                                  @ 00686a3c  body=26, callers=0
//   LanPublicServerDeleteChats                                   @ 0068689c  body=26, callers=0
//   LanPublicServerDeleteClans                                   @ 00686984  body=26, callers=0
//   LanPublicServerDeleteFriends                                 @ 006867e4  body=26, callers=0
//   LanPublicServerDeleteMembers                                 @ 006869e8  body=29, callers=0
//   LanPublicServerDeleteStats                                   @ 00686b14  body=17, callers=0
//   LanPublicServerEnter                                         @ 00684434  body=45, callers=0
//   LanPublicServerForgotPassword                                @ 006844bc  body=26, callers=0
//   LanPublicServerGetClientCountryByClientID                    @ 00684bd4  body=26, callers=0
//   LanPublicServerGetClientCountryByIndex                       @ 00684b54  body=117, callers=1
//   LanPublicServerGetClientGamesPlayedByClientID                @ 00684e4c  body=22, callers=0
//   LanPublicServerGetClientGamesPlayedByIndex                   @ 00684dd0  body=111, callers=1
//   LanPublicServerGetClientGamesWinByClientID                   @ 00684ee0  body=22, callers=0
//   LanPublicServerGetClientGamesWinByIndex                      @ 00684e64  body=111, callers=1
//   LanPublicServerGetClientIDByIndex                            @ 00684bf0  body=111, callers=0
//   LanPublicServerGetClientIndexByClientID                      @ 00685298  body=54, callers=10
//   LanPublicServerGetClientIndexByClientNick                    @ 006852d0  body=54, callers=0
//   LanPublicServerGetClientInfoByClientID                       @ 00685018  body=26, callers=0
//   LanPublicServerGetClientInfoByIndex                          @ 00684f98  body=117, callers=1
//   LanPublicServerGetClientInfoToParserByClientID               @ 00684a9c  body=26, callers=0
//   LanPublicServerGetClientInfoToParserByIndex                  @ 006849f8  body=153, callers=1
//   LanPublicServerGetClientLastGamePlayedByClientID             @ 00684f7c  body=26, callers=0
//   LanPublicServerGetClientLastGamePlayedByIndex                @ 00684ef8  body=120, callers=1
//   LanPublicServerGetClientNickByClientID                       @ 00684b38  body=26, callers=0
//   LanPublicServerGetClientNickByIndex                          @ 00684ab8  body=117, callers=1
//   LanPublicServerGetClientPingtimeByClientID                   @ 006850c4  body=22, callers=0
//   LanPublicServerGetClientPingtimeByIndex                      @ 00685034  body=129, callers=1
//   LanPublicServerGetClientScoreByClientID                      @ 00684ce8  body=22, callers=0
//   LanPublicServerGetClientScoreByIndex                         @ 00684c6c  body=111, callers=1
//   LanPublicServerGetClientSocketHost                           @ 00686bb0  body=26, callers=0
//   LanPublicServerGetClientSocketPort                           @ 00686be8  body=20, callers=0
//   LanPublicServerGetClientSpecByClientID                       @ 00684980  body=107, callers=0
//   LanPublicServerGetClientSpecByIndex                          @ 006848e8  body=139, callers=0
//   LanPublicServerGetClientStatesByClientID                     @ 00684da8  body=38, callers=0
//   LanPublicServerGetClientStatesByIndex                        @ 00684d00  body=158, callers=1
//   LanPublicServerGetClientTeamByClientID                       @ 00684870  body=109, callers=0
//   LanPublicServerGetClientTeamByIndex                          @ 006847d8  body=141, callers=0
//   LanPublicServerGetClientsCount                               @ 00685240  body=43, callers=0
//   LanPublicServerGetRegIDFrom                                  @ 00684790  body=18, callers=0
//   LanPublicServerGetRegIDTo                                    @ 006847a4  body=18, callers=0
//   LanPublicServerGetRegMessage                                 @ 006847b8  body=32, callers=0
//   LanPublicServerGetSessionIndexByClientID                     @ 00685308  body=54, callers=1
//   LanPublicServerGetSessionInfoToParserByClientID              @ 00685180  body=26, callers=0
//   LanPublicServerGetSessionInfoToParserByIndex                 @ 006850dc  body=153, callers=1
//   LanPublicServerGetSessions                                   @ 00686b28  body=17, callers=0
//   LanPublicServerGetSessionsCount                              @ 0068526c  body=43, callers=0
//   LanPublicServerInsertChats                                   @ 00686828  body=73, callers=0
//   LanPublicServerInsertClans                                   @ 006868e0  body=69, callers=0
//   LanPublicServerInsertMembers                                 @ 006869c8  body=29, callers=0
//   LanPublicServerIsReconnection                                @ 00686b74  body=18, callers=0
//   LanPublicServerLeave                                         @ 00684464  body=17, callers=0
//   LanPublicServerLogin                                         @ 006844ec  body=17, callers=0
//   LanPublicServerPingLock                                      @ 00686b88  body=17, callers=0
//   LanPublicServerPingUnlock                                    @ 00686b9c  body=17, callers=0
//   LanPublicServerProfCountry                                   @ 006851b0  body=32, callers=0
//   LanPublicServerProfGamesPlayed                               @ 006851d0  body=18, callers=0
//   LanPublicServerProfGamesWin                                  @ 006851e4  body=18, callers=0
//   LanPublicServerProfInfo                                      @ 00685220  body=32, callers=0
//   LanPublicServerProfLastGameTime                              @ 006851f8  body=38, callers=0
//   LanPublicServerProfScore                                     @ 0068519c  body=18, callers=0
//   LanPublicServerReconnection                                  @ 00686b3c  body=26, callers=0
//   LanPublicServerReconnectionBySID                             @ 00686b58  body=26, callers=0
//   LanPublicServerRegister                                      @ 00684500  body=17, callers=0
//   LanPublicServerSelectAdmins                                  @ 00686a08  body=17, callers=0
//   LanPublicServerSelectChats                                   @ 00686800  body=37, callers=0
//   LanPublicServerSelectClans                                   @ 006868b8  body=37, callers=0
//   LanPublicServerSelectFriends                                 @ 006867a4  body=29, callers=0
//   LanPublicServerSelectMembers                                 @ 006869a0  body=37, callers=0
//   LanPublicServerSelectStats                                   @ 00686a78  body=17, callers=0
//   LanPublicServerSendMessage                                   @ 006846bc  body=29, callers=0
//   LanPublicServerSendSessionMessage                            @ 006846dc  body=29, callers=0
//   LanPublicServerSendSessionParser                             @ 006846fc  body=51, callers=0
//   LanPublicServerSessionsToParser                              @ 006845e8  body=190, callers=0
//   LanPublicServerSetClientSocketHost                           @ 00686bcc  body=26, callers=0
//   LanPublicServerSetClientSocketPort                           @ 00686bfc  body=27, callers=0
//   LanPublicServerUpdateAdmins                                  @ 00686a1c  body=29, callers=0
//   LanPublicServerUpdateChats                                   @ 0068687c  body=29, callers=0
//   LanPublicServerUpdateClans                                   @ 00686930  body=73, callers=0
//   LanPublicServerUpdateClientInfo                              @ 00684730  body=26, callers=0
//   LanPublicServerUpdateFriends                                 @ 006867c4  body=29, callers=0
//   LanPublicServerUpdateInfo                                    @ 0068477c  body=17, callers=0
//   LanPublicServerUpdateMySessionInfo                           @ 0068474c  body=17, callers=0
//   LanPublicServerUpdateStats                                   @ 00686a8c  body=120, callers=0
//   LanPublicServerUpdateTopUsers                                @ 00684760  body=26, callers=0
//   LanPublicServerUserExist                                     @ 006844a0  body=26, callers=0
//   LanPublicServerWrongCloseSession                             @ 0068448c  body=17, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006844d8
// name:      IsLanPublicServerMode
// signature: DWS-native: function IsLanPublicServerMode: Boolean
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsLanPublicServerMode: Boolean */

bool __stdcall IsLanPublicServerMode(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00686a58
// name:      LanPublicServerBanningAdmins
// signature: DWS-native: procedure LanPublicServerBanningAdmins(userid, ban: integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_005b6f4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerBanningAdmins(userid, ban: integer) */

void __stdcall LanPublicServerBanningAdmins(int userid,int ban)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6f4c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),userid,ban);
  return;
}


// ====================================================================== //
// addr:      00684514
// name:      LanPublicServerClientsToParser
// signature: DWS-native: procedure LanPublicServerClientsToParser(iparser: Integer)
// body_size: 190
// callers (0): (none)
// callees (8): FUN_005b35f4, FUN_005b362c, FUN_005b3704, FUN_005b72c0, FUN_0070643c, FUN_00895430, FUN_00895878, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerClientsToParser(iparser: Integer) */

void __stdcall LanPublicServerClientsToParser(int iparser)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  puStack_18 = (undefined1 *)0x684520;
  uVar2 = GetDMScriptRoot();
  puStack_18 = (undefined1 *)0x684528;
  iVar3 = FUN_0070643c(uVar2,iparser);
  puStack_1c = &LAB_006845ca;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if (iVar3 == 0) {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    puStack_18 = &stack0xfffffffc;
    iVar4 = GetDMScriptRoot();
    cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x6c));
    if (cVar1 == '\0') {
      *in_FS_OFFSET = uStack_20;
    }
    else {
      FUN_00895878(iVar3);
      iVar4 = GetDMScriptRoot();
      iVar4 = FUN_005b362c(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x6c) + 0x7c));
      if (-1 < iVar4 + -1) {
        iVar7 = 0;
        do {
          iVar5 = GetDMScriptRoot();
          uVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x6c) + 0x7c),iVar7
                              );
          uVar6 = FUN_00895430(iVar3,&DAT_006845e4);
          FUN_005b3704(uVar2,uVar6);
          iVar7 = iVar7 + 1;
          iVar4 = iVar4 + -1;
        } while (iVar4 != 0);
      }
      *in_FS_OFFSET = uStack_20;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00684478
// name:      LanPublicServerCloseSession
// signature: DWS-native: procedure LanPublicServerCloseSession
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b5e88, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerCloseSession */

void __stdcall LanPublicServerCloseSession(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5e88(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00686a3c
// name:      LanPublicServerDeleteAdmins
// signature: DWS-native: procedure LanPublicServerDeleteAdmins(userid: integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b6ed4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerDeleteAdmins(userid: integer) */

void __stdcall LanPublicServerDeleteAdmins(int userid)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6ed4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),userid);
  return;
}


// ====================================================================== //
// addr:      0068689c
// name:      LanPublicServerDeleteChats
// signature: DWS-native: procedure LanPublicServerDeleteChats(id: integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b691c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerDeleteChats(id: integer) */

void __stdcall LanPublicServerDeleteChats(int id)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b691c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),id);
  return;
}


// ====================================================================== //
// addr:      00686984
// name:      LanPublicServerDeleteClans
// signature: DWS-native: procedure LanPublicServerDeleteClans(id: integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b6bb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerDeleteClans(id: integer) */

void __stdcall LanPublicServerDeleteClans(int id)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6bb8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),id);
  return;
}


// ====================================================================== //
// addr:      006867e4
// name:      LanPublicServerDeleteFriends
// signature: DWS-native: procedure LanPublicServerDeleteFriends(friend: integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b66b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerDeleteFriends(friend: integer) */

void __stdcall LanPublicServerDeleteFriends(int friend)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b66b4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),friend);
  return;
}


// ====================================================================== //
// addr:      006869e8
// name:      LanPublicServerDeleteMembers
// signature: DWS-native: procedure LanPublicServerDeleteMembers(clanid, userid: integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_005b6d58, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerDeleteMembers(clanid, userid: integer) */

void __stdcall LanPublicServerDeleteMembers(int clanid,int userid)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6d58(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),clanid,userid);
  return;
}


// ====================================================================== //
// addr:      00686b14
// name:      LanPublicServerDeleteStats
// signature: DWS-native: procedure LanPublicServerDeleteStats()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b70c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerDeleteStats() */

void __stdcall LanPublicServerDeleteStats(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b70c8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00684434
// name:      LanPublicServerEnter
// signature: DWS-native: procedure LanPublicServerEnter(const ahost: String; aport: Integer)
// body_size: 45
// callers (0): (none)
// callees (3): FUN_005b5cc8, FUN_005b5db8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerEnter(const ahost: String; aport: Integer) */

void __stdcall LanPublicServerEnter(char *ahost,int aport)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5cc8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  iVar1 = GetDMScriptRoot();
  FUN_005b5db8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),ahost,aport);
  return;
}


// ====================================================================== //
// addr:      006844bc
// name:      LanPublicServerForgotPassword
// signature: DWS-native: procedure LanPublicServerForgotPassword(const semail: String)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b5ff8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerForgotPassword(const semail: String) */

void __stdcall LanPublicServerForgotPassword(char *semail)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5ff8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),semail);
  return;
}


// ====================================================================== //
// addr:      00684bd4
// name:      LanPublicServerGetClientCountryByClientID
// signature: DWS-native: function LanPublicServerGetClientCountryByClientID(aclientid: Integer): String
// body_size: 26
// callers (0): (none)
// callees (2): LanPublicServerGetClientCountryByIndex, LanPublicServerGetClientIndexByClientID
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientCountryByClientID(aclientid: Integer): String */

char * __stdcall LanPublicServerGetClientCountryByClientID(int aclientid)

{
  char *pcVar1;
  int in_stack_00000008;
  
  LanPublicServerGetClientIndexByClientID(in_stack_00000008);
  pcVar1 = LanPublicServerGetClientCountryByIndex(aclientid);
  return pcVar1;
}


// ====================================================================== //
// addr:      00684b54
// name:      LanPublicServerGetClientCountryByIndex
// signature: DWS-native: function LanPublicServerGetClientCountryByIndex(aclientindex: Integer): String
// body_size: 117
// callers (1): LanPublicServerGetClientCountryByClientID
// callees (5): FUN_00405400, FUN_00405454, FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientCountryByIndex(aclientindex: Integer): String */

char * __stdcall LanPublicServerGetClientCountryByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00684bc2;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_1c;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         in_stack_00000008);
    if (iVar2 == 0) {
      FUN_00405400(aclientindex);
    }
    else {
      FUN_00405454(aclientindex,*(undefined4 *)(iVar2 + 0xc));
    }
    *in_FS_OFFSET = uStack_1c;
  }
  return (char *)0x0;
}


// ====================================================================== //
// addr:      00684e4c
// name:      LanPublicServerGetClientGamesPlayedByClientID
// signature: DWS-native: function LanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer
// body_size: 22
// callers (0): (none)
// callees (2): LanPublicServerGetClientGamesPlayedByIndex, LanPublicServerGetClientIndexByClientID
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer
    */

int __stdcall LanPublicServerGetClientGamesPlayedByClientID(int aclientid)

{
  int iVar1;
  
  iVar1 = LanPublicServerGetClientIndexByClientID(aclientid);
  iVar1 = LanPublicServerGetClientGamesPlayedByIndex(iVar1);
  return iVar1;
}


// ====================================================================== //
// addr:      00684dd0
// name:      LanPublicServerGetClientGamesPlayedByIndex
// signature: DWS-native: function LanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer
// body_size: 111
// callers (1): LanPublicServerGetClientGamesPlayedByClientID
// callees (3): FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer
    */

int __stdcall LanPublicServerGetClientGamesPlayedByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  int in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_00684e34;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         aclientindex);
    if (iVar2 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = *(int *)(iVar2 + 0x1c);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// ====================================================================== //
// addr:      00684ee0
// name:      LanPublicServerGetClientGamesWinByClientID
// signature: DWS-native: function LanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer
// body_size: 22
// callers (0): (none)
// callees (2): LanPublicServerGetClientGamesWinByIndex, LanPublicServerGetClientIndexByClientID
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetClientGamesWinByClientID(int aclientid)

{
  int iVar1;
  
  iVar1 = LanPublicServerGetClientIndexByClientID(aclientid);
  iVar1 = LanPublicServerGetClientGamesWinByIndex(iVar1);
  return iVar1;
}


// ====================================================================== //
// addr:      00684e64
// name:      LanPublicServerGetClientGamesWinByIndex
// signature: DWS-native: function LanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer
// body_size: 111
// callers (1): LanPublicServerGetClientGamesWinByClientID
// callees (3): FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer */

int __stdcall LanPublicServerGetClientGamesWinByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  int in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_00684ec8;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         aclientindex);
    if (iVar2 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = *(int *)(iVar2 + 0x20);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// ====================================================================== //
// addr:      00684bf0
// name:      LanPublicServerGetClientIDByIndex
// signature: DWS-native: function LanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer
// body_size: 111
// callers (0): (none)
// callees (3): FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer */

int __stdcall LanPublicServerGetClientIDByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  int in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_00684c54;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         aclientindex);
    if (iVar2 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = *(int *)(iVar2 + 0x10);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// ====================================================================== //
// addr:      00685298
// name:      LanPublicServerGetClientIndexByClientID
// signature: DWS-native: function LanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer
// body_size: 54
// callers (10): LanPublicServerGetClientCountryByClientID, LanPublicServerGetClientGamesPlayedByClientID, LanPublicServerGetClientGamesWinByClientID, LanPublicServerGetClientInfoByClientID, LanPublicServerGetClientInfoToParserByClientID, LanPublicServerGetClientLastGamePlayedByClientID, LanPublicServerGetClientNickByClientID, LanPublicServerGetClientPingtimeByClientID, ... +2 more
// callees (3): FUN_005b354c, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetClientIndexByClientID(int aclientid)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    iVar2 = -1;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b354c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),aclientid);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006852d0
// name:      LanPublicServerGetClientIndexByClientNick
// signature: DWS-native: function LanPublicServerGetClientIndexByClientNick(const anick: String): Integer
// body_size: 54
// callers (0): (none)
// callees (3): FUN_005b357c, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientIndexByClientNick(const anick: String): Integer */

int __stdcall LanPublicServerGetClientIndexByClientNick(char *anick)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    iVar2 = -1;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b357c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),anick);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00685018
// name:      LanPublicServerGetClientInfoByClientID
// signature: DWS-native: function LanPublicServerGetClientInfoByClientID(aclientid: Integer): String
// body_size: 26
// callers (0): (none)
// callees (2): LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientInfoByIndex
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientInfoByClientID(aclientid: Integer): String */

char * __stdcall LanPublicServerGetClientInfoByClientID(int aclientid)

{
  char *pcVar1;
  int in_stack_00000008;
  
  LanPublicServerGetClientIndexByClientID(in_stack_00000008);
  pcVar1 = LanPublicServerGetClientInfoByIndex(aclientid);
  return pcVar1;
}


// ====================================================================== //
// addr:      00684f98
// name:      LanPublicServerGetClientInfoByIndex
// signature: DWS-native: function LanPublicServerGetClientInfoByIndex(aclientindex: Integer): String
// body_size: 117
// callers (1): LanPublicServerGetClientInfoByClientID
// callees (5): FUN_00405400, FUN_00405454, FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientInfoByIndex(aclientindex: Integer): String */

char * __stdcall LanPublicServerGetClientInfoByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00685006;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_1c;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         in_stack_00000008);
    if (iVar2 == 0) {
      FUN_00405400(aclientindex);
    }
    else {
      FUN_00405454(aclientindex,*(undefined4 *)(iVar2 + 0x30));
    }
    *in_FS_OFFSET = uStack_1c;
  }
  return (char *)0x0;
}


// ====================================================================== //
// addr:      00684a9c
// name:      LanPublicServerGetClientInfoToParserByClientID
// signature: DWS-native: function LanPublicServerGetClientInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean
// body_size: 26
// callers (0): (none)
// callees (2): LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientInfoToParserByIndex
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientInfoToParserByClientID(aclientid: Integer; aphandle:
   Integer): Boolean */

bool __stdcall LanPublicServerGetClientInfoToParserByClientID(int aclientid,int aphandle)

{
  bool bVar1;
  int aclientindex;
  
  aclientindex = LanPublicServerGetClientIndexByClientID(aclientid);
  bVar1 = LanPublicServerGetClientInfoToParserByIndex(aclientindex,aphandle);
  return bVar1;
}


// ====================================================================== //
// addr:      006849f8
// name:      LanPublicServerGetClientInfoToParserByIndex
// signature: DWS-native: function LanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle: Integer): Boolean
// body_size: 153
// callers (1): LanPublicServerGetClientInfoToParserByClientID
// callees (6): FUN_005b35f4, FUN_005b3704, FUN_005b72c0, FUN_0070643c, FUN_00895878, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle:
   Integer): Boolean */

bool __stdcall LanPublicServerGetClientInfoToParserByIndex(int aclientindex,int aphandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  bool local_5;
  
  local_5 = false;
  puStack_18 = (undefined1 *)0x684a08;
  uVar2 = GetDMScriptRoot();
  puStack_18 = (undefined1 *)0x684a10;
  iVar3 = FUN_0070643c(uVar2,aphandle);
  puStack_1c = &LAB_00684a86;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if (iVar3 == 0) {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    puStack_18 = &stack0xfffffffc;
    iVar4 = GetDMScriptRoot();
    cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x6c));
    if (cVar1 == '\0') {
      *in_FS_OFFSET = uStack_20;
    }
    else {
      iVar4 = GetDMScriptRoot();
      iVar4 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x6c) + 0x7c),
                           aclientindex);
      local_5 = iVar4 != 0;
      if (local_5) {
        FUN_00895878(iVar3);
        FUN_005b3704(iVar4,iVar3);
      }
      *in_FS_OFFSET = uStack_20;
    }
  }
  return local_5;
}


// ====================================================================== //
// addr:      00684f7c
// name:      LanPublicServerGetClientLastGamePlayedByClientID
// signature: DWS-native: function LanPublicServerGetClientLastGamePlayedByClientID(aclientid: Integer): String
// body_size: 26
// callers (0): (none)
// callees (2): LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientLastGamePlayedByIndex
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientLastGamePlayedByClientID(aclientid: Integer): String
    */

char * __stdcall LanPublicServerGetClientLastGamePlayedByClientID(int aclientid)

{
  char *pcVar1;
  int in_stack_00000008;
  
  LanPublicServerGetClientIndexByClientID(in_stack_00000008);
  pcVar1 = LanPublicServerGetClientLastGamePlayedByIndex(aclientid);
  return pcVar1;
}


// ====================================================================== //
// addr:      00684ef8
// name:      LanPublicServerGetClientLastGamePlayedByIndex
// signature: DWS-native: function LanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): String
// body_size: 120
// callers (1): LanPublicServerGetClientLastGamePlayedByClientID
// callees (5): FUN_00405400, FUN_0040fc6c, FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): String
    */

char * __stdcall LanPublicServerGetClientLastGamePlayedByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00684f69;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_1c;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         in_stack_00000008);
    if (iVar2 == 0) {
      FUN_00405400(aclientindex);
    }
    else {
      FUN_0040fc6c(aclientindex);
    }
    *in_FS_OFFSET = uStack_1c;
  }
  return (char *)0x0;
}


// ====================================================================== //
// addr:      00684b38
// name:      LanPublicServerGetClientNickByClientID
// signature: DWS-native: function LanPublicServerGetClientNickByClientID(aclientid: Integer): String
// body_size: 26
// callers (0): (none)
// callees (2): LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientNickByIndex
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientNickByClientID(aclientid: Integer): String */

char * __stdcall LanPublicServerGetClientNickByClientID(int aclientid)

{
  char *pcVar1;
  int in_stack_00000008;
  
  LanPublicServerGetClientIndexByClientID(in_stack_00000008);
  pcVar1 = LanPublicServerGetClientNickByIndex(aclientid);
  return pcVar1;
}


// ====================================================================== //
// addr:      00684ab8
// name:      LanPublicServerGetClientNickByIndex
// signature: DWS-native: function LanPublicServerGetClientNickByIndex(aclientindex: Integer): String
// body_size: 117
// callers (1): LanPublicServerGetClientNickByClientID
// callees (5): FUN_00405400, FUN_00405454, FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientNickByIndex(aclientindex: Integer): String */

char * __stdcall LanPublicServerGetClientNickByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00684b26;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_1c;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         in_stack_00000008);
    if (iVar2 == 0) {
      FUN_00405400(aclientindex);
    }
    else {
      FUN_00405454(aclientindex,*(undefined4 *)(iVar2 + 8));
    }
    *in_FS_OFFSET = uStack_1c;
  }
  return (char *)0x0;
}


// ====================================================================== //
// addr:      006850c4
// name:      LanPublicServerGetClientPingtimeByClientID
// signature: DWS-native: function LanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer
// body_size: 22
// callers (0): (none)
// callees (2): LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientPingtimeByIndex
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetClientPingtimeByClientID(int aclientid)

{
  int iVar1;
  
  iVar1 = LanPublicServerGetClientIndexByClientID(aclientid);
  iVar1 = LanPublicServerGetClientPingtimeByIndex(iVar1);
  return iVar1;
}


// ====================================================================== //
// addr:      00685034
// name:      LanPublicServerGetClientPingtimeByIndex
// signature: DWS-native: function LanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer
// body_size: 129
// callers (1): LanPublicServerGetClientPingtimeByClientID
// callees (4): FUN_004a6a5c, FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer */

int __stdcall LanPublicServerGetClientPingtimeByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  int in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_006850aa;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         aclientindex);
    if (iVar2 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = FUN_004a6a5c();
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// ====================================================================== //
// addr:      00684ce8
// name:      LanPublicServerGetClientScoreByClientID
// signature: DWS-native: function LanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer
// body_size: 22
// callers (0): (none)
// callees (2): LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientScoreByIndex
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetClientScoreByClientID(int aclientid)

{
  int iVar1;
  
  iVar1 = LanPublicServerGetClientIndexByClientID(aclientid);
  iVar1 = LanPublicServerGetClientScoreByIndex(iVar1);
  return iVar1;
}


// ====================================================================== //
// addr:      00684c6c
// name:      LanPublicServerGetClientScoreByIndex
// signature: DWS-native: function LanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer
// body_size: 111
// callers (1): LanPublicServerGetClientScoreByClientID
// callees (3): FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer */

int __stdcall LanPublicServerGetClientScoreByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  int in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_00684cd0;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         aclientindex);
    if (iVar2 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = *(int *)(iVar2 + 0x14);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// ====================================================================== //
// addr:      00686bb0
// name:      LanPublicServerGetClientSocketHost
// signature: DWS-native: function LanPublicServerGetClientSocketHost: string
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005bb11c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientSocketHost: string */

char * __stdcall LanPublicServerGetClientSocketHost(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_005bb11c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),in_stack_00000004);
  return pcVar2;
}


// ====================================================================== //
// addr:      00686be8
// name:      LanPublicServerGetClientSocketPort
// signature: DWS-native: function LanPublicServerGetClientSocketPort: integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_005bb154, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientSocketPort: integer */

int __stdcall LanPublicServerGetClientSocketPort(void)

{
  int iVar1;
  uint uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_005bb154(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return uVar2 & 0xffff;
}


// ====================================================================== //
// addr:      00684980
// name:      LanPublicServerGetClientSpecByClientID
// signature: DWS-native: function LanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean
// body_size: 107
// callers (0): (none)
// callees (3): FUN_005b72c0, FUN_005bab04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean */

bool __stdcall LanPublicServerGetClientSpecByClientID(int aclientid)

{
  char cVar1;
  int iVar2;
  undefined4 in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined1 local_5;
  
  puStack_18 = &stack0xfffffffc;
  local_5 = (undefined1)((uint)in_ECX >> 0x18);
  puStack_1c = &LAB_006849e0;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005bab04(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),aclientid);
    if (iVar2 == 0) {
      local_5 = 0;
    }
    else {
      local_5 = *(undefined1 *)(iVar2 + 0xc);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return (bool)local_5;
}


// ====================================================================== //
// addr:      006848e8
// name:      LanPublicServerGetClientSpecByIndex
// signature: DWS-native: function LanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean
// body_size: 139
// callers (0): (none)
// callees (4): FUN_005b35f4, FUN_005b72c0, FUN_005bab04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean */

bool __stdcall LanPublicServerGetClientSpecByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined1 local_5;
  
  puStack_18 = &stack0xfffffffc;
  local_5 = (undefined1)((uint)in_ECX >> 0x18);
  puStack_1c = &LAB_00684968;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         aclientindex);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar3 = GetDMScriptRoot();
      iVar2 = FUN_005bab04(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),
                           *(undefined4 *)(iVar2 + 0x10));
    }
    if (iVar2 == 0) {
      local_5 = 0;
    }
    else {
      local_5 = *(undefined1 *)(iVar2 + 0xc);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return (bool)local_5;
}


// ====================================================================== //
// addr:      00684da8
// name:      LanPublicServerGetClientStatesByClientID
// signature: DWS-native: procedure LanPublicServerGetClientStatesByClientID(aclientid: Integer; var online, session, master, played: boolean)
// body_size: 38
// callers (0): (none)
// callees (2): LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientStatesByIndex
// ====================================================================== //


/* DWS-native: procedure LanPublicServerGetClientStatesByClientID(aclientid: Integer; var online,
   session, master, played: boolean) */

void __stdcall
LanPublicServerGetClientStatesByClientID
          (int aclientid,bool *online,bool session,bool master,bool played)

{
  int aclientindex;
  
  aclientindex = LanPublicServerGetClientIndexByClientID(aclientid);
  LanPublicServerGetClientStatesByIndex(aclientindex,online,session,master,played);
  return;
}


// ====================================================================== //
// addr:      00684d00
// name:      LanPublicServerGetClientStatesByIndex
// signature: DWS-native: procedure LanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online, session, master, played: boolean)
// body_size: 158
// callers (1): LanPublicServerGetClientStatesByClientID
// callees (3): FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online,
   session, master, played: boolean) */

void __stdcall
LanPublicServerGetClientStatesByIndex
          (int aclientindex,bool *online,bool session,bool master,bool played)

{
  char cVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined3 in_stack_0000000d;
  undefined3 in_stack_00000011;
  undefined3 in_stack_00000015;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00684d97;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_1c;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         aclientindex);
    if (iVar2 == 0) {
      *online = false;
      *_session = 0;
      *_master = 0;
      *_played = 0;
    }
    else {
      *online = (*(byte *)(iVar2 + 0x18) & 1) != 0;
      *_session = (*(byte *)(iVar2 + 0x18) & 2) != 0;
      *_master = (*(byte *)(iVar2 + 0x18) & 4) != 0;
      *_played = (*(byte *)(iVar2 + 0x18) & 8) != 0;
    }
    *in_FS_OFFSET = uStack_1c;
  }
  return;
}


// ====================================================================== //
// addr:      00684870
// name:      LanPublicServerGetClientTeamByClientID
// signature: DWS-native: function LanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer
// body_size: 109
// callers (0): (none)
// callees (3): FUN_005b72c0, FUN_005bab04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetClientTeamByClientID(int aclientid)

{
  char cVar1;
  int iVar2;
  int in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_006848d2;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005bab04(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),aclientid);
    if (iVar2 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = (int)*(char *)(iVar2 + 0x14);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// ====================================================================== //
// addr:      006847d8
// name:      LanPublicServerGetClientTeamByIndex
// signature: DWS-native: function LanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer
// body_size: 141
// callers (0): (none)
// callees (4): FUN_005b35f4, FUN_005b72c0, FUN_005bab04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer */

int __stdcall LanPublicServerGetClientTeamByIndex(int aclientindex)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_0068485a;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),
                         aclientindex);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar3 = GetDMScriptRoot();
      iVar2 = FUN_005bab04(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),
                           *(undefined4 *)(iVar2 + 0x10));
    }
    if (iVar2 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = (int)*(char *)(iVar2 + 0x14);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// ====================================================================== //
// addr:      00685240
// name:      LanPublicServerGetClientsCount
// signature: DWS-native: function LanPublicServerGetClientsCount: Integer
// body_size: 43
// callers (0): (none)
// callees (3): FUN_005b362c, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetClientsCount: Integer */

int __stdcall LanPublicServerGetClientsCount(void)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 != '\0') {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b362c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c));
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      00684790
// name:      LanPublicServerGetRegIDFrom
// signature: DWS-native: function LanPublicServerGetRegIDFrom: Integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetRegIDFrom: Integer */

int __stdcall LanPublicServerGetRegIDFrom(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x98);
}


// ====================================================================== //
// addr:      006847a4
// name:      LanPublicServerGetRegIDTo
// signature: DWS-native: function LanPublicServerGetRegIDTo: Integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetRegIDTo: Integer */

int __stdcall LanPublicServerGetRegIDTo(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x9c);
}


// ====================================================================== //
// addr:      006847b8
// name:      LanPublicServerGetRegMessage
// signature: DWS-native: function LanPublicServerGetRegMessage: String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetRegMessage: String */

char * __stdcall LanPublicServerGetRegMessage(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xa0));
  return pcVar2;
}


// ====================================================================== //
// addr:      00685308
// name:      LanPublicServerGetSessionIndexByClientID
// signature: DWS-native: function LanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer
// body_size: 54
// callers (1): LanPublicServerGetSessionInfoToParserByClientID
// callees (3): FUN_005b35b8, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetSessionIndexByClientID(int aclientid)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 == '\0') {
    iVar2 = -1;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b35b8(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c),aclientid);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00685180
// name:      LanPublicServerGetSessionInfoToParserByClientID
// signature: DWS-native: function LanPublicServerGetSessionInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean
// body_size: 26
// callers (0): (none)
// callees (2): LanPublicServerGetSessionIndexByClientID, LanPublicServerGetSessionInfoToParserByIndex
// ====================================================================== //


/* DWS-native: function LanPublicServerGetSessionInfoToParserByClientID(aclientid: Integer;
   aphandle: Integer): Boolean */

bool __stdcall LanPublicServerGetSessionInfoToParserByClientID(int aclientid,int aphandle)

{
  bool bVar1;
  int asessionindex;
  
  asessionindex = LanPublicServerGetSessionIndexByClientID(aclientid);
  bVar1 = LanPublicServerGetSessionInfoToParserByIndex(asessionindex,aphandle);
  return bVar1;
}


// ====================================================================== //
// addr:      006850dc
// name:      LanPublicServerGetSessionInfoToParserByIndex
// signature: DWS-native: function LanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer; aphandle: Integer): Boolean
// body_size: 153
// callers (1): LanPublicServerGetSessionInfoToParserByClientID
// callees (6): FUN_005b3634, FUN_005b39c4, FUN_005b72c0, FUN_0070643c, FUN_00895878, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer;
   aphandle: Integer): Boolean */

bool __stdcall LanPublicServerGetSessionInfoToParserByIndex(int asessionindex,int aphandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  bool local_5;
  
  local_5 = false;
  puStack_18 = (undefined1 *)0x6850ec;
  uVar2 = GetDMScriptRoot();
  puStack_18 = (undefined1 *)0x6850f4;
  iVar3 = FUN_0070643c(uVar2,aphandle);
  puStack_1c = &LAB_0068516a;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if (iVar3 == 0) {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    puStack_18 = &stack0xfffffffc;
    iVar4 = GetDMScriptRoot();
    cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x6c));
    if (cVar1 == '\0') {
      *in_FS_OFFSET = uStack_20;
    }
    else {
      iVar4 = GetDMScriptRoot();
      iVar4 = FUN_005b3634(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x6c) + 0x7c),
                           asessionindex);
      local_5 = iVar4 != 0;
      if (local_5) {
        FUN_00895878(iVar3);
        FUN_005b39c4(iVar4,iVar3);
      }
      *in_FS_OFFSET = uStack_20;
    }
  }
  return local_5;
}


// ====================================================================== //
// addr:      00686b28
// name:      LanPublicServerGetSessions
// signature: DWS-native: procedure LanPublicServerGetSessions()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b7134, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerGetSessions() */

void __stdcall LanPublicServerGetSessions(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b7134(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      0068526c
// name:      LanPublicServerGetSessionsCount
// signature: DWS-native: function LanPublicServerGetSessionsCount: Integer
// body_size: 43
// callers (0): (none)
// callees (3): FUN_005b36b4, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerGetSessionsCount: Integer */

int __stdcall LanPublicServerGetSessionsCount(void)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
  if (cVar1 != '\0') {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005b36b4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x7c));
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      00686828
// name:      LanPublicServerInsertChats
// signature: DWS-native: procedure LanPublicServerInsertChats(recid, stat: integer; mess: string)
// body_size: 73
// callers (0): (none)
// callees (4): FUN_00405400, FUN_004058b0, FUN_005b67cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerInsertChats(recid, stat: integer; mess: string) */

void __stdcall LanPublicServerInsertChats(int recid,int stat,char *mess)

{
  char *pcVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x686833;
  FUN_004058b0(mess);
  pcVar1 = mess;
  puStack_c = &LAB_00686871;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  iVar3 = GetDMScriptRoot();
  FUN_005b67cc(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),recid,stat);
  puVar2 = puStack_c;
  *in_FS_OFFSET = pcVar1;
  puStack_c = &LAB_00686878;
  uStack_10 = 0x686870;
  FUN_00405400(&mess,pcVar1,puVar2);
  return;
}


// ====================================================================== //
// addr:      006868e0
// name:      LanPublicServerInsertClans
// signature: DWS-native: procedure LanPublicServerInsertClans(clname: string; status: integer)
// body_size: 69
// callers (0): (none)
// callees (4): FUN_00405400, FUN_004058b0, FUN_005b6a34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerInsertClans(clname: string; status: integer) */

void __stdcall LanPublicServerInsertClans(char *clname,int status)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6868eb;
  FUN_004058b0(clname);
  puStack_c = &LAB_00686925;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  FUN_005b6a34(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),clname,status);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0068692c;
  puStack_c = (undefined1 *)0x686924;
  FUN_00405400(&clname,uStack_10,puVar1);
  return;
}


// ====================================================================== //
// addr:      006869c8
// name:      LanPublicServerInsertMembers
// signature: DWS-native: procedure LanPublicServerInsertMembers(clanid, userid: integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_005b6cd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerInsertMembers(clanid, userid: integer) */

void __stdcall LanPublicServerInsertMembers(int clanid,int userid)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6cd0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),clanid,userid);
  return;
}


// ====================================================================== //
// addr:      00686b74
// name:      LanPublicServerIsReconnection
// signature: DWS-native: function LanPublicServerIsReconnection(): boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerIsReconnection(): boolean */

bool __stdcall LanPublicServerIsReconnection(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xd4);
}


// ====================================================================== //
// addr:      00684464
// name:      LanPublicServerLeave
// signature: DWS-native: procedure LanPublicServerLeave
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b5e20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerLeave */

void __stdcall LanPublicServerLeave(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5e20(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      006844ec
// name:      LanPublicServerLogin
// signature: DWS-native: procedure LanPublicServerLogin
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005baf0c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerLogin */

void __stdcall LanPublicServerLogin(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005baf0c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00686b88
// name:      LanPublicServerPingLock
// signature: DWS-native: procedure LanPublicServerPingLock()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b71a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerPingLock() */

void __stdcall LanPublicServerPingLock(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b71a0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00686b9c
// name:      LanPublicServerPingUnlock
// signature: DWS-native: procedure LanPublicServerPingUnlock()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b720c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerPingUnlock() */

void __stdcall LanPublicServerPingUnlock(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b720c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      006851b0
// name:      LanPublicServerProfCountry
// signature: DWS-native: function LanPublicServerProfCountry: String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerProfCountry: String */

char * __stdcall LanPublicServerProfCountry(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x90));
  return pcVar2;
}


// ====================================================================== //
// addr:      006851d0
// name:      LanPublicServerProfGamesPlayed
// signature: DWS-native: function LanPublicServerProfGamesPlayed: Integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerProfGamesPlayed: Integer */

int __stdcall LanPublicServerProfGamesPlayed(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xac);
}


// ====================================================================== //
// addr:      006851e4
// name:      LanPublicServerProfGamesWin
// signature: DWS-native: function LanPublicServerProfGamesWin: Integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerProfGamesWin: Integer */

int __stdcall LanPublicServerProfGamesWin(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xb0);
}


// ====================================================================== //
// addr:      00685220
// name:      LanPublicServerProfInfo
// signature: DWS-native: function LanPublicServerProfInfo: String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerProfInfo: String */

char * __stdcall LanPublicServerProfInfo(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc0));
  return pcVar2;
}


// ====================================================================== //
// addr:      006851f8
// name:      LanPublicServerProfLastGameTime
// signature: DWS-native: function LanPublicServerProfLastGameTime: String
// body_size: 38
// callers (0): (none)
// callees (2): FUN_0040fc6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerProfLastGameTime: String */

char * __stdcall LanPublicServerProfLastGameTime(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x6c);
  pcVar2 = (char *)FUN_0040fc6c(in_stack_00000004,extraout_EDX,extraout_ECX,
                                *(undefined4 *)(iVar1 + 0xb8),*(undefined4 *)(iVar1 + 0xbc));
  return pcVar2;
}


// ====================================================================== //
// addr:      0068519c
// name:      LanPublicServerProfScore
// signature: DWS-native: function LanPublicServerProfScore: Integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanPublicServerProfScore: Integer */

int __stdcall LanPublicServerProfScore(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xa8);
}


// ====================================================================== //
// addr:      00686b3c
// name:      LanPublicServerReconnection
// signature: DWS-native: procedure LanPublicServerReconnection(masterid: integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b5ce0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerReconnection(masterid: integer) */

void __stdcall LanPublicServerReconnection(int masterid)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5ce0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),masterid);
  return;
}


// ====================================================================== //
// addr:      00686b58
// name:      LanPublicServerReconnectionBySID
// signature: DWS-native: procedure LanPublicServerReconnectionBySID(sid: integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b5d4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerReconnectionBySID(sid: integer) */

void __stdcall LanPublicServerReconnectionBySID(int sid)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5d4c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),sid);
  return;
}


// ====================================================================== //
// addr:      00684500
// name:      LanPublicServerRegister
// signature: DWS-native: procedure LanPublicServerRegister
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005bafc8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerRegister */

void __stdcall LanPublicServerRegister(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005bafc8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00686a08
// name:      LanPublicServerSelectAdmins
// signature: DWS-native: procedure LanPublicServerSelectAdmins()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b6de0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSelectAdmins() */

void __stdcall LanPublicServerSelectAdmins(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6de0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00686800
// name:      LanPublicServerSelectChats
// signature: DWS-native: procedure LanPublicServerSelectChats(friend, limit, offset, stat: integer)
// body_size: 37
// callers (0): (none)
// callees (2): FUN_005b672c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSelectChats(friend, limit, offset, stat: integer) */

void __stdcall LanPublicServerSelectChats(int friend,int limit,int offset,int stat)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b672c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),friend,limit,stat,offset);
  return;
}


// ====================================================================== //
// addr:      006868b8
// name:      LanPublicServerSelectClans
// signature: DWS-native: procedure LanPublicServerSelectClans(id, limit, offset, order: integer)
// body_size: 37
// callers (0): (none)
// callees (2): FUN_005b6994, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSelectClans(id, limit, offset, order: integer) */

void __stdcall LanPublicServerSelectClans(int id,int limit,int offset,int order)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6994(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),id,limit,order,offset);
  return;
}


// ====================================================================== //
// addr:      006867a4
// name:      LanPublicServerSelectFriends
// signature: DWS-native: procedure LanPublicServerSelectFriends(limit, offset: integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_005b65a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSelectFriends(limit, offset: integer) */

void __stdcall LanPublicServerSelectFriends(int limit,int offset)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b65a4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),limit,offset);
  return;
}


// ====================================================================== //
// addr:      006869a0
// name:      LanPublicServerSelectMembers
// signature: DWS-native: procedure LanPublicServerSelectMembers(userid, clanid, limit, offset: integer)
// body_size: 37
// callers (0): (none)
// callees (2): FUN_005b6c30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSelectMembers(userid, clanid, limit, offset: integer) */

void __stdcall LanPublicServerSelectMembers(int userid,int clanid,int limit,int offset)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6c30(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),userid,clanid,offset,limit);
  return;
}


// ====================================================================== //
// addr:      00686a78
// name:      LanPublicServerSelectStats
// signature: DWS-native: procedure LanPublicServerSelectStats()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b6fd4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSelectStats() */

void __stdcall LanPublicServerSelectStats(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6fd4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      006846bc
// name:      LanPublicServerSendMessage
// signature: DWS-native: procedure LanPublicServerSendMessage(idprivate: Integer; const smsg: String)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_005b6070, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSendMessage(idprivate: Integer; const smsg: String) */

void __stdcall LanPublicServerSendMessage(int idprivate,char *smsg)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),idprivate,smsg);
  return;
}


// ====================================================================== //
// addr:      006846dc
// name:      LanPublicServerSendSessionMessage
// signature: DWS-native: procedure LanPublicServerSendSessionMessage(idprivate: Integer; const smsg: String)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_005b6114, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSendSessionMessage(idprivate: Integer; const smsg: String)
    */

void __stdcall LanPublicServerSendSessionMessage(int idprivate,char *smsg)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6114(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),idprivate,smsg);
  return;
}


// ====================================================================== //
// addr:      006846fc
// name:      LanPublicServerSendSessionParser
// signature: DWS-native: procedure LanPublicServerSendSessionParser(idprivate, idparser, parserhandle: Integer)
// body_size: 51
// callers (0): (none)
// callees (3): FUN_005b61b8, FUN_0070643c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSendSessionParser(idprivate, idparser, parserhandle:
   Integer) */

void __stdcall LanPublicServerSendSessionParser(int idprivate,int idparser,int parserhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,parserhandle);
  if (iVar2 != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_005b61b8(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),idprivate,idparser,parserhandle);
  }
  return;
}


// ====================================================================== //
// addr:      006845e8
// name:      LanPublicServerSessionsToParser
// signature: DWS-native: procedure LanPublicServerSessionsToParser(iparser: Integer)
// body_size: 190
// callers (0): (none)
// callees (8): FUN_005b3634, FUN_005b36b4, FUN_005b39c4, FUN_005b72c0, FUN_0070643c, FUN_00895430, FUN_00895878, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSessionsToParser(iparser: Integer) */

void __stdcall LanPublicServerSessionsToParser(int iparser)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  puStack_18 = (undefined1 *)0x6845f4;
  uVar2 = GetDMScriptRoot();
  puStack_18 = (undefined1 *)0x6845fc;
  iVar3 = FUN_0070643c(uVar2,iparser);
  puStack_1c = &LAB_0068469e;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if (iVar3 == 0) {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    puStack_18 = &stack0xfffffffc;
    iVar4 = GetDMScriptRoot();
    cVar1 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x6c));
    if (cVar1 == '\0') {
      *in_FS_OFFSET = uStack_20;
    }
    else {
      FUN_00895878(iVar3);
      iVar4 = GetDMScriptRoot();
      iVar4 = FUN_005b36b4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x6c) + 0x7c));
      if (-1 < iVar4 + -1) {
        iVar7 = 0;
        do {
          iVar5 = GetDMScriptRoot();
          uVar2 = FUN_005b3634(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x6c) + 0x7c),iVar7
                              );
          uVar6 = FUN_00895430(iVar3,&DAT_006846b8);
          FUN_005b39c4(uVar2,uVar6);
          iVar7 = iVar7 + 1;
          iVar4 = iVar4 + -1;
        } while (iVar4 != 0);
      }
      *in_FS_OFFSET = uStack_20;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00686bcc
// name:      LanPublicServerSetClientSocketHost
// signature: DWS-native: procedure LanPublicServerSetClientSocketHost(const val: string)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005bb144, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSetClientSocketHost(const val: string) */

void __stdcall LanPublicServerSetClientSocketHost(char *val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005bb144(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),val);
  return;
}


// ====================================================================== //
// addr:      00686bfc
// name:      LanPublicServerSetClientSocketPort
// signature: DWS-native: procedure LanPublicServerSetClientSocketPort(val: integer)
// body_size: 27
// callers (0): (none)
// callees (2): FUN_005bb164, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerSetClientSocketPort(val: integer) */

void __stdcall LanPublicServerSetClientSocketPort(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005bb164(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),(undefined2)val);
  return;
}


// ====================================================================== //
// addr:      00686a1c
// name:      LanPublicServerUpdateAdmins
// signature: DWS-native: procedure LanPublicServerUpdateAdmins(userid, status: integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_005b6e4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerUpdateAdmins(userid, status: integer) */

void __stdcall LanPublicServerUpdateAdmins(int userid,int status)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6e4c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),userid,status);
  return;
}


// ====================================================================== //
// addr:      0068687c
// name:      LanPublicServerUpdateChats
// signature: DWS-native: procedure LanPublicServerUpdateChats(id, stat: integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_005b6894, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerUpdateChats(id, stat: integer) */

void __stdcall LanPublicServerUpdateChats(int id,int stat)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6894(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),id,stat);
  return;
}


// ====================================================================== //
// addr:      00686930
// name:      LanPublicServerUpdateClans
// signature: DWS-native: procedure LanPublicServerUpdateClans(id, status: integer; clname: string)
// body_size: 73
// callers (0): (none)
// callees (4): FUN_00405400, FUN_004058b0, FUN_005b6af0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerUpdateClans(id, status: integer; clname: string) */

void __stdcall LanPublicServerUpdateClans(int id,int status,char *clname)

{
  char *pcVar1;
  undefined1 *puVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x68693b;
  FUN_004058b0(clname);
  pcVar1 = clname;
  puStack_c = &LAB_00686979;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  iVar3 = GetDMScriptRoot();
  FUN_005b6af0(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),id,status);
  puVar2 = puStack_c;
  *in_FS_OFFSET = pcVar1;
  puStack_c = &LAB_00686980;
  uStack_10 = 0x686978;
  FUN_00405400(&clname,pcVar1,puVar2);
  return;
}


// ====================================================================== //
// addr:      00684730
// name:      LanPublicServerUpdateClientInfo
// signature: DWS-native: procedure LanPublicServerUpdateClientInfo(idclient: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b6448, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerUpdateClientInfo(idclient: Integer) */

void __stdcall LanPublicServerUpdateClientInfo(int idclient)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b6448(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),idclient);
  return;
}


// ====================================================================== //
// addr:      006867c4
// name:      LanPublicServerUpdateFriends
// signature: DWS-native: procedure LanPublicServerUpdateFriends(friend, status: integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_005b662c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerUpdateFriends(friend, status: integer) */

void __stdcall LanPublicServerUpdateFriends(int friend,int status)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b662c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),friend,status);
  return;
}


// ====================================================================== //
// addr:      0068477c
// name:      LanPublicServerUpdateInfo
// signature: DWS-native: procedure LanPublicServerUpdateInfo
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b63d4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerUpdateInfo */

void __stdcall LanPublicServerUpdateInfo(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b63d4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      0068474c
// name:      LanPublicServerUpdateMySessionInfo
// signature: DWS-native: procedure LanPublicServerUpdateMySessionInfo
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b64c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerUpdateMySessionInfo */

void __stdcall LanPublicServerUpdateMySessionInfo(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b64c0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00686a8c
// name:      LanPublicServerUpdateStats
// signature: DWS-native: procedure LanPublicServerUpdateStats()
// body_size: 120
// callers (0): (none)
// callees (6): FUN_005b7040, FUN_00895594, FUN_008959b0, FUN_008959f8, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerUpdateStats() */

void __stdcall LanPublicServerUpdateStats(void)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 *puVar4;
  int iVar5;
  undefined4 local_218 [130];
  
  puVar4 = local_218;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_008959f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x74),"stats");
  iVar1 = FUN_008959b0(uVar2);
  if (-1 < iVar1 + -1) {
    iVar5 = 0;
    do {
      if (iVar5 < 0x82) {
        FUN_00895d5c(uVar2,iVar5);
        uVar3 = FUN_00895594();
        *puVar4 = uVar3;
      }
      iVar5 = iVar5 + 1;
      puVar4 = puVar4 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  iVar1 = GetDMScriptRoot();
  FUN_005b7040(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),local_218,0x81);
  return;
}


// ====================================================================== //
// addr:      00684760
// name:      LanPublicServerUpdateTopUsers
// signature: DWS-native: procedure LanPublicServerUpdateTopUsers(acount: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b652c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerUpdateTopUsers(acount: Integer) */

void __stdcall LanPublicServerUpdateTopUsers(int acount)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b652c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),acount);
  return;
}


// ====================================================================== //
// addr:      006844a0
// name:      LanPublicServerUserExist
// signature: DWS-native: procedure LanPublicServerUserExist(const semail: String)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b5f80, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerUserExist(const semail: String) */

void __stdcall LanPublicServerUserExist(char *semail)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5f80(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),semail);
  return;
}


// ====================================================================== //
// addr:      0068448c
// name:      LanPublicServerWrongCloseSession
// signature: DWS-native: procedure LanPublicServerWrongCloseSession
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b5f08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanPublicServerWrongCloseSession */

void __stdcall LanPublicServerWrongCloseSession(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5f08(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}



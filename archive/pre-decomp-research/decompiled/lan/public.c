// =============================================================== //
// Bucket: lan/public
// Functions: 90
// =============================================================== //
//
// Table of contents:
//   IsLanPublicServerMode                                        @ 006844d8  body=17, c=0/2
//   LanPublicServerBanningAdmins                                 @ 00686a58  body=29, c=0/2
//   LanPublicServerClientsToParser                               @ 00684514  body=190, c=0/8
//   LanPublicServerCloseSession                                  @ 00684478  body=17, c=0/2
//   LanPublicServerDeleteAdmins                                  @ 00686a3c  body=26, c=0/2
//   LanPublicServerDeleteChats                                   @ 0068689c  body=26, c=0/2
//   LanPublicServerDeleteClans                                   @ 00686984  body=26, c=0/2
//   LanPublicServerDeleteFriends                                 @ 006867e4  body=26, c=0/2
//   LanPublicServerDeleteMembers                                 @ 006869e8  body=29, c=0/2
//   LanPublicServerDeleteStats                                   @ 00686b14  body=17, c=0/2
//   LanPublicServerEnter                                         @ 00684434  body=45, c=0/3
//   LanPublicServerForgotPassword                                @ 006844bc  body=26, c=0/2
//   LanPublicServerGetClientCountryByClientID                    @ 00684bd4  body=26, c=0/2
//   LanPublicServerGetClientCountryByIndex                       @ 00684b54  body=117, c=1/5
//   LanPublicServerGetClientGamesPlayedByClientID                @ 00684e4c  body=22, c=0/2
//   LanPublicServerGetClientGamesPlayedByIndex                   @ 00684dd0  body=111, c=1/3
//   LanPublicServerGetClientGamesWinByClientID                   @ 00684ee0  body=22, c=0/2
//   LanPublicServerGetClientGamesWinByIndex                      @ 00684e64  body=111, c=1/3
//   LanPublicServerGetClientIDByIndex                            @ 00684bf0  body=111, c=0/3
//   LanPublicServerGetClientIndexByClientID                      @ 00685298  body=54, c=10/3
//   LanPublicServerGetClientIndexByClientNick                    @ 006852d0  body=54, c=0/3
//   LanPublicServerGetClientInfoByClientID                       @ 00685018  body=26, c=0/2
//   LanPublicServerGetClientInfoByIndex                          @ 00684f98  body=117, c=1/5
//   LanPublicServerGetClientInfoToParserByClientID               @ 00684a9c  body=26, c=0/2
//   LanPublicServerGetClientInfoToParserByIndex                  @ 006849f8  body=153, c=1/6
//   LanPublicServerGetClientLastGamePlayedByClientID             @ 00684f7c  body=26, c=0/2
//   LanPublicServerGetClientLastGamePlayedByIndex                @ 00684ef8  body=120, c=1/5
//   LanPublicServerGetClientNickByClientID                       @ 00684b38  body=26, c=0/2
//   LanPublicServerGetClientNickByIndex                          @ 00684ab8  body=117, c=1/5
//   LanPublicServerGetClientPingtimeByClientID                   @ 006850c4  body=22, c=0/2
//   LanPublicServerGetClientPingtimeByIndex                      @ 00685034  body=129, c=1/4
//   LanPublicServerGetClientScoreByClientID                      @ 00684ce8  body=22, c=0/2
//   LanPublicServerGetClientScoreByIndex                         @ 00684c6c  body=111, c=1/3
//   LanPublicServerGetClientSocketHost                           @ 00686bb0  body=26, c=0/2
//   LanPublicServerGetClientSocketPort                           @ 00686be8  body=20, c=0/2
//   LanPublicServerGetClientSpecByClientID                       @ 00684980  body=107, c=0/3
//   LanPublicServerGetClientSpecByIndex                          @ 006848e8  body=139, c=0/4
//   LanPublicServerGetClientStatesByClientID                     @ 00684da8  body=38, c=0/2
//   LanPublicServerGetClientStatesByIndex                        @ 00684d00  body=158, c=1/3
//   LanPublicServerGetClientTeamByClientID                       @ 00684870  body=109, c=0/3
//   LanPublicServerGetClientTeamByIndex                          @ 006847d8  body=141, c=0/4
//   LanPublicServerGetClientsCount                               @ 00685240  body=43, c=0/3
//   LanPublicServerGetRegIDFrom                                  @ 00684790  body=18, c=0/1
//   LanPublicServerGetRegIDTo                                    @ 006847a4  body=18, c=0/1
//   LanPublicServerGetRegMessage                                 @ 006847b8  body=32, c=0/2
//   LanPublicServerGetSessionIndexByClientID                     @ 00685308  body=54, c=1/3
//   LanPublicServerGetSessionInfoToParserByClientID              @ 00685180  body=26, c=0/2
//   LanPublicServerGetSessionInfoToParserByIndex                 @ 006850dc  body=153, c=1/6
//   LanPublicServerGetSessions                                   @ 00686b28  body=17, c=0/2
//   LanPublicServerGetSessionsCount                              @ 0068526c  body=43, c=0/3
//   LanPublicServerInsertChats                                   @ 00686828  body=73, c=0/4
//   LanPublicServerInsertClans                                   @ 006868e0  body=69, c=0/4
//   LanPublicServerInsertMembers                                 @ 006869c8  body=29, c=0/2
//   LanPublicServerIsReconnection                                @ 00686b74  body=18, c=0/1
//   LanPublicServerLeave                                         @ 00684464  body=17, c=0/2
//   LanPublicServerLogin                                         @ 006844ec  body=17, c=0/2
//   LanPublicServerPingLock                                      @ 00686b88  body=17, c=0/2
//   LanPublicServerPingUnlock                                    @ 00686b9c  body=17, c=0/2
//   LanPublicServerProfCountry                                   @ 006851b0  body=32, c=0/2
//   LanPublicServerProfGamesPlayed                               @ 006851d0  body=18, c=0/1
//   LanPublicServerProfGamesWin                                  @ 006851e4  body=18, c=0/1
//   LanPublicServerProfInfo                                      @ 00685220  body=32, c=0/2
//   LanPublicServerProfLastGameTime                              @ 006851f8  body=38, c=0/2
//   LanPublicServerProfScore                                     @ 0068519c  body=18, c=0/1
//   LanPublicServerReconnection                                  @ 00686b3c  body=26, c=0/2
//   LanPublicServerReconnectionBySID                             @ 00686b58  body=26, c=0/2
//   LanPublicServerRegister                                      @ 00684500  body=17, c=0/2
//   LanPublicServerSelectAdmins                                  @ 00686a08  body=17, c=0/2
//   LanPublicServerSelectChats                                   @ 00686800  body=37, c=0/2
//   LanPublicServerSelectClans                                   @ 006868b8  body=37, c=0/2
//   LanPublicServerSelectFriends                                 @ 006867a4  body=29, c=0/2
//   LanPublicServerSelectMembers                                 @ 006869a0  body=37, c=0/2
//   LanPublicServerSelectStats                                   @ 00686a78  body=17, c=0/2
//   LanPublicServerSendMessage                                   @ 006846bc  body=29, c=0/2
//   LanPublicServerSendSessionMessage                            @ 006846dc  body=29, c=0/2
//   LanPublicServerSendSessionParser                             @ 006846fc  body=51, c=0/3
//   LanPublicServerSessionsToParser                              @ 006845e8  body=190, c=0/8
//   LanPublicServerSetClientSocketHost                           @ 00686bcc  body=26, c=0/2
//   LanPublicServerSetClientSocketPort                           @ 00686bfc  body=27, c=0/2
//   LanPublicServerUpdateAdmins                                  @ 00686a1c  body=29, c=0/2
//   LanPublicServerUpdateChats                                   @ 0068687c  body=29, c=0/2
//   LanPublicServerUpdateClans                                   @ 00686930  body=73, c=0/4
//   LanPublicServerUpdateClientInfo                              @ 00684730  body=26, c=0/2
//   LanPublicServerUpdateFriends                                 @ 006867c4  body=29, c=0/2
//   LanPublicServerUpdateInfo                                    @ 0068477c  body=17, c=0/2
//   LanPublicServerUpdateMySessionInfo                           @ 0068474c  body=17, c=0/2
//   LanPublicServerUpdateStats                                   @ 00686a8c  body=120, c=0/6
//   LanPublicServerUpdateTopUsers                                @ 00684760  body=26, c=0/2
//   LanPublicServerUserExist                                     @ 006844a0  body=26, c=0/2
//   LanPublicServerWrongCloseSession                             @ 0068448c  body=17, c=0/2
//
// =============================================================== //

// --- IsLanPublicServerMode  @006844d8  body=17  c=0/2 ---
//   callees: FUN_005b72c0, GetDMScriptRoot


/* DWS-native: function IsLanPublicServerMode: Boolean */

bool __stdcall IsLanPublicServerMode(void)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  return (bool)uVar1;
}


// --- LanPublicServerBanningAdmins  @00686a58  body=29  c=0/2 ---
//   callees: FUN_005b6f4c, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerBanningAdmins(userid, ban: integer) */

void __stdcall LanPublicServerBanningAdmins(int userid,int ban)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6f4c(pDVar1->submanager->record_manager,userid,ban);
  return;
}


// --- LanPublicServerClientsToParser  @00684514  body=190  c=0/8 ---
//   callees: FUN_005b35f4, FUN_005b362c, FUN_005b3704, FUN_005b72c0, FUN_0070643c, FUN_00895430, FUN_00895878, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerClientsToParser(iparser: Integer) */

void __stdcall LanPublicServerClientsToParser(int iparser)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  puStack_18 = (undefined1 *)0x684520;
  pDVar2 = GetDMScriptRoot();
  puStack_18 = (undefined1 *)0x684528;
  iVar3 = FUN_0070643c(pDVar2,iparser);
  puStack_1c = &LAB_006845ca;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if (iVar3 == 0) {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    puStack_18 = &stack0xfffffffc;
    pDVar2 = GetDMScriptRoot();
    cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
    if (cVar1 == '\0') {
      *in_FS_OFFSET = uStack_20;
    }
    else {
      FUN_00895878(iVar3);
      pDVar2 = GetDMScriptRoot();
      iVar4 = FUN_005b362c(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c);
      if (-1 < iVar4 + -1) {
        iVar7 = 0;
        do {
          pDVar2 = GetDMScriptRoot();
          uVar5 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,iVar7)
          ;
          uVar6 = FUN_00895430(iVar3,&DAT_006845e4);
          FUN_005b3704(uVar5,uVar6);
          iVar7 = iVar7 + 1;
          iVar4 = iVar4 + -1;
        } while (iVar4 != 0);
      }
      *in_FS_OFFSET = uStack_20;
    }
  }
  return;
}


// --- LanPublicServerCloseSession  @00684478  body=17  c=0/2 ---
//   callees: FUN_005b5e88, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerCloseSession */

void __stdcall LanPublicServerCloseSession(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5e88(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerDeleteAdmins  @00686a3c  body=26  c=0/2 ---
//   callees: FUN_005b6ed4, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerDeleteAdmins(userid: integer) */

void __stdcall LanPublicServerDeleteAdmins(int userid)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6ed4(pDVar1->submanager->record_manager,userid);
  return;
}


// --- LanPublicServerDeleteChats  @0068689c  body=26  c=0/2 ---
//   callees: FUN_005b691c, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerDeleteChats(id: integer) */

void __stdcall LanPublicServerDeleteChats(int id)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b691c(pDVar1->submanager->record_manager,id);
  return;
}


// --- LanPublicServerDeleteClans  @00686984  body=26  c=0/2 ---
//   callees: FUN_005b6bb8, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerDeleteClans(id: integer) */

void __stdcall LanPublicServerDeleteClans(int id)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6bb8(pDVar1->submanager->record_manager,id);
  return;
}


// --- LanPublicServerDeleteFriends  @006867e4  body=26  c=0/2 ---
//   callees: FUN_005b66b4, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerDeleteFriends(friend: integer) */

void __stdcall LanPublicServerDeleteFriends(int friend)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b66b4(pDVar1->submanager->record_manager,friend);
  return;
}


// --- LanPublicServerDeleteMembers  @006869e8  body=29  c=0/2 ---
//   callees: FUN_005b6d58, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerDeleteMembers(clanid, userid: integer) */

void __stdcall LanPublicServerDeleteMembers(int clanid,int userid)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6d58(pDVar1->submanager->record_manager,clanid,userid);
  return;
}


// --- LanPublicServerDeleteStats  @00686b14  body=17  c=0/2 ---
//   callees: FUN_005b70c8, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerDeleteStats() */

void __stdcall LanPublicServerDeleteStats(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b70c8(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerEnter  @00684434  body=45  c=0/3 ---
//   callees: FUN_005b5cc8, FUN_005b5db8, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerEnter(const ahost: String; aport: Integer) */

void __stdcall LanPublicServerEnter(char *ahost,int aport)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5cc8(pDVar1->submanager->record_manager);
  pDVar1 = GetDMScriptRoot();
  FUN_005b5db8(pDVar1->submanager->record_manager,ahost,aport);
  return;
}


// --- LanPublicServerForgotPassword  @006844bc  body=26  c=0/2 ---
//   callees: FUN_005b5ff8, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerForgotPassword(const semail: String) */

void __stdcall LanPublicServerForgotPassword(char *semail)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5ff8(pDVar1->submanager->record_manager,semail);
  return;
}


// --- LanPublicServerGetClientCountryByClientID  @00684bd4  body=26  c=0/2 ---
//   callees: LanPublicServerGetClientCountryByIndex, LanPublicServerGetClientIndexByClientID


/* DWS-native: function LanPublicServerGetClientCountryByClientID(aclientid: Integer): String */

char * __stdcall LanPublicServerGetClientCountryByClientID(int aclientid)

{
  char *pcVar1;
  int in_stack_00000008;
  
  LanPublicServerGetClientIndexByClientID(in_stack_00000008);
  pcVar1 = LanPublicServerGetClientCountryByIndex(aclientid);
  return pcVar1;
}


// --- LanPublicServerGetClientCountryByIndex  @00684b54  body=117  c=1/5 ---
//   callees: FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr
//   callers: LanPublicServerGetClientCountryByClientID


/* DWS-native: function LanPublicServerGetClientCountryByIndex(aclientindex: Integer): String */

char * __stdcall LanPublicServerGetClientCountryByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00684bc2;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_1c;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,
                         in_stack_00000008);
    if (iVar3 == 0) {
      _System_LStrClr((char **)aclientindex);
    }
    else {
      _System_LStrAsg((char **)aclientindex,*(char **)(iVar3 + 0xc));
    }
    *in_FS_OFFSET = uStack_1c;
  }
  return (char *)0x0;
}


// --- LanPublicServerGetClientGamesPlayedByClientID  @00684e4c  body=22  c=0/2 ---
//   callees: LanPublicServerGetClientGamesPlayedByIndex, LanPublicServerGetClientIndexByClientID


/* DWS-native: function LanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer
    */

int __stdcall LanPublicServerGetClientGamesPlayedByClientID(int aclientid)

{
  int iVar1;
  
  iVar1 = LanPublicServerGetClientIndexByClientID(aclientid);
  iVar1 = LanPublicServerGetClientGamesPlayedByIndex(iVar1);
  return iVar1;
}


// --- LanPublicServerGetClientGamesPlayedByIndex  @00684dd0  body=111  c=1/3 ---
//   callees: FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
//   callers: LanPublicServerGetClientGamesPlayedByClientID


/* DWS-native: function LanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer
    */

int __stdcall LanPublicServerGetClientGamesPlayedByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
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
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,aclientindex
                        );
    if (iVar3 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = *(int *)(iVar3 + 0x1c);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// --- LanPublicServerGetClientGamesWinByClientID  @00684ee0  body=22  c=0/2 ---
//   callees: LanPublicServerGetClientGamesWinByIndex, LanPublicServerGetClientIndexByClientID


/* DWS-native: function LanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetClientGamesWinByClientID(int aclientid)

{
  int iVar1;
  
  iVar1 = LanPublicServerGetClientIndexByClientID(aclientid);
  iVar1 = LanPublicServerGetClientGamesWinByIndex(iVar1);
  return iVar1;
}


// --- LanPublicServerGetClientGamesWinByIndex  @00684e64  body=111  c=1/3 ---
//   callees: FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
//   callers: LanPublicServerGetClientGamesWinByClientID


/* DWS-native: function LanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer */

int __stdcall LanPublicServerGetClientGamesWinByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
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
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,aclientindex
                        );
    if (iVar3 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = *(int *)(iVar3 + 0x20);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// --- LanPublicServerGetClientIDByIndex  @00684bf0  body=111  c=0/3 ---
//   callees: FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot


/* DWS-native: function LanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer */

int __stdcall LanPublicServerGetClientIDByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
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
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,aclientindex
                        );
    if (iVar3 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = *(int *)(iVar3 + 0x10);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// --- LanPublicServerGetClientIndexByClientID  @00685298  body=54  c=10/3 ---
//   callees: FUN_005b354c, FUN_005b72c0, GetDMScriptRoot
//   callers: LanPublicServerGetClientCountryByClientID, LanPublicServerGetClientGamesPlayedByClientID, LanPublicServerGetClientGamesWinByClientID, LanPublicServerGetClientInfoByClientID, ... +6 more


/* DWS-native: function LanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetClientIndexByClientID(int aclientid)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    iVar3 = -1;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b354c(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,aclientid);
  }
  return iVar3;
}


// --- LanPublicServerGetClientIndexByClientNick  @006852d0  body=54  c=0/3 ---
//   callees: FUN_005b357c, FUN_005b72c0, GetDMScriptRoot


/* DWS-native: function LanPublicServerGetClientIndexByClientNick(const anick: String): Integer */

int __stdcall LanPublicServerGetClientIndexByClientNick(char *anick)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    iVar3 = -1;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b357c(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,anick);
  }
  return iVar3;
}


// --- LanPublicServerGetClientInfoByClientID  @00685018  body=26  c=0/2 ---
//   callees: LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientInfoByIndex


/* DWS-native: function LanPublicServerGetClientInfoByClientID(aclientid: Integer): String */

char * __stdcall LanPublicServerGetClientInfoByClientID(int aclientid)

{
  char *pcVar1;
  int in_stack_00000008;
  
  LanPublicServerGetClientIndexByClientID(in_stack_00000008);
  pcVar1 = LanPublicServerGetClientInfoByIndex(aclientid);
  return pcVar1;
}


// --- LanPublicServerGetClientInfoByIndex  @00684f98  body=117  c=1/5 ---
//   callees: FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr
//   callers: LanPublicServerGetClientInfoByClientID


/* DWS-native: function LanPublicServerGetClientInfoByIndex(aclientindex: Integer): String */

char * __stdcall LanPublicServerGetClientInfoByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00685006;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_1c;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,
                         in_stack_00000008);
    if (iVar3 == 0) {
      _System_LStrClr((char **)aclientindex);
    }
    else {
      _System_LStrAsg((char **)aclientindex,*(char **)(iVar3 + 0x30));
    }
    *in_FS_OFFSET = uStack_1c;
  }
  return (char *)0x0;
}


// --- LanPublicServerGetClientInfoToParserByClientID  @00684a9c  body=26  c=0/2 ---
//   callees: LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientInfoToParserByIndex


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


// --- LanPublicServerGetClientInfoToParserByIndex  @006849f8  body=153  c=1/6 ---
//   callees: FUN_005b35f4, FUN_005b3704, FUN_005b72c0, FUN_0070643c, FUN_00895878, GetDMScriptRoot
//   callers: LanPublicServerGetClientInfoToParserByClientID


/* DWS-native: function LanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle:
   Integer): Boolean */

bool __stdcall LanPublicServerGetClientInfoToParserByIndex(int aclientindex,int aphandle)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  bool local_5;
  
  local_5 = false;
  puStack_18 = (undefined1 *)0x684a08;
  pDVar2 = GetDMScriptRoot();
  puStack_18 = (undefined1 *)0x684a10;
  iVar3 = FUN_0070643c(pDVar2,aphandle);
  puStack_1c = &LAB_00684a86;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if (iVar3 == 0) {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    puStack_18 = &stack0xfffffffc;
    pDVar2 = GetDMScriptRoot();
    cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
    if (cVar1 == '\0') {
      *in_FS_OFFSET = uStack_20;
    }
    else {
      pDVar2 = GetDMScriptRoot();
      iVar4 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,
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


// --- LanPublicServerGetClientLastGamePlayedByClientID  @00684f7c  body=26  c=0/2 ---
//   callees: LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientLastGamePlayedByIndex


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


// --- LanPublicServerGetClientLastGamePlayedByIndex  @00684ef8  body=120  c=1/5 ---
//   callees: FUN_0040fc6c, FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot, _System_LStrClr
//   callers: LanPublicServerGetClientLastGamePlayedByClientID


/* DWS-native: function LanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): String
    */

char * __stdcall LanPublicServerGetClientLastGamePlayedByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00684f69;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_1c;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,
                         in_stack_00000008);
    if (iVar3 == 0) {
      _System_LStrClr((char **)aclientindex);
    }
    else {
      FUN_0040fc6c(aclientindex);
    }
    *in_FS_OFFSET = uStack_1c;
  }
  return (char *)0x0;
}


// --- LanPublicServerGetClientNickByClientID  @00684b38  body=26  c=0/2 ---
//   callees: LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientNickByIndex


/* DWS-native: function LanPublicServerGetClientNickByClientID(aclientid: Integer): String */

char * __stdcall LanPublicServerGetClientNickByClientID(int aclientid)

{
  char *pcVar1;
  int in_stack_00000008;
  
  LanPublicServerGetClientIndexByClientID(in_stack_00000008);
  pcVar1 = LanPublicServerGetClientNickByIndex(aclientid);
  return pcVar1;
}


// --- LanPublicServerGetClientNickByIndex  @00684ab8  body=117  c=1/5 ---
//   callees: FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr
//   callers: LanPublicServerGetClientNickByClientID


/* DWS-native: function LanPublicServerGetClientNickByIndex(aclientindex: Integer): String */

char * __stdcall LanPublicServerGetClientNickByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000008;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00684b26;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_1c;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,
                         in_stack_00000008);
    if (iVar3 == 0) {
      _System_LStrClr((char **)aclientindex);
    }
    else {
      _System_LStrAsg((char **)aclientindex,*(char **)(iVar3 + 8));
    }
    *in_FS_OFFSET = uStack_1c;
  }
  return (char *)0x0;
}


// --- LanPublicServerGetClientPingtimeByClientID  @006850c4  body=22  c=0/2 ---
//   callees: LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientPingtimeByIndex


/* DWS-native: function LanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetClientPingtimeByClientID(int aclientid)

{
  int iVar1;
  
  iVar1 = LanPublicServerGetClientIndexByClientID(aclientid);
  iVar1 = LanPublicServerGetClientPingtimeByIndex(iVar1);
  return iVar1;
}


// --- LanPublicServerGetClientPingtimeByIndex  @00685034  body=129  c=1/4 ---
//   callees: FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot, _System_RoundFloatToInt
//   callers: LanPublicServerGetClientPingtimeByClientID


/* DWS-native: function LanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer */

int __stdcall LanPublicServerGetClientPingtimeByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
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
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,aclientindex
                        );
    if (iVar3 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = _System_RoundFloatToInt();
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// --- LanPublicServerGetClientScoreByClientID  @00684ce8  body=22  c=0/2 ---
//   callees: LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientScoreByIndex


/* DWS-native: function LanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetClientScoreByClientID(int aclientid)

{
  int iVar1;
  
  iVar1 = LanPublicServerGetClientIndexByClientID(aclientid);
  iVar1 = LanPublicServerGetClientScoreByIndex(iVar1);
  return iVar1;
}


// --- LanPublicServerGetClientScoreByIndex  @00684c6c  body=111  c=1/3 ---
//   callees: FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
//   callers: LanPublicServerGetClientScoreByClientID


/* DWS-native: function LanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer */

int __stdcall LanPublicServerGetClientScoreByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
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
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,aclientindex
                        );
    if (iVar3 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = *(int *)(iVar3 + 0x14);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// --- LanPublicServerGetClientSocketHost  @00686bb0  body=26  c=0/2 ---
//   callees: FUN_005bb11c, GetDMScriptRoot


/* DWS-native: function LanPublicServerGetClientSocketHost: string */

char * __stdcall LanPublicServerGetClientSocketHost(void)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_005bb11c(pDVar1->submanager->record_manager,in_stack_00000004);
  return pcVar2;
}


// --- LanPublicServerGetClientSocketPort  @00686be8  body=20  c=0/2 ---
//   callees: FUN_005bb154, GetDMScriptRoot


/* DWS-native: function LanPublicServerGetClientSocketPort: integer */

int __stdcall LanPublicServerGetClientSocketPort(void)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_005bb154(pDVar1->submanager->record_manager);
  return uVar2 & 0xffff;
}


// --- LanPublicServerGetClientSpecByClientID  @00684980  body=107  c=0/3 ---
//   callees: FUN_005b72c0, FUN_005bab04, GetDMScriptRoot


/* DWS-native: function LanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean */

bool __stdcall LanPublicServerGetClientSpecByClientID(int aclientid)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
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
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005bab04(pDVar2->submanager->record_manager,aclientid);
    if (iVar3 == 0) {
      local_5 = 0;
    }
    else {
      local_5 = *(undefined1 *)(iVar3 + 0xc);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return (bool)local_5;
}


// --- LanPublicServerGetClientSpecByIndex  @006848e8  body=139  c=0/4 ---
//   callees: FUN_005b35f4, FUN_005b72c0, FUN_005bab04, GetDMScriptRoot


/* DWS-native: function LanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean */

bool __stdcall LanPublicServerGetClientSpecByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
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
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,aclientindex
                        );
    if (iVar3 == 0) {
      iVar3 = 0;
    }
    else {
      pDVar2 = GetDMScriptRoot();
      iVar3 = FUN_005bab04(pDVar2->submanager->record_manager,*(undefined4 *)(iVar3 + 0x10));
    }
    if (iVar3 == 0) {
      local_5 = 0;
    }
    else {
      local_5 = *(undefined1 *)(iVar3 + 0xc);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return (bool)local_5;
}


// --- LanPublicServerGetClientStatesByClientID  @00684da8  body=38  c=0/2 ---
//   callees: LanPublicServerGetClientIndexByClientID, LanPublicServerGetClientStatesByIndex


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


// --- LanPublicServerGetClientStatesByIndex  @00684d00  body=158  c=1/3 ---
//   callees: FUN_005b35f4, FUN_005b72c0, GetDMScriptRoot
//   callers: LanPublicServerGetClientStatesByClientID


/* DWS-native: procedure LanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online,
   session, master, played: boolean) */

void __stdcall
LanPublicServerGetClientStatesByIndex
          (int aclientindex,bool *online,bool session,bool master,bool played)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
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
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_1c;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,aclientindex
                        );
    if (iVar3 == 0) {
      *online = false;
      *_session = 0;
      *_master = 0;
      *_played = 0;
    }
    else {
      *online = (*(byte *)(iVar3 + 0x18) & 1) != 0;
      *_session = (*(byte *)(iVar3 + 0x18) & 2) != 0;
      *_master = (*(byte *)(iVar3 + 0x18) & 4) != 0;
      *_played = (*(byte *)(iVar3 + 0x18) & 8) != 0;
    }
    *in_FS_OFFSET = uStack_1c;
  }
  return;
}


// --- LanPublicServerGetClientTeamByClientID  @00684870  body=109  c=0/3 ---
//   callees: FUN_005b72c0, FUN_005bab04, GetDMScriptRoot


/* DWS-native: function LanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetClientTeamByClientID(int aclientid)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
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
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005bab04(pDVar2->submanager->record_manager,aclientid);
    if (iVar3 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = (int)*(char *)(iVar3 + 0x14);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// --- LanPublicServerGetClientTeamByIndex  @006847d8  body=141  c=0/4 ---
//   callees: FUN_005b35f4, FUN_005b72c0, FUN_005bab04, GetDMScriptRoot


/* DWS-native: function LanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer */

int __stdcall LanPublicServerGetClientTeamByIndex(int aclientindex)

{
  char cVar1;
  DMScriptRoot *pDVar2;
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
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    *in_FS_OFFSET = uStack_20;
    local_8 = in_ECX;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35f4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,aclientindex
                        );
    if (iVar3 == 0) {
      iVar3 = 0;
    }
    else {
      pDVar2 = GetDMScriptRoot();
      iVar3 = FUN_005bab04(pDVar2->submanager->record_manager,*(undefined4 *)(iVar3 + 0x10));
    }
    if (iVar3 == 0) {
      local_8 = 0;
    }
    else {
      local_8 = (int)*(char *)(iVar3 + 0x14);
    }
    *in_FS_OFFSET = uStack_20;
  }
  return local_8;
}


// --- LanPublicServerGetClientsCount  @00685240  body=43  c=0/3 ---
//   callees: FUN_005b362c, FUN_005b72c0, GetDMScriptRoot


/* DWS-native: function LanPublicServerGetClientsCount: Integer */

int __stdcall LanPublicServerGetClientsCount(void)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 != '\0') {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b362c(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c);
    return iVar3;
  }
  return 0;
}


// --- LanPublicServerGetRegIDFrom  @00684790  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanPublicServerGetRegIDFrom: Integer */

int __stdcall LanPublicServerGetRegIDFrom(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->submanager->record_manager->field_0x98;
}


// --- LanPublicServerGetRegIDTo  @006847a4  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanPublicServerGetRegIDTo: Integer */

int __stdcall LanPublicServerGetRegIDTo(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->submanager->record_manager->field_0x9c;
}


// --- LanPublicServerGetRegMessage  @006847b8  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function LanPublicServerGetRegMessage: String */

char * __stdcall LanPublicServerGetRegMessage(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)&pDVar1->submanager->record_manager->field_0xa0);
  return (char *)in_stack_00000004;
}


// --- LanPublicServerGetSessionIndexByClientID  @00685308  body=54  c=1/3 ---
//   callees: FUN_005b35b8, FUN_005b72c0, GetDMScriptRoot
//   callers: LanPublicServerGetSessionInfoToParserByClientID


/* DWS-native: function LanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer */

int __stdcall LanPublicServerGetSessionIndexByClientID(int aclientid)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 == '\0') {
    iVar3 = -1;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b35b8(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,aclientid);
  }
  return iVar3;
}


// --- LanPublicServerGetSessionInfoToParserByClientID  @00685180  body=26  c=0/2 ---
//   callees: LanPublicServerGetSessionIndexByClientID, LanPublicServerGetSessionInfoToParserByIndex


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


// --- LanPublicServerGetSessionInfoToParserByIndex  @006850dc  body=153  c=1/6 ---
//   callees: FUN_005b3634, FUN_005b39c4, FUN_005b72c0, FUN_0070643c, FUN_00895878, GetDMScriptRoot
//   callers: LanPublicServerGetSessionInfoToParserByClientID


/* DWS-native: function LanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer;
   aphandle: Integer): Boolean */

bool __stdcall LanPublicServerGetSessionInfoToParserByIndex(int asessionindex,int aphandle)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  bool local_5;
  
  local_5 = false;
  puStack_18 = (undefined1 *)0x6850ec;
  pDVar2 = GetDMScriptRoot();
  puStack_18 = (undefined1 *)0x6850f4;
  iVar3 = FUN_0070643c(pDVar2,aphandle);
  puStack_1c = &LAB_0068516a;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if (iVar3 == 0) {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    puStack_18 = &stack0xfffffffc;
    pDVar2 = GetDMScriptRoot();
    cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
    if (cVar1 == '\0') {
      *in_FS_OFFSET = uStack_20;
    }
    else {
      pDVar2 = GetDMScriptRoot();
      iVar4 = FUN_005b3634(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,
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


// --- LanPublicServerGetSessions  @00686b28  body=17  c=0/2 ---
//   callees: FUN_005b7134, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerGetSessions() */

void __stdcall LanPublicServerGetSessions(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b7134(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerGetSessionsCount  @0068526c  body=43  c=0/3 ---
//   callees: FUN_005b36b4, FUN_005b72c0, GetDMScriptRoot


/* DWS-native: function LanPublicServerGetSessionsCount: Integer */

int __stdcall LanPublicServerGetSessionsCount(void)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
  if (cVar1 != '\0') {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_005b36b4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c);
    return iVar3;
  }
  return 0;
}


// --- LanPublicServerInsertChats  @00686828  body=73  c=0/4 ---
//   callees: FUN_005b67cc, GetDMScriptRoot, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure LanPublicServerInsertChats(recid, stat: integer; mess: string) */

void __stdcall LanPublicServerInsertChats(int recid,int stat,char *mess)

{
  char *pcVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x686833;
  _System_LStrAddRef(mess);
  pcVar1 = mess;
  puStack_c = &LAB_00686871;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  pDVar2 = GetDMScriptRoot();
  FUN_005b67cc(pDVar2->submanager->record_manager,recid,stat);
  *in_FS_OFFSET = pcVar1;
  puStack_c = &LAB_00686878;
  uStack_10 = 0x686870;
  _System_LStrClr(&mess);
  return;
}


// --- LanPublicServerInsertClans  @006868e0  body=69  c=0/4 ---
//   callees: FUN_005b6a34, GetDMScriptRoot, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure LanPublicServerInsertClans(clname: string; status: integer) */

void __stdcall LanPublicServerInsertClans(char *clname,int status)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6868eb;
  _System_LStrAddRef(clname);
  puStack_c = &LAB_00686925;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  pDVar1 = GetDMScriptRoot();
  FUN_005b6a34(pDVar1->submanager->record_manager,clname,status);
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0068692c;
  puStack_c = (undefined1 *)0x686924;
  _System_LStrClr(&clname);
  return;
}


// --- LanPublicServerInsertMembers  @006869c8  body=29  c=0/2 ---
//   callees: FUN_005b6cd0, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerInsertMembers(clanid, userid: integer) */

void __stdcall LanPublicServerInsertMembers(int clanid,int userid)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6cd0(pDVar1->submanager->record_manager,clanid,userid);
  return;
}


// --- LanPublicServerIsReconnection  @00686b74  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanPublicServerIsReconnection(): boolean */

bool __stdcall LanPublicServerIsReconnection(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)pDVar1->submanager->record_manager->field_0xd4;
}


// --- LanPublicServerLeave  @00684464  body=17  c=0/2 ---
//   callees: FUN_005b5e20, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerLeave */

void __stdcall LanPublicServerLeave(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5e20(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerLogin  @006844ec  body=17  c=0/2 ---
//   callees: FUN_005baf0c, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerLogin */

void __stdcall LanPublicServerLogin(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005baf0c(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerPingLock  @00686b88  body=17  c=0/2 ---
//   callees: FUN_005b71a0, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerPingLock() */

void __stdcall LanPublicServerPingLock(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b71a0(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerPingUnlock  @00686b9c  body=17  c=0/2 ---
//   callees: FUN_005b720c, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerPingUnlock() */

void __stdcall LanPublicServerPingUnlock(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b720c(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerProfCountry  @006851b0  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function LanPublicServerProfCountry: String */

char * __stdcall LanPublicServerProfCountry(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)&pDVar1->submanager->record_manager->field_0x90);
  return (char *)in_stack_00000004;
}


// --- LanPublicServerProfGamesPlayed  @006851d0  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanPublicServerProfGamesPlayed: Integer */

int __stdcall LanPublicServerProfGamesPlayed(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->submanager->record_manager->field_0xac;
}


// --- LanPublicServerProfGamesWin  @006851e4  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanPublicServerProfGamesWin: Integer */

int __stdcall LanPublicServerProfGamesWin(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->submanager->record_manager->field_0xb0;
}


// --- LanPublicServerProfInfo  @00685220  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function LanPublicServerProfInfo: String */

char * __stdcall LanPublicServerProfInfo(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)&pDVar1->submanager->record_manager->field_0xc0);
  return (char *)in_stack_00000004;
}


// --- LanPublicServerProfLastGameTime  @006851f8  body=38  c=0/2 ---
//   callees: FUN_0040fc6c, GetDMScriptRoot


/* DWS-native: function LanPublicServerProfLastGameTime: String */

char * __stdcall LanPublicServerProfLastGameTime(void)

{
  TRecordManager *pTVar1;
  DMScriptRoot *pDVar2;
  char *pcVar3;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  undefined4 in_stack_00000004;
  
  pDVar2 = GetDMScriptRoot();
  pTVar1 = pDVar2->submanager->record_manager;
  pcVar3 = (char *)FUN_0040fc6c(in_stack_00000004,extraout_EDX,extraout_ECX,
                                *(undefined4 *)&pTVar1->field_0xb8,
                                *(undefined4 *)&pTVar1->field_0xbc);
  return pcVar3;
}


// --- LanPublicServerProfScore  @0068519c  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanPublicServerProfScore: Integer */

int __stdcall LanPublicServerProfScore(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->submanager->record_manager->field_0xa8;
}


// --- LanPublicServerReconnection  @00686b3c  body=26  c=0/2 ---
//   callees: FUN_005b5ce0, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerReconnection(masterid: integer) */

void __stdcall LanPublicServerReconnection(int masterid)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5ce0(pDVar1->submanager->record_manager,masterid);
  return;
}


// --- LanPublicServerReconnectionBySID  @00686b58  body=26  c=0/2 ---
//   callees: FUN_005b5d4c, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerReconnectionBySID(sid: integer) */

void __stdcall LanPublicServerReconnectionBySID(int sid)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5d4c(pDVar1->submanager->record_manager,sid);
  return;
}


// --- LanPublicServerRegister  @00684500  body=17  c=0/2 ---
//   callees: FUN_005bafc8, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerRegister */

void __stdcall LanPublicServerRegister(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005bafc8(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerSelectAdmins  @00686a08  body=17  c=0/2 ---
//   callees: FUN_005b6de0, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSelectAdmins() */

void __stdcall LanPublicServerSelectAdmins(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6de0(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerSelectChats  @00686800  body=37  c=0/2 ---
//   callees: FUN_005b672c, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSelectChats(friend, limit, offset, stat: integer) */

void __stdcall LanPublicServerSelectChats(int friend,int limit,int offset,int stat)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b672c(pDVar1->submanager->record_manager,friend,limit,stat,offset);
  return;
}


// --- LanPublicServerSelectClans  @006868b8  body=37  c=0/2 ---
//   callees: FUN_005b6994, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSelectClans(id, limit, offset, order: integer) */

void __stdcall LanPublicServerSelectClans(int id,int limit,int offset,int order)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6994(pDVar1->submanager->record_manager,id,limit,order,offset);
  return;
}


// --- LanPublicServerSelectFriends  @006867a4  body=29  c=0/2 ---
//   callees: FUN_005b65a4, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSelectFriends(limit, offset: integer) */

void __stdcall LanPublicServerSelectFriends(int limit,int offset)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b65a4(pDVar1->submanager->record_manager,limit,offset);
  return;
}


// --- LanPublicServerSelectMembers  @006869a0  body=37  c=0/2 ---
//   callees: FUN_005b6c30, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSelectMembers(userid, clanid, limit, offset: integer) */

void __stdcall LanPublicServerSelectMembers(int userid,int clanid,int limit,int offset)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6c30(pDVar1->submanager->record_manager,userid,clanid,offset,limit);
  return;
}


// --- LanPublicServerSelectStats  @00686a78  body=17  c=0/2 ---
//   callees: FUN_005b6fd4, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSelectStats() */

void __stdcall LanPublicServerSelectStats(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6fd4(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerSendMessage  @006846bc  body=29  c=0/2 ---
//   callees: FUN_005b6070, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSendMessage(idprivate: Integer; const smsg: String) */

void __stdcall LanPublicServerSendMessage(int idprivate,char *smsg)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6070(pDVar1->submanager->record_manager,idprivate,smsg);
  return;
}


// --- LanPublicServerSendSessionMessage  @006846dc  body=29  c=0/2 ---
//   callees: FUN_005b6114, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSendSessionMessage(idprivate: Integer; const smsg: String)
    */

void __stdcall LanPublicServerSendSessionMessage(int idprivate,char *smsg)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6114(pDVar1->submanager->record_manager,idprivate,smsg);
  return;
}


// --- LanPublicServerSendSessionParser  @006846fc  body=51  c=0/3 ---
//   callees: FUN_005b61b8, FUN_0070643c, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSendSessionParser(idprivate, idparser, parserhandle:
   Integer) */

void __stdcall LanPublicServerSendSessionParser(int idprivate,int idparser,int parserhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,parserhandle);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_005b61b8(pDVar1->submanager->record_manager,idprivate,idparser,parserhandle);
  }
  return;
}


// --- LanPublicServerSessionsToParser  @006845e8  body=190  c=0/8 ---
//   callees: FUN_005b3634, FUN_005b36b4, FUN_005b39c4, FUN_005b72c0, FUN_0070643c, FUN_00895430, FUN_00895878, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSessionsToParser(iparser: Integer) */

void __stdcall LanPublicServerSessionsToParser(int iparser)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  puStack_18 = (undefined1 *)0x6845f4;
  pDVar2 = GetDMScriptRoot();
  puStack_18 = (undefined1 *)0x6845fc;
  iVar3 = FUN_0070643c(pDVar2,iparser);
  puStack_1c = &LAB_0068469e;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if (iVar3 == 0) {
    *in_FS_OFFSET = uStack_20;
  }
  else {
    puStack_18 = &stack0xfffffffc;
    pDVar2 = GetDMScriptRoot();
    cVar1 = FUN_005b72c0(pDVar2->submanager->record_manager);
    if (cVar1 == '\0') {
      *in_FS_OFFSET = uStack_20;
    }
    else {
      FUN_00895878(iVar3);
      pDVar2 = GetDMScriptRoot();
      iVar4 = FUN_005b36b4(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c);
      if (-1 < iVar4 + -1) {
        iVar7 = 0;
        do {
          pDVar2 = GetDMScriptRoot();
          uVar5 = FUN_005b3634(*(undefined4 *)&pDVar2->submanager->record_manager->field_0x7c,iVar7)
          ;
          uVar6 = FUN_00895430(iVar3,&DAT_006846b8);
          FUN_005b39c4(uVar5,uVar6);
          iVar7 = iVar7 + 1;
          iVar4 = iVar4 + -1;
        } while (iVar4 != 0);
      }
      *in_FS_OFFSET = uStack_20;
    }
  }
  return;
}


// --- LanPublicServerSetClientSocketHost  @00686bcc  body=26  c=0/2 ---
//   callees: FUN_005bb144, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSetClientSocketHost(const val: string) */

void __stdcall LanPublicServerSetClientSocketHost(char *val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005bb144(pDVar1->submanager->record_manager,val);
  return;
}


// --- LanPublicServerSetClientSocketPort  @00686bfc  body=27  c=0/2 ---
//   callees: FUN_005bb164, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerSetClientSocketPort(val: integer) */

void __stdcall LanPublicServerSetClientSocketPort(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005bb164(pDVar1->submanager->record_manager,(undefined2)val);
  return;
}


// --- LanPublicServerUpdateAdmins  @00686a1c  body=29  c=0/2 ---
//   callees: FUN_005b6e4c, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerUpdateAdmins(userid, status: integer) */

void __stdcall LanPublicServerUpdateAdmins(int userid,int status)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6e4c(pDVar1->submanager->record_manager,userid,status);
  return;
}


// --- LanPublicServerUpdateChats  @0068687c  body=29  c=0/2 ---
//   callees: FUN_005b6894, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerUpdateChats(id, stat: integer) */

void __stdcall LanPublicServerUpdateChats(int id,int stat)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6894(pDVar1->submanager->record_manager,id,stat);
  return;
}


// --- LanPublicServerUpdateClans  @00686930  body=73  c=0/4 ---
//   callees: FUN_005b6af0, GetDMScriptRoot, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure LanPublicServerUpdateClans(id, status: integer; clname: string) */

void __stdcall LanPublicServerUpdateClans(int id,int status,char *clname)

{
  char *pcVar1;
  DMScriptRoot *pDVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x68693b;
  _System_LStrAddRef(clname);
  pcVar1 = clname;
  puStack_c = &LAB_00686979;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  pDVar2 = GetDMScriptRoot();
  FUN_005b6af0(pDVar2->submanager->record_manager,id,status);
  *in_FS_OFFSET = pcVar1;
  puStack_c = &LAB_00686980;
  uStack_10 = 0x686978;
  _System_LStrClr(&clname);
  return;
}


// --- LanPublicServerUpdateClientInfo  @00684730  body=26  c=0/2 ---
//   callees: FUN_005b6448, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerUpdateClientInfo(idclient: Integer) */

void __stdcall LanPublicServerUpdateClientInfo(int idclient)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b6448(pDVar1->submanager->record_manager,idclient);
  return;
}


// --- LanPublicServerUpdateFriends  @006867c4  body=29  c=0/2 ---
//   callees: FUN_005b662c, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerUpdateFriends(friend, status: integer) */

void __stdcall LanPublicServerUpdateFriends(int friend,int status)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b662c(pDVar1->submanager->record_manager,friend,status);
  return;
}


// --- LanPublicServerUpdateInfo  @0068477c  body=17  c=0/2 ---
//   callees: FUN_005b63d4, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerUpdateInfo */

void __stdcall LanPublicServerUpdateInfo(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b63d4(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerUpdateMySessionInfo  @0068474c  body=17  c=0/2 ---
//   callees: FUN_005b64c0, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerUpdateMySessionInfo */

void __stdcall LanPublicServerUpdateMySessionInfo(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b64c0(pDVar1->submanager->record_manager);
  return;
}


// --- LanPublicServerUpdateStats  @00686a8c  body=120  c=0/6 ---
//   callees: FUN_005b7040, FUN_00895594, FUN_008959f8, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: procedure LanPublicServerUpdateStats() */

void __stdcall LanPublicServerUpdateStats(void)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *puVar5;
  int iVar6;
  undefined4 local_218 [130];
  
  puVar5 = local_218;
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_008959f8(*(undefined4 *)&pDVar1->submanager->record_manager->field_0x74,"stats");
  iVar3 = _ParserCollection_Count(uVar2);
  if (-1 < iVar3 + -1) {
    iVar6 = 0;
    do {
      if (iVar6 < 0x82) {
        _ParserCollection_GetItem(uVar2,iVar6);
        uVar4 = FUN_00895594();
        *puVar5 = uVar4;
      }
      iVar6 = iVar6 + 1;
      puVar5 = puVar5 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  pDVar1 = GetDMScriptRoot();
  FUN_005b7040(pDVar1->submanager->record_manager,local_218,0x81);
  return;
}


// --- LanPublicServerUpdateTopUsers  @00684760  body=26  c=0/2 ---
//   callees: FUN_005b652c, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerUpdateTopUsers(acount: Integer) */

void __stdcall LanPublicServerUpdateTopUsers(int acount)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b652c(pDVar1->submanager->record_manager,acount);
  return;
}


// --- LanPublicServerUserExist  @006844a0  body=26  c=0/2 ---
//   callees: FUN_005b5f80, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerUserExist(const semail: String) */

void __stdcall LanPublicServerUserExist(char *semail)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5f80(pDVar1->submanager->record_manager,semail);
  return;
}


// --- LanPublicServerWrongCloseSession  @0068448c  body=17  c=0/2 ---
//   callees: FUN_005b5f08, GetDMScriptRoot


/* DWS-native: procedure LanPublicServerWrongCloseSession */

void __stdcall LanPublicServerWrongCloseSession(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5f08(pDVar1->submanager->record_manager);
  return;
}



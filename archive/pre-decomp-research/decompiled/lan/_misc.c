// =============================================================== //
// Bucket: lan/_misc
// Functions: 35
// =============================================================== //
//
// Table of contents:
//   GetLanGameState                                              @ 006840b4  body=19, c=0/1
//   GetLanMode                                                   @ 006840a4  body=16, c=0/1
//   IsLanGame                                                    @ 00684010  body=19, c=0/1
//   IsLanReady                                                   @ 00684024  body=45, c=0/1
//   LanClSetMyScore                                              @ 00684308  body=26, c=0/2
//   LanClSetMyTeam                                               @ 006842ec  body=26, c=0/2
//   LanCreateGame                                                @ 00684324  body=115, c=0/3
//   LanDoReady                                                   @ 00684054  body=17, c=0/2
//   LanDoReadyDone                                               @ 00684068  body=17, c=0/2
//   LanDoReadyForce                                              @ 0068407c  body=17, c=0/2
//   LanDoStart                                                   @ 00684090  body=17, c=0/2
//   LanIpToInt                                                   @ 006854cc  body=15, c=0/1
//   LanIpToString                                                @ 006854b8  body=18, c=0/1
//   LanJoinGame                                                  @ 00684410  body=33, c=0/2
//   LanKillClient                                                @ 006840e4  body=26, c=0/2
//   LanLockServer                                                @ 00685340  body=17, c=0/2
//   LanMyInfoHost                                                @ 0068537c  body=15, c=0/1
//   LanMyInfoID                                                  @ 006853a0  body=18, c=0/1
//   LanMyInfoIP                                                  @ 0068538c  body=17, c=0/2
//   LanMyInfoName                                                @ 006853e4  body=32, c=0/2
//   LanMyInfoPlayer                                              @ 00685404  body=34, c=0/3
//   LanMyInfoSessionID                                           @ 00686c18  body=107, c=0/4
//   LanMyInfoSpec                                                @ 006853b4  body=45, c=0/2
//   LanRecreateGame                                              @ 00684398  body=118, c=0/3
//   LanRefreshServersList                                        @ 006841d0  body=17, c=0/2
//   LanSelectParser                                              @ 00685794  body=33, c=0/1
//   LanSendParser                                                @ 00685760  body=49, c=0/3
//   LanShutdown                                                  @ 00685368  body=19, c=0/2
//   LanSrvSetBattleFieldMode                                     @ 006842b0  body=26, c=0/2
//   LanSrvSetClientScore                                         @ 006842cc  body=29, c=0/2
//   LanSrvSetFogOfWarMode                                        @ 00684294  body=26, c=0/2
//   LanSrvSetMapFile                                             @ 0068425c  body=26, c=0/2
//   LanSrvSetMoney                                               @ 00684278  body=26, c=0/2
//   LanTerminateGame                                             @ 00685354  body=19, c=0/2
//   SetLanGameState                                              @ 006840c8  body=27, c=0/1
//
// =============================================================== //

// --- GetLanGameState  @006840b4  body=19  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetLanGameState(): Integer */

int __stdcall GetLanGameState(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (uint)(byte)pDVar1->submanager->record_manager->field_0xe8;
}


// --- GetLanMode  @006840a4  body=16  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetLanMode(): Integer */

int __stdcall GetLanMode(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (uint)(byte)pDVar1->submanager->record_manager->field_0x1c;
}


// --- IsLanGame  @00684010  body=19  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function IsLanGame(): Boolean */

bool __stdcall IsLanGame(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return pDVar1->submanager->record_manager->field_0x1c != '\0';
}


// --- IsLanReady  @00684024  body=45  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function IsLanReady(): Boolean */

bool __stdcall IsLanReady(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager->record_manager->field_0xe8 != '\0') {
    pDVar1 = GetDMScriptRoot();
    return pDVar1->submanager->record_manager->field_0xe8 == '\x03';
  }
  return false;
}


// --- LanClSetMyScore  @00684308  body=26  c=0/2 ---
//   callees: FUN_005b5754, GetDMScriptRoot


/* DWS-native: procedure LanClSetMyScore(const ascore: Integer) */

void __stdcall LanClSetMyScore(int ascore)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5754(pDVar1->submanager->record_manager,ascore);
  return;
}


// --- LanClSetMyTeam  @006842ec  body=26  c=0/2 ---
//   callees: FUN_005b575c, GetDMScriptRoot


/* DWS-native: procedure LanClSetMyTeam(const ateam: Integer) */

void __stdcall LanClSetMyTeam(int ateam)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b575c(pDVar1->submanager->record_manager,(undefined1)ateam);
  return;
}


// --- LanCreateGame  @00684324  body=115  c=0/3 ---
//   callees: FUN_005b53a8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanCreateGame(const agamepsw: String; const agamename: String; const amap:
   String; const amaxplayers: Integer) */

void __stdcall LanCreateGame(char *agamepsw,char *agamename,char *amap,int amaxplayers)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(int *)(*(int *)&pDVar1->submanager->record_manager->field_0x24 + 0xc) = amaxplayers;
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)&pDVar1->submanager->record_manager->field_0x24 + 8),amap);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)&pDVar1->submanager->record_manager->field_0x24 + 4),agamename);
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)(*(int *)&pDVar1->submanager->record_manager->field_0x24 + 0x28) = 0;
  pDVar1 = GetDMScriptRoot();
  FUN_005b53a8(pDVar1->submanager->record_manager,agamepsw);
  return;
}


// --- LanDoReady  @00684054  body=17  c=0/2 ---
//   callees: FUN_00736f54, GetDMScriptRoot


/* DWS-native: procedure LanDoReady() */

void __stdcall LanDoReady(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00736f54(pDVar1->submanager->record_manager);
  return;
}


// --- LanDoReadyDone  @00684068  body=17  c=0/2 ---
//   callees: FUN_00736fc4, GetDMScriptRoot


/* DWS-native: procedure LanDoReadyDone() */

void __stdcall LanDoReadyDone(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00736fc4(pDVar1->submanager->record_manager);
  return;
}


// --- LanDoReadyForce  @0068407c  body=17  c=0/2 ---
//   callees: FUN_00737034, GetDMScriptRoot


/* DWS-native: procedure LanDoReadyForce() */

void __stdcall LanDoReadyForce(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00737034(pDVar1->submanager->record_manager);
  return;
}


// --- LanDoStart  @00684090  body=17  c=0/2 ---
//   callees: FUN_00736ee4, GetDMScriptRoot


/* DWS-native: procedure LanDoStart */

void __stdcall LanDoStart(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00736ee4(pDVar1->submanager->record_manager);
  return;
}


// --- LanIpToInt  @006854cc  body=15  c=0/1 ---
//   callees: FUN_005b4cb0


/* DWS-native: function LanIpToInt(const aip: String): Integer */

int __stdcall LanIpToInt(char *aip)

{
  int iVar1;
  
  iVar1 = FUN_005b4cb0(aip);
  return iVar1;
}


// --- LanIpToString  @006854b8  body=18  c=0/1 ---
//   callees: FUN_005b4cc4


/* DWS-native: function LanIpToString(aip: Integer): String */

char * __stdcall LanIpToString(int aip)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_005b4cc4(in_stack_00000008,aip);
  return pcVar1;
}


// --- LanJoinGame  @00684410  body=33  c=0/2 ---
//   callees: FUN_005b5254, GetDMScriptRoot


/* DWS-native: procedure LanJoinGame(const agamepsw: String; const ahost: String; bspec: Boolean) */

void __stdcall LanJoinGame(char *agamepsw,char *ahost,bool bspec)

{
  uint uVar1;
  DMScriptRoot *pDVar2;
  
  uVar1 = (uint)bspec;
  pDVar2 = GetDMScriptRoot();
  FUN_005b5254(pDVar2->submanager->record_manager,agamepsw,ahost,uVar1);
  return;
}


// --- LanKillClient  @006840e4  body=26  c=0/2 ---
//   callees: FUN_005b5ba0, GetDMScriptRoot


/* DWS-native: procedure LanKillClient(aip: Integer) */

void __stdcall LanKillClient(int aip)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5ba0(pDVar1->submanager->record_manager,aip);
  return;
}


// --- LanLockServer  @00685340  body=17  c=0/2 ---
//   callees: FUN_005b5768, GetDMScriptRoot


/* DWS-native: procedure LanLockServer */

void __stdcall LanLockServer(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5768(pDVar1->submanager->record_manager);
  return;
}


// --- LanMyInfoHost  @0068537c  body=15  c=0/1 ---
//   callees: FUN_005a3da0


/* DWS-native: function LanMyInfoHost: String */

char * __stdcall LanMyInfoHost(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_005a3da0(in_stack_00000004);
  return pcVar1;
}


// --- LanMyInfoID  @006853a0  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanMyInfoID: Integer */

int __stdcall LanMyInfoID(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->submanager->record_manager->field_0x80;
}


// --- LanMyInfoIP  @0068538c  body=17  c=0/2 ---
//   callees: FUN_005baf04, GetDMScriptRoot


/* DWS-native: function LanMyInfoIP: Integer */

int __stdcall LanMyInfoIP(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_005baf04(pDVar1->submanager->record_manager);
  return iVar2;
}


// --- LanMyInfoName  @006853e4  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function LanMyInfoName: String */

char * __stdcall LanMyInfoName(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)&pDVar1->submanager->record_manager->field_0x84);
  return (char *)in_stack_00000004;
}


// --- LanMyInfoPlayer  @00685404  body=34  c=0/3 ---
//   callees: FUN_00736b08, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function LanMyInfoPlayer: String */

char * __stdcall LanMyInfoPlayer(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00736b08(pDVar1->submanager->record_manager);
  _System_LStrAsg(in_stack_00000004,*(char **)(iVar2 + 4));
  return (char *)in_stack_00000004;
}


// --- LanMyInfoSessionID  @00686c18  body=107  c=0/4 ---
//   callees: FUN_005b35b8, FUN_005b3634, FUN_005b72c0, GetDMScriptRoot


/* DWS-native: function LanMyInfoSessionID: integer */

int __stdcall LanMyInfoSessionID(void)

{
  undefined4 uVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  
  pDVar3 = GetDMScriptRoot();
  cVar2 = FUN_005b72c0(pDVar3->submanager->record_manager);
  if (cVar2 == '\0') {
    iVar4 = 0;
  }
  else {
    pDVar3 = GetDMScriptRoot();
    uVar1 = *(undefined4 *)&pDVar3->submanager->record_manager->field_0x80;
    pDVar3 = GetDMScriptRoot();
    iVar4 = FUN_005b35b8(*(undefined4 *)&pDVar3->submanager->record_manager->field_0x7c,uVar1);
    if (iVar4 < 0) {
      iVar4 = 0;
    }
    else {
      pDVar3 = GetDMScriptRoot();
      iVar4 = FUN_005b3634(*(undefined4 *)&pDVar3->submanager->record_manager->field_0x7c,iVar4);
    }
    if (iVar4 == 0) {
      return 0;
    }
    iVar4 = *(int *)(iVar4 + 0x20);
  }
  return iVar4;
}


// --- LanMyInfoSpec  @006853b4  body=45  c=0/2 ---
//   callees: FUN_00736b08, GetDMScriptRoot


/* DWS-native: function LanMyInfoSpec: Boolean */

bool __stdcall LanMyInfoSpec(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager->record_manager->field_0x1c != '\0') {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_00736b08(pDVar1->submanager->record_manager);
    if (*(char *)(iVar2 + 0xc) != '\0') {
      return true;
    }
  }
  return false;
}


// --- LanRecreateGame  @00684398  body=118  c=0/3 ---
//   callees: FUN_005b53a8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanRecreateGame(const agamepsw: String; const agamename: String; const
   amap: String; const amaxplayers, asessionid: Integer) */

void __stdcall
LanRecreateGame(char *agamepsw,char *agamename,char *amap,int amaxplayers,int asessionid)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(int *)(*(int *)&pDVar1->submanager->record_manager->field_0x24 + 0xc) = amaxplayers;
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)&pDVar1->submanager->record_manager->field_0x24 + 8),amap);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)&pDVar1->submanager->record_manager->field_0x24 + 4),agamename);
  pDVar1 = GetDMScriptRoot();
  *(int *)(*(int *)&pDVar1->submanager->record_manager->field_0x24 + 0x28) = -asessionid;
  pDVar1 = GetDMScriptRoot();
  FUN_005b53a8(pDVar1->submanager->record_manager,agamepsw);
  return;
}


// --- LanRefreshServersList  @006841d0  body=17  c=0/2 ---
//   callees: FUN_005ba9d0, GetDMScriptRoot


/* DWS-native: procedure LanRefreshServersList */

void __stdcall LanRefreshServersList(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005ba9d0(pDVar1->submanager->record_manager);
  return;
}


// --- LanSelectParser  @00685794  body=33  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanSelectParser: Integer */

int __stdcall LanSelectParser(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)&pDVar2->submanager->record_manager->field_0x74;
  pDVar2 = GetDMScriptRoot();
  *(undefined4 *)&pDVar2->field_0x74 = uVar1;
  pDVar2 = GetDMScriptRoot();
  return *(int *)&pDVar2->field_0x74;
}


// --- LanSendParser  @00685760  body=49  c=0/3 ---
//   callees: FUN_005bae28, FUN_0070643c, GetDMScriptRoot


/* DWS-native: procedure LanSendParser(const aid: Integer; const aparserhandle: Integer) */

void __stdcall LanSendParser(int aid,int aparserhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparserhandle);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_005bae28(pDVar1->submanager->record_manager,aid,aparserhandle);
  }
  return;
}


// --- LanShutdown  @00685368  body=19  c=0/2 ---
//   callees: FUN_005b5ca8, GetDMScriptRoot


/* DWS-native: procedure LanShutdown */

void __stdcall LanShutdown(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5ca8(pDVar1->submanager->record_manager,0);
  return;
}


// --- LanSrvSetBattleFieldMode  @006842b0  body=26  c=0/2 ---
//   callees: FUN_005b5684, GetDMScriptRoot


/* DWS-native: procedure LanSrvSetBattleFieldMode(const amode: Byte) */

void __stdcall LanSrvSetBattleFieldMode(byte amode)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5684(pDVar1->submanager->record_manager,amode);
  return;
}


// --- LanSrvSetClientScore  @006842cc  body=29  c=0/2 ---
//   callees: FUN_005b56a8, GetDMScriptRoot


/* DWS-native: procedure LanSrvSetClientScore(aclientid: Integer; ascore: Integer) */

void __stdcall LanSrvSetClientScore(int aclientid,int ascore)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b56a8(pDVar1->submanager->record_manager,aclientid,ascore);
  return;
}


// --- LanSrvSetFogOfWarMode  @00684294  body=26  c=0/2 ---
//   callees: FUN_005b5690, GetDMScriptRoot


/* DWS-native: procedure LanSrvSetFogOfWarMode(const amode: Boolean) */

void __stdcall LanSrvSetFogOfWarMode(bool amode)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5690(pDVar1->submanager->record_manager,amode);
  return;
}


// --- LanSrvSetMapFile  @0068425c  body=26  c=0/2 ---
//   callees: FUN_005b5664, GetDMScriptRoot


/* DWS-native: procedure LanSrvSetMapFile(const amap: String) */

void __stdcall LanSrvSetMapFile(char *amap)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b5664(pDVar1->submanager->record_manager,amap);
  return;
}


// --- LanSrvSetMoney  @00684278  body=26  c=0/2 ---
//   callees: FUN_005b569c, GetDMScriptRoot


/* DWS-native: procedure LanSrvSetMoney(const amoney: Integer) */

void __stdcall LanSrvSetMoney(int amoney)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b569c(pDVar1->submanager->record_manager,amoney);
  return;
}


// --- LanTerminateGame  @00685354  body=19  c=0/2 ---
//   callees: FUN_005b58a4, GetDMScriptRoot


/* DWS-native: procedure LanTerminateGame */

void __stdcall LanTerminateGame(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b58a4(pDVar1->submanager->record_manager,0);
  return;
}


// --- SetLanGameState  @006840c8  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetLanGameState(val: Integer) */

void __stdcall SetLanGameState(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->record_manager->field_0xe8 = (undefined1)val;
  return;
}



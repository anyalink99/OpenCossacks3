// =============================================================== //
// Bucket: lan/_misc
// Functions: 35
// =============================================================== //
//
// Table of contents:
//   GetLanGameState                                              @ 006840b4  body=19, callers=0
//   GetLanMode                                                   @ 006840a4  body=16, callers=0
//   IsLanGame                                                    @ 00684010  body=19, callers=0
//   IsLanReady                                                   @ 00684024  body=45, callers=0
//   LanClSetMyScore                                              @ 00684308  body=26, callers=0
//   LanClSetMyTeam                                               @ 006842ec  body=26, callers=0
//   LanCreateGame                                                @ 00684324  body=115, callers=0
//   LanDoReady                                                   @ 00684054  body=17, callers=0
//   LanDoReadyDone                                               @ 00684068  body=17, callers=0
//   LanDoReadyForce                                              @ 0068407c  body=17, callers=0
//   LanDoStart                                                   @ 00684090  body=17, callers=0
//   LanIpToInt                                                   @ 006854cc  body=15, callers=0
//   LanIpToString                                                @ 006854b8  body=18, callers=0
//   LanJoinGame                                                  @ 00684410  body=33, callers=0
//   LanKillClient                                                @ 006840e4  body=26, callers=0
//   LanLockServer                                                @ 00685340  body=17, callers=0
//   LanMyInfoHost                                                @ 0068537c  body=15, callers=0
//   LanMyInfoID                                                  @ 006853a0  body=18, callers=0
//   LanMyInfoIP                                                  @ 0068538c  body=17, callers=0
//   LanMyInfoName                                                @ 006853e4  body=32, callers=0
//   LanMyInfoPlayer                                              @ 00685404  body=34, callers=0
//   LanMyInfoSessionID                                           @ 00686c18  body=107, callers=0
//   LanMyInfoSpec                                                @ 006853b4  body=45, callers=0
//   LanRecreateGame                                              @ 00684398  body=118, callers=0
//   LanRefreshServersList                                        @ 006841d0  body=17, callers=0
//   LanSelectParser                                              @ 00685794  body=33, callers=0
//   LanSendParser                                                @ 00685760  body=49, callers=0
//   LanShutdown                                                  @ 00685368  body=19, callers=0
//   LanSrvSetBattleFieldMode                                     @ 006842b0  body=26, callers=0
//   LanSrvSetClientScore                                         @ 006842cc  body=29, callers=0
//   LanSrvSetFogOfWarMode                                        @ 00684294  body=26, callers=0
//   LanSrvSetMapFile                                             @ 0068425c  body=26, callers=0
//   LanSrvSetMoney                                               @ 00684278  body=26, callers=0
//   LanTerminateGame                                             @ 00685354  body=19, callers=0
//   SetLanGameState                                              @ 006840c8  body=27, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006840b4
// name:      GetLanGameState
// signature: DWS-native: function GetLanGameState(): Integer
// body_size: 19
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetLanGameState(): Integer */

int __stdcall GetLanGameState(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (uint)*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xe8);
}


// ====================================================================== //
// addr:      006840a4
// name:      GetLanMode
// signature: DWS-native: function GetLanMode(): Integer
// body_size: 16
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetLanMode(): Integer */

int __stdcall GetLanMode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (uint)*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x1c);
}


// ====================================================================== //
// addr:      00684010
// name:      IsLanGame
// signature: DWS-native: function IsLanGame(): Boolean
// body_size: 19
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsLanGame(): Boolean */

bool __stdcall IsLanGame(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(char *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x1c) != '\0';
}


// ====================================================================== //
// addr:      00684024
// name:      IsLanReady
// signature: DWS-native: function IsLanReady(): Boolean
// body_size: 45
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsLanReady(): Boolean */

bool __stdcall IsLanReady(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(char *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xe8) != '\0') {
    iVar1 = GetDMScriptRoot();
    return *(char *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xe8) == '\x03';
  }
  return false;
}


// ====================================================================== //
// addr:      00684308
// name:      LanClSetMyScore
// signature: DWS-native: procedure LanClSetMyScore(const ascore: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b5754, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanClSetMyScore(const ascore: Integer) */

void __stdcall LanClSetMyScore(int ascore)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5754(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),ascore);
  return;
}


// ====================================================================== //
// addr:      006842ec
// name:      LanClSetMyTeam
// signature: DWS-native: procedure LanClSetMyTeam(const ateam: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b575c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanClSetMyTeam(const ateam: Integer) */

void __stdcall LanClSetMyTeam(int ateam)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b575c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),(undefined1)ateam);
  return;
}


// ====================================================================== //
// addr:      00684324
// name:      LanCreateGame
// signature: DWS-native: procedure LanCreateGame(const agamepsw: String; const agamename: String; const amap: String; const amaxplayers: Integer)
// body_size: 115
// callers (0): (none)
// callees (3): FUN_00405454, FUN_005b53a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanCreateGame(const agamepsw: String; const agamename: String; const amap:
   String; const amaxplayers: Integer) */

void __stdcall LanCreateGame(char *agamepsw,char *agamename,char *amap,int amaxplayers)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x24) + 0xc) = amaxplayers;
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x24) + 8,amap);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x24) + 4,agamename);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x24) + 0x28) = 0;
  iVar1 = GetDMScriptRoot();
  FUN_005b53a8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),agamepsw);
  return;
}


// ====================================================================== //
// addr:      00684054
// name:      LanDoReady
// signature: DWS-native: procedure LanDoReady()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00736f54, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanDoReady() */

void __stdcall LanDoReady(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00736f54(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00684068
// name:      LanDoReadyDone
// signature: DWS-native: procedure LanDoReadyDone()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00736fc4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanDoReadyDone() */

void __stdcall LanDoReadyDone(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00736fc4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      0068407c
// name:      LanDoReadyForce
// signature: DWS-native: procedure LanDoReadyForce()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00737034, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanDoReadyForce() */

void __stdcall LanDoReadyForce(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00737034(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00684090
// name:      LanDoStart
// signature: DWS-native: procedure LanDoStart
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00736ee4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanDoStart */

void __stdcall LanDoStart(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00736ee4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      006854cc
// name:      LanIpToInt
// signature: DWS-native: function LanIpToInt(const aip: String): Integer
// body_size: 15
// callers (0): (none)
// callees (1): FUN_005b4cb0
// ====================================================================== //


/* DWS-native: function LanIpToInt(const aip: String): Integer */

int __stdcall LanIpToInt(char *aip)

{
  int iVar1;
  
  iVar1 = FUN_005b4cb0(aip);
  return iVar1;
}


// ====================================================================== //
// addr:      006854b8
// name:      LanIpToString
// signature: DWS-native: function LanIpToString(aip: Integer): String
// body_size: 18
// callers (0): (none)
// callees (1): FUN_005b4cc4
// ====================================================================== //


/* DWS-native: function LanIpToString(aip: Integer): String */

char * __stdcall LanIpToString(int aip)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_005b4cc4(in_stack_00000008,aip);
  return pcVar1;
}


// ====================================================================== //
// addr:      00684410
// name:      LanJoinGame
// signature: DWS-native: procedure LanJoinGame(const agamepsw: String; const ahost: String; bspec: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_005b5254, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanJoinGame(const agamepsw: String; const ahost: String; bspec: Boolean) */

void __stdcall LanJoinGame(char *agamepsw,char *ahost,bool bspec)

{
  uint uVar1;
  int iVar2;
  
  uVar1 = (uint)bspec;
  iVar2 = GetDMScriptRoot();
  FUN_005b5254(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),agamepsw,ahost,uVar1);
  return;
}


// ====================================================================== //
// addr:      006840e4
// name:      LanKillClient
// signature: DWS-native: procedure LanKillClient(aip: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b5ba0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanKillClient(aip: Integer) */

void __stdcall LanKillClient(int aip)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5ba0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),aip);
  return;
}


// ====================================================================== //
// addr:      00685340
// name:      LanLockServer
// signature: DWS-native: procedure LanLockServer
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005b5768, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanLockServer */

void __stdcall LanLockServer(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5768(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      0068537c
// name:      LanMyInfoHost
// signature: DWS-native: function LanMyInfoHost: String
// body_size: 15
// callers (0): (none)
// callees (1): FUN_005a3da0
// ====================================================================== //


/* DWS-native: function LanMyInfoHost: String */

char * __stdcall LanMyInfoHost(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)FUN_005a3da0(in_stack_00000004);
  return pcVar1;
}


// ====================================================================== //
// addr:      006853a0
// name:      LanMyInfoID
// signature: DWS-native: function LanMyInfoID: Integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanMyInfoID: Integer */

int __stdcall LanMyInfoID(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x80);
}


// ====================================================================== //
// addr:      0068538c
// name:      LanMyInfoIP
// signature: DWS-native: function LanMyInfoIP: Integer
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005baf04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanMyInfoIP: Integer */

int __stdcall LanMyInfoIP(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005baf04(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return iVar1;
}


// ====================================================================== //
// addr:      006853e4
// name:      LanMyInfoName
// signature: DWS-native: function LanMyInfoName: String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanMyInfoName: String */

char * __stdcall LanMyInfoName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x84));
  return pcVar2;
}


// ====================================================================== //
// addr:      00685404
// name:      LanMyInfoPlayer
// signature: DWS-native: function LanMyInfoPlayer: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00736b08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanMyInfoPlayer: String */

char * __stdcall LanMyInfoPlayer(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00736b08(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 4));
  return pcVar2;
}


// ====================================================================== //
// addr:      00686c18
// name:      LanMyInfoSessionID
// signature: DWS-native: function LanMyInfoSessionID: integer
// body_size: 107
// callers (0): (none)
// callees (4): FUN_005b35b8, FUN_005b3634, FUN_005b72c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanMyInfoSessionID: integer */

int __stdcall LanMyInfoSessionID(void)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  
  iVar3 = GetDMScriptRoot();
  cVar2 = FUN_005b72c0(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c));
  if (cVar2 == '\0') {
    iVar3 = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x6c) + 0x80);
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_005b35b8(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x6c) + 0x7c),uVar1);
    if (iVar3 < 0) {
      iVar3 = 0;
    }
    else {
      iVar4 = GetDMScriptRoot();
      iVar3 = FUN_005b3634(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x6c) + 0x7c),iVar3);
    }
    if (iVar3 == 0) {
      return 0;
    }
    iVar3 = *(int *)(iVar3 + 0x20);
  }
  return iVar3;
}


// ====================================================================== //
// addr:      006853b4
// name:      LanMyInfoSpec
// signature: DWS-native: function LanMyInfoSpec: Boolean
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00736b08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanMyInfoSpec: Boolean */

bool __stdcall LanMyInfoSpec(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(char *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x1c) != '\0') {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00736b08(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
    if (*(char *)(iVar1 + 0xc) != '\0') {
      return true;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      00684398
// name:      LanRecreateGame
// signature: DWS-native: procedure LanRecreateGame(const agamepsw: String; const agamename: String; const amap: String; const amaxplayers, asessionid: Integer)
// body_size: 118
// callers (0): (none)
// callees (3): FUN_00405454, FUN_005b53a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanRecreateGame(const agamepsw: String; const agamename: String; const
   amap: String; const amaxplayers, asessionid: Integer) */

void __stdcall
LanRecreateGame(char *agamepsw,char *agamename,char *amap,int amaxplayers,int asessionid)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x24) + 0xc) = amaxplayers;
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x24) + 8,amap);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x24) + 4,agamename);
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x24) + 0x28) = -asessionid;
  iVar1 = GetDMScriptRoot();
  FUN_005b53a8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),agamepsw);
  return;
}


// ====================================================================== //
// addr:      006841d0
// name:      LanRefreshServersList
// signature: DWS-native: procedure LanRefreshServersList
// body_size: 17
// callers (0): (none)
// callees (2): FUN_005ba9d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanRefreshServersList */

void __stdcall LanRefreshServersList(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005ba9d0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00685794
// name:      LanSelectParser
// signature: DWS-native: function LanSelectParser: Integer
// body_size: 33
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanSelectParser: Integer */

int __stdcall LanSelectParser(void)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x74);
  iVar2 = GetDMScriptRoot();
  *(undefined4 *)(iVar2 + 0x74) = uVar1;
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// ====================================================================== //
// addr:      00685760
// name:      LanSendParser
// signature: DWS-native: procedure LanSendParser(const aid: Integer; const aparserhandle: Integer)
// body_size: 49
// callers (0): (none)
// callees (3): FUN_005bae28, FUN_0070643c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSendParser(const aid: Integer; const aparserhandle: Integer) */

void __stdcall LanSendParser(int aid,int aparserhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparserhandle);
  if (iVar2 != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_005bae28(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),aid,aparserhandle);
  }
  return;
}


// ====================================================================== //
// addr:      00685368
// name:      LanShutdown
// signature: DWS-native: procedure LanShutdown
// body_size: 19
// callers (0): (none)
// callees (2): FUN_005b5ca8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanShutdown */

void __stdcall LanShutdown(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5ca8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),0);
  return;
}


// ====================================================================== //
// addr:      006842b0
// name:      LanSrvSetBattleFieldMode
// signature: DWS-native: procedure LanSrvSetBattleFieldMode(const amode: Byte)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b5684, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSrvSetBattleFieldMode(const amode: Byte) */

void __stdcall LanSrvSetBattleFieldMode(byte amode)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5684(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),amode);
  return;
}


// ====================================================================== //
// addr:      006842cc
// name:      LanSrvSetClientScore
// signature: DWS-native: procedure LanSrvSetClientScore(aclientid: Integer; ascore: Integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_005b56a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSrvSetClientScore(aclientid: Integer; ascore: Integer) */

void __stdcall LanSrvSetClientScore(int aclientid,int ascore)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b56a8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),aclientid,ascore);
  return;
}


// ====================================================================== //
// addr:      00684294
// name:      LanSrvSetFogOfWarMode
// signature: DWS-native: procedure LanSrvSetFogOfWarMode(const amode: Boolean)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b5690, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSrvSetFogOfWarMode(const amode: Boolean) */

void __stdcall LanSrvSetFogOfWarMode(bool amode)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5690(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),amode);
  return;
}


// ====================================================================== //
// addr:      0068425c
// name:      LanSrvSetMapFile
// signature: DWS-native: procedure LanSrvSetMapFile(const amap: String)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b5664, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSrvSetMapFile(const amap: String) */

void __stdcall LanSrvSetMapFile(char *amap)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b5664(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),amap);
  return;
}


// ====================================================================== //
// addr:      00684278
// name:      LanSrvSetMoney
// signature: DWS-native: procedure LanSrvSetMoney(const amoney: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b569c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSrvSetMoney(const amoney: Integer) */

void __stdcall LanSrvSetMoney(int amoney)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b569c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),amoney);
  return;
}


// ====================================================================== //
// addr:      00685354
// name:      LanTerminateGame
// signature: DWS-native: procedure LanTerminateGame
// body_size: 19
// callers (0): (none)
// callees (2): FUN_005b58a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanTerminateGame */

void __stdcall LanTerminateGame(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b58a4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),0);
  return;
}


// ====================================================================== //
// addr:      006840c8
// name:      SetLanGameState
// signature: DWS-native: procedure SetLanGameState(val: Integer)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetLanGameState(val: Integer) */

void __stdcall SetLanGameState(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xe8) = (undefined1)val;
  return;
}



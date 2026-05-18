// =============================================================== //
// Bucket: lan/get
// Functions: 20
// =============================================================== //
//
// Table of contents:
//   LanGetClientHostByIndex                                      @ 00685554  body=96, c=0/5
//   LanGetClientIDByIndex                                        @ 00685504  body=79, c=0/3
//   LanGetClientIndexByID                                        @ 00685664  body=72, c=0/3
//   LanGetClientNameByIndex                                      @ 006855b4  body=96, c=0/5
//   LanGetClientPlayerNameByIndex                                @ 006856ac  body=96, c=0/5
//   LanGetClientSpecByIndex                                      @ 00685614  body=79, c=0/3
//   LanGetClientsCount                                           @ 006854dc  body=37, c=0/2
//   LanGetCustErrCode                                            @ 00686510  body=18, c=0/1
//   LanGetCustErrEvent                                           @ 006864e0  body=18, c=0/1
//   LanGetCustErrHandler                                         @ 006864cc  body=18, c=0/1
//   LanGetNoDelayOption                                          @ 0068649c  body=18, c=0/1
//   LanGetOptimizedMinMaxFloat                                   @ 006865a0  body=51, c=0/1
//   LanGetOptimizedMinMaxFloatDef                                @ 006865f0  body=31, c=0/0
//   LanGetOptimizedPackage                                       @ 00686540  body=18, c=0/1
//   LanGetOptimizedPackageDef                                    @ 00686568  body=8, c=0/0
//   LanGetParserID                                               @ 006857b8  body=15, c=0/1
//   LanGetSendDataThreadCount                                    @ 00685bd0  body=23, c=0/2
//   LanGetSendDataThreadEnabled                                  @ 00685c08  body=18, c=0/1
//   LanGetServerInfoToParser                                     @ 00685428  body=143, c=0/4
//   LanGetServersListToParser                                    @ 006841e4  body=106, c=0/6
//
// =============================================================== //

// --- LanGetClientHostByIndex  @00685554  body=96  c=0/5 ---
//   callees: FUN_005baae0, FUN_005bab34, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function LanGetClientHostByIndex(aindex: Integer): String */

char * __stdcall LanGetClientHostByIndex(int aindex)

{
  int iVar1;
  uint uVar2;
  char *pcVar3;
  uint in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_005bab34(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  if ((int)uVar2 < 0) {
    if ((int)uVar2 >> 0x1f < 1) goto LAB_006855a7;
  }
  else if (uVar2 <= in_stack_00000008) {
LAB_006855a7:
    pcVar3 = (char *)_System_LStrClr(aindex,uVar2);
    return pcVar3;
  }
  iVar1 = GetDMScriptRoot((int)uVar2 >> 0x1f);
  iVar1 = FUN_005baae0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),in_stack_00000008);
  pcVar3 = (char *)_System_LStrAsg(aindex,*(undefined4 *)(iVar1 + 8));
  return pcVar3;
}


// --- LanGetClientIDByIndex  @00685504  body=79  c=0/3 ---
//   callees: FUN_005baae0, FUN_005bab34, GetDMScriptRoot


/* DWS-native: function LanGetClientIDByIndex(aindex: Integer): Integer */

int __stdcall LanGetClientIDByIndex(int aindex)

{
  int iVar1;
  uint uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_005bab34(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  if ((int)uVar2 < 0) {
    if ((int)uVar2 >> 0x1f < 1) {
      return 0;
    }
  }
  else if (uVar2 <= (uint)aindex) {
    return 0;
  }
  iVar1 = GetDMScriptRoot((int)uVar2 >> 0x1f,uVar2);
  iVar1 = FUN_005baae0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),aindex);
  return *(int *)(iVar1 + 0x10);
}


// --- LanGetClientIndexByID  @00685664  body=72  c=0/3 ---
//   callees: FUN_005baae0, FUN_005bab34, GetDMScriptRoot


/* DWS-native: function LanGetClientIndexByID(aid: Integer): Integer */

int __stdcall LanGetClientIndexByID(int aid)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005bab34(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  iVar1 = iVar1 + -1;
  if (-1 < iVar1) {
    do {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_005baae0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),iVar1);
      if (aid == *(int *)(iVar2 + 0x10)) {
        return iVar1;
      }
      iVar1 = iVar1 + -1;
    } while (iVar1 != -1);
  }
  return -1;
}


// --- LanGetClientNameByIndex  @006855b4  body=96  c=0/5 ---
//   callees: FUN_005baae0, FUN_005bab34, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function LanGetClientNameByIndex(aindex: Integer): String */

char * __stdcall LanGetClientNameByIndex(int aindex)

{
  int iVar1;
  uint uVar2;
  char *pcVar3;
  uint in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_005bab34(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  if ((int)uVar2 < 0) {
    if ((int)uVar2 >> 0x1f < 1) goto LAB_00685607;
  }
  else if (uVar2 <= in_stack_00000008) {
LAB_00685607:
    pcVar3 = (char *)_System_LStrClr(aindex,uVar2);
    return pcVar3;
  }
  iVar1 = GetDMScriptRoot((int)uVar2 >> 0x1f);
  iVar1 = FUN_005baae0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),in_stack_00000008);
  pcVar3 = (char *)_System_LStrAsg(aindex,*(undefined4 *)(iVar1 + 8));
  return pcVar3;
}


// --- LanGetClientPlayerNameByIndex  @006856ac  body=96  c=0/5 ---
//   callees: FUN_005baae0, FUN_005bab34, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function LanGetClientPlayerNameByIndex(aindex: Integer): String */

char * __stdcall LanGetClientPlayerNameByIndex(int aindex)

{
  int iVar1;
  uint uVar2;
  char *pcVar3;
  uint in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_005bab34(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  if ((int)uVar2 < 0) {
    if ((int)uVar2 >> 0x1f < 1) goto LAB_006856ff;
  }
  else if (uVar2 <= in_stack_00000008) {
LAB_006856ff:
    pcVar3 = (char *)_System_LStrClr(aindex,uVar2);
    return pcVar3;
  }
  iVar1 = GetDMScriptRoot((int)uVar2 >> 0x1f);
  iVar1 = FUN_005baae0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),in_stack_00000008);
  pcVar3 = (char *)_System_LStrAsg(aindex,*(undefined4 *)(iVar1 + 4));
  return pcVar3;
}


// --- LanGetClientSpecByIndex  @00685614  body=79  c=0/3 ---
//   callees: FUN_005baae0, FUN_005bab34, GetDMScriptRoot


/* DWS-native: function LanGetClientSpecByIndex(aindex: Integer): Boolean */

bool __stdcall LanGetClientSpecByIndex(int aindex)

{
  int iVar1;
  uint uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_005bab34(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  if ((int)uVar2 < 0) {
    if ((int)uVar2 >> 0x1f < 1) {
      return false;
    }
  }
  else if (uVar2 <= (uint)aindex) {
    return false;
  }
  iVar1 = GetDMScriptRoot((int)uVar2 >> 0x1f,uVar2);
  iVar1 = FUN_005baae0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),aindex);
  return (bool)*(undefined1 *)(iVar1 + 0xc);
}


// --- LanGetClientsCount  @006854dc  body=37  c=0/2 ---
//   callees: FUN_005bab34, GetDMScriptRoot


/* DWS-native: function LanGetClientsCount: Integer */

int __stdcall LanGetClientsCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(char *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x1c) != '\0') {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005bab34(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
    return iVar1;
  }
  return 0;
}


// --- LanGetCustErrCode  @00686510  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanGetCustErrCode: integer */

int __stdcall LanGetCustErrCode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xd0);
}


// --- LanGetCustErrEvent  @006864e0  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanGetCustErrEvent: integer */

int __stdcall LanGetCustErrEvent(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xcc);
}


// --- LanGetCustErrHandler  @006864cc  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanGetCustErrHandler: boolean */

bool __stdcall LanGetCustErrHandler(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc9);
}


// --- LanGetNoDelayOption  @0068649c  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanGetNoDelayOption: boolean */

bool __stdcall LanGetNoDelayOption(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 200);
}


// --- LanGetOptimizedMinMaxFloat  @006865a0  body=51  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LanGetOptimizedMinMaxFloat(var min, max: float) */

void __stdcall LanGetOptimizedMinMaxFloat(float *min,float max)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *min = *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x140);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)max = *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x144);
  return;
}


// --- LanGetOptimizedMinMaxFloatDef  @006865f0  body=31  c=0/0 ---


/* DWS-native: procedure LanGetOptimizedMinMaxFloatDef(var min, max: float) */

void __stdcall LanGetOptimizedMinMaxFloatDef(float *min,float max)

{
  *min = *(float *)PTR_DAT_008fc53c;
  *(undefined4 *)max = *(undefined4 *)PTR_DAT_008fc490;
  return;
}


// --- LanGetOptimizedPackage  @00686540  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanGetOptimizedPackage: integer */

int __stdcall LanGetOptimizedPackage(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x13c);
}


// --- LanGetOptimizedPackageDef  @00686568  body=8  c=0/0 ---


/* DWS-native: function LanGetOptimizedPackageDef: integer */

int __stdcall LanGetOptimizedPackageDef(void)

{
  return *(int *)PTR_DAT_008fca70;
}


// --- LanGetParserID  @006857b8  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanGetParserID: Integer */

int __stdcall LanGetParserID(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x78);
}


// --- LanGetSendDataThreadCount  @00685bd0  body=23  c=0/2 ---
//   callees: FUN_005bb308, GetDMScriptRoot


/* DWS-native: function LanGetSendDataThreadCount: Integer */

int __stdcall LanGetSendDataThreadCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005bb308(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc4));
  return iVar1;
}


// --- LanGetSendDataThreadEnabled  @00685c08  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function LanGetSendDataThreadEnabled: Boolean */

bool __stdcall LanGetSendDataThreadEnabled(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x133);
}


// --- LanGetServerInfoToParser  @00685428  body=143  c=0/4 ---
//   callees: FUN_005baab0, FUN_0070643c, FUN_00895878, GetDMScriptRoot


/* DWS-native: function LanGetServerInfoToParser(aip: Integer; aparserhandle: Integer): Boolean */

bool __stdcall LanGetServerInfoToParser(int aip,int aparserhandle)

{
  undefined4 uVar1;
  int iVar2;
  int *piVar3;
  bool bVar4;
  
  bVar4 = false;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparserhandle);
  if (iVar2 != 0) {
    FUN_00895878(aparserhandle);
    iVar2 = GetDMScriptRoot();
    if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x24) + 0x1c) == aip) {
      iVar2 = GetDMScriptRoot();
      piVar3 = *(int **)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x24);
      (**(code **)(*piVar3 + 0x10))(piVar3,aparserhandle);
      bVar4 = true;
    }
    else {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_005baab0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),aip);
      if (iVar2 != 0) {
        iVar2 = GetDMScriptRoot();
        piVar3 = (int *)FUN_005baab0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),aip);
        (**(code **)(*piVar3 + 0x10))(piVar3,aparserhandle);
        bVar4 = true;
      }
    }
  }
  return bVar4;
}


// --- LanGetServersListToParser  @006841e4  body=106  c=0/6 ---
//   callees: FUN_005baa84, FUN_005baaa8, FUN_0070643c, FUN_00895430, FUN_00895878, GetDMScriptRoot


/* DWS-native: procedure LanGetServersListToParser(aparserhandle: Integer) */

void __stdcall LanGetServersListToParser(int aparserhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparserhandle);
  if (iVar2 != 0) {
    FUN_00895878(aparserhandle);
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_005baaa8(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c));
    if (-1 < iVar2 + -1) {
      iVar5 = 0;
      do {
        uVar1 = FUN_00895430(aparserhandle,&DAT_00684258);
        iVar3 = GetDMScriptRoot();
        piVar4 = (int *)FUN_005baa84(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),iVar5);
        (**(code **)(*piVar4 + 0x10))(piVar4,uVar1);
        iVar5 = iVar5 + 1;
        iVar2 = iVar2 + -1;
      } while (iVar2 != 0);
    }
  }
  return;
}



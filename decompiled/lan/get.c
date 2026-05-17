// =============================================================== //
// Bucket: lan/get
// Functions: 20
// =============================================================== //
//
// Table of contents:
//   LanGetClientHostByIndex                                      @ 00685554  body=96, callers=0
//   LanGetClientIDByIndex                                        @ 00685504  body=79, callers=0
//   LanGetClientIndexByID                                        @ 00685664  body=72, callers=0
//   LanGetClientNameByIndex                                      @ 006855b4  body=96, callers=0
//   LanGetClientPlayerNameByIndex                                @ 006856ac  body=96, callers=0
//   LanGetClientSpecByIndex                                      @ 00685614  body=79, callers=0
//   LanGetClientsCount                                           @ 006854dc  body=37, callers=0
//   LanGetCustErrCode                                            @ 00686510  body=18, callers=0
//   LanGetCustErrEvent                                           @ 006864e0  body=18, callers=0
//   LanGetCustErrHandler                                         @ 006864cc  body=18, callers=0
//   LanGetNoDelayOption                                          @ 0068649c  body=18, callers=0
//   LanGetOptimizedMinMaxFloat                                   @ 006865a0  body=51, callers=0
//   LanGetOptimizedMinMaxFloatDef                                @ 006865f0  body=31, callers=0
//   LanGetOptimizedPackage                                       @ 00686540  body=18, callers=0
//   LanGetOptimizedPackageDef                                    @ 00686568  body=8, callers=0
//   LanGetParserID                                               @ 006857b8  body=15, callers=0
//   LanGetSendDataThreadCount                                    @ 00685bd0  body=23, callers=0
//   LanGetSendDataThreadEnabled                                  @ 00685c08  body=18, callers=0
//   LanGetServerInfoToParser                                     @ 00685428  body=143, callers=0
//   LanGetServersListToParser                                    @ 006841e4  body=106, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00685554
// name:      LanGetClientHostByIndex
// signature: DWS-native: function LanGetClientHostByIndex(aindex: Integer): String
// body_size: 96
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_005baae0, FUN_005bab34, GetDMScriptRoot
// ====================================================================== //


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
    pcVar3 = (char *)FUN_00405400(aindex,uVar2);
    return pcVar3;
  }
  iVar1 = GetDMScriptRoot((int)uVar2 >> 0x1f);
  iVar1 = FUN_005baae0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),in_stack_00000008);
  pcVar3 = (char *)FUN_00405454(aindex,*(undefined4 *)(iVar1 + 8));
  return pcVar3;
}


// ====================================================================== //
// addr:      00685504
// name:      LanGetClientIDByIndex
// signature: DWS-native: function LanGetClientIDByIndex(aindex: Integer): Integer
// body_size: 79
// callers (0): (none)
// callees (3): FUN_005baae0, FUN_005bab34, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00685664
// name:      LanGetClientIndexByID
// signature: DWS-native: function LanGetClientIndexByID(aid: Integer): Integer
// body_size: 72
// callers (0): (none)
// callees (3): FUN_005baae0, FUN_005bab34, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      006855b4
// name:      LanGetClientNameByIndex
// signature: DWS-native: function LanGetClientNameByIndex(aindex: Integer): String
// body_size: 96
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_005baae0, FUN_005bab34, GetDMScriptRoot
// ====================================================================== //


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
    pcVar3 = (char *)FUN_00405400(aindex,uVar2);
    return pcVar3;
  }
  iVar1 = GetDMScriptRoot((int)uVar2 >> 0x1f);
  iVar1 = FUN_005baae0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),in_stack_00000008);
  pcVar3 = (char *)FUN_00405454(aindex,*(undefined4 *)(iVar1 + 8));
  return pcVar3;
}


// ====================================================================== //
// addr:      006856ac
// name:      LanGetClientPlayerNameByIndex
// signature: DWS-native: function LanGetClientPlayerNameByIndex(aindex: Integer): String
// body_size: 96
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_005baae0, FUN_005bab34, GetDMScriptRoot
// ====================================================================== //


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
    pcVar3 = (char *)FUN_00405400(aindex,uVar2);
    return pcVar3;
  }
  iVar1 = GetDMScriptRoot((int)uVar2 >> 0x1f);
  iVar1 = FUN_005baae0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),in_stack_00000008);
  pcVar3 = (char *)FUN_00405454(aindex,*(undefined4 *)(iVar1 + 4));
  return pcVar3;
}


// ====================================================================== //
// addr:      00685614
// name:      LanGetClientSpecByIndex
// signature: DWS-native: function LanGetClientSpecByIndex(aindex: Integer): Boolean
// body_size: 79
// callers (0): (none)
// callees (3): FUN_005baae0, FUN_005bab34, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      006854dc
// name:      LanGetClientsCount
// signature: DWS-native: function LanGetClientsCount: Integer
// body_size: 37
// callers (0): (none)
// callees (2): FUN_005bab34, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00686510
// name:      LanGetCustErrCode
// signature: DWS-native: function LanGetCustErrCode: integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanGetCustErrCode: integer */

int __stdcall LanGetCustErrCode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xd0);
}


// ====================================================================== //
// addr:      006864e0
// name:      LanGetCustErrEvent
// signature: DWS-native: function LanGetCustErrEvent: integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanGetCustErrEvent: integer */

int __stdcall LanGetCustErrEvent(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xcc);
}


// ====================================================================== //
// addr:      006864cc
// name:      LanGetCustErrHandler
// signature: DWS-native: function LanGetCustErrHandler: boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanGetCustErrHandler: boolean */

bool __stdcall LanGetCustErrHandler(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc9);
}


// ====================================================================== //
// addr:      0068649c
// name:      LanGetNoDelayOption
// signature: DWS-native: function LanGetNoDelayOption: boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanGetNoDelayOption: boolean */

bool __stdcall LanGetNoDelayOption(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 200);
}


// ====================================================================== //
// addr:      006865a0
// name:      LanGetOptimizedMinMaxFloat
// signature: DWS-native: procedure LanGetOptimizedMinMaxFloat(var min, max: float)
// body_size: 51
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      006865f0
// name:      LanGetOptimizedMinMaxFloatDef
// signature: DWS-native: procedure LanGetOptimizedMinMaxFloatDef(var min, max: float)
// body_size: 31
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure LanGetOptimizedMinMaxFloatDef(var min, max: float) */

void __stdcall LanGetOptimizedMinMaxFloatDef(float *min,float max)

{
  *min = *(float *)PTR_DAT_008fc53c;
  *(undefined4 *)max = *(undefined4 *)PTR_DAT_008fc490;
  return;
}


// ====================================================================== //
// addr:      00686540
// name:      LanGetOptimizedPackage
// signature: DWS-native: function LanGetOptimizedPackage: integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanGetOptimizedPackage: integer */

int __stdcall LanGetOptimizedPackage(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x13c);
}


// ====================================================================== //
// addr:      00686568
// name:      LanGetOptimizedPackageDef
// signature: DWS-native: function LanGetOptimizedPackageDef: integer
// body_size: 8
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function LanGetOptimizedPackageDef: integer */

int __stdcall LanGetOptimizedPackageDef(void)

{
  return *(int *)PTR_DAT_008fca70;
}


// ====================================================================== //
// addr:      006857b8
// name:      LanGetParserID
// signature: DWS-native: function LanGetParserID: Integer
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanGetParserID: Integer */

int __stdcall LanGetParserID(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x78);
}


// ====================================================================== //
// addr:      00685bd0
// name:      LanGetSendDataThreadCount
// signature: DWS-native: function LanGetSendDataThreadCount: Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_005bb308, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanGetSendDataThreadCount: Integer */

int __stdcall LanGetSendDataThreadCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005bb308(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc4));
  return iVar1;
}


// ====================================================================== //
// addr:      00685c08
// name:      LanGetSendDataThreadEnabled
// signature: DWS-native: function LanGetSendDataThreadEnabled: Boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LanGetSendDataThreadEnabled: Boolean */

bool __stdcall LanGetSendDataThreadEnabled(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x133);
}


// ====================================================================== //
// addr:      00685428
// name:      LanGetServerInfoToParser
// signature: DWS-native: function LanGetServerInfoToParser(aip: Integer; aparserhandle: Integer): Boolean
// body_size: 143
// callers (0): (none)
// callees (4): FUN_005baab0, FUN_0070643c, FUN_00895878, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      006841e4
// name:      LanGetServersListToParser
// signature: DWS-native: procedure LanGetServersListToParser(aparserhandle: Integer)
// body_size: 106
// callers (0): (none)
// callees (6): FUN_005baa84, FUN_005baaa8, FUN_0070643c, FUN_00895430, FUN_00895878, GetDMScriptRoot
// ====================================================================== //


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



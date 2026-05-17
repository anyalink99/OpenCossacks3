// =============================================================== //
// Bucket: lan/set
// Functions: 16
// =============================================================== //
//
// Table of contents:
//   LanSetClientPlayerNameByIndex                                @ 0068570c  body=83, callers=0
//   LanSetCustErrCode                                            @ 006864f4  body=27, callers=0
//   LanSetCustErrHandler                                         @ 006864b0  body=27, callers=0
//   LanSetMyCDKey                                                @ 00684150  body=31, callers=0
//   LanSetMyCountry                                              @ 00684170  body=31, callers=0
//   LanSetMyEmail                                                @ 00684130  body=31, callers=0
//   LanSetMyNick                                                 @ 00684114  body=26, callers=0
//   LanSetMyPassword                                             @ 00684190  body=31, callers=0
//   LanSetMyProfInfo                                             @ 006841b0  body=31, callers=0
//   LanSetNoDelayOption                                          @ 00686480  body=26, callers=0
//   LanSetOptimizedMinMaxFloat                                   @ 00686570  body=47, callers=0
//   LanSetOptimizedMinMaxFloatDef                                @ 006865d4  body=27, callers=0
//   LanSetOptimizedPackage                                       @ 00686524  body=27, callers=0
//   LanSetOptimizedPackageDef                                    @ 00686554  body=17, callers=0
//   LanSetSendDataThreadDeltaPriority                            @ 00685be8  body=30, callers=0
//   LanSetSendDataThreadEnabled                                  @ 00685c1c  body=27, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0068570c
// name:      LanSetClientPlayerNameByIndex
// signature: DWS-native: procedure LanSetClientPlayerNameByIndex(aindex: Integer; const aname: String)
// body_size: 83
// callers (0): (none)
// callees (4): FUN_00405454, FUN_005baae0, FUN_005bab34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetClientPlayerNameByIndex(aindex: Integer; const aname: String) */

void __stdcall LanSetClientPlayerNameByIndex(int aindex,char *aname)

{
  int iVar1;
  uint uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_005bab34(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  if ((int)uVar2 < 0) {
    if ((int)uVar2 >> 0x1f < 1) {
      return;
    }
  }
  else if (uVar2 <= (uint)aindex) {
    return;
  }
  iVar1 = GetDMScriptRoot((int)uVar2 >> 0x1f,uVar2);
  iVar1 = FUN_005baae0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),aindex);
  FUN_00405454(iVar1 + 4,aname);
  return;
}


// ====================================================================== //
// addr:      006864f4
// name:      LanSetCustErrCode
// signature: DWS-native: procedure LanSetCustErrCode(val: integer)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetCustErrCode(val: integer) */

void __stdcall LanSetCustErrCode(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xd0) = val;
  return;
}


// ====================================================================== //
// addr:      006864b0
// name:      LanSetCustErrHandler
// signature: DWS-native: procedure LanSetCustErrHandler(val: boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetCustErrHandler(val: boolean) */

void __stdcall LanSetCustErrHandler(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc9) = val;
  return;
}


// ====================================================================== //
// addr:      00684150
// name:      LanSetMyCDKey
// signature: DWS-native: procedure LanSetMyCDKey(const akey: String)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetMyCDKey(const akey: String) */

void __stdcall LanSetMyCDKey(char *akey)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x94,akey);
  return;
}


// ====================================================================== //
// addr:      00684170
// name:      LanSetMyCountry
// signature: DWS-native: procedure LanSetMyCountry(const acountry: String)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetMyCountry(const acountry: String) */

void __stdcall LanSetMyCountry(char *acountry)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x90,acountry);
  return;
}


// ====================================================================== //
// addr:      00684130
// name:      LanSetMyEmail
// signature: DWS-native: procedure LanSetMyEmail(const aemail: String)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetMyEmail(const aemail: String) */

void __stdcall LanSetMyEmail(char *aemail)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x88,aemail);
  return;
}


// ====================================================================== //
// addr:      00684114
// name:      LanSetMyNick
// signature: DWS-native: procedure LanSetMyNick(const anick: String)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005b72c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetMyNick(const anick: String) */

void __stdcall LanSetMyNick(char *anick)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b72c8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),anick);
  return;
}


// ====================================================================== //
// addr:      00684190
// name:      LanSetMyPassword
// signature: DWS-native: procedure LanSetMyPassword(const apassword: String)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetMyPassword(const apassword: String) */

void __stdcall LanSetMyPassword(char *apassword)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x8c,apassword);
  return;
}


// ====================================================================== //
// addr:      006841b0
// name:      LanSetMyProfInfo
// signature: DWS-native: procedure LanSetMyProfInfo(const ainfo: String)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetMyProfInfo(const ainfo: String) */

void __stdcall LanSetMyProfInfo(char *ainfo)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc0,ainfo);
  return;
}


// ====================================================================== //
// addr:      00686480
// name:      LanSetNoDelayOption
// signature: DWS-native: procedure LanSetNoDelayOption(opt: boolean)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_005ba098, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetNoDelayOption(opt: boolean) */

void __stdcall LanSetNoDelayOption(bool opt)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005ba098(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),opt);
  return;
}


// ====================================================================== //
// addr:      00686570
// name:      LanSetOptimizedMinMaxFloat
// signature: DWS-native: procedure LanSetOptimizedMinMaxFloat(min, max: float)
// body_size: 47
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetOptimizedMinMaxFloat(min, max: float) */

void __stdcall LanSetOptimizedMinMaxFloat(float min,float max)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x140) = min;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x144) = max;
  return;
}


// ====================================================================== //
// addr:      006865d4
// name:      LanSetOptimizedMinMaxFloatDef
// signature: DWS-native: procedure LanSetOptimizedMinMaxFloatDef(min, max: float)
// body_size: 27
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure LanSetOptimizedMinMaxFloatDef(min, max: float) */

void __stdcall LanSetOptimizedMinMaxFloatDef(float min,float max)

{
  *(float *)PTR_DAT_008fc53c = min;
  *(float *)PTR_DAT_008fc490 = max;
  return;
}


// ====================================================================== //
// addr:      00686524
// name:      LanSetOptimizedPackage
// signature: DWS-native: procedure LanSetOptimizedPackage(val: integer)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetOptimizedPackage(val: integer) */

void __stdcall LanSetOptimizedPackage(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x13c) = val;
  return;
}


// ====================================================================== //
// addr:      00686554
// name:      LanSetOptimizedPackageDef
// signature: DWS-native: procedure LanSetOptimizedPackageDef(val: integer)
// body_size: 17
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure LanSetOptimizedPackageDef(val: integer) */

void __stdcall LanSetOptimizedPackageDef(int val)

{
  *(int *)PTR_DAT_008fca70 = val;
  return;
}


// ====================================================================== //
// addr:      00685be8
// name:      LanSetSendDataThreadDeltaPriority
// signature: DWS-native: procedure LanSetSendDataThreadDeltaPriority(const deltapriority: Integer)
// body_size: 30
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetSendDataThreadDeltaPriority(const deltapriority: Integer) */

void __stdcall LanSetSendDataThreadDeltaPriority(int deltapriority)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc4) + 0x48) = deltapriority;
  return;
}


// ====================================================================== //
// addr:      00685c1c
// name:      LanSetSendDataThreadEnabled
// signature: DWS-native: procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean) */

void __stdcall LanSetSendDataThreadEnabled(bool threadsenabled)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x133) = threadsenabled;
  return;
}



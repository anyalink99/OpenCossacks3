// =============================================================== //
// Bucket: lan/set
// Functions: 16
// =============================================================== //
//
// Table of contents:
//   LanSetClientPlayerNameByIndex                                @ 0068570c  body=83, c=0/4
//   LanSetCustErrCode                                            @ 006864f4  body=27, c=0/1
//   LanSetCustErrHandler                                         @ 006864b0  body=27, c=0/1
//   LanSetMyCDKey                                                @ 00684150  body=31, c=0/2
//   LanSetMyCountry                                              @ 00684170  body=31, c=0/2
//   LanSetMyEmail                                                @ 00684130  body=31, c=0/2
//   LanSetMyNick                                                 @ 00684114  body=26, c=0/2
//   LanSetMyPassword                                             @ 00684190  body=31, c=0/2
//   LanSetMyProfInfo                                             @ 006841b0  body=31, c=0/2
//   LanSetNoDelayOption                                          @ 00686480  body=26, c=0/2
//   LanSetOptimizedMinMaxFloat                                   @ 00686570  body=47, c=0/1
//   LanSetOptimizedMinMaxFloatDef                                @ 006865d4  body=27, c=0/0
//   LanSetOptimizedPackage                                       @ 00686524  body=27, c=0/1
//   LanSetOptimizedPackageDef                                    @ 00686554  body=17, c=0/0
//   LanSetSendDataThreadDeltaPriority                            @ 00685be8  body=30, c=0/1
//   LanSetSendDataThreadEnabled                                  @ 00685c1c  body=27, c=0/1
//
// =============================================================== //

// --- LanSetClientPlayerNameByIndex  @0068570c  body=83  c=0/4 ---
//   callees: FUN_005baae0, FUN_005bab34, GetDMScriptRoot, _System_LStrAsg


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
  _System_LStrAsg(iVar1 + 4,aname);
  return;
}


// --- LanSetCustErrCode  @006864f4  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LanSetCustErrCode(val: integer) */

void __stdcall LanSetCustErrCode(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xd0) = val;
  return;
}


// --- LanSetCustErrHandler  @006864b0  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LanSetCustErrHandler(val: boolean) */

void __stdcall LanSetCustErrHandler(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc9) = val;
  return;
}


// --- LanSetMyCDKey  @00684150  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanSetMyCDKey(const akey: String) */

void __stdcall LanSetMyCDKey(char *akey)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  _System_LStrAsg(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x94,akey);
  return;
}


// --- LanSetMyCountry  @00684170  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanSetMyCountry(const acountry: String) */

void __stdcall LanSetMyCountry(char *acountry)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  _System_LStrAsg(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x90,acountry);
  return;
}


// --- LanSetMyEmail  @00684130  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanSetMyEmail(const aemail: String) */

void __stdcall LanSetMyEmail(char *aemail)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  _System_LStrAsg(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x88,aemail);
  return;
}


// --- LanSetMyNick  @00684114  body=26  c=0/2 ---
//   callees: FUN_005b72c8, GetDMScriptRoot


/* DWS-native: procedure LanSetMyNick(const anick: String) */

void __stdcall LanSetMyNick(char *anick)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005b72c8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),anick);
  return;
}


// --- LanSetMyPassword  @00684190  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanSetMyPassword(const apassword: String) */

void __stdcall LanSetMyPassword(char *apassword)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  _System_LStrAsg(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x8c,apassword);
  return;
}


// --- LanSetMyProfInfo  @006841b0  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanSetMyProfInfo(const ainfo: String) */

void __stdcall LanSetMyProfInfo(char *ainfo)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  _System_LStrAsg(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc0,ainfo);
  return;
}


// --- LanSetNoDelayOption  @00686480  body=26  c=0/2 ---
//   callees: FUN_005ba098, GetDMScriptRoot


/* DWS-native: procedure LanSetNoDelayOption(opt: boolean) */

void __stdcall LanSetNoDelayOption(bool opt)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_005ba098(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),opt);
  return;
}


// --- LanSetOptimizedMinMaxFloat  @00686570  body=47  c=0/1 ---
//   callees: GetDMScriptRoot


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


// --- LanSetOptimizedMinMaxFloatDef  @006865d4  body=27  c=0/0 ---


/* DWS-native: procedure LanSetOptimizedMinMaxFloatDef(min, max: float) */

void __stdcall LanSetOptimizedMinMaxFloatDef(float min,float max)

{
  *(float *)PTR_DAT_008fc53c = min;
  *(float *)PTR_DAT_008fc490 = max;
  return;
}


// --- LanSetOptimizedPackage  @00686524  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LanSetOptimizedPackage(val: integer) */

void __stdcall LanSetOptimizedPackage(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x13c) = val;
  return;
}


// --- LanSetOptimizedPackageDef  @00686554  body=17  c=0/0 ---


/* DWS-native: procedure LanSetOptimizedPackageDef(val: integer) */

void __stdcall LanSetOptimizedPackageDef(int val)

{
  *(int *)PTR_DAT_008fca70 = val;
  return;
}


// --- LanSetSendDataThreadDeltaPriority  @00685be8  body=30  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LanSetSendDataThreadDeltaPriority(const deltapriority: Integer) */

void __stdcall LanSetSendDataThreadDeltaPriority(int deltapriority)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xc4) + 0x48) = deltapriority;
  return;
}


// --- LanSetSendDataThreadEnabled  @00685c1c  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean) */

void __stdcall LanSetSendDataThreadEnabled(bool threadsenabled)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x133) = threadsenabled;
  return;
}



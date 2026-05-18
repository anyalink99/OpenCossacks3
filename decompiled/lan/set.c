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
  DMScriptRoot *pDVar1;
  uint uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_005bab34(pDVar1->submanager->record_manager);
  if ((int)uVar2 < 0) {
    if ((int)uVar2 >> 0x1f < 1) {
      return;
    }
  }
  else if (uVar2 <= (uint)aindex) {
    return;
  }
  pDVar1 = GetDMScriptRoot();
  iVar3 = FUN_005baae0(pDVar1->submanager->record_manager,aindex);
  _System_LStrAsg((char **)(iVar3 + 4),aname);
  return;
}


// --- LanSetCustErrCode  @006864f4  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LanSetCustErrCode(val: integer) */

void __stdcall LanSetCustErrCode(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(int *)&pDVar1->submanager->record_manager->field_0xd0 = val;
  return;
}


// --- LanSetCustErrHandler  @006864b0  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LanSetCustErrHandler(val: boolean) */

void __stdcall LanSetCustErrHandler(bool val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->record_manager->field_0xc9 = val;
  return;
}


// --- LanSetMyCDKey  @00684150  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanSetMyCDKey(const akey: String) */

void __stdcall LanSetMyCDKey(char *akey)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar1->submanager->record_manager->field_0x94,akey);
  return;
}


// --- LanSetMyCountry  @00684170  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanSetMyCountry(const acountry: String) */

void __stdcall LanSetMyCountry(char *acountry)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar1->submanager->record_manager->field_0x90,acountry);
  return;
}


// --- LanSetMyEmail  @00684130  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanSetMyEmail(const aemail: String) */

void __stdcall LanSetMyEmail(char *aemail)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar1->submanager->record_manager->field_0x88,aemail);
  return;
}


// --- LanSetMyNick  @00684114  body=26  c=0/2 ---
//   callees: FUN_005b72c8, GetDMScriptRoot


/* DWS-native: procedure LanSetMyNick(const anick: String) */

void __stdcall LanSetMyNick(char *anick)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005b72c8(pDVar1->submanager->record_manager,anick);
  return;
}


// --- LanSetMyPassword  @00684190  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanSetMyPassword(const apassword: String) */

void __stdcall LanSetMyPassword(char *apassword)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar1->submanager->record_manager->field_0x8c,apassword);
  return;
}


// --- LanSetMyProfInfo  @006841b0  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LanSetMyProfInfo(const ainfo: String) */

void __stdcall LanSetMyProfInfo(char *ainfo)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar1->submanager->record_manager->field_0xc0,ainfo);
  return;
}


// --- LanSetNoDelayOption  @00686480  body=26  c=0/2 ---
//   callees: FUN_005ba098, GetDMScriptRoot


/* DWS-native: procedure LanSetNoDelayOption(opt: boolean) */

void __stdcall LanSetNoDelayOption(bool opt)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_005ba098(pDVar1->submanager->record_manager,opt);
  return;
}


// --- LanSetOptimizedMinMaxFloat  @00686570  body=47  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LanSetOptimizedMinMaxFloat(min, max: float) */

void __stdcall LanSetOptimizedMinMaxFloat(float min,float max)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(float *)(pDVar1->submanager->record_manager + 1) = min;
  pDVar1 = GetDMScriptRoot();
  *(float *)&pDVar1->submanager->record_manager[1].field_0x4 = max;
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
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(int *)&pDVar1->submanager->record_manager->field_0x13c = val;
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
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(int *)(*(int *)&pDVar1->submanager->record_manager->field_0xc4 + 0x48) = deltapriority;
  return;
}


// --- LanSetSendDataThreadEnabled  @00685c1c  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean) */

void __stdcall LanSetSendDataThreadEnabled(bool threadsenabled)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->record_manager->field_0x133 = threadsenabled;
  return;
}



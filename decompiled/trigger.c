// =============================================================== //
// Bucket: trigger
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   GetTriggerEnabled                                            @ 006c5dc0  body=54, callers=0
//   GetTriggerManagerEnabled                                     @ 006c5d78  body=31, callers=0
//   GetTriggerManagerStateMachineHandle                          @ 006c5f4c  body=54, callers=0
//   SetTriggerEnabled                                            @ 006c5df8  body=53, callers=0
//   SetTriggerManagerEnabled                                     @ 006c5d98  body=39, callers=0
//   TriggerManagerAdd                                            @ 006c5e70  body=51, callers=0
//   TriggerManagerClear                                          @ 006c5e50  body=30, callers=0
//   TriggerManagerDoRun                                          @ 006c5e30  body=30, callers=0
//   TriggerManagerEventAdd                                       @ 006c5ea4  body=168, callers=0
//   TriggerManagerFromParserStruct                               @ 006c6024  body=39, callers=0
//   TriggerManagerLoadFromBinFile                                @ 006c5fac  body=39, callers=0
//   TriggerManagerLoadFromTextFile                               @ 006c5ffc  body=39, callers=0
//   TriggerManagerSaveToBinFile                                  @ 006c5f84  body=39, callers=0
//   TriggerManagerSaveToTextFile                                 @ 006c5fd4  body=39, callers=0
//   TriggerManagerToParserStruct                                 @ 006c604c  body=39, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006c5dc0
// name:      GetTriggerEnabled
// signature: DWS-native: function GetTriggerEnabled(const name: String): Boolean
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_008611b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTriggerEnabled(const name: String): Boolean */

bool __stdcall GetTriggerEnabled(char *name)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  iVar2 = FUN_00705dcc();
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar3 = FUN_00705dcc();
    iVar2 = FUN_008611b8(uVar3,name);
  }
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar2 + 0x10);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c5d78
// name:      GetTriggerManagerEnabled
// signature: DWS-native: function GetTriggerManagerEnabled(): Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705dcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTriggerManagerEnabled(): Boolean */

bool __stdcall GetTriggerManagerEnabled(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705dcc();
    return (bool)*(undefined1 *)(iVar1 + 0x3c);
  }
  return false;
}


// ====================================================================== //
// addr:      006c5f4c
// name:      GetTriggerManagerStateMachineHandle
// signature: DWS-native: function GetTriggerManagerStateMachineHandle(const triggername : String) : Integer
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_008611b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTriggerManagerStateMachineHandle(const triggername : String) : Integer */

int __stdcall GetTriggerManagerStateMachineHandle(char *triggername)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705dcc();
    iVar1 = FUN_008611b8(uVar2,triggername);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x14);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006c5df8
// name:      SetTriggerEnabled
// signature: DWS-native: procedure SetTriggerEnabled(const name: String; enabled: Boolean)
// body_size: 53
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_008611b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTriggerEnabled(const name: String; enabled: Boolean) */

void __stdcall SetTriggerEnabled(char *name,bool enabled)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705dcc();
    iVar1 = FUN_008611b8(uVar2,name);
  }
  if (iVar1 != 0) {
    *(bool *)(iVar1 + 0x10) = enabled;
  }
  return;
}


// ====================================================================== //
// addr:      006c5d98
// name:      SetTriggerManagerEnabled
// signature: DWS-native: procedure SetTriggerManagerEnabled(enabled: Boolean)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_00860f78, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTriggerManagerEnabled(enabled: Boolean) */

void __stdcall SetTriggerManagerEnabled(bool enabled)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705dcc();
    FUN_00860f78(uVar2,enabled);
  }
  return;
}


// ====================================================================== //
// addr:      006c5e70
// name:      TriggerManagerAdd
// signature: DWS-native: procedure TriggerManagerAdd(const name: String)
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00705dcc, FUN_008610e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TriggerManagerAdd(const name: String) */

void __stdcall TriggerManagerAdd(char *name)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705dcc();
    iVar1 = FUN_008610e0();
    FUN_00405454(iVar1 + 8,name);
  }
  return;
}


// ====================================================================== //
// addr:      006c5e50
// name:      TriggerManagerClear
// signature: DWS-native: procedure TriggerManagerClear
// body_size: 30
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_00861204, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TriggerManagerClear */

void __stdcall TriggerManagerClear(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705dcc();
    FUN_00861204();
  }
  return;
}


// ====================================================================== //
// addr:      006c5e30
// name:      TriggerManagerDoRun
// signature: DWS-native: procedure TriggerManagerDoRun
// body_size: 30
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_008610a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TriggerManagerDoRun */

void __stdcall TriggerManagerDoRun(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    FUN_00705dcc();
    FUN_008610a4();
  }
  return;
}


// ====================================================================== //
// addr:      006c5ea4
// name:      TriggerManagerEventAdd
// signature: DWS-native: procedure TriggerManagerEventAdd(const triggername, eventname : String; starttime, endtime, period : Float; eventtype, eventmode : Integer; const oneventstate : String; enabled : Boolean)
// body_size: 168
// callers (0): (none)
// callees (8): FUN_00405454, FUN_00705dcc, FUN_00860340, FUN_00860358, FUN_00860d14, FUN_008610e0, FUN_008611b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TriggerManagerEventAdd(const triggername, eventname : String; starttime,
   endtime, period : Float; eventtype, eventmode : Integer; const oneventstate : String; enabled :
   Boolean) */

void __stdcall
TriggerManagerEventAdd
          (char *triggername,char *eventname,float starttime,float endtime,float period,
          int eventtype,int eventmode,char *oneventstate,bool enabled)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705dcc();
    iVar1 = FUN_008611b8(uVar2,triggername);
    if (iVar1 == 0) {
      GetDMScriptRoot();
      FUN_00705dcc();
      iVar1 = FUN_008610e0();
      FUN_00405454(iVar1 + 8,triggername);
    }
    iVar3 = FUN_00860358(*(undefined4 *)(iVar1 + 0x18),eventname);
    if (iVar3 == 0) {
      iVar3 = FUN_00860340(*(undefined4 *)(iVar1 + 0x18));
      FUN_00860d14(iVar3,eventname);
    }
    *(double *)(iVar3 + 0x10) = (double)starttime;
    *(double *)(iVar3 + 0x18) = (double)endtime;
    *(double *)(iVar3 + 0x28) = (double)period;
    *(undefined1 *)(iVar3 + 0x30) = (undefined1)eventtype;
    *(undefined1 *)(iVar3 + 0x31) = (undefined1)eventmode;
    FUN_00405454(iVar3 + 0x34,oneventstate);
    *(bool *)(iVar3 + 0x38) = enabled;
  }
  return;
}


// ====================================================================== //
// addr:      006c6024
// name:      TriggerManagerFromParserStruct
// signature: DWS-native: procedure TriggerManagerFromParserStruct(const parser : Integer)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_00861430, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TriggerManagerFromParserStruct(const parser : Integer) */

void __stdcall TriggerManagerFromParserStruct(int parser)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705dcc();
    FUN_00861430(uVar2,parser);
  }
  return;
}


// ====================================================================== //
// addr:      006c5fac
// name:      TriggerManagerLoadFromBinFile
// signature: DWS-native: procedure TriggerManagerLoadFromBinFile(const filename : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_00861330, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TriggerManagerLoadFromBinFile(const filename : String) */

void __stdcall TriggerManagerLoadFromBinFile(char *filename)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705dcc();
    FUN_00861330(uVar2,filename);
  }
  return;
}


// ====================================================================== //
// addr:      006c5ffc
// name:      TriggerManagerLoadFromTextFile
// signature: DWS-native: procedure TriggerManagerLoadFromTextFile(const filename : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_008613d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TriggerManagerLoadFromTextFile(const filename : String) */

void __stdcall TriggerManagerLoadFromTextFile(char *filename)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705dcc();
    FUN_008613d8(uVar2,filename);
  }
  return;
}


// ====================================================================== //
// addr:      006c5f84
// name:      TriggerManagerSaveToBinFile
// signature: DWS-native: procedure TriggerManagerSaveToBinFile(const filename : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_008612d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TriggerManagerSaveToBinFile(const filename : String) */

void __stdcall TriggerManagerSaveToBinFile(char *filename)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705dcc();
    FUN_008612d0(uVar2,filename);
  }
  return;
}


// ====================================================================== //
// addr:      006c5fd4
// name:      TriggerManagerSaveToTextFile
// signature: DWS-native: procedure TriggerManagerSaveToTextFile(const filename : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_00861390, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TriggerManagerSaveToTextFile(const filename : String) */

void __stdcall TriggerManagerSaveToTextFile(char *filename)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705dcc();
    FUN_00861390(uVar2,filename);
  }
  return;
}


// ====================================================================== //
// addr:      006c604c
// name:      TriggerManagerToParserStruct
// signature: DWS-native: procedure TriggerManagerToParserStruct(const parser : Integer)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00705dcc, FUN_008614c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TriggerManagerToParserStruct(const parser : Integer) */

void __stdcall TriggerManagerToParserStruct(int parser)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705dcc();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_00705dcc();
    FUN_008614c8(uVar2,parser);
  }
  return;
}



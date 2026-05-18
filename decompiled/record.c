// =============================================================== //
// Bucket: record
// Functions: 69
// =============================================================== //
//
// Table of contents:
//   ClearRecordManager                                           @ 006aee7c  body=23, c=0/1
//   GetRecordEnabled                                             @ 006857c8  body=18, c=0/1
//   GetRecordGroupEnabled                                        @ 00685828  body=18, c=0/1
//   GetRecordInitializeEnabled                                   @ 006857f8  body=18, c=0/1
//   GetRecordManagerGameMode                                     @ 00684100  body=19, c=0/1
//   RecordCustomBegin                                            @ 00685c38  body=51, c=0/3
//   RecordCustomBeginGUI                                         @ 00685d74  body=73, c=0/4
//   RecordCustomBeginMap                                         @ 00685dc0  body=63, c=0/3
//   RecordCustomBeginReadBitFields                               @ 00686128  body=46, c=0/2
//   RecordCustomBeginStateMachine                                @ 00685d34  body=62, c=0/4
//   RecordCustomBeginTagObject                                   @ 00685c6c  body=198, c=0/7
//   RecordCustomEnd                                              @ 00685e00  body=17, c=0/2
//   RecordCustomEndReadBitFields                                 @ 00686188  body=46, c=0/2
//   RecordCustomGetReadPackageSize                               @ 00686420  body=46, c=0/2
//   RecordCustomGetWritePackageSize                              @ 00686450  body=46, c=0/2
//   RecordCustomReadBit                                          @ 00686158  body=46, c=0/2
//   RecordCustomReadBoolean                                      @ 00686330  body=46, c=0/2
//   RecordCustomReadBuffer                                       @ 006863e4  body=59, c=0/2
//   RecordCustomReadByte                                         @ 00686300  body=46, c=0/2
//   RecordCustomReadFloat                                        @ 00686360  body=59, c=0/2
//   RecordCustomReadInt24                                        @ 00686270  body=46, c=0/2
//   RecordCustomReadInteger                                      @ 00686240  body=46, c=0/2
//   RecordCustomReadPackedFloat                                  @ 0068639c  body=71, c=0/2
//   RecordCustomReadShortString                                  @ 006861fc  body=65, c=0/3
//   RecordCustomReadSmallInt                                     @ 006862a0  body=46, c=0/2
//   RecordCustomReadString                                       @ 006861b8  body=65, c=0/3
//   RecordCustomReadWord                                         @ 006862d0  body=46, c=0/2
//   RecordCustomWriteBeginBitFields                              @ 00685e14  body=46, c=0/2
//   RecordCustomWriteBit                                         @ 00685e44  body=56, c=0/2
//   RecordCustomWriteBoolean                                     @ 0068603c  body=56, c=0/2
//   RecordCustomWriteBuffer                                      @ 006860ec  body=59, c=0/2
//   RecordCustomWriteByte                                        @ 00686004  body=56, c=0/2
//   RecordCustomWriteEndBitFields                                @ 00685e7c  body=46, c=0/2
//   RecordCustomWriteFloat                                       @ 00686074  body=56, c=0/2
//   RecordCustomWriteInt24                                       @ 00685f54  body=56, c=0/2
//   RecordCustomWriteInteger                                     @ 00685f1c  body=56, c=0/2
//   RecordCustomWritePackedFloat                                 @ 006860ac  body=62, c=0/2
//   RecordCustomWriteShortString                                 @ 00685ee4  body=56, c=0/2
//   RecordCustomWriteSmallInt                                    @ 00685f8c  body=57, c=0/2
//   RecordCustomWriteString                                      @ 00685eac  body=56, c=0/2
//   RecordCustomWriteWord                                        @ 00685fc8  body=57, c=0/2
//   RecordPackagesCount                                          @ 00686610  body=21, c=0/1
//   RecordPackagesCursor                                         @ 00686628  body=18, c=0/1
//   RecordPackagesSize                                           @ 0068663c  body=61, c=0/3
//   RecordPackagesTotalSize                                      @ 0068667c  body=17, c=0/2
//   RecordSynchBegin                                             @ 00685858  body=27, c=0/2
//   RecordSynchBeginByHandle                                     @ 00685874  body=135, c=0/6
//   RecordSynchBeginGUI                                          @ 006858fc  body=38, c=0/3
//   RecordSynchBeginMAP                                          @ 00685924  body=33, c=0/2
//   RecordSynchEnd                                               @ 00685948  body=17, c=0/2
//   RecordSynchFloatRegister                                     @ 00685b98  body=26, c=0/2
//   RecordSynchIntRegister                                       @ 00685b7c  body=26, c=0/2
//   RecordSynchStackFloatByIndex                                 @ 006859d4  body=28, c=0/2
//   RecordSynchStackFloatByIndexTestChanges                      @ 006859f0  body=28, c=0/2
//   RecordSynchStackFloatByName                                  @ 00685aac  body=50, c=0/3
//   RecordSynchStackFloatByNameTestChanges                       @ 00685ae0  body=50, c=0/3
//   RecordSynchStackIntByIndex                                   @ 0068599c  body=28, c=0/2
//   RecordSynchStackIntByIndexTestChanges                        @ 006859b8  body=28, c=0/2
//   RecordSynchStackIntByName                                    @ 00685a44  body=50, c=0/3
//   RecordSynchStackIntByNameTestChanges                         @ 00685a78  body=50, c=0/3
//   RecordSynchStackStringByIndex                                @ 00685a0c  body=28, c=0/2
//   RecordSynchStackStringByIndexTestChanges                     @ 00685a28  body=28, c=0/2
//   RecordSynchStackStringByName                                 @ 00685b14  body=50, c=0/3
//   RecordSynchStackStringByNameTestChanges                      @ 00685b48  body=50, c=0/3
//   RecordSynchState                                             @ 0068595c  body=64, c=0/3
//   RecordSynchStringRegister                                    @ 00685bb4  body=26, c=0/2
//   SetRecordEnabled                                             @ 006857dc  body=27, c=0/1
//   SetRecordGroupEnabled                                        @ 0068583c  body=27, c=0/1
//   SetRecordInitializeEnabled                                   @ 0068580c  body=27, c=0/1
//
// =============================================================== //

// --- ClearRecordManager  @006aee7c  body=23  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure ClearRecordManager */

void __stdcall ClearRecordManager(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0xfc) + 0x4c))();
  return;
}


// --- GetRecordEnabled  @006857c8  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetRecordEnabled: Boolean */

bool __stdcall GetRecordEnabled(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x130);
}


// --- GetRecordGroupEnabled  @00685828  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetRecordGroupEnabled: Boolean */

bool __stdcall GetRecordGroupEnabled(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x131);
}


// --- GetRecordInitializeEnabled  @006857f8  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetRecordInitializeEnabled: Boolean */

bool __stdcall GetRecordInitializeEnabled(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x132);
}


// --- GetRecordManagerGameMode  @00684100  body=19  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetRecordManagerGameMode: Integer */

int __stdcall GetRecordManagerGameMode(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (uint)*(byte *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0xf1);
}


// --- RecordCustomBegin  @00685c38  body=51  c=0/3 ---
//   callees: GetDMScriptRoot, _RecordManager_BeginTagWrite, _StateMachine_GetStateByName


/* DWS-native: function RecordCustomBegin(const state: String): Boolean */

bool __stdcall RecordCustomBegin(char *state)

{
  undefined4 uVar1;
  undefined1 uVar2;
  undefined *puVar3;
  undefined4 uVar4;
  
  puVar3 = GetDMScriptRoot();
  uVar4 = _StateMachine_GetStateByName(*(undefined4 *)(puVar3 + 0x50),state);
  puVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(puVar3 + 0x50);
  puVar3 = GetDMScriptRoot();
  uVar2 = _RecordManager_BeginTagWrite(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x6c),uVar1,uVar4);
  return (bool)uVar2;
}


// --- RecordCustomBeginGUI  @00685d74  body=73  c=0/4 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _RecordManager_BeginTagWrite, _StateMachine_GetStateByName


/* DWS-native: function RecordCustomBeginGUI(const state: String): Boolean */

bool __stdcall RecordCustomBeginGUI(char *state)

{
  undefined4 uVar1;
  undefined1 uVar2;
  undefined *puVar3;
  undefined4 uVar4;
  
  puVar3 = GetDMScriptRoot();
  puVar3 = GetGUIRoot(*(undefined **)(puVar3 + 0x4c));
  uVar4 = _StateMachine_GetStateByName(*(undefined4 *)(puVar3 + 0x2c0),state);
  puVar3 = GetDMScriptRoot();
  puVar3 = GetGUIRoot(*(undefined **)(puVar3 + 0x4c));
  uVar1 = *(undefined4 *)(puVar3 + 0x2c0);
  puVar3 = GetDMScriptRoot();
  uVar2 = _RecordManager_BeginTagWrite(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x6c),uVar1,uVar4);
  return (bool)uVar2;
}


// --- RecordCustomBeginMap  @00685dc0  body=63  c=0/3 ---
//   callees: GetDMScriptRoot, _RecordManager_BeginTagWrite, _StateMachine_GetStateByName


/* DWS-native: function RecordCustomBeginMap(const state: String): Boolean */

bool __stdcall RecordCustomBeginMap(char *state)

{
  undefined4 uVar1;
  undefined1 uVar2;
  undefined *puVar3;
  undefined4 uVar4;
  
  puVar3 = GetDMScriptRoot();
  uVar4 = _StateMachine_GetStateByName
                    (*(undefined4 *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x5c) + 0x58),state);
  puVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(puVar3 + 0x4c) + 0x5c) + 0x58);
  puVar3 = GetDMScriptRoot();
  uVar2 = _RecordManager_BeginTagWrite(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x6c),uVar1,uVar4);
  return (bool)uVar2;
}


// --- RecordCustomBeginReadBitFields  @00686128  body=46  c=0/2 ---
//   callees: FUN_005b3e6c, GetDMScriptRoot


/* DWS-native: function RecordCustomBeginReadBitFields: Boolean */

bool __stdcall RecordCustomBeginReadBitFields(void)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b3e6c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128));
    return (bool)uVar1;
  }
  return false;
}


// --- RecordCustomBeginStateMachine  @00685d34  body=62  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateStateMachineHandle, _RecordManager_BeginTagWrite, _StateMachine_GetStateByName


/* DWS-native: function RecordCustomBeginStateMachine(const smhnd: Integer; const state: String):
   Boolean */

bool __stdcall RecordCustomBeginStateMachine(int smhnd,char *state)

{
  undefined1 uVar1;
  undefined *puVar2;
  TStateMachine *pTVar3;
  undefined4 uVar4;
  
  puVar2 = GetDMScriptRoot();
  pTVar3 = ValidateStateMachineHandle(puVar2,smhnd);
  if (pTVar3 == (TStateMachine *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar4 = _StateMachine_GetStateByName(pTVar3,state);
    puVar2 = GetDMScriptRoot();
    uVar1 = _RecordManager_BeginTagWrite
                      (*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x6c),pTVar3,uVar4);
  }
  return (bool)uVar1;
}


// --- RecordCustomBeginTagObject  @00685c6c  body=198  c=0/7 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle, ValidateGameObjectHandle, ValidatePlayerHandle, _RecordManager_BeginTagWrite, _StateMachine_GetStateByName, _TGameObject_GetSyncContext


/* DWS-native: function RecordCustomBeginTagObject(const taghnd: Integer; const state: String):
   Boolean */

bool __stdcall RecordCustomBeginTagObject(int taghnd,char *state)

{
  TStateMachine *pTVar1;
  undefined *puVar2;
  undefined4 uVar3;
  TGameObject *pTVar4;
  undefined4 uVar5;
  TPlayer *pTVar6;
  undefined4 in_ECX;
  undefined1 local_5;
  
  local_5 = (undefined1)((uint)in_ECX >> 0x18);
  puVar2 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle(puVar2,taghnd);
  if (puVar2 == (undefined *)0x0) {
    puVar2 = GetDMScriptRoot();
    pTVar4 = ValidateGameObjectHandle(puVar2,taghnd);
    if (pTVar4 == (TGameObject *)0x0) {
      puVar2 = GetDMScriptRoot();
      pTVar6 = ValidatePlayerHandle(puVar2,taghnd);
      if (pTVar6 == (TPlayer *)0x0) {
        local_5 = 0;
      }
      else {
        pTVar1 = pTVar6->state_machine;
        uVar5 = _StateMachine_GetStateByName(pTVar1,state);
        puVar2 = GetDMScriptRoot();
        _RecordManager_BeginTagWrite(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x6c),pTVar1,uVar5);
      }
    }
    else {
      uVar5 = _TGameObject_GetSyncContext(pTVar4);
      uVar5 = _StateMachine_GetStateByName(uVar5,state);
      uVar3 = _TGameObject_GetSyncContext(pTVar4);
      puVar2 = GetDMScriptRoot();
      _RecordManager_BeginTagWrite(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x6c),uVar3,uVar5);
    }
  }
  else {
    uVar5 = *(undefined4 *)(puVar2 + 0x18);
    uVar3 = _StateMachine_GetStateByName(uVar5,state);
    puVar2 = GetDMScriptRoot();
    local_5 = _RecordManager_BeginTagWrite
                        (*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x6c),uVar5,uVar3);
  }
  return (bool)local_5;
}


// --- RecordCustomEnd  @00685e00  body=17  c=0/2 ---
//   callees: FUN_007337dc, GetDMScriptRoot


/* DWS-native: procedure RecordCustomEnd */

void __stdcall RecordCustomEnd(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_007337dc(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c));
  return;
}


// --- RecordCustomEndReadBitFields  @00686188  body=46  c=0/2 ---
//   callees: FUN_005b3e78, GetDMScriptRoot


/* DWS-native: function RecordCustomEndReadBitFields: Boolean */

bool __stdcall RecordCustomEndReadBitFields(void)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b3e78(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128));
    return (bool)uVar1;
  }
  return false;
}


// --- RecordCustomGetReadPackageSize  @00686420  body=46  c=0/2 ---
//   callees: FUN_005b3e30, GetDMScriptRoot


/* DWS-native: function RecordCustomGetReadPackageSize: Integer */

int __stdcall RecordCustomGetReadPackageSize(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_005b3e30(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128));
    return iVar2;
  }
  return 0;
}


// --- RecordCustomGetWritePackageSize  @00686450  body=46  c=0/2 ---
//   callees: FUN_005b3e30, GetDMScriptRoot


/* DWS-native: function RecordCustomGetWritePackageSize: Integer */

int __stdcall RecordCustomGetWritePackageSize(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x118) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_005b3e30(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x118));
    return iVar2;
  }
  return 0;
}


// --- RecordCustomReadBit  @00686158  body=46  c=0/2 ---
//   callees: FUN_005b40e4, GetDMScriptRoot


/* DWS-native: function RecordCustomReadBit: Boolean */

bool __stdcall RecordCustomReadBit(void)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b40e4(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128));
    return (bool)uVar1;
  }
  return false;
}


// --- RecordCustomReadBoolean  @00686330  body=46  c=0/2 ---
//   callees: FUN_005b40a8, GetDMScriptRoot


/* DWS-native: function RecordCustomReadBoolean: Boolean */

bool __stdcall RecordCustomReadBoolean(void)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b40a8(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128));
    return (bool)uVar1;
  }
  return false;
}


// --- RecordCustomReadBuffer  @006863e4  body=59  c=0/2 ---
//   callees: FUN_005b3e84, GetDMScriptRoot


/* DWS-native: function RecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean
    */

bool __stdcall RecordCustomReadBuffer(undefined **buff,int buffsize)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b3e84(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128),buff,
                         buffsize);
  }
  return (bool)uVar1;
}


// --- RecordCustomReadByte  @00686300  body=46  c=0/2 ---
//   callees: FUN_005b40bc, GetDMScriptRoot


/* DWS-native: function RecordCustomReadByte: Byte */

byte __stdcall RecordCustomReadByte(void)

{
  byte bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    puVar2 = GetDMScriptRoot();
    bVar1 = FUN_005b40bc(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128));
    return bVar1;
  }
  return 0;
}


// --- RecordCustomReadFloat  @00686360  body=59  c=0/2 ---
//   callees: FUN_005b4148, GetDMScriptRoot


/* DWS-native: function RecordCustomReadFloat: Float */

float __stdcall RecordCustomReadFloat(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128) == 0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_005b4148(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128));
  }
  return fVar2;
}


// --- RecordCustomReadInt24  @00686270  body=46  c=0/2 ---
//   callees: FUN_005b4170, GetDMScriptRoot


/* DWS-native: function RecordCustomReadInt24: Integer */

int __stdcall RecordCustomReadInt24(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_005b4170(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128));
    return iVar2;
  }
  return 0;
}


// --- RecordCustomReadInteger  @00686240  body=46  c=0/2 ---
//   callees: FUN_005b415c, GetDMScriptRoot


/* DWS-native: function RecordCustomReadInteger: Integer */

int __stdcall RecordCustomReadInteger(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_005b415c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128));
    return iVar2;
  }
  return 0;
}


// --- RecordCustomReadPackedFloat  @0068639c  body=71  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_ReadPackedFloat


/* DWS-native: function RecordCustomReadPackedFloat(const minfloat, maxfloat: Float): Float */

float __stdcall RecordCustomReadPackedFloat(float minfloat,float maxfloat)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128) == 0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    fVar2 = (float)_Stream_ReadPackedFloat
                             (*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128));
  }
  return fVar2;
}


// --- RecordCustomReadShortString  @006861fc  body=65  c=0/3 ---
//   callees: FUN_005b419c, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function RecordCustomReadShortString: String */

char * __stdcall RecordCustomReadShortString(void)

{
  undefined *puVar1;
  char *pcVar2;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128) == 0) {
    pcVar2 = _System_LStrClr(in_stack_00000004);
  }
  else {
    puVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_005b419c(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// --- RecordCustomReadSmallInt  @006862a0  body=46  c=0/2 ---
//   callees: FUN_005b4180, GetDMScriptRoot


/* DWS-native: function RecordCustomReadSmallInt: Smallint */

int __stdcall RecordCustomReadSmallInt(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_005b4180(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128));
    return iVar2;
  }
  return 0;
}


// --- RecordCustomReadString  @006861b8  body=65  c=0/3 ---
//   callees: FUN_005b4194, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function RecordCustomReadString: String */

char * __stdcall RecordCustomReadString(void)

{
  undefined *puVar1;
  char *pcVar2;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128) == 0) {
    pcVar2 = _System_LStrClr(in_stack_00000004);
  }
  else {
    puVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_005b4194(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// --- RecordCustomReadWord  @006862d0  body=46  c=0/2 ---
//   callees: FUN_005b41a4, GetDMScriptRoot


/* DWS-native: function RecordCustomReadWord: Word */

ushort __stdcall RecordCustomReadWord(void)

{
  ushort uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b41a4(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x128));
    return uVar1;
  }
  return 0;
}


// --- RecordCustomWriteBeginBitFields  @00685e14  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_BeginBitfieldWrite


/* DWS-native: function RecordCustomWriteBeginBitFields: Boolean */

bool __stdcall RecordCustomWriteBeginBitFields(void)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) != 0) {
    puVar2 = GetDMScriptRoot();
    uVar1 = _Stream_BeginBitfieldWrite
                      (*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118));
    return (bool)uVar1;
  }
  return false;
}


// --- RecordCustomWriteBit  @00685e44  body=56  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_WriteBit


/* DWS-native: function RecordCustomWriteBit(const value: Boolean): Boolean */

bool __stdcall RecordCustomWriteBit(bool value)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = _Stream_WriteBit(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),value
                            );
  }
  return (bool)uVar1;
}


// --- RecordCustomWriteBoolean  @0068603c  body=56  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_WriteByteVal


/* DWS-native: function RecordCustomWriteBoolean(const value: Boolean): Boolean */

bool __stdcall RecordCustomWriteBoolean(bool value)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = _Stream_WriteByteVal
                      (*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// --- RecordCustomWriteBuffer  @006860ec  body=59  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_WriteBytes


/* DWS-native: function RecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean
    */

bool __stdcall RecordCustomWriteBuffer(undefined **buff,int buffsize)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = _Stream_WriteBytes(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),
                               buff,buffsize);
  }
  return (bool)uVar1;
}


// --- RecordCustomWriteByte  @00686004  body=56  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_WriteByteDirect


/* DWS-native: function RecordCustomWriteByte(const value: Byte): Boolean */

bool __stdcall RecordCustomWriteByte(byte value)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = _Stream_WriteByteDirect
                      (*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// --- RecordCustomWriteEndBitFields  @00685e7c  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_EndBitfieldWrite


/* DWS-native: function RecordCustomWriteEndBitFields: Boolean */

bool __stdcall RecordCustomWriteEndBitFields(void)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) != 0) {
    puVar2 = GetDMScriptRoot();
    uVar1 = _Stream_EndBitfieldWrite
                      (*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118));
    return (bool)uVar1;
  }
  return false;
}


// --- RecordCustomWriteFloat  @00686074  body=56  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_WriteFloat


/* DWS-native: function RecordCustomWriteFloat(const value: Float): Boolean */

bool __stdcall RecordCustomWriteFloat(float value)

{
  undefined1 uVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = _Stream_WriteFloat(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),
                               extraout_EDX,extraout_ECX,value);
  }
  return (bool)uVar1;
}


// --- RecordCustomWriteInt24  @00685f54  body=56  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_WriteInt24


/* DWS-native: function RecordCustomWriteInt24(const value: Integer): Boolean */

bool __stdcall RecordCustomWriteInt24(int value)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = _Stream_WriteInt24(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),
                               value);
  }
  return (bool)uVar1;
}


// --- RecordCustomWriteInteger  @00685f1c  body=56  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_WriteUint32


/* DWS-native: function RecordCustomWriteInteger(const value: Integer): Boolean */

bool __stdcall RecordCustomWriteInteger(int value)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = _Stream_WriteUint32(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),
                                value);
  }
  return (bool)uVar1;
}


// --- RecordCustomWritePackedFloat  @006860ac  body=62  c=0/2 ---
//   callees: GetDMScriptRoot, _Stream_WritePackedFloat


/* DWS-native: function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Float):
   Boolean */

bool __stdcall RecordCustomWritePackedFloat(float value,float minfloat,float maxfloat)

{
  undefined1 uVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = _Stream_WritePackedFloat
                      (*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),
                       extraout_EDX,extraout_ECX,maxfloat,minfloat,value);
  }
  return (bool)uVar1;
}


// --- RecordCustomWriteShortString  @00685ee4  body=56  c=0/2 ---
//   callees: FUN_005b47f4, GetDMScriptRoot


/* DWS-native: function RecordCustomWriteShortString(const value: String): Boolean */

bool __stdcall RecordCustomWriteShortString(char *value)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b47f4(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// --- RecordCustomWriteSmallInt  @00685f8c  body=57  c=0/2 ---
//   callees: FUN_005b479c, GetDMScriptRoot


/* DWS-native: function RecordCustomWriteSmallInt(const value: SmallInt): Boolean */

bool __stdcall RecordCustomWriteSmallInt(int value)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b479c(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),
                         (undefined2)value);
  }
  return (bool)uVar1;
}


// --- RecordCustomWriteString  @00685eac  body=56  c=0/2 ---
//   callees: FUN_005b47b0, GetDMScriptRoot


/* DWS-native: function RecordCustomWriteString(const value: String): Boolean */

bool __stdcall RecordCustomWriteString(char *value)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b47b0(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// --- RecordCustomWriteWord  @00685fc8  body=57  c=0/2 ---
//   callees: FUN_005b4860, GetDMScriptRoot


/* DWS-native: function RecordCustomWriteWord(const value: Word): Boolean */

bool __stdcall RecordCustomWriteWord(ushort value)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b4860(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// --- RecordPackagesCount  @00686610  body=21  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function RecordPackagesCount: Integer */

int __stdcall RecordPackagesCount(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0xfc) + 0xc);
}


// --- RecordPackagesCursor  @00686628  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function RecordPackagesCursor: Integer */

int __stdcall RecordPackagesCursor(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x100);
}


// --- RecordPackagesSize  @0068663c  body=61  c=0/3 ---
//   callees: FUN_005b3e30, FUN_00736774, GetDMScriptRoot


/* DWS-native: function RecordPackagesSize(cursor: Integer): Integer */

int __stdcall RecordPackagesSize(int cursor)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00736774(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),cursor);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    FUN_00736774(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),cursor);
    iVar2 = FUN_005b3e30();
  }
  return iVar2;
}


// --- RecordPackagesTotalSize  @0068667c  body=17  c=0/2 ---
//   callees: FUN_007367a0, GetDMScriptRoot


/* DWS-native: function RecordPackagesTotalSize: Integer */

int __stdcall RecordPackagesTotalSize(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007367a0(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c));
  return iVar2;
}


// --- RecordSynchBegin  @00685858  body=27  c=0/2 ---
//   callees: FUN_00733828, GetDMScriptRoot


/* DWS-native: procedure RecordSynchBegin() */

void __stdcall RecordSynchBegin(void)

{
  undefined4 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(puVar2 + 0x50);
  puVar2 = GetDMScriptRoot();
  FUN_00733828(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x6c),uVar1);
  return;
}


// --- RecordSynchBeginByHandle  @00685874  body=135  c=0/6 ---
//   callees: FUN_00733828, GetDMScriptRoot, ResolveTaggedHandle, ValidateGameObjectHandle, ValidatePlayerHandle, _TGameObject_GetSyncContext


/* DWS-native: procedure RecordSynchBeginByHandle(handle: Integer) */

void __stdcall RecordSynchBeginByHandle(int handle)

{
  undefined *puVar1;
  undefined *puVar2;
  TGameObject *pTVar3;
  undefined4 uVar4;
  TPlayer *pTVar5;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,handle);
  if (puVar1 == (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    pTVar3 = ValidateGameObjectHandle(puVar1,handle);
    if (pTVar3 == (TGameObject *)0x0) {
      puVar1 = GetDMScriptRoot();
      pTVar5 = ValidatePlayerHandle(puVar1,handle);
      if (pTVar5 != (TPlayer *)0x0) {
        puVar1 = GetDMScriptRoot();
        FUN_00733828(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),pTVar5->state_machine);
      }
    }
    else {
      uVar4 = _TGameObject_GetSyncContext(pTVar3);
      puVar1 = GetDMScriptRoot();
      FUN_00733828(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar4);
    }
  }
  else {
    puVar2 = GetDMScriptRoot();
    FUN_00733828(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x6c),*(undefined4 *)(puVar1 + 0x18));
  }
  return;
}


// --- RecordSynchBeginGUI  @006858fc  body=38  c=0/3 ---
//   callees: FUN_00733828, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure RecordSynchBeginGUI() */

void __stdcall RecordSynchBeginGUI(void)

{
  undefined4 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = GetGUIRoot(*(undefined **)(puVar2 + 0x4c));
  uVar1 = *(undefined4 *)(puVar2 + 0x2c0);
  puVar2 = GetDMScriptRoot();
  FUN_00733828(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x6c),uVar1);
  return;
}


// --- RecordSynchBeginMAP  @00685924  body=33  c=0/2 ---
//   callees: FUN_00733828, GetDMScriptRoot


/* DWS-native: procedure RecordSynchBeginMAP() */

void __stdcall RecordSynchBeginMAP(void)

{
  undefined4 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 0x58);
  puVar2 = GetDMScriptRoot();
  FUN_00733828(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x6c),uVar1);
  return;
}


// --- RecordSynchEnd  @00685948  body=17  c=0/2 ---
//   callees: FUN_00733b68, GetDMScriptRoot


/* DWS-native: procedure RecordSynchEnd() */

void __stdcall RecordSynchEnd(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00733b68(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c));
  return;
}


// --- RecordSynchFloatRegister  @00685b98  body=26  c=0/2 ---
//   callees: FUN_00733d50, GetDMScriptRoot


/* DWS-native: procedure RecordSynchFloatRegister(const index: Integer) */

void __stdcall RecordSynchFloatRegister(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00733d50(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),index);
  return;
}


// --- RecordSynchIntRegister  @00685b7c  body=26  c=0/2 ---
//   callees: FUN_00733e7c, GetDMScriptRoot


/* DWS-native: procedure RecordSynchIntRegister(const index: Integer) */

void __stdcall RecordSynchIntRegister(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00733e7c(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),index);
  return;
}


// --- RecordSynchStackFloatByIndex  @006859d4  body=28  c=0/2 ---
//   callees: FUN_00733c28, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackFloatByIndex(index: Integer) */

void __stdcall RecordSynchStackFloatByIndex(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00733c28(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),index,0);
  return;
}


// --- RecordSynchStackFloatByIndexTestChanges  @006859f0  body=28  c=0/2 ---
//   callees: FUN_00733c28, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackFloatByIndexTestChanges(index: Integer) */

void __stdcall RecordSynchStackFloatByIndexTestChanges(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00733c28(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),index,1);
  return;
}


// --- RecordSynchStackFloatByName  @00685aac  body=50  c=0/3 ---
//   callees: FUN_00733c28, FUN_00865338, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackFloatByName(const name: String) */

void __stdcall RecordSynchStackFloatByName(char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(puVar1 + 0x50) + 0x18),name);
  puVar1 = GetDMScriptRoot();
  FUN_00733c28(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar2,0);
  return;
}


// --- RecordSynchStackFloatByNameTestChanges  @00685ae0  body=50  c=0/3 ---
//   callees: FUN_00733c28, FUN_00865338, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackFloatByNameTestChanges(const name: String) */

void __stdcall RecordSynchStackFloatByNameTestChanges(char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(puVar1 + 0x50) + 0x18),name);
  puVar1 = GetDMScriptRoot();
  FUN_00733c28(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar2,1);
  return;
}


// --- RecordSynchStackIntByIndex  @0068599c  body=28  c=0/2 ---
//   callees: FUN_00733bb4, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackIntByIndex(index: Integer) */

void __stdcall RecordSynchStackIntByIndex(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00733bb4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),index,0);
  return;
}


// --- RecordSynchStackIntByIndexTestChanges  @006859b8  body=28  c=0/2 ---
//   callees: FUN_00733bb4, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackIntByIndexTestChanges(index: Integer) */

void __stdcall RecordSynchStackIntByIndexTestChanges(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00733bb4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),index,1);
  return;
}


// --- RecordSynchStackIntByName  @00685a44  body=50  c=0/3 ---
//   callees: FUN_00733bb4, FUN_00865338, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackIntByName(const name: String) */

void __stdcall RecordSynchStackIntByName(char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(puVar1 + 0x50) + 0x18),name);
  puVar1 = GetDMScriptRoot();
  FUN_00733bb4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar2,0);
  return;
}


// --- RecordSynchStackIntByNameTestChanges  @00685a78  body=50  c=0/3 ---
//   callees: FUN_00733bb4, FUN_00865338, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackIntByNameTestChanges(const name: String) */

void __stdcall RecordSynchStackIntByNameTestChanges(char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(puVar1 + 0x50) + 0x18),name);
  puVar1 = GetDMScriptRoot();
  FUN_00733bb4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar2,1);
  return;
}


// --- RecordSynchStackStringByIndex  @00685a0c  body=28  c=0/2 ---
//   callees: FUN_00733ca0, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackStringByIndex(index: Integer) */

void __stdcall RecordSynchStackStringByIndex(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00733ca0(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),index,0);
  return;
}


// --- RecordSynchStackStringByIndexTestChanges  @00685a28  body=28  c=0/2 ---
//   callees: FUN_00733ca0, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackStringByIndexTestChanges(index: Integer) */

void __stdcall RecordSynchStackStringByIndexTestChanges(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00733ca0(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),index,1);
  return;
}


// --- RecordSynchStackStringByName  @00685b14  body=50  c=0/3 ---
//   callees: FUN_00733ca0, FUN_00865338, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackStringByName(const name: String) */

void __stdcall RecordSynchStackStringByName(char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(puVar1 + 0x50) + 0x18),name);
  puVar1 = GetDMScriptRoot();
  FUN_00733ca0(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar2,0);
  return;
}


// --- RecordSynchStackStringByNameTestChanges  @00685b48  body=50  c=0/3 ---
//   callees: FUN_00733ca0, FUN_00865338, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStackStringByNameTestChanges(const name: String) */

void __stdcall RecordSynchStackStringByNameTestChanges(char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(puVar1 + 0x50) + 0x18),name);
  puVar1 = GetDMScriptRoot();
  FUN_00733ca0(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar2,1);
  return;
}


// --- RecordSynchState  @0068595c  body=64  c=0/3 ---
//   callees: FUN_007340e4, GetDMScriptRoot, _StateMachine_GetStateByName


/* DWS-native: procedure RecordSynchState(const name: String) */

void __stdcall RecordSynchState(char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  if (name == (char *)0x0) {
    puVar1 = GetDMScriptRoot();
    uVar2 = *(undefined4 *)(*(int *)(puVar1 + 0x50) + 0xc);
  }
  else {
    puVar1 = GetDMScriptRoot();
    uVar2 = _StateMachine_GetStateByName(*(undefined4 *)(puVar1 + 0x50),name);
  }
  puVar1 = GetDMScriptRoot();
  FUN_007340e4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),uVar2);
  return;
}


// --- RecordSynchStringRegister  @00685bb4  body=26  c=0/2 ---
//   callees: FUN_00733fb0, GetDMScriptRoot


/* DWS-native: procedure RecordSynchStringRegister(const index: Integer) */

void __stdcall RecordSynchStringRegister(int index)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00733fb0(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x6c),index);
  return;
}


// --- SetRecordEnabled  @006857dc  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetRecordEnabled(const val: Boolean) */

void __stdcall SetRecordEnabled(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x130) = val;
  return;
}


// --- SetRecordGroupEnabled  @0068583c  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetRecordGroupEnabled(const val: Boolean) */

void __stdcall SetRecordGroupEnabled(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x131) = val;
  return;
}


// --- SetRecordInitializeEnabled  @0068580c  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetRecordInitializeEnabled(const val: Boolean) */

void __stdcall SetRecordInitializeEnabled(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x132) = val;
  return;
}



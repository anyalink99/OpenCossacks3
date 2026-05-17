// =============================================================== //
// Bucket: record
// Functions: 69
// =============================================================== //
//
// Table of contents:
//   ClearRecordManager                                           @ 006aee7c  body=23, callers=0
//   GetRecordEnabled                                             @ 006857c8  body=18, callers=0
//   GetRecordGroupEnabled                                        @ 00685828  body=18, callers=0
//   GetRecordInitializeEnabled                                   @ 006857f8  body=18, callers=0
//   GetRecordManagerGameMode                                     @ 00684100  body=19, callers=0
//   RecordCustomBegin                                            @ 00685c38  body=51, callers=0
//   RecordCustomBeginGUI                                         @ 00685d74  body=73, callers=0
//   RecordCustomBeginMap                                         @ 00685dc0  body=63, callers=0
//   RecordCustomBeginReadBitFields                               @ 00686128  body=46, callers=0
//   RecordCustomBeginStateMachine                                @ 00685d34  body=62, callers=0
//   RecordCustomBeginTagObject                                   @ 00685c6c  body=198, callers=0
//   RecordCustomEnd                                              @ 00685e00  body=17, callers=0
//   RecordCustomEndReadBitFields                                 @ 00686188  body=46, callers=0
//   RecordCustomGetReadPackageSize                               @ 00686420  body=46, callers=0
//   RecordCustomGetWritePackageSize                              @ 00686450  body=46, callers=0
//   RecordCustomReadBit                                          @ 00686158  body=46, callers=0
//   RecordCustomReadBoolean                                      @ 00686330  body=46, callers=0
//   RecordCustomReadBuffer                                       @ 006863e4  body=59, callers=0
//   RecordCustomReadByte                                         @ 00686300  body=46, callers=0
//   RecordCustomReadFloat                                        @ 00686360  body=59, callers=0
//   RecordCustomReadInt24                                        @ 00686270  body=46, callers=0
//   RecordCustomReadInteger                                      @ 00686240  body=46, callers=0
//   RecordCustomReadPackedFloat                                  @ 0068639c  body=71, callers=0
//   RecordCustomReadShortString                                  @ 006861fc  body=65, callers=0
//   RecordCustomReadSmallInt                                     @ 006862a0  body=46, callers=0
//   RecordCustomReadString                                       @ 006861b8  body=65, callers=0
//   RecordCustomReadWord                                         @ 006862d0  body=46, callers=0
//   RecordCustomWriteBeginBitFields                              @ 00685e14  body=46, callers=0
//   RecordCustomWriteBit                                         @ 00685e44  body=56, callers=0
//   RecordCustomWriteBoolean                                     @ 0068603c  body=56, callers=0
//   RecordCustomWriteBuffer                                      @ 006860ec  body=59, callers=0
//   RecordCustomWriteByte                                        @ 00686004  body=56, callers=0
//   RecordCustomWriteEndBitFields                                @ 00685e7c  body=46, callers=0
//   RecordCustomWriteFloat                                       @ 00686074  body=56, callers=0
//   RecordCustomWriteInt24                                       @ 00685f54  body=56, callers=0
//   RecordCustomWriteInteger                                     @ 00685f1c  body=56, callers=0
//   RecordCustomWritePackedFloat                                 @ 006860ac  body=62, callers=0
//   RecordCustomWriteShortString                                 @ 00685ee4  body=56, callers=0
//   RecordCustomWriteSmallInt                                    @ 00685f8c  body=57, callers=0
//   RecordCustomWriteString                                      @ 00685eac  body=56, callers=0
//   RecordCustomWriteWord                                        @ 00685fc8  body=57, callers=0
//   RecordPackagesCount                                          @ 00686610  body=21, callers=0
//   RecordPackagesCursor                                         @ 00686628  body=18, callers=0
//   RecordPackagesSize                                           @ 0068663c  body=61, callers=0
//   RecordPackagesTotalSize                                      @ 0068667c  body=17, callers=0
//   RecordSynchBegin                                             @ 00685858  body=27, callers=0
//   RecordSynchBeginByHandle                                     @ 00685874  body=135, callers=0
//   RecordSynchBeginGUI                                          @ 006858fc  body=38, callers=0
//   RecordSynchBeginMAP                                          @ 00685924  body=33, callers=0
//   RecordSynchEnd                                               @ 00685948  body=17, callers=0
//   RecordSynchFloatRegister                                     @ 00685b98  body=26, callers=0
//   RecordSynchIntRegister                                       @ 00685b7c  body=26, callers=0
//   RecordSynchStackFloatByIndex                                 @ 006859d4  body=28, callers=0
//   RecordSynchStackFloatByIndexTestChanges                      @ 006859f0  body=28, callers=0
//   RecordSynchStackFloatByName                                  @ 00685aac  body=50, callers=0
//   RecordSynchStackFloatByNameTestChanges                       @ 00685ae0  body=50, callers=0
//   RecordSynchStackIntByIndex                                   @ 0068599c  body=28, callers=0
//   RecordSynchStackIntByIndexTestChanges                        @ 006859b8  body=28, callers=0
//   RecordSynchStackIntByName                                    @ 00685a44  body=50, callers=0
//   RecordSynchStackIntByNameTestChanges                         @ 00685a78  body=50, callers=0
//   RecordSynchStackStringByIndex                                @ 00685a0c  body=28, callers=0
//   RecordSynchStackStringByIndexTestChanges                     @ 00685a28  body=28, callers=0
//   RecordSynchStackStringByName                                 @ 00685b14  body=50, callers=0
//   RecordSynchStackStringByNameTestChanges                      @ 00685b48  body=50, callers=0
//   RecordSynchState                                             @ 0068595c  body=64, callers=0
//   RecordSynchStringRegister                                    @ 00685bb4  body=26, callers=0
//   SetRecordEnabled                                             @ 006857dc  body=27, callers=0
//   SetRecordGroupEnabled                                        @ 0068583c  body=27, callers=0
//   SetRecordInitializeEnabled                                   @ 0068580c  body=27, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006aee7c
// name:      ClearRecordManager
// signature: DWS-native: procedure ClearRecordManager
// body_size: 23
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearRecordManager */

void __stdcall ClearRecordManager(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xfc) + 0x4c))();
  return;
}


// ====================================================================== //
// addr:      006857c8
// name:      GetRecordEnabled
// signature: DWS-native: function GetRecordEnabled: Boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetRecordEnabled: Boolean */

bool __stdcall GetRecordEnabled(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x130);
}


// ====================================================================== //
// addr:      00685828
// name:      GetRecordGroupEnabled
// signature: DWS-native: function GetRecordGroupEnabled: Boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetRecordGroupEnabled: Boolean */

bool __stdcall GetRecordGroupEnabled(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x131);
}


// ====================================================================== //
// addr:      006857f8
// name:      GetRecordInitializeEnabled
// signature: DWS-native: function GetRecordInitializeEnabled: Boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetRecordInitializeEnabled: Boolean */

bool __stdcall GetRecordInitializeEnabled(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x132);
}


// ====================================================================== //
// addr:      00684100
// name:      GetRecordManagerGameMode
// signature: DWS-native: function GetRecordManagerGameMode: Integer
// body_size: 19
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetRecordManagerGameMode: Integer */

int __stdcall GetRecordManagerGameMode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (uint)*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xf1);
}


// ====================================================================== //
// addr:      00685c38
// name:      RecordCustomBegin
// signature: DWS-native: function RecordCustomBegin(const state: String): Boolean
// body_size: 51
// callers (0): (none)
// callees (3): FUN_00733590, FUN_00863c3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomBegin(const state: String): Boolean */

bool __stdcall RecordCustomBegin(char *state)

{
  undefined4 uVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  iVar3 = GetDMScriptRoot();
  uVar4 = FUN_00863c3c(*(undefined4 *)(iVar3 + 0x50),state);
  iVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(iVar3 + 0x50);
  iVar3 = GetDMScriptRoot();
  uVar2 = FUN_00733590(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),uVar1,uVar4);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      00685d74
// name:      RecordCustomBeginGUI
// signature: DWS-native: function RecordCustomBeginGUI(const state: String): Boolean
// body_size: 73
// callers (0): (none)
// callees (4): FUN_00710248, FUN_00733590, FUN_00863c3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomBeginGUI(const state: String): Boolean */

bool __stdcall RecordCustomBeginGUI(char *state)

{
  undefined4 uVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  iVar3 = GetDMScriptRoot();
  iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
  uVar4 = FUN_00863c3c(*(undefined4 *)(iVar3 + 0x2c0),state);
  iVar3 = GetDMScriptRoot();
  iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
  uVar1 = *(undefined4 *)(iVar3 + 0x2c0);
  iVar3 = GetDMScriptRoot();
  uVar2 = FUN_00733590(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),uVar1,uVar4);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      00685dc0
// name:      RecordCustomBeginMap
// signature: DWS-native: function RecordCustomBeginMap(const state: String): Boolean
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00733590, FUN_00863c3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomBeginMap(const state: String): Boolean */

bool __stdcall RecordCustomBeginMap(char *state)

{
  undefined4 uVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  iVar3 = GetDMScriptRoot();
  uVar4 = FUN_00863c3c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 0x58),state);
  iVar3 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 0x58);
  iVar3 = GetDMScriptRoot();
  uVar2 = FUN_00733590(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),uVar1,uVar4);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      00686128
// name:      RecordCustomBeginReadBitFields
// signature: DWS-native: function RecordCustomBeginReadBitFields: Boolean
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b3e6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomBeginReadBitFields: Boolean */

bool __stdcall RecordCustomBeginReadBitFields(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b3e6c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128));
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      00685d34
// name:      RecordCustomBeginStateMachine
// signature: DWS-native: function RecordCustomBeginStateMachine(const smhnd: Integer; const state: String): Boolean
// body_size: 62
// callers (0): (none)
// callees (4): FUN_00706000, FUN_00733590, FUN_00863c3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomBeginStateMachine(const smhnd: Integer; const state: String):
   Boolean */

bool __stdcall RecordCustomBeginStateMachine(int smhnd,char *state)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706000(uVar2,smhnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar2 = FUN_00863c3c(iVar3,state);
    iVar4 = GetDMScriptRoot();
    uVar1 = FUN_00733590(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x6c),iVar3,uVar2);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00685c6c
// name:      RecordCustomBeginTagObject
// signature: DWS-native: function RecordCustomBeginTagObject(const taghnd: Integer; const state: String): Boolean
// body_size: 198
// callers (0): (none)
// callees (7): FUN_00706090, FUN_007060d8, FUN_00706180, FUN_00733590, FUN_007c32ec, FUN_00863c3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomBeginTagObject(const taghnd: Integer; const state: String):
   Boolean */

bool __stdcall RecordCustomBeginTagObject(int taghnd,char *state)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 in_ECX;
  undefined1 local_5;
  
  local_5 = (undefined1)((uint)in_ECX >> 0x18);
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,taghnd);
  if (iVar2 == 0) {
    uVar1 = GetDMScriptRoot();
    iVar2 = FUN_00706090(uVar1,taghnd);
    if (iVar2 == 0) {
      uVar1 = GetDMScriptRoot();
      iVar2 = FUN_00706180(uVar1,taghnd);
      if (iVar2 == 0) {
        local_5 = 0;
      }
      else {
        uVar1 = *(undefined4 *)(iVar2 + 0x24);
        uVar3 = FUN_00863c3c(uVar1,state);
        iVar2 = GetDMScriptRoot();
        FUN_00733590(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),uVar1,uVar3);
      }
    }
    else {
      uVar1 = FUN_007c32ec(iVar2);
      uVar1 = FUN_00863c3c(uVar1,state);
      uVar3 = FUN_007c32ec(iVar2);
      iVar2 = GetDMScriptRoot();
      FUN_00733590(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),uVar3,uVar1);
    }
  }
  else {
    uVar1 = *(undefined4 *)(iVar2 + 0x18);
    uVar3 = FUN_00863c3c(uVar1,state);
    iVar2 = GetDMScriptRoot();
    local_5 = FUN_00733590(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),uVar1,uVar3);
  }
  return (bool)local_5;
}


// ====================================================================== //
// addr:      00685e00
// name:      RecordCustomEnd
// signature: DWS-native: procedure RecordCustomEnd
// body_size: 17
// callers (0): (none)
// callees (2): FUN_007337dc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordCustomEnd */

void __stdcall RecordCustomEnd(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007337dc(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00686188
// name:      RecordCustomEndReadBitFields
// signature: DWS-native: function RecordCustomEndReadBitFields: Boolean
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b3e78, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomEndReadBitFields: Boolean */

bool __stdcall RecordCustomEndReadBitFields(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b3e78(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128));
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      00686420
// name:      RecordCustomGetReadPackageSize
// signature: DWS-native: function RecordCustomGetReadPackageSize: Integer
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b3e30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomGetReadPackageSize: Integer */

int __stdcall RecordCustomGetReadPackageSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005b3e30(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      00686450
// name:      RecordCustomGetWritePackageSize
// signature: DWS-native: function RecordCustomGetWritePackageSize: Integer
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b3e30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomGetWritePackageSize: Integer */

int __stdcall RecordCustomGetWritePackageSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x118) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005b3e30(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x118));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      00686158
// name:      RecordCustomReadBit
// signature: DWS-native: function RecordCustomReadBit: Boolean
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b40e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadBit: Boolean */

bool __stdcall RecordCustomReadBit(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b40e4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128));
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      00686330
// name:      RecordCustomReadBoolean
// signature: DWS-native: function RecordCustomReadBoolean: Boolean
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b40a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadBoolean: Boolean */

bool __stdcall RecordCustomReadBoolean(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b40a8(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128));
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006863e4
// name:      RecordCustomReadBuffer
// signature: DWS-native: function RecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean
// body_size: 59
// callers (0): (none)
// callees (2): FUN_005b3e84, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean
    */

bool __stdcall RecordCustomReadBuffer(undefined **buff,int buffsize)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b3e84(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128),buff,
                         buffsize);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00686300
// name:      RecordCustomReadByte
// signature: DWS-native: function RecordCustomReadByte: Byte
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b40bc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadByte: Byte */

byte __stdcall RecordCustomReadByte(void)

{
  byte bVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    iVar2 = GetDMScriptRoot();
    bVar1 = FUN_005b40bc(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128));
    return bVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      00686360
// name:      RecordCustomReadFloat
// signature: DWS-native: function RecordCustomReadFloat: Float
// body_size: 59
// callers (0): (none)
// callees (2): FUN_005b4148, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadFloat: Float */

float __stdcall RecordCustomReadFloat(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128) == 0) {
    fVar2 = 0.0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_005b4148(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128));
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00686270
// name:      RecordCustomReadInt24
// signature: DWS-native: function RecordCustomReadInt24: Integer
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b4170, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadInt24: Integer */

int __stdcall RecordCustomReadInt24(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005b4170(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      00686240
// name:      RecordCustomReadInteger
// signature: DWS-native: function RecordCustomReadInteger: Integer
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b415c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadInteger: Integer */

int __stdcall RecordCustomReadInteger(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005b415c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      0068639c
// name:      RecordCustomReadPackedFloat
// signature: DWS-native: function RecordCustomReadPackedFloat(const minfloat, maxfloat: Float): Float
// body_size: 71
// callers (0): (none)
// callees (2): FUN_005b40f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadPackedFloat(const minfloat, maxfloat: Float): Float */

float __stdcall RecordCustomReadPackedFloat(float minfloat,float maxfloat)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128) == 0) {
    fVar2 = 0.0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_005b40f4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128));
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006861fc
// name:      RecordCustomReadShortString
// signature: DWS-native: function RecordCustomReadShortString: String
// body_size: 65
// callers (0): (none)
// callees (3): FUN_00405400, FUN_005b419c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadShortString: String */

char * __stdcall RecordCustomReadShortString(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_005b419c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006862a0
// name:      RecordCustomReadSmallInt
// signature: DWS-native: function RecordCustomReadSmallInt: Smallint
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b4180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadSmallInt: Smallint */

int __stdcall RecordCustomReadSmallInt(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_005b4180(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006861b8
// name:      RecordCustomReadString
// signature: DWS-native: function RecordCustomReadString: String
// body_size: 65
// callers (0): (none)
// callees (3): FUN_00405400, FUN_005b4194, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadString: String */

char * __stdcall RecordCustomReadString(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_005b4194(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x128),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006862d0
// name:      RecordCustomReadWord
// signature: DWS-native: function RecordCustomReadWord: Word
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b41a4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomReadWord: Word */

ushort __stdcall RecordCustomReadWord(void)

{
  ushort uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b41a4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x128));
    return uVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      00685e14
// name:      RecordCustomWriteBeginBitFields
// signature: DWS-native: function RecordCustomWriteBeginBitFields: Boolean
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b4568, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteBeginBitFields: Boolean */

bool __stdcall RecordCustomWriteBeginBitFields(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b4568(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118));
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      00685e44
// name:      RecordCustomWriteBit
// signature: DWS-native: function RecordCustomWriteBit(const value: Boolean): Boolean
// body_size: 56
// callers (0): (none)
// callees (2): FUN_005b4874, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteBit(const value: Boolean): Boolean */

bool __stdcall RecordCustomWriteBit(bool value)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b4874(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0068603c
// name:      RecordCustomWriteBoolean
// signature: DWS-native: function RecordCustomWriteBoolean(const value: Boolean): Boolean
// body_size: 56
// callers (0): (none)
// callees (2): FUN_005b4760, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteBoolean(const value: Boolean): Boolean */

bool __stdcall RecordCustomWriteBoolean(bool value)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b4760(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006860ec
// name:      RecordCustomWriteBuffer
// signature: DWS-native: function RecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean
// body_size: 59
// callers (0): (none)
// callees (2): FUN_005b4620, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean
    */

bool __stdcall RecordCustomWriteBuffer(undefined **buff,int buffsize)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b4620(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),buff,
                         buffsize);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00686004
// name:      RecordCustomWriteByte
// signature: DWS-native: function RecordCustomWriteByte(const value: Byte): Boolean
// body_size: 56
// callers (0): (none)
// callees (2): FUN_005b4838, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteByte(const value: Byte): Boolean */

bool __stdcall RecordCustomWriteByte(byte value)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b4838(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00685e7c
// name:      RecordCustomWriteEndBitFields
// signature: DWS-native: function RecordCustomWriteEndBitFields: Boolean
// body_size: 46
// callers (0): (none)
// callees (2): FUN_005b4574, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteEndBitFields: Boolean */

bool __stdcall RecordCustomWriteEndBitFields(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b4574(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118));
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      00686074
// name:      RecordCustomWriteFloat
// signature: DWS-native: function RecordCustomWriteFloat(const value: Float): Boolean
// body_size: 56
// callers (0): (none)
// callees (2): FUN_005b468c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteFloat(const value: Float): Boolean */

bool __stdcall RecordCustomWriteFloat(float value)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b468c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),
                         extraout_EDX,extraout_ECX,value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00685f54
// name:      RecordCustomWriteInt24
// signature: DWS-native: function RecordCustomWriteInt24(const value: Integer): Boolean
// body_size: 56
// callers (0): (none)
// callees (2): FUN_005b4788, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteInt24(const value: Integer): Boolean */

bool __stdcall RecordCustomWriteInt24(int value)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b4788(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00685f1c
// name:      RecordCustomWriteInteger
// signature: DWS-native: function RecordCustomWriteInteger(const value: Integer): Boolean
// body_size: 56
// callers (0): (none)
// callees (2): FUN_005b4774, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteInteger(const value: Integer): Boolean */

bool __stdcall RecordCustomWriteInteger(int value)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b4774(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006860ac
// name:      RecordCustomWritePackedFloat
// signature: DWS-native: function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Float): Boolean
// body_size: 62
// callers (0): (none)
// callees (2): FUN_005b46e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Float):
   Boolean */

bool __stdcall RecordCustomWritePackedFloat(float value,float minfloat,float maxfloat)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b46e0(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),
                         extraout_EDX,extraout_ECX,maxfloat,minfloat,value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00685ee4
// name:      RecordCustomWriteShortString
// signature: DWS-native: function RecordCustomWriteShortString(const value: String): Boolean
// body_size: 56
// callers (0): (none)
// callees (2): FUN_005b47f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteShortString(const value: String): Boolean */

bool __stdcall RecordCustomWriteShortString(char *value)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b47f4(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00685f8c
// name:      RecordCustomWriteSmallInt
// signature: DWS-native: function RecordCustomWriteSmallInt(const value: SmallInt): Boolean
// body_size: 57
// callers (0): (none)
// callees (2): FUN_005b479c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteSmallInt(const value: SmallInt): Boolean */

bool __stdcall RecordCustomWriteSmallInt(int value)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b479c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),
                         (undefined2)value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00685eac
// name:      RecordCustomWriteString
// signature: DWS-native: function RecordCustomWriteString(const value: String): Boolean
// body_size: 56
// callers (0): (none)
// callees (2): FUN_005b47b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteString(const value: String): Boolean */

bool __stdcall RecordCustomWriteString(char *value)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b47b0(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00685fc8
// name:      RecordCustomWriteWord
// signature: DWS-native: function RecordCustomWriteWord(const value: Word): Boolean
// body_size: 57
// callers (0): (none)
// callees (2): FUN_005b4860, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordCustomWriteWord(const value: Word): Boolean */

bool __stdcall RecordCustomWriteWord(ushort value)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b4860(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x118),value);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00686610
// name:      RecordPackagesCount
// signature: DWS-native: function RecordPackagesCount: Integer
// body_size: 21
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordPackagesCount: Integer */

int __stdcall RecordPackagesCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0xfc) + 0xc);
}


// ====================================================================== //
// addr:      00686628
// name:      RecordPackagesCursor
// signature: DWS-native: function RecordPackagesCursor: Integer
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordPackagesCursor: Integer */

int __stdcall RecordPackagesCursor(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x100);
}


// ====================================================================== //
// addr:      0068663c
// name:      RecordPackagesSize
// signature: DWS-native: function RecordPackagesSize(cursor: Integer): Integer
// body_size: 61
// callers (0): (none)
// callees (3): FUN_005b3e30, FUN_00736774, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordPackagesSize(cursor: Integer): Integer */

int __stdcall RecordPackagesSize(int cursor)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00736774(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),cursor);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    FUN_00736774(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),cursor);
    iVar1 = FUN_005b3e30();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      0068667c
// name:      RecordPackagesTotalSize
// signature: DWS-native: function RecordPackagesTotalSize: Integer
// body_size: 17
// callers (0): (none)
// callees (2): FUN_007367a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function RecordPackagesTotalSize: Integer */

int __stdcall RecordPackagesTotalSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007367a0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return iVar1;
}


// ====================================================================== //
// addr:      00685858
// name:      RecordSynchBegin
// signature: DWS-native: procedure RecordSynchBegin()
// body_size: 27
// callers (0): (none)
// callees (2): FUN_00733828, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchBegin() */

void __stdcall RecordSynchBegin(void)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(iVar2 + 0x50);
  iVar2 = GetDMScriptRoot();
  FUN_00733828(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),uVar1);
  return;
}


// ====================================================================== //
// addr:      00685874
// name:      RecordSynchBeginByHandle
// signature: DWS-native: procedure RecordSynchBeginByHandle(handle: Integer)
// body_size: 135
// callers (0): (none)
// callees (6): FUN_00706090, FUN_007060d8, FUN_00706180, FUN_00733828, FUN_007c32ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchBeginByHandle(handle: Integer) */

void __stdcall RecordSynchBeginByHandle(int handle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,handle);
  if (iVar2 == 0) {
    uVar1 = GetDMScriptRoot();
    iVar2 = FUN_00706090(uVar1,handle);
    if (iVar2 == 0) {
      uVar1 = GetDMScriptRoot();
      iVar2 = FUN_00706180(uVar1,handle);
      if (iVar2 != 0) {
        iVar3 = GetDMScriptRoot();
        FUN_00733828(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),*(undefined4 *)(iVar2 + 0x24));
      }
    }
    else {
      uVar1 = FUN_007c32ec(iVar2);
      iVar2 = GetDMScriptRoot();
      FUN_00733828(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),uVar1);
    }
  }
  else {
    iVar3 = GetDMScriptRoot();
    FUN_00733828(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x6c),*(undefined4 *)(iVar2 + 0x18));
  }
  return;
}


// ====================================================================== //
// addr:      006858fc
// name:      RecordSynchBeginGUI
// signature: DWS-native: procedure RecordSynchBeginGUI()
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00733828, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchBeginGUI() */

void __stdcall RecordSynchBeginGUI(void)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = *(undefined4 *)(iVar2 + 0x2c0);
  iVar2 = GetDMScriptRoot();
  FUN_00733828(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),uVar1);
  return;
}


// ====================================================================== //
// addr:      00685924
// name:      RecordSynchBeginMAP
// signature: DWS-native: procedure RecordSynchBeginMAP()
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00733828, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchBeginMAP() */

void __stdcall RecordSynchBeginMAP(void)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x58);
  iVar2 = GetDMScriptRoot();
  FUN_00733828(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x6c),uVar1);
  return;
}


// ====================================================================== //
// addr:      00685948
// name:      RecordSynchEnd
// signature: DWS-native: procedure RecordSynchEnd()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00733b68, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchEnd() */

void __stdcall RecordSynchEnd(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00733b68(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c));
  return;
}


// ====================================================================== //
// addr:      00685b98
// name:      RecordSynchFloatRegister
// signature: DWS-native: procedure RecordSynchFloatRegister(const index: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00733d50, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchFloatRegister(const index: Integer) */

void __stdcall RecordSynchFloatRegister(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00733d50(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),index);
  return;
}


// ====================================================================== //
// addr:      00685b7c
// name:      RecordSynchIntRegister
// signature: DWS-native: procedure RecordSynchIntRegister(const index: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00733e7c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchIntRegister(const index: Integer) */

void __stdcall RecordSynchIntRegister(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00733e7c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),index);
  return;
}


// ====================================================================== //
// addr:      006859d4
// name:      RecordSynchStackFloatByIndex
// signature: DWS-native: procedure RecordSynchStackFloatByIndex(index: Integer)
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00733c28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackFloatByIndex(index: Integer) */

void __stdcall RecordSynchStackFloatByIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00733c28(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),index,0);
  return;
}


// ====================================================================== //
// addr:      006859f0
// name:      RecordSynchStackFloatByIndexTestChanges
// signature: DWS-native: procedure RecordSynchStackFloatByIndexTestChanges(index: Integer)
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00733c28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackFloatByIndexTestChanges(index: Integer) */

void __stdcall RecordSynchStackFloatByIndexTestChanges(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00733c28(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),index,1);
  return;
}


// ====================================================================== //
// addr:      00685aac
// name:      RecordSynchStackFloatByName
// signature: DWS-native: procedure RecordSynchStackFloatByName(const name: String)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_00733c28, FUN_00865338, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackFloatByName(const name: String) */

void __stdcall RecordSynchStackFloatByName(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18),name);
  iVar1 = GetDMScriptRoot();
  FUN_00733c28(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),uVar2,0);
  return;
}


// ====================================================================== //
// addr:      00685ae0
// name:      RecordSynchStackFloatByNameTestChanges
// signature: DWS-native: procedure RecordSynchStackFloatByNameTestChanges(const name: String)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_00733c28, FUN_00865338, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackFloatByNameTestChanges(const name: String) */

void __stdcall RecordSynchStackFloatByNameTestChanges(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18),name);
  iVar1 = GetDMScriptRoot();
  FUN_00733c28(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),uVar2,1);
  return;
}


// ====================================================================== //
// addr:      0068599c
// name:      RecordSynchStackIntByIndex
// signature: DWS-native: procedure RecordSynchStackIntByIndex(index: Integer)
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00733bb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackIntByIndex(index: Integer) */

void __stdcall RecordSynchStackIntByIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00733bb4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),index,0);
  return;
}


// ====================================================================== //
// addr:      006859b8
// name:      RecordSynchStackIntByIndexTestChanges
// signature: DWS-native: procedure RecordSynchStackIntByIndexTestChanges(index: Integer)
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00733bb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackIntByIndexTestChanges(index: Integer) */

void __stdcall RecordSynchStackIntByIndexTestChanges(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00733bb4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),index,1);
  return;
}


// ====================================================================== //
// addr:      00685a44
// name:      RecordSynchStackIntByName
// signature: DWS-native: procedure RecordSynchStackIntByName(const name: String)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_00733bb4, FUN_00865338, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackIntByName(const name: String) */

void __stdcall RecordSynchStackIntByName(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18),name);
  iVar1 = GetDMScriptRoot();
  FUN_00733bb4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),uVar2,0);
  return;
}


// ====================================================================== //
// addr:      00685a78
// name:      RecordSynchStackIntByNameTestChanges
// signature: DWS-native: procedure RecordSynchStackIntByNameTestChanges(const name: String)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_00733bb4, FUN_00865338, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackIntByNameTestChanges(const name: String) */

void __stdcall RecordSynchStackIntByNameTestChanges(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18),name);
  iVar1 = GetDMScriptRoot();
  FUN_00733bb4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),uVar2,1);
  return;
}


// ====================================================================== //
// addr:      00685a0c
// name:      RecordSynchStackStringByIndex
// signature: DWS-native: procedure RecordSynchStackStringByIndex(index: Integer)
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00733ca0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackStringByIndex(index: Integer) */

void __stdcall RecordSynchStackStringByIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00733ca0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),index,0);
  return;
}


// ====================================================================== //
// addr:      00685a28
// name:      RecordSynchStackStringByIndexTestChanges
// signature: DWS-native: procedure RecordSynchStackStringByIndexTestChanges(index: Integer)
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00733ca0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackStringByIndexTestChanges(index: Integer) */

void __stdcall RecordSynchStackStringByIndexTestChanges(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00733ca0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),index,1);
  return;
}


// ====================================================================== //
// addr:      00685b14
// name:      RecordSynchStackStringByName
// signature: DWS-native: procedure RecordSynchStackStringByName(const name: String)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_00733ca0, FUN_00865338, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackStringByName(const name: String) */

void __stdcall RecordSynchStackStringByName(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18),name);
  iVar1 = GetDMScriptRoot();
  FUN_00733ca0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),uVar2,0);
  return;
}


// ====================================================================== //
// addr:      00685b48
// name:      RecordSynchStackStringByNameTestChanges
// signature: DWS-native: procedure RecordSynchStackStringByNameTestChanges(const name: String)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_00733ca0, FUN_00865338, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStackStringByNameTestChanges(const name: String) */

void __stdcall RecordSynchStackStringByNameTestChanges(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00865338(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18),name);
  iVar1 = GetDMScriptRoot();
  FUN_00733ca0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),uVar2,1);
  return;
}


// ====================================================================== //
// addr:      0068595c
// name:      RecordSynchState
// signature: DWS-native: procedure RecordSynchState(const name: String)
// body_size: 64
// callers (0): (none)
// callees (3): FUN_007340e4, FUN_00863c3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchState(const name: String) */

void __stdcall RecordSynchState(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  if (name == (char *)0x0) {
    iVar1 = GetDMScriptRoot();
    uVar2 = *(undefined4 *)(*(int *)(iVar1 + 0x50) + 0xc);
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00863c3c(*(undefined4 *)(iVar1 + 0x50),name);
  }
  iVar1 = GetDMScriptRoot();
  FUN_007340e4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),uVar2);
  return;
}


// ====================================================================== //
// addr:      00685bb4
// name:      RecordSynchStringRegister
// signature: DWS-native: procedure RecordSynchStringRegister(const index: Integer)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00733fb0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure RecordSynchStringRegister(const index: Integer) */

void __stdcall RecordSynchStringRegister(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00733fb0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x6c),index);
  return;
}


// ====================================================================== //
// addr:      006857dc
// name:      SetRecordEnabled
// signature: DWS-native: procedure SetRecordEnabled(const val: Boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetRecordEnabled(const val: Boolean) */

void __stdcall SetRecordEnabled(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x130) = val;
  return;
}


// ====================================================================== //
// addr:      0068583c
// name:      SetRecordGroupEnabled
// signature: DWS-native: procedure SetRecordGroupEnabled(const val: Boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetRecordGroupEnabled(const val: Boolean) */

void __stdcall SetRecordGroupEnabled(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x131) = val;
  return;
}


// ====================================================================== //
// addr:      0068580c
// name:      SetRecordInitializeEnabled
// signature: DWS-native: procedure SetRecordInitializeEnabled(const val: Boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetRecordInitializeEnabled(const val: Boolean) */

void __stdcall SetRecordInitializeEnabled(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x6c) + 0x132) = val;
  return;
}



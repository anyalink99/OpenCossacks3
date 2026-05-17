// =============================================================== //
// Bucket: current
// Functions: 33
// =============================================================== //
//
// Table of contents:
//   CurrentState                                                 @ 006c3124  body=56, callers=0
//   CurrentStateOwner                                            @ 006c3100  body=34, callers=0
//   GetCurrentAIRegionHandle                                     @ 006aef28  body=33, callers=0
//   GetCurrentAIRegionIncludeEvent                               @ 006a92ec  body=33, callers=0
//   GetCurrentAIRegionName                                       @ 006a92b0  body=60, callers=0
//   GetCurrentColorTableIndex                                    @ 00603978  body=20, callers=0
//   GetCurrentGameMapType                                        @ 006ae9bc  body=16, callers=0
//   GetCurrentHDRIndex                                           @ 006af940  body=26, callers=0
//   GetCurrentMapFileName                                        @ 006ac3a4  body=80, callers=0
//   GetCurrentMouseWorldCoord                                    @ 006787e4  body=67, callers=0
//   GetCurrentPHDRIndex                                          @ 006af984  body=26, callers=0
//   GetCurrentPlayerName                                         @ 00694e68  body=55, callers=0
//   GetCurrentResolutionMode                                     @ 006aede4  body=21, callers=0
//   GetCurrentStateFileName                                      @ 006c538c  body=87, callers=0
//   GetCurrentStateHandle                                        @ 006c5344  body=12, callers=0
//   GetCurrentStateIndex                                         @ 006c5380  body=12, callers=0
//   GetCurrentStateIsUsedFile                                    @ 006c5400  body=34, callers=0
//   GetCurrentStateMachineFileName                               @ 006c53e4  body=26, callers=0
//   GetCurrentStateMachineHandle                                 @ 006c3fd4  body=9, callers=0
//   GetCurrentStateName                                          @ 006c5350  body=47, callers=0
//   GetCurrentStateUsedFileName                                  @ 006c5424  body=56, callers=0
//   GetCurrentTime                                               @ 006ac754  body=35, callers=0
//   GetCurrentWaterIndex                                         @ 00603c34  body=34, callers=0
//   GetCurrentWaterName                                          @ 00603bd4  body=53, callers=0
//   GetCurrentWaterOffset                                        @ 006039a4  body=29, callers=0
//   SetCurrentColorTableIndex                                    @ 00603958  body=31, callers=0
//   SetCurrentGameMapType                                        @ 006ae9cc  body=24, callers=0
//   SetCurrentHDRIndex                                           @ 006af918  body=37, callers=0
//   SetCurrentPHDRIndex                                          @ 006af95c  body=37, callers=0
//   SetCurrentScenarioIndex                                      @ 006acb60  body=42, callers=0
//   SetCurrentScenarioName                                       @ 006acb34  body=42, callers=0
//   SetCurrentWaterIndex                                         @ 00603c0c  body=40, callers=0
//   SetCurrentWaterName                                          @ 00603bac  body=40, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006c3124
// name:      CurrentState
// signature: DWS-native: function CurrentState(): String
// body_size: 56
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CurrentState(): String */

char * __stdcall CurrentState(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar1 + 0x50) + 8) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                  *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x50) + 8) + 8));
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006c3100
// name:      CurrentStateOwner
// signature: DWS-native: function CurrentStateOwner(): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_008647a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CurrentStateOwner(): Integer */

int __stdcall CurrentStateOwner(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar1 + 0x50) + 8) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008647a0(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 8));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006aef28
// name:      GetCurrentAIRegionHandle
// signature: DWS-native: function GetCurrentAIRegionHandle: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00705de0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentAIRegionHandle: Integer) */

int __stdcall GetCurrentAIRegionHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705de0();
  if (*(int *)(iVar1 + 0x44) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705de0();
    return *(int *)(iVar1 + 0x44);
  }
  return 0;
}


// ====================================================================== //
// addr:      006a92ec
// name:      GetCurrentAIRegionIncludeEvent
// signature: DWS-native: function GetCurrentAIRegionIncludeEvent:Boolean
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00705de0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentAIRegionIncludeEvent:Boolean */

bool __stdcall GetCurrentAIRegionIncludeEvent(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705de0();
  if (*(int *)(iVar1 + 0x44) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705de0();
    return (bool)*(undefined1 *)(iVar1 + 0x48);
  }
  return false;
}


// ====================================================================== //
// addr:      006a92b0
// name:      GetCurrentAIRegionName
// signature: DWS-native: function GetCurrentAIRegionName:String
// body_size: 60
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705de0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentAIRegionName:String */

char * __stdcall GetCurrentAIRegionName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705de0();
  if (*(int *)(iVar1 + 0x44) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar1 = FUN_00705de0();
    pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar1 + 0x44) + 0xc));
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      00603978
// name:      GetCurrentColorTableIndex
// signature: DWS-native: function GetCurrentColorTableIndex : Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentColorTableIndex : Integer */

int __stdcall GetCurrentColorTableIndex(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  return *(int *)(*(int *)(iVar1 + 0xa8) + 0x40);
}


// ====================================================================== //
// addr:      006ae9bc
// name:      GetCurrentGameMapType
// signature: DWS-native: function GetCurrentGameMapType: Integer
// body_size: 16
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentGameMapType: Integer */

int __stdcall GetCurrentGameMapType(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (uint)*(byte *)(*(int *)(iVar1 + 0x4c) + 0x198);
}


// ====================================================================== //
// addr:      006af940
// name:      GetCurrentHDRIndex
// signature: DWS-native: function GetCurrentHDRIndex: Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentHDRIndex: Integer */

int __stdcall GetCurrentHDRIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x148) + 0x68) + 8);
}


// ====================================================================== //
// addr:      006ac3a4
// name:      GetCurrentMapFileName
// signature: DWS-native: function GetCurrentMapFileName(): String
// body_size: 80
// callers (0): (none)
// callees (4): FUN_00405400, FUN_0047cf44, FUN_00846868, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentMapFileName(): String */

char * __stdcall GetCurrentMapFileName(void)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_00000004;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_006ac3f4;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_0047cf44(*(undefined4 *)PTR_DAT_008fc6ac,&local_8);
  uVar2 = local_8;
  iVar3 = GetDMScriptRoot();
  FUN_00846868(uVar2,*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x7c),in_stack_00000004);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006ac3fb;
  puStack_10 = (undefined1 *)0x6ac3f3;
  pcVar4 = (char *)FUN_00405400(&local_8,uStack_14,puVar1);
  return pcVar4;
}


// ====================================================================== //
// addr:      006787e4
// name:      GetCurrentMouseWorldCoord
// signature: DWS-native: procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Float)
// body_size: 67
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCurrentMouseWorldCoord(var arayx, arayy, arayz: Float) */

void __stdcall GetCurrentMouseWorldCoord(float *arayx,float arayy,float arayz)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *arayx = *(float *)(*(int *)(iVar1 + 0x4c) + 0xc4);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)arayy = *(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0xcc);
  iVar1 = GetDMScriptRoot();
  *(float *)arayz = -*(float *)(*(int *)(iVar1 + 0x4c) + 200);
  return;
}


// ====================================================================== //
// addr:      006af984
// name:      GetCurrentPHDRIndex
// signature: DWS-native: function GetCurrentPHDRIndex: Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentPHDRIndex: Integer */

int __stdcall GetCurrentPHDRIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x148) + 0x68) + 8);
}


// ====================================================================== //
// addr:      00694e68
// name:      GetCurrentPlayerName
// signature: DWS-native: function GetCurrentPlayerName(): String
// body_size: 55
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00705d38, FUN_00705d90, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentPlayerName(): String */

char * __stdcall GetCurrentPlayerName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d90();
  if (cVar1 == '\0') {
    pcVar3 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar2 + 0xc));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006aede4
// name:      GetCurrentResolutionMode
// signature: DWS-native: function GetCurrentResolutionMode: Integer
// body_size: 21
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentResolutionMode: Integer */

int __stdcall GetCurrentResolutionMode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x54) + 0x30) + 0xf8);
}


// ====================================================================== //
// addr:      006c538c
// name:      GetCurrentStateFileName
// signature: DWS-native: function GetCurrentStateFileName: String
// body_size: 87
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00864888, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentStateFileName: String */

char * __stdcall GetCurrentStateFileName(void)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar2 + 0x50) + 8) != 0) {
    iVar2 = GetDMScriptRoot();
    cVar1 = FUN_00864888(*(undefined4 *)(*(int *)(iVar2 + 0x50) + 8));
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      pcVar3 = (char *)FUN_00405454(in_stack_00000004,
                                    *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x50) + 8) + 0x14));
      return pcVar3;
    }
  }
  iVar2 = GetDMScriptRoot();
  pcVar3 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar2 + 0x50) + 0x20));
  return pcVar3;
}


// ====================================================================== //
// addr:      006c5344
// name:      GetCurrentStateHandle
// signature: DWS-native: function GetCurrentStateHandle: Integer
// body_size: 12
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentStateHandle: Integer */

int __stdcall GetCurrentStateHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x50) + 8);
}


// ====================================================================== //
// addr:      006c5380
// name:      GetCurrentStateIndex
// signature: DWS-native: function GetCurrentStateIndex: Integer
// body_size: 12
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentStateIndex: Integer */

int __stdcall GetCurrentStateIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x50) + 0xc);
}


// ====================================================================== //
// addr:      006c5400
// name:      GetCurrentStateIsUsedFile
// signature: DWS-native: function GetCurrentStateIsUsedFile: Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00864888, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentStateIsUsedFile: Boolean */

bool __stdcall GetCurrentStateIsUsedFile(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar2 + 0x50) + 8) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_00864888(*(undefined4 *)(*(int *)(iVar2 + 0x50) + 8));
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006c53e4
// name:      GetCurrentStateMachineFileName
// signature: DWS-native: function GetCurrentStateMachineFileName: String
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentStateMachineFileName: String */

char * __stdcall GetCurrentStateMachineFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x20));
  return pcVar2;
}


// ====================================================================== //
// addr:      006c3fd4
// name:      GetCurrentStateMachineHandle
// signature: DWS-native: function GetCurrentStateMachineHandle(): Integer
// body_size: 9
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentStateMachineHandle(): Integer */

int __stdcall GetCurrentStateMachineHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(iVar1 + 0x50);
}


// ====================================================================== //
// addr:      006c5350
// name:      GetCurrentStateName
// signature: DWS-native: function GetCurrentStateName: String
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00863b2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentStateName: String */

char * __stdcall GetCurrentStateName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x50) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00863b2c(*(undefined4 *)(iVar1 + 0x50),in_stack_00000004);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006c5424
// name:      GetCurrentStateUsedFileName
// signature: DWS-native: function GetCurrentStateUsedFileName: String
// body_size: 56
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentStateUsedFileName: String */

char * __stdcall GetCurrentStateUsedFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar1 + 0x50) + 8) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                  *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x50) + 8) + 0x14));
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006ac754
// name:      GetCurrentTime
// signature: DWS-native: function GetCurrentTime(): Float
// body_size: 35
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentTime(): Float */

float __stdcall GetCurrentTime(void)

{
  float fVar1;
  int iVar2;
  
  fVar1 = (float)GetDMScriptRoot();
  if (*(int *)((int)fVar1 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    fVar1 = *(float *)(*(int *)(iVar2 + 0x4c) + 0x70);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      00603c34
// name:      GetCurrentWaterIndex
// signature: DWS-native: function GetCurrentWaterIndex : Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00851c50, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentWaterIndex : Integer */

int __stdcall GetCurrentWaterIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00851c50(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x28));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      00603bd4
// name:      GetCurrentWaterName
// signature: DWS-native: function GetCurrentWaterName : String
// body_size: 53
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00851c0c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentWaterName : String */

char * __stdcall GetCurrentWaterName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00851c0c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x28),
                                  in_stack_00000004);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006039a4
// name:      GetCurrentWaterOffset
// signature: DWS-native: function GetCurrentWaterOffset : Float
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00851cb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCurrentWaterOffset : Float */

float __stdcall GetCurrentWaterOffset(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00851cb8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x28));
  return fVar2;
}


// ====================================================================== //
// addr:      00603958
// name:      SetCurrentColorTableIndex
// signature: DWS-native: procedure SetCurrentColorTableIndex(index : Integer)
// body_size: 31
// callers (0): (none)
// callees (3): FUN_005883e4, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCurrentColorTableIndex(index : Integer) */

void __stdcall SetCurrentColorTableIndex(int index)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  FUN_005883e4(*(undefined4 *)(iVar1 + 0xa8),index);
  return;
}


// ====================================================================== //
// addr:      006ae9cc
// name:      SetCurrentGameMapType
// signature: DWS-native: procedure SetCurrentGameMapType(const val: Integer)
// body_size: 24
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCurrentGameMapType(const val: Integer) */

void __stdcall SetCurrentGameMapType(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x198) = (undefined1)val;
  return;
}


// ====================================================================== //
// addr:      006af918
// name:      SetCurrentHDRIndex
// signature: DWS-native: procedure SetCurrentHDRIndex(hdrindex: Integer)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_005d61b0, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCurrentHDRIndex(hdrindex: Integer) */

void __stdcall SetCurrentHDRIndex(int hdrindex)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005d61b0(*(undefined4 *)(*(int *)(iVar1 + 0x148) + 0x68),hdrindex);
  return;
}


// ====================================================================== //
// addr:      006af95c
// name:      SetCurrentPHDRIndex
// signature: DWS-native: procedure SetCurrentPHDRIndex(phdrindex: Integer)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_005d61b0, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCurrentPHDRIndex(phdrindex: Integer) */

void __stdcall SetCurrentPHDRIndex(int phdrindex)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005d61b0(*(undefined4 *)(*(int *)(iVar1 + 0x148) + 0x68),phdrindex);
  return;
}


// ====================================================================== //
// addr:      006acb60
// name:      SetCurrentScenarioIndex
// signature: DWS-native: procedure SetCurrentScenarioIndex(index: Integer)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007a4bbc, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetCurrentScenarioIndex(index: Integer) */

void __stdcall SetCurrentScenarioIndex(int index)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    FUN_007a4bbc(*(undefined4 *)(iVar1 + 0x44),index);
  }
  return;
}


// ====================================================================== //
// addr:      006acb34
// name:      SetCurrentScenarioName
// signature: DWS-native: procedure SetCurrentScenarioName(const name: String)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_007a4c00, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetCurrentScenarioName(const name: String) */

void __stdcall SetCurrentScenarioName(char *name)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    FUN_007a4c00(*(undefined4 *)(iVar1 + 0x44),name);
  }
  return;
}


// ====================================================================== //
// addr:      00603c0c
// name:      SetCurrentWaterIndex
// signature: DWS-native: procedure SetCurrentWaterIndex(const index : Integer)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00851c5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCurrentWaterIndex(const index : Integer) */

void __stdcall SetCurrentWaterIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00851c5c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x28),index);
  }
  return;
}


// ====================================================================== //
// addr:      00603bac
// name:      SetCurrentWaterName
// signature: DWS-native: procedure SetCurrentWaterName(const name : String)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00851c34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCurrentWaterName(const name : String) */

void __stdcall SetCurrentWaterName(char *name)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00851c34(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x28),name);
  }
  return;
}


